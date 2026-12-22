## Memory Management in Constrained Systems


### Scope and Architectural Role

Microcontrollers used in robotics and automation typically provide kilobytes to a few megabytes of on-chip memory, no virtual memory, and often no hardware memory protection beyond an optional MPU. Memory is therefore a *design-time budget*, not a runtime commodity. A firmware architecture that cannot state, at build time, where every byte lives and how large every region can grow cannot make credible claims about determinism or safety.

**Memory management** in this context covers the full lifecycle: understanding the physical memory map, controlling how the toolchain places code and data, choosing allocation strategies, sizing stacks and buffers, protecting regions, preventing and detecting corruption, and measuring actual usage.

**Key Points**

- The default strategy for high-reliability firmware is **static allocation**: all long-lived objects have fixed addresses determined at link time. Dynamic allocation, when used, is confined to initialization or to bounded, fragmentation-free pools.
- The standard `malloc`/`free` is generally unsuitable for long-running real-time firmware because of unbounded execution time, fragmentation, and non-deterministic failure.
- Memory has *attributes* (speed, cacheability, DMA reachability, retention, ECC, executability) in addition to size. Placement is a design decision.
- Every region has a failure mode: stacks overflow, buffers overrun, pools exhaust, flash wears out. Each needs a budget, a detector, and a defined fault response.
- Memory figures and behaviors differ across devices and toolchain versions. Verify against the device reference manual and the linker map produced by the actual build.

### Foundational Concepts

- **Flash (NOR, on-chip):** non-volatile, byte-readable, block- or page-erasable, limited write endurance (device-specific). Code usually executes in place (XIP). Writes require erase-before-write at page granularity.
- **SRAM:** volatile, fast random read/write, no wear. Holds stacks, heap, variables, and buffers. May be split into banks with different bus connections.
- **TCM (tightly coupled memory):** low-latency SRAM attached directly to the core (ITCM for instructions, DTCM for data) on some cores such as Cortex-M7. Typically not reachable by every DMA master.
- **EEPROM / emulated EEPROM / FRAM / external flash:** non-volatile storage for parameters and logs, with differing endurance and write semantics.
- **Backup SRAM / retention RAM:** survives reset or low-power modes under specific conditions.
- **Memory-mapped I/O:** peripheral registers occupy address space and must be accessed as `volatile` with respect to ordering and caching.
- **Static storage duration:** objects that exist for the whole program lifetime (globals, `static` variables).
- **Automatic storage:** stack variables, live only during the function call.
- **Dynamic storage:** allocated and released at run time from a heap or pool.
- **Fragmentation:** *external* (free space split into unusable pieces) and *internal* (waste inside allocated blocks).
- **Alignment:** the requirement that an object's address be a multiple of its size or a specified boundary. Unaligned accesses can fault, be slower, or be non-atomic depending on the core.

### Typical Memory Map and Program Image Layout

```mermaid
flowchart TB
    subgraph FLASH["Flash (non-volatile)"]
        VEC[".isr_vector"]
        TXT[".text (code)"]
        RO[".rodata (const data)"]
        IDATA[".data load image (initial values)"]
        PARAM["Parameter / config sector(s)"]
    end
    subgraph RAM["SRAM (volatile)"]
        DATA[".data (initialized globals)"]
        BSS[".bss (zero-initialized globals)"]
        NOINIT[".noinit (survives soft reset)"]
        HEAP["Heap (if used)"]
        STK["Main stack (MSP) + task stacks"]
    end
    IDATA -- "copied at startup" --> DATA
    BSS -. "zeroed at startup" .- RAM
```

| Section | Contents | Lives in | Initialization |
| --- | --- | --- | --- |
| `.isr_vector` | Vector table | Flash (or RAM if relocated) | Link time |
| `.text` | Executable code | Flash (or RAM for hot code) | Link time |
| `.rodata` | `const` data, string literals, lookup tables | Flash | Link time |
| `.data` | Initialized, writable globals | RAM, with initial image in flash | Startup code copies image to RAM |
| `.bss` | Zero-initialized or uninitialized-in-source globals | RAM | Startup code zeroes it |
| `.noinit` | Variables intentionally not initialized | RAM | None (contents persist across some resets, not power loss) |
| Heap | Dynamic allocation arena | RAM | Allocator-defined |
| Stack(s) | Call frames, locals, saved context | RAM | Pattern fill recommended |

**RAM budget identity.** For a build, the static RAM footprint is:

$$M_{RAM} = S_{data} + S_{bss} + S_{noinit} + S_{heap} + S_{stack,main} + \sum_{k=1}^{n} S_{stack,task_k}$$

and the constraint is $M_{RAM} \le M_{available}$ with explicit margin for each term. Flash follows the same pattern with $S_{text} + S_{rodata} + S_{data,init} + S_{param} \le M_{flash}$.

### Linker Scripts and Section Placement

The linker script maps sections to memory regions. Understanding it is a prerequisite for placing DMA buffers, hot code, and persistent variables.

**Example: minimal GNU ld memory layout (illustrative addresses for a hypothetical device)**

```ld
MEMORY
{
    FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
    RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
    CCM   (rw)  : ORIGIN = 0x10000000, LENGTH = 64K     /* core-coupled, not DMA-reachable (device-specific) */
}

_Min_Stack_Size = 0x1000;

SECTIONS
{
    .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
    .text       : { *(.text*) *(.rodata*) . = ALIGN(4); } > FLASH

    _sidata = LOADADDR(.data);
    .data : { _sdata = .; *(.data*) . = ALIGN(4); _edata = .; } > RAM AT> FLASH
    .bss  : { _sbss = .; *(.bss*) *(COMMON) . = ALIGN(4); _ebss = .; } > RAM

    .noinit (NOLOAD) : { *(.noinit*) } > RAM

    .fast_ccm : { *(.fast_ccm*) } > CCM

    /* Stack guard: fail the link if static data leaves too little room */
    ._user_heap_stack (NOLOAD) :
    {
        . = ALIGN(8);
        PROVIDE(end = .);
        . = . + _Min_Stack_Size;
        . = ALIGN(8);
    } > RAM
}
```

The `._user_heap_stack` section makes the linker *fail* if the static footprint plus minimum stack exceeds RAM, converting a runtime overflow into a build-time error.

**Placing objects in specific sections with attributes:**

```c
/* Hot control code and its data in zero-wait-state memory (section names are project-defined) */
__attribute__((section(".fast_ccm")))  static float g_pid_state[8];
__attribute__((section(".ramfunc"), noinline)) void current_loop_step(void);

/* Variable preserved across a soft reset for post-mortem data */
__attribute__((section(".noinit"))) volatile struct crash_record g_crash;

/* DMA buffer: aligned for the cache line and placed in a DMA-reachable region */
__attribute__((aligned(32), section(".dma_sram"))) static uint8_t g_adc_buf[512];
```

#### Startup Code Responsibilities

The reset handler, before `main`, must: set the stack pointer, copy `.data` from flash to RAM, zero `.bss`, optionally fill unused RAM with a pattern for later watermark analysis, enable the FPU and caches if present, initialize clocks, and call C runtime constructors.

```c
extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss;

void Reset_Handler(void)
{
    uint32_t *src = &_sidata, *dst = &_sdata;
    while (dst < &_edata) *dst++ = *src++;      /* initialized data */
    for (dst = &_sbss; dst < &_ebss; ) *dst++ = 0U;   /* zero-init */
    SystemInit();
    __libc_init_array();
    main();
    for (;;) { }
}
```

Large `.data` or `.bss` sections lengthen boot time. Initialization cost is deterministic and should be included in startup-time budgets.

### Allocation Strategies

```mermaid
flowchart TD
    Q1{"Lifetime known at build time?"}
    Q1 -- "yes" --> STATIC["Static allocation: globals, static buffers, static kernel objects"]
    Q1 -- "no" --> Q2{"Fixed-size objects?"}
    Q2 -- "yes" --> POOL["Fixed-block memory pool"]
    Q2 -- "no" --> Q3{"Allocated only at init, never freed?"}
    Q3 -- "yes" --> BUMP["Bump / arena allocator"]
    Q3 -- "no" --> Q4{"Strict real-time or safety path?"}
    Q4 -- "yes" --> RETHINK["Redesign: bounded pools or static worst-case sizing"]
    Q4 -- "no" --> HEAP["General heap with fragmentation controls, off the critical path"]
```

#### 1. Static Allocation

All objects have fixed addresses. Memory use is visible in the linker map and failure is impossible at run time (it becomes a link error).

```c
/* Static creation of RTOS objects: storage supplied by the caller */
static StaticQueue_t  q_ctl;
static uint8_t        q_ctl_storage[16 * sizeof(cmd_t)];
QueueHandle_t q = xQueueCreateStatic(16, sizeof(cmd_t), q_ctl_storage, &q_ctl);
```

**Advantages:** determinism, zero fragmentation, analyzable worst-case footprint. **Costs:** worst-case sizing may waste memory, and flexibility is lower.

#### 2. Fixed-Block Memory Pools

A pool pre-allocates $N$ blocks of identical size $B$. Allocation and release are $O(1)$, with no external fragmentation and bounded execution time.

```c
typedef struct pool {
    uint8_t   *storage;
    uint16_t   block_size;     /* >= sizeof(void *), multiple of alignment */
    uint16_t   capacity;
    void      *free_head;      /* intrusive singly-linked free list */
    uint16_t   in_use, high_water;
} pool_t;

void pool_init(pool_t *p, void *mem, uint16_t block, uint16_t n)
{
    p->storage = mem; p->block_size = block; p->capacity = n;
    p->free_head = NULL; p->in_use = p->high_water = 0;
    for (uint16_t i = 0; i < n; i++) {                  /* thread the free list */
        void **blk = (void **)(p->storage + (size_t)i * block);
        *blk = p->free_head;
        p->free_head = blk;
    }
}

void *pool_alloc(pool_t *p)             /* caller provides mutual exclusion if shared */
{
    void **blk = p->free_head;
    if (!blk) return NULL;               /* exhaustion: caller must handle and count */
    p->free_head = *blk;
    if (++p->in_use > p->high_water) p->high_water = p->in_use;
    return blk;
}

void pool_free(pool_t *p, void *b)
{
    *(void **)b = p->free_head;
    p->free_head = b;
    p->in_use--;
}
```

Production versions add: range and alignment validation in `pool_free`, double-free detection, ISR-safe variants (a critical section or lock-free stack), and a poisoning pattern on free to catch use-after-free.

Pool sizing from a queueing perspective: for an arrival rate $\lambda$ of allocations and a mean hold time $W$, the expected number of blocks in use is $\lambda W$ (Little's law). Size the pool for the *worst-case* concurrent demand plus margin, not the mean:

$$N \ge \lceil \lambda_{max} \, W_{max} \rceil + N_{margin}$$

A common design uses several pools of different block sizes (size classes), for example 32, 64, 128, and 256 bytes, and rounds each request up to the nearest class. This trades some internal fragmentation for deterministic behavior.

#### 3. Bump (Arena) Allocator

A pointer advances through a region and is never moved backward except by resetting the whole arena. Suitable for objects created during initialization or for per-cycle scratch memory.

```c
typedef struct { uint8_t *base, *cur, *end; } arena_t;

void *arena_alloc(arena_t *a, size_t n, size_t align)
{
    uintptr_t p = ((uintptr_t)a->cur + (align - 1U)) & ~(uintptr_t)(align - 1U);
    if (p + n > (uintptr_t)a->end) return NULL;
    a->cur = (uint8_t *)(p + n);
    return (void *)p;
}
static inline void arena_reset(arena_t *a) { a->cur = a->base; }
```

`align` must be a power of two. A per-cycle scratch arena reset at the start of each control iteration provides allocation-like convenience with strictly bounded cost and no fragmentation, provided no pointer outlives the reset.

#### 4. General-Purpose Heap

Allocators such as `malloc` (newlib, newlib-nano), `dlmalloc`-style, TLSF, or RTOS heap schemes provide variable-size allocation.

| Allocator type | Time complexity | Fragmentation behavior | Notes |
| --- | --- | --- | --- |
| **First/best fit (classic `malloc`)** | Variable, can be linear in free-list length | Can fragment badly over long runs | Typically unacceptable for hard real-time paths |
| **TLSF (two-level segregated fit)** | Designed for $O(1)$ alloc/free | Low fragmentation in practice | Common real-time choice. Verify the specific implementation's guarantees |
| **RTOS "allocation-only" heap** | $O(1)$ | None (never frees) | Safe for init-time objects |
| **RTOS coalescing heap** | Variable | Mitigated by coalescing adjacent free blocks | Still fragmentable by mixed sizes |
| **Size-class pools** | $O(1)$ | Internal fragmentation only | Deterministic alternative to general heap |

Hazards of general heap use in constrained firmware:

1. **Non-deterministic latency:** search time depends on heap state.
2. **Fragmentation:** total free memory can be sufficient while no contiguous block is large enough. Failure may appear only after days of operation.
3. **Allocation failure at run time:** requires a recovery path that is rarely tested.
4. **Per-allocation overhead:** headers and alignment padding, typically 8 to 16 bytes per block (implementation-specific).
5. **Thread-safety:** newlib's `malloc` needs locking hooks (`__malloc_lock`/`__malloc_unlock`) to be safe under an RTOS.
6. **Hidden allocation:** `printf` with floats, `std::string`, C++ exceptions, and `std::function` may allocate implicitly. Audit the linker map for `malloc` references.

**Mitigations if a heap must be used:** allocate only during initialization, avoid freeing, keep allocations off time-critical paths, use a deterministic allocator, monitor `free` and `largest free block` metrics, and test with long-duration soak runs.

External fragmentation can be quantified:

$$F_{ext} = 1 - \frac{L_{largest\_free}}{T_{free}}$$

where $L_{largest\_free}$ is the largest contiguous free block and $T_{free}$ is the total free bytes. Values near 1 indicate that the free memory is unusable for large requests.

#### 5. Placement and Overlay Techniques

- **Memory overlays / unions:** mutually exclusive phases (for example boot-time diagnostics buffers and runtime buffers) can share storage. Overlays remove protection against accidental simultaneous use, so guard them with state-machine invariants.
- **Section-based overlays:** the linker places multiple objects at the same address, with code to load the appropriate image. Rare on modern parts with adequate flash.

### Stack Management

Stacks are *the* most common source of silent memory corruption in embedded systems because their growth is implicit.

#### Stack Usage Model

For a call chain, worst-case stack depth is the maximum over all call paths of the sum of frame sizes, plus interrupt context:

$$S_{stack} = \max_{path} \sum_{f \in path} \text{frame}(f) \; + \; S_{exc} \; + \; S_{margin}$$

where $S_{exc}$ is the worst-case exception stacking (the hardware frame plus any nested ISR frames, plus FPU frame if enabled and used) when ISRs run on the same stack.

**Cortex-M specifics:** the core has two stack pointers. MSP (main stack) is used by exceptions and, in non-RTOS code, by the application. PSP (process stack) is typically used by RTOS tasks. ISRs always use MSP, so the **MSP must be sized for the deepest nested interrupt chain**, not just `main`. The hardware stacks 8 words on exception entry (more with the FPU extended frame).

#### Measuring and Bounding Stack Use

| Technique | Method | Limitations |
| --- | --- | --- |
| **Compile-time per-function usage** | `-fstack-usage` emits `.su` files with each function's frame size | Does not include callees, indirect calls, or recursion |
| **Static call-graph analysis** | Tools combine `.su` data with call graphs to compute worst-case depth | Imprecise with function pointers, interrupts, and library code |
| **Pattern fill and high-water mark** | Fill unused stack with a known value at start; scan from the bottom for the first changed word | Measures only exercised paths. Run worst-case scenarios |
| **Runtime guard word / canary** | Sentinel at the stack limit checked periodically or at context switch | Detection after the fact, can miss large frame jumps over the guard |
| **MPU guard region** | Inaccessible region at the stack boundary raises a fault on first touch | Needs an MPU region per stack. Region size and alignment constraints are device-specific |
| **Compiler stack protector** (`-fstack-protector`) | Detects buffer overruns in a frame, not overall stack exhaustion | Adds code and RAM overhead |

```c
/* Pattern-fill high-water mark (stack grows downward) */
#define STACK_FILL 0xA5A5A5A5U

void stack_fill(uint32_t *lo, uint32_t *hi)           /* fill unused portion at boot */
{
    for (uint32_t *p = lo; p < hi; p++) *p = STACK_FILL;
}

size_t stack_unused_bytes(const uint32_t *lo, const uint32_t *hi)
{
    const uint32_t *p = lo;
    while (p < hi && *p == STACK_FILL) p++;
    return (size_t)((const uint8_t *)p - (const uint8_t *)lo);
}
```

When filling the **active** stack at runtime, limit the fill to the region *below* the current stack pointer to avoid overwriting live frames.

**Practices:**

- Avoid large local arrays and `alloca`/variable-length arrays. Declare large buffers `static` or place them in pools.
- Avoid recursion, or bound its depth provably.
- Prefer passing pointers to structs over passing structs by value.
- Be aware of compiler optimization effects: inlining changes frame sizes, so re-measure after changing optimization flags.
- Size every RTOS task stack individually from measurement plus margin, and re-measure after significant code changes.

### Memory Protection

#### Memory Protection Unit (MPU)

The Cortex-M MPU (ARMv7-M PMSAv7, ARMv8-M PMSAv8) defines a small number of regions (commonly 8 or 16, device-dependent) with base, size, access permissions, execute-never (XN) flag, and memory attributes (cacheable, bufferable, shareable). Region size, alignment, and overlap rules differ between architecture versions, so consult the architecture reference manual and the device documentation.

| Use of the MPU | Benefit |
| --- | --- |
| **Null-pointer guard** (no-access region at address 0) | Faults on null dereference instead of silently reading vector-table data |
| **Stack overflow guard** (no-access region below each stack) | Immediate fault at overflow |
| **Execute-never on RAM and peripherals** | Prevents running injected code from data regions |
| **Read-only code and constants** | Stops accidental or malicious writes |
| **Peripheral access control** | Restricts which tasks can touch which registers (with RTOS userspace models) |
| **Cache attribute control** | Marks DMA buffers non-cacheable on cached cores |
| **Task isolation (privilege separation)** | Contains faults to one task |

```c
/* Illustrative ARMv7-M MPU region setup (names from CMSIS; region size/alignment rules are device-specific) */
void mpu_guard_region(uint32_t region, uint32_t base, uint32_t size_log2_minus1)
{
    MPU->RNR  = region;
    MPU->RBAR = base & MPU_RBAR_ADDR_Msk;                 /* base must be aligned to region size */
    MPU->RASR = (0U << MPU_RASR_AP_Pos)                   /* AP=0b000: no access */
| (size_log2_minus1 << MPU_RASR_SIZE_Pos)
| MPU_RASR_XN_Msk | MPU_RASR_ENABLE_Msk;
}
/* Enable with MPU->CTRL = MPU_CTRL_ENABLE_Msk | MPU_CTRL_PRIVDEFENA_Msk; then __DSB(); __ISB(); */
```

A guard region's fault must be handled by a MemManage or HardFault handler that moves actuators to a safe state and records diagnostics.

#### Fault Handling and Post-Mortem Data

On a memory fault, the handler should capture stacked registers (PC, LR, xPSR), fault status registers (CFSR, MMFAR, BFAR on Cortex-M), and the current task identity into a `.noinit` record, de-energize actuators via the lowest-level driver, and reset in a controlled manner.

```c
struct crash_record { uint32_t magic, pc, lr, psr, cfsr, mmfar, bfar, task_id; };

void HardFault_C(uint32_t *stacked)                      /* called from asm stub with SP selection */
{
    g_crash.pc    = stacked[6];
    g_crash.lr    = stacked[5];
    g_crash.psr   = stacked[7];
    g_crash.cfsr  = SCB->CFSR;
    g_crash.mmfar = SCB->MMFAR;
    g_crash.bfar  = SCB->BFAR;
    g_crash.magic = CRASH_MAGIC;
    actuators_force_safe();                              /* register-level, no scheduler, no heap */
    NVIC_SystemReset();
}
```

On the next boot, a valid magic value indicates a recorded crash that can be logged or reported. `.noinit` contents are not guaranteed after power loss, and may be disturbed by some reset sources, so treat them as best-effort.

### Memory Integrity and Error Detection

| Mechanism | Detects / corrects | Notes |
| --- | --- | --- |
| **Parity / ECC (hardware)** | Single-bit (ECC can correct) and multi-bit errors on RAM or flash | Availability is device-specific. ECC fault events should route to the fault manager |
| **CRC over flash image** | Corruption of program or configuration | Check at boot and periodically in the background |
| **CRC / checksum on parameters** | Corrupted or partially written configuration | Pair with a version field and a fallback to defaults |
| **Redundant storage (value plus complement)** | Single-variable corruption in RAM | Detects many, not all, upsets |
| **Canaries** (stack, buffers, pool block guards) | Overruns at the boundary | Detection after the fact |
| **RAM test (March C-, walking patterns)** | Stuck-at and coupling faults | Functional-safety diagnostics (IEC 61508 style). Run at start-up, and incrementally at run time. Coverage must be established by analysis |
| **Control-flow monitoring / watchdog windows** | Program flow corruption | Complements memory checks |

```c
/* Redundant storage for a safety-relevant parameter */
typedef struct { uint32_t v; uint32_t inv; } safe_u32_t;
static inline void safe_set(safe_u32_t *s, uint32_t x) { s->v = x; s->inv = ~x; }
static inline bool safe_get(const safe_u32_t *s, uint32_t *x)
{
    if ((s->v ^ s->inv) != 0xFFFFFFFFu) return false;    /* corrupted */
    *x = s->v; return true;
}
```

#### Buffer Overrun Prevention in C

- Pass **length with every buffer** and validate it. Prefer APIs that take a size (`snprintf`, `memcpy_s`-style wrappers) over unbounded ones (`sprintf`, `strcpy`, `gets`).
- Validate **externally supplied lengths** (protocol length fields, DMA counts) against the buffer capacity *before* copying.
- Use fixed-size buffers with explicit capacity constants and compile-time assertions (`_Static_assert`).
- Enable compiler warnings and sanitizers on the host build (`-Wall -Wextra -Wformat-security -Warray-bounds`, AddressSanitizer and UBSan in host unit tests).
- Consider a coding standard (MISRA C, CERT C) that restricts dynamic memory and pointer arithmetic.

```c
#define CMD_MAX 64U
_Static_assert(CMD_MAX <= 255U, "length must fit uint8_t length field");

bool parse_frame(const uint8_t *in, size_t in_len, uint8_t out[CMD_MAX], size_t *out_len)
{
    if (in_len < 1U) return false;
    size_t n = in[0];                                    /* untrusted length field */
    if (n > CMD_MAX || n + 1U > in_len) return false;    /* validate before copy */
    memcpy(out, &in[1], n);
    *out_len = n;
    return true;
}
```

### DMA, Caches, and Memory Attributes

Memory attributes affect correctness as well as speed.

| Concern | Detail | Remedy |
| --- | --- | --- |
| **DMA reachability** | Not every bus master can reach every RAM region (TCM or CCM may be core-only) | Place DMA buffers in a documented DMA-accessible region |
| **Cache coherency (cached cores such as Cortex-M7)** | DMA bypasses the data cache | *Clean* before DMA reads from memory (TX). *Invalidate* before the CPU reads DMA-written data (RX). Or use non-cacheable MPU regions |
| **Cache-line alignment** | Invalidating a partially shared line can destroy adjacent live data | Align DMA buffers and sizes to the cache line (32 bytes on Cortex-M7) |
| **Write buffers / reordering** | Stores to peripherals may complete late | `__DSB()` and `__DMB()` barriers where ordering matters |
| **Volatile semantics** | `volatile` prevents compiler caching but gives no atomicity or hardware ordering | Combine with barriers or atomics as required |
| **Alignment** | Unaligned multi-word accesses may fault (especially with `LDM`/`STM`/`LDRD` or on Cortex-M0) | Use `aligned` attributes and `memcpy` for packed data |
| **Endianness and packing** | Casting byte buffers to structs is non-portable and may be misaligned | Serialize and deserialize explicitly field by field |

```c
/* Portable, alignment-safe field extraction from a byte buffer (little-endian wire format) */
static inline uint32_t rd_u32_le(const uint8_t *p)
{
    return (uint32_t)p[0] | ((uint32_t)p[1] \<\< 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
}
```

### Flash and Non-Volatile Storage Management

#### Flash Characteristics

| Property | Implication |
| --- | --- |
| **Erase before write** | Writing a bit from 0 back to 1 requires erasing the whole page or sector. Page sizes vary from hundreds of bytes to hundreds of kilobytes by device |
| **Limited endurance** | Commonly in the range of thousands to hundreds of thousands of erase cycles per sector, device-specific. Verify in the datasheet |
| **Write granularity** | Programming may require word, double-word, or quad-word alignment and may forbid rewriting a programmed word without erase |
| **Erase and program time** | Milliseconds per sector on many devices. The CPU may stall if executing from the same flash bank, which can violate real-time deadlines |
| **Read-while-write** | Some devices support it across banks. Execute critical code from another bank or from RAM during erase |
| **Power-fail hazards** | Interruption mid-erase or mid-program leaves corrupt data |

#### Wear Leveling and Power-Fail-Safe Parameter Storage

A robust pattern is a **log-structured parameter store** across two or more sectors: append new versions of the record with sequence number and CRC, always read the *newest valid* record, and erase the old sector only after the new sector holds a valid record.

```c
typedef struct {
    uint32_t seq;          /* monotonically increasing */
    uint16_t version;      /* schema version */
    uint16_t len;
    uint8_t  payload[48];
    uint32_t crc32;        /* over seq..payload */
} param_record_t;
```

```mermaid
sequenceDiagram
    participant APP as Application
    participant PS as Parameter store
    participant FL as Flash driver
    APP-\>\>PS: save(params)
    PS->>PS: build record (seq+1, CRC)
    PS->>FL: program record in next free slot (active sector)
    FL-->>PS: verify (read-back compare)
    alt active sector full
        PS->>FL: program record at start of spare sector
        PS->>FL: erase old sector (schedule off critical path)
        Note over PS,FL: Power loss at any step leaves at least one valid record
    end
    PS-->>APP: result
```

Practices: use a library (for example littlefs, FlashDB, or the vendor's emulated-EEPROM component) rather than writing a wear-leveling layer from scratch when requirements permit. Verify the library's power-loss behavior on the target. Never write to flash from a path that cannot tolerate the stall. Never erase while time-critical code is executing from the same bank unless the device explicitly supports it.

#### Firmware Image Considerations

- Place **bootloader**, **application**, and **parameter** regions on erase-sector boundaries.
- For over-the-air or field updates, use a dual-slot or swap scheme with image verification (CRC or signature) and rollback so that a failed update cannot brick the device.
- Reserve a **CRC or signature** field in the image header, and have the linker script compute or reserve its location.

### Reducing Footprint

| Technique | Effect | Caution |
| --- | --- | --- |
| `-Os`, LTO (`-flto`) | Smaller code through size optimization and cross-module inlining | LTO and optimization change timing and stack frames. Re-measure |
| `-ffunction-sections -fdata-sections` with `-Wl,--gc-sections` | Linker discards unreferenced code and data | Use `KEEP()` for vectors and required tables |
| Newlib-nano and `--specs=nano.specs` | Smaller C library | Reduced `printf` features (float formatting needs an explicit option) |
| Replace `printf` with a lightweight formatter or binary logging | Saves flash and stack | Verify output format compatibility |
| Disable exceptions and RTTI in C++ (`-fno-exceptions -fno-rtti`) | Removes unwinding tables and runtime support | Restricts language features |
| `const` and `static const` tables in flash | Keeps constants out of RAM | Without `const`, the table consumes RAM through `.data` |
| Packed or smaller integer types, bitfields | Smaller structs | Alignment penalties and portability concerns. Bitfield layout is implementation-defined |
| Struct member reordering | Reduces padding | Use `-Wpadded` or `pahole`-style tools to inspect |
| Compression (for assets or firmware images) | Saves flash | Decompression RAM and CPU cost |
| Avoid float where unnecessary, or use fixed-point | Saves code (soft-float) and time on cores without an FPU | Precision and overflow analysis required |

**Struct padding example:**

```c
struct bad  { uint8_t a; uint32_t b; uint8_t c; };   /* typically 12 bytes (padding after a and c) */
struct good { uint32_t b; uint8_t a; uint8_t c; };   /* typically 8 bytes */
```

Sizes depend on the ABI and alignment rules. Verify with `sizeof` and `_Static_assert` on the target.

### Memory Safety Languages and C++ Practices

- **C++:** use RAII, `std::array`, `etl::` (Embedded Template Library) containers, fixed-capacity vectors, and custom allocators for pool-backed containers. Avoid `new`/`delete` after initialization and avoid exceptions and RTTI in constrained builds. Override global `operator new` to trap or count accidental allocation during development.
- **Rust (`no_std`):** ownership and borrowing eliminate use-after-free and data races in safe code. Use `heapless` fixed-capacity collections (`Vec`, `Queue`, `Pool`) for allocation-free designs, `static mut` replaced by `static` with interior mutability (critical-section or atomics), and bounds-checked indexing. Panics must be routed to a safe-state handler, and bounds checks add small overhead that can be assessed per hot path.

```rust
use heapless::Vec;
static mut _UNUSED: () = ();               // placeholder: prefer interior-mutability statics in real code

fn collect(samples: &[u16]) -> Vec<u16, 32> {
    let mut v: Vec<u16, 32> = Vec::new();   // capacity fixed at compile time, no heap
    for &s in samples {
        if v.push(s).is_err() { break; }    // full: handled explicitly, no allocation
    }
    v
}
```

### Memory Budgeting Workflow

A disciplined budget treats memory like any other engineering resource.

1. **Inventory regions** and attributes from the reference manual (size, speed, DMA reachability, retention, ECC).
2. **Allocate budgets per subsystem** (control, estimation, communications, logging, RTOS, bootloader) with a reserve for growth (commonly 20 to 30 percent, project-dependent).
3. **Enforce at build time:** linker region sizes, `_Static_assert` on buffer sizes, CI checks that parse the map file against per-module limits.
4. **Measure at run time:** stack high-water marks, pool high-water marks, heap minimum-ever-free, queue depth peaks.
5. **Expose telemetry** for these metrics and treat approaching a limit (for example, less than 15 percent margin) as a warning and crossing it as a fault.
6. **Re-verify on every change**, because small modifications can alter stack depth and layout.

**Example: CI budget check against a GNU map or size report**

```bash
# Fail the build if RAM usage exceeds budget (arm-none-eabi-size output: text data bss dec hex)
read -r TEXT DATA BSS _ < <(arm-none-eabi-size -B build/fw.elf | awk 'NR==2{print $1,$2,$3}')
RAM_USED=$((DATA + BSS))
RAM_BUDGET=$((96 * 1024))        # leaves headroom for heap and stacks in a 128 KiB device
if [ "$RAM_USED" -gt "$RAM_BUDGET" ]; then
    echo "RAM budget exceeded: $RAM_USED > $RAM_BUDGET"; exit 1
fi
```

**Illustrative memory report (values are examples, not measurements):**

| Region | Size | Used (static) | Heap/stack peak | Margin |
| --- | --- | --- | --- | --- |
| Flash | 512 KiB | 287 KiB | n/a | 56% free |
| SRAM (main) | 128 KiB | 71 KiB (.data + .bss) | 29 KiB (stacks + pools) | 22% free |
| CCM (core-only) | 64 KiB | 12 KiB | 0 | 81% free |
| Parameter flash | 2 sectors | 1 sector active | n/a | wear counter tracked |

### Measurement and Diagnostics

| Tool / technique | Purpose |
| --- | --- |
| **Linker map file** (`-Wl,-Map=fw.map`) | Per-symbol addresses and sizes. Find large objects and hidden `malloc` use |
| **`arm-none-eabi-size`, `nm --size-sort`, `objdump -h`** | Section totals and the largest symbols |
| **Bloaty, puncover, or similar map analyzers** | Visualization of size by module or symbol (verify tool availability and versions) |
| **Heap statistics** (`mallinfo`, RTOS free-heap APIs, TLSF stats) | Free bytes, largest free block, minimum-ever free |
| **Pool and queue instrumentation** | High-water marks and failure counters |
| **Stack watermarks** | Margin per task and for MSP |
| **Debugger watchpoints and DWT comparators** | Catch writes to corrupted addresses |
| **Host-side sanitizers** (ASan, UBSan, Valgrind on host builds) | Find overruns and use-after-free in portable logic |
| **Long-duration soak tests with fault injection** | Reveal slow leaks, fragmentation, and rare exhaustion paths |

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Using `malloc`/`free` in the runtime path | Failure after long uptime, latency spikes | Static allocation or fixed-block pools. Allocate only at init |
| Heap and stack collide | Corrupted data, random faults | Linker-enforced minimum stack, MPU guard, high-water monitoring |
| Undersized ISR (main) stack | Faults only under heavy interrupt nesting | Size MSP for worst-case nested exceptions, and measure |
| Large local arrays | Stack overflow in deep call chains | Static buffers or pools |
| Stack overflow undetected | Silent corruption of adjacent memory | Overflow hooks plus MPU guard regions |
| `const` omitted on lookup tables | Tables consume RAM | Declare `const` (and verify they land in `.rodata`) |
| Uninitialized `.noinit` assumed valid | Garbage after power-up | Magic number and CRC validation |
| DMA buffer on the stack or in unreachable RAM | Corrupted data or bus fault | Static, aligned buffers in a DMA-reachable region |
| Cache not maintained on M7-class cores | Stale RX data or garbage TX data | Clean/invalidate, or non-cacheable region |
| Casting byte buffers to struct pointers | Unaligned access faults, endianness bugs | Field-wise serialization or `memcpy` |
| Unvalidated length from the wire | Buffer overrun | Validate against capacity before copy |
| Pool exhaustion unhandled | Null dereference or silent data loss | Check returns, count failures, define overflow policy |
| Double free or use-after-free in pools | Corrupted free list | Poison on free, validate pointers, track ownership |
| Writing flash in a time-critical context | Missed deadlines from bus stall | Schedule writes off critical paths or run from RAM/other bank |
| Frequent writes to one flash location | Premature wear-out | Log-structured storage and wear leveling |
| Non-atomic flash update | Corrupt configuration after power loss | Sequence number, CRC, dual-sector commit |
| Hidden allocation in libraries (`printf`, C++ STL) | Unexplained heap use | Audit map file, override `operator new`, use nano libs and static containers |
| Optimization changes alter stack depth | Overflow appears only in release build | Measure in the shipping configuration |
| No budget enforcement in CI | Gradual growth until the final-week crisis | Automated map and size checks with thresholds |

### Design Checklist

- [ ] Memory map (regions, attributes, DMA reachability, retention) documented from the reference manual
- [ ] Linker script reviewed, with a build-time failure when static data plus minimum stack exceeds RAM
- [ ] Dynamic allocation absent from runtime paths, or confined to deterministic pools with exhaustion handling
- [ ] Every task stack and the main stack sized from measurement plus margin, with overflow detection and MPU guards where available
- [ ] DMA buffers aligned, placed in reachable memory, with cache maintenance or non-cacheable attributes
- [ ] MPU configured: null guard, stack guards, execute-never on data, read-only code
- [ ] Fault handler records post-mortem data and drives actuators to a safe state without the scheduler or heap
- [ ] Parameters stored with CRC, version, and power-fail-safe update scheme; flash endurance budgeted
- [ ] Flash image protected by CRC or signature, with rollback-capable update scheme
- [ ] External lengths validated before copy, with sanitizer-enabled host tests
- [ ] Runtime telemetry for stack, pool, heap, and queue high-water marks with warning thresholds
- [ ] CI enforces flash and RAM budgets from the map file
- [ ] Safety-relevant variables protected by redundancy, and RAM and flash diagnostics defined where the safety case requires

**Conclusion**

Memory management in constrained systems is the discipline of making every byte accountable. The architecture starts with the physical memory map and a linker script that turns budgets into build-time constraints, favors static allocation and fixed-block pools to keep timing and failure modes deterministic, and treats stacks, buffers, and flash as bounded resources with explicit detectors and fault responses. MPU guard regions, integrity checks, validated external lengths, cache- and alignment-aware DMA buffers, and power-fail-safe non-volatile storage defend against corruption, while map-file analysis, high-water-mark telemetry, host-side sanitizers, and soak testing verify that the design holds in practice. The result is firmware whose memory behavior is predictable at build time, observable at run time, and safe under fault.

**Related Topics**

- Linker script authoring and startup code for specific toolchains (GNU ld, IAR, Arm Compiler)
- Cortex-M MPU configuration in depth (ARMv7-M and ARMv8-M, TrustZone-M partitioning)
- Real-time allocators (TLSF) and allocation-free C++ with ETL and custom allocators
- Rust `no_std` embedded memory patterns (`heapless`, RTIC resources, Embassy)
- Bootloaders, secure boot, and dual-bank firmware update with rollback
- Flash file systems and wear-leveling (littlefs, FlashDB, EEPROM emulation)
- Cache architecture and DMA coherency on Cortex-M7 and application-class MCUs
- Functional-safety memory diagnostics (RAM march tests, ECC handling, IEC 61508 and ISO 13849 considerations)
- Static analysis for stack depth and memory-safety rules (MISRA C, CERT C)
- Power-fail handling and retention memory in low-power designs
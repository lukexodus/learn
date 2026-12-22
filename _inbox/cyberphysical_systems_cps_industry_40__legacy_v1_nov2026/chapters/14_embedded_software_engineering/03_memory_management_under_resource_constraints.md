## Memory Management under Resource Constraints


### Overview

Microcontrollers (MCUs) and small embedded processors typically provide tens to hundreds of kilobytes of RAM and a few hundred kilobytes to a few megabytes of flash. Firmware in Cyber-Physical Systems (CPS) and Industry 4.0 devices often runs unattended for years, which leaves little tolerance for memory exhaustion, corruption, or leaks. **Memory management under resource constraints** covers how firmware budgets, places, allocates, protects, and monitors memory so that worst-case demand fits within physical limits and failures are detected and handled deterministically.

The scope includes the static footprint (code, constants, initialized and zero-initialized data), stacks, optional dynamic allocation, peripheral buffers (DMA), non-volatile storage, caches and memory regions, runtime protection, and, on larger embedded Linux edge devices, operating-system memory controls.

**Key Points**

- Memory is a budgeted resource. Establish budgets early, measure worst cases, and keep an explicit safety margin.
- Prefer **static allocation** and bounded data structures. When dynamic allocation is unavoidable, restrict it to initialization or use deterministic allocators (pools, arenas, or O(1) allocators) with defined failure behavior.
- Stack overflow is among the most common and hardest-to-diagnose failures. Size stacks from analysis plus measurement and protect them with guard regions.
- Flash is finite in both capacity and write endurance. Design non-volatile storage to survive power loss and to spread wear.
- DMA, caches, and memory region placement can silently corrupt data if buffers are in the wrong region, misaligned, or not synchronized.
- Sizes, frame layouts, and timings in this reference are typical values. Confirm them against the device reference manual, toolchain, and measurement on the target.

---

### Part 1: Memory Resources in Embedded Systems

#### 1.1 Memory Types and Their Roles

| Memory | Typical Role | Characteristics |
| --- | --- | --- |
| **On-chip flash (NOR)** | Code, constants, initial values of `.data`, configuration | Non-volatile, read fast, erase in pages or sectors, limited program/erase endurance (often thousands to hundreds of thousands of cycles), write granularity constraints |
| **On-chip SRAM** | Variables, stacks, buffers, heap | Volatile, fast, scarce, may be split into banks with different bus access |
| **Tightly coupled memory (TCM) / core-coupled RAM** | Deterministic low-latency code or data | Single-cycle access, may not be reachable by DMA on some devices |
| **Backup/retention SRAM** | Data kept across resets or in low-power states | Small, powered from backup domain |
| **External SRAM/PSRAM/SDRAM** | Large buffers, frame buffers | Slower, higher power, board routing complexity, often needs a controller and cache |
| **External QSPI/OSPI flash** | Large code or assets, execute-in-place (XIP), file systems | Larger but slower than internal flash, cache behavior affects timing |
| **EEPROM / FRAM / MRAM** | Frequently updated parameters and counters | Higher endurance than flash (FRAM and MRAM especially), small capacity |
| **CPU registers and caches** | Working state, recently used data and instructions | Caches improve average speed but affect determinism and DMA coherency |

Always consult the device's memory map. Banks differ in which bus masters (CPU, DMA, peripherals) can access them, in speed, and in whether they retain contents across resets.

#### 1.2 Program Image Sections

| Section | Contents | Consumes Flash | Consumes RAM |
| --- | --- | --- | --- |
| `.text` | Executable code | Yes | No (unless copied to RAM) |
| `.rodata` | `const` data, string literals | Yes | No |
| `.data` | Initialized globals and statics | Yes (initial image) | Yes |
| `.bss` | Zero-initialized globals and statics | No | Yes |
| `.noinit` (custom) | Variables not cleared at startup | No | Yes |
| Stack(s) | Call frames, locals, saved registers | No | Yes |
| Heap | Dynamic allocations | No | Yes |

**Important consequence:** a `static` array that is initialized with non-zero values costs flash *and* RAM, while a `const` table costs flash only (when the toolchain places it in `.rodata`). Mark read-only data `const` so it does not occupy RAM.

---

### Part 2: Memory Budgeting

#### 2.1 Budget Equations

**RAM budget:**

$$RAM_{total} \geq S_{data} + S_{bss} + S_{heap/pools} + \sum_{i} S_{stack,i} + S_{ISR} + S_{DMA} + S_{retained} + S_{margin}$$

**Flash budget with a dual-slot (A/B) update scheme:**

$$F_{total} \geq F_{boot} + 2 \cdot F_{app} + F_{nv} + F_{margin}$$

where $F_{nv}$ is the non-volatile data region (configuration, logs, calibration). A single-slot scheme with a staging area in external flash changes the factor of 2 but needs a trusted way to apply and verify the update. Differential (delta) updates reduce transfer size but still need space to reconstruct the new image.

**Interrupt stack (Cortex-M style nesting):**

$$S_{ISR} = \sum_{k=1}^{n} \left(S_{frame,k} + S_{handler,k}\right)$$

where $n$ is the maximum number of preemption levels that can be active at once, $S_{frame}$ the hardware exception frame (on Arm Cortex-M: 8 words = 32 bytes for the basic frame, 26 words = 104 bytes when a floating-point context is stacked), and $S_{handler}$ the worst-case stack used by the handler code.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Example SRAM and flash budgets">
<title>Memory Budget Examples (svg_diagram)</title>
<rect x="0" y="0" width="640" height="340" fill="#ffffff" />
<text x="320" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Memory Budget Examples (svg_diagram)</text>
<text x="56" y="56" font-family="sans-serif" font-size="13" font-weight="bold">SRAM budget, 96 KB example</text>
<rect x="56" y="70" width="44" height="70" fill="#f3e8fd" stroke="#6a2c91" />
<text x="78" y="100" font-family="sans-serif" font-size="10" text-anchor="middle">.data</text>
<text x="78" y="116" font-family="sans-serif" font-size="10" text-anchor="middle">8 KB</text>
<rect x="100" y="70" width="132" height="70" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="166" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">.bss (zeroed globals)</text>
<text x="166" y="116" font-family="sans-serif" font-size="11" text-anchor="middle">24 KB</text>
<rect x="232" y="70" width="132" height="70" fill="#fff4e0" stroke="#b36b00" />
<text x="298" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">Pools / arenas / heap</text>
<text x="298" y="116" font-family="sans-serif" font-size="11" text-anchor="middle">24 KB</text>
<rect x="364" y="70" width="66" height="70" fill="#fde8e8" stroke="#a11d1d" />
<text x="397" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">Stacks</text>
<text x="397" y="116" font-family="sans-serif" font-size="11" text-anchor="middle">12 KB</text>
<rect x="430" y="70" width="88" height="70" fill="#e6f4ea" stroke="#1e7a3c" />
<text x="474" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">DMA buffers</text>
<text x="474" y="116" font-family="sans-serif" font-size="11" text-anchor="middle">16 KB</text>
<rect x="518" y="70" width="66" height="70" fill="#ffffff" stroke="#888" stroke-dasharray="6 4" />
<text x="551" y="100" font-family="sans-serif" font-size="11" text-anchor="middle">Margin</text>
<text x="551" y="116" font-family="sans-serif" font-size="11" text-anchor="middle">12 KB</text>
<text x="56" y="186" font-family="sans-serif" font-size="13" font-weight="bold">Flash budget with A/B updates, 512 KB example</text>
<rect x="56" y="200" width="32" height="70" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="72" y="233" font-family="sans-serif" font-size="9" text-anchor="middle">Boot</text>
<text x="72" y="247" font-family="sans-serif" font-size="9" text-anchor="middle">32</text>
<rect x="88" y="200" width="224" height="70" fill="#e6f4ea" stroke="#1e7a3c" />
<text x="200" y="233" font-family="sans-serif" font-size="12" text-anchor="middle">App slot A</text>
<text x="200" y="249" font-family="sans-serif" font-size="11" text-anchor="middle">224 KB</text>
<rect x="312" y="200" width="224" height="70" fill="#fff4e0" stroke="#b36b00" />
<text x="424" y="233" font-family="sans-serif" font-size="12" text-anchor="middle">App slot B</text>
<text x="424" y="249" font-family="sans-serif" font-size="11" text-anchor="middle">224 KB</text>
<rect x="536" y="200" width="32" height="70" fill="#f3e8fd" stroke="#6a2c91" />
<text x="552" y="233" font-family="sans-serif" font-size="9" text-anchor="middle">NV</text>
<text x="552" y="247" font-family="sans-serif" font-size="9" text-anchor="middle">32</text>
<text x="320" y="306" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">Illustrative sizes. Boot and NV segments are in KB. Margin covers growth and unmeasured worst cases.</text>
</svg>

#### 2.2 Budgeting Process

1. **Establish inventory:** list every memory consumer (modules, tasks, buffers, protocol stacks, file systems).
2. **Assign budgets** per module with an owner, and track them against the linker map each build.
3. **Measure:** use the map file for static memory, stack painting or analysis for stacks, and runtime counters for pools and heaps.
4. **Enforce:** fail the build when sections exceed limits (linker region overflow, a CI size check script, stack-usage warnings).
5. **Keep margin:** reserve headroom (commonly 10 to 25 percent, depending on maturity and risk) for growth, late requirements, and unmeasured worst cases. The right figure depends on how well worst cases are bounded.
6. **Re-measure after every significant change,** since compiler upgrades, optimization flags, and library updates all shift the footprint.

---

### Part 3: Static Allocation and Placement

#### 3.1 Choosing Where Data Lives

```mermaid
flowchart TD
    A["Need memory for an object or buffer"] --> B{"Size and lifetime known at compile time?"}
    B -- "Yes" --> C["Static or global allocation, const when read-only"]
    B -- "No" --> D{"Fixed-size objects with varying count?"}
    D -- "Yes" --> E["Fixed-block pool with bounded capacity"]
    D -- "No" --> F{"Objects share a phase lifetime, freed together?"}
    F -- "Yes" --> G["Arena or bump allocator, reset per phase"]
    F -- "No" --> H{"Variable sizes truly required?"}
    H -- "Yes" --> I["Deterministic allocator such as TLSF, bounded use, defined failure path"]
    H -- "No" --> J["Redesign: fixed maximum sizes or ring buffers"]
    C --> K["Record in memory budget"]
    E --> K
    G --> K
    I --> K
    J --> K
```

#### 3.2 Linker Script Techniques

**Reserve stack and heap space at link time** so that overflow of the RAM region becomes a link error rather than a runtime failure:

```text
_Min_Stack_Size = 0x1000;     /* 4 KB reserved for the main/ISR stack */
_Min_Heap_Size  = 0x0000;     /* 0: no heap. Set a size only if dynamic allocation is used */

MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 96K
}

SECTIONS
{
  /* ... .text, .rodata, .data, .bss as usual ... */

  .noinit (NOLOAD) :            /* survives a software reset: not zeroed, not initialized */
  {
    . = ALIGN(4);
    *(.noinit*)
    . = ALIGN(4);
  } > RAM

  .dma_buffers (NOLOAD) :       /* buffers that must sit in DMA-reachable, aligned RAM */
  {
    . = ALIGN(32);
    *(.dma_buffers*)
    . = ALIGN(32);
  } > RAM

  ._user_heap_stack (NOLOAD) :  /* fails the link if static data plus reserve exceed RAM */
  {
    . = ALIGN(8);
    . = . + _Min_Heap_Size;
    . = . + _Min_Stack_Size;
    . = ALIGN(8);
  } > RAM
}
```

Addresses, sizes, and region names are device-specific. Some devices have several RAM banks, and only some are reachable by DMA or are cacheable.

**Place specific objects in specific sections** with compiler attributes:

```c
#include <stdint.h>

__attribute__((section(".noinit")))      static uint32_t boot_flags;      /* retained across reset */
__attribute__((section(".dma_buffers"), aligned(32))) static uint8_t adc_buf[512];
```

#### 3.3 Retained Data Across Resets

A variable in `.noinit` keeps its contents across a warm reset but holds arbitrary values after power-on, so validate it with a magic number and checksum before trusting it.

```c
#include <stddef.h>
#include <stdint.h>
#include <string.h>

extern uint32_t crc32(const uint8_t *data, size_t len);   /* any CRC-32 implementation */

typedef struct {
    uint32_t magic;
    uint32_t reset_count;
    uint32_t last_fault_code;
    uint32_t crc;                       /* must be the last field */
} retained_t;

#define RETAINED_MAGIC 0xC0FFEE42UL

__attribute__((section(".noinit"))) static retained_t retained;

static void retained_seal(void)
{
    retained.crc = crc32((const uint8_t *)&retained, offsetof(retained_t, crc));
}

void retained_init(void)
{
    uint32_t expect = crc32((const uint8_t *)&retained, offsetof(retained_t, crc));
    if ((retained.magic != RETAINED_MAGIC) || (retained.crc != expect)) {
        memset(&retained, 0, sizeof retained);           /* cold start or corruption */
        retained.magic = RETAINED_MAGIC;
    }
    retained.reset_count++;
    retained_seal();
}
```

This pattern is useful for reset counters, last-fault codes, and bootloader handshakes.

#### 3.4 Reducing Static RAM Use

- Declare read-only tables, strings, and configuration `const`.
- Share buffers between modules that never run at the same time (for example, a union or a common scratch buffer guarded by ownership rules).
- Size buffers from measured worst-case message lengths, not from habit.
- Replace large lookup tables with computation when flash or RAM is tighter than CPU time, or the reverse, depending on which resource is scarce.
- Keep per-task and per-module statics small, and audit the map file for unexpectedly large symbols (`arm-none-eabi-nm --size-sort -S firmware.elf`).

---

### Part 4: Stack Management

#### 4.1 Why Stack Problems Are Dangerous

The stack grows toward other data. An overflow often silently corrupts adjacent variables (commonly `.bss` or another task's data), which causes failures far from the cause and that may appear only under rare call paths or interrupt timing.

#### 4.2 Sizing and Analysis

| Method | Description | Limits |
| --- | --- | --- |
| **Compiler reports** | `-fstack-usage` produces per-function frame sizes. `-Wstack-usage=N` and `-Wframe-larger-than=N` warn on large frames. `-Wvla` warns on variable-length arrays | Frame size only, not whole-program depth |
| **Call-graph analysis** | Combine frame sizes with the call graph to compute the worst-case depth (specialized tools exist) | Indirect calls (function pointers, virtual functions), recursion, and library code need extra information |
| **Stack painting (watermarking)** | Fill the stack with a known pattern at startup and later find the high-water mark | Finds only paths exercised during testing |
| **Runtime guard** | Memory Protection Unit (MPU) guard region, stack-limit registers (available on some cores), or canary words | Detects overflow but does not bound it beforehand |
| **RTOS tools** | Per-task high-water mark APIs (for example, `uxTaskGetStackHighWaterMark` in FreeRTOS) | Measurement-based |

**Rules that shrink and bound stack use:** avoid recursion, avoid variable-length arrays and `alloca`, keep large arrays out of local scope (make them static or pool-allocated), pass large objects by pointer, limit call depth, and be careful with printf-style functions, which can use kilobytes of stack in some C libraries.

#### 4.3 Stack Painting and High-Water Mark

```c
#include <stdint.h>

#define STACK_FILL_WORD 0xA5A5A5A5UL

extern uint32_t _sstack;        /* lowest address of the stack region (linker script symbol) */
extern uint32_t _estack;        /* highest address, initial stack pointer */

/* Call very early, before deep call chains. Leaves a small gap below the current SP. */
void stack_paint(void)
{
    uint32_t *sp = (uint32_t *)__get_MSP();
    for (uint32_t *p = &_sstack; p < (sp - 16); p++) { *p = STACK_FILL_WORD; }
}

/* Minimum free stack observed so far, in bytes */
uint32_t stack_min_free_bytes(void)
{
    const uint32_t *p = &_sstack;
    while ((p < &_estack) && (*p == STACK_FILL_WORD)) { p++; }
    return (uint32_t)((uintptr_t)p - (uintptr_t)&_sstack);
}
```

Symbol names are conventions, so define them in your own linker script. Report the high-water mark through diagnostics, and treat a value below a threshold (for example, 25 percent of the stack) as a defect to investigate.

#### 4.4 MPU Stack Guard (Arm Cortex-M with MPU, CMSIS helper macros)

The Memory Protection Unit (MPU) is hardware that restricts which addresses code may access. A small no-access region placed just below the stack turns an overflow into an immediate fault, which a handler can log.

```c
/* Requires CMSIS mpu_armv7.h (macro names and signatures vary between CMSIS versions) */
extern uint32_t _sstack;        /* 32-byte aligned lowest stack address */

void mpu_stack_guard_init(void)
{
    ARM_MPU_Disable();

    /* Region 0: 32-byte no-access guard at the bottom of the stack region */
    ARM_MPU_SetRegion(
        ARM_MPU_RBAR(0U, (uint32_t)&_sstack),
        ARM_MPU_RASR(1U,                     /* execute never */
                     ARM_MPU_AP_NONE,        /* no access, even for privileged code */
                     0U, 0U, 1U, 0U,         /* type ext, shareable, cacheable, bufferable */
                     0U,                     /* sub-region disable */
                     ARM_MPU_REGION_SIZE_32B));

    SCB->SHCSR |= SCB_SHCSR_MEMFAULTENA_Msk;              /* route violations to MemManage fault */
    ARM_MPU_Enable(MPU_CTRL_PRIVDEFENA_Msk);              /* default map for privileged code */
}
```

The guard must be aligned to its size, and stack overflow must actually hit the guard. A large frame can skip over a small guard, so combine the guard with frame-size warnings. Cortex-M0/M0+ parts may lack an MPU, and other architectures use different mechanisms.

#### 4.5 Placing the Stack to Fail Safely

If the stack sits at the top of RAM and grows down into `.bss`, an overflow corrupts data silently. Placing the stack at the bottom of RAM (below `.data` and `.bss`) means an overflow runs off the end of RAM and raises a bus or memory fault instead. Some build setups provide tooling that performs this rearrangement (for example, a linker wrapper that reorders the layout), and on cores with MPU support a guard region achieves a similar effect.

---

### Part 5: Dynamic Allocation Strategies

#### 5.1 Problems with General-Purpose Heaps

| Problem | Description |
| --- | --- |
| **External fragmentation** | Free memory is split into pieces too small for a request even though the total is sufficient |
| **Internal fragmentation** | Allocators round up sizes or add headers, wasting space inside blocks |
| **Non-deterministic time** | Search cost depends on heap state, which is unacceptable in hard real-time paths |
| **Failure at runtime** | `NULL` returns often occur after months in the field, along paths that were never tested |
| **Leaks and double frees** | Gradual exhaustion or heap corruption |
| **Thread and ISR safety** | Standard `malloc` may not be safe from interrupts, and locking adds latency |

A simple metric for external fragmentation:

$$F_{ext} = 1 - \frac{L_{largest\ free}}{S_{total\ free}}$$

A value near 0 means free memory is contiguous. A value near 1 means it is badly fragmented.

#### 5.2 Allocation Strategies Compared

| Strategy | Time | Fragmentation | Typical Use | Limits |
| --- | --- | --- | --- | --- |
| **Static allocation** | None at runtime | None | Default for everything whose size is known | Fixed at compile time |
| **Fixed-block pool** | O(1) | None (internal only) | Messages, events, packet buffers | One size per pool |
| **Arena / bump allocator** | O(1) | None | Phase-based or per-request scratch memory, freed all at once | No individual free |
| **Stack-like (LIFO) allocator** | O(1) | None | Nested scoped allocations | Strict free order |
| **Buddy allocator** | O(log n) | Internal (power-of-two sizes) | Medium-sized variable blocks | Wasteful for odd sizes |
| **TLSF (two-level segregated fit)** | O(1) | Low in practice | General variable-size allocation with bounded time | More code and metadata |
| **Standard `malloc`/`free`** | Variable | Can be significant | Non-critical, init-time use | Non-deterministic, implementation-specific |

**Sizing a pool with Little's law:** the average number of blocks in use equals arrival rate times holding time.

$$N_{in\ use} = \lambda \cdot T_{hold}, \qquad N_{pool} = \left\lceil \lambda_{peak} \cdot T_{hold,max} \right\rceil + N_{margin}$$

Example: a peak of 200 messages per second, each held for at most 50 ms, needs $200 \times 0.05 = 10$ blocks at peak, so a pool of 16 leaves margin for bursts. Verify with measurement and handle exhaustion explicitly (drop, back-pressure, or fault).

#### 5.3 Arena (Bump) Allocator

```c
#include <stddef.h>
#include <stdint.h>

typedef struct {
    uint8_t *base;
    size_t   size;
    size_t   used;
} arena_t;

void arena_init(arena_t *a, void *mem, size_t size)
{
    a->base = (uint8_t *)mem;
    a->size = size;
    a->used = 0U;
}

/* `align` must be a power of two. Returns NULL when the arena is exhausted. */
void *arena_alloc(arena_t *a, size_t n, size_t align)
{
    uintptr_t cur     = (uintptr_t)a->base + a->used;
    uintptr_t aligned = (cur + (align - 1U)) & ~((uintptr_t)align - 1U);
    size_t    new_used = (size_t)(aligned - (uintptr_t)a->base) + n;

    if ((new_used < n) || (new_used > a->size)) {       /* overflow or out of space */
        return NULL;
    }
    a->used = new_used;
    return (void *)aligned;
}

void arena_reset(arena_t *a) { a->used = 0U; }          /* frees everything at once */
```

An arena suits work with a natural end-of-phase: parsing one message, building one response, or one control cycle's scratch data.

#### 5.4 Fixed-Block Pool with Index Handles and Double-Free Detection

Using indices instead of raw pointers makes validation easy and keeps handles small.

```c
#include <stdbool.h>
#include <stdint.h>

extern uint32_t irq_save(void);             /* disable interrupts, return previous state */
extern void     irq_restore(uint32_t s);    /* restore previous interrupt state */

#define POOL_N    16U
#define POOL_NONE 0xFFU

typedef struct { uint8_t payload[24]; } msg_t;

typedef struct {
    msg_t   items[POOL_N];
    uint8_t next_free[POOL_N];              /* free list linked by index */
    uint8_t in_use[POOL_N];
    uint8_t head;                           /* first free index, or POOL_NONE */
    uint8_t free_count;
    uint8_t min_free;                       /* high-water mark of usage */
} msg_pool_t;

void pool_init(msg_pool_t *p)
{
    for (uint8_t i = 0U; i < POOL_N; i++) {
        p->next_free[i] = ((uint8_t)(i + 1U) < POOL_N) ? (uint8_t)(i + 1U) : POOL_NONE;
        p->in_use[i] = 0U;
    }
    p->head = 0U;
    p->free_count = POOL_N;
    p->min_free = POOL_N;
}

int pool_alloc(msg_pool_t *p)               /* returns an index, or -1 when exhausted */
{
    int idx = -1;
    uint32_t s = irq_save();
    if (p->head != POOL_NONE) {
        idx = (int)p->head;
        p->head = p->next_free[idx];
        p->in_use[idx] = 1U;
        p->free_count--;
        if (p->free_count < p->min_free) { p->min_free = p->free_count; }
    }
    irq_restore(s);
    return idx;
}

bool pool_free(msg_pool_t *p, uint8_t idx)  /* false on invalid index or double free */
{
    bool ok = false;
    uint32_t s = irq_save();
    if ((idx < POOL_N) && (p->in_use[idx] != 0U)) {
        p->in_use[idx] = 0U;
        p->next_free[idx] = p->head;
        p->head = idx;
        p->free_count++;
        ok = true;
    }
    irq_restore(s);
    return ok;
}
```

Both operations take constant time, cannot fragment, detect misuse, and report the minimum free count (`min_free`), which feeds telemetry and helps right-size the pool. Decide what callers do on exhaustion, and count occurrences.

#### 5.4 Catching Accidental Heap Use

Stub out the C library's heap growth hook so any stray `malloc` fails loudly during development instead of silently consuming RAM (this applies to newlib-style libraries; other C libraries use different hooks):

```c
#include <errno.h>

void *_sbrk(int incr)
{
    (void)incr;
    errno = ENOMEM;
    return (void *)-1;          /* every malloc() now fails immediately */
}
```

Complement this with inspection of the link map or symbol table (for example, searching for `malloc` and `free` symbols) and a linker `--wrap` option to trap calls. Library functions that allocate implicitly (some printf variants, locale handling, and file I/O) are frequent surprises.

#### 5.5 C++ Considerations

```cpp
#include <cstdint>
#include <new>

struct Sensor {
    explicit Sensor(int channel) : channel_(channel) {}
    ~Sensor() {}
    int channel_;
};

alignas(Sensor) static std::uint8_t sensor_storage[sizeof(Sensor)];

void create_sensor()
{
    Sensor *s = new (sensor_storage) Sensor(3);   // placement new: no heap allocation
    // ... use s ...
    s->~Sensor();                                 // explicit destructor call
}
```

Additional C++ guidance: avoid `std::vector`, `std::string`, `std::map`, `std::function`, and `std::shared_ptr` in steady-state code because they allocate implicitly. Prefer `std::array`, fixed-capacity containers (for example, from the Embedded Template Library), and placement new into static storage. If the toolchain supports polymorphic memory resources (C++17), a monotonic buffer resource over a static buffer provides arena behavior for standard containers. Replace global `operator new`/`operator delete` so allocation goes to a known allocator or traps.

---

### Part 6: Reducing Code and Data Footprint

#### 6.1 Compiler and Linker Options

| Option | Effect |
| --- | --- |
| `-Os` | Optimize for size (measure against `-O2`, since results vary by code and target) |
| `-ffunction-sections -fdata-sections` with `-Wl,--gc-sections` | Discard unused functions and data |
| `-flto` | Link-time optimization, can reduce size and inline across files (test carefully) |
| `-fno-exceptions -fno-rtti` (C++) | Removes unwinding tables and type information |
| `-fshort-enums` | Smaller enums (changes the ABI, so use consistently and deliberately) |
| `--specs=nano.specs` (newlib-nano) | Smaller C library, limited `printf` features (floating-point printf needs an explicit linker option) |
| `-mthumb` (Arm) | Compact instruction encoding |
| `-fstack-usage`, `-Wstack-usage=N` | Stack reporting and warnings |
| `-Wl,-Map=firmware.map` | Produces the map file used for budget tracking |

#### 6.2 Data Layout

Field order affects padding. Reordering by descending size often reduces `sizeof`.

```c
#include <stdint.h>

struct Padded {          /* typically 12 bytes on a 32-bit target */
    uint8_t  a;
    uint32_t b;
    uint8_t  c;
};

struct Reordered {       /* typically 8 bytes */
    uint32_t b;
    uint8_t  a;
    uint8_t  c;
};

_Static_assert(sizeof(struct Reordered) == 8U, "unexpected layout");   /* catch layout drift */
```

Use `_Static_assert` (or `static_assert` in C++) on sizes of structures that cross interfaces or occupy large arrays. Avoid `packed` structures for general data, since unaligned accesses can be slow or fault on some cores. For wire formats, serialize field by field instead.

#### 6.3 Other Footprint Techniques

- **Numeric types:** use the narrowest type that preserves range and precision. Replace floating point with fixed-point where an FPU is absent, which also removes the floating-point emulation library. Avoid accidental `double` promotions (write `1.0f`).
- **Formatting:** `printf` family functions are large. Use lightweight formatters, binary log formats, or table-driven text, and consider deferred-formatting loggers that store compact message identifiers.
- **Strings:** deduplicate and abbreviate, keep them in flash, and consider storing error codes instead of messages on the device.
- **Compression:** compress large assets or rarely used code, and decompress into a buffer or stream on demand. Account for the decompressor's code and RAM cost and the extra latency.
- **Execute-in-place (XIP):** run code from external flash through a cache, which saves internal flash but changes timing determinism.
- **Overlays and modular loading:** load rarely used code on demand (increases complexity, use sparingly).
- **Library audit:** inspect the map file for large third-party components and check whether configuration options disable unused features.

---

### Part 7: Non-Volatile Memory Management

#### 7.1 Flash Characteristics and Constraints

| Constraint | Consequence |
| --- | --- |
| Erase in pages or sectors (often 2 KB to 128 KB), program in words or smaller units | Updating a small value requires rewriting or relocating a larger unit |
| Bits can only be programmed from 1 to 0 without erasing | Appending records is cheaper than rewriting in place |
| Finite program/erase cycles | Spread writes across the region (wear leveling) |
| Erase and program stall the flash bank on some devices | Code executing from the same bank may stall, so critical code may need to run from RAM or another bank |
| Power loss during erase or program leaves partial data | Design for atomic, recoverable updates |
| Program granularity and alignment rules | Follow the device's write size (for example, 32-bit, 64-bit, or 128-bit words, possibly with ECC granularity) |

**Endurance estimate with ideal wear leveling (ignores erase overhead):**

$$T_{life} \approx \frac{N_{PE} \cdot S_{region}}{S_{record} \cdot f_{write}}$$

where $N_{PE}$ is the rated program/erase cycles, $S_{region}$ the region size, $S_{record}$ the record size, and $f_{write}$ the write rate. Example: 10,000 cycles, a 16 KB region, 64-byte records, one write per minute gives $10000 \times (16384 / 64) = 2{,}560{,}000$ records, about 4.9 years at one write per minute. Real lifetimes depend on the wear-leveling method, erase overhead, temperature, and data retention needs.

#### 7.2 Power-Fail-Safe Configuration Store (Two Slots)

Write the new version to the slot that is *not* currently valid, verify it, and only then rely on it. A power loss at any point leaves the previous valid slot intact. A sequence number identifies the newest valid slot, and a CRC detects partial writes.

```c
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>

extern uint32_t crc32(const uint8_t *data, size_t len);
extern void flash_read(uint32_t addr, void *dst, size_t len);
extern bool flash_erase_page(uint32_t addr);
extern bool flash_write(uint32_t addr, const void *src, size_t len);  /* honors device write granularity */

#define SLOT_A 0x0807E000UL                 /* example addresses, each slot is one erase page */
#define SLOT_B 0x0807F000UL

typedef struct {
    uint32_t magic;
    uint32_t seq;                           /* increases with every save */
    uint8_t  data[52];
    uint32_t crc;                           /* must be last: covers all earlier fields */
} cfg_record_t;                             /* 64 bytes */

#define CFG_MAGIC 0x43464731UL

static bool record_valid(const cfg_record_t *r)
{
    return (r->magic == CFG_MAGIC) &&
           (r->crc == crc32((const uint8_t *)r, offsetof(cfg_record_t, crc)));
}

/* Loads the newest valid record. Returns false if neither slot is valid. */
bool cfg_load(cfg_record_t *out, uint32_t *active_slot)
{
    cfg_record_t a, b;
    flash_read(SLOT_A, &a, sizeof a);
    flash_read(SLOT_B, &b, sizeof b);
    bool va = record_valid(&a);
    bool vb = record_valid(&b);

    if (va && vb) {
        bool a_newer = ((int32_t)(a.seq - b.seq) > 0);      /* wrap-safe comparison */
        *out = a_newer ? a : b;
        *active_slot = a_newer ? SLOT_A : SLOT_B;
        return true;
    }
    if (va) { *out = a; *active_slot = SLOT_A; return true; }
    if (vb) { *out = b; *active_slot = SLOT_B; return true; }
    return false;
}

/* Saves `rec` into the inactive slot. On success, updates *active_slot. */
bool cfg_save(cfg_record_t *rec, uint32_t cur_seq, uint32_t *active_slot)
{
    uint32_t target = (*active_slot == SLOT_A) ? SLOT_B : SLOT_A;

    rec->magic = CFG_MAGIC;
    rec->seq   = cur_seq + 1U;
    rec->crc   = crc32((const uint8_t *)rec, offsetof(cfg_record_t, crc));

    if (!flash_erase_page(target))          { return false; }
    if (!flash_write(target, rec, sizeof *rec)) { return false; }

    cfg_record_t check;
    flash_read(target, &check, sizeof check);
    if (memcmp(&check, rec, sizeof check) != 0) { return false; }   /* read-back verify */

    *active_slot = target;
    return true;
}
```

For larger or frequently written data, use established flash file systems or key-value stores with wear leveling and power-loss resilience, or an FRAM/EEPROM device for counters that change often. Keep the number of erase cycles in mind for any log written at runtime.

---

### Part 8: DMA, Caches, and Memory Regions

**DMA (Direct Memory Access)** moves data between peripherals and memory without the CPU. **Caches** keep copies of recently used memory close to the CPU. Combining the two on devices with a data cache (for example, Cortex-M7 class) creates coherency hazards.

| Hazard | Cause | Remedy |
| --- | --- | --- |
| DMA cannot reach the buffer | Buffer placed in a RAM bank not connected to the DMA master (some TCM or core-coupled RAM) | Place DMA buffers in DMA-accessible regions via the linker script |
| CPU reads stale data after DMA receive | Cache holds old copy of the buffer | Invalidate the cache lines before reading |
| DMA sends stale data | CPU wrote to the cache but not to memory | Clean (write back) the cache lines before starting DMA transmit |
| Partial cache-line corruption | Buffer shares a cache line with other variables, so invalidate discards neighboring data | Align buffers and sizes to the cache-line size (commonly 32 bytes) |
| Compiler reorders or caches buffer reads | Buffer or flags not treated as changing | Use `volatile` for flags, memory barriers where needed |
| Race on buffer ownership | CPU and DMA access the same buffer | Use explicit ownership states and double buffering |

```c
#include <stddef.h>
#include <stdint.h>

#define CACHE_LINE 32U

__attribute__((section(".dma_buffers"), aligned(CACHE_LINE)))
static uint8_t rx_buf[256];                     /* size is a multiple of the cache line */

extern void process(const uint8_t *data, size_t len);

void dma_rx_complete_handler(void)              /* called when the receive transfer finishes */
{
    SCB_InvalidateDCache_by_Addr((uint32_t *)rx_buf, (int32_t)sizeof rx_buf);
    process(rx_buf, sizeof rx_buf);
}

void dma_tx_start(const uint8_t *buf, size_t len)   /* buf should be line-aligned and sized */
{
    SCB_CleanDCache_by_Addr((uint32_t *)buf, (int32_t)len);
    /* start the DMA transfer here */
}
```

The CMSIS function signatures differ slightly between CMSIS versions, so adjust the casts to your headers. An alternative that avoids maintenance calls is to configure an MPU region for the DMA buffers as non-cacheable. Also keep DMA buffer lifetimes static or pool-managed so a transfer never targets a stack frame that has gone out of scope.

---

### Part 9: Runtime Protection and Diagnostics

| Mechanism | Purpose | Notes |
| --- | --- | --- |
| **MPU regions** | Stack guard, read-only code and constants, non-executable data, task isolation | Gives fault on illegal access |
| **Stack canaries** | Detect overwrite past a buffer or frame | Compiler support varies on bare metal and needs a guard variable and a failure handler |
| **Heap integrity checks** | Detect corruption via guard bytes or checksums | Adds overhead |
| **Startup memory tests** | Detect stuck bits and coupling faults before use | For example, a march test over RAM, before initialization and with ECC considered |
| **ECC (error-correcting code) on RAM/flash** | Correct single-bit errors, detect double-bit errors | Available on some devices, and the fault handler must react to uncorrectable errors |
| **Fault handlers** | Capture program counter, fault status registers, and stack pointer at HardFault, MemManage, and BusFault | On Cortex-M, the fault status registers identify the cause (for example, an instruction or data access violation) |
| **Usage counters** | Track minimum free stack, minimum free pool blocks, peak heap use, allocation failures | Export as telemetry |
| **Watchdog** | Recover from lockups caused by memory faults | Refresh only when health checks pass |
| **Memory map invariants** | Linker assertions, size checks in CI | Catch regressions before release |

**RTOS memory facilities (examples):**

| RTOS | Static Allocation Support | Stack Monitoring |
| --- | --- | --- |
| FreeRTOS | `xTaskCreateStatic` and related static-creation APIs (enable with `configSUPPORT_STATIC_ALLOCATION`), several example heap implementations of differing behavior | `uxTaskGetStackHighWaterMark`, optional overflow hooks |
| Zephyr | Compile-time thread stacks (`K_THREAD_STACK_DEFINE`), memory slabs (`k_mem_slab`), and heaps with configurable sizes | Thread stack analysis and optional stack sentinels |

```c
/* FreeRTOS: a task whose control block and stack are statically allocated */
#include "FreeRTOS.h"
#include "task.h"

#define CONTROL_STACK_WORDS 256U                   /* stack depth is in words (4 bytes on Cortex-M) */

static StaticTask_t control_tcb;
static StackType_t  control_stack[CONTROL_STACK_WORDS];

static void control_task(void *arg)
{
    (void)arg;
    for (;;) {
        /* control work ... */
        UBaseType_t free_words = uxTaskGetStackHighWaterMark(NULL);   /* minimum free ever */
        (void)free_words;                                             /* report via telemetry */
        vTaskDelay(pdMS_TO_TICKS(10));
    }
}

void create_tasks(void)
{
    (void)xTaskCreateStatic(control_task, "ctl", CONTROL_STACK_WORDS,
                            NULL, 3, control_stack, &control_tcb);
}
```

With static allocation enabled, the application must also provide the memory for the idle (and timer) task through the documented callback functions.

---

### Part 10: Standards and Safety Considerations

Safety and high-integrity standards frequently restrict dynamic memory, because its behavior is difficult to bound and verify.

| Source | Typical Position (verify exact wording and current edition) |
| --- | --- |
| MISRA C:2012 | Directive 4.12 prohibits dynamic memory allocation, and Rule 21.3 prohibits the `<stdlib.h>` allocation and deallocation functions |
| NASA/JPL "Power of Ten" rules | Do not use dynamic memory allocation after initialization |
| IEC 61508 (software) | Recommends avoiding or controlling dynamic objects and variables, with stronger restrictions at higher safety integrity levels |
| ISO 26262 (software unit design) | Recommends no dynamic objects or variables, or else online checks during their creation |
| CERT C | Rules on proper allocation, bounds, and freeing where dynamic memory is used |

Practical implications: adopt static allocation and pools by default, document any exception with an analysis of worst-case usage and failure handling, run static analysis for memory errors, and keep evidence (map files, stack analyses, test results) in the safety case.

---

### Part 11: Industry 4.0 and Edge Device Considerations

| Area | Practice |
| --- | --- |
| **Over-the-air (OTA) updates** | Budget flash for two images or a staging area, verify signatures and integrity before activation, and plan rollback |
| **Long uptime** | Track heap and pool high-water marks and allocation-failure counters, run soak tests that exercise error paths, and log free-memory telemetry to detect slow leaks in the field |
| **Logging** | Use RAM ring buffers with bounded size and persist only essential records to flash with rate limits to protect endurance |
| **Connectivity stacks** | Network and TLS stacks have large, variable buffer needs. Configure maximum connection counts and buffer sizes explicitly and budget them |
| **Condition monitoring and analytics** | Bound the sample buffers for windowed processing (for example, FFT frames) and use double buffering with DMA |
| **Embedded Linux gateways** | Memory is managed by the OS (see below) |

**Embedded Linux memory controls:**

```bash
free -m                                # overall memory and swap use
grep -E 'MemAvailable|Slab|Shmem' /proc/meminfo
cat /proc/<pid>/status | grep -E 'VmRSS|VmHWM'   # resident and peak resident memory of a process
```

```ini
# systemd service limiting a container or application's memory
[Service]
MemoryHigh=48M
MemoryMax=64M
OOMScoreAdjust=-500
```

Additional Linux guidance: avoid swap on flash storage (wear and latency), place volatile data in `tmpfs` with bounded size, use cgroup limits to contain leaks, consider compressed RAM swap where appropriate, use `mlockall()` for real-time processes to avoid page faults in latency-critical loops, and decide deliberately how out-of-memory conditions are handled (the kernel's out-of-memory killer may terminate a critical process unless protected and supervised by a watchdog or service manager).

---

### Common Pitfalls

1. **Stack overflow from unmeasured worst cases,** such as a rare error path, deep interrupt nesting, or a large local buffer.
2. **Hidden heap use** through library calls, `printf` variants, or C++ containers, found late in the project.
3. **Copying constants into RAM** by omitting `const`, or by using `static` arrays with initializers where `const` tables suffice.
4. **DMA buffers in the wrong RAM bank, misaligned, or left unsynchronized with the data cache.**
5. **Trusting `.noinit` or retained data without validation** after power-on.
6. **Writing flash in place or without power-fail protection,** leading to corrupted configuration after a brownout.
7. **Ignoring flash endurance** for frequently updated counters and logs.
8. **No margin:** running at 95 percent of RAM, leaving no space for growth or unexpected input.
9. **Pools with no exhaustion policy,** so a burst leads to undefined behavior instead of a counted, handled drop.
10. **Relying only on average-case measurements.** Memory faults occur at the worst case.
11. **Assuming compiler or library updates keep the footprint constant.** Track sizes in CI.
12. **Sharing buffers between contexts** (ISR, tasks, DMA) without explicit ownership rules.

---

### Design Checklist

| Item | Question |
| --- | --- |
| Budget | Is there a per-module RAM and flash budget tracked from the map file in CI? |
| Static first | Is everything with a known size statically allocated and `const` where possible? |
| Dynamic policy | Is dynamic allocation forbidden, init-only, or confined to a deterministic allocator with a failure path? |
| Stacks | Are stacks sized by analysis plus measurement, with a guard region and high-water telemetry? |
| ISR stack | Does the interrupt stack cover maximum nesting including extended exception frames? |
| Pools | Are pool sizes derived from peak rate and hold time, with an exhaustion policy and counters? |
| Flash | Are non-volatile updates atomic, verified, wear-aware, and recoverable after power loss? |
| DMA and cache | Are buffers in DMA-capable regions, aligned, and coherent (clean or invalidate, or non-cacheable)? |
| Protection | Are MPU regions, fault handlers, and memory tests in place and exercised? |
| OTA | Does flash hold both images (or a verified staging scheme), and is rollback tested? |
| Field telemetry | Are minimum free stack, pool, and heap values reported from deployed devices? |
| Standards | Are deviations from the applicable coding and safety standards documented and justified? |

---

**Conclusion**

Managing memory under resource constraints means treating RAM, flash, and stack space as budgeted, measured, and protected resources instead of assuming they are unlimited. The strongest defaults are static allocation, `const` data in flash, bounded buffers, fixed-block pools, and arenas, with deterministic allocators only where variable sizes are unavoidable. Stack safety depends on analysis, measurement, and hardware guards. Non-volatile storage needs atomic, verified, wear-aware update schemes. DMA and caches require careful placement, alignment, and maintenance. Runtime diagnostics (high-water marks, allocation-failure counters, fault handlers, and memory tests) turn memory problems from mysterious field failures into observable, handled events. Standards for safety-related software reinforce these practices by restricting dynamic allocation. Specific sizes, frame layouts, and API signatures in this reference are typical rather than universal, so confirm them against the target device's documentation, the toolchain version, and measurements on real hardware.

**Related Topics**

- Linker scripts and memory map design in depth
- Real-Time Operating System memory models (heap schemes, static kernel objects)
- TLSF and other deterministic allocator designs
- Worst-case stack analysis and call-graph tooling
- Memory Protection Unit configuration and task isolation
- Cache coherency and DMA design on Cortex-M7 and application processors
- Flash file systems, key-value stores, and wear leveling
- Secure bootloaders and dual-bank OTA update design
- RAM testing algorithms and error-correcting code (ECC) handling
- Fault handler analysis: decoding fault status registers
- Memory-safe language approaches (Rust `no_std`, `heapless` collections)
- Linux memory management for edge gateways (cgroups, OOM handling, zram)
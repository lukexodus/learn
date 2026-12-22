## Embedded C and C++ Programming


### Overview

C and C++ are the dominant languages for firmware in Cyber-Physical Systems (CPS) and Industry 4.0 devices. They compile to compact native code, give direct control of memory and hardware registers, run without a heavy runtime, and have mature toolchains for nearly every microcontroller (MCU) and processor architecture.

Embedded programming differs from desktop programming in five ways:

- **Resource constraints:** kilobytes of RAM and flash, limited CPU, strict power budgets.
- **Direct hardware interaction:** memory-mapped peripherals, interrupts, DMA.
- **Determinism:** bounded execution time and response latency.
- **Reliability:** long unattended operation, no operator to restart a crashed process, and often a safety or security role.
- **Cross-development:** code is built on a host and runs on a target, so debugging uses probes, traces, and on-target instrumentation.

**Key Points**

- Treat hardware registers, interrupts, and shared data as special: use `volatile` correctly, protect shared state, and keep ISRs short.
- Prefer static allocation and bounded algorithms. Avoid unbounded heap use in long-running or safety-related firmware.
- Use fixed-width integer types and be explicit about endianness, alignment, and integer promotion.
- C++ can be used with zero or near-zero overhead when exceptions, RTTI, and dynamic allocation are controlled. Templates, `constexpr`, and RAII improve safety without runtime cost.
- Coding standards (MISRA, CERT), static analysis, and host-based unit tests catch defects before hardware is involved.
- Toolchain behavior, sizes, and timings vary by compiler version, optimization level, and target. Verify on the actual build.

---

### Part 1: Language and Toolchain Choices

#### 1.1 C vs. C++ vs. Alternatives

| Aspect | C | C++ | Rust (for context) |
| --- | --- | --- | --- |
| Runtime and footprint | Minimal | Minimal if restricted (no exceptions, no RTTI, no heap) | Small (`no_std`) |
| Abstraction | Functions, structs, macros | Classes, templates, `constexpr`, namespaces | Traits, ownership, generics |
| Memory safety | Manual | Better with RAII and containers, still manual | Compiler-enforced for safe code |
| Toolchain availability | Universal | Very broad, some vendor compilers lag on recent standards | Growing, not universal |
| Safety-certified compilers and libraries | Widely available | Available, fewer options | Emerging |
| Typical coding standard | MISRA C, CERT C | MISRA C++, CERT C++ | Project-specific |

Common language standards in practice: C99, C11, and C17 for C; C++14, C++17, and C++20 for C++. Check which standard and library features your toolchain supports for bare-metal targets.

#### 1.2 Cross-Compilation and Build Flow

```mermaid
flowchart LR
    A["Source files .c .cpp .h"] --> B["Preprocessor"]
    B --> C["Compiler: object files .o"]
    S["Startup code and vector table"] --> C
    C --> D["Linker with linker script"]
    L["Libraries: libc, libstdc++, vendor HAL"] --> D
    D --> E["ELF with symbols and debug info"]
    D --> M["Map file: sizes and addresses"]
    E --> F["objcopy: .bin or .hex image"]
    F --> G["Flash programmer or bootloader"]
    E --> H["Debugger: GDB plus probe over SWD or JTAG"]
    G --> I["Target device"]
    H --> I
```

**Typical GCC flags for an Arm Cortex-M4F target (`arm-none-eabi-gcc`):**

```text
-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16
-Os (or -O2) -g3 -Wall -Wextra -Wconversion -Wshadow
-ffunction-sections -fdata-sections -Wl,--gc-sections
--specs=nano.specs -Wl,-Map=firmware.map
```

C++ additions commonly used on bare metal: `-fno-exceptions -fno-rtti -fno-threadsafe-statics` (and `-fno-use-cxa-atexit` when global destructors are not needed). Verify their effect on your runtime library.

**Example: CMake toolchain file for a Cortex-M4F target:**

```cmake
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER   arm-none-eabi-gcc)
set(CMAKE_CXX_COMPILER arm-none-eabi-g++)
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(CPU_FLAGS "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
set(CMAKE_C_FLAGS_INIT   "${CPU_FLAGS} -ffunction-sections -fdata-sections")
set(CMAKE_CXX_FLAGS_INIT "${CPU_FLAGS} -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti -fno-threadsafe-statics")
set(CMAKE_EXE_LINKER_FLAGS_INIT
    "-T${CMAKE_SOURCE_DIR}/link.ld -Wl,--gc-sections --specs=nano.specs -Wl,-Map=firmware.map")
```

**Inspecting size:** `arm-none-eabi-size firmware.elf` reports `text` (code plus constants), `data` (initialized variables, occupying both flash and RAM), and `bss` (zero-initialized variables, RAM only). Use `arm-none-eabi-nm --size-sort -S firmware.elf` to find large symbols and the map file to see what contributed to each section.

---

### Part 2: Memory Model, Startup, and Linker Scripts

#### 2.1 Sections and Memory Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Typical embedded memory layout">
<title>Typical Embedded Memory Layout (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Typical Embedded Memory Layout (svg_diagram)</text>
<text x="160" y="52" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">Flash (non-volatile)</text>
<text x="480" y="52" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle">RAM (volatile)</text>
<rect x="60" y="70" width="200" height="50" fill="#f3e8fd" stroke="#6a2c91" />
<text x="160" y="100" font-family="sans-serif" font-size="12" text-anchor="middle">.data initial values (load image)</text>
<rect x="60" y="120" width="200" height="60" fill="#fff4e0" stroke="#b36b00" />
<text x="160" y="155" font-family="sans-serif" font-size="12" text-anchor="middle">.rodata (constants, tables)</text>
<rect x="60" y="180" width="200" height="90" fill="#e6f4ea" stroke="#1e7a3c" />
<text x="160" y="230" font-family="sans-serif" font-size="12" text-anchor="middle">.text (code)</text>
<rect x="60" y="270" width="200" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="160" y="295" font-family="sans-serif" font-size="12" text-anchor="middle">.isr_vector (vector table)</text>
<text x="160" y="328" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">low address at bottom</text>
<rect x="380" y="70" width="200" height="60" fill="#fde8e8" stroke="#a11d1d" />
<text x="480" y="96" font-family="sans-serif" font-size="12" text-anchor="middle">Stack</text>
<text x="480" y="114" font-family="sans-serif" font-size="11" text-anchor="middle">(grows toward lower addresses)</text>
<rect x="380" y="130" width="200" height="50" fill="#ffffff" stroke="#888" stroke-dasharray="6 4" />
<text x="480" y="160" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#555">free space (guard margin)</text>
<rect x="380" y="180" width="200" height="50" fill="#fff4e0" stroke="#b36b00" />
<text x="480" y="201" font-family="sans-serif" font-size="12" text-anchor="middle">Heap (if used)</text>
<text x="480" y="217" font-family="sans-serif" font-size="11" text-anchor="middle">(grows toward higher addresses)</text>
<rect x="380" y="230" width="200" height="40" fill="#e8f0fe" stroke="#1a4a8a" />
<text x="480" y="255" font-family="sans-serif" font-size="12" text-anchor="middle">.bss (zeroed at startup)</text>
<rect x="380" y="270" width="200" height="40" fill="#f3e8fd" stroke="#6a2c91" />
<text x="480" y="295" font-family="sans-serif" font-size="12" text-anchor="middle">.data (initialized variables)</text>
<polyline points="260,95 320,95 320,290 380,290" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#m1)" />
<text x="326" y="190" font-family="sans-serif" font-size="10" fill="#333">copied</text>
<text x="326" y="203" font-family="sans-serif" font-size="10" fill="#333">at reset</text>
<text x="320" y="360" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#555">Illustrative layout. Real maps depend on the device and linker script.</text>
</svg>

| Section | Contents | Stored In | Initialized By |
| --- | --- | --- | --- |
| `.text` | Machine code | Flash | Programmer |
| `.rodata` | `const` data, string literals | Flash | Programmer |
| `.data` | Initialized globals and statics | Flash image, copied to RAM | Startup code |
| `.bss` | Zero-initialized (or uninitialized) globals and statics | RAM | Startup code zeroes it |
| Stack | Local variables, return addresses, saved registers | RAM | Set up by startup and context switches |
| Heap | `malloc`/`new` allocations | RAM | Allocator |

#### 2.2 Startup Code (Cortex-M Example)

The reset handler runs before `main()`. It must prepare RAM so the C and C++ language guarantees hold (initialized and zero-initialized objects) and run static constructors.

```c
#include <stdint.h>

extern uint32_t _sidata;   /* start of .data load image in flash */
extern uint32_t _sdata;    /* start of .data in RAM */
extern uint32_t _edata;    /* end of .data in RAM */
extern uint32_t _sbss;     /* start of .bss */
extern uint32_t _ebss;     /* end of .bss */
extern void (*__init_array_start[])(void);
extern void (*__init_array_end[])(void);

extern void SystemInit(void);   /* clock setup, FPU enable (vendor-provided) */
extern int  main(void);

void Reset_Handler(void)
{
    const uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;

    while (dst < &_edata) { *dst++ = *src++; }          /* copy .data from flash */
    for (dst = &_sbss; dst < &_ebss; ) { *dst++ = 0U; } /* zero .bss */

    SystemInit();

    for (void (**fn)(void) = __init_array_start; fn < __init_array_end; ++fn) {
        (*fn)();                                        /* C++ static constructors */
    }

    (void)main();
    for (;;) { }                                        /* main must not return */
}
```

Vendors usually provide this file. Understand it anyway, because bugs in startup, clock, or linker setup appear as hard-to-diagnose crashes.

**Example: minimal GNU ld linker script fragment:**

```text
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH

  .text : { *(.text*) *(.rodata*) . = ALIGN(4); } > FLASH

  .init_array : {
    . = ALIGN(4);
    __init_array_start = .;
    KEEP(*(.init_array*))
    __init_array_end = .;
  } > FLASH

  _sidata = LOADADDR(.data);

  .data : {
    . = ALIGN(4); _sdata = .;
    *(.data*)
    . = ALIGN(4); _edata = .;
  } > RAM AT > FLASH

  .bss : {
    . = ALIGN(4); _sbss = .;
    *(.bss*) *(COMMON)
    . = ALIGN(4); _ebss = .;
  } > RAM
}
```

Addresses and sizes above are examples. Use your device's memory map.

---

### Part 3: Hardware Access

#### 3.1 Memory-Mapped Registers and `volatile`

Peripheral registers live at fixed addresses. Reads and writes have side effects (clearing a flag on read, starting a transfer on write), so the compiler must not remove, merge, or reorder them. `volatile` tells the compiler every access is observable.

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    volatile uint32_t MODER;    /* offset 0x00 */
    volatile uint32_t OTYPER;   /* 0x04 */
    volatile uint32_t OSPEEDR;  /* 0x08 */
    volatile uint32_t PUPDR;    /* 0x0C */
    volatile uint32_t IDR;      /* 0x10 (read only) */
    volatile uint32_t ODR;      /* 0x14 */
    volatile uint32_t BSRR;     /* 0x18 (write only: set/reset bits) */
} GPIO_TypeDef;

#define GPIOA_BASE  0x48000000UL                 /* example address, device-specific */
#define GPIOA       ((GPIO_TypeDef *)GPIOA_BASE)

static inline void gpio_pin_output(GPIO_TypeDef *g, uint32_t pin)
{
    uint32_t v = g->MODER;           /* read-modify-write of a shared register */
    v &= ~(3UL << (pin * 2U));
    v |=  (1UL << (pin * 2U));
    g->MODER = v;
}

static inline void gpio_write(GPIO_TypeDef *g, uint32_t pin, bool high)
{
    /* BSRR changes individual bits atomically: no read-modify-write needed */
    g->BSRR = high ? (1UL \<\< pin) : (1UL << (pin + 16U));
}
```

**Guidelines:**

- Prefer atomic set/clear registers (such as BSRR) or hardware bit-banding/bit-set aliases over read-modify-write on `ODR`, which can race with interrupts.
- Use `const volatile` for read-only hardware registers.
- Verify register layouts against the vendor header or reference manual. Use vendor-provided CMSIS-style headers or SVD-generated code where possible.
- `volatile` does **not** make an operation atomic and does not order accesses to non-volatile memory. On cores with write buffers, caches, or multiple bus masters, memory barriers (for Arm, `__DSB()`, `__ISB()`) may be required after certain writes (for example, after changing interrupt or clock configuration).

**Common pitfall, missing `volatile`:**

```c
static volatile bool data_ready;              /* set in an ISR */

void EXTI_IRQHandler(void) { data_ready = true; }

void wait_for_data(void)
{
    while (!data_ready) { }   /* without volatile the compiler may read the flag once and loop forever */
}
```

#### 3.2 Bit Manipulation

```c
#define BIT(n)            (1UL << (n))
#define SET_BITS(r, m)    ((r) |=  (m))
#define CLEAR_BITS(r, m)  ((r) &= ~(m))
#define TOGGLE_BITS(r, m) ((r) ^=  (m))
#define READ_FIELD(r, mask, pos)          (((r) & (mask)) \>\> (pos))
#define WRITE_FIELD(r, mask, pos, val)    ((r) = ((r) & ~(mask)) | (((uint32_t)(val) << (pos)) & (mask)))
```

Avoid C bit-fields for hardware register layouts in portable code. Bit order, padding, and storage unit are implementation-defined, so their layout can differ between compilers and targets.

#### 3.3 Timing and Cycle Counting (Cortex-M3/M4/M7 Data Watchpoint and Trace unit)

```c
#include "core_cm4.h"     /* CMSIS core header, adjust for your device */

static inline void cyccnt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

static inline uint32_t cyccnt_read(void) { return DWT->CYCCNT; }

/* Usage: measure a code section in CPU cycles */
/* uint32_t t0 = cyccnt_read(); work(); uint32_t cycles = cyccnt_read() - t0; */
```

The unsigned subtraction handles counter wrap-around correctly as long as the measured interval is shorter than one wrap. The DWT cycle counter is not present on every Cortex-M core (for example, Cortex-M0/M0+).

---

### Part 4: Data Types, Arithmetic, and Portability

#### 4.1 Fixed-Width Types

Use `<stdint.h>` types (`uint8_t`, `int16_t`, `uint32_t`, `uintptr_t`) and `size_t` for sizes and indices. Plain `int` and `long` vary in width between targets (16-bit, 32-bit, and 64-bit platforms all exist in embedded work).

#### 4.2 Integer Promotion and Undefined Behavior

| Hazard | Example | Result |
| --- | --- | --- |
| Integer promotion | `uint8_t a = 200, b = 100; if (a + b > 255)` | True on targets where `int` is wider than 8 bits, because operands are promoted to `int` |
| Promotion of complement | `uint8_t x = 0x0F; ~x` | Yields an `int` (negative), not `0xF0` as `uint8_t`. Cast the result |
| Signed overflow | `int32_t x = INT32_MAX; x + 1` | Undefined behavior |
| Shift by width or more | `1U \<\< 32` on a 32-bit type | Undefined behavior |
| Left shift of negative value | `-1 << 1` | Undefined (or implementation-specific depending on standard version) |
| Right shift of negative signed value | `-8 \>\> 1` | Implementation-defined |
| Unaligned access | Cast `uint8_t *` to `uint32_t *` | May fault or be slow on some cores, and violates aliasing rules |
| Strict aliasing | Accessing an object through an incompatible pointer type | Undefined behavior (use `memcpy` or unions as your standard permits) |
| Uninitialized variable | Reading before writing | Indeterminate value |
| Out-of-bounds access | Array index beyond size | Undefined behavior |
| Division by zero | Integer divide by 0 | Undefined behavior (some cores trap) |

The compiler may assume undefined behavior never occurs and optimize on that assumption. Bugs can therefore change with optimization level.

#### 4.3 Struct Layout, Alignment, and Endianness

```c
struct A { uint8_t a; uint32_t b; uint8_t c; };  /* typically 12 bytes on a 32-bit target (padding) */
struct B { uint32_t b; uint8_t a; uint8_t c; };  /* typically 8 bytes (ordered by size) */
```

Do not send raw structs over a wire or store them in a file format that must be portable. Serialize field by field in a defined byte order:

```c
static inline void put_u32_le(uint8_t *p, uint32_t v)
{
    p[0] = (uint8_t)(v         & 0xFFU);
    p[1] = (uint8_t)((v >> 8)  & 0xFFU);
    p[2] = (uint8_t)((v >> 16) & 0xFFU);
    p[3] = (uint8_t)((v >> 24) & 0xFFU);
}

static inline uint32_t get_u32_le(const uint8_t *p)
{
    return  (uint32_t)p[0]
| ((uint32_t)p[1] \<\< 8)
| ((uint32_t)p[2] << 16)
| ((uint32_t)p[3] << 24);
}
```

This approach works on any endianness and avoids unaligned access and padding problems.

#### 4.4 Fixed-Point and Floating-Point Arithmetic

Cores without a floating-point unit (FPU) emulate floating point in software, which costs code size and time. Cores with a single-precision FPU are fast for `float` but may use slow software routines for `double`. A literal such as `1.0` is a `double`; write `1.0f` for single precision.

**Fixed-point Qm.n representation:** a real value $x$ is stored as an integer

$$X = \text{round}(x \cdot 2^{n}), \qquad x \approx \frac{X}{2^{n}}$$

with resolution $2^{-n}$. For Q15 in a signed 16-bit integer, values span $[-1, 1 - 2^{-15}]$.

Product of two Q15 numbers: $(A \cdot B) / 2^{15}$, computed in a wider type to avoid overflow.

```c
typedef int16_t q15_t;

static inline q15_t q15_mul(q15_t a, q15_t b)
{
    int32_t p = ((int32_t)a * (int32_t)b + (1L << 14)) \>\> 15;   /* round to nearest */
    if (p >  32767) { p =  32767; }                              /* -1.0 * -1.0 saturates */
    if (p < -32768) { p = -32768; }
    return (q15_t)p;
}
```

Right shifts of negative signed values are implementation-defined, though mainstream embedded compilers implement an arithmetic shift. Document or test the assumption.

---

### Part 5: Interrupts and Concurrency

#### 5.1 Interrupt Service Routine (ISR) Rules

- Keep ISRs short: acknowledge the source, capture data, set a flag or enqueue an event, and return.
- Do not call blocking functions, `printf`, or `malloc` from an ISR.
- Only call functions that are documented as interrupt-safe (for RTOSes, the "FromISR" variants).
- Declare variables shared between ISR and main code `volatile` and protect multi-step accesses.
- Clear the interrupt source correctly to avoid re-entry storms.
- Understand interrupt priorities and nesting on your core (for Cortex-M, lower numeric value means higher priority, and the number of implemented priority bits is device-specific).

#### 5.2 Critical Sections

```c
#include "cmsis_compiler.h"   /* or device header providing __get_PRIMASK etc. */

static inline uint32_t irq_save(void)
{
    uint32_t primask = __get_PRIMASK();
    __disable_irq();
    return primask;
}

static inline void irq_restore(uint32_t primask)
{
    if (primask == 0U) { __enable_irq(); }   /* restore previous state, supports nesting */
}
```

Keep critical sections short, because they add to worst-case interrupt latency. A multi-word variable (for example, a 64-bit counter on a 32-bit core) needs protection even with `volatile`, since the read or write is not a single atomic access.

#### 5.3 Lock-Free Single-Producer Single-Consumer Ring Buffer

A ring buffer with one writer (for example, a UART receive ISR) and one reader (the main loop) can work without disabling interrupts on a single-core MCU, provided each index has exactly one writer and the size is a power of two.

```c
#define RB_SIZE 64U                      /* must be a power of two */

typedef struct {
    volatile uint32_t head;              /* written only by the producer */
    volatile uint32_t tail;              /* written only by the consumer */
    uint8_t buf[RB_SIZE];
} rb_t;

static inline bool rb_put(rb_t *r, uint8_t byte)        /* producer side (for example, ISR) */
{
    uint32_t h = r->head;
    uint32_t next = (h + 1U) & (RB_SIZE - 1U);
    if (next == r->tail) { return false; }              /* full (capacity is RB_SIZE - 1) */
    r->buf[h] = byte;                                   /* write data first ... */
    r->head = next;                                     /* ... then publish the index */
    return true;
}

static inline bool rb_get(rb_t *r, uint8_t *byte)       /* consumer side (for example, main loop) */
{
    uint32_t t = r->tail;
    if (t == r->head) { return false; }                 /* empty */
    *byte = r->buf[t];
    r->tail = (t + 1U) & (RB_SIZE - 1U);
    return true;
}
```

This pattern assumes a single core and in-order visibility between the ISR and main code. On multi-core devices, on cores with out-of-order or write-buffered memory systems, or when DMA is involved, use acquire/release atomics (`<stdatomic.h>` or `std::atomic`) or explicit memory barriers, and account for data-cache coherency.

**Other concurrency hazards:**

| Hazard | Description | Mitigation |
| --- | --- | --- |
| Race condition | Main code and ISR modify the same data | Critical section, atomic operations, single-writer design |
| Priority inversion | A low-priority task holds a lock needed by a high-priority task | Priority inheritance or ceiling protocols (RTOS), avoid shared locks |
| Deadlock | Circular lock waits | Lock ordering, timeouts |
| Non-reentrant functions | Library functions using static state called from multiple contexts | Use reentrant versions, serialize access |
| Stack overflow in ISR context | Nested interrupts consume stack | Size the main or interrupt stack for worst-case nesting |

---

### Part 6: Memory Management

#### 6.1 Why Avoid General-Purpose Heap Allocation

- **Fragmentation:** repeated allocate and free of different sizes can leave no contiguous block, even when total free memory is sufficient.
- **Non-deterministic time:** allocation time varies.
- **Failure handling:** `malloc` can return `NULL` at runtime, often late in a product's life.
- **Leaks:** small leaks become failures after months of uptime.

Common strategy for long-running or safety-related firmware: allocate everything statically at startup, or use **fixed-size block pools** whose operations take constant time and cannot fragment.

```c
#define POOL_BLOCKS 16U
#define BLOCK_SIZE  32U                     /* multiple of 8 for alignment */

typedef union pool_block {
    union pool_block *next;                 /* used while block is free */
    uint8_t  data[BLOCK_SIZE];              /* used while block is allocated */
    uint64_t align_;                        /* forces suitable alignment */
} pool_block_t;

static pool_block_t  pool[POOL_BLOCKS];
static pool_block_t *free_list;

void pool_init(void)
{
    for (uint32_t i = 0U; i < (POOL_BLOCKS - 1U); i++) { pool[i].next = &pool[i + 1U]; }
    pool[POOL_BLOCKS - 1U].next = NULL;
    free_list = &pool[0];
}

void *pool_alloc(void)                      /* O(1), deterministic */
{
    uint32_t p = irq_save();
    pool_block_t *b = free_list;
    if (b != NULL) { free_list = b->next; }
    irq_restore(p);
    return b;                               /* NULL when exhausted: caller must handle */
}

void pool_free(void *ptr)
{
    pool_block_t *b = (pool_block_t *)ptr;
    uint32_t p = irq_save();
    b->next = free_list;
    free_list = b;
    irq_restore(p);
}
```

Production code should also validate that `ptr` belongs to the pool and guard against double frees.

#### 6.2 Stack Usage

Stack overflow is a leading cause of hard-to-reproduce embedded faults. Techniques:

- **Static analysis:** compile with `-fstack-usage` and analyze call graphs to bound worst-case depth (recursion and function pointers make analysis harder, and many standards prohibit recursion).
- **Stack painting (watermarking):** fill the stack region with a known pattern at startup and later measure how much was overwritten.
- **Hardware protection:** use a Memory Protection Unit (MPU) guard region or stack-limit registers (available on some cores) to trap overflow.
- **Avoid large local arrays** and pass large objects by pointer or reference.

```c
#define STACK_FILL 0xA5A5A5A5UL
extern uint32_t _sstack;      /* lowest address of the stack region (from linker script) */
extern uint32_t _estack;      /* highest address (initial stack pointer) */

void stack_paint(void)        /* call early, before deep call chains */
{
    uint32_t *sp = (uint32_t *)__get_MSP();
    for (uint32_t *p = &_sstack; p < (sp - 16); p++) { *p = STACK_FILL; }
}

uint32_t stack_unused_words(void)
{
    const uint32_t *p = &_sstack;
    uint32_t n = 0U;
    while ((p < &_estack) && (*p == STACK_FILL)) { p++; n++; }
    return n;                 /* minimum free stack observed so far */
}
```

Linker symbol names (`_sstack`, `_estack`) are conventions, so define them in your own linker script.

#### 6.3 Heap Usage in C++

If dynamic allocation is unavoidable:

- Confine it to the initialization phase, then never free.
- Replace `operator new` and `operator delete` with versions using your pool or allocator, and decide what failure does (halt, reset, log).
- Consider polymorphic memory resources (`std::pmr`, C++17) with a monotonic buffer, if supported by the target library.
- Avoid containers that allocate implicitly (`std::vector`, `std::string`, `std::map`) in steady-state code. Prefer `std::array`, fixed-capacity containers, or an embedded-friendly library (for example, ETL, the Embedded Template Library).

---

### Part 7: C++ for Embedded Systems

#### 7.1 Feature Cost Overview

| Feature | Typical Cost | Guidance |
| --- | --- | --- |
| Classes, inheritance (non-virtual), namespaces | None | Use freely |
| Templates, `constexpr`, `static_assert` | Compile-time cost only, possible code bloat from many instantiations | Excellent for zero-overhead abstractions |
| `enum class`, `auto`, range-for, `std::array` | None | Use freely |
| Virtual functions | One vtable pointer per object, one indirect call, vtables in flash | Acceptable when needed, prefer static polymorphism in hot paths |
| RTTI (`dynamic_cast`, `typeid`) | Code and data size | Usually disabled (`-fno-rtti`) |
| Exceptions | Significant code size, unwinding tables, non-deterministic timing | Usually disabled (`-fno-exceptions`); use error codes or expected-style types |
| `iostream` | Large code size and static initialization | Avoid; use a lightweight formatter or logger |
| Dynamic allocation in STL | Fragmentation, non-determinism | Avoid or use custom allocators |
| Static initialization | Runs before `main`, order across translation units is unspecified | Prefer `constexpr` or explicit `init()` calls |
| Function-local statics | Thread-safety guard code (unless disabled) | `-fno-threadsafe-statics` on single-threaded targets, verify with your RTOS |

#### 7.2 Type-Safe Register Access with Templates

```cpp
#include <cstdint>

template <std::uintptr_t Base>
struct GpioPort {
    static volatile std::uint32_t &moder() { return *reinterpret_cast<volatile std::uint32_t *>(Base + 0x00U); }
    static volatile std::uint32_t &bsrr()  { return *reinterpret_cast<volatile std::uint32_t *>(Base + 0x18U); }
};

template <typename Port, std::uint8_t Pin>
class OutputPin {
    static_assert(Pin < 16U, "pin index out of range");      // caught at compile time
public:
    static void init()
    {
        std::uint32_t v = Port::moder();
        v &= ~(std::uint32_t{3} << (Pin * 2U));
        v |=  (std::uint32_t{1} << (Pin * 2U));
        Port::moder() = v;
    }
    static void set()   { Port::bsrr() = (std::uint32_t{1} << Pin); }
    static void reset() { Port::bsrr() = (std::uint32_t{1} << (Pin + 16U)); }
};

using PortA = GpioPort<0x48000000UL>;      // example base address
using Led   = OutputPin<PortA, 5>;

int main()
{
    Led::init();
    for (;;) {
        Led::set();
        // delay ...
        Led::reset();
        // delay ...
    }
}
```

Because the pin and port are template parameters, optimizing compilers typically reduce `Led::set()` to a single store instruction. Verify by inspecting the generated assembly at your optimization level.

#### 7.3 Compile-Time Computation with `constexpr`

```cpp
#include <array>
#include <cstddef>
#include <cstdint>

constexpr std::array<std::uint32_t, 256> make_crc32_table()
{
    std::array<std::uint32_t, 256> t{};
    for (std::uint32_t i = 0U; i < 256U; ++i) {
        std::uint32_t c = i;
        for (int k = 0; k < 8; ++k) {
            c = ((c & 1U) != 0U) ? (0xEDB88320U ^ (c >> 1)) : (c >> 1);
        }
        t[i] = c;
    }
    return t;
}

inline constexpr auto kCrc32Table = make_crc32_table();   // computed at compile time, stored in flash

std::uint32_t crc32(const std::uint8_t *data, std::size_t len)
{
    std::uint32_t crc = 0xFFFFFFFFU;
    for (std::size_t i = 0; i < len; ++i) {
        crc = kCrc32Table[(crc ^ data[i]) & 0xFFU] ^ (crc >> 8);
    }
    return ~crc;      // standard CRC-32 (reflected, polynomial 0xEDB88320)
}
```

The table costs 1 KB of flash and no startup time. Lookup tables for sine, gamma correction, and thermistor curves use the same technique.

#### 7.4 Static Polymorphism with CRTP

Virtual dispatch costs an indirect call and prevents inlining. The Curiously Recurring Template Pattern (CRTP) resolves the call at compile time:

```cpp
template <typename Derived>
class SensorBase {
public:
    float read() { return static_cast<Derived *>(this)->read_impl(); }
};

class TempSensor : public SensorBase<TempSensor> {
public:
    float read_impl() { /* read ADC, convert */ return 25.0f; }
};

template <typename S>
void sample(SensorBase<S> &sensor) { float v = sensor.read(); (void)v; }
```

Use virtual functions when the concrete type is chosen at runtime (for example, a driver selected by configuration) and the overhead is acceptable.

#### 7.5 RAII for Resources

RAII ties resource lifetime to scope, so cleanup happens on every exit path (including early returns):

```cpp
class CriticalSection {
public:
    CriticalSection() : primask_(irq_save()) {}
    ~CriticalSection() { irq_restore(primask_); }
    CriticalSection(const CriticalSection &) = delete;
    CriticalSection &operator=(const CriticalSection &) = delete;
private:
    std::uint32_t primask_;
};

void push_event(Event e)
{
    CriticalSection cs;      // interrupts disabled until scope ends
    queue.push(e);
}
```

The same pattern suits mutex locks, chip-select assertion for SPI transactions, and power-domain enabling.

#### 7.6 C++ Pitfalls on Bare Metal

- **Static initialization order fiasco:** globals in different translation units initialize in an unspecified order. Avoid cross-unit dependencies in constructors, or use `constexpr`/`constinit` objects and explicit init functions.
- **Missing runtime support:** bare-metal builds may need stubs for `__cxa_pure_virtual`, `__dso_handle`, `operator new/delete`, and `_exit`. Link errors for these are common the first time C++ is enabled.
- **Hidden allocations:** `std::function`, `std::string`, and some container operations allocate. Audit the linked symbols for `malloc`.
- **Calling virtual functions in constructors** dispatches to the base version. Do not rely on derived behavior there.
- **ABI boundaries:** use `extern "C"` for functions called from C, startup code, or assembly, and for interrupt handlers so names are not mangled.

```cpp
extern "C" void USART1_IRQHandler(void)
{
    // handler body
}
```

---

### Part 8: Coding Standards, Static Analysis, and Defensive Programming

#### 8.1 Standards

| Standard | Scope | Notes |
| --- | --- | --- |
| MISRA C:2012 (with amendments) and MISRA C:2023 | C subset for safety-related and high-integrity systems | Widely required in automotive, industrial, and medical |
| MISRA C++:2023 | C++17 guidelines | Consolidates earlier MISRA C++:2008 and AUTOSAR C++14 guidance |
| SEI CERT C / CERT C++ | Secure coding rules | Emphasizes security-relevant defects |
| JSF AV C++ and NASA "Power of Ten" rules | Project-specific high-integrity rule sets | Include restrictions such as no recursion, bounded loops, and no dynamic allocation after init |
| Project or company style guide | Naming, layout, review practices | Consistency aids review |

Typical rule themes: no undefined or unspecified behavior, explicit conversions, no recursion, limited dynamic memory, all switch statements complete with a default, all return values checked, and no dead or unreachable code. Standards allow documented, justified deviations.

#### 8.2 Tooling

| Tool Class | Examples | Purpose |
| --- | --- | --- |
| Compiler warnings | GCC/Clang `-Wall -Wextra -Wconversion -Wshadow -Wdouble-promotion`, treated as errors in CI | Catch defects at compile time |
| Static analyzers | clang-tidy, cppcheck, commercial analyzers (for example, Coverity, Polyspace, PC-lint) | Rule checking, data-flow defects |
| Sanitizers (host builds) | AddressSanitizer, UndefinedBehaviorSanitizer | Detect memory errors and UB when logic runs on the host |
| Formatters | clang-format | Consistent style |
| Stack and size analysis | `-fstack-usage`, map files, `size`, `nm` | Resource budgeting |
| Coverage | gcov/lcov, vendor coverage tools | Test adequacy (for higher integrity levels, structural coverage such as MC/DC may be required) |

#### 8.3 Defensive Programming Patterns

```c
/* Compile-time checks */
_Static_assert(sizeof(uint32_t) == 4U, "unexpected uint32_t size");

/* Runtime assertion routed to a controlled failure path */
extern void assert_failed(const char *file, int line);   /* log, enter safe state, reset */
#define ASSERT(cond) do { if (!(cond)) { assert_failed(__FILE__, __LINE__); } } while (0)

/* Check every return value and validate inputs at module boundaries */
typedef enum { ERR_OK = 0, ERR_PARAM, ERR_TIMEOUT, ERR_BUSY } err_t;

err_t uart_send(const uint8_t *data, size_t len)
{
    if ((data == NULL) || (len == 0U) || (len > UART_MAX_LEN)) { return ERR_PARAM; }
    /* ... */
    return ERR_OK;
}
```

Additional practices: initialize all variables, bound every loop (especially hardware polling loops, with a timeout), check array bounds, use `const` liberally, limit scope of globals, and choose a defined response to every failure (retry, degrade, safe state, reset with logged cause).

**Example: hardware polling with a timeout instead of an unbounded wait:**

```c
err_t wait_flag(volatile uint32_t *reg, uint32_t mask, uint32_t timeout_ticks)
{
    uint32_t start = tick_now();
    while ((*reg & mask) == 0U) {
        if ((tick_now() - start) > timeout_ticks) { return ERR_TIMEOUT; }
    }
    return ERR_OK;
}
```

---

### Part 9: Firmware Architecture and Design Patterns

#### 9.1 Layered Structure

```mermaid
flowchart TD
    A["Application layer: control logic, state machines, business rules"] --> B["Middleware: protocol stacks, file system, RTOS services, logging"]
    B --> C["Device drivers: sensors, displays, external memory, transceivers"]
    C --> D["Hardware abstraction layer: GPIO, UART, SPI, I2C, timers, ADC, DMA"]
    D --> E["Register-level access and vendor headers"]
    E --> F["Microcontroller hardware"]
    G["Board support package: clocks, pin mux, memory map"] --> D
    H["Unit tests with host mocks"] -.-> A
    H -.-> B
    H -.-> C
```

Each layer talks only to the layer below through a narrow interface. This allows application logic to be compiled and tested on a host PC by replacing the HAL with mocks or fakes, and it eases porting between MCUs.

#### 9.2 Execution Models

| Model | Description | Suited To |
| --- | --- | --- |
| **Super-loop with interrupts (foreground/background)** | `main` loop polls flags, ISRs set them | Simple devices, small code base, predictable timing when the loop is bounded |
| **Cooperative scheduler / event loop** | Tasks run to completion, triggered by timers or events | Moderate complexity without RTOS overhead |
| **Preemptive RTOS** | A Real-Time Operating System schedules prioritized tasks with synchronization primitives | Multiple concurrent activities with deadlines |
| **Time-triggered architecture** | Tasks run in a fixed schedule from a timer tick | Highly predictable, analyzable systems |
| **Hybrid with hardware offload** | DMA, timers, and peripherals run autonomously, CPU handles events | Low-power and high-throughput designs |

#### 9.3 Table-Driven State Machine (C)

State machines make control logic explicit and testable. A table keeps transitions in one place and lets the code verify that every state and event combination is handled.

```c
typedef enum { ST_IDLE, ST_RUN, ST_FAULT, ST_COUNT } state_t;
typedef enum { EV_START, EV_STOP, EV_ERROR, EV_RESET, EV_COUNT } event_t;

typedef struct {
    state_t next;
    void  (*action)(void);          /* may be NULL */
} transition_t;

static void act_start(void) { /* enable outputs, start timers */ }
static void act_stop(void)  { /* disable outputs */ }
static void act_fault(void) { /* disable outputs, log fault */ }
static void act_reset(void) { /* clear fault state */ }

static const transition_t fsm[ST_COUNT][EV_COUNT] = {
    /*             EV_START               EV_STOP              EV_ERROR                EV_RESET            */
    /* ST_IDLE  */ { {ST_RUN,   act_start}, {ST_IDLE,  NULL},     {ST_FAULT, act_fault}, {ST_IDLE,  NULL}      },
    /* ST_RUN   */ { {ST_RUN,   NULL},      {ST_IDLE,  act_stop}, {ST_FAULT, act_fault}, {ST_RUN,   NULL}      },
    /* ST_FAULT */ { {ST_FAULT, NULL},      {ST_FAULT, NULL},     {ST_FAULT, NULL},      {ST_IDLE,  act_reset} }
};

void fsm_dispatch(state_t *state, event_t ev)
{
    if ((*state >= ST_COUNT) || (ev >= EV_COUNT)) {   /* corrupted state: fail safe */
        *state = ST_FAULT;
        return;
    }
    const transition_t *t = &fsm[*state][ev];
    if (t->action != NULL) { t->action(); }
    *state = t->next;
}
```

Every table entry is given explicitly, so an unhandled event keeps the current state instead of silently falling through to an unintended default. The fail-safe check on the state variable detects memory corruption.

#### 9.4 Other Common Patterns

- **Callbacks and function-pointer tables** for driver registration and event notification (validate pointers for `NULL` before calling).
- **Opaque handles (incomplete types)** for encapsulation in C: expose `typedef struct uart uart_t;` in the header and define the struct in the source file.
- **Producer/consumer queues** between ISRs and tasks.
- **Double buffering and DMA** for sample streams: DMA fills one buffer while the CPU processes the other.
- **Watchdog supervision**: refresh the hardware watchdog only when all monitored tasks report healthy progress.

---

### Part 10: Performance and Optimization

| Technique | Notes |
| --- | --- |
| Choose the optimization level deliberately | `-Os` favors size, `-O2`/`-O3` favor speed. Measure both size and timing on target |
| Link-time optimization (`-flto`) | Can reduce size and inline across files. Test carefully, since it may expose latent UB or alter debug experience |
| Garbage-collect unused sections | `-ffunction-sections -fdata-sections -Wl,--gc-sections` |
| Use the right data widths | Native word size is usually fastest, narrower types save RAM in arrays |
| Place hot code or data in fast memory | Tightly coupled memory (TCM), RAM-executed functions, where the device offers it |
| Use hardware | DMA, hardware CRC, cryptographic engines, DSP instructions, and FPU |
| Avoid division and modulo in hot loops | Use shifts and masks for powers of two, or precomputed reciprocals |
| Minimize `volatile` in hot paths | Cache the value in a local when a single consistent read suffices |
| Data cache coherency (Cortex-M7 and similar) | Clean or invalidate cache lines around DMA buffers, or place DMA buffers in non-cacheable regions |
| Intrinsics and CMSIS-DSP | Use optimized, tested math rather than hand-written assembly where possible |
| Measure first | Cycle counters, GPIO toggling with a logic analyzer, and trace tools beat guesswork |

Premature optimization harms readability and correctness, so profile, then optimize the measured bottleneck.

---

### Part 11: Testing, Debugging, and Continuous Integration

#### 11.1 Test Levels

| Level | Environment | Purpose |
| --- | --- | --- |
| Unit tests | Host PC with mocked HAL (Unity, CppUTest, GoogleTest, Catch2) | Logic, algorithms, state machines, parsers |
| Integration tests | Target or simulator | Driver and peripheral interaction |
| Hardware-in-the-loop (HIL) | Target connected to simulated plant or signal generators | Closed-loop and timing behavior |
| System and environmental tests | Complete product | Temperature, EMC, endurance |
| Fault injection | Target | Verify error handling, watchdog, and safe-state paths |

**Example: host-side unit tests (Unity framework) for the Q15 multiply:**

```c
#include "unity.h"
#include "q15.h"      /* declares q15_mul */

void setUp(void) {}
void tearDown(void) {}

void test_q15_half_times_half_is_quarter(void)
{
    TEST_ASSERT_EQUAL_INT16(8192, q15_mul(16384, 16384));   /* 0.5 * 0.5 = 0.25 */
}

void test_q15_minus_one_squared_saturates(void)
{
    TEST_ASSERT_EQUAL_INT16(32767, q15_mul(-32768, -32768));
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_q15_half_times_half_is_quarter);
    RUN_TEST(test_q15_minus_one_squared_saturates);
    return UNITY_END();
}
```

#### 11.2 Debugging Tools

- **Debug probe and GDB** over SWD or JTAG: breakpoints, watchpoints, register and memory inspection, flash programming.
- **Fault analysis:** on Cortex-M, inspect the fault status registers and the stacked exception frame in the HardFault handler to find the faulting instruction address.
- **Trace:** instrumentation trace (ITM/SWO) for low-overhead logging, and embedded trace (ETM) for instruction-level history on devices that support it.
- **Logging:** ring-buffer logs stored in RAM and dumped on demand, or deferred-formatting loggers to reduce runtime cost.
- **Logic analyzer and oscilloscope:** verify timing and protocol behavior independently of the software's view.
- **RTOS-aware debugging:** thread and stack views, run-time statistics.

#### 11.3 Continuous Integration

A pipeline for firmware typically runs: cross-compile for all targets with warnings as errors, static analysis, host unit tests (with sanitizers), size and stack budget checks against limits, and optionally hardware-in-the-loop tests on a bench. Produce reproducible builds (pinned toolchain versions, recorded build information) to support traceability and field support.

---

### Part 12: Industry 4.0 and CPS Considerations

| Concern | Practice |
| --- | --- |
| **Determinism** | Bounded loops and ISRs, measured worst-case execution time, priority design validated by analysis and test |
| **Functional safety** | Follow the software requirements of the applicable standard (for example, IEC 61508 or ISO 26262), use restricted language subsets, traceability, structural coverage, and qualified tools where required |
| **Cybersecurity** | Validate all external input, use bounds-checked parsing, enable compiler hardening (stack protection where supported, MPU regions, no executable data where hardware allows), secure boot and signed updates, and keep dependencies patched |
| **Connectivity** | Fieldbus and industrial Ethernet stacks, MQTT, OPC UA: isolate protocol parsing from control logic and fuzz-test parsers |
| **Updates** | Bootloader with image verification, dual-bank or rollback-capable update, and power-loss-safe flash writes |
| **Diagnostics** | Fault logs, counters, and health telemetry for condition monitoring and digital-twin synchronization |
| **Long lifecycle** | Pin toolchain and library versions, document build procedures, and archive sources and tools for decade-scale maintenance |
| **Modularity** | Clean HAL boundaries to survive MCU end-of-life and redesigns |

---

### Common Pitfalls

1. **Missing `volatile`** on hardware registers or ISR-shared flags, which leads to optimization-dependent bugs.
2. **Assuming `volatile` means atomic.** Multi-word or read-modify-write operations still need protection.
3. **Relying on implementation-defined behavior** (bit-field layout, signed shifts, struct packing) without documenting or testing it.
4. **Integer promotion and sign errors** in bit manipulation and arithmetic on small types.
5. **Unbounded waits** on hardware flags, causing lockups instead of handled errors.
6. **Heap use in steady state**, leading to fragmentation or exhaustion after long uptime.
7. **Stack overflow**, especially with large locals, deep call chains, or nested interrupts.
8. **Doing too much in ISRs**, increasing latency and jitter for other interrupts.
9. **Enabling C++ features blindly** (exceptions, RTTI, iostream, implicit allocation) and discovering size, timing, or link issues late.
10. **Skipping host-based testing**, so logic bugs are found only on hardware where visibility is poor.
11. **Ignoring compiler warnings and static analysis results.**
12. **Copying vendor example code into production unchanged**, including unsafe patterns, blocking delays, and missing error handling.

---

**Conclusion**

Effective embedded C and C++ programming combines low-level hardware knowledge with disciplined software engineering. The fundamentals are correct register access with `volatile`, a sound understanding of startup code, linker scripts, and memory sections, careful handling of integer types and undefined behavior, safe interrupt and concurrency design, and static allocation. C++ adds compile-time abstractions, type safety, and RAII at little or no runtime cost when exceptions, RTTI, and dynamic allocation are controlled. Coding standards, static analysis, layered architecture with a hardware abstraction layer, host-based testing, and continuous integration catch defects early and support the long lifecycles and reliability expectations of CPS and Industry 4.0 products. Sizes, timings, and compiler behavior in this reference are typical rather than guaranteed, so confirm them by measurement on the target toolchain and hardware.

**Related Topics**

- Real-Time Operating Systems: scheduling, synchronization, and priority inversion
- Bootloaders, secure boot, and firmware update mechanisms
- Device drivers and hardware abstraction layer design
- Interrupt handling, DMA, and low-power firmware design
- Worst-case execution time analysis and schedulability
- MISRA C and MISRA C++ compliance in practice
- Embedded testing: unit testing, mocking, and hardware-in-the-loop
- Fixed-point and DSP programming on microcontrollers
- Memory protection units and privilege separation
- Memory-safe languages in embedded systems (for example, Rust)
- Toolchains, build systems, and reproducible firmware builds
- Functional safety software development (IEC 61508, ISO 26262)
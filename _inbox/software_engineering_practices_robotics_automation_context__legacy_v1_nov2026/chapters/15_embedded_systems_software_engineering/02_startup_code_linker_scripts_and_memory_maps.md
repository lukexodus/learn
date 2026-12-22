## Startup Code, Linker Scripts, and Memory Maps


### 1. Overview and Motivation

On a hosted system (Linux, Windows), the operating system loader places a program in memory, sets up the stack, zeroes `.bss`, initializes the C runtime, and calls `main()`. On a bare-metal microcontroller (MCU) in a robot controller, motor driver, or PLC-class device, **none of this exists unless the firmware provides it**. Three artifacts cooperate to make firmware run:

- **Startup code** is the first code executed after reset. It configures the stack pointer, initializes memory, and hands control to `main()`.
- **Linker script** is a declarative description of the target's memory regions and of where each section of the program is placed.
- **Memory map** is the resulting physical layout: which addresses hold code, constants, variables, stacks, heap, peripherals, and boot metadata.

Getting these wrong produces some of the hardest-to-diagnose embedded failures: hard faults on the first instruction, corrupted globals, stack/heap collisions, unexplained resets, or a watchdog that trips before `main()` is reached. In robotics and automation, where an MCU may be driving an actuator, a mis-initialized system can leave outputs in an unsafe state, so deterministic and auditable startup is a safety concern, not only a convenience.

**Key Points**

- Reset behavior is defined by hardware; everything after the first fetched instructions is defined by your startup code.
- The linker script is the contract between the toolchain and the silicon's memory architecture.
- A memory map is both a design artifact (planned up front) and a build artifact (`.map` file emitted by the linker).
- Load address (LMA) and run address (VMA) can differ. This is the core reason startup code must copy initialized data.

### 2. The Boot Sequence: From Reset to `main()`

#### 2.1 Hardware reset behavior (ARM Cortex-M as the reference architecture)

On ARM Cortex-M devices, the core reads two words from the vector table at reset:

1. Word at offset `0x00`: **initial Main Stack Pointer (MSP)** value.
2. Word at offset `0x04`: **Reset vector**, the address of the reset handler (with bit 0 set to indicate Thumb state).

The vector table is located at address `0x00000000` after reset (which is typically aliased to flash, though the aliasing scheme is vendor-specific and may vary by device). Other architectures behave differently. For example, classic 8-bit AVR jumps to address `0x0000`, RISC-V cores jump to an implementation-defined reset vector, and some Cortex-A/R class parts start in a boot ROM. The concepts below carry over even when the details differ.

```mermaid
flowchart TD
    A[Power-on / Reset asserted] --> B[Hardware latches boot configuration]
    B --> C[Core loads MSP from vector table offset 0x00]
    C --> D[Core loads PC from vector table offset 0x04 - Reset_Handler]
    D --> E[Reset_Handler executes]
    E --> F[Optional: early hardware init - clocks, watchdog, FPU enable, SRAM ECC init]
    F --> G[Copy .data from flash LMA to RAM VMA]
    G --> H[Zero .bss]
    H --> I[SystemInit / clock tree setup]
    I --> J[Run static constructors - init_array / C++ globals]
    J --> K[Call main]
    K --> L{main returns?}
    L -->|Yes| M[Infinite loop or controlled shutdown / reset]
    L -->|No| N[Application runs - RTOS scheduler or superloop]
```

#### 2.2 Responsibilities of startup code

| Step | Purpose | Consequence if skipped |
| --- | --- | --- |
| Set stack pointer | Provide valid stack for C function calls | Immediate fault on first call/push |
| Early hardware init | Disable watchdog or feed it, enable FPU/caches, init external RAM | Random resets, hard faults on first floating-point instruction |
| Copy `.data` | Initialize non-zero globals from flash images | Globals contain garbage instead of initializers |
| Zero `.bss` | Ensure zero-initialized statics are zero | Uninitialized-looking state, nondeterministic behavior |
| System/clock init | Configure PLL, flash wait states, bus clocks | Wrong timing, peripherals unreachable |
| Run constructors | Initialize C++ static objects, `__attribute__((constructor))` functions | Uninitialized objects, crashes |
| Call `main` | Enter application | Firmware does nothing |

**Ordering matters.** Code that runs before `.data`/`.bss` are initialized must not depend on any global variable. This is a frequent source of bugs (for example, an early clock-init routine that reads a global configuration struct).

### 3. Anatomy of an Executable: Sections and Segments

The compiler emits object files containing **sections**. The linker merges same-named sections from all object files and places them at addresses.

| Section | Content | Typical location | Initialized by |
| --- | --- | --- | --- |
| `.isr_vector` | Vector table | Flash (start) | Linker (constant) |
| `.text` | Executable code | Flash | Linker |
| `.rodata` | Constants, string literals | Flash | Linker |
| `.data` | Initialized globals/statics | RAM (image in flash) | Startup copy |
| `.bss` | Zero-initialized globals/statics | RAM | Startup zeroing |
| `.noinit` | Variables preserved across reset | RAM | Nobody (intentionally) |
| `.stack` / `._user_heap_stack` | Stack, heap reservation | RAM | Startup/runtime |
| `.init_array` / `.fini_array` | Constructor/destructor pointers | Flash | Startup loop |
| `.ARM.exidx` / `.ARM.extab` | Exception unwinding tables (C++) | Flash | Linker |

A key distinction: **VMA (Virtual Memory Address)** is where a section lives at run time, and **LMA (Load Memory Address)** is where its image is stored in the binary. For `.text` and `.rodata`, VMA equals LMA (both in flash). For `.data`, VMA is in RAM while LMA is in flash, so the startup code must copy it.

```mermaid
flowchart LR
    subgraph FLASH["Flash (non-volatile)"]
        F1[".isr_vector"]
        F2[".text"]
        F3[".rodata"]
        F4[".data image (LMA)"]
    end
    subgraph RAM["SRAM (volatile)"]
        R1[".data (VMA)"]
        R2[".bss"]
        R3[".noinit"]
        R4["heap - grows up"]
        R5["stack - grows down"]
    end
    F4 -- "startup copy loop" --> R1
    R2 -. "startup zero fill" .- R2
```

### 4. Linker Scripts (GNU ld Syntax)

The GNU linker (`ld`), used by GCC-based toolchains (arm-none-eabi-gcc, riscv-gcc, xtensa, etc.), is driven by a linker script. Other toolchains use different formats (IAR `.icf`, Keil scatter files `.sct`, TI `.cmd`), but the concepts map one-to-one.

#### 4.1 Core commands

- `ENTRY(symbol)` sets the entry point symbol (informational for ELF; the actual reset vector comes from the vector table).
- `MEMORY { ... }` defines named regions with origin, length, and attributes.
- `SECTIONS { ... }` defines how input sections map to output sections and to regions.
- `PROVIDE(symbol = expr)` defines a symbol only if not otherwise defined.
- `KEEP(...)` prevents garbage collection of a section (`--gc-sections`).
- `ALIGN(n)` aligns the location counter.
- `AT(addr)` / `AT> region` sets the LMA independently of the VMA.
- `ASSERT(expr, "message")` fails the link if a condition is false.
- `.` (dot) is the **location counter**, the current output address.

#### 4.2 Memory region attributes

The attribute string in `MEMORY` (e.g., `rx`, `rwx`) tells the linker which sections may be placed there by default. `r` is read-only, `w` is read/write, `x` is executable, `a` is allocated, and `i` or `l` is initialized. `!` negates. Attributes influence orphan-section placement, but they do **not** configure the hardware Memory Protection Unit (MPU).

#### 4.3 Complete annotated linker script (Cortex-M4, 512 KB flash, 128 KB SRAM)

```plaintext
/* ---------- Entry and memory layout ---------- */
ENTRY(Reset_Handler)

/* Sizes reserved for stack and heap */
_Min_Heap_Size  = 0x1000;   /* 4 KB */
_Min_Stack_Size = 0x2000;   /* 8 KB */

MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 512K
  RAM   (xrw) : ORIGIN = 0x20000000, LENGTH = 128K
  CCMRAM (xrw): ORIGIN = 0x10000000, LENGTH = 64K   /* core-coupled, no DMA access on some parts */
}

/* Highest RAM address, used as initial stack pointer */
_estack = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS
{
  /* 1. Vector table must be first in flash */
  .isr_vector :
  {
    . = ALIGN(4);
    KEEP(*(.isr_vector))
    . = ALIGN(4);
  } >FLASH

  /* 2. Code and read-only data */
  .text :
  {
    . = ALIGN(4);
    *(.text)
    *(.text*)
    *(.glue_7)          /* ARM/Thumb interworking veneers */
    *(.glue_7t)
    KEEP(*(.init))
    KEEP(*(.fini))
    . = ALIGN(4);
    _etext = .;
  } >FLASH

  .rodata :
  {
    . = ALIGN(4);
    *(.rodata)
    *(.rodata*)
    . = ALIGN(4);
  } >FLASH

  /* 3. C++ exception tables */
  .ARM.extab : { *(.ARM.extab* .gnu.linkonce.armextab.*) } >FLASH
  .ARM.exidx :
  {
    __exidx_start = .;
    *(.ARM.exidx* .gnu.linkonce.armexidx.*)
    __exidx_end = .;
  } >FLASH

  /* 4. Constructor / destructor arrays */
  .preinit_array :
  {
    PROVIDE_HIDDEN(__preinit_array_start = .);
    KEEP(*(.preinit_array*))
    PROVIDE_HIDDEN(__preinit_array_end = .);
  } >FLASH

  .init_array :
  {
    PROVIDE_HIDDEN(__init_array_start = .);
    KEEP(*(SORT(.init_array.*)))
    KEEP(*(.init_array*))
    PROVIDE_HIDDEN(__init_array_end = .);
  } >FLASH

  .fini_array :
  {
    PROVIDE_HIDDEN(__fini_array_start = .);
    KEEP(*(SORT(.fini_array.*)))
    KEEP(*(.fini_array*))
    PROVIDE_HIDDEN(__fini_array_end = .);
  } >FLASH

  /* 5. Symbol marking the flash address of the .data image */
  _sidata = LOADADDR(.data);

  /* 6. Initialized data: VMA in RAM, LMA in FLASH */
  .data :
  {
    . = ALIGN(4);
    _sdata = .;
    *(.data)
    *(.data*)
    . = ALIGN(4);
    _edata = .;
  } >RAM AT> FLASH

  /* 7. Zero-initialized data */
  .bss (NOLOAD) :
  {
    . = ALIGN(4);
    _sbss = .;
    __bss_start__ = _sbss;
    *(.bss)
    *(.bss*)
    *(COMMON)
    . = ALIGN(4);
    _ebss = .;
    __bss_end__ = _ebss;
  } >RAM

  /* 8. Variables preserved across warm reset (not initialized by startup) */
  .noinit (NOLOAD) :
  {
    . = ALIGN(4);
    *(.noinit)
    *(.noinit*)
    . = ALIGN(4);
  } >RAM

  /* 9. Heap and stack reservation with build-time overflow check */
  ._user_heap_stack (NOLOAD) :
  {
    . = ALIGN(8);
    PROVIDE(end = .);
    PROVIDE(_end = .);
    . = . + _Min_Heap_Size;
    . = . + _Min_Stack_Size;
    . = ALIGN(8);
  } >RAM

  /* 10. Code placed in fast core-coupled RAM, copied at startup */
  _siccram = LOADADDR(.ccmram);
  .ccmram :
  {
    . = ALIGN(4);
    _sccram = .;
    *(.ccmram)
    *(.ccmram*)
    . = ALIGN(4);
    _eccram = .;
  } >CCMRAM AT> FLASH

  /* 11. Discard unneeded runtime library sections */
  /DISCARD/ :
  {
    libc.a ( * )
    libm.a ( * )
    libgcc.a ( * )
  }

  .ARM.attributes 0 : { *(.ARM.attributes) }
}

ASSERT(_Min_Heap_Size + _Min_Stack_Size < LENGTH(RAM),
       "Heap + stack exceed RAM size")
```

**Notes on this script**

- `>RAM AT> FLASH` is the key idiom: run from RAM (VMA), stored in flash (LMA).
- `(NOLOAD)` marks sections that occupy address space but no space in the output image. Without it, `.bss` could bloat the binary or hex file with zeros (behavior depends on the tool that produces the final image, so verify with `objdump -h`).
- The `/DISCARD/` block that discards `libc.a` is taken from a common vendor template. Discarding the entire C library is only safe when the code does not link against it in the way the template assumes. Applying it blindly can silently remove needed library code, so treat it as toolchain-specific and verify against the map file.
- The `ASSERT` gives a build-time failure instead of a runtime stack/heap collision. Note that this checks only the *reserved* size, not the stack's actual worst-case usage.

#### 4.4 Symbols exported to C

Symbols defined in a linker script are **addresses, not variables**. Declaring them as `extern uint32_t _sdata;` and reading `_sdata` yields the value stored *at* that address, which is wrong. The address is obtained with `&_sdata`. The idiomatic pattern is:

```plaintext
extern uint32_t _sidata;  /* LMA start of .data image in flash */
extern uint32_t _sdata;   /* VMA start of .data in RAM */
extern uint32_t _edata;   /* VMA end of .data in RAM */
extern uint32_t _sbss;
extern uint32_t _ebss;

uint32_t *src = &_sidata;         /* address of the symbol */
uint32_t *dst = &_sdata;
```

### 5. Startup Code

#### 5.1 Vector table and reset handler in C (Cortex-M, GCC)

```plaintext
#include <stdint.h>

extern uint32_t _estack;
extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss;
extern void (*__preinit_array_start[])(void);
extern void (*__preinit_array_end[])(void);
extern void (*__init_array_start[])(void);
extern void (*__init_array_end[])(void);

extern int  main(void);
extern void SystemInit(void);

void Reset_Handler(void);
void Default_Handler(void);

/* Weak aliases: application overrides by defining a function of the same name */
void NMI_Handler(void)        __attribute__((weak, alias("Default_Handler")));
void HardFault_Handler(void)  __attribute__((weak, alias("Default_Handler")));
void SysTick_Handler(void)    __attribute__((weak, alias("Default_Handler")));
void USART1_IRQHandler(void)  __attribute__((weak, alias("Default_Handler")));

/* Vector table placed in .isr_vector by the linker script */
__attribute__((section(".isr_vector"), used))
void (* const g_pfnVectors[])(void) =
{
    (void (*)(void))(&_estack),   /* 0: Initial MSP */
    Reset_Handler,                /* 1: Reset */
    NMI_Handler,                  /* 2: NMI */
    HardFault_Handler,            /* 3: HardFault */
    /* ... remaining core exceptions and device IRQs ... */
    SysTick_Handler,
    USART1_IRQHandler,
};

void Reset_Handler(void)
{
    /* 1. Copy initialized data from flash (LMA) to RAM (VMA) */
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;
    while (dst < &_edata) {
        *dst++ = *src++;
    }

    /* 2. Zero the .bss section */
    for (dst = &_sbss; dst < &_ebss; ) {
        *dst++ = 0U;
    }

    /* 3. Hardware/system initialization (clocks, FPU enable, VTOR) */
    SystemInit();

    /* 4. Run C++ static constructors / C constructors */
    for (void (**fn)(void) = __preinit_array_start; fn < __preinit_array_end; fn++) { (*fn)(); }
    for (void (**fn)(void) = __init_array_start;    fn < __init_array_end;    fn++) { (*fn)(); }

    /* 5. Enter application */
    (void)main();

    /* 6. main should never return in embedded firmware */
    for (;;) { }
}

void Default_Handler(void)
{
    for (;;) { }   /* trap unexpected interrupts for debugger inspection */
}
```

**Pitfalls in this code**

- The copy and zero loops are ordinary C compiled by the same compiler. If the compiler recognizes the pattern, it may replace the zero loop with a call to `memset`. That is safe only if `memset` does not itself depend on initialized globals. Some projects mark the handler with `__attribute__((naked))` or use `-fno-builtin` / `-ffreestanding` to control this.
- Because the handler is a normal C function, the compiler assumes the stack is already valid. On Cortex-M this holds because hardware loads MSP before the first instruction. On architectures that do not load SP automatically (e.g., RISC-V), the startup must be written in assembly to set SP first.
- If the device has ECC-protected SRAM, RAM must typically be written (initialized) before it is read, or reads may raise ECC faults. This is device-specific.

#### 5.2 Assembly startup (GNU as, Cortex-M)

```plaintext
    .syntax unified
    .cpu cortex-m4
    .thumb

    .global g_pfnVectors
    .global Reset_Handler

    .word _sidata
    .word _sdata
    .word _edata
    .word _sbss
    .word _ebss

    .section .text.Reset_Handler
    .weak Reset_Handler
    .type Reset_Handler, %function
Reset_Handler:
    ldr   sp, =_estack          /* redundant on Cortex-M but harmless; required on some cores */

    /* Copy .data */
    ldr   r0, =_sdata
    ldr   r1, =_edata
    ldr   r2, =_sidata
    movs  r3, #0
    b     LoopCopyDataInit
CopyDataInit:
    ldr   r4, [r2, r3]
    str   r4, [r0, r3]
    adds  r3, r3, #4
LoopCopyDataInit:
    adds  r4, r0, r3
    cmp   r4, r1
    bcc   CopyDataInit

    /* Zero .bss */
    ldr   r2, =_sbss
    ldr   r4, =_ebss
    movs  r3, #0
    b     LoopFillZerobss
FillZerobss:
    str   r3, [r2], #4
LoopFillZerobss:
    cmp   r2, r4
    bcc   FillZerobss

    bl    SystemInit
    bl    __libc_init_array     /* newlib: runs preinit/init arrays */
    bl    main
    b     .                     /* trap if main returns */
    .size Reset_Handler, .-Reset_Handler
```

`__libc_init_array` is provided by newlib/newlib-nano. It walks `.preinit_array` and `.init_array` and calls the legacy `_init()` function. Its availability depends on the C library in use.

#### 5.3 RISC-V startup differences

RISC-V has no hardware-loaded stack pointer and no standardized vector table format. A typical `crt0.S`:

```plaintext
    .section .init
    .globl _start
_start:
    .option push
    .option norelax
    la    gp, __global_pointer$     /* global pointer for linker relaxation */
    .option pop
    la    sp, _stack_top
    /* copy .data, zero .bss (same logic as above) */
    /* set mtvec to trap handler, enable interrupts as needed */
    call  main
1:  j     1b
```

The **global pointer (`gp`)** is initialized to enable linker relaxation of accesses to small data. Forgetting it results in incorrect addressing of `.sdata`/`.sbss` variables.

### 6. Memory Maps

#### 6.1 The architecture-level memory map

A memory map assigns address ranges to functional regions. On a typical Cortex-M MCU (addresses vary per device; the ARM architecture fixes only some ranges):

| Address range | Region | Notes |
| --- | --- | --- |
| `0x0000_0000` – `0x1FFF_FFFF` | Code region | Flash / boot alias / ROM |
| `0x2000_0000` – `0x3FFF_FFFF` | SRAM | Cacheable on some parts |
| `0x4000_0000` – `0x5FFF_FFFF` | Peripherals | Memory-mapped I/O (MMIO) |
| `0x6000_0000` – `0x9FFF_FFFF` | External RAM | FSMC/FMC-attached memory |
| `0xA000_0000` – `0xDFFF_FFFF` | External devices | Device dependent |
| `0xE000_0000` – `0xE00F_FFFF` | Private peripheral bus | NVIC, SysTick, SCB, debug (fixed by architecture) |
| `0xE010_0000` – `0xFFFF_FFFF` | Vendor-specific | Device dependent |

#### 6.2 A firmware-level memory map (planned partitioning)

A robot controller with a bootloader and A/B application slots might partition 1 MB of flash like this:

| Region | Origin | Length | Purpose |
| --- | --- | --- | --- |
| Bootloader | `0x0800_0000` | 32 KB | Verifies and launches application |
| Boot config / metadata | `0x0800_8000` | 32 KB | Active slot flag, version, CRC |
| Application slot A | `0x0801_0000` | 448 KB | Primary firmware image |
| Application slot B | `0x0808_0000` | 448 KB | Staged update image |
| Calibration / NVM data | `0x080F_0000` | 64 KB | Encoder offsets, PID gains, serial numbers |

RAM is partitioned similarly, and one region is often marked `.noinit` so that a reset-reason or crash record survives a warm reset.

```mermaid
flowchart TB
    subgraph FLASH_MAP["Flash 1 MB - 0x08000000"]
        BL["Bootloader 32 KB<br/>0x08000000"]
        META["Boot metadata 32 KB<br/>0x08008000"]
        A["App slot A 448 KB<br/>0x08010000"]
        B["App slot B 448 KB<br/>0x08080000"]
        CAL["Calibration 64 KB<br/>0x080F0000"]
    end
    BL --> META
    META -->|"select active"| A
    META -->|"or"| B
```

#### 6.3 Reading the linker map file

Passing `-Wl,-Map=firmware.map` makes the linker emit a map file. Key sections to inspect:

- **Memory Configuration** lists regions with origin, length, attributes.
- **Linker script and memory map** lists each output section, its address, size, and contributing object files.
- **Discarded input sections** shows what `--gc-sections` removed.
- **Cross Reference Table** shows which objects reference each symbol.

Useful companion commands:

```plaintext
arm-none-eabi-size firmware.elf          # text / data / bss totals
arm-none-eabi-objdump -h firmware.elf    # section headers with VMA and LMA
arm-none-eabi-nm --size-sort -S firmware.elf   # largest symbols
arm-none-eabi-readelf -l firmware.elf    # program headers (segments)
arm-none-eabi-objcopy -O binary firmware.elf firmware.bin
```

**Interpreting `size` output**

- `text` includes code and read-only data (flash usage), plus the `.data` initializer image.
- `data` is initialized RAM.
- `bss` is zero-initialized RAM.

$$\text{Flash usage} = \text{text} + \text{data}$$



$$\text{Static RAM usage} = \text{data} + \text{bss}$$

Stack and heap consumption is dynamic and not captured by these totals.

### 7. Placing Code and Data Deliberately

#### 7.1 Section attributes in C

```plaintext
/* Place a hot control-loop function in fast RAM */
__attribute__((section(".ccmram")))
void current_loop_isr_body(void) { /* ... */ }

/* Preserve a crash record across warm reset */
__attribute__((section(".noinit")))
volatile struct crash_record g_crash;

/* Force alignment for DMA descriptors */
__attribute__((aligned(32)))
static uint8_t dma_rx_buf[256];

/* Place calibration defaults at a fixed flash address via a dedicated section */
__attribute__((section(".calibration"), used))
const struct cal_data g_cal_defaults = { .kp = 1.2f, .ki = 0.05f };
```

For `.calibration` to land at a fixed address, the linker script needs a matching output section:

```plaintext
.calibration ORIGIN(CALFLASH) :
{
  KEEP(*(.calibration))
} >CALFLASH
```

#### 7.2 Relocating the vector table

When an application is launched by a bootloader, the vector table is not at the default location. Firmware must set the **Vector Table Offset Register (`SCB->VTOR`)** to the application's table address. The address must satisfy the device's alignment requirement, which depends on the number of vectors and is a power of two (consult the reference manual for the device). Set VTOR early, for example in `SystemInit()`.

```plaintext
SCB->VTOR = 0x08010000UL;   /* application slot A */
```

#### 7.3 Executing from RAM

Flash programming routines must run from RAM (code cannot execute from flash while flash is being erased or written on many devices). This is done by putting the function in a RAM-resident section that startup copies, or in a `.data`-like section with `AT> FLASH`.

#### 7.4 Bootloader-to-application hand-off

```plaintext
typedef void (*app_entry_t)(void);

void jump_to_app(uint32_t app_base)
{
    uint32_t app_sp    = *(volatile uint32_t *)(app_base);
    uint32_t app_reset = *(volatile uint32_t *)(app_base + 4U);

    /* Validate: SP must point into RAM, reset vector into the app region */
    if ((app_sp & 0x2FFE0000U) != 0x20000000U) { return; }

    __disable_irq();
    /* Deinitialize peripherals, clear pending interrupts, stop SysTick */
    SCB->VTOR = app_base;
    __set_MSP(app_sp);
    ((app_entry_t)app_reset)();
}
```

The sanity check on the stack pointer above is a common heuristic that is specific to the RAM layout of some STM32 parts. Adapt the mask to the target device.

### 8. Stack and Heap Layout

On most embedded ports the stack grows **downward** from the top of RAM, and the heap grows **upward** from the end of `.bss`. If they meet, memory corruption results.

```mermaid
flowchart TB
    T["RAM top = _estack"] --> S["Stack (grows down)"]
    S --> G["Free gap"]
    G --> H["Heap (grows up)"]
    H --> B[".bss"]
    B --> D[".data"]
    D --> O["RAM base"]
```

#### 8.1 Detection techniques

- **Stack painting**: fill the stack region with a known pattern (e.g., `0xDEADBEEF`) at startup, then periodically scan for the high-water mark.
- **MPU guard region**: configure a no-access region at the stack limit so an overflow raises a MemManage fault instead of silently corrupting memory.
- **Compiler support**: `-fstack-usage` emits per-function stack usage (`.su` files), and `-Wstack-usage=N` warns on large frames. `-fstack-protector` adds canaries (support in bare-metal builds depends on the toolchain and requires a `__stack_chk_guard` definition).
- **RTOS support**: RTOSes such as FreeRTOS provide per-task stack watermark APIs and optional overflow hooks.

#### 8.2 Multiple stacks

Cortex-M has two stack pointers, **MSP** (main, used by exceptions and startup) and **PSP** (process, typically used by RTOS tasks). Each RTOS task needs its own stack sized for its worst-case call depth plus exception frame overhead. Interrupt handlers run on MSP, so MSP must be sized for the deepest nesting of interrupts.

### 9. Memory Protection and Safety Considerations

- **MPU regions** are configured at run time, not by the linker script. The linker script is what makes MPU regions practical: aligning task stacks, peripheral windows, and privileged data to the power-of-two boundaries the MPU requires.
- **W^X policy**: keep executable regions non-writable and writable regions non-executable where the MPU supports it.
- **Safety-critical robotics** (e.g., functional safety under IEC 61508 or ISO 13849 context) often requires demonstrating that RAM and flash are tested at startup. Typical measures are a flash CRC check, a RAM march test run *before* `.data`/`.bss` initialization, and stack canaries. The specific test coverage required depends on the target safety integrity level and the applicable standard.
- **Watchdog interaction**: a long `.data` copy or RAM test on a large device can exceed the watchdog timeout. Either service the watchdog inside the loops or configure a window sufficient for startup. Behavior varies by device (some watchdogs cannot be disabled once started).

### 10. Practical Example: Diagnosing a Memory Map Failure

**Scenario**: A motor-control firmware update adds a lookup table. The build succeeds, but the robot joint jerks and resets intermittently.

**Investigation steps**

1. Run `arm-none-eabi-size firmware.elf` and compare with the previous build. If `.bss` grew, RAM headroom shrank.
2. Open the map file and locate `._user_heap_stack`. Check that its start address plus reserved size is still below `_estack`. The `ASSERT` in the linker script would catch a reservation overflow, but not a dynamic stack overflow.
3. Enable `-fstack-usage` and inspect `.su` files. A new recursive or large-frame function in the control loop is a common culprit.
4. Paint the stack, run the workload, and read the high-water mark from the debugger.
5. If a hard fault occurs, read the fault status registers (CFSR, HFSR, BFAR, MMFAR) and the stacked PC/LR to locate the faulting instruction.

**Output (illustrative excerpt of a map file section)**

```plaintext
.data           0x20000000      0x1a4 load address 0x0800a3f0
                0x20000000                . = ALIGN (0x4)
                0x20000000                _sdata = .
 *(.data*)
                0x200001a4                _edata = .

.bss            0x200001a4     0x2b10
                0x200001a4                _sbss = .
 *(.bss*)
                0x20002cb4                _ebss = .
```

The `load address` annotation on `.data` confirms that its LMA (flash) differs from its VMA (RAM).

### 11. Common Pitfalls and Debugging Checklist

**Key Points**

- **Symbol used as a value**: writing `_sdata` instead of `&_sdata`.
- **Missing `KEEP`**: with `-Wl,--gc-sections`, an unreferenced vector table is discarded and the device will not boot.
- **Unaligned sections**: forgetting `ALIGN(4)` leads to unaligned word copies and potential faults.
- **`.data` LMA mismatch**: if `AT> FLASH` is omitted, the image may not be stored where startup code expects it.
- **Wrong `VTOR` after bootloader jump**: interrupts vector into the bootloader's handlers, or into garbage.
- **Static initialization order**: C++ globals in different translation units have no guaranteed order of construction. Constructors that touch hardware before clocks are configured can fault. [Inference] Deferring hardware access to an explicit `init()` called from `main()` is the more robust pattern, though the trade-off depends on the codebase.
- **Newlib-nano heap** (`_sbrk`): the default `_sbrk` implementation relies on the `end` symbol from the linker script. If the symbol is missing, the link fails, and if it is wrong, the heap overlaps other data.
- **Stale flash**: debugger-based flashing may skip erased-sector verification. Confirm with a read-back checksum.
- **Different optimization levels**: startup loops may behave differently under `-O0` versus `-O2` if code depends on unspecified behavior. Test the release configuration.

### 12. Toolchain Equivalents

| Concept | GNU ld | ARM Keil (scatter) | IAR (ICF) | TI (CCS `.cmd`) |
| --- | --- | --- | --- | --- |
| Memory regions | `MEMORY {}` | Load/execution regions | `define region` | `MEMORY {}` |
| Section placement | `SECTIONS {}` | `*.o (+RO)` selectors | `place in` | `SECTIONS {}` |
| Separate LMA/VMA | `AT>` | Load vs execution region | `initialize by copy` | `load =` / `run =` |
| Keep section | `KEEP()` | `KEEP` / `--keep` | `keep` | `--retain` |

Concepts are transferable. Only syntax and vendor extensions differ.

### 13. Build Integration Example (CMake, Cortex-M)

```plaintext
set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)
set(CMAKE_C_COMPILER arm-none-eabi-gcc)

set(MCU_FLAGS "-mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16")
set(CMAKE_C_FLAGS "${MCU_FLAGS} -ffunction-sections -fdata-sections -Wall -fstack-usage")
set(CMAKE_EXE_LINKER_FLAGS
    "${MCU_FLAGS} -T${CMAKE_SOURCE_DIR}/STM32F407VG_FLASH.ld \
     -Wl,--gc-sections -Wl,-Map=${CMAKE_BINARY_DIR}/firmware.map,--cref \
     --specs=nano.specs --specs=nosys.specs -nostartfiles")

add_executable(firmware.elf src/main.c src/startup.c src/system.c)
```

- `-ffunction-sections -fdata-sections` plus `--gc-sections` lets the linker drop unused functions and data.
- `-nostartfiles` prevents the toolchain's default `crt0` from being linked when you supply your own startup.
- `--specs=nano.specs` selects newlib-nano (smaller footprint), and `--specs=nosys.specs` provides stub system calls.
- `--cref` adds the cross-reference table to the map file.

The `-nostartfiles` flag and the `.ld` name above are illustrative. Verify against your vendor's package and toolchain version.

### 14. Robotics and Automation Context

- **Real-time control loops**: place the interrupt handlers and inner-loop code in zero-wait-state RAM (tightly coupled or core-coupled memory) to reduce timing jitter. Flash wait states and instruction-cache misses affect determinism.
- **Bootloader and safe update**: robots deployed in the field need power-fail-safe firmware updates, hence dual-slot maps with a validated metadata region.
- **Persistent diagnostics**: `.noinit` crash records let a controller report the cause of a watchdog reset after reboot.
- **Fail-safe outputs**: startup code should place GPIO pins driving actuators, brakes, and enable lines into a known safe state as early as possible. Peripheral registers reset to defined values, but pin muxing and external pull resistors determine the electrical state before firmware runs, so the hardware design and startup code must be reviewed together.
- **Multi-core and heterogeneous SoCs**: robotic controllers increasingly use asymmetric multiprocessing (a Cortex-A application core alongside a Cortex-M real-time core). Each core has its own linker script and startup code, and shared memory regions must be carved out identically in both maps.
- **Traceability**: archive the `.map` and `.elf` files with each released build so field failures can be resolved back to symbols and addresses.

### 15. Exercises

1. Modify the linker script to add a 16 KB `.calibration` region at the end of flash, and add an `ASSERT` verifying that the application does not overlap it.
2. Write a startup routine that paints the stack with `0xA5A5A5A5` and a `stack_high_water()` function that returns unused bytes.
3. Convert the C reset handler to handle two RAM banks that each need separate `.data` copy loops.
4. Given a map file, compute flash and static RAM usage and the remaining headroom for a device with 256 KB flash and 64 KB RAM.
5. Implement a bootloader jump with validation of the application's SP and reset vector, and set VTOR correctly.

**Conclusion**

Startup code, linker scripts, and memory maps form the foundation on which every embedded application depends. The reset handler turns raw silicon into a C runtime environment, the linker script encodes the hardware's memory architecture and resolves the VMA/LMA distinction, and the memory map makes the resulting layout inspectable and verifiable. Mastery of these three artifacts lets engineers place time-critical code deterministically, partition flash for safe updates, detect stack and heap hazards, and diagnose faults at the address level. Exact register names, alignment rules, and reset behavior vary by vendor and device, so always confirm details against the reference manual and errata for the target part.

**Related Topics**

- Bootloader design and secure boot chains
- Memory Protection Unit (MPU) configuration and privilege separation
- Interrupt vector tables, NVIC priorities, and exception handling
- Fault handlers, hard fault analysis, and post-mortem debugging
- C runtime internals: newlib, picolibc, and `_sbrk` heap management
- Static versus dynamic memory allocation policies for real-time systems
- RTOS task stacks and context switching
- Position-independent code and relocatable firmware images
- Firmware update mechanisms (A/B slots, delta updates, rollback protection)
- Functional safety start-up self-tests (RAM march, flash CRC, watchdog)
- Cache, TCM, and DMA coherency considerations
- Linker map analysis and binary size optimization
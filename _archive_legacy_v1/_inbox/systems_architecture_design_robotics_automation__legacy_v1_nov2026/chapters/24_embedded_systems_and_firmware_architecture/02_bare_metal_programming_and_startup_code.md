## Bare Metal Programming and Startup Code


### Overview

Bare metal programming means writing firmware that runs directly on the processor with no operating system between the code and the hardware. The program owns the reset vector, the memory map, every peripheral register, and every interrupt. In robotics and automation it is the usual choice for motor drive loops, safety-critical I/O, sensor sampling, and the low-level layer beneath a higher-level planner.

Startup code is the first code that executes after reset. Its job is to turn raw silicon (a stack pointer, a program counter, and uninitialized RAM) into a state where compiled C or C++ can run. Without it, global variables would hold garbage and `main()` would never be reached reliably.

**Key Points**

- The CPU does not "run a program" at reset. It fetches a few hardware-defined words (on Cortex-M, the initial stack pointer and the reset vector) and begins executing.
- Startup code must establish the stack, copy initialized data from non-volatile memory to RAM, zero uninitialized data, configure essential hardware, and call `main()`.
- The linker script defines where code and data live. The startup code consumes symbols the linker script exports.
- Peripherals are accessed through memory-mapped registers. The `volatile` qualifier is mandatory for correctness.
- Timing is deterministic only when the design makes it so. Interrupt priorities, watchdogs, and clock configuration are the designer's responsibility.
- Examples below use ARM Cortex-M (STM32F4-class addresses) with the GNU Arm Embedded toolchain. Addresses, memory sizes, and register layouts are device-specific. Verify them against the device reference manual.

### Bare Metal vs RTOS vs Embedded Linux

| Aspect | Bare Metal | RTOS | Embedded Linux |
| --- | --- | --- | --- |
| Scheduler | None (super loop, ISRs, or a hand-built scheduler) | Preemptive/cooperative kernel | Preemptive, general-purpose |
| Latency determinism | Highest, fully designer-controlled | High, bounded by kernel design | Lower unless using PREEMPT_RT |
| Memory footprint | Smallest (KBs) | Small (tens of KBs) | Large (MBs) |
| MMU/memory protection | Not required | Optional (MPU) | Required (MMU) |
| Typical robotics use | Current-loop control, safety stop, sensor ISR | Multi-task sensor fusion, comms stacks | Perception, planning, ROS nodes |
| Development effort | High for large systems | Moderate | Moderate, with a heavy toolchain |

Choose bare metal when the task set is small and fixed, timing must be provable, or resources are very constrained. Choose an RTOS when concurrency and modularity outgrow what a hand-written loop can manage cleanly.

### The Boot Sequence

On an ARM Cortex-M core, reset behavior is defined by the architecture. The core reads the first two words of the vector table:

1. Word 0 (offset `0x00`) is loaded into the Main Stack Pointer (MSP).
2. Word 1 (offset `0x04`) is loaded into the Program Counter. This is the address of the reset handler, with bit 0 set to indicate Thumb state.

The vector table is mapped at address `0x00000000` at reset. Many devices alias flash or boot memory there, so the physical location varies by device and boot-pin configuration.

```mermaid
flowchart TD
    A["Power-on / reset released"] --> B["Core loads MSP from vector table word 0"]
    B --> C["Core loads PC from vector table word 1 (Reset_Handler)"]
    C --> D["Early init: FPU enable, watchdog handling, reset-cause capture"]
    D --> E["Copy .data image from Flash to RAM"]
    E --> F["Zero .bss in RAM"]
    F --> G["SystemInit: clocks, flash wait states, VTOR"]
    G --> H["C runtime init: __libc_init_array, static constructors"]
    H --> I["main()"]
    I --> J["Peripheral and driver init"]
    J --> K["Super loop + interrupt service routines"]
```

### Memory Map and Linker Sections

The compiler places each symbol into a section. The linker script assigns sections to memory regions and exports boundary symbols that startup code uses.

| Section | Contents | Stored in | Lives at runtime in |
| --- | --- | --- | --- |
| `.isr_vector` | Vector table | Flash | Flash |
| `.text` | Machine code | Flash | Flash |
| `.rodata` | Constants, string literals | Flash | Flash |
| `.data` | Initialized globals/statics | Flash (load image, LMA) | RAM (runtime address, VMA) |
| `.bss` | Zero/uninitialized globals/statics | Not stored (size only) | RAM |
| Heap | Dynamic allocation (`malloc`) | n/a | RAM, grows toward higher addresses |
| Stack | Call frames, locals | n/a | RAM, grows toward lower addresses (full-descending on ARM) |

The key concept is the split between the Load Memory Address (LMA), where `.data` is stored, and the Virtual Memory Address (VMA), where code expects it at runtime. Startup code bridges the two by copying.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" role="img" font-family="sans-serif" font-size="13">
<title>Bare Metal Memory Layout: Flash vs RAM (svg_diagram)</title>
<rect width="720" height="440" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Bare Metal Memory Layout: Flash vs RAM (svg_diagram)</text>
<text x="160" y="50" text-anchor="middle" font-weight="bold" fill="#111827">FLASH 0x0800_0000</text>
<text x="560" y="50" text-anchor="middle" font-weight="bold" fill="#111827">RAM 0x2000_0000</text>
<rect x="60" y="64" width="200" height="36" fill="#fde68a" stroke="#374151" />
<text x="160" y="87" text-anchor="middle" fill="#111827">.isr_vector</text>
<rect x="60" y="100" width="200" height="100" fill="#bfdbfe" stroke="#374151" />
<text x="160" y="155" text-anchor="middle" fill="#111827">.text (code)</text>
<rect x="60" y="200" width="200" height="50" fill="#c7d2fe" stroke="#374151" />
<text x="160" y="230" text-anchor="middle" fill="#111827">.rodata</text>
<rect x="60" y="250" width="200" height="50" fill="#bbf7d0" stroke="#374151" />
<text x="160" y="270" text-anchor="middle" fill="#111827">.data load image</text>
<text x="160" y="288" text-anchor="middle" font-size="11" fill="#111827">(LMA, _sidata)</text>
<rect x="60" y="300" width="200" height="60" fill="#f3f4f6" stroke="#374151" stroke-dasharray="5,4" />
<text x="160" y="334" text-anchor="middle" fill="#111827">unused flash</text>
<rect x="460" y="64" width="200" height="50" fill="#bbf7d0" stroke="#374151" />
<text x="560" y="84" text-anchor="middle" fill="#111827">.data (runtime copy)</text>
<text x="560" y="102" text-anchor="middle" font-size="11" fill="#111827">(VMA, _sdata to _edata)</text>
<rect x="460" y="114" width="200" height="50" fill="#fecaca" stroke="#374151" />
<text x="560" y="144" text-anchor="middle" fill="#111827">.bss (zero-filled)</text>
<rect x="460" y="164" width="200" height="60" fill="#e9d5ff" stroke="#374151" />
<text x="560" y="198" text-anchor="middle" fill="#111827">heap (grows down the page)</text>
<rect x="460" y="224" width="200" height="50" fill="#f3f4f6" stroke="#374151" stroke-dasharray="5,4" />
<text x="560" y="254" text-anchor="middle" fill="#111827">free RAM</text>
<rect x="460" y="274" width="200" height="70" fill="#fed7aa" stroke="#374151" />
<text x="560" y="304" text-anchor="middle" fill="#111827">stack (grows up the page)</text>
<text x="560" y="322" text-anchor="middle" font-size="11" fill="#111827">toward lower addresses</text>
<text x="560" y="364" text-anchor="middle" font-size="12" fill="#111827">_estack = end of RAM = initial MSP</text>
<path d="M260,275 C360,275 360,89 456,89" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#arrow)" />
<text x="366" y="182" font-size="12" fill="#111827">copy at reset</text>
<text x="360" y="410" text-anchor="middle" font-size="11" fill="#374151">Illustrative STM32F4-class addresses; consult the device memory map.</text>
</svg>

### The Vector Table

On Cortex-M, the vector table is an array of 32-bit words. Entry 0 is the initial stack pointer. Entries 1 and up are exception and interrupt handlers, indexed by exception number.

| Index | Exception | Notes |
| --- | --- | --- |
| 0 | Initial MSP | Not a handler, a stack address |
| 1 | Reset | Entry point |
| 2 | NMI | Non-maskable interrupt |
| 3 | HardFault | Escalation target for unhandled faults |
| 4 | MemManage | Requires MPU |
| 5 | BusFault | Bus errors |
| 6 | UsageFault | Undefined instruction, unaligned access, etc. |
| 7–10 | Reserved |  |
| 11 | SVCall | Supervisor call |
| 12 | DebugMonitor |  |
| 13 | Reserved |  |
| 14 | PendSV | Context-switch hook for RTOSes |
| 15 | SysTick | System timer |
| 16+ | IRQ0, IRQ1, ... | Vendor peripheral interrupts |

The vector table must be aligned to a power of two at least as large as the table. The exact minimum is device-dependent, so consult the reference manual for the core and implementation.

**Example**

```c
#include <stdint.h>

typedef void (*isr_t)(void);

extern uint32_t _estack;

void Reset_Handler(void);
void Default_Handler(void);

/* Weak aliases: any handler not defined elsewhere falls back to Default_Handler. */
void NMI_Handler(void)         __attribute__((weak, alias("Default_Handler")));
void HardFault_Handler(void)   __attribute__((weak, alias("Default_Handler")));
void MemManage_Handler(void)   __attribute__((weak, alias("Default_Handler")));
void BusFault_Handler(void)    __attribute__((weak, alias("Default_Handler")));
void UsageFault_Handler(void)  __attribute__((weak, alias("Default_Handler")));
void SVC_Handler(void)         __attribute__((weak, alias("Default_Handler")));
void PendSV_Handler(void)      __attribute__((weak, alias("Default_Handler")));
void SysTick_Handler(void)     __attribute__((weak, alias("Default_Handler")));
void TIM2_IRQHandler(void)     __attribute__((weak, alias("Default_Handler")));

__attribute__((section(".isr_vector"), used))
const isr_t g_vector_table[] = {
    (isr_t)(uintptr_t)&_estack,   /* 0: initial MSP        */
    Reset_Handler,                /* 1: Reset              */
    NMI_Handler,                  /* 2: NMI                */
    HardFault_Handler,            /* 3: HardFault          */
    MemManage_Handler,            /* 4: MemManage          */
    BusFault_Handler,             /* 5: BusFault           */
    UsageFault_Handler,           /* 6: UsageFault         */
    0, 0, 0, 0,                   /* 7-10: reserved        */
    SVC_Handler,                  /* 11: SVCall            */
    0,                            /* 12: DebugMonitor      */
    0,                            /* 13: reserved          */
    PendSV_Handler,               /* 14: PendSV            */
    SysTick_Handler,              /* 15: SysTick           */
    /* Device IRQs start here; order is dictated by the vendor's IRQ numbering. */
    TIM2_IRQHandler,              /* placeholder position, device-specific */
};

void Default_Handler(void)
{
    for (;;) { /* trap: unexpected interrupt */ }
}
```

The weak-alias pattern lets application code override any handler simply by defining a function with the same name, with no registration API.

### The Linker Script

The linker script maps sections to regions and exports symbols for the startup code.

```ld
ENTRY(Reset_Handler)

MEMORY
{
  FLASH (rx)  : ORIGIN = 0x08000000, LENGTH = 1024K
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

_Min_Heap_Size  = 0x400;
_Min_Stack_Size = 0x800;
_estack = ORIGIN(RAM) + LENGTH(RAM);   /* initial MSP: top of RAM */

SECTIONS
{
  .isr_vector :
  {
    . = ALIGN(4);
    KEEP(*(.isr_vector))               /* KEEP survives --gc-sections */
    . = ALIGN(4);
  } > FLASH

  .text :
  {
    . = ALIGN(4);
    *(.text*)
    *(.rodata*)
    . = ALIGN(4);
    _etext = .;
  } > FLASH

  .init_array :                        /* C++ static constructors / __attribute__((constructor)) */
  {
    PROVIDE_HIDDEN(__init_array_start = .);
    KEEP(*(SORT(.init_array.*)))
    KEEP(*(.init_array*))
    PROVIDE_HIDDEN(__init_array_end = .);
  } > FLASH

  _sidata = LOADADDR(.data);           /* flash address of the .data load image */

  .data :
  {
    . = ALIGN(4);
    _sdata = .;
    *(.data*)
    . = ALIGN(4);
    _edata = .;
  } > RAM AT> FLASH                    /* VMA in RAM, LMA in FLASH */

  .bss (NOLOAD) :
  {
    . = ALIGN(4);
    _sbss = .;
    *(.bss*)
    *(COMMON)
    . = ALIGN(4);
    _ebss = .;
  } > RAM

  ._user_heap_stack (NOLOAD) :         /* build-time check that heap+stack fit */
  {
    . = ALIGN(8);
    PROVIDE(end = .);
    . = . + _Min_Heap_Size;
    . = . + _Min_Stack_Size;
    . = ALIGN(8);
  } > RAM
}
```

**Key Points**

- `AT> FLASH` is what creates the LMA/VMA split for `.data`.
- `KEEP()` prevents the linker from discarding the vector table when the build uses `-Wl,--gc-sections`, because nothing references it by name.
- The `._user_heap_stack` section produces a link-time error if static data plus the reserved heap and stack no longer fit in RAM.
- The RAM budget is:

$$RAM_{total} \ge S_{.data} + S_{.bss} + S_{heap} + S_{stack}$$

### Startup Code in C

The reset handler runs with only the hardware-loaded stack pointer valid. It cannot rely on initialized globals until the copy completes.

**Example**

```c
#include <stdint.h>

extern uint32_t _sidata;   /* flash address of .data image */
extern uint32_t _sdata;    /* RAM start of .data           */
extern uint32_t _edata;    /* RAM end of .data             */
extern uint32_t _sbss;     /* RAM start of .bss            */
extern uint32_t _ebss;     /* RAM end of .bss              */

extern void SystemInit(void);
extern void __libc_init_array(void);
extern int  main(void);

/* Prevent the compiler from converting these loops into memcpy/memset calls,
   which may not be safe to call before the runtime is initialized.
   Behavior varies by compiler version and optimization level. */
__attribute__((optimize("no-tree-loop-distribute-patterns")))
void Reset_Handler(void)
{
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;

    /* 1. Copy initialized data from Flash to RAM */
    while (dst < &_edata) {
        *dst++ = *src++;
    }

    /* 2. Zero the .bss section */
    for (dst = &_sbss; dst < &_ebss; ) {
        *dst++ = 0u;
    }

    /* 3. Hardware bring-up: FPU, clocks, flash latency, VTOR */
    SystemInit();

    /* 4. Run C runtime initializers (static constructors, init_array) */
    __libc_init_array();

    /* 5. Application */
    (void)main();

    /* 6. main() should never return in firmware; trap if it does */
    for (;;) { }
}
```

### Startup Code in Assembly

An assembly reset handler gives full control over what happens before any C code executes. This matters when a bootloader is chained or when the stack must be set explicitly.

```asm
    .syntax unified
    .cpu cortex-m4
    .thumb

    .section .text.Reset_Handler
    .global Reset_Handler
    .type   Reset_Handler, %function
Reset_Handler:
    ldr   r0, =_estack          @ redundant on hardware reset, useful when
    mov   sp, r0                @ jumping here from a bootloader

    ldr   r0, =_sdata           @ copy .data
    ldr   r1, =_edata
    ldr   r2, =_sidata
copy_loop:
    cmp   r0, r1
    bhs   copy_done
    ldr   r3, [r2], #4
    str   r3, [r0], #4
    b     copy_loop
copy_done:

    ldr   r0, =_sbss            @ zero .bss
    ldr   r1, =_ebss
    movs  r2, #0
zero_loop:
    cmp   r0, r1
    bhs   zero_done
    str   r2, [r0], #4
    b     zero_loop
zero_done:

    bl    SystemInit
    bl    __libc_init_array
    bl    main
hang:
    b     hang
    .size Reset_Handler, . - Reset_Handler
```

### Early Hardware Initialization

`SystemInit` typically performs the following steps. Exact registers vary by vendor.

1. Enable the floating-point unit if the build uses a hard-float ABI. On Cortex-M4F, set CP10/CP11 full access in `CPACR` (`0xE000ED88`) and then execute `DSB` and `ISB`.
2. Configure flash wait states before raising the clock frequency. Running faster than the flash can supply instructions causes faults or corruption.
3. Configure the clock tree (oscillator, PLL, bus prescalers).
4. Set `VTOR` (`0xE000ED08`) if the vector table is not at the default location, such as when a bootloader precedes the application.

```c
#define REG32(addr)  (*(volatile uint32_t *)(addr))
#define SCB_CPACR    REG32(0xE000ED88u)
#define SCB_VTOR     REG32(0xE000ED08u)

extern const uint32_t g_vector_table[];

void SystemInit(void)
{
#if defined(__FPU_PRESENT) && (__FPU_PRESENT == 1)
    SCB_CPACR |= (0xFu << 20);               /* CP10 and CP11: full access */
    __asm volatile ("dsb\n\tisb" ::: "memory");
#endif
    SCB_VTOR = (uint32_t)g_vector_table;     /* point at our own table */
    /* flash latency, PLL, bus prescalers: device-specific */
}
```

**Key Points**

- If a hardware watchdog is enabled at reset (via option bytes or fuses on some devices), it may expire during a large `.data` copy or a slow oscillator startup. Check the device's reset defaults, and refresh the watchdog early in `Reset_Handler` if necessary.
- Capture the reset cause register (power-on, watchdog, software, brown-out) before clearing it. Robots benefit from knowing why they restarted.

### Memory-Mapped I/O and `volatile`

Peripherals appear as addresses. Reading or writing them triggers hardware behavior. The `volatile` qualifier tells the compiler that every access is observable and must not be removed, merged, or reordered relative to other volatile accesses.

**Example**

```c
#include <stdint.h>

#define REG32(addr)   (*(volatile uint32_t *)(addr))

/* STM32F4-family example addresses; verify for your device */
#define RCC_AHB1ENR   REG32(0x40023830u)
#define GPIOA_MODER   REG32(0x40020000u)
#define GPIOA_BSRR    REG32(0x40020018u)

#define LED_PIN       5u

void led_init(void)
{
    RCC_AHB1ENR |= (1u << 0);                                   /* clock GPIOA */
    GPIOA_MODER  = (GPIOA_MODER & ~(3u << (LED_PIN * 2u)))
|  (1u << (LED_PIN * 2u));                     /* output mode */
}

void led_on(void)  { GPIOA_BSRR = (1u << LED_PIN);        }    /* atomic set   */
void led_off(void) { GPIOA_BSRR = (1u << (LED_PIN + 16u)); }   /* atomic reset */
```

Using a bit set/reset register (BSRR) avoids a read-modify-write on the output data register, so an interrupt cannot corrupt the operation midway.

A struct-based register map is the conventional scalable approach:

```c
typedef struct {
    volatile uint32_t MODER;    /* 0x00 */
    volatile uint32_t OTYPER;   /* 0x04 */
    volatile uint32_t OSPEEDR;  /* 0x08 */
    volatile uint32_t PUPDR;    /* 0x0C */
    volatile uint32_t IDR;      /* 0x10 */
    volatile uint32_t ODR;      /* 0x14 */
    volatile uint32_t BSRR;     /* 0x18 */
} GPIO_TypeDef;

#define GPIOA ((GPIO_TypeDef *)0x40020000u)
```

Vendor CMSIS headers provide these definitions, so hand-written maps are rarely needed in production.

### Timing: SysTick and the Control Tick

SysTick is a 24-bit down-counter built into Cortex-M cores. Its registers are `CTRL` (`0xE000E010`), `LOAD` (`0xE000E014`), and `VAL` (`0xE000E018`). In `CTRL`, bit 0 enables the counter, bit 1 enables the interrupt, and bit 2 selects the processor clock as the source.

The tick period for reload value $LOAD$ is:

$$T_{tick} = \frac{LOAD + 1}{f_{CPU}}$$

Solving for the reload value at a target tick rate:

$$LOAD = \frac{f_{CPU}}{f_{tick}} - 1$$

For a 168 MHz core at 1 kHz, $LOAD = 167999$, which fits in the 24-bit limit of 16,777,215.

```c
#define SYST_CSR  REG32(0xE000E010u)
#define SYST_RVR  REG32(0xE000E014u)
#define SYST_CVR  REG32(0xE000E018u)

static volatile uint32_t g_ticks_ms;

void systick_init(uint32_t cpu_hz, uint32_t tick_hz)
{
    SYST_RVR = (cpu_hz / tick_hz) - 1u;
    SYST_CVR = 0u;
    SYST_CSR = (1u << 2) | (1u << 1) | (1u << 0);   /* CPU clock, IRQ on, enable */
}

void SysTick_Handler(void)
{
    g_ticks_ms++;
}
```

An aligned 32-bit read of `g_ticks_ms` is a single-copy-atomic access on Cortex-M. A 64-bit counter is not, and needs a critical section or a retry loop to read consistently.

### Firmware Architectures

Bare metal firmware is usually organized as one of the following patterns.

| Pattern | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Polling super loop | One `while(1)` calls each task in turn | Simplest, easy to reason about | Latency equals the sum of all task times |
| Foreground/background | ISRs (foreground) capture events; the main loop (background) processes them | Good responsiveness for events | Shared-data hazards need care |
| Cooperative scheduler | Tasks registered with periods; the loop dispatches those that are due | Structured, still no preemption | One long task delays all others |
| Event-driven state machine | Events drive explicit state transitions | Verifiable behavior, good for safety logic | Needs discipline to keep states manageable |

**Example**

A 1 kHz motor control loop in the foreground/background pattern:

```c
static volatile uint32_t g_ticks_ms;      /* incremented by SysTick_Handler */
static uint32_t g_overruns;

int main(void)
{
    clock_init();
    gpio_init();             /* outputs to a safe state first */
    pwm_init();
    encoder_init();
    watchdog_init();
    systick_init(168000000u, 1000u);

    uint32_t last = g_ticks_ms;

    for (;;) {
        uint32_t now = g_ticks_ms;
        uint32_t elapsed = (uint32_t)(now - last);   /* wrap-safe subtraction */

        if (elapsed >= 1u) {
            if (elapsed > 1u) { g_overruns++; }      /* missed deadline detector */
            last = now;
            control_step();                          /* read encoder, PID, update PWM */
            watchdog_kick();
        }

        comms_poll();                                /* lower-priority work */
    }
}
```

Computing elapsed ticks by subtraction rather than using a boolean flag detects missed deadlines, because a flag collapses multiple pending ticks into one.

CPU utilization of an ISR-driven loop is:

$$U = \frac{t_{exec}}{T_{loop}}$$

For example, a control step that takes 18 µs in a 1 ms loop uses $U = 0.018$ (1.8%). The figure is illustrative, and real values must be measured on the target.

### Interrupts, Priorities, and Critical Sections

The Nested Vectored Interrupt Controller (NVIC) assigns each interrupt a priority. A lower numeric value means higher urgency, and a higher-priority interrupt can preempt a lower-priority handler. The number of implemented priority bits is device-specific.

Data shared between an ISR and the main loop must be declared `volatile`. Any multi-word or read-modify-write access needs protection.

```c
static inline uint32_t irq_save(void)
{
    uint32_t primask;
    __asm volatile ("mrs %0, primask\n\tcpsid i" : "=r"(primask) :: "memory");
    return primask;
}

static inline void irq_restore(uint32_t primask)
{
    __asm volatile ("msr primask, %0" :: "r"(primask) : "memory");
}

/* Usage: atomically snapshot a multi-field setpoint shared with an ISR */
typedef struct { int32_t target_velocity; int32_t target_position; } setpoint_t;
static volatile setpoint_t g_setpoint;

setpoint_t setpoint_read(void)
{
    uint32_t pm = irq_save();
    setpoint_t copy = { g_setpoint.target_velocity, g_setpoint.target_position };
    irq_restore(pm);
    return copy;
}
```

Saving and restoring `PRIMASK`, rather than blindly re-enabling interrupts, makes the critical section safe to nest. Keep critical sections short, since they add directly to worst-case interrupt latency.

### Fault Handling

When a Cortex-M core hits an unrecoverable error, such as a bad pointer, an unaligned access where disallowed, or an undefined instruction, it escalates to HardFault. A diagnostic handler extracts the stacked register frame, which holds `r0-r3, r12, lr, pc, xpsr` in that order.

```c
#include <stdint.h>

void hardfault_c(uint32_t *frame)
{
    volatile uint32_t r0  = frame[0];
    volatile uint32_t lr  = frame[5];
    volatile uint32_t pc  = frame[6];   /* address of the faulting instruction */
    volatile uint32_t psr = frame[7];
    (void)r0; (void)lr; (void)pc; (void)psr;

    /* Robotics: drive outputs to a safe state before anything else */
    motor_outputs_disable();

    for (;;) { /* let the watchdog reset the system, or halt for a debugger */ }
}

__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst   lr, #4        \n"   /* EXC_RETURN bit 2: which stack was in use */
        "ite   eq            \n"
        "mrseq r0, msp       \n"
        "mrsne r0, psp       \n"
        "b     hardfault_c   \n"
    );
}
```

Inline assembly syntax and naked-function behavior can differ across GCC versions. Check the generated disassembly. In a safety-oriented robot, the fault handler's first responsibility is to place actuators in a defined safe state.

### Building and Inspecting

**Example**

```make
CC      = arm-none-eabi-gcc
CPU     = -mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16
CFLAGS  = $(CPU) -O2 -g3 -Wall -Wextra -ffreestanding \
          -ffunction-sections -fdata-sections
LDFLAGS = $(CPU) -T linker.ld -nostartfiles --specs=nano.specs \
          -Wl,--gc-sections -Wl,-Map=build/fw.map

SRC = startup.c system.c main.c

build/fw.elf: $(SRC) linker.ld
	@mkdir -p build
	$(CC) $(CFLAGS) $(SRC) $(LDFLAGS) -o $@
	arm-none-eabi-size $@
	arm-none-eabi-objcopy -O binary $@ build/fw.bin
```

- `-nostartfiles` stops the toolchain from linking its default `crt0`, so the project's own startup code is used.
- `-ffreestanding` tells the compiler not to assume a hosted environment.
- When linking a C library such as newlib-nano, supply the system-call stubs it needs (for example `_sbrk` for `malloc`), or link `--specs=nosys.specs` for empty stubs.

Verification commands:

```bash
arm-none-eabi-size build/fw.elf
arm-none-eabi-nm -S --size-sort build/fw.elf | tail
arm-none-eabi-objdump -h build/fw.elf                    # section LMA/VMA
arm-none-eabi-objdump -s -j .isr_vector build/fw.elf     # dump the vector table
arm-none-eabi-objdump -d build/fw.elf | less             # disassembly
```

**Output**

Illustrative `arm-none-eabi-size` result (values depend entirely on the project):



```
   text    data     bss     dec     hex filename
   3120      16    1056    4192    1060 build/fw.elf
```

- `text` is code plus read-only data in Flash.
- `data` is the initialized-variable image, stored in Flash and copied to RAM.
- `bss` is zero-initialized RAM that costs no Flash.

On the target, a typical debug session uses OpenOCD or a vendor GDB server with `arm-none-eabi-gdb`. A first sanity check is to halt at reset and confirm that `$sp` equals the first vector-table word and `$pc` equals the reset handler.

### Application Handoff and Bootloaders

A bootloader occupies the start of Flash and jumps to an application stored at a higher address. The application's own vector table lives at its base address, so the hand-off must:

1. Validate the image (stack pointer in the RAM range, reset vector in the Flash range, CRC or signature).
2. Disable interrupts and stop any peripherals or SysTick the bootloader started.
3. Set `VTOR` to the application's vector table.
4. Load MSP from the application's word 0 and branch to its word 1.

```c
#define SCB_VTOR  REG32(0xE000ED08u)

void jump_to_app(uint32_t app_base)
{
    uint32_t app_sp = *(volatile uint32_t *)(app_base);
    uint32_t app_pc = *(volatile uint32_t *)(app_base + 4u);

    __asm volatile ("cpsid i" ::: "memory");
    SYST_CSR = 0u;                                /* stop SysTick */
    SCB_VTOR = app_base;
    __asm volatile ("msr msp, %0\n\tbx %1" :: "r"(app_sp), "r"(app_pc) : );
}
```

Changing MSP from compiled C code can interact with compiler-generated stack accesses, and behavior varies by toolchain and optimization. Production bootloaders often implement this step as a naked function or assembly stub. The linker script for the application must also use a Flash `ORIGIN` equal to its actual base address.

### Beyond Cortex-M

The same startup responsibilities apply on other architectures, with different mechanics.

**RISC-V**

There is no hardware-loaded stack pointer or vector table at reset. The core begins at an implementation-defined reset address, so the startup code must set up everything itself:

```asm
    .section .init
    .global _start
_start:
    .option push
    .option norelax
    la    gp, __global_pointer$     # linker-relaxation global pointer
    .option pop
    la    sp, _stack_top
    la    t0, trap_entry
    csrw  mtvec, t0                 # trap vector base
    # copy .data from flash, zero .bss (same loops as above)
    call  main
1:  j     1b
```

**AVR (8-bit, Harvard architecture)**

The vector table sits at flash address 0, with one jump per interrupt. The `avr-libc` startup code sets up `SREG`, the stack pointer, copies `.data` from flash (program memory is a separate address space), and zeroes `.bss` before calling `main()`.

**Multicore parts**

Often one core boots first and releases the others. Each secondary core needs its own stack, and shared peripherals need ownership rules. The release mechanism is device-specific.

### Robotics-Specific Considerations

- **Safe outputs at reset.** GPIO pins are typically high-impedance until firmware configures them. Use hardware pull-downs (or pull-ups, depending on driver polarity) on motor-driver enables so actuators stay off during boot, bootloader execution, and faults.
- **Watchdog strategy.** Refresh the watchdog only after confirming the control loop completed, not from a timer ISR. An ISR-fed watchdog keeps the system "alive" while the control loop is stuck.
- **Brown-out detection.** Enable it and treat a brown-out reset as a distinct cause. Motor inrush can sag the supply rail.
- **Determinism.** Measure worst-case ISR execution with a GPIO toggle and an oscilloscope or a cycle counter (such as the DWT cycle counter where available), rather than assuming.
- **Image integrity.** Verify a CRC over the application image at boot. Consider dual-bank or A/B update layouts so a failed firmware update does not brick a robot in the field.
- **Stack sizing.** Estimate worst-case stack depth with static analysis (`-fstack-usage`), and add a stack canary or watermark check at runtime. Stack overflow into `.bss` or `.data` corrupts memory silently on parts with no MPU.

### Common Pitfalls

| Symptom | Likely cause |
| --- | --- |
| Hangs before `main()` | Wrong `_estack`, vector table not at the expected address, or the watchdog expiring during startup |
| Globals hold garbage | `.data` copy or `.bss` zeroing skipped, or the wrong linker symbols used |
| Works at `-O0`, fails at `-O2` | Missing `volatile` on registers or ISR-shared variables, or startup loops turned into `memset`/`memcpy` calls |
| Random HardFaults after enabling floating point | FPU not enabled in `CPACR`, or a stack alignment problem |
| Handler never runs | Vector table entry in the wrong position, not `KEEP`-ed, or `VTOR` pointing elsewhere |
| ISR fires once and never again | Pending flag in the peripheral not cleared inside the handler |
| Crashes after clock increase | Flash wait states not raised before the PLL switch |
| Linker error: region overflow | `.data`/`.bss`/heap/stack budget exceeded |

Stack alignment: the ARM procedure call standard requires 8-byte stack alignment at public interfaces. A custom startup or context-switch path that breaks this can fault when the compiler emits double-word accesses.

**Conclusion**

Bare metal firmware begins with a small, precise contract between hardware, linker, and startup code. The hardware supplies a stack pointer and a reset vector. The linker script places sections and exports boundary symbols. The reset handler copies `.data`, zeroes `.bss`, configures clocks and the FPU, runs C runtime initialization, and calls `main()`. Everything above that layer, including register access with `volatile`, interrupt-safe data sharing, deterministic tick scheduling, fault handling, and safe-state design, depends on that foundation being correct. Understanding it makes boot failures diagnosable by inspecting the map file, the vector table, and the registers at reset.

**Related Topics**

- Linker script design: multiple memory regions, CCM/TCM RAM, overlay and custom sections
- CMSIS and vendor HAL/LL layers versus direct register programming
- NVIC priority grouping and interrupt latency analysis
- Memory Protection Unit (MPU) configuration for fault isolation
- DMA-driven peripheral pipelines for sensor acquisition
- Bootloader design: secure boot, signed images, A/B updates, and DFU
- Watchdog architectures (independent and windowed) and safe-state design
- Cooperative schedulers and run-to-completion state machines
- RTOS integration: PendSV, SVC, and context switching on Cortex-M
- Static analysis of stack usage and worst-case execution time (WCET)
- RISC-V startup and trap handling (`mtvec`, CSRs, PMP)
- Low-power modes and wake-up reset paths
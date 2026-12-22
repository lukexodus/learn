## Interrupts and Exception Handling


### Introduction

An **interrupt** is a hardware or software signal that causes a processor to suspend its current instruction stream, run a dedicated handler (an *Interrupt Service Routine*, ISR), and then resume the suspended work. An **exception** is the broader term for any event that redirects control to a handler. It covers asynchronous interrupts as well as synchronous events such as faults, traps, and system calls raised by the executing instruction itself.

In Cyber-Physical Systems (CPS) and Industry 4.0 equipment, the controller must react to physical events within bounded time: encoder edges, ADC conversions in a motor drive, fieldbus sync pulses, emergency-stop inputs, and power-fail warnings. Polling alone wastes cycles and makes latency depend on loop length. Interrupts give event-driven, prioritized, low-latency responses. Exception handling gives the system a defined way to detect and contain software and hardware faults so that a machine can be driven to a safe state.

> Behavior, cycle counts, and register layouts in this reference vary by processor core revision, vendor silicon, compiler, and RTOS version. Verify details against the device reference manual and the architecture specification.

**Key Points**

- Interrupts are **asynchronous** (caused by peripherals or external pins). Faults, traps, and supervisor calls are **synchronous** (caused by the current instruction).
- Hardware performs a fixed entry sequence: latch request, arbitrate priority, save context, fetch vector, run the handler, restore context.
- Worst-case latency and jitter matter more than average latency in control systems.
- ISRs must be short and non-blocking. Heavy work is deferred to tasks or threads (top-half/bottom-half pattern).
- Shared data between ISRs and main code needs `volatile`, atomicity guarantees, or critical sections.
- Fault handlers should capture diagnostic state, drive outputs to a safe state, and recover or reset in a controlled way.

---

### Core Concepts and Taxonomy

#### Terminology

| Term | Meaning |
| --- | --- |
| Interrupt request (IRQ) | Signal from a peripheral or pin asking for CPU service |
| ISR / handler | Function executed in response to an interrupt or exception |
| Vector / vector table | Table of handler addresses indexed by exception or interrupt number |
| Pending | Request has been latched but the handler has not started |
| Active | Handler is currently executing |
| Mask / enable | Mechanism that blocks or allows a request from reaching the CPU |
| Priority | Ordering used to decide which request is served first and whether one can preempt another |
| Trap | Synchronous exception deliberately raised (system call, breakpoint) |
| Fault | Synchronous exception from an error condition, often restartable (memory protection violation, bus error) |
| Abort | Severe, typically unrecoverable error |
| NMI | Non-Maskable Interrupt that ordinary masking cannot block |

#### Classification Dimensions

| Dimension | Categories | Notes |
| --- | --- | --- |
| Timing source | Synchronous vs. asynchronous | Synchronous events are tied to an instruction and are precisely locatable. Asynchronous events arrive at arbitrary instruction boundaries. |
| Maskability | Maskable vs. non-maskable | NMI is reserved for critical events such as clock failure or watchdog early warning. |
| Dispatch | Vectored vs. non-vectored | Vectored hardware jumps directly to a per-source handler. Non-vectored uses one common handler that polls status flags. |
| Trigger | Edge, level, both edges | Level-triggered sources must be cleared at the source. Edge-triggered events can be lost or coalesced if a pending bit is already set. |
| Precision | Precise vs. imprecise | Imprecise faults (for example, buffered writes) are reported after the faulting instruction has retired. |
| Priority | Fixed vs. programmable, nested vs. non-nested | Cortex-M supports programmable nested priorities. Classic AVR clears the global interrupt flag on entry, so nesting is not automatic. |

#### Polling vs. Interrupts vs. DMA

| Approach | CPU Load | Latency Predictability | Typical Use |
| --- | --- | --- | --- |
| Polling | High (continuous) | Bounded by loop time | Very simple or ultra-deterministic loops, bring-up |
| Interrupt-driven | Proportional to event rate | Low latency, small jitter | Edge capture, timers, UART bytes, control loops |
| Direct Memory Access (DMA, a peripheral engine that moves data without CPU involvement) plus interrupt | Very low per byte | Completion events only | ADC sampling, UART/SPI frames, Ethernet |

---

### Interrupt Lifecycle

#### Hardware Response Sequence

1. A peripheral asserts its request line, or an edge is detected.
2. The interrupt controller latches the request in a **pending** register.
3. The controller checks the source's enable bit, global and priority masks, and its priority against the currently executing priority.
4. If the request qualifies, the CPU completes (or, on some cores, abandons and later restarts) the current instruction.
5. Hardware pushes a context frame onto the stack.
6. The CPU fetches the handler address from the vector table.
7. The ISR executes.
8. A special return mechanism restores the context and resumes the interrupted code.

```mermaid
flowchart TD
    A[Peripheral event] --> B[Interrupt line asserted]
    B --> C{Enabled and unmasked}
    C -- No --> D[Stays pending or is ignored]
    C -- Yes --> E{Priority higher than current execution priority}
    E -- No --> F[Remains pending until priority drops]
    E -- Yes --> G[Finish or abandon current instruction]
    G --> H[Hardware stacks context]
    H --> I[Fetch ISR address from vector table]
    I --> J[Execute ISR]
    J --> K[Return via EXC_RETURN]
    K --> L[Unstack context and resume interrupted code]
```

#### Interrupt State Machine

On Cortex-M, each interrupt source is in one of four states.

```mermaid
stateDiagram-v2
    [*] --> Inactive
    Inactive --> Pending: Request asserted
    Pending --> Active: Enabled and highest priority, CPU takes exception
    Pending --> Inactive: Pending bit cleared by software
    Active --> Inactive: Handler returns, no new request
    Active --> ActiveAndPending: New request while handler runs
    ActiveAndPending --> Pending: Handler returns, request still pending
```

---

### Interrupt Controllers and Architectures

| Architecture | Controller | Key Characteristics |
| --- | --- | --- |
| ARM Cortex-M | Nested Vectored Interrupt Controller (NVIC), tightly coupled to the core | Hardware context stacking, programmable priorities, tail-chaining, late arrival, vector table relocation via `VTOR` |
| ARM Cortex-A/R | Generic Interrupt Controller (GIC) | Multi-core routing, interrupt groups, software-generated interrupts |
| RISC-V | CLINT (timer/software) and PLIC (external); CLIC on some cores | Machine-mode traps via `mtvec`, `mcause`, `mepc`, `mstatus.MIE`; base spec has no automatic register stacking |
| AVR (8-bit) | Integrated controller, global `I` flag in `SREG` | Fixed vector table, `I` flag cleared on entry, `reti` restores it |
| MSP430 | Integrated, `GIE` bit in status register | Low-power wake-up from interrupts is central to the design |
| x86 | Local APIC / I/O APIC | Used in industrial PCs and gateways; Interrupt Descriptor Table (IDT) |

#### RISC-V Trap Handling in Brief

- `mtvec` holds the trap vector base and mode (direct or vectored).
- `mcause` has an interrupt flag in its most significant bit plus a cause code.
- `mepc` holds the return address, and `mret` returns from the trap.
- `mie` enables sources, `mip` shows pending sources, and `mstatus.MIE` is the global enable.
- Software (or a vendor fast-interrupt extension) must save caller-saved registers. Compilers provide `__attribute__((interrupt))` to generate the prologue and epilogue.

#### AVR Example

**Example**

```c
#include <avr/io.h>
#include <avr/interrupt.h>
#include <util/atomic.h>

volatile uint16_t pulse_count;

ISR(INT0_vect)            /* external interrupt 0 */
{
    pulse_count++;        /* 16-bit increment is not atomic on an 8-bit core */
}

uint16_t read_pulses(void)
{
    uint16_t v;
    ATOMIC_BLOCK(ATOMIC_RESTORESTATE) {
        v = pulse_count;  /* consistent 16-bit read */
    }
    return v;
}
```

---

### ARM Cortex-M Exception Model

Cortex-M is the dominant core family in industrial embedded controllers, so its exception model is used as the reference implementation here.

#### Exception Numbers

| Exc # | Name | Priority | Purpose |
| --- | --- | --- | --- |
| 1 | Reset | -3 (fixed) | Entry point after reset |
| 2 | NMI | -2 (fixed) | Non-maskable events (for example, clock security system failure) |
| 3 | HardFault | -1 (fixed) | Catch-all for faults that cannot be handled elsewhere |
| 4 | MemManage | Programmable | Memory Protection Unit (MPU) violations (ARMv7-M and later) |
| 5 | BusFault | Programmable | Bus errors on instruction or data access |
| 6 | UsageFault | Programmable | Undefined instruction, invalid state, divide by zero, unaligned access (when trapped) |
| 11 | SVCall | Programmable | Supervisor call (`SVC` instruction) |
| 12 | DebugMonitor | Programmable | Debug events in monitor mode |
| 14 | PendSV | Programmable | Pendable service call, typically used for RTOS context switching |
| 15 | SysTick | Programmable | System timer tick |
| 16+ | IRQ0, IRQ1, ... | Programmable | Device interrupts, where IRQn = exception number - 16 |

The Memory Protection Unit (MPU) is a hardware block that enforces access permissions on memory regions. ARMv6-M cores (Cortex-M0/M0+) implement a reduced exception set (Reset, NMI, HardFault, SVCall, PendSV, SysTick, IRQs) and typically only 4 priority levels.

#### Priorities and Grouping

- **Lower numeric value means higher urgency.**
- Silicon vendors implement only the top *N* bits of the 8-bit priority field. For example, an STM32F4 device has 4 bits, which gives 16 levels.
- The grouping setting (`PRIGROUP`) on ARMv7-M splits the field into *preempt priority* and *sub-priority*. A new exception preempts the running handler only if its preempt priority is strictly higher. Sub-priority only orders simultaneously pending exceptions.
- RTOS ports for Cortex-M (for example, FreeRTOS) usually require all priority bits to be preempt bits, which is `NVIC_PRIORITYGROUP_4` on STM32.

```c
NVIC_SetPriorityGrouping(0u);                     /* all implemented bits = preempt priority (ARMv7-M, device dependent) */
NVIC_SetPriority(TIM1_UP_TIM10_IRQn, 1u);         /* CMSIS shifts to the implemented bits */
NVIC_ClearPendingIRQ(TIM1_UP_TIM10_IRQn);
NVIC_EnableIRQ(TIM1_UP_TIM10_IRQn);
```

#### Masking Registers

| Register | Effect | Availability |
| --- | --- | --- |
| `PRIMASK` | Raises execution priority to 0, blocking all configurable exceptions | All Cortex-M |
| `BASEPRI` | Blocks exceptions with priority value greater than or equal to the written value (0 disables it) | ARMv7-M and later |
| `FAULTMASK` | Raises execution priority to -1, blocking everything except NMI | ARMv7-M and later |

#### Hardware Stacking and Return

On exception entry the core automatically pushes eight words (the **basic frame**) onto the active stack, either the Main Stack Pointer (MSP) or the Process Stack Pointer (PSP).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-labelledby="t1">
<title id="t1">Cortex-M Exception Stack Frame (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cortex-M Exception Stack Frame (svg_diagram)</text>
<text x="40" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">High addr</text>
<line x1="40" y1="64" x2="40" y2="322" stroke="#333333" stroke-width="2" />
<polygon points="34,318 46,318 40,332" fill="#333333" />
<text x="40" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Low addr</text>
<rect x="230" y="60" width="180" height="34" fill="#fde68a" stroke="#333333" stroke-width="1.5" />
<text x="320" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">xPSR</text>
<text x="220" y="82" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x1C</text>
<text x="420" y="82" font-family="Arial, sans-serif" font-size="11" fill="#111111">Status flags + exception number</text>
<rect x="230" y="94" width="180" height="34" fill="#fecaca" stroke="#333333" stroke-width="1.5" />
<text x="320" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PC (return address)</text>
<text x="220" y="116" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x18</text>
<text x="420" y="116" font-family="Arial, sans-serif" font-size="11" fill="#111111">Interrupted instruction address</text>
<rect x="230" y="128" width="180" height="34" fill="#e9d5ff" stroke="#333333" stroke-width="1.5" />
<text x="320" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">LR (R14)</text>
<text x="220" y="150" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x14</text>
<text x="420" y="150" font-family="Arial, sans-serif" font-size="11" fill="#111111">Interrupted code's link register</text>
<rect x="230" y="162" width="180" height="34" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="320" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">R12</text>
<text x="220" y="184" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x10</text>
<text x="420" y="184" font-family="Arial, sans-serif" font-size="11" fill="#111111">Caller-saved scratch register</text>
<rect x="230" y="196" width="180" height="34" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="320" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">R3</text>
<text x="220" y="218" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x0C</text>
<rect x="230" y="230" width="180" height="34" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="320" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">R2</text>
<text x="220" y="252" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x08</text>
<rect x="230" y="264" width="180" height="34" fill="#dbeafe" stroke="#333333" stroke-width="1.5" />
<text x="320" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">R1</text>
<text x="220" y="286" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x04</text>
<rect x="230" y="298" width="180" height="34" fill="#bbf7d0" stroke="#333333" stroke-width="1.5" />
<text x="320" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">R0</text>
<text x="220" y="320" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">SP + 0x00</text>
<text x="420" y="320" font-family="Arial, sans-serif" font-size="11" fill="#111111">← SP after stacking</text>
<text x="320" y="366" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">If SP was not 8-byte aligned, a 4-byte pad is added above xPSR (recorded in xPSR bit 9).</text>
<text x="320" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cores with an FPU may also stack S0-S15 and FPSCR (extended frame, up to 26 words).</text>
</svg>

**EXC_RETURN** is a special value loaded into `LR` on exception entry. Loading it into `PC` (by `BX LR` or `POP {..., PC}`) triggers the exception return and unstacking.

| EXC_RETURN | Return To | Stack Used | FP Frame |
| --- | --- | --- | --- |
| `0xFFFFFFF1` | Handler mode | MSP | No |
| `0xFFFFFFF9` | Thread mode | MSP | No |
| `0xFFFFFFFD` | Thread mode | PSP | No |
| `0xFFFFFFE1` / `0xFFFFFFE9` / `0xFFFFFFED` | Handler / Thread (MSP) / Thread (PSP) | as listed | Yes (extended frame) |

#### Latency-Reducing Features

- **Tail-chaining:** if another exception is pending when a handler finishes, the core skips unstacking and restacking and jumps directly to the next handler. This is roughly 6 cycles on Cortex-M3/M4 (varies by core).
- **Late arrival:** if a higher-priority exception arrives during the stacking of a lower-priority one, the core serves the higher-priority handler first, reusing the stacking work already done.
- **Pop preemption:** a new exception arriving during unstacking abandons the unstacking and enters the new handler.
- **Lazy FP stacking:** space for floating-point registers is reserved, but the registers are saved only if the handler actually uses the FPU.

Typical minimum entry latency on Cortex-M3/M4/M7 with zero-wait-state memory is 12 cycles, and about 16 cycles on Cortex-M0/M0+. Wait states, bus contention, and multi-cycle instructions add to this.

---

### Vector Table and Startup

The vector table's first word is the initial main stack pointer and the second is the Reset handler address. The remaining entries are exception and IRQ handler addresses, each with its Thumb bit set. The toolchain does this when the function pointers are placed in the table.

**Example**

```c
#include <stdint.h>

extern uint32_t _estack;                     /* defined by the linker script */
void Reset_Handler(void);
void Default_Handler(void) { for (;;) { } }  /* trap unexpected interrupts */

/* Weak aliases: application code overrides by defining a function with the same name */
void NMI_Handler(void)        __attribute__((weak, alias("Default_Handler")));
void MemManage_Handler(void)  __attribute__((weak, alias("Default_Handler")));
void BusFault_Handler(void)   __attribute__((weak, alias("Default_Handler")));
void UsageFault_Handler(void) __attribute__((weak, alias("Default_Handler")));
void SVC_Handler(void)        __attribute__((weak, alias("Default_Handler")));
void PendSV_Handler(void)     __attribute__((weak, alias("Default_Handler")));
void SysTick_Handler(void)    __attribute__((weak, alias("Default_Handler")));
void HardFault_Handler(void); /* implemented by the application */

__attribute__((section(".isr_vector"), used))
void (* const g_pfnVectors[])(void) = {
    (void (*)(void))(&_estack),
    Reset_Handler,
    NMI_Handler,
    HardFault_Handler,
    MemManage_Handler,
    BusFault_Handler,
    UsageFault_Handler,
    0, 0, 0, 0,               /* reserved */
    SVC_Handler,
    0, 0,                     /* DebugMon (unused), reserved */
    PendSV_Handler,
    SysTick_Handler,
    /* device-specific IRQ handlers follow ... */
};
```

The linker script must place `.isr_vector` at the address the core uses at reset (and use `KEEP(*(.isr_vector))` so garbage collection does not remove it).

**Relocating the vector table** (for example, a bootloader handing over to an application, or placing handlers in RAM for lower latency and runtime patching):

```c
extern uint32_t __app_vectors;   /* must be aligned to a power of two at least as large as the table */
SCB->VTOR = (uint32_t)&__app_vectors;
__DSB();
__ISB();
```

The alignment requirement depends on the number of implemented interrupts, with a minimum of 128 bytes on Cortex-M.

---

### Configuring an Interrupt

A robust setup order avoids spurious interrupts from stale flags.

1. Enable the peripheral clock.
2. Configure the peripheral and its event source.
3. Clear stale peripheral status flags.
4. Set NVIC priority.
5. Clear any stale NVIC pending bit.
6. Enable the source in the peripheral, then in the NVIC.
7. Enable global interrupts if they are not already enabled.

**Example:** falling-edge external interrupt for an emergency-stop input on STM32F4 (register names follow STM32F4 CMSIS device headers; other families differ).

```c
#include "stm32f4xx.h"

volatile uint32_t estop_latched;

void estop_init(void)
{
    RCC->AHB1ENR |= RCC_AHB1ENR_GPIOCEN;              /* GPIOC clock */
    RCC->APB2ENR |= RCC_APB2ENR_SYSCFGEN;             /* SYSCFG clock for EXTI routing */

    GPIOC->MODER &= ~(3u << (13u * 2u));              /* PC13 input */
    GPIOC->PUPDR &= ~(3u << (13u * 2u));
    GPIOC->PUPDR |=  (1u << (13u * 2u));              /* pull-up: normally-closed loop reads high */

    SYSCFG->EXTICR[3] &= ~SYSCFG_EXTICR4_EXTI13;
    SYSCFG->EXTICR[3] |=  SYSCFG_EXTICR4_EXTI13_PC;   /* EXTI13 <- port C */

    EXTI->FTSR |= EXTI_FTSR_TR13;                     /* falling edge */
    EXTI->PR    = EXTI_PR_PR13;                       /* clear stale pending flag */
    EXTI->IMR  |= EXTI_IMR_MR13;                      /* unmask line 13 */

    NVIC_SetPriority(EXTI15_10_IRQn, 0u);             /* highest configurable priority */
    NVIC_ClearPendingIRQ(EXTI15_10_IRQn);
    NVIC_EnableIRQ(EXTI15_10_IRQn);
}

void EXTI15_10_IRQHandler(void)
{
    if (EXTI->PR & EXTI_PR_PR13) {
        EXTI->PR = EXTI_PR_PR13;                      /* write 1 to clear */
        GPIOA->BSRR = (0xFFu \<\< 16);                  /* example: force output pins low (safe state) */
        estop_latched = 1u;                           /* main loop reports the event */
    }
}
```

Safety-rated emergency-stop functions are typically implemented with hardwired or safety-rated logic. A software interrupt like this one is usually a supplementary notification path and should not be the sole protective mechanism.

Some vectors are shared by several sources (here `EXTI15_10_IRQn` covers lines 10 to 15), so the handler must test each pending flag.

---

### ISR Design Rules

| Rule | Reason |
| --- | --- |
| Keep ISRs short (a rule of thumb is microseconds to low tens of microseconds) [Inference] | Long ISRs add latency and jitter to every lower-priority event |
| Clear the interrupt source flag | Level-triggered or flag-held sources retrigger immediately and starve the main code |
| Do not block, sleep, or wait on mutexes | There is no scheduler context to resume from |
| Avoid `printf`, `malloc`, and non-reentrant library calls | Non-deterministic timing, locks, and shared global state |
| Use `volatile` for ISR-shared variables | Stops the compiler from caching values across ISR boundaries |
| Use only ISR-safe RTOS calls (`...FromISR`) | Regular APIs can block or corrupt kernel state |
| Defer work to a task or main loop | Preserves responsiveness and keeps timing analysis tractable |
| Save and restore floating-point context correctly | Cores with lazy stacking handle it. Others require explicit handling. |

#### Top Half and Bottom Half

The *top half* (ISR) acknowledges hardware, captures time-critical data, and signals. The *bottom half* (task, thread, or main-loop code) does filtering, protocol handling, logging, and network publishing.

```mermaid
sequenceDiagram
    participant S as Sensor
    participant C as Interrupt Controller
    participant I as ISR
    participant Q as Queue or Notification
    participant T as Processing Task
    S-\>\>C: Data-ready signal
    C->>I: Preempt running code
    I->>S: Read sample and clear flag
    I->>Q: Post from ISR
    I-->>C: Return from exception
    Q->>T: Unblock task
    T->>T: Filter, scale, publish to network
```

#### Lock-Free Ring Buffer for UART Reception

A single-producer/single-consumer ring buffer lets an ISR push bytes while the main code pops them without disabling interrupts. This holds when indices are naturally aligned, single-word, and each index has exactly one writer on a single-core MCU.

```c
#include <stdint.h>

#define RB_SIZE 256u                       /* must be a power of two */

typedef struct {
    volatile uint32_t head;                /* written only by the ISR   */
    volatile uint32_t tail;                /* written only by main code */
    uint8_t buf[RB_SIZE];
} ring_t;

static ring_t rx_rb;
static volatile uint32_t rx_overflow, uart_err;

static inline int rb_put(ring_t *r, uint8_t b)      /* ISR context */
{
    uint32_t next = (r->head + 1u) & (RB_SIZE - 1u);
    if (next == r->tail) return -1;        /* full */
    r->buf[r->head] = b;
    r->head = next;
    return 0;
}

static inline int rb_get(ring_t *r, uint8_t *b)     /* main context */
{
    if (r->tail == r->head) return -1;     /* empty */
    *b = r->buf[r->tail];
    r->tail = (r->tail + 1u) & (RB_SIZE - 1u);
    return 0;
}

void USART2_IRQHandler(void)               /* STM32F4 register names */
{
    uint32_t sr = USART2->SR;
    uint8_t  b  = (uint8_t)USART2->DR;     /* SR-then-DR read sequence clears RXNE and error flags */

    if (sr & (USART_SR_ORE | USART_SR_FE | USART_SR_NE)) {
        uart_err++;
    } else if (sr & USART_SR_RXNE) {
        if (rb_put(&rx_rb, b) != 0) rx_overflow++;
    }
}
```

On multi-core devices, or when peripherals and caches reorder observations, memory barriers or C11 atomics with explicit ordering are required.

#### Deferred Processing with an RTOS

**Example:** FreeRTOS task notification from an ISR.

```c
#include "FreeRTOS.h"
#include "task.h"

static TaskHandle_t xSensorTask;

void EXTI9_5_IRQHandler(void)
{
    BaseType_t xWoken = pdFALSE;
    if (EXTI->PR & EXTI_PR_PR7) {
        EXTI->PR = EXTI_PR_PR7;
        vTaskNotifyGiveFromISR(xSensorTask, &xWoken);
    }
    portYIELD_FROM_ISR(xWoken);            /* context switch on exit if a higher-priority task woke */
}

static void vSensorTask(void *arg)
{
    (void)arg;
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);   /* block until the ISR signals */
        process_sensor_sample();
    }
}
```

**Key Points for FreeRTOS on Cortex-M**

- ISRs that call `...FromISR` functions must have a numeric priority greater than or equal to `configLIBRARY_MAX_SYSCALL_INTERRUPT_PRIORITY`, meaning equal or lower urgency.
- ISRs with higher urgency than that threshold must not call kernel APIs, but they are never delayed by kernel critical sections. This makes them suitable for hard-real-time work such as current-loop control.
- The kernel uses `PendSV` at the lowest priority for context switches and `SysTick` for the tick.

---

### Critical Sections and Shared Data

`volatile` prevents compiler caching but does **not** make read-modify-write operations such as `counter++` atomic, and it does not make multi-word accesses atomic.

**Example**

```c
/* Global mask: nestable save/restore */
static inline uint32_t irq_save(void)
{
    uint32_t primask = __get_PRIMASK();
    __disable_irq();
    return primask;
}
static inline void irq_restore(uint32_t primask) { __set_PRIMASK(primask); }

/* Partial mask (ARMv7-M and later): block only priority values >= threshold */
static inline uint32_t basepri_raise(uint32_t prio)   /* prio in NVIC units, e.g. 5 */
{
    uint32_t old = __get_BASEPRI();
    __set_BASEPRI(prio << (8u - __NVIC_PRIO_BITS));
    return old;
}
static inline void basepri_restore(uint32_t old) { __set_BASEPRI(old); }
```

Using `BASEPRI` keeps the highest-priority ISRs (for example, a motor-control loop) running while protecting data shared only with lower-priority handlers.

#### Sleep Race Pattern

Checking a flag and then entering sleep can lose a wake-up event if the interrupt fires between the check and the sleep instruction. A pending interrupt wakes the core from `WFI` even when `PRIMASK` is set, which closes the race.

```c
__disable_irq();
if (!event_flag) {
    __WFI();            /* a pending interrupt wakes the core, but its ISR runs only after re-enable */
}
__enable_irq();
```

#### Write Buffering and Spurious Re-entry

On cores with write buffers or posted bus writes (for example, Cortex-M7), clearing a peripheral flag at the end of an ISR may not have completed when the exception return occurs, causing the handler to run a second time. Reading the register back or issuing `__DSB()` after the clear write mitigates this.

---

### Timing Analysis

#### Latency Decomposition

$$t_{resp}=t_{sync}+t_{mask}+t_{hp}+t_{entry}$$

- $t_{sync}$: signal synchronization and controller arbitration
- $t_{mask}$: longest period interrupts are masked (critical sections, vendor library code)
- $t_{hp}$: time consumed by higher-priority handlers running first
- $t_{entry}$: hardware entry time (stacking plus vector fetch plus first instruction)

At 168 MHz with 12-cycle entry:

$$t_{entry}=\frac{12}{168\times10^{6}\,\text{Hz}}\approx 71.4\,\text{ns}$$

Flash wait states, instruction cache misses, and DMA bus contention can increase this. Measure it rather than assuming.

#### Fixed-Priority Response Time Analysis

For ISR *i* with execution time $C_i$ (including entry and exit overhead), maximum blocking $B_i$ (longest interrupt-masked section affecting it), and higher-priority set $hp(i)$ with minimum inter-arrival times $T_j$, the worst-case response time is the smallest fixed point of:

$$R_i^{(n+1)}=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i^{(n)}}{T_j}\right\rceil C_j$$

The interrupt load is:

$$U_{ISR}=\sum_i\frac{C_i}{T_i}$$

**Example**

| ISR | Priority | $C$ (µs) | $T$ (µs) | $C/T$ |
| --- | --- | --- | --- | --- |
| Current-loop ADC | 1 (highest) | 6 | 50 (20 kHz) | 0.120 |
| Encoder index capture | 2 | 3 | 1000 | 0.003 |
| SysTick | 3 | 4 | 1000 | 0.004 |
| UART idle/frame | 4 (lowest) | 10 | 2000 | 0.005 |

$$U_{ISR}=0.120+0.003+0.004+0.005=0.132$$

Assume a maximum critical-section blocking time of $B=2\,\mu s$. For the UART ISR, start with $R^{(0)}=C+B=12\,\mu s$:

$$R^{(1)}=10+2+\left\lceil\tfrac{12}{50}\right\rceil6+\left\lceil\tfrac{12}{1000}\right\rceil3+\left\lceil\tfrac{12}{1000}\right\rceil4=25\,\mu s$$

Re-evaluating with 25 µs gives the same ceiling values, so the iteration converges at $R=25\,\mu s$. That leaves headroom against any deadline longer than 25 µs.

#### Jitter Sources

- Flash wait states, prefetch or cache misses, and instruction/data-cache behavior
- Bus arbitration with DMA and other masters
- Multi-cycle instructions (`LDM`/`STM`, divides) and critical sections
- Higher-priority ISRs and RTOS kernel critical sections
- Wake-up from low-power modes (oscillator and regulator start-up time)

#### Stack Sizing for Nested Interrupts

Every nested exception consumes a stack frame plus the handler's own locals on the active stack (usually MSP).

$$S_{MSP}\ge S_{base}+\sum_{k=1}^{N}\left(S_{frame}+S_{ISR,k}\right)$$

$S_{frame}$ is 32 bytes for the basic frame (plus up to 4 bytes of alignment padding), or 104 bytes for the extended FPU frame. $N$ is the maximum nesting depth, which is bounded by the number of distinct preempt priority levels.

---

### Exception and Fault Handling

#### Cortex-M Fault Sources

| Fault | Typical Causes |
| --- | --- |
| MemManage | MPU region violation, execute-never (XN) region execution, stack access violation |
| BusFault | Access to an invalid address, peripheral without a clock (device-dependent behavior), bus error on stack push or pop |
| UsageFault | Undefined instruction, invalid Thumb state (for example, a function pointer without the Thumb bit), invalid `EXC_RETURN`, missing coprocessor (FPU not enabled), divide by zero and unaligned access when trapping is enabled |
| HardFault | Escalation of any fault that is disabled or cannot preempt, vector fetch error, `SVC` or breakpoint at insufficient priority |

**Escalation:** if a configurable fault handler is disabled, or the fault occurs at a priority that cannot preempt the current context, it escalates to HardFault. A fault inside the HardFault handler leads to **lockup**, where the core stops executing and usually needs an external or watchdog reset.

#### Configurable Fault Status Registers (ARMv7-M)

| Register | Address | Content |
| --- | --- | --- |
| `CFSR` | `0xE000ED28` | Combined: MMFSR bits [7:0], BFSR bits [15:8], UFSR bits [31:16] |
| `HFSR` | `0xE000ED2C` | `VECTTBL` (bit 1), `FORCED` (bit 30), `DEBUGEVT` (bit 31) |
| `MMFAR` | `0xE000ED34` | Faulting address, valid when `MMARVALID` is set |
| `BFAR` | `0xE000ED38` | Faulting address, valid when `BFARVALID` is set |

| Bit Group | Notable Flags |
| --- | --- |
| MMFSR | `IACCVIOL` (0), `DACCVIOL` (1), `MUNSTKERR` (3), `MSTKERR` (4), `MLSPERR` (5), `MMARVALID` (7) |
| BFSR | `IBUSERR` (8), `PRECISERR` (9), `IMPRECISERR` (10), `UNSTKERR` (11), `STKERR` (12), `LSPERR` (13), `BFARVALID` (15) |
| UFSR | `UNDEFINSTR` (16), `INVSTATE` (17), `INVPC` (18), `NOCP` (19), `UNALIGNED` (24), `DIVBYZERO` (25) |

**Imprecise** bus faults are reported after the faulting store retires because of write buffering, so the stacked `PC` may not point at the culprit. On Cortex-M3/M4 the default write buffer can be disabled for debugging (`ACTLR.DISDEFWBUF`). Availability and effect are core-dependent, and it reduces performance.

#### Enabling Fault Handlers

```c
SCB->SHCSR |= SCB_SHCSR_MEMFAULTENA_Msk |
              SCB_SHCSR_BUSFAULTENA_Msk |
              SCB_SHCSR_USGFAULTENA_Msk;     /* separate handlers instead of escalating */
SCB->CCR   |= SCB_CCR_DIV_0_TRP_Msk;         /* trap integer divide by zero */
/* SCB->CCR |= SCB_CCR_UNALIGN_TRP_Msk; */   /* optional: trap unaligned accesses */
```

#### HardFault Handler That Recovers the Faulting Context

The handler selects the stack that was in use (`MSP` or `PSP`, from bit 2 of `EXC_RETURN`) and passes the stacked frame to a C function.

```c
#include "stm32f4xx.h"    /* pulls in CMSIS core definitions */
#include <stdint.h>

typedef struct {
    uint32_t r0, r1, r2, r3, r12, lr, pc, xpsr;
} stacked_regs_t;

typedef struct {
    uint32_t magic, cfsr, hfsr, mmfar, bfar;
    stacked_regs_t regs;
} fault_record_t;

extern void safe_state_enter(void);                       /* application: de-energize outputs */
extern void fault_record_store(const fault_record_t *r);  /* no-init RAM, backup registers, or flash */

__attribute__((used))
void hard_fault_c(stacked_regs_t *s)
{
    fault_record_t rec;
    rec.magic = 0xFA17FA17u;
    rec.cfsr  = SCB->CFSR;
    rec.hfsr  = SCB->HFSR;
    rec.mmfar = SCB->MMFAR;
    rec.bfar  = SCB->BFAR;
    rec.regs  = *s;

    safe_state_enter();
    fault_record_store(&rec);
    NVIC_SystemReset();          /* or wait for the independent watchdog */
}

__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst lr, #4          \n"    /* EXC_RETURN bit 2: which stack was active? */
        "ite eq              \n"
        "mrseq r0, msp       \n"
        "mrsne r0, psp       \n"
        "b hard_fault_c      \n"
    );
}
```

If the fault was a stack overflow, the active stack pointer may itself be invalid. Robust designs run fault handlers on a separate, protected stack and treat stacked-frame pointers with suspicion before dereferencing them.

#### Common Fault Root Causes

| Symptom (Status Bits) | Probable Cause |
| --- | --- |
| `STKERR` / `MSTKERR` | Stack overflow or corrupted stack pointer |
| `INVSTATE` | Branch to an address with the Thumb bit clear (bad function pointer, bad cast) |
| `INVPC` | Corrupted `EXC_RETURN` or return address |
| `IACCVIOL` | Execution from an XN region (data or peripheral memory), often from a corrupted return address |
| `DACCVIOL` / `PRECISERR` | Null or wild pointer dereference (exact behavior depends on the memory map and MPU configuration) |
| `UNALIGNED` | Unaligned multi-word access with trapping enabled, or use of an instruction requiring alignment |
| `DIVBYZERO` | Integer divide by zero with `DIV_0_TRP` set |
| `NOCP` | Floating-point instruction executed before the FPU was enabled (`CPACR`) |
| `VECTTBL` | Bus error while reading the vector table |

#### Stack Overflow Defenses

- Linker-placed **guard region** below the stack, protected by an MPU region or by ARMv8-M stack-limit registers (`MSPLIM`, `PSPLIM`).
- **Stack painting** with a known pattern at start-up and periodic high-water-mark checks. RTOSes provide this per task.
- Compile-time analysis with `-fstack-usage` and call-graph tools, sized against the nesting formula above.

#### Non-Maskable Interrupts

NMI is for events where delaying the response is unacceptable. One example is the Clock Security System on STM32 devices, which raises an NMI when the external oscillator fails. A typical handler switches to an internal clock, reduces the machine to a safe operating envelope, and flags a diagnostic. Keep NMI handlers minimal and independent of the state that may have failed.

#### Watchdogs as a Backstop

- An **independent watchdog** runs from a separate low-speed oscillator and resets the MCU if not serviced within its timeout.
- A **window watchdog** also resets if serviced too early, catching runaway loops that service it blindly. Many devices provide an early-warning interrupt that gives the handler a last chance to record state before reset.
- Servicing the watchdog from a timer ISR alone defeats its purpose, because the ISR keeps running even if the main application is hung. Tie the service to evidence that all critical tasks made progress.
- After reset, read the reset-cause flags (watchdog, brown-out, software, pin) and publish them with the stored fault record for maintenance analytics.

#### Fail-Safe Design Patterns for CPS

| Pattern | Description |
| --- | --- |
| Safe-state entry | Drive actuators to a defined de-energized or braked state before anything else |
| Fault logging | Persist the fault record in non-volatile or retained memory for post-mortem diagnosis |
| Controlled restart | Reset, re-run self-tests, and resume only if preconditions hold. Otherwise remain in a safe state. |
| Redundancy and diversity | Dual-channel monitoring and lock-step or independent supervision cores, as used under functional safety standards such as IEC 61508 and ISO 13849 |
| Graceful degradation | Continue reduced functionality when a non-critical subsystem faults |
| Telemetry | Report fault counters and reset causes upstream (for example, via OPC UA or MQTT) for fleet-wide predictive maintenance |

#### Security Considerations

- **Interrupt floods:** a noisy or malicious source (a shorted input, a network packet storm) can monopolize the CPU. Mitigations include hardware filtering, rate limiting, interrupt coalescing, and switching to polling under load.
- **Vector table integrity:** a RAM-resident or relocatable vector table is an attack surface if writable by untrusted code. Place it in protected memory, or lock `VTOR` using the platform's security features.
- **ARMv8-M TrustZone:** interrupts can be assigned to Secure or Non-secure targets, which prevents Non-secure code from intercepting Secure-world events.

---

### Higher-Level Systems

#### RTOS Practice

- Use an RTOS-provided IRQ connection interface where available. For example, Zephyr offers `IRQ_CONNECT` and "direct ISRs" that bypass kernel overhead at the cost of restricted API use.
- Keep ISR-to-task hand-off primitives (notifications, semaphores, queues) bounded and non-blocking in ISR context.
- Assign interrupt priorities in a documented table that accounts for both the RTOS syscall threshold and the real-time deadlines of each source.

#### Embedded Linux Gateways

On edge gateways running Linux, handlers are split into a **top half** (hard IRQ context, minimal) and deferred work (softirqs, tasklets, workqueues, or threaded IRQs). Threaded IRQs allow the deferred part to sleep, which suits I2C or SPI peripherals.

```c
static irqreturn_t sensor_irq_thread(int irq, void *dev_id)
{
    struct sensor_dev *d = dev_id;
    sensor_read_sample(d);       /* may sleep, e.g. over I2C or SPI */
    return IRQ_HANDLED;
}

/* in probe(): */
ret = devm_request_threaded_irq(&pdev->dev, irq,
                                NULL, sensor_irq_thread,          /* no hard-IRQ handler */
                                IRQF_ONESHOT | IRQF_TRIGGER_FALLING,
                                "sensor", d);
```

- `/proc/interrupts` shows per-CPU counts and `/proc/irq/<n>/smp_affinity` controls CPU affinity. Pinning real-time IRQs and tasks to isolated cores reduces jitter.
- The `PREEMPT_RT` patch set makes most interrupt handlers run as threads so they can be prioritized and preempted.
- User-space exceptions are delivered as signals (for example, `SIGSEGV`). Kernel faults produce an oops or panic, and the hardware watchdog device (`/dev/watchdog`) provides the recovery backstop.

#### C++, Rust, and Error Reporting

C++ exceptions are commonly disabled (`-fno-exceptions`) on deterministic embedded targets because of code size and unbounded unwinding time. Systems instead use error codes, assertions that route to the fault path, or, in Rust, `Result` types with a panic handler that enters the safe state.

---

### Industry 4.0 Application Patterns

| Use Case | Interrupt Source | Design Notes |
| --- | --- | --- |
| Servo/BLDC drive (field-oriented control) | PWM update or ADC end-of-conversion at 10–20 kHz | Highest priority, fixed-point math, deadline shorter than the PWM period |
| Position feedback | Timer input capture or encoder mode, overflow interrupt | Handle counter wrap-around and index pulse |
| Fieldbus cycle sync | EtherCAT distributed-clock SYNC0, Profinet IRT cycle start | Start the control cycle from the hardware sync event for low jitter |
| Serial fieldbus framing | UART idle-line detect plus DMA | Hand whole frames to a task instead of per-byte interrupts |
| Time synchronization | IEEE 1588 PTP hardware timestamp capture | Timestamp in hardware, because ISR timing is too coarse |
| Condition monitoring | Timer-triggered ADC with DMA half/full-transfer interrupts | Double buffering, with FFT or feature extraction in a task |
| Safety inputs | E-stop, light curtain, door interlock | Hardwired safety path, software interrupt for notification and state handling |
| Power-fail handling | Brown-out or programmable voltage detector | Save critical state and disable outputs in the remaining hold-up time |

**Example:** UART idle-line framing with DMA on STM32 using HAL (HAL behavior differs across versions, so verify against the version in use).

```c
#include "stm32f4xx_hal.h"
#include "FreeRTOS.h"
#include "queue.h"

#define RX_BUF_LEN 256u

typedef struct { uint8_t *data; uint16_t len; } frame_t;

extern UART_HandleTypeDef huart2;
extern QueueHandle_t frameQueue;              /* created elsewhere, item size = sizeof(frame_t) */

static uint8_t rx_buf[2][RX_BUF_LEN];
static volatile uint8_t active;

void modbus_rx_start(void)
{
    HAL_UARTEx_ReceiveToIdle_DMA(&huart2, rx_buf[active], RX_BUF_LEN);
    __HAL_DMA_DISABLE_IT(huart2.hdmarx, DMA_IT_HT);    /* suppress half-transfer events */
}

void HAL_UARTEx_RxEventCallback(UART_HandleTypeDef *huart, uint16_t Size)
{
    if (huart->Instance != USART2) return;

    BaseType_t woken = pdFALSE;
    uint8_t done = active;
    active ^= 1u;                                      /* swap buffers so DMA never overwrites a pending frame */

    HAL_UARTEx_ReceiveToIdle_DMA(huart, rx_buf[active], RX_BUF_LEN);
    __HAL_DMA_DISABLE_IT(huart->hdmarx, DMA_IT_HT);

    frame_t f = { .data = rx_buf[done], .len = Size };
    xQueueSendFromISR(frameQueue, &f, &woken);
    portYIELD_FROM_ISR(woken);
}
```

The UART idle flag asserts after one character time of silence. Strict Modbus RTU frame delimiting uses a 3.5-character silent interval, so strict compliance needs an additional timer or protocol-level validation (CRC and length checks).

---

### Debugging and Validation

| Technique | Purpose |
| --- | --- |
| GPIO toggle with oscilloscope or logic analyzer | Measure ISR duration, latency from event to first instruction, and jitter |
| Cycle counter (`DWT->CYCCNT`) | Cycle-accurate measurement on Cortex-M3/M4/M7 (not available on Cortex-M0/M0+) |
| ITM/SWO or ETM trace, RTOS trace tools | Visualize interrupt timing and preemption without halting the target |
| Fault injection and stress testing | Verify recovery paths and safe-state behavior |
| Static analysis (for example, MISRA C rule sets) | Catch unsafe constructs in ISRs |
| Separate pure logic from hardware access | Makes handler logic unit-testable on a host |

**Example:** measuring ISR execution time in cycles.

```c
void dwt_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;   /* on some cores (for example, Cortex-M7) DWT->LAR may need unlocking first */
}

void TIM1_UP_TIM10_IRQHandler(void)
{
    uint32_t t0 = DWT->CYCCNT;
    /* ... handler body ... */
    uint32_t cycles = DWT->CYCCNT - t0;     /* unsigned subtraction handles wrap-around */
    if (cycles > isr_max_cycles) isr_max_cycles = cycles;
}
```

---

### Common Pitfalls

| Pitfall | Symptom | Mitigation |
| --- | --- | --- |
| Source flag not cleared | ISR re-enters endlessly, main code starves | Clear the flag at the source, and read back after the write when needed |
| Missing `volatile` | Main loop never sees ISR updates | Mark shared variables `volatile` and use atomics where required |
| Non-atomic shared data | Torn reads or lost updates | Critical sections or lock-free single-writer structures |
| Misread priority numbering | Critical ISR preempted by a minor one | Remember that a lower number means higher urgency, and document the priority table |
| Calling a blocking or non-ISR-safe API in an ISR | Hangs or kernel corruption | Use `...FromISR` variants and respect the syscall priority ceiling |
| Interrupt storm or contact bounce | High CPU load, jittery control | Hardware filtering or debounce timers, rate limiting |
| Shared vectors (several sources per IRQ) | Missed events | Test and clear every pending flag in the handler |
| Stack under-sizing with nesting | Sporadic HardFaults | Apply the nesting formula and use stack painting |
| Unbounded critical sections | Latency spikes | Measure maximum masked time and prefer `BASEPRI` |
| Forgotten peripheral clock or NVIC enable | Interrupt never fires | Follow a fixed configuration checklist |
| Watchdog serviced only in an ISR | Application hangs without a reset | Service based on health checks of all critical tasks |

---

**Conclusion**

Interrupts turn unpredictable physical events into bounded, prioritized software responses, and exception handling keeps the controller observable and safe when something goes wrong. Good designs keep ISRs minimal and analyzable, protect shared data with the smallest effective mask, size stacks for worst-case nesting, verify timing by measurement and response-time analysis, and treat faults as first-class events that drive the system to a defined safe state and leave a diagnostic trail for maintenance.

**Related Topics**

- Nested Vectored Interrupt Controller register-level programming and priority planning
- Real-time scheduling theory (rate-monotonic analysis, deadline-monotonic analysis, priority inversion and ceiling protocols)
- Direct Memory Access controllers and double-buffered acquisition
- Memory Protection Unit configuration and ARMv8-M TrustZone
- Watchdog architectures and functional safety (IEC 61508, ISO 13849)
- Low-power modes and wake-up sources (`WFI`, `WFE`, `SLEEPONEXIT`)
- Fieldbus synchronization (EtherCAT distributed clocks, Profinet IRT, TSN) and IEEE 1588 time stamping
- Embedded Linux real-time tuning (`PREEMPT_RT`, IRQ affinity, CPU isolation)
- Worst-case execution time analysis and trace-based timing verification
- Fault logging, post-mortem analysis, and remote diagnostics in Industrial IoT deployments
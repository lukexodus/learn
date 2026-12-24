## Interrupts and Exception Handling


### 1. Overview and Motivation

An **interrupt** is a hardware-generated signal that causes the processor to suspend its current instruction stream, save minimal context, and execute a dedicated routine called an **Interrupt Service Routine (ISR)**. An **exception** is the broader term used by many architectures (notably ARM) for any event that alters normal program flow. Exceptions include resets, faults raised by the core itself (illegal instruction, bus error, divide by zero), system-level calls, and external interrupts from peripherals.

In robotics and automation firmware, interrupts are the mechanism that lets a small MCU do several things with deterministic timing:

- Close a current loop at 20 kHz while a communication stack handles fieldbus frames.
- Capture encoder edges without polling.
- React to an emergency-stop input within a bounded time.
- Respond to DMA completion, timer expiry, and watchdog early-warning events.
- Trap software defects (null dereference, stack overflow) through fault exceptions rather than silent corruption.

**Key Points**

- Interrupts replace polling with event-driven execution, giving low latency and lower average CPU load.
- Correctness depends on three things: **priority assignment**, **short and deterministic ISRs**, and **safe data sharing** between ISR and main-context code.
- Fault exceptions are diagnostic tools. Firmware that captures fault state (stacked PC, fault status registers) turns field failures into debuggable events.
- Terminology and register names vary by architecture. This reference uses **ARM Cortex-M** as the primary model and notes RISC-V differences where relevant.

### 2. The Exception Model (ARM Cortex-M)

#### 2.1 Exception types and numbering

Each exception has a **number**, a **vector table entry**, and a **priority**. The vector table is an array of 32-bit words in memory, where entry 0 holds the initial stack pointer value and entry $n$ (for $n \ge 1$) holds the handler address for exception number $n$. The core locates the table through the Vector Table Offset Register (`SCB->VTOR`).

| Exc. # | Name | Priority | Description |
| --- | --- | --- | --- |
| 1 | Reset | -3 (fixed) | Invoked on power-up and warm reset |
| 2 | NMI | -2 (fixed) | Non-maskable interrupt (e.g., clock security system, safety monitor) |
| 3 | HardFault | -1 (fixed) | Escalation target for faults that cannot be handled otherwise |
| 4 | MemManage | Configurable | Memory Protection Unit (MPU) violation (Cortex-M3/M4/M7 and later) |
| 5 | BusFault | Configurable | Bus error on instruction fetch or data access |
| 6 | UsageFault | Configurable | Undefined instruction, invalid state, unaligned access, divide by zero (if trapped) |
| 11 | SVCall | Configurable | Supervisor call, triggered by the `SVC` instruction |
| 12 | Debug Monitor | Configurable | Debug events when halting debug is not in use |
| 14 | PendSV | Configurable | Pendable service call, typically used for RTOS context switch |
| 15 | SysTick | Configurable | System timer tick |
| 16+ | IRQ0, IRQ1, ... | Configurable | Device-specific external interrupts routed through the NVIC |

Lower numeric priority values mean **higher urgency**. Reset, NMI, and HardFault have fixed negative priorities and cannot be preempted by configurable exceptions. Cortex-M0/M0+ and Armv8-M Baseline variants have a reduced fault model (HardFault only, no separate MemManage/BusFault/UsageFault), which is an important portability difference.

#### 2.2 Nested Vectored Interrupt Controller (NVIC)

The NVIC is tightly coupled to the core and provides:

- **Vectored dispatch**: the core fetches the handler address directly from the vector table, with no software dispatch loop.
- **Per-interrupt enable, pending, and active state** (`ISER`, `ICER`, `ISPR`, `ICPR`, `IABR` registers).
- **Configurable priorities** with grouping into preemption priority and sub-priority.
- **Nesting**: a higher-priority exception preempts a running lower-priority handler.

##### Priority bits and grouping

Each device implements only some of the 8 priority bits, always the **most significant** ones. A device with 4 implemented bits provides 16 levels, and the value written to the register is shifted into the upper bits. The CMSIS function `NVIC_SetPriority()` performs this shift.

The `AIRCR.PRIGROUP` field splits the implemented bits into a **preemption priority** (which decides whether an exception can interrupt a running one) and a **sub-priority** (which only breaks ties among pending exceptions and never causes preemption).

$$\text{levels}_{preempt} = 2^{(N_{impl} - N_{sub})}$$

where $N_{impl}$ is the number of implemented priority bits and $N_{sub}$ is the number of bits assigned to sub-priority. Many RTOS ports require all bits to be assigned to preemption priority (`NVIC_PRIORITYGROUP_4` in STM32 HAL naming), so that every level can preempt.

#### 2.3 Exception entry, execution, and return

```mermaid
sequenceDiagram
    participant Main as Thread Mode Code
    participant NVIC as NVIC
    participant Core as Cortex-M Core
    participant ISR as Handler
    Main->>Main: Executing instructions
    NVIC->>Core: IRQ pending and priority higher than current
    Core->>Core: Complete or abandon current instruction
    Core->>Core: Stack 8 words - R0-R3, R12, LR, PC, xPSR
    Core->>Core: Fetch handler address from vector table
    Core->>Core: LR set to EXC_RETURN value
    Core->>ISR: Begin handler
    ISR->>ISR: Service peripheral, clear source flag
    ISR->>Core: Return via BX LR or POP PC with EXC_RETURN
    Core->>Core: Unstack 8 words
    Core->>Main: Resume interrupted code
```

##### Hardware stacking

On entry the core automatically pushes an **exception frame** onto the active stack (MSP or PSP):

| Offset from SP | Register |
| --- | --- |
| +0x00 | R0 |
| +0x04 | R1 |
| +0x08 | R2 |
| +0x0C | R3 |
| +0x10 | R12 |
| +0x14 | LR |
| +0x18 | Return address (PC) |
| +0x1C | xPSR |

Because the hardware saves the caller-saved registers defined by the ARM Procedure Call Standard (AAPCS), an ISR can be written as an **ordinary C function** with no special attribute on Cortex-M. This differs from many older architectures (AVR, 8051, classic ARM7) where a special compiler attribute is needed.

When the FPU is present and in use, the frame is extended with S0-S15 and FPSCR, growing the frame to 26 words (aligned to 8 bytes). **Lazy stacking** (`FPCCR.LSPEN`) reserves space but defers the actual floating-point register save until the handler executes an FPU instruction.

##### EXC_RETURN

On entry, LR is loaded with a special value, **EXC_RETURN**, rather than a real return address. Loading it into PC (via `BX LR`) triggers exception return.

| EXC_RETURN | Return to | Stack used after return | Frame type |
| --- | --- | --- | --- |
| `0xFFFFFFF1` | Handler mode | MSP | Basic |
| `0xFFFFFFF9` | Thread mode | MSP | Basic |
| `0xFFFFFFFD` | Thread mode | PSP | Basic |
| `0xFFFFFFE1` | Handler mode | MSP | Extended (FPU) |
| `0xFFFFFFE9` | Thread mode | MSP | Extended (FPU) |
| `0xFFFFFFED` | Thread mode | PSP | Extended (FPU) |

Bit 2 of EXC_RETURN records which stack the interrupted code was using. This is what fault analysis code and RTOS context switchers inspect to find the correct frame.

##### Latency features

- **Interrupt latency** is the time from the event assertion to the first instruction of the handler. The published figure for Cortex-M3/M4 is 12 cycles with zero-wait-state memory. Actual latency is higher with flash wait states, multi-cycle instructions in progress (e.g., `LDM/STM`, which can be interrupted and restarted), or bus contention. Verify against the specific core's technical reference manual.
- **Tail-chaining**: if another exception is pending when a handler finishes, the core skips the full unstack/restack sequence and jumps directly to the next handler (typically 6 cycles on Cortex-M3/M4).
- **Late arrival**: if a higher-priority exception arrives during stacking of a lower-priority one, the core fetches the higher-priority vector instead, and the lower-priority one remains pending.
- **Pop preemption**: if an exception arrives during unstacking, the core abandons the unstack and enters the new handler.

```mermaid
flowchart LR
    A["IRQ A active"] --> B{"IRQ B pending at exit?"}
    B -->|"No"| C["Full unstack, resume thread"]
    B -->|"Yes"| D["Tail-chain: skip unstack and restack"]
    D --> E["IRQ B handler runs"]
    E --> C
```

### 3. Configuring and Writing an ISR

#### 3.1 Standard configuration sequence

1. **Configure the peripheral** to generate the interrupt (enable its local interrupt-enable bit).
2. **Set the priority** in the NVIC.
3. **Clear any stale pending flag** in both peripheral and NVIC.
4. **Enable the interrupt** in the NVIC.
5. **Implement the handler** using the exact name from the vector table (a mismatched name silently falls through to the default handler, which usually loops forever).

```c
#include "stm32f4xx.h"   /* CMSIS device header; names are illustrative */

void timer_init_20khz(void)
{
    RCC->APB1ENR |= RCC_APB1ENR_TIM2EN;

    TIM2->PSC  = 0;
    TIM2->ARR  = (SystemCoreClock / 20000U) - 1U;  /* 20 kHz update event */
    TIM2->DIER |= TIM_DIER_UIE;                    /* peripheral-level enable */

    NVIC_SetPriority(TIM2_IRQn, 1U);               /* CMSIS handles bit shift */
    NVIC_ClearPendingIRQ(TIM2_IRQn);
    NVIC_EnableIRQ(TIM2_IRQn);

    TIM2->CR1 |= TIM_CR1_CEN;
}

void TIM2_IRQHandler(void)
{
    if (TIM2->SR & TIM_SR_UIF) {
        TIM2->SR = ~TIM_SR_UIF;         /* clear source flag first */
        current_loop_step();            /* bounded, deterministic work */
    }
}
```

The pending flag in the **peripheral** must be cleared by the handler (unless the peripheral auto-clears on a register read or DMA transfer, which is device specific). If it is not cleared, the interrupt re-fires immediately upon return, appearing as a hung system.

**Write-buffer subtlety**: on cores with write buffering (Cortex-M3/M4/M7 and others), the store that clears a peripheral flag may not have reached the peripheral by the time the handler returns, so the interrupt can re-enter spuriously. The usual remedy is to clear the flag early in the handler, or follow it with a read-back or a `__DSB()` when the handler is very short.

#### 3.2 ISR design rules

| Rule | Reason |
| --- | --- |
| Keep handlers short | Long ISRs raise worst-case latency for every lower-priority source |
| No blocking calls | Waiting (mutexes, delays, polling loops) in an ISR can deadlock the system |
| No dynamic allocation | `malloc` is non-deterministic and typically not reentrant |
| Avoid `printf` and other library I/O | Non-reentrant, slow, may use blocking peripherals |
| Avoid floating-point unless the frame cost is understood | FPU context increases stacking time and stack size |
| Clear the interrupt source | Prevents re-entry storms |
| Do minimum in ISR, defer the rest | See deferred processing below |
| Bound all loops | Worst-case execution time must be analyzable |

#### 3.3 Deferred interrupt processing

The **top-half / bottom-half** pattern splits work: the ISR (top half) captures time-critical data and signals a lower-priority context (bottom half) to process it.

```c
static volatile uint32_t g_rx_head, g_rx_tail;
static uint8_t g_rx_buf[256];              /* power-of-two size for masking */

void USART1_IRQHandler(void)               /* top half */
{
    if (USART1->SR & USART_SR_RXNE) {
        uint8_t b = (uint8_t)USART1->DR;   /* reading DR clears RXNE on this family */
        uint32_t next = (g_rx_head + 1U) & 0xFFU;
        if (next != g_rx_tail) {           /* drop byte if full: policy decision */
            g_rx_buf[g_rx_head] = b;
            g_rx_head = next;
        }
    }
}

/* bottom half, main loop or RTOS task */
int uart_read_byte(uint8_t *out)
{
    if (g_rx_tail == g_rx_head) return 0;
    *out = g_rx_buf[g_rx_tail];
    g_rx_tail = (g_rx_tail + 1U) & 0xFFU;
    return 1;
}
```

This is a **single-producer, single-consumer (SPSC) ring buffer**. It is safe without locks on a single-core MCU because each index has exactly one writer, provided index updates are single-instruction, naturally aligned 32-bit accesses. The `volatile` qualifier prevents the compiler from caching indices in registers, but `volatile` alone does not provide memory ordering on multi-core or out-of-order systems. On such systems use C11 `_Atomic` with acquire/release semantics or explicit barriers.

### 4. Sharing Data Between ISRs and Main Code

#### 4.1 The core hazards

1. **Compiler optimization**: without `volatile`, the compiler may hoist a flag read out of a loop, causing an infinite wait.
2. **Non-atomic access**: a 64-bit counter or a multi-field struct written by an ISR can be read half-updated by the main code. Even 32-bit accesses are only atomic if naturally aligned on a 32-bit-bus core. 64-bit accesses on Cortex-M are **not** atomic.
3. **Read-modify-write races**: `counter++` compiles to load, add, store. An ISR firing between load and store loses an update.
4. **Reentrancy**: functions called from both ISR and main must not use static or global state unsafely.

```c
volatile uint32_t g_ticks;      /* written by ISR, read by main */

uint64_t read_uptime_us(void)   /* 64-bit value assembled from two 32-bit reads */
{
    uint32_t hi1, hi2, lo;
    do {                                   /* retry-if-rollover pattern, no lock */
        hi1 = g_hi;
        lo  = g_lo;
        hi2 = g_hi;
    } while (hi1 != hi2);
    return ((uint64_t)hi1 << 32) | lo;
}
```

#### 4.2 Critical sections

A **critical section** temporarily prevents interrupts from corrupting a multi-step operation.

```c
static inline uint32_t enter_critical(void)
{
    uint32_t primask = __get_PRIMASK();
    __disable_irq();                 /* sets PRIMASK: masks all configurable exceptions */
    return primask;
}
static inline void exit_critical(uint32_t primask)
{
    __set_PRIMASK(primask);          /* restore previous state, supports nesting */
}
```

Cortex-M provides three masking registers:

| Register | Effect |
| --- | --- |
| `PRIMASK` | Masks all exceptions with configurable priority (leaves NMI and HardFault) |
| `FAULTMASK` | Also masks HardFault (only NMI remains) |
| `BASEPRI` | Masks exceptions with priority value **greater than or equal to** the set threshold (Armv7-M and Armv8-M Mainline) |

`BASEPRI` enables **selective masking**. A critical section that only protects data shared with mid-priority interrupts can leave the highest-priority interrupts (e.g., the motor current loop) unmasked, preserving their latency guarantees.

```c
uint32_t old = __get_BASEPRI();
__set_BASEPRI(3U << (8U - __NVIC_PRIO_BITS));   /* mask priorities 3 and lower urgency */
/* ... critical work ... */
__set_BASEPRI(old);
```

**Rule of thumb**: critical section length adds directly to the worst-case latency of every masked interrupt. Keep sections to a handful of instructions.

#### 4.3 Atomic primitives

Armv7-M provides exclusive load/store instructions (`LDREX`/`STREX`) that implement lock-free read-modify-write. C11 `<stdatomic.h>` compiles to these where supported. Cortex-M0/M0+ (Armv6-M) lacks `LDREX`/`STREX`, so atomic operations there typically fall back to interrupt masking in the library.

```c
#include <stdatomic.h>
static atomic_uint_fast32_t g_event_count;

void EXTI0_IRQHandler(void) { atomic_fetch_add_explicit(&g_event_count, 1U, memory_order_relaxed); }
```

### 5. Priority Assignment and Timing Analysis

#### 5.1 Priority assignment guidelines

- Assign priorities by **deadline urgency and rate**, following the rate-monotonic principle: shorter period (higher rate) gets higher priority.
- Give the highest priority to handlers with hard real-time deadlines and short execution time (motor commutation, safety inputs).
- Give low priority to bulk transfer completion (SPI flash, Ethernet frames) and non-critical timers.
- Keep RTOS-facing interrupts within a defined priority band (see section 7).
- Reserve NMI for events that must never be masked, such as a hardware safety monitor.

#### 5.2 Worst-case response time

The worst-case latency for a given interrupt $i$ is bounded by:

$$t_{resp,i} = t_{hw} + t_{mask} + t_{blocking} + \sum_{j \in hp(i)} \left\lceil \frac{t_{resp,i}}{T_j} \right\rceil C_j + C_i$$

where $t_{hw}$ is hardware entry latency, $t_{mask}$ is the longest interval interrupts are masked, $t_{blocking}$ is a lower-priority handler that cannot be preempted (for example one running with `BASEPRI` raised), $hp(i)$ is the set of higher-priority interrupts, $T_j$ is the minimum inter-arrival period of interrupt $j$, and $C_j$ is its worst-case execution time. The equation is recursive in $t_{resp,i}$ and is solved by fixed-point iteration.

#### 5.3 CPU utilization budget

$$U = \sum_{k=1}^{n} \frac{C_k}{T_k}$$

For fixed-priority rate-monotonic scheduling of $n$ independent periodic activities, a sufficient (not necessary) schedulability bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

This approaches approximately 0.693 as $n$ grows. Interrupt-driven systems have blocking terms and jitter that this simple bound ignores, so treat it as a first estimate.

**Example**

A 168 MHz controller runs a current loop at 20 kHz.

- Period: $T = 1 / 20000 = 50\ \mu s$, which equals $8400$ cycles.
- Measured worst-case ISR execution: $C = 1200$ cycles (about $7.1\ \mu s$).
- Utilization of this loop: $U = 1200 / 8400 \approx 0.143$, or about 14%.
- Adding a 1 kHz velocity loop with $C = 4000$ cycles at a period of $168000$ cycles gives $U \approx 0.024$.
- Total is roughly 16.7%, leaving headroom for communication interrupts and the background task.

**Output**

```plaintext
Loop        Period(cycles)  WCET(cycles)  Util
Current     8400            1200          0.143
Velocity    168000          4000          0.024
Total                                     0.167
```

### 6. Fault Exceptions and Diagnostics

#### 6.1 Fault types and enabling

| Fault | Typical causes | Status register bits (`SCB->CFSR`) |
| --- | --- | --- |
| MemManage | MPU violation, execute from no-execute region | `MMFSR` (bits 0-7): `IACCVIOL`, `DACCVIOL`, `MMARVALID` |
| BusFault | Access to unmapped/erroring address, peripheral clock not enabled | `BFSR` (bits 8-15): `PRECISERR`, `IMPRECISERR`, `BFARVALID` |
| UsageFault | Undefined instruction, invalid `EPSR` state (e.g., branching to ARM-state address), unaligned access (if trapped), divide-by-zero (if trapped) | `UFSR` (bits 16-31): `UNDEFINSTR`, `INVSTATE`, `UNALIGNED`, `DIVBYZERO` |
| HardFault | Escalated fault (disabled or masked handler, fault in fault handler), vector read error | `SCB->HFSR`: `FORCED`, `VECTTBL` |

Configurable faults are **disabled by default** and escalate to HardFault. Enable them via `SCB->SHCSR` (`MEMFAULTENA`, `BUSFAULTENA`, `USGFAULTENA`) for more precise diagnostics. Divide-by-zero and unaligned-access trapping are enabled through `SCB->CCR` (`DIV_0_TRP`, `UNALIGN_TRP`).

**Precise versus imprecise bus faults**: a precise fault reports the exact faulting instruction (stacked PC points to it). An **imprecise** fault, typically caused by a buffered write to an invalid address, is reported some instructions later, so the stacked PC may not identify the culprit. Disabling the write buffer temporarily (`SCnSCB->ACTLR |= SCnSCB_ACTLR_DISDEFWBUF_Msk`, available on Cortex-M3/M4) makes writes precise during debugging at a performance cost.

#### 6.2 Capturing the fault context

Because the faulting stack (MSP or PSP) is unknown at handler entry, a small assembly trampoline selects the correct one from EXC_RETURN bit 2, then passes the frame pointer to a C function.

```c
/* Naked so the compiler generates no prologue that would alter SP or LR */
__attribute__((naked)) void HardFault_Handler(void)
{
    __asm volatile (
        "tst   lr, #4          \n"   /* bit 2 of EXC_RETURN: 0 = MSP, 1 = PSP */
        "ite   eq              \n"
        "mrseq r0, msp         \n"
        "mrsne r0, psp         \n"
        "b     hardfault_c     \n"
    );
}

typedef struct {
    uint32_t r0, r1, r2, r3, r12, lr, pc, xpsr;
} stacked_frame_t;

typedef struct {
    uint32_t magic;
    stacked_frame_t frame;
    uint32_t cfsr, hfsr, mmfar, bfar, exc_return_bit2;
} crash_record_t;

/* Preserved across warm reset by placing it in a section the startup code does not initialize */
__attribute__((section(".noinit"))) volatile crash_record_t g_crash;

void hardfault_c(stacked_frame_t *f)
{
    g_crash.magic  = 0xC0FFEE01U;
    g_crash.frame  = *f;
    g_crash.cfsr   = SCB->CFSR;
    g_crash.hfsr   = SCB->HFSR;
    g_crash.mmfar  = SCB->MMFAR;   /* valid only if CFSR.MMARVALID set */
    g_crash.bfar   = SCB->BFAR;    /* valid only if CFSR.BFARVALID set */

    safe_outputs_now();            /* drive actuators/brakes to a safe state using minimal code */

    for (;;) { }                   /* debugger trap, or request reset: NVIC_SystemReset() */
}
```

After a reset, the application checks `g_crash.magic`, reports the record over telemetry, and clears it.

Reading the record:

- `frame.pc` is the address of the faulting instruction (for precise faults). Resolve it with `arm-none-eabi-addr2line -e firmware.elf 0x08012A4C`.
- `frame.lr` shows the caller context.
- `CFSR.DACCVIOL` with `MMFAR` shows the offending data address, which often reveals a null-pointer dereference (address near `0x00000000`) or stack overflow (address near the stack limit).
- `CFSR.INVSTATE` frequently indicates a function pointer without the Thumb bit set, or a corrupted return address.

#### 6.3 Common fault causes

| Symptom | Likely cause |
| --- | --- |
| BusFault on first peripheral access | Peripheral clock not enabled in the reset and clock controller |
| `INVSTATE` UsageFault | Branch to an even address (Thumb bit clear), corrupted function pointer |
| Fault only under load | Stack overflow from deep call chain or nested interrupts |
| `IACCVIOL` | Execution from data region or stack (e.g., corrupted return address) |
| Fault in handler entry | Invalid or misaligned stack pointer, or vector table not relocated |
| HardFault when calling a handler that was never defined | Default handler loop, or vector entry left zero |
| `DIVBYZERO` | Unchecked denominator when `DIV_0_TRP` is enabled |

#### 6.4 Reset reason and watchdog integration

Most MCUs expose a reset-cause register (power-on, brown-out, watchdog, software, pin). Reading it at boot together with the crash record separates "faulted and was reset by watchdog" from "brown-out during motor inrush". A watchdog should be serviced from a **supervised** location (for example, only when all monitored tasks have reported progress), not from a timer ISR, because an ISR-serviced watchdog continues to be fed even if the main application is stuck.

### 7. Interrupts and Real-Time Operating Systems

An RTOS uses three exception types on Cortex-M: **SVCall** to start the scheduler and make privileged calls, **PendSV** to perform context switches, and **SysTick** to drive the time base.

- PendSV and SysTick are set to the **lowest priority** so that context switching never preempts a real ISR. Setting PendSV pending inside SysTick or an ISR defers the switch until all higher-priority handlers finish.
- **ISR-safe APIs**: kernel calls from ISRs must use dedicated variants (e.g., `xQueueSendFromISR`, `xTaskNotifyFromISR` in FreeRTOS, `osMessageQueuePut` with zero timeout in CMSIS-RTOS2). Ordinary blocking calls are not permitted.
- **Priority ceiling for kernel-aware interrupts**: FreeRTOS on Cortex-M defines `configMAX_SYSCALL_INTERRUPT_PRIORITY`. Interrupts with numerically lower (more urgent) priority than this threshold are never masked by the kernel's critical sections (which use `BASEPRI`), but they **must not** call any FreeRTOS API. This makes it possible to run a hard-deadline motor control ISR with jitter unaffected by RTOS activity.
- **Deferred handling with task notification**:

```c
static TaskHandle_t s_can_task;

void CAN1_RX0_IRQHandler(void)
{
    BaseType_t woken = pdFALSE;
    can_hw_drain_fifo_to_buffer();                       /* minimal top half */
    vTaskNotifyGiveFromISR(s_can_task, &woken);
    portYIELD_FROM_ISR(woken);                           /* request PendSV if a higher-priority task was unblocked */
}

void can_task(void *arg)
{
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);         /* block until signaled */
        process_can_frames();                            /* bottom half in task context */
    }
}
```

**Priority inversion** can occur when an ISR unblocks a high-priority task that needs a mutex held by a low-priority task. Mutexes with priority inheritance mitigate this. The concern does not apply to ISRs themselves, since ISRs must not block on mutexes.

### 8. Other Architectures

#### 8.1 RISC-V

RISC-V exception handling is defined by the privileged specification and is more minimal by default.

- The `mtvec` CSR holds the trap vector base and mode (direct: all traps go to one handler; vectored: interrupts go to `base + 4 * cause`).
- `mcause` identifies the trap, and its most significant bit distinguishes interrupts from synchronous exceptions.
- `mepc` holds the return address, and `mret` returns from the trap.
- `mstatus.MIE` globally enables machine-mode interrupts.
- External interrupts are typically routed through a **Platform-Level Interrupt Controller (PLIC)**, and timer/software interrupts through a **Core-Local Interruptor (CLINT)** or the newer Advanced Interrupt Architecture (AIA). Some MCU-class cores use the Core-Local Interrupt Controller (CLIC), which adds hardware-vectored, prioritized, preemptive interrupts similar in spirit to the NVIC.
- In basic direct-mode implementations, the hardware does **not** save general registers, so the trap handler must be written in assembly to save and restore them, or use a compiler attribute such as `__attribute__((interrupt))` in GCC/Clang for RISC-V.

```mermaid
flowchart TD
    A["Trap taken"] --> B["Hardware writes mepc, mcause, mtval; clears MIE"]
    B --> C["PC set from mtvec"]
    C --> D["Handler saves registers to stack"]
    D --> E{"mcause MSB set?"}
    E -->|"Yes: interrupt"| F["Dispatch by cause code: timer, external, software"]
    E -->|"No: exception"| G["Handle fault, ecall, or breakpoint"]
    F --> H["Restore registers"]
    G --> H
    H --> I["mret"]
```

#### 8.2 Classic 8/16-bit and ARM7/9

These architectures often require a dedicated ISR marker (`__interrupt`, `ISR(vect)` macro in AVR-GCC) because the hardware does not save the full caller-saved register set. The compiler generates a full-context prologue and a special return instruction. Nesting is often disabled by default and must be explicitly enabled.

#### 8.3 Application-class cores

Cortex-A/R devices use the Generic Interrupt Controller (GIC), with IRQ and FIQ modes, banked registers, and a software-driven dispatch. Linux-based robot controllers (e.g., ROS 2 on an embedded Linux SoC) handle interrupts in the kernel with **threaded IRQs** and **softirqs**, and user-space code interacts through device drivers, not directly.

### 9. Robotics and Automation Context

| Use case | Typical interrupt source | Design considerations |
| --- | --- | --- |
| Field-oriented motor control | Timer update or ADC end-of-conversion synchronized to PWM | Highest priority, fixed cycle budget, no RTOS calls, fixed-point or FPU-aware math |
| Encoder decoding | Timer capture or quadrature interface, GPIO edge | Prefer hardware quadrature timers; edge-count ISRs at high speeds can saturate the CPU |
| Emergency stop / safety input | GPIO EXTI or NMI | Place the safety output-disable path in hardware where possible, and use the ISR as a secondary path |
| Fieldbus (CAN, EtherCAT, PROFINET) | Peripheral RX/TX, DMA complete | Top half drains hardware FIFO, bottom half parses frames |
| Sensor fusion (IMU data-ready) | GPIO EXTI or SPI DMA complete | Timestamp inside the ISR using a free-running timer for accurate sample timing |
| Watchdog early warning | Watchdog interrupt | Log state, drive outputs safe before the reset occurs |

**Timestamping** is a frequent robotics need. Capture a hardware timer value in the ISR immediately at entry to reduce jitter from the scheduler:

```c
void EXTI4_IRQHandler(void)             /* IMU data-ready line */
{
    uint32_t t = TIM5->CNT;             /* 32-bit free-running timer, captured first */
    EXTI->PR = EXTI_PR_PR4;             /* clear pending */
    imu_sample_ts = t;                  /* used later to align sample in the fusion filter */
    imu_start_dma_read();               /* kick DMA, return quickly */
}
```

**Safety-related practices** (subject to the applicable standard and integrity level):

- Route safety-critical shutoff through hardware (e.g., timer break input that forces PWM outputs inactive) so it does not depend on software latency.
- Detect stuck or missing interrupts with a plausibility check, such as verifying that a loop counter advanced at the expected rate.
- Analyze worst-case stack depth for the most deeply nested interrupt chain, since exception frames stack on top of each other.
- Enable MPU and fault handlers in production builds, and record fault data non-volatilely.

### 10. Debugging and Verification Techniques

- **Measure ISR duration**: toggle a GPIO at handler entry and exit and observe on a logic analyzer or oscilloscope. This shows both execution time and jitter.
- **Cycle counter**: the Data Watchpoint and Trace unit's `DWT->CYCCNT` provides cycle-accurate timing on Cortex-M3/M4/M7 (must be enabled via `CoreDebug->DEMCR` TRCENA and `DWT->CTRL` CYCCNTENA).

```c
CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
DWT->CYCCNT = 0U;
DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;

uint32_t start = DWT->CYCCNT;
control_step();
uint32_t cycles = DWT->CYCCNT - start;    /* unsigned subtraction handles wraparound */
```

- **Trace tools**: Instrumentation Trace Macrocell (ITM), Embedded Trace Macrocell (ETM), and SEGGER SystemView or Percepio Tracealyzer give timelines of interrupt entry/exit and task switches.
- **Static analysis**: stack usage tools (`-fstack-usage`, call-graph analyzers) and WCET analyzers help bound worst-case behavior. [Unverified] Static WCET tools generally give safe upper bounds only when cache, pipeline, and flash-accelerator behavior are modeled accurately for the target part.
- **Fault injection**: deliberately trigger a null dereference, a divide by zero, and a bad function pointer in test builds to confirm the crash-record path works before it is needed in the field.

### 11. Common Pitfalls

**Key Points**

- **Wrong handler name**: a typo in `TIM2_IRQHandler` leaves the weak default handler in place, and the interrupt appears to hang the system.
- **Forgetting to clear the source flag**: the handler re-enters continuously and starves the main loop.
- **Enabling the NVIC line before the peripheral is configured**: a spurious pending flag runs the handler against uninitialized state.
- **Missing `volatile`** on ISR-shared variables, and treating `volatile` as a synchronization mechanism (it does not provide atomicity).
- **Non-atomic multi-word data** (64-bit timestamps, coordinate structs) read without a critical section or a retry protocol.
- **Long critical sections** that violate the latency budget of high-priority interrupts.
- **Priority misconfiguration**: leaving all priorities at 0 (default) means no preemption between them. Using the wrong `PRIGROUP` in an RTOS port produces silent priority errors. Writing an un-shifted priority value directly to the register, bypassing CMSIS, sets the wrong level.
- **Calling RTOS APIs from an interrupt above the kernel priority ceiling**, which corrupts kernel data structures.
- **Stack sizing**: not budgeting for exception frames (32 bytes basic, up to 104 bytes with FPU) times the maximum nesting depth on each stack.
- **Floating-point in ISRs** without accounting for extended frame stacking, or with lazy stacking interacting with RTOS context switch code (behavior depends on the RTOS port and core revision).
- **Using `printf` for debugging inside ISRs**, which changes timing and may fault under a non-reentrant retargeted `_write`.
- **Executing the WFI instruction incorrectly**: entering sleep with a pending, unserviced interrupt or wrong wake configuration can hang or miss events.

### 12. Exercises

1. Configure two timers with different priorities (2 and 5) and demonstrate preemption by toggling GPIOs and viewing them on a logic analyzer.
2. Implement a hard fault handler that captures the stacked frame and prints the faulting line using `addr2line`. Trigger faults with a null dereference, an unaligned access with `UNALIGN_TRP` set, and a branch to an even address.
3. Convert the SPSC UART ring buffer to use C11 atomics and compare generated code with `arm-none-eabi-objdump -d`.
4. Given ISR periods and WCETs for four interrupts, compute the worst-case response time of the lowest-priority one using the recurrence in section 5.2.
5. Use `BASEPRI` to protect a shared struct against a mid-priority ISR while measuring that a high-priority ISR's jitter is unchanged.
6. Write a minimal RISC-V vectored trap handler in assembly that saves caller-saved registers, dispatches on `mcause`, and returns with `mret`.

**Conclusion**

Interrupts and exceptions give embedded systems the responsiveness that polling cannot provide, but they also introduce concurrency hazards that must be engineered for deliberately. Reliable designs assign priorities from timing requirements, keep handlers short and bounded, move heavy work into deferred contexts, and share data through atomic or protected mechanisms. Fault exceptions should be treated as first-class diagnostic infrastructure, with captured state that survives reset. Architecture details such as frame layout, latency cycles, masking registers, and fault-bit positions differ across cores and vendors, so confirm them against the technical reference manual and errata of the specific device.

**Related Topics**

- Nested interrupt controllers in depth: NVIC priority grouping, Armv8-M security extensions, RISC-V CLIC and PLIC
- Memory Protection Unit (MPU) configuration for fault detection and task isolation
- RTOS scheduling, context switching, and PendSV internals
- Lock-free data structures and memory ordering on embedded targets
- Direct Memory Access (DMA) and interrupt coordination for high-throughput I/O
- Timers, PWM, and synchronized ADC sampling for motor control
- Low-power modes and interrupt-driven wake-up (WFI/WFE)
- Watchdog architectures and supervised health monitoring
- Worst-case execution time analysis and schedulability analysis
- Post-mortem debugging, core dumps, and crash telemetry
- Functional safety mechanisms for fault detection and safe-state transitions
- Interrupt handling in embedded Linux: threaded IRQs, softirqs, PREEMPT_RT
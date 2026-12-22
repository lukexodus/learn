## Interrupts, DMA and Timers


### Scope and Architectural Role

Deterministic robotics and automation firmware must sample sensors, close control loops, drive actuators, and react to faults within bounded time. Three hardware mechanisms make this possible without wasting CPU cycles on polling:

| Mechanism | Primary job | CPU cost per event | Timing characteristic |
| --- | --- | --- | --- |
| **Interrupt** | Asynchronously redirect the CPU to handler code when an event occurs | Context entry/exit plus handler body | Latency of tens to hundreds of ns, with jitter from masking and higher-priority interrupts |
| **Timer** | Generate, measure, and schedule time (periodic ticks, PWM, capture, encoder decoding) | Near zero once configured | Cycle-accurate, derived from the clock tree |
| **DMA** | Move data between peripherals and memory without CPU instructions | Zero per transfer; one interrupt per block | Bounded by bus arbitration |

**Key Points**

- Timers define *when* things happen, DMA defines *how data moves*, and interrupts define *when software is notified*. A robust architecture chains them so that the hardware does the repetitive work and the CPU only handles block-level events.
- The canonical robotics pattern is: **timer → peripheral trigger → DMA → half/complete interrupt → deferred processing task**.
- Safety-critical reactions (e-stop, over-current) should be implemented in hardware (timer break inputs, comparators) with the interrupt as a secondary, software-visible notification.

### Foundational Concepts

- **ISR (Interrupt Service Routine):** a function the CPU executes in handler mode in response to an interrupt request (IRQ).
- **NVIC (Nested Vectored Interrupt Controller):** the ARM Cortex-M interrupt controller. It holds per-IRQ enable, pending, active, and priority state, and supports preemption of lower-priority handlers by higher-priority ones.
- **Vector table:** an array of handler addresses indexed by exception number. Entry 0 holds the initial stack pointer, entry 1 the reset handler, and entries 16 and above correspond to device IRQs.
- **Peripheral event flag:** a status bit set by hardware (for example "update", "end of conversion", "transfer complete") that, when its interrupt-enable bit is set, drives the IRQ line.

Code examples use **ARM Cortex-M with STM32F4 (CMSIS) register names** because they are widely documented. Register names, channel mappings, and trigger selections vary by device and silicon revision, so verify them against the target reference manual.

### Interrupt Architecture

#### Exception Lifecycle

```mermaid
flowchart TD
    A["Peripheral event sets status flag"] --> B{"Interrupt enabled and pending?"}
    B -- no --> A2["Flag stays set, no CPU action"]
    B -- yes --> C{"Priority higher than current context?"}
    C -- no --> D["Remains pending until current handler returns or unmasked"]
    C -- yes --> E["Hardware stacks R0-R3, R12, LR, PC, xPSR"]
    D --> E
    E --> F["Vector fetch, ISR begins"]
    F --> G["Clear flag, capture data, signal deferred task"]
    G --> H["Exception return: unstack, resume or tail-chain"]
    H --> I["Deferred task performs heavy processing"]
```

On Cortex-M3/M4/M7, entry takes roughly 12 cycles with zero-wait-state memory, and the hardware stacks the caller-saved context automatically. **Tail-chaining** (back-to-back pending exceptions skip a full unstack/restack) and **late arrival** (a higher-priority IRQ arriving during stacking takes over the vector fetch) reduce latency. Exact cycle counts vary by core, memory wait states, and bus contention.

#### Priorities, Preemption and Grouping

- Each IRQ has an 8-bit priority field, of which only the upper N bits are implemented (commonly 3 to 4 bits on STM32). **Lower numeric value means higher urgency.**
- `PRIGROUP` splits the implemented bits into *preemption priority* (determines whether one ISR can interrupt another) and *sub-priority* (only breaks ties between simultaneously pending IRQs).
- **Recommendation:** configure all priority bits as preemption (`NVIC_PRIORITYGROUP_4` in CMSIS/ST naming, `PRIGROUP=3` on 4-bit devices) and set the grouping once at startup. RTOS ports such as FreeRTOS assume this.

Typical priority allocation for a robot controller:

| Level | Source | Rationale |
| --- | --- | --- |
| 0 (highest) | E-stop, hardware fault/break | Must never be delayed |
| 1 | Motor current loop tick | Hardest periodic deadline |
| 2 | Encoder index, IMU data-ready, DMA complete | Data acquisition |
| 3 | CAN/UART/SPI DMA events | Communication, tolerant of microseconds of delay |
| 4 | SysTick/RTOS tick, PendSV | Scheduler; lowest |

#### Latency Anatomy and Response-Time Analysis

$$t_{resp} = t_{entry} + t_{block} + t_{prologue}$$

where $t_{block}$ is the time spent waiting on masked interrupts (critical sections) or higher-priority ISRs. Jitter is $t_{resp,max} - t_{resp,min}$. For ISR $i$ with execution time $C_i$, period (minimum inter-arrival) $T_i$, and blocking time $B_i$, the worst-case response time is the fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of interrupts with higher priority than $i$. The recurrence is solved by iteration starting from $R_i = C_i + B_i$. The system is schedulable if $R_i \le D_i$ (deadline) for all $i$.

Latency contributors to audit:

- Long critical sections (`__disable_irq()` regions)
- Lazy FPU context stacking on Cortex-M4F/M7 (an FPU instruction in an ISR adds extra stacking cycles)
- Flash wait states and cache misses on the vector fetch and handler (mitigate by placing hot ISRs in RAM or ITCM if available)
- Bus contention from DMA masters [Inference: magnitude is device- and workload-specific and should be measured]

#### Masking Mechanisms

| Mechanism | Effect | Use |
| --- | --- | --- |
| `PRIMASK` (`__disable_irq()`) | Masks all configurable-priority exceptions | Very short critical sections |
| `BASEPRI` | Masks exceptions at or below a priority threshold | Protects data shared with mid-priority ISRs while leaving safety ISRs live |
| `FAULTMASK` | Also masks HardFault | Rare; fault handling |
| Per-IRQ `NVIC_DisableIRQ` | Masks one source | Protecting data shared with exactly one ISR |

Prefer `BASEPRI` or per-IRQ masking over `PRIMASK` in systems with safety-relevant interrupts. Save and restore the previous state rather than unconditionally re-enabling, so critical sections nest correctly:

```c
static inline uint32_t crit_enter(uint32_t new_basepri)
{
    uint32_t old = __get_BASEPRI();
    __set_BASEPRI(new_basepri << (8U - __NVIC_PRIO_BITS));
    __ISB();
    return old;
}
static inline void crit_exit(uint32_t old) { __set_BASEPRI(old); }
```

#### ISR Design Rules

1. **Keep it short and bounded.** Capture, acknowledge, signal, return.
2. **No blocking calls, no dynamic allocation, no `printf`**, and no unbounded loops (including waiting on flags).
3. **Clear the event flag** (correct mechanism per peripheral: write-1-to-clear, read-then-write sequence, or register read) before returning, or the ISR re-enters indefinitely.
4. **Declare shared variables `volatile`** and, where multi-word consistency matters, protect or version them. `volatile` does not provide atomicity.
5. **Avoid floating point in high-rate ISRs** unless the cost, including FPU stacking, is measured.
6. **Never call RTOS APIs not marked ISR-safe**, and respect the RTOS maximum syscall priority (for FreeRTOS, ISRs calling `...FromISR` functions must not be numerically lower than `configMAX_SYSCALL_INTERRUPT_PRIORITY`).
7. **Handle write-buffer delay:** on Cortex-M, a posted write that clears a peripheral flag may not complete before exception return, causing a spurious re-entry. Read the register back or issue `__DSB()` after clearing near the end of the ISR.

#### Edge vs Level Triggering and Event Coalescing

- **Level-sensitive** sources keep the IRQ asserted until the cause is cleared. Events cannot be lost, but failure to clear causes an interrupt storm.
- **Edge-latched** sources (such as GPIO EXTI) set a pending bit once. If a second edge arrives while the first is still pending, they **coalesce into one interrupt**. Do not count events by counting ISR invocations when the rate may exceed handling capacity. Use a hardware counter (timer in external-clock or encoder mode) instead.
- **Mechanical contacts** (limit switches, buttons) require debounce, either an RC filter, a hardware input filter (timer input-capture filter `ICxF`), or a software state machine driven by a periodic tick, and not by delaying inside the ISR.

#### Deferred Processing

The top-half/bottom-half pattern keeps ISRs short:

- **Top half (ISR):** acknowledge hardware, copy or index data, notify.
- **Bottom half:** an RTOS task, a lowest-priority software interrupt (`PendSV` or an unused IRQ triggered via `NVIC_SetPendingIRQ`), or a main-loop flag.

**Example**

```c
/* FreeRTOS: ISR wakes the control task at the end of each DMA half-buffer */
extern TaskHandle_t g_ctrl_task;

void ISR_signal_control(void)
{
    BaseType_t woken = pdFALSE;
    vTaskNotifyGiveFromISR(g_ctrl_task, &woken);
    portYIELD_FROM_ISR(woken);
}

void ctrl_task(void *arg)
{
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);   /* block until ISR notifies */
        process_samples();                         /* heavy math lives here */
    }
}
```

#### Shared Data and Atomicity

On Cortex-M, aligned 8/16/32-bit loads and stores are atomic with respect to interrupts, but **read-modify-write (`x++`, `flags |= m`) and 64-bit accesses are not**. Options:

- Single-producer/single-consumer **lock-free ring buffer** (each index written by exactly one context)
- **Critical section** around multi-word updates
- Exclusive access via `LDREX/STREX` (`__LDREXW`/`__STREXW` in CMSIS) on cores that support it (not Cortex-M0/M0+)
- A **seqlock/versioned snapshot** for multi-field state

**Example: SPSC ring buffer (ISR produces, task consumes)**

```c
#define RB_SIZE 256U                      /* must be a power of two */
typedef struct {
    uint8_t           buf[RB_SIZE];
    volatile uint16_t head;               /* written only by producer */
    volatile uint16_t tail;               /* written only by consumer */
} rb_t;

static inline bool rb_put(rb_t *r, uint8_t b)      /* call from ISR */
{
    uint16_t next = (uint16_t)((r->head + 1U) & (RB_SIZE - 1U));
    if (next == r->tail) return false;             /* full: count the drop */
    r->buf[r->head] = b;
    __DMB();                                       /* publish data before index */
    r->head = next;
    return true;
}

static inline bool rb_get(rb_t *r, uint8_t *b)     /* call from task */
{
    if (r->tail == r->head) return false;
    *b = r->buf[r->tail];
    __DMB();
    r->tail = (uint16_t)((r->tail + 1U) & (RB_SIZE - 1U));
    return true;
}
```

**Example: consistent read of a 64-bit tick counter updated by an ISR**

```c
volatile uint32_t tick_hi, tick_lo_ovf;   /* hi incremented by ISR on timer overflow */

uint64_t ticks64(void)
{
    uint32_t hi1, lo, hi2;
    do {
        hi1 = tick_hi;
        lo  = TIM5->CNT;                  /* 32-bit hardware counter */
        hi2 = tick_hi;
    } while (hi1 != hi2);                 /* retry if overflow interleaved */
    return ((uint64_t)hi1 << 32) | lo;
}
```

(The retry loop is correct as written only if the overflow ISR increments `tick_hi` and the code accounts for the race where `CNT` has wrapped but the ISR has not yet run. Production code typically also checks the timer's update flag in `TIMx->SR` inside the loop.)

#### Example: E-stop Interrupt and NVIC Configuration

```c
void estop_init(void)
{
    /* GPIO PA0 as input with pull-up, EXTI0 on falling edge (config omitted) */
    NVIC_SetPriorityGrouping(3U);                       /* all bits = preemption */
    NVIC_SetPriority(EXTI0_IRQn, NVIC_EncodePriority(3U, 0U, 0U));  /* highest */
    NVIC_EnableIRQ(EXTI0_IRQn);
}

static volatile bool g_estop_latched;

void EXTI0_IRQHandler(void)
{
    if (EXTI->PR & EXTI_PR_PR0) {
        EXTI->PR = EXTI_PR_PR0;                         /* write-1-to-clear */
        TIM1->BDTR &= ~TIM_BDTR_MOE;                    /* force PWM outputs off */
        g_estop_latched = true;                         /* recovery handled in task */
        (void)EXTI->PR;                                 /* read-back defeats write-buffer re-entry */
    }
}
```

The latched flag is cleared only by a deliberate, validated recovery sequence in application code, never inside the ISR.

### Timers

#### Counter Architecture

A general-purpose hardware timer consists of:

- A **clock source**: internal timer clock (often $2\times$ the APB clock when the APB prescaler is not 1 on STM32), an external pin, or another timer's trigger output
- A **prescaler** (`PSC`) dividing the clock into counter ticks
- A **counter** (`CNT`) counting up, down, or up/down
- An **auto-reload register** (`ARR`) defining the period
- **Capture/compare channels** (`CCRx`), each usable as output compare, PWM, or input capture
- **Update, compare, capture, trigger, and break events** that can raise interrupts, DMA requests, or **internal triggers (TRGO)** to other peripherals

Preload (shadow) registers let software change `ARR`/`CCR` mid-run with the new value taking effect at the next update event, which avoids glitches.

#### Core Equations

$$f_{tick} = \frac{f_{timclk}}{PSC+1}$$



$$f_{update} = \frac{f_{timclk}}{(PSC+1)(ARR+1)}$$

For **center-aligned (up/down) PWM**, the counter traverses $0 \rightarrow ARR \rightarrow 0$, so:

$$f_{PWM} = \frac{f_{timclk}}{2\,(PSC+1)\,ARR}$$

Edge-aligned PWM (mode 1) duty cycle $D \in [0,1]$:

$$CCR = D\,(ARR+1)$$

PWM resolution in bits:

$$N_{bits} = \log_2(ARR+1)$$

Worked example, with $f_{timclk}=168\ \text{MHz}$ and $PSC=0$ (assumed clock tree; verify):

| Mode | Target | Setting | Resolution |
| --- | --- | --- | --- |
| Edge-aligned | 20 kHz | $ARR+1 = 8400$ | $\approx 13.04$ bits |
| Center-aligned | 20 kHz | $ARR = 4200$ | $\approx 12.04$ bits |

Dead time for complementary half-bridge outputs (STM32 advanced-control timers, for small `DTG` encodings):

$$t_{dead} = DTG \cdot t_{DTS}$$

Choose $t_{dead}$ from the gate-driver and MOSFET turn-off times plus margin, never from the timer's convenience.

#### Timer Modes in Robotics

| Mode | Function | Robotics use |
| --- | --- | --- |
| **Time base / update interrupt** | Periodic tick | Control loop scheduling, sensor polling |
| **Trigger output (TRGO)** | Update/compare event starts other peripherals | Synchronous ADC sampling, DAC updates |
| **PWM output** (edge/center-aligned) | Programmable duty | Motor drive, servo, heater, LED |
| **Complementary PWM + dead-time + break** | Half-bridge drive with hardware shoot-through protection | BLDC/PMSM/H-bridge drives |
| **Input capture** | Timestamp edges in hardware | RC/servo pulse decode, ultrasonic echo, tachometer period |
| **Output compare** | Event at an exact count | Trigger ADC mid-PWM-period (current sampling at the PWM center) |
| **Encoder interface** | Hardware quadrature decode (up to $4\times$) | Wheel/joint position and velocity |
| **One-pulse** | Single timed pulse on trigger | Ultrasonic trigger, camera strobe |
| **Watchdog** | Reset on missed deadline | Fail-safe supervision |

#### Example: Fixed-rate Control Tick

Assumes a 84 MHz timer clock (APB1 timers on a 168 MHz STM32F4; verify against the clock tree), generating a 20 kHz update with TRGO output used to trigger an ADC:

```c
void tim2_init_20khz(void)
{
    RCC->APB1ENR |= RCC_APB1ENR_TIM2EN;
    TIM2->PSC  = 0U;
    TIM2->ARR  = (84000000U / 20000U) - 1U;               /* 4199 */
    TIM2->CR2  = (2U << TIM_CR2_MMS_Pos);                 /* TRGO = update event */
    TIM2->EGR  = TIM_EGR_UG;                              /* load shadow registers */
    TIM2->CR1  = TIM_CR1_ARPE | TIM_CR1_CEN;
}
```

#### Example: Complementary PWM with Hardware Break

```c
/* TIM1 CH1/CH1N, center-aligned, 20 kHz, 168 MHz timer clock (assumed) */
TIM1->PSC   = 0U;
TIM1->ARR   = 4200U;
TIM1->CR1   = (1U << TIM_CR1_CMS_Pos) | TIM_CR1_ARPE;    /* center-aligned mode 1 */
TIM1->CCMR1 = (6U << TIM_CCMR1_OC1M_Pos) | TIM_CCMR1_OC1PE;  /* PWM mode 1, preload */
TIM1->CCER  = TIM_CCER_CC1E | TIM_CCER_CC1NE;
TIM1->CCR1  = 2100U;                                     /* 50% duty */
TIM1->BDTR  = (84U /* DTG: dead time per gate-driver datasheet */)
| TIM_BDTR_BKE                                /* hardware break input enabled */
| TIM_BDTR_MOE;                               /* main output enable */
TIM1->CR1  |= TIM_CR1_CEN;
```

With break enabled, an external fault signal (comparator, driver FAULT pin) forces outputs inactive **in hardware within a few clock cycles, independent of any ISR**. The `TIM1_BRK` interrupt then informs software.

#### Example: Quadrature Encoder Velocity

```c
void enc_init(void)    /* TIM3, 16-bit, encoder mode 3 (count on both TI1 and TI2 edges) */
{
    TIM3->ARR   = 0xFFFFU;
    TIM3->CCMR1 = (1U << TIM_CCMR1_CC1S_Pos) | (1U << TIM_CCMR1_CC2S_Pos)
| (0x3U << TIM_CCMR1_IC1F_Pos) | (0x3U << TIM_CCMR1_IC2F_Pos); /* input filter */
    TIM3->CCER  = TIM_CCER_CC1E | TIM_CCER_CC2E;
    TIM3->SMCR  = (3U << TIM_SMCR_SMS_Pos);
    TIM3->CR1   = TIM_CR1_CEN;
}

/* Call at a fixed rate (e.g., from the 1 kHz loop) */
float enc_velocity_rad_s(float dt_s, float counts_per_rev_4x)
{
    static uint16_t prev;
    uint16_t now   = (uint16_t)TIM3->CNT;
    int16_t  delta = (int16_t)(now - prev);   /* wrap-safe if |delta| < 32768 */
    prev = now;
    return (6.2831853f * (float)delta) / (counts_per_rev_4x * dt_s);
}
```

Velocity from fixed-interval counting (the *M-method*) has quantization:

$$\omega = \frac{2\pi\,\Delta N}{CPR_{4x}\,\Delta t}, \qquad \delta\omega = \frac{2\pi}{CPR_{4x}\,\Delta t}$$

For $CPR_{4x}=4096$ and $\Delta t = 1\ \text{ms}$, $\delta\omega \approx 1.534\ \text{rad/s}$. At low speeds this is coarse. The *T-method* (time between encoder edges via input capture) or a hybrid estimator improves low-speed resolution.

#### Example: Input Capture Pulse Width

```c
volatile uint32_t g_pulse_ticks;

void TIM4_IRQHandler(void)       /* CH1 rising -> CCR1, CH2 falling (same input) -> CCR2 */
{
    if (TIM4->SR & TIM_SR_CC2IF) {
        uint32_t rise = TIM4->CCR1;
        uint32_t fall = TIM4->CCR2;           /* reading CCR clears the flag */
        g_pulse_ticks = (uint16_t)(fall - rise);   /* unsigned subtraction handles wrap */
    }
}
```

Pulse width in seconds is $g\_pulse\_ticks / f_{tick}$. Choose $f_{tick}$ so the longest expected pulse is less than one counter period, or track overflows.

#### Software Timebase and Wrap-safe Comparison

A free-running 32-bit millisecond tick wraps after about 49.7 days. Compare using signed difference, never `now >= deadline`:

```c
static inline bool time_after_eq(uint32_t now, uint32_t deadline)
{
    return (int32_t)(now - deadline) >= 0;     /* valid for spans < 2^31 ticks */
}
```

Configure SysTick for a 1 kHz tick: `SysTick_Config(SystemCoreClock / 1000U);` and give it the lowest priority so it cannot delay control ISRs. Use hardware timers, not SysTick, for anything requiring microsecond-class accuracy.

#### Watchdogs

- **Independent watchdog (IWDG):** runs from a separate low-speed oscillator and survives main-clock failure.
- **Window watchdog (WWDG):** resets if refreshed too early *or* too late, catching runaway loops and stuck-in-refresh code.
- **Design rule:** refresh the watchdog from a **supervisor** that verifies liveness of each critical task (heartbeat counters, loop-progress checks). Never refresh from a timer ISR, because the ISR keeps running even when the application is dead, which defeats the watchdog.
- Ensure actuators fall to a safe state on watchdog reset (pull-down gate-driver inputs, brake-by-default hardware).

### DMA

#### Architecture

A DMA controller is an independent bus master. Software programs a **descriptor** (source address, destination address, element count, data widths, increment modes, direction, priority), and a peripheral or software **request** triggers each beat or burst. The CPU is involved only when the controller raises **half-transfer (HT)**, **transfer-complete (TC)**, or **error** events.

| Parameter | Meaning | Guidance |
| --- | --- | --- |
| Direction | Peripheral→memory, memory→peripheral, memory→memory | Match the data flow |
| Source/destination increment | Whether the address advances per beat | Peripheral data register: fixed. Buffer: increment |
| Data width (peripheral/memory) | 8/16/32 bits | Must match peripheral register width and buffer element type |
| Mode | Normal (stop at end) or circular (auto-reload) | Circular for continuous streams |
| Priority | Arbitration among streams/channels | Highest to latency-critical streams |
| FIFO/burst | Buffered, burst-aligned transfers | Reduces bus occupancy; requires alignment/threshold rules |
| Request mapping | Which peripheral request feeds which stream/channel (fixed table or DMAMUX) | Check the device mapping table |

#### Buffering Strategies

1. **Normal mode:** one-shot block transfer (for example, a UART TX frame). Re-arm per message.
2. **Circular mode with half/complete interrupts (ping-pong via one buffer):** the controller fills the first half while software processes the second, then they swap. HT fires when half 0 is full, TC when half 1 is full.
3. **Double-buffer mode (hardware memory-0/memory-1 swap):** available on some controllers (STM32 DMA streams). Software changes the inactive target address while the active one fills.
4. **Scatter-gather / linked-list descriptors:** the controller walks a chain of descriptors (NXP eDMA TCDs, STM32 GPDMA/linked-list DMA). Useful for multi-segment frames or reconfiguration without CPU intervention.
5. **Memory-to-memory:** bulk copies, buffer clears, or look-up table moves. Contends for the same buses as the CPU.

Buffer sizing: for $F$ frames per half-buffer, $N_{ch}$ channels per frame, $S$ bytes per sample, and sample rate $f_s$:

$$BW = f_s\,N_{ch}\,S, \qquad T_{half} = \frac{F}{f_s}, \qquad f_{ISR} = \frac{f_s}{F}$$

Larger $F$ reduces interrupt rate and overhead but increases pipeline latency by up to $T_{half}$. The processing task must finish within $T_{half}$ or data is overwritten (an **overrun**).

#### Memory Placement and Cache Coherency

- **Cortex-M7 (and other cached cores):** DMA bypasses the CPU data cache. For DMA→memory (RX), **invalidate** the cache lines before reading. For memory→DMA (TX), **clean** the lines before starting the transfer. Align buffers and sizes to the cache line (32 bytes on Cortex-M7), or place DMA buffers in a **non-cacheable MPU region**.
- **Reachability:** DMA masters may not reach every memory region (tightly coupled memories, some SRAM banks, or flash on certain devices). Consult the bus-matrix diagram in the reference manual.
- **Alignment:** halfword/word beats require aligned addresses. Misalignment can fault or silently corrupt depending on the controller.
- **Lifetime:** never point DMA at stack variables that go out of scope before the transfer ends.

```c
/* Cortex-M7 RX example (CMSIS) */
static uint8_t rx[512] __attribute__((aligned(32)));
...
/* in TC/HT handler, before reading rx[]: */
SCB_InvalidateDCache_by_Addr((uint32_t *)rx, sizeof(rx));
```

#### Bus Arbitration

DMA and CPU share the bus matrix. Heavy DMA traffic to the same memory or bus as the CPU's instruction/data fetches can stall the CPU and add interrupt jitter [Inference: the effect is device- and workload-specific, so measure with a cycle counter under worst-case DMA load]. Mitigations include placing time-critical code in ITCM, spreading buffers over separate SRAM banks, using burst/FIFO modes, and lowering DMA priority for bulk streams.

#### Example: Timer-triggered ADC Sampling to DMA (Circular, Half/Complete Interrupts)

Three channels at 20 kHz, 16 frames per half. Buffer length is $2 \times 16 \times 3 = 96$ halfwords. ADC1 is served by DMA2 Stream 0 Channel 0 on STM32F4 (verify mapping for the target device). The external trigger selection `EXTSEL = 0110` corresponds to TIM2 TRGO on ADC1 in that family.

```c
#define N_CH      3U
#define FRAMES    16U                       /* frames per half */
#define BUF_LEN   (2U * FRAMES * N_CH)

static uint16_t adc_buf[BUF_LEN];

void adc_dma_init(void)
{
    /* --- DMA --- */
    RCC->AHB1ENR |= RCC_AHB1ENR_DMA2EN;
    DMA2_Stream0->CR &= ~DMA_SxCR_EN;
    while (DMA2_Stream0->CR & DMA_SxCR_EN) { }
    DMA2->LIFCR = DMA_LIFCR_CTCIF0 | DMA_LIFCR_CHTIF0 | DMA_LIFCR_CTEIF0
| DMA_LIFCR_CDMEIF0 | DMA_LIFCR_CFEIF0;

    DMA2_Stream0->PAR  = (uint32_t)&ADC1->DR;
    DMA2_Stream0->M0AR = (uint32_t)adc_buf;
    DMA2_Stream0->NDTR = BUF_LEN;
    DMA2_Stream0->CR   = (0U << DMA_SxCR_CHSEL_Pos)         /* channel 0 */
| (2U << DMA_SxCR_PL_Pos)            /* high priority */
| (1U << DMA_SxCR_MSIZE_Pos)         /* 16-bit memory */
| (1U << DMA_SxCR_PSIZE_Pos)         /* 16-bit peripheral */
| DMA_SxCR_MINC | DMA_SxCR_CIRC
| DMA_SxCR_HTIE | DMA_SxCR_TCIE | DMA_SxCR_TEIE;
    NVIC_SetPriority(DMA2_Stream0_IRQn, 2U);
    NVIC_EnableIRQ(DMA2_Stream0_IRQn);
    DMA2_Stream0->CR |= DMA_SxCR_EN;

    /* --- ADC (scan 3 channels, hardware-triggered by TIM2 TRGO) --- */
    RCC->APB2ENR |= RCC_APB2ENR_ADC1EN;
    ADC1->SQR1  = ((N_CH - 1U) << ADC_SQR1_L_Pos);
    /* SQR3 sequence and SMPR sample times omitted for brevity */
    ADC1->CR1   = ADC_CR1_SCAN;
    ADC1->CR2   = ADC_CR2_ADON
| ADC_CR2_DMA | ADC_CR2_DDS               /* keep issuing DMA requests in circular mode */
| (1U << ADC_CR2_EXTEN_Pos)               /* rising edge */
| (6U << ADC_CR2_EXTSEL_Pos);             /* TIM2 TRGO (verify for device) */
}

void DMA2_Stream0_IRQHandler(void)
{
    uint32_t isr = DMA2->LISR;
    if (isr & DMA_LISR_HTIF0) {
        DMA2->LIFCR = DMA_LIFCR_CHTIF0;
        publish_frames(&adc_buf[0], FRAMES);                 /* first half is stable */
    }
    if (isr & DMA_LISR_TCIF0) {
        DMA2->LIFCR = DMA_LIFCR_CTCIF0;
        publish_frames(&adc_buf[FRAMES * N_CH], FRAMES);     /* second half is stable */
    }
    if (isr & DMA_LISR_TEIF0) {
        DMA2->LIFCR = DMA_LIFCR_CTEIF0;
        dma_fault();                                         /* log, restart safely */
    }
}
```

`publish_frames` should only record which half is ready and notify the control task (see the deferred-processing example). If the task has not consumed the previous half when the next notification arrives, count an overrun.

#### Example: UART Reception with DMA and Idle-line Detection

This handles variable-length frames without per-byte interrupts. The DMA ring receives continuously, and the UART idle-line interrupt marks the end of a burst. USART2_RX maps to DMA1 Stream 5 Channel 4 on STM32F4 (verify).

```c
#define RX_LEN 256U
static uint8_t  rx_ring[RX_LEN];
static uint16_t rx_tail;

static void rx_consume(void)
{
    uint16_t head = (uint16_t)(RX_LEN - DMA1_Stream5->NDTR);   /* bytes written so far */
    while (rx_tail != head) {
        parser_feed(rx_ring[rx_tail]);
        rx_tail = (uint16_t)((rx_tail + 1U) % RX_LEN);
    }
}

void USART2_IRQHandler(void)
{
    if (USART2->SR & USART_SR_IDLE) {
        (void)USART2->SR; (void)USART2->DR;     /* STM32F4 sequence to clear IDLE */
        rx_consume();
    }
}

void DMA1_Stream5_IRQHandler(void)              /* HT/TC also drain, preventing overwrite */
{
    uint32_t hisr = DMA1->HISR;
    if (hisr & (DMA_HISR_HTIF5 | DMA_HISR_TCIF5)) {
        DMA1->HIFCR = DMA_HIFCR_CHTIF5 | DMA_HIFCR_CTCIF5;
        rx_consume();
    }
}
```

`rx_consume` is called from two ISRs. Give both the **same priority** (or guard it) so they cannot preempt each other mid-update of `rx_tail`.

### Integrated Reference Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img">
<title>Timer-ADC-DMA pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="20" y="30" font-family="monospace" font-size="16" fill="#111111">Timer-ADC-DMA pipeline (svg_diagram)</text>
<rect x="20" y="80" width="120" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="80" y="110" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">TIM2</text>
<text x="80" y="130" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">20 kHz TRGO</text>
<rect x="180" y="80" width="120" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="240" y="110" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">ADC1</text>
<text x="240" y="130" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">3-ch scan</text>
<rect x="340" y="80" width="130" height="70" rx="6" fill="#fff4e0" stroke="#333333" />
<text x="405" y="110" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">DMA2 S0</text>
<text x="405" y="130" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">circular</text>
<rect x="510" y="70" width="150" height="90" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="585" y="88" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">SRAM buffer</text>
<rect x="520" y="100" width="62" height="45" fill="#ffffff" stroke="#333333" />
<text x="551" y="127" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">Half A</text>
<rect x="588" y="100" width="62" height="45" fill="#ffffff" stroke="#333333" />
<text x="619" y="127" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">Half B</text>
<rect x="700" y="80" width="110" height="70" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="755" y="110" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">DMA ISR</text>
<text x="755" y="130" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">HT / TC flag</text>
<rect x="700" y="210" width="110" height="70" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="755" y="240" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">Control task</text>
<text x="755" y="260" text-anchor="middle" font-family="monospace" font-size="11" fill="#111111">filter / PID</text>
<line x1="140" y1="115" x2="178" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="160" y="72" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">TRGO</text>
<line x1="300" y1="115" x2="338" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="320" y="72" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">DMA req</text>
<line x1="470" y1="115" x2="508" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="490" y="72" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">write</text>
<line x1="660" y1="115" x2="698" y2="115" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="680" y="72" text-anchor="middle" font-family="monospace" font-size="10" fill="#111111">IRQ</text>
<line x1="755" y1="150" x2="755" y2="208" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="800" y="185" font-family="monospace" font-size="10" fill="#111111">notify</text>

<text x="20" y="300" font-family="monospace" font-size="11" fill="`#111111`">Zero CPU cost per sample; one interrupt per half-buffer; heavy math deferred to a task.</text>

</svg>

```mermaid
sequenceDiagram
    participant TIM as Timer TRGO
    participant ADC as ADC
    participant DMA as DMA controller
    participant ISR as DMA ISR
    participant TSK as Control task
    loop every sample period
        TIM->>ADC: trigger conversion
        ADC->>DMA: end-of-conversion request
        DMA->>DMA: store sample, advance pointer
    end
    DMA->>ISR: half-transfer interrupt (Half A full)
    ISR->>TSK: notify (process Half A)
    Note over DMA: DMA continues filling Half B
    DMA->>ISR: transfer-complete interrupt (Half B full)
    ISR->>TSK: notify (process Half B)
    Note over DMA: wraps to Half A, circular
```

### Timing Budget and Schedulability

Total interrupt utilization is the sum of the per-ISR utilizations:

$$U = \sum_i \frac{C_i}{T_i}$$

For $n$ periodic tasks under rate-monotonic priority assignment, the Liu and Layland sufficient bound is:

$$U \le n\left(2^{1/n}-1\right)$$

Exceeding the bound does not necessarily mean failure (the test is sufficient, not necessary), but response-time analysis (the recurrence in the interrupt-latency section) is then required. Illustrative budget (the numbers are examples, not measurements):

| Source | Rate | $T$ | $C$ (execution) | $U = C/T$ |
| --- | --- | --- | --- | --- |
| Current loop tick | 20 kHz | 50 µs | 12 µs | 0.240 |
| Velocity/position loop | 1 kHz | 1000 µs | 60 µs | 0.060 |
| IMU data-ready (SPI via DMA) | 400 Hz | 2500 µs | 15 µs | 0.006 |
| CAN RX | 1 kHz | 1000 µs | 8 µs | 0.008 |
| **Total** |  |  |  | **0.314** |

Leave generous headroom. Many practitioners target well under 50% interrupt utilization so that the foreground task can still run [Inference: the exact target depends on the application's deadlines and measured jitter]. Measure real $C_i$ with a cycle counter or GPIO toggling and re-check after every firmware change.

### Robotics Use Cases

| Function | Timer | DMA | Interrupt | Notes |
| --- | --- | --- | --- | --- |
| Current-loop sampling | Center-aligned PWM + compare-channel TRGO | ADC→memory | ADC/DMA complete | Sample at the PWM center to avoid switching noise |
| Joint encoder | Encoder-mode timer | None | Index pulse, 1 kHz tick | Handle counter wrap with signed delta |
| IMU fusion | Optional timestamp capture | SPI/I²C RX | Data-ready EXTI | Timestamp at the interrupt edge for fusion accuracy |
| Fieldbus (CAN) | None | CAN RX FIFO (device-specific) | RX FIFO | Bound ISR to message copy |
| Servo/RC input | Input capture | None | Capture | Failsafe on missing pulses |
| Lidar/serial streams | None | UART RX circular + IDLE | IDLE, HT/TC | Parser in the task context |
| Safety stop | Break input | None | E-stop EXTI | Hardware path first, ISR second |
| Supervision | IWDG/WWDG | None | Early-wakeup (optional) | Refresh from a supervisor task |

### Debugging and Verification

- **GPIO toggling plus logic analyzer:** set a pin at ISR entry and clear it at exit to see latency, execution time, and jitter against the triggering signal.
- **DWT cycle counter** (Cortex-M3 and above):

```c
CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
DWT->CYCCNT = 0U;
DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;

uint32_t t0 = DWT->CYCCNT;
isr_body_under_test();
uint32_t cycles = DWT->CYCCNT - t0;     /* wrap-safe unsigned subtraction */
```

- **Track worst-case ISR duration** and overrun counters (DMA half not consumed in time, ring-buffer full, UART overrun flag) as runtime diagnostics exposed over telemetry.
- **Inject faults:** disable the timer trigger, hold a pin low, or flood the UART to confirm the system degrades safely.

**Output** (illustrative measurement log format)

```text
isr=TIM2_UPDATE  period_us=50.00  exec_us_max=11.8  jitter_ns_pp=170
isr=DMA2_S0      period_us=800.0  exec_us_max=4.1   overruns=0
cpu_isr_util=0.31
```

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Flag not cleared | ISR re-enters forever, system appears frozen | Clear using the peripheral's documented mechanism |
| Posted write re-entry | One spurious extra ISR call | Read back the register or `__DSB()` before return |
| Missing `volatile` on shared data | Main loop never sees ISR updates at higher optimization levels | Declare shared flags `volatile` and use proper synchronization |
| `x++` on shared counter | Lost updates | Critical section, atomic primitive, or single-writer design |
| RTOS API at too-high priority | Random corruption or asserts | Keep ISRs that call `...FromISR` at or below the maximum syscall priority |
| Long ISR | Missed deadlines on lower-priority interrupts | Defer processing |
| Disabling interrupts globally | Safety ISR delayed | Use `BASEPRI` or per-IRQ masking |
| Edge interrupt counted as events | Missed counts at high rates | Count in hardware (timer) |
| DMA buffer on stack or misaligned | Corrupted data, bus fault | Static, aligned buffers |
| Cache incoherence (M7) | Stale RX data, garbage TX data | Clean/invalidate, or non-cacheable region |
| DMA width mismatch | Byte-swapped or truncated samples | Match peripheral and memory widths |
| Reading buffer half currently being written | Torn frames | Process only the half signaled by HT/TC and finish before the next event |
| Watchdog fed from ISR | Hung application never resets | Feed from a supervisor with liveness checks |
| Ignoring counter wrap | Glitch every $2^{16}$ or $2^{32}$ ticks | Unsigned/signed delta arithmetic |
| Dead-time chosen too small | Shoot-through, hot or failed MOSFETs | Derive from driver and FET datasheets |

### Portability Notes

Concepts are universal, but names and capabilities differ. Verify details in each vendor's reference manual.

| Platform family | Interrupt controller | DMA | Notable timer/event features |
| --- | --- | --- | --- |
| STM32 | NVIC | DMA streams/channels, DMAMUX on newer parts, GPDMA with linked lists on newest | Advanced-control timers with break and dead-time, TRGO fabric |
| NXP Kinetis/i.MX RT | NVIC | eDMA with DMAMUX and TCD scatter-gather | FlexTimer/eFlexPWM, PIT |
| Nordic nRF52 | NVIC | EasyDMA inside peripherals | PPI/DPPI links events to tasks with no CPU involvement |
| RP2040 | NVIC (per core) | 12 channels with chaining | 64-bit microsecond timer with alarms, PWM slices, PIO |
| ESP32 family | Interrupt matrix routing to CPU lines | GDMA | LEDC, MCPWM, general timers |
| TI C2000 | PIE (peripheral interrupt expansion) | DMA on some parts | ePWM with trip zones, ADC SOC triggering from ePWM |

**Conclusion**

Interrupts, timers, and DMA form the real-time substrate of embedded robotics firmware. Timers generate precise time and drive peripherals through hardware triggers, DMA moves data at fixed rates with no per-sample CPU cost, and interrupts deliver block-level notifications that wake deferred processing. A well-architected system assigns safety reactions to hardware, keeps ISRs short and measurable, shares data through lock-free or properly masked structures, respects cache and bus realities, and verifies timing with instrumentation, not assumptions.

**Related Topics**

- RTOS scheduling, priority inversion, and ISR-to-task communication primitives
- Clock tree design, PLL configuration, and timer clock derivation
- Field-oriented control and ADC/PWM synchronization
- Memory protection unit (MPU) configuration for DMA buffers
- CAN/CAN-FD and fieldbus drivers with DMA
- Sensor fusion timestamping and clock synchronization (hardware timestamps, PTP)
- Functional safety (watchdog architectures, safe torque off, diagnostic coverage)
- Low-power modes and wake-up sources (RTC, LPTIM, wake-on-interrupt)
- Worst-case execution time (WCET) analysis and trace tooling (ETM, SWO)
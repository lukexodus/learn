## Interrupt Latency and Jitter


A **Cyber-Physical System (CPS)** couples computation with physical processes through sensors and actuators, and **Industry 4.0** applies that coupling to connected, automated manufacturing. A **Real-Time Operating System (RTOS)** is a kernel built to give bounded, analyzable timing to the work it schedules. An **interrupt** is a hardware-generated signal that causes the processor to suspend its current execution and run a handler. In a CPS, interrupts are the primary path by which physical events (an encoder edge, an ADC conversion completing, a fieldbus frame arriving, a safety input changing) reach software. **Interrupt latency** is the delay between the physical event and the start of the software response, and **jitter** is the variation of that delay (or of any other timing quantity) from one occurrence to the next. Together they determine the achievable sampling accuracy, control-loop stability, and worst-case reaction time of a system.

### Fundamentals

**Key Points**

- Latency is a **distribution**, not a number. Average latency is nearly irrelevant for hard real-time design. The **worst case** (maximum) is what must be bounded and proven or measured.
- Jitter often matters as much as latency. A constant 20 µs delay can be compensated in a control algorithm. A delay that varies between 2 µs and 40 µs cannot be compensated and degrades control quality.
- Interrupt latency has several components: hardware, interrupt-masking effects, preemption by other interrupts, and software entry overhead. Each has different mitigations.
- Terminology varies across vendors and textbooks. In particular, "interrupt latency" is sometimes defined up to the first instruction of the ISR and sometimes up to the point where the *task* responding to it runs. This reference distinguishes the two.

#### Core Terms

| Term | Definition |
| --- | --- |
| **Interrupt Request (IRQ)** | Signal from a peripheral asserting that it needs service |
| **Interrupt Service Routine (ISR)** | Handler function executed in response to an interrupt |
| **Interrupt latency** | Time from the assertion of the interrupt (event) to execution of the first ISR instruction |
| **Interrupt response time** | Time from the event to the completion of the required reaction (ISR finished, or response task started or completed, depending on the definition used) |
| **Dispatch latency (scheduling latency)** | Time from an ISR making a task ready to that task starting execution |
| **Interrupt masking** | Temporarily blocking interrupts, globally or below a priority threshold |
| **Nested interrupts** | A higher-priority interrupt preempting a running ISR |
| **Jitter** | Variation in a timing quantity across occurrences |
| **WCET** | Worst-Case Execution Time, an upper bound on the execution time of a code path |
| **Tail-chaining** | Arm Cortex-M optimization that skips the full pop/push sequence when one ISR ends and another is pending |

#### Timing Chain From Event to Response

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" aria-label="Timeline from a physical event to the completion of the task-level response, showing latency components">
<title>Event-to-Response Timeline (svg_diagram)</title>
<rect x="0" y="0" width="860" height="330" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#12263a">Event-to-Response Timeline (svg_diagram)</text>
<line x1="30" y1="150" x2="830" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="820" y="172" text-anchor="end" font-family="sans-serif" font-size="11" fill="#12263a">time</text>
<line x1="60" y1="110" x2="60" y2="190" stroke="#b3261e" stroke-width="2" />
<text x="60" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Physical event</text>
<line x1="190" y1="110" x2="190" y2="190" stroke="#2b5d8a" stroke-width="2" />
<text x="190" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">IRQ pending at CPU</text>
<line x1="360" y1="110" x2="360" y2="190" stroke="#2b5d8a" stroke-width="2" />
<text x="360" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">First ISR instruction</text>
<line x1="520" y1="110" x2="520" y2="190" stroke="#3f7a2e" stroke-width="2" />
<text x="520" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">ISR signals task, exits</text>
<line x1="680" y1="110" x2="680" y2="190" stroke="#3f7a2e" stroke-width="2" />
<text x="680" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Task starts</text>
<line x1="790" y1="110" x2="790" y2="190" stroke="#8a3f7e" stroke-width="2" />
<text x="790" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Response done</text>
<rect x="60" y="205" width="130" height="26" rx="4" fill="#dcebfa" stroke="#2b5d8a" />
<text x="125" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Hardware / sync delay</text>
<rect x="190" y="205" width="170" height="26" rx="4" fill="#fdf1d6" stroke="#a87b00" />
<text x="275" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Masking + higher-prio ISRs</text>
<rect x="360" y="205" width="160" height="26" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="440" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">ISR execution</text>
<rect x="520" y="205" width="160" height="26" rx="4" fill="#f3e1f0" stroke="#8a3f7e" />
<text x="600" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Dispatch latency</text>
<rect x="680" y="205" width="110" height="26" rx="4" fill="#e6f2e0" stroke="#3f7a2e" />
<text x="735" y="223" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Task work</text>
<line x1="60" y1="260" x2="360" y2="260" stroke="#2b5d8a" stroke-width="2" />
<text x="210" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Interrupt latency</text>
<line x1="60" y1="300" x2="790" y2="300" stroke="#8a3f7e" stroke-width="2" />
<text x="425" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#12263a">Interrupt response time (event to task-level response done)</text>
</svg>

### Latency Model

The worst-case interrupt latency of an ISR $i$ can be modeled as a sum of independent worst-case contributions:

$$L_i^{max} = L_{hw} + L_{sync} + L_{mask} + L_{pre,i} + L_{entry}$$

| Term | Meaning |
| --- | --- |
| $L_{hw}$ | Delay in the peripheral and interrupt-controller path (signal propagation, controller arbitration) |
| $L_{sync}$ | Synchronization delay: time for the CPU to finish or abandon the current instruction (including multi-cycle instructions, bus stalls, or wait states) |
| $L_{mask}$ | Longest period for which interrupts of this priority are masked (critical sections in kernel or drivers) |
| $L_{pre,i}$ | Delay from higher-priority ISRs that run before ISR $i$ |
| $L_{entry}$ | Hardware context save plus vectoring (stacking, vector fetch, pipeline refill) up to the first ISR instruction |

[Inference: this decomposition is a modeling aid. Real systems can add terms such as bus arbitration with DMA, cache misses on vector fetch, and wake-up from low-power states.]

The end-to-end **response time** of a task-level reaction adds ISR execution and scheduling:

$$R_{event} = L_i^{max} + C_{isr,i} + L_{dispatch} + C_{task}$$

where $C_{isr,i}$ is the ISR's worst-case execution time, $L_{dispatch}$ is the delay before the woken task runs (including kernel scheduler time and any critical sections or higher-priority tasks), and $C_{task}$ is the task's work up to the required response.

#### Jitter Definitions

For $N$ measured latencies $\ell_1, \dots, \ell_N$:

$$J_{pp} = \ell_{max} - \ell_{min}, \qquad \bar{\ell} = \frac{1}{N}\sum_{k=1}^{N} \ell_k, \qquad \sigma = \sqrt{\frac{1}{N-1}\sum_{k=1}^{N}\left(\ell_k - \bar{\ell}\right)^2}$$

Here $J_{pp}$ is peak-to-peak jitter, $\bar{\ell}$ the mean, and $\sigma$ the sample standard deviation. For periodic events with nominal period $T$ and measured actual activation times $t_k$, the **period jitter** and **cycle-to-cycle jitter** are:

$$J_{period,k} = (t_{k+1} - t_k) - T, \qquad J_{c2c,k} = (t_{k+2} - t_{k+1}) - (t_{k+1} - t_k)$$

The **absolute (release) jitter** relative to the ideal schedule $t_k^{ideal} = t_0 + kT$ is:

$$J_{abs,k} = t_k - t_k^{ideal}$$

These distinctions matter because a system with a small period jitter can still accumulate a large absolute drift if each period error has a nonzero mean (for example when a software loop uses relative delays).

### Sources of Interrupt Latency and Jitter

| Source | Effect | Typical Mitigation |
| --- | --- | --- |
| Interrupt masking (critical sections in kernel and drivers) | Adds $L_{mask}$ for the whole duration | Keep masked sections to a few instructions; use priority-based masking so critical interrupts stay enabled |
| Higher-priority and nested ISRs | Adds $L_{pre}$ | Assign priorities by urgency; keep ISRs short |
| Multi-cycle instructions (load/store multiple, divide) | Increases $L_{sync}$ | Choose cores with interruptible multi-cycle instructions; check the core's documentation |
| Flash wait states and instruction prefetch misses | Variable fetch time of vector table and ISR code | Place vector table and critical ISRs in tightly coupled memory (TCM) or RAM |
| Instruction and data caches | Hit/miss variation in ISR execution and entry | Cache locking, TCM, or disabling caches for critical paths |
| Branch prediction and deep pipelines | History-dependent timing | Choose simpler cores for hard deadlines; analyze conservatively |
| Bus contention (DMA, other masters) | Stalls the vector fetch and stacking | DMA bandwidth budgeting; bus-matrix priorities |
| Low-power sleep and wake-up | Adds oscillator start-up and regulator settling time | Account for wake-up latency; avoid deep sleep for critical channels |
| Clock-domain synchronization | Adds a few cycles of uncertainty at the interrupt-controller input | Treat as part of $L_{hw}$ |
| Scheduler and kernel locks | Adds $L_{dispatch}$ | Use preemptible kernels; short kernel critical sections |
| Operating-system activity (Linux) | Long non-preemptible regions, SMIs, power management | PREEMPT_RT, CPU isolation, disabling power management features |
| Hypervisor interposition | Interrupt routing and virtual interrupt injection | Direct interrupt assignment; dedicated cores |
| Software timer tick | Periodic preemption of tasks | Tickless mode where appropriate; account for tick cost |

**Key Points**

- Total jitter is the combination of **systematic** components (fixed pipeline depth, constant masking) and **random** components (cache state, bus contention, interrupt arrival coincidences). Only the variation, not the constant offset, is jitter.
- A rare coincidence of several worst cases (a long critical section, plus a burst of higher-priority interrupts, plus a cache miss) defines the true maximum. Such tail events dominate $L^{max}$ and are the hardest to observe in testing.

### Arm Cortex-M Interrupt Handling

Arm Cortex-M cores are common in industrial microcontrollers, and their interrupt behavior is well documented, making them a useful reference.

#### Hardware Entry Sequence

On accepting an exception, the core automatically:

1. Pushes `R0-R3`, `R12`, `LR`, `PC`, and `xPSR` onto the active stack (an 8-word frame).
2. Fetches the handler address from the vector table.
3. Updates the stack pointer, `LR` (with an `EXC_RETURN` value), and the exception number in `IPSR`.

On Cortex-M3 and M4 cores, the Arm documentation states a zero-wait-state entry latency of 12 cycles. Cortex-M0, M0+, and M23 cores and Cortex-M7 differ, with figures that depend on core and configuration. If the FPU context is active, an extended frame is stacked and the entry takes longer, unless lazy stacking reserves the space without copying registers. [Unverified: exact cycle counts depend on core revision, memory wait states, and configuration, so confirm in the core's technical reference manual and measure.]

At 100 MHz and a 12-cycle entry, the hardware entry latency is:

$$L_{entry} = \frac{12}{100 \times 10^{6}\ \text{Hz}} = 120\ \text{ns}$$

This is the *floor*. Wait states on the vector fetch, a long-running multi-cycle instruction, or a masked section all add to it.

#### Priority, Preemption, and Masking

Cortex-M cores use a **Nested Vectored Interrupt Controller (NVIC)**. Priorities are configurable, with a lower numeric value meaning higher urgency, and the number of implemented priority bits is chip-specific (commonly 3 to 4 bits on microcontrollers). The priority field can be split into **preemption priority** (determines whether an interrupt can preempt a running handler) and **sub-priority** (breaks ties among pending interrupts of equal preemption priority).

| Register or Feature | Effect |
| --- | --- |
| `PRIMASK` | Masks all configurable-priority exceptions (global disable) |
| `BASEPRI` | Masks exceptions at or below a priority threshold (Armv7-M and above) |
| `FAULTMASK` | Also masks HardFault (rarely used) |
| `SCB->AIRCR` priority grouping | Selects the preemption/sub-priority split |
| Tail-chaining | Back-to-back pending exceptions skip a full unstack/restack, reducing inter-ISR gap |
| Late arrival | A higher-priority interrupt arriving during stacking takes over without re-stacking |

RTOS kernels such as FreeRTOS use `BASEPRI` to implement critical sections so that interrupts above `configMAX_SYSCALL_INTERRUPT_PRIORITY` are never masked by the kernel. These high-priority interrupts keep their minimum latency, but they **must not call any kernel API**. This is a standard technique for the most time-critical interrupts (motor-control current loops, for example).

```mermaid
flowchart TD
    A["Interrupt arrives"] --> B{"Priority numerically below (more urgent than) the kernel threshold?"}
    B -- Yes --> C["Never masked by kernel critical sections: lowest latency"]
    C --> D["ISR may NOT call kernel APIs"]
    B -- No --> E["Masked during kernel critical sections: added L_mask"]
    E --> F["ISR may call FromISR kernel APIs"]
```

```c
/* Cortex-M configuration sketch (CMSIS naming; adjust for your device) */
#include "core_cm4.h"   /* device header normally includes this */

/* Reserve all priority bits for preemption, none for sub-priority */
NVIC_SetPriorityGrouping(0u);

/* Highest-urgency interrupt: above the kernel's threshold, no kernel API calls allowed */
NVIC_SetPriority(TIM1_UP_IRQn, 0u);

/* Interrupt allowed to use FromISR APIs: at or below the kernel threshold */
NVIC_SetPriority(DMA1_Stream0_IRQn, 5u);

NVIC_EnableIRQ(TIM1_UP_IRQn);
NVIC_EnableIRQ(DMA1_Stream0_IRQn);
```

With `NVIC_SetPriorityGrouping(0u)` all implemented bits are preemption bits on many Cortex-M devices. Priority-bit counts and the meaning of the numeric values are device-specific, and FreeRTOS requires that its priority constants are expressed consistently with the device's implemented bits. Consult the port documentation.

### Latency Beyond the First Instruction: Dispatch Latency

Many interrupts are handled in two stages: a short ISR followed by a task that does the work (**deferred interrupt handling**). The second stage adds dispatch latency.

$$L_{dispatch} = L_{ctx} + L_{sched} + L_{block} + L_{hp}$$

| Term | Meaning |
| --- | --- |
| $L_{ctx}$ | Context-switch cost (register save and restore) |
| $L_{sched}$ | Time for the scheduler to select the next task |
| $L_{block}$ | Delay while the kernel or a lower-priority task is inside a non-preemptible region |
| $L_{hp}$ | Time spent running higher-priority tasks that are ready |

In schedulability analysis, the second-stage task is an ordinary task with a deadline, and its worst-case response time follows the standard fixed-priority recurrence (with $B_i$ for blocking and release jitter $J_j$ of interfering tasks):

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

where $J_j$ here is the **release jitter** of higher-priority task $j$ (the maximum delay between its nominal arrival and its actual ready time). Interrupt-driven tasks have release jitter equal to the variation of their interrupt latency, so interrupt jitter directly enlarges the interference term in the analysis of lower-priority tasks. The deadline check is $R_i + J_i \le D_i$, where $J_i$ accounts for the task's own release jitter measured from the physical event.

#### Interrupt Load as Interference

An interrupt source with minimum inter-arrival time $T_{irq}$ and ISR WCET $C_{isr}$ behaves like a highest-priority sporadic task. Over a window of length $t$ the interference on lower-priority work is bounded by:

$$I_{irq}(t) = \sum_{k} \left\lceil \frac{t}{T_{irq,k}} \right\rceil C_{isr,k}$$

The CPU utilization consumed by interrupts alone is:

$$U_{irq} = \sum_{k} \frac{C_{isr,k}}{T_{irq,k}}$$

**Example**

A system has three interrupt sources: a 20 kHz current-loop interrupt with $C_{isr} = 6\ \mu s$, a 1 kHz tick with $C_{isr} = 3\ \mu s$, and a UART receive interrupt arriving at most every $87\ \mu s$ (115200 baud, 10 bits per byte) with $C_{isr} = 2\ \mu s$.

- Current loop: $T = 50\ \mu s$, $U = 6/50 = 0.120$.
- Tick: $T = 1000\ \mu s$, $U = 3/1000 = 0.003$.
- UART: $T = 87\ \mu s$, $U = 2/87 \approx 0.023$.

$$U_{irq} \approx 0.120 + 0.003 + 0.023 = 0.146$$

**Output**

```text
Interrupt CPU load: about 14.6 percent
Remaining capacity for tasks: about 85.4 percent
```

Tasks must be schedulable within the remaining capacity, and the high interrupt rate from the current loop imposes bursts that the response-time analysis must include through the interference sum above. A 50 µs current-loop period leaves little tolerance for any masking longer than a few microseconds.

### Effect of Latency and Jitter on Physical Behavior

#### Control Loops

A pure delay $\tau$ in a feedback loop adds phase lag $\omega \tau$ at frequency $\omega$. At the gain crossover frequency $\omega_c$, the added lag is:

$$\Delta\phi = \omega_c \tau \quad \text{(radians)}$$

For $\omega_c = 2\pi \cdot 500 \approx 3142\ \text{rad/s}$ (500 Hz crossover) and a worst-case latency variation of $\tau = 20\ \mu s$, the variable part of the phase lag is $3142 \times 20 \times 10^{-6} \approx 0.063\ \text{rad} \approx 3.6^\circ$. A constant delay can be designed into the compensator, while a **variable** delay of this size consumes phase margin unpredictably.

#### Sampling Instants and Measurement Error

If a sampled signal has maximum slope $|dx/dt|_{max}$ and the sampling instant has timing error $\Delta t$, the amplitude error is bounded by:

$$|\epsilon| \le \left|\frac{dx}{dt}\right|_{max} \Delta t$$

For a sinusoid $x(t) = A\sin(2\pi f t)$, the maximum slope is $2\pi f A$, so the error is $\epsilon_{max} = 2\pi f A \Delta t$. To keep this error below one least-significant bit of an $N$-bit converter spanning full-scale amplitude $A$ (peak-to-peak $2A$), the allowable timing error is approximately:

$$\Delta t < \frac{1}{2^{N} \pi f}$$

[Inference: this follows by setting $2\pi f A\,\Delta t \le 2A / 2^N$. It is a first-order bound that ignores aperture and clock-source noise.]

**Example**

For a 12-bit converter sampling a 5 kHz sinusoid:

$$\Delta t < \frac{1}{4096 \cdot \pi \cdot 5000} \approx \frac{1}{6.434 \times 10^{7}} \approx 15.5\ \text{ns}$$

**Output**

```text
Allowed sampling-instant error: about 15.5 ns for 12-bit accuracy at 5 kHz
```

A software-triggered ADC read with a few microseconds of interrupt jitter cannot meet this. The standard remedy is to **start conversions with a hardware timer trigger** (timer output to ADC trigger input) so the sampling instant is set by hardware and independent of interrupt latency. The interrupt (or DMA) then only collects the already-captured result.

#### Output Timing

Jitter also appears on outputs. A PWM edge or an actuator command generated in an ISR inherits the ISR's start-time jitter. Hardware compare-match outputs and timer-driven PWM peripherals remove that dependency, since the output edge occurs at a hardware-determined instant.

### Reducing Latency and Jitter

#### Hardware-Level Techniques

| Technique | Effect |
| --- | --- |
| Hardware timer triggers peripherals (ADC, DAC, PWM) | Removes software from the sampling and output instant |
| DMA moves data without CPU interrupts per sample | Reduces interrupt rate and load; interrupt per block instead of per sample |
| Input capture / output compare timers | Timestamps events in hardware to nanosecond-scale resolution, independent of ISR latency |
| Tightly coupled memory for vectors and ISR code | Removes flash wait-state and cache variability |
| Vector table relocated to RAM or TCM | Predictable fetch time |
| Interrupt-controller priority design | Critical interrupts preempt the rest |
| Dedicated core for critical interrupt handling (multicore SoC) | Eliminates scheduling interference from other workloads |
| Programmable real-time units (PRU, PIO, co-processors) | Cycle-exact I/O independent of the main CPU |

**Key Points**

- **Timestamping in hardware** converts a latency problem into a data-processing problem. If a timer captures the event time in a register at the instant of the edge, the software latency affects only when the timestamp is read, not its accuracy.
- Moving per-sample work to DMA and processing blocks lowers interrupt rate, which lowers $U_{irq}$ and the chance of overlapping bursts, at the cost of increased end-to-end latency due to block accumulation.

#### Software-Level Techniques

| Technique | Effect |
| --- | --- |
| Keep ISRs short, defer work to tasks | Reduces $C_{isr}$ and $L_{pre}$ for other interrupts |
| Avoid long critical sections; bound their length | Reduces $L_{mask}$ |
| Use priority-based masking (`BASEPRI`) instead of global disable | Keeps critical interrupts enabled |
| Avoid dynamic allocation, printf, and blocking calls in ISRs | Removes unbounded or long operations |
| Avoid floating-point in ISRs on cores without hardware FPU, or manage FPU context deliberately | Prevents long library routines and extended stacking cost |
| Mark critical ISRs to run from RAM or TCM | Removes fetch-time variation |
| Avoid divisions and long multi-cycle instructions in critical paths where the core can't interrupt them | Reduces $L_{sync}$ |
| Use lock-free data structures between ISR and task | Avoids masking for data exchange |
| Prevent the compiler from inserting library calls with unbounded timing (for example software division or `memcpy` of large blocks) in ISRs | Preserves bounded $C_{isr}$ |

Placing a function in RAM with a GNU toolchain (the section name and linker script must be arranged for the device):

```c
/* Place the ISR in a RAM-resident section (section name must exist in the linker script) */
__attribute__((section(".ramfunc"), noinline))
void TIM1_UP_IRQHandler(void)
{
    TIM1->SR = 0;                       /* clear the update flag first */
    /* minimal time-critical work here */
}
```

#### Lock-Free ISR-to-Task Data Exchange

A single-producer, single-consumer ring buffer, with the ISR as the producer and a task as the consumer, avoids masking interrupts. It relies on aligned word writes being atomic and on correct memory ordering:

```c
#include <stdatomic.h>
#include <stdint.h>

#define RB_SIZE 64u   /* power of two */

typedef struct {
    _Atomic uint32_t head;   /* written only by the ISR */
    _Atomic uint32_t tail;   /* written only by the task */
    uint16_t         data[RB_SIZE];
} ring_t;

static ring_t rb;

/* Producer: called from the ISR */
static inline int rb_push_isr(uint16_t v)
{
    uint32_t h = atomic_load_explicit(&rb.head, memory_order_relaxed);
    uint32_t t = atomic_load_explicit(&rb.tail, memory_order_acquire);
    if ((h - t) >= RB_SIZE) return -1;                      /* full: count the drop */
    rb.data[h & (RB_SIZE - 1u)] = v;
    atomic_store_explicit(&rb.head, h + 1u, memory_order_release);
    return 0;
}

/* Consumer: called from the task */
static inline int rb_pop(uint16_t *v)
{
    uint32_t t = atomic_load_explicit(&rb.tail, memory_order_relaxed);
    uint32_t h = atomic_load_explicit(&rb.head, memory_order_acquire);
    if (t == h) return -1;                                  /* empty */
    *v = rb.data[t & (RB_SIZE - 1u)];
    atomic_store_explicit(&rb.tail, t + 1u, memory_order_release);
    return 0;
}
```

This structure is correct only with exactly one producer context and one consumer context. A second producer (for example two ISRs at different priorities writing the same buffer) breaks it. Behavior on multicore systems also depends on the cache-coherency and memory-attribute configuration.

#### Deferred Handling Pattern

```c
/* Cortex-M with FreeRTOS: minimal ISR, work in a task */
static TaskHandle_t xAcqTask;

void ADC_DMA_IRQHandler(void)             /* priority at or below the kernel threshold */
{
    BaseType_t xWoken = pdFALSE;
    dma_clear_flags();                    /* platform-specific */
    vTaskNotifyGiveFromISR(xAcqTask, &xWoken);
    portYIELD_FROM_ISR(xWoken);           /* switch on ISR exit if a higher-priority task woke */
}

static void vAcqTask(void *pv)
{
    (void)pv;
    for (;;) {
        uint32_t n = ulTaskNotifyTake(pdTRUE, pdMS_TO_TICKS(20));
        if (n == 0) { handle_missing_interrupt(); continue; }
        process_block();
    }
}
```

Omitting `portYIELD_FROM_ISR` delays the task start until the next tick, which converts a microsecond-scale dispatch into a millisecond-scale one. Details of the macro vary by port.

### Linux and General-Purpose Systems

On Linux, interrupt handling is split into a **hard IRQ** (top half, which runs with the interrupt line masked and should be short) and deferred work (softirq, tasklet, workqueue, or **threaded IRQ**). With the **PREEMPT_RT** configuration (in mainline from kernel 6.12), most interrupt handlers run as schedulable kernel threads, so their priority can be assigned and they can be preempted.

| Aspect | Standard Linux | PREEMPT_RT |
| --- | --- | --- |
| IRQ handler context | Hard IRQ for the primary handler | Threaded by default (schedulable) |
| Spinlocks | Disable preemption | Mostly converted to priority-inheriting sleeping locks |
| Typical latency tuning | Limited guarantees | Bounded latency achievable with careful configuration |

Common configuration measures for low and stable latency (applicability depends on hardware and distribution):

- Use `SCHED_FIFO` priorities for the IRQ threads and the real-time application threads and set explicit ordering.
- Isolate cores (`isolcpus`, `nohz_full`, `rcu_nocbs` kernel parameters) and pin real-time threads and relevant IRQs to them through CPU affinity (`/proc/irq/<n>/smp_affinity`).
- Lock memory (`mlockall`) and pre-fault stacks so page faults cannot occur.
- Disable or constrain features that cause latency spikes: deep C-states, frequency scaling, and system management interrupts where the platform allows it.
- Avoid long non-preemptible sections in out-of-tree drivers.

Latency measurement uses `cyclictest` from the rt-tests suite:

```bash
sudo cyclictest --mlockall --smp --priority=95 --interval=200 --distance=0 --duration=1h --histogram=400
```

The tool reports minimum, average, and maximum scheduling latency of timer-driven threads, and the histogram exposes the tail. A related tool, `rtla timerlat` (in the kernel's RTLA suite on supported kernels), separates IRQ latency from thread latency. [Unverified: tool options and availability vary by distribution and kernel version.]

Reported maximum latencies on a given platform depend strongly on hardware, firmware (SMIs), drivers, and load, so published numbers are indicative only. A test duration long enough to exercise rare events is needed, and results should be gathered with the system under realistic worst-case stress such as heavy I/O, network, and memory traffic.

### Virtualized and Multicore Considerations

| Platform Feature | Latency and Jitter Implication |
| --- | --- |
| Hypervisor interrupt routing | Interrupt delivered to the hypervisor first, then injected into the guest. This adds $L_{hyp}$ and $L_{inject}$ unless the device interrupt is assigned directly to the guest |
| vCPU scheduling | A guest vCPU sharing a core may wait for other VMs. Pin vCPUs to dedicated cores for real-time guests |
| Shared last-level cache and memory controller | Cross-core interference changes ISR and task execution time even with perfect software isolation |
| Inter-processor interrupts (IPIs) | Add a cross-core signaling latency and may interfere with the target core's work |
| Cache coherency traffic | Shared data between ISR and tasks on different cores adds variable access time |
| Interrupt affinity | Directing critical interrupts to a dedicated core removes contention with other work |

Interference from shared resources is often the dominant source of unexplained jitter on multicore application processors. Mitigation includes cache partitioning and memory-bandwidth regulation where the hardware supports them (for example Arm MPAM or Intel RDT), plus stress testing with the other cores generating worst-case memory traffic.

### Measurement Methodology

Measuring latency and jitter correctly is as important as reducing them. The measurement method must not distort the quantity measured.

#### Methods

| Method | What It Measures | Accuracy | Limitations |
| --- | --- | --- | --- |
| External GPIO plus oscilloscope or logic analyzer | True event-to-response delay, including hardware | Highest (nanosecond scale) | Needs external signal generator and probing; sets up on the bench |
| Hardware timer capture (input capture timestamp versus counter read in ISR) | Latency from the event edge to the ISR's timer read | High (cycle resolution) | Includes only the ISR path, not the task stage |
| CPU cycle counter (for example Cortex-M DWT `CYCCNT`) | Execution times and elapsed cycles | High | Not present on all cores (for example not on Cortex-M0); counter wrap at 32 bits; instrumentation overhead |
| RTOS trace tools (Tracealyzer, SystemView) | Task and ISR timelines, scheduling latency | Medium (tick or timer resolution) | Instrumentation overhead and buffer limits |
| Software timestamps in tasks | Task-level jitter | Low to medium | Includes OS effects and the measurement code itself |
| `cyclictest`, `rtla timerlat` (Linux) | Scheduling latency of timer wake-ups | Good for OS-level comparison | Measures timer wake-up latency, which may differ from a device interrupt path |

**Best practice for the most accurate interrupt latency measurement**: have an external function generator drive an input pin that raises the interrupt, have the ISR toggle an output pin as its first action, and capture both signals on a scope or logic analyzer. The measured delay between the two edges is the true interrupt latency, including hardware synchronization.

#### Cortex-M DWT Cycle Counter Example

```c
#include <stdint.h>
#include "core_cm4.h"   /* via device header in practice */

static inline void cycle_counter_init(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;   /* enable trace block */
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;              /* enable cycle counter */
}

static volatile uint32_t t_event;      /* latched by a timer capture or a GPIO-triggered write */
static volatile uint32_t lat_max, lat_min = 0xFFFFFFFFu;
static volatile uint64_t lat_sum;
static volatile uint32_t lat_count;

void EXTI0_IRQHandler(void)
{
    uint32_t now = DWT->CYCCNT;               /* first action in the ISR */
    uint32_t dt  = now - t_event;             /* unsigned subtraction handles a single counter wrap */

    if (dt > lat_max) lat_max = dt;
    if (dt < lat_min) lat_min = dt;
    lat_sum += dt;
    lat_count++;

    EXTI->PR = (1u << 0);                      /* clear pending flag */
}
```

This sketch needs a source of `t_event` that is coincident with the physical edge. A common approach is to trigger the interrupt from a software-controlled pin write, record `DWT->CYCCNT` immediately before the write, and use the difference. That measurement excludes external-signal path delay and so understates true latency, which is why the external-instrument method remains the reference. DWT availability and register names vary by core and device. Debug-trace features may be disabled or unavailable in production builds.

#### Statistical Practice

- Record **maximum**, **minimum**, **mean**, **standard deviation**, and a **histogram** or percentiles (99th, 99.9th, 99.99th). Averages hide rare long delays.
- A **high-water mark** of observed latency is a lower bound on the true worst case, not an upper bound. Rare coincidences may not occur during the test.
- Run long tests under **worst-case load**: maximum interrupt rates, bus and DMA traffic, cache pressure, and all communication interfaces active.
- Apply **extreme-value statistics** cautiously to extrapolate from tail measurements. [Unverified: statistical extrapolation of worst-case latency requires assumptions about independence and stationarity that often do not hold in real systems, so use it as supporting evidence only and not as proof.]
- Repeat on **production hardware and firmware** with the final clock and power configuration, since results from a different board or configuration may not transfer.

The probability of observing at least one worst-case coincidence in $N$ independent trials, if each trial has probability $p$ of the coincidence, is:

$$P_{observe} = 1 - (1 - p)^{N}$$

For $p = 10^{-9}$ per event and a 20 kHz interrupt, one hour yields $N = 7.2 \times 10^{7}$ events and $P_{observe} \approx 1 - e^{-0.072} \approx 0.069$, about 7 percent. Hours of testing may therefore miss a rare path entirely, which is why static analysis and design-time bounds complement measurement for hard real-time requirements.

### Worked Example: Latency Budget for a Motor-Control Interrupt

This example constructs a worst-case latency budget for a 20 kHz current-control interrupt on a Cortex-M4-class microcontroller running at 120 MHz under an RTOS, and shows how the budget guides design decisions. Numeric values are illustrative and must be replaced by measured or analyzed values for a real design.

**Requirements**

- Current-control ISR triggered by an ADC end-of-conversion event at 20 kHz (period 50 µs).
- The ISR must start within 5 µs of the event, and its output update (PWM duty register write) must complete within 20 µs of the event.
- The PWM update takes effect at the next hardware PWM reload, so the deadline is the time before that reload.

**Design Choices**

- The ADC sampling instant is **hardware-triggered by the PWM timer**, so sampling jitter is independent of software.
- The interrupt priority is **above `configMAX_SYSCALL_INTERRUPT_PRIORITY`**, so RTOS critical sections never mask it, and it makes no kernel calls.
- The vector table and ISR code reside in **TCM or zero-wait-state RAM**.
- Data exchange with tasks uses a **lock-free ring buffer** and `volatile` or atomic variables.

**Budget (illustrative, worst case)**

| Contribution | Symbol | Value |
| --- | --- | --- |
| Hardware and interrupt-controller synchronization | $L_{hw}$ | 0.10 µs |
| Longest multi-cycle instruction in flight (up to 14 cycles at 120 MHz) | $L_{sync}$ | 0.12 µs |
| Longest interrupt-masked section affecting this priority (none from the kernel; one `PRIMASK` section in a driver) | $L_{mask}$ | 1.50 µs |
| Higher-priority ISR (safety input, 1.2 µs ISR) | $L_{pre}$ | 1.20 µs |
| Hardware entry (12 cycles at 120 MHz) | $L_{entry}$ | 0.10 µs |
| **Total worst-case interrupt latency** | $L^{max}$ | **3.02 µs** |

Total:

$$L^{max} = 0.10 + 0.12 + 1.50 + 1.20 + 0.10 = 3.02\ \mu s$$

Add the ISR execution to the output update:

$$R_{event} = L^{max} + C_{isr} = 3.02\ \mu s + 8.0\ \mu s = 11.02\ \mu s$$

**Output**

```text
Latency requirement : 5 us   -> 3.02 us   met (margin 1.98 us)
Response requirement: 20 us  -> 11.02 us  met (margin 8.98 us)
Dominant term       : driver PRIMASK section (1.50 us)
```

**Design Notes**

- The dominant contributor is the **driver's global interrupt-disable section**. Replacing the `PRIMASK` section with a `BASEPRI`-based section that does not mask the control interrupt removes $L_{mask}$ for this ISR entirely, bringing the budget to about 1.52 µs.
- The ISR WCET of 8 µs is the largest component of the response time. Reducing it (for example with fixed-point arithmetic, precomputed tables, and no function calls that have variable timing) improves the response budget more than any latency change.
- The 1.2 µs higher-priority safety ISR is accepted because it is rare and brief. If the safety function can instead be implemented by a hardware comparator that shuts down the PWM directly (the hardware **break input**), it disappears from the budget and is faster than any software path.
- **Jitter** for this ISR is the difference between best and worst case: the minimum is about $0.10 + 0.10 = 0.20\ \mu s$ (hardware plus entry), so peak-to-peak jitter is about $3.02 - 0.20 = 2.82\ \mu s$. At a 5 kHz current-loop crossover, $2.82\ \mu s$ corresponds to roughly $2\pi \times 5000 \times 2.82 \times 10^{-6} \approx 0.089\ \text{rad} \approx 5.1^{\circ}$ of variable phase lag, which the controller design must tolerate. The hardware-triggered ADC removes sampling-instant jitter from this figure, and the remaining variation affects the time at which the output update is written.
- Validate the budget by **measurement**: drive the ADC trigger externally, toggle a GPIO as the first ISR instruction and again at the PWM register write, and capture with a logic analyzer under maximum load for an extended period. Compare the measured maximum with the budget. A measured value above the budget means the model is missing a term.
- Production safety functions typically require independent hardware mechanisms and verification beyond an application-level timing budget. [Inference: requirements depend on the applicable standard and risk assessment.]

### Industry 4.0 Application Examples

| Application | Timing-Critical Interrupt | Typical Latency and Jitter Concern |
| --- | --- | --- |
| Servo and motor drives | Current-loop ADC and PWM interrupts (tens of kHz) | Phase lag in the current loop; sampling-instant accuracy |
| Encoder and position feedback | Quadrature or index interrupts and capture timers | Position timestamp accuracy; use hardware capture |
| Industrial Ethernet (EtherCAT, PROFINET IRT) | Frame arrival and synchronization interrupts | Cycle synchronization and distributed-clock jitter (sub-microsecond targets in demanding setups) |
| Time-Sensitive Networking | Time-aware transmission gates; PTP timestamps | Hardware timestamping is essential. Software latency is excluded from timestamp accuracy |
| Safety inputs (emergency stop, light curtain) | Edge-triggered safety interrupts | Bounded reaction time to reach a safe state |
| Condition monitoring with vibration sensors | Sample-ready (data-ready) interrupts at kHz rates | Uniform sampling for spectral analysis. Jitter in sample instants appears as noise in the spectrum |
| Machine vision triggers | Strobe and camera-trigger outputs | Trigger-to-exposure repeatability (use hardware outputs) |
| Wireless sensor nodes | Radio and timer interrupts with wake from deep sleep | Wake-up latency versus energy trade-off |

For vibration and other spectral analysis, timing jitter in sampling instants broadens spectral peaks and raises the noise floor. The effect on achievable signal-to-noise ratio for a full-scale sinusoid with root-mean-square timing jitter $\sigma_t$ is approximately:

$$\text{SNR}_{jitter} \approx -20 \log_{10}\left( 2\pi f \sigma_t \right)\ \text{dB}$$

For a 5 kHz signal and $\sigma_t = 1\ \mu s$ RMS, $2\pi f \sigma_t \approx 0.0314$, so $\text{SNR}_{jitter} \approx 30.1\ \text{dB}$, equivalent to roughly 5 effective bits. With $\sigma_t = 10\ \text{ns}$, the SNR rises to about $70\ \text{dB}$ (roughly 11.3 effective bits). This is why hardware-triggered sampling is standard for measurement-grade acquisition. [Inference: the formula assumes random Gaussian-distributed jitter and a full-scale sinusoid, so real systems also have quantization noise, aperture jitter, and clock-source noise.]

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Quoting average latency | Hidden worst-case failures | Specify and measure maximum and percentiles |
| Software-triggered sampling for precision measurements | Jitter in sampling instants limits accuracy | Use hardware timer triggers and DMA |
| Long ISRs | Raises latency of all lower-priority interrupts and delays tasks | Defer work to tasks; keep $C_{isr}$ small |
| Global interrupt disable in drivers or libraries | Large $L_{mask}$ for all interrupts | Use `BASEPRI`-style masking; audit third-party code |
| Calling kernel APIs from an ISR above the kernel threshold | Corruption or fault | Keep such ISRs kernel-free; use `FromISR` APIs only at permitted priorities |
| Missing `portYIELD_FROM_ISR` | Task start delayed until the next tick | Always propagate the woken flag |
| Flash wait states and cache misses on vectors or ISRs | Variable entry and execution time | Place critical code and vectors in TCM or RAM; lock caches |
| Relying on `printf` or logging in ISRs | Unbounded delay | Use deferred, buffered logging |
| Clearing the peripheral flag late or not at all | Spurious re-entry or interrupt storms | Clear the source early; verify with a write-then-read for posted bus writes where required by the device |
| Interrupt storms (unbounded arrival rate) | CPU starvation of tasks | Rate-limit, mask the source on overload, or use hardware debouncing and filtering |
| Ignoring wake-up latency from low-power modes | Missed first event after sleep | Include wake-up time in the budget; keep critical interrupts on awake domains |
| Using relative delays for periodic work | Accumulated drift and variable period | Use absolute-time delays and hardware timers |
| Measuring with heavy instrumentation | Changes the timing under study | Use GPIO toggling and hardware counters |
| Testing only under light load | Missing contention-driven tails | Stress test with maximum interrupt, bus, and memory load |
| Treating observed maximum as a guaranteed bound | False confidence | Combine measurement with analysis and design margin |
| Ignoring multicore and hypervisor interference | Unexplained latency spikes | Core pinning, dedicated interrupt affinity, cache and bandwidth partitioning |
| Counter wrap in timestamp arithmetic | Wrong latency values | Use unsigned subtraction with correct width, or 64-bit extension |

**Conclusion**

Interrupt latency and jitter determine how faithfully software can follow physical events and how precisely it can act on them. Latency is the sum of hardware, synchronization, masking, preemption, and entry delays, while the task-level response adds ISR execution and dispatch time. The worst case, not the average, governs hard real-time design, and jitter often matters more than the absolute delay because variable delay cannot be compensated. The most effective techniques remove software from timing-critical instants entirely, through hardware-triggered conversions, input-capture timestamps, compare-match outputs, and DMA, and bound the remaining software path with short ISRs, priority-based masking, and deterministic memory placement. A timing budget built from component terms identifies the dominant contributors, and external-instrument measurement under worst-case load validates it. Because measured maxima are only lower bounds on the true worst case, hard real-time and safety-related functions need analytical bounds and design margin in addition to testing.

**Related Topics**

- Nested Vectored Interrupt Controller configuration and priority grouping
- Deferred interrupt processing patterns in RTOS kernels
- Response-time analysis with release jitter and interrupt interference
- Hardware timers: input capture, output compare, and trigger routing
- DMA architectures and scatter-gather for deterministic data acquisition
- PREEMPT_RT tuning, threaded IRQs, and `rtla timerlat`
- CPU isolation and interrupt affinity on multicore systems
- Hypervisor interrupt virtualization and direct device assignment
- Clock synchronization: IEEE 1588 PTP and IEEE 802.1AS hardware timestamping
- Worst-case execution time analysis for interrupt handlers
- Cache locking, TCM, and memory-system determinism
- Low-power design and wake-up latency trade-offs
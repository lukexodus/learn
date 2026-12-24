## Hard, Firm, and Soft Real-Time Systems


A **real-time system** is one whose correctness depends on both the logical result of a computation and the time at which that result is delivered. A **Cyber-Physical System (CPS)** couples computation with physical processes through sensors and actuators, and **Industry 4.0** applies the same idea to connected, automated manufacturing. A **Real-Time Operating System (RTOS)** is a kernel designed to give bounded, analyzable timing behavior to the tasks it schedules. Hard, firm, and soft real-time describe how severe the consequence of a late result is, and that severity drives every downstream design decision: scheduling policy, hardware selection, verification effort, and fault handling.

### Fundamentals of Real-Time Behavior

**Key Points**

- Real-time means *predictable*, not necessarily *fast*. A system with a 10-second deadline that always meets it is real-time, while a system that is fast on average but occasionally stalls for 200 ms may not be.
- The classification (hard, firm, soft) is determined by the **consequence of a deadline miss**, not by how short the deadline is.
- Physical processes impose the deadlines. A plant, a motor, or a conveyor does not wait for software.
- Terminology varies across textbooks and standards. Some authors treat firm as a subclass of soft, and some safety standards use different vocabulary. The definitions below follow common usage.

#### Core Timing Terms

| Term | Symbol | Meaning |
| --- | --- | --- |
| Release time | $r_i$ | Instant at which job $i$ becomes ready to execute |
| Absolute deadline | $d_i$ | Instant by which job $i$ must complete |
| Relative deadline | $D_i$ | $D_i = d_i - r_i$ |
| Period | $T_i$ | Fixed interval between releases of a periodic task |
| Execution time | $C_i$ | CPU time needed for one job; the **Worst-Case Execution Time (WCET)** is its upper bound |
| Completion (finish) time | $f_i$ | Instant at which job $i$ finishes |
| Response time | $R_i$ | $R_i = f_i - r_i$ |
| Lateness | $L_i$ | $L_i = f_i - d_i$ (negative when early) |
| Tardiness |  | $\max(0, L_i)$ |
| Jitter | $J$ | Variation in timing, for example $J = R_{max} - R_{min}$ |
| Latency |  | Delay between a stimulus (interrupt, sensor edge) and the start of the response |

A job meets its deadline when $R_i \le D_i$, equivalently $L_i \le 0$.

#### Why Timing Matters to Physical Behavior

A pure delay $\tau$ in a feedback loop adds phase lag to the loop, which reduces stability margin. At the gain crossover frequency $\omega_c$:

$$\Delta\phi = \omega_c \tau \quad \text{(radians)}$$

For a loop with a 100 Hz crossover, $\omega_c = 2\pi \cdot 100 \approx 628\ \text{rad/s}$. A 1 ms delay adds $628 \times 0.001 \approx 0.628\ \text{rad} \approx 36^\circ$ of phase lag. Software scheduling delay and jitter therefore directly erode control performance and can destabilize a loop.

The end-to-end reaction time of a sense-compute-actuate chain can be modeled as:

$$L_{e2e} = L_{sample} + L_{irq} + R_{task} + L_{actuate}$$

where $L_{sample}$ is the sampling delay (up to one sampling period for a periodically sampled signal), $L_{irq}$ is interrupt latency, $R_{task}$ is the worst-case task response time, and $L_{actuate}$ is the delay before the actuator physically responds. [Inference: this decomposition is a modeling aid. Real systems may add queuing, bus arbitration, and network delays.]

### The Three Classes

#### Hard Real-Time

A **hard real-time** requirement is one where a single missed deadline may cause catastrophic consequences, such as injury, loss of life, major equipment damage, or loss of a safety function. A late result is not merely worthless, it is harmful. The design goal is to *guarantee* by analysis, before deployment, that deadlines are met in the worst case.

Typical characteristics:

- Worst-case analysis (WCET, schedulability tests) is mandatory.
- Static or tightly bounded resource allocation after initialization (no unbounded heap use, no unbounded blocking).
- A defined **safe state** the system enters if a timing violation is detected (for example de-energize outputs or apply a brake).
- Often subject to safety standards and independent verification.

#### Firm Real-Time

A **firm real-time** requirement is one where a late result has no value but causes no catastrophic harm. The result is simply discarded. Occasional misses degrade quality or throughput, but the system continues. Excessive miss rates may violate quality requirements.

Typical characteristics:

- Late results are dropped, not delivered.
- The design controls the *rate* of misses, for example a bound on the fraction of missed frames or samples.
- Stale data is often worse than skipped data, so queues are kept short and old entries are overwritten.

#### Soft Real-Time

A **soft real-time** requirement is one where a late result still has some value, which decays as lateness increases. Occasional or modest lateness degrades the quality of service but is acceptable.

Typical characteristics:

- Average-case and percentile behavior (for example the 99th percentile latency) are the relevant metrics.
- Graceful degradation is the strategy: slow down, lower fidelity, or queue.
- Analysis is typically statistical or measurement-based rather than worst-case.

#### Utility Functions

The value of completing a job at time $t$ with deadline $d$ and nominal value $v$ can be written as a utility function $u(t)$.

Hard, with a large penalty $M \gg v$:

$$u_{hard}(t) = \begin{cases} v & t \le d \\ -M & t > d \end{cases}$$

Firm:

$$u_{firm}(t) = \begin{cases} v & t \le d \\ 0 & t > d \end{cases}$$

Soft, with a decay rate $\lambda > 0$ (exponential decay shown; linear or stepwise decay are also used):

$$u_{soft}(t) = \begin{cases} v & t \le d \\ v\, e^{-\lambda (t - d)} & t > d \end{cases}$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" role="img" aria-label="Utility versus completion time for hard, firm, and soft real-time requirements">
<title>Utility vs. Completion Time (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#12263a">Utility vs. Completion Time (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="340" stroke="#333333" stroke-width="2" />
<line x1="80" y1="200" x2="690" y2="200" stroke="#333333" stroke-width="2" />
<text x="40" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a" transform="rotate(-90 40 200)">Utility</text>
<text x="640" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Completion time</text>
<text x="70" y="104" text-anchor="end" font-family="sans-serif" font-size="12" fill="#12263a">v</text>
<text x="70" y="204" text-anchor="end" font-family="sans-serif" font-size="12" fill="#12263a">0</text>
<text x="70" y="314" text-anchor="end" font-family="sans-serif" font-size="12" fill="#12263a">-M</text>
<line x1="300" y1="55" x2="300" y2="340" stroke="#777777" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="300" y="50" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#12263a">Deadline d</text>
<polyline points="80,94 300,94 300,310 680,310" fill="none" stroke="#b3261e" stroke-width="3" />
<polyline points="80,100 306,100 306,200 680,200" fill="none" stroke="#2b5d8a" stroke-width="3" />
<path d="M 80 106 L 312 106 C 380 110 450 170 680 197" fill="none" stroke="#3f7a2e" stroke-width="3" />
<text x="320" y="302" font-family="sans-serif" font-size="12" fill="#b3261e">Hard: negative utility (failure)</text>
<text x="440" y="190" font-family="sans-serif" font-size="12" fill="#2b5d8a">Firm: zero utility (result discarded)</text>
<text x="400" y="128" font-family="sans-serif" font-size="12" fill="#3f7a2e">Soft: utility decays with lateness</text>
<line x1="100" y1="350" x2="130" y2="350" stroke="#b3261e" stroke-width="3" />
<text x="136" y="354" font-family="sans-serif" font-size="12" fill="#12263a">Hard</text>
<line x1="200" y1="350" x2="230" y2="350" stroke="#2b5d8a" stroke-width="3" />
<text x="236" y="354" font-family="sans-serif" font-size="12" fill="#12263a">Firm</text>
<line x1="300" y1="350" x2="330" y2="350" stroke="#3f7a2e" stroke-width="3" />
<text x="336" y="354" font-family="sans-serif" font-size="12" fill="#12263a">Soft</text>
</svg>

#### Comparison

| Aspect | Hard | Firm | Soft |
| --- | --- | --- | --- |
| Consequence of a miss | Catastrophic or unsafe | Result discarded; quality drops | Reduced value; quality drops |
| Value of a late result | Negative | Zero | Positive but decaying |
| Design target | Zero misses, proven | Bounded miss rate | Good average and percentile behavior |
| Analysis method | Worst-case: WCET, schedulability proofs | Worst-case or statistical, depending on the bound | Statistical or measurement-based |
| Typical response to overload | Enter safe state; never shed critical work silently | Drop stale jobs or frames | Degrade quality, queue, or slow down |
| Resource allocation | Static or bounded, no dynamic surprises | Mostly bounded; queues of limited depth | Dynamic allocation more tolerable |
| Verification burden | Highest | Moderate | Lowest |
| Example metric | Max response time $\le D$ | Deadline Miss Ratio (DMR) $\le$ target | 95th or 99th percentile latency |

```mermaid
flowchart TD
    A["Timing requirement identified"] --> B{"Can a missed deadline cause injury, major damage, or loss of a safety function?"}
    B -- Yes --> H["Hard real-time"]
    B -- No --> C{"Is a late result worthless but harmless?"}
    C -- Yes --> F["Firm real-time"]
    C -- No --> S["Soft real-time"]
    H --> H2["Design: worst-case analysis, bounded resources, fail-safe state"]
    F --> F2["Design: discard stale results, bound the miss rate"]
    S --> S2["Design: optimize average behavior, degrade gracefully"]
```

### Classification Is Per Requirement, Not Per System

A single product usually contains all three classes. A packaging machine, for instance, may contain a hard real-time motion loop, a firm real-time vision inspection, and a soft real-time dashboard. Classification applies to **individual tasks or timing requirements**, not to the whole device.

| Requirement | Typical Class | Reasoning |
| --- | --- | --- |
| Servo current/position loop | Hard | A late update can destabilize the axis and damage the machine |
| Safety interlock reaction (light curtain, emergency stop) | Hard | A late reaction can injure a person |
| Fieldbus cyclic I/O exchange in motion control | Hard (system-dependent) | Loss of synchronization can fault the drive |
| Machine-vision frame processing on a conveyor | Firm | A result for a part that already left the reject station is useless |
| Sensor sample for a streaming condition-monitoring pipeline | Firm | A stale sample adds little value; the next sample replaces it |
| Audio/video streaming for remote assistance | Firm or soft | Late frames are skipped or degrade experience |
| HMI display refresh | Soft | A slightly late refresh is tolerated |
| Telemetry upload to a cloud platform | Soft | Delayed delivery is acceptable within limits |
| Log file writing | Soft | Lateness has no direct physical effect |

**Key Points**

- The same function can change class with context. A temperature reading that only feeds a trend chart is soft, but the same reading feeding an over-temperature trip is hard.
- Keep different classes **temporally isolated** (see Mixed-Criticality below) so a soft task can never cause a hard task to miss.
- Misclassifying downward (treating a hard requirement as soft) is the dangerous error. Misclassifying upward costs money and engineering effort but is safe.

### Task Models

RTOS timing analysis relies on a task model describing how work arrives.

| Model | Arrival Pattern | Typical Use |
| --- | --- | --- |
| Periodic | Released at fixed intervals $T_i$ | Control loops, sensor sampling |
| Sporadic | Released irregularly, with a guaranteed minimum inter-arrival time | Event-driven reactions with bounded rate (button, alarm) |
| Aperiodic | Released irregularly with no guaranteed bound | Operator commands, diagnostic requests |

Hard deadlines can be guaranteed for periodic and sporadic tasks. Aperiodic arrivals with no bounded rate cannot receive hard guarantees. They are served through isolation mechanisms such as server tasks, discussed below.

### Schedulability Analysis

Schedulability analysis determines, before running the system, whether every job of every task meets its deadline. It is central to hard real-time design.

#### Processor Utilization

For $n$ periodic tasks:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

$U \le 1$ is a necessary condition on a single processor, but not sufficient for fixed-priority scheduling.

#### Rate-Monotonic Scheduling (RMS)

**Rate-Monotonic (RM)** assigns fixed priorities by period, with the shortest period getting the highest priority. For independent, preemptible, periodic tasks with deadlines equal to periods, a sufficient (not necessary) utilization test is:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$. For $n = 3$ it is approximately $0.780$. A task set that exceeds the bound may still be schedulable, and an exact test is needed. Task sets with harmonic periods (each period an integer multiple of the shorter ones) can be schedulable up to $U = 1$ under RM.

#### Earliest Deadline First (EDF)

**EDF** is a dynamic-priority policy that always runs the ready job with the nearest absolute deadline. For independent, preemptible periodic tasks with deadlines equal to periods on one processor, the exact condition is:

$$U \le 1$$

EDF achieves higher utilization than RM, but behavior under overload is less predictable (a single overrun can cascade into misses across multiple tasks). Fixed-priority scheduling is more common in industrial RTOS practice, partly because it degrades more predictably under overload and is simpler to implement. [Inference: this reflects common industry practice rather than a universal rule.]

#### Exact Analysis: Response-Time Analysis (RTA)

For fixed-priority preemptive scheduling with deadlines $D_i \le T_i$ and no release jitter, the worst-case response time satisfies:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of tasks with higher priority than task $i$, and $B_i$ is the worst-case **blocking** time caused by lower-priority tasks (for example holding a shared resource). The equation is solved by fixed-point iteration starting from $R_i^{(0)} = C_i + B_i$:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

The iteration stops when $R_i^{(k+1)} = R_i^{(k)}$ (the task is schedulable if that value is $\le D_i$) or when the value exceeds $D_i$ (not schedulable).

**Example**

Three periodic tasks, times in milliseconds, deadlines equal to periods, no blocking ($B_i = 0$), and RM priorities (shortest period highest):

| Task | $C_i$ | $T_i = D_i$ | Priority |
| --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | High |
| $\tau_2$ | 2 | 6 | Medium |
| $\tau_3$ | 3 | 12 | Low |

Utilization:

$$U = \frac{1}{4} + \frac{2}{6} + \frac{3}{12} \approx 0.25 + 0.333 + 0.25 = 0.833$$

This exceeds the RM bound of about $0.780$ for $n = 3$, so the utilization test is **inconclusive**. Apply RTA:

- $R_1 = 1$.
- $R_2$: $R^{(0)} = 2$; $R^{(1)} = 2 + \lceil 2/4 \rceil \cdot 1 = 3$; $R^{(2)} = 2 + \lceil 3/4 \rceil \cdot 1 = 3$. So $R_2 = 3 \le 6$.
- $R_3$: $R^{(0)} = 3$; $R^{(1)} = 3 + 1\cdot 1 + 1 \cdot 2 = 6$; $R^{(2)} = 3 + 2\cdot 1 + 1 \cdot 2 = 7$; $R^{(3)} = 3 + 2 \cdot 1 + 2 \cdot 2 = 9$; $R^{(4)} = 3 + 3 \cdot 1 + 2 \cdot 2 = 10$; $R^{(5)} = 3 + 3 \cdot 1 + 2 \cdot 2 = 10$. So $R_3 = 10 \le 12$.

**Output**

```text
tau1: R = 1  ms <= D = 4  ms   schedulable
tau2: R = 3  ms <= D = 6  ms   schedulable
tau3: R = 10 ms <= D = 12 ms   schedulable
```

The set is schedulable under RM even though the sufficient utilization bound was exceeded. Under EDF it is also schedulable, since $U = 0.833 \le 1$.

#### Blocking and Priority Inversion

**Priority inversion** occurs when a high-priority task waits for a resource held by a low-priority task, and a medium-priority task preempts the low-priority holder. The high-priority task is then effectively delayed by a task of lower priority for an unbounded time.

```mermaid
sequenceDiagram
    participant L as Low task
    participant M as Medium task
    participant H as High task
    L->>L: Lock mutex
    H->>H: Released, preempts Low
    H->>L: Request mutex, blocks
    M->>M: Released, preempts Low
    Note over H,M: High task waits on Low while Medium runs
    M->>M: Completes
    L->>L: Resumes, unlocks mutex
    H->>H: Acquires mutex, runs
```

Two standard protocols bound the blocking:

- **Priority Inheritance Protocol (PIP)**: the lock holder temporarily inherits the priority of the highest-priority task waiting on the lock. Blocking is bounded, but chains of blocking and deadlock are still possible.
- **Priority Ceiling Protocol (PCP)** and its variant the **Immediate Ceiling (Priority Protect) protocol**: each resource has a ceiling equal to the highest priority of any task that uses it, and a task that locks the resource runs at that ceiling. Blocking is limited to at most one critical section per job, and deadlock is prevented for the covered resources.

A documented real-world case is the 1997 Mars Pathfinder mission, where priority inversion on a shared resource caused repeated system resets. It was reportedly resolved by enabling priority inheritance on the offending mutex. In FreeRTOS, a mutex created with `xSemaphoreCreateMutex()` implements priority inheritance, while binary semaphores do not. Behavior may vary across RTOS products and versions, so confirm in the target kernel's documentation.

#### Serving Aperiodic Work

A **server task** reserves a bounded fraction of CPU time (a budget replenished periodically) to handle aperiodic requests. Common variants are the polling server, deferrable server, sporadic server, and the Constant Bandwidth Server (CBS) used with EDF. A server makes the aperiodic load appear to the analysis as one additional periodic task with a known budget, so a flood of aperiodic requests cannot starve hard tasks.

### Handling Deadline Misses by Class

| Class | Detection | Typical Reaction |
| --- | --- | --- |
| Hard | Hardware watchdog, execution-budget monitor, output plausibility checks | Enter safe state; log; possibly redundant channel takes over |
| Firm | Timestamp comparison at job start or completion | Drop the stale job; increment a miss counter; process the newest data |
| Soft | Latency histograms, percentile monitors | Reduce quality, shed optional work, or queue |

#### Miss-Ratio and Tardiness Metrics

For firm and soft requirements, quantify behavior with:

$$\text{DMR} = \frac{N_{miss}}{N_{total}}, \qquad \bar{T} = \frac{1}{N} \sum_{i=1}^{N} \max(0, L_i)$$

where DMR is the Deadline Miss Ratio and $\bar{T}$ is mean tardiness.

#### Weakly-Hard (m,k)-Firm Constraints

An **(m,k)-firm** constraint requires that in any window of $k$ consecutive jobs, at least $m$ meet their deadlines. This captures applications that tolerate isolated misses but not bursts. For example, a control loop might tolerate losing one sample out of every ten but never two consecutively. The constraint sits between the hard and soft models and is analyzed with specialized techniques. [Unverified: the practical tolerance of a given plant to missed samples must be validated by control analysis and testing of that specific plant.]

#### Overload Strategies

- **Skip or drop**: discard the oldest or lowest-value jobs (firm).
- **Imprecise computation**: split a job into a mandatory part and an optional refinement part, and skip the optional part under load.
- **Period or rate adaptation**: lower the sampling or processing rate for non-critical tasks.
- **Admission control**: reject new work when the schedulability margin is exhausted.
- **Mode change**: switch the whole task set to a reduced-functionality mode with a smaller load.

### Sources of Non-Determinism and WCET

Guaranteeing a hard deadline requires an upper bound on $C_i$. That bound is difficult to obtain on complex hardware.

| Source | Effect on Timing | Common Mitigation |
| --- | --- | --- |
| Caches | Execution time depends on hit/miss history | Cache locking, partitioning, or disabling; scratchpad memory |
| Branch prediction, pipelines, out-of-order execution | Data- and history-dependent timing | Simpler cores for hard tasks; conservative analysis |
| DMA and shared bus contention | Memory access delays vary with other masters | Bus arbitration policies, bandwidth budgeting |
| Dynamic memory allocation | Variable allocation time, fragmentation | Pre-allocated pools after initialization |
| Interrupts | Preempt tasks at arbitrary times | Keep ISRs short; account for interrupt interference in analysis |
| Flash wait states and instruction prefetch | Variable fetch time | Run critical code from tightly coupled memory (TCM) or RAM |
| Power management (frequency scaling, sleep states) | Variable clock and wake-up latency | Fix clocks for critical paths; budget wake-up latency |
| Garbage-collected runtimes | Pauses at unpredictable points | Avoid for hard tasks, or use bounded-pause collectors |
| Multi-core interference | Shared caches and memory controllers couple the cores | Core partitioning, interference-aware analysis |

#### WCET Determination Approaches

- **Static analysis**: models the program's control flow and the hardware to derive a safe upper bound. It is conservative and requires an accurate hardware model.
- **Measurement-based analysis**: runs the code with stress inputs and records the maximum observed time. It is practical but cannot prove that the true worst case was exercised. A safety margin is typically added. [Unverified: appropriate margin sizes depend on the application, the standard, and the hardware.]
- **Hybrid approaches**: combine measured execution times of code blocks with structural analysis.

The high-water mark of observed execution time is a *lower bound* on the true WCET, not an upper bound. Treating it as a guarantee is a common error.

### RTOS Mechanisms Supporting Timing Guarantees

| Mechanism | Purpose |
| --- | --- |
| Preemptive, priority-based kernel | Higher-priority work runs immediately when ready |
| Bounded interrupt latency and short critical sections | Limits the delay before a response begins |
| Tick or tickless timer | Time base for periodic release and timeouts (tick granularity limits timing resolution) |
| Absolute-time delay primitives (for example `vTaskDelayUntil`) | Periodic release without cumulative drift |
| Priority-inheritance or ceiling mutexes | Bounds blocking from shared resources |
| Fixed-size memory pools | Deterministic allocation time with no fragmentation |
| Deferred interrupt processing (ISR signals a task) | Keeps ISRs short and moves work under scheduler control |
| Watchdog support | Detects missed deadlines and hung tasks |
| Time or space partitioning (hypervisors, ARINC 653-style partitions) | Isolates tasks of different criticality |

**Key Points**

- Prefer **hardware timers and peripheral triggers** (for example a timer-triggered ADC with DMA) to drive hard sampling instants. Software loops driven by a coarse OS tick can have jitter on the order of one tick.
- Avoid unbounded loops, unbounded waits, and blocking calls without timeouts in any task that carries a deadline.
- After system initialization, avoid dynamic allocation in time-critical paths.

### Worked Example: Mixed-Criticality Controller

This example runs a hard control loop, a firm vision-result consumer, and a soft logger on one FreeRTOS-based microcontroller. It illustrates class-specific handling: a safe state on a hard overrun, discard of stale firm data, and non-blocking soft logging. Hardware-access functions are placeholders to be implemented per board. API names follow FreeRTOS, and details vary by kernel version and port.

**Example**

```c
#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include <stdint.h>

#define CONTROL_PERIOD_MS      5u
#define CONTROL_BUDGET_CYCLES  120000u   /* execution budget in CPU cycles (derived from WCET analysis) */
#define FRAME_MAX_AGE_TICKS    pdMS_TO_TICKS(40)

#define PRIO_LOGGER   (tskIDLE_PRIORITY + 1)
#define PRIO_VISION   (tskIDLE_PRIORITY + 2)
#define PRIO_CONTROL  (tskIDLE_PRIORITY + 4)

typedef struct {
    TickType_t timestamp;     /* capture time in ticks */
    int32_t    reject_flag;   /* inspection result */
} frame_result_t;

typedef struct {
    TickType_t tick;
    uint32_t   value;
} log_entry_t;

static QueueHandle_t xFrameQ;   /* length 1: always holds the newest result */
static QueueHandle_t xLogQ;     /* bounded queue for soft logging */

/* Platform-specific placeholders */
extern uint32_t cycle_count(void);          /* for example the Cortex-M DWT cycle counter */
extern void     read_encoder(void);
extern void     compute_control(void);
extern void     write_actuator(void);
extern void     enter_safe_state(void);     /* de-energize outputs, apply brake, and so on */
extern void     actuate_reject(int32_t flag);
extern void     persist_log(const log_entry_t *e);

static volatile uint32_t ulDroppedFrames = 0;
static volatile uint32_t ulDroppedLogs   = 0;

/* HARD: periodic control loop, highest priority */
static void vControlTask(void *pv)
{
    (void)pv;
    TickType_t xLastWake = xTaskGetTickCount();
    const TickType_t xPeriod = pdMS_TO_TICKS(CONTROL_PERIOD_MS);

    for (;;) {
        vTaskDelayUntil(&xLastWake, xPeriod);   /* absolute-time release: no cumulative drift */

        uint32_t t0 = cycle_count();
        read_encoder();
        compute_control();
        write_actuator();
        uint32_t used = cycle_count() - t0;     /* unsigned subtraction handles counter wrap */

        if (used > CONTROL_BUDGET_CYCLES) {
            enter_safe_state();                 /* budget violated: fail safe */
        }
    }
}

/* FIRM: consume newest inspection result; discard if stale */
static void vVisionTask(void *pv)
{
    (void)pv;
    frame_result_t f;

    for (;;) {
        if (xQueueReceive(xFrameQ, &f, portMAX_DELAY) == pdPASS) {
            TickType_t age = xTaskGetTickCount() - f.timestamp;  /* unsigned: wrap-safe */
            if (age > FRAME_MAX_AGE_TICKS) {
                ulDroppedFrames++;              /* late result is worthless: drop it */
                continue;
            }
            actuate_reject(f.reject_flag);
        }
    }
}

/* Producer side (called from a camera or inspection ISR or completion callback) */
void vFramePublishFromISR(const frame_result_t *f)
{
    BaseType_t xWoken = pdFALSE;
    xQueueOverwriteFromISR(xFrameQ, f, &xWoken);  /* valid only for queues of length 1 */
    portYIELD_FROM_ISR(xWoken);
}

/* SOFT: logging; never blocks producers, drops on overflow */
void vLogSubmit(uint32_t value)
{
    log_entry_t e = { xTaskGetTickCount(), value };
    if (xQueueSend(xLogQ, &e, 0) != pdPASS) {    /* zero timeout: non-blocking */
        ulDroppedLogs++;
    }
}

static void vLoggerTask(void *pv)
{
    (void)pv;
    log_entry_t e;
    for (;;) {
        if (xQueueReceive(xLogQ, &e, portMAX_DELAY) == pdPASS) {
            persist_log(&e);                     /* may be slow; lowest priority */
        }
    }
}

void app_start(void)
{
    xFrameQ = xQueueCreate(1,  sizeof(frame_result_t));
    xLogQ   = xQueueCreate(32, sizeof(log_entry_t));

    xTaskCreate(vControlTask, "ctrl", 512, NULL, PRIO_CONTROL, NULL);
    xTaskCreate(vVisionTask,  "vis",  512, NULL, PRIO_VISION,  NULL);
    xTaskCreate(vLoggerTask,  "log",  512, NULL, PRIO_LOGGER,  NULL);
    vTaskStartScheduler();
}
```

**Design Notes**

- **Hard path**: the control task has the highest priority and a bounded workload. It uses `vTaskDelayUntil()` for periodic release and an execution-budget check that triggers a safe state. A hardware watchdog (not shown) should also be fed only when the control task completes on time, so a hung loop forces a reset.
- **Firm path**: a length-1 queue with `xQueueOverwriteFromISR()` keeps only the newest result, which prevents a backlog of stale frames. The age check discards results that are too old.
- **Soft path**: logging uses a zero-timeout send, so a slow storage device can never block a producer. Overflow is counted rather than hidden.
- The tick period limits timing resolution. With a 1 kHz tick, a 5 ms period is 5 ticks, and release jitter is bounded by interrupt and scheduler latency. Hard sampling instants should be generated by hardware timers where tight jitter is required.
- Production safety functions typically require independent mechanisms (redundant monitoring, certified components) beyond what an application-level task can provide. [Inference: requirements depend on the applicable standard and risk assessment.]

### Real-Time on General-Purpose and Networked Platforms

#### Real-Time Linux

Standard Linux is optimized for throughput and fairness, not bounded latency. Real-time behavior is obtained with the **PREEMPT_RT** patch set (incorporated into mainline Linux in recent releases, 6.12 onward), real-time scheduling policies, and careful system configuration.

| Policy | Behavior |
| --- | --- |
| `SCHED_FIFO` | Fixed-priority, runs until it blocks or is preempted by a higher priority |
| `SCHED_RR` | Fixed-priority with round-robin time slices among equal priorities |
| `SCHED_DEADLINE` | EDF with CBS-style reservation (runtime, deadline, period parameters) |

A minimal periodic loop using absolute sleeps and memory locking:

```c
#define _GNU_SOURCE
#include <sched.h>
#include <sys/mman.h>
#include <time.h>
#include <stdio.h>

#define PERIOD_NS 1000000L   /* 1 ms */

static void add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) {
        t->tv_nsec -= 1000000000L;
        t->tv_sec++;
    }
}

int main(void)
{
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched_setscheduler"); return 1; }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0)     { perror("mlockall"); return 1; }

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        /* periodic work: keep it bounded, with no allocation or blocking I/O */
    }
}
```

Locking memory (`mlockall`) avoids page-fault delays. Latency is commonly measured with the `cyclictest` tool from the rt-tests suite:

```bash
sudo cyclictest -m -p 90 -n -i 1000 -l 100000
```

Reported maximum latencies depend heavily on hardware, kernel configuration, and system load. [Unverified: treat any published latency figures as indicative only and measure on the target under stress.] A long measurement under worst-case load is needed before a latency claim is credible, because rare events dominate the maximum.

#### Deterministic Networking

Standard Ethernet provides no delivery-time guarantee. Industrial deterministic communication relies on:

- **Industrial Ethernet protocols** such as EtherCAT and PROFINET (with its isochronous real-time mode), which control medium access.
- **Time-Sensitive Networking (TSN)**, a family of IEEE 802.1 standards. IEEE 802.1AS provides time synchronization, and IEEE 802.1Qbv provides time-aware scheduled traffic gates, allowing scheduled critical traffic to coexist with best-effort traffic on the same network.

A software deadline is only meaningful when the network path respects it. A hard end-to-end requirement needs a bounded network delay in its latency budget $L_{e2e}$.

### Mixed-Criticality and Temporal Isolation

When hard, firm, and soft functions share a processor, a fault or overrun in a low-criticality task must not affect a high-criticality one. This is called **temporal isolation** (and **spatial isolation** for memory).

Techniques:

- **Priority separation** with enforced execution budgets (a task that exceeds its budget is suspended or demoted).
- **Server-based reservation** such as CBS or sporadic servers.
- **Time-partitioned scheduling** with fixed schedule windows per partition.
- **Memory protection** through an MPU/MMU so a faulty soft task cannot corrupt hard-task data.
- **Separate processors or cores** for safety functions, a common choice in industrial controllers.
- **Hypervisors** hosting a safety RTOS beside a general-purpose OS on one SoC.

### Verification and Measurement

| Activity | Technique |
| --- | --- |
| Design-time | Task model, WCET bounds, RTA, blocking analysis, interrupt-load accounting |
| Implementation | Static checks for unbounded loops and dynamic allocation in critical paths |
| Run-time monitoring | Execution-budget checks, timestamp-based deadline checks, watchdogs |
| Tracing | RTOS trace tools (for example Percepio Tracealyzer or SEGGER SystemView), which record task switches and ISR timing |
| External measurement | Toggle a GPIO pin at task start and end, and measure with an oscilloscope or logic analyzer to capture true latency and jitter |
| Stress testing | Maximum interrupt load, bus load, and cache pressure; long-duration runs |
| Fault injection | Force overruns and verify that the safe-state response occurs within its own deadline |

**Key Points**

- Measure on the **real hardware** with production-like load. Results from a development board with a different clock, memory configuration, or peripheral activity may not transfer.
- Instrumentation itself consumes time. GPIO toggling is a low-overhead method, and heavy logging can distort the result.
- Safety standards (for example IEC 61508 and ISO 13849 for machinery and industrial systems, ISO 26262 for automotive, DO-178C for avionics software) impose process and evidence requirements on top of the timing analysis. Requirements depend on the applicable standard and the risk assessment.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Equating "real-time" with "fast" | Wrong design focus; unbounded worst cases | Define deadlines and analyze worst-case behavior |
| Using the average execution time for a hard task | Occasional unanticipated misses | Use a WCET bound with margin |
| Treating the highest observed time as the WCET | Overconfident guarantee | Combine with analysis; stress inputs; add margin |
| Ignoring blocking on shared resources | Unbounded priority inversion | Use priority-inheritance or ceiling mutexes; keep critical sections short |
| Long ISRs | Delays all tasks; hard to analyze | Defer work to tasks |
| Dynamic allocation in time-critical code | Variable timing, fragmentation | Pre-allocated pools |
| Hard and soft work at equal priority with no isolation | Soft overload delays hard tasks | Priority separation and execution budgets |
| Unbounded queues for firm data | Stale data processed late | Short queues; overwrite semantics; age checks |
| Comparing tick counts with `<` | Errors at counter wrap | Use unsigned subtraction or dedicated wrap-safe helpers |
| Periodic delay using a relative sleep | Cumulative drift | Use absolute-time delays |
| Assuming sufficient utilization tests are necessary | Rejecting valid designs | Apply exact analysis (RTA) |
| No behavior defined on deadline miss | Undefined system response | Specify and test a safe or degraded response per class |
| Assuming the network is deterministic | End-to-end deadline violations | Include bounded network delay; use TSN or industrial protocols |

**Conclusion**

Hard, firm, and soft real-time differ in the consequence of a late result: catastrophic or unsafe, discarded with a quality loss, or degraded value. That consequence determines the scheduling approach, the degree of worst-case analysis, the fault response, and the verification effort. Real systems mix all three, so the central engineering tasks are classifying each timing requirement correctly, isolating the classes from one another, bounding execution times and blocking, and defining the response to a miss for each class. Analysis (utilization tests, response-time analysis, WCET bounds) must be complemented by measurement on the target hardware under stress, and safety-critical functions must additionally satisfy the applicable standards and verification process.

**Related Topics**

- Worst-Case Execution Time (WCET) analysis methods and tools
- Fixed-priority scheduling extensions: deadline-monotonic scheduling and offset analysis
- Resource-sharing protocols: Priority Inheritance and Priority Ceiling in depth
- Aperiodic servers: sporadic server, deferrable server, and Constant Bandwidth Server
- Mixed-criticality scheduling and ARINC 653-style partitioning
- Multicore real-time scheduling and interference analysis
- Interrupt handling and latency measurement in RTOS kernels
- PREEMPT_RT and SCHED_DEADLINE tuning on Linux
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv) for deterministic Ethernet
- Functional safety standards (IEC 61508, ISO 13849) and timing evidence
- Control-scheduling co-design and the effect of jitter on loop stability
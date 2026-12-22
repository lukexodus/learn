## Logical Execution Time Paradigm


### Overview

The **Logical Execution Time (LET)** paradigm is a real-time programming and scheduling abstraction in which the observable timing of a task is decoupled from its physical execution. A task reads its inputs at a fixed logical *release* instant, and its outputs become visible at a fixed logical *termination* instant, regardless of when, within that interval, the code physically runs.

In Cyber-Physical Systems (CPS) and Industry 4.0 platforms (automotive ECUs, PLCs, robot controllers, avionics, multicore edge controllers), LET addresses a central problem: the **timing of inputs and outputs** (I/O jitter, end-to-end latency, data-flow determinism) otherwise depends on scheduling decisions, preemption, cache and pipeline state, and the hardware platform.

**Key Points**

- LET separates **logical time** (specified, observable) from **physical execution time** (platform dependent, hidden).
- Inputs are *sampled* at the start of the LET interval and outputs are *published* at its end, giving **time-deterministic** I/O.
- Correctness requires that the physical **response time** never exceeds the LET, which is a schedulability condition.
- LET provides **compositionality**, **portability**, and **reproducibility** across single-core and multicore platforms.
- Behavior and tool support vary by implementation (e.g., Giotto, HTL, AUTOSAR timing extensions, vendor tools).

---

### 1. Motivation: Why Physical Timing Is Problematic

Consider a control task $\tau$ that reads a sensor, computes, and writes an actuator command. When the output is written immediately after computation, its timing depends on:

- Preemption by higher-priority tasks.
- Execution-time variation from caches, pipelines, and branch prediction.
- The processor speed and the number of cores.
- Interference from other tasks and shared resources.

This produces **output jitter** $J_{out}$ and **input-to-output latency variation**, which degrade control performance and make behavior non-reproducible across platforms.

**Example (control-loop jitter):** A task has period $T = 10$ ms, with best-case response time $R^{best} = 2$ ms and worst-case response time $R^{worst} = 8$ ms. Without LET, the actuator update can occur anywhere in a 6 ms window:

$$J_{out} = R^{worst} - R^{best} = 6 \text{ ms}$$

With LET set to 10 ms (equal to the period), the output is always published at exactly $10$ ms after release, so $J_{out} = 0$ (at the logical level).

---

### 2. Core Concepts and Definitions

#### 2.1 The LET Interval

For the $k$-th job of task $\tau_i$ with release time $r_{i,k}$ and logical execution time $\mathit{LET}_i$:

- **Logical read instant:** $t_{read} = r_{i,k}$
- **Logical write instant:** $t_{write} = r_{i,k} + \mathit{LET}_i$

The physical execution (start $s_{i,k}$, finish $f_{i,k}$) must satisfy:

$$r_{i,k} \le s_{i,k} \le f_{i,k} \le r_{i,k} + \mathit{LET}_i$$

If the job finishes early, its results are **buffered** until $t_{write}$. If it would finish later, that is a **LET violation** (a timing fault).

#### 2.2 Relationship to Deadlines and Response Times

LET acts as a *relative deadline* that is also an *output time*. Schedulability requires the worst-case response time to satisfy:

$$R_i \le \mathit{LET}_i$$

Unlike a conventional deadline (where the result may appear earlier), LET forces the result to appear **exactly** at the end of the interval.

#### 2.3 Terminology Comparison

| Concept | Meaning | Output timing |
| --- | --- | --- |
| Bounded Execution Time (BET) | Output written as soon as computation completes | Variable (between best and worst response) |
| **Logical Execution Time (LET)** | Output written at fixed logical instant | Fixed |
| Zero Execution Time (ZET) | Idealized: computation takes no time | Immediate at release (synchronous model) |
| Deadline-only | Output must appear before the deadline | Anywhere before the deadline |

LET lies between the **synchronous (ZET)** abstraction, which is hard to implement exactly, and **BET**, which exposes platform timing.

```mermaid
flowchart LR
    A[Release r: read inputs] --> B[Physical execution window]
    B --> C{Finished before LET end?}
    C -- Yes --> D[Buffer output until r + LET]
    C -- No --> E[LET violation: timing fault]
    D --> F[Publish output at r + LET]
```

---

### 3. Timeline Illustration

The following SVG shows a LET interval with a physical execution that is preempted and finishes early, while the output is published at the logical end.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img">
<title>LET timeline (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">LET Timeline (svg_diagram)</text>
<line x1="40" y1="200" x2="690" y2="200" stroke="#333" stroke-width="2" />
<polygon points="690,200 680,195 680,205" fill="#333" />
<text x="695" y="204" font-family="sans-serif" font-size="12">t</text>
<line x1="80" y1="60" x2="80" y2="210" stroke="#1565c0" stroke-width="2" stroke-dasharray="5,4" />
<text x="80" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">r (read)</text>
<line x1="600" y1="60" x2="600" y2="210" stroke="#c62828" stroke-width="2" stroke-dasharray="5,4" />
<text x="600" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828">r + LET (write)</text>
<line x1="80" y1="52" x2="600" y2="52" stroke="#555" stroke-width="2" />
<text x="340" y="45" text-anchor="middle" font-family="sans-serif" font-size="12">LET interval</text>
<rect x="140" y="150" width="90" height="40" fill="#90caf9" stroke="#1565c0" />
<text x="185" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">exec</text>
<rect x="230" y="150" width="80" height="40" fill="#eeeeee" stroke="#999" stroke-dasharray="3,3" />
<text x="270" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">preempted</text>
<rect x="310" y="150" width="70" height="40" fill="#90caf9" stroke="#1565c0" />
<text x="345" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">exec</text>
<text x="440" y="130" text-anchor="middle" font-family="sans-serif" font-size="12">finish f, result buffered</text>
<line x1="380" y1="145" x2="440" y2="135" stroke="#555" />
<rect x="380" y="150" width="220" height="40" fill="#fff8e1" stroke="#f9a825" stroke-dasharray="4,3" />
<text x="490" y="175" text-anchor="middle" font-family="sans-serif" font-size="11">waiting (output held)</text>
</svg>

---

### 4. Formal Semantics

#### 4.1 Time-Deterministic Data Flow

Let $u_i(t)$ denote the input value visible to $\tau_i$ and $y_i(t)$ the output value visible to consumers. Under LET:

$$y_i(t) = \begin{cases} y_i^{prev} & t < r_{i,k} + \mathit{LET}_i \\ F_i\big(u_i(r_{i,k})\big) & t \ge r_{i,k} + \mathit{LET}_i \end{cases}$$

where $F_i$ is the function computed by the task. The visible output therefore depends only on the **input sampled at release** and the **logical time**, not on the physical schedule. This yields **functional and temporal determinism**: the same inputs and the same logical schedule produce the same observable behavior on any platform that meets the LET bounds.

#### 4.2 End-to-End Latency in a Cause-Effect Chain

For a chain of $n$ LET tasks where each consumer samples at its own release, the worst-case end-to-end latency (reaction time) can be bounded by summing, per task, the LET plus the maximum waiting time for the next release of the consumer:

$$L_{e2e} \le \sum_{i=1}^{n} \left( \mathit{LET}_i + T_i \right)$$

(**Inference**: this is a conservative bound for a simple periodic chain with sampling at consumer release; tighter bounds depend on the phase relationships and on whether the communication is implicit or explicit. Verify against the exact analysis in use.)

**Example:** A 3-task chain (sense, filter, actuate), all with $T_i = \mathit{LET}_i = 10$ ms:

$$L_{e2e} \le 3 \cdot (10 + 10) = 60 \text{ ms}$$

Crucially, this value is the **same on every platform**, while without LET it varies with the schedule.

#### 4.3 Communication Semantics

Because outputs are only visible at LET boundaries:

- **Reads** occur at the release instant, from the latest value published at or before it.
- **Writes** are published at the termination instant.
- A consumer whose release coincides with a producer's termination follows a defined convention (commonly, the consumer reads the *old* value, giving a one-period delay, or the new value, depending on the model; this is implementation specific).

---

### 5. Implementation Mechanisms

#### 5.1 Architecture of a LET Runtime

A LET implementation introduces a **LET layer** (often called an *E-machine*, a timed dispatcher, or a LET driver) between the application tasks and the scheduler:

```mermaid
flowchart TD
    A[Time source: hardware timer] --> B[LET dispatcher]
    B -->|at release: copy inputs| C[Task input buffers]
    C --> D[Application task - scheduled by RTOS]
    D --> E[Task output buffers - private]
    B -->|at r + LET: copy outputs| F[Public output / communication buffers]
    F --> G[Consumer task or actuator]
```

#### 5.2 Required Mechanisms

| Mechanism | Purpose |
| --- | --- |
| Timer-triggered dispatch | Releases jobs and triggers I/O at exact logical instants |
| Input snapshot buffers | Freeze inputs at release |
| Output staging buffers | Hold results until the LET end |
| Atomic buffer copy | Publish outputs at termination without partial updates |
| Deadline monitoring | Detect LET violations (physical overrun) |
| Interrupt/priority design | Ensure LET I/O actions run with bounded, small jitter |

#### 5.3 Pseudocode of a LET Dispatcher

```c
#include <stdint.h>
#include <string.h>

#define N_TASKS 2

typedef struct {
    uint32_t period_us;
    uint32_t let_us;
    void   (*task_fn)(const void *in, void *out);
    void    *in_pub;     /* published input source   */
    void    *in_priv;    /* private input snapshot   */
    void    *out_priv;   /* private output buffer    */
    void    *out_pub;    /* published output         */
    size_t   in_size, out_size;
    volatile uint8_t finished;
} let_task_t;

extern let_task_t tasks[N_TASKS];
extern void rtos_activate(let_task_t *t);      /* make task runnable */
extern void raise_fault(let_task_t *t);        /* LET violation handler */

/* Called from a high-priority timer ISR at each logical event */
void let_on_release(let_task_t *t)
{
    memcpy(t->in_priv, t->in_pub, t->in_size);   /* sample inputs   */
    t->finished = 0;
    rtos_activate(t);                             /* start physical execution */
}

void let_on_termination(let_task_t *t)
{
    if (!t->finished) {                           /* physical overrun */
        raise_fault(t);
        return;
    }
    memcpy(t->out_pub, t->out_priv, t->out_size); /* publish outputs */
}

/* Application task body wrapper (runs under the RTOS scheduler) */
void task_body(let_task_t *t)
{
    t->task_fn(t->in_priv, t->out_priv);
    t->finished = 1;                              /* results staged, not yet public */
}
```

**Key Points**

- The application function only touches **private** buffers; publication is performed by the LET layer.
- On multicore targets, the copy operations must be protected against concurrent access (e.g., double buffering, per-core scheduling, or hardware-assisted synchronization).
- This sketch omits memory barriers and platform-specific atomicity guarantees, which are required in a real implementation.

---

### 6. Schedulability and Timing Analysis with LET

#### 6.1 Per-Task Condition

Each task must satisfy:

$$R_i \le \mathit{LET}_i, \qquad \mathit{LET}_i \le T_i \; (\text{typically})$$

Standard fixed-priority response-time analysis applies, with the LET acting as the deadline:

$$R_i^{(n+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(n)}}{T_j} \right\rceil C_j$$

iterated until convergence, then checked against $\mathit{LET}_i$. Here $C_i$ is the WCET and $hp(i)$ is the set of higher-priority tasks.

#### 6.2 Including LET Overhead

The LET layer itself consumes CPU time (buffer copies and timer ISRs). These are modeled as additional high-priority interference:

$$R_i^{(n+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(n)}}{T_j} \right\rceil C_j + \sum_{k \in \text{LET events}} \left\lceil \frac{R_i^{(n)}}{T_k} \right\rceil C_{copy,k}$$

where $C_{copy,k}$ is the worst-case cost of the copy operation for event $k$. Copy cost scales with data size, so large data structures can make LET overhead significant.

**Example:** Two tasks on one core, with LET equal to the period.

| Task | $C$ (ms) | $T = \mathit{LET}$ (ms) | Priority | $C_{copy}$ (ms) |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 1 | 5 | High | 0.1 |
| $\tau_2$ | 3 | 10 | Low | 0.2 |

Effective $C_1' = 1.1$ ms, $C_2' = 3.2$ ms.

For $\tau_2$: $R^{(0)} = 3.2$; $R^{(1)} = 3.2 + \lceil 3.2/5 \rceil \cdot 1.1 = 4.3$; $R^{(2)} = 3.2 + \lceil 4.3/5 \rceil \cdot 1.1 = 4.3$ (converged).

$R_2 = 4.3 \text{ ms} \le 10 \text{ ms}$, so the task is schedulable under LET.

#### 6.3 Why LET Eases Analysis

- The **timing of interaction** with the environment is fixed, so tasks can be analyzed more independently (a form of **compositionality**).
- Early finishing does not change observable behavior, so WCET pessimism does not produce output jitter, only unused slack.
- Hardware effects (cache, pipeline, memory contention) influence only whether $R_i \le \mathit{LET}_i$ holds, not the logical behavior.

#### 6.4 Costs and Limitations

| Aspect | Impact |
| --- | --- |
| **Increased latency** | Output is held until the LET end even when the result is ready early |
| **Reduced responsiveness** | Reaction to events is quantized by LET boundaries |
| **Buffer/copy overhead** | Memory and CPU overhead, especially with large data |
| **Conservative slack use** | Unused time within each LET interval is not directly reusable for the same task's output |
| **Choice of LET value** | Trade-off between schedulability margin (larger LET) and latency (smaller LET) |

---

### 7. LET in Practice: Languages, Standards, and Tools

| System / Standard | Role of LET |
| --- | --- |
| **Giotto** | Time-triggered programming language that introduced LET as a core abstraction (Henzinger et al.) |
| **E-machine** | Virtual machine that executes Giotto-style timed code on a platform |
| **HTL (Hierarchical Timing Language)** | Extends Giotto with hierarchical, modular timing structure |
| **AUTOSAR Classic/Adaptive timing extensions** | Provide LET-style semantics for runnable and cause-effect chain timing (feature availability depends on the AUTOSAR release) |
| **Multicore automotive ECUs** | LET used to make inter-core communication deterministic |
| **Time-triggered architectures (e.g., TTEthernet, TSN)** | Complementary at the network level for end-to-end determinism |

(**Unverified**: exact feature coverage of specific tool vendors and AUTOSAR releases should be confirmed against current documentation.)

#### 7.1 LET and Multicore Systems

On multicore platforms LET is especially attractive because inter-core communication through shared memory is otherwise non-deterministic. Typical approach:

1. Each core runs its local LET dispatcher driven by a synchronized time base.
2. Producer-consumer data is exchanged only at LET boundaries via dedicated buffers.
3. Because communication instants are fixed, the data-flow is independent of which core finishes first.

**Key Points**

- Parallel task execution does not change functional behavior, so migrating tasks between cores preserves semantics provided each task still meets its LET.
- Shared-resource interference (bus, LLC, DRAM) must still be bounded in the WCET/response-time analysis.

---

### 8. Worked Example: Cascaded Motor-Control Loop

**Scenario:** A drive controller has an outer position loop and an inner velocity loop.

| Task | Function | $T$ (ms) | $\mathit{LET}$ (ms) | WCET (ms) |
| --- | --- | --- | --- | --- |
| $\tau_v$ | Velocity loop | 1 | 1 | 0.30 |
| $\tau_p$ | Position loop | 4 | 4 | 1.20 |

**Behavior under LET:**

- At every $t = 4k$ ms, $\tau_p$ samples the encoder position and the reference.
- Its output (the velocity setpoint) becomes visible at $t = 4(k+1)$ ms exactly, regardless of whether it finishes at $0.9$ ms or $3.8$ ms.
- $\tau_v$ samples the latest published velocity setpoint at each 1 ms release, so the setpoint seen by $\tau_v$ is fixed by logical time and not by scheduling.

**Latency of the cascade (conservative sketch):** the position-loop result is available $4$ ms after sampling, and the velocity loop may add up to $1$ ms of sampling delay plus its own $1$ ms LET, so:

$$L \le 4 + 1 + 1 = 6 \text{ ms}$$

(**Inference**: assumes the velocity loop samples at its release and publishes at its LET end; the exact bound depends on the phase alignment and on the read/write convention.)

**Benefit:** the controller can be tuned in simulation using these fixed delays, and the real system reproduces the same I/O timing, so the control design transfers directly to hardware (reducing tuning differences between the model and the target).

---

### 9. Variants and Extensions

- **Per-segment or multi-phase LET:** a task is split into segments (e.g., read, compute, write phases) each with its own logical interval, which allows tighter latency.
- **System-level LET (SL-LET):** extends LET to cover the whole cause-effect chain with an end-to-end logical delay.
- **Flexible/relaxed LET:** permits outputs earlier than the LET end under restricted conditions to lower latency (**Inference**: semantics vary between proposals, so check the specific model).
- **Mixed-criticality LET:** different LET budgets or degradation modes per criticality level.
- **Parametric/adaptive LET:** LET changes with the operating mode, handled at mode-switch boundaries.

---

### 10. Comparison with Related Paradigms

| Paradigm | Time model | Platform independence | Latency | Typical use |
| --- | --- | --- | --- | --- |
| Event-triggered, priority-based | Physical, scheduler dependent | Low | Low (best case) | General RTOS tasks |
| Time-triggered (static schedule) | Pre-planned physical slots | Medium | Predictable | Safety-critical buses and cyclic executives |
| Synchronous languages (Lustre, Esterel, SCADE) | Zero execution time, logical ticks | High (at the model level) | Low | Control logic, avionics |
| **LET** | Logical intervals with fixed I/O instants | High | Predictable but higher | Multicore control, automotive, model-based design |

---

### 11. Design Guidelines

1. **Set LET relative to control needs.** Choose LET to meet control-performance and latency requirements first, then verify schedulability.
2. **Leave margin.** Use $R_i \le \mathit{LET}_i$ with safety margin for analysis pessimism and monitoring overhead.
3. **Minimize copied data.** Use small, structured interfaces, or pointer swapping (double buffering) where the platform supports atomic exchange.
4. **Account for LET overhead** in schedulability analysis (timers, ISRs, copies).
5. **Handle violations explicitly.** Define the fault response (fail-safe state, last-value hold, restart) for overruns.
6. **Align logical and physical clocks.** Use a synchronized time base across cores and nodes; clock drift can break logical determinism across distributed nodes.
7. **Validate end-to-end.** Use model-based simulation plus hardware-in-the-loop to confirm that logical timing matches the target.

---

### 12. Summary

| Property | Without LET (BET) | With LET |
| --- | --- | --- |
| Output timing | Depends on scheduling and execution time | Fixed at logical instant |
| Output jitter | Up to $R^{worst} - R^{best}$ | Zero (logical level) |
| Platform portability | Low | High (if $R_i \le \mathit{LET}_i$) |
| Latency | Lower in the best case | Higher but deterministic |
| Multicore determinism | Hard | Straightforward at boundaries |
| Overhead | Minimal | Buffer copies and timer events |

**Conclusion**

The Logical Execution Time paradigm trades some latency and runtime overhead for **time-deterministic, platform-independent, and composable** behavior. By fixing when inputs are read and outputs are written, it shields application semantics from physical-timing effects such as preemption, cache state, and multicore interference, provided the worst-case response time of each task stays within its LET. This makes it well suited to CPS and Industry 4.0 control software, where reproducible I/O timing, multicore migration, and model-to-target consistency are essential.

**Related Topics**

- Giotto language and E-machine execution model
- Hierarchical Timing Language (HTL) and modular timing specifications
- System-Level LET and end-to-end cause-effect chain analysis
- Data-age, reaction-time, and reaction-latency metrics
- Multicore LET communication protocols and buffer design (double buffering, lock-free exchange)
- AUTOSAR timing extensions and LET in automotive software
- Time-triggered scheduling and time-triggered architectures
- Synchronous languages (Lustre, Esterel, SCADE) and the synchrony hypothesis
- Mixed-criticality systems and mode-change protocols
- Time-Sensitive Networking (TSN) for distributed LET
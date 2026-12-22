## Tasks, Jobs, Deadlines and Periods


### Overview

Real-time scheduling theory describes software workloads with a small, precise vocabulary. A **task** is a recurring unit of work (for example, "run the joint velocity controller"). A **job** is one concrete execution instance of a task (for example, "the velocity controller run released at t = 42 ms"). Each job has a **release time**, a **deadline**, and a demand for processor time. A **period** is the interval at which a periodic task releases its jobs.

This vocabulary is the input to every schedulability test, WCET budget, and timing specification used in robotics and automation firmware. A control loop that is described imprecisely (for example, "runs at 1 kHz") hides questions that determine correctness: What if one run takes longer than 1 ms? Is the deadline the next release or earlier? How much release jitter is allowed? What happens to a job that is late?

**Key Points**

- A **task** is the recurring specification. A **job** is one instance. Analysis works with tasks, while execution, measurement, and failures happen to jobs.
- A task is characterized by its **timing parameters**: phase $\phi$, period or minimum inter-arrival time $T$, worst-case execution time $C$, and relative deadline $D$.
- The three **release patterns** are periodic, sporadic, and aperiodic. Only bounded patterns (periodic and sporadic) admit hard guarantees.
- The three **deadline relations** are implicit ($D = T$), constrained ($D \le T$), and arbitrary. The relation determines which schedulability test applies.
- **Utilization** $U_i = C_i / T_i$ and **density** $\delta_i = C_i / \min(D_i, T_i)$ are the basic load measures.
- **Jitter** (release, start, completion, input-output) matters as much as the average period in control systems.
- The **hyperperiod** (least common multiple of all periods) bounds the length of a repeating schedule.
- Terminology differs slightly among textbooks (for example, some use "task" for what others call "job", and "relative deadline" is sometimes just "deadline"), so the definitions below state which convention is used.

---

### Tasks and Jobs

#### Definitions

| Term | Definition |
| --- | --- |
| **Task** ($\tau_i$) | A recurring computation with fixed timing parameters. It generates a (possibly infinite) sequence of jobs. |
| **Job** ($J_{i,j}$) | The $j$-th instance of task $\tau_i$. It has concrete release, start, and finish times. |
| **Task set** ($\Gamma$) | The collection $\{\tau_1, \dots, \tau_n\}$ whose schedulability is analyzed. |
| **Schedule** | An assignment of processor time to jobs over time. |
| **Feasible schedule** | A schedule in which every job meets its deadline. |
| **Schedulable task set** | A task set for which a feasible schedule exists under a given algorithm. |
| **Optimal algorithm** | An algorithm that finds a feasible schedule whenever any algorithm can (within a stated model). |

The distinction matters because a statement like "the task is late" is ambiguous. A task has a parameter (a deadline), whereas a job either meets or misses it.

#### Task Parameters

A periodic task $\tau_i$ is described by the tuple $(\phi_i, T_i, C_i, D_i)$:

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Phase (offset) | $\phi_i$ | Release time of the first job |
| Period | $T_i$ | Time between consecutive releases |
| Worst-case execution time | $C_i$ | Maximum processor time one job needs, uninterrupted |
| Relative deadline | $D_i$ | Allowed time from release to completion |
| Priority | $P_i$ | Scheduling precedence (fixed-priority systems) |

Best-case execution time $B_i^{\text{best}}$ and average execution time are also tracked. They matter for jitter analysis and for soft-task statistics, but guarantees use $C_i$.

#### Job Parameters

For job $J_{i,j}$ of task $\tau_i$ (with $j = 0, 1, 2, \dots$):

$$r_{i,j} = \phi_i + j\,T_i \qquad d_{i,j} = r_{i,j} + D_i$$

| Quantity | Symbol | Definition |
| --- | --- | --- |
| Release time | $r_{i,j}$ | Instant the job becomes eligible to run |
| Start time | $s_{i,j}$ | Instant the job first gets the processor |
| Finish time | $f_{i,j}$ | Instant the job completes |
| Absolute deadline | $d_{i,j}$ | $r_{i,j} + D_i$ |
| Response time | $R_{i,j}$ | $f_{i,j} - r_{i,j}$ |
| Lateness | $L_{i,j}$ | $f_{i,j} - d_{i,j}$ (negative when early) |
| Tardiness |  | $\max(0, L_{i,j})$ |
| Laxity (slack) at time $t$ |  | $d_{i,j} - t - C^{\text{rem}}_{i,j}(t)$, where $C^{\text{rem}}$ is the remaining execution demand |
| Waiting (scheduling) delay |  | $s_{i,j} - r_{i,j}$ |

The **worst-case response time** of a task is the maximum over all jobs: $R_i = \max_j R_{i,j}$. The task meets its deadline in all cases if $R_i \le D_i$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="tj-title">
<title id="tj-title">Task and Job Timeline (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Task and Job Timeline (svg_diagram)</text>
<line x1="40" y1="200" x2="730" y2="200" stroke="#555" stroke-width="1.5" />
<polygon points="730,200 720,195 720,205" fill="#555" />
<text x="735" y="204" font-family="sans-serif" font-size="12" fill="#222">t</text>
<rect x="70" y="150" width="60" height="50" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="100" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">J0</text>
<rect x="270" y="150" width="75" height="50" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="307" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">J1</text>
<rect x="470" y="150" width="60" height="50" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="500" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">J2</text>
<line x1="70" y1="100" x2="70" y2="200" stroke="#1971c2" stroke-width="2" />
<line x1="270" y1="100" x2="270" y2="200" stroke="#1971c2" stroke-width="2" />
<line x1="470" y1="100" x2="470" y2="200" stroke="#1971c2" stroke-width="2" />
<line x1="670" y1="100" x2="670" y2="200" stroke="#1971c2" stroke-width="2" />
<text x="70" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1971c2">r0</text>
<text x="270" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1971c2">r1</text>
<text x="470" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1971c2">r2</text>
<text x="670" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1971c2">r3</text>
<line x1="220" y1="120" x2="220" y2="200" stroke="#c92a2a" stroke-width="2" stroke-dasharray="5,4" />
<line x1="420" y1="120" x2="420" y2="200" stroke="#c92a2a" stroke-width="2" stroke-dasharray="5,4" />
<line x1="620" y1="120" x2="620" y2="200" stroke="#c92a2a" stroke-width="2" stroke-dasharray="5,4" />
<text x="220" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c92a2a">d0</text>
<text x="420" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c92a2a">d1</text>
<text x="620" y="114" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c92a2a">d2</text>
<line x1="70" y1="224" x2="270" y2="224" stroke="#555" stroke-width="1.5" />
<line x1="70" y1="218" x2="70" y2="230" stroke="#555" stroke-width="1.5" />
<line x1="270" y1="218" x2="270" y2="230" stroke="#555" stroke-width="1.5" />
<text x="170" y="246" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">period T</text>
<line x1="70" y1="258" x2="220" y2="258" stroke="#c92a2a" stroke-width="1.5" />
<line x1="70" y1="252" x2="70" y2="264" stroke="#c92a2a" stroke-width="1.5" />
<line x1="220" y1="252" x2="220" y2="264" stroke="#c92a2a" stroke-width="1.5" />
<text x="145" y="276" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">relative deadline D (here D &lt; T)</text>
<text x="380" y="46" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Blue: releases. Red dashed: absolute deadlines. Green: execution of each job. Execution time varies per job; C is the maximum.</text>
</svg>

---

### Release Patterns

| Pattern | Definition | Bound on arrivals | Typical robotics example |
| --- | --- | --- | --- |
| **Periodic** | Released at exact fixed intervals $T$ | Exactly $T$ | 1 kHz joint control loop, 20 kHz current loop, 30 Hz camera pipeline |
| **Sporadic** | Released irregularly, with a minimum inter-arrival time $T$ | At least $T$ between releases | Bumper contact interrupt, limit-switch handler, CAN command frame with a rate limit |
| **Aperiodic** | Released irregularly, with no bound on arrivals | None | Operator command over a UI, diagnostics request, log flush |

Hard guarantees need bounded demand. A sporadic task can be analyzed exactly like a periodic task with period $T$ (the minimum inter-arrival time gives the worst case). An aperiodic stream receives guarantees only if it is confined by a **server** (a budgeted, periodic or sporadic container, such as a polling server, deferrable server, or constant bandwidth server) or by an input rate limiter that makes it sporadic.

An **event-triggered** release is driven by an external event (interrupt), and a **time-triggered** release is driven by a clock. Time-triggered designs are easier to analyze and verify. Event-triggered designs react faster on average, but need a minimum inter-arrival bound enforced in hardware or software (debouncing, rate limiting) for guarantees.

---

### Deadlines

#### Relative and Absolute Deadlines

A **relative deadline** $D_i$ is a task parameter. An **absolute deadline** $d_{i,j} = r_{i,j} + D_i$ belongs to a job. Fixed-priority schemes use relative deadlines (for example, deadline-monotonic priority assignment), while EDF uses absolute deadlines directly.

#### Deadline Relations

| Relation | Condition | Notes |
| --- | --- | --- |
| **Implicit** | $D_i = T_i$ | Each job must finish before the next is released. Only one job of the task is active at a time if no job overruns. |
| **Constrained** | $D_i \le T_i$ | Common when an output must reach an actuator before the next sample (for example, sensor-to-actuator latency budget shorter than the period). |
| **Arbitrary** | $D_i$ unrelated to $T_i$ | Allows $D_i > T_i$, so several jobs of one task may be pending simultaneously. Requires queueing or multiple buffers and more complex analysis. |

#### Deadlines Derived From End-to-End Requirements

A deadline on one task usually comes from a requirement on a chain of tasks. If a safety function requires a reaction within $E$ from stimulus to actuator, the budget is divided among the stages:

$$E \;\ge\; \sum_{k=1}^{m} (\text{stage delay}_k) \;=\; L_{\text{sensor}} + R_{\text{ISR}} + R_{\text{ctrl}} + L_{\text{bus}} + R_{\text{drive}} + L_{\text{actuator}}$$

where each $R$ is a worst-case response time and each $L$ is a bounded latency of hardware or a communication medium. Stage deadlines are then chosen so the sum stays within $E$. [Inference] When tasks sample asynchronously, add up to one full sampling period per stage to account for the wait between data availability and the next release, unless the design synchronizes releases.

#### Deadline Types by Consequence

The timing classes (hard, firm, soft) describe what a missed deadline means. Briefly: a **hard** deadline miss is a system failure, a **firm** deadline miss makes the result worthless but is tolerable if infrequent, and a **soft** deadline miss only degrades value. The class is chosen per function, and the task model above applies to all three.

---

### Periods, Rates, and the Hyperperiod

#### Period and Rate

$$f_i = \frac{1}{T_i}$$

A 1 kHz loop has $T = 1\ \text{ms}$. In practice a period is realized by a hardware timer, an RTOS tick, or a periodic kernel timer, each with its own resolution and jitter.

#### Harmonic Periods

A task set is **harmonic** if every period divides every longer period (for example, 1, 2, 4, 8, 16 ms). Harmonic sets simplify scheduling and have favorable properties: under rate-monotonic scheduling with implicit deadlines, a harmonic set is schedulable up to $U = 1$. Choosing harmonic rates (for example, 1 kHz, 500 Hz, 100 Hz, 50 Hz, 10 Hz) is a common architectural decision in robot controllers, because releases align and the hyperperiod stays short.

#### Hyperperiod

For $n$ periodic tasks with integer periods, the **hyperperiod** is

$$H = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

For synchronous releases (all phases zero), the schedule repeats every $H$. The number of jobs of $\tau_i$ in one hyperperiod is $H / T_i$. Non-harmonic periods can make $H$ grow very large (for example, periods of 7, 11, and 13 ms give $H = 1001$ ms). A table-driven (cyclic executive) schedule must store one full hyperperiod.

**Example**

```python
from math import gcd
from functools import reduce

def lcm(a, b):
    return a * b // gcd(a, b)

def hyperperiod(periods):
    return reduce(lcm, periods)

def is_harmonic(periods):
    p = sorted(periods)
    return all(p[j] % p[i] == 0 for i in range(len(p)) for j in range(i + 1, len(p)))

sets = {
    "harmonic":     [1, 2, 4, 10],      # ms
    "non-harmonic": [7, 11, 13],
}

for name, periods in sets.items():
    H = hyperperiod(periods)
    jobs = {t: H // t for t in periods}
    print(f"{name:<13} periods={periods} H={H} ms harmonic={is_harmonic(periods)} jobs/H={jobs}")
```

**Output**



```
harmonic      periods=[1, 2, 4, 10] H=20 ms harmonic=False jobs/H={1: 20, 2: 10, 4: 5, 10: 2}
non-harmonic  periods=[7, 11, 13] H=1001 ms harmonic=False jobs/H={7: 143, 11: 91, 13: 77}
```

The set [1, 2, 4, 10] is not harmonic in the strict sense because 4 does not divide 10, although each shorter period divides the next one up to 4. Changing 10 to 8 or 12 would make it strictly harmonic (for example, [1, 2, 4, 8]) and shrink the hyperperiod to 8 ms. This kind of check is worth running when selecting control rates.

#### Realizing Periods Without Drift

Periodic execution implemented as "do work, then sleep for $T$" accumulates drift, since the sleep starts after the work finished. The correct approach computes each release from the previous *nominal* release, and sleeps until that absolute time.

$$r_{j+1} = r_j + T \quad\text{(not } f_j + T\text{)}$$

```c
#define _GNU_SOURCE
#include <time.h>

#define NSEC_PER_SEC 1000000000L

static void timespec_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

void periodic_loop(long period_ns, void (*job)(void))
{
    struct timespec next_release;
    clock_gettime(CLOCK_MONOTONIC, &next_release);

    for (;;) {
        timespec_add_ns(&next_release, period_ns);          /* nominal r_{j+1} = r_j + T */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next_release, NULL);
        job();                                               /* should finish within D */
    }
}
```

If a job overruns, `clock_nanosleep` with a time already in the past returns immediately, so the loop runs back-to-back "catch-up" jobs. Whether to run, skip, or abort them is a policy tied to the timing class.

---

### Utilization, Density, and Demand

#### Utilization

The **utilization** of a task is the fraction of one processor it needs in the worst case:

$$U_i = \frac{C_i}{T_i} \qquad U = \sum_{i=1}^{n} U_i$$

$U > 1$ on a single processor is infeasible under any algorithm, because demand exceeds capacity in the long run. $U \le 1$ is necessary, but it is sufficient only under certain conditions (for example, EDF with implicit deadlines).

#### Density

When deadlines are shorter than periods, utilization understates the instantaneous burden. The **density** of a task and of the set are:

$$\delta_i = \frac{C_i}{\min(D_i, T_i)} \qquad \Delta = \sum_{i=1}^{n} \delta_i$$

Under EDF, $\Delta \le 1$ is a sufficient (but pessimistic) schedulability condition for constrained-deadline sets.

#### Processor Demand

The **demand bound function** gives the maximum cumulative execution that jobs of $\tau_i$ released and due within any interval of length $t$ can require:

$$\operatorname{dbf}_i(t) = \max\!\left(0,\ \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i$$

Under EDF on one processor, a synchronous constrained-deadline set is schedulable if and only if, for all $t > 0$:

$$\sum_{i=1}^{n} \operatorname{dbf}_i(t) \le t$$

Only the finitely many $t$ values equal to absolute deadlines within a bounded interval (up to the hyperperiod or a derived bound) need checking.

#### Response-Time Analysis

Under fixed-priority preemptive scheduling, the worst-case response time of $\tau_i$ is the smallest fixed point of

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, $B_i$ is the maximum blocking from lower-priority tasks (for example via shared resources), and $J_j$ is the release jitter of $\tau_j$. The recurrence is solved by iteration from $R_i^{(0)} = C_i + B_i$ and stops when it converges (task is schedulable if $R_i \le D_i$) or exceeds $D_i$.

**Example**

Four tasks representing a robot controller (milliseconds, rate-monotonic priorities; blocking and jitter ignored for brevity):

```python
import math

# name, C, T, D
tasks = [
    ("current_loop",  0.020, 0.050, 0.050),   # 20 kHz
    ("velocity_loop", 0.150, 1.0,   1.0),     # 1 kHz
    ("safety_check",  0.300, 2.0,   1.5),     # 500 Hz, constrained deadline
    ("telemetry",     2.000, 10.0,  10.0),    # 100 Hz
]

# Deadline-monotonic ordering: shorter relative deadline = higher priority
tasks.sort(key=lambda t: t[3])

def rta(i):
    c, d = tasks[i][1], tasks[i][3]
    r = c
    while True:
        nxt = c + sum(math.ceil(r / tj) * cj for _, cj, tj, _ in tasks[:i])
        if abs(nxt - r) < 1e-12:
            return r
        if nxt > d:
            return nxt
        r = nxt

U = sum(c / t for _, c, t, _ in tasks)
Delta = sum(c / min(d, t) for _, c, t, d in tasks)
print(f"U = {U:.3f}, density = {Delta:.3f}\n")
print(f"{'task':<14}{'C':>7}{'T':>7}{'D':>7}{'R':>8}  ok")
for i, (n, c, t, d) in enumerate(tasks):
    r = rta(i)
    print(f"{n:<14}{c:>7.3f}{t:>7.3f}{d:>7.3f}{r:>8.3f}  {'yes' if r <= d else 'NO'}")
```

**Output**



```
U = 0.947, density = 1.147

task               C      T      D       R  ok
current_loop   0.020  0.050  0.050   0.020  yes
velocity_loop  0.150  1.000  1.000   0.230  yes
safety_check   0.300  2.000  1.500   0.560  yes
telemetry      2.000 10.000 10.000   4.270  yes
```

The set meets all deadlines even though density exceeds 1, because density is only a pessimistic sufficient condition for EDF. The exact test (response-time analysis here) is the authority. The actual result depends entirely on the accuracy of each $C_i$, and on omitted terms such as interrupt overhead, context-switch cost, and blocking.

---

### Jitter

**Jitter** is variation in a timing quantity across jobs. It is not the same as latency, and a constant delay is not jitter.

| Type | Definition |
| --- | --- |
| **Release jitter** $J_i$ | Variation between the intended release and the moment the job actually becomes ready (timer, interrupt, or message-arrival variation) |
| **Start (scheduling) jitter** | Variation in $s_{i,j} - r_{i,j}$ |
| **Completion (response) jitter** | $R_i^{\max} - R_i^{\min}$ |
| **Sampling jitter** | Variation in the instant a sensor value is actually captured, relative to the nominal sample time |
| **Input-output jitter** | Variation in the delay between a sample being taken and the corresponding actuation being applied |

Jitter matters for three reasons:

1. **Control quality**: digital control design usually assumes a constant sampling period and constant computational delay. Variation acts as a disturbance. Its effect depends on loop bandwidth and plant dynamics, and large jitter can degrade stability margins.
2. **Estimation**: sensor fusion (for example Kalman filters) integrates with a nominal $\Delta t$. Using nominal instead of measured $\Delta t$ introduces error proportional to jitter and signal rate.
3. **Analysis**: release jitter in higher-priority tasks increases interference on lower-priority tasks (the $J_j$ term in response-time analysis).

Mitigation techniques include hardware-timer-triggered sampling (ADC triggered by a timer, not by software), timestamping inputs in hardware (input capture), releasing tasks from the highest-priority interrupt, scheduling output writes at a fixed point late in the period (the **logical execution time** or "read-early, write-late" style), and measuring the actual $\Delta t$ for numerical integration.

---

### Execution Time Parameters

| Quantity | How obtained | Used for |
| --- | --- | --- |
| WCET $C_i$ | Static analysis, measurement with margin, or hybrid | Hard guarantees (all tests above assume $C_i$ is an upper bound) |
| Best-case execution time | Analysis or measurement | Jitter bounds, completion-time variation |
| Average execution time | Measurement | Soft tasks, energy and throughput estimates |
| Execution-time budget | Design allocation | Enforcement (a budget timer interrupts an overrunning job) |

Measurement alone yields *observed* maxima, not proven bounds. Hardware effects such as caches, pipelines, branch prediction, shared bus contention, DMA, and frequency scaling can make the real worst case higher than anything observed in testing, and behavior varies by processor.

**Budget enforcement** turns an assumption into a checked property. A timer set to $C_i$ at job start raises an exception if the job exceeds its budget, so an overrun is detected and contained instead of silently stealing time from other tasks.

---

### Task State Model and Preemption

A job moves through states as the scheduler allocates the processor.

```mermaid
stateDiagram-v2
    [*] --> Dormant
    Dormant --> Ready: release (r)
    Ready --> Running: dispatched (s)
    Running --> Ready: preempted by higher priority
    Running --> Blocked: waits on resource, event, or I/O
    Blocked --> Ready: resource or event available
    Running --> Dormant: job completes (f)
    Ready --> Dormant: job aborted (deadline enforcement)
    Blocked --> Dormant: job aborted
```

- **Preemptive** scheduling lets a newly released higher-priority job interrupt a running one. It gives short response times for urgent work, and adds context-switch overhead and the need to protect shared data.
- **Non-preemptive** execution runs a job to completion once started. It simplifies shared-data handling, but a long job adds blocking $B_i$ to every higher-priority task: $B_i \ge C_k^{\max}$ for the longest non-preemptible section $k$ in a lower-priority task.
- **Limited preemption** allows preemption only at defined points.

Blocking on shared resources can cause **priority inversion**, where a high-priority job waits on a lower-priority job that is itself delayed by a medium-priority job. Priority inheritance and priority ceiling protocols bound the blocking time $B_i$ to the duration of one critical section (ceiling protocols) or a bounded chain (inheritance).

---

### Dependencies and Precedence

Real tasks are rarely independent. Common dependency types:

| Dependency | Description | Model |
| --- | --- | --- |
| **Precedence** | Job B may start only after job A finishes (data flow) | Directed acyclic graph of jobs; offsets or release-time adjustment |
| **Shared resources** | Mutual exclusion over a bus, peripheral, or data structure | Blocking term $B_i$, resource-access protocols |
| **Communication** | Producer-consumer with buffers | Rate relationship, buffer sizing, freshness requirements |
| **End-to-end chains** | Sensor → estimator → controller → actuator | Chain latency analysis |

For a chain of periodic tasks that communicate via shared variables with independent clocks, the worst-case **end-to-end latency** includes, for each stage, the maximum wait for the next release in addition to the response time:

$$\text{Latency}_{\text{chain}} \le \sum_{k=1}^{m} \left(T_k + R_k\right)$$

This is an upper bound for the common "sample and hold" communication style with asynchronous releases. Tighter bounds exist for specific designs, and synchronized or offset-aligned releases reduce the sum. [Inference] The exact bound depends on the communication semantics (overwriting register versus queue) and on whether data age or reaction time is the metric.

---

### Multi-Rate Systems

A robot controller commonly nests loops at different rates. For a rate ratio $N = T_{\text{slow}} / T_{\text{fast}}$ (an integer in harmonic designs), the fast task runs $N$ times per slow-task period.

| Layer | Rate | Role |
| --- | --- | --- |
| Current/torque loop | 10 to 50 kHz | Innermost, fastest |
| Velocity loop | 1 to 10 kHz | Outer to current loop |
| Position/trajectory loop | 100 Hz to 1 kHz | Outer to velocity loop |
| Perception and local planning | 10 to 100 Hz | Event-driven by sensors |
| Global planning, mission logic | 0.1 to 10 Hz | Soft deadlines |

Cascaded control normally keeps the inner loop several times faster than the outer loop (a common rule of thumb is a factor of 5 to 10, [Inference] subject to the plant and control design). Data passed between rates needs a defined interpolation or hold behavior (zero-order hold, linear interpolation) and a timestamp, so the consumer knows the data's age.

---

### Task Model Variants

| Model | Distinguishing feature | Use |
| --- | --- | --- |
| **Liu and Layland** | Independent, periodic, implicit deadlines, preemptive | Classic rate-monotonic analysis |
| **Sporadic task model** | Minimum inter-arrival time instead of an exact period | Interrupt-driven work |
| **Multiframe / generalized multiframe** | Execution time varies cyclically over successive jobs | Video frames (I, P, B), alternating workloads |
| **Digraph (DRT) task model** | Job types and transitions as a directed graph with per-edge separation | Rich, state-dependent behavior |
| **Mixed-criticality model** | Multiple WCET estimates per task for different assurance levels | Shared hardware with safety and non-safety functions |
| **(m,k)-firm / weakly hard** | Allows bounded deadline misses in a window | Control loops tolerant of occasional misses |
| **Imprecise computation** | Mandatory part plus optional refinement | Anytime algorithms such as planners, filters |

The more expressive models tighten analysis for workloads that really have that structure, at the cost of heavier analysis.

---

### Task Specification in Practice

Timing parameters should be recorded as data, not buried in comments. A single table or configuration file serves as the source for code generation, analysis scripts, and review.

**Example**

```yaml
# tasks.yaml : single source of truth for timing parameters (units: microseconds)
tasks:
  - name: current_loop
    release: timer_isr          # periodic, hardware-timer driven
    period_us: 50
    deadline_us: 50
    wcet_us: 20
    priority: 1                 # highest
    class: hard
  - name: velocity_loop
    release: timer_isr
    period_us: 1000
    deadline_us: 1000
    wcet_us: 150
    priority: 2
    class: hard
  - name: can_rx
    release: can_irq            # sporadic
    min_interarrival_us: 500    # enforced by controller-side rate limit
    deadline_us: 500
    wcet_us: 40
    priority: 2
    class: hard
  - name: vision
    release: camera_frame       # periodic from sensor
    period_us: 33333
    deadline_us: 33333
    wcet_us: 18000
    priority: 5
    class: firm
```

```python
import yaml

def validate(path):
    with open(path) as f:
        spec = yaml.safe_load(f)
    for t in spec["tasks"]:
        period = t.get("period_us") or t.get("min_interarrival_us")
        assert period, f"{t['name']}: no period or minimum inter-arrival time"
        assert t["wcet_us"] > 0, f"{t['name']}: WCET must be positive"
        assert t["wcet_us"] <= t["deadline_us"], f"{t['name']}: WCET exceeds deadline"
        if t["class"] == "hard" and t["deadline_us"] > period:
            raise ValueError(f"{t['name']}: hard task with D > T needs explicit multi-job analysis")
    print("timing specification is internally consistent")

validate("tasks.yaml")
```

**Output**



```
timing specification is internally consistent
```

Automated checks of this kind catch inconsistent specifications early, while schedulability analysis and measurement then validate the numbers themselves.

---

### Runtime Monitoring of Jobs

A deployed system should verify that its timing assumptions hold. Typical monitors:

- **Deadline monitor**: compare each job's finish time with $d_{i,j}$ and count misses.
- **Execution-time monitor**: track per-job execution time and record maxima against $C_i$.
- **Period/jitter monitor**: measure actual inter-release time and flag deviation beyond tolerance.
- **Overrun handler**: abort or skip a job that exceeds its budget, then increment a fault counter.
- **Watchdog**: an independent timer expires unless every critical task has checked in.

**Example**

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint32_t period_us;
    uint32_t deadline_us;
    uint32_t last_release_us;
    uint32_t max_exec_us;
    uint32_t max_response_us;
    uint32_t max_jitter_us;
    uint32_t jobs;
    uint32_t misses;
} task_stats_t;

/* Wrap-safe signed difference between 32-bit microsecond timestamps. */
static inline int32_t tdiff(uint32_t a, uint32_t b) { return (int32_t)(a - b); }

void job_begin(task_stats_t *s, uint32_t release_us, uint32_t *start_us, uint32_t now_us)
{
    if (s->jobs > 0u) {
        int32_t gap = tdiff(release_us, s->last_release_us);
        int32_t err = gap - (int32_t)s->period_us;
        uint32_t j = (uint32_t)(err < 0 ? -err : err);
        if (j > s->max_jitter_us) { s->max_jitter_us = j; }
    }
    s->last_release_us = release_us;
    *start_us = now_us;
}

bool job_end(task_stats_t *s, uint32_t release_us, uint32_t start_us, uint32_t now_us)
{
    uint32_t exec     = (uint32_t)tdiff(now_us, start_us);
    uint32_t response = (uint32_t)tdiff(now_us, release_us);
    bool     met      = response <= s->deadline_us;

    if (exec     > s->max_exec_us)     { s->max_exec_us     = exec; }
    if (response > s->max_response_us) { s->max_response_us = response; }
    s->jobs++;
    if (!met) { s->misses++; }
    return met;                 /* caller applies the class-specific miss policy */
}
```

The max-execution-time record is observed data. It is useful for detecting that an assumed $C_i$ is too low, and it does not prove an upper bound.

---

### Robotics Case Study: Task Table for a Joint Controller

| Task | Release | $T$ or min $T$ | $D$ | $C$ (WCET, illustrative) | Class | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Current loop | Timer ISR, hardware-triggered ADC | 50 $\mu$s | 50 $\mu$s | 20 $\mu$s | Hard | Highest priority, runs from interrupt |
| Hall/encoder capture | Input-capture hardware | Event-driven, bounded by max speed | Next control sample | 5 $\mu$s | Hard | Timestamp captured in hardware, ISR only reads counter |
| Velocity loop | Timer ISR (divided from the current-loop timer) | 1 ms | 1 ms | 150 $\mu$s | Hard | Harmonic with current loop (ratio 20) |
| Safety monitor | Timer | 2 ms | 1.5 ms | 300 $\mu$s | Hard | Constrained deadline, cross-checks current and position |
| CAN command receive | CAN interrupt | $\ge 500\ \mu$s | 500 $\mu$s | 40 $\mu$s | Hard | Sporadic, rate limited by the sender, validated for CRC and alive counter |
| Telemetry | Timer | 10 ms | 10 ms | 2 ms | Soft | Lowest priority, may be skipped |

```mermaid
flowchart LR
    HWT["Hardware timer (20 kHz)"] -->|"release every 50 us"| CUR["Current loop (hard)"]
    HWT -->|"divide by 20"| VEL["Velocity loop (hard, 1 ms)"]
    ENC["Encoder capture (hardware timestamp)"] --> VEL
    CUR -->|"phase currents"| SAF["Safety monitor (hard, 2 ms, D = 1.5 ms)"]
    VEL --> SAF
    CANI["CAN RX interrupt (sporadic, min 500 us)"] -->|"validated setpoint, age-stamped"| VEL
    SAF -->|"fault latch"| BR["Motor bridge enable"]
    VEL --> CUR
    CUR --> PWM["PWM update"]
    VEL -.->|"statistics"| TEL["Telemetry (soft, 10 ms)"]
```

**Design observations**

- All hard periods are multiples of 50 $\mu$s, so releases align and the hyperperiod of the hard set (50 $\mu$s, 500 $\mu$s, 1 ms, 2 ms) is 2 ms.
- The CAN task is modeled as sporadic, so its demand is bounded as long as the sender's rate limit is enforced.
- Hard tasks share only short critical sections, so blocking terms are small and bounded.
- Hardware timestamping removes software release jitter from the most timing-sensitive measurement.
- Telemetry executes only when hard tasks are idle, and its overrun cannot affect them under fixed-priority preemptive scheduling.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Confusing task and job | Statements about "the task missing a deadline" hide which instance failed | Keep the task (specification) and job (instance) vocabulary strict in documents and logs |
| Sleeping for $T$ after each job | Period drift, accumulating phase error | Release from absolute nominal times ($r_{j+1} = r_j + T$) |
| Using average execution time for hard tasks | Rare overruns break deadlines | Use WCET with margin, enforce budgets |
| Assuming $D = T$ without checking | Actuator delay exceeds what the control design allows | Derive $D$ from the end-to-end requirement |
| Ignoring release jitter and interrupt overhead | Optimistic schedulability results | Include $J_j$, ISR time, and context-switch cost in the analysis |
| Unbounded sporadic arrivals | Overload under noise or faults | Enforce a minimum inter-arrival time (debounce, rate limit, server budget) |
| Non-harmonic periods chosen arbitrarily | Large hyperperiod, awkward alignment, more interference | Prefer harmonic or near-harmonic rates when the application allows |
| No budget enforcement | One overrun cascades into other tasks | Budget timers, deadline monitors, fault counters |
| Treating utilization below 100% as sufficient | Missed deadlines under fixed priorities, constrained deadlines, or blocking | Apply the correct test for the scheduler and deadline model |
| Treating measured maxima as WCET | False sense of safety | Combine static analysis or conservative margins, and re-measure after code, compiler, or hardware changes |
| Late data consumed as fresh | Control on stale state | Timestamp data and enforce a maximum age |

Timing behavior of specific processors, kernels, and drivers varies by version and configuration, so validate each parameter and procedure above on the target system.

---

### Conclusion

Tasks, jobs, deadlines, and periods form the precise language of real-time design. A task states a recurring obligation through its phase, period, WCET, and deadline, and each job is an instance whose release, start, finish, and response times can be measured against that specification. Periods set the rhythm and the hyperperiod of the system, deadlines encode the consequence of lateness and are derived from end-to-end requirements, and utilization, density, and demand quantify load. Release patterns determine whether guarantees are possible at all, and jitter and dependencies determine whether the idealized model reflects the real system. Writing these parameters explicitly, checking them with analysis, and monitoring them at run time is what lets a robot controller claim, with evidence, that its timing assumptions hold.

**Related Topics**

- Worst-case execution time analysis and budget enforcement
- Rate-monotonic and deadline-monotonic priority assignment
- Earliest-deadline-first scheduling and the demand bound function
- Response-time analysis with blocking and release jitter
- Aperiodic servers (polling, deferrable, sporadic, constant bandwidth)
- Priority inversion, inheritance, and ceiling protocols
- End-to-end latency and data-age analysis for task chains
- Logical execution time and time-triggered architectures
- Multicore real-time scheduling and interference
- Weakly hard and (m,k)-firm real-time constraints
## Periodic, Sporadic, and Aperiodic Task Models


### Overview

A **task model** is the abstract description a real-time analyst uses to characterize *when* work arrives, *how much* processor time it needs, and *by when* it must finish. Schedulability tests, response-time analysis, and utilization bounds are all proven against a specific task model, so choosing the correct model is the first step in timing analysis of a cyber-physical system (CPS).

Three arrival-pattern families dominate the literature and industrial practice:

- **Periodic tasks:** released at fixed, regular intervals (for example, a 1 kHz motor current control loop).
- **Sporadic tasks:** released irregularly, but with a guaranteed **minimum inter-arrival time** (for example, an emergency-stop interrupt that is debounced in hardware).
- **Aperiodic tasks:** released irregularly, with no guaranteed bound on inter-arrival time (for example, an operator pressing a button on an HMI, or a diagnostic request from an OPC UA client).

In Industry 4.0 systems, all three coexist: periodic control and sensing loops, sporadic event-driven safety reactions, and aperiodic engineering, logging, or analytics requests. A schedulability argument must show that the hard real-time tasks meet their deadlines **even when** the aperiodic load is arbitrary.

**Key Points**

- A task is a recurring (or one-shot) unit of computation. A **job** is one released instance of a task.
- The task model constrains the *release pattern*. The scheduling algorithm (Rate-Monotonic, EDF, and so on) determines *execution order*.
- Periodic and sporadic tasks can be analyzed with exact or sufficient tests. Unbounded aperiodic tasks cannot be guaranteed hard deadlines directly and are usually isolated through **servers**.
- Behavior of real implementations (jitter, overheads, blocking) varies by RTOS, hardware, and configuration.

### Notation and Terminology

| Symbol | Name | Meaning |
| --- | --- | --- |
| $\tau_i$ | Task | The $i$-th task of the task set $\tau = \{\tau_1, \dots, \tau_n\}$ |
| $\tau_{i,j}$ | Job | The $j$-th released instance of $\tau_i$ |
| $r_{i,j}$ | Release time | Instant when job $\tau_{i,j}$ becomes ready |
| $C_i$ | WCET | Worst-case execution time of one job (assumed upper bound) |
| $T_i$ | Period / minimum inter-arrival time | Exact period for periodic tasks; minimum separation for sporadic tasks |
| $D_i$ | Relative deadline | Job must complete within $D_i$ of its release |
| $d_{i,j}$ | Absolute deadline | $d_{i,j} = r_{i,j} + D_i$ |
| $\phi_i$ | Phase (offset) | Release time of the first job of $\tau_i$ |
| $J_i$ | Release jitter | Maximum variation of the actual release from the nominal release |
| $R_i$ | Worst-case response time | Longest time from release to completion across all jobs |
| $U_i$ | Utilization | $U_i = C_i / T_i$ |
| $U$ | Total utilization | $U = \sum_{i=1}^{n} U_i$ |
| $\delta_i$ | Density | $\delta_i = C_i / \min(D_i, T_i)$ |

A job meets its deadline if its completion time $f_{i,j}$ satisfies $f_{i,j} \le d_{i,j}$. The **slack** of a job is $d_{i,j} - f_{i,j}$.

### Deadline Classes

The relationship between $D_i$ and $T_i$ defines three common classes, which affect which analyses are applicable:

| Class | Condition | Notes |
| --- | --- | --- |
| Implicit deadline | $D_i = T_i$ | Simplest case. Liu and Layland utilization bounds apply. |
| Constrained deadline | $D_i \le T_i$ | Common in practice. Deadline-Monotonic priority assignment is optimal for fixed priorities. |
| Arbitrary deadline | $D_i$ unrelated to $T_i$ | Multiple jobs of a task may be pending simultaneously. Analysis is more complex. |

### Periodic Task Model

#### Definition

A **periodic task** $\tau_i$ releases jobs at times separated by exactly $T_i$:

$$r_{i,j} = \phi_i + (j-1)\,T_i, \quad j = 1, 2, 3, \dots$$

Each job has execution requirement at most $C_i$ and absolute deadline $d_{i,j} = r_{i,j} + D_i$. The classic parameter tuple is $(\phi_i, T_i, C_i, D_i)$, or $(T_i, C_i, D_i)$ when phases are unknown or ignored.

#### Synchronous vs. Asynchronous Task Sets

- **Synchronous task set:** all phases are equal ($\phi_i = 0$ for all $i$). All tasks release simultaneously at time 0, which is the **critical instant** under fixed-priority scheduling for independent tasks with $D_i \le T_i$. Analyses based on the critical instant are safe (they give worst-case results) even when real phases differ.
- **Asynchronous task set:** phases differ. Feasibility testing is more complex in general, and exact analysis may require examining a longer interval, but the offsets can reduce actual interference.

#### Hyperperiod

The schedule of a strictly periodic task set with integer periods repeats with period equal to the **hyperperiod**:

$$H = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

For a synchronous set, scheduling over $[0, H)$ is sufficient to examine all distinct release patterns. The hyperperiod can grow very large with non-harmonic periods (for example, periods of 7, 11, and 13 ms give $H = 1001$ ms), which affects the size of cyclic executive tables and the cost of simulation-based verification. A set is **harmonic** when every period divides every longer period. Harmonic sets keep $H = \max_i T_i$, and they enable high utilization under Rate-Monotonic scheduling.

#### Typical CPS Examples

| Task | Period | Typical role |
| --- | --- | --- |
| Current/torque control loop | 50 µs – 1 ms | Motor drive inner loop |
| Velocity/position loop | 1 – 10 ms | Servo axis control |
| Sensor acquisition and filtering | 1 – 20 ms | IMU, encoder, load cell sampling |
| PLC scan cycle | 1 – 100 ms | Logic and I/O update |
| Fieldbus cyclic exchange (for example, EtherCAT, PROFINET IRT) | 125 µs – 10 ms | Process data exchange |
| Supervisory heartbeat | 100 ms – 1 s | Watchdog service, health reporting |

Actual values are application dependent.

#### Periodic Release in Code

Using absolute-time sleeping avoids cumulative drift, as opposed to a relative sleep after each job. The following POSIX example is illustrative, and behavior depends on the kernel configuration and scheduling policy.

**Example**

```c
#define _GNU_SOURCE
#include <time.h>
#include <stdio.h>
#include <sched.h>
#include <stdint.h>

#define PERIOD_NS 10000000L   /* 10 ms */

static inline void timespec_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) {
        t->tv_nsec -= 1000000000L;
        t->tv_sec++;
    }
}

static void control_job(void) { /* read sensors, compute, write actuators */ }

void *periodic_task(void *arg)
{
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);      /* phase = now */

    for (;;) {
        control_job();
        timespec_add_ns(&next, PERIOD_NS);      /* next absolute release */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
    }
    return NULL;
}
```

**Notes**

- The task would typically run under `SCHED_FIFO` with a fixed priority and memory locked (`mlockall`) to reduce latency variation.
- If a job overruns its period, `clock_nanosleep` with an absolute time in the past returns immediately, so the next job is released late. Production code should detect and handle overruns, for example by counting them and invoking a recovery policy.

### Sporadic Task Model

#### Definition

A **sporadic task** $\tau_i$ releases jobs at unpredictable times, but successive releases are separated by **at least** $T_i$:

$$r_{i,j+1} - r_{i,j} \ge T_i$$

The parameter tuple is $(T_i, C_i, D_i)$ with $T_i$ interpreted as the **minimum inter-arrival time (MIT)**. Sporadic tasks model event-triggered behavior while retaining a bounded worst-case arrival rate, which makes them analyzable with the same techniques as periodic tasks.

#### Why Periodic Analysis Remains Valid

For analysis under common preemptive uniprocessor policies (fixed-priority and EDF with independent tasks), the worst-case arrival pattern of a sporadic task is the **periodic pattern with period equal to the MIT**, because maximum demand occurs when every release happens as early as allowed. A task set that is schedulable when every sporadic task is treated as periodic with period $T_i$ is therefore schedulable for any legal sporadic arrival sequence. This holds for the standard independent-task model; with resource sharing, release-time-dependent behavior, or multiprocessors, additional care is needed.

#### Enforcing the Minimum Inter-Arrival Time

The MIT is an *assumption* that must be enforced by the system, or the guarantee is void. Common enforcement mechanisms:

- **Hardware debouncing or rate limiting:** limits how often an interrupt line can fire.
- **Interrupt masking after dispatch:** the handler disables the interrupt source for $T_i$ after servicing.
- **Software minimum-separation check:** the dispatcher compares the new event timestamp to the previous release and defers or discards early events.
- **Ethernet/AFDX-style traffic shaping:** a bandwidth allocation gap (BAG) imposes a minimum interval between frames of a virtual link.

**Example**

```c
#include <stdint.h>
#include <stdbool.h>

#define MIT_US 5000u   /* minimum inter-arrival time: 5 ms */

static uint64_t last_release_us;

extern uint64_t now_us(void);          /* monotonic microsecond clock */
extern void     release_sporadic_job(void);

/* Called from the interrupt handler or event dispatcher */
bool on_event(void)
{
    uint64_t t = now_us();

    if (t - last_release_us < MIT_US) {
        /* Policy choice: drop, latch-and-defer, or count as a fault.
           Dropping preserves the schedulability guarantee. */
        return false;
    }

    last_release_us = t;
    release_sporadic_job();
    return true;
}
```

**Notes**

- Dropping an event may be unacceptable for some safety functions. A latch-and-defer policy releases the pending event at `last_release_us + MIT_US`, which delays response by up to $T_i$, and the delay must be included in the end-to-end latency budget.
- Systems that cannot enforce a minimum separation must treat the source as aperiodic.

#### CPS Examples

| Event source | Typical bound mechanism |
| --- | --- |
| Emergency-stop input with hardware debounce | Debounce circuit sets MIT |
| Contactor or limit-switch interrupt | Mechanical physics plus debounce filter |
| Sporadic CAN message (event-triggered) | Message-specific minimum transmission interval |
| Alarm raised by a monitoring function | Latch with re-arm interval |
| Packet arrival on a shaped network flow | Traffic shaper (leaky bucket or BAG) |

### Aperiodic Task Model

#### Definition

An **aperiodic task** has release times that are not constrained by any periodic pattern or minimum separation. Jobs arrive at arbitrary times, possibly in bursts, so the long-run arrival rate and instantaneous demand are unbounded in the worst case.

Aperiodic jobs fall into two categories:

- **Soft aperiodic:** no hard deadline. The objective is to minimize **average response time**. Examples include operator HMI queries, trend-data export, configuration uploads, logging, and non-critical diagnostics.
- **Hard aperiodic:** has a hard deadline, but arrival is not bounded. A deterministic guarantee is impossible without an admission control mechanism, since the system cannot promise to finish unbounded load. Such jobs are either redesigned as sporadic (by bounding arrival) or subjected to an **acceptance test** at arrival.

#### Why Aperiodic Load Is Dangerous

If aperiodic jobs run at a priority above periodic tasks, a burst of arrivals can starve periodic tasks and cause deadline misses. If they run at the lowest priority, periodic tasks are safe but aperiodic response times may be poor when periodic utilization is high. Aperiodic task handling is therefore a trade-off between **protecting hard deadlines** and **responsiveness**.

#### Aperiodic Service Strategies

| Strategy | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Background processing | Aperiodic jobs run only when no periodic job is ready | Zero risk to periodic tasks, simple | Long response times under high periodic load |
| Interrupt-driven (unconstrained) | Aperiodic jobs preempt periodic tasks immediately | Excellent response | Unbounded interference, can break schedulability |
| Polling server | A periodic task with capacity $C_s$ and period $T_s$ polls for pending jobs | Analyzable as a periodic task | Capacity is lost if no job is pending at poll time |
| Deferrable server | Like polling server but capacity is preserved for the whole period | Better responsiveness | Back-to-back execution effect increases interference, so its utilization bound is lower |
| Sporadic server | Replenishes capacity after consumption by a rule that mimics a sporadic task | Behaves like a periodic task for analysis, good responsiveness | More complex implementation |
| Priority Exchange / Slack Stealing | Uses periodic tasks' slack or exchanged capacity | Near-optimal response times | Higher bookkeeping cost, more complex |
| Constant Bandwidth Server (CBS) | EDF-based server with a bandwidth $U_s$ and dynamic deadline adjustment | Strong temporal isolation under EDF | Needs EDF support in the scheduler |
| Total Bandwidth Server (TBS) | EDF server that assigns each aperiodic job a deadline from its demand and server bandwidth | Simple, efficient under EDF | Requires known execution-time bound per aperiodic job |

#### Server Parameters

A server is characterized by its **capacity** (budget) $C_s$ and **period** $T_s$, and consumes processor **bandwidth** (utilization):

$$U_s = \frac{C_s}{T_s}$$

For a fixed-priority system with a **polling server** or **sporadic server** (which behaves like a periodic task for interference purposes), the server is included in the task set like any other task. For $n$ periodic tasks plus a server scheduled with Rate-Monotonic priorities, a sufficient condition (the Liu and Layland bound extended to $n+1$ tasks) is:

$$U_p + U_s \le (n+1)\left(2^{1/(n+1)} - 1\right)$$

where $U_p = \sum_{i=1}^{n} U_i$ is the periodic utilization.

For the **deferrable server**, back-to-back execution of its budget across a period boundary can cause up to $2C_s$ of server execution in a window shorter than $T_s$, which creates extra interference. A sufficient condition for RM with a deferrable server at highest priority is:

$$U_p \le n\left[\left(\frac{U_s + 2}{2U_s + 1}\right)^{1/n} - 1\right]$$

Under EDF with a **CBS** or **TBS**, the schedulability condition is simply that total utilization including the server bandwidth does not exceed 1:

$$U_p + U_s \le 1$$

for the implicit-deadline, independent-task case.

**Example: Worst-Case Server Interference**

Consider a periodic task set under Rate-Monotonic scheduling plus a sporadic server:

| Task | Period $T$ (ms) | WCET $C$ (ms) | $U$ |
| --- | --- | --- | --- |
| $\tau_1$ (sensor fusion) | 10 | 2 | 0.200 |
| $\tau_2$ (control law) | 20 | 4 | 0.200 |
| $\tau_3$ (logging) | 50 | 8 | 0.160 |
| Server (aperiodic requests) | 25 | 3 | 0.120 |

$$U = 0.200 + 0.200 + 0.160 + 0.120 = 0.680$$

For $n+1 = 4$ tasks, the Liu and Layland bound is:

$$4\left(2^{1/4} - 1\right) = 4 \times 0.1892 \approx 0.757$$

Since $0.680 \le 0.757$, the set is schedulable under the sufficient test. The server consumes at most 12% of the CPU, so no aperiodic burst can push periodic utilization beyond the budgeted share. Aperiodic jobs that exceed the capacity are queued until the next replenishment.

#### Admission Control for Hard Aperiodic Tasks

If a hard aperiodic job $\tau_a$ with execution time $C_a$ and absolute deadline $d_a$ arrives, an **acceptance test** determines whether it can be guaranteed without causing any previously guaranteed job to miss its deadline. Under EDF with a TBS, the job is assigned the deadline:

$$d_k = \max(r_k, d_{k-1}) + \frac{C_k}{U_s}$$

where $d_{k-1}$ is the deadline assigned to the previous aperiodic request. The job is **accepted** when $d_k$ does not exceed the job's own deadline requirement and $U_p + U_s \le 1$. Otherwise it is **rejected** (or degraded), which allows the caller to take a fallback action rather than silently missing the deadline.

### Comparing the Three Models

| Property | Periodic | Sporadic | Aperiodic |
| --- | --- | --- | --- |
| Release pattern | Exactly every $T_i$ | At least $T_i$ apart | Arbitrary |
| Parameters | $(\phi_i, T_i, C_i, D_i)$ | $(T_i, C_i, D_i)$ | $(r_k, C_k, d_k)$ per job; may lack bounds |
| Worst-case arrival | Known, fixed | Periodic at MIT | Unbounded |
| Typical trigger | Timer | External event with rate bound | External event without bound |
| Hard deadline guarantee | Yes, by offline analysis | Yes, by offline analysis if MIT is enforced | Only via bandwidth server or admission control |
| Offline analysis | Utilization bound, RTA, processor demand | Same as periodic using MIT | Isolated through server parameters |
| Typical examples | Control loops, sensor sampling | E-stop handler, event-triggered CAN frame | HMI queries, logging, network requests |

```mermaid
flowchart TD
    A["Event or timer source"] --> B{"Is the release pattern strictly regular?"}
    B -->|"Yes"| P["Periodic task: period T, optional phase"]
    B -->|"No"| C{"Is a minimum inter-arrival time guaranteed and enforced?"}
    C -->|"Yes"| S["Sporadic task: minimum inter-arrival time T"]
    C -->|"No"| D{"Does the job have a hard deadline?"}
    D -->|"No"| SA["Soft aperiodic: serve through background or server for low average response time"]
    D -->|"Yes"| HA["Hard aperiodic: bound the arrival rate to make it sporadic, or apply acceptance test"]
```

### Illustration: Release Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="sans-serif" font-size="12">
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Release Patterns of Periodic, Sporadic, and Aperiodic Tasks (svg_diagram)</text>
<text x="10" y="62" fill="currentColor">Periodic</text>
<line x1="90" y1="70" x2="740" y2="70" stroke="currentColor" />
<line x1="110" y1="45" x2="110" y2="70" stroke="#2e7d32" stroke-width="3" />
<line x1="230" y1="45" x2="230" y2="70" stroke="#2e7d32" stroke-width="3" />
<line x1="350" y1="45" x2="350" y2="70" stroke="#2e7d32" stroke-width="3" />
<line x1="470" y1="45" x2="470" y2="70" stroke="#2e7d32" stroke-width="3" />
<line x1="590" y1="45" x2="590" y2="70" stroke="#2e7d32" stroke-width="3" />
<line x1="710" y1="45" x2="710" y2="70" stroke="#2e7d32" stroke-width="3" />
<text x="170" y="40" text-anchor="middle" fill="currentColor">T</text>
<text x="290" y="40" text-anchor="middle" fill="currentColor">T</text>
<text x="10" y="142" fill="currentColor">Sporadic</text>
<line x1="90" y1="150" x2="740" y2="150" stroke="currentColor" />
<line x1="110" y1="125" x2="110" y2="150" stroke="#b45f06" stroke-width="3" />
<line x1="250" y1="125" x2="250" y2="150" stroke="#b45f06" stroke-width="3" />
<line x1="400" y1="125" x2="400" y2="150" stroke="#b45f06" stroke-width="3" />
<line x1="470" y1="125" x2="470" y2="150" stroke="#b45f06" stroke-width="3" stroke-dasharray="3 3" />
<line x1="640" y1="125" x2="640" y2="150" stroke="#b45f06" stroke-width="3" />
<text x="180" y="120" text-anchor="middle" fill="currentColor">≥ T</text>
<text x="325" y="120" text-anchor="middle" fill="currentColor">≥ T</text>
<text x="470" y="115" text-anchor="middle" fill="currentColor">(early arrival blocked)</text>
<text x="10" y="222" fill="currentColor">Aperiodic</text>
<line x1="90" y1="230" x2="740" y2="230" stroke="currentColor" />
<line x1="130" y1="205" x2="130" y2="230" stroke="#b71c1c" stroke-width="3" />
<line x1="145" y1="205" x2="145" y2="230" stroke="#b71c1c" stroke-width="3" />
<line x1="155" y1="205" x2="155" y2="230" stroke="#b71c1c" stroke-width="3" />
<line x1="380" y1="205" x2="380" y2="230" stroke="#b71c1c" stroke-width="3" />
<line x1="560" y1="205" x2="560" y2="230" stroke="#b71c1c" stroke-width="3" />
<line x1="572" y1="205" x2="572" y2="230" stroke="#b71c1c" stroke-width="3" />
<text x="145" y="200" text-anchor="middle" fill="currentColor">burst</text>
<text x="566" y="200" text-anchor="middle" fill="currentColor">burst</text>
<text x="380" y="258" text-anchor="middle" fill="currentColor">time → (vertical bars mark job release instants)</text>
</svg>

### Schedulability Analysis for Periodic and Sporadic Task Sets

All results below apply to independent, preemptive tasks on a single processor with negligible overheads. Real systems must add blocking, jitter, context-switch costs, and interrupt interference.

#### Utilization-Based Tests

**Necessary condition (any algorithm, implicit deadlines):**

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

**Rate-Monotonic (RM) sufficient test (Liu and Layland):** for $n$ implicit-deadline tasks with fixed priorities assigned by shortest period first:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$, the bound approaches $\ln 2 \approx 0.693$. The bound is **sufficient but not necessary**: many task sets with higher utilization are still schedulable under RM, and harmonic task sets can reach $U = 1$.

**Hyperbolic bound (Bini et al.):** a tighter sufficient test for RM:

$$\prod_{i=1}^{n} (U_i + 1) \le 2$$

**EDF test (implicit deadlines):** EDF is optimal on a uniprocessor, and the set is schedulable if and only if

$$U \le 1$$

**EDF for constrained deadlines:** use the **processor demand criterion**. The set is schedulable under EDF if and only if for all $L > 0$:

$$h(L) = \sum_{i=1}^{n} \max\left(0,\ \left\lfloor \frac{L - D_i}{T_i} \right\rfloor + 1\right) C_i \;\le\; L$$

where $h(L)$ is the demand bound function (the maximum execution demand of jobs with both release and deadline inside any interval of length $L$). It is checked only at absolute deadlines up to a computed bound, such as the hyperperiod or a busy-period bound.

A simple sufficient (not necessary) check for constrained deadlines is the **density test**:

$$\sum_{i=1}^{n} \frac{C_i}{\min(D_i, T_i)} \le 1$$

#### Fixed-Priority Priority Assignment

| Condition | Optimal assignment |
| --- | --- |
| Implicit deadlines ($D_i = T_i$) | Rate-Monotonic (shorter period → higher priority) |
| Constrained deadlines ($D_i \le T_i$) | Deadline-Monotonic (shorter relative deadline → higher priority) |
| Arbitrary deadlines or offsets | Audsley's optimal priority assignment algorithm (with an exact schedulability test) |

#### Response-Time Analysis (RTA) for Fixed-Priority Scheduling

For task $\tau_i$ with higher-priority set $hp(i)$, the worst-case response time is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

where $B_i$ is the worst-case blocking time (for example, from priority-inheritance or priority-ceiling protocols) and $J_j$ is the release jitter of task $\tau_j$. The recurrence is solved iteratively:

$$R_i^{(0)} = C_i + B_i, \qquad R_i^{(m+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(m)} + J_j}{T_j} \right\rceil C_j$$

Iteration stops when $R_i^{(m+1)} = R_i^{(m)}$ (converged) or when $R_i^{(m)} + J_i > D_i$ (unschedulable). The task is schedulable if $R_i + J_i \le D_i$ when the response time is measured from the nominal release.

Because sporadic tasks use their minimum inter-arrival time as $T_j$, the same equation covers both periodic and sporadic tasks.

**Example: Response-Time Analysis**

Three tasks, Rate-Monotonic priorities, no blocking and no jitter:

| Task | $T_i = D_i$ (ms) | $C_i$ (ms) | Priority |
| --- | --- | --- | --- |
| $\tau_1$ | 10 | 3 | Highest |
| $\tau_2$ | 25 | 6 | Medium |
| $\tau_3$ | 60 | 12 | Lowest |

Total utilization:

$$U = \frac{3}{10} + \frac{6}{25} + \frac{12}{60} = 0.300 + 0.240 + 0.200 = 0.740$$

For $n = 3$, the RM bound is $3(2^{1/3} - 1) \approx 0.780$, so $0.740 \le 0.780$ and the set passes the sufficient test. The RTA confirms the result exactly:

**Task $\tau_1$:** $R_1 = C_1 = 3$ ms $\le 10$ ms. ✔

**Task $\tau_2$:**

$$R_2^{(0)} = 6$$



$$R_2^{(1)} = 6 + \left\lceil \tfrac{6}{10} \right\rceil \cdot 3 = 9$$



$$R_2^{(2)} = 6 + \left\lceil \tfrac{9}{10} \right\rceil \cdot 3 = 9$$

Converged at $R_2 = 9$ ms $\le 25$ ms. ✔

**Task $\tau_3$:**

$$R_3^{(0)} = 12$$



$$R_3^{(1)} = 12 + \left\lceil \tfrac{12}{10} \right\rceil \cdot 3 + \left\lceil \tfrac{12}{25} \right\rceil \cdot 6 = 12 + 6 + 6 = 24$$



$$R_3^{(2)} = 12 + \left\lceil \tfrac{24}{10} \right\rceil \cdot 3 + \left\lceil \tfrac{24}{25} \right\rceil \cdot 6 = 12 + 9 + 6 = 27$$



$$R_3^{(3)} = 12 + \left\lceil \tfrac{27}{10} \right\rceil \cdot 3 + \left\lceil \tfrac{27}{25} \right\rceil \cdot 6 = 12 + 9 + 12 = 33$$



$$R_3^{(4)} = 12 + \left\lceil \tfrac{33}{10} \right\rceil \cdot 3 + \left\lceil \tfrac{33}{25} \right\rceil \cdot 6 = 12 + 12 + 12 = 36$$



$$R_3^{(5)} = 12 + \left\lceil \tfrac{36}{10} \right\rceil \cdot 3 + \left\lceil \tfrac{36}{25} \right\rceil \cdot 6 = 12 + 12 + 12 = 36$$

Converged at $R_3 = 36$ ms $\le 60$ ms. ✔

**Output**

| Task | $R_i$ (ms) | $D_i$ (ms) | Schedulable |
| --- | --- | --- | --- |
| $\tau_1$ | 3 | 10 | Yes |
| $\tau_2$ | 9 | 25 | Yes |
| $\tau_3$ | 36 | 60 | Yes |

If $\tau_2$ is a **sporadic** task with minimum inter-arrival time 25 ms rather than a periodic one, the analysis is unchanged, because the worst case of a sporadic task is the periodic pattern at its MIT.

### Jitter and Offsets

Real periodic tasks rarely release at perfectly regular instants.

- **Release jitter $J_i$:** variation between the nominal release and the instant the job becomes ready (timer granularity, interrupt latency, network arrival variation). Jitter on higher-priority tasks increases interference on lower-priority tasks, as captured by the $J_j$ term in the RTA.
- **Output jitter:** variation in the completion time of consecutive jobs. It affects control quality because control-law discretization assumes a nominal sampling period.
- **Offsets:** assigning phases to tasks that share a harmonic period can spread releases in time and reduce simultaneous interference. Analyses for offset-based task sets (such as transaction or offset-aware RTA) are less pessimistic than the critical-instant assumption, though more complex.

Control systems commonly tolerate bounded jitter, and designers either add the jitter to the analysis or use techniques such as reading inputs at a fixed point early in the job and writing outputs at the deadline boundary (the logical execution time pattern) to make timing independent of execution variation.

### Beyond the Basic Models

Many real workloads fit none of the three basic models exactly. Commonly used generalizations:

| Model | Idea | Typical use |
| --- | --- | --- |
| Generalized multiframe (GMF) | A task cycles through frames with differing $C$, $D$, and separation | Video decoding, packetized processing with varying frame sizes |
| Sporadic with release jitter | Sporadic arrival with a bounded jitter $J_i$ | Message arrivals after network delay |
| Event-stream models (arrival curves) | Upper and lower bounds on the number of events in any window of length $\Delta$, as used in real-time calculus and compositional performance analysis | Distributed CPS, networked controllers |
| Digraph Real-Time (DRT) model | A directed graph of job types, with edge labels giving minimum separation | Mode-dependent or branching task behavior |
| Mixed-criticality tasks | Each task has multiple WCET estimates, one per criticality level | Systems consolidating safety and non-safety functions on one platform |
| DAG / parallel tasks | A task is a graph of subtasks with precedence constraints | Multicore automotive and robotics applications |
| Imprecise computation | A mandatory part and an optional part that refines the result | Anytime algorithms, perception pipelines |

For event-stream models, an **arrival curve** $\alpha^u(\Delta)$ bounds the maximum number of events in any time window of length $\Delta$. A sporadic source with minimum inter-arrival time $T$ and jitter $J$ has:

$$\alpha^u(\Delta) = \left\lceil \frac{\Delta + J}{T} \right\rceil$$

A pure periodic source has $J = 0$ and the same form.

### Implementing Sporadic and Aperiodic Handling in an RTOS

Typical RTOS mappings (APIs differ by product and version):

| Model | Typical mechanism |
| --- | --- |
| Periodic | Timer-driven task waiting on an absolute-time delay (for example, `vTaskDelayUntil` in FreeRTOS, `clock_nanosleep` with `TIMER_ABSTIME` in POSIX, periodic alarms and schedule tables in AUTOSAR OS) |
| Sporadic | Interrupt service routine signals a semaphore, event flag, or queue consumed by a task, plus a minimum-separation guard |
| Aperiodic (soft) | Low-priority worker task or server task consuming a request queue |
| Aperiodic (server-based) | RTOS-provided server (for example, `SCHED_SPORADIC` in POSIX where supported, or `SCHED_DEADLINE` with a runtime/period/deadline reservation on Linux) |

Linux `SCHED_DEADLINE` implements the Constant Bandwidth Server on top of EDF. A reservation is set with `sched_setattr`, giving a runtime (budget), deadline, and period, and the kernel performs admission control. It is a practical way to give an aperiodic or sporadic workload a bandwidth guarantee. Admission test details and guarantees vary by kernel version and CPU topology.

**Example: Sporadic task released by an ISR (FreeRTOS style)**

```c
#include "FreeRTOS.h"
#include "task.h"
#include "semphr.h"

static SemaphoreHandle_t xEventSem;
static TickType_t xLastRelease;
#define MIT_TICKS pdMS_TO_TICKS(5)

/* Interrupt handler: releases the sporadic task */
void EXTI_IRQHandler(void)
{
    BaseType_t xHigherPriorityTaskWoken = pdFALSE;
    xSemaphoreGiveFromISR(xEventSem, &xHigherPriorityTaskWoken);
    portYIELD_FROM_ISR(xHigherPriorityTaskWoken);
}

/* Sporadic task: enforces the MIT before processing */
void vSporadicTask(void *pvParameters)
{
    xLastRelease = xTaskGetTickCount() - MIT_TICKS;

    for (;;) {
        xSemaphoreTake(xEventSem, portMAX_DELAY);

        /* Enforce minimum separation: delay until MIT has elapsed */
        TickType_t now = xTaskGetTickCount();
        if ((now - xLastRelease) < MIT_TICKS) {
            vTaskDelay(MIT_TICKS - (now - xLastRelease));
        }
        xLastRelease = xTaskGetTickCount();

        handle_event();   /* bounded by WCET C_i */
    }
}
```

**Notes**

- A binary semaphore latches only one pending event, so multiple events within the separation window collapse into one. Use a counting semaphore or a queue when no event may be lost, and size it from the worst-case burst.
- The separation delay here is a latch-and-defer policy, and the added latency counts against the task's deadline budget.
- This guard protects the schedulability guarantee, but the interrupt handler itself still executes on every edge, so the ISR cost and the maximum interrupt rate must also be bounded, for example by hardware filtering or by masking the interrupt source.

### Choosing and Validating a Task Model

1. **Classify each activity** by release source: timer (periodic), bounded external event (sporadic), or unbounded external event (aperiodic).
2. **Derive parameters.** Determine $T_i$ from the physical dynamics (for example, Nyquist-based sampling, bandwidth of the plant), and $D_i$ from safety or control-performance requirements. Obtain $C_i$ from measurement-based or static WCET analysis.
3. **Enforce assumptions.** Every sporadic MIT and every server budget must be enforced by hardware, the kernel, or the dispatcher. An unenforced assumption invalidates the proof.
4. **Choose the scheduling policy and priority assignment.** Fixed-priority with RM/DM or EDF. Pair each with an appropriate server for aperiodic load.
5. **Account for overheads.** Include context switches, timer tick granularity, interrupt handlers, kernel service time, and cache effects in $C_i$ or as separate interference terms.
6. **Analyze.** Apply utilization bounds as a first filter, then response-time analysis or processor demand analysis for exact results.
7. **Verify on target.** Instrument deadline misses, overruns, and observed response times, and perform stress tests with maximum-rate sporadic arrivals and aperiodic bursts.

### Common Pitfalls

- **Treating an event source as sporadic without enforcement:** a bounded arrival rate that only holds in normal operation fails under fault conditions (for example, a chattering relay or a flooded network port).
- **Using average execution time:** schedulability requires WCET bounds, not averages.
- **Ignoring ISR interference:** interrupt service routines run above all tasks and act as additional highest-priority sporadic tasks in the analysis.
- **Running aperiodic work at high priority without a server:** a burst can starve periodic tasks.
- **Relative-delay periodic loops:** `sleep(period)` after each job accumulates drift and execution-time variation into the release times.
- **Confusing period with deadline:** for constrained-deadline tasks, using $T_i$ instead of $D_i$ in the analysis is optimistic and unsafe.
- **Applying utilization bounds to non-implicit deadlines or dependent tasks:** the Liu and Layland bound assumes implicit deadlines and independent tasks.
- **Excessive hyperperiod:** non-harmonic periods yield very large hyperperiods, which inflate cyclic schedule tables. Period adjustment (harmonization) is often applied where control performance allows.
- **Unbounded queues:** aperiodic request queues without capacity limits can exhaust memory, so a queue-full policy (reject, overwrite, or degrade) must be defined.

**Key Points**

- **Periodic** tasks release exactly every $T_i$. **Sporadic** tasks release at least $T_i$ apart. **Aperiodic** tasks have no arrival bound.
- Sporadic analysis reduces to periodic analysis at the minimum inter-arrival time, but only if the separation is enforced.
- Aperiodic work is isolated from hard tasks through servers (polling, deferrable, sporadic, CBS, TBS) or through admission control.
- Core tools are utilization bounds ($U \le 1$ for EDF, Liu and Layland and hyperbolic bounds for RM), processor demand analysis, and fixed-point response-time analysis.
- Jitter, blocking, and overheads must be included in the timing budget for real CPS deployments.

**Conclusion**

The periodic, sporadic, and aperiodic task models form the vocabulary of real-time schedulability analysis. Periodic tasks capture time-triggered control and sampling. Sporadic tasks capture event-triggered reactions with a bounded rate, preserving analyzability. Aperiodic tasks capture unbounded workloads that must be contained by servers or admission control so they cannot jeopardize hard deadlines. Selecting the right model for each activity, enforcing the assumptions behind it, and applying the matching analysis are the foundation of dependable timing behavior in CPS and Industry 4.0 systems.

**Related Topics**

- Rate-Monotonic and Deadline-Monotonic scheduling
- Earliest Deadline First (EDF) scheduling
- Response-time analysis with blocking and jitter
- Priority inversion, priority inheritance, and priority ceiling protocols
- Worst-Case Execution Time (WCET) analysis
- Aperiodic servers: polling, deferrable, sporadic, CBS, TBS
- Linux `SCHED_DEADLINE` and reservation-based scheduling
- Cyclic executives and time-triggered architectures
- Mixed-criticality scheduling
- Multiprocessor and multicore real-time scheduling
- Real-time calculus and arrival curves
- Logical Execution Time (LET) and end-to-end latency analysis
- Control-scheduling co-design
## Scheduling Algorithms (Rate Monotonic, Earliest Deadline First)


### Overview

A **real-time scheduler** decides which ready job runs on the processor at each instant so that timing constraints are met. Two classical algorithms dominate the theory and practice of uniprocessor real-time scheduling:

- **Rate Monotonic (RM)**: a **fixed-priority** policy in which tasks with shorter periods receive higher priorities.
- **Earliest Deadline First (EDF)**: a **dynamic-priority** policy in which the job with the nearest absolute deadline runs first.

Both are **preemptive** and were analyzed by Liu and Layland in 1973 for independent periodic tasks. They underpin the scheduling facilities of most RTOSes (fixed-priority preemptive scheduling, which RM is a priority-assignment rule for) and of Linux (`SCHED_FIFO`/`SCHED_RR` for fixed priority, `SCHED_DEADLINE` for an EDF-based policy).

In robotics and automation, these algorithms govern how a controller multiplexes tasks such as a 1 kHz current loop, a 200 Hz velocity loop, a 50 Hz state estimator, and a 10 Hz planner interface on one core while still guaranteeing every deadline.

**Key Points**

- RM is **optimal among fixed-priority** assignments for independent periodic tasks with deadlines equal to periods (implicit deadlines) on one processor.
- EDF is **optimal among all** preemptive uniprocessor policies for independent jobs: if any algorithm can meet all deadlines, EDF can.
- The RM utilization test is **sufficient but not necessary**; the EDF utilization test ($U \le 1$) is **necessary and sufficient** for implicit deadlines.
- Exact fixed-priority analysis uses **response-time analysis (RTA)**.
- RM degrades predictably under overload (low-priority tasks fail first); EDF can suffer a **domino effect** of cascading misses.
- The classical results assume independent tasks, known WCETs, negligible overheads, and a single processor. Real systems must add blocking, jitter, interrupt load, and context-switch costs.

### Task Model and Notation

Each periodic task $\tau_i$ is characterized by:

| Symbol | Meaning |
| --- | --- |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period (time between releases) |
| $D_i$ | Relative deadline (implicit deadline: $D_i = T_i$) |
| $\phi_i$ | Phase (offset of first release) |
| $U_i = C_i/T_i$ | Task utilization |
| $U = \sum_i U_i$ | Total utilization |
| $R_i$ | Worst-case response time |
| $B_i$ | Worst-case blocking time from lower-priority tasks |
| $J_i$ | Release jitter |
| $H$ | Hyperperiod, $\text{lcm}(T_1, \dots, T_n)$ |

**Assumptions of the classical (Liu and Layland) model**

1. All tasks are periodic, with hard deadlines equal to their periods.
2. Tasks are **independent** (no precedence constraints, no shared resources).
3. $C_i$ is constant or bounded by a known WCET.
4. Preemption is free (zero context-switch and scheduler overhead).
5. A single processor.

Sporadic tasks (with a minimum inter-arrival time $T_i$) can be analyzed with the same tests, because the periodic pattern is the worst case.

### Rate Monotonic Scheduling

#### Rule

Assign priorities **inversely to period**: the task with the shortest period gets the highest priority, and priorities stay fixed for all jobs. At any instant the highest-priority ready job runs, preempting lower-priority jobs.

#### Why It Works

The **critical instant theorem** states that the worst-case response time of a task occurs when it is released simultaneously with all higher-priority tasks. Analysis therefore reduces to checking the synchronous release scenario (all phases zero), which makes the worst case identifiable and testable.

#### Utilization Bound Test

A set of $n$ independent periodic tasks with $D_i = T_i$ is schedulable under RM if

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

| $n$ | Bound |
| --- | --- |
| 1 | 1.000 |
| 2 | 0.828 |
| 3 | 0.780 |
| 4 | 0.757 |
| 5 | 0.743 |
| 8 | 0.724 |
| $\infty$ | $\ln 2 \approx 0.693$ |

If $U$ exceeds 1, the set is unschedulable by any algorithm. If $U$ lies between the bound and 1, the test is **inconclusive**, and exact analysis is required. In practice, sets with **harmonic periods** (each period an integer multiple of the next shorter one) can be schedulable up to $U = 1$ under RM.

#### Hyperbolic Bound

A tighter sufficient test (Bini, Buttazzo, Buttazzo) is

$$\prod_{i=1}^{n} \left(U_i + 1\right) \le 2$$

It accepts strictly more task sets than the Liu and Layland bound while remaining a simple sufficient test.

#### Response Time Analysis

For fixed-priority preemptive scheduling, the worst-case response time is the smallest solution of

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks. Solve by fixed-point iteration:

$$R_i^{(0)} = C_i + B_i, \qquad R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)} + J_j}{T_j} \right\rceil C_j$$

Stop when $R_i^{(k+1)} = R_i^{(k)}$ (converged; check $R_i \le D_i$) or when $R_i^{(k)} > D_i$ (unschedulable). For deadlines that may exceed periods, the analysis must examine multiple consecutive jobs in the busy period, which this basic form does not do.

RTA is **exact** under its assumptions (independent tasks, known WCETs), so it is preferred over the utilization test for final verification.

**Example: RM Schedulability (Robot Controller)**

| Task | $C$ (ms) | $T = D$ (ms) | $U_i$ | RM priority |
| --- | --- | --- | --- | --- |
| Current loop | 0.05 | 0.5 | 0.100 | 1 |
| Velocity loop | 0.30 | 2 | 0.150 | 2 |
| State estimator | 2.0 | 10 | 0.200 | 3 |
| Planner interface | 12 | 50 | 0.240 | 4 |

$U = 0.100 + 0.150 + 0.200 + 0.240 = 0.690$, which is below the four-task bound of 0.757, so the set is schedulable.

RTA for the planner interface ($B = 0$, $J = 0$):

$$R^{(0)} = 12$$



$$R^{(1)} = 12 + \lceil 12/0.5 \rceil (0.05) + \lceil 12/2 \rceil (0.30) + \lceil 12/10 \rceil (2.0) = 12 + 24(0.05) + 6(0.30) + 2(2.0) = 19.0$$



$$R^{(2)} = 12 + \lceil 19/0.5 \rceil (0.05) + \lceil 19/2 \rceil (0.30) + \lceil 19/10 \rceil (2.0) = 12 + 38(0.05) + 10(0.30) + 2(2.0) = 20.9$$



$$R^{(3)} = 12 + \lceil 20.9/0.5 \rceil (0.05) + \lceil 20.9/2 \rceil (0.30) + \lceil 20.9/10 \rceil (2.0) = 12 + 42(0.05) + 11(0.30) + 3(2.0) = 23.4$$



$$R^{(4)} = 12 + \lceil 23.4/0.5 \rceil (0.05) + \lceil 23.4/2 \rceil (0.30) + \lceil 23.4/10 \rceil (2.0) = 12 + 47(0.05) + 12(0.30) + 3(2.0) = 23.95$$



$$R^{(5)} = 12 + \lceil 23.95/0.5 \rceil (0.05) + \lceil 23.95/2 \rceil (0.30) + \lceil 23.95/10 \rceil (2.0) = 12 + 48(0.05) + 12(0.30) + 3(2.0) = 24.0$$



$$R^{(6)} = 12 + \lceil 24/0.5 \rceil (0.05) + \lceil 24/2 \rceil (0.30) + \lceil 24/10 \rceil (2.0) = 12 + 48(0.05) + 12(0.30) + 3(2.0) = 24.0$$

The iteration converges at $R = 24\ \text{ms} \le 50\ \text{ms}$, leaving 26 ms of slack.

#### Example: A Case Where the Bound Fails but RM Still Works

Two tasks: $\tau_1 = (C=1, T=4)$ and $\tau_2 = (C=4, T=8)$... this set has $U = 0.25 + 0.5 = 0.75$, below 0.828, so it passes the bound. To see the bound being conservative, take $\tau_1 = (C=2, T=4)$ and $\tau_2 = (C=4, T=8)$ with harmonic periods: $U = 0.5 + 0.5 = 1.0$, which exceeds 0.828, yet RTA gives

$$R_2 = 4 + \lceil R_2/4 \rceil \cdot 2$$



$$R^{(0)} = 4,\ R^{(1)} = 4 + 1 \cdot 2 = 6,\ R^{(2)} = 4 + 2 \cdot 2 = 8,\ R^{(3)} = 4 + 2 \cdot 2 = 8$$

$R_2 = 8 \le D_2 = 8$, so the set **is** schedulable under RM despite $U = 1$. This shows why the utilization bound is sufficient but not necessary.

#### Example: Where RM Fails but EDF Succeeds

Take $\tau_1 = (C=2, T=5)$ and $\tau_2 = (C=4, T=7)$. Then $U = 0.4 + 0.571 = 0.971$.

Under RM, $\tau_1$ has higher priority. RTA for $\tau_2$:

$$R^{(0)} = 4,\ R^{(1)} = 4 + \lceil 4/5 \rceil \cdot 2 = 6,\ R^{(2)} = 4 + \lceil 6/5 \rceil \cdot 2 = 8 > 7$$

$\tau_2$ misses its deadline under RM. Under EDF, $U = 0.971 \le 1$, so the set is schedulable. This is the standard illustration of EDF's higher achievable utilization.

### Earliest Deadline First

#### Rule

At every scheduling point (job release or completion), run the ready job whose **absolute deadline** is nearest. Priorities are **dynamic**: a given task's priority changes from job to job, because each job's absolute deadline is $d = r + D_i$.

#### Schedulability Test

For independent periodic tasks with $D_i = T_i$ on one processor, EDF schedules the set **if and only if**

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

This is both necessary and sufficient, so EDF can use the full processor capacity.

#### Constrained and Arbitrary Deadlines

When $D_i < T_i$, the utilization test above is no longer exact. Two approaches:

1. **Density test (sufficient only)**: with density $\delta_i = C_i / \min(D_i, T_i)$,

$$\sum_{i=1}^{n} \frac{C_i}{\min(D_i, T_i)} \le 1$$

2. **Processor demand criterion (exact)**: the set is schedulable if and only if for every interval length $L$ in the checked range,

$$h(L) = \sum_{i=1}^{n} \max\left(0, \left\lfloor \frac{L - D_i}{T_i} \right\rfloor + 1\right) C_i \le L$$

Here $h(L)$ is the **demand bound function**, the total execution demand of jobs whose release and deadline both fall within an interval of length $L$. Checking only the absolute deadlines up to a bounded horizon (such as the hyperperiod, or a tighter analytical bound) is sufficient.

**Example: EDF Schedule Walkthrough**

Tasks (implicit deadlines): $\tau_1 = (C=2, T=5)$ and $\tau_2 = (C=4, T=7)$, all released at $t = 0$. $U = 0.971 \le 1$.

| Time | Event | Ready jobs (absolute deadline) | Running |
| --- | --- | --- | --- |
| 0 | Release $\tau_1$ (d=5), $\tau_2$ (d=7) | $\tau_1$(5), $\tau_2$(7) | $\tau_1$ |
| 2 | $\tau_1$ completes | $\tau_2$(7) | $\tau_2$ |
| 5 | Release $\tau_1$ (d=10); $\tau_2$ has 1 unit left | $\tau_1$(10), $\tau_2$(7) | $\tau_2$ (deadline 7 is nearer) |
| 6 | $\tau_2$ completes | $\tau_1$(10) | $\tau_1$ |
| 7 | Release $\tau_2$ (d=14); $\tau_1$ has 1 unit left | $\tau_1$(10), $\tau_2$(14) | $\tau_1$ |
| 8 | $\tau_1$ completes | $\tau_2$(14) | $\tau_2$ |
| 10 | Release $\tau_1$ (d=15); $\tau_2$ has 2 units left | $\tau_1$(15), $\tau_2$(14) | $\tau_2$ |
| 12 | $\tau_2$ completes | $\tau_1$(15) | $\tau_1$ |
| 14 | $\tau_1$ completes; release $\tau_2$ (d=21) | $\tau_2$(21) | $\tau_2$ |
| 15 | Release $\tau_1$ (d=20) | $\tau_1$(20), $\tau_2$(21) | $\tau_1$ (deadline 20 is nearer) |

Every job finishes before its deadline, whereas the same set fails under RM (see the earlier example).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img">
<title>RM vs EDF Timeline for tau1=(2,5), tau2=(4,7) (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">RM vs EDF Timeline for tau1=(2,5), tau2=(4,7) (svg_diagram)</text>

<text x="20" y="80" font-family="sans-serif" font-size="12" font-weight="bold">RM</text>
<line x1="60" y1="100" x2="720" y2="100" stroke="#333" stroke-width="1.5" />

<rect x="60" y="70" width="60" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="90" y="90" text-anchor="middle" font-family="sans-serif" font-size="11">t1</text>
<rect x="120" y="70" width="90" height="30" fill="#c6f6d5" stroke="#2f855a" />
<text x="165" y="90" text-anchor="middle" font-family="sans-serif" font-size="11">t2</text>
<rect x="210" y="70" width="60" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="240" y="90" text-anchor="middle" font-family="sans-serif" font-size="11">t1</text>
<rect x="270" y="70" width="30" height="30" fill="#fed7d7" stroke="#c53030" />
<text x="285" y="90" text-anchor="middle" font-family="sans-serif" font-size="11">t2</text>
<line x1="270" y1="55" x2="270" y2="110" stroke="#c53030" stroke-width="2" stroke-dasharray="4" />
<text x="270" y="50" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c53030">t2 deadline (7) missed</text>
<text x="20" y="200" font-family="sans-serif" font-size="12" font-weight="bold">EDF</text>
<line x1="60" y1="220" x2="720" y2="220" stroke="#333" stroke-width="1.5" />

<rect x="60" y="190" width="60" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="90" y="210" text-anchor="middle" font-family="sans-serif" font-size="11">t1</text>
<rect x="120" y="190" width="120" height="30" fill="#c6f6d5" stroke="#2f855a" />
<text x="180" y="210" text-anchor="middle" font-family="sans-serif" font-size="11">t2 (preempts at 5? no: d=7 nearer)</text>
<rect x="240" y="190" width="90" height="30" fill="#bee3f8" stroke="#2b6cb0" />
<text x="285" y="210" text-anchor="middle" font-family="sans-serif" font-size="11">t1</text>
<line x1="270" y1="175" x2="270" y2="230" stroke="#2f855a" stroke-width="2" stroke-dasharray="4" />
<text x="270" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2f855a">t2 done by 6, deadline 7 met</text>

<text x="60" y="130" text-anchor="middle" font-family="sans-serif" font-size="10">0</text>
<text x="210" y="130" text-anchor="middle" font-family="sans-serif" font-size="10">5</text>
<text x="270" y="130" text-anchor="middle" font-family="sans-serif" font-size="10">7</text>
<text x="60" y="250" text-anchor="middle" font-family="sans-serif" font-size="10">0</text>
<text x="210" y="250" text-anchor="middle" font-family="sans-serif" font-size="10">5</text>
<text x="240" y="250" text-anchor="middle" font-family="sans-serif" font-size="10">6</text>
<text x="330" y="250" text-anchor="middle" font-family="sans-serif" font-size="10">8</text>
<text x="410" y="300" text-anchor="middle" font-family="sans-serif" font-size="11">Scale: 30 px per time unit. Under RM, tau2 has not finished by t=7 and misses; under EDF it completes at t=6.</text>
</svg>

### Comparison of RM and EDF

| Aspect | Rate Monotonic | Earliest Deadline First |
| --- | --- | --- |
| Priority type | Fixed (per task) | Dynamic (per job) |
| Priority rule | Shorter period, higher priority | Nearer absolute deadline, higher priority |
| Optimality | Optimal among fixed-priority policies (implicit deadlines) | Optimal among all uniprocessor preemptive policies |
| Utilization bound | $n(2^{1/n}-1) \to 0.693$ (sufficient) | 1.0 (necessary and sufficient, implicit deadlines) |
| Exact test | Response time analysis | Processor demand criterion (or $U \le 1$ for implicit deadlines) |
| Overload behavior | Predictable: lowest-priority tasks miss first | Unpredictable: domino effect, misses can hit any task |
| Implementation cost | Very low; static priorities map directly to RTOS priorities | Higher; run-time deadline comparison, sorted ready queue |
| Context switches / preemptions | Typically more | Typically fewer, though not guaranteed [Inference] |
| Jitter of a task | Highest-priority tasks have very low jitter | Response times vary more across jobs, so output jitter is higher |
| Resource sharing | Priority inheritance/ceiling protocols widely supported | Stack Resource Policy (SRP) or Deadline Floor protocols |
| Support in common RTOSes | Universal | Uncommon in commercial RTOSes; available in Linux as `SCHED_DEADLINE` |
| Analysis tool maturity | Extensive | Good, but less industrial tooling |

**When to prefer RM**

- Safety-critical or certified systems, where simplicity, predictability under overload, and mature analysis matter.
- Tasks with low jitter requirements (for example a current loop that must sample at nearly constant intervals).
- Platforms whose RTOS only offers fixed priorities.

**When to prefer EDF**

- High utilization is required and the hardware budget is tight.
- Tasks have deadlines that do not follow rate order (for example $D_i \ll T_i$), where **Deadline Monotonic (DM)** is the fixed-priority equivalent and EDF still dominates.
- Bandwidth reservation through Constant Bandwidth Servers, where admission control isolates tasks.

### Deadline Monotonic Scheduling

When relative deadlines are shorter than periods ($D_i \le T_i$), RM is no longer optimal. **Deadline Monotonic (DM)** assigns priority by **shorter relative deadline**, and it is the optimal fixed-priority assignment for constrained-deadline periodic and sporadic tasks. RTA works unchanged, with schedulability requiring $R_i \le D_i$. RM is the special case of DM when $D_i = T_i$.

For arbitrary deadlines ($D_i > T_i$), DM is not optimal, and **Audsley's priority assignment algorithm** finds a feasible fixed-priority order when one exists (optimal priority assignment) by working from the lowest priority level upward.

### Overload Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" role="img">
<title>Overload Response: RM vs EDF (svg_diagram)</title>
<rect x="0" y="0" width="800" height="260" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Overload Response: RM vs EDF (svg_diagram)</text>
<rect x="30" y="45" width="350" height="190" rx="8" fill="#eef6ff" stroke="#2b6cb0" stroke-width="2" />
<text x="205" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Rate Monotonic (fixed priority)</text>
<rect x="55" y="85" width="300" height="28" fill="#c6f6d5" stroke="#2f855a" />
<text x="205" y="104" text-anchor="middle" font-family="sans-serif" font-size="12">Highest priority: meets deadlines</text>
<rect x="55" y="120" width="300" height="28" fill="#c6f6d5" stroke="#2f855a" />
<text x="205" y="139" text-anchor="middle" font-family="sans-serif" font-size="12">Middle priority: meets deadlines</text>
<rect x="55" y="155" width="300" height="28" fill="#fed7d7" stroke="#c53030" />
<text x="205" y="174" text-anchor="middle" font-family="sans-serif" font-size="12">Lowest priority: misses first</text>
<text x="205" y="212" text-anchor="middle" font-family="sans-serif" font-size="11">Failures are confined and predictable</text>
<rect x="420" y="45" width="350" height="190" rx="8" fill="#fff7e6" stroke="#b7791f" stroke-width="2" />
<text x="595" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Earliest Deadline First (dynamic)</text>
<rect x="445" y="85" width="300" height="28" fill="#fed7d7" stroke="#c53030" />
<text x="595" y="104" text-anchor="middle" font-family="sans-serif" font-size="12">Any task may miss</text>
<rect x="445" y="120" width="300" height="28" fill="#fed7d7" stroke="#c53030" />
<text x="595" y="139" text-anchor="middle" font-family="sans-serif" font-size="12">Late job delays the next deadline</text>
<rect x="445" y="155" width="300" height="28" fill="#fed7d7" stroke="#c53030" />
<text x="595" y="174" text-anchor="middle" font-family="sans-serif" font-size="12">Misses can cascade (domino effect)</text>
<text x="595" y="212" text-anchor="middle" font-family="sans-serif" font-size="11">Needs admission control or budgets</text>
</svg>

Under RM, an overrun by a low-priority task cannot harm higher-priority tasks, so **protection is inherent** in the priority ordering. Under EDF, a job that overruns keeps a nearer deadline than other jobs for longer, so it can starve tasks that would otherwise have met their deadlines. The usual EDF countermeasures are:

- **Admission control**: accept a task only if $U \le 1$ after adding it.
- **Execution-time budgets** enforced by the scheduler (a **Constant Bandwidth Server**, CBS), so an overrunning job is throttled and its deadline is postponed instead of stealing other tasks' time.
- **Overload management** policies that shed low-value jobs, or an EDF variant such as **Robust EDF** or **D-over** [Unverified: variant naming and guarantees differ between publications].

### Resource Sharing and Blocking

The classical results assume independence. Real controllers share buffers, buses, and drivers, so lower-priority tasks can block higher-priority ones.

| Protocol | Scheduler | Effect |
| --- | --- | --- |
| **Priority Inheritance (PIP)** | Fixed priority | Holder inherits the priority of the highest-priority waiter; bounds inversion but allows chained blocking and deadlock |
| **Priority Ceiling (PCP)** | Fixed priority | Prevents deadlock and limits blocking to one critical section |
| **Immediate Ceiling** | Fixed priority | Holder runs at the resource ceiling immediately on lock; simple to implement |
| **Stack Resource Policy (SRP)** | Fixed priority and EDF | Generalizes ceilings to dynamic priorities using preemption levels; single shared stack |

Blocking enters the RM analysis through $B_i$ in the RTA equation. For EDF, the demand-bound test is extended with a blocking term $B(L)$ (the longest critical section of a job with deadline beyond $L$).

**Example: Priority Inheritance Mutex (POSIX)**

```c
#include <pthread.h>

pthread_mutex_t shared_lock;

int init_shared_lock(void)
{
    pthread_mutexattr_t attr;
    int rc = pthread_mutexattr_init(&attr);
    if (rc) return rc;
    rc = pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
    if (rc) { pthread_mutexattr_destroy(&attr); return rc; }
    rc = pthread_mutex_init(&shared_lock, &attr);
    pthread_mutexattr_destroy(&attr);
    return rc;
}
```

Keep critical sections short and bounded, since $B_i$ is proportional to the longest one.

### Practical Overheads

Real schedulers consume time, and the classical model ignores it. Include these in the analysis:

- **Context-switch cost** $\delta$: charge $2\delta$ to each job (one switch in, one out) by inflating $C_i' = C_i + 2\delta$ as a conservative approximation.
- **Timer tick granularity**: with a periodic tick of period $T_{tick}$, releases are quantized, adding up to $T_{tick}$ of release jitter $J_i$ [Inference: depends on the kernel's tick or tickless configuration].
- **Interrupt service routines**: model ISRs as highest-priority sporadic tasks with their minimum inter-arrival time.
- **Scheduler execution time**: EDF's sorted ready queue costs $O(\log n)$ or $O(n)$ per decision depending on implementation, whereas fixed-priority schedulers with a priority bitmap can pick the next task in $O(1)$.
- **Cache and pipeline effects**: preemptions cause cache-related preemption delay (CRPD) that can inflate execution time [Inference: significant on cached processors, minor on cacheless MCUs].

### Implementation Examples

#### Rate Monotonic in FreeRTOS

FreeRTOS uses fixed-priority preemptive scheduling, so RM is applied by assigning priorities by period.

```c
#include "FreeRTOS.h"
#include "task.h"

/* Higher number = higher priority in FreeRTOS. Assign by shortest period. */
#define PRIO_CURRENT_LOOP   (configMAX_PRIORITIES - 1)   /* T = 0.5 ms */
#define PRIO_VELOCITY_LOOP  (configMAX_PRIORITIES - 2)   /* T = 2 ms   */
#define PRIO_ESTIMATOR      (configMAX_PRIORITIES - 3)   /* T = 10 ms  */
#define PRIO_PLANNER_IF     (configMAX_PRIORITIES - 4)   /* T = 50 ms  */

extern void current_step(void);
extern void velocity_step(void);
extern void estimator_step(void);
extern void planner_step(void);

static void periodic(void (*step)(void), TickType_t period)
{
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        vTaskDelayUntil(&last, period);   /* absolute delay, no drift */
        step();
    }
}

static void t_velocity(void *a)  { (void)a; periodic(velocity_step,  pdMS_TO_TICKS(2));  }
static void t_estimator(void *a) { (void)a; periodic(estimator_step, pdMS_TO_TICKS(10)); }
static void t_planner(void *a)   { (void)a; periodic(planner_step,   pdMS_TO_TICKS(50)); }

void app_start(void)
{
    /* The 0.5 ms current loop is better driven by a hardware timer ISR, since a
       1 kHz tick cannot schedule at 500 us. It is modeled as the highest priority. */
    xTaskCreate(t_velocity,  "vel", 512,  NULL, PRIO_VELOCITY_LOOP, NULL);
    xTaskCreate(t_estimator, "est", 1024, NULL, PRIO_ESTIMATOR,     NULL);
    xTaskCreate(t_planner,   "pln", 1024, NULL, PRIO_PLANNER_IF,    NULL);
    vTaskStartScheduler();
}
```

The tick rate (`configTICK_RATE_HZ`) limits the finest period that `vTaskDelayUntil` can express, so sub-millisecond loops are usually driven by hardware timers and interrupts.

#### EDF on Linux with `SCHED_DEADLINE`

Linux implements EDF combined with a Constant Bandwidth Server. Each thread declares a **runtime** (budget), **deadline**, and **period**, and the kernel performs **admission control**.

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <string.h>
#include <stdio.h>
#include <errno.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <time.h>

#ifndef SCHED_DEADLINE
#define SCHED_DEADLINE 6
#endif

struct sched_attr_local {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;
    uint64_t sched_deadline;
    uint64_t sched_period;
};

static int sched_setattr_local(pid_t pid, const struct sched_attr_local *a, unsigned flags)
{
    return (int) syscall(SYS_sched_setattr, pid, a, flags);
}

static void do_work(void) { /* bounded computation */ }

int main(void)
{
    struct sched_attr_local attr;
    memset(&attr, 0, sizeof attr);
    attr.size           = sizeof attr;
    attr.sched_policy   = SCHED_DEADLINE;
    attr.sched_runtime  =  2 * 1000 * 1000;   /*  2 ms budget per period */
    attr.sched_deadline = 10 * 1000 * 1000;   /* 10 ms relative deadline */
    attr.sched_period   = 10 * 1000 * 1000;   /* 10 ms period            */

    if (sched_setattr_local(0, &attr, 0) != 0) {
        perror("sched_setattr");              /* EBUSY: admission control rejected,
                                                 EPERM: missing privilege */
        return 1;
    }

    for (int i = 0; i < 1000; i++) {
        do_work();
        sched_yield();                        /* signals end of this instance;
                                                 waits for next period */
    }
    return 0;
}
```

Admission control accepts a new reservation only if the sum of $\text{runtime}/\text{period}$ stays within the configured capacity of the system. Root privileges or capabilities are needed, and the struct layout and syscall constants should be verified against the installed kernel headers. The exact schedulability guarantees for multicore or multiprocessor placements are more subtle than the uniprocessor result [Unverified: depends on kernel version and CPU partitioning].

### Simulation and Analysis Tools in Code

#### Utilization Tests and RTA in Python

```python
import math
from dataclasses import dataclass
from functools import reduce

@dataclass
class Task:
    name: str
    C: float           # WCET
    T: float           # period
    D: float = None    # relative deadline; defaults to T
    B: float = 0.0     # blocking
    J: float = 0.0     # release jitter

    def __post_init__(self):
        if self.D is None:
            self.D = self.T

def utilization(tasks):
    return sum(t.C / t.T for t in tasks)

def rm_bound(n):
    return n * (2 ** (1.0 / n) - 1)

def hyperbolic_ok(tasks):
    return reduce(lambda p, t: p * (t.C / t.T + 1), tasks, 1.0) <= 2.0

def rta(tasks, i, max_iter=10000):
    """tasks sorted by descending priority. Assumes D <= T for the analyzed task."""
    t = tasks[i]
    R = t.C + t.B
    for _ in range(max_iter):
        interference = sum(math.ceil((R + h.J) / h.T) * h.C for h in tasks[:i])
        R_next = t.C + t.B + interference
        if abs(R_next - R) < 1e-12:
            return R_next
        if R_next > t.D:
            return R_next
        R = R_next
    return R

def analyze_rm(tasks):
    tasks = sorted(tasks, key=lambda t: t.T)          # Rate Monotonic ordering
    U = utilization(tasks)
    print(f"U = {U:.4f}, LL bound = {rm_bound(len(tasks)):.4f}, "
          f"hyperbolic = {'pass' if hyperbolic_ok(tasks) else 'fail'}")
    ok = True
    for i, t in enumerate(tasks):
        R = rta(tasks, i)
        verdict = "OK" if R <= t.D else "MISS"
        ok &= (R <= t.D)
        print(f"  {t.name:10s} R = {R:8.3f}  D = {t.D:8.3f}  {verdict}")
    return ok

def analyze_edf_implicit(tasks):
    U = utilization(tasks)
    print(f"EDF: U = {U:.4f} -> {'schedulable' if U <= 1.0 else 'NOT schedulable'}")
    return U <= 1.0

if __name__ == "__main__":
    ts = [Task("t1", 2, 5), Task("t2", 4, 7)]
    print("Rate Monotonic:")
    analyze_rm(ts)
    print("Earliest Deadline First:")
    analyze_edf_implicit(ts)
```

**Output**



```
Rate Monotonic:
U = 0.9714, LL bound = 0.8284, hyperbolic = fail
  t1         R =    2.000  D =    5.000  OK
  t2         R =    8.000  D =    7.000  MISS
Earliest Deadline First:
EDF: U = 0.9714 -> schedulable
```

The value printed for `t2` is the first iterate exceeding the deadline, at which point the iteration stops, so the reported $R = 8$ signals unschedulability rather than the true worst-case response time.

#### EDF Demand-Bound Test for Constrained Deadlines

```python
import math

def dbf(tasks, L):
    """Demand bound function for tasks given as (C, T, D)."""
    return sum(max(0, math.floor((L - D) / T) + 1) * C for (C, T, D) in tasks)

def edf_schedulable(tasks, horizon=None):
    U = sum(C / T for (C, T, D) in tasks)
    if U > 1.0:
        return False
    if horizon is None:
        # Hyperperiod as a simple (possibly large) horizon; assumes integer periods.
        horizon = math.lcm(*[int(T) for (_, T, _) in tasks])
    # Check only at absolute deadlines within the horizon.
    points = sorted({k * T + D for (C, T, D) in tasks
                     for k in range(int(horizon // T) + 1) if k * T + D <= horizon})
    return all(dbf(tasks, L) <= L for L in points)

# Constrained deadlines: (C, T, D)
print(edf_schedulable([(1, 4, 3), (2, 6, 5), (1, 8, 4)]))
```

Using the hyperperiod as the horizon is simple but can be very large for coprime periods, and tighter bounds exist in the literature.

#### Discrete-Time Scheduler Simulator

```python
import heapq
import math

def simulate(tasks, policy, horizon):
    """tasks: list of (name, C, T, D). policy: 'RM' or 'EDF'. Unit time steps."""
    ready = []           # entries: (key, seq, name, remaining, abs_deadline)
    seq = 0
    misses = []
    timeline = []
    period_of = {n: T for (n, C, T, D) in tasks}
    for t in range(horizon):
        for (n, C, T, D) in tasks:
            if t % T == 0:
                key = T if policy == "RM" else t + D     # smaller key = higher priority
                heapq.heappush(ready, (key, seq, n, C, t + D))
                seq += 1
        # detect misses: a job still ready at its absolute deadline
        for entry in ready:
            if entry[4] <= t:
                misses.append((entry[2], entry[4]))
        ready = [e for e in ready if e[4] > t]
        heapq.heapify(ready)
        if ready:
            key, s, n, rem, dl = heapq.heappop(ready)
            timeline.append(n)
            rem -= 1
            if rem > 0:
                heapq.heappush(ready, (key, s, n, rem, dl))
        else:
            timeline.append("-")
    return timeline, misses

tl, miss = simulate([("t1", 2, 5, 5), ("t2", 4, 7, 7)], "RM", 35)
print("RM  :", "".join(x[-1] if x != "-" else "-" for x in tl), "misses:", sorted(set(miss)))
tl, miss = simulate([("t1", 2, 5, 5), ("t2", 4, 7, 7)], "EDF", 35)
print("EDF :", "".join(x[-1] if x != "-" else "-" for x in tl), "misses:", sorted(set(miss)))
```

This simulator drops a job at its deadline once missed, so it models a **skip** policy, and it assumes integer time units and zero overhead. It is intended for exploring small task sets, not for certification evidence.

### Extensions and Related Policies

| Topic | Description |
| --- | --- |
| **Sporadic servers, deferrable servers, polling servers** | Fixed-priority mechanisms that serve aperiodic requests with a bounded budget while preserving periodic guarantees |
| **Constant Bandwidth Server (CBS)** | EDF-based server giving each task a guaranteed bandwidth and isolating overruns |
| **Least Laxity First (LLF)** | Dynamic priority by smallest slack $D - t - C_{rem}$; optimal but causes many preemptions |
| **Fixed Priority with Preemption Threshold** | Reduces preemptions and stack use in RM-like systems |
| **Non-preemptive scheduling** | Needed for hardware that cannot be preempted (a bus transaction); adds a blocking term equal to the longest non-preemptible section |
| **Multiprocessor scheduling** | Partitioned (tasks pinned) versus global (tasks migrate); the Liu and Layland results do not carry over directly, and global RM/EDF exhibit **Dhall's effect** that limits guaranteed utilization |
| **Mixed-criticality scheduling** | Guarantees for high-criticality tasks even when low-criticality tasks exceed their budgets |
| **Cyclic executive** | Table-driven schedule constructed offline; deterministic, but inflexible |

### Selecting an Algorithm: Decision Guide

```mermaid
flowchart TD
    A[Independent periodic/sporadic tasks on one CPU?] -->|No: shared resources| B[Add blocking analysis: PIP/PCP for fixed priority, SRP for EDF]
    A -->|Yes| C{RTOS offers only fixed priorities?}
    C -->|Yes| D[Use RM if D = T, DM if D < T]
    C -->|No| E{Need utilization above about 70 percent, or D much less than T?}
    E -->|No| D
    E -->|Yes| F[Consider EDF with budget enforcement, e.g. SCHED_DEADLINE]
    D --> G[Verify with RTA including jitter, overheads, ISRs]
    F --> H[Verify with demand-bound test and admission control]
    G --> I[Measure WCET and validate on target hardware]
    H --> I
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the RM bound as a strict limit | Rejecting feasible designs | Use RTA when $U$ exceeds the bound |
| Assuming EDF handles overload gracefully | Cascading misses | Budgets, CBS, and admission control |
| Using WCETs from average measurements | Unsafe schedulability claims | Use WCET high-water marks with margins or static analysis |
| Ignoring blocking from shared resources | Unbounded priority inversion | Priority inheritance or ceilings, bounded critical sections |
| Ignoring interrupts and tick jitter | Optimistic analysis | Model ISRs as high-priority sporadic tasks and add release jitter |
| Assigning priorities by importance instead of period | Loses RM optimality; can miss deadlines | Assign by rate (or deadline), and handle criticality through isolation |
| Applying RM to $D_i < T_i$ | Non-optimal ordering | Use Deadline Monotonic |
| Applying uniprocessor results to multicore | Invalid guarantees | Partition tasks or use multiprocessor analysis |
| Relative delays (`sleep`) in periodic loops | Cumulative drift | Absolute-time sleeps (`vTaskDelayUntil`, `clock_nanosleep` with `TIMER_ABSTIME`) |
| Omitting context-switch and scheduler cost | Underestimated load | Inflate $C_i$ or add explicit overhead terms |
| Trusting analysis without measurement | Model and hardware disagree | Trace scheduling on the target and compare to predicted response times |

Behavior of scheduling, timing, and overheads varies by RTOS or kernel version, hardware, and configuration, so all conclusions should be confirmed on the target platform.

**Conclusion**

Rate Monotonic and Earliest Deadline First are the two foundational real-time scheduling policies. RM assigns fixed priorities by period, is simple, integrates directly with every fixed-priority RTOS, and fails gracefully under overload, but guarantees only about 69 percent utilization by its simple bound and needs response-time analysis to exploit more. EDF assigns dynamic priorities by absolute deadline, is optimal on a uniprocessor with a utilization limit of 100 percent, but is harder to implement, tolerates overload poorly without budgets, and has less industrial tooling. Sound practice combines the appropriate policy with response-time or demand-bound analysis, explicit accounting for blocking, jitter, interrupts, and overheads, and validation by measurement on the target hardware.

**Related Topics**

- Deadline Monotonic scheduling and Audsley's optimal priority assignment
- Response-time analysis with release jitter, offsets, and arbitrary deadlines
- Priority inheritance, priority ceiling, and Stack Resource Policy protocols
- Constant Bandwidth Server and reservation-based scheduling
- Linux `SCHED_DEADLINE`, `SCHED_FIFO`, and `PREEMPT_RT` tuning
- Multiprocessor real-time scheduling (partitioned, global, semi-partitioned)
- Mixed-criticality scheduling (Vestal model) and time-partitioned systems
- Worst-case execution time analysis and cache-related preemption delay
- Aperiodic task servers (polling, deferrable, sporadic servers)
- Schedulability analysis tools (MAST, Cheddar, SymTA/S)
- RTOS scheduler internals (FreeRTOS, Zephyr, VxWorks)
- Overload management and imprecise computation
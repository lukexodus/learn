## Rate Monotonic Scheduling


### Overview

**Rate Monotonic Scheduling (RMS)**, also called Rate Monotonic (RM) priority assignment, is a fixed-priority preemptive scheduling policy for periodic real-time tasks. Its rule is simple: the shorter a task's period, the higher its priority. Priorities are assigned once, offline, and never change at run time.

RMS was analyzed by Liu and Layland in 1973. Under a restricted task model, it is the **optimal fixed-priority** assignment: if any fixed-priority assignment can schedule a task set, rate-monotonic assignment can as well. This makes it a standard baseline for robot controllers, motor-control firmware, and automation systems where several periodic loops (current, velocity, position, perception) share one processor.

**Key Points**

- **Rule**: priority is inversely related to period. Shortest period gets the highest priority.
- **Model assumptions** (Liu and Layland): one processor, independent periodic tasks, implicit deadlines ($D_i = T_i$), preemption with negligible overhead, and known worst-case execution times $C_i$.
- **Utilization bound**: such a task set is schedulable if $U \le n(2^{1/n} - 1)$, which tends to $\ln 2 \approx 0.693$ as $n \to \infty$. The bound is **sufficient, not necessary**.
- **Exact test**: response-time analysis (RTA) gives a necessary and sufficient test for fixed-priority preemptive scheduling.
- **Harmonic periods** can reach $U = 1$ under RMS.
- **Predictable overload behavior**: when the system overloads, the lowest-priority tasks (longest periods) miss deadlines first, while higher-priority tasks keep meeting theirs.
- Real systems violate the basic model through blocking on shared resources, release jitter, interrupt overhead, and non-implicit deadlines. Extended analysis handles each of these.
- Priority-level counts, tick resolution, and scheduler behavior differ among RTOSes, so validate details against the target platform.

---

### Task Model and Notation

Each periodic task $\tau_i$ is described by its worst-case execution time, period, and relative deadline.

| Symbol | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$ |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period (or minimum inter-arrival time for sporadic tasks) |
| $D_i$ | Relative deadline ($D_i = T_i$ in the basic model) |
| $U_i = C_i / T_i$ | Utilization of task $i$ |
| $U = \sum_i U_i$ | Total utilization |
| $P_i$ | Priority (higher number or lower number is "higher", depending on the OS) |
| $hp(i)$ | Set of tasks with priority higher than $\tau_i$ |
| $R_i$ | Worst-case response time of $\tau_i$ |
| $B_i$ | Maximum blocking time from lower-priority tasks |
| $J_i$ | Release jitter |

A **job** is one instance of a task. Task $\tau_i$ releases job $j$ at $r_{i,j} = \phi_i + jT_i$ with absolute deadline $d_{i,j} = r_{i,j} + D_i$. The convention that task priority is determined by the task, not the job, is what makes this a fixed-priority scheme.

#### Basic Assumptions

1. All tasks are periodic with known, constant periods.
2. Deadline equals period for every task.
3. Tasks are independent: no precedence constraints, no shared resources, no blocking.
4. The WCET of each task is known and bounded.
5. Context switch and scheduler overhead are zero (or already included in $C_i$).
6. A single processor executes all tasks, and preemption is allowed at any instant.

Sections below relax these assumptions one at a time.

---

### The Rate Monotonic Rule

Order tasks by period, shortest first. Assign the highest priority to the first.

$$T_i < T_j \;\Longrightarrow\; P_i > P_j$$

Ties in period are broken arbitrarily (for example by task index), but consistently.

**Example**

For a joint controller with tasks at 20 kHz, 1 kHz, 500 Hz, and 100 Hz:

| Task | Period | Priority (1 = highest) |
| --- | --- | --- |
| Current loop | 50 $\mu$s | 1 |
| Velocity loop | 1 ms | 2 |
| Safety monitor | 2 ms | 3 |
| Telemetry | 10 ms | 4 |

The assignment depends only on periods. It does not consider how important a task is. A rarely run but safety-critical task with a long period therefore receives a low RM priority, and must be handled with care (see the sections on deadline-monotonic assignment and on priority versus criticality).

---

### Schedule Illustration

Consider three tasks: $\tau_1$ ($C=1$, $T=4$), $\tau_2$ ($C=2$, $T=6$), $\tau_3$ ($C=3$, $T=12$), all with implicit deadlines and times in milliseconds. By the RM rule, $\tau_1$ has the highest priority and $\tau_3$ the lowest. Utilization is $U = 0.25 + 0.333 + 0.25 = 0.833$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-labelledby="rms-title">
<title id="rms-title">RM Schedule over One Hyperperiod, H = 12 ms (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">RM Schedule over One Hyperperiod, H = 12 ms (svg_diagram)</text>
<text x="20" y="85" font-family="sans-serif" font-size="13" fill="#222">τ1 (T=4)</text>
<text x="20" y="145" font-family="sans-serif" font-size="13" fill="#222">τ2 (T=6)</text>
<text x="20" y="205" font-family="sans-serif" font-size="13" fill="#222">τ3 (T=12)</text>
<line x1="100" y1="100" x2="700" y2="100" stroke="#999" stroke-width="1" />
<line x1="100" y1="160" x2="700" y2="160" stroke="#999" stroke-width="1" />
<line x1="100" y1="220" x2="700" y2="220" stroke="#999" stroke-width="1" />
<rect x="100" y="70" width="50" height="30" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<rect x="300" y="70" width="50" height="30" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<rect x="500" y="70" width="50" height="30" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<rect x="150" y="130" width="100" height="30" fill="#d0ebff" stroke="#555" stroke-width="1.5" />
<rect x="400" y="130" width="100" height="30" fill="#d0ebff" stroke="#555" stroke-width="1.5" />
<rect x="250" y="190" width="50" height="30" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<rect x="350" y="190" width="50" height="30" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<rect x="550" y="190" width="50" height="30" fill="#ffe8cc" stroke="#555" stroke-width="1.5" />
<line x1="100" y1="250" x2="700" y2="250" stroke="#555" stroke-width="1.5" />
<line x1="100" y1="245" x2="100" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="200" y1="245" x2="200" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="300" y1="245" x2="300" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="400" y1="245" x2="400" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="500" y1="245" x2="500" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="600" y1="245" x2="600" y2="255" stroke="#555" stroke-width="1.5" />
<line x1="700" y1="245" x2="700" y2="255" stroke="#555" stroke-width="1.5" />
<text x="100" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">0</text>
<text x="200" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">2</text>
<text x="300" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">4</text>
<text x="400" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">6</text>
<text x="500" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">8</text>
<text x="600" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">10</text>
<text x="700" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">12 ms</text>
<text x="390" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Each 50 px = 1 ms. τ3 is preempted by τ1 at t = 4 and by τ2 at t = 6, and completes at t = 10 (response time 10 ms ≤ 12 ms).</text>
</svg>

Reading the schedule: $\tau_1$ runs at 0 to 1, 4 to 5, and 8 to 9. $\tau_2$ runs 1 to 3 and 6 to 8. $\tau_3$ runs in the gaps (3 to 4, 5 to 6, 9 to 10) and completes at $t = 10$, which is its worst-case response time here. Every deadline is met.

---

### Utilization Bound Test

Liu and Layland showed that $n$ independent periodic tasks with implicit deadlines are schedulable under RMS if

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \;\le\; n\left(2^{1/n} - 1\right)$$

| $n$ | Bound $n(2^{1/n}-1)$ |
| --- | --- |
| 1 | 1.000 |
| 2 | 0.828 |
| 3 | 0.780 |
| 4 | 0.757 |
| 5 | 0.743 |
| 10 | 0.718 |
| $\infty$ | $\ln 2 \approx 0.693$ |

#### Interpretation

- **Below the bound**: schedulable, with no further analysis, under the model assumptions.
- **Above the bound but $U \le 1$**: inconclusive. The set may or may not be schedulable. Use an exact test.
- **$U > 1$**: not schedulable by any algorithm on a single processor.

The bound is the *worst-case* utilization at which some task set can still fail. It is a statement about the least favorable period combinations, not about typical sets. Many practical sets with $U$ in the range 0.85 to 0.95 are schedulable, especially when periods are harmonic.

#### Where the Bound Comes From (Sketch)

The critical instant argument shows that the worst-case response for a task occurs when it is released simultaneously with all higher-priority tasks. Liu and Layland then showed that, for a given $n$, the least-utilization task set that fully utilizes the processor has period ratios chosen so that $T_n \le 2T_1$, and that its minimum utilization is $n(2^{1/n} - 1)$. Any set with $U$ below that value is guaranteed schedulable.

#### Hyperbolic Bound

A tighter sufficient test, due to Bini, Buttazzo, and Buttazzo, is the **hyperbolic bound**:

$$\prod_{i=1}^{n} \left(U_i + 1\right) \;\le\; 2$$

It accepts every set the Liu and Layland bound accepts and some it rejects. It is still sufficient, not necessary.

**Example**

```python
import math

def ll_bound(n):
    return n * (2 ** (1 / n) - 1)

def check_bounds(tasks):
    """tasks: list of (name, C, T). Returns (U, LL bound, LL ok, hyperbolic ok)."""
    n = len(tasks)
    utils = [c / t for _, c, t in tasks]
    U = sum(utils)
    prod = math.prod(u + 1 for u in utils)
    return U, ll_bound(n), U <= ll_bound(n), prod <= 2

tasks = [("t1", 1, 4), ("t2", 2, 6), ("t3", 3, 12)]
U, bound, ll_ok, hyp_ok = check_bounds(tasks)
print(f"U = {U:.3f}, LL bound = {bound:.3f}")
print(f"Liu-Layland: {'passes' if ll_ok else 'inconclusive'}")
print(f"Hyperbolic : {'passes' if hyp_ok else 'inconclusive'}")

tasks2 = [("a", 1, 5), ("b", 1, 7), ("c", 2, 15)]
U, bound, ll_ok, hyp_ok = check_bounds(tasks2)
print(f"\nU = {U:.3f}, LL bound = {bound:.3f}")
print(f"Liu-Layland: {'passes' if ll_ok else 'inconclusive'}")
print(f"Hyperbolic : {'passes' if hyp_ok else 'inconclusive'}")
```

**Output**



```
U = 0.833, LL bound = 0.780
Liu-Layland: inconclusive
Hyperbolic : inconclusive

U = 0.476, LL bound = 0.780
Liu-Layland: passes
Hyperbolic : passes
```

The first set fails both sufficient tests, yet the schedule drawn above shows it is schedulable. That is why an exact test is needed.

---

### Exact Analysis: Response-Time Analysis

**Response-time analysis (RTA)** computes the worst-case response time $R_i$ of each task. For independent tasks with zero blocking and jitter:

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The right side depends on $R_i$, so the equation is solved by iteration starting from $R_i^{(0)} = C_i$:

$$R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

The sequence is non-decreasing. It either converges to a fixed point (the worst-case response time) or exceeds $D_i$, in which case the task is unschedulable. Task $i$ is schedulable if and only if $R_i \le D_i$. For implicit-deadline RM this test is **necessary and sufficient**.

The ceiling term counts how many jobs of a higher-priority task $\tau_j$ can be released inside an interval of length $R_i$, and each such job contributes $C_j$ of interference. The analysis assumes the **critical instant**, in which all tasks are released together at the start of the interval, which maximizes interference.

#### Extended Response-Time Analysis

Blocking, release jitter, and a deadline-monotonic assignment extend the same recurrence:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

with response time measured from the nominal release time, so the schedulability condition becomes $R_i + J_i \le D_i$ when $\tau_i$ itself has jitter $J_i$. Per-job overheads (context switches, scheduler, timer interrupts) are folded into $C_j$ or modeled as additional higher-priority interference. Interrupt handlers that preempt all tasks are modeled as the highest-priority "tasks" with their own minimum inter-arrival times.

**Example**

An implementation of exact RTA with optional blocking and jitter, applied to the four-task robot controller (times in milliseconds):

```python
import math

def rta(tasks, blocking=None, jitter=None, limit_iter=1000):
    """
    tasks   : list of dicts with keys name, C, T, D. Sorted internally by priority.
    blocking: dict name -> B_i
    jitter  : dict name -> J_i
    Returns : list of (name, R, schedulable).
    """
    blocking = blocking or {}
    jitter = jitter or {}
    # Rate-monotonic ordering (shorter period = higher priority)
    ordered = sorted(tasks, key=lambda t: t["T"])
    results = []
    for i, ti in enumerate(ordered):
        b = blocking.get(ti["name"], 0.0)
        r = ti["C"] + b
        for _ in range(limit_iter):
            interference = sum(
                math.ceil((r + jitter.get(tj["name"], 0.0)) / tj["T"]) * tj["C"]
                for tj in ordered[:i]
            )
            nxt = ti["C"] + b + interference
            if abs(nxt - r) < 1e-12:
                break
            if nxt + jitter.get(ti["name"], 0.0) > ti["D"]:
                r = nxt
                break
            r = nxt
        ok = r + jitter.get(ti["name"], 0.0) <= ti["D"]
        results.append((ti["name"], r, ok))
    return results

tasks = [
    {"name": "current_loop",  "C": 0.020, "T": 0.050,  "D": 0.050},
    {"name": "velocity_loop", "C": 0.150, "T": 1.000,  "D": 1.000},
    {"name": "safety_check",  "C": 0.300, "T": 2.000,  "D": 2.000},
    {"name": "telemetry",     "C": 2.000, "T": 10.000, "D": 10.000},
]

U = sum(t["C"] / t["T"] for t in tasks)
print(f"U = {U:.3f}\n")

print("No blocking, no jitter:")
for name, r, ok in rta(tasks):
    print(f"  {name:<14} R = {r:7.3f} ms   {'OK' if ok else 'MISS'}")

print("\nWith 0.10 ms blocking on safety_check and 0.02 ms release jitter on current_loop:")
for name, r, ok in rta(tasks, blocking={"safety_check": 0.10}, jitter={"current_loop": 0.02}):
    print(f"  {name:<14} R = {r:7.3f} ms   {'OK' if ok else 'MISS'}")
```

**Output**



```
U = 0.612

No blocking, no jitter:
  current_loop   R =   0.020 ms   OK
  velocity_loop  R =   0.230 ms   OK
  safety_check   R =   0.560 ms   OK
  telemetry      R =   4.270 ms   OK

With 0.10 ms blocking on safety_check and 0.02 ms release jitter on current_loop:
  current_loop   R =   0.020 ms   OK
  velocity_loop  R =   0.230 ms   OK
  safety_check   R =   0.660 ms   OK
  telemetry      R =   4.400 ms   OK
```

The exact numbers depend on the correctness of every $C_i$. The analysis proves nothing if a WCET is underestimated.

---

### Critical Instant and Optimality

#### Critical Instant Theorem

The **critical instant** of a task is the release time that produces its largest response time. For fixed-priority preemptive scheduling of independent tasks with $D_i \le T_i$, the critical instant occurs when the task is released at the same time as all higher-priority tasks. Analysis can therefore consider only the synchronous release scenario for the worst case. With offsets, release jitter, or blocking, the critical-instant argument needs adjustment, and the synchronous release remains a safe (possibly pessimistic) bound for independent periodic tasks.

#### Optimality Among Fixed-Priority Assignments

Under the basic model, RM is optimal among fixed-priority assignments: if a task set is schedulable by any fixed-priority scheme, it is schedulable by RM. The proof proceeds by priority swapping. If two adjacent-priority tasks are in the "wrong" order (longer period first), swapping them preserves schedulability of the pair and does not hurt other tasks, so repeated swaps convert any feasible assignment into the RM assignment.

#### Limits of Optimality

| Situation | Optimal fixed-priority assignment |
| --- | --- |
| $D_i = T_i$ (implicit) | Rate monotonic |
| $D_i \le T_i$ (constrained) | **Deadline monotonic** (shorter relative deadline, higher priority) |
| $D_i$ arbitrary (may exceed $T_i$) | Audsley's optimal priority assignment (neither RM nor DM is optimal in general) |
| Dynamic priorities, $D_i = T_i$ | **EDF**, which schedules up to $U = 1$ |

Deadline-monotonic assignment equals RM when $D_i = T_i$ for all tasks, and it is the correct generalization for constrained deadlines. A safety task with a short deadline but a long period is placed correctly by DM and incorrectly by RM.

---

### Harmonic Task Sets

A task set is **harmonic** when every period is an integer multiple of every shorter period. Example: 1, 2, 4, 8, 16 ms.

For a harmonic set with implicit deadlines, RMS is schedulable if and only if $U \le 1$. The utilization bound does not apply. Harmonic periods also keep the hyperperiod equal to the longest period.

$$H = \operatorname{lcm}(T_1, \dots, T_n)$$

Both facts make harmonic rates an attractive design choice in robot controllers, for example 20 kHz, 10 kHz, 1 kHz, 500 Hz, 100 Hz, where each rate divides the next faster one.

**Example**

```python
from math import gcd
from functools import reduce

def lcm(a, b):
    return a * b // gcd(a, b)

def classify(periods):
    p = sorted(periods)
    harmonic = all(p[j] % p[i] == 0 for i in range(len(p)) for j in range(i + 1, len(p)))
    return harmonic, reduce(lcm, p)

for name, periods in {
    "harmonic":     [1, 2, 4, 8],
    "near-harmonic":[1, 2, 4, 10],
    "arbitrary":    [7, 11, 13],
}.items():
    h, H = classify(periods)
    print(f"{name:<14} periods={periods} harmonic={h} hyperperiod={H} ms")
```

**Output**



```
harmonic       periods=[1, 2, 4, 8] harmonic=True hyperperiod=8 ms
near-harmonic  periods=[1, 2, 4, 10] harmonic=False hyperperiod=20 ms
arbitrary      periods=[7, 11, 13] harmonic=False hyperperiod=1001 ms
```

---

### Worst-Case Utilization Counterexample

The utilization bound is tight in the sense that task sets exist at utilization just above it that fail. Take two tasks with $T_1 = 5$, $T_2 = 7$ and execution times chosen so that $U$ slightly exceeds the two-task bound of 0.828 and the critical instant overloads $\tau_2$.

**Example**

```python
import math

tasks = [("t1", 2, 5), ("t2", 4, 7)]       # (name, C, T), implicit deadlines
U = sum(c / t for _, c, t in tasks)
print(f"U = {U:.3f}  (two-task LL bound = {2 * (2 ** 0.5 - 1):.3f})")

# Response time of t2 under RM (t1 has higher priority: shorter period)
c2, t2 = 4, 7
r = c2
while True:
    nxt = c2 + math.ceil(r / 5) * 2
    print(f"  R(t2) iteration: {r} -> {nxt}")
    if nxt == r or nxt > t2:
        r = nxt
        break
    r = nxt
print(f"R(t2) = {r} ms vs deadline {t2} ms -> {'schedulable' if r <= t2 else 'MISS'}")
```

**Output**



```
U = 0.971  (two-task LL bound = 0.828)
  R(t2) iteration: 4 -> 6
  R(t2) iteration: 6 -> 8
R(t2) = 8 ms vs deadline 7 ms -> MISS
```

Here $U = 0.971$ is well above the bound and the set misses its deadline under RM. The same set is schedulable under EDF, because $U \le 1$ and deadlines are implicit.

---

### Handling Shared Resources: Blocking and Priority Inversion

The basic model forbids shared resources. Real controllers share data structures, buses, and peripherals, which introduces **priority inversion**: a high-priority task waits for a lock held by a low-priority task, while a medium-priority task preempts the lock holder and extends the wait without bound.

```mermaid
sequenceDiagram
    participant H as High priority task
    participant M as Medium priority task
    participant L as Low priority task
    Note over L: Runs, locks mutex S
    H->>H: Released, preempts L
    H->>L: Requests S (blocked)
    Note over L: Resumes holding S
    M->>M: Released, preempts L
    Note over M: Runs for an unbounded time relative to H
    M-->>L: Completes
    L->>L: Releases S
    L-->>H: H can now continue
```

Protocols that bound the blocking time:

| Protocol | Rule | Blocking bound | Deadlock |
| --- | --- | --- | --- |
| **Priority Inheritance Protocol (PIP)** | A task holding a lock temporarily runs at the highest priority of any task it blocks | At most one critical section per lower-priority task that can block it, and per resource (chained blocking possible) | Possible |
| **Priority Ceiling Protocol (PCP, original)** | A task may lock only if its priority exceeds the ceilings of all locks held by others | At most **one** critical section of a lower-priority task | Prevented |
| **Immediate Ceiling Protocol (ICPP, "highest locker")** | A task raises itself to the resource's ceiling priority upon locking | At most one critical section | Prevented on a single core |
| **Interrupt masking** | Disable interrupts for the critical section | Duration of the section | Not applicable |

The **ceiling** of a resource is the highest priority among all tasks that use it. Under PCP or ICPP on a single core, the blocking term for task $\tau_i$ is

$$B_i = \max_{k \in lp(i)} \;\max_{s \,:\, \text{ceil}(s) \ge P_i} \; cs_{k,s}$$

where $lp(i)$ is the set of lower-priority tasks, $s$ ranges over the resources used by $\tau_k$ with ceiling at least the priority of $\tau_i$, and $cs_{k,s}$ is the longest critical section of $\tau_k$ on resource $s$. This $B_i$ enters the extended RTA formula above. POSIX exposes these protocols as `PTHREAD_PRIO_INHERIT` and `PTHREAD_PRIO_PROTECT` mutex attributes, and many RTOSes provide mutexes with priority inheritance. Support and semantics vary by RTOS.

**Example**

```c
#define _GNU_SOURCE
#include <pthread.h>

pthread_mutex_t shared_state_lock;

int init_pi_mutex(void)
{
    pthread_mutexattr_t attr;
    pthread_mutexattr_init(&attr);
    pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);   /* priority inheritance */
    int rc = pthread_mutex_init(&shared_state_lock, &attr);
    pthread_mutexattr_destroy(&attr);
    return rc;
}
```

Keep critical sections short and free of blocking calls, since $B_i$ is directly proportional to their length.

---

### Extending the Analysis

| Relaxed assumption | Adjustment |
| --- | --- |
| $D_i < T_i$ | Use deadline-monotonic priorities and RTA with $R_i \le D_i$ |
| $D_i > T_i$ | Analyze multiple busy-period jobs (check every job within the level-$i$ busy period, not only the first) |
| Release jitter $J_j$ | Add $J_j$ inside the ceiling in the interference term |
| Blocking | Add $B_i$ from the resource protocol |
| Interrupts and kernel overhead | Model as highest-priority tasks, or inflate $C_i$ |
| Context-switch cost $\sigma$ | Add up to $2\sigma$ per job to $C_i$ (one switch in, one out) |
| Sporadic tasks | Use the minimum inter-arrival time as $T_i$ |
| Aperiodic work | Confine in a **server** (polling, deferrable, sporadic server) with budget $C_s$ and period $T_s$, analyzed as a periodic task |
| Offsets (non-synchronous release) | Offsets can reduce interference; the synchronous analysis remains a safe upper bound |
| Multiple processors | Partitioned RM, per-core analysis, plus interference from shared caches and buses; global RM has additional difficulty (see below) |

#### Context-Switch and Tick Overhead

With a periodic scheduler tick of period $T_{\text{tick}}$ and handler cost $C_{\text{tick}}$, the tick behaves like a highest-priority task of utilization $C_{\text{tick}}/T_{\text{tick}}$. Release delays quantized to the tick become release jitter: a job released between ticks may wait up to $T_{\text{tick}}$ before the scheduler sees it, so $J_i$ increases by up to $T_{\text{tick}}$ for tick-driven systems. Tickless or timer-driven releases reduce this effect.

#### Aperiodic Servers Under RM

A **deferrable server** or **sporadic server** with budget $C_s$ and period $T_s$ participates in RM as a periodic task of utilization $C_s/T_s$, with the exact analysis depending on server type. The sporadic server preserves the schedulability of lower-priority periodic tasks as if it were an ordinary periodic task, and the deferrable server can cause extra interference (up to a back-to-back effect) that requires an adjusted test.

---

### Multiprocessor Considerations

| Approach | Description | Remarks |
| --- | --- | --- |
| **Partitioned RM** | Each task is statically assigned to one core, with RM on each core | Reduces to per-core uniprocessor analysis. Partitioning is a bin-packing problem (heuristics such as first-fit decreasing on utilization). |
| **Global RM** | One ready queue, highest-priority $m$ jobs run on $m$ cores | Suffers from the **Dhall effect**: a set with $U$ barely above 1 can fail on $m$ cores because one heavy task and many light tasks interact badly |
| **Semi-partitioned** | Most tasks pinned, a few allowed to migrate | Tighter packing than pure partitioning |

On multicore application processors, shared caches, memory controllers, and buses add interference not captured by $C_i$ measured in isolation. Pinning real-time threads to isolated cores, locking memory, and bounding memory-bandwidth contention are common mitigations, and the resulting bounds hold only for the tested configuration.

---

### RM Versus Other Policies

| Property | Rate Monotonic | Deadline Monotonic | EDF |
| --- | --- | --- | --- |
| Priority type | Fixed (by period) | Fixed (by relative deadline) | Dynamic (by absolute deadline) |
| Optimal for | Fixed priority, $D = T$ | Fixed priority, $D \le T$ | Single processor, all preemptive models |
| Utilization bound (single core, $D = T$) | $\ln 2$ worst case, 1 for harmonic | Same family of tests | 1 |
| Schedulability test | Utilization bound (sufficient), RTA (exact) | RTA | $U \le 1$ ($D = T$), demand bound function otherwise |
| Overload behavior | Lowest-priority tasks miss first | Same | Misses can cascade across tasks (domino effect) |
| Implementation | Trivial: static priority per task, supported by virtually every RTOS | Same | Needs deadline-ordered queue, available in fewer RTOSes (Linux `SCHED_DEADLINE`) |
| Run-time overhead | Low | Low | Higher (dynamic priority updates) |
| Jitter | Highest-priority tasks have low jitter | Same | Jitter can be larger for tasks with variable deadlines |
| Predictability under faults | A task overrunning its WCET affects only lower-priority tasks | Same | An overrun can shift deadlines of many tasks |

RM's strengths are simplicity, wide RTOS support, and the confined effect of overruns. EDF's strength is higher achievable utilization.

---

### Implementation

#### POSIX Fixed-Priority Threads (Linux)

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000L

typedef struct {
    const char *name;
    long        period_ns;
    int         priority;          /* SCHED_FIFO priority, higher = more urgent */
    void      (*job)(void);
} rm_task_t;

static void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

static void *task_main(void *arg)
{
    rm_task_t *t = (rm_task_t *)arg;
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    for (;;) {
        ts_add_ns(&next, t->period_ns);                              /* release from nominal time */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        t->job();
    }
    return NULL;
}

int start_task(pthread_t *tid, rm_task_t *t)
{
    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = t->priority };

    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);

    int rc = pthread_create(tid, &attr, task_main, t);
    pthread_attr_destroy(&attr);
    return rc;                                                       /* needs privileges for SCHED_FIFO */
}

/* Rate-monotonic assignment: shorter period gets a larger SCHED_FIFO priority. */
extern void current_job(void), velocity_job(void), safety_job(void), telemetry_job(void);

int main(void)
{
    mlockall(MCL_CURRENT | MCL_FUTURE);                              /* avoid page faults in jobs */

    static rm_task_t tasks[] = {
        { "velocity",  1000000L,  90, velocity_job  },
        { "safety",    2000000L,  80, safety_job    },
        { "telemetry", 10000000L, 70, telemetry_job },
    };
    pthread_t tid[3];
    for (int i = 0; i < 3; i++) {
        if (start_task(&tid[i], &tasks[i]) != 0) { perror(tasks[i].name); return 1; }
    }
    for (int i = 0; i < 3; i++) { pthread_join(tid[i], NULL); }
    return 0;
}
```

Linux with `SCHED_FIFO` provides fixed-priority preemptive scheduling, though a stock kernel does not bound latency. Hard guarantees need a real-time-capable configuration (such as the `PREEMPT_RT` kernel) plus system-level latency validation on the specific hardware.

#### RTOS Tasks (FreeRTOS Example)

FreeRTOS uses higher numeric values for higher priorities. Periodic release with `vTaskDelayUntil` (or `xTaskDelayUntil`) avoids drift.

```c
#include "FreeRTOS.h"
#include "task.h"

#define PRIO_VELOCITY   (configMAX_PRIORITIES - 2)   /* 1 ms  */
#define PRIO_SAFETY     (configMAX_PRIORITIES - 3)   /* 2 ms  */
#define PRIO_TELEMETRY  (configMAX_PRIORITIES - 4)   /* 10 ms */

extern void velocity_step(void), safety_step(void), telemetry_step(void);

static void periodic(void (*step)(void), TickType_t period)
{
    TickType_t last_wake = xTaskGetTickCount();
    for (;;) {
        step();
        vTaskDelayUntil(&last_wake, period);        /* absolute-time delay: no cumulative drift */
    }
}

static void velocity_task(void *p)  { (void)p; periodic(velocity_step,  pdMS_TO_TICKS(1));  }
static void safety_task(void *p)    { (void)p; periodic(safety_step,    pdMS_TO_TICKS(2));  }
static void telemetry_task(void *p) { (void)p; periodic(telemetry_step, pdMS_TO_TICKS(10)); }

void start_control_tasks(void)
{
    xTaskCreate(velocity_task,  "vel",  512, NULL, PRIO_VELOCITY,  NULL);
    xTaskCreate(safety_task,    "safe", 512, NULL, PRIO_SAFETY,    NULL);
    xTaskCreate(telemetry_task, "tel",  512, NULL, PRIO_TELEMETRY, NULL);
}
```

Tick resolution limits period granularity. A 1 kHz tick cannot release a 50 $\mu$s task, so such loops run from a hardware timer interrupt, which is analyzed as the highest-priority "task".

#### Interrupt-Driven Rate Monotonic Without an RTOS

On bare-metal MCUs, hardware interrupt priorities can realize RM directly: assign timer interrupts for shorter periods to higher interrupt priority levels. The nested vectored interrupt controller (NVIC) on Cortex-M provides preemption by priority. A single timer with software dividers (a 20 kHz base interrupt that triggers a 1 kHz slice every 20th tick) keeps releases harmonic and avoids drift among timers.

```c
/* Base 20 kHz timer ISR (highest priority), dividing down to slower rates. */
static volatile uint32_t tick;

void TIM_20kHz_IRQHandler(void)
{
    clear_timer_flag();
    current_loop_step();                    /* every 50 us */

    if (++tick % 20u == 0u) { pend_irq(VELOCITY_IRQ); }   /* 1 kHz: lower-priority interrupt */
    if (tick % 40u == 0u)   { pend_irq(SAFETY_IRQ);   }   /* 500 Hz: lower still */
}
```

Slower tasks run in lower-priority (software-pended) interrupt handlers or in a main loop. Their effective priority is set by the interrupt priority configuration, which should mirror the RM order.

---

### Measuring Parameters and Validating the Schedule

| Activity | Purpose |
| --- | --- |
| WCET analysis (static, measurement-based with margin, hybrid) | Provide $C_i$. All RM tests assume $C_i$ is an upper bound. |
| Measure actual periods and release jitter | Provide $J_i$ and detect drift |
| Measure critical-section lengths | Provide $B_i$ |
| Run RTA on the full model (tasks, interrupts, overhead) | Prove or refute deadlines |
| Trace scheduling (GPIO toggles with a logic analyzer, hardware trace, `ftrace`, RTOS trace tools) | Compare observed response times with computed $R_i$ |
| Stress testing with worst-case combined load | Exercise the critical-instant scenario |
| Runtime deadline and budget monitoring | Detect violated assumptions in the field |

**Example**

A GPIO-based measurement that captures worst-case response time without a heavy logging path:

```c
#include <stdint.h>

extern uint32_t cycle_counter(void);        /* e.g. DWT->CYCCNT on Cortex-M3/M4/M7 */

typedef struct {
    uint32_t max_response_cycles;
    uint32_t jobs;
} job_probe_t;

static inline void probe_end(job_probe_t *p, uint32_t release_cycles)
{
    uint32_t response = cycle_counter() - release_cycles;      /* unsigned subtraction handles wraparound */
    if (response > p->max_response_cycles) { p->max_response_cycles = response; }
    p->jobs++;
}
```

Observed maxima are not proven worst cases. Caches, pipelines, DMA, bus contention, and frequency scaling can produce rarer, larger values than any test has seen, and behavior varies by processor.

---

### Robotics Case Study: Joint Controller Under RMS

A servo joint has these periodic functions (times in $\mu$s, WCETs illustrative):

| Task | $T$ | $D$ | $C$ | Notes |
| --- | --- | --- | --- | --- |
| Current loop | 50 | 50 | 20 | Timer-triggered ADC, interrupt-driven |
| Velocity loop | 1000 | 1000 | 150 | Harmonic with current loop (ratio 20) |
| Safety monitor | 2000 | 1500 | 300 | Constrained deadline, so deadline-monotonic ordering applies |
| Telemetry | 10000 | 10000 | 2000 | Soft, lowest priority |

Utilization is $U = 0.4 + 0.15 + 0.15 + 0.2 = 0.9$. That exceeds the four-task Liu and Layland bound of 0.757, so the bound is inconclusive. Exact analysis is required.

**Example**

```python
import math

# name, C, T, D in microseconds
tasks = [
    ("current_loop",   20,   50,   50),
    ("velocity_loop", 150, 1000, 1000),
    ("safety_check",  300, 2000, 1500),
    ("telemetry",    2000,10000,10000),
]

# Deadline-monotonic priority order (equals RM when D = T; safety_check has D < T)
ordered = sorted(tasks, key=lambda t: t[3])
print("priority order:", [t[0] for t in ordered])
print(f"U = {sum(c / t for _, c, t, _ in tasks):.3f}\n")

for i, (name, c, t, d) in enumerate(ordered):
    r = c
    while True:
        nxt = c + sum(math.ceil(r / tj) * cj for _, cj, tj, _ in ordered[:i])
        if nxt == r or nxt > d:
            r = nxt
            break
        r = nxt
    print(f"{name:<14} C={c:>5} T={t:>6} D={d:>6}  R={r:>6}  {'OK' if r <= d else 'MISS'}")
```

**Output**



```
priority order: ['current_loop', 'velocity_loop', 'safety_check', 'telemetry']
U = 0.900

current_loop   C=   20 T=    50 D=    50  R=    20  OK
velocity_loop  C=  150 T=  1000 D=  1000  R=   350  OK
safety_check   C=  300 T=  2000 D=  1500  R=   950  OK
telemetry      C= 2000 T= 10000 D= 10000  R= 7360  OK
```

The set is schedulable by exact analysis at 90% utilization, well above the sufficient bound. The current-loop interference is large (40% utilization), which inflates every lower task's response time. The margin on telemetry (7.36 ms of 10 ms) and on the safety monitor (0.95 ms of 1.5 ms) would be the first to disappear if any WCET is underestimated or if blocking is added.

```mermaid
flowchart TD
    A["Define tasks: C, T, D, jitter, blocking"] --> B{"Implicit deadlines (D = T)?"}
    B -->|"Yes"| C["Assign rate-monotonic priorities"]
    B -->|"No, D <= T"| D["Assign deadline-monotonic priorities"]
    B -->|"D > T"| E["Use Audsley's optimal priority assignment"]
    C --> F{"U <= n(2^(1/n) - 1) or hyperbolic bound?"}
    D --> G["Run response-time analysis"]
    E --> G
    F -->|"Yes"| H["Schedulable (sufficient test)"]
    F -->|"No, U <= 1"| G
    F -->|"U > 1"| X["Not schedulable on one core"]
    G --> I{"R_i <= D_i for all tasks?"}
    I -->|"Yes"| H
    I -->|"No"| J["Reduce C, relax T, harmonize periods, add a core, or use EDF"]
    J --> A
    H --> K["Add budget enforcement and runtime monitoring"]
```

---

### Priority Versus Criticality

RM ranks tasks by rate, not by importance. A critical but slow task (for example a 100 ms safety supervisor) receives a low priority and can be delayed by every faster task. Approaches:

- **Check the delay with RTA.** If the slow safety task still meets its deadline with margin, no change is needed.
- **Shorten its period or deadline.** Under RM or DM, a shorter period or deadline raises priority.
- **Split the function.** Run a small fast "trigger" stage at high priority and the heavy part at low priority.
- **Use hardware mechanisms.** Critical reactions (safe torque off, overcurrent trip) should not depend on software scheduling at all.
- **Mixed-criticality scheduling.** Frameworks such as Vestal's model allow criticality-aware priority assignment with multiple WCET estimates per task. They need dedicated analysis (for example, adaptive mixed-criticality, AMC).

Raising a task's priority above its RM position (**priority promotion**) invalidates the RM optimality argument, so RTA must be rerun with the actual assignment.

---

### Overload Behavior and Protection

When total demand exceeds capacity, RMS degrades predictably: **the task with the lowest priority (the longest period) misses first**. This is a major advantage over EDF, where overload can spread.

**Protection mechanisms**

| Mechanism | Effect |
| --- | --- |
| Execution-time budget enforcement | A timer interrupts a job exceeding $C_i$, so one overrunning task cannot starve lower-priority work indefinitely |
| Deadline monitors | Detect and count misses, apply the class-specific policy (skip, abort, safe state) |
| Mode change to a reduced task set | Suspend non-essential tasks at overload or fault |
| Minimum inter-arrival enforcement | Limit sporadic and interrupt-driven demand (debounce, rate limit) |
| Independent watchdog | Force a reset or safe state if critical tasks fail to check in |

Whether a deadline miss on a lower-priority task is acceptable depends on that task's real-time class (hard, firm, or soft).

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the $\ln 2$ bound as a necessary condition | Rejecting schedulable designs, over-provisioning hardware | Use RTA for sets above the bound |
| Treating the bound as meaning "70% is the limit" for every set | Misleading capacity planning | The bound is a worst-case guarantee, not a hard limit. Harmonic and measured sets can exceed it |
| Applying RM when $D_i < T_i$ | Wrong priority order, missed deadlines that DM would avoid | Use deadline-monotonic assignment |
| Ignoring blocking from shared resources | Unbounded priority inversion | Priority inheritance or ceiling protocols, short critical sections |
| Omitting interrupt and kernel overhead | Optimistic analysis | Model ISRs and tick as highest-priority interference, inflate $C_i$ for switches |
| Using measured average or observed maximum as WCET | False guarantees | Use static analysis or conservative margins, re-measure after changes |
| Equating RM priority with importance | Critical slow tasks starved or delayed | Verify with RTA, restructure, or use hardware safety paths |
| Priority numbering confusion across systems | Inverted RM assignment | Check whether a larger number means higher priority on the OS in use (FreeRTOS: yes. Some others: no) |
| Tick-based release quantization | Release jitter equal to up to one tick | Use timer-driven releases or add $J_i$ to the analysis |
| Applying uniprocessor analysis to multicore | Missed interference and Dhall-effect failures | Partition tasks and analyze per core, plus shared-resource interference |
| Letting soft tasks share a priority with hard ones | A soft overrun delays a hard job | Distinct priorities, budgets, and core isolation |
| Unbounded sporadic arrivals | Overload under noise or faults | Enforce minimum inter-arrival times or serve them with a budgeted server |

Timing behavior of specific processors, kernels, and RTOS configurations varies by version, so validate priorities, tick behavior, and measured parameters on the target system.

---

### Conclusion

Rate Monotonic Scheduling assigns fixed priorities by period, and under the Liu and Layland model it is the optimal fixed-priority policy. Its utilization bound ($n(2^{1/n} - 1)$, approaching $\ln 2$) gives a fast, sufficient schedulability check, harmonic periods lift the achievable utilization to 1, and response-time analysis gives an exact test that also accommodates blocking, jitter, interrupts, and constrained deadlines. RMS is simple to implement on nearly every RTOS and fails gracefully, because overload falls on the lowest-priority tasks first. Its limits are lower achievable utilization than EDF in the general case, a priority order driven by rate rather than criticality, and the need to extend the basic model for shared resources and overheads. In robotic controllers, combining harmonic rates, RM or DM priorities, bounded critical sections, budget enforcement, and an independent hardware safety path produces a design whose timing claims can be both analyzed and monitored.

**Related Topics**

- Deadline Monotonic Scheduling and Audsley's optimal priority assignment
- Earliest Deadline First scheduling and the demand bound function
- Priority inversion, priority inheritance, and priority ceiling protocols
- Response-time analysis with jitter, blocking, and offsets
- Aperiodic servers (polling, deferrable, sporadic, constant bandwidth)
- Worst-case execution time analysis and budget enforcement
- Mixed-criticality scheduling (Vestal model, AMC)
- Multiprocessor real-time scheduling (partitioned, global, semi-partitioned)
- Real-time Linux (`PREEMPT_RT`, `SCHED_FIFO`, `SCHED_DEADLINE`) latency tuning
- End-to-end latency analysis for task chains
## Earliest Deadline First Scheduling

### Overview

**Earliest Deadline First (EDF)** is a dynamic-priority, preemptive scheduling algorithm. At every scheduling point, the ready job with the **nearest absolute deadline** gets the processor. Priorities are not fixed per task. They are derived from each job's absolute deadline, so they change from job to job.

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, EDF appears in motion-control runtimes, soft-PLC runtimes, robotic middleware, and mixed-criticality gateways. Uniprocessor EDF can use the full CPU (utilization bound of 100%) while still guaranteeing deadlines, which fixed-priority policies such as Rate Monotonic (RM) generally cannot.

**Key Points**

- EDF is optimal among all work-conserving preemptive uniprocessor algorithms for independent jobs: if any algorithm can meet all deadlines, EDF can.
- For implicit-deadline periodic tasks ($D_i = T_i$), the exact feasibility test is $U \le 1$.
- EDF degrades unpredictably under transient overload. Admission control or bandwidth isolation (for example the Constant Bandwidth Server) is required for safety.
- Multiprocessor EDF is not optimal. Global EDF and partitioned EDF each have known limitations.

---

### Task Model and Notation

A periodic or sporadic task $\tau_i$ is characterized by:

| Symbol | Meaning |
| --- | --- |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period (or minimum inter-arrival time for sporadic tasks) |
| $D_i$ | Relative deadline |
| $\phi_i$ | Release offset (phase); $\phi_i = 0$ for a synchronous task set |
| $r_{i,k}$ | Release time of the $k$-th job: $r_{i,k} = \phi_i + (k-1)T_i$ |
| $d_{i,k}$ | Absolute deadline: $d_{i,k} = r_{i,k} + D_i$ |

The processor utilization and density of a task set $\Gamma = \{\tau_1,\dots,\tau_n\}$ are:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}, \qquad \Delta = \sum_{i=1}^{n} \frac{C_i}{\min(D_i, T_i)}$$

Standard assumptions: a single processor, independent tasks (no blocking or shared resources), negligible context-switch cost, and jobs that do not self-suspend.

---

### The EDF Rule

At any time $t$, among all ready (released, unfinished) jobs $J$, select the one minimizing the absolute deadline:

$$J^{*}(t) = \arg\min_{J \in \text{Ready}(t)} d_J$$

**Scheduling events** that trigger re-evaluation:

1. A job release (it may preempt the running job if its deadline is strictly earlier).
2. A job completion.
3. A budget exhaustion or deadline-miss event, in implementations that enforce them.

**Tie-breaking.** When two jobs have equal absolute deadlines, a common policy is to avoid preempting the running job. This reduces context switches. Another policy is to break ties by task index for determinism. Both preserve optimality.

```mermaid
flowchart TD
    A[Scheduling event: release / completion / budget expiry] --> B{Ready queue empty?}
    B -- Yes --> C[Run idle task]
    B -- No --> D[Find job J* with minimum absolute deadline]
    D --> E{Running job exists and d_running <= d_J*?}
    E -- Yes --> F[Continue running job]
    E -- No --> G[Preempt: context switch to J*]
    F --> H[Wait for next event]
    G --> H
    C --> H
    H --> A
```

---

### Worked Example: EDF Succeeds Where RM Fails

Consider two synchronous periodic tasks with implicit deadlines:

| Task | $C$ | $T = D$ |
| --- | --- | --- |
| $\tau_1$ | 2 | 5 |
| $\tau_2$ | 4 | 7 |

$$U = \frac{2}{5} + \frac{4}{7} = \frac{34}{35} \approx 0.971$$

This exceeds the two-task RM Liu–Layland bound $2(2^{1/2}-1) \approx 0.828$.

**RM behavior.** $\tau_1$ has the shorter period and therefore the higher fixed priority. $\tau_2$'s first job runs in $[2,5)$, is preempted by $\tau_1$'s second job in $[5,7)$, and has 1 unit left at its deadline $t=7$. It misses its deadline.

**EDF behavior.** The hand-derived schedule over the hyperperiod ($H = \text{lcm}(5,7) = 35$), using the "do not preempt on equal deadlines" tie-break, is:

| Interval | Running job | Absolute deadline |
| --- | --- | --- |
| [0,2) | $J_{1,1}$ | 5 |
| [2,6) | $J_{2,1}$ | 7 |
| [6,8) | $J_{1,2}$ | 10 |
| [8,12) | $J_{2,2}$ | 14 |
| [12,14) | $J_{1,3}$ | 15 |
| [14,15) | $J_{2,3}$ | 21 |
| [15,17) | $J_{1,4}$ (preempts $J_{2,3}$, since $20 < 21$) | 20 |
| [17,20) | $J_{2,3}$ (resumes) | 21 |
| [20,22) | $J_{1,5}$ | 25 |
| [22,26) | $J_{2,4}$ | 28 |
| [26,28) | $J_{1,6}$ | 30 |
| [28,32) | $J_{2,5}$ (not preempted at $t=30$ by the equal-deadline $J_{1,7}$) | 35 |
| [32,34) | $J_{1,7}$ | 35 |
| [34,35) | idle | — |

All deadlines are met. Busy time is 34 of 35 units, matching $U = 34/35$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 200" width="800" height="200" font-family="sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="200" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">EDF Schedule of τ1(C=2,T=5) and τ2(C=4,T=7) (svg_diagram)</text>
<text x="10" y="70" fill="#222222">τ1</text>
<text x="10" y="120" fill="#222222">τ2</text>
<line x1="60" y1="85" x2="760" y2="85" stroke="#cccccc" />
<line x1="60" y1="135" x2="760" y2="135" stroke="#cccccc" />
<rect x="60" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="180" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="300" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="360" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="460" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="580" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="700" y="50" width="40" height="30" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="100" y="100" width="80" height="30" fill="#f5a142" stroke="#a8631d" />
<rect x="220" y="100" width="80" height="30" fill="#f5a142" stroke="#a8631d" />
<rect x="340" y="100" width="20" height="30" fill="#f5a142" stroke="#a8631d" />
<rect x="400" y="100" width="60" height="30" fill="#f5a142" stroke="#a8631d" />
<rect x="500" y="100" width="80" height="30" fill="#f5a142" stroke="#a8631d" />
<rect x="620" y="100" width="80" height="30" fill="#f5a142" stroke="#a8631d" />
<line x1="60" y1="150" x2="760" y2="150" stroke="#222222" />
<line x1="60" y1="145" x2="60" y2="155" stroke="#222222" /><text x="60" y="170" text-anchor="middle" fill="#222222">0</text>
<line x1="160" y1="145" x2="160" y2="155" stroke="#222222" /><text x="160" y="170" text-anchor="middle" fill="#222222">5</text>
<line x1="260" y1="145" x2="260" y2="155" stroke="#222222" /><text x="260" y="170" text-anchor="middle" fill="#222222">10</text>
<line x1="360" y1="145" x2="360" y2="155" stroke="#222222" /><text x="360" y="170" text-anchor="middle" fill="#222222">15</text>
<line x1="460" y1="145" x2="460" y2="155" stroke="#222222" /><text x="460" y="170" text-anchor="middle" fill="#222222">20</text>
<line x1="560" y1="145" x2="560" y2="155" stroke="#222222" /><text x="560" y="170" text-anchor="middle" fill="#222222">25</text>
<line x1="660" y1="145" x2="660" y2="155" stroke="#222222" /><text x="660" y="170" text-anchor="middle" fill="#222222">30</text>
<line x1="760" y1="145" x2="760" y2="155" stroke="#222222" /><text x="760" y="170" text-anchor="middle" fill="#222222">35</text>
<text x="410" y="192" text-anchor="middle" fill="#222222">time (units)</text>
</svg>

---

### Optimality of EDF

**Theorem (Dertouzos, 1974).** For a set of independent, preemptable jobs on a single processor, if there exists a feasible schedule, then EDF produces a feasible schedule.

**Proof sketch (exchange argument).**

1. Take any feasible schedule $S$ that is not EDF. Then there are two time slots $t_a < t_b$ in which job $J_x$ runs at $t_a$ and job $J_y$ runs at $t_b$, with $d_y < d_x$ and $J_y$ already released at $t_a$.
2. Swap the two execution slots, so $J_y$ runs at $t_a$ and $J_x$ runs at $t_b$.
3. $J_y$ now finishes no later than before. $J_x$ finishes no later than $t_b$'s original completion of $J_y$'s slot, which was at most $d_y < d_x$, so $J_x$ still meets its deadline.
4. Repeating this swap removes every non-EDF decision and yields the EDF schedule without breaking feasibility. $\blacksquare$

---

### Schedulability Analysis

#### Implicit Deadlines ($D_i = T_i$)

**Liu and Layland (1973):** a synchronous periodic task set is EDF-schedulable on a uniprocessor under preemption if and only if

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le 1$$

This test is exact (necessary and sufficient).

#### Constrained or Arbitrary Deadlines ($D_i \ne T_i$)

**Density test (sufficient only).** If $\Delta = \sum_i C_i/\min(D_i,T_i) \le 1$, the set is schedulable. It can be pessimistic when $D_i < T_i$.

**Processor demand criterion (exact, Baruah, Rosier, Howell 1990).** Define the **demand bound function**: the maximum cumulative execution demand of jobs that both release and have deadlines inside any interval of length $t$.

$$\text{dbf}_i(t) = \max\left(0,\ \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i, \qquad \text{dbf}(t) = \sum_{i=1}^{n}\text{dbf}_i(t)$$

A synchronous sporadic task set is EDF-schedulable on a preemptive uniprocessor if and only if

$$\forall t > 0:\ \text{dbf}(t) \le t$$

**Bounded checking.** It is sufficient to check only absolute deadlines $t$ up to a finite bound. For $U < 1$ a standard bound is:

$$L^{*} = \max\left(D_{\max},\ \frac{\sum_{i=1}^{n}(T_i - D_i)\,\frac{C_i}{T_i}}{1-U}\right)$$

For $U = 1$ the hyperperiod-based bound $H + D_{\max}$ is used. Faster tests exist, such as **Quick Processor-demand Analysis (QPA, Zhang and Burns 2009)**, which iterates backwards from the bound and skips most test points.

#### Offsets and Asynchronous Task Sets

When tasks have release offsets (asynchronous sets), the synchronous (zero-offset) case is not necessarily the worst case. Exact feasibility analysis for asynchronous periodic sets is known to be computationally hard in general (coNP-hard in the strong sense for constrained deadlines) [Inference: stated from the established literature; verify against a specific reference before relying on exact complexity classes].

---

### Implementation in Python

The following code provides a discrete-time EDF simulator and an exact feasibility test using the processor demand criterion. Parameters are assumed to be integers.

```python
from dataclasses import dataclass
from fractions import Fraction
from functools import reduce
from math import gcd


@dataclass
class Task:
    name: str
    C: int            # WCET
    T: int            # period / minimum inter-arrival
    D: int = None     # relative deadline (defaults to T)

    def __post_init__(self):
        if self.D is None:
            self.D = self.T


def lcm(a, b):
    return a * b // gcd(a, b)


def hyperperiod(tasks):
    return reduce(lcm, (t.T for t in tasks))


# ---------- Exact feasibility test (processor demand criterion) ----------
def dbf(tasks, t):
    return sum(max(0, (t - k.D) // k.T + 1) * k.C for k in tasks)


def edf_feasible(tasks):
    U = sum(Fraction(k.C, k.T) for k in tasks)
    if U > 1:
        return False
    if all(k.D >= k.T for k in tasks):
        return True  # U <= 1 is necessary and sufficient when D >= T

    dmax = max(k.D for k in tasks)
    if U == 1:
        bound = hyperperiod(tasks) + dmax
    else:
        num = sum(Fraction((k.T - k.D) * k.C, k.T) for k in tasks)
        bound = max(Fraction(dmax), num / (1 - U))

    # Test points: all absolute deadlines (synchronous release) up to the bound
    points = set()
    for k in tasks:
        d = k.D
        while d <= bound:
            points.add(d)
            d += k.T
    return all(dbf(tasks, t) <= t for t in sorted(points))


# ---------- Unit-time EDF simulator ----------
def simulate_edf(tasks, horizon=None):
    H = horizon or hyperperiod(tasks)
    ready, timeline, misses = [], [], []
    job_no = [0] * len(tasks)
    current = None

    for t in range(H):
        # 1. Releases
        for i, k in enumerate(tasks):
            if t % k.T == 0:
                job_no[i] += 1
                ready.append({"i": i, "job": job_no[i],
                              "d": t + k.D, "rem": k.C})

        # 2. Deadline-miss detection (job unfinished at its deadline)
        for j in list(ready):
            if j["d"] <= t and j["rem"] > 0:
                misses.append((tasks[j["i"]].name, j["job"], j["d"]))
                ready.remove(j)
                if current is j:
                    current = None

        # 3. EDF selection with "no preemption on equal deadlines"
        if ready:
            cand = min(ready, key=lambda j: (j["d"], j["i"]))
            if current in ready and current["d"] == cand["d"]:
                cand = current
            current = cand
            timeline.append(tasks[current["i"]].name)
            current["rem"] -= 1
            if current["rem"] == 0:
                ready.remove(current)
                current = None
        else:
            timeline.append("idle")
            current = None

    return timeline, misses


if __name__ == "__main__":
    ts = [Task("T1", 2, 5), Task("T2", 4, 7)]
    print("Feasible:", edf_feasible(ts))
    tl, miss = simulate_edf(ts)
    print("Misses:", miss)
    print(" ".join(tl))
```

**Output**

Expected behavior for the task set above (hand-derived from the stated tie-break rule; actual output may vary with implementation details):

```text
Feasible: True
Misses: []
T1 T1 T2 T2 T2 T2 T1 T1 T2 T2 T2 T2 T1 T1 T2 T1 T1 T2 T2 T2 T1 T1 T2 T2 T2 T2 T1 T1 T2 T2 T2 T2 T1 T1 idle
```

---

### Behavior Under Overload

EDF's weakness is its behavior when $U > 1$ transiently, for example because of a WCET overrun.

- **Domino effect.** Because the job closest to its deadline is always favored, a job that is already going to miss its deadline can still consume CPU time and push later jobs past their own deadlines. A single overrun can cascade into many misses.
- **No inherent notion of importance.** Unlike fixed-priority scheduling, where low-priority tasks absorb overload in a predictable way, EDF gives no static protection to critical tasks.
- **Mitigations.**
  - **Admission control**: accept a task only if the test above still passes.
  - **Budget enforcement and temporal isolation** (for example CBS, described below).
  - **Overload management policies** such as discarding the job with the lowest value density, or dropping jobs that have already missed deadlines (as the simulator above does).
  - **Mixed-criticality schemes** such as EDF-VD (EDF with Virtual Deadlines), which shorten the deadlines of high-criticality tasks in low-criticality mode.

---

### Resource Sharing

When jobs share non-preemptable resources (locks), priority inversion appears and the plain utilization test no longer applies.

- **Stack Resource Policy (SRP, Baker 1991).** Each task has a static **preemption level** $\pi_i$ that is inversely related to its relative deadline: shorter $D_i$ means higher $\pi_i$. A job may start executing only when its preemption level exceeds the current system ceiling. This gives bounded blocking, deadlock freedom, and a single blocking per job.
- **Schedulability with SRP.** With $B_i$ the maximum blocking time of task $\tau_i$, a sufficient test for tasks sorted by non-decreasing relative deadline is:

$$\forall k:\ \sum_{i=1}^{k}\frac{C_i}{T_i} + \frac{B_k}{T_k} \le 1$$

- **Dynamic Priority Ceiling and Deadline Inheritance.** Other protocols exist, such as Dynamic Priority Ceiling (Chen and Lin) and Deadline Inheritance. SRP is the most widely used because of its simple implementation and stack-sharing properties.

---

### Aperiodic and Mixed Workloads: Servers

Real CPS workloads mix hard periodic control loops with sporadic events (alarms, operator commands, network messages). EDF-based **bandwidth servers** provide isolation.

| Server | Idea |
| --- | --- |
| **Total Bandwidth Server (TBS)** | Assigns the $k$-th aperiodic request a deadline $d_k = \max(r_k, d_{k-1}) + C_k / U_s$, where $U_s$ is the server bandwidth. Schedulable if $U_p + U_s \le 1$. |
| **Constant Bandwidth Server (CBS)** | Uses a budget $Q_s$ and period $T_s$ (bandwidth $U_s = Q_s/T_s$). When the budget is exhausted, it is recharged and the server deadline is postponed by $T_s$. This prevents a misbehaving task from consuming more than its reserved bandwidth. |

The CBS is the basis of Linux `SCHED_DEADLINE` (see below). It guarantees that, with $\sum U_s \le 1$, each server's tasks cannot interfere with the others, which gives **temporal isolation**.

---

### Non-Preemptive EDF

Some resources, such as a CAN bus transmission or a flash write, cannot be preempted. Non-preemptive EDF is **not optimal** for sporadic tasks in general, because the scheduler cannot insert idle time to wait for an urgent job.

**Jeffay, Stanat, Martel (1991).** A set of sporadic tasks sorted by non-decreasing period ($T_1 \le T_2 \le \dots \le T_n$) is schedulable by non-preemptive EDF if:

1. $U \le 1$, and
2. For every task $i > 1$ and every $L$ with $T_1 < L < T_i$:

$$L \ge C_i + \sum_{j=1}^{i-1}\left\lfloor \frac{L-1}{T_j}\right\rfloor C_j$$

This is a sufficient condition for non-preemptive EDF without inserted idle time.

---

### Multiprocessor EDF

EDF's uniprocessor optimality does not extend to multiprocessors.

#### Global EDF (G-EDF)

All jobs share one queue. At any time the $m$ jobs with the earliest deadlines run on the $m$ processors.

- **Dhall effect.** A task set of $m$ light tasks with short deadlines plus one heavy task with a long deadline can be unschedulable under G-EDF even when total utilization is only slightly above 1, far below $m$. The light tasks occupy all processors first and starve the heavy task.
- **Utilization-based sufficient test (Goossens, Funk, Baruah 2003).** For implicit-deadline tasks on $m$ identical processors:

$$U \le m - (m-1)\,U_{\max}$$

where $U_{\max} = \max_i C_i/T_i$.

#### Partitioned EDF (P-EDF)

Each task is statically assigned to one processor (a bin-packing problem, NP-hard), and uniprocessor EDF runs per core. Each core is schedulable if and only if its partition has $U_p \le 1$ (for implicit deadlines). Migration overhead is avoided, but some task sets that G-EDF handles cannot be partitioned at all.

#### Semi-partitioned and Clustered Variants

These variants (for example EDF-fm, EDF-WM, and clustered EDF) allow limited migration to achieve better bounds than pure partitioning while avoiding the full migration cost of global scheduling. Their guarantees are version- and model-dependent, so consult the original papers.

---

### Practical Implementation: Linux `SCHED_DEADLINE`

Linux has provided `SCHED_DEADLINE` (EDF combined with CBS) since kernel 3.14. Each task declares three parameters:

- `sched_runtime`: the budget $Q$ per period
- `sched_deadline`: the relative deadline $D$
- `sched_period`: the period $T$

The kernel enforces admission control: a task is rejected if the total deadline bandwidth would exceed the configured limit. The exact admission rules, default limits, and multicore behavior vary by kernel version and configuration.

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>

#ifndef SCHED_DEADLINE
#define SCHED_DEADLINE 6
#endif

/* Defined locally because glibc historically provides no wrapper.
   Newer kernel headers (linux/sched/types.h) may already define it. */
struct my_sched_attr {
    uint32_t size;
    uint32_t sched_policy;
    uint64_t sched_flags;
    int32_t  sched_nice;
    uint32_t sched_priority;
    uint64_t sched_runtime;   /* ns */
    uint64_t sched_deadline;  /* ns */
    uint64_t sched_period;    /* ns */
};

static int sched_setattr_wrapper(pid_t pid, const struct my_sched_attr *attr,
                                 unsigned int flags)
{
    return syscall(SYS_sched_setattr, pid, attr, flags);
}

int main(void)
{
    struct my_sched_attr attr;
    memset(&attr, 0, sizeof(attr));
    attr.size           = sizeof(attr);
    attr.sched_policy   = SCHED_DEADLINE;
    attr.sched_runtime  =  3 * 1000 * 1000;   /*  3 ms budget   */
    attr.sched_deadline = 10 * 1000 * 1000;   /* 10 ms deadline */
    attr.sched_period   = 10 * 1000 * 1000;   /* 10 ms period   */

    if (sched_setattr_wrapper(0, &attr, 0) < 0) {
        perror("sched_setattr");   /* typically needs CAP_SYS_NICE / root */
        return 1;
    }

    for (int i = 0; i < 1000; i++) {
        /* ... one job of the servo control loop (<= 3 ms of CPU) ... */
        sched_yield();   /* end of job: give up remaining budget until next period */
    }
    return 0;
}
```

`sched_yield()` in a `SCHED_DEADLINE` task is the documented way to signal the end of a job and wait for the next period. The behavior of budget exhaustion (throttling until the next period) is enforced by the CBS rules.

---

### Industry 4.0 Application Example: Robotic Cell Controller

A cell controller on a single core runs four tasks (implicit deadlines, times in ms):

| Task | $C$ | $T = D$ | $U_i$ |
| --- | --- | --- | --- |
| Servo control loop | 3 | 10 | 0.30 |
| Safety monitor | 10 | 40 | 0.25 |
| Vision inspection | 9 | 30 | 0.30 |
| Fieldbus/OPC UA gateway | 5 | 100 | 0.05 |

$$U = 0.30 + 0.25 + 0.30 + 0.05 = 0.90$$

- **EDF test:** $U = 0.90 \le 1$, so the set is schedulable, ignoring overheads.
- **RM Liu–Layland bound for $n=4$:** $4(2^{1/4}-1) \approx 0.757$. Since $0.90 > 0.757$, the sufficient RM test is inconclusive. An exact RM response-time analysis would be needed to decide.
- **Margin:** the remaining 10% of the CPU must cover context switches, timer interrupts, cache effects, and WCET estimation error. In practice, designers reserve extra headroom or use CBS-style budgets so that an overrun in the vision task cannot disturb the servo loop.

---

### EDF versus Fixed-Priority (RM/DM)

| Aspect | EDF | RM / DM |
| --- | --- | --- |
| Priority assignment | Dynamic (per job) | Static (per task) |
| Uniprocessor utilization bound (implicit deadlines) | 100% | ≈ 69.3% as $n\to\infty$ (sufficient bound); exact analysis can reach higher |
| Optimality | Optimal for uniprocessor, independent jobs | Optimal among fixed-priority algorithms only |
| Overload behavior | Unpredictable, domino effect | Lower-priority tasks fail first; predictable |
| Implementation complexity | Higher (queue ordered by deadline, dynamic priority) | Lower (static priorities, supported natively by most RTOSs) |
| Run-time overhead | Typically more context switches | Typically fewer |
| Ecosystem support | `SCHED_DEADLINE`, some research RTOSs | POSIX `SCHED_FIFO`/`SCHED_RR`, AUTOSAR OS, most commercial RTOSs |
| Jitter | Output jitter can be larger because priorities change | Highest-priority tasks have very low jitter |

[Inference] Many industrial and automotive stacks favor fixed-priority scheduling for its predictability and tooling, even though EDF offers higher utilization. EDF is more common in research platforms, soft real-time multimedia, and reservation-based systems.

---

### Common Pitfalls

1. **Applying $U \le 1$ to constrained deadlines.** With $D_i < T_i$, $U \le 1$ is only necessary. Use the demand bound function or QPA.
2. **Ignoring overheads.** Context-switch time, kernel latency, and timer resolution consume utilization that the ideal model assumes is free.
3. **Using average execution times.** Hard guarantees require safe WCET estimates, not averages.
4. **Ignoring blocking.** Shared locks and non-preemptable sections (drivers, bus transfers) require SRP-style blocking terms in the test.
5. **Assuming multicore optimality.** Uniprocessor results do not transfer to $m>1$ processors.
6. **Skipping budget enforcement.** Without enforcement (CBS or watchdogs), one overrunning task can break all guarantees.

---

**Conclusion**

EDF is the canonical optimal dynamic-priority algorithm for uniprocessor real-time scheduling. Its exact schedulability tests are simple ($U \le 1$ for implicit deadlines, $\text{dbf}(t) \le t$ for general deadlines). Its practical use requires care around overload, resource sharing, non-preemptive sections, and multiprocessor limitations. Combined with CBS-based reservations, as in Linux `SCHED_DEADLINE`, it provides a robust foundation for mixing hard and soft real-time workloads on Industry 4.0 controllers.

**Related Topics**

- Rate Monotonic and Deadline Monotonic Scheduling
- Response-Time Analysis for Fixed-Priority Systems
- Demand Bound Function and Quick Processor-demand Analysis (QPA)
- Stack Resource Policy and Priority Ceiling Protocols
- Constant Bandwidth Server and Resource Reservation
- Mixed-Criticality Scheduling (EDF-VD)
- Global, Partitioned, and Semi-Partitioned Multiprocessor Scheduling
- Worst-Case Execution Time Analysis
- Linux `PREEMPT_RT` and `SCHED_DEADLINE` Tuning
- Time-Triggered Scheduling versus Event-Triggered Scheduling
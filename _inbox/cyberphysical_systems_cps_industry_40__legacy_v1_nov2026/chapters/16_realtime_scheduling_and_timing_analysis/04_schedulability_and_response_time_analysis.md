## Schedulability and Response Time Analysis


### Overview

**Schedulability analysis** determines, before deployment, whether a set of real-time tasks running under a given scheduling policy will meet all deadlines. **Response Time Analysis (RTA)** is the most widely used exact technique for fixed-priority preemptive scheduling. It computes the **worst-case response time (WCRT)** $R_i$ of each task and compares it with the task's deadline $D_i$.

In Cyber-Physical Systems (CPS) and Industry 4.0, these analyses provide the evidence behind timing claims for PLC runtimes, motion controllers, automotive ECUs, avionics partitions, and networked control loops. A control loop with a missed deadline can degrade stability margins or violate safety requirements, so timing must be argued analytically, not just observed in testing.

**Key Points**

- A task set is **schedulable** under a policy if every job of every task meets its deadline in all possible release scenarios permitted by the task model.
- Tests are classified as **necessary**, **sufficient**, or **exact** (necessary and sufficient).
- RTA is exact for independent, preemptive, fixed-priority tasks with $D_i \le T_i$ and is extensible to blocking, jitter, arbitrary deadlines, and non-preemptive regions.
- Analysis results are only as trustworthy as their inputs: safe WCET bounds, correct minimum inter-arrival times, and a faithful model of the kernel, interrupts, and hardware.

---

### Task Model and Notation

| Symbol | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$ (periodic or sporadic) |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period or minimum inter-arrival time |
| $D_i$ | Relative deadline |
| $P_i$ | Fixed priority (larger priority value = more important in this text, i.e. $hp(i)$ is the set of higher-priority tasks) |
| $J_i$ | Release jitter: maximum delay between the nominal arrival and the moment the job becomes ready |
| $B_i$ | Maximum blocking time from lower-priority tasks (resource sharing, non-preemptive sections) |
| $R_i$ | Worst-case response time: maximum time from arrival to completion |
| $hp(i)$ | Set of tasks with priority higher than $\tau_i$ |
| $U$ | Total utilization, $U = \sum_i C_i/T_i$ |

**Standard assumptions** (relaxed in later sections): single processor, preemptive scheduling, independent tasks, negligible context-switch cost, $D_i \le T_i$, and tasks do not self-suspend.

**Schedulability condition** for task $\tau_i$:

$$R_i \le D_i$$

A task set is schedulable if this holds for every task.

---

### Classes of Schedulability Tests

| Class | Meaning | Typical Use |
| --- | --- | --- |
| **Necessary** | If it fails, the set is definitely unschedulable. Passing proves nothing. | Quick rejection ($U > 1$ on one processor) |
| **Sufficient** | If it passes, the set is definitely schedulable. Failing is inconclusive. | Fast online admission, such as the Liu–Layland bound |
| **Exact** | Passes if and only if the set is schedulable. | Final design verification (RTA, demand bound analysis) |

```mermaid
flowchart TD
    A[Task set with C, T, D, priorities] --> B{U > 1?}
    B -- Yes --> X[Unschedulable: necessary test failed]
    B -- No --> C{Sufficient test passes? e.g. Liu-Layland bound}
    C -- Yes --> S[Schedulable]
    C -- No --> D[Run exact test: RTA or demand bound analysis]
    D --> E{All R_i <= D_i?}
    E -- Yes --> S
    E -- No --> X2[Unschedulable under this policy and priorities]
    X2 --> F[Redesign: change priorities, reduce WCET, raise periods, or add resources]
```

---

### Utilization-Based Tests

#### Liu and Layland Bound (Rate Monotonic)

For $n$ independent periodic tasks with implicit deadlines ($D_i = T_i$) under Rate Monotonic (RM) priority assignment, the set is schedulable if:

$$U \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$ the bound tends to $\ln 2 \approx 0.693$.

| $n$ | Bound |
| --- | --- |
| 1 | 1.000 |
| 2 | 0.828 |
| 3 | 0.780 |
| 4 | 0.757 |
| $\infty$ | 0.693 |

This test is **sufficient only**. Many task sets above the bound are still schedulable, which is why exact analysis is needed.

#### Hyperbolic Bound

A tighter sufficient test for RM (Bini, Buttazzo, Buttazzo):

$$\prod_{i=1}^{n}\left(\frac{C_i}{T_i} + 1\right) \le 2$$

It accepts every set the Liu–Layland bound accepts and some it rejects.

#### Harmonic Task Sets

If every period divides every longer period (harmonic periods), RM schedules the set whenever $U \le 1$.

#### EDF Utilization Test

Under Earliest Deadline First with implicit deadlines on a uniprocessor, $U \le 1$ is necessary and sufficient. For constrained deadlines the processor demand criterion, $\text{dbf}(t) \le t$ for all relevant $t$, is the exact test.

---

### Exact Response Time Analysis (Fixed Priority)

#### Core Idea: The Critical Instant

For independent fixed-priority tasks, the worst-case response time of $\tau_i$ occurs when $\tau_i$ is released **simultaneously with all higher-priority tasks** (the **critical instant**). This holds for synchronous release with no jitter and offsets unknown or adversarial.

During the response window of length $R_i$, task $\tau_i$ must execute its own $C_i$ plus the interference of every higher-priority task. A higher-priority task $\tau_j$ can release at most $\lceil R_i / T_j \rceil$ jobs in that window.

#### The Recurrence

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

This is solved by fixed-point iteration:

$$R_i^{(0)} = C_i, \qquad R_i^{(k+1)} = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

**Termination.** The sequence is monotonically non-decreasing. Iteration stops when $R_i^{(k+1)} = R_i^{(k)}$ (converged, $R_i$ found) or when $R_i^{(k+1)} > D_i$ (deadline exceeded, task unschedulable). With integer parameters the sequence is bounded when $U < 1$ for the relevant task subset, so it converges or crosses the deadline in a finite number of steps.

```mermaid
flowchart TD
    A[Start: R = C_i] --> B[Compute I = sum over hp of ceil R / T_j times C_j]
    B --> C[R_new = C_i + I]
    C --> D{R_new == R?}
    D -- Yes --> E[Converged: R_i = R]
    D -- No --> F{R_new > D_i?}
    F -- Yes --> G[Unschedulable: stop]
    F -- No --> H[R = R_new]
    H --> B
    E --> I{R_i <= D_i?}
    I -- Yes --> J[Task schedulable]
    I -- No --> G
```

---

### Worked Example: RTA Succeeds Above the Liu–Layland Bound

Three tasks with implicit deadlines, priorities by Rate Monotonic (shorter period = higher priority). Times are in ms.

| Task | $C$ | $T = D$ | Priority |
| --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | Highest |
| $\tau_2$ | 2 | 6 | Medium |
| $\tau_3$ | 3 | 13 | Lowest |

$$U = \frac{1}{4} + \frac{2}{6} + \frac{3}{13} \approx 0.250 + 0.333 + 0.231 = 0.814$$

The Liu–Layland bound for $n=3$ is $0.780$. Since $0.814 > 0.780$, the sufficient test is **inconclusive**. We apply exact RTA.

**Task $\tau_1$** (no higher-priority tasks): $R_1 = C_1 = 1 \le 4$. Schedulable.

**Task $\tau_2$** ($hp = \{\tau_1\}$):

- $R_2^{(0)} = 2$
- $R_2^{(1)} = 2 + \lceil 2/4 \rceil \cdot 1 = 3$
- $R_2^{(2)} = 2 + \lceil 3/4 \rceil \cdot 1 = 3$ (converged)

$R_2 = 3 \le 6$. Schedulable.

**Task $\tau_3$** ($hp = \{\tau_1, \tau_2\}$):

- $R_3^{(0)} = 3$
- $R_3^{(1)} = 3 + \lceil 3/4 \rceil \cdot 1 + \lceil 3/6 \rceil \cdot 2 = 3 + 1 + 2 = 6$
- $R_3^{(2)} = 3 + \lceil 6/4 \rceil \cdot 1 + \lceil 6/6 \rceil \cdot 2 = 3 + 2 + 2 = 7$
- $R_3^{(3)} = 3 + \lceil 7/4 \rceil \cdot 1 + \lceil 7/6 \rceil \cdot 2 = 3 + 2 + 4 = 9$
- $R_3^{(4)} = 3 + \lceil 9/4 \rceil \cdot 1 + \lceil 9/6 \rceil \cdot 2 = 3 + 3 + 4 = 10$
- $R_3^{(5)} = 3 + \lceil 10/4 \rceil \cdot 1 + \lceil 10/6 \rceil \cdot 2 = 3 + 3 + 4 = 10$ (converged)

$R_3 = 10 \le 13$. Schedulable.

**Conclusion of the example:** the task set is schedulable under RM even though it fails the Liu–Layland utilization test.

| Task | $C$ | $T = D$ | $R$ | Slack $D - R$ |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | 1 | 3 |
| $\tau_2$ | 2 | 6 | 3 | 3 |
| $\tau_3$ | 3 | 13 | 10 | 3 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 220" width="760" height="220" font-family="sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="220" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Critical Instant Response of τ3 (svg_diagram)</text>
<text x="10" y="62" fill="#222222">τ1</text>
<text x="10" y="112" fill="#222222">τ2</text>
<text x="10" y="162" fill="#222222">τ3</text>
<rect x="60" y="45" width="30" height="25" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="180" y="45" width="30" height="25" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="300" y="45" width="30" height="25" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="90" y="95" width="60" height="25" fill="#f5a142" stroke="#a8631d" />
<rect x="210" y="95" width="30" height="25" fill="#f5a142" stroke="#a8631d" />
<rect x="270" y="95" width="30" height="25" fill="#f5a142" stroke="#a8631d" />
<rect x="150" y="145" width="30" height="25" fill="#5cb85c" stroke="#2e7d32" />
<rect x="240" y="145" width="30" height="25" fill="#5cb85c" stroke="#2e7d32" />
<rect x="330" y="145" width="30" height="25" fill="#5cb85c" stroke="#2e7d32" />
<line x1="60" y1="185" x2="400" y2="185" stroke="#222222" />
<line x1="60" y1="180" x2="60" y2="190" stroke="#222222" /><text x="60" y="203" text-anchor="middle" fill="#222222">0</text>
<line x1="180" y1="180" x2="180" y2="190" stroke="#222222" /><text x="180" y="203" text-anchor="middle" fill="#222222">4</text>
<line x1="300" y1="180" x2="300" y2="190" stroke="#222222" /><text x="300" y="203" text-anchor="middle" fill="#222222">8</text>
<line x1="360" y1="180" x2="360" y2="190" stroke="#222222" /><text x="360" y="203" text-anchor="middle" fill="#222222">10</text>
<line x1="360" y1="140" x2="360" y2="175" stroke="#d9534f" stroke-dasharray="4" />
<text x="420" y="160" fill="#d9534f">R3 = 10 (completion)</text>
<text x="420" y="62" fill="#222222">τ1 releases at 0, 4, 8</text>
<text x="420" y="112" fill="#222222">τ2 releases at 0, 6</text>
</svg>

The diagram scale is 30 px per ms. τ3 (green) executes in the gaps left by τ1 and τ2 and finishes at $t=10$.

---

### Extending RTA

#### Blocking

When lower-priority tasks hold shared resources or run non-preemptive sections, a high-priority task can be delayed. With a bounded blocking term $B_i$:

$$R_i = B_i + C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Computing $B_i$ depends on the resource-access protocol:

| Protocol | Blocking property |
| --- | --- |
| **Priority Inheritance Protocol (PIP)** | Bounded, but a task may be blocked multiple times (chained blocking); deadlock is possible |
| **Priority Ceiling Protocol (PCP)** and **Immediate Ceiling Protocol (ICPP / Highest Locker)** | A task is blocked at most once, for at most the longest relevant critical section of a lower-priority task; deadlock free on a single processor |

Under ICPP/PCP, a common bound is $B_i = \max_{k \in lp(i)} \max_{z} \{ c_{k,z} : \text{ceil}(z) \ge P_i \}$, where $c_{k,z}$ is the length of the critical section of task $\tau_k$ on resource $z$ and $\text{ceil}(z)$ is the resource ceiling.

#### Release Jitter

If the release of $\tau_j$ can be delayed by up to $J_j$ after its nominal arrival (for example due to interrupt latency or a network delay), the interference it causes in a window is larger:

$$R_i = B_i + C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

The response time measured from the nominal arrival, including the task's own jitter, is $J_i + R_i$ and must satisfy:

$$J_i + R_i \le D_i$$

#### Arbitrary Deadlines ($D_i > T_i$)

When $D_i > T_i$, several jobs of the same task can be pending simultaneously, and the critical instant analysis must examine **multiple jobs** within the **level-$i$ busy period** (the interval during which the processor is continuously busy with work of priority $\ge P_i$).

For the $q$-th job ($q = 0, 1, 2, \dots$) in the busy period, the completion time $w_i(q)$ solves:

$$w_i(q) = B_i + (q+1)\,C_i + \sum_{j \in hp(i)} \left\lceil \frac{w_i(q) + J_j}{T_j} \right\rceil C_j$$

The response time of job $q$ is $R_i(q) = w_i(q) - qT_i$, and the worst case is:

$$R_i = \max_{q = 0,1,\dots,Q_i - 1} R_i(q)$$

where $Q_i$ is the number of jobs of $\tau_i$ in the level-$i$ busy period (the search stops at the first $q$ for which $w_i(q) \le (q+1)T_i$).

#### Non-Preemptive Fixed-Priority Scheduling

When jobs are non-preemptive, a job in progress cannot be displaced. The analysis computes the **queuing delay** before the job starts, then adds $C_i$ because once started the job runs to completion. A commonly used form for the start time of job $q$ is:

$$w_i(q) = B_i + q\,C_i + \sum_{j \in hp(i)} \left(\left\lfloor \frac{w_i(q) + J_j}{T_j} \right\rfloor + 1\right) C_j$$

with response time $R_i(q) = J_i + w_i(q) + C_i - qT_i$, where $B_i = \max_{k \in lp(i)} C_k$ (reduced to $\max_k (C_k - \epsilon)$ for discrete-time models, with $\epsilon$ the smallest time unit). The exact form of the analysis depends on the model, so refer to the original literature (for example the corrected CAN bus analysis by Davis, Burns, Bril, and Lukkien) before applying it to a specific protocol.

#### Interrupt Handlers and Operating System Overhead

Interrupt service routines (ISRs) typically preempt all tasks. They can be modeled as additional highest-priority sporadic tasks with their own $C$ and $T$ (minimum inter-arrival time). Context switches are commonly accounted for by inflating $C_i$:

$$C_i' = C_i + 2\,C_{cs}$$

where $C_{cs}$ is the context-switch cost, with one switch to start the job and one to resume the preempted task. Scheduler tick and timer overhead can be modeled as an additional periodic high-priority task.

---

### Priority Assignment

| Algorithm | Applicable Model | Optimality |
| --- | --- | --- |
| **Rate Monotonic (RM)** | $D_i = T_i$ | Optimal among fixed-priority assignments |
| **Deadline Monotonic (DM)** | $D_i \le T_i$ | Optimal among fixed-priority assignments |
| **Audsley's Optimal Priority Assignment (OPA)** | Any model where schedulability of a task depends only on the *set* of higher-priority tasks, not their relative order (for example arbitrary deadlines, jitter, blocking in some formulations) | Optimal: finds a feasible assignment if one exists |

**Audsley's algorithm** assigns priorities from the lowest level upward:

1. Starting at the lowest priority level, search the unassigned tasks for one that is schedulable at that level, assuming all other unassigned tasks have higher priority.
2. Assign the level to that task and remove it from the unassigned set.
3. Repeat for the next level. If no task is schedulable at some level, no feasible priority assignment exists (for models where OPA applies).

OPA requires $O(n^2)$ schedulability tests in the worst case. The compatibility condition above matters: some analyses (for example certain blocking formulations or non-preemptive analyses) violate it, so applying OPA there can give incorrect results.

---

### Python Implementation

The implementation below provides a response time analyzer with blocking, jitter, and per-task results, plus Audsley's optimal priority assignment for the constrained-deadline model. Parameters are assumed to be integers.

```python
from dataclasses import dataclass
from math import ceil
from typing import List, Optional


@dataclass
class Task:
    name: str
    C: int                 # WCET
    T: int                 # period / minimum inter-arrival time
    D: int = None          # relative deadline (defaults to T)
    J: int = 0             # release jitter
    B: int = 0             # blocking time (from lower priority tasks)
    prio: int = 0          # larger value = higher priority

    def __post_init__(self):
        if self.D is None:
            self.D = self.T


def response_time(task: Task, hp: List[Task], limit: Optional[int] = None) -> Optional[int]:
    """
    Fixed-point iteration for constrained deadlines (D <= T).
    Returns R (measured from the job's actual ready time) or None
    if the iteration exceeds `limit` (default: D - J).
    """
    limit = (task.D - task.J) if limit is None else limit
    R = task.C + task.B
    while True:
        interference = sum(ceil((R + j.J) / j.T) * j.C for j in hp)
        R_new = task.B + task.C + interference
        if R_new == R:
            return R
        if R_new > limit:
            return None
        R = R_new


def analyze(tasks: List[Task]):
    """Run RTA for all tasks; priority taken from Task.prio."""
    results = {}
    for t in tasks:
        hp = [o for o in tasks if o is not t and o.prio > t.prio]
        R = response_time(t, hp)
        results[t.name] = {
            "R": R,
            "schedulable": R is not None and (R + t.J) <= t.D,
        }
    return results


def audsley(tasks: List[Task]) -> Optional[List[Task]]:
    """
    Audsley's Optimal Priority Assignment for the D <= T model.
    Assigns priorities from the lowest level upward.
    Returns tasks with prio set, or None if no feasible assignment exists.
    """
    unassigned = list(tasks)
    n = len(tasks)
    for level in range(1, n + 1):          # level 1 = lowest priority
        placed = None
        for cand in unassigned:
            hp = [o for o in unassigned if o is not cand]
            R = response_time(cand, hp)
            if R is not None and (R + cand.J) <= cand.D:
                placed = cand
                break
        if placed is None:
            return None
        placed.prio = level
        unassigned.remove(placed)
    return tasks


if __name__ == "__main__":
    ts = [
        Task("tau1", C=1, T=4, prio=3),
        Task("tau2", C=2, T=6, prio=2),
        Task("tau3", C=3, T=13, prio=1),
    ]
    for name, r in analyze(ts).items():
        print(name, r)

    # Audsley on a deadline-constrained set
    ts2 = [
        Task("a", C=2, T=10, D=4),
        Task("b", C=2, T=10, D=8),
        Task("c", C=3, T=20, D=20),
    ]
    out = audsley(ts2)
    print("Audsley feasible:", out is not None)
    if out:
        for t in sorted(out, key=lambda x: -x.prio):
            print(t.name, "priority", t.prio)
```

**Output**

Expected behavior for the first task set, hand-derived from the recurrence above (actual output formatting may vary):

```text
tau1 {'R': 1, 'schedulable': True}
tau2 {'R': 3, 'schedulable': True}
tau3 {'R': 10, 'schedulable': True}
```

The Audsley run is expected to report a feasible assignment in which task `a` (shortest deadline) receives the highest priority. The exact printed ordering of ties is implementation dependent.

---

### Processor Demand Analysis for EDF

For Earliest Deadline First (EDF), a dynamic-priority policy in which the ready job with the earliest absolute deadline runs first, response time analysis is replaced or supplemented by **processor demand analysis**.

The **demand bound function** is the maximum cumulative execution demand of jobs that both arrive and have deadlines inside any interval of length $t$:

$$\text{dbf}(t) = \sum_{i=1}^{n} \max\left(0,\ \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i$$

A synchronous sporadic task set is EDF-schedulable on a preemptive uniprocessor if and only if:

$$\forall t > 0:\ \text{dbf}(t) \le t$$

It is sufficient to check absolute deadlines up to a finite bound. For $U < 1$ a standard bound is

$$L^{*} = \max\left(D_{\max},\ \frac{\sum_{i}(T_i - D_i)\,U_i}{1-U}\right)$$

with $U_i = C_i/T_i$. Faster procedures such as Quick Processor-demand Analysis (QPA) reduce the number of test points examined. Response times under EDF can also be computed (Spuri 1996), but the analysis is more involved than the fixed-priority recurrence because the critical instant is not simply the synchronous release.

---

### Application: Industry 4.0 Controller Example

An edge controller with a single core runs the following tasks under fixed-priority preemptive scheduling (times in ms, priorities by Deadline Monotonic):

| Task | $C$ | $T$ | $D$ | $B$ | Priority |
| --- | --- | --- | --- | --- | --- |
| ISR: encoder capture | 0.1 | 1 | 1 | 0 | 4 (highest) |
| Servo loop | 0.6 | 2 | 2 | 0.2 | 3 |
| Safety monitor | 1.0 | 10 | 5 | 0.2 | 2 |
| Fieldbus gateway | 2.0 | 20 | 20 | 0 | 1 (lowest) |

Utilization: $0.1 + 0.3 + 0.1 + 0.1 = 0.6$.

**Servo loop** ($hp$ = ISR):

- $R^{(0)} = 0.2 + 0.6 = 0.8$
- $R^{(1)} = 0.2 + 0.6 + \lceil 0.8/1 \rceil \cdot 0.1 = 0.9$
- $R^{(2)} = 0.2 + 0.6 + \lceil 0.9/1 \rceil \cdot 0.1 = 0.9$ (converged)

$R = 0.9 \le 2$.

**Safety monitor** ($hp$ = ISR, servo):

- $R^{(0)} = 0.2 + 1.0 = 1.2$
- $R^{(1)} = 1.2 + \lceil 1.2/1 \rceil \cdot 0.1 + \lceil 1.2/2 \rceil \cdot 0.6 = 1.2 + 0.2 + 0.6 = 2.0$
- $R^{(2)} = 1.2 + \lceil 2.0/1 \rceil \cdot 0.1 + \lceil 2.0/2 \rceil \cdot 0.6 = 1.2 + 0.2 + 0.6 = 2.0$ (converged)

$R = 2.0 \le 5$. The safety monitor has 3 ms of slack.

**Fieldbus gateway** ($hp$ = ISR, servo, safety):

- $R^{(0)} = 2.0$
- $R^{(1)} = 2.0 + \lceil 2.0/1 \rceil \cdot 0.1 + \lceil 2.0/2 \rceil \cdot 0.6 + \lceil 2.0/10 \rceil \cdot 1.0 = 2.0 + 0.2 + 0.6 + 1.0 = 3.8$
- $R^{(2)} = 2.0 + \lceil 3.8/1 \rceil \cdot 0.1 + \lceil 3.8/2 \rceil \cdot 0.6 + \lceil 3.8/10 \rceil \cdot 1.0 = 2.0 + 0.4 + 1.2 + 1.0 = 4.6$
- $R^{(3)} = 2.0 + \lceil 4.6/1 \rceil \cdot 0.1 + \lceil 4.6/2 \rceil \cdot 0.6 + \lceil 4.6/10 \rceil \cdot 1.0 = 2.0 + 0.5 + 1.8 + 1.0 = 5.3$
- $R^{(4)} = 2.0 + \lceil 5.3/1 \rceil \cdot 0.1 + \lceil 5.3/2 \rceil \cdot 0.6 + \lceil 5.3/10 \rceil \cdot 1.0 = 2.0 + 0.6 + 1.8 + 1.0 = 5.4$
- $R^{(5)} = 2.0 + \lceil 5.4/1 \rceil \cdot 0.1 + \lceil 5.4/2 \rceil \cdot 0.6 + \lceil 5.4/10 \rceil \cdot 1.0 = 2.0 + 0.6 + 1.8 + 1.0 = 5.4$ (converged)

$R = 5.4 \le 20$. All tasks are schedulable with the stated WCETs and blocking terms.

**Design reading.** The gateway's large slack (14.6 ms) suggests headroom for additional low-priority work, but any change to a higher-priority task's WCET or period should be re-analyzed because interference compounds through the recurrence.

---

### Sensitivity Analysis and Breakdown Utilization

Schedulability analysis is often turned into a design tool by asking how much a parameter can change before the set becomes unschedulable.

- **WCET sensitivity.** For task $\tau_k$, find the largest $C_k$ such that all tasks still pass RTA. This can be found by binary search on $C_k$ with RTA as the oracle.
- **Breakdown utilization.** Scale all $C_i$ by a common factor $\alpha$ and find the largest $\alpha$ for which the set remains schedulable. The resulting utilization is the breakdown utilization of that set under the chosen algorithm. For randomly generated RM task sets, breakdown utilization is often well above the Liu–Layland bound [Inference: reported in simulation studies and dependent on the task-set generation method].
- **Period sensitivity.** Find the smallest period $T_k$ for which the set remains schedulable, which indicates the highest sampling rate a control loop can support.

---

### Multiprocessor Considerations

Uniprocessor RTA does not transfer directly to multiprocessors.

- **Partitioned scheduling.** Tasks are statically assigned to cores (a bin-packing problem, NP-hard) and uniprocessor RTA is applied per core. This is the most common approach in industrial controllers because it keeps the analysis exact and the behavior predictable.
- **Global scheduling.** Tasks migrate among cores. The critical instant is not known in general for global fixed-priority scheduling, so many tests are sufficient only. Examples include the Bertogna–Cirinei–Lipari test and the response-time bounds of Guan et al.; their pessimism and applicability depend on the model, so consult the original papers.
- **Shared-resource and interconnect contention.** On multicore hardware, shared caches, memory buses, and DRAM controllers inflate execution times in ways that WCET analysis for a single core does not capture. Safe WCET bounds on multicore platforms require explicit modeling of interference or hardware partitioning.

---

### Networked and Distributed Systems

In distributed CPS, end-to-end timing combines task and message response times.

- **Holistic analysis (Tindell and Clark).** Computes the response times of tasks and messages iteratively, using the response time of a predecessor as the release jitter of its successor. The jitter of a task released by a message is the message's response-time variation, so the recurrences from the *Release Jitter* section are applied to all resources until all values converge.
- **CAN bus analysis.** Frame transmission on CAN is non-preemptive and priority-based, so the non-preemptive form of RTA applies, including the blocking term for a lower-priority frame already on the bus and queuing jitter. The original CAN analysis contained an error that was later corrected by Davis et al.
- **End-to-end latency.** For a cause-effect chain, the end-to-end reaction time depends on sampling and communication semantics (for example register-based versus queue-based communication) and not just on the sum of response times. [Inference: the sum of per-stage worst-case response times is a safe but often pessimistic bound for event-triggered chains; data-age and reaction-time analyses give tighter results in specific communication models.]

---

### Handling Uncertainty: Probabilistic and Mixed-Criticality Analysis

- **Probabilistic schedulability.** When WCET is hard to bound, execution times are modeled by distributions (for example via Extreme Value Theory) and the analysis computes the probability of a deadline miss. Results depend on the validity of the statistical assumptions, such as independence and representativeness of measurements, and should be treated with caution for safety-critical use.
- **Mixed-criticality.** Tasks have multiple WCET estimates, one per assurance level. Adaptive Mixed Criticality (AMC) analysis for fixed-priority scheduling derives response times for the low-criticality mode, the high-criticality mode, and the mode-switch. Analyses of this type (AMC-rtb and AMC-max) are sufficient tests with different pessimism levels.

---

### Common Pitfalls

1. **Using average execution times.** Hard guarantees need safe WCET upper bounds. Average-case values invalidate the analysis.
2. **Forgetting blocking and interrupt interference.** ISRs, driver critical sections, and non-preemptive regions can dominate response times in small systems.
3. **Assuming the critical instant applies unchanged.** It holds for independent synchronous sets; offsets, jitter, and shared resources modify or require extension of the analysis.
4. **Applying the Liu–Layland bound to constrained deadlines.** The bound assumes $D_i = T_i$ and RM priorities. With $D_i < T_i$, use DM priorities and RTA.
5. **Ignoring overheads.** Context switches, tick processing, cache and pipeline effects, and timer granularity consume time that the ideal model treats as free.
6. **Applying Audsley's algorithm where it is invalid.** OPA relies on the test depending only on the *set* of higher-priority tasks and not on their order. Verify this condition for the analysis in use.
7. **Mixing time units or discretization rounding.** Use integers in a common time base and round WCETs up and minimum inter-arrival times down.
8. **Treating a passing analysis as proof of system correctness.** The result is valid only if the model matches reality: actual minimum inter-arrival times, true WCET, and the actual scheduler behavior of the kernel. Behavior may vary across kernels and hardware.

---

### Tools and Standards

| Tool or Standard | Role |
| --- | --- |
| **MAST** (Modeling and Analysis Suite for Real-Time Applications) | Open-source schedulability analysis, including holistic analysis for distributed systems |
| **Cheddar** | Open-source real-time scheduling analysis and simulation tool |
| **SymTA/S**, **chronVAL**, **TimingArchitects** | Commercial timing analysis tools used in automotive development |
| **AbsInt aiT**, **RapiTime** | WCET analysis (static and measurement-based) providing inputs to schedulability analysis |
| **AUTOSAR Timing Extensions** and **ISO 26262** | Automotive frameworks that require timing analysis evidence for safety-related functions |

Tool capabilities and licensing change over time, so verify current features against vendor or project documentation.

---

**Conclusion**

Schedulability analysis converts a timing requirement into a verifiable claim. Utilization bounds give fast but pessimistic answers, while exact analysis (response time analysis for fixed priorities, processor demand analysis for EDF) removes the pessimism for the standard task model. Extensions for blocking, release jitter, arbitrary deadlines, non-preemption, and overheads let the same recurrence structure cover realistic CPS platforms. The reliability of every result rests on trustworthy inputs and a model that faithfully reflects the scheduler, the hardware, and the communication stack.

**Related Topics**

- Worst-Case Execution Time Analysis (static, measurement-based, hybrid)
- Priority Ceiling and Stack Resource Policies for Blocking Analysis
- Audsley's Optimal Priority Assignment and Robust Priority Assignment
- Holistic and End-to-End Timing Analysis for Distributed Systems
- CAN Bus and Time-Sensitive Networking (TSN) Response Time Analysis
- Multiprocessor Schedulability: Global, Partitioned, and Semi-Partitioned Analysis
- Mixed-Criticality Scheduling (AMC, EDF-VD)
- Probabilistic Timing Analysis and Extreme Value Theory
- Cause-Effect Chain Latency: Data Age and Reaction Time
- Timing Verification Tooling and Certification Evidence (ISO 26262, DO-178C)
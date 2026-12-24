## Rate Monotonic and Deadline Monotonic Scheduling


### Overview

Real-time systems must deliver results by deadlines, not merely quickly. In a Cyber-Physical System (CPS), a control loop that samples late or an actuator command that arrives after its deadline can degrade stability or safety. **Fixed-priority preemptive scheduling** assigns each task a priority that never changes at run time, and the processor always runs the highest-priority ready task. **Rate Monotonic (RM)** and **Deadline Monotonic (DM)** are the two classical rules for assigning those fixed priorities.

| Policy | Priority rule | Optimal for | Typical assumption |
| --- | --- | --- | --- |
| Rate Monotonic (RM) | Shorter period gives higher priority | Fixed-priority scheduling of periodic tasks with implicit deadlines ($D_i=T_i$) | Independent, preemptible, synchronous release |
| Deadline Monotonic (DM) | Shorter relative deadline gives higher priority | Fixed-priority scheduling of periodic or sporadic tasks with constrained deadlines ($D_i\le T_i$) | Same as RM, with $D_i\le T_i$ |
| Audsley's Optimal Priority Assignment (OPA) | Search per priority level | Cases where neither RM nor DM is optimal (for example arbitrary deadlines, offsets) | Needs a schedulability test that is OPA-compatible |

**Relevance to Industry 4.0 and CPS:** RM and DM underlie the priority configuration of many real-time operating systems (RTOS) and PLC runtimes used in motion control, robotics, automotive ECUs, avionics, and industrial gateways. Control loops with different sampling rates (for example a 1 kHz current loop, a 200 Hz velocity loop, and a 10 Hz supervisory task) map naturally onto rate-monotonic priorities. Exact priority mappings and scheduler behavior differ between RTOS products, so verify them against the target platform [Unverified].

### Task Model and Notation

A **periodic task** $\tau_i$ releases a job every $T_i$ time units. It is characterized by:

| Symbol | Meaning |
| --- | --- |
| $C_i$ | Worst-case execution time (WCET) of one job |
| $T_i$ | Period (or minimum inter-arrival time for sporadic tasks) |
| $D_i$ | Relative deadline: each job must finish within $D_i$ of its release |
| $\phi_i$ | Release offset (phase) of the first job |
| $B_i$ | Worst-case blocking time from lower-priority tasks (shared resources) |
| $J_i$ | Release jitter |
| $R_i$ | Worst-case response time |
| $U_i=C_i/T_i$ | Utilization of task $i$ |
| $U=\sum_{i=1}^{n}U_i$ | Total utilization |

**Deadline classes:**

- **Implicit deadlines:** $D_i=T_i$
- **Constrained deadlines:** $D_i\le T_i$
- **Arbitrary deadlines:** $D_i$ may exceed $T_i$ (several jobs of the same task can be active at once)

**Standard assumptions (Liu and Layland model):**

1. Tasks are independent (no precedence constraints or shared resources).
2. Tasks are fully preemptible, and context-switch cost is zero or included in $C_i$.
3. All tasks are released synchronously at time 0 (the critical instant, defined below).
4. $C_i$ is a safe upper bound on execution time.
5. A single processor executes the tasks.

Tasks are conventionally indexed in priority order, so that task 1 has the highest priority.

The **hyperperiod** is $H=\operatorname{lcm}(T_1,\dots,T_n)$. For a synchronous periodic task set, the schedule repeats every $H$.

### Rate Monotonic Scheduling

#### Priority Assignment

RM assigns priority in order of increasing period: if $T_i<T_j$, then task $i$ has higher priority than task $j$. Ties are broken arbitrarily but consistently.

#### The Critical Instant

The **critical instant** of a task is the release time at which its response time is largest. Liu and Layland showed that for fixed-priority preemptive scheduling, the critical instant for task $i$ occurs when it is released simultaneously with all higher-priority tasks. Consequently, if task $i$ meets its deadline when all tasks are released together at time 0, it meets its deadline for any other release pattern (for synchronous, independent tasks without offsets). This result underlies both the utilization bound and exact response-time analysis.

#### Optimality of RM

Among all fixed-priority assignments, RM is **optimal** for synchronous periodic tasks with implicit deadlines: if any fixed-priority assignment can schedule the task set, RM can. The proof exchanges the priorities of adjacent tasks whose order violates rate-monotonic ordering and shows that schedulability is preserved. RM is not optimal in general among all scheduling algorithms. Earliest Deadline First (EDF) can schedule any implicit-deadline task set with $U\le1$ on one processor.

#### Liu and Layland Utilization Bound

A sufficient (but not necessary) test: a set of $n$ independent periodic tasks with implicit deadlines is schedulable under RM if

$$U=\sum_{i=1}^{n}\frac{C_i}{T_i}\le n\left(2^{1/n}-1\right)$$

| $n$ | Bound $n(2^{1/n}-1)$ |
| --- | --- |
| 1 | 1.0000 |
| 2 | 0.8284 |
| 3 | 0.7798 |
| 4 | 0.7568 |
| 5 | 0.7435 |
| 10 | 0.7177 |
| $\infty$ | $\ln 2\approx0.6931$ |

The bound is tight in the sense that, for each $n$, a task set with utilization arbitrarily close to the bound exists that is not schedulable by RM (or any fixed-priority assignment) [Inference: tightness holds for the worst-case task set structure, not for typical sets]. A task set that fails the test may still be schedulable, so the test is **inconclusive** above the bound and requires an exact analysis.

#### Hyperbolic Bound

Bini, Buttazzo, and Buttazzo gave a less pessimistic sufficient test. The task set is RM-schedulable if

$$\prod_{i=1}^{n}\left(U_i+1\right)\le2$$

The hyperbolic bound is strictly tighter than the Liu-Layland bound: every set that passes the Liu-Layland test passes the hyperbolic test, but not vice versa.

#### Harmonic Task Sets

If every period divides every longer period (for example $T=\{10,20,40,80\}$), the tasks are **harmonic**, and RM can schedule any such implicit-deadline set with $U\le1$. Designing control loops with harmonic sampling periods is therefore a practical way to use almost the full processor under RM. More generally, with $K$ distinct harmonic chains, the bound improves toward $K\left(2^{1/K}-1\right)$ [Unverified: statement follows the harmonic-chain literature, confirm exact form before use].

#### Exact Test: Response-Time Analysis (RTA)

Response-time analysis (Joseph and Pandya; Audsley et al.) computes the worst-case response time of task $i$ as the smallest fixed point of

$$R_i=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i+J_j}{T_j}\right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, $B_i$ is the blocking time, and $J_j$ is the release jitter of task $j$. The iteration is:

$$R_i^{(0)}=C_i+B_i,\qquad R_i^{(m+1)}=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i^{(m)}+J_j}{T_j}\right\rceil C_j$$

The sequence is monotonically non-decreasing. It stops when $R_i^{(m+1)}=R_i^{(m)}$ (converged) or when $R_i^{(m)}>D_i-J_i$ (deadline miss, with $J_i$ the task's own jitter). Task $i$ is schedulable if the converged value satisfies $R_i+J_i\le D_i$. For constrained deadlines and no blocking, the test is **exact** (necessary and sufficient). When $D_i>T_i$, multiple jobs of the same task can overlap and a busy-period analysis over several jobs is required, because the first job is not necessarily the worst.

#### Worked Example: Utilization Tests and RTA

**Example**

Three tasks, implicit deadlines (times in ms):

| Task | $C_i$ | $T_i=D_i$ | $U_i$ | RM priority |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | 0.250 | Highest |
| $\tau_2$ | 2 | 6 | 0.333 | Middle |
| $\tau_3$ | 3 | 12 | 0.250 | Lowest |

Total utilization: $U=0.250+0.333+0.250=0.833$.

*Liu-Layland test:* the bound for $n=3$ is $0.7798$. Since $0.833>0.7798$, the test is **inconclusive**.

*Hyperbolic test:* $(1.25)(1.3333)(1.25)=2.083>2$, so this test is also **inconclusive**.

*Response-time analysis:*

- $\tau_1$: $R_1=C_1=1\le4$. Schedulable.
- $\tau_2$: start with $R^{(0)}=2$. Then $R^{(1)}=2+\lceil2/4\rceil\cdot1=3$. Next, $R^{(2)}=2+\lceil3/4\rceil\cdot1=3$. Converged: $R_2=3\le6$. Schedulable.
- $\tau_3$: start with $R^{(0)}=3$. Then $R^{(1)}=3+\lceil3/4\rceil\cdot1+\lceil3/6\rceil\cdot2=3+1+2=6$. Next, $R^{(2)}=3+\lceil6/4\rceil\cdot1+\lceil6/6\rceil\cdot2=3+2+2=7$. Next, $R^{(3)}=3+\lceil7/4\rceil\cdot1+\lceil7/6\rceil\cdot2=3+2+4=9$. Next, $R^{(4)}=3+\lceil9/4\rceil\cdot1+\lceil9/6\rceil\cdot2=3+3+4=10$. Next, $R^{(5)}=3+\lceil10/4\rceil\cdot1+\lceil10/6\rceil\cdot2=3+3+4=10$. Converged: $R_3=10\le12$. Schedulable.

**Conclusion of the example:** the task set is schedulable under RM even though both sufficient tests were inconclusive. This shows why exact analysis is needed for sets with utilization above the bounds. All values are hand-computed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) RM Schedule Over One Hyperperiod (H = 12 ms)</title>
<text x="350" y="20" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) RM Schedule Over One Hyperperiod (H = 12 ms)</text>
<text x="20" y="75" font-size="13" fill="currentColor" stroke="none">τ1</text>
<text x="20" y="130" font-size="13" fill="currentColor" stroke="none">τ2</text>
<text x="20" y="185" font-size="13" fill="currentColor" stroke="none">τ3</text>
<line x1="60" y1="90" x2="660" y2="90" />
<line x1="60" y1="145" x2="660" y2="145" />
<line x1="60" y1="200" x2="660" y2="200" />
<rect x="60" y="62" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="260" y="62" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="460" y="62" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="110" y="117" width="100" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="360" y="117" width="100" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="210" y="172" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="310" y="172" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<rect x="510" y="172" width="50" height="28" fill="currentColor" fill-opacity="0.35" />
<line x1="60" y1="215" x2="660" y2="215" />
<text x="60" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">0</text>
<text x="160" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">2</text>
<text x="260" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">4</text>
<text x="360" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">6</text>
<text x="460" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">8</text>
<text x="560" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">10</text>
<text x="660" y="232" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">12 ms</text>
</svg>

The schedule above shows the execution order for the three-task example. The lowest-priority task $\tau_3$ runs only in the gaps left by $\tau_1$ and $\tau_2$ and is split across three segments in the first hyperperiod, completing at $t=10$ ms, which matches $R_3=10$ ms.

### Deadline Monotonic Scheduling

#### Motivation

RM is optimal only when $D_i=T_i$. Many CPS tasks have deadlines shorter than their period, for example a sensor-processing task that runs every 20 ms but must publish its result within 5 ms to leave time for actuation. RM would give such a task a low priority because its period is long, even though its deadline is tight.

#### Priority Assignment

DM (Leung and Whitehead, 1982) assigns priority in order of increasing **relative deadline**: if $D_i<D_j$, then task $i$ has higher priority. When $D_i=T_i$ for all tasks, DM and RM coincide.

#### Optimality of DM

DM is **optimal** among fixed-priority assignments for synchronous periodic or sporadic task sets with constrained deadlines ($D_i\le T_i$): if any fixed-priority assignment is feasible, DM is. RM is not optimal in this setting.

DM is **not optimal** in general when:

- deadlines are arbitrary ($D_i>T_i$ for some tasks), or
- tasks have release offsets (asynchronous task sets), or
- there are shared resources and blocking, or
- the processor is non-preemptive [Inference: each case invalidates the interchange argument; consult the literature for the correct priority assignment].

For these cases, **Audsley's optimal priority assignment (OPA)** is the standard approach.

#### Schedulability Analysis for DM

The response-time recurrence is the same as for RM, but the schedulability condition is $R_i+J_i\le D_i$ with $D_i\le T_i$ and the higher-priority set $hp(i)$ determined by DM ordering:

$$R_i=C_i+B_i+\sum_{j\in hp(i)}\left\lceil\frac{R_i+J_j}{T_j}\right\rceil C_j\le D_i-J_i$$

**Sufficient utilization-style tests** exist, but they are weaker than for RM. A simple sufficient test uses density $\delta_i=C_i/D_i$:

$$\sum_{i=1}^{n}\frac{C_i}{D_i}\le n\left(2^{1/n}-1\right)$$

This is sufficient, but pessimistic (it treats each task as if its period were $D_i$) [Inference]. Exact response-time analysis is preferred.

#### Worked Example: DM vs. RM

**Example**

Two tasks (times in ms):

| Task | $C_i$ | $T_i$ | $D_i$ |
| --- | --- | --- | --- |
| $\tau_A$ | 2 | 10 | 10 |
| $\tau_B$ | 1 | 20 | 2 |

Under RM, $\tau_A$ has the shorter period and thus the higher priority. Then $\tau_B$ has response time

$$R_B=1+\lceil R_B/10\rceil\cdot2$$

which converges to $R_B=3$. That exceeds $D_B=2$, so **RM misses the deadline**.

Under DM, $\tau_B$ has the shorter deadline and the higher priority. Then $R_B=1\le2$ and $R_A=2+\lceil R_A/20\rceil\cdot1=3\le10$. **Both tasks meet their deadlines.**

This confirms that RM is not optimal for constrained deadlines while DM schedules the set. Values are hand-computed.

### Comparison of RM, DM, and EDF

| Property | RM | DM | EDF |
| --- | --- | --- | --- |
| Priority type | Fixed (by period) | Fixed (by deadline) | Dynamic (by absolute deadline) |
| Optimal class | Fixed-priority, implicit deadlines | Fixed-priority, constrained deadlines | All, for implicit deadlines on one processor |
| Utilization limit (guaranteed) | $n(2^{1/n}-1)$, up to 1.0 if harmonic | Test-dependent | $U\le1$ (implicit deadlines) |
| Overload behavior | Low-priority tasks fail first, predictable | Same | A single overrun can cause a domino effect [Inference: depends on the overload handling policy] |
| Run-time overhead | Low (static priority queue) | Low | Higher (dynamic ordering) |
| RTOS support | Very common (priorities map directly) | Common | Less common in mainstream RTOS |
| Analysis | Closed-form bounds plus exact RTA | Exact RTA | Processor demand analysis |

### Extensions and Practical Concerns

#### Blocking and Priority Inversion

When tasks share resources protected by locks, a high-priority task can be blocked by a low-priority task holding the lock. **Unbounded priority inversion** occurs when a medium-priority task preempts the lock holder. Two classic protocols bound the blocking time:

- **Priority Inheritance Protocol (PIP):** The lock holder inherits the priority of the highest-priority task it blocks. Blocking is bounded but chained blocking is possible, and deadlock is not prevented.
- **Priority Ceiling Protocol (PCP) and Immediate Ceiling Protocol (ICPP / Stack Resource Policy variants):** Each resource has a ceiling equal to the highest priority of any task that uses it. Under PCP, a task is blocked by at most one lower-priority critical section, and deadlock is prevented on a single processor.

With these protocols, the blocking term $B_i$ in the RTA equation is the longest critical section of a lower-priority task that uses a resource with ceiling at or above the priority of $\tau_i$ (under PCP and ICPP, at most one critical section) [Unverified: confirm exact definition for the chosen protocol].

#### Release Jitter and Offsets

Release jitter $J_j$ (variation in when a job becomes ready, for example from interrupt latency or network arrival variation) increases the interference term, which is why the RTA formula contains $\lceil(R_i+J_j)/T_j\rceil$. Task offsets can improve schedulability but complicate analysis, because the synchronous critical instant may not occur. Analyzing a task set with offsets as if synchronous is safe but potentially pessimistic [Inference].

#### Context-Switch and Kernel Overheads

Context-switch cost is commonly accounted for by inflating each WCET:

$$C_i'=C_i+2\,C_{cs}$$

where $C_{cs}$ is the cost of one context switch, with one switch in and one out per job. Timer interrupt handling (tick overhead) acts as an additional highest-priority task and should be included in the interference calculation. Exact accounting depends on the RTOS [Unverified].

#### Non-Preemptive and Limited-Preemption Cases

Some activities (flash writes, certain bus transactions, DMA, CAN frame transmission) cannot be preempted. Then lower-priority non-preemptive sections add blocking:

$$B_i=\max_{j\in lp(i)}C_j$$

(where $lp(i)$ is the set of lower-priority tasks, and the maximum is taken over their non-preemptive regions). Non-preemptive fixed-priority scheduling requires modified analysis, and DM is not optimal in that setting.

#### Sporadic and Aperiodic Tasks

- **Sporadic tasks** with minimum inter-arrival time $T_i$ are analyzed identically to periodic tasks.
- **Aperiodic requests** are commonly served by a **server task** (polling server, deferrable server, or sporadic server) that has its own period and budget and is analyzed as a periodic task. Server details differ between algorithms, and the deferrable server has a different interference profile from a periodic task [Unverified: consult the specific server algorithm for the exact bound].

#### Multiprocessor Scheduling

On multicore platforms, RM and DM can be applied in two ways:

- **Partitioned:** Each task is assigned to a core (a bin-packing problem) and uniprocessor RM or DM runs per core. This is analyzable with the uniprocessor tests, and is a common industrial choice.
- **Global:** A single priority queue serves all cores. Fixed-priority global scheduling suffers from anomalies such as the Dhall effect, where a task set with low total utilization can be unschedulable [Inference]. Rate-monotonic priority assignment is not optimal for global scheduling.

Shared caches, memory buses, and interconnects add interference that makes the WCET itself harder to bound [Unverified: platform-specific].

#### Mixed Criticality

When tasks have different criticality levels, plain RM or DM can let a low-criticality overrun hurt a high-criticality task. Practical safeguards include execution-time budgets enforced by the kernel and temporal partitioning, as used in some avionics and automotive standards. Specific mechanisms vary by platform [Unverified].

#### WCET Estimation

All of the analysis above depends on a safe $C_i$. Methods include static analysis, measurement-based approaches, and hybrid techniques. Measured maxima do not guarantee a safe upper bound unless coverage arguments are supported. Caches, pipelines, and interrupts all affect WCET.

### Priority Assignment Procedure

```mermaid
flowchart TD
    A["Collect tasks: C, T, D, jitter, blocking"] --> B{"Are all deadlines equal to periods?"}
    B -- "Yes" --> C["Assign Rate Monotonic priorities"]
    B -- "No" --> D{"Are all deadlines at most periods?"}
    D -- "Yes" --> E["Assign Deadline Monotonic priorities"]
    D -- "No" --> F["Use Audsley's optimal priority assignment with multi-job RTA"]
    C --> G["Quick check: Liu-Layland or hyperbolic bound"]
    G -- "Passes" --> H["Schedulable"]
    G -- "Inconclusive" --> I["Run exact response-time analysis"]
    E --> I
    F --> I
    I --> J{"R_i + J_i <= D_i for every task?"}
    J -- "Yes" --> H
    J -- "No" --> K["Revise: reduce C, harmonize periods, relax deadlines, change platform"]
```

### Audsley's Optimal Priority Assignment

When neither RM nor DM is optimal, Audsley's algorithm finds a feasible fixed-priority ordering if one exists, provided the schedulability test is **OPA-compatible**. The test for a task must depend only on the *set* of higher-priority tasks (not their relative order) and the *set* of lower-priority tasks, not on their order either. The response-time test satisfies this.

1. Start with the lowest priority level $n$ and the set of unassigned tasks $U$.
2. For each task in $U$, test whether it is schedulable at the current level, assuming all other unassigned tasks have higher priority.
3. Assign the first task that passes to that level and remove it from $U$.
4. Move to the next higher level. If no task passes at some level, no feasible fixed-priority assignment exists.

The algorithm needs at most $n(n+1)/2$ schedulability tests.

### Reference Implementations

#### Python: Bounds, RTA, and Priority Assignment

```python
import math

def ll_bound(n):
    return n * (2 ** (1.0 / n) - 1)

def utilization(tasks):
    return sum(t["C"] / t["T"] for t in tasks)

def passes_ll(tasks):
    return utilization(tasks) <= ll_bound(len(tasks))

def passes_hyperbolic(tasks):
    p = 1.0
    for t in tasks:
        p *= (t["C"] / t["T"] + 1.0)
    return p <= 2.0

def assign_priorities(tasks, policy="RM"):
    """Return tasks ordered from highest to lowest priority."""
    key = "T" if policy == "RM" else "D"
    return sorted(tasks, key=lambda t: t[key])

def response_time(i, ordered, max_iter=10000):
    """Worst-case response time of ordered[i]; ordered is highest-priority first.
    Valid for constrained deadlines (D <= T). Returns None if it exceeds D - J."""
    t = ordered[i]
    C, B, J, D = t["C"], t.get("B", 0.0), t.get("J", 0.0), t["D"]
    R = C + B
    for _ in range(max_iter):
        interference = sum(
            math.ceil((R + h.get("J", 0.0)) / h["T"]) * h["C"]
            for h in ordered[:i]
        )
        R_new = C + B + interference
        if R_new > D - J:
            return None
        if abs(R_new - R) < 1e-12:
            return R_new
        R = R_new
    return None

def analyze(tasks, policy="RM"):
    ordered = assign_priorities(tasks, policy)
    results = []
    for i, t in enumerate(ordered):
        R = response_time(i, ordered)
        results.append((t["name"], R, t["D"], R is not None))
    return results

def audsley(tasks):
    """Audsley's OPA with the constrained-deadline RTA; returns highest-first order or None."""
    unassigned = list(tasks)
    low_to_high = []
    for _ in range(len(tasks)):
        placed = False
        for cand in list(unassigned):
            higher = [t for t in unassigned if t is not cand]
            ordered = higher + [cand]       # candidate at the lowest open level
            if response_time(len(ordered) - 1, ordered) is not None:
                low_to_high.append(cand)
                unassigned.remove(cand)
                placed = True
                break
        if not placed:
            return None
    return list(reversed(low_to_high))

if __name__ == "__main__":
    ts = [
        {"name": "t1", "C": 1, "T": 4,  "D": 4},
        {"name": "t2", "C": 2, "T": 6,  "D": 6},
        {"name": "t3", "C": 3, "T": 12, "D": 12},
    ]
    print("U =", round(utilization(ts), 3), " LL bound =", round(ll_bound(3), 4))
    print("LL passes:", passes_ll(ts), " Hyperbolic passes:", passes_hyperbolic(ts))
    for name, R, D, ok in analyze(ts, "RM"):
        print(f"{name}: R={R} D={D} schedulable={ok}")

    cd = [
        {"name": "A", "C": 2, "T": 10, "D": 10},
        {"name": "B", "C": 1, "T": 20, "D": 2},
    ]
    print("RM :", analyze(cd, "RM"))
    print("DM :", analyze(cd, "DM"))
    print("OPA:", [t["name"] for t in audsley(cd)])
```

**Output**

Expected values from the hand analysis (printed formatting will differ):

```plaintext
U = 0.833  LL bound = 0.7798
LL passes: False  Hyperbolic passes: False
t1: R=1.0 D=4 schedulable=True
t2: R=3.0 D=6 schedulable=True
t3: R=10.0 D=12 schedulable=True
RM : B misses its deadline (response time 3 > 2); A schedulable
DM : both tasks schedulable
OPA: ['B', 'A']
```

[Unverified: exact output formatting, and the `None` returned for unschedulable tasks in RM mode, depend on the script as written. Run it to confirm.]

#### Python: Discrete-Time Preemptive Fixed-Priority Simulator

This simulator validates the analysis over one hyperperiod for integer-valued parameters and a synchronous release.

```python
from math import gcd
from functools import reduce

def lcm(a, b):
    return a * b // gcd(a, b)

def simulate(tasks, policy="RM"):
    """Unit-time simulation of synchronous periodic tasks over one hyperperiod.
    tasks: dicts with integer C, T, D. Returns worst observed response per task."""
    prio = {"RM": "T", "DM": "D"}[policy]
    order = sorted(tasks, key=lambda t: t[prio])
    H = reduce(lcm, (t["T"] for t in order))
    remaining = {}      # (task name, job index) -> remaining work
    release = {}        # (task name, job index) -> release time
    worst = {t["name"]: 0 for t in order}
    miss = False
    for now in range(H):
        for t in order:
            if now % t["T"] == 0:
                key = (t["name"], now // t["T"])
                remaining[key] = t["C"]
                release[key] = now
        # run the highest-priority ready job for one time unit
        for t in order:
            ready = [k for k in remaining if k[0] == t["name"] and remaining[k] > 0]
            if ready:
                k = min(ready, key=lambda x: x[1])      # oldest job first
                remaining[k] -= 1
                if remaining[k] == 0:
                    resp = now + 1 - release[k]
                    worst[t["name"]] = max(worst[t["name"]], resp)
                    if resp > t["D"]:
                        miss = True
                break
        # detect jobs still unfinished past their deadline
        for k, rem in remaining.items():
            if rem > 0:
                tk = next(x for x in order if x["name"] == k[0])
                if now + 1 - release[k] > tk["D"]:
                    miss = True
    return worst, miss

if __name__ == "__main__":
    ts = [
        {"name": "t1", "C": 1, "T": 4,  "D": 4},
        {"name": "t2", "C": 2, "T": 6,  "D": 6},
        {"name": "t3", "C": 3, "T": 12, "D": 12},
    ]
    print(simulate(ts, "RM"))
```

For the three-task example the simulator should report worst observed response times of 1, 3, and 10 time units with no misses, matching the response-time analysis.

#### C: Embedded Static-Priority Task Table (RTOS Style)

```c
#include <stdint.h>

typedef struct {
    const char *name;
    uint32_t    period_us;     /* T */
    uint32_t    deadline_us;   /* D */
    uint32_t    wcet_us;       /* C (measured plus safety margin, or analyzed) */
    uint8_t     priority;      /* larger = higher on many RTOSes; check yours */
} task_cfg_t;

/* Deadline Monotonic: shorter deadline -> higher priority number here.
   Convention differs between RTOSes, so verify before use. */
static const task_cfg_t task_table[] = {
    { "current_loop",  1000,   500,  120, 5 },
    { "velocity_loop", 5000,  4000,  600, 4 },
    { "safety_check", 10000,  8000, 1500, 3 },
    { "telemetry",   100000, 80000, 9000, 2 },
};

/* Offline check (host-side script or unit test):
   RTA must show R_i <= D_i for every entry, including kernel tick overhead. */
```

Many RTOS APIs expose a fixed number of priority levels, and some map a numerically smaller value to a higher priority while others do the opposite. Several tasks may be forced to share a level if there are fewer levels than tasks, in which case the tie-breaking policy (usually round-robin or FIFO within a level) must be included in the analysis [Inference: depends on the RTOS configuration].

#### Python: Periodic Task Skeleton with Absolute-Time Release

```python
import time

def periodic(task_fn, period_s, n_iter):
    """Release jobs at absolute times to avoid cumulative drift."""
    next_release = time.monotonic()
    for _ in range(n_iter):
        task_fn()
        next_release += period_s
        delay = next_release - time.monotonic()
        if delay > 0:
            time.sleep(delay)
        # if delay <= 0 the job overran its period: log a deadline-miss event
```

General-purpose Python on a non-real-time operating system does not provide hard timing guarantees. This skeleton illustrates the absolute-time pattern, which maps to calls such as `clock_nanosleep` with `TIMER_ABSTIME` on POSIX real-time systems or `vTaskDelayUntil` in FreeRTOS. Production hard real-time code runs on an RTOS or a real-time Linux configuration [Unverified: platform-specific].

### Practical Considerations in CPS and Industry 4.0

- **Choose harmonic periods when possible:** Selecting control-loop rates as integer multiples (for example 1, 2, 4, 8 ms) raises the usable RM utilization toward 100% and simplifies analysis.
- **Control performance and jitter:** For control tasks, input-output jitter degrades loop performance. Fixed-priority scheduling gives the highest-priority tasks the least jitter, and the lowest-priority tasks the most. Place the most jitter-sensitive loops at the highest priorities, or sample inputs and release outputs at fixed instants (for example, in timer interrupts) [Inference: design guidance, not universal].
- **Deadline vs. period for control loops:** A deadline shorter than the period (for example, the output must be applied within 20% of the sampling period) is a common requirement and favors DM over RM.
- **Interrupts:** Hardware interrupts effectively run above every task priority. Account for them as highest-priority sporadic tasks in the analysis.
- **Networked and distributed systems:** Field buses such as CAN use fixed-priority arbitration, so message identifiers play the role of priorities, and an RM/DM-style assignment with response-time analysis applies to message scheduling. Frames are non-preemptive, so the non-preemptive blocking term from the longest lower-priority frame must be included. Time-triggered Ethernet and TSN use schedule tables and gates rather than fixed priorities. Check the standard and device support for details [Unverified].
- **Containers and virtualized edge hardware:** Hypervisor scheduling, shared resources, and container runtimes add interference not visible in the task-level model. Hard guarantees need a real-time hypervisor or dedicated cores.
- **Online monitoring:** Log measured response times and deadline overruns (high-water marks), and compare them with analytical bounds to detect WCET assumptions that no longer hold after software updates.
- **Overload handling:** Define the behavior on a deadline miss (skip, restart, degrade, or fail safe) per task. Fixed-priority scheduling protects higher-priority tasks during overload, but this is only useful if the highest priorities are assigned to the most critical tasks. RM and DM assign priority by timing parameters and not by criticality, so the two can conflict [Inference].
- **Verification workflow:** Analysis (utilization bounds, then RTA), simulation, tracing on the target (for example, with RTOS trace tools), and stress tests with worst-case input patterns.

### Common Pitfalls

- Treating the Liu-Layland bound as necessary. Exceeding it does not imply a deadline miss, and an exact test is required.
- Applying RM when deadlines are shorter than periods. Use DM or OPA.
- Using DM for task sets with arbitrary deadlines, offsets, or non-preemptive tasks without checking that it remains optimal.
- Using average execution times rather than WCET in the analysis.
- Forgetting blocking, jitter, kernel tick cost, interrupt service routines, or context-switch overhead in the response-time equation.
- Ignoring priority inversion on shared resources, or using a mutex without a protocol that bounds the inversion.
- Assuming that a higher numeric priority value means higher priority on every RTOS.
- Having fewer RTOS priority levels than tasks without analyzing the effect of shared levels.
- Assuming uniprocessor results apply directly to multicore systems with shared caches and memory.
- Assigning priorities by perceived importance rather than by timing parameters, without verifying schedulability.
- Using relative-delay sleep for periodic tasks, which accumulates drift. Use absolute-time delays.
- Stopping the RTA iteration early without a convergence or deadline check, or not handling $D_i>T_i$.

**Key Points**

- RM gives higher priority to shorter periods and is optimal among fixed-priority assignments for synchronous implicit-deadline periodic tasks. DM gives higher priority to shorter deadlines and is optimal for constrained deadlines.
- The critical instant (simultaneous release with all higher-priority tasks) is the worst case for synchronous independent tasks and underlies both the utilization bounds and response-time analysis.
- The Liu-Layland bound $n(2^{1/n}-1)\to\ln2$ and the hyperbolic bound $\prod(U_i+1)\le2$ are sufficient only. Exact schedulability follows from the response-time recurrence $R_i=C_i+B_i+\sum_{j\in hp(i)}\lceil(R_i+J_j)/T_j\rceil C_j$.
- Harmonic periods allow RM to reach full utilization ($U\le1$).
- Blocking, jitter, overheads, and non-preemptive regions must be included in the analysis, and priority inheritance or ceiling protocols are needed to bound priority inversion.
- Audsley's algorithm gives an optimal assignment when RM and DM are not optimal.

**Conclusion**

Rate Monotonic and Deadline Monotonic scheduling provide simple, static, analyzable priority rules that match the requirements of many cyber-physical control systems. RM is sufficient for implicit-deadline periodic tasks, DM extends optimality to constrained deadlines, and exact response-time analysis converts the conservative utilization bounds into precise guarantees. Real deployments need the analysis to include blocking, jitter, kernel overheads, interrupts, and a trustworthy WCET, and they require validation on the target platform. Numerical figures in this reference are hand-computed or rule-of-thumb values to be confirmed by tools and measurement for the specific system.

**References**

- Liu, C.L. and Layland, J.W., "Scheduling Algorithms for Multiprogramming in a Hard-Real-Time Environment," Journal of the ACM, 1973.
- Leung, J.Y.-T. and Whitehead, J., "On the Complexity of Fixed-Priority Scheduling of Periodic, Real-Time Tasks," Performance Evaluation, 1982.
- Joseph, M. and Pandya, P., "Finding Response Times in a Real-Time System," The Computer Journal, 1986.
- Audsley, N., Burns, A., Richardson, M., Tindell, K. and Wellings, A., "Applying New Scheduling Theory to Static Priority Pre-emptive Scheduling," Software Engineering Journal, 1993.
- Audsley, N.C., "Optimal Priority Assignment and Feasibility of Static Priority Tasks with Arbitrary Start Times," Technical Report, University of York, 1991.
- Bini, E., Buttazzo, G.C. and Buttazzo, G.M., "Rate Monotonic Analysis: The Hyperbolic Bound," IEEE Transactions on Computers, 2003.
- Sha, L., Rajkumar, R. and Lehoczky, J.P., "Priority Inheritance Protocols: An Approach to Real-Time Synchronization," IEEE Transactions on Computers, 1990.
- Buttazzo, G.C., *Hard Real-Time Computing Systems: Predictable Scheduling Algorithms and Applications*, Springer (multiple editions).
- Davis, R.I. and Burns, A., "A Survey of Hard Real-Time Scheduling for Multiprocessor Systems," ACM Computing Surveys, 2011.

[Unverified] Bibliographic details are given from recall and were not re-checked against the sources. Confirm titles, years, and venues before citing, and verify any specific bound, protocol statement, or platform behavior against the cited text and the target RTOS documentation.

**Related Topics**

- Earliest Deadline First (EDF) and processor demand analysis
- Priority Inheritance and Priority Ceiling protocols (PCP, SRP)
- Aperiodic and sporadic servers (polling, deferrable, sporadic)
- Worst-Case Execution Time (WCET) analysis techniques
- Multicore scheduling: partitioned vs. global, and Dhall effect
- Mixed-criticality scheduling (Vestal model, AMC)
- Time-triggered and TSN scheduling for distributed CPS
- CAN bus response-time analysis
- Control-scheduling co-design and jitter margin analysis
- Real-time Linux (PREEMPT_RT) and RTOS priority configuration
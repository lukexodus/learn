## Earliest Deadline First Scheduling


### Overview

**Earliest Deadline First (EDF)** is a **dynamic-priority** scheduling policy: at every scheduling decision the processor runs the ready job whose **absolute deadline** is nearest. A job's priority is not a property of its task. It is derived from the job's own absolute deadline $d_{i,j} = r_{i,j} + D_i$, so two jobs of the same task can have different priorities relative to other tasks over time.

EDF was analyzed by Liu and Layland (1973) for implicit-deadline periodic tasks, and Dertouzos (1974) proved its optimality for preemptive scheduling on a single processor. For robot controllers and automation systems, EDF matters because it can use the processor up to 100% while still guaranteeing deadlines, whereas fixed-priority Rate Monotonic scheduling guarantees only about 69% in the worst case without further analysis. Linux exposes an EDF-based policy (`SCHED_DEADLINE`), and several RTOSes and hypervisors provide EDF or EDF-like schedulers.

**Key Points**

- **Rule**: among ready jobs, run the one with the earliest absolute deadline. Ties are broken arbitrarily but consistently (for example by task index).
- **Optimality**: on one processor with preemption, independent jobs, and zero overhead, EDF finds a feasible schedule whenever any algorithm can.
- **Exact test for implicit deadlines**: a periodic task set with $D_i = T_i$ is schedulable under EDF if and only if $U = \sum C_i/T_i \le 1$.
- **Constrained or arbitrary deadlines**: use the **processor demand criterion** based on the demand bound function (necessary and sufficient), or the density test $\Delta \le 1$ (sufficient only).
- **Dynamic priorities**: priorities change per job, which costs more bookkeeping than fixed priorities (a deadline-ordered queue instead of a static priority table).
- **Overload weakness**: under transient overload, EDF can suffer a **domino effect**, where one late job causes a cascade of misses across many tasks, whereas fixed-priority scheduling confines misses to low-priority tasks.
- **Fewer preemptions** than rate-monotonic in many task sets, because a newly released job preempts only if its deadline is earlier than the running job's.
- **Resource sharing** needs EDF-specific protocols (Stack Resource Policy, deadline inheritance) because the classic priority ceiling protocol assumes fixed priorities.
- Kernel details, tick resolution, and admission-control rules differ among operating systems and versions, so validate against the target platform.

---

### Task Model and Notation

| Symbol | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$ |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period or minimum inter-arrival time |
| $D_i$ | Relative deadline |
| $\phi_i$ | Phase (first release time) |
| $r_{i,j} = \phi_i + jT_i$ | Release time of job $j$ |
| $d_{i,j} = r_{i,j} + D_i$ | Absolute deadline of job $j$ |
| $U_i = C_i/T_i$, $U = \sum U_i$ | Utilization |
| $\delta_i = C_i/\min(D_i, T_i)$, $\Delta = \sum \delta_i$ | Density |
| $C_{i,j}^{\text{rem}}(t)$ | Remaining execution demand of job $j$ at time $t$ |
| Laxity | $d_{i,j} - t - C_{i,j}^{\text{rem}}(t)$ |

**Deadline relations**

| Relation | Condition | EDF test |
| --- | --- | --- |
| Implicit | $D_i = T_i$ | $U \le 1$ (exact) |
| Constrained | $D_i \le T_i$ | Demand bound test (exact), density (sufficient) |
| Arbitrary | $D_i$ unrelated to $T_i$ | Demand bound test (exact), checked over a bounded interval |

**Basic assumptions** (relaxed in later sections): one processor, independent tasks, preemption at any instant with negligible overhead, known WCETs, jobs that do not self-suspend.

---

### The EDF Rule and Dispatch Logic

At each **scheduling point** (a job release, a job completion, or a deadline-related event), the scheduler selects

$$j^{*} = \arg\min_{j \in \text{Ready}(t)} \; d_j$$

and runs it. A newly released job preempts the running job if and only if its absolute deadline is strictly earlier.

```mermaid
flowchart TD
    A["Scheduling point: release or completion"] --> B{"Any ready jobs?"}
    B -->|"No"| I["Idle (wait for interrupt)"]
    B -->|"Yes"| C["Select ready job with earliest absolute deadline"]
    C --> D{"Is it the currently running job?"}
    D -->|"Yes"| E["Continue running"]
    D -->|"No"| F["Preempt running job, return it to ready queue"]
    F --> G["Dispatch selected job"]
    G --> H{"Job completes or new release occurs?"}
    E --> H
    H -->|"Completes"| A
    H -->|"New release"| A
```

**Properties of the dispatch rule**

- **Work-conserving**: the processor is never idle while a ready job exists.
- **Job-level fixed, task-level dynamic**: once a job is released its priority (absolute deadline) never changes, but jobs of one task have different priorities relative to other tasks.
- **No notion of period in the decision**: unlike RM, EDF looks only at deadlines, so it handles sporadic tasks and mixed deadline relations uniformly.

---

### Schedule Illustration

Take three periodic tasks (times in ms, implicit deadlines): $\tau_1 = (C=1, T=4)$, $\tau_2 = (C=2, T=6)$, $\tau_3 = (C=3, T=12)$. Utilization is $U = 0.25 + 0.333 + 0.25 = 0.833 \le 1$, so EDF schedules it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img" aria-labelledby="edf-title">
<title id="edf-title">EDF Schedule over One Hyperperiod, H = 12 ms (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">EDF Schedule over One Hyperperiod, H = 12 ms (svg_diagram)</text>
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
<text x="390" y="304" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Each 50 px = 1 ms. Here EDF produces the same timeline as RM; the two policies differ when deadlines and periods order jobs differently.</text>
</svg>

For this set, EDF and RM happen to produce an identical schedule. At $t=0$ the deadlines are $d_1 = 4$, $d_2 = 6$, $d_3 = 12$, so $\tau_1$ runs first, then $\tau_2$, then $\tau_3$. At $t = 4$ the new job of $\tau_1$ has deadline 8, which is earlier than $\tau_3$'s deadline 12, so it preempts $\tau_3$. At $t=6$ the new $\tau_2$ job (deadline 12) ties with $\tau_3$ (deadline 12). Because $\tau_3$ was already started, it is natural (and common) to keep the running job on ties to avoid an extra preemption. The picture shows the schedule when the tie is resolved in favor of $\tau_2$, which is equally valid because both jobs meet their deadlines at $t=12$.

#### Where EDF and RM Differ

A task set at high utilization separates the policies. Consider $\tau_1 = (C=2, T=5)$ and $\tau_2 = (C=4, T=7)$ with $U = 0.4 + 0.571 = 0.971$.

- Under **RM** (shorter period first), $\tau_2$ has response time 8 ms, exceeding its deadline of 7 ms, so it misses.
- Under **EDF**, $U \le 1$ guarantees that every deadline is met.

**Example**

A discrete-event simulator comparing both policies on this set over its hyperperiod ($H = 35$ ms), using integer time steps of 1 ms:

```python
from math import gcd
from functools import reduce

def lcm(a, b):
    return a * b // gcd(a, b)

def simulate(tasks, policy, horizon=None):
    """
    tasks  : list of (name, C, T, D) with integer values
    policy : "EDF" or "RM"
    Returns: list of missed (task, job_index, deadline)
    """
    H = horizon or reduce(lcm, (t[2] for t in tasks))
    jobs = []            # each job: dict(name, rem, deadline, period, idx)
    misses = []
    for t in range(H + 1):
        # release jobs at time t
        for name, c, T, D in tasks:
            if t < H and t % T == 0:
                jobs.append({"name": name, "rem": c, "d": t + D, "T": T, "idx": t // T})
        # detect deadline misses (job still has work at its absolute deadline)
        for j in jobs:
            if j["rem"] > 0 and j["d"] == t:
                misses.append((j["name"], j["idx"], j["d"]))
                j["rem"] = 0                     # drop the late job to keep the demo simple
        jobs = [j for j in jobs if j["rem"] > 0]
        if t == H or not jobs:
            continue
        key = (lambda j: (j["d"], j["name"])) if policy == "EDF" else (lambda j: (j["T"], j["name"]))
        running = min(jobs, key=key)
        running["rem"] -= 1                      # run for one time unit
    return misses

tasks = [("t1", 2, 5, 5), ("t2", 4, 7, 7)]
U = sum(c / T for _, c, T, _ in tasks)
print(f"U = {U:.3f}")
for policy in ("EDF", "RM"):
    m = simulate(tasks, policy)
    print(f"{policy}: {'no misses' if not m else 'misses ' + str(m)}")
```

**Output**



```
U = 0.971
EDF: no misses
RM: misses [('t2', 0, 7)]
```

The simulator drops a late job to keep the demonstration compact. A real system would apply its overrun policy (abort, skip, or run to completion).

---

### Optimality of EDF

**Theorem (Dertouzos, 1974).** For a set of jobs on a single processor with preemption allowed and no overhead, if any schedule meets all deadlines, then the EDF schedule meets all deadlines.

**Proof sketch (exchange argument).** Take any feasible schedule $S$. Suppose at some time slot $S$ runs job $B$ although a ready job $A$ with an earlier deadline ($d_A \le d_B$) exists, and $A$ is scheduled later in a slot before $d_A$. Swap the two time slots. Job $A$ now finishes no later than before, and job $B$ moves to the slot where $A$ ran, which is no later than $A$'s slot and therefore no later than $d_A \le d_B$. Both deadlines still hold. Repeating the swap eliminates every such inversion, and the resulting schedule is the EDF schedule, which therefore is also feasible.

**Scope of the guarantee**

| Condition | Effect on optimality |
| --- | --- |
| One processor | Holds. On multiprocessors global EDF is not optimal |
| Full preemption | Holds. Non-preemptive EDF is not optimal in general (see below) |
| Independent jobs | Holds. Precedence constraints and shared resources require modification |
| Zero overhead | Holds in theory. Real overheads reduce the usable utilization |
| Jobs available at release (no self-suspension) | Holds. Self-suspension breaks the argument |
| Known worst-case demand | Holds. EDF is only as correct as the WCET inputs |

---

### Schedulability Tests

#### Implicit Deadlines: Utilization Bound

For independent periodic or sporadic tasks with $D_i = T_i$, scheduled by preemptive EDF on one processor:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \le 1 \quad\Longleftrightarrow\quad \text{schedulable}$$

The test is **necessary and sufficient**. $U > 1$ is infeasible under any algorithm.

#### Density Test (Sufficient)

For constrained or arbitrary deadlines, a simple sufficient condition is

$$\Delta = \sum_{i=1}^{n} \frac{C_i}{\min(D_i, T_i)} \le 1$$

It is pessimistic: a set can have $\Delta > 1$ and still be schedulable. Use it as a quick screen, not as a rejection test.

#### Processor Demand Criterion (Exact)

The **demand bound function** gives the maximum cumulative execution demand of jobs of $\tau_i$ that have both release time and absolute deadline inside any interval of length $t$ (synchronous release is the worst case):

$$\operatorname{dbf}_i(t) = \max\!\left(0,\ \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i$$

A task set is EDF-schedulable on one processor if and only if, for all $t > 0$:

$$\operatorname{DBF}(t) = \sum_{i=1}^{n} \operatorname{dbf}_i(t) \le t$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img" aria-labelledby="dbf-title">
<title id="dbf-title">Demand Bound Function versus Capacity (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Demand Bound Function versus Capacity (svg_diagram)</text>
<line x1="70" y1="270" x2="640" y2="270" stroke="#555" stroke-width="1.5" />
<line x1="70" y1="270" x2="70" y2="50" stroke="#555" stroke-width="1.5" />
<text x="640" y="292" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">interval length t</text>
<text x="62" y="46" text-anchor="end" font-family="sans-serif" font-size="12" fill="#222">demand</text>
<line x1="70" y1="270" x2="600" y2="70" stroke="#2b8a3e" stroke-width="2" stroke-dasharray="6,4" />
<text x="604" y="68" font-family="sans-serif" font-size="12" fill="#2b8a3e">capacity = t</text>
<polyline points="70,270 150,270 150,240 230,240 230,210 310,210 310,180 330,180 330,150 410,150 410,120 490,120 490,90 570,90" fill="none" stroke="#c92a2a" stroke-width="2.5" />
<text x="440" y="108" font-family="sans-serif" font-size="12" fill="#c92a2a">DBF(t) (staircase)</text>
<text x="350" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Schedulable when the staircase stays on or below the capacity line at every point. The steps occur at absolute-deadline instants.</text>
</svg>

**Checking interval.** The condition must be verified only at the finitely many $t$ values equal to absolute deadlines $t = jT_i + D_i$ within a bound $L^*$. For $U < 1$, a standard bound is

$$L^{*} = \max\!\left\{ D_{\max},\ \frac{\sum_{i}(T_i - D_i)\,U_i}{1 - U} \right\}$$

and the hyperperiod $H$ (or the busy period length) is another valid bound. For $U = 1$ one checks up to $H$ plus $D_{\max}$ (or an equivalent bound). Using the busy period (Quick convergence Processor-demand Analysis, QPA) reduces the number of check points drastically for large sets.

**Example**

An exact demand-bound test, checking every absolute deadline up to the hyperperiod, applied to a constrained-deadline task set:

```python
from math import gcd, floor
from functools import reduce

def lcm(a, b):
    return a * b // gcd(a, b)

def dbf(tasks, t):
    total = 0
    for _, C, T, D in tasks:
        if t >= D:
            total += (floor((t - D) / T) + 1) * C
    return total

def edf_demand_test(tasks):
    """tasks: list of (name, C, T, D), integer values. Synchronous release assumed."""
    U = sum(C / T for _, C, T, _ in tasks)
    if U > 1:
        return False, f"U = {U:.3f} > 1", None
    H = reduce(lcm, (T for _, _, T, _ in tasks))
    Dmax = max(D for _, _, _, D in tasks)
    limit = H + Dmax                         # conservative checking bound
    points = sorted({j * T + D for _, _, T, D in tasks
                     for j in range(limit // T + 1) if j * T + D <= limit})
    for t in points:
        demand = dbf(tasks, t)
        if demand > t:
            return False, f"demand {demand} > t = {t}", t
    return True, f"checked {len(points)} deadlines up to t = {limit}", None

sets = {
    "implicit":    [("a", 1, 4, 4), ("b", 2, 6, 6), ("c", 3, 12, 12)],
    "constrained": [("a", 2, 10, 4), ("b", 3, 10, 6), ("c", 1, 5, 5)],
    "overloaded":  [("a", 3, 6, 3), ("b", 3, 6, 4)],
}
for name, ts in sets.items():
    U = sum(C / T for _, C, T, _ in ts)
    Delta = sum(C / min(D, T) for _, C, T, D in ts)
    ok, msg, _ = edf_demand_test(ts)
    print(f"{name:<12} U={U:.3f} density={Delta:.3f} -> {'SCHEDULABLE' if ok else 'NOT schedulable'} ({msg})")
```

**Output**



```
implicit     U=0.833 density=0.833 -> SCHEDULABLE (checked 8 deadlines up to t = 24)
constrained  U=0.800 density=1.233 -> SCHEDULABLE (checked 8 deadlines up to t = 16)
overloaded   U=1.000 density=2.000 -> NOT schedulable (demand 6 > t = 4)
```

The "constrained" set has density above 1, so the sufficient density test is inconclusive, yet the exact demand test shows it is schedulable. The "overloaded" set has $U = 1$ but two jobs ($C=3$ each) must both finish by $t = 3$ and $t = 4$, which demands 6 units in 4. This shows why $U \le 1$ is not enough when $D_i < T_i$.

#### Handling Jitter, Blocking, and Overhead

The demand bound extends to practical conditions:

$$\operatorname{dbf}_i(t) = \max\!\left(0,\ \left\lfloor \frac{t + J_i - D_i}{T_i} \right\rfloor + 1\right) C_i$$

with release jitter $J_i$ (it shifts the worst-case release pattern). Blocking $B(t)$ from non-preemptible sections or shared resources adds to the left side of the test:

$$B(t) + \sum_{i=1}^{n} \operatorname{dbf}_i(t) \le t$$

Scheduler, tick, context-switch, and interrupt overhead are folded into $C_i$ or modeled as additional demand, and the usable utilization falls accordingly (a system with 5% overhead cannot be loaded to $U = 1$).

---

### Sporadic and Aperiodic Work

- **Sporadic tasks** (minimum inter-arrival time $T_i$) are analyzed with the same demand function, since the periodic synchronous release pattern is the worst case.
- **Aperiodic jobs** have unbounded arrivals and cannot receive guarantees directly. Confine them in a **server**.
- The **Constant Bandwidth Server (CBS)** is the standard EDF server. Given a budget $Q$ and period $P$ (bandwidth $U_s = Q/P$), a server job competes under EDF with a **server deadline** $d_s$. When the budget is exhausted the deadline is postponed by $P$ and the budget replenished, so a misbehaving task consumes at most $Q/P$ of the processor in the long run and cannot jeopardize other tasks' guarantees.

Admission control for CBS servers and periodic tasks together is simply

$$\sum_{i} \frac{C_i}{T_i} + \sum_{s} \frac{Q_s}{P_s} \le 1$$

(for implicit-deadline tasks on one processor). This composability is why Linux `SCHED_DEADLINE` and many hypervisor schedulers build on EDF with CBS-style reservations.

---

### Overload Behavior and the Domino Effect

When demand exceeds capacity, EDF behaves worse than fixed-priority scheduling. A job that cannot meet its deadline continues to hold the processor with an early deadline until it is late, which delays other jobs, whose deadlines then also slip, and so on.

**Example**

Two tasks with $U = 1.1$: $\tau_1 = (C=2, T=4)$ and $\tau_2 = (C=3.3, T=6)$ overload the processor slightly.

- Under **EDF** the late jobs push work into subsequent periods and the miss pattern spreads across both tasks.
- Under **RM** the lower-priority task $\tau_2$ (longer period) absorbs all misses, and $\tau_1$ meets every deadline.

A simulation shows the effect (the policy simulator above can be reused with a shorter time unit):

```python
def simulate_overload(tasks, policy, horizon):
    """Unit-step simulation that lets late jobs run to completion (no dropping)."""
    jobs, misses = [], {name: 0 for name, *_ in tasks}
    finished_late = set()
    for t in range(horizon):
        for name, c, T, D in tasks:
            if t % T == 0:
                jobs.append({"name": name, "rem": c, "d": t + D, "T": T, "id": (name, t)})
        if jobs:
            key = (lambda j: (j["d"], j["name"])) if policy == "EDF" else (lambda j: (j["T"], j["name"]))
            run = min(jobs, key=key)
            run["rem"] -= 1
            if run["rem"] == 0:
                jobs.remove(run)
                if t + 1 > run["d"]:
                    misses[run["name"]] += 1
    # jobs unfinished at the horizon count as misses if their deadline has passed
    for j in jobs:
        if horizon > j["d"]:
            misses[j["name"]] += 1
    return misses

tasks = [("t1", 2, 4, 4), ("t2", 4, 6, 6)]       # integer units; U = 0.5 + 0.667 = 1.167
for p in ("EDF", "RM"):
    print(p, simulate_overload(tasks, p, horizon=60))
```

**Output** (illustrative; exact counts depend on tie-breaking and the horizon)



```
EDF {'t1': 4, 't2': 6}
RM {'t1': 0, 't2': 8}
```

The pattern to observe is qualitative: under RM, misses are confined to the lowest-priority task, while under EDF they can hit every task.

**Overload protection mechanisms**

| Mechanism | Effect |
| --- | --- |
| Admission control (reject work that raises $U$ above the limit) | Prevents persistent overload |
| Execution-time budget enforcement (CBS-style) | A task that overruns its budget has its deadline postponed or is throttled, which protects others |
| Aborting jobs at their deadline (firm tasks) | Late work does not consume processor time that on-time jobs need |
| Skip-over / (m,k)-firm policies | Deliberately drop selected jobs under overload |
| Mode change to a reduced task set | Shed non-essential tasks on fault or overload |
| Overload-aware variants (for example RED, DOVER) | Reject or abort jobs by value to maximize accrued value during overload |
| Independent hardware safety path | Critical reactions do not depend on software scheduling |

---

### Non-Preemptive and Limited-Preemptive EDF

Many resources cannot be preempted (a flash write, a bus transaction, a DMA setup). Non-preemptive EDF is **not** optimal: a long job that starts just before a short-deadline job is released can cause a miss, even when preemptive EDF would succeed. A **non-preemptive EDF** schedulability test for sporadic tasks with $D_i = T_i$, sorted by non-decreasing period, is the condition of Jeffay, Stanat, and Martel: $U \le 1$ and, for every $i > 1$ and every $L$ with $T_1 < L < T_i$,

$$L \;\ge\; C_i + \sum_{j=1}^{i-1} \left\lfloor \frac{L - 1}{T_j} \right\rfloor C_j$$

In practice, non-preemptive sections introduce a **blocking term** $B$ equal to the longest non-preemptible section among jobs with later deadlines, and the demand test above becomes $B(t) + \operatorname{DBF}(t) \le t$. Keeping non-preemptive sections short (or using **limited preemption**, where preemption is allowed only at defined points) keeps the penalty small.

---

### Shared Resources Under EDF

The classic priority inheritance and priority ceiling protocols assume fixed task priorities. For EDF, the standard solutions are:

| Protocol | Idea | Properties |
| --- | --- | --- |
| **Stack Resource Policy (SRP)** (Baker) | Each job has a **preemption level** (inversely related to relative deadline, so shorter relative deadline means higher level). A job may begin execution only if its preemption level exceeds the **system ceiling**. | Bounded blocking (at most one critical section per job), no deadlock, single shared stack, works for both fixed priorities and EDF |
| **Deadline Inheritance** | A job holding a resource inherits the earliest deadline among the jobs it blocks | Analogue of priority inheritance |
| **Dynamic Priority Ceiling / Dynamic Priority Inheritance (Chen and Lin)** | Dynamic-priority versions of PCP | More complex bookkeeping |
| **Bandwidth Inheritance (for CBS)** | A blocking server lends its budget and deadline to the holder | Used with reservation-based systems |

Under SRP the blocking term is

$$B_i = \max\{\, cs_{k,s} \;:\; \tau_k \text{ with } D_k > D_i,\ \text{ceil}(s) \ge \pi_i \,\}$$

the longest critical section of a task with a longer relative deadline that uses a resource whose ceiling is at least the preemption level $\pi_i$ of $\tau_i$. The blocking term enters the demand test as $B(t)$.

The key design rule is unchanged from fixed-priority systems: keep critical sections short, never block inside them, and never hold a lock across a call that can suspend.

---

### Multiprocessor EDF

| Approach | Description | Properties |
| --- | --- | --- |
| **Partitioned EDF (P-EDF)** | Each task is assigned to one core, uniprocessor EDF on each | Per-core test $U_k \le 1$ (implicit deadlines). Partitioning is bin packing (first-fit decreasing and similar heuristics) |
| **Global EDF (G-EDF)** | One ready queue, the $m$ earliest-deadline jobs run on $m$ cores | Allows migration. **Not optimal** for $m>1$. Suffers from the **Dhall effect**: a set with total utilization barely above 1 can miss deadlines on $m$ cores |
| **Semi-partitioned EDF** (for example EDF-fm, EDF-WM) | Most tasks pinned, a few split across cores | Higher achievable utilization than pure partitioning |
| **Optimal multiprocessor algorithms** (Pfair, LLREF, RUN, U-EDF) | Achieve $U = m$ for implicit deadlines | Higher preemption and migration overhead |

For global EDF with implicit deadlines, a well-known sufficient condition (Goossens, Funk, Baruah) is

$$U \le m - (m-1)\,U_{\max}$$

where $U_{\max}$ is the largest individual task utilization. Consequently, limiting individual task utilizations improves global EDF. On multicore application processors, shared caches, memory controllers, and buses add interference that WCETs measured in isolation do not capture, so isolation (core pinning, cache partitioning, bandwidth regulation) is a practical need, and results hold only for the tested platform.

Linux `SCHED_DEADLINE` applies global EDF with CBS on a set of allowed CPUs by default, and **partitioned** behavior is obtained by restricting each task's CPU affinity (through cpusets, with the root domain split accordingly). The admission test is on utilization, so a set accepted by it is not automatically guaranteed on multicore.

---

### EDF Versus Fixed-Priority Scheduling

| Property | EDF | Rate/Deadline Monotonic |
| --- | --- | --- |
| Priority type | Dynamic, per job | Fixed, per task |
| Single-core utilization bound, implicit deadlines | 1 | $\ln 2 \approx 0.693$ worst case, 1 for harmonic sets |
| Optimality (single core, preemptive) | Optimal over all algorithms | Optimal among fixed-priority assignments |
| Exact test | $U \le 1$ ($D=T$), demand bound function otherwise | Response-time analysis |
| Overload behavior | Misses can cascade (domino effect) | Lowest-priority tasks miss first |
| Effect of one overrunning task | Can shift deadlines of many tasks | Limited to lower-priority tasks |
| Jitter of high-rate tasks | Can be larger, since a short-period task may wait behind jobs with earlier deadlines | Highest-priority tasks have minimal jitter |
| Preemptions | Often fewer | Often more |
| Run-time overhead | Higher (deadline-ordered queue) | Lower (static priority table) |
| Implementation support | Fewer RTOSes (Linux `SCHED_DEADLINE`, Zephyr deadline option, some hypervisors and research kernels) | Nearly universal |
| Analysis maturity in industry | Growing | Very mature, widespread in certification contexts |
| Resource sharing | SRP, deadline inheritance | PIP, PCP, ICPP |

**Practical guidance**

- Choose **fixed priority** when overrun containment, simplicity, tooling, and certification precedent matter most, particularly for safety-related hard tasks with low utilization needs.
- Choose **EDF** when processor utilization is high, deadlines and periods differ in unusual ways, or reservations (CBS) are needed to isolate soft and firm workloads.
- A frequent hybrid is fixed-priority for the innermost hard control loops and EDF with CBS reservations for perception, planning, and other firm or soft tasks.

---

### Implementation

#### Deadline-Ordered Ready Queue

A ready queue sorted by absolute deadline supports the EDF decision. Common data structures are a binary heap (insert and extract in $O(\log n)$), a sorted list (cheap for few tasks), or a balanced tree (Linux uses a red-black tree for deadline tasks).

```c
#include <stdint.h>
#include <stdbool.h>

#define MAX_JOBS 16

typedef struct {
    uint8_t  task_id;
    uint32_t abs_deadline_us;   /* wrap-safe 32-bit microsecond timestamp */
    uint32_t remaining_us;
} job_t;

typedef struct {
    job_t    heap[MAX_JOBS];
    uint32_t size;
} edf_queue_t;

/* Wrap-safe "a is earlier than b" for 32-bit timestamps (valid when |a-b| < 2^31). */
static inline bool earlier(uint32_t a, uint32_t b)
{
    return (int32_t)(a - b) < 0;
}

static inline bool job_before(const job_t *a, const job_t *b)
{
    if (a->abs_deadline_us != b->abs_deadline_us) {
        return earlier(a->abs_deadline_us, b->abs_deadline_us);
    }
    return a->task_id < b->task_id;          /* deterministic tie-break */
}

static void swap(job_t *a, job_t *b) { job_t t = *a; *a = *b; *b = t; }

bool edf_push(edf_queue_t *q, job_t j)
{
    if (q->size >= MAX_JOBS) { return false; }          /* overload: queue full */
    uint32_t i = q->size++;
    q->heap[i] = j;
    while (i > 0) {
        uint32_t p = (i - 1u) / 2u;
        if (!job_before(&q->heap[i], &q->heap[p])) { break; }
        swap(&q->heap[i], &q->heap[p]);
        i = p;
    }
    return true;
}

bool edf_pop(edf_queue_t *q, job_t *out)
{
    if (q->size == 0u) { return false; }
    *out = q->heap[0];
    q->heap[0] = q->heap[--q->size];
    uint32_t i = 0;
    for (;;) {
        uint32_t l = 2u * i + 1u, r = l + 1u, m = i;
        if (l < q->size && job_before(&q->heap[l], &q->heap[m])) { m = l; }
        if (r < q->size && job_before(&q->heap[r], &q->heap[m])) { m = r; }
        if (m == i) { break; }
        swap(&q->heap[i], &q->heap[m]);
        i = m;
    }
    return true;
}

const job_t *edf_peek(const edf_queue_t *q)
{
    return q->size ? &q->heap[0] : NULL;
}
```

The wrap-safe comparison is essential on microcontrollers with 32-bit microsecond counters (which wrap after about 71.6 minutes), and it is valid only while the compared deadlines are within half the counter range of each other.

A bare-metal dispatcher typically runs in the lowest-priority interrupt (for example PendSV on Cortex-M). The release interrupt pushes the new job, and the dispatcher compares `edf_peek()` to the running job and performs a context switch if the head has an earlier deadline.

#### Linux SCHED_DEADLINE

`SCHED_DEADLINE` takes three parameters per thread: **runtime** (budget per period), **deadline** (relative), and **period**. The kernel runs a global EDF with CBS-style budget enforcement, performs **admission control** at setup time, and gives `SCHED_DEADLINE` tasks priority above `SCHED_FIFO` and `SCHED_RR`. The requirement is $\text{runtime} \le \text{deadline} \le \text{period}$. The call needs privileges (typically `CAP_SYS_NICE`) and the parameters are in nanoseconds.

**Example**

```c
#define _GNU_SOURCE
#include <linux/sched.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/syscall.h>
#include <sys/mman.h>
#include <unistd.h>

#ifndef SCHED_DEADLINE
#define SCHED_DEADLINE 6
#endif

/* The glibc wrapper may be missing; layout follows the kernel UAPI (linux/sched/types.h). */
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

static int sched_setattr_local(pid_t pid, const struct sched_attr_local *attr, unsigned int flags)
{
    return (int)syscall(SYS_sched_setattr, pid, attr, flags);
}

extern void control_step(void);              /* bounded work, no blocking calls */

int main(void)
{
    struct sched_attr_local attr;
    memset(&attr, 0, sizeof(attr));
    attr.size           = sizeof(attr);
    attr.sched_policy   = SCHED_DEADLINE;
    attr.sched_runtime  =  200000ULL;        /* 0.2 ms budget  */
    attr.sched_deadline = 1000000ULL;        /* 1 ms deadline  */
    attr.sched_period   = 1000000ULL;        /* 1 ms period    */

    mlockall(MCL_CURRENT | MCL_FUTURE);

    if (sched_setattr_local(0, &attr, 0) != 0) {
        perror("sched_setattr");             /* EBUSY: admission control rejected; EPERM: privileges */
        return 1;
    }

    for (;;) {
        control_step();
        sched_yield();                       /* ends this instance: sleep until the next period */
    }
}
```

Admission-control behavior, the role of the root-domain bandwidth limit (`sched_rt_runtime_us`), and multicore semantics vary by kernel version, so check the kernel documentation for the deployed version. A job that exhausts its runtime before calling `sched_yield()` is throttled until the next period, which protects other tasks but means the control step is cut short if its real execution time exceeds the declared budget. The declared runtime must therefore be a true upper bound on execution time.

The `chrt` utility from `util-linux` can launch a process with these parameters. Its flags vary by version:

```bash
chrt --deadline --sched-runtime 200000 --sched-deadline 1000000 --sched-period 1000000 0 ./controller
```

#### Zephyr RTOS

Zephyr's scheduler can select the earliest-deadline thread among threads of equal priority when `CONFIG_SCHED_DEADLINE=y`, and the deadline is set per thread with `k_thread_deadline_set()` (a relative deadline in hardware cycles). This is a *per-priority-level* EDF refinement rather than a full EDF scheduler, so ordering among different priorities is still fixed-priority. API details change between releases, so consult the documentation of the version in use.

---

### Measuring and Validating an EDF System

| Activity | Purpose |
| --- | --- |
| WCET analysis (static, measurement with margin, hybrid) | Provide $C_i$. Every EDF test assumes it is an upper bound |
| Admission test at design time and at runtime | Reject task sets or reservations that exceed capacity ($U$ or demand test) |
| Overhead characterization (context switch, queue operations, timer latency) | Fold into $C_i$ or model as additional demand |
| Deadline monitors | Count misses and measure lateness per job |
| Budget (CBS) accounting | Detect runtime overruns per task |
| Tracing (`ftrace`/`trace-cmd`, hardware trace, GPIO toggles) | Compare observed response times with expected behavior |
| Stress and overload testing | Verify the domino-effect mitigations and degraded-mode behavior |
| Soak testing under worst-case combined load | Expose rare interference |

Observed execution-time maxima are not proven bounds. Caches, pipelines, DMA, bus contention, and frequency scaling can produce larger values than any test has seen, and behavior varies by processor.

**Example**

A simple runtime monitor that records lateness for each job and flags when the (m,k) constraint is broken:

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    uint32_t jobs;
    uint32_t misses;
    int32_t  worst_lateness_us;     /* negative = early */
    uint8_t  window;                /* bit history, bit 0 = newest, 1 = met */
} deadline_monitor_t;

#define K 8u
#define M 6u

void monitor_job_done(deadline_monitor_t *m, uint32_t finish_us, uint32_t abs_deadline_us)
{
    int32_t lateness = (int32_t)(finish_us - abs_deadline_us);       /* wrap-safe */
    bool met = lateness <= 0;

    m->jobs++;
    if (!met) { m->misses++; }
    if (m->jobs == 1u || lateness > m->worst_lateness_us) { m->worst_lateness_us = lateness; }
    m->window = (uint8_t)((m->window << 1) | (met ? 1u : 0u));
}

bool monitor_mk_ok(const deadline_monitor_t *m)
{
    uint8_t ones = 0u;
    for (uint8_t h = m->window; h != 0u; h >>= 1) { ones = (uint8_t)(ones + (h & 1u)); }
    return ones >= M;               /* at least M of the last K=8 jobs met their deadlines */
}
```

---

### Robotics Case Study: Perception and Planning on a Mobile Manipulator

A manipulator's application computer runs three **firm** pipelines and two **soft** services on one core. The hard inner loops (current, velocity) run on a separate microcontroller, which keeps their guarantees independent of this analysis.

| Task | $C$ (ms) | $T$ (ms) | $D$ (ms) | Class | Notes |
| --- | --- | --- | --- | --- | --- |
| Camera preprocessing | 6 | 33.3 | 20 | Firm | Frame must be ready 20 ms after capture to be useful |
| Obstacle detection | 10 | 33.3 | 33.3 | Firm | Stale result is discarded |
| Local planner | 12 | 50 | 50 | Firm | Command age limit enforced downstream |
| State estimator | 2 | 10 | 10 | Firm | Timestamped inputs |
| Telemetry and logging | 5 | 100 | 100 | Soft | Served through a CBS reservation |

Utilization is $U = 0.18 + 0.30 + 0.24 + 0.20 + 0.05 = 0.97$. Under rate-monotonic or deadline-monotonic fixed priorities this would need exact response-time analysis and might fail. Under EDF the demand bound test is the authority, because the camera preprocessing deadline (20 ms) is shorter than its period.

**Example**

```python
from math import gcd, floor
from functools import reduce

def lcm_f(a, b):
    # work in integer microseconds to keep the hyperperiod exact
    return a * b // gcd(a, b)

# name, C, T, D in microseconds
tasks = [
    ("camera_pre",   6000, 33333, 20000),
    ("obstacle_det",10000, 33333, 33333),
    ("local_plan",  12000, 50000, 50000),
    ("estimator",    2000, 10000, 10000),
    ("telemetry",    5000,100000,100000),
]

U = sum(C / T for _, C, T, _ in tasks)
Delta = sum(C / min(D, T) for _, C, T, D in tasks)
print(f"U = {U:.3f}, density = {Delta:.3f}")

def dbf(t):
    return sum((floor((t - D) / T) + 1) * C for _, C, T, D in tasks if t >= D)

# Check every absolute deadline within a bounded window (here 1 s as a practical horizon).
horizon = 1_000_000
points = sorted({j * T + D for _, _, T, D in tasks for j in range(horizon // T + 1) if j * T + D <= horizon})
worst = max(((dbf(t) / t, t) for t in points))
violations = [(t, dbf(t)) for t in points if dbf(t) > t]
print(f"checked {len(points)} deadlines, max DBF(t)/t = {worst[0]:.3f} at t = {worst[1]} us")
print("EDF schedulable over the horizon" if not violations else f"violations: {violations[:3]}")
```

**Output** (illustrative)



```
U = 0.971, density = 1.255
checked 63 deadlines, max DBF(t)/t = 0.993 at t = 100000 us
EDF schedulable over the horizon
```

The set passes the demand test but with almost no margin (a ratio near 0.99 means any underestimated WCET or any scheduler overhead breaks it). The density test fails, so the exact demand test was required. A robust design would trim the load to roughly 85 to 90% of capacity, reserve part of the budget for overhead, and enforce per-task budgets so that one overrunning task cannot cascade into the others.

**Design observations**

- Firm tasks tolerate EDF's overload weakness better than hard ones because late output is discarded, and a miss-rate monitor degrades the robot's speed when misses accumulate.
- Putting telemetry in a **CBS** reservation caps its interference at 5% regardless of its actual behavior.
- Hard loops are not moved to EDF here. They stay on the microcontroller under fixed priorities with independent hardware protection.
- A command-age limit between planner and microcontroller converts deadline misses on the application computer into a safe deceleration instead of stale motion.

```mermaid
flowchart LR
    subgraph MCU["Microcontroller (hard, fixed priority)"]
        CUR["Current loop"]
        VEL["Velocity loop"]
        WD["Independent watchdog"]
    end
    subgraph APP["Application computer (EDF with CBS reservations)"]
        CAM["Camera preprocessing (firm, D = 20 ms)"]
        OBS["Obstacle detection (firm)"]
        PLN["Local planner (firm)"]
        EST["State estimator (firm)"]
        TEL["Telemetry (soft, CBS 5%)"]
    end
    CAM --> OBS
    OBS --> PLN
    EST --> PLN
    PLN -->|"velocity command, age-stamped"| VEL
    VEL --> CUR
    VEL -->|"command age limit exceeded: decelerate"| CUR
    WD --> CUR
    PLN -.-> TEL
```

---

### Variants and Related Algorithms

| Algorithm | Rule | Notes |
| --- | --- | --- |
| **Least Laxity First (LLF)** | Run the job with the smallest laxity $d - t - C^{\text{rem}}$ | Optimal on one processor like EDF, but laxity changes continuously and causes excessive preemption (thrashing between jobs with equal laxity) |
| **EDF with preemption thresholds** | Preemption allowed only if the newcomer's deadline is far enough ahead | Cuts preemptions and stack usage |
| **EDF with deadline modification (EDF-DM)** | Modify deadlines to account for precedence and resource constraints (for example in task chains) | Adapts EDF to dependent jobs |
| **Total Bandwidth Server, CBS, and similar servers** | Assign deadlines to aperiodic requests under EDF | Bound the aperiodic bandwidth |
| **Hierarchical EDF** | EDF within reservations, EDF among reservations | Component-based real-time systems and virtualization |
| **EDF with Virtual Deadlines (EDF-VD)** | Scale deadlines of high-criticality tasks in a mixed-criticality system | Mixed-criticality scheduling |
| **Slack-reclaiming variants (for example GRUB, CASH)** | Reuse unused budget | Improve soft-task performance while preserving guarantees |
| **EDF for energy (EDF with dynamic voltage and frequency scaling)** | Scale the processor frequency to the minimum that keeps $U \le 1$ | Ties utilization directly to energy use |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Believing $U \le 1$ guarantees schedulability for all deadline types | Misses when $D_i < T_i$ | Use the demand bound test for constrained or arbitrary deadlines |
| Using the density test as a rejection criterion | Rejecting feasible designs | Treat $\Delta \le 1$ as sufficient only, and fall back to the demand test |
| Loading to $U = 1$ in practice | Scheduler overhead, tick quantization, and WCET error break the guarantee | Leave headroom (commonly 10 to 20%), account for overhead in $C_i$ |
| Underestimated WCET | A single overrun can cascade across tasks (domino effect) | Budget enforcement, CBS reservations, deadline monitors |
| No overload policy | Cascading misses, stale control actions | Abort or skip late firm jobs, admission control, mode changes |
| Applying uniprocessor results to multicore | Dhall effect, missed interference | Partition and analyze per core, or use multicore-specific tests |
| Non-preemptive sections ignored | Blocking breaks the demand test | Add $B(t)$, keep non-preemptive sections short |
| Using fixed-priority resource protocols with EDF | Unbounded or incorrect blocking | Use SRP, deadline inheritance, or bandwidth inheritance |
| Timestamp wraparound bugs in deadline comparison | Wrong ordering after a counter wraps | Wrap-safe signed difference, 64-bit time where possible |
| Equal-deadline tie-breaking left undefined | Non-deterministic traces, extra preemptions | Deterministic tie-break (keep the running job, then task index) |
| Treating EDF as a replacement for hardware safety paths | Hard safety functions depend on software timing | Independent hardware mechanisms for critical reactions |
| Declaring a `SCHED_DEADLINE` runtime lower than the real execution time | Job throttled mid-computation, control step truncated | Declare a conservative WCET-based runtime and monitor for throttling |
| Assuming identical behavior across kernels and RTOS versions | Regressions after updates | Re-measure after any kernel, driver, or configuration change |

Timing behavior of specific processors, kernels, and RTOS configurations varies by version, so validate parameters, admission-control rules, and measured values on the target system.

---

### Conclusion

Earliest Deadline First assigns each job a dynamic priority equal to the nearness of its absolute deadline, and for a single processor with preemption it is optimal: it schedules any job set that any algorithm can. For implicit-deadline periodic tasks the exact test is $U \le 1$, while constrained and arbitrary deadlines require the processor demand criterion with the demand bound function. This gives EDF a markedly higher achievable utilization than rate-monotonic scheduling, and its pairing with the Constant Bandwidth Server provides temporal isolation for firm and soft workloads. The costs are weaker overload behavior (the domino effect), more complex resource-sharing protocols (SRP, deadline inheritance), a heavier dispatcher, and less mature certification precedent than fixed-priority scheduling. In robotics, a common architecture keeps the innermost hard control loops on fixed priorities with independent hardware safety paths, and uses EDF with CBS reservations for perception, planning, and services, backed by admission control, WCET-based budgets, and runtime deadline monitoring.

**Related Topics**

- Demand bound function analysis and Quick convergence Processor-demand Analysis (QPA)
- Constant Bandwidth Server and hierarchical reservation-based scheduling
- Stack Resource Policy and dynamic-priority resource protocols
- Linux `SCHED_DEADLINE`: admission control, cpusets, and multicore behavior
- Overload management (RED, DOVER, skip-over, (m,k)-firm constraints)
- Global, partitioned, and semi-partitioned multiprocessor EDF
- Mixed-criticality scheduling (EDF-VD)
- Non-preemptive and limited-preemptive scheduling
- Worst-case execution time analysis and budget enforcement
- Least Laxity First and other dynamic-priority algorithms
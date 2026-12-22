## Resource Sharing Protocols


### Overview

Real-time tasks rarely run in isolation. A servo loop reads a process image that a fieldbus task writes. A safety monitor and a logger share a ring buffer. A vision task and a motion planner exchange a pose estimate. Whenever tasks access a **non-shareable resource** (a data structure, peripheral, bus, or memory region) under **mutual exclusion**, a lower-priority task can delay a higher-priority one. **Resource sharing protocols** bound this delay, prevent deadlock where possible, and make the delay computable, so it can be added to schedulability analysis as a **blocking term** $B_i$.

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, these protocols appear in RTOS mutex APIs, AUTOSAR/OSEK resource handling, POSIX real-time threads, Linux `PREEMT_RT`, and PLC runtimes. A badly chosen locking discipline can cause missed control deadlines even when CPU utilization is low.

**Key Points**

- Unprotected locking causes **unbounded priority inversion**: a medium-priority task can delay a high-priority task indefinitely.
- Protocols differ in what they guarantee: bounded blocking, blocking at most once, deadlock freedom, and compatibility with Earliest Deadline First (EDF).
- Non-Preemptive Critical Sections (NPCS), the Priority Inheritance Protocol (PIP), the Priority Ceiling Protocol (PCP), the Immediate Ceiling Priority Protocol (ICPP), and the Stack Resource Policy (SRP) are the standard uniprocessor options.
- Multiprocessor resource sharing adds remote blocking and spin-versus-suspend decisions. Dedicated protocols such as MPCP, DPCP, MSRP, and OMLP exist.
- Lock-free and wait-free designs avoid locking but require their own timing analysis (bounded retries, bounded buffering).

---

### Problem Statement

#### Terminology

| Term | Definition |
| --- | --- |
| **Critical section** | A code segment that accesses a shared resource under mutual exclusion |
| **Blocking** | A higher-priority job being unable to run because a lower-priority job holds a needed resource |
| **Priority inversion** | A higher-priority job waiting while a lower-priority job runs (some inversion is unavoidable with mutual exclusion) |
| **Bounded inversion** | The delay is limited by the length of critical sections |
| **Unbounded inversion** | The delay depends on unrelated tasks, so no useful bound exists |
| **Chained blocking** | A job blocked several times, once per resource or per lower-priority task |
| **Deadlock** | A cycle of tasks each waiting for a resource held by another |

#### Unbounded Priority Inversion

Consider tasks $H$ (high), $M$ (medium), and $L$ (low), with $H$ and $L$ sharing a mutex for resource $R$:

1. $L$ locks $R$ and enters its critical section.
2. $H$ becomes ready, preempts $L$, requests $R$, and blocks.
3. $M$ (which does not use $R$) becomes ready. It outranks $L$, so $L$ cannot run and cannot release $R$.
4. $M$ runs for as long as it wants. $H$ is effectively delayed by $M$, a task of lower priority than $H$.

The delay of $H$ is no longer bounded by $L$'s critical-section length. It depends on $M$'s execution and on any other medium-priority tasks.

**Real-world reference.** The 1997 Mars Pathfinder mission experienced repeated system resets that public post-mortem accounts attribute to this pattern: a low-priority meteorological task held a mutex used by a high-priority bus-management task, a medium-priority communications task preempted the holder, and a watchdog reset the system. The fix reported publicly was enabling priority inheritance on the affected VxWorks semaphore. Details are drawn from public accounts and may differ from internal records.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 290" width="600" height="290" font-family="sans-serif" font-size="12">
<rect x="0" y="0" width="600" height="290" fill="#ffffff" />
<text x="300" y="16" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Priority Inversion Timeline (svg_diagram)</text>
<text x="10" y="36" font-weight="bold" fill="#222222">Without protocol: unbounded inversion</text>
<text x="14" y="59" fill="#222222">H</text>
<text x="14" y="85" fill="#222222">M</text>
<text x="14" y="111" fill="#222222">L</text>
<rect x="126" y="44" width="168" height="20" fill="none" stroke="#d9534f" stroke-dasharray="4" />
<rect x="294" y="44" width="56" height="20" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="154" y="70" width="112" height="20" fill="#f5a142" stroke="#a8631d" />
<rect x="70" y="96" width="28" height="20" fill="#9bd39b" stroke="#2e7d32" />
<rect x="98" y="96" width="56" height="20" fill="#2e7d32" stroke="#1b5e20" />
<rect x="266" y="96" width="28" height="20" fill="#2e7d32" stroke="#1b5e20" />
<rect x="350" y="96" width="28" height="20" fill="#9bd39b" stroke="#2e7d32" />
<line x1="70" y1="124" x2="400" y2="124" stroke="#222222" />
<text x="70" y="140" text-anchor="middle" fill="#222222">0</text>
<text x="126" y="140" text-anchor="middle" fill="#222222">2</text>
<text x="182" y="140" text-anchor="middle" fill="#222222">4</text>
<text x="238" y="140" text-anchor="middle" fill="#222222">6</text>
<text x="294" y="140" text-anchor="middle" fill="#222222">8</text>
<text x="350" y="140" text-anchor="middle" fill="#222222">10</text>
<text x="410" y="58" fill="#d9534f">H blocked for 6 units</text>
<text x="410" y="74" fill="#222222">(4 of them caused by M)</text>
<text x="10" y="168" font-weight="bold" fill="#222222">With priority inheritance: bounded inversion</text>
<text x="14" y="191" fill="#222222">H</text>
<text x="14" y="217" fill="#222222">M</text>
<text x="14" y="243" fill="#222222">L</text>
<rect x="126" y="176" width="56" height="20" fill="none" stroke="#d9534f" stroke-dasharray="4" />
<rect x="182" y="176" width="56" height="20" fill="#4c8bf5" stroke="#1d4ea8" />
<rect x="238" y="202" width="112" height="20" fill="#f5a142" stroke="#a8631d" />
<rect x="70" y="228" width="28" height="20" fill="#9bd39b" stroke="#2e7d32" />
<rect x="98" y="228" width="84" height="20" fill="#2e7d32" stroke="#1b5e20" />
<rect x="350" y="228" width="28" height="20" fill="#9bd39b" stroke="#2e7d32" />
<line x1="70" y1="256" x2="400" y2="256" stroke="#222222" />
<text x="70" y="272" text-anchor="middle" fill="#222222">0</text>
<text x="126" y="272" text-anchor="middle" fill="#222222">2</text>
<text x="182" y="272" text-anchor="middle" fill="#222222">4</text>
<text x="238" y="272" text-anchor="middle" fill="#222222">6</text>
<text x="294" y="272" text-anchor="middle" fill="#222222">8</text>
<text x="350" y="272" text-anchor="middle" fill="#222222">10</text>
<text x="410" y="190" fill="#d9534f">H blocked for 2 units</text>
<text x="410" y="206" fill="#222222">(only L's remaining critical section)</text>
<text x="410" y="262" fill="#222222">dark green = critical section on R</text>
</svg>

Scenario: $L$ starts at $t=0$ and locks $R$ at $t=1$ (critical section length 3, total execution 5). $H$ arrives at $t=2$ and requests $R$ immediately (execution after lock: 2 units). $M$ arrives at $t=3$ with 4 units of work. The scale is 28 px per time unit.

```mermaid
sequenceDiagram
    participant L as Low (holder)
    participant M as Medium
    participant H as High
    L->>L: lock(R)
    H->>H: release, preempts L
    H->>L: lock(R) fails, H blocks
    Note over L: PIP: L inherits priority of H
    M->>M: release, cannot preempt L
    L->>L: finish critical section
    L->>H: unlock(R), L priority restored
    H->>H: lock(R), run
    M->>M: runs after H completes
```

---

### Notation

| Symbol | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$ with priority $P_i$ (larger value = higher priority in this text) |
| $C_i, T_i, D_i$ | WCET (including the task's own critical sections), period or minimum inter-arrival time, relative deadline |
| $R_z$ | Shared resource (semaphore or mutex) $z$ |
| $c_{k,z}$ | Length of the longest (outermost) critical section of task $\tau_k$ on resource $z$ |
| $\text{ceil}(z)$ | Priority ceiling of $z$: the highest priority of any task that may lock $z$ |
| $B_i$ | Worst-case blocking time of $\tau_i$ caused by lower-priority tasks |
| $lp(i),\ hp(i)$ | Sets of lower- and higher-priority tasks than $\tau_i$ |
| $\pi_i$ | Preemption level of $\tau_i$ (used by SRP) |

Standard assumptions: single processor, preemptive scheduling, critical sections that do not self-suspend, properly nested lock/unlock pairs, and a critical-section length $c_{k,z}$ that is a safe upper bound. Nested sections are accounted for by the **outermost** critical section that contains them.

---

### Protocol Catalog

#### Non-Preemptive Critical Sections (NPCS)

A task that enters any critical section becomes non-preemptable until it leaves it (on microcontrollers this is typically "disable interrupts" or "disable the scheduler").

- **Blocking:** a job can be blocked at most once, for at most the longest critical section of any lower-priority task, even for resources the higher-priority job never uses:

$$B_i = \max_{k \in lp(i)} \max_{z} c_{k,z}$$

- **Pros:** trivial to implement, no ceilings to configure, deadlock free (only one task in a critical section at a time), no run-time lock queue.
- **Cons:** pessimistic and indiscriminate. Tasks that never touch the resource are blocked as well. Only suitable for very short critical sections.

#### Priority Inheritance Protocol (PIP)

Introduced by Sha, Rajkumar, and Lehoczky (1990).

**Rules**

1. When a task $\tau_h$ blocks on a resource held by a lower-priority task $\tau_l$, $\tau_l$ inherits the priority of $\tau_h$ for as long as it holds the resource.
2. Inheritance is **transitive**: if $\tau_l$ is itself blocked on another resource, the holder of that resource also inherits the priority.
3. When $\tau_l$ releases the resource, it returns to its previous priority (or the highest priority it still inherits from other held resources).

**Properties**

- Bounded priority inversion.
- A task can suffer **chained blocking**: blocked once per lower-priority task and once per semaphore.
- **Deadlock is possible** with nested locks acquired in inconsistent orders.
- No static knowledge of which tasks use which resources is required for the mechanism itself (only for computing a blocking bound).
- Run-time cost is incurred at blocking time: priority changes and queue reordering on lock contention.

**Blocking bound.** Only critical sections of lower-priority tasks on resources with $\text{ceil}(z) \ge P_i$ can block $\tau_i$ (directly, or through *push-through blocking* when a holder inherits a priority higher than $P_i$). Let $\text{rel}_i(k)$ denote these relevant sections of task $\tau_k$. Two upper bounds apply:

$$B_i^{l} = \sum_{k \in lp(i)} \max_{z \in \text{rel}_i(k)} c_{k,z}, \qquad B_i^{s} = \sum_{z\ :\ \text{ceil}(z) \ge P_i} \ \max_{k \in lp(i)} c_{k,z}$$



$$B_i = \min\left(B_i^{l},\ B_i^{s}\right)$$

The first bound says each lower-priority task blocks $\tau_i$ for at most one critical section. The second says each semaphore blocks $\tau_i$ at most once. Because these are safe upper bounds, the actual worst case can be lower. [Inference: exact worst-case PIP blocking with nested sections is more intricate. Use a dedicated analysis such as Buttazzo's formulation or a tool when nesting is present.]

**Deadlock under PIP** (two resources $A$, $B$, high-priority $H$ and low-priority $L$):

| Step | Event |
| --- | --- |
| 1 | $L$ locks $B$ |
| 2 | $H$ arrives, preempts $L$, locks $A$ |
| 3 | $H$ requests $B$, blocks; $L$ inherits $H$'s priority |
| 4 | $L$ requests $A$, held by $H$: **deadlock** |

#### Priority Ceiling Protocol (PCP)

Introduced by Sha, Rajkumar, and Lehoczky (1990), also called the *Original Ceiling Priority Protocol*.

**Static information:** each resource $z$ has a ceiling $\text{ceil}(z)$ = highest priority among all tasks that may lock $z$.

**Run-time rules**

1. Let the **system ceiling** $\Pi$ be the highest ceiling among all resources currently locked by *tasks other than the requester*.
2. A task $\tau$ may lock a resource only if $P_\tau > \Pi$, or if $\tau$ itself holds the resource whose ceiling equals $\Pi$. Otherwise it blocks.
3. A task that blocks others inherits the highest priority of the tasks it blocks (as in PIP).

**Properties**

- **Deadlock free** on a uniprocessor.
- A task is blocked **at most once**, for the duration of at most one outermost critical section of a lower-priority task. This is the key advantage over PIP.
- **Cost:** ceilings must be known offline, and a task may be blocked even when the resource it requests is free ("avoidance blocking"), because another resource with a high ceiling is locked.

$$B_i = \max_{k \in lp(i)} \ \max_{z\ :\ \text{ceil}(z) \ge P_i} \ c_{k,z}$$

#### Immediate Ceiling Priority Protocol (ICPP)

Also called the *Highest Locker Protocol*, the *Priority Protect* protocol (POSIX `PTHREAD_PRIO_PROTECT`), or the *OSEK/AUTOSAR priority ceiling protocol*.

**Rule:** the moment a task locks a resource $z$, its priority is raised immediately to $\text{ceil}(z)$ and restored when it unlocks (to the ceiling of any other resource still held, or its base priority).

**Properties**

- Same worst-case blocking bound as PCP: at most once, at most one critical section.
- **Deadlock free** on a uniprocessor, and no lock queue is needed: the holder runs at the ceiling, so no task that could request the resource can start while it is held.
- Fewer context switches than PCP: blocking happens when a task *starts* (it waits for the holder to finish), not when it requests a lock, and there are no lock-failure paths.
- **Cost:** a task's priority is raised even without contention, and ceilings must be configured correctly. A ceiling set too low breaks mutual exclusion guarantees, and tasks with higher priority than the ceiling may not be permitted to lock (POSIX returns an error in that case).
- Requires critical sections that do not self-suspend, because a holder that sleeps while running at the ceiling lets lower-priority tasks run and invalidates the "blocked at most once" property.

$$B_i = \max_{k \in lp(i)} \ \max_{z\ :\ \text{ceil}(z) \ge P_i} \ c_{k,z}$$

**Deadlock avoidance under ICPP** (same scenario as above, with $\text{ceil}(A) = \text{ceil}(B) = P_H$): $L$ locks $B$ and immediately runs at $P_H$. $H$ cannot preempt $L$ and starts only after $L$ releases $B$ (and finishes any nested $A$ section). No cycle can form.

```mermaid
flowchart TD
    A[Task requests lock on resource z] --> B{Protocol?}
    B -- NPCS --> C[Disable preemption, run critical section, re-enable]
    B -- PIP --> D{z free?}
    D -- Yes --> E[Lock z, continue]
    D -- No --> F[Block requester, holder inherits requester priority transitively]
    B -- PCP --> G{P_task > system ceiling of locks held by others, or task holds the ceiling resource?}
    G -- Yes --> E
    G -- No --> H[Block requester, holder inherits priority]
    B -- ICPP --> I[Raise task priority to ceil z immediately, lock z]
    B -- SRP --> J[Lock always succeeds: job could only start if its preemption level exceeded the system ceiling]
```

#### Stack Resource Policy (SRP)

Introduced by Baker (1991). SRP generalizes ceiling protocols to **dynamic-priority scheduling (EDF)** and to multi-unit resources, and it gives a shared-stack execution model.

**Preemption levels.** Each task has a static preemption level $\pi_i$ such that $\pi_i > \pi_j$ whenever $D_i < D_j$ (shorter relative deadline means higher preemption level). Under fixed-priority scheduling with Deadline Monotonic priorities, $\pi_i$ can simply equal $P_i$.

**Resource ceilings.** For a single-unit resource, $\text{ceil}(z)$ = highest preemption level of any task that may use $z$. The **system ceiling** $\Pi(t)$ is the highest ceiling among resources currently locked.

**Rule.** A released job may start execution (preempt anything) only if both hold:

1. It has the highest priority (earliest absolute deadline under EDF) among ready jobs.
2. Its preemption level exceeds the current system ceiling: $\pi_i > \Pi(t)$.

**Consequences**

- **A job never blocks after it starts.** Every resource it later requests is guaranteed free, so lock requests always succeed.
- Blocking happens only before a job starts, at most once, for at most one critical section of a task with lower preemption level.
- **Deadlock free** and no priority-inheritance machinery is needed.
- All jobs can share one run-time stack because a started job runs to completion without being suspended by its own blocking.
- ICPP is the fixed-priority special case of SRP.

#### Comparison

| Property | NPCS | PIP | PCP | ICPP | SRP |
| --- | --- | --- | --- | --- | --- |
| Priority model | Fixed or dynamic | Fixed | Fixed | Fixed | Fixed or dynamic (EDF) |
| Deadlock free | Yes | **No** | Yes | Yes | Yes |
| Blocking events per job | Once | Chained (bounded) | Once | Once | Once |
| Blocking length | Longest section of any lower-priority task | Sum of sections (bounded by tasks or resources) | One section | One section | One section |
| Needs ceilings offline | No | No (only for the bound) | Yes | Yes | Yes (preemption levels and ceilings) |
| Unneeded blocking | Yes (indiscriminate) | No | Possible (avoidance) | Possible (at start) | Possible (at start) |
| Run-time cost | Minimal | Priority changes on contention | Ceiling check on each lock | Priority change on each lock | Ceiling check at job start |
| Typical use | Short sections on MCUs | General RTOS mutexes | Research, Ada | POSIX, OSEK/AUTOSAR, Ada | EDF systems, stack-sharing kernels |

---

### Schedulability Analysis with Blocking

#### Response Time Analysis (Fixed Priority)

For fixed-priority preemptive scheduling with deadlines $D_i \le T_i$:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

solved by fixed-point iteration $R_i^{(0)} = C_i + B_i$ until $R_i^{(k+1)} = R_i^{(k)}$ (converged) or $R_i^{(k+1)} > D_i$ (unschedulable). Here $C_j$ for every task includes its own critical sections. Blocking does not appear in the interference sum, because a job can be blocked at most once under ceiling protocols (under PIP the bound $B_i$ from above is used in the same position).

#### Utilization Test with Blocking (Rate Monotonic)

For tasks sorted by decreasing priority (increasing period) with implicit deadlines, a sufficient test (Sha et al.) is:

$$\forall i:\ \sum_{j=1}^{i} \frac{C_j}{T_j} + \frac{B_i}{T_i} \le i\left(2^{1/i} - 1\right)$$

This is sufficient only and pessimistic. Prefer the response-time recurrence.

#### EDF with SRP

For tasks sorted by non-decreasing relative deadline with $D_i = T_i$, a sufficient test (Baker) is:

$$\forall k:\ \sum_{i=1}^{k} \frac{C_i}{T_i} + \frac{B_k}{T_k} \le 1$$

For arbitrary deadlines the exact test extends the processor demand criterion with a blocking function:

$$\forall L > 0:\ B(L) + \text{dbf}(L) \le L$$

where $\text{dbf}(L)$ is the demand bound function (the maximum execution demand of jobs with both release and deadline inside an interval of length $L$) and $B(L)$ is the longest critical section of any task with relative deadline $D_j > L$ on a resource that is also used by some task with relative deadline $\le L$ (Baruah 2006). [Inference: stated from the literature as a standard form. Verify the exact definition of $B(L)$ against the original paper before using it in a certification argument.]

---

### Worked Example: Fixed Priority with Ceiling Protocols

Three tasks with implicit deadlines (times in ms). Priority values: $\tau_1 = 3$ (highest), $\tau_2 = 2$, $\tau_3 = 1$. Critical sections are non-nested.

| Task | $C$ | $T = D$ | Resource usage (longest critical section) |
| --- | --- | --- | --- |
| $\tau_1$ | 2 | 10 | $R_A$: 1 |
| $\tau_2$ | 3 | 15 | $R_B$: 2 |
| $\tau_3$ | 6 | 40 | $R_A$: 3, $R_B$: 2 |

**Ceilings.** $R_A$ is used by $\tau_1$ and $\tau_3$, so $\text{ceil}(R_A) = 3$. $R_B$ is used by $\tau_2$ and $\tau_3$, so $\text{ceil}(R_B) = 2$.

**Blocking terms (PCP or ICPP).**

- $B_1$: lower-priority sections on resources with ceiling $\ge 3$: only $\tau_3$ on $R_A$ (3). Therefore $B_1 = 3$. The section of $\tau_3$ on $R_B$ (ceiling 2) and that of $\tau_2$ on $R_B$ are not relevant to $\tau_1$.
- $B_2$: lower-priority sections on resources with ceiling $\ge 2$: $\tau_3$ on $R_A$ (3) and $R_B$ (2). Therefore $B_2 = 3$.
- $B_3 = 0$, since no task has lower priority than $\tau_3$.

**Response times.**

- $R_1 = 2 + 3 = 5 \le 10$.
- $R_2$: $R^{(0)} = 3 + 3 = 6$; $R^{(1)} = 3 + 3 + \lceil 6/10 \rceil \cdot 2 = 8$; $R^{(2)} = 3 + 3 + \lceil 8/10 \rceil \cdot 2 = 8$ (converged). $R_2 = 8 \le 15$.
- $R_3$: $R^{(0)} = 6$; $R^{(1)} = 6 + \lceil 6/10 \rceil \cdot 2 + \lceil 6/15 \rceil \cdot 3 = 11$; $R^{(2)} = 6 + \lceil 11/10 \rceil \cdot 2 + \lceil 11/15 \rceil \cdot 3 = 6 + 4 + 3 = 13$; $R^{(3)} = 6 + \lceil 13/10 \rceil \cdot 2 + \lceil 13/15 \rceil \cdot 3 = 13$ (converged). $R_3 = 13 \le 40$.

All tasks are schedulable.

| Task | $B$ | $R$ | $D$ | Slack |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 3 | 5 | 10 | 5 |
| $\tau_2$ | 3 | 8 | 15 | 7 |
| $\tau_3$ | 0 | 13 | 40 | 27 |

**PIP comparison.** Applying the two PIP bounds: for $\tau_1$, $B_1^{l} = 3$ and $B_1^{s} = 3$, giving $B_1 = 3$. For $\tau_2$, $B_2^{l} = 3$ (only $\tau_3$ is lower) and $B_2^{s} = 3 + 2 = 5$, giving $B_2 = 3$. Here PIP and ceiling protocols yield the same bound, because there is a single lower-priority task. With more lower-priority tasks and resources, the PIP bound grows by chaining while the ceiling-protocol bound stays at one critical section.

---

### Worked Example: EDF with SRP

Three tasks with implicit deadlines (times in ms), already sorted by non-decreasing relative deadline (so $\pi_A > \pi_B > \pi_C$):

| Task | $C$ | $T = D$ | Critical section on $R$ |
| --- | --- | --- | --- |
| $\tau_A$ | 2 | 10 | 1 |
| $\tau_B$ | 3 | 20 | none |
| $\tau_C$ | 4 | 40 | 2 |

$R$ is used by $\tau_A$ and $\tau_C$, so $\text{ceil}(R) = \pi_A$.

**Blocking terms.**

- $B_A$: $\tau_C$'s section (2) on a resource with ceiling $\ge \pi_A$ gives $B_A = 2$.
- $B_B$: $\tau_C$'s section (2) on a resource with ceiling $\pi_A \ge \pi_B$ gives $B_B = 2$. The job $\tau_B$ cannot start while $\tau_C$ holds $R$, even though it never uses $R$.
- $B_C = 0$.

**Utilization test with blocking.**

- $k=1$: $\frac{2}{10} + \frac{2}{10} = 0.40 \le 1$.
- $k=2$: $\frac{2}{10} + \frac{3}{20} + \frac{2}{20} = 0.45 \le 1$.
- $k=3$: $\frac{2}{10} + \frac{3}{20} + \frac{4}{40} + 0 = 0.45 \le 1$.

The set is schedulable under EDF with SRP.

---

### Python Implementation

The code below computes ceilings, blocking terms under ceiling protocols (PCP/ICPP) and under PIP (using the two bounds above), and runs response time analysis with blocking. Parameters are integers in a common time unit.

```python
from dataclasses import dataclass, field
from math import ceil
from typing import Dict, List, Optional


@dataclass
class Task:
    name: str
    C: int                      # WCET, including own critical sections
    T: int                      # period / minimum inter-arrival time
    prio: int                   # larger value = higher priority
    D: Optional[int] = None     # relative deadline (defaults to T)
    # resource -> longest outermost critical section on that resource
    cs: Dict[str, int] = field(default_factory=dict)

    def __post_init__(self):
        if self.D is None:
            self.D = self.T


def ceilings(tasks: List[Task]) -> Dict[str, int]:
    """Priority ceiling of each resource = highest priority of any user."""
    res: Dict[str, int] = {}
    for t in tasks:
        for r in t.cs:
            res[r] = max(res.get(r, 0), t.prio)
    return res


def blocking_ceiling(task: Task, tasks: List[Task]) -> int:
    """PCP / ICPP: one longest relevant critical section of a lower-priority task."""
    ceil_of = ceilings(tasks)
    best = 0
    for k in tasks:
        if k.prio < task.prio:
            for r, length in k.cs.items():
                if ceil_of[r] >= task.prio:
                    best = max(best, length)
    return best


def blocking_npcs(task: Task, tasks: List[Task]) -> int:
    """NPCS: longest critical section of any lower-priority task."""
    return max((length for k in tasks if k.prio < task.prio
                for length in k.cs.values()), default=0)


def blocking_pip(task: Task, tasks: List[Task]) -> int:
    """PIP: min(sum over lower tasks, sum over resources) of the relevant
    longest critical sections. Safe upper bound for non-nested sections."""
    ceil_of = ceilings(tasks)
    lower = [k for k in tasks if k.prio < task.prio]

    per_task = sum(
        max([l for r, l in k.cs.items() if ceil_of[r] >= task.prio], default=0)
        for k in lower
    )

    per_res: Dict[str, int] = {}
    for k in lower:
        for r, l in k.cs.items():
            if ceil_of[r] >= task.prio:
                per_res[r] = max(per_res.get(r, 0), l)

    return min(per_task, sum(per_res.values()))


def rta_with_blocking(task: Task, tasks: List[Task], B: int) -> Optional[int]:
    """Fixed-point response time with a blocking term (D <= T)."""
    hp = [j for j in tasks if j.prio > task.prio]
    R = task.C + B
    while True:
        R_new = B + task.C + sum(ceil(R / j.T) * j.C for j in hp)
        if R_new == R:
            return R
        if R_new > task.D:
            return None
        R = R_new


if __name__ == "__main__":
    tasks = [
        Task("tau1", C=2, T=10, prio=3, cs={"A": 1}),
        Task("tau2", C=3, T=15, prio=2, cs={"B": 2}),
        Task("tau3", C=6, T=40, prio=1, cs={"A": 3, "B": 2}),
    ]
    for t in sorted(tasks, key=lambda x: -x.prio):
        B = blocking_ceiling(t, tasks)
        R = rta_with_blocking(t, tasks, B)
        print(f"{t.name}: B_ceiling={B} B_pip={blocking_pip(t, tasks)} "
              f"B_npcs={blocking_npcs(t, tasks)} R={R} "
              f"schedulable={R is not None and R <= t.D}")
```

**Output**

Expected behavior, hand-derived from the formulas above (formatting may vary):

```text
tau1: B_ceiling=3 B_pip=3 B_npcs=3 R=5 schedulable=True
tau2: B_ceiling=3 B_pip=3 B_npcs=3 R=8 schedulable=True
tau3: B_ceiling=0 B_pip=0 B_npcs=0 R=13 schedulable=True
```

NPCS gives the same values here only because $\tau_3$ holds the longest critical section in the system (3). With additional tasks that have long sections on unrelated resources, the NPCS bound would be larger than the ceiling-protocol bound.

---

### Implementation in Real Systems

#### POSIX Real-Time Threads

POSIX defines mutex protocols through attributes:

| Attribute | Protocol |
| --- | --- |
| `PTHREAD_PRIO_NONE` | No protocol (priority inversion possible) |
| `PTHREAD_PRIO_INHERIT` | Priority Inheritance |
| `PTHREAD_PRIO_PROTECT` | Priority Ceiling (immediate) with `pthread_mutexattr_setprioceiling` |

**Example**

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <stdio.h>

static pthread_mutex_t pi_lock;     /* priority inheritance */
static pthread_mutex_t ceiling_lock; /* immediate priority ceiling */

static int init_locks(int ceiling_prio)
{
    pthread_mutexattr_t a;
    int rc;

    /* --- Priority inheritance mutex --- */
    if ((rc = pthread_mutexattr_init(&a))) return rc;
    if ((rc = pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT))) goto fail;
    if ((rc = pthread_mutex_init(&pi_lock, &a))) goto fail;
    pthread_mutexattr_destroy(&a);

    /* --- Immediate ceiling mutex --- */
    if ((rc = pthread_mutexattr_init(&a))) return rc;
    if ((rc = pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_PROTECT))) goto fail;
    if ((rc = pthread_mutexattr_setprioceiling(&a, ceiling_prio))) goto fail;
    if ((rc = pthread_mutex_init(&ceiling_lock, &a))) goto fail;
    pthread_mutexattr_destroy(&a);
    return 0;

fail:
    pthread_mutexattr_destroy(&a);
    return rc;
}

void access_shared_state(void)
{
    /* With PRIO_PROTECT the caller's priority must not exceed the ceiling,
       otherwise the lock call fails (typically EINVAL). */
    pthread_mutex_lock(&ceiling_lock);
    /* ... short critical section: copy process image ... */
    pthread_mutex_unlock(&ceiling_lock);
}
```

Notes (behavior may vary by libc, kernel, and configuration):

- Threads must use a real-time scheduling policy (for example `SCHED_FIFO`) for priorities to have the intended meaning.
- On Linux, `PTHREAD_PRIO_INHERIT` mutexes are backed by kernel PI futexes (`FUTEX_LOCK_PI`) and `rt_mutex`. On the `PREEMPT_RT` patchset, kernel spinlocks and mutexes are also converted to priority-inheriting `rt_mutex`. Support for priority-protect mutexes and the exact implementation differ between libc versions.
- Interaction between priority inheritance and `SCHED_DEADLINE` tasks is version- and configuration-dependent [Unverified]. Consult kernel documentation for the deployed version before relying on it.
- Condition variables, `sleep`, and blocking I/O inside a critical section invalidate the "blocked at most once" bound.

#### OSEK/AUTOSAR OS

OSEK/VDX and AUTOSAR OS standardize an ICPP variant for task-level resources. The operating system derives each resource's ceiling from the tasks that declare access in the configuration.

**Example**

```c
/* OIL-style configuration (syntax abbreviated) */
RESOURCE ProcessImage { RESOURCE_PROPERTY = STANDARD; };

TASK ServoLoop   { PRIORITY = 3; RESOURCE = ProcessImage; /* ... */ };
TASK SafetyMon   { PRIORITY = 2; RESOURCE = ProcessImage; /* ... */ };
TASK FieldbusGw  { PRIORITY = 1; RESOURCE = ProcessImage; /* ... */ };

/* Application code */
TASK(FieldbusGw)
{
    GetResource(ProcessImage);      /* priority raised to the ceiling */
    /* ... update process image ... */
    ReleaseResource(ProcessImage);  /* priority restored */
    TerminateTask();
}
```

Because lock requests never block under ICPP and tasks are non-suspending while holding a resource, OSEK tasks can share a stack in basic-conformance classes. A pseudo-resource (`RES_SCHEDULER`) additionally supports a scheduler-level critical section.

#### RTOS Mutexes

| RTOS (typical behavior) | Notes |
| --- | --- |
| **FreeRTOS** | Mutexes created with `xSemaphoreCreateMutex()` implement a basic form of priority inheritance. Binary semaphores do not. The inheritance is simplified compared to full transitive PIP, so check the documentation for the version in use. |
| **VxWorks** | Mutual-exclusion semaphores offer priority inheritance as an option (`SEM_INVERSION_SAFE`). Leaving it disabled was the cause cited in the Pathfinder reports. |
| **Zephyr, RTEMS, ThreadX** | Provide mutexes with priority inheritance and, in some configurations, ceiling protocols. Verify per version. |

---

### Multiprocessor Resource Sharing

On multiprocessors, uniprocessor ceiling arguments do not directly apply: the lock holder may be running on another core, and waiting tasks may be spinning or suspended.

| Protocol | Approach | Remarks |
| --- | --- | --- |
| **MPCP** (Multiprocessor Priority Ceiling Protocol, Rajkumar) | Suspension-based; global resources are accessed at ceilings above all normal task priorities | Remote blocking is bounded, but a job can be blocked for multiple remote critical sections |
| **DPCP** (Distributed PCP) | Global resources are bound to a processor and accessed by remote procedure-call-like agents | Moves critical sections to the resource's home processor |
| **MSRP** (Multiprocessor SRP, Gai et al.) | Spin-based; tasks busy-wait non-preemptively on global resources | Simple, suited to short critical sections, wastes CPU time while spinning |
| **FMLP** (Flexible Multiprocessor Locking Protocol) | Combines short spin-based and long suspension-based locking | Chosen per resource by expected section length |
| **OMLP** (O(m) Locking Protocol, Brandenburg and Anderson) | Suspension-based with asymptotically optimal priority-inversion blocking in many settings | Variants exist for partitioned, global, and clustered scheduling |

**Design considerations**

- **Spin versus suspend.** Spinning avoids context switches but burns processor time and should be done non-preemptively. Suspension frees the core but can add overhead and needs analysis of the extra interference.
- **Remote blocking.** A job can be delayed by critical sections of tasks on other processors, in addition to local blocking. Both must appear in the blocking term.
- **Partitioning to avoid sharing.** Assigning tasks that share resources to the same core turns global resources into local ones and lets uniprocessor protocols apply. This is a common industrial practice, but it constrains the partitioning heuristic.
- [Inference] Exact bounds and applicability conditions depend on the scheduler (partitioned, global, clustered) and on whether jobs may self-suspend. Use the original papers or a validated tool for a safety argument.

---

### Non-Blocking Alternatives

When critical sections are hard to bound or the blocking term is too costly, synchronization can be designed to avoid locks.

| Technique | Description | Timing considerations |
| --- | --- | --- |
| **Lock-free** (CAS retry loops) | Some thread always makes progress, but an individual thread may retry | Retry count must be bounded by analysis, for example in terms of the number of interfering jobs |
| **Wait-free** | Every operation completes in a bounded number of steps | Strongest guarantee, typically more complex and more memory-hungry |
| **Double or triple buffering** | A writer publishes to a spare buffer and swaps a pointer or index; readers use the stable buffer | Safe for single-writer data such as sensor snapshots. Needs correct memory ordering |
| **Simpson's four-slot mechanism** | Wait-free communication from one writer to one reader | Classic embedded technique; correctness depends on atomic access to the control variables |
| **Sequence locks (seqlock)** | Readers retry if a version counter changed during the read | Readers may starve under constant writes; writer is never blocked by readers |
| **Read-Copy-Update (RCU)** | Readers proceed without locking; updates replace versions | Mostly used in general-purpose kernels; real-time variants exist, with reclamation latency to consider |

Trade-offs: non-blocking structures eliminate priority inversion but shift the burden to bounding retries, avoiding data staleness beyond what the control loop tolerates, and handling multi-word consistency (a coherent set of related signals, not just one word).

---

### Industry 4.0 Application Example

An edge controller runs three fixed-priority tasks under ICPP. All three access a shared **process image** (the current I/O snapshot and setpoints). Times are in ms.

| Task | $C$ | $T$ | $D$ | Priority | Longest critical section on process image |
| --- | --- | --- | --- | --- | --- |
| Servo loop | 0.6 | 2 | 2 | 3 | 0.1 |
| Safety monitor | 1.0 | 10 | 5 | 2 | 0.1 |
| OPC UA gateway | 2.0 | 20 | 20 | 1 | 0.4 |

The ceiling of the process image is 3 (the servo loop's priority).

**Blocking.** For the servo loop and the safety monitor, the gateway's 0.4 ms section is relevant: $B_{\text{servo}} = 0.4$ and $B_{\text{safety}} = 0.4$. The gateway has no lower-priority task, so $B_{\text{gateway}} = 0$.

**Response times.**

- Servo: $R = 0.6 + 0.4 = 1.0 \le 2$.
- Safety: $R^{(0)} = 1.0 + 0.4 = 1.4$; $R^{(1)} = 1.4 + \lceil 1.4/2 \rceil \cdot 0.6 = 2.0$; $R^{(2)} = 1.4 + \lceil 2.0/2 \rceil \cdot 0.6 = 2.0$ (converged). $R = 2.0 \le 5$.
- Gateway: $R^{(0)} = 2.0$; $R^{(1)} = 2.0 + \lceil 2.0/2 \rceil \cdot 0.6 + \lceil 2.0/10 \rceil \cdot 1.0 = 3.6$; $R^{(2)} = 2.0 + \lceil 3.6/2 \rceil \cdot 0.6 + \lceil 3.6/10 \rceil \cdot 1.0 = 4.2$; $R^{(3)} = 2.0 + \lceil 4.2/2 \rceil \cdot 0.6 + 1.0 = 4.8$; $R^{(4)} = 2.0 + \lceil 4.8/2 \rceil \cdot 0.6 + 1.0 = 4.8$ (converged). $R = 4.8 \le 20$.

**Design reading.** The 0.4 ms gateway critical section adds 0.4 ms directly to the servo loop's worst-case response, which is 40% of the servo loop's WCET. Two design improvements are typical: shorten the gateway's critical section (copy the data into a local buffer inside the lock, then process outside it), or replace the lock with a double-buffered snapshot so $B_{\text{servo}}$ drops to zero. If a design review requires the servo response to stay below $0.8$ ms, the second option is needed.

---

### Design Guidelines

1. **Minimize critical-section length.** Copy data in and out under the lock and do computation outside it. Blocking terms are directly proportional to section lengths.
2. **Never block, sleep, or do I/O inside a critical section** under ceiling protocols. This breaks the "blocked at most once" guarantee.
3. **Include critical-section time in $C_i$** for the task that executes it, and use a safe upper bound for $c_{k,z}$.
4. **Prefer ceiling protocols (ICPP/SRP) when ceilings are known offline.** They give deadlock freedom and a single-blocking bound. Use PIP when the resource usage pattern is dynamic or unknown at design time, and then enforce a global lock-ordering rule to avoid deadlock.
5. **Keep lock hierarchies shallow.** Avoid nested locks where possible. If nesting is needed, define and enforce a global acquisition order.
6. **Set ceilings from the actual user set** and recompute them whenever a task is added or its priority changes. In AUTOSAR/OSEK this is derived from the configuration, in POSIX it is set by hand.
7. **Separate data by access pattern.** Shared state that is written by one task and read by many is a good candidate for snapshot or double-buffer techniques instead of a mutex.
8. **Account for interrupts.** An ISR that touches shared data either needs to be modeled as the highest-priority user of the resource, or the task-level code must disable that interrupt during its critical section (which is itself a blocking contribution for the ISR).

---

### Common Pitfalls

1. **Using plain binary semaphores for mutual exclusion.** Binary semaphores typically carry no ownership and no priority inheritance, which allows unbounded inversion.
2. **Ignoring push-through and indirect blocking.** A task that never touches the resource can still be delayed when a lower-priority holder inherits a higher priority. Ceiling-based tests capture this through the $\text{ceil}(z) \ge P_i$ filter.
3. **Assuming PIP prevents deadlock.** It bounds inversion only. Nested locking in inconsistent orders still deadlocks.
4. **Summing blocking times without checking the protocol.** Under ceiling protocols the bound is *one* section. Under PIP it is bounded by the tasks-or-resources minimum.
5. **Setting a ceiling below the highest user priority.** This silently breaks the guarantees, or the lock call fails, depending on the implementation.
6. **Self-suspension inside a critical section.** A holder that sleeps while holding a lock lets lower-priority tasks run and can make blocking unbounded.
7. **Forgetting the blocking term for tasks that do not use the resource.** Under ceiling protocols and SRP, a task can be blocked at job start by a lower-priority holder even when it never requests that resource.
8. **Applying uniprocessor results on multicore.** Local ceiling arguments do not cover remote holders, spinning, or cross-core migration.
9. **Mixing timeouts and cancellation with ceiling protocols** without checking that priority restoration happens on every exit path. Behavior varies by implementation.
10. **Treating analysis as a substitute for measurement.** Critical-section WCET and lock overhead must be validated on the target, and behavior may vary across kernels and hardware.

---

**Conclusion**

Resource sharing protocols turn unbounded priority inversion into a bounded, analyzable blocking term. NPCS is the simplest, PIP is the most general and dynamic but allows chained blocking and deadlock, and the ceiling-based family (PCP, ICPP, SRP) delivers deadlock freedom and blocking at most once at the cost of offline ceiling configuration. SRP extends this to EDF and to stack sharing. In practice the choice follows platform constraints: AUTOSAR/OSEK systems use ICPP, POSIX and Linux systems use PI or priority-protect mutexes, and multicore designs either partition to avoid sharing or adopt dedicated multiprocessor locking protocols. Whatever protocol is used, the resulting $B_i$ must appear in the response time analysis, and the critical-section lengths feeding it must be safe upper bounds.

**Related Topics**

- Response Time Analysis with Blocking, Jitter, and Arbitrary Deadlines
- Stack Resource Policy and Stack-Sharing Kernels
- Multiprocessor Locking Protocols (MPCP, DPCP, MSRP, FMLP, OMLP)
- Lock-Free, Wait-Free, and Real-Time Communication Buffers
- Priority Inversion Case Studies and Detection Tools
- Linux `PREEMPT_RT`, `rt_mutex`, and PI Futexes
- AUTOSAR OS Resource Management and Spinlocks
- Mixed-Criticality Systems and Shared-Resource Isolation
- Self-Suspension and Its Effect on Blocking Analysis
- End-to-End Timing in Distributed Systems with Shared Buses
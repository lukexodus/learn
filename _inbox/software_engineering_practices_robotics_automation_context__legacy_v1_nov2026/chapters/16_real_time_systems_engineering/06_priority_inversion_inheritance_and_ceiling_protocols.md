## Priority Inversion, Inheritance, and Ceiling Protocols


### Overview

In a fixed-priority preemptive real-time system, the scheduler is supposed to guarantee that the highest-priority ready task runs. **Priority inversion** is the situation in which this guarantee is violated because a high-priority task must wait for a resource held by a lower-priority task. Some inversion is unavoidable: if a low-priority task legitimately holds a lock, a high-priority task that needs the same lock must wait. The real danger is **unbounded priority inversion**, where medium-priority tasks that do not use the resource at all can preempt the low-priority lock holder and extend the high-priority task's wait for an arbitrary length of time.

**Resource access protocols** solve this by controlling how priorities are adjusted while locks are held, so that the blocking suffered by a high-priority task is **bounded** and can be included in schedulability analysis. The three protocols covered here are:

- **Priority Inheritance Protocol (PIP)**: the lock holder temporarily inherits the priority of the highest-priority task it blocks.
- **Priority Ceiling Protocol (PCP)**: each resource has a *ceiling* priority, and lock requests are granted only under conditions that prevent chained blocking and deadlock.
- **Immediate Ceiling Protocol (ICPP, also called Highest Locker or Priority Protect)**: a simplified ceiling variant in which a task raises its priority to the resource's ceiling as soon as it locks the resource.

In robotics and automation, the problem appears whenever a fast control task and a slow logging, communication, or planning task share a buffer, bus driver, or state structure protected by a mutex. The 1997 Mars Pathfinder resets are the classic real-world case: a low-priority meteorological task held a mutex needed by a high-priority bus-management task, and a medium-priority communications task kept preempting the holder, until a watchdog reset the system. The fix was enabling priority inheritance on the mutex.

**Key Points**

- Priority inversion is bounded blocking plus, in the harmful case, unbounded interference from tasks of intermediate priority.
- Priority inheritance bounds inversion but permits **chained blocking** and does not prevent **deadlock**.
- Priority ceiling protocols bound blocking to **at most one critical section** per job and, in the original and immediate variants, **prevent deadlock** (under the protocol's assumptions).
- The blocking term $B_i$ produced by these protocols is a direct input to response-time analysis.
- Protocol choice depends on RTOS support, analyzability needs, and whether resource usage is known at design time.
- Shorter critical sections are the most effective design lever, since blocking is proportional to their length.

### The Problem: Priority Inversion

#### Bounded Versus Unbounded Inversion

Consider three tasks $\tau_H$, $\tau_M$, $\tau_L$ (high, medium, low priority) and a mutex $S$ shared by $\tau_H$ and $\tau_L$.

1. $\tau_L$ starts running and locks $S$.
2. $\tau_H$ is released, preempts $\tau_L$, and attempts to lock $S$. It blocks, because $\tau_L$ holds the lock.
3. $\tau_L$ resumes so that it can finish its critical section and release $S$.
4. $\tau_M$ is released. It has higher priority than $\tau_L$ and does not need $S$, so it preempts $\tau_L$.
5. $\tau_L$ cannot run, cannot release $S$, and $\tau_H$ remains blocked for as long as $\tau_M$ (and any other medium-priority work) runs.

Step 5 is unbounded inversion: the delay imposed on $\tau_H$ depends on the execution of tasks that have nothing to do with the shared resource.

```mermaid
sequenceDiagram
    participant L as Low priority
    participant M as Medium priority
    participant H as High priority
    L->>L: Locks mutex S
    H->>H: Released, preempts L
    H-->>L: Requests S, blocked
    L->>L: Resumes critical section
    M->>M: Released, preempts L
    Note over H,M: H waits for M to finish (unbounded inversion)
    M->>M: Runs to completion
    L->>L: Resumes, unlocks S
    H->>H: Acquires S, runs
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img">
<title>Unbounded Priority Inversion Timeline (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Unbounded Priority Inversion Timeline (svg_diagram)</text>
<text x="20" y="80" font-family="sans-serif" font-size="12" font-weight="bold">High</text>
<text x="20" y="140" font-family="sans-serif" font-size="12" font-weight="bold">Medium</text>
<text x="20" y="200" font-family="sans-serif" font-size="12" font-weight="bold">Low</text>
<line x1="80" y1="95" x2="790" y2="95" stroke="#ccc" />
<line x1="80" y1="155" x2="790" y2="155" stroke="#ccc" />
<line x1="80" y1="215" x2="790" y2="215" stroke="#ccc" />

<rect x="80" y="180" width="80" height="35" fill="#c6f6d5" stroke="#2f855a" />
<text x="120" y="202" text-anchor="middle" font-family="sans-serif" font-size="11">lock S</text>

<rect x="160" y="60" width="40" height="35" fill="#bee3f8" stroke="#2b6cb0" />
<text x="180" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">run</text>
<rect x="200" y="60" width="330" height="35" fill="#fed7d7" stroke="#c53030" stroke-dasharray="4" />
<text x="365" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">blocked on S (inversion)</text>

<rect x="200" y="180" width="40" height="35" fill="#c6f6d5" stroke="#2f855a" />

<rect x="240" y="120" width="250" height="35" fill="#fefcbf" stroke="#b7791f" />
<text x="365" y="142" text-anchor="middle" font-family="sans-serif" font-size="11">Medium runs (unrelated to S)</text>

<rect x="490" y="180" width="40" height="35" fill="#c6f6d5" stroke="#2f855a" />
<text x="510" y="202" text-anchor="middle" font-family="sans-serif" font-size="10">unlock</text>

<rect x="530" y="60" width="90" height="35" fill="#bee3f8" stroke="#2b6cb0" />
<text x="575" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">run</text>
<text x="410" y="265" text-anchor="middle" font-family="sans-serif" font-size="11">The blocking of High grows with the length of Medium's execution, which is unrelated to the shared resource</text>
</svg>

#### Why It Matters for Real-Time Guarantees

Without a protocol, the worst-case blocking time of $\tau_H$ is not a function of critical-section lengths but of the total execution demand of every task with priority between $\tau_L$ and $\tau_H$. That value cannot be bounded by local analysis, so a hard deadline cannot be guaranteed. The protocols below convert the blocking into a small, computable quantity.

### Terminology

| Term | Meaning |
| --- | --- |
| **Critical section** | Code executed while holding a lock; $cs(k,r)$ is the WCET of task $k$'s critical section on resource $r$ |
| **Base priority** $P_i$ | The priority statically assigned to task $\tau_i$ |
| **Active (effective) priority** | The priority the scheduler currently uses; may be raised above base by a protocol |
| **Direct blocking** | $\tau_H$ waits for a lock held by a lower-priority task |
| **Push-through (inheritance) blocking** | A medium-priority task is delayed because the low-priority holder is running at an inherited higher priority |
| **Chained blocking** | A task is blocked multiple times, once per lock it needs, by different lower-priority holders |
| **Priority ceiling** $\text{ceil}(r)$ | The maximum base priority of any task that ever uses resource $r$ |
| **System ceiling** $\Pi^*(t)$ | The highest ceiling among all resources currently locked (by tasks other than the requester, in the original PCP) |
| **Blocking time** $B_i$ | Worst-case time $\tau_i$ can be delayed by lower-priority tasks |
| **Preemption level** | A static measure used by the Stack Resource Policy, ordering tasks so that a task can preempt another only if its level is higher |

Convention in this reference: **a larger number means a higher priority**, unless a specific RTOS API is being discussed.

### Priority Inheritance Protocol (PIP)

#### Rules

1. Tasks are scheduled by their **active priority** using fixed-priority preemptive scheduling.
2. When $\tau_H$ requests a lock held by a lower-priority task $\tau_L$, $\tau_H$ blocks, and $\tau_L$ **inherits the priority of $\tau_H$** (the highest priority among all tasks it currently blocks).
3. When $\tau_L$ unlocks the resource, it returns to its previous active priority (its base priority, or the highest priority inherited through any other locks it still holds).
4. Inheritance is **transitive**: if $\tau_L$ is itself blocked on a lock held by $\tau_{L2}$, then $\tau_{L2}$ also inherits the priority.

#### Effect

In the scenario above, when $\tau_H$ blocks on $S$, $\tau_L$ runs at $\tau_H$'s priority, so $\tau_M$ cannot preempt it. $\tau_L$ finishes its critical section, releases $S$, drops back to low priority, and $\tau_H$ runs immediately. The inversion lasts at most the remaining length of $\tau_L$'s critical section.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" role="img">
<title>Priority Inheritance Resolves the Inversion (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold">Priority Inheritance Resolves the Inversion (svg_diagram)</text>
<text x="20" y="80" font-family="sans-serif" font-size="12" font-weight="bold">High</text>
<text x="20" y="140" font-family="sans-serif" font-size="12" font-weight="bold">Medium</text>
<text x="20" y="200" font-family="sans-serif" font-size="12" font-weight="bold">Low</text>
<line x1="80" y1="95" x2="790" y2="95" stroke="#ccc" />
<line x1="80" y1="155" x2="790" y2="155" stroke="#ccc" />
<line x1="80" y1="215" x2="790" y2="215" stroke="#ccc" />
<rect x="80" y="180" width="80" height="35" fill="#c6f6d5" stroke="#2f855a" />
<text x="120" y="202" text-anchor="middle" font-family="sans-serif" font-size="11">lock S</text>
<rect x="160" y="60" width="40" height="35" fill="#bee3f8" stroke="#2b6cb0" />
<text x="180" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">run</text>
<rect x="200" y="60" width="90" height="35" fill="#fed7d7" stroke="#c53030" stroke-dasharray="4" />
<text x="245" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">blocked (short)</text>
<rect x="200" y="180" width="90" height="35" fill="#d6bcfa" stroke="#805ad5" />
<text x="245" y="202" text-anchor="middle" font-family="sans-serif" font-size="11">Low at High prio</text>
<rect x="290" y="60" width="100" height="35" fill="#bee3f8" stroke="#2b6cb0" />
<text x="340" y="82" text-anchor="middle" font-family="sans-serif" font-size="11">High runs</text>
<rect x="390" y="120" width="180" height="35" fill="#fefcbf" stroke="#b7791f" />
<text x="480" y="142" text-anchor="middle" font-family="sans-serif" font-size="11">Medium runs</text>
<rect x="570" y="180" width="80" height="35" fill="#c6f6d5" stroke="#2f855a" />
<text x="610" y="202" text-anchor="middle" font-family="sans-serif" font-size="11">Low resumes</text>
<text x="410" y="265" text-anchor="middle" font-family="sans-serif" font-size="11">Medium cannot preempt Low while it holds S at inherited priority; High waits only one critical-section remainder</text>
</svg>

#### Blocking Bound

Under PIP, a task $\tau_i$ can be blocked by each lower-priority task **at most once per critical section that can block it**, and at most **once per resource** (the "two rules" of Sha, Rajkumar, and Lehoczky). If there are $m$ distinct resources that can block $\tau_i$ and $n_{lp}$ lower-priority tasks that use them, the blocking is bounded by the smaller of two sums:

$$B_i \le \min\left( \sum_{k \in lp(i)} \max_{r \in R_i(k)} cs(k, r),\ \ \sum_{r \in R_i} \max_{k \in lp(i)} cs(k, r) \right)$$

where $R_i(k)$ is the set of resources used by $\tau_k$ that are shared with tasks of priority $\ge P_i$, and $R_i$ is the set of all such resources. The first term charges each lower-priority task with its longest relevant critical section. The second charges each resource with the longest critical section on it. A safe bound is the minimum of the two, provided critical sections are not nested in ways that alter the analysis [Inference: nested critical sections can change these bounds, so verify against the exact protocol statement for the application].

#### Limitations of PIP

| Limitation | Explanation |
| --- | --- |
| **Chained blocking** | $\tau_H$ that needs two resources $S_1$ and $S_2$, held by two different low-priority tasks, can be blocked once for each, so blocking accumulates across resources |
| **Deadlock is possible** | Inheritance does not stop circular waits caused by inconsistent lock ordering |
| **Runtime cost** | The kernel must track lock owners, waiters, and transitive chains, and adjust priorities on lock and unlock |
| **Push-through blocking** | Medium-priority tasks that do not use the resource can be delayed by the inheriting task, and this must be included in their blocking terms |
| **Unpredictable when resource usage is dynamic** | Blocking bounds require knowing which tasks can use which resources |

**Example: Chained Blocking Under PIP**

$\tau_H$ uses $S_1$ then $S_2$. $\tau_{L1}$ holds $S_1$ and $\tau_{L2}$ holds $S_2$ when $\tau_H$ is released. $\tau_H$ blocks on $S_1$ until $\tau_{L1}$ releases it, then requests $S_2$ and blocks again until $\tau_{L2}$ releases it. The total blocking is $cs(L1, S_1) + cs(L2, S_2)$, which grows with each additional resource.

#### PIP Deadlock Example

$\tau_1$ (higher priority) locks $A$ then requests $B$. $\tau_2$ (lower priority) locks $B$ then requests $A$. If $\tau_2$ locks $B$, is preempted by $\tau_1$ which locks $A$, and $\tau_1$ then requests $B$, then $\tau_1$ blocks on $B$ (held by $\tau_2$) and $\tau_2$ inherits priority but blocks on $A$ (held by $\tau_1$). Neither can progress. Inheritance changes priorities, not the cyclic dependency, so a consistent global **lock ordering** or a ceiling protocol is needed.

### Priority Ceiling Protocol (PCP, Original Ceiling Protocol)

#### Ceilings

Each resource $r$ is assigned a static ceiling:

$$\text{ceil}(r) = \max\{P_i : \tau_i \text{ uses } r\}$$

This requires knowing at design time which tasks use which resources, which is the price of the stronger guarantees.

#### Rules (Original PCP)

Let $\Pi^*$ be the highest ceiling among all resources currently locked by tasks other than the requester.

1. **Locking rule**: a task $\tau_i$ requesting a resource may lock it only if $P_i > \Pi^*$ (its priority is strictly higher than the system ceiling), **or** $\tau_i$ itself holds the resource whose ceiling equals $\Pi^*$. Otherwise it blocks.
2. **Inheritance**: when $\tau_i$ blocks a higher-priority task, $\tau_i$ inherits that task's priority (as in PIP).
3. Scheduling is fixed-priority preemptive on active priorities.

Note that the locking rule can deny a request **even when the requested resource is free**. This "avoidance blocking" is what prevents chained blocking and deadlock: a task is stopped *before* it takes a lock that could lead to a later conflict.

#### Properties

| Property | Result under PCP |
| --- | --- |
| **Maximum blocking** | A task is blocked for **at most the duration of one critical section** of a lower-priority task |
| **Chained blocking** | Prevented |
| **Deadlock** | Prevented (for tasks that obey the protocol, with all resource usage known and ceilings assigned correctly) |
| **Analysis** | $B_i$ is the longest critical section among lower-priority tasks on resources whose ceiling is $\ge P_i$ |

$$B_i = \max_{k \in lp(i)}\ \max_{r:\ \text{ceil}(r) \ge P_i}\ cs(k, r)$$

#### Example: Chained Blocking Avoided

Continue the earlier scenario. Both $S_1$ and $S_2$ have ceiling $P_H$ (since $\tau_H$ uses both). When $\tau_{L1}$ locks $S_1$, the system ceiling becomes $P_H$. If $\tau_{L2}$ then tries to lock $S_2$, its priority does not exceed the system ceiling, so **it is blocked** and never acquires $S_2$. When $\tau_H$ arrives, only one lower-priority task (the holder of $S_1$) can be in a critical section, and $\tau_H$ is blocked once at most.

### Immediate Ceiling Protocol (ICPP / Highest Locker)

#### Rules

1. Each resource has a static ceiling $\text{ceil}(r)$, as above.
2. When a task locks a resource, its **active priority is immediately raised to $\text{ceil}(r)$**.
3. When it unlocks, the priority returns to the previous value (base priority, or the ceiling of any resource it still holds).
4. Scheduling is fixed-priority preemptive on active priorities.

#### Behavior

Because the holder runs at the ceiling, any task that could ever contend for the resource has priority no greater than the holder's. It cannot preempt the holder, so **a task never blocks while trying to acquire a lock** on a single-processor system: by the time it runs, the resource is free. Blocking happens at *release* time instead, when a higher-priority task must wait for the low-priority task running at the ceiling to leave its critical section.

| Property | Result under ICPP |
| --- | --- |
| **Maximum blocking** | At most one critical section (same bound as PCP) |
| **Deadlock** | Prevented on a single processor (for correctly assigned ceilings) |
| **Chained blocking** | Prevented |
| **Implementation** | Very simple: no wait queues or transitive inheritance chains are needed on a single core |
| **Context switches** | Fewer than PIP or original PCP: a task blocks at most once, before it starts running |
| **Cost** | A task's priority is raised even when no contention occurs, so medium-priority tasks may be delayed unnecessarily (a form of pessimism) |

ICPP is defined in the **OSEK/VDX** and **AUTOSAR OS** specifications (resources with ceiling priorities) and in the **Ada** (`Ceiling_Locking` policy) and **Real-Time Specification for Java** runtimes. POSIX exposes the concept as `PTHREAD_PRIO_PROTECT`.

#### Comparison of Same Scenario Under ICPP

Task $\tau_L$ locks $S$ and immediately runs at $\text{ceil}(S) = P_H$. $\tau_H$ cannot preempt $\tau_L$ while it is in its critical section (equal priority is resolved by FIFO within the priority level), and $\tau_M$ cannot preempt it either. $\tau_L$ leaves the critical section, its priority drops, and $\tau_H$ runs. In this variant $\tau_H$ is delayed at *release* time instead of blocking at *lock* time.

### Stack Resource Policy (SRP) Overview

The **Stack Resource Policy** (Baker, 1991) generalizes the immediate ceiling idea to **dynamic-priority** scheduling such as EDF and adds a property useful for embedded systems: all tasks can share **a single run-time stack**, because a job never blocks after it starts executing.

- Each task has a static **preemption level** $\pi_i$ (for EDF, tasks with shorter relative deadlines get higher levels).
- Each resource has a ceiling equal to the highest preemption level of any task that uses it, adjusted by the number of units currently available.
- A released job is not allowed to **start** executing until its preemption level exceeds the current system ceiling, and it will then never block.

SRP provides the same single-critical-section blocking bound as PCP, prevents deadlock, and works for both fixed priority and EDF. For fixed-priority scheduling with priority as the preemption level, SRP behaves like the immediate ceiling protocol.

### Comparison of Protocols

| Aspect | No protocol | Priority Inheritance (PIP) | Original PCP | Immediate Ceiling (ICPP) | SRP |
| --- | --- | --- | --- | --- | --- |
| **Unbounded inversion** | Yes | No | No | No | No |
| **Max blocking** | Unbounded | One critical section per lower-priority task or per resource (chained) | One critical section | One critical section | One critical section |
| **Chained blocking** | Yes | Yes | No | No | No |
| **Deadlock prevention** | No | No | Yes | Yes (single processor) | Yes |
| **Needs static resource knowledge** | No | No (but needed for analysis) | Yes (ceilings) | Yes (ceilings) | Yes (ceilings, preemption levels) |
| **Run-time complexity** | None | Moderate: transitive chains | High: system ceiling tracking | Low: priority change on lock and unlock | Low |
| **Blocking occurs** | On lock | On lock | On lock (including avoidance) | On release, before the task starts | Before the job starts |
| **Avoids unnecessary priority boost** | n/a | Yes: only boosts under contention | Mostly | No: always boosts | No |
| **Dynamic priority (EDF) support** | n/a | Limited | Limited | No | Yes |
| **Typical availability** | Any | POSIX `PTHREAD_PRIO_INHERIT`, FreeRTOS mutexes, Linux `rt_mutex`, VxWorks, QNX, Zephyr mutexes | Rarely provided as such | POSIX `PTHREAD_PRIO_PROTECT`, OSEK/AUTOSAR, Ada, RTSJ | Research, some RTOS variants |

### Blocking Analysis in Response-Time Analysis

The protocol result feeds directly into fixed-priority response-time analysis:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

Solve by fixed-point iteration starting from $R_i^{(0)} = C_i + B_i$.

**Worked Example**

| Task | Priority | $C$ (ms) | $T=D$ (ms) | Resources used (critical section, ms) |
| --- | --- | --- | --- | --- |
| Current loop | 1 (highest) | 0.05 | 0.5 | $M$ (0.01) |
| Velocity loop | 2 | 0.25 | 2 | $M$ (0.02) |
| Estimator | 3 | 2.0 | 10 | $M$ (0.03), $Q$ (0.05) |
| Logger | 4 (lowest) | 4.0 | 50 | $Q$ (0.20), $M$ (0.10) |

Ceilings: $\text{ceil}(M) = 1$ (used by tasks 1 to 4) and $\text{ceil}(Q) = 3$ (used by tasks 3 and 4).

**Blocking under PCP/ICPP** (longest critical section of a lower-priority task on a resource whose ceiling is $\ge$ the task's priority):

| Task | Lower-priority tasks | Relevant resources (ceiling $\ge P_i$) | $B_i$ |
| --- | --- | --- | --- |
| Current loop (1) | 2, 3, 4 | $M$ | $\max(0.02, 0.03, 0.10) = 0.10$ |
| Velocity loop (2) | 3, 4 | $M$ | $\max(0.03, 0.10) = 0.10$ |
| Estimator (3) | 4 | $M$ (ceiling 1 $\ge$ 3), $Q$ (ceiling 3 $\ge$ 3) | $\max(0.10, 0.20) = 0.20$ |
| Logger (4) | none | none | 0 |

The current loop's blocking is dominated by the logger's 0.10 ms critical section on $M$. Shortening that section (for example by copying data out under the lock and processing outside it) directly reduces the high-priority task's blocking.

**Response time of the velocity loop** ($C = 0.25$, $B = 0.10$, higher-priority: current loop $C = 0.05$, $T = 0.5$, assume $J=0$):

$$R^{(0)} = 0.25 + 0.10 = 0.35$$



$$R^{(1)} = 0.35 + \lceil 0.35/0.5 \rceil (0.05) = 0.35 + 0.05 = 0.40$$



$$R^{(2)} = 0.35 + \lceil 0.40/0.5 \rceil (0.05) = 0.40$$

$R = 0.40\ \text{ms} \le 2\ \text{ms}$, so the velocity loop is schedulable.

**Implementation: RTA with Protocol-Derived Blocking (Python)**

```python
import math
from dataclasses import dataclass, field

@dataclass
class Task:
    name: str
    prio: int              # larger number = higher priority
    C: float
    T: float
    D: float = None
    J: float = 0.0
    cs: dict = field(default_factory=dict)   # resource -> critical section WCET
    def __post_init__(self):
        if self.D is None:
            self.D = self.T

def ceilings(tasks):
    ceil = {}
    for t in tasks:
        for r in t.cs:
            ceil[r] = max(ceil.get(r, 0), t.prio)
    return ceil

def blocking_ceiling(tasks, i_task):
    """Blocking under PCP / immediate ceiling: longest critical section of a
    lower-priority task on a resource whose ceiling >= priority of i_task."""
    ceil = ceilings(tasks)
    B = 0.0
    for k in tasks:
        if k.prio < i_task.prio:
            for r, length in k.cs.items():
                if ceil[r] >= i_task.prio:
                    B = max(B, length)
    return B

def response_time(tasks, i_task, B, max_iter=100000):
    hp = [t for t in tasks if t.prio > i_task.prio]
    R = i_task.C + B
    for _ in range(max_iter):
        R_next = i_task.C + B + sum(math.ceil((R + h.J) / h.T) * h.C for h in hp)
        if abs(R_next - R) < 1e-12:
            return R_next
        if R_next + i_task.J > i_task.D:
            return R_next
        R = R_next
    return float("inf")

tasks = [
    Task("current",  4, 0.05, 0.5,  cs={"M": 0.01}),
    Task("velocity", 3, 0.25, 2.0,  cs={"M": 0.02}),
    Task("estimator",2, 2.0, 10.0,  cs={"M": 0.03, "Q": 0.05}),
    Task("logger",   1, 4.0, 50.0,  cs={"Q": 0.20, "M": 0.10}),
]

for t in sorted(tasks, key=lambda x: -x.prio):
    B = blocking_ceiling(tasks, t)
    R = response_time(tasks, t, B)
    print(f"{t.name:10s} B={B:5.3f}  R={R:6.3f}  D={t.D:5.1f}  {'OK' if R + t.J <= t.D else 'MISS'}")
```

Here larger `prio` values mean higher priority, so the current loop has `prio = 4`. When the iteration stops early on a deadline exceedance, the printed $R$ is the first iterate above the deadline, which signals unschedulability without giving the true response time.

### Implementation in Real Systems

#### POSIX: Protocol Selection on Mutexes

POSIX exposes three mutex protocols through `pthread_mutexattr_setprotocol`:

| Constant | Behavior |
| --- | --- |
| `PTHREAD_PRIO_NONE` | No priority adjustment, so unbounded inversion is possible |
| `PTHREAD_PRIO_INHERIT` | Priority inheritance |
| `PTHREAD_PRIO_PROTECT` | Priority ceiling (immediate ceiling), with the ceiling set through `pthread_mutexattr_setprioceiling` |

```c
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>

static pthread_mutex_t inherit_lock;
static pthread_mutex_t ceiling_lock;

int init_inherit_mutex(void)
{
    pthread_mutexattr_t attr;
    int rc = pthread_mutexattr_init(&attr);
    if (rc) return rc;
    rc = pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
    if (rc == 0) rc = pthread_mutex_init(&inherit_lock, &attr);
    pthread_mutexattr_destroy(&attr);
    return rc;
}

int init_ceiling_mutex(int ceiling_priority)
{
    pthread_mutexattr_t attr;
    int rc = pthread_mutexattr_init(&attr);
    if (rc) return rc;
    rc = pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_PROTECT);
    if (rc == 0) rc = pthread_mutexattr_setprioceiling(&attr, ceiling_priority);
    if (rc == 0) rc = pthread_mutex_init(&ceiling_lock, &attr);
    pthread_mutexattr_destroy(&attr);
    return rc;
}

/* The ceiling must be >= the highest SCHED_FIFO priority of any thread that
   locks this mutex, or pthread_mutex_lock returns EINVAL for that thread. */
```

Support for `PTHREAD_PRIO_PROTECT` is optional in POSIX and varies by platform, so check the return code and the platform documentation [Unverified: availability on a given Linux libc and kernel combination]. On Linux, priority inheritance for POSIX mutexes is implemented with `rt_mutex`/futex PI (`FUTEX_LOCK_PI`) and applies to `SCHED_FIFO`, `SCHED_RR`, and `SCHED_DEADLINE` threads to varying degrees; behavior with `SCHED_DEADLINE` differs from fixed-priority inheritance and should be verified for the kernel version in use.

#### FreeRTOS

FreeRTOS mutexes (`xSemaphoreCreateMutex`) implement **priority inheritance**. Binary semaphores do **not** have inheritance, which is a frequent source of unintended inversion when a binary semaphore is used as a lock.

```c
#include "FreeRTOS.h"
#include "semphr.h"

static SemaphoreHandle_t bus_mutex;

void app_init(void)
{
    bus_mutex = xSemaphoreCreateMutex();   /* priority inheritance enabled */
    configASSERT(bus_mutex != NULL);
}

void write_bus(const uint8_t *buf, size_t len)
{
    if (xSemaphoreTake(bus_mutex, pdMS_TO_TICKS(5)) == pdTRUE) {   /* bounded wait */
        spi_transfer(buf, len);            /* keep the critical section short */
        xSemaphoreGive(bus_mutex);
    } else {
        report_lock_timeout();             /* defined handling for failure */
    }
}
```

FreeRTOS inheritance is a simple form: the holder inherits the priority of the highest-priority waiter, and the implementation has limitations with respect to full transitive chains and multiple held mutexes [Unverified: check the current kernel documentation for the exact behavior in the version in use]. A mutex must not be taken from an ISR. The use of `configUSE_MUTEXES` and `configUSE_RECURSIVE_MUTEXES` controls availability.

#### Zephyr

Zephyr `k_mutex` implements priority inheritance: the owning thread's priority is raised to that of the highest-priority waiter while it holds the mutex. Zephyr semaphores do not provide inheritance.

```c
#include <zephyr/kernel.h>

K_MUTEX_DEFINE(sensor_mutex);

void update_sensor_data(void)
{
    if (k_mutex_lock(&sensor_mutex, K_MSEC(2)) == 0) {
        /* short critical section */
        k_mutex_unlock(&sensor_mutex);
    } else {
        /* timeout: handle the error path */
    }
}
```

#### OSEK/AUTOSAR OS Resources (Immediate Ceiling)

In OSEK/AUTOSAR, resources are configured with ceiling priorities generated from the application configuration (the OIL or ARXML file), and `GetResource`/`ReleaseResource` raise and lower the task's priority.

```c
#include "Os.h"

TASK(ControlTask)
{
    GetResource(ResShared);       /* priority raised to ceiling of ResShared */
    update_shared_state();        /* critical section */
    ReleaseResource(ResShared);   /* priority restored */
    TerminateTask();
}
```

Because the ceiling is computed by the configuration tooling from the declared task-resource usage, a task that uses a resource without declaring it can violate the assumptions. Follow the configuration and static checks provided by the toolchain.

#### Linux `PREEMPT_RT`

Under `PREEMPT_RT`, kernel spinlocks that would otherwise disable preemption become `rt_mutex` objects with priority inheritance, and most interrupt handlers run as schedulable threads. In user space, use `PTHREAD_PRIO_INHERIT` mutexes for shared state between real-time threads, and avoid ordinary futex-based locks without PI in real-time paths.

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>

static void *rt_thread(void *arg)
{
    (void) arg;
    /* real-time work using inheritance-enabled mutexes */
    return NULL;
}

int main(void)
{
    mlockall(MCL_CURRENT | MCL_FUTURE);            /* avoid page faults */

    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);

    struct sched_param sp;
    memset(&sp, 0, sizeof sp);
    sp.sched_priority = 80;
    pthread_attr_setschedparam(&attr, &sp);

    pthread_t th;
    int rc = pthread_create(&th, &attr, rt_thread, NULL);
    if (rc) { fprintf(stderr, "pthread_create failed: %d\n", rc); return 1; }
    pthread_join(th, NULL);
    return 0;
}
```

#### Ada Ceiling Locking

Ada protected objects with `pragma Locking_Policy(Ceiling_Locking)` implement the immediate ceiling protocol, with the ceiling given by `pragma Priority` on the protected type.

```ada
protected type Shared_Buffer with Priority => 90 is
   procedure Put (Item : in Sample);
   function  Get return Sample;
private
   Data : Sample;
end Shared_Buffer;
```

The ceiling (90 here) must be at least the highest priority of any task that calls the object, and a call from a task with higher priority raises `Program_Error`.

### ROS 2 and Robotics Software Considerations

- **Executors and callbacks**: a single-threaded ROS 2 executor serializes callbacks, so a low-priority-callback that takes a long time delays all others, a form of inversion at the executor level that mutex protocols do not fix. Multi-threaded executors and callback groups allow separation, and real-time-oriented executor designs are an active area [Inference: behavior depends on the ROS 2 distribution and executor used].
- **Shared state between a control thread and non-real-time threads**: protect with a priority-inheritance mutex only if the non-real-time thread's critical section is short and bounded, or, preferably, avoid locks entirely using lock-free single-producer/single-consumer buffers or the "realtime tools" style non-blocking patterns.
- **DDS and middleware threads**: internal locks inside middleware may not use priority inheritance, so real-time threads should not call into them directly on the hard path.
- **Memory allocation**: `malloc` internally takes locks. A high-priority thread calling the allocator can be blocked by a low-priority thread that holds the allocator lock, so allocation is avoided in real-time paths.
- **Logging**: a high-priority task that writes to a logger protected by a plain lock inherits the logger's worst-case latency, including disk or network I/O. Use a lock-free log queue drained by a low-priority thread.

**Example: Lock-Free Alternative Eliminating the Inversion Source (C11, SPSC Ring Buffer)**

```c
#include <stdatomic.h>
#include <stdbool.h>
#include <stddef.h>

#define RB_SIZE 64   /* power of two */

typedef struct {
    float data[RB_SIZE];
    _Atomic size_t head;   /* written only by the producer */
    _Atomic size_t tail;   /* written only by the consumer */
} spsc_rb_t;

static inline bool rb_push(spsc_rb_t *rb, float v)
{
    size_t h = atomic_load_explicit(&rb->head, memory_order_relaxed);
    size_t t = atomic_load_explicit(&rb->tail, memory_order_acquire);
    if (((h + 1) & (RB_SIZE - 1)) == t) return false;   /* full: drop, never block */
    rb->data[h] = v;
    atomic_store_explicit(&rb->head, (h + 1) & (RB_SIZE - 1), memory_order_release);
    return true;
}

static inline bool rb_pop(spsc_rb_t *rb, float *out)
{
    size_t t = atomic_load_explicit(&rb->tail, memory_order_relaxed);
    size_t h = atomic_load_explicit(&rb->head, memory_order_acquire);
    if (t == h) return false;
    *out = rb->data[t];
    atomic_store_explicit(&rb->tail, (t + 1) & (RB_SIZE - 1), memory_order_release);
    return true;
}
```

This structure is valid only for exactly one producer and one consumer. With no lock to hold, there is no priority inversion between the two sides. A full buffer drops the item instead of blocking the producer.

### Simulating Inversion and Protocols

A small discrete-time simulator helps illustrate how each protocol changes the schedule. The following models three tasks and one mutex under three policies: none, inheritance, and immediate ceiling.

```python
def simulate(policy, horizon=30):
    """
    Tasks (higher number = higher priority):
      L (prio 1): released t=0, work: 2 units, lock S in first 2 units (whole body)
      M (prio 2): released t=2, work: 4 units, no lock
      H (prio 3): released t=1, work: 1 unit before lock, then needs S for 1 unit
    Units of time are discrete; one unit runs per step. Returns (timeline, H_finish).
    """
    S_owner = None
    jobs = {
        "L": dict(base=1, rel=0, steps=[("cs", 2)], done=0, name="L"),
        "M": dict(base=2, rel=2, steps=[("run", 4)], done=0, name="M"),
        "H": dict(base=3, rel=1, steps=[("run", 1), ("cs", 1)], done=0, name="H"),
    }
    for j in jobs.values():
        j["remaining"] = [[k, n] for (k, n) in j["steps"]]
        j["finish"] = None
    timeline = []

    def active_prio(j):
        p = j["base"]
        if policy == "inherit" and S_owner == j["name"]:
            waiters = [w for w in jobs.values()
                       if w["remaining"] and w["remaining"][0][0] == "cs"
                       and w["name"] != S_owner and w["rel"] <= t and w["finish"] is None
                       and w["remaining"][0][0] == "cs" and _blocked(w)]
            for w in waiters:
                p = max(p, w["base"])
        if policy == "ceiling" and S_owner == j["name"]:
            p = max(p, 3)                  # ceiling(S) = priority of H
        return p

    def _blocked(w):
        return S_owner is not None and S_owner != w["name"]

    for t in range(horizon):
        ready = [j for j in jobs.values() if j["rel"] <= t and j["remaining"]]
        # a job whose next step needs S while another holds it cannot run
        runnable = [j for j in ready
                    if not (j["remaining"][0][0] == "cs" and S_owner not in (None, j["name"]))]
        if not runnable:
            timeline.append("-")
            continue
        j = max(runnable, key=active_prio)
        kind = j["remaining"][0][0]
        if kind == "cs" and S_owner is None:
            S_owner = j["name"]
        timeline.append(j["name"])
        j["remaining"][0][1] -= 1
        if j["remaining"][0][1] == 0:
            if kind == "cs":
                S_owner = None
            j["remaining"].pop(0)
            if not j["remaining"]:
                j["finish"] = t + 1
    return "".join(timeline), jobs["H"]["finish"]

for pol in ("none", "inherit", "ceiling"):
    tl, hf = simulate(pol)
    print(f"{pol:8s}: {tl}   H finishes at t={hf}")
```

This simulator is a teaching aid with simplified semantics: single lock, whole-job critical sections, unit time steps, no overhead, and simplified inheritance and ceiling handling. It illustrates the qualitative ordering of outcomes and is not a substitute for analysis or on-target tracing. Run it and inspect the timeline strings to compare how long $\tau_H$ waits under each policy.

### Choosing a Protocol

```mermaid
flowchart TD
    A[Shared resource between tasks of different priority?] -->|No| B[No protocol needed]
    A -->|Yes| C{Can the lock be avoided?}
    C -->|Yes| D[Use lock-free SPSC buffer, double buffering, or message passing]
    C -->|No| E{Are all users and ceilings known at design time?}
    E -->|Yes| F{Single core, and RTOS supports ceilings?}
    F -->|Yes| G[Immediate ceiling: POSIX PRIO_PROTECT, OSEK/AUTOSAR, Ada]
    F -->|No| H[Priority inheritance plus consistent lock ordering]
    E -->|No| H
    G --> I[Compute B_i: one critical section]
    H --> J[Compute B_i: chained blocking bound]
    I --> K[Feed B_i into response-time analysis]
    J --> K
    K --> L[Keep critical sections short and bounded]
```

**Decision guidance**

| Situation | Suggested approach |
| --- | --- |
| Hard real-time, single core, static configuration, certification needed | Immediate ceiling protocol, with ceilings derived from a verified resource-usage table |
| General-purpose RTOS or Linux with dynamic resources | Priority inheritance mutexes plus documented lock ordering |
| Dynamic-priority (EDF) scheduling | Stack Resource Policy or the mechanisms supplied by the kernel (Linux `SCHED_DEADLINE` has limited PI semantics [Unverified: check current kernel behavior]) |
| High-priority task sharing data with a slow non-real-time task | Lock-free buffer or double buffering, avoiding the lock entirely |
| Data shared between an ISR and a task | Short interrupt-disable region or lock-free structure, since mutexes cannot be taken in ISRs |
| Multicore | Protocols designed for multiprocessors (MPCP, MSRP, FMLP, OMIP) or partition so that shared resources are local to one core |

### Multiprocessor Considerations

The protocols above are uniprocessor results. On multiprocessors, a lock holder may be running on another core, and raising its priority does not help if it is already running. Additional issues include remote blocking (a task spinning or suspending while a task on another core holds the lock), non-preemptive spin locks, and priority inheritance across cores.

| Protocol family | Idea |
| --- | --- |
| **MPCP** (Multiprocessor Priority Ceiling Protocol) | Global resources are accessed at a boosted priority above all local tasks, suspended waiters |
| **MSRP** (Multiprocessor Stack Resource Policy) | Non-preemptive spinning for global resources, SRP locally |
| **FMLP** (Flexible Multiprocessor Locking Protocol) | Mixes spinning and suspension by critical-section length, with FIFO queues |
| **OMIP** (O(m) Independence-Preserving Protocol) | Bounds blocking by a term proportional to core count |
| **Partitioning to avoid global resources** | Place all users of a resource on the same core so that uniprocessor protocols apply |

[Inference] Design practice for hard real-time multicore systems often minimizes cross-core locking entirely, using per-core data ownership and message passing.

### Detection and Debugging

| Technique | Purpose |
| --- | --- |
| **Kernel tracing** (Tracealyzer, SEGGER SystemView, `ftrace`, `trace-cmd`, LTTng) | Visualize preemptions, lock acquisition, and inheritance events |
| **`lockdep` and `rt_mutex` debugging in Linux** | Detect lock-order inversions and circular dependencies |
| **GPIO toggling around critical sections** | Measure real critical-section lengths with a logic analyzer |
| **Lock statistics in the RTOS** | Track maximum hold time and contention counts |
| **Watchdog with supervised heartbeat** | Detect a stalled high-priority task, as in the Pathfinder failure |
| **`cyclictest` with a competing lock workload** | Reveal latency caused by inversion under load |
| **Static analysis** | Flag unlocked shared access, inconsistent lock ordering, and locks taken in ISRs |

**Example: Instrumented Lock Wrapper to Measure Hold Times (C)**

```c
#include <stdint.h>
#include <pthread.h>

extern uint64_t now_ns(void);      /* monotonic clock */

typedef struct {
    pthread_mutex_t m;
    uint64_t max_hold_ns;
    uint64_t max_wait_ns;
    uint64_t acquire_ts;
} timed_lock_t;

void timed_lock(timed_lock_t *l)
{
    uint64_t t0 = now_ns();
    pthread_mutex_lock(&l->m);
    uint64_t t1 = now_ns();
    if (t1 - t0 > l->max_wait_ns) l->max_wait_ns = t1 - t0;
    l->acquire_ts = t1;
}

void timed_unlock(timed_lock_t *l)
{
    uint64_t hold = now_ns() - l->acquire_ts;
    if (hold > l->max_hold_ns) l->max_hold_ns = hold;   /* written under the lock */
    pthread_mutex_unlock(&l->m);
}
```

`max_hold_ns` (the measured critical-section length) provides the $cs(k,r)$ values for blocking analysis, and `max_wait_ns` shows the blocking actually experienced. If the observed wait exceeds the analytical $B_i$, the model is missing something (an unmodeled lock, a nested section, or an interrupt).

### Design Guidelines

- **Minimize shared state** between tasks of different priority, and prefer message passing, ownership transfer, or lock-free structures.
- **Keep critical sections short and bounded**: copy data under the lock, compute outside it. Blocking is proportional to the longest critical section.
- **Never block while holding a lock**: no I/O, no `sleep`, no waiting on another lock without a documented order, and no calls into unbounded library functions.
- **Use a global lock ordering** when tasks may hold more than one lock, and document it.
- **Never use plain binary semaphores as mutexes** on RTOSes where they lack inheritance.
- **Avoid nested locking** where possible, since nesting complicates blocking bounds.
- **Do not take mutexes in ISRs**, and design ISR-to-task communication with queues or notifications.
- **Use timeouts** on lock acquisition in hard paths, with a defined error response.
- **Assign ceilings from verified usage tables**, and regenerate them when a new task uses an existing resource.
- **Do not fix inversion by raising task priorities arbitrarily**, since this hides the issue and can create new ones.
- **Include $B_i$ in schedulability analysis** for every task and re-run the analysis when critical sections change.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using a binary semaphore as a mutex on an RTOS without inheritance | Unbounded priority inversion | Use the RTOS mutex type with inheritance or ceilings |
| Assuming inheritance prevents deadlock | Circular waits still occur | Consistent lock ordering or ceiling protocols |
| Wrong ceiling (lower than the highest user) | Protocol guarantees lost, possible errors at runtime | Derive ceilings automatically from the usage table |
| Long critical sections | Large $B_i$ for high-priority tasks | Shorten sections, copy-out patterns, lock-free designs |
| Holding a lock across a blocking call or I/O | Unbounded blocking | Release before blocking, or restructure |
| Ignoring push-through blocking on medium-priority tasks | Underestimated response times | Include inheritance-induced blocking in $B_i$ for every affected task |
| Locks shared between hard and soft tasks with no protocol | Missed hard deadlines under load | Ceilings or lock-free channels |
| Calling middleware or allocator from real-time threads | Hidden locks with no inheritance | Pre-allocate, avoid middleware in the hard path |
| Taking a mutex from an ISR | Undefined behavior or deadlock | Use ISR-safe primitives |
| Applying uniprocessor results on multicore | Invalid blocking bound | Use multiprocessor locking protocols or partition |
| Relying on inheritance while using timed lock waits that fail silently | Undetected timeouts | Check return values and handle failure |
| Not testing under contention | Latent inversion found in the field | Stress tests with competing priorities and long-duration soak |

Behavior of locking, inheritance, and scheduling varies by RTOS or kernel version, platform, and configuration, so all conclusions should be validated on the target system.

**Conclusion**

Priority inversion turns a correct fixed-priority design into one that can miss hard deadlines, because a high-priority task can be delayed indefinitely by tasks unrelated to its shared resource. Priority inheritance bounds the delay by letting the lock holder run at the priority of its highest-priority waiter, but it allows chained blocking and does not prevent deadlock. Priority ceiling protocols, in both the original and the immediate variants, bound blocking to a single critical section and prevent deadlock, at the cost of requiring static knowledge of resource usage and, for the immediate variant, boosting priority even without contention. The Stack Resource Policy extends the ceiling idea to EDF and enables a shared stack. Whichever protocol is chosen, the practical goals are the same: keep critical sections short and bounded, avoid sharing locks between hard and soft tasks where possible, include the resulting blocking term in response-time analysis, and verify by tracing under contention on the target hardware.

**Related Topics**

- Stack Resource Policy (SRP) and preemption levels for EDF scheduling
- Response-time analysis with blocking, jitter, and arbitrary deadlines
- Multiprocessor locking protocols: MPCP, MSRP, FMLP, OMIP
- Linux `rt_mutex`, futex priority inheritance, and `PREEMPT_RT` locking internals
- Lock-free and wait-free data structures for real-time communication
- Priority inheritance in `SCHED_DEADLINE` and bandwidth inheritance (BWI)
- OSEK/AUTOSAR OS resource management and configuration
- Ada protected objects and the Ravenscar profile
- Real-time ROS 2 executors, callback groups, and lock-free messaging
- Deadlock detection, lock ordering, and `lockdep`
- Trace-based diagnosis of inversion (Tracealyzer, SystemView, `ftrace`)
- Mars Pathfinder case study and watchdog-based recovery design
## Priority Inversion and Resource Sharing Protocols


### Overview

In a real-time system, tasks rarely run in perfect isolation. Control loops, estimators, loggers, and drivers share data structures, buffers, peripherals, and bus access, and these shared resources are protected by mutual exclusion (mutexes, semaphores, or disabled preemption). Mutual exclusion is necessary for correctness, but it interacts badly with priority-based scheduling. A high-priority task can be forced to wait for a low-priority task, and if the wait is not controlled, the delay can become **unbounded**, which invalidates any schedulability analysis.

This reference covers:

- the priority inversion problem and why it is dangerous;
- the Mars Pathfinder incident as a canonical case;
- the major resource sharing protocols (Non-Preemptive Critical Sections, Priority Inheritance, Priority Ceiling, Immediate Ceiling, Stack Resource Policy);
- blocking-time analysis and its integration into response time analysis;
- deadlock considerations;
- practical API usage in POSIX and RTOS environments;
- robotics design guidance, common pitfalls, and validation techniques.

**Key Points**

- **Bounded** priority inversion (a high-priority task waiting for one critical section of a lower-priority task) is unavoidable with mutual exclusion and acceptable if included in the analysis.
- **Unbounded** priority inversion (medium-priority tasks extending the wait indefinitely) is a design defect that resource sharing protocols exist to eliminate.
- Protocols differ in blocking bounds, deadlock behavior, implementation cost, and the amount of static information they require.
- The blocking term $B_i$ feeds directly into schedulability analysis, so the choice of protocol directly affects what can be proven.

---

### Background: Critical Sections and Blocking

A **critical section** is a code region that accesses a shared resource under mutual exclusion. A task that requests a locked resource is **blocked** until the holder releases it.

Terminology used throughout this reference:

| Term | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$, with tasks indexed so a smaller index means higher priority |
| $P_i$ | Base (assigned) priority of $\tau_i$ |
| $p_i(t)$ | Active (effective) priority of $\tau_i$ at time $t$, which may be raised above $P_i$ by a protocol |
| $R_k$ | A shared resource (here, a lock) |
| $cs_{i,k}$ | Duration of the longest critical section of $\tau_i$ on resource $R_k$ |
| $\mathrm{ceil}(R_k)$ | Priority ceiling: the highest base priority among all tasks that ever use $R_k$ |
| $B_i$ | Worst-case blocking time of $\tau_i$ caused by lower-priority tasks |

Blocking by a lower-priority task is sometimes necessary. The question is whether it is **bounded and short**.

---

### The Priority Inversion Problem

#### Classic three-task scenario

Consider three tasks $\tau_H$, $\tau_M$, $\tau_L$ (high, medium, low priority) where $\tau_H$ and $\tau_L$ share a mutex $R$.

1. $\tau_L$ starts running and locks $R$.
2. $\tau_H$ is released, preempts $\tau_L$, and attempts to lock $R$. It blocks, and $\tau_L$ resumes inside its critical section.
3. $\tau_M$ (which does not use $R$) is released. It has higher priority than $\tau_L$, so it preempts $\tau_L$.
4. While $\tau_M$ runs, $\tau_L$ cannot release $R$, so $\tau_H$ stays blocked. The effective order of execution is $\tau_M$ before $\tau_H$, which inverts the intended priorities.

The duration of the inversion is bounded only by how long $\tau_M$ (and any other medium-priority tasks) keep executing, which is not part of the design of $\tau_H$ at all.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" font-family="sans-serif">
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Unbounded Priority Inversion (svg_diagram)</text>
<g stroke="#eeeeee" stroke-width="1">
<line x1="80" y1="36" x2="80" y2="236" />
<line x1="140" y1="36" x2="140" y2="236" />
<line x1="200" y1="36" x2="200" y2="236" />
<line x1="260" y1="36" x2="260" y2="236" />
<line x1="320" y1="36" x2="320" y2="236" />
<line x1="380" y1="36" x2="380" y2="236" />
<line x1="440" y1="36" x2="440" y2="236" />
<line x1="500" y1="36" x2="500" y2="236" />
<line x1="560" y1="36" x2="560" y2="236" />
<line x1="620" y1="36" x2="620" y2="236" />
<line x1="680" y1="36" x2="680" y2="236" />
</g>
<g stroke="#cccccc" stroke-width="1">
<line x1="80" y1="92" x2="680" y2="92" />
<line x1="80" y1="152" x2="680" y2="152" />
<line x1="80" y1="212" x2="680" y2="212" />
</g>
<text x="10" y="76" font-size="13" font-weight="bold" fill="#222222">τH</text>
<text x="10" y="136" font-size="13" font-weight="bold" fill="#222222">τM</text>
<text x="10" y="196" font-size="13" font-weight="bold" fill="#222222">τL</text>
<g fill="#c05621">
<rect x="80" y="182" width="60" height="30" />
<rect x="200" y="182" width="60" height="30" />
</g>
<g fill="#2f855a">
<rect x="260" y="122" width="240" height="30" />
</g>
<g fill="#2b6cb0">
<rect x="500" y="62" width="60" height="30" />
</g>
<g fill="#fbd38d" stroke="#c05621" stroke-width="1">
<rect x="80" y="182" width="60" height="30" fill="none" />
</g>
<g fill="#e2e8f0" stroke="#718096" stroke-width="1" stroke-dasharray="4,3">
<rect x="200" y="62" width="300" height="30" />
</g>
<g font-size="12" fill="#ffffff" text-anchor="middle">
<text x="110" y="202">τL</text>
<text x="230" y="202">τL (CS)</text>
<text x="380" y="142">τM runs</text>
<text x="530" y="82">τH</text>
</g>
<text x="350" y="82" text-anchor="middle" font-size="12" fill="#4a5568">τH blocked</text>
<g stroke="#333333" stroke-width="1.5" fill="#333333">
<line x1="200" y1="60" x2="200" y2="42" /><polygon points="196,48 204,48 200,40" />
<line x1="260" y1="120" x2="260" y2="102" /><polygon points="256,108 264,108 260,100" />
<line x1="80" y1="180" x2="80" y2="162" /><polygon points="76,168 84,168 80,160" />
</g>
<text x="200" y="36" text-anchor="middle" font-size="10" fill="#555555">τH released, requests lock</text>
<text x="260" y="104" text-anchor="middle" font-size="10" fill="#555555" dy="-8">τM released</text>
<rect x="140" y="182" width="60" height="30" fill="#fbd38d" stroke="#c05621" stroke-width="1" />
<text x="170" y="202" text-anchor="middle" font-size="11" fill="#7b341e">locks R</text>
<g stroke="#c53030" stroke-width="2">
<line x1="200" y1="100" x2="500" y2="100" />
<line x1="200" y1="95" x2="200" y2="105" />
<line x1="500" y1="95" x2="500" y2="105" />
</g>
<text x="350" y="116" text-anchor="middle" font-size="12" fill="#c53030">Inversion: unbounded by τM</text>
<line x1="80" y1="236" x2="680" y2="236" stroke="#333333" stroke-width="1.5" />
<text x="360" y="262" text-anchor="middle" font-size="11" fill="#555555">Time to the right. Solid bars show execution; the dashed bar shows τH waiting for the lock held by τL.</text>
<text x="360" y="280" text-anchor="middle" font-size="11" fill="#555555">Illustrative timeline, not to scale.</text>
</svg>

#### Bounded versus unbounded inversion

- **Bounded inversion:** $\tau_H$ waits at most for the remainder of one critical section of $\tau_L$. The delay is part of $B_H$ and can be analyzed.
- **Unbounded inversion:** intervening medium-priority tasks extend the delay. There is no finite worst-case bound from the model, so schedulability cannot be proven.

#### Real-world case: Mars Pathfinder (1997)

The Mars Pathfinder lander experienced repeated system resets shortly after landing. The widely reported diagnosis (from the engineers' post-mortem accounts) was priority inversion: a low-priority meteorological data task held a mutex used by a high-priority bus management task, and medium-priority tasks starved the low-priority holder, so the bus management task missed its deadline and a watchdog reset the system. The fix was enabling the priority inheritance option on the mutex in the VxWorks RTOS, uploaded to the spacecraft remotely. [Inference: details of the account come from secondary post-mortem descriptions and may vary between sources, but the root cause and the remedy are consistently reported.]

---

### Protocol Taxonomy

| Protocol | Core idea | Blocking bound for $\tau_i$ | Deadlock-free | Needs static ceilings | Notes |
| --- | --- | --- | --- | --- | --- |
| None (plain mutex) | No priority adjustment | Unbounded | No | No | Unsafe for hard real-time |
| Non-Preemptive Critical Sections (NPCS) | Disable preemption inside critical sections | Longest critical section among lower-priority tasks | Yes | No | Simple, but blocks unrelated high-priority tasks |
| Priority Inheritance Protocol (PIP) | Holder inherits priority of the highest-priority task it blocks | At most one critical section per lower-priority task and per resource | No | No | Chained blocking possible |
| Priority Ceiling Protocol (PCP) | Lock grant depends on a system ceiling | At most one critical section of one lower-priority task | Yes | Yes | Avoidance blocking possible |
| Immediate Ceiling Protocol (ICPP / OCPP / "highest locker") | Raise priority to the resource ceiling on lock | Same as PCP | Yes | Yes | Simplest ceiling variant, widely supported |
| Stack Resource Policy (SRP) | Block at job start based on preemption levels | At most one critical section | Yes | Yes | Works with EDF and allows a single shared stack |

---

### Non-Preemptive Critical Sections

**Rule:** while a task is inside a critical section, preemption is disabled (or priority is raised to the maximum).

**Properties**

- Blocking of $\tau_i$ is bounded by the longest critical section of any lower-priority task, $B_i = \max_{k \in \mathrm{lp}(i)} cs_k$, regardless of whether $\tau_i$ uses the resource.
- No deadlock is possible because a task inside a critical section cannot be preempted by a task that wants another lock.
- No knowledge of which tasks use which resources is required.

**Drawbacks**

- It blocks even tasks that never touch the shared resource, which hurts the most urgent tasks (for example, a motor current loop).
- It is only practical when critical sections are very short, such as a few instructions protecting an index update.

**Typical use:** interrupt disabling or a spinlock around a very short update in a driver or kernel path.

---

### Priority Inheritance Protocol (PIP)

**Rule:** when a task $\tau_i$ blocks on a resource held by a lower-priority task $\tau_j$, then $\tau_j$ **inherits** the priority of $\tau_i$ for the remainder of its critical section. On release, it returns to its previous priority (or the highest inherited priority from other waiters).

Inheritance is **transitive**: if $\tau_j$ is itself blocked on a resource held by $\tau_k$, then $\tau_k$ inherits as well.

**Effect on the three-task scenario:** once $\tau_H$ blocks, $\tau_L$ runs at $\tau_H$'s priority, so $\tau_M$ can no longer preempt it. The inversion is limited to the remaining length of $\tau_L$'s critical section.

**Blocking bound (Sha, Rajkumar, Lehoczky, 1990).** A task $\tau_i$ can be blocked for at most the duration of one critical section for each lower-priority task that can block it, and for each resource... more precisely, at most $\min(n_l, n_s)$ critical sections, where $n_l$ is the number of lower-priority tasks that can block $\tau_i$ and $n_s$ is the number of distinct semaphores that can block $\tau_i$. A simple sufficient bound is

$$B_i \le \sum_{k \in \mathrm{lp}(i)} \max_{R_r \in \mathrm{res}(i,k)} cs_{k,r}$$

where $\mathrm{res}(i,k)$ is the set of resources that $\tau_k$ uses and that can block $\tau_i$ (directly or through inheritance).

**Drawbacks**

- **Chained blocking:** $\tau_H$ can be blocked once per resource it needs, one lower-priority task at a time, so blocking accumulates across several critical sections.
- **No deadlock prevention:** two tasks locking two resources in opposite order can still deadlock, and inheritance does not help.
- **Implementation complexity:** nested and transitive inheritance requires tracking the chain of waiters and restoring priorities correctly on unlock.

**Advantages**

- It requires no advance knowledge of which tasks use which resources (an online protocol), so it works with dynamic task sets.
- It is widely implemented, which makes it the usual default in general-purpose RTOSes and POSIX (`PTHREAD_PRIO_INHERIT`).

---

### Priority Ceiling Protocol (PCP)

#### Definitions

Each resource $R_k$ has a static **ceiling** $\mathrm{ceil}(R_k)$, the highest priority of any task that may lock it. At runtime, the **system ceiling** $\Pi(t)$ is the highest ceiling among resources currently locked.

#### Rules (original PCP, Sha, Rajkumar, Lehoczky, 1990)

1. **Lock grant:** a task $\tau_i$ requesting a resource is granted it only if $p_i(t) > \Pi(t)$ (its active priority is strictly higher than the system ceiling), **or** $\tau_i$ itself holds the resource that defines $\Pi(t)$.
2. **Inheritance:** if $\tau_i$ is denied, the task holding the lock that defines the current ceiling inherits $p_i(t)$.
3. **Release:** on unlock, the holder returns to its prior priority and the ceiling is recomputed.

**Properties**

- **Single blocking:** a task is blocked for at most the duration of **one** critical section of one lower-priority task, never a chain.
- **Deadlock-free:** the ceiling rule denies a lock whenever a deadlock cycle could form.
- **No transitive blocking.**

**Avoidance blocking.** A task can be blocked under PCP even if the resource it requests is free, because its priority is not above the system ceiling. This also means a task can be blocked by a resource it never uses (if a lower-priority task holds a resource whose ceiling is at or above the task's priority). It is the price paid for deadlock freedom and single blocking.

**Blocking bound**

$$B_i = \max_{k \in \mathrm{lp}(i)} \; \max_{r:\ \mathrm{ceil}(R_r) \ge P_i} cs_{k,r}$$

That is, the longest critical section of any lower-priority task on a resource whose ceiling is at least the priority of $\tau_i$.

#### Worked example

Three tasks and two resources (priority 1 is highest):

| Task | Priority | Uses |
| --- | --- | --- |
| $\tau_1$ | 1 | $R_A$ (2 ms) |
| $\tau_2$ | 2 | $R_B$ (3 ms) |
| $\tau_3$ | 3 | $R_A$ (4 ms), $R_B$ (5 ms), nested as $R_A$ then $R_B$ |

Ceilings: $\mathrm{ceil}(R_A) = 1$, $\mathrm{ceil}(R_B) = 2$.

Blocking bounds under PCP:

- $\tau_1$: lower-priority tasks $\tau_2$ and $\tau_3$. Critical sections on resources with ceiling $\ge$ priority 1: only $R_A$ (ceiling 1). $\tau_3$'s longest relevant section is the $R_A$ section (4 ms, which includes the nested $R_B$ access if nested inside). So $B_1 = 4$ ms.
- $\tau_2$: critical sections of lower-priority tasks on resources with ceiling $\ge$ priority 2: $R_A$ (ceiling 1) and $R_B$ (ceiling 2) by $\tau_3$. The longest is the outer $R_A$ section (4 ms) or $R_B$ section (5 ms) depending on how nesting is accounted for. Taking the outer section as spanning the nested one, $B_2 = 5$ ms (or the full nested duration if larger). [Inference: nested critical section accounting depends on whether durations are measured for the outermost section; measure the full outermost lock-held duration in practice.]
- $\tau_3$: no lower-priority tasks, so $B_3 = 0$.

---

### Immediate Ceiling Protocol (ICPP)

Also known as the **Highest Locker Protocol**, **Priority Protect** (POSIX), or **OSEK/AUTOSAR priority ceiling**.

**Rule:** when a task locks a resource, its priority is **immediately** raised to the ceiling of that resource. It returns to its previous priority on unlock.

**Why it works.** Because the holder already runs at the ceiling priority, no task that could contend for the resource can preempt it. Hence, a task is never blocked *on* a lock in the first place (on a single processor), because the resource is free whenever the task is able to run. Blocking occurs only at task start, as delay caused by a lower-priority task already inside a critical section.

**Properties**

- Same worst-case blocking bound as PCP (at most one critical section).
- Deadlock-free on a uniprocessor.
- Very simple to implement: no waiter tracking, no transitive chains, just a priority raise and restore.
- Fewer context switches than PCP or PIP, because a task never blocks mid-execution waiting for a lock.

**Drawbacks**

- It requires static ceiling information.
- A task may be delayed (at release) even when it does not use the resource, because the holder runs at the ceiling. This is the same "avoidance" effect as PCP, but it is paid up front.
- The ceiling must be computed correctly: if a task using the resource is omitted, the guarantee silently fails.

---

### Stack Resource Policy (SRP)

SRP (Baker, 1991) generalizes ceiling-based protocols to both fixed priority and EDF using **preemption levels** $\pi_i$. A preemption level is a static number such that $\tau_i$ can preempt $\tau_j$ only if $\pi_i > \pi_j$. For EDF, tasks with shorter relative deadlines get higher preemption levels.

**Rule:** a job is not allowed to **start** executing (it is not dispatched) until its priority is the highest among ready jobs **and** its preemption level is strictly higher than the **system ceiling** (the maximum, over currently locked resources, of the resource ceilings expressed in preemption levels). Once started, a job never blocks on a lock.

**Properties**

- Blocking is limited to one critical section, and deadlock is impossible.
- All jobs can **share a single run-time stack**, because a job that starts never suspends waiting for a resource. This reduces memory use in small embedded systems.
- It is the standard solution for **EDF** with shared resources, and the protocol behind the `SCHED_DEADLINE`-era and Ada deadline-floor discussions [Unverified: the exact correspondence between SRP and specific kernel or language mechanisms varies and should be checked against the documentation of the target system].

For fixed priorities, SRP behaves essentially like ICPP.

---

### Comparison of Blocking Behavior

```mermaid
flowchart TD
    A["High-priority task requests lock"] --> B{"Which protocol?"}
    B -->|Plain mutex| C["Holder keeps low priority<br/>Medium tasks can preempt<br/>Unbounded inversion"]
    B -->|PIP| D["Holder inherits requester priority<br/>Chained blocking possible<br/>Deadlock possible"]
    B -->|PCP| E["Grant only if priority above system ceiling<br/>Single blocking<br/>Deadlock-free"]
    B -->|ICPP| F["Holder raised to ceiling on lock<br/>Single blocking<br/>No mid-run lock waits"]
    B -->|SRP| G["Job may not start until ceiling allows<br/>Single blocking<br/>Shared stack, EDF-capable"]
```

---

### Integrating Blocking into Schedulability Analysis

The blocking term $B_i$ enters the fixed-priority response time recurrence as an additive delay:

$$R_i = C_i + B_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

solved by fixed-point iteration starting from $w^{(0)} = C_i + B_i$. The task is schedulable if $R_i \le D_i$.

**Utilization-based form (RM with blocking).** A sufficient test for tasks sorted by decreasing priority is, for each $i$:

$$\sum_{j=1}^{i} \frac{C_j}{T_j} + \frac{B_i}{T_i} \le i\left(2^{1/i} - 1\right)$$

**EDF with SRP.** A sufficient and standard test adds a blocking term to the processor-demand condition: for all $t$ (checked up to a finite bound),

$$B(t) + \mathrm{dbf}(t) \le t$$

where $B(t)$ is the longest critical section of a task whose relative deadline exceeds $t$ and whose resource ceiling is high enough to block jobs with deadlines within $t$.

#### Worked example: response time with ICPP blocking

Two high-rate tasks and one low-rate task share one resource (times in µs; priority 1 is highest):

| Task | $C$ | $T = D$ | Critical section on shared resource |
| --- | --- | --- | --- |
| $\tau_1$ (current loop) | 200 | 1000 | none |
| $\tau_2$ (joint control) | 300 | 2000 | 100 |
| $\tau_3$ (logger) | 2000 | 10000 | 600 |

Ceiling of the shared resource: the priority of $\tau_2$ (the highest user).

- $B_1$: $\tau_3$ holds the lock at ceiling priority $P_2$, which is **below** $P_1$, so $\tau_1$ can preempt it. $B_1 = 0$.
- $B_2 = 600$ µs (the logger's longest critical section).
- $B_3 = 0$.

Response times:

- $R_1 = 200$.
- $R_2$: $w^{(0)} = 300 + 600 = 900$, then $900 + \lceil 900/1000 \rceil \cdot 200 = 1100$, then $900 + \lceil 1100/1000 \rceil \cdot 200 = 1300$, then $900 + \lceil 1300/1000 \rceil \cdot 200 = 1300$. So $R_2 = 1300 \le 2000$.
- $R_3$: $w^{(0)} = 2000$, then $2000 + 200 + 300 = 2500$, then $2000 + \lceil 2500/1000 \rceil \cdot 200 + \lceil 2500/2000 \rceil \cdot 300 = 2000 + 600 + 600 = 3200$, then $2000 + \lceil 3200/1000 \rceil \cdot 200 + \lceil 3200/2000 \rceil \cdot 300 = 2000 + 800 + 600 = 3400$, then $2000 + 800 + 600 = 3400$. So $R_3 = 3400 \le 10000$.

All deadlines are met. The motor current loop is protected from the logger's critical section by the choice of ceiling, which is why ceilings should be computed from the *actual* user set rather than set to the maximum priority.

---

### Deadlock

Priority inheritance alone does not prevent deadlock. The classic cycle:

1. $\tau_A$ locks $R_1$, then requests $R_2$.
2. $\tau_B$ locks $R_2$, then requests $R_1$.

Both wait forever regardless of priorities. Ceiling protocols prevent this on a uniprocessor because the ceiling rule (or the immediate priority raise) means the second lock request can never find the lock held by a task that is waiting for the first.

Practical rules for any protocol:

- Define a **global lock acquisition order** and always acquire in that order.
- Keep critical sections **short** and avoid calling blocking operations (I/O, sleeping, unbounded loops, memory allocation) while holding a lock.
- Avoid nested locks where possible. If unavoidable, document the nesting in the blocking analysis.
- Use timeouts (`pthread_mutex_timedlock`) as a diagnostic safety net, not as a design mechanism.

---

### Practical Implementation

#### POSIX threads

Mutex protocol is selected through the mutex attribute:

```c
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>

static pthread_mutex_t g_lock;

static void check(int rc, const char *what) {
    if (rc != 0) {
        fprintf(stderr, "%s failed: %d\n", what, rc);
        exit(EXIT_FAILURE);
    }
}

void init_pi_mutex(void) {
    pthread_mutexattr_t attr;
    check(pthread_mutexattr_init(&attr), "attr_init");
    /* Priority inheritance */
    check(pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT), "setprotocol");
    check(pthread_mutex_init(&g_lock, &attr), "mutex_init");
    pthread_mutexattr_destroy(&attr);
}

void init_ceiling_mutex(int ceiling_priority) {
    pthread_mutexattr_t attr;
    check(pthread_mutexattr_init(&attr), "attr_init");
    /* Priority protect (immediate ceiling) */
    check(pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_PROTECT), "setprotocol");
    check(pthread_mutexattr_setprioceiling(&attr, ceiling_priority), "setprioceiling");
    check(pthread_mutex_init(&g_lock, &attr), "mutex_init");
    pthread_mutexattr_destroy(&attr);
}
```

Notes on behavior (may vary by platform and kernel version):

- `PTHREAD_PRIO_INHERIT` and `PTHREAD_PRIO_PROTECT` are optional POSIX features. Check that your platform defines them (`_POSIX_THREAD_PRIO_INHERIT`, `_POSIX_THREAD_PRIO_PROTECT`).
- On Linux, `PTHREAD_PRIO_INHERIT` is implemented through PI futexes. Support for `PTHREAD_PRIO_PROTECT` in the C library is [Unverified: it has historically been implemented in glibc on top of user-space priority changes and its behavior should be tested on the target distribution].
- Priority inheritance applies to threads under real-time scheduling policies (`SCHED_FIFO`, `SCHED_RR`). It has no effect on `SCHED_OTHER`.
- Condition variables used with a PI mutex require care: the wait/wake handoff must be tested for inversion paths. Prefer designs that avoid holding locks across waits.
- On **PREEMPT_RT** Linux, kernel spinlocks become sleeping locks with priority inheritance, which is a major reason PREEMPT_RT improves worst-case latency. In-kernel details vary by kernel version.

#### RTOS considerations

- **FreeRTOS:** mutexes (created with `xSemaphoreCreateMutex`) implement basic priority inheritance. Binary semaphores do **not** inherit priority, so they must not be used for mutual exclusion on shared data. Inheritance in FreeRTOS is simplified (single level of inheritance, with documented limitations for chained cases).
- **VxWorks:** mutex semaphores accept the `SEM_INVERSION_SAFE` option for priority inheritance (the Pathfinder fix).
- **Zephyr:** `k_mutex` implements priority inheritance.
- **OSEK/AUTOSAR OS:** resources use an immediate ceiling protocol, with ceilings configured statically in the OIL/configuration file.
- **RTEMS and others:** support selectable protocols (inheritance, ceiling, MrsP for multiprocessors) per semaphore.

**Key Points**

- Use real mutexes with an explicit protocol, never binary semaphores, for mutual exclusion in RTOSes.
- Always verify that the protocol attribute actually took effect: a default mutex created without an attribute often has **no** inheritance.

---

### Design Guidance for Robotics and Automation

1. **Prefer not sharing.** The best resource sharing protocol is no shared lock. Use single-writer designs, message passing, or lock-free structures for data exchanged between control loops.
2. **Use lock-free or wait-free structures between hard real-time and non-real-time code.** A triple buffer or single-producer single-consumer ring buffer lets a motor loop publish state to a logger without ever taking a lock, so the logger cannot block the loop. Memory ordering must be correct, and the data structure must be validated for the target architecture.
3. **Keep critical sections tiny and measured.** Copy data in and out under the lock, and do heavy computation outside it.
4. **Compute ceilings from the real user set.** Setting every ceiling to the maximum priority collapses the design into non-preemptive critical sections.
5. **Isolate the most urgent tasks.** Ensure the highest-priority control loops are not users of any resource also used by low-priority, long-section tasks, or account for the resulting $B_i$ explicitly.
6. **Watch hidden shared resources:** `malloc`/`free`, `printf` and logging, file systems, middleware queues, DDS and ROS 2 internals, and bus drivers contain locks that can cause inversion. Real-time code should avoid them or use preallocated, real-time-safe alternatives.
7. **Do not mix real-time and non-real-time scheduling classes** on a shared lock. Priority inheritance cannot lift a `SCHED_OTHER` holder above a real-time task in a meaningful, analyzable way [Inference: behavior depends on kernel scheduling class handling and should be verified for the target].
8. **Multicore:** the uniprocessor protocols above do not directly extend. Multiprocessor protocols (MPCP, MSRP, FMLP, MrsP, OMLP) handle remote blocking and spin versus suspend choices, and analysis becomes considerably more involved.

---

### Multiprocessor Notes

On multiprocessors, a task can be blocked by tasks running on **other cores**, and priority inheritance on one core does not directly constrain tasks on another. Representative approaches:

- **MPCP (Multiprocessor Priority Ceiling Protocol):** suspension-based, global resources have ceilings above all local tasks' priorities.
- **MSRP (Multiprocessor SRP):** spin-based, tasks busy-wait non-preemptively on global resources, with FIFO ordering.
- **FMLP, OMLP:** families with different trade-offs (spin versus suspend, short versus long resources, asymptotic blocking optimality in OMLP).
- **MrsP (Multiprocessor Resource Sharing Protocol):** spin-based with helping, using ceilings and allowing a preempted holder to be helped by waiting tasks.

Choosing among these depends on critical section lengths, core counts, and whether partitioned or global scheduling is used.

---

### Common Pitfalls

- Using a default mutex (no protocol attribute) and assuming inheritance is on.
- Using binary semaphores for mutual exclusion in an RTOS, which gives no inheritance.
- Forgetting a task when computing a ceiling, which silently breaks the single-blocking guarantee.
- Holding a lock across a blocking call (I/O, sleep, queue send with timeout), turning a short critical section into an unbounded one.
- Ignoring **avoidance blocking** under ceiling protocols when computing $B_i$ for tasks that do not use the resource.
- Counting only direct critical sections and missing **transitive** or nested blocking under PIP.
- Calling non-real-time-safe library functions (allocation, logging) inside a real-time thread, so an internal lock introduces inversion.
- Treating inheritance as a fix for deadlock.
- Setting ceilings too high "to be safe", which unnecessarily blocks the most urgent tasks.

---

### Detecting and Validating

1. **Static review:** list every shared resource, every task that uses it, and the longest critical section per task. Derive ceilings and $B_i$, then run response time analysis with those terms.
2. **Tracing:** use `ftrace`/`trace-cmd`, LTTng, or an RTOS trace tool (for example Percepio Tracealyzer or SEGGER SystemView) to visualize lock acquisition, priority changes, and preemptions, and look for a high-priority task waiting while a medium-priority task runs.
3. **Latency measurement:** use `cyclictest` and application-level timestamps on the target under realistic load. Observed maxima give a lower bound on the true worst case and should stay under the analytical bound.
4. **Stress and fault injection:** deliberately lengthen low-priority critical sections and add medium-priority load to confirm the bounded-blocking behavior.
5. **Lock debugging:** kernel lock-dependency validators (such as Linux `lockdep`) detect potential deadlock orderings during testing.
6. **Runtime monitors:** a watchdog or deadline monitor on the highest-priority tasks can detect inversion in the field, as it did on Pathfinder, but it is a safety net rather than a substitute for analysis.

---

### Choosing a Protocol

```mermaid
flowchart TD
    A["Shared resource between tasks of different priority"] --> B{"Can sharing be avoided?<br/>Single writer, lock-free buffer"}
    B -->|Yes| Z["Avoid the lock"]
    B -->|No| C{"Critical section only a few instructions?"}
    C -->|Yes| D["NPCS: spinlock or interrupt disable"]
    C -->|No| E{"Scheduler?"}
    E -->|EDF| F["SRP"]
    E -->|Fixed priority| G{"Task and resource sets static and known?"}
    G -->|Yes| H["ICPP / priority protect<br/>or PCP"]
    G -->|No| I["PIP<br/>plus lock-ordering discipline"]
    H --> J["Compute B_i and run response time analysis"]
    I --> J
    F --> J
    D --> J
```

---

**Conclusion**

Priority inversion turns mutual exclusion into a timing hazard: without a protocol, a high-priority task's wait is controlled by tasks that have nothing to do with the resource. Priority inheritance is an easy, online fix that bounds the inversion but can chain blocking and does not prevent deadlock. Ceiling protocols (PCP, ICPP) and the Stack Resource Policy require static knowledge but guarantee single blocking and, on a uniprocessor, freedom from deadlock. The resulting blocking term $B_i$ plugs directly into response time analysis, making the effect of every shared lock visible in the schedulability proof. In robotics, the strongest design is to avoid sharing across criticality boundaries, to use short, measured critical sections with an explicitly chosen protocol where sharing is unavoidable, and to confirm the analysis with on-target tracing.

**Related Topics**

- Response Time and Schedulability Analysis with blocking and jitter
- Lock-free and wait-free data structures for real-time communication (SPSC rings, triple buffers, seqlocks)
- PREEMPT_RT Linux: sleeping spinlocks, threaded interrupts, and futex priority inheritance
- Multiprocessor locking protocols (MPCP, MSRP, FMLP, OMLP, MrsP)
- Mixed-criticality systems and temporal isolation
- Constant Bandwidth Server and reservation-based scheduling
- Real-time memory management and allocator design
- Real-time-safe logging and tracing architectures
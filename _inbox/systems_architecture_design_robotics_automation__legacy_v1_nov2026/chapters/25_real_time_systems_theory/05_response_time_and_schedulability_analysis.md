## Response Time and Schedulability Analysis


### Overview

A real-time system is correct only if its results are produced both logically correctly and **on time**. In robotics and automation this covers motor current loops, state estimators, safety monitors, and fieldbus traffic. Whether every job of every task meets its deadline cannot be settled by testing alone, because tests only observe the interleavings that happened to occur. **Schedulability analysis** answers the question analytically, before deployment, by proving that under a stated task model and scheduling policy all deadlines are met. **Response time analysis (RTA)** is the most widely used exact technique for fixed-priority scheduling. It computes an upper bound on the worst-case response time of each task and compares it to the deadline.

This reference covers:

- the task model and terminology;
- utilization-based tests (fast but pessimistic);
- exact RTA for fixed-priority preemptive scheduling;
- extensions for blocking, jitter, overheads, arbitrary deadlines, and non-preemptive resources;
- priority assignment;
- EDF analysis through the processor demand criterion;
- a robotics case study and a reference implementation;
- practical validation.

**Key Points**

- Schedulability is a property of a *task set + scheduler + platform model*, not of code alone.
- Utilization tests are sufficient (not necessary) for fixed priorities. RTA is exact for the classical model and is the standard tool when utilization tests are inconclusive.
- Every analytical bound is only as good as its inputs (WCET, minimum inter-arrival times, blocking bounds, overhead model).
- Measurement gives a *lower* bound on the worst-case response time. Analysis gives an *upper* bound. Use both.

---

### Real-Time Task Model and Terminology

The classical **sporadic task model** describes each task $\tau_i$ by a small set of parameters.

| Symbol | Meaning |
| --- | --- |
| $C_i$ | Worst-case execution time (WCET): upper bound on CPU time of one job, running in isolation |
| $T_i$ | Period (periodic) or minimum inter-arrival time (sporadic) |
| $D_i$ | Relative deadline: a job released at time $r$ must finish by $r + D_i$ |
| $J_i$ | Release jitter: maximum delay between the nominal arrival and the moment the job becomes ready |
| $B_i$ | Worst-case blocking by lower-priority tasks (shared resources, non-preemptible sections) |
| $R_i$ | Worst-case response time: maximum time from arrival to completion over all jobs |
| $U_i = C_i / T_i$ | Utilization of task $i$ |
| $U = \sum_i U_i$ | Total utilization |
| $\mathrm{hp}(i)$ | Set of tasks with priority higher than $\tau_i$ |
| $\mathrm{lp}(i)$ | Set of tasks with priority lower than $\tau_i$ |
| $\mathrm{hep}(i)$ | $\mathrm{hp}(i) \cup \{\tau_i\}$ |

**Deadline classes**

- **Implicit deadlines:** $D_i = T_i$
- **Constrained deadlines:** $D_i \le T_i$
- **Arbitrary deadlines:** $D_i$ may exceed $T_i$, so several jobs of the same task can be active at once

**Core definitions**

- A task set is **schedulable** under an algorithm if every job of every task meets its deadline in every legal arrival pattern.
- A schedulability test is **sufficient** if "pass" implies schedulable. It is **necessary** if "fail" implies not schedulable. A test that is both is **exact**.
- A scheduling algorithm is **optimal** within a class if it schedules every task set that any algorithm in that class can schedule.
- The task set is **feasible** if some algorithm can schedule it.

---

### Scheduling Policies Under Analysis

**Fixed-priority preemptive scheduling (FPPS)** gives each task a static priority, and the highest-priority ready job always runs. Two common assignments:

- **Rate Monotonic (RM):** shorter period means higher priority. It is optimal among fixed-priority assignments for synchronous, implicit-deadline, independent, preemptive tasks on one processor.
- **Deadline Monotonic (DM):** shorter relative deadline means higher priority. It is optimal for the same setting with constrained deadlines.

**Earliest Deadline First (EDF)** is a dynamic-priority policy in which the job with the nearest absolute deadline runs first. On a uniprocessor with preemption it is optimal for independent sporadic tasks.

**Linux/RTOS mapping:** `SCHED_FIFO` and `SCHED_RR` correspond to FPPS (with round-robin among equals for `SCHED_RR`). `SCHED_DEADLINE` implements EDF with a Constant Bandwidth Server. Exact semantics, admission-control rules, and real-time throttling defaults vary by kernel version and configuration, so check the documentation for your target kernel.

---

### Utilization-Based Tests

These tests are O(n) and need only $C_i$ and $T_i$. They are useful as quick filters.

#### Liu and Layland bound (RM, implicit deadlines)

A set of $n$ tasks is schedulable under RM if

$$U \le n\left(2^{1/n} - 1\right)$$

The bound decreases with $n$ and converges to $\ln 2 \approx 0.693$:

| $n$ | 1 | 2 | 3 | 4 | 6 | 10 | $\infty$ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Bound | 1.000 | 0.828 | 0.780 | 0.757 | 0.735 | 0.718 | 0.693 |

The test is **sufficient only**. Many sets above the bound are schedulable. Task sets with harmonic periods (each period divides the next) are schedulable under RM up to $U \le 1$.

#### Hyperbolic bound (RM, implicit deadlines)

$$\prod_{i=1}^{n}\left(U_i + 1\right) \le 2$$

This is strictly less pessimistic than Liu and Layland, but still only sufficient.

#### EDF (implicit deadlines)

$$U \le 1$$

This is necessary and sufficient on a uniprocessor with preemption.

**Key Points**

- A failed utilization test is *inconclusive* for fixed priorities unless $U > 1$, which is a necessary-condition failure for any algorithm on one processor.
- When these tests are inconclusive, move to exact RTA.

---

### The Critical Instant

For FPPS with independent tasks, the worst response time of $\tau_i$ occurs for a job released at a **critical instant**: the moment when $\tau_i$ is released simultaneously with all higher-priority tasks, which then re-release as early as possible (each at its minimum inter-arrival time). This result (Liu and Layland, 1973) lets the analysis examine a single scenario instead of all arrival patterns.

With release jitter, blocking, or offsets the critical instant must be adapted, but the idea of bounding interference over a worst-case window remains.

---

### Response Time Analysis for Fixed Priorities

#### The recurrence

Consider an interval of length $w$ starting at the critical instant. Task $\tau_j \in \mathrm{hp}(i)$ releases at most $\lceil w / T_j \rceil$ jobs in that interval, each demanding $C_j$. The response time of $\tau_i$ is the smallest $w$ that satisfies:

$$R_i = C_i + B_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

This equation is solved by fixed-point iteration (Joseph and Pandya, 1986; Audsley et al., 1993):

$$w_i^{(0)} = C_i + B_i, \qquad w_i^{(k+1)} = C_i + B_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{w_i^{(k)}}{T_j} \right\rceil C_j$$

Properties of the iteration:

- The sequence is **monotonically non-decreasing** because the right side is a non-decreasing step function of $w$.
- If $w^{(k+1)} = w^{(k)}$, the smallest fixed point has been found, and $R_i = w^{(k)}$.
- If $w^{(k+1)}$ exceeds $D_i$ before convergence, stop: $\tau_i$ misses its deadline, so the set is unschedulable.
- The schedulability condition is $R_i \le D_i$ for all $i$.

For independent tasks, constrained deadlines, and valid WCETs, RTA is **exact**: it is both necessary and sufficient. When $B_i$ is only an upper bound, the test is sufficient under that bound.

#### Worked example: three tasks

Tasks listed in RM priority order (time in arbitrary units):

| Task | $C$ | $T = D$ | $U$ |
| --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | 0.250 |
| $\tau_2$ | 2 | 6 | 0.333 |
| $\tau_3$ | 3 | 12 | 0.250 |

Total $U \approx 0.833$.

- Liu and Layland bound for $n = 3$: 0.780. Since $0.833 > 0.780$, the test is inconclusive.
- Hyperbolic bound: $1.25 \times 1.333 \times 1.25 \approx 2.083 > 2$, also inconclusive.

Exact RTA:

- $R_1 = 1$.
- $R_2$: $w^{(0)} = 2$, then $2 + \lceil 2/4 \rceil \cdot 1 = 3$, then $2 + \lceil 3/4 \rceil \cdot 1 = 3$. So $R_2 = 3 \le 6$.
- $R_3$: iterate $w = 3 \to 6 \to 7 \to 9 \to 10 \to 10$.
  - $w^{(1)} = 3 + \lceil 3/4 \rceil \cdot 1 + \lceil 3/6 \rceil \cdot 2 = 3 + 1 + 2 = 6$
  - $w^{(2)} = 3 + \lceil 6/4 \rceil \cdot 1 + \lceil 6/6 \rceil \cdot 2 = 3 + 2 + 2 = 7$
  - $w^{(3)} = 3 + \lceil 7/4 \rceil \cdot 1 + \lceil 7/6 \rceil \cdot 2 = 3 + 2 + 4 = 9$
  - $w^{(4)} = 3 + \lceil 9/4 \rceil \cdot 1 + \lceil 9/6 \rceil \cdot 2 = 3 + 3 + 4 = 10$
  - $w^{(5)} = 3 + \lceil 10/4 \rceil \cdot 1 + \lceil 10/6 \rceil \cdot 2 = 3 + 3 + 4 = 10$
  - So $R_3 = 10 \le 12$.

All deadlines are met, so the set is schedulable even though both utilization tests were inconclusive. The timeline below confirms $R_3 = 10$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 305" width="720" height="305" role="img" font-family="sans-serif">
<rect width="720" height="305" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Rate-Monotonic Timeline, 3 Tasks (svg_diagram)</text>
<g stroke="#eeeeee" stroke-width="1">
<line x1="80" y1="36" x2="80" y2="258" />
<line x1="130" y1="36" x2="130" y2="258" />
<line x1="180" y1="36" x2="180" y2="258" />
<line x1="230" y1="36" x2="230" y2="258" />
<line x1="280" y1="36" x2="280" y2="258" />
<line x1="330" y1="36" x2="330" y2="258" />
<line x1="380" y1="36" x2="380" y2="258" />
<line x1="430" y1="36" x2="430" y2="258" />
<line x1="480" y1="36" x2="480" y2="258" />
<line x1="530" y1="36" x2="530" y2="258" />
<line x1="580" y1="36" x2="580" y2="258" />
<line x1="630" y1="36" x2="630" y2="258" />
<line x1="680" y1="36" x2="680" y2="258" />
</g>
<g stroke="#cccccc" stroke-width="1">
<line x1="80" y1="92" x2="680" y2="92" />
<line x1="80" y1="152" x2="680" y2="152" />
<line x1="80" y1="212" x2="680" y2="212" />
</g>
<text x="10" y="76" font-size="13" font-weight="bold" fill="#222222">τ1</text>
<text x="10" y="90" font-size="10" fill="#555555">(1, 4)</text>
<text x="10" y="136" font-size="13" font-weight="bold" fill="#222222">τ2</text>
<text x="10" y="150" font-size="10" fill="#555555">(2, 6)</text>
<text x="10" y="196" font-size="13" font-weight="bold" fill="#222222">τ3</text>
<text x="10" y="210" font-size="10" fill="#555555">(3, 12)</text>
<g fill="#2b6cb0">
<rect x="80" y="62" width="50" height="30" />
<rect x="280" y="62" width="50" height="30" />
<rect x="480" y="62" width="50" height="30" />
</g>
<g fill="#2f855a">
<rect x="130" y="122" width="100" height="30" />
<rect x="380" y="122" width="100" height="30" />
</g>
<g fill="#c05621">
<rect x="230" y="182" width="50" height="30" />
<rect x="330" y="182" width="50" height="30" />
<rect x="530" y="182" width="50" height="30" />
</g>
<g font-size="12" fill="#ffffff" text-anchor="middle">
<text x="105" y="82">τ1</text>
<text x="305" y="82">τ1</text>
<text x="505" y="82">τ1</text>
<text x="180" y="142">τ2</text>
<text x="430" y="142">τ2</text>
<text x="255" y="202">τ3</text>
<text x="355" y="202">τ3</text>
<text x="555" y="202">τ3</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="#333333">
<line x1="80" y1="60" x2="80" y2="42" /><polygon points="76,48 84,48 80,40" />
<line x1="280" y1="60" x2="280" y2="42" /><polygon points="276,48 284,48 280,40" />
<line x1="480" y1="60" x2="480" y2="42" /><polygon points="476,48 484,48 480,40" />
<line x1="680" y1="60" x2="680" y2="42" /><polygon points="676,48 684,48 680,40" />
<line x1="80" y1="120" x2="80" y2="102" /><polygon points="76,108 84,108 80,100" />
<line x1="380" y1="120" x2="380" y2="102" /><polygon points="376,108 384,108 380,100" />
<line x1="680" y1="120" x2="680" y2="102" /><polygon points="676,108 684,108 680,100" />
<line x1="80" y1="180" x2="80" y2="162" /><polygon points="76,168 84,168 80,160" />
</g>
<g stroke="#c53030" stroke-width="2">
<line x1="80" y1="226" x2="580" y2="226" />
<line x1="80" y1="220" x2="80" y2="232" />
<line x1="580" y1="220" x2="580" y2="232" />
</g>
<text x="330" y="244" text-anchor="middle" font-size="12" fill="#c53030">R3 = 10</text>
<line x1="80" y1="258" x2="680" y2="258" stroke="#333333" stroke-width="1.5" />
<g stroke="#333333" stroke-width="1.5">
<line x1="80" y1="258" x2="80" y2="264" />
<line x1="130" y1="258" x2="130" y2="264" />
<line x1="180" y1="258" x2="180" y2="264" />
<line x1="230" y1="258" x2="230" y2="264" />
<line x1="280" y1="258" x2="280" y2="264" />
<line x1="330" y1="258" x2="330" y2="264" />
<line x1="380" y1="258" x2="380" y2="264" />
<line x1="430" y1="258" x2="430" y2="264" />
<line x1="480" y1="258" x2="480" y2="264" />
<line x1="530" y1="258" x2="530" y2="264" />
<line x1="580" y1="258" x2="580" y2="264" />
<line x1="630" y1="258" x2="630" y2="264" />
<line x1="680" y1="258" x2="680" y2="264" />
</g>
<g font-size="11" fill="#333333" text-anchor="middle">
<text x="80" y="278">0</text>
<text x="130" y="278">1</text>
<text x="180" y="278">2</text>
<text x="230" y="278">3</text>
<text x="280" y="278">4</text>
<text x="330" y="278">5</text>
<text x="380" y="278">6</text>
<text x="430" y="278">7</text>
<text x="480" y="278">8</text>
<text x="530" y="278">9</text>
<text x="580" y="278">10</text>
<text x="630" y="278">11</text>
<text x="680" y="278">12</text>
</g>
<text x="705" y="278" font-size="11" fill="#333333" text-anchor="middle">t</text>
<text x="360" y="298" text-anchor="middle" font-size="11" fill="#555555">Up arrows mark job releases; row labels show (C, T). Deadlines equal the next release.</text>
</svg>

---

### Extending the Analysis

#### Blocking and shared resources

When tasks share resources protected by locks, a high-priority task can be delayed by a lower-priority task holding the lock. If an unrelated medium-priority task preempts the lock holder, the delay becomes unbounded. This is **priority inversion** (it famously caused repeated resets on the Mars Pathfinder lander in 1997). Resource access protocols bound it:

| Protocol | Mechanism | Blocking bound for $\tau_i$ |
| --- | --- | --- |
| Priority Inheritance (PIP) | Lock holder inherits the priority of the highest-priority task it blocks | At most one critical section per lower-priority task and per resource (bounded, but chains and deadlocks remain possible) |
| Priority Ceiling (PCP) | Each resource has a ceiling (highest priority of its users); a task can lock only if its priority exceeds the ceilings of locked resources | At most **one** critical section of one lower-priority task; deadlock-free |
| Stack Resource Policy (SRP) | Like PCP, but blocking happens at job start, enabling stack sharing and EDF support | At most one critical section |

Under PCP, a task whose priority is lower than a resource's ceiling but higher than the lock holder's can also be blocked (*avoidance blocking*). So blocking can hit tasks that never touch the resource themselves. The blocking term $B_i$ goes directly into the recurrence.

#### Release jitter

Jitter arises from interrupts, tick-driven release (a task released by a timer tick may wait up to one tick before becoming ready), or upstream tasks with variable response times. With jitter:

$$R_i = J_i + w_i, \qquad w_i = C_i + B_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{w_i + J_j}{T_j} \right\rceil C_j$$

A higher-priority task with jitter can release two jobs closer together than $T_j$, which is why $J_j$ enters the ceiling term (Tindell et al., 1994). The deadline check becomes $J_i + w_i \le D_i$.

#### Scheduler and system overheads

- **Context switches:** each job incurs at least two switches (in and out). A common safe approach is to inflate $C_i$ by $2 C_{cs}$.
- **Tick interrupt:** model it as an additional highest-priority periodic task with period $T_{tick}$ and cost $C_{tick}$, adding $\lceil w / T_{tick} \rceil C_{tick}$.
- **Interrupt handlers:** model each as a sporadic high-priority task with its minimum inter-arrival time.
- **Non-preemptible kernel or driver sections:** add their maximum length to $B_i$ for the affected tasks.

#### Arbitrary deadlines ($D_i > T_i$)

When $R_i$ can exceed $T_i$, the worst case may not be the first job at the critical instant. Analyze the **level-$i$ busy period**, which is the longest interval during which $\tau_i$ or higher-priority tasks are continuously pending (Lehoczky, 1990):

$$L_i = B_i + \sum_{j \in \mathrm{hep}(i)} \left\lceil \frac{L_i}{T_j} \right\rceil C_j$$

The number of jobs to examine is $Q_i = \lceil L_i / T_i \rceil$. For each $q = 0, 1, \dots, Q_i - 1$:

$$w_i(q) = B_i + (q+1)\,C_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{w_i(q) + J_j}{T_j} \right\rceil C_j$$



$$R_i(q) = J_i + w_i(q) - q\,T_i, \qquad R_i = \max_{0 \le q < Q_i} R_i(q)$$

#### Non-preemptive resources (for example, CAN bus messages)

Frames on a CAN bus cannot be preempted once transmission starts. The analysis computes the worst-case time a frame waits before starting (the queuing delay), then adds its transmission time $C_i$. The blocking term is the longest lower-priority frame, $B_i = \max_{k \in \mathrm{lp}(i)} C_k$:

$$w_i(q) = B_i + q\,C_i + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{w_i(q) + \tau_{bit}}{T_j} \right\rceil C_j$$



$$R_i(q) = J_i + w_i(q) - q\,T_i + C_i, \qquad R_i = \max_q R_i(q)$$

Here $\tau_{bit}$ is one bit time (the timing granularity). Early CAN analyses were found to be optimistic and were corrected in the revised analysis by Davis, Burns, Bril, and Lukkien (2007), so prefer the revised formulation. The same structure applies to any non-preemptive resource, such as a DMA channel or a GPU kernel queue.

#### Priority assignment

- **RM** and **DM** are optimal under the conditions stated earlier, but not when blocking, jitter, or arbitrary deadlines are present.
- **Audsley's Optimal Priority Assignment (OPA):** starting from the lowest priority level, find any unassigned task that is schedulable at that level assuming all other unassigned tasks have higher priority, then assign it and repeat. It needs at most $n(n+1)/2$ schedulability tests and is optimal whenever the test for a task does not depend on the *relative order* of its higher-priority tasks. RTA satisfies this condition.

---

### EDF Schedulability: Processor Demand Criterion

For EDF with constrained deadlines, utilization alone is not enough. The **demand bound function** is the maximum cumulative execution demand of jobs that have both release and deadline inside any interval of length $t$:

$$\mathrm{dbf}(t) = \sum_{i=1}^{n} \max\left(0, \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i$$

A synchronous sporadic task set is EDF-schedulable on a uniprocessor if and only if $U \le 1$ and

$$\mathrm{dbf}(t) \le t \quad \text{for all } t > 0$$

It suffices to check absolute deadlines up to a finite bound. The hyperperiod is a simple one, and tighter bounds exist, such as $\frac{\sum_i (T_i - D_i) U_i}{1 - U}$ for $U < 1$. Quick Processor-demand Analysis (QPA) reduces the number of points checked in practice.

**Example** (time in arbitrary units): $\tau_a = (C{=}1, T{=}4, D{=}3)$ and $\tau_b = (C{=}2, T{=}6, D{=}4)$, so $U \approx 0.583$. The hyperperiod is 12 and the absolute deadlines are 3, 4, 7, 10, 11.

| $t$ | $\tau_a$ demand | $\tau_b$ demand | $\mathrm{dbf}(t)$ | $t - \mathrm{dbf}(t)$ |
| --- | --- | --- | --- | --- |
| 3 | 1 | 0 | 1 | 2 |
| 4 | 1 | 2 | 3 | 1 |
| 7 | 2 | 2 | 4 | 3 |
| 10 | 2 | 4 | 6 | 4 |
| 11 | 3 | 4 | 7 | 4 |

$\mathrm{dbf}(t) \le t$ at every test point, so the set is EDF-schedulable. EDF response-time analysis also exists (Spuri, 1996), but it needs a search over multiple arrival scenarios and is more involved than the fixed-priority recurrence.

---

### Multiprocessor and Mixed-Criticality Notes

- **Partitioned scheduling** assigns each task to one core and runs uniprocessor analysis per core. Task allocation is a bin-packing problem, and heuristics such as first-fit decreasing use RTA as the admission test.
- **Global scheduling** lets jobs migrate between cores. It is more flexible, but simple utilization-based reasoning breaks down: **Dhall's effect** shows that a global RM or EDF system can miss deadlines at a total utilization barely above 1 on any number of cores. Global analyses (such as Bertogna and Cirinei's) bound the interference from higher-priority tasks across cores and are generally more pessimistic.
- **Multicore interference:** shared caches, memory controllers, and buses inflate WCET in ways uniprocessor analysis does not capture. WCETs must be derived for the shared-resource scenario, or isolation mechanisms (cache partitioning, bandwidth regulation) must be used.
- **Mixed-criticality systems** (tasks of different safety integrity levels on one processor) use analyses such as Adaptive Mixed Criticality (AMC), where a mode switch drops low-criticality work when a high-criticality task overruns its optimistic budget.

---

### Case Study: Mobile Manipulator Control Stack

A mobile manipulator runs six periodic tasks on a single real-time core under FPPS with RM priorities. Times are in microseconds. Deadlines are implicit, and blocking and jitter are ignored for the baseline.

| Priority | Task | $C$ (µs) | $T = D$ (µs) | $U_i$ |
| --- | --- | --- | --- | --- |
| 1 | Motor current loop | 200 | 1000 | 0.20 |
| 2 | Joint position control | 300 | 2000 | 0.15 |
| 3 | IMU and state estimation | 800 | 5000 | 0.16 |
| 4 | Safety and collision monitor | 1500 | 10000 | 0.15 |
| 5 | Trajectory planner step | 8000 | 50000 | 0.16 |
| 6 | Telemetry and logging | 10000 | 100000 | 0.10 |

Total $U = 0.92$.

**Utilization tests**

- Liu and Layland bound for $n = 6$: 0.735. Since $0.92 > 0.735$, the test is inconclusive.
- Hyperbolic bound: $1.20 \times 1.15 \times 1.16 \times 1.15 \times 1.16 \times 1.10 \approx 2.35 > 2$, also inconclusive.

**Exact RTA** (iterating the recurrence from $w^{(0)} = C_i$ until it converges):

| Task | $R_i$ (µs) | $D_i$ (µs) | Slack (µs) | Verdict |
| --- | --- | --- | --- | --- |
| Motor current loop | 200 | 1000 | 800 | Pass |
| Joint position control | 500 | 2000 | 1500 | Pass |
| IMU and state estimation | 1500 | 5000 | 3500 | Pass |
| Safety and collision monitor | 3700 | 10000 | 6300 | Pass |
| Trajectory planner step | 26900 | 50000 | 23100 | Pass |
| Telemetry and logging | 78600 | 100000 | 21400 | Pass |

For example, the safety monitor's iteration is $w$: 1500 → 3000 → 3500 → 3700 → 3700 (in µs). Concretely:

- $w^{(1)} = 1500 + \lceil 1500/1000 \rceil \cdot 200 + \lceil 1500/2000 \rceil \cdot 300 + \lceil 1500/5000 \rceil \cdot 800 = 1500 + 400 + 300 + 800 = 3000$
- $w^{(2)} = 1500 + \lceil 3000/1000 \rceil \cdot 200 + \lceil 3000/2000 \rceil \cdot 300 + \lceil 3000/5000 \rceil \cdot 800 = 1500 + 600 + 600 + 800 = 3500$
- $w^{(3)} = 1500 + 800 + 600 + 800 = 3700$
- $w^{(4)} = 3700$ (converged)

The set is schedulable at 92% utilization even though both utilization tests were inconclusive.

**Adding a shared resource**

Suppose telemetry (priority 6) and joint control (priority 2) share a mutex protected with PCP, and the telemetry critical section is at most 500 µs. The resource ceiling equals the priority of joint control, so:

- Joint control and every task between priorities 3 and 5 can be blocked once, so $B = 500$ µs for each.
- The motor current loop has priority above the ceiling and is not blocked.

For joint control: $w^{(0)} = 300 + 500 = 800$, then $800 + \lceil 800/1000 \rceil \cdot 200 = 1000$, then $800 + \lceil 1000/1000 \rceil \cdot 200 = 1000$. So $R = 1000 \le 2000$. For IMU estimation the response time rises from 1500 µs to 2000 µs. The lower-priority tasks must be re-analyzed with the new blocking terms, since each analysis is independent.

**Engineering margin:** many teams keep utilization headroom (a common rule of thumb is to avoid sustained loading above roughly 70–80% on the real-time core) to absorb WCET estimation error [Inference: a heuristic, not a derived bound]. RTA slack, as in the tables above, is a more direct way to quantify margin.

---

### Reference Implementation

The implementation uses **integer time units** (microseconds) to avoid floating-point errors in the ceiling function, which can round an exact multiple up or down incorrectly.

```python
from dataclasses import dataclass
from math import lcm


@dataclass(frozen=True)
class Task:
    name: str
    C: int          # WCET (us)
    T: int          # period / minimum inter-arrival (us)
    D: int          # relative deadline (us)
    J: int = 0      # release jitter (us)
    B: int = 0      # blocking bound (us)


def ceil_div(a: int, b: int) -> int:
    return -(-a // b)


# ---------- Utilization tests (sufficient only) ----------
def ll_bound(n: int) -> float:
    return n * (2 ** (1 / n) - 1)


def utilization_tests(tasks):
    U = sum(t.C / t.T for t in tasks)
    prod = 1.0
    for t in tasks:
        prod *= (t.C / t.T) + 1
    return {
        "U": U,
        "liu_layland_pass": U <= ll_bound(len(tasks)),
        "hyperbolic_pass": prod <= 2.0,
        "necessary_U_le_1": U <= 1.0,
    }


# ---------- Exact RTA, fixed-priority preemptive, D <= T ----------
def response_time(task: Task, hp: list[Task]):
    """Return worst-case response time (us) or None if the deadline is missed."""
    w = task.C + task.B
    while True:
        w_next = task.C + task.B + sum(
            ceil_div(w + j.J, j.T) * j.C for j in hp
        )
        if w_next + task.J > task.D:
            return None            # deadline miss (or divergence)
        if w_next == w:
            return w + task.J      # converged
        w = w_next


def analyze_fixed_priority(tasks_high_to_low: list[Task]):
    results = {}
    for i, t in enumerate(tasks_high_to_low):
        results[t.name] = response_time(t, tasks_high_to_low[:i])
    return results


# ---------- Audsley's Optimal Priority Assignment ----------
def audsley_opa(tasks: list[Task]):
    """Return a high-to-low priority ordering, or None if none exists."""
    unassigned = list(tasks)
    lowest_first = []
    while unassigned:
        for cand in unassigned:
            others = [t for t in unassigned if t is not cand]
            if response_time(cand, others) is not None:
                lowest_first.append(cand)
                unassigned.remove(cand)
                break
        else:
            return None
    return list(reversed(lowest_first))


# ---------- EDF: processor demand criterion (D <= T) ----------
def dbf(tasks, t: int) -> int:
    return sum(max(0, (t - k.D) // k.T + 1) * k.C for k in tasks)


def edf_schedulable(tasks) -> bool:
    if sum(k.C / k.T for k in tasks) > 1:
        return False
    H = lcm(*(k.T for k in tasks))
    points = sorted({m * k.T + k.D
                     for k in tasks
                     for m in range((H - k.D) // k.T + 1)
                     if m * k.T + k.D <= H})
    return all(dbf(tasks, t) <= t for t in points)


if __name__ == "__main__":
    stack = [
        Task("motor_current", 200, 1000, 1000),
        Task("joint_control", 300, 2000, 2000),
        Task("state_estimation", 800, 5000, 5000),
        Task("safety_monitor", 1500, 10000, 10000),
        Task("planner_step", 8000, 50000, 50000),
        Task("telemetry", 10000, 100000, 100000),
    ]
    print(utilization_tests(stack))
    for name, r in analyze_fixed_priority(stack).items():
        print(f"{name:18s} R = {r} us")
```

**Output** (expected values for the case study above, in µs)

```text
motor_current      R = 200 us
joint_control      R = 500 us
state_estimation   R = 1500 us
safety_monitor     R = 3700 us
planner_step       R = 26900 us
telemetry          R = 78600 us
```

---

### Validating Analysis in Practice

1. **Obtain defensible WCETs.** Static timing analysis tools give safe bounds but need a precise hardware model. Measurement-based approaches (high-water marks under stress) are practical but can miss rare paths, so add a safety margin and document the method.
2. **Model the platform.** Include interrupts, the kernel tick, driver non-preemptible sections, DMA, and cache or memory contention.
3. **Measure and compare.** Tools such as `cyclictest`, `ftrace`, and `trace-cmd` on a PREEMPT_RT Linux kernel report observed wake-up latency and scheduling traces. An observed maximum is a *lower* bound on the true worst case, so measured values should never exceed the analytic bound. If they do, an assumption in the model is wrong.
4. **Check for sustainability.** A schedulability test is *sustainable* if a schedulable set stays schedulable when parameters improve (shorter $C_i$, longer $T_i$). Fixed-priority preemptive RTA is sustainable on a uniprocessor. Some multiprocessor and non-preemptive analyses are not, so a "faster" component can break a previously verified system there.
5. **Re-run analysis on every change** to task parameters, priorities, locking structure, or hardware (for example, DVFS settings change $C_i$).

**ROS 2 and middleware note.** Callback execution in ROS 2 depends on the executor (callback ordering, callback groups, number of threads) and on the DDS middleware's own threads, which add interference and jitter outside the application's control. Published response-time analyses for ROS 2 processing chains exist (for example, Casini et al., ECRTS 2019), and they depend on executor semantics that [Unverified: may differ across ROS 2 distributions]. Verify against the version in use.

---

### Common Pitfalls

- Using *average* execution time instead of WCET in the recurrence.
- Treating $D_i = T_i$ as given when the design actually requires $D_i < T_i$ (for example, control loops with an output latency budget).
- Forgetting that blocking affects tasks that *do not* use the shared resource under ceiling protocols.
- Ignoring release jitter from tick-driven timers or upstream tasks.
- Ignoring non-preemptible sections in drivers, the kernel, or vendor libraries.
- Mixing time units, or using floating-point arithmetic inside the ceiling function.
- Assuming a utilization test failure means the set is unschedulable (it only means the test is inconclusive for fixed priorities, unless $U > 1$).
- Analyzing a single core while the real system has shared-cache, memory-bus, or GPU contention from other cores.

---

### Choosing a Schedulability Test

```mermaid
flowchart TD
    A["Task set + scheduler + platform model"] --> B{"Fixed priority or EDF?"}
    B -->|Fixed priority| C{"Deadlines D ≤ T for all tasks?"}
    B -->|EDF| H{"D = T for all tasks?"}
    C -->|Yes| D["Utilization test: Liu-Layland or hyperbolic"]
    D -->|Pass| Z["Schedulable"]
    D -->|Inconclusive| E["Exact RTA with B and J terms"]
    C -->|No| F["Busy-period RTA over q jobs"]
    E --> G{"R_i ≤ D_i for all i?"}
    F --> G
    G -->|Yes| Z
    G -->|No| Y["Not schedulable: change priorities, WCETs, periods, or hardware"]
    H -->|Yes| I["Check U ≤ 1"]
    H -->|No| J["Processor demand: dbf(t) ≤ t at all test points"]
    I -->|Pass| Z
    I -->|Fail| Y
    J -->|Pass| Z
    J -->|Fail| Y
```

---

**Conclusion**

Schedulability analysis turns timing correctness from an empirical hope into an argument. Utilization bounds give a quick but pessimistic screen. Response time analysis gives exact, per-task worst-case bounds for fixed-priority preemptive systems and extends cleanly to blocking, jitter, overheads, arbitrary deadlines, and non-preemptive resources. EDF is analyzed with the processor demand criterion. In robotics and automation, the practical workflow is to derive defensible WCETs, model blocking and system overheads explicitly, compute response times for every task, keep documented slack, and confirm with on-target tracing that observed latencies stay below the analytic bounds.

**Related Topics**

- Worst-Case Execution Time (WCET) analysis: static, measurement-based, and hybrid methods
- Priority inversion and resource access protocols (PIP, PCP, SRP) in depth
- Constant Bandwidth Server and reservation-based scheduling (`SCHED_DEADLINE`)
- End-to-end latency analysis for cause-effect chains (reaction time and data age)
- Global and partitioned multiprocessor real-time scheduling
- Mixed-criticality scheduling (AMC, EDF-VD)
- Response-time analysis for ROS 2 executors and DDS middleware
- CAN, EtherCAT, and TSN network schedulability
- PREEMPT_RT Linux configuration and latency tuning
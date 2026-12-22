## Task Priorities and Scheduling


### Overview

A PLC runtime usually hosts several **tasks** (schedulable units that each run one or more programs). When more than one task is ready at the same moment, the **scheduler** (the runtime component that selects which ready task gets the CPU) must decide who runs, who waits, and whether a running task is interrupted. The rules it applies, together with the **priority** values the engineer assigns, determine response time, jitter, and whether deadlines are met.

This topic covers priority models, preemptive and cooperative scheduling, priority assignment policies (rate-monotonic and deadline-monotonic), schedulability and response-time analysis, blocking and priority inversion, interrupt-versus-task hierarchy, multi-core considerations, vendor mappings, and a practical procedure for assigning and verifying priorities.

**Key Points**

- **Trigger type** decides when a task becomes ready. **Priority** and the scheduling policy decide when a ready task actually runs.
- Most PLC runtimes use **fixed-priority preemptive scheduling**: the highest-priority ready task always runs, and it suspends lower-priority work when it becomes ready.
- Priority numbering is not uniform. Many platforms treat a lower number as a higher priority, but the range and direction are vendor specific. Always check the manual.
- Under rate-monotonic assignment, a shorter period gets a higher priority. It is optimal among fixed-priority schemes for independent periodic tasks with deadlines equal to periods.
- Utilization tests give quick, sufficient checks. **Response-time analysis** gives exact worst-case results for fixed-priority preemptive tasks.
- A task's **blocking time** (delay caused by lower-priority work holding a non-preemptible section or shared resource) adds directly to the response time of higher-priority tasks.
- Higher priority does not mean faster execution. It reduces waiting, not execution time.
- Running everything at the highest priority removes the benefit of prioritization and typically produces overlaps and watchdog faults.
- Measured timing on the target controller must confirm any analytical prediction.

---

### Scheduling Fundamentals

#### Task States

```mermaid
stateDiagram-v2
    [*] --> Waiting
    Waiting --> Ready : Trigger occurs (timer, event, loop completion)
    Ready --> Running : Scheduler picks highest-priority ready task
    Running --> Ready : Preempted by higher-priority task
    Running --> Waiting : Execution complete
    Running --> Faulted : Watchdog expired
    Faulted --> Waiting : Fault cleared
```

#### Preemptive vs Cooperative Scheduling

| Aspect | Preemptive | Cooperative (non-preemptive) |
| --- | --- | --- |
| Interruption of running task | Yes, when a higher-priority task is ready | No, a task runs until it finishes or yields |
| Latency for high-priority task | Short, bounded by non-preemptible sections | Up to the full execution time of the running task |
| Data consistency | Requires protection of shared data | Simpler, since tasks do not interleave |
| Context switch overhead | Present | Lower |
| Typical use in PLCs | Multi-task runtimes (Logix, CODESYS, TIA Portal OBs) | Simple single-loop controllers, or equal-priority tasks on some platforms |

**Preemption granularity** (the points at which a running task can be suspended) is platform specific. Some runtimes preempt at instruction boundaries, others at rung, network, function block, or program boundaries. Coarser granularity increases effective blocking time.

#### Fixed vs Dynamic Priorities

| Policy | Priority assigned | Examples | Notes |
| --- | --- | --- | --- |
| Fixed priority | Static value set at configuration time | Rate-monotonic, deadline-monotonic | Nearly universal in PLC runtimes |
| Dynamic priority | Priority changes with state (for example, nearest absolute deadline) | Earliest Deadline First (EDF) | Rare in PLCs. Higher theoretical utilization, harder to diagnose |

#### Equal Priorities

Tasks with the same priority are handled in a platform-specific way, typically **first-come-first-served** (FIFO) or **time-sliced round robin**. Equal priority gives no preemption between the tasks, so each one can be delayed by the full execution time of the other. [Inference] Giving every task a distinct priority generally makes timing analysis simpler and more predictable.

---

### The Priority Hierarchy

Real controllers layer several execution levels. The ordering below is representative; the exact hierarchy depends on the vendor.

| Level | Mechanism | Typical Content | Typical Preemption Behavior |
| --- | --- | --- | --- |
| 1 (highest) | Hardware interrupts, fieldbus or motion interrupts, system real-time services | Interrupt service routines, distributed-clock sync, drive interpolation | Preempts everything, often not user-configurable |
| 2 | High-priority event tasks | Registration capture, emergency handling | Preempts all lower tasks |
| 3 | Fast periodic tasks | Motion, fast loops, I/O-synchronous logic | Preempts slower periodic tasks and continuous |
| 4 | Medium and slow periodic tasks | Process loops, machine sequencing, data aggregation | Preempted by faster tasks |
| 5 (lowest) | Continuous (free-running) task | Diagnostics, HMI handling, non-critical sequencing | Uses leftover CPU time |
| Background | System services, communications | Messaging, web server, logging | Share time as configured (for example, time-slice percentage) |

#### Interrupt vs Task Priority

An interrupt service routine (ISR) normally preempts any task regardless of task priority, because interrupt priority sits in the hardware or operating-system layer above the task scheduler. This has two consequences:

1. ISR execution time is charged as **interference** to every task. Keep ISRs very short.
2. A task cannot be given a priority "above" a hardware interrupt. If a function must outrank interrupt-level work, it needs to be implemented in the hardware or in a dedicated module.

---

### Priority Assignment Policies

#### Rate-Monotonic Assignment (RMA)

Assign priorities in order of increasing period: the task with the shortest period has the highest priority. It is optimal among fixed-priority policies for independent, periodic, preemptible tasks whose deadline equals the period.

#### Deadline-Monotonic Assignment (DMA)

When deadlines are shorter than periods, assign priorities in order of increasing relative deadline $D_i$: the task with the shortest deadline has the highest priority. DMA is optimal among fixed-priority policies for deadlines up to the period. When all $D_i = T_i$, it reduces to rate-monotonic.

#### Criticality Considerations

Pure timing-based policies ignore importance. Practical designs adjust for:

- **Safety and protection functions** that must always run within bounded time.
- **Data capture** where a missed sample is unrecoverable (for example, registration or high-speed counting).
- **Output ownership**: the task that writes an actuator should be scheduled so that its output update is predictable.

Where criticality conflicts with the timing-based order, document the reason and verify schedulability explicitly, because the assignment may no longer be optimal.

#### Practical Assignment Guidelines

| Guideline | Rationale |
| --- | --- |
| Event capture handlers get the highest user priority | Minimizes capture latency; keep them short |
| Faster periodic tasks get higher priority than slower ones | Rate-monotonic ordering |
| Use harmonic periods (each period an integer multiple of the next shorter one) | Raises achievable utilization and simplifies analysis |
| Keep the number of distinct priorities small | Fewer tasks, less overhead, easier verification |
| Leave priority gaps (for example 5, 10, 15) where the platform allows | Room to insert a new task later |
| Put communications-heavy and string-heavy logic in the lowest-priority tasks | Large execution-time variance should not interfere with fast tasks |
| Do not place a continuous task above periodic tasks | On platforms that allow it, the periodic tasks can be starved [Inference: platform dependent] |

---

### Timing Model and Notation

| Symbol | Meaning |
| --- | --- |
| $C_i$ | Worst-case execution time (WCET) of task $i$ per activation |
| $T_i$ | Period or minimum inter-arrival time |
| $D_i$ | Relative deadline (time by which the activation must complete) |
| $R_i$ | Worst-case response time (from release to completion) |
| $B_i$ | Maximum blocking time from lower-priority work |
| $J_i$ | Release jitter (variation in the release time) |
| $hp(i)$ | Set of tasks with higher priority than task $i$ |
| $U_i = C_i/T_i$ | Utilization of task $i$ |

The task meets its timing requirement when $R_i \le D_i$.

---

### Schedulability Analysis

#### Utilization-Based Test (Liu and Layland)

For $n$ independent periodic tasks with $D_i = T_i$ under rate-monotonic priorities, the set is schedulable if:

$$U = \sum_{i=1}^{n}\frac{C_i}{T_i} \le n\left(2^{1/n}-1\right)$$

| $n$ | Bound |
| --- | --- |
| 1 | 1.000 |
| 2 | 0.828 |
| 3 | 0.780 |
| 4 | 0.757 |
| 5 | 0.743 |
| $\infty$ | $\ln 2 \approx 0.693$ |

The test is **sufficient, not necessary**. Failing the bound does not prove the set unschedulable. For **harmonic** period sets, the set is schedulable under RMA up to $U = 1$ (ideal conditions, no blocking or overhead).

#### Exact Response-Time Analysis

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is the smallest solution of the recurrence:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

Procedure:

1. Start with $R_i^{(0)} = C_i + B_i$.
2. Compute $R_i^{(k+1)}$ using the right-hand side with $R_i^{(k)}$.
3. Stop when $R_i^{(k+1)} = R_i^{(k)}$ (converged), or when $R_i^{(k+1)} > D_i$ (deadline missed).

The recurrence assumes preemption at fine granularity, a single core, independent tasks, and known WCET. If any of these assumptions do not hold, add margin and verify by measurement.

#### Response-Time Calculator

```pascal
FUNCTION F_ResponseTime : LREAL
VAR_INPUT
    iTask   : INT;                         // index of task under analysis
    nTasks  : INT;                         // number of tasks in the table
    aC      : ARRAY[0..9] OF LREAL;        // execution times (ms), sorted by priority, 0 = highest
    aT      : ARRAY[0..9] OF LREAL;        // periods (ms)
    rB      : LREAL;                       // blocking time for this task (ms)
    rLimit  : LREAL;                       // abort threshold (usually the deadline, ms)
END_VAR
VAR
    j        : INT;
    rPrev    : LREAL;
    rNext    : LREAL;
    iGuard   : INT;
END_VAR

rPrev  := aC[iTask] + rB;
iGuard := 0;

WHILE iGuard < 100 DO
    rNext := aC[iTask] + rB;
    FOR j := 0 TO iTask - 1 DO               // tasks with lower index have higher priority
        rNext := rNext + CEIL(rPrev / aT[j]) * aC[j];
    END_FOR

    IF rNext = rPrev THEN                    // converged
        F_ResponseTime := rNext;
        RETURN;
    END_IF
    IF rNext > rLimit THEN                   // exceeds deadline: unschedulable
        F_ResponseTime := rNext;
        RETURN;
    END_IF

    rPrev  := rNext;
    iGuard := iGuard + 1;
END_WHILE

F_ResponseTime := rLimit + 1.0;              // did not converge within guard
```

This is an offline-analysis aid. `CEIL` returns a numeric type that may need conversion on some platforms. Exact floating-point equality on convergence works here because the recurrence converges to a stable value, but adding a small tolerance is more robust on platforms with unusual `LREAL` behavior.

#### Worked Example

A single-core controller runs the following tasks. Priorities follow the rate-monotonic rule. System-service blocking from non-preemptible sections is estimated at 0.2 ms for every task.

| Priority | Task | Type | $T$ (ms) | $C$ (ms) | $D$ (ms) | $U_i$ |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Capture | Event (min inter-arrival 4 ms) | 4 | 0.2 | 1.0 | 0.050 |
| 2 | Motion | Periodic | 2 | 0.3 | 2 | 0.150 |
| 3 | Process | Periodic | 10 | 1.5 | 10 | 0.150 |
| 4 | Packaging | Periodic | 50 | 6.0 | 50 | 0.120 |

Priorities 1 and 2 are not in strict rate-monotonic order because the Capture event is deliberately placed highest for data-capture criticality (a documented exception). Total utilization is $U = 0.050 + 0.150 + 0.150 + 0.120 = 0.470$, which is below the four-task bound of $0.757$.

Response times with $B = 0.2$ ms:

- **Capture** (highest): $R = C + B = 0.2 + 0.2 = 0.4$ ms. This is below $D = 1.0$ ms.
- **Motion**: $R^{(0)} = 0.3 + 0.2 = 0.5$. Interference from Capture: $\lceil 0.5/4 \rceil \cdot 0.2 = 0.2$. $R^{(1)} = 0.7$. Recompute: $\lceil 0.7/4 \rceil \cdot 0.2 = 0.2$, so $R = 0.7$ ms. This is below $D = 2$ ms.
- **Process**: $R^{(0)} = 1.5 + 0.2 = 1.7$.
  - $R^{(1)} = 1.7 + \lceil 1.7/4 \rceil(0.2) + \lceil 1.7/2 \rceil(0.3) = 1.7 + 0.2 + 0.6 = 2.5$.
  - $R^{(2)} = 1.7 + \lceil 2.5/4 \rceil(0.2) + \lceil 2.5/2 \rceil(0.3) = 1.7 + 0.2 + 0.6 = 2.5$. Converged, so $R = 2.5$ ms.
- **Packaging**: $R^{(0)} = 6.0 + 0.2 = 6.2$.
  - $R^{(1)} = 6.2 + \lceil 6.2/4 \rceil(0.2) + \lceil 6.2/2 \rceil(0.3) + \lceil 6.2/10 \rceil(1.5) = 6.2 + 0.4 + 1.2 + 1.5 = 9.3$.
  - $R^{(2)} = 6.2 + \lceil 9.3/4 \rceil(0.2) + \lceil 9.3/2 \rceil(0.3) + \lceil 9.3/10 \rceil(1.5) = 6.2 + 0.6 + 1.5 + 1.5 = 9.8$.
  - $R^{(3)} = 6.2 + \lceil 9.8/4 \rceil(0.2) + \lceil 9.8/2 \rceil(0.3) + \lceil 9.8/10 \rceil(1.5) = 6.2 + 0.6 + 1.5 + 1.5 = 9.8$. Converged, so $R = 9.8$ ms.

**Output**

| Task | $R$ (ms) | $D$ (ms) | Slack (ms) | Verdict |
| --- | --- | --- | --- | --- |
| Capture | 0.4 | 1.0 | 0.6 | Meets deadline |
| Motion | 0.7 | 2 | 1.3 | Meets deadline |
| Process | 2.5 | 10 | 7.5 | Meets deadline |
| Packaging | 9.8 | 50 | 40.2 | Meets deadline |

All tasks are schedulable with comfortable slack in this example. The remaining CPU share of $1 - 0.47 = 0.53$ is available to the continuous task and system services.

#### Response Time Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img">
<title>Preemption and Response Time (svg_diagram)</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Preemption and Response Time (svg_diagram)</text>
<text x="10" y="75" font-family="sans-serif" font-size="12" fill="currentColor">High (P1)</text>
<text x="10" y="125" font-family="sans-serif" font-size="12" fill="currentColor">Medium (P2)</text>
<text x="10" y="175" font-family="sans-serif" font-size="12" fill="currentColor">Low (P3)</text>
<line x1="100" y1="40" x2="100" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="200" y1="40" x2="200" y2="195" stroke="#888" stroke-dasharray="4,4" />
<line x1="300" y1="40" x2="300" y2="195" stroke="#888" stroke-dasharray="4,4" />
<text x="100" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">Low released</text>
<text x="200" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">Medium released</text>
<text x="300" y="36" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">High released</text>
<rect x="100" y="150" width="100" height="30" fill="#b7e08a" stroke="#555" />
<rect x="200" y="100" width="100" height="30" fill="#9ecbff" stroke="#555" />
<rect x="300" y="50" width="60" height="30" fill="#ff9e9e" stroke="#555" />
<rect x="360" y="100" width="40" height="30" fill="#9ecbff" stroke="#555" />
<rect x="400" y="150" width="100" height="30" fill="#b7e08a" stroke="#555" />
<text x="150" y="169" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">Low runs</text>
<text x="250" y="119" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">Medium runs</text>
<text x="330" y="69" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">High</text>
<text x="380" y="119" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#111">Med</text>
<text x="450" y="169" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#111">Low resumes</text>
<line x1="100" y1="205" x2="520" y2="205" stroke="currentColor" />
<line x1="100" y1="205" x2="100" y2="210" stroke="currentColor" />
<line x1="200" y1="205" x2="200" y2="210" stroke="currentColor" />
<line x1="300" y1="205" x2="300" y2="210" stroke="currentColor" />
<line x1="400" y1="205" x2="400" y2="210" stroke="currentColor" />
<line x1="500" y1="205" x2="500" y2="210" stroke="currentColor" />
<text x="100" y="223" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">0</text>
<text x="200" y="223" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">1</text>
<text x="300" y="223" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">2</text>
<text x="400" y="223" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">3</text>
<text x="500" y="223" font-family="sans-serif" font-size="10" text-anchor="middle" fill="currentColor">4 ms</text>
<text x="20" y="250" font-family="sans-serif" font-size="11" fill="currentColor">Medium preempts Low at 1 ms. High preempts Medium at 2 ms. Medium resumes at 2.6 ms and completes at 3 ms; Low resumes at 3 ms.</text>
<text x="20" y="268" font-family="sans-serif" font-size="11" fill="currentColor">Low's response time = its execution (2 units) + all interference from High and Medium.</text>
</svg>

Each lower-priority task's response time is its own execution time plus the time consumed by every higher-priority task that releases during its wait.

---

### Blocking, Priority Inversion, and Shared Resources

#### Blocking

A task is **blocked** when it is ready but cannot proceed because a lower-priority task holds something it needs. Sources of blocking in PLCs include:

- **Non-preemptible sections:** user-interrupt-disable pairs, atomic instructions, certain system calls, and unpreemptible instruction blocks.
- **Coarse preemption granularity:** a lower-priority program that cannot be interrupted until its current routine or network finishes.
- **Shared resources:** a lock, semaphore, or shared communication resource.
- **Cooperative tasks:** a lower-priority task that does not yield.

The worst-case blocking time $B_i$ is the longest such section among all lower-priority tasks. Higher-priority tasks pay this cost directly in their response times.

#### Priority Inversion

**Priority inversion** occurs when a high-priority task waits for a resource held by a low-priority task, while a medium-priority task preempts the low-priority task. The high-priority task is then indirectly delayed by the medium-priority one.

```mermaid
sequenceDiagram
    participant L as Low task
    participant M as Medium task
    participant H as High task
    L->>L: Locks shared resource
    H->>H: Released, needs the resource
    H-->>L: Blocked, waits for the lock
    M->>M: Released, preempts Low
    Note over H,M: Medium runs while High is blocked (inversion)
    M->>M: Completes
    L->>L: Resumes, releases the lock
    H->>H: Acquires the resource and runs
```

Common remedies:

| Remedy | How it works | Cost or limit |
| --- | --- | --- |
| Priority inheritance | Lock holder temporarily inherits the priority of the highest-priority waiter | Needs runtime support; blocking is bounded but chained blocking is still possible |
| Priority ceiling protocol | Lock holder runs at the highest priority of any task that uses the resource | Needs static knowledge of resource users; prevents deadlock on single core |
| Avoid sharing locks across priorities | Use message passing, snapshots, or ownership instead | Design discipline required |
| Shorten critical sections | Reduce the time any lock is held | Always beneficial |
| Briefly disable preemption | Protect a very short section | Adds blocking for all tasks |

Many PLC runtimes do not expose explicit locks to the application. In those environments, inversion shows up through the protected-section and shared-data patterns above instead of through explicit semaphores. Whether the runtime implements inheritance for any internal locks is vendor specific and often undocumented, so verify before relying on it.

#### Safe Data Exchange Patterns

| Pattern | Description | Notes |
| --- | --- | --- |
| Single-writer ownership | Only one task writes each variable or structure | Removes write-write conflicts |
| Snapshot at start of task | Consumer copies the required inputs once, then uses the copies | Avoids reading half-updated data within a scan |
| Double buffering | Producer writes the inactive buffer, then flips an index | Flip must be atomic |
| Sequence counter | Writer increments before and after update; reader retries on mismatch | Writer must not be preemptible by the reader |
| Short critical section | Disable preemption around a small copy | Adds to $B_i$ for every other task |

---

### Overload Behavior and Missed Deadlines

#### Overload Symptoms

| Symptom | Likely cause |
| --- | --- |
| Overlap counters increasing in a periodic task | $C + \text{interference} > T$ |
| Continuous scan time growing steadily | Higher-priority utilization is increasing |
| Watchdog fault in a mid-priority task | Higher-priority tasks consuming more time than designed, or an unbounded loop |
| Time-error or missed-start events for a cyclic task | Task could not start on schedule |
| Communication timeouts | Low-priority tasks and services starved |

#### Starvation

Under fixed-priority scheduling, a continuous or low-priority task can be starved if higher-priority utilization approaches 100 percent. The controller may stay alive but the lowest-priority work, including HMI handling, diagnostics, and communications, slows or stops. Reserve CPU time explicitly: keep total periodic utilization well below the theoretical bound and leave headroom for system services. [Inference] Many practitioners aim for average periodic utilization under about 60 to 70 percent on shared-CPU controllers, but the correct margin depends on WCET confidence and platform overhead.

#### Overrun Policies

What a platform does when a periodic task is released again before the previous activation finished (an **overlap** or **overrun**) varies. Possible behaviors include discarding the new activation, queueing it, delaying it, raising a minor fault, incrementing a counter, or stopping the controller. Determine this behavior before relying on it, and use overlap counters as an early warning in commissioning.

---

### Phasing and Offsets

When several periodic tasks release at the same instant, their interference stacks (a **critical instant**). If the platform supports release offsets (phase), staggering them can reduce worst-case response time and jitter without changing priorities.

For a 10 ms task A and a 20 ms task B, a zero offset makes both release at $t = 0$ and $t = 20$ ms. Offsetting B by 3 ms moves its releases to 3 and 23 ms, which separates the execution bursts. The benefit depends on the execution times and on whether the platform allows deterministic offsets (for example, a configurable phase on cyclic-interrupt OBs on some Siemens CPUs).

Offsets help best when periods are harmonic and execution times are short relative to the period. Worst-case analysis that assumes simultaneous release remains a safe upper bound, so offsets mainly provide extra margin.

---

### Multi-Core and Multi-CPU Considerations

| Topic | Consideration |
| --- | --- |
| Partitioned scheduling | Each task is fixed to one core. The single-core analysis applies per core. Common and predictable |
| Global scheduling | Any ready task can run on any core. Higher utilization potential, but more complex analysis and migration overhead |
| Core affinity | Pin time-critical tasks (motion, fieldbus) to a dedicated core to isolate them from non-real-time load |
| Shared memory ordering | Data written on one core may not be visible in the same order on another without memory barriers. Atomic and ordering guarantees are platform specific |
| Cache and bus contention | A task's execution time can vary with the load on other cores, so WCET is harder to bound |
| Cross-core communication | Use platform-provided mechanisms and keep it infrequent; every cross-core exchange adds latency and jitter |

[Inference] A common architecture dedicates one core to the real-time control tasks and a separate core to HMI, communications, and non-real-time services. The effectiveness of this split depends on the runtime and on shared-resource contention.

---

### Vendor Mapping

Terminology, ranges, and defaults differ by vendor, controller family, and firmware. Treat the table as representative and verify it against the vendor documentation.

| Concept | IEC 61131-3 | Rockwell Logix | CODESYS-based runtimes | Siemens (TIA Portal) |
| --- | --- | --- | --- | --- |
| Priority direction | Lower number is higher priority | 1 (highest) to 15 (lowest) | 0 (highest) to 31 (lowest) | Per-OB priority number; higher number means higher priority on S7-1200/1500 (verify per CPU family) |
| Equal priorities | Implementation defined | Tasks of equal priority are time-sliced in the sequence that the controller supports | Same-priority tasks scheduled in implementation-defined order | Same-priority OBs are served in the order they were queued (verify per family) |
| Preemption | Implementation defined | Preemptive across priorities | Preemptive across priorities | Preemptive across OB priority classes (with OB-specific rules) |
| Continuous task | Programs without a task association run at the lowest priority | One continuous task at the lowest priority | Freewheeling task, configurable priority | Main OB (OB1), runs at the lowest OB priority |
| Reserved or system levels | Not specified | System overhead time slice for communications and services | Reserved or system priorities for runtime services | Startup, diagnostic, and error OBs with their own priority classes |
| Overlap indication | Not specified | Overlap counter on periodic tasks | Watchdog and jitter statistics | Time-error OB |

**Direction warning:** the priority number direction is inconsistent across platforms. A migration from a "low number is high priority" system to a "high number is high priority" system, if done by copying numbers, inverts the entire hierarchy.

#### IEC 61131-3 Task Configuration

```pascal
CONFIGURATION PlcConfig
    VAR_GLOBAL
        xPhotoEye AT %IX0.0 : BOOL;
    END_VAR

    RESOURCE Res1 ON PLC
        TASK tCapture (SINGLE   := xPhotoEye, PRIORITY := 0);   // event, highest
        TASK tMotion  (INTERVAL := T#2ms,     PRIORITY := 1);   // periodic, rate-monotonic first
        TASK tProcess (INTERVAL := T#10ms,    PRIORITY := 2);
        TASK tPack    (INTERVAL := T#50ms,    PRIORITY := 3);

        PROGRAM pCapture WITH tCapture : PRG_Capture;
        PROGRAM pMotion  WITH tMotion  : PRG_Motion;
        PROGRAM pProcess WITH tProcess : PRG_Process;
        PROGRAM pPack    WITH tPack    : PRG_Packaging;
        PROGRAM pMain    : PRG_Main;   // no task: free-running, lowest priority
    END_RESOURCE
END_CONFIGURATION
```

In IEC 61131-3, a smaller `PRIORITY` number means a higher priority, with 0 the highest. The number of distinct levels is implementation defined.

#### Logix-Style Configuration Sketch

| Task | Type | Period | Priority | Programs |
| --- | --- | --- | --- | --- |
| MotionTask | Periodic | 2 ms | 1 | MotionGroupProg |
| ProcessTask | Periodic | 10 ms | 5 | ProcessLoops |
| PackTask | Periodic | 50 ms | 10 | PackagingSeq |
| MainTask | Continuous | n/a | Lowest (implicit) | MainProg, Diagnostics |

Spacing priorities (1, 5, 10) leaves room to insert tasks later without renumbering.

---

### Measuring and Verifying Scheduling Behavior

Analytical results depend on WCET estimates. Verification on the target must confirm them.

| Metric | How to obtain | What to check |
| --- | --- | --- |
| Task execution time (last, max) | Controller task monitor or runtime diagnostics | Max is below the budget used in analysis |
| Task interval (average, max) | Task monitor, or timestamp subtraction inside the program | Max interval stays near the configured period |
| Release jitter | Interval deviation statistics | Within tolerance for the control function |
| Overlap or overrun count | Task properties or diagnostics | Remains zero |
| Continuous scan time | Scan-time status | Stable and below the communication and HMI limits |
| CPU load | Controller diagnostics | Leaves headroom at peak load |

Test under **worst-case load**: all communications active, maximum alarm activity, all product variants, recipe download or file operations in progress, and the longest program branches executed. Measured maxima in an easy operating mode do not represent worst-case behavior.

```pascal
FUNCTION_BLOCK FB_TaskMonitor
VAR_INPUT
    tNow     : TIME;      // free-running time base (platform specific)
    tNominal : TIME;      // configured task period
    xReset   : BOOL;
END_VAR
VAR_OUTPUT
    tInterval    : TIME;
    tMaxInterval : TIME;
    tMaxExec     : TIME;
    udiLate      : UDINT;   // intervals above nominal + 25 percent
END_VAR
VAR
    tPrevStart  : TIME;
    tStart      : TIME;
    xHavePrev   : BOOL;
    xInExec     : BOOL;
END_VAR

// Call Begin at the first line of the task's first program, End at the last line.
// Method-style usage shown inline for clarity.

IF xReset THEN
    tMaxInterval := T#0MS; tMaxExec := T#0MS; udiLate := 0; xHavePrev := FALSE;
    RETURN;
END_IF

// --- Begin of task ---
tStart := tNow;
IF xHavePrev THEN
    tInterval := tStart - tPrevStart;
    IF tInterval > tMaxInterval THEN tMaxInterval := tInterval; END_IF
    IF tInterval > (tNominal + tNominal / 4) THEN udiLate := udiLate + 1; END_IF
END_IF
tPrevStart := tStart;
xHavePrev  := TRUE;
// --- End of task would compute: tMaxExec := MAX(tMaxExec, tNow_at_end - tStart) ---
```

In practice the begin and end timestamps are taken in two separate calls (or two methods) at the start and end of the task, and the execution-time calculation uses the second timestamp. Clock resolution is limited by the platform's time base and by the task period itself. Check the vendor documentation for resolution, wrap-around, and the cost of reading the clock.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Assuming a lower number is always higher priority | Hierarchy inverted when moving between platforms | Read the vendor priority convention and document it |
| Assigning every task the highest priority | No effective prioritization, overlaps and faults | Use distinct priorities based on rate-monotonic or deadline-monotonic ordering |
| Treating priority as speed | No improvement in execution time | Reduce $C$ or change the algorithm for speed |
| Ignoring blocking from non-preemptible sections | Underestimated response time | Include $B_i$ in analysis and keep protected sections short |
| Using the average execution time for analysis | Worst-case overruns in rare paths | Use measured maxima or conservative WCET estimates |
| Long event handlers at top priority | Starve everything below, inflate jitter | Capture and defer; bound handler time |
| Priority inversion through shared data protection | High-priority task delayed by medium-priority work | Single-writer ownership, snapshots, and short critical sections |
| Equal priority between tasks that need isolation | Mutual delays up to full execution time | Assign distinct priorities |
| Ignoring system overhead in utilization | Optimistic schedulability | Reserve time for communications and diagnostics |
| Relying on analysis without measurement | Surprises from firmware, cache, or bus effects | Measure under worst-case load |
| Forgetting to re-verify after program changes | Silent timing regression | Re-measure timing after any change that alters execution time |
| Multi-core race conditions | Stale or reordered data between cores | Use platform-provided synchronization and verify memory ordering |

---

### Priority Assignment Procedure

1. **Inventory tasks and requirements.** For each function, record period or minimum inter-arrival time, deadline, and whether late execution is tolerable.
2. **Classify by trigger.** Mark event, periodic, and continuous functions.
3. **Confirm the platform rules.** Record the priority direction, number of levels, preemption granularity, equal-priority behavior, and overlap behavior.
4. **Assign initial priorities.** Use rate-monotonic ordering (or deadline-monotonic where $D < T$). Place data-capture event handlers at the top with minimal execution time. Keep the continuous task at the bottom.
5. **Estimate WCET.** Use measurement on the target, conservative margins, and the longest program paths.
6. **Estimate blocking.** Identify non-preemptible sections, protected regions, and coarse preemption granularity.
7. **Analyze.** Check utilization against the bound, then compute response times for every task and compare to deadlines.
8. **Resolve conflicts.** If a task misses its deadline, shorten execution, raise the period, split the work, move non-critical logic to lower priority, offset releases, or use a faster CPU or additional core.
9. **Define data exchange and output ownership.** One writer per variable and one owning task per physical output.
10. **Configure supervision.** Set task watchdogs and overlap handling from measured maxima, and define safe output behavior on fault.
11. **Commission with instrumentation.** Capture execution time, intervals, jitter, overlaps, and continuous scan time under worst-case load.
12. **Document and re-verify.** Record the priority table, assumptions, WCET values, and test results, and repeat verification after significant changes.

**Conclusion**

Task priorities and scheduling convert a set of timing requirements into a predictable run order on the controller. Fixed-priority preemptive scheduling with rate-monotonic or deadline-monotonic assignment is the standard model. Response-time analysis, extended with blocking and jitter, tells whether every task meets its deadline, while utilization tests give a quick first screening. Reliable behavior also depends on short non-preemptible sections, safe data exchange between tasks of different priority, headroom for system services, and measurement on the target under worst-case load.

**Related Topics**

- Continuous, periodic, and event tasks and their trigger semantics
- Interrupt handling, interrupt latency, and ISR design
- Worst-case execution time estimation and measurement techniques
- Earliest Deadline First and other dynamic-priority scheduling policies
- Priority inheritance and ceiling protocols in real-time operating systems
- Multi-core PLC runtimes, core affinity, and cache effects
- Fieldbus-synchronous and isochronous task configuration
- Watchdog configuration and safe-state fault handling
- Task jitter measurement and statistical monitoring
- Motion control task design and interpolation cycle selection
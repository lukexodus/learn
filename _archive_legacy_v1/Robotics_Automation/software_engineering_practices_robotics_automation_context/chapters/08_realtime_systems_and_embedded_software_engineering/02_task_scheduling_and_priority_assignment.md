## Task Scheduling and Priority Assignment


### Overview

Task scheduling determines which of several ready tasks the CPU executes at any instant, and priority assignment determines the rule by which that choice is made. In real-time embedded systems, this is not merely a performance-tuning concern but a correctness concern: an incorrectly assigned priority can cause a hard-deadline task to miss its deadline even when aggregate CPU utilization is low. This item focuses on the practical mechanics of assigning and reasoning about priorities, building on the general scheduling classes (RMS, EDF) and priority-inversion hazards introduced under real-time operating system concepts.

### Priority Assignment Policies

```mermaid
flowchart TD
    A[Priority Assignment Policy] --> B[Static / Fixed-Priority]
    A --> C[Dynamic Priority]
    B --> B1[Rate Monotonic — priority by period]
    B --> B2[Deadline Monotonic — priority by relative deadline]
    C --> C1[Earliest Deadline First — priority by absolute deadline]
    C --> C2[Least Laxity First — priority by slack time]
```

**Key Points**

- **Rate Monotonic (RM)**: priority assigned inversely to period — shorter period, higher priority. Optimal among static-priority policies when task deadlines equal their periods
- **Deadline Monotonic (DM)**: priority assigned inversely to relative deadline — shorter deadline, higher priority. Generalizes RM to the case where a task's deadline is shorter than its period ($D_i < T_i$), and is optimal among static-priority policies for that broader case
- **Earliest Deadline First (EDF)**: priority recomputed dynamically at runtime based on each ready task's current absolute deadline; the task closest to missing its deadline runs next
- **Least Laxity First (LLF)**: priority based on slack (laxity = deadline minus remaining execution time); a task with zero slack must run immediately or it will miss its deadline — LLF can cause frequent context switches near-simultaneously among tasks with similar laxity, a practical drawback despite its theoretical optimality

### Static vs. Dynamic Priority Tradeoffs

**Key Points**

- Static (fixed) priority schemes assign priorities once, typically at design time, and never change them at runtime — this yields predictable, analyzable behavior and low scheduling overhead, and is the dominant choice in commercial RTOSes (FreeRTOS, VxWorks) for this reason
- Dynamic priority schemes (EDF, LLF) recompute priority as deadlines approach, achieving higher theoretical schedulable utilization (up to 100% for EDF under ideal preemptive, independent-task conditions) but at the cost of more complex runtime bookkeeping and less intuitive worst-case reasoning during system debugging
- [Inference] The practical preference for static priority in most commercial embedded RTOSes reflects a preference for analyzability and predictable worst-case behavior over maximum theoretical utilization, particularly since real task sets rarely operate at the high-utilization regime where EDF's advantage over RM/DM becomes decisive

### Deadline Monotonic vs. Rate Monotonic: When They Differ

When every task's relative deadline equals its period ($D_i = T_i$), RM and DM produce identical priority orderings. They diverge when a task must complete before the end of its period.

**Example**

| Task | Period $T_i$ (ms) | Deadline $D_i$ (ms) | RM Priority (by $T_i$) | DM Priority (by $D_i$) |
| --- | --- | --- | --- | --- |
| $\tau_1$ | 20 | 5 | Medium | Highest |
| $\tau_2$ | 10 | 10 | Highest | Medium |
| $\tau_3$ | 30 | 30 | Lowest | Lowest |

Here $\tau_1$ has a longer period than $\tau_2$ but a much tighter deadline (5ms vs. 10ms). RM would assign $\tau_2$ higher priority based purely on period, which could cause $\tau_1$ to miss its 5ms deadline while waiting behind $\tau_2$. DM correctly assigns $\tau_1$ the highest priority based on its tighter deadline, avoiding this failure — this is the precise scenario DM is designed to handle correctly where RM cannot.

### Schedulability Test for Deadline Monotonic

For task sets with $D_i \le T_i$, exact schedulability under DM/RM is generally verified via response-time analysis rather than a simple utilization bound, since the Liu & Layland utilization bound assumes $D_i = T_i$ and is not directly applicable when deadlines are shorter than periods.

**Response-Time Analysis (RTA) recurrence**:

$$R_i = C_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $R_i$ is task $i$'s worst-case response time, $C_i$ its worst-case execution time, and $hp(i)$ the set of tasks with higher priority than $i$. This is solved iteratively, starting from $R_i^{(0)} = C_i$ and iterating until $R_i^{(k+1)} = R_i^{(k)}$ (converged) or $R_i^{(k)} > D_i$ (unschedulable, confirmed missed deadline).

```python
def response_time(task_i, higher_priority_tasks):
    """
    task_i: (C_i, T_i, D_i)
    higher_priority_tasks: list of (C_j, T_j) for tasks with priority > task_i
    Returns worst-case response time, or None if unschedulable.
    """
    import math
    C_i, T_i, D_i = task_i
    R = C_i
    while True:
        interference = sum(
            math.ceil(R / T_j) * C_j
            for (C_j, T_j) in higher_priority_tasks
        )
        R_next = C_i + interference
        if R_next > D_i:
            return None  # unschedulable: deadline miss confirmed
        if R_next == R:
            return R  # converged
        R = R_next
```

**Key Points**

- RTA is an exact test (necessary and sufficient), unlike the Liu & Layland utilization bound, which is sufficient but not necessary — a task set failing the utilization bound may still be schedulable, but RTA gives a definitive answer either way
- The recurrence must be evaluated for every task individually against the set of tasks with strictly higher priority; the analysis is $O(n)$ per task but the iteration itself may take multiple steps to converge, bounded in practice by the hyperperiod (LCM of all periods)

### Priority Assignment in Practice: RTOS Configuration

**Key Points**

- Most commercial/embedded RTOS APIs (FreeRTOS, Zephyr, VxWorks) expose priority as a small integer, with the convention of higher-number-means-higher-priority or the reverse varying by RTOS — this convention must be verified per-RTOS rather than assumed, since inverted assumptions are a common configuration bug
- Priority levels are typically a scarce, fixed-size resource (e.g., FreeRTOS's `configMAX_PRIORITIES`), so a system with many tasks of genuinely distinct criticality must either group tasks into priority bands or increase the configured priority range at build time
- Interrupt priorities are a separate namespace from task priorities on most microcontroller architectures (e.g., ARM Cortex-M's NVIC priority levels are distinct from RTOS task priorities), and the relationship between the two (whether any ISR always preempts any task, and how ISR priorities are internally ordered) must be understood per-platform rather than assumed uniform

```c
// FreeRTOS: illustrative task creation with explicit priority
xTaskCreate(
    vMotorControlTask,      // task function
    "MotorCtrl",            // name
    256,                    // stack depth (words)
    NULL,                   // parameters
    configMAX_PRIORITIES-1, // priority: highest in this example convention
    NULL);                  // task handle

xTaskCreate(
    vTelemetryTask,
    "Telemetry",
    256,
    NULL,
    tskIDLE_PRIORITY + 1,   // priority: low, just above idle
    NULL);
```

### Priority Assignment and Mixed-Criticality Systems

**Key Points**

- In a mixed-criticality system, tasks of differing safety/importance levels (e.g., a safety-interlock check versus a diagnostic logging task) share the same processor, and priority assignment alone is often an insufficient isolation mechanism, since a lower-criticality task at a lower priority can still interfere with a higher-criticality task through shared resources (bus contention, cache effects) even without violating scheduling priority order
- Approaches such as time/space partitioning (e.g., ARINC 653) or the priority ceiling protocol (introduced under real-time operating system concepts) address the resource-contention dimension that priority ordering by itself does not solve — priority assignment addresses "who runs next," not "who is allowed to affect whom" [Inference]

### Common Priority Assignment Pitfalls

**Example**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assigning priority by task "importance" rather than deadline tightness | A low-frequency but functionally critical task starves higher-frequency tasks unnecessarily, or vice versa | Assign priority by RM/DM period/deadline; handle importance via separate mechanisms (e.g., watchdogs) |
| Ignoring shared-resource blocking in schedulability analysis | RTA underestimates worst-case response time, missing a real deadline violation | Include blocking-time terms (from priority inheritance/ceiling protocols) in the RTA recurrence |
| Too many tasks at the same priority level | Scheduler falls back to round-robin or FIFO tie-breaking within that level, reintroducing non-determinism the priority scheme was meant to eliminate | Assign distinct priorities per genuinely distinct timing requirement; avoid grouping unrelated tasks at one level purely for convenience |
| Priority inversion left unmitigated on shared mutexes | Higher-priority task blocked for an unbounded duration by a lower-priority task via an intermediate task | Enable priority inheritance or priority ceiling protocol on all shared resources reachable by tasks of differing priority |

---

**Related Topics**

- Response-time analysis extensions incorporating blocking time from priority inheritance/ceiling protocols
- ARINC 653 time and space partitioning for certified mixed-criticality scheduling
- FreeRTOS/Zephyr scheduler internals and tick-based versus tickless idle scheduling
- Interrupt priority configuration on ARM Cortex-M NVIC and its interaction with RTOS task priorities
- Worst-case execution time (WCET) analysis techniques underlying accurate $C_i$ estimates
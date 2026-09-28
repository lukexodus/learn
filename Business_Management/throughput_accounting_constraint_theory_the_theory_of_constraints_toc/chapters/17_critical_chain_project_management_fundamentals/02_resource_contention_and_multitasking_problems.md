## Resource Contention and Multitasking Problems

### Overview

Resource contention occurs when two or more project tasks require the same resource (a person, machine, or skill set) at overlapping points in time, forcing a sequencing decision that pure logical-dependency scheduling does not capture. Multitasking — specifically the "bad" multitasking that results from resource contention across multiple simultaneous assignments — is identified in Critical Chain Project Management (CCPM) as one of the most significant and most underestimated sources of project delay, more damaging in aggregate than most individual task overruns.

### Resource Contention: Definition and Mechanics

**Key Points**

- Resource contention exists independently of technical/logical task dependencies. Two tasks, A and B, may have no predecessor relationship in the network diagram, yet both require the same specialist during the same window — creating a *resource dependency* the network diagram alone does not show.
- Standard Critical Path Method (CPM), before resource leveling is applied, calculates the critical path using only logical dependencies and typically assumes unlimited resource availability, which can understate the true minimum project duration when key resources are scarce or shared across multiple concurrent tasks or projects.
- **Resource leveling** is the process of adjusting a schedule to resolve contention, either by delaying one of the conflicting tasks (extending the schedule, if the resource is fixed) or by adding resource capacity (extending cost, if the schedule is fixed).
- In CCPM, resource contention is not treated as a secondary adjustment applied after the network is built — it is factored in during the initial identification of the **critical chain**, meaning the longest chain of dependent tasks after both logical and resource dependencies are resolved. This is the defining structural difference from CPM's separate, later-stage resource-leveling step.

**Example**

Consider two nominally independent tasks assigned to the same senior database engineer:

| Task | Duration | Logical Predecessor | Resource |
| --- | --- | --- | --- |
| Schema migration | 4 days | — | DB Engineer |
| Performance tuning on legacy system | 3 days | — | DB Engineer |

With no logical dependency between them, a naive CPM network might show both starting on day 1 in parallel. Because both require the same engineer, they cannot truly run concurrently; one must precede the other, extending the effective critical path by the duration of whichever task is sequenced second. Resource leveling — or, in CCPM terms, critical chain identification — surfaces this hidden dependency before the schedule is committed.

### Bad Multitasking and Its Cost

**Key Points**

- "Bad multitasking" in the CCPM sense refers specifically to a resource splitting attention across multiple task assignments by partially progressing one, switching to another when it stalls or a request arrives, then switching again — rather than completing tasks sequentially in full.
- Each task-switch carries a hidden cost: context-reacquisition time, loss of flow/momentum, and a tendency to deprioritize whichever task is not currently "on top," which lengthens the *elapsed* duration of every task being juggled even though the total *effort* required for each task may be unchanged.
- [Inference] The frequently cited illustrative model (originating with Goldratt) shows that even two tasks alternated in 50% increments can each take roughly twice as long to complete in elapsed time compared to being done sequentially and exclusively, and additional simultaneous assignments compound this effect further; exact multipliers are illustrative rather than a universal empirical constant and vary by task type, interruption cost, and individual working style.
- Multitasking is often organizationally *incentivized* rather than accidental: task owners facing multiple due dates from multiple project managers, each unaware of the others' claims on that resource's time, respond rationally by working on whichever request is most urgent or most recently escalated — producing exactly the switching behavior that extends every task's elapsed completion time.

**Example**

If a resource is assigned three tasks of 3 days' true effort each, and works on them via naive round-robin multitasking (one day on each, cycling), all three tasks might not complete until roughly day 9, and — critically — none of them completes *before* day 7 or 8, even though sequential execution would have delivered the first task after just 3 days and all three still by day 9.

### Illustrative Effect of Multitasking on Completion Timing

```mermaid
gantt
    title Sequential vs Multitasked Execution (svg_diagram)
    dateFormat  X
    axisFormat %d

    section Sequential
    Task 1 (3d effort)   :done, seq1, 0, 3
    Task 2 (3d effort)   :done, seq2, 3, 3
    Task 3 (3d effort)   :done, seq3, 6, 3

    section Multitasked (round robin)
    T1 day1 :active, m1a, 0, 1
    T2 day1 :active, m2a, 1, 1
    T3 day1 :active, m3a, 2, 1
    T1 day2 :active, m1b, 3, 1
    T2 day2 :active, m2b, 4, 1
    T3 day2 :active, m3b, 5, 1
    T1 day3 :active, m1c, 6, 1
    T2 day3 :active, m2c, 7, 1
    T3 day3 :active, m3c, 8, 1
```

Note: rendered here as raw Mermaid Gantt notation per the required fencing convention; when interpreted, it shows sequential execution delivering Task 1 at day 3, versus multitasked execution delivering no task before day 7–9, despite identical total effort.

### CCPM Countermeasures

**Key Points**

- **Relay-race work ethic:** resources are instructed to focus exclusively on their currently assigned critical-chain task until handoff, then move immediately to the next assigned task, rather than starting early on a future task or splitting time across concurrent requests.
- **Resource buffers:** advance notifications (not time padding in the schedule itself) are placed ahead of points where a constrained resource is needed on the critical chain, giving that resource warning to wrap up other commitments and be available exactly when needed — reducing the organizational pressure that drives ad hoc multitasking.
- **Single-project prioritization / staggered project release:** in multi-project CCPM environments, new projects are deliberately staggered rather than launched simultaneously, based on the availability of the most constrained shared resource (sometimes called the "drum resource," borrowing directly from TOC's Drum-Buffer-Rope production scheduling logic). This limits the number of concurrent claims on any single resource's time.
- **Elimination of task-level due dates:** because individual tasks are tracked via aggressive (50th-percentile) estimates with safety pooled in buffers rather than embedded per task, resources are not pressured by multiple simultaneous "deadlines" competing for attention — a major behavioral driver of bad multitasking under traditional scheduling.

### Resource Contention Resolution Flow

```mermaid
flowchart TD
    A[Build initial network diagram
logical dependencies only] --> B{Same resource required
by overlapping tasks?}
    B -- No --> C[No resource dependency
proceed with logical critical path]
    B -- Yes --> D[Insert resource dependency
sequence contending tasks]
    D --> E[Recompute longest chain
= Critical Chain]
    E --> F[Assign Resource Buffer
ahead of contended task]
    F --> G[Enforce relay-race execution
no early starts, no splitting]
```

**Conclusion**

Resource contention transforms a purely logical network diagram into an incomplete picture of true project duration, and left unaddressed it drives bad multitasking — a behavior pattern that lengthens elapsed task duration without any corresponding increase in total effort. CCPM treats resource contention as a first-class input to critical chain identification (rather than a downstream leveling exercise) and pairs this with explicit behavioral countermeasures — relay-race execution, resource buffers, and staggered project release — specifically because the delay caused by uncoordinated multitasking is frequently larger, and more avoidable, than delay caused by individual task estimation error.

**Related Topics**

- Resource Leveling versus Resource Smoothing in CPM
- The Critical Chain versus Critical Path Distinction
- Drum-Buffer-Rope Scheduling and the Drum Resource Concept
- Staggered Multi-Project Release in Multi-Project CCPM
- Buffer Management and the Project Buffer / Feeding Buffer / Resource Buffer Taxonomy
- Student Syndrome and Parkinson's Law as Companion Behavioral Effects
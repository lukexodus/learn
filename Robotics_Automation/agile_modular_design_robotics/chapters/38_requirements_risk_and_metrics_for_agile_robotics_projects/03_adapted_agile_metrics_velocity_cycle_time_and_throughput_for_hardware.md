## Adapted Agile Metrics: Velocity, Cycle Time, and Throughput for Hardware


### Overview

Standard agile metrics — velocity, cycle time, and throughput — were designed around software work items with relatively homogeneous, compressible durations. Applying them unmodified to hardware-inclusive robotics teams produces misleading signals, because hardware tasks have externally-imposed durations (fabrication lead time, supplier shipping, curing/testing time) that cannot be compressed by adding effort, unlike most software tasks. This reference covers how each core metric must be adapted, and what additional metrics fill the gaps standard agile metrics leave uncovered.

### Why Standard Metrics Break Down for Hardware

**Key Points**

- Velocity assumes story points roughly correlate with effort, and that a team's point-completion rate per sprint is a meaningful capacity signal; a hardware task's duration is often dominated by external wait time (shipping, fabrication queue) rather than team effort, so story points poorly capture its true schedule impact
- Cycle time assumes a task can be started as soon as capacity is available; a hardware task is frequently blocked on an external delivery regardless of team capacity, decoupling cycle time from team performance
- Throughput (items completed per unit time) can be distorted by a single long-lead hardware item sitting "in progress" for multiple sprints while many small software items complete around it, making raw throughput comparisons across sprints unreliable without segmentation

### Velocity: Adaptations for Hardware-Inclusive Teams

#### Problem with Unmodified Story Points

**Key Points**

- Story points are meant to capture relative complexity/effort, but a hardware task's actual duration is frequently dominated by wait time the team does not control, so two tasks with identical point estimates can have wildly different actual completion times
- Averaging velocity across sprints that contain different mixes of hardware and software work produces a metric whose meaning shifts depending on which sprint happened to contain more wait-time-heavy hardware tasks

#### Adapted Approaches

**Key Points**

- **Split story points and lead-time estimates**: track two separate numbers per hardware-dependent task — a story point estimate (team effort) and a separate lead-time estimate (external wait time) — and report velocity only against the effort component, tracking lead time separately as a schedule risk factor
- **Segmented velocity by discipline**: report velocity separately for software/firmware work versus hardware-dependent work, rather than a single blended number, so that a slow hardware-heavy sprint does not appear to represent an unexplained software velocity drop
- **Weighted or "true-up" velocity**: some teams weight hardware task points down relative to software points to reflect that team effort (as opposed to wait time) is a smaller fraction of the task's calendar duration, though this requires ongoing calibration and is not a standardized industry formula [Inference — specific weighting factors are organization-calibrated rather than derived from a universal standard]

```mermaid
flowchart LR
    A[Task: 5 points] --> B{Hardware or Software?}
    B -->|Software| C[Velocity: 5 points, cycle time ≈ effort]
    B -->|Hardware| D[Velocity: 5 points effort + separate 10-day lead-time tag]
```

### Cycle Time: Separating Wait Time from Active Work Time

**Key Points**

- Cycle time in pure software contexts typically measures elapsed time from "work started" to "work completed," implicitly assuming most of that elapsed time is active work
- For hardware tasks, cycle time should be decomposed into active work time (design, assembly, testing performed by the team) and wait time (fabrication queue, shipping, external vendor turnaround), since blending them obscures whether a slow cycle time reflects a team bottleneck or an external constraint
- A useful visualization is a cumulative flow diagram with an explicit "waiting on external delivery" state distinct from "in progress" and "blocked (internal)," so wait-time-dominated tasks are visually distinguishable from genuinely stalled work

```mermaid
flowchart LR
    A[To Do] --> B[In Progress: Active Work]
    B --> C[Waiting: External Delivery/Fabrication]
    C --> D[In Progress: Active Work Resumed]
    D --> E[Done]
```

**Key Points**

- Reporting median and 85th/95th percentile cycle time (rather than a simple average) better reflects hardware task duration, since hardware wait times tend to have a long-tail distribution (most parts arrive on schedule, but a subset experience significant supplier delay), and averages are distorted by these outliers more than percentile-based reporting

### Throughput: Segmentation and Weighted Reporting

**Key Points**

- Raw throughput (count of items completed per sprint) should be segmented by work type (mechanical, electrical/firmware, software) rather than reported as a single blended count, since a sprint completing many small software tickets alongside one long-running hardware item will misleadingly appear highly productive by count alone
- A "cost of delay weighted throughput" — weighting completed items by their business/schedule impact rather than counting all items equally — helps prevent the appearance that completing many trivial items outweighs completing one high-impact but low-count hardware milestone
- Throughput trends are most meaningful when tracked over a rolling multi-sprint window rather than sprint-to-sprint, since hardware lead times routinely span more than one sprint boundary, making single-sprint throughput comparisons noisy

### Additional Metrics Specific to Hardware-Inclusive Teams

| Metric | Definition | Purpose |
| --- | --- | --- |
| Lead time to fabrication | Time from design freeze to physical part availability | Surfaces fabrication/supplier bottlenecks distinct from team effort |
| Integration pass rate | Percentage of hardware-software integration attempts succeeding without rework | Signals interface/ICD quality and cross-discipline coordination health |
| Hardware rework rate | Frequency of physical parts requiring re-fabrication due to design or tolerance error | Signals design review and tolerance-analysis effectiveness |
| Blocked-on-hardware time | Aggregate time software/firmware work sits blocked awaiting a physical deliverable | Surfaces hardware-runway planning effectiveness |
| Critical-path slip rate | Frequency and magnitude of critical-path dependency delays per sprint/milestone | Signals dependency-mapping accuracy at planning time |

### Building a Balanced Metrics Dashboard

**Key Points**

- No single metric captures hardware-inclusive team health; a balanced dashboard typically combines segmented velocity, wait-time-decomposed cycle time, segmented throughput, and at least one hardware-specific metric (e.g., integration pass rate) to avoid over-indexing on any single number
- Metrics should be presented alongside their intended decision use, since a metric collected without a clear decision it informs tends to become either ignored or, worse, optimized for its own sake (e.g., a team inflating story point estimates to protect an apparent velocity number)
- Retrospectives are the appropriate venue for questioning whether a metric is still measuring what it was intended to measure, particularly as the ratio of hardware-to-software work shifts across a program's lifecycle (heavier hardware-dependent early, heavier software-dependent later)

```mermaid
flowchart TD
    A[Segmented Velocity] --> E[Team Health Dashboard]
    B[Decomposed Cycle Time] --> E
    C[Segmented Throughput] --> E
    D[Hardware-Specific Metrics] --> E
    E --> F[Sprint Planning + Retrospective Decisions]
```

### Common Anti-Patterns

**Key Points**

- **Comparing velocity across sprints with different hardware/software work mixes without segmentation**: produces the false impression of a productivity change when the actual driver was a shift in the ratio of wait-time-dominated to effort-dominated work
- **Using average cycle time when the underlying distribution is long-tailed**: a small number of severely delayed hardware deliveries can dominate an average, masking that the median task is proceeding on schedule, or vice versa
- **Treating hardware wait time as a team performance failure**: penalizing a team's apparent velocity or cycle time for externally-imposed supplier delays discourages honest reporting and incentivizes hiding hardware dependencies rather than surfacing them
- **Optimizing story-point inflation to protect a velocity number**: when velocity is used punitively rather than diagnostically, teams tend to adjust estimates to preserve an appearance of stable output rather than to reflect genuine task complexity
- **No hardware-specific metrics at all**: relying solely on adapted versions of software metrics leaves genuine hardware-specific risk signals (rework rate, integration pass rate) completely uncaptured

**Related Topics**

- Managing dependencies between disciplines within a sprint
- Risk identification for hardware-software co-development
- Requirements elicitation and management in agile robotics
- Definition of Done for hardware-software co-developed systems
- Cumulative flow diagrams and Kanban metrics adaptation
- Communication rituals for interdisciplinary agile teams
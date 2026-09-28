## Production Planning and Detailed Scheduling

### Overview

Production Planning and Detailed Scheduling (PP/DS) is the operational layer of an Advanced Planning System that converts a feasible supply plan into an executable, sequenced production schedule at the resource level. Where Supply Network Planning determines *what* to produce at *which* plant, PP/DS determines the precise *order and timing* of operations on specific machines, lines, and labor resources.

**Key Points**

- PP/DS operates at finite capacity and typically at a much finer time granularity (minutes/hours) than SNP (days/weeks)
- It explicitly models sequence-dependent constraints — setup times, changeovers, tooling availability — that upstream planning layers abstract away
- Output feeds directly to shop-floor execution (MES) and back-flushes actuals into ERP for costing and inventory transactions

### Position in the Planning Cascade

```mermaid
flowchart TD
    A[S&OP / Tactical Plan] --> B[Supply Network Planning - SNP]
    B --> C[Production Planning - Aggregate]
    C --> D[Detailed Scheduling - PP/DS]
    D --> E[MES / Shop Floor Execution]
    E -.Actuals.-> D
    D -.Feasibility Constraints.-> C
```

### Core Functional Components

#### 1. Production Planning (Aggregate/Lot-Sizing Layer)

Determines production quantities and lot sizes per period, without yet sequencing individual operations.

- **Lot-Sizing Rules**: fixed order quantity, period order quantity, lot-for-lot, Economic Order Quantity (EOQ)-based sizing
- **Time Fences**: frozen zone (no changes allowed), firm zone (changes require approval), and flexible zone (planner discretion)

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where $D$ is annual demand, $S$ is setup/ordering cost per lot, and $H$ is holding cost per unit per year.

#### 2. Detailed Scheduling (Sequencing Layer)

Assigns specific start/end times to individual operations on specific resources, respecting all constraints simultaneously.

**Key Points**

- Works from the **routing** (sequence of operations, resource assignments, standard times) rather than just the BOM
- Considers resource calendars (shift patterns, planned downtime, maintenance windows)
- Resolves resource contention when multiple orders compete for the same machine/labor pool

### Scheduling Constraint Types

| Constraint Type | Description | Example |
| --- | --- | --- |
| Resource Capacity | Finite machine/labor availability per time bucket | Machine available 16 hrs/day across 2 shifts |
| Sequence-Dependent Setup | Changeover time depends on the transition between specific job types | Color changeover: white-to-black faster than black-to-white |
| Precedence/Routing | Operations within an order must follow a fixed sequence | Cut → Weld → Paint → Assemble |
| Material Availability | Required components/sub-assemblies must be on-hand before start | Component shortage delays downstream operation |
| Tooling/Fixture Availability | Shared tooling limits parallel execution | Only 2 of 5 machines have compatible fixture |
| Campaign/Batch Constraints | Minimum/maximum batch run lengths | Chemical process requires minimum 8-hour campaign run |

### Scheduling Algorithms and Techniques

#### Finite Capacity Scheduling

Explicitly respects resource capacity limits — an order cannot be scheduled beyond what a resource can physically process in the available window.

#### Forward vs. Backward Scheduling

- **Forward Scheduling**: starts from the earliest possible start date and schedules operations sequentially forward, showing the earliest completion date
- **Backward Scheduling**: starts from the required due date and schedules operations backward, revealing the latest possible start date
- **Bidirectional/Pegging-Based**: combines both to identify the feasible scheduling window and flag infeasibilities where forward and backward dates conflict

```mermaid
gantt
    dateFormat  YYYY-MM-DD
    title Forward vs Backward Scheduling Example
    section Forward (from today)
    Cut       :a1, 2026-10-01, 2d
    Weld      :a2, after a1, 3d
    Paint     :a3, after a2, 2d
    section Backward (from due date)
    Cut       :b1, 2026-10-05, 2d
    Weld      :b2, after b1, 3d
    Paint     :b3, after b2, 2d
```

#### Sequence-Dependent Setup Optimization

Formulated as a variant of the traveling-salesman/job-sequencing problem, where the objective minimizes total changeover time or cost:

$$\min \sum_{i,j} s_{ij} z_{ij}$$

Where $s_{ij}$ is the setup cost/time transitioning from job $i$ to job $j$, and $z_{ij}$ is a binary variable indicating job $j$ immediately follows job $i$ on the resource.

#### Heuristic Dispatching Rules

Used when full optimization is too slow for real-time re-scheduling needs:

| Rule | Logic |
| --- | --- |
| Earliest Due Date (EDD) | Prioritize the order with the nearest due date |
| Shortest Processing Time (SPT) | Prioritize the shortest job first to minimize average flow time |
| Critical Ratio | Prioritize based on (time remaining) / (work remaining) |
| Least Setup / Family Grouping | Sequence jobs to minimize changeovers by grouping similar setups |

#### Optimization-Based Scheduling

For complex multi-resource, multi-constraint problems, Mixed-Integer Programming or metaheuristics (genetic algorithms, tabu search, simulated annealing) generate near-optimal sequences where exact heuristic rules fall short. [Inference — the specific algorithm choice is highly implementation-dependent; vendor engines rarely disclose exact solver internals publicly]

### Bottleneck and Constraint Management

Detailed scheduling often applies **Theory of Constraints (TOC)** principles, focusing optimization effort on the bottleneck resource since it governs total system throughput.

**Key Points**

- **Drum-Buffer-Rope**: the bottleneck ("drum") sets the pace; a "buffer" protects it from starvation; non-bottleneck resources are paced ("rope") to the drum's rhythm
- Scheduling non-bottleneck resources to run at maximum local efficiency, independent of the bottleneck's pace, typically increases work-in-process without increasing actual throughput

### Interfaces to Other Systems

```mermaid
flowchart LR
    ERP[ERP: Planned Orders, BOM, Routing] --> PPDS[PP/DS Engine]
    SNP[Supply Network Planning] --> PPDS
    PPDS --> MES[MES: Dispatch List, Work Instructions]
    MES -.Actual Start/Stop, Scrap.-> PPDS
    PPDS -.Capacity Feasibility Feedback.-> SNP
```

**Key Points**

- Consumes: planned orders, BOM, routings, resource master data, and material availability from ERP/SNP
- Publishes: dispatch lists and detailed schedules to MES for shop-floor execution
- Receives back: actual start/stop times, scrap/yield data, and downtime events, which trigger rescheduling when deviations exceed tolerance thresholds

### Rescheduling and Reactive Planning

Real-world execution rarely matches the plan exactly — machine breakdowns, material shortages, and rush orders require reactive rescheduling.

- **Full Reschedule**: regenerate the entire schedule from the current point forward; most disruptive to stability but potentially most optimal
- **Partial/Local Reschedule**: only re-sequence the affected resource and its immediate downstream dependencies, minimizing disruption to unaffected orders
- **Schedule Stability Metrics**: measure how much a reschedule changes previously committed dates, since excessive schedule "nervousness" undermines shop-floor and supplier trust in the plan

$$\text{Nervousness} = \sum_{o} \lvert \text{NewStartDate}_o - \text{OldStartDate}_o \rvert$$

### Finite Scheduling vs. MRP-Style Infinite Loading

| Aspect | MRP (Infinite Capacity) | PP/DS (Finite Capacity) |
| --- | --- | --- |
| Capacity Check | Not enforced during netting; checked separately (CRP) | Enforced during schedule generation |
| Time Granularity | Typically daily/weekly buckets | Minutes/hours, continuous time |
| Sequencing | None — only quantities and dates per period | Explicit operation sequencing on resources |
| Setup Times | Generally ignored or roughly estimated | Explicitly modeled, often sequence-dependent |

### Common Implementation Pitfalls

- **Inaccurate routing/standard time data**: scheduling quality is bounded by the accuracy of underlying routing and time-standard master data; garbage-in produces an infeasible-looking but "optimized" schedule
- **Ignoring changeover costs in lot-sizing decisions**: aggregate production planning that ignores sequence-dependent setups can generate lot sizes that look efficient in aggregate but create excessive changeovers at the detailed level
- **Over-frequent full rescheduling**: regenerating the entire schedule on every minor disruption creates instability that shop-floor supervisors learn to distrust and override manually
- **Treating the bottleneck as static**: bottlenecks shift as product mix and demand change; a scheduling policy tuned for last quarter's bottleneck may misallocate priority this quarter

### Best Practices

- Maintain accurate, regularly validated routing and resource master data — this is the single largest driver of schedule quality
- Apply Theory of Constraints thinking: focus optimization effort on the actual bottleneck, not uniformly across all resources
- Use partial/local rescheduling by default; reserve full reschedules for major disruptions
- Track schedule nervousness as a KPI, not just adherence-to-plan, to balance optimality against shop-floor stability
- Align lot-sizing decisions at the aggregate planning layer with actual changeover costs recognized at the detailed scheduling layer

**Next Steps**

- Theory of Constraints and Drum-Buffer-Rope Scheduling
- MES Integration and Shop-Floor Data Capture
- Capacity Requirements Planning (CRP) vs. Finite Scheduling
- Sequence-Dependent Setup Optimization Techniques
- Schedule Stability and Nervousness Metrics
- Routing and Resource Master Data Governance
## Advanced Planning and Scheduling Concepts


### Definition and Position in the Planning Hierarchy

**Key Points**

- Advanced Planning and Scheduling (APS) refers to a class of software and methodology that performs simultaneous, constraint-based planning across materials, capacity, and time — layered on top of or integrated with core MRP/ERP transaction systems.
- Unlike classical MRP, which performs infinite-capacity, sequential (material-then-capacity) planning, APS performs finite-capacity, simultaneous planning, respecting material availability and resource constraints concurrently.
- APS typically sits above ERP in the planning hierarchy: ERP holds the transactional system of record (inventory, orders, BOMs, routings), while APS consumes that data to generate feasible, optimized schedules that are then executed back through the ERP shop-floor control module.

### Core Architectural Difference: MRP vs. APS

| Dimension | Classical MRP | APS |
| --- | --- | --- |
| Capacity assumption | Infinite | Finite |
| Material and capacity planning | Sequential (material first, capacity checked after via CRP) | Simultaneous |
| Scheduling logic | Backward scheduling from due date, fixed lead times | Forward, backward, or bidirectional; variable/queue-based lead times |
| Optimization | None (feasibility-only, generates exception messages) | Objective-function-driven (minimize tardiness, maximize throughput, minimize changeovers) |
| Solve method | Rule-based netting logic | Constraint-based algorithms (heuristics, linear programming, genetic algorithms, constraint propagation) |
| Recalculation | Full regeneration or net-change batch run | Often near-real-time or rapid what-if re-optimization |

### Core APS Concepts

#### 1. Finite Capacity Scheduling (FCS)

APS assigns operations to specific time slots on specific resources, respecting that a resource cannot be loaded beyond its actual available capacity in any given time bucket — producing a schedule that is executable as generated, rather than requiring the manual leveling described under Capacity Leveling and Smoothing.

#### 2. Simultaneous Material and Capacity Netting

APS engines check material availability and resource availability together when placing an operation, rather than MRP's approach of planning material first and only discovering capacity conflicts afterward via a separate CRP run.

#### 3. Constraint-Based Optimization

APS uses solver algorithms operating against defined objective functions and constraints:

- **Objective functions**: minimize total tardiness, maximize on-time delivery, minimize total changeover time, maximize throughput, minimize WIP.
- **Constraints**: resource capacity, material availability, precedence relationships (routing sequence), due dates, resource eligibility (which machines/labor can perform which operations).
- Common solving approaches include heuristic dispatching rules, linear/mixed-integer programming, constraint propagation, and metaheuristics (genetic algorithms, simulated annealing) for large, complex scheduling problems. [Inference] The specific algorithm choice is generally a vendor implementation decision balancing solve speed against solution optimality, and is rarely exposed as a configurable choice to end users.

#### 4. What-If Simulation

APS systems allow planners to simulate the impact of a proposed change (a rush order, a machine breakdown, a material delay) against the current schedule before committing it, showing downstream ripple effects across the finite schedule.

#### 5. Alert-Driven Exception Management

Rather than requiring planners to manually review load reports, APS systems generate prioritized alerts when a constraint violation occurs (e.g., a due date will be missed, a resource is double-booked), directing planner attention to genuine exceptions.

```mermaid
flowchart TD
    A[ERP: Orders, BOM, Routing, Inventory Master Data] --> B[APS Engine]
    B --> C[Simultaneous Material + Capacity Netting]
    C --> D[Constraint-Based Optimization Solver]
    D --> E{Objective Function}
    E --> E1[Minimize Tardiness]
    E --> E2[Maximize Throughput]
    E --> E3[Minimize Changeovers]
    D --> F[Finite, Executable Schedule]
    F --> G[Exception Alerts to Planner]
    F --> H[Schedule Pushed Back to ERP Shop Floor Control]
    G --> I[Planner What-If Simulation]
    I --> B
```

### Scheduling Strategies within APS

- **Forward scheduling**: Starts from the earliest possible start date and schedules operations forward in time; used when the goal is earliest completion or when material becomes available at a known point.
- **Backward scheduling**: Starts from the due date and schedules operations backward; used to determine the latest possible start that still meets the due date (similar to MRP's default logic, but respecting finite capacity).
- **Bidirectional/bottleneck-centric scheduling**: Schedules the bottleneck resource first (forward or backward), then schedules upstream and downstream non-bottleneck operations around the fixed bottleneck schedule — directly operationalizing Drum-Buffer-Rope logic (see Bottleneck Identification and Management) within the APS engine.

### Integration Architecture

APS is typically deployed in one of three integration patterns:

1. **Embedded/native module**: APS functionality built directly into the ERP suite, sharing the same database (common in modern ERP suites offering integrated planning modules).
2. **Bolt-on best-of-breed**: A separate specialized APS product integrated to the ERP via APIs or middleware, exchanging master data and transactional data on a scheduled or real-time basis.
3. **Cloud-based planning-as-a-service**: APS delivered as a SaaS layer, with ERP data synchronized via APIs; increasingly common for mid-market implementations seeking APS capability without a full ERP replacement.

[Unverified] The relative market share and adoption trend between these three patterns shifts over time as ERP vendors continue to expand native planning capabilities; this is not treated as a stable, citable fact.

### Quantitative Example

**Example**

A job shop has two machines and three jobs, each requiring sequential operations on both machines. Classical MRP with fixed lead times would schedule each job independently against infinite capacity, likely producing an infeasible plan with all three jobs requiring Machine 1 simultaneously.

An APS engine applying a finite-capacity forward-scheduling heuristic (e.g., Shortest Processing Time dispatching rule) sequences the jobs:

| Job | Machine 1 Start | Machine 1 End | Machine 2 Start | Machine 2 End |
| --- | --- | --- | --- | --- |
| Job A | 0:00 | 2:00 | 2:00 | 3:30 |
| Job B | 2:00 | 3:30 | 3:30 | 5:00 |
| Job C | 3:30 | 5:00 | 5:00 | 6:00 |

The resulting schedule is immediately executable — no machine is double-booked at any point — which distinguishes the APS output from an MRP-only plan that would require manual CRP-driven leveling to become feasible.

### Implementation Considerations

- **Data quality dependency**: APS optimization quality is highly sensitive to the accuracy of routing times, resource calendars, and BOM data; poor master data produces mathematically "optimal" schedules that are practically infeasible.
- **Change management**: Planners accustomed to MRP's exception-message, manual-adjustment workflow often require significant retraining to trust and effectively override APS-generated schedules.
- **Computational scalability**: Very large, high-mix production environments can face solve-time trade-offs between schedule optimality and the speed required for near-real-time re-planning; most commercial APS systems use heuristic approximations rather than pure optimal solvers for large problem sizes to keep solve times practical.

### Related Topics

- Bottleneck Identification and Management
- Drum-Buffer-Rope Scheduling and Theory of Constraints
- Rough-Cut Capacity Planning (RCCP) vs. Capacity Requirements Planning (CRP)
- Capacity Leveling and Smoothing
- Finite vs. Infinite Capacity Scheduling
- Dispatching Rules in Job Shop Scheduling
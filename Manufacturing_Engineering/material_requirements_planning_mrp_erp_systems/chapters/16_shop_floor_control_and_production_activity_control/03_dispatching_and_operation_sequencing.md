## Dispatching and Operation Sequencing

### Definition and Purpose

**Key Points**

- Dispatching is the real-time shop-floor function of determining which job an operator or machine should work on next at a given work center, given multiple released orders competing for the same resource.
- Operation sequencing is the broader determination of job order/priority at a resource, typically expressed through a **dispatch list** — a ranked, continuously updated list of operations waiting at a work center.
- Dispatching operates at the finest granularity of Production Activity Control (PAC), translating the released production order (see Production Order Creation, Release, and Closing) into a specific, moment-to-moment execution sequence on the floor.

### Position in the Planning-to-Execution Hierarchy

Dispatching sits at the bottom of the planning hierarchy, downstream of higher-level, longer-horizon decisions:

```mermaid
flowchart TD
    A[MPS - Master Production Schedule] --> B[MRP - Material Requirements Planning]
    B --> C[CRP - Capacity Requirements Planning]
    C --> D[APS / Finite Scheduling - see Advanced Planning and Scheduling]
    D --> E[Production Order Release]
    E --> F[Dispatch List Generation at Work Center]
    F --> G[Operator Selects/Executes Next Operation]
    G --> H[Actuals Reported Back to ERP]
```

Where APS generates a full finite schedule days or weeks ahead, dispatching operationalizes that schedule (or, in simpler ERP configurations without APS, operationalizes MRP's due-date logic directly) into moment-by-moment floor decisions, adjusting for real-time conditions the higher-level schedule could not anticipate (a machine going down, an operator absence, an expedited order).

### Dispatching Rules (Priority Sequencing Logic)

Dispatching rules are algorithms that assign a priority value to each waiting operation at a work center, determining processing sequence:

| Rule | Logic | Typical Objective |
| --- | --- | --- |
| First-Come-First-Served (FCFS) | Process in arrival order | Simplicity, fairness perception |
| Shortest Processing Time (SPT) | Process shortest operation time first | Minimize average flow time/WIP |
| Earliest Due Date (EDD) | Process nearest due date first | Minimize maximum lateness |
| Critical Ratio (CR) | Process lowest $CR = \frac{\text{Due Date} - \text{Now}}{\text{Remaining Lead Time}}$ first | Balance urgency against remaining work |
| Slack Time Remaining (STR) | Process least slack (due date minus remaining processing time) first | Prioritize genuinely at-risk jobs |
| Least Setup/Similar Setup | Sequence jobs to minimize changeovers between similar setups | Maximize effective capacity (complements SMED) |
| Queue Ratio | Prioritize based on ratio of queue time remaining downstream to processing time remaining | Balance flow across multiple downstream work centers |

#### Critical Ratio Calculation Example

**Example**

Three jobs are queued at a work center. Current date is Day 10.

| Job | Due Date | Remaining Lead Time (days) | Critical Ratio |
| --- | --- | --- | --- |
| Job A | Day 14 | 3 | $(14-10)/3 = 1.33$ |
| Job B | Day 12 | 3 | $(12-10)/3 = 0.67$ |
| Job C | Day 20 | 2 | $(20-10)/2 = 5.00$ |

Job B has the lowest critical ratio (0.67, indicating less time remaining than work remaining — at risk of lateness) and is dispatched first. Job C, despite the furthest due date, has ample slack relative to its short remaining lead time and is dispatched last.

### Static vs. Dynamic Dispatching

- **Static dispatch rules**: Priority is calculated once (e.g., at order release) and does not change as conditions evolve; simple to implement but can become stale as the shop floor situation shifts.
- **Dynamic dispatch rules**: Priority is recalculated continuously or at each decision point using current data (today's date, current queue status, updated due dates), reflecting real-time shop conditions — Critical Ratio and Queue Ratio are inherently dynamic since their numerator/denominator change daily.

### Dispatch List Generation and Management

A dispatch list is typically generated per work center, listing all operations currently queued or soon-to-arrive, ranked by the selected priority rule, and refreshed on a defined cadence (real-time, hourly, or shift-start).

#### Standard Dispatch List Data Elements

- Order number, item, and operation number.
- Priority rank/value (per the active dispatching rule).
- Setup and run time estimates.
- Material availability status flag (confirms components are staged/available, preventing dispatch of an operation that will immediately stall).
- Downstream queue status (informs Queue Ratio-based rules).

### Sequencing for Setup Minimization

A specialized sequencing objective — distinct from due-date-driven rules — groups jobs sharing similar tooling, material, or setup parameters consecutively at a work center to minimize total changeover time, directly extending the setup-time reduction achieved through SMED (see Setup Reduction and SMED) with a sequencing-level lever:

$$\text{Total Changeover Time} = \sum_{i=1}^{n-1} s(j_i, j_{i+1})$$

where $s(j_i, j_{i+1})$ is the setup time required to transition from job $j_i$ to job $j_{i+1}$; this is a form of the classical Traveling Salesman-family sequencing problem, and for non-trivial job counts is typically solved with heuristics rather than exhaustive search.

### Integration with Bottleneck and Constraint Management

Dispatching at a **bottleneck** resource carries outsized importance: since bottleneck capacity is the system's throughput ceiling (see Bottleneck Identification and Management), any idle time or poor sequencing at the bottleneck is unrecoverable capacity loss for the entire system. Bottleneck-aware dispatching typically applies:

- Priority to jobs that keep the bottleneck continuously fed (never-starve rule), often overriding standard due-date logic.
- Setup-minimizing sequencing more aggressively at the bottleneck than at non-constrained resources, since setup time recovered at the bottleneck is a direct system throughput gain, while setup time recovered at a non-bottleneck resource may not change overall system output.

At non-bottleneck resources, dispatching priority is intentionally subordinated to the bottleneck's pace (per TOC's "Subordinate" step) rather than optimized for local efficiency, since locally optimizing a non-constraint resource can increase WIP without increasing system throughput.

### ERP/MOM System Support

- **Manufacturing Execution Systems (MES) / Manufacturing Operations Management (MOM)**: Typically own real-time dispatch list generation and refresh, integrated with ERP for order/routing master data and feeding actuals back to ERP for costing and inventory.
- **Configurable dispatch rules**: Most ERP/MES systems allow work-center-level or plant-level configuration of the active dispatching rule, sometimes allowing different rules at bottleneck vs. non-bottleneck resources.
- **Visual dispatch boards**: Digital display boards (Andon-style or dashboard-based) surface the current dispatch list, priority, and status to floor supervisors and operators in real time.

### Common Failure Modes

- **Rule mismatch with objective**: Applying a pure due-date rule (EDD) without considering setup similarity can create excessive changeovers if due dates happen to interleave dissimilar setups — a preventable cost when a hybrid rule (e.g., EDD-within-setup-family grouping) is available.
- **Ignoring material readiness**: Dispatching an operation that is technically next in priority but lacks staged material simply idles the resource; dispatch logic should filter or flag operations with unmet material availability rather than presenting them as dispatchable.
- **Over-frequent rule switching**: Constantly changing the active dispatching rule in response to short-term pressures undermines the predictability that downstream planning (and supplier commitments under Dual Sourcing/SRM arrangements) depends on.

### Related Topics

- Production Order Creation, Release, and Closing
- Bottleneck Identification and Management
- Setup Reduction and SMED
- Advanced Planning and Scheduling Concepts
- Manufacturing Execution Systems (MES) and Real-Time Data Collection
- Drum-Buffer-Rope Scheduling and Theory of Constraints
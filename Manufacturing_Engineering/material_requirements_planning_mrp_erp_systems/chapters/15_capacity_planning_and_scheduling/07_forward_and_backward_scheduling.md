## Forward and Backward Scheduling

### Overview

Forward scheduling and backward scheduling are the two fundamental time-phasing methods used to convert an order's quantity and routing into a set of specific operation start and finish dates. Both techniques answer the same underlying question — *when should each operation on an order occur?* — but they anchor the calculation from opposite ends of the timeline. Forward scheduling starts from a known start date and calculates forward to determine completion; backward scheduling starts from a required due date and calculates backward to determine when work must begin. This choice directly determines the dates used in MRP planned order generation, CRP load placement, and shop floor dispatch lists.

### Core Definitions

- **Key Points**
  - **Forward scheduling**: begins at the earliest possible start date (e.g., material availability date, order release date) and schedules each operation sequentially forward through the routing, determining the earliest possible completion date
  - **Backward scheduling**: begins at the required due date and schedules each operation sequentially backward through the routing, determining the latest possible start date that still meets the due date
  - Both methods use the same routing-derived time components per operation: **queue time, setup time, run time, and move time**
  - The choice of method affects where slack/float exists in the schedule and how orders are prioritized when capacity is constrained

### Time Components per Operation

Each operation's duration is built from four standard elements:

$$T_{op} = Q_t + S_t + (Q \times R_t) + M_t$$

Where:

- $Q_t$ = queue time (time waiting before the operation can start, due to work center backlog)
- $S_t$ = setup time (time to prepare the work center/machine for the operation, largely independent of quantity)
- $Q$ = order quantity
- $R_t$ = run time per unit
- $M_t$ = move time (time to transport the output to the next operation/work center)

Total order lead time across all operations is the sum of each operation's time, plus any additional buffer:

$$LT_{order} = \sum_{i=1}^{n} T_{op_i}$$

### Forward Scheduling — Mechanics

Forward scheduling starts from a defined start point — typically the date all required materials become available, or the planned order release date — and adds each operation's time sequentially, moving forward through the routing to arrive at a projected completion date.

**Calculation logic (per operation, moving forward):**

$$Start_{op_{i+1}} = Finish_{op_i}$$



$$Finish_{op_i} = Start_{op_i} + T_{op_i}$$

**Example**

Order released (materials available) on Day 1. Routing has three operations:

| Operation | Queue | Setup | Run (Qty × Rate) | Move | Total |
| --- | --- | --- | --- | --- | --- |
| 10 - Cut | 1 day | 0.5 day | 2 days | 0.5 day | 4 days |
| 20 - Weld | 1 day | 1 day | 3 days | 0.5 day | 5.5 days |
| 30 - Paint | 2 days | 0.5 day | 1.5 days | 0.5 day | 4.5 days |

Forward-scheduled result:

- Operation 10: Day 1 → Day 5
- Operation 20: Day 5 → Day 10.5
- Operation 30: Day 10.5 → Day 15

**Projected completion: Day 15.** If the customer due date is Day 20, forward scheduling reveals 5 days of slack; if the due date is Day 12, forward scheduling reveals the order will be **late by 3 days** under normal lead times — visible early, while there may still be time to expedite.

```mermaid
gantt
    title Forward Scheduling from Release Date (svg_diagram)
    dateFormat X
    axisFormat %s
    section Operation 10 - Cut
    Queue+Setup+Run+Move :a1, 1, 4
    section Operation 20 - Weld
    Queue+Setup+Run+Move :a2, 5, 6
    section Operation 30 - Paint
    Queue+Setup+Run+Move :a3, 11, 5
```

### Backward Scheduling — Mechanics

Backward scheduling starts from the order's required due date and subtracts each operation's time sequentially, moving backward through the routing (in reverse operation sequence) to determine the latest date each operation — and the order overall — must start.

**Calculation logic (per operation, moving backward):**

$$Finish_{op_{i-1}} = Start_{op_i}$$



$$Start_{op_i} = Finish_{op_i} - T_{op_i}$$

**Example (same order, same routing, due date = Day 20):**

Backward-scheduled result (working from Day 20 backward through Operation 30, then 20, then 10):

- Operation 30: Day 15.5 → Day 20
- Operation 20: Day 10 → Day 15.5
- Operation 10: Day 6 → Day 10

**Required start date: Day 6.** This tells the planner materials must be available and the order released no later than Day 6 to meet the Day 20 due date, given standard lead times — with 5 days of built-in slack before that hard start point (since materials are available Day 1 in this example).

```mermaid
gantt
    title Backward Scheduling from Due Date Day 20 (svg_diagram)
    dateFormat X
    axisFormat %s
    section Operation 10 - Cut
    Queue+Setup+Run+Move :b1, 6, 4
    section Operation 20 - Weld
    Queue+Setup+Run+Move :b2, 10, 6
    section Operation 30 - Paint
    Queue+Setup+Run+Move :b3, 16, 4
```

### Side-by-Side Comparison

| Aspect | Forward Scheduling | Backward Scheduling |
| --- | --- | --- |
| Anchor point | Known start date (material availability, release date) | Required due date |
| Calculates | Earliest possible completion date | Latest possible start date |
| Direction through routing | First operation → last operation | Last operation → first operation |
| Reveals | How early the order could finish / whether it will be late if urgent | How late work can start and still hit the due date |
| Slack/float | Appears at the end (between projected finish and due date) | Appears at the beginning (between material availability and required start) |
| Typical use in MRP | Used when release date is fixed/known and completion is the unknown (e.g., "start ASAP" orders, capacity-constrained release) | Default method used by MRP for planned order date-offsetting, since MRP works backward from independent/dependent demand due dates |
| Risk if used inappropriately | Can generate unnecessarily early completions, tying up WIP and capacity sooner than needed | Can compress start dates into the past if lead time exceeds available time-to-due-date, producing "past due" planned orders |

### Why MRP Defaults to Backward Scheduling

Material Requirements Planning inherently works from a known requirement (a due date driven by the MPS or a dependent demand date from a parent item) and must determine when to release orders to meet it. This makes **backward scheduling the natural default logic for MRP's lead-time offsetting**: MRP takes each requirement's due date and offsets backward by the item's lead time to calculate the planned order release date.

$$Order\ Release\ Date = Due\ Date - Lead\ Time$$

When the calculated release date falls before today's date, MRP flags this as a **past-due planned order** — a direct signal that standard lead time cannot be met and the order must be expedited, split, or the due date renegotiated.

```mermaid
flowchart LR
    A[Due Date from MPS/Dependent Demand] --> B[Backward Schedule: Subtract Lead Time]
    B --> C{Release Date >= Today?}
    C -->|Yes| D[Normal Planned Order]
    C -->|No, in the past| E[Past-Due / Expedite Flag]
```

### When Forward Scheduling Is Used

Forward scheduling is typically applied in more specific situations rather than as the default MRP mechanism:

- **Capacity-constrained release**: when a work center or material becomes available on a known date and the question is "how soon can this realistically finish," not "when must it start"
- **Make-to-order environments** with no fixed due date yet, where forward scheduling establishes a promised completion date to quote to the customer (feeding Capable-to-Promise logic)
- **Finite forward scheduling** within APS systems, where orders are scheduled as early as capacity allows from their earliest feasible start, useful for maximizing early throughput or validating whether a rush order can be accommodated
- **Shop floor re-scheduling** after a delay: recalculating a realistic new completion date forward from the actual (delayed) current operation status, rather than the original planned schedule

### Combined Use in Practice

Many planning and scheduling systems use both methods together as **cross-checks**:

```mermaid
flowchart TD
    A[Order with Due Date and Material Availability Date] --> B[Backward Schedule from Due Date]
    A --> C[Forward Schedule from Material Availability Date]
    B --> D{Backward Start Date >= Material Availability Date?}
    C --> E{Forward Finish Date <= Due Date?}
    D -->|Yes| F[Feasible - Slack Exists]
    D -->|No| G[Infeasible - Expedite or Renegotiate Due Date]
    E -->|Yes| F
    E -->|No| G
```

If backward scheduling's calculated start date falls before the material availability date (or before today), or equivalently forward scheduling's calculated finish date falls after the due date, the order is infeasible under standard lead times and requires intervention — this cross-check is a common technique in finite scheduling and CRP validation.

### Relationship to CRP and Finite/Infinite Loading

Forward and backward scheduling are the underlying date-calculation mechanisms that determine **which time bucket** an operation's load lands in during CRP:

- **Infinite loading** typically uses backward scheduling from due dates to place load, without regard to whether the resulting period is over capacity
- **Finite scheduling** (forward or backward variants) uses the same time-component logic but additionally checks capacity availability at each step, shifting operations to adjacent periods when the naturally-calculated period is full

[Inference] The exact default scheduling direction (forward vs. backward) used by a given ERP's CRP or finite scheduling engine is configurable in most systems and may default differently depending on order type (make-to-stock vs. make-to-order) — current system documentation should be checked for the specific default behavior.

### Common Pitfalls

- Using backward scheduling exclusively and never reviewing forward-schedule feasibility, allowing past-due planned orders to accumulate silently in MRP output
- Applying uniform lead times in scheduling calculations that don't reflect current queue conditions (fixed lead times ignore actual, fluctuating queue time — a limitation addressed by Input/Output Control)
- Confusing "planned order release date" (backward-scheduled) with an operational commitment, when it is actually the *latest* feasible start, not a target
- Failing to re-run backward scheduling after a due-date change, leaving operation start/finish dates inconsistent with the current requirement
- Ignoring that forward and backward scheduling of the same order can produce different total lead times if move/queue times are asymmetric or calendar-dependent (e.g., weekends, holidays shifting differently depending on direction)

**Next Steps**

- Capacity Requirements Planning (CRP) and load report construction
- Infinite vs. Finite Loading scheduling approaches
- Input/Output Control and actual queue time measurement
- Lead time components and lead time compression techniques
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) logic
- Order release strategies in MRP
- Advanced Planning and Scheduling (APS) systems
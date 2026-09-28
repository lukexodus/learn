## Maintenance Work Orders and Planning

### Overview

Maintenance work order management and planning is the operational core of EAM/CMMS systems, governing how maintenance demand — whether reactive, scheduled, or condition-triggered — is converted into executed, costed, and documented work. Effective planning balances asset availability requirements against workforce capacity, spare parts availability, and production schedule constraints.

### Core Concepts

**Maintenance Notification**

A request or alert indicating a maintenance need, which may originate from an operator report, a PM schedule trigger, a PdM sensor alert, or an inspection finding. Notifications are pre-planning objects — they do not yet commit resources.

**Maintenance Work Order**

A formal, resource-committing document authorizing labor, parts, and tools to perform a specific maintenance task against an asset or functional location. Analogous in structure to a production order.

**Planning vs. Scheduling**

- **Planning** determines *what* work is needed, *which* parts and skills are required, and estimates duration/cost
- **Scheduling** determines *when* the work will be executed and *who* performs it, considering technician availability and asset access windows

**Backlog**

The accumulated set of approved-but-not-yet-executed work orders, tracked by age and priority to monitor maintenance department capacity against demand.

**Wrench Time**

The percentage of a technician's paid time actually spent performing hands-on maintenance work (as opposed to travel, waiting for parts, or administrative tasks) — a standard efficiency metric for maintenance planning maturity.

### Work Order Lifecycle

```mermaid
flowchart TD
    A[Notification Created] --> B{Requires Planning?}
    B -->|Minor/Emergency| C[Direct Work Order Creation]
    B -->|Yes| D[Planner Reviews Notification]
    D --> E[Task List / Operations Defined]
    E --> F[Parts Requirement Identified]
    F --> G[Labor & Skill Requirement Estimated]
    G --> H[Work Order Released for Scheduling]
    C --> H
    H --> I[Scheduler Assigns Date/Technician]
    I --> J{Parts Available?}
    J -->|No| K[MRP Triggers Procurement]
    K --> I
    J -->|Yes| L[Work Order Executed]
    L --> M[Technician Confirms Labor/Parts/Findings]
    M --> N[Technical Completion]
    N --> O[Cost Settlement / Business Close]
    O --> P[Equipment History Updated]
```

### Work Order Structure

| Field Category | Typical Fields | Purpose |
| --- | --- | --- |
| Header | WO number, type, priority, asset/functional location | Identification and routing |
| Planning | Task list, estimated labor hours, required skills | Resource estimation |
| Parts | Component list, quantities, reservation status | Material availability check |
| Scheduling | Planned start/end, assigned technician/crew | Capacity allocation |
| Execution | Actual labor hours, actual parts consumed, findings/notes | History and cost capture |
| Financial | Cost center, settlement rule, actual vs. planned cost | Financial reporting |
| Status | Created, Released, In Progress, Technically Complete, Closed | Lifecycle tracking |

### Priority Classification

Work orders are typically classified using a priority matrix balancing asset criticality against failure urgency:

| Priority | Typical Response Window | Example |
| --- | --- | --- |
| Emergency | Immediate | Production line down |
| Urgent | Within 24 hours | Degraded performance, imminent failure risk |
| Scheduled/Planned | Within days–weeks | PM-triggered or PdM-flagged work |
| Deferred | Next planned shutdown | Cosmetic or non-critical repair |

### Planning Optimization Techniques

**Task List Standardization**

Reusable task lists (standard operations, labor estimates, and parts lists for a given maintenance activity) reduce planning time and improve estimate accuracy for recurring work.

**Kitting**

Pre-staging all required parts for a scheduled work order before the technician arrives, minimizing wrench-time loss from part retrieval delays.

**Backward/Forward Scheduling**

Maintenance orders can be scheduled backward from a required completion date (e.g., before a production changeover) or forward from earliest material/labor availability, using the same finite/infinite capacity scheduling logic applied in production order scheduling.

$$T_{start} = T_{due} - (T_{setup} + T_{execution} + T_{buffer})$$

**Weekly Scheduling Cycle**

A common industry practice (aligned with reliability-centered maintenance best practice) freezes the following week's maintenance schedule a few days in advance, balancing planned work against a reserved capacity buffer (often 10–20%) for emergent/urgent work.

### Integration with MRP and Production Scheduling

- **Parts Reservation** — Work order release triggers a material reservation against inventory; if insufficient stock, the shortage generates a dependent requirement visible in the MRP planning run
- **Capacity Coordination** — Maintenance scheduling and production scheduling must reconcile against the same finite asset-availability calendar; overlapping demands generate exception messages requiring planner resolution
- **Cost Center Allocation** — Actual labor and parts costs settle to the asset's cost center/cost object, feeding into product costing when maintenance costs are absorbed into manufacturing overhead rates
- **Shutdown/Turnaround Coordination** — Major planned outages bundle multiple work orders into a single coordinated event, requiring integrated scheduling across maintenance, production, and often external contractor resources

### Example: Planned Work Order Flow

A bearing replacement is triggered by a PdM vibration alert on a conveyor motor:

1. Notification auto-created from condition monitoring threshold breach
2. Planner reviews, attaches standard task list "Motor Bearing Replacement — Type C," estimating 4 labor hours and 1 bearing kit
3. Parts check: bearing kit not in stock → MRP-driven purchase requisition created with expedited lead time
4. Scheduler places the work order in next week's schedule, coordinated with production to occur during a planned changeover window (avoiding unplanned downtime)
5. Technician executes, confirms 3.5 actual hours and 1 bearing kit consumed, notes secondary wear on the coupling
6. Technical completion triggers equipment history update; secondary wear note generates a new notification for follow-up planning
7. Costs settle to the conveyor's cost center; work order closes

### Key Points

- Separating planning from scheduling (distinct roles/steps) is a recognized maturity indicator — organizations that conflate the two often suffer poor estimate accuracy and reactive firefighting
- A healthy backlog is typically expressed in weeks of scheduled work (commonly cited target ranges vary by industry and are not universal standards)
- Work order closure requires both technical completion (history/downtime data) and business/cost closure (financial settlement) — these can occur asynchronously
- Poor parts availability is one of the most common causes of missed maintenance schedule adherence, reinforcing the importance of MRP integration for maintenance-critical spares

[Inference] Specific backlog targets, wrench-time benchmarks, and scheduling freeze windows are organizationally and industry dependent; figures cited in maintenance literature vary and should not be treated as universal standards.

### Related Topics

- Reliability Centered Maintenance (RCM) Methodology
- Spare Parts Inventory Optimization and Kitting
- Finite Capacity Scheduling for Production and Maintenance
- Shutdown/Turnaround Planning
- Maintenance KPI Frameworks (MTBF, MTTR, Wrench Time, Backlog Health)
- Permit-to-Work and Safety Compliance Integration
## Routings and Operations: Setup, Run, Queue, Move, and Wait Times

### Overview

A Routing is the ERP master data object that defines the sequence of operations required to manufacture an item, specifying which work centers perform each step and how long each step takes. Where the BOM answers "what components are needed," the routing answers "how is the item made, in what order, and how long does it take." Routings, in combination with work center capacity data (see Work Center and Resource Definition), are the primary input to lead time calculation, capacity requirements planning, shop floor scheduling, and the labor/overhead components of standard cost roll-up.

### Routing Structure

```mermaid
flowchart TD
    A[Routing for Item X] --> B[Operation 10: Cut]
    B --> C[Operation 20: Deburr]
    C --> D[Operation 30: Weld]
    D --> E[Operation 40: Paint]
    E --> F[Operation 50: Final Inspection]
    B -.-> G[Work Center: Saw-01]
    C -.-> H[Work Center: Deburr-Station]
    D -.-> I[Work Center: Weld-Cell-2]
    E -.-> J[Work Center: Paint-Booth-1]
    F -.-> K[Work Center: QC-01]
```

**Key Points**

- Operations are typically numbered in increments (10, 20, 30...) to allow insertion of new steps between existing ones without renumbering the entire sequence.
- Each operation references a work center, a standard time formula, and often a brief description of the work performed.
- Routings may be item-specific or, in process-oriented industries, may be shared across a product family with parameter variations per item (common in configure-to-order and process manufacturing environments).
- Alternate routings can exist for the same item (e.g., a primary routing and a backup routing using different equipment), selected based on capacity availability or specific order requirements.

### The Five Time Elements

The total manufacturing lead time for an operation — and by extension, for the entire routing — is built from five distinct time components. Understanding the distinction between them is essential because they behave differently in scheduling and lead time calculations: some scale with order quantity, some do not, and some represent waiting rather than active processing.

```mermaid
flowchart LR
    A[Queue Time] --> B[Setup Time]
    B --> C[Run Time]
    C --> D[Wait Time]
    D --> E[Move Time]
    E --> F[Next Operation's Queue Time]
```

#### 1. Queue Time

**Definition**: The time a job spends waiting at a work center before processing begins, because the work center is busy with other jobs or not yet available.

**Key Points**

- Queue time is typically the **largest single contributor to total manufacturing lead time** in job-shop and high-utilization environments, often exceeding actual processing time by a wide margin.
- Modeled as a planning parameter (often expressed as a standard number of hours or days per operation) rather than derived from a real-time calculation, though some advanced scheduling engines calculate dynamic queue time based on current work center load.
- Does not scale with order quantity — a queue of a fixed duration is added once per operation regardless of how many units are in the order.
- Frequently underestimated in lead time planning, leading to systematically optimistic schedule commitments. [Inference: the specific tendency toward underestimation is a widely observed practice pattern in operations management literature rather than a universal, quantifiable rule.]

#### 2. Setup Time

**Definition**: The time required to configure, adjust, or change over a work center to run a specific operation — tooling changes, machine programming, fixture changes, material staging.

**Key Points**

- **Fixed per production order/batch**, independent of the quantity being run — this is the defining characteristic that distinguishes setup time from run time.
- A major driver of lot sizing economics: high setup time relative to run time favors larger batch sizes to amortize the fixed setup cost over more units (this is the core logic behind the Economic Order Quantity formula referenced in Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy).
- Setup time reduction (closely associated with Single-Minute Exchange of Die / SMED methodology in lean manufacturing) directly enables smaller, more flexible batch sizes without proportionally increasing per-unit cost.

#### 3. Run Time

**Definition**: The time required to process one unit (or one standard batch unit) through the operation, once setup is complete.

**Key Points**

- **Scales directly with order quantity** — this is the variable time component.
- Usually expressed as a standard rate: time per unit, or units per hour.
- Run time standards are typically established through time studies, historical data analysis, or engineered labor standards, and should be periodically validated against actual production reporting.

**Formula — Total Operation Time (Setup + Run)**

$$T_{operation} = T_{setup} + (Q \times T_{run\ per\ unit})$$

**Example**

An operation has a setup time of 30 minutes and a run rate of 2 minutes/unit. For an order of 200 units:

$$T_{operation} = 30 + (200 \times 2) = 30 + 400 = 430\ \text{minutes} \approx 7.17\ \text{hours}$$

#### 4. Wait Time

**Definition**: Time the item spends after an operation is complete but before it is moved to the next operation or before the next operation can begin — distinct from move time itself.

**Key Points**

- Common causes: cooling/curing time after a thermal process, drying time after painting, chemical reaction/curing time, batch accumulation before transport, awaiting inspection sign-off.
- Unlike queue time (waiting for a resource to become available), wait time is often a physical/process necessity independent of work center availability.
- Some ERP routing structures combine wait time into move time or queue time for simplicity; more granular systems track it separately because its cause (process physics) differs fundamentally from queue time's cause (resource contention).

#### 5. Move Time

**Definition**: The time required to physically transport the item (or batch) from one work center to the next.

**Key Points**

- Depends on facility layout, transport method (manual cart, forklift, conveyor, automated guided vehicle), and distance between work centers.
- Often modeled as a standard fixed time per operation transition rather than calculated dynamically, though some systems support distance-based or route-specific move time tables.
- Facility layout optimization (e.g., cellular manufacturing, reducing transport distances) is a common lean manufacturing lever specifically targeting reduction of this time element.

### Comparative Summary Table

| Time Element | Scales with Quantity? | Primary Driver | Typical Lean Improvement Lever |
| --- | --- | --- | --- |
| Queue Time | No | Work center utilization/contention | Capacity balancing, reduced batch sizes, scheduling improvements |
| Setup Time | No (fixed per batch) | Tooling/changeover complexity | SMED, standardized fixtures, changeover reduction |
| Run Time | Yes (per unit) | Process speed, automation level | Process improvement, automation, cycle time reduction |
| Wait Time | Partially (process-dependent) | Physical/chemical process requirements | Process redesign, parallel processing |
| Move Time | No (per transition) | Facility layout, transport method | Layout optimization, cellular manufacturing |

### Full Routing Lead Time Calculation

$$LT_{routing} = \sum_{i=1}^{n} \left( T_{queue,i} + T_{setup,i} + (Q \times T_{run,i}) + T_{wait,i} + T_{move,i} \right)$$

**Example — Multi-Operation Routing Lead Time**

| Operation | Queue (hrs) | Setup (hrs) | Run Time (hrs, Q=100) | Wait (hrs) | Move (hrs) | Total (hrs) |
| --- | --- | --- | --- | --- | --- | --- |
| 10: Cut | 4.0 | 0.5 | 1.7 (0.017/unit × 100) | 0 | 0.5 | 6.7 |
| 20: Weld | 8.0 | 1.0 | 3.3 (0.033/unit × 100) | 2.0 (cool) | 0.5 | 14.8 |
| 30: Paint | 6.0 | 0.75 | 2.0 (0.02/unit × 100) | 4.0 (dry) | 0.5 | 13.25 |
| 40: Inspect | 2.0 | 0.25 | 1.0 (0.01/unit × 100) | 0 | 0 | 3.25 |
| **Total Routing Lead Time** |  |  |  |  |  | **38.0 hours** |

This example demonstrates a common and important insight: of the 38 total hours, only approximately 8 hours (setup + run time summed) represent actual value-added processing; the remaining ~30 hours are queue, wait, and move — non-value-added time from a lean manufacturing perspective, though queue and wait time still serve real planning and process functions.

### Standard Value Keys / Formula-Driven Time Calculation

**Key Points**

- Many ERP systems use a **standard value key** (or equivalent formula construct) attached to each work center, defining which time elements apply to operations at that work center and how they combine (e.g., "Setup + Machine Time × Quantity + Teardown").
- This allows time formulas to be standardized across similar work centers rather than manually configured per operation, improving consistency and reducing maintenance burden.
- Formula-driven calculation also supports variable-based times (e.g., run time as a function of a routing parameter like material thickness or diameter) in configure-to-order or engineer-to-order environments.

### Interaction with Lot Sizing and Capacity Planning

**Key Points**

- Because setup time is fixed per batch while run time scales with quantity, the lot sizing rule chosen for an item (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy) directly affects the total time consumed at each work center — smaller, more frequent lots consume more cumulative setup time across a planning period than larger, less frequent lots.
- Capacity Requirements Planning (CRP) uses the routing's time elements, combined with planned order quantities from MRP, to calculate projected load at each work center over time, which is then compared against the work center's available capacity.

### Common Pitfalls

- **Queue and wait time excluded or underestimated in lead time calculation**: Focusing routing setup primarily on setup/run time (the "visible" processing time) while neglecting queue and wait time, causing systematically understated cumulative lead times and unrealistic delivery commitments.
- **Standard times not validated against actual shop floor reporting**: Time studies performed once at routing creation and never reconciled against actual labor/production transaction history, causing routing-derived lead times and costs to drift from reality.
- **Move time ignored after facility layout changes**: A plant re-layout or new equipment placement changes actual transport distances without corresponding routing move time updates.
- **Setup time not revisited after process improvement initiatives**: SMED or other changeover reduction projects succeed operationally but the routing master data is never updated to reflect the new, shorter setup time, causing lot sizing and capacity calculations to remain based on outdated assumptions.
- **Wait time conflated with queue time**: Treating process-required wait time (curing, cooling) the same as resource-contention queue time in scheduling logic, potentially causing the scheduler to attempt to compress unavoidable physical process time.
- **Routing not updated after an Engineering Change Order affecting the manufacturing process**: An ECO alters materials or process steps but the routing operation sequence, work center assignment, or standard times are not correspondingly updated (see Engineering Change Management: ECR, ECO, and ECN).

### Related Topics

- Work Center and Resource Definition
- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy
- Capacity Requirements Planning (CRP)
- Standard Cost Roll-Up from the BOM
- Engineering Change Management: ECR, ECO, and ECN
- Finite vs. Infinite Capacity Scheduling
- Lean Manufacturing and SMED (Single-Minute Exchange of Die)
- Shop Floor Control and Production Reporting
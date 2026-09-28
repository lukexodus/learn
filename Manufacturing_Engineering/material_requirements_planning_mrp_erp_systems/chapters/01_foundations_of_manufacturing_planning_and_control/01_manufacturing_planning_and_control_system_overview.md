## Manufacturing Planning and Control System Overview


### Introduction

A **Manufacturing Planning and Control (MPC) system** is the integrated set of decision processes, information flows, and supporting software that a manufacturer uses to answer four recurring questions:

1. **What** should be produced or purchased?
2. **How much** of each item is needed?
3. **When** must each item be available?
4. **Do we have the capacity and materials** to do it, and how is execution tracking against the plan?

MRP (Material Requirements Planning) is one module inside the MPC framework. An ERP (Enterprise Resource Planning) system is the enterprise-wide software platform that hosts the MPC modules alongside finance, sales, procurement, HR, and quality. This chapter frames the whole system so that later topics (MRP logic, BOMs, lot sizing, CRP, shop floor control) can be placed in context.

**Key Points**

- MPC is a **hierarchy of decisions**, moving from long-range/aggregate to short-range/detailed.
- Each level has a **planning function** (what should happen) and a **control function** (what is happening, and corrective action).
- Every level passes **plans downward** and **feedback upward**.
- Consistency between levels is enforced by **capacity/resource checks** at each level and by a shared data foundation (item master, BOM, routing, work center data, inventory records).

---

### Scope and Purpose of MPC

**Objectives**

| Objective | Description |
| --- | --- |
| Customer service | Meet promised delivery dates and fill rates |
| Inventory investment | Hold only inventory needed to buffer uncertainty and decouple stages |
| Resource utilization | Load labor, machines, and tooling efficiently without chronic overload |
| Lead-time reduction | Shorten planned and actual flow times |
| Plan credibility | Produce plans that are feasible and trusted by the shop floor and suppliers |

These objectives conflict. Higher service levels usually require more inventory or spare capacity, and higher utilization tends to lengthen queues and lead times. MPC design is the management of these trade-offs.

**Planning vs. Control**

- **Planning**: Determining future requirements and schedules (forecasts, master schedule, material plans, capacity plans).
- **Control**: Comparing actual performance against the plan, detecting variances (late orders, scrap, shortages), and triggering corrective action (expedite, reschedule, re-plan).

---

### Hierarchy of the MPC System

The classical MPC framework (associated with Vollmann, Berry, Whybark, and Jacobs) organizes activities into three phases: **front end**, **engine**, and **back end**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 640" width="900" height="640" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>MPC System Framework (svg_diagram)</title>
<rect x="0" y="0" width="900" height="640" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">MPC System Framework (svg_diagram)</text>
<rect x="20" y="50" width="860" height="150" rx="8" fill="#e8f1fb" stroke="#4a78b5" />
<text x="34" y="72" font-weight="bold">FRONT END</text>
<rect x="40" y="90" width="190" height="90" rx="6" fill="#ffffff" stroke="#4a78b5" />
<text x="135" y="118" text-anchor="middle">Demand</text>
<text x="135" y="136" text-anchor="middle">Management</text>
<text x="135" y="158" text-anchor="middle" font-size="11">forecasts, orders</text>
<rect x="355" y="90" width="190" height="90" rx="6" fill="#ffffff" stroke="#4a78b5" />
<text x="450" y="118" text-anchor="middle">Sales and Operations</text>
<text x="450" y="136" text-anchor="middle">Planning (S&amp;OP)</text>
<text x="450" y="158" text-anchor="middle" font-size="11">aggregate plan</text>
<rect x="670" y="90" width="190" height="90" rx="6" fill="#ffffff" stroke="#4a78b5" />
<text x="765" y="118" text-anchor="middle">Master Production</text>
<text x="765" y="136" text-anchor="middle">Scheduling (MPS)</text>
<text x="765" y="158" text-anchor="middle" font-size="11">end items by period</text>
<line x1="230" y1="135" x2="355" y2="135" stroke="#333" marker-end="url(#arr)" />
<line x1="545" y1="135" x2="670" y2="135" stroke="#333" marker-end="url(#arr)" />
<rect x="20" y="225" width="860" height="190" rx="8" fill="#eaf6ea" stroke="#4f9a4f" />
<text x="34" y="247" font-weight="bold">ENGINE</text>
<rect x="40" y="265" width="240" height="120" rx="6" fill="#ffffff" stroke="#4f9a4f" />
<text x="160" y="295" text-anchor="middle">Material Requirements</text>
<text x="160" y="313" text-anchor="middle">Planning (MRP)</text>
<text x="160" y="340" text-anchor="middle" font-size="11">gross-to-net, lot sizing,</text>
<text x="160" y="356" text-anchor="middle" font-size="11">lead-time offsetting</text>
<rect x="330" y="265" width="240" height="120" rx="6" fill="#ffffff" stroke="#4f9a4f" />
<text x="450" y="295" text-anchor="middle">Detailed Capacity</text>
<text x="450" y="313" text-anchor="middle">Planning (CRP)</text>
<text x="450" y="340" text-anchor="middle" font-size="11">work center load vs.</text>
<text x="450" y="356" text-anchor="middle" font-size="11">available capacity</text>
<rect x="620" y="265" width="240" height="120" rx="6" fill="#ffffff" stroke="#4f9a4f" />
<text x="740" y="295" text-anchor="middle">Bill of Material,</text>
<text x="740" y="313" text-anchor="middle">Routing, Inventory Data</text>
<text x="740" y="340" text-anchor="middle" font-size="11">shared data foundation</text>
<line x1="280" y1="325" x2="330" y2="325" stroke="#333" marker-end="url(#arr)" />
<line x1="620" y1="325" x2="570" y2="325" stroke="#333" marker-end="url(#arr)" />
<line x1="620" y1="345" x2="280" y2="345" stroke="#333" stroke-dasharray="4 3" marker-end="url(#arr)" />
<rect x="20" y="440" width="860" height="170" rx="8" fill="#fbf1e6" stroke="#c98a3d" />
<text x="34" y="462" font-weight="bold">BACK END</text>
<rect x="40" y="480" width="240" height="100" rx="6" fill="#ffffff" stroke="#c98a3d" />
<text x="160" y="508" text-anchor="middle">Shop Floor</text>
<text x="160" y="526" text-anchor="middle">Control (SFC)</text>
<text x="160" y="552" text-anchor="middle" font-size="11">dispatching, tracking</text>
<rect x="330" y="480" width="240" height="100" rx="6" fill="#ffffff" stroke="#c98a3d" />
<text x="450" y="508" text-anchor="middle">Purchasing and</text>
<text x="450" y="526" text-anchor="middle">Supplier Scheduling</text>
<text x="450" y="552" text-anchor="middle" font-size="11">POs, releases, follow-up</text>
<rect x="620" y="480" width="240" height="100" rx="6" fill="#ffffff" stroke="#c98a3d" />
<text x="740" y="508" text-anchor="middle">Distribution and</text>
<text x="740" y="526" text-anchor="middle">Order Fulfillment</text>
<text x="740" y="552" text-anchor="middle" font-size="11">shipping, delivery promise</text>
<line x1="450" y1="200" x2="450" y2="225" stroke="#333" marker-end="url(#arr)" />
<line x1="450" y1="415" x2="450" y2="440" stroke="#333" marker-end="url(#arr)" />
</svg>

**Front End**

- **Demand management**: Forecasting, customer order entry, order promising (available-to-promise), and consolidation of all demand sources (including service parts and inter-plant demand).
- **Sales and Operations Planning (S&OP)**: A cross-functional monthly process that balances aggregate demand and supply, expressed in product families and units, hours, or currency. Output is an agreed production plan and, where relevant, a resource plan.
- **Master Production Scheduling (MPS)**: Disaggregates the production plan into specific end items (or planning-BOM options) by time period. It is the pivotal link between marketing and manufacturing.
- **Rough-Cut Capacity Planning (RCCP)**: Checks key resources against the MPS before it is released to MRP.

**Engine**

- **MRP**: Explodes the MPS through the BOM, nets against on-hand and scheduled receipts, applies lot-sizing rules, and offsets by lead time to produce planned order releases.
- **Detailed Capacity Planning (CRP)**: Converts planned and open orders into work-center hours using routings, then compares load against available capacity.

**Back End**

- **Shop Floor Control (SFC)**: Releases, dispatches, and monitors manufacturing orders; captures actual labor, machine time, scrap, and completion.
- **Purchasing and supplier scheduling**: Converts planned purchase orders into firm POs and communicates schedules to suppliers.
- **Distribution/fulfillment**: Ships finished goods and closes the loop with demand management.

---

### Planning Horizons and Levels of Detail

| Level | Typical Horizon | Time Bucket | Unit of Planning | Primary Decision Owner |
| --- | --- | --- | --- | --- |
| Strategic/business plan | 2 to 10 years | Year/quarter | Currency, capacity investment | Executive team |
| S&OP (production plan) | 6 to 24 months | Month | Product families | Cross-functional executives |
| MPS | 3 to 18 months | Week | End items, options | Master scheduler |
| MRP | Cumulative lead time of the product | Day/week | Components, materials | Material planner |
| CRP / SFC | Days to weeks | Day/shift/hour | Orders, operations | Production planner, supervisor |

Typical horizons vary widely by industry and product complexity. The values above are representative, not universal.

**Key Points**

- The **planning horizon must cover at least the cumulative lead time** of the product; otherwise MRP cannot see far enough to place purchase orders for long-lead materials.
- Detail increases and horizon decreases as one moves down the hierarchy.
- **Time fences** (demand time fence, planning time fence) control how freely plans can be changed near the present (covered in detail in later chapters).

---

### Core Components in Detail

#### Demand Management

Inputs include statistical forecasts, customer orders, distribution center replenishment, and spare-parts demand. Outputs are a **consolidated demand plan** and **order-promising logic**.

- **Forecast consumption**: Actual customer orders reduce the remaining forecast within a time window.
- **Available-to-Promise (ATP)**: The uncommitted portion of supply that can be promised to new orders.

$$ATP_t = MPS_t - \sum \text{Customer Orders committed in period } t$$

For the first period, the on-hand inventory is added; for subsequent periods, ATP is computed only in periods where an MPS quantity exists (cumulative or discrete ATP variants exist).

#### Sales and Operations Planning

S&OP reconciles demand and supply plans at the family level. Common production strategies:

| Strategy | Description | Effect |
| --- | --- | --- |
| Level | Constant production rate; inventory absorbs demand swings | Stable labor, higher inventory |
| Chase | Production follows demand | Low inventory, volatile labor/overtime |
| Hybrid | Mix of level and chase | Compromise |

Aggregate inventory balance for a family:

$$I_t = I_{t-1} + P_t - D_t$$

where $I_t$ is ending inventory, $P_t$ is planned production, and $D_t$ is forecast demand in period $t$.

#### Master Production Scheduling

The MPS lists **what will be built and when**. For a make-to-stock item the standard projected available balance (PAB) logic is:

$$PAB_t = PAB_{t-1} + MPS_t - \max(F_t,\, CO_t)$$

where $F_t$ is the forecast and $CO_t$ is the customer orders booked in period $t$ (within the demand time fence, actual orders are typically used instead of forecast). Variants of this formula exist; the netting rule (max, sum, or orders-only) is a configuration choice.

#### Material Requirements Planning

MRP logic in one pass:

1. **Gross requirements** (from MPS for end items, from parent planned orders for components)
2. **Net requirements** after subtracting projected on-hand and scheduled receipts
3. **Lot sizing** (lot-for-lot, fixed order quantity, period order quantity, etc.)
4. **Lead-time offset** to determine order release dates
5. **BOM explosion** to the next level down

$$NR_t = \max(0,\ GR_t + SS - POH_{t-1} - SR_t)$$

where $NR_t$ is net requirement, $GR_t$ is gross requirement, $SS$ is safety stock, $POH_{t-1}$ is projected on-hand at the end of the prior period, and $SR_t$ is scheduled receipts in period $t$.

#### Capacity Planning

Capacity is checked at several levels:

| Technique | Level | Input | Output |
| --- | --- | --- | --- |
| Resource planning | S&OP | Production plan | Aggregate resource needs |
| Rough-Cut Capacity Planning (RCCP) | MPS | MPS, bill of resources | Load on critical work centers |
| Capacity Requirements Planning (CRP) | MRP | Planned and open orders, routings | Load by work center by period |
| Input/output control | Shop floor | Actual inflow/outflow | Queue and throughput monitoring |

Work-center load for a period:

$$L_{w,t} = \sum_{o \in O_{w,t}} \left( S_o + q_o \cdot r_o \right)$$

where $S_o$ is setup time, $q_o$ is order quantity, and $r_o$ is run time per unit for operation $o$ at work center $w$ in period $t$.

Rated (demonstrated) capacity:

$$C_w = H \cdot N \cdot U \cdot E$$

where $H$ is hours per period, $N$ is number of machines or workers, $U$ is utilization, and $E$ is efficiency.

#### Shop Floor Control

Functions typically include:

- Order release and dispatch list generation
- Operation sequencing using priority rules (earliest due date, critical ratio, slack per remaining operation, shortest processing time)
- Data collection (labor reporting, scrap, completions)
- Input/output control and queue management
- Order closure and cost roll-up

**Critical ratio** priority rule:

$$CR = \frac{\text{Due date} - \text{Today}}{\text{Remaining lead time}}$$

Values below 1 indicate the order is behind schedule; values above 1 indicate slack.

#### Purchasing and Supplier Scheduling

- Converts MRP planned purchase orders to firm POs
- Communicates schedules via EDI, supplier portals, or vendor-managed inventory arrangements
- Monitors supplier performance (on-time delivery, quality, lead-time reliability)

---

### Information Flows and Feedback Loops

A defining property of MPC is **closed-loop** planning: plans cascade down, and execution feedback cascades up.

```mermaid
flowchart TD
    A[Demand Management] --> B[S&OP / Production Plan]
    B --> C[Master Production Schedule]
    C --> D[Rough-Cut Capacity Check]
    D -->|feasible| E[MRP]
    D -->|infeasible| B
    E --> F[CRP Detailed Capacity]
    F -->|feasible| G[Release Orders]
    F -->|infeasible| C
    G --> H[Shop Floor Control]
    G --> I[Purchasing / Supplier Scheduling]
    H -->|completions, scrap, delays| E
    I -->|receipts, delays| E
    H -->|status| A
    I -->|status| A
```

**Feedback examples**

- A machine breakdown reported in SFC causes CRP to show overload, which triggers rescheduling in MRP or a change to the MPS.
- A supplier reports a late delivery; MRP generates an action message to reschedule dependent orders.
- Actual sales exceed forecast; demand management updates the forecast and the MPS is re-evaluated at the next planning cycle.

**Action messages** produced by MRP include: release, expedite, de-expedite, reschedule in, reschedule out, and cancel.

---

### Data Foundation

MPC quality depends on the accuracy of a small set of master and transactional data.

| Data Object | Purpose | Typical Accuracy Target |
| --- | --- | --- |
| Item master | Item attributes: lead time, lot-size policy, safety stock, planning parameters, make/buy code | Complete and current |
| Bill of Material (BOM) | Product structure and quantity per parent | 98% or better (commonly cited target) |
| Routing | Sequence of operations, work centers, setup and run times | 95% or better (commonly cited target) |
| Work center master | Capacity, calendars, efficiency, queue time | Reviewed periodically |
| Inventory record | On-hand, allocations, location, status | 95% or better (commonly cited target) |
| Open order records | Scheduled receipts, work orders, purchase orders | Timely and reconciled |

The accuracy targets above are commonly cited in MRP literature as rules of thumb and are not universal standards; they vary by organization.

**Example**

Consider a simplified bicycle assembly with the following data.

```plaintext
Item: BIKE-100 (end item)
  BOM: 1 FRAME-A, 2 WHEEL-W, 1 HANDLEBAR-H
  Lead time: 1 week (assembly)

Item: WHEEL-W
  BOM: 1 RIM-R, 36 SPOKE-S, 1 HUB-U
  Lead time: 2 weeks (build)
```

If the MPS calls for 100 BIKE-100 in week 8:

- MRP places a planned order release for 100 BIKE-100 in week 7.
- Gross requirement for WHEEL-W is $100 \times 2 = 200$ in week 7, netted against on-hand and scheduled receipts.
- If net requirement is 150 wheels, a planned order for 150 WHEEL-W is released in week 5 (2-week lead time).
- Gross requirement for SPOKE-S becomes $150 \times 36 = 5400$ in week 5, and so on down the BOM.

---

### Manufacturing Environments and MPC Design

MPC design depends on the market response strategy and process type.

| Environment | Definition | Planning Focus | Typical MPS Item |
| --- | --- | --- | --- |
| Make-to-Stock (MTS) | Finished goods built to forecast and held in inventory | Forecast accuracy, inventory levels | Finished goods |
| Assemble-to-Order (ATO) | Components stocked; final assembly on order | Modular planning BOMs, component availability | Options/modules (planning BOM) |
| Make-to-Order (MTO) | Production starts on customer order | Lead-time quotation, capacity loading | Customer order lines |
| Engineer-to-Order (ETO) | Design and build to customer specification | Project scheduling, engineering release | Project milestones |

| Process Type | Typical Layout | Planning Implications |
| --- | --- | --- |
| Project | Fixed position | Network scheduling, milestone control |
| Job shop | Functional layout | Complex routing, heavy capacity/queue management |
| Batch | Mixed | Lot sizing and changeover management |
| Repetitive/line | Product layout | Rate-based scheduling, kanban feasible |
| Continuous | Process flow | Recipe/formula management, campaign planning |

**Key Points**

- The **decoupling point** (customer order penetration point) determines which stages plan to forecast and which to actual orders.
- Hybrid approaches are common, for example MRP for purchased components combined with kanban or pull signals on a repetitive line.

---

### MPC and ERP

ERP systems embed MPC as the **manufacturing/supply chain module set** and integrate it with other functions.

```mermaid
flowchart LR
    subgraph ERP[ERP Platform]
        SD[Sales and Distribution]
        MM[Materials Management / Procurement]
        PP[Production Planning: S&OP, MPS, MRP, CRP, SFC]
        QM[Quality Management]
        FI[Finance and Costing]
        INV[Inventory / Warehouse]
    end
    SD -->|orders, forecasts| PP
    PP -->|planned POs, requisitions| MM
    MM -->|receipts| INV
    PP -->|material issues, completions| INV
    PP -->|actual costs, WIP| FI
    QM -->|inspection results| INV
    INV -->|stock status| PP
```

**Integration benefits**

- Single source of truth for item, BOM, and inventory data
- Sales order changes propagate automatically to demand management
- Shop floor transactions post directly to inventory and cost accounting
- Financial visibility of planned versus actual material and labor costs

**Limitations** (behavior varies by vendor and configuration)

- MRP assumes fixed lead times and infinite capacity at the material planning step; finite scheduling often requires APS (Advanced Planning and Scheduling) extensions.
- Standard ERP MRP runs are batch-oriented; real-time or continuous planning depends on the product and version.

---

### Performance Measurement

| Area | Metric | Definition |
| --- | --- | --- |
| Delivery | On-time delivery (OTD) | Orders shipped on or before the promised date / total orders |
| Delivery | Fill rate | Units shipped from stock / units ordered |
| Inventory | Inventory turns | Cost of goods sold / average inventory value |
| Inventory | Days of supply | Inventory on hand / average daily usage |
| Planning | Forecast accuracy (MAPE) | Average absolute percent error |
| Planning | Schedule adherence | Orders completed as scheduled / total scheduled |
| Capacity | Utilization | Actual hours / available hours |
| Flow | Manufacturing lead time | Order release to completion |
| Data | Inventory record accuracy | Records within tolerance / records counted |

$$MAPE = \frac{100\%}{n} \sum_{t=1}^{n} \left| \frac{A_t - F_t}{A_t} \right|$$



$$\text{Inventory turns} = \frac{\text{COGS}}{\text{Average Inventory}}$$



---

### Common Problems and Design Considerations

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Nervousness | Small MPS changes cascade into large MRP changes | Time fences, firm planned orders, lot-size smoothing |
| Overloaded plans | MRP ignores capacity | RCCP/CRP, finite scheduling, load leveling |
| Inflated lead times | Padded planned lead times cause more WIP | Lead-time reduction, queue management |
| Inaccurate data | BOM, routing, inventory errors | Cycle counting, engineering change control |
| Disconnected functions | Sales, finance, and operations use different plans | S&OP with a single agreed plan |
| Expediting culture | Unrealistic schedules lose credibility | Feasible planning and disciplined release |

**Conclusion**

An MPC system is a layered planning and control architecture: demand management and S&OP set direction, the MPS commits end-item supply, MRP and CRP translate that commitment into material and capacity plans, and shop floor and supplier control execute and report back. ERP provides the integrated data and transaction platform. Understanding how these pieces fit, and how feedback and capacity checks keep them consistent, is the prerequisite for mastering each module in later chapters.

---

**Related Topics**

- Sales and Operations Planning (S&OP) process and production strategies
- Demand management, forecasting methods, and forecast error measurement
- Master Production Scheduling logic, time fences, and available-to-promise
- Bill of Material structures (single-level, indented, planning BOMs, modular BOMs)
- MRP logic: gross-to-net, lot-sizing techniques, safety stock and safety lead time
- Rough-cut and detailed capacity planning
- Shop floor control, dispatching rules, and input/output control
- Just-in-Time, kanban, and pull-based execution alongside MRP
- Advanced Planning and Scheduling (APS) and finite-capacity scheduling
- Inventory record accuracy and cycle counting
- ERP architecture and MRP configuration parameters
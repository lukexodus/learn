## Planning Hierarchy: Strategic, Tactical, and Operational Levels


### Introduction

A manufacturer cannot make every decision at once, at one level of detail, with one set of data. The **planning hierarchy** decomposes the overall planning problem into levels, each with its own **time horizon**, **level of aggregation**, **decision authority**, **planning frequency**, and **data source**. Higher levels make broad, long-lived, expensive-to-reverse commitments; lower levels make narrow, short-lived, easily adjusted ones. Each level operates **within the constraints set by the level above** and returns **feedback** about feasibility to it.

In MRP and ERP terms, the hierarchy maps onto specific modules and processes:

| Level | Representative MPC/ERP Elements |
| --- | --- |
| Strategic | Business plan, capacity and network strategy, product/process strategy, make-or-buy policy |
| Tactical | Demand planning, Sales and Operations Planning (S&OP), resource planning, Master Production Schedule (MPS), rough-cut capacity planning (RCCP) |
| Operational | MRP, detailed capacity planning (CRP), purchasing, shop floor control, dispatching, execution |

**Key Points**

- The hierarchy is defined by **horizon, aggregation, and reversibility**, not by job title.
- Each level's output is the **constraint or input** to the next level down.
- **Feedback** (capacity infeasibility, material shortages, performance variances) flows upward and triggers replanning.
- The boundaries between levels are conventions; the tactical/operational boundary in particular varies by company and ERP vendor.
- Horizons quoted below are representative and vary by industry, product complexity, and cumulative lead time.

---

### Why a Hierarchy Is Needed

**Problem decomposition**

A monolithic model that schedules every operation on every machine for several years is neither computable nor useful. Information available five years out (forecast at the SKU level, machine breakdowns) is too poor to support that detail. Hierarchical planning matches **decision granularity to information quality**.

**Aggregation principles**

- **Aggregate forecasts are more accurate than detailed forecasts.** For $n$ independent items with equal demand variance $\sigma^2$, the standard deviation of aggregate demand grows as $\sqrt{n}\,\sigma$ while the mean grows as $n\mu$, so the coefficient of variation falls:

$$CV_{agg} = \frac{\sqrt{n}\,\sigma}{n\mu} = \frac{CV_{item}}{\sqrt{n}}$$

This assumes independence across items; correlated demand reduces the benefit. This is the statistical reason S&OP plans by product family rather than by SKU.

- **Longer horizons are more uncertain.** Forecast error generally increases with lead time, so far-out plans should be expressed at higher aggregation.
- **Decisions have different lead times of change.** Building a plant takes years; hiring takes months; changing a dispatch sequence takes minutes. Each decision belongs at the level whose horizon matches its lead time.

**Consistency requirement**

The plan at each level must be a **feasible disaggregation** of the level above. If the production plan says 10,000 units of Family A in March, the MPS across items in Family A must sum to 10,000 (within tolerance), and MRP must be able to source the components to support it.

---

### Overview of the Three Levels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Planning Hierarchy Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Planning Hierarchy Pyramid (svg_diagram)</text>
<polygon points="450,55 590,170 310,170" fill="#dbe8f7" stroke="#4a78b5" />
<text x="450" y="120" text-anchor="middle" font-weight="bold">STRATEGIC</text>
<text x="450" y="138" text-anchor="middle" font-size="11">years</text>
<polygon points="310,170 590,170 680,285 220,285" fill="#dff0df" stroke="#4f9a4f" />
<text x="450" y="222" text-anchor="middle" font-weight="bold">TACTICAL</text>
<text x="450" y="240" text-anchor="middle" font-size="11">months to 1-2 years</text>
<text x="450" y="258" text-anchor="middle" font-size="11">S&amp;OP, MPS, RCCP</text>
<polygon points="220,285 680,285 770,400 130,400" fill="#fbecd9" stroke="#c98a3d" />
<text x="450" y="330" text-anchor="middle" font-weight="bold">OPERATIONAL</text>
<text x="450" y="348" text-anchor="middle" font-size="11">days to weeks</text>
<text x="450" y="366" text-anchor="middle" font-size="11">MRP, CRP, purchasing, shop floor</text>

<text x="720" y="120" font-size="12">Aggregate, long-lived,</text>

<text x="720" y="136" font-size="12">costly to reverse</text>

<text x="720" y="340" font-size="12">Detailed, short-lived,</text>

<text x="720" y="356" font-size="12">easily adjusted</text>

<line x1="60" y1="70" x2="60" y2="390" stroke="#333" marker-end="url(#dn)" />
<text x="70" y="80" font-size="11">Plans, constraints</text>
<text x="70" y="96" font-size="11">flow down</text>
<line x1="850" y1="390" x2="850" y2="70" stroke="#333" marker-end="url(#dn)" />
<text x="780" y="440" font-size="11">Feedback flows up</text>
<rect x="130" y="440" width="640" height="90" rx="6" fill="#f5f5f5" stroke="#999" />
<text x="450" y="468" text-anchor="middle" font-size="12">Each level: horizon, aggregation, frequency, decision owner, data source</text>
<text x="450" y="490" text-anchor="middle" font-size="12">Lower level must be a feasible disaggregation of the level above</text>
<text x="450" y="512" text-anchor="middle" font-size="12">Infeasibility discovered below triggers replanning above</text>
</svg>

**Comparison of levels**

| Dimension | Strategic | Tactical | Operational |
| --- | --- | --- | --- |
| Horizon | 3 to 10+ years | 3 to 24 months | Hours to about 3 months |
| Aggregation | Business unit, technology, network | Product family, then end item | Component, order, operation |
| Time bucket | Year, quarter | Month, then week | Day, shift, hour |
| Planning frequency | Annual or ad hoc | Monthly (S&OP), weekly (MPS) | Daily or continuous |
| Decision owner | Board, executives | Functional heads, master scheduler | Planners, buyers, supervisors |
| Typical decisions | Where to build, what to make in-house, what capacity to install | Production rate, workforce, inventory targets, end-item build plan | Order release, purchase timing, sequencing, expediting |
| Primary uncertainty | Market, technology, competition | Demand level and mix | Yield, breakdowns, supplier delivery |
| Reversibility | Low | Medium | High |
| Typical measures | ROI, market share, capacity utilization strategy | Service level, inventory investment, plan attainment | On-time delivery, schedule adherence, WIP, shortages |

---

### Strategic Level

**Purpose**

Define the manufacturing capabilities the firm will have and the markets it will serve. Strategic decisions determine the **structural constraints** that all lower levels plan within.

**Typical decisions**

- **Capacity strategy**: Build ahead of demand, match demand, or lag demand; size and number of plants.
- **Facility location and network design**: Plant, warehouse, and supplier footprint.
- **Process technology and layout**: Job shop, batch, line, or continuous; degree of automation.
- **Product portfolio and variety**: Range breadth, degree of customization, platform strategy.
- **Make-or-buy and vertical integration**: Which processes to hold in-house versus outsource.
- **Positioning strategy** (decoupling point): Make-to-stock, assemble-to-order, make-to-order, or engineer-to-order.
- **Supplier strategy**: Sole or multiple sourcing, partnership depth, global versus local.
- **Competitive priorities**: Cost, quality, delivery, flexibility, and how they are traded off.

**Inputs**

- Corporate strategy and market analysis
- Long-range demand scenarios
- Technology and cost roadmaps
- Financial constraints (capital budget, target return)

**Outputs**

- **Business plan** and capital budget
- **Long-range capacity plan** (rough resource requirement, for example machine hours by type by year)
- Approved **network and process configuration**
- Policy set: service targets, inventory policy, make-or-buy rules

**Strategic capacity check (illustrative)**

A long-range resource requirement can be estimated from forecast volume and unit resource content:

$$R_{k,y} = \sum_{f} D_{f,y} \cdot h_{f,k}$$

where $D_{f,y}$ is forecast units of family $f$ in year $y$ and $h_{f,k}$ is hours of resource $k$ needed per unit. Comparing $R_{k,y}$ with installed capacity $C_{k,y}$ identifies when investment is required.

**Example**

A manufacturer forecasts Family A at 120,000 units in Year 3 and each unit needs 0.5 hours on CNC machining. Required hours are $120{,}000 \times 0.5 = 60{,}000$. If one machine provides $6{,}000 \times 0.85 = 5{,}100$ effective hours per year (assuming, for example, 6,000 scheduled hours at 85% utilization-efficiency), then $60{,}000 / 5{,}100 \approx 11.8$, so twelve machines are needed. If the plant has ten, the strategic plan must approve added capacity, outsource part of the load, or accept lower volume.

**Relationship to ERP**

Strategic planning is mostly **outside** the transactional ERP core. It uses ERP data (historical sales, costs, capacity) as input, and its outputs enter ERP as **master data and parameters**: new plants and work centers, routings, sourcing rules, and planning policies.

---

### Tactical Level

**Purpose**

Translate strategy into a **medium-range plan of aggregate output, resources, and inventory** and then into a **committed, item-level master schedule**. Tactical planning is where demand and supply are balanced, and where the firm commits to customers and suppliers.

The tactical level contains several linked sub-levels:

```mermaid
flowchart TD
    A[Strategic Plan: capacity, network, policies] --> B[Demand Planning: forecast by family and item]
    B --> C[S&OP: aggregate production and resource plan]
    C --> D[Resource Planning: long-term capacity check]
    D -->|infeasible| C
    D -->|feasible| E[Master Production Schedule: end items by week]
    E --> F[Rough-Cut Capacity Planning]
    F -->|infeasible| E
    F -->|feasible| G[Release MPS to MRP]
    G --> H[Operational Level]
    H -.->|shortages, overloads, performance| E
    H -.->|systemic infeasibility| C
```

#### Demand Planning

- Statistical and judgmental forecasts at family, item, and location level
- Consensus process that reconciles sales, marketing, and finance views
- Output is a **demand plan** that feeds S&OP and MPS

#### Sales and Operations Planning (S&OP)

S&OP is the cross-functional, monthly process that reconciles the demand plan with supply capability and financial targets, resulting in one agreed plan.

**Production planning strategies**

| Strategy | Mechanism | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Level | Constant output rate; inventory or backlog absorbs demand variation | Stable workforce and utilization | Inventory build-up, risk of obsolescence |
| Chase | Output follows demand through hiring, layoffs, overtime, subcontracting | Minimal inventory | Volatile labor cost, quality and morale risk |
| Hybrid | Base level with limited chase tools | Balanced cost and flexibility | More complex to manage |

**Aggregate inventory balance**

$$I_t = I_{t-1} + P_t - D_t$$

where $I_t$ is ending inventory (negative values represent backlog if backorders are allowed), $P_t$ is production, and $D_t$ is demand in period $t$.

**Aggregate cost model (illustrative linear form)**

$$\min \sum_{t=1}^{T} \left( c^{R} R_t + c^{O} O_t + c^{H} H_t + c^{F} F_t + c^{I} I_t^{+} + c^{B} I_t^{-} \right)$$

subject to workforce, overtime, and inventory balance constraints, where $R_t$ is regular-time output, $O_t$ is overtime output, $H_t$ and $F_t$ are hires and fires, $I_t^{+}$ is inventory, $I_t^{-}$ is backlog, and the $c$ terms are unit costs. Practical S&OP often uses spreadsheets and judgment rather than formal optimization; this formulation illustrates the trade-offs.

**Example**

Family A monthly forecast for the next four months is 800, 1,000, 1,400, and 1,000 units, opening inventory is 200, and the company adopts a level strategy at 1,000 units per month.

| Month | Forecast $D_t$ | Production $P_t$ | Ending Inventory $I_t$ |
| --- | --- | --- | --- |
| 0 |  |  | 200 |
| 1 | 800 | 1,000 | $200 + 1000 - 800 = 400$ |
| 2 | 1,000 | 1,000 | $400 + 1000 - 1000 = 400$ |
| 3 | 1,400 | 1,000 | $400 + 1000 - 1400 = 0$ |
| 4 | 1,000 | 1,000 | $0 + 1000 - 1000 = 0$ |

**Output**: Level plan works without backlog, and month 3 consumes the accumulated buffer. The team would then check whether 400 units of buffer at end of months 1 and 2 are acceptable in cost and shelf life, and whether resources support 1,000 units per month.

**S&OP cycle**

```mermaid
flowchart LR
    A[1. Data gathering and updates] --> B[2. Demand review]
    B --> C[3. Supply review]
    C --> D[4. Pre-S&OP reconciliation]
    D --> E[5. Executive S&OP meeting]
    E --> F[Approved plan]
    F --> A
```

#### Resource Planning

Resource planning converts the production plan into aggregate requirements for key resources (labor hours, machine hours, critical materials, storage), using **resource profiles** or **bills of resources**.

$$L_{k,t} = \sum_{f} P_{f,t} \cdot h_{f,k}$$

If $L_{k,t}$ exceeds available capacity $C_{k,t}$, S&OP must adjust the plan, add capacity through overtime or subcontracting, or accept a service impact.

#### Master Production Scheduling

The **MPS** disaggregates the production plan into **specific end items (or planning-BOM options), quantities, and dates**. It is the formal statement of what the plant intends to build and is the main anchor for MRP.

**Consistency rule with S&OP**

$$\sum_{i \in f} MPS_{i,t} \approx P_{f,t} \quad \text{(within an agreed tolerance)}$$

**Projected available balance (make-to-stock item)**

$$PAB_t = PAB_{t-1} + MPS_t - \max(F_t,\, CO_t)$$

The netting rule (maximum of forecast and orders, sum, or orders only inside the demand time fence) is a configuration choice.

**Available-to-Promise (ATP)**

ATP is the uncommitted supply that can be offered to new customer orders. For the first period:

$$ATP_1 = OH + MPS_1 - \sum_{\tau \in \text{first ATP window}} CO_\tau$$

where $OH$ is on-hand inventory and the window extends until the next period with an MPS quantity. Later MPS periods use:

$$ATP_t = MPS_t - \sum_{\tau \in \text{window}(t)} CO_\tau$$

Cumulative and discrete ATP variants exist.

**Time fences**

| Zone | Boundary | Typical Rule |
| --- | --- | --- |
| Frozen | Inside the **demand time fence** | Changes require senior approval; actual orders drive demand |
| Slushy | Between demand and planning time fences | Changes allowed within capacity and material feasibility |
| Liquid | Beyond the **planning time fence** | System may freely reschedule; forecasts drive demand |

**Example (MPS record)**

| Week | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Forecast | 30 | 30 | 30 | 30 | 30 | 30 |
| Customer orders | 38 | 27 | 12 | 5 | 0 | 0 |
| Projected available balance (start: 60) | 22 | 15 | 15 | 15 | 15 | 15 |
| MPS | 0 | 0 | 30 | 30 | 30 | 30 |

Assume the demand time fence is week 2 (orders drive demand) and the rule is $\max(F_t, CO_t)$ elsewhere. Week 1 uses orders: $PAB_1 = 60 + 0 - 38 = 22$. Week 2 uses orders: $PAB_2 = 22 + 0 - 27 = -5$, so an MPS receipt is needed. Because a quantity of 30 arriving in week 2 is shown as zero above, the table would be corrected to place the first MPS in week 2: $PAB_2 = 22 + 30 - 27 = 25$. The lesson: each MPS row must be built period by period until $PAB_t \ge$ safety stock, and inconsistent entries like the initial table above are exactly what the netting logic detects.

*(The corrected sequence with MPS in week 2 is: Week 2 MPS = 30, PAB = 25; Week 3 (max of 30, 12 = 30): PAB = 25 + 0 - 30 = -5, so MPS week 3 = 30, PAB = 25; and so on.)*

#### Rough-Cut Capacity Planning (RCCP)

RCCP tests the MPS against a handful of **critical resources** using a **bill of resources** (hours per end item per critical work center, often with lead-time offsets).

$$RCCP_{k,t} = \sum_{i} MPS_{i,t+\ell_{ik}} \cdot b_{ik}$$

where $b_{ik}$ is the bill-of-resources hours of resource $k$ per unit of item $i$ and $\ell_{ik}$ is the offset in periods.

RCCP is fast and approximate. It does not account for existing WIP, actual routings, or queue dynamics; detailed capacity planning at the operational level covers those.

**Tactical-level outputs**

- Agreed **production plan** by family (S&OP)
- **Resource plan** with approved capacity actions
- **MPS** by end item and week, cleared through RCCP
- Inventory and backlog targets, and service-level commitments

**Feedback to strategic level**

Persistent shortfalls (capacity chronically short, or chronic excess) are escalated as **strategic issues**: invest, divest, redesign the network, or change the product mix.

---

### Operational Level

**Purpose**

Convert the MPS into **specific material, capacity, and execution decisions** and manage the plan against real-world variability. Operational planning is characterized by high detail, frequent replanning, and close linkage to transaction data.

#### Material Requirements Planning (MRP)

MRP explodes the MPS through the BOM using on-hand inventory, scheduled receipts, lot-sizing rules, and lead times.

$$NR_t = \max\left(0,\ GR_t + SS - POH_{t-1} - SR_t\right)$$

where $GR_t$ is gross requirements, $SS$ is safety stock, $POH_{t-1}$ is projected on-hand at the end of the previous period, and $SR_t$ is scheduled receipts in period $t$.

Planned order receipts are sized by a lot-sizing rule (lot-for-lot, fixed order quantity, period order quantity, and others), and planned order releases are obtained by **offsetting** by lead time:

$$\text{Release}_t = \text{Receipt}_{t + LT}$$

**Example**

Component C is used 1 per unit of end item E. E's planned order releases are 50 in week 3 and 80 in week 5. C has on-hand 60, no scheduled receipts, lead time 2 weeks, lot-for-lot, safety stock 0.

| Week | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Gross requirements | 0 | 0 | 50 | 0 | 80 |
| Scheduled receipts | 0 | 0 | 0 | 0 | 0 |
| Projected on-hand (end) | 60 | 60 | 10 | 10 | 0 |
| Net requirements | 0 | 0 | 0 | 0 | 70 |
| Planned order receipt | 0 | 0 | 0 | 0 | 70 |
| Planned order release | 0 | 0 | 70 | 0 | 0 |

Week 3: $60 - 50 = 10$ remains. Week 5: gross 80 exceeds on-hand 10, so net is $80 - 10 = 70$, receipt is 70, and release occurs 2 weeks earlier in week 3.

**Outputs**: Planned orders, **action messages** (release, expedite, de-expedite, reschedule in, reschedule out, cancel), and pegging information linking supply to demand.

#### Detailed Capacity Planning (CRP)

CRP converts MRP planned and open orders into hours by work center and period using routings.

$$L_{w,t} = \sum_{o \in O_{w,t}} \left( S_o + q_o \cdot r_o \right)$$

where $S_o$ is setup time, $q_o$ is order quantity, and $r_o$ is run time per unit for operation $o$ in work center $w$ during period $t$. Load is compared with **rated capacity**:

$$C_w = H \cdot N \cdot U \cdot E$$

where $H$ is hours per period, $N$ is number of machines or workers, $U$ is utilization, and $E$ is efficiency.

Overloads are resolved by rescheduling, overtime, alternate routings, subcontracting, or feeding back to the MPS. Standard CRP assumes fixed lead times; behavior of finite-capacity or APS tools differs and depends on the vendor.

#### Purchasing and Supplier Scheduling

- Converts planned purchase orders into firm POs
- Communicates schedules and releases to suppliers via EDI, portals, or vendor-managed inventory
- Tracks supplier delivery performance and expedites as required

#### Shop Floor Control (SFC) and Execution

- Releases orders to the floor and creates a **dispatch list** for each work center
- Sequences jobs using priority rules
- Captures labor, machine, scrap, and completion transactions
- Monitors queues and flow with **input/output control**

**Common dispatching rules**

| Rule | Logic | Typical Effect |
| --- | --- | --- |
| Earliest due date (EDD) | Lowest due date first | Reduces maximum lateness |
| Shortest processing time (SPT) | Shortest operation first | Reduces average flow time and WIP |
| Critical ratio (CR) | Lowest ratio first | Balances due-date urgency with remaining work |
| Slack per remaining operation | Lowest slack per operation first | Accounts for operation count |

$$CR = \frac{\text{Due date} - \text{Today}}{\text{Remaining lead time}}$$

A ratio below 1 indicates the order is behind schedule.

**Input/output control**

$$\text{Queue}_{t} = \text{Queue}_{t-1} + \text{Input}_t - \text{Output}_t$$

Persistent input exceeding output indicates a growing queue and lengthening lead times; the remedy is to increase capacity or reduce releases, not simply to expedite.

**Operational-level outputs**

- Released manufacturing and purchase orders
- Dispatch lists, expedite lists, and exception reports
- Actual completions, receipts, and costs posted to inventory and finance

**Feedback to tactical level**

Recurring shortages, chronic overloads, poor yield, and supplier failures signal that the MPS or the production plan is not achievable and must be revised.

---

### Interaction Between Levels

**Downward flow (plans and constraints)**

| From | To | What Passes Down |
| --- | --- | --- |
| Strategic | Tactical | Capacity envelope, network, policies, service targets, financial targets |
| S&OP | MPS | Family-level production rates, resource actions, inventory targets |
| MPS | MRP | End-item build quantities and dates within time fences |
| MRP | Shop floor and purchasing | Planned and firm orders with due dates |

**Upward flow (feedback)**

| From | To | What Passes Up |
| --- | --- | --- |
| Shop floor, suppliers | MRP | Completions, receipts, scrap, delays, shortages |
| MRP, CRP | MPS | Material or capacity infeasibility, action messages |
| MPS | S&OP | Attainment versus plan, chronic mismatches by family |
| S&OP | Strategic | Structural capacity gaps, portfolio and network issues |

```mermaid
sequenceDiagram
    participant S as Strategic
    participant T as Tactical (S&OP, MPS)
    participant O as Operational (MRP, CRP, SFC)
    S->>T: Capacity envelope, policies, targets
    T->>O: MPS, released plan within time fences
    O->>O: Execute, buffer variability
    O-->>T: Shortages, overloads, plan attainment
    T-->>T: Replan MPS, adjust S&OP
    T-->>S: Structural gaps, investment needs
```

**Consistency checks between levels**

| Check | Levels | Method |
| --- | --- | --- |
| Volume reconciliation | S&OP to MPS | Sum of item MPS equals family plan within tolerance |
| Capacity feasibility | MPS to MRP | RCCP on critical resources |
| Material and detailed capacity feasibility | MRP to shop floor | CRP, availability checks, action messages |
| Financial reconciliation | All | Plan converted to currency and compared with budget |

---

### Horizon, Frequency, and Time Bucket Alignment

Horizons should be at least as long as the **cumulative lead time** (CLT) of the item, otherwise long-lead components cannot be ordered in time. For a product structure with the critical path of lead times:

$$CLT = \max_{\text{paths}} \sum_{j \in \text{path}} LT_j$$

**Example**

| Item | Lead Time (weeks) |
| --- | --- |
| Final assembly | 2 |
| Sub-assembly | 3 |
| Machined part | 4 |
| Raw material purchase | 6 |

Along the path from raw material through machined part, sub-assembly, and final assembly, $CLT = 6 + 4 + 3 + 2 = 15$ weeks. The MPS horizon must therefore extend at least 15 weeks, and in practice longer to allow for planning and change.

**Bucket rollup**

Typical practice uses **finer buckets near the present and coarser buckets further out**, which balances precision against data quality. For example: weekly for 13 weeks, monthly for the following 12 months, and quarterly beyond.

**Rolling horizon planning**

Plans are regenerated periodically and the horizon slides forward, keeping the planning window constant.

| Level | Typical Replan Frequency | Rolling Practice |
| --- | --- | --- |
| Strategic | Annual or event-driven | Refresh long-range plan |
| S&OP | Monthly | Roll forward one month |
| MPS | Weekly | Roll forward one week |
| MRP | Daily to weekly (regenerative or net-change) | Reprocess with latest data |
| Shop floor | Continuous | Update dispatch lists each shift |

**MRP processing modes**

- **Regenerative**: Recompute all items from scratch at intervals. Simple and thorough, but computationally heavy for large systems.
- **Net-change**: Recompute only items affected by changes since the last run. Faster and more responsive; requires disciplined transaction processing.

Behavior depends on the ERP product and configuration.

---

### Mapping the Hierarchy to ERP Systems

| Hierarchy Element | Typical ERP Concept | Typical Data or Parameters |
| --- | --- | --- |
| Strategic capacity and network | Plant, work center, and sourcing master data | Capacity calendars, sourcing rules |
| Demand plan | Demand management, forecast module | Forecast versions, planning strategy by item |
| S&OP | Sales and operations planning or integrated business planning module | Family definitions, planning hierarchy, planning versions |
| MPS | Master planning or demand-driven planning, MPS items | MPS flag, time fences, planning strategy |
| RCCP | Resource planning and bill of resources | Critical work centers, load profiles |
| MRP | MRP run, planning run | MRP type, lot size, lead time, safety stock, planning time fence |
| CRP | Capacity evaluation, capacity leveling | Routings, work center capacity, shifts |
| Purchasing | Requisitions, purchase orders, scheduling agreements | Vendor lead time, contracts |
| Shop floor | Production orders, work orders, confirmations | Order status, operation confirmations |

Naming and depth of functionality vary across vendors (for example SAP, Oracle, Microsoft Dynamics, Infor, Odoo); the concepts above are general.

**Configuration parameters commonly tied to the hierarchy**

- Planning strategy or make-to-stock, make-to-order, assemble-to-order flags per item
- Demand time fence and planning time fence lengths
- Planning bucket definitions (day, week, month)
- Lot-sizing procedure and safety stock levels per item
- Planning horizon length and MRP scope (plants, MRP areas)
- Firm planned order and planning-frozen indicators

---

### Worked Example: Cascading a Change Through the Hierarchy

**Scenario**: A key customer announces a 20% increase in Family A demand starting next quarter.

**Step 1: Demand planning (tactical)**

The demand plan for Family A rises from 1,000 to 1,200 units per month. Consensus review confirms the increase and specifies the item mix (for example, 60% Item A1, 40% Item A2).

**Step 2: S&OP (tactical)**

The supply review tests resources.

$$L_{k} = P_{A} \cdot h_{A,k} = 1{,}200 \times 0.5 = 600 \text{ hours per month on resource } k$$

If available capacity is 550 hours per month, the shortfall is 50 hours. Options considered: overtime (about 9% of capacity), subcontracting part of the machining, or adding a second shift. S&OP selects a mix and records the cost impact. If shortfalls persisted over many months, the issue would be escalated as a **strategic capacity** question.

**Step 3: MPS and RCCP (tactical)**

The master scheduler splits the 1,200 units into weekly item-level quantities within time fences and confirms with RCCP on the critical machining center. Items inside the demand time fence are left unchanged unless approved.

**Step 4: MRP (operational)**

Higher MPS quantities explode to components. MRP generates planned orders and action messages, such as **reschedule in** for existing purchase orders that must arrive earlier, and new planned purchase orders for materials with long lead times.

**Step 5: CRP and purchasing (operational)**

CRP flags overloads at a specific work center in weeks 3 and 4. Planners level the load using alternate routings and overtime. Buyers contact suppliers to confirm the pulled-in delivery dates; one supplier cannot meet a date, so the buyer reports a **material constraint** back to the master scheduler.

**Step 6: Shop floor (operational)**

Dispatch lists are updated; supervisors sequence jobs using critical ratio for the constrained work center.

**Step 7: Feedback**

The supplier constraint pushes one MPS quantity out by a week, which is communicated to sales through ATP. If constraints recur, the next S&OP cycle revisits supplier capacity and safety stock policy.

```mermaid
flowchart TD
    A[Customer announces +20% demand] --> B[Demand plan updated: 1,000 to 1,200 per month]
    B --> C[S&OP supply review: 600 hours needed vs 550 available]
    C --> D{Close 50-hour gap}
    D -->|overtime or second shift| E[Update resource plan]
    D -->|subcontract| E
    E --> F[MPS updated by item and week]
    F --> G[RCCP on critical work center]
    G --> H[MRP explosion and action messages]
    H --> I[CRP overload weeks 3 and 4]
    H --> J[Purchasing: supplier confirms dates]
    J -->|supplier cannot meet date| K[Constraint feedback to MPS]
    K --> F
    I --> L[Load leveling and dispatch update]
    L --> M[Shop floor execution]
```

---

### Design Principles and Common Pitfalls

**Design principles**

1. **Match decision to level**: Do not schedule machines in S&OP; do not decide plant investment in MRP.
2. **Aggregate where information is poor**: Use family-level planning for distant periods.
3. **Enforce top-down consistency and bottom-up feedback**: Both directions are required for a closed loop.
4. **Use time fences** to protect near-term stability while retaining long-term flexibility.
5. **Plan capacity at every level** with a technique proportionate to the level: resource planning, RCCP, CRP.
6. **Maintain data integrity**: BOM, routing, inventory, and lead-time accuracy determine the credibility of every level.
7. **Use one set of numbers**: S&OP should produce a single plan that finance, sales, and operations all use.

**Common pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Levels operate in isolation | Plans conflict, executives lose trust in the numbers | Formal S&OP with governance and reconciliation |
| MPS overloaded ("dumping") | Chronic expediting, missed dates | Capacity check (RCCP) before release, time fences |
| Excessive MPS changes | System nervousness, unstable MRP | Frozen and slushy zones, firm planned orders |
| Aggregate plan ignores mix | Family totals are met but wrong items are built | Disaggregation rules, mix-aware resource profiles |
| Horizon shorter than cumulative lead time | Late orders for long-lead components | Extend horizon, set planning time fence properly |
| Strategy not linked to planning parameters | Policies (service, inventory) not reflected in ERP settings | Translate policy to item-level parameters and review regularly |
| No upward escalation | Structural capacity problems treated as daily firefighting | Defined triggers to escalate to S&OP and strategic review |

---

### Metrics by Level

| Level | Representative Metrics | Definition or Notes |
| --- | --- | --- |
| Strategic | Return on assets, capacity utilization, market share, cost per unit trend | Long-term performance and structure |
| Strategic | Percentage of demand served by in-house vs outsourced capacity | Make-or-buy outcomes |
| Tactical | Forecast accuracy (MAPE, bias) | $MAPE = \frac{100%}{n}\sum \left |
| Tactical | S&OP plan attainment | Actual output as a percentage of planned output |
| Tactical | MPS adherence, MPS stability | Percentage of MPS quantities built on time; change frequency within fences |
| Tactical | Inventory turns, days of supply | COGS / average inventory; on-hand / average daily usage |
| Operational | On-time delivery (OTD), fill rate | Orders or units delivered as promised |
| Operational | Schedule adherence, WIP, queue time | Orders completed as scheduled; work in process; time in queue |
| Operational | Inventory record accuracy | Records within tolerance / records counted |
| Operational | Shortage frequency, expedite count | Indicators of plan quality upstream |

Choosing measures at the right level avoids penalizing planners for outcomes they do not control, for example holding a shop supervisor accountable for demand forecast bias.

---

### Variations by Manufacturing Environment

| Environment | Strategic Emphasis | Tactical Emphasis | Operational Emphasis |
| --- | --- | --- | --- |
| Make-to-stock | Network and inventory positioning | Forecast accuracy, finished-goods inventory targets, MPS of end items | Replenishment, line scheduling |
| Assemble-to-order | Modular design, component commonality | MPS of options or modules using planning BOMs, final assembly schedule | Component availability, final assembly sequencing |
| Make-to-order | Flexible capacity, lead-time competitiveness | Capacity loading against backlog, lead-time quotation | Job scheduling, dispatching |
| Engineer-to-order | Engineering and project capability | Project and milestone scheduling, resource commitment | Design release, purchasing long-lead items, project tracking |
| Process/continuous | Plant scale, technology, campaign strategy | Campaign and recipe planning, tank and storage capacity | Batch scheduling, recipe execution |

In MTO and ETO settings, the MPS may consist of customer orders or projects rather than forecast-driven end items, and RCCP may be replaced by backlog-based capacity loading.

---

### Modern Extensions

- **Integrated Business Planning (IBP)**: Extends S&OP by integrating financial planning, scenario analysis, and strategic planning more tightly, often with software support and shorter cycles.
- **Advanced Planning and Scheduling (APS)**: Adds finite-capacity, constraint-based optimization at the tactical and operational levels. Behavior depends on the vendor and the model.
- **Demand-driven approaches (for example DDMRP)**: Introduce decoupling buffers and demand-signal-driven replenishment to reduce distortion propagated between levels; adoption and results vary by context.
- **Digital twins and simulation**: Enable what-if evaluation of strategic and tactical alternatives against a model of the plant [Speculation: maturity and accuracy vary considerably by implementation].
- **Real-time execution data (IIoT, MES integration)**: Shortens the feedback loop between shop floor and planning levels.

---

**Conclusion**

The planning hierarchy organizes manufacturing decisions by **horizon, aggregation, and reversibility**. The **strategic** level fixes capabilities and policies; the **tactical** level (demand planning, S&OP, MPS, RCCP) balances demand and supply and commits a feasible build plan; the **operational** level (MRP, CRP, purchasing, shop floor control) turns that plan into orders and executes it under real-world variability. Effective planning depends on top-down consistency, bottom-up feedback, appropriate time fences, capacity checks at every level, and clean master data, all of which are supported by, and configured within, the ERP system.

---

**Related Topics**

- Sales and Operations Planning (S&OP) process, meeting cadence, and governance
- Aggregate planning strategies and cost trade-offs (level, chase, hybrid)
- Forecasting methods and forecast error measurement
- Master Production Scheduling, time fences, and available-to-promise
- Bill of resources and rough-cut capacity planning techniques
- MRP logic, lot-sizing rules, safety stock and safety lead time
- Capacity Requirements Planning and finite-capacity scheduling
- Shop floor control, dispatching rules, and input/output control
- Cumulative lead time, planning horizons, and time bucket design
- Integrated Business Planning and Advanced Planning and Scheduling
- Demand-driven MRP and buffer positioning
- ERP configuration of planning parameters and planning strategies
## Closed Loop MRP Feedback Mechanisms

### Definition and Purpose

Closed Loop MRP extends basic Material Requirements Planning by adding **feedback mechanisms** that return execution-level information (from the shop floor and supplier base) back into the planning system, allowing plans to be validated against real capacity and continuously adjusted when execution deviates from what was planned. Basic ("open loop") MRP calculates what materials are needed and when, but has no mechanism to confirm that the plan is actually achievable or to reconcile the plan when reality diverges from it. Closed Loop MRP closes this gap by embedding feedback loops at each planning level.

### The Closed Loop Structure

```mermaid
flowchart TD
    SOP[Production Planning / S&OP] --> RRP[Resource Requirements Planning]
    RRP -->|Feasibility Feedback| SOP
    RRP --> MPS[Master Production Schedule]
    MPS --> RCCP[Rough-Cut Capacity Planning]
    RCCP -->|Feasibility Feedback| MPS
    MPS --> MRP[Material Requirements Planning]
    MRP --> CRP[Capacity Requirements Planning]
    CRP -->|Feasibility Feedback| MRP
    MRP --> PAC[Production Activity Control / Execution]
    PAC -->|Shop Floor Feedback| MRP
    PAC -->|Supplier Feedback| MRP
    MRP -->|Replan Trigger| MPS
```

The defining feature of Closed Loop MRP is that every arrow pointing "back up" the hierarchy is a **feedback mechanism** — a formal, systematic path by which lower-level execution reality informs and potentially forces revision of higher-level plans.

### Core Feedback Mechanisms

#### 1. Capacity Feedback Loops

At each planning level, a capacity check validates the plan against available resources before it proceeds. If capacity is insufficient, feedback flows back to force a plan revision rather than releasing an infeasible schedule.

| Planning Level | Capacity Check | Feedback Target |
| --- | --- | --- |
| Production Plan (aggregate) | Resource Requirements Planning (RRP) | Sales & Operations Plan |
| Master Production Schedule | Rough-Cut Capacity Planning (RCCP) | MPS |
| MRP-generated planned orders | Capacity Requirements Planning (CRP) | MRP / MPS |

**Key Points**

- RCCP checks the MPS against critical/bottleneck resources only (a coarse check), while CRP checks detailed MRP planned orders against all work centers using routing data and time-phased capacity
- When CRP identifies an overload (required capacity > available capacity in a given period), this feedback forces one of: order re-scheduling, alternate routing, overtime/capacity addition, or MPS revision
- Without this feedback loop, MRP will generate planned orders that assume infinite capacity, producing schedules that cannot physically be executed — a defining weakness of basic (open-loop) MRP that Closed Loop MRP corrects

$$\text{Capacity Load}_{wc,t} = \sum_{i} (\text{Planned Order Qty}_{i,t} \times \text{Run Time per Unit}_{i,wc}) + \text{Setup Time}_{wc,t}$$

If $\text{Capacity Load}_{wc,t} > \text{Available Capacity}_{wc,t}$, an overload condition triggers feedback to the planning level above.

#### 2. Shop Floor Feedback (Production Activity Control)

Production Activity Control (PAC), also called shop floor control, is the execution layer that dispatches, sequences, and tracks work orders through work centers. It generates continuous feedback into MRP/CRP regarding:

- **Order status**: actual start/completion times vs. planned, quantities completed vs. planned, scrap/yield reported
- **Actual vs. planned lead times**: if actual queue times, run times, or move times deviate from the lead times MRP assumed when time-phasing orders, this feedback should trigger lead time parameter updates
- **Input/Output Control**: compares planned input (work released to a work center) against actual input, and planned output (expected completions) against actual output, at each work center

**Input/Output Control Report Logic**

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Planned Input | From MRP/CRP release schedule | Work scheduled to arrive at work center |
| Actual Input | Measured on shop floor | Work that actually arrived |
| Cumulative Input Deviation | $\sum(\text{Actual Input} - \text{Planned Input})$ | Persistent deviation signals upstream schedule/routing errors |
| Planned Output | From CRP capacity plan | Expected completions per period |
| Actual Output | Measured on shop floor | Actual completions per period |
| Cumulative Output Deviation | $\sum(\text{Actual Output} - \text{Planned Output})$ | Negative trend signals capacity shortfall or efficiency loss; growing queue/backlog |

If actual output consistently falls below planned output, the feedback mechanism should trigger investigation (capacity shortfall, quality issue, absenteeism) and, if structural, a revision to the CRP capacity assumptions feeding back into MRP.

#### 3. Supplier/Purchasing Feedback

For purchased materials, feedback flows from the procurement/receiving function back into MRP:

- **Purchase order acknowledgments**: supplier-confirmed dates that differ from the originally requested date must update the MRP scheduled receipt date
- **Receipt feedback**: actual received quantity and date vs. planned, feeding into inventory record accuracy
- **Supplier lead time performance**: systematic tracking of actual vs. quoted lead time, which should periodically update the lead time master data used in future MRP netting

$$\text{Lead Time Variance} = \text{Actual Receipt Date} - \text{Planned Receipt Date}$$

Persistent positive variance (late) across multiple POs for a given supplier/item is a feedback signal that the item master's planned lead time parameter should be increased, improving future MRP accuracy.

#### 4. Exception-Based Feedback (Action Messages)

MRP systems generate **action messages** (also called exception messages) as a feedback mechanism directing planner attention to situations requiring intervention, rather than requiring planners to review every record.

Common action message types:

| Message Type | Trigger Condition | Required Planner Action |
| --- | --- | --- |
| Reschedule In | Open order due date later than currently needed | Expedite / pull in due date |
| Reschedule Out | Open order due date earlier than currently needed | De-expedite / push out due date |
| Cancel | Open order no longer needed (demand disappeared) | Cancel order |
| Release | Planned order has reached its release point | Convert planned order to firm/actual order |
| New Order | Net requirement identified with no existing supply | Create new planned order (often automatic) |

This exception-based feedback is central to Closed Loop MRP's practicality — it allows planners to manage by exception rather than manually reviewing the entire time-phased record for every item every planning cycle.

#### 5. Feedback into Master Data

A less visible but critical feedback mechanism is the periodic update of **planning parameters** (item master data) based on accumulated execution history:

- Lead times (manufacturing and purchasing)
- Safety stock levels (based on observed forecast error/demand variability)
- Lot sizing rules (based on observed setup cost/holding cost tradeoffs)
- Scrap/yield factors (based on observed actual yield vs. assumed yield in the BOM)

Without this data-level feedback loop, the MRP system's plans degrade in accuracy over time even if the transactional feedback loops (capacity, shop floor, supplier) are functioning, because the underlying parameters the calculations depend on become stale.

### The Full Closed-Loop MRP Hierarchy (MRP II Context)

Closed Loop MRP is the direct conceptual predecessor to **MRP II (Manufacturing Resource Planning)**, which extends the same feedback philosophy to financial and business planning levels (translating unit-based plans into dollarized financial statements and feeding actual cost/financial performance back into planning assumptions).

```mermaid
flowchart TD
    A[Strategic/Business Plan] --> B[Sales & Operations Plan]
    B --> C[Master Production Schedule]
    C --> D[Material Requirements Planning]
    D --> E[Capacity Requirements Planning]
    E --> F[Production Activity Control]
    F -->|Actuals & Variance Feedback| E
    E -->|Feasibility Feedback| D
    D -->|Feasibility Feedback| C
    C -->|Feasibility Feedback| B
    B -->|Financial Performance Feedback| A
```

### Example

**Scenario**: A manufacturer's MRP generates a planned order for 500 units of Component X, due into stock in Week 6, to support a Week 7 assembly build. The order is released to the shop floor in Week 3 (assuming a 3-week manufacturing lead time).

**Feedback loop in action:**

1. **CRP check at release**: Before release, CRP checks Work Center 12 (where Component X is machined) and finds it already loaded at 105% of capacity in Week 4 due to a rush order added after the original MRP run. This capacity feedback is surfaced as an overload exception before the order is released.
2. **Planner response**: The planner either authorizes overtime at Work Center 12 (capacity feedback resolved by adding capacity) or reschedules Component X's start date, which generates a "Reschedule Out" action message against the dependent assembly order in Week 7.
3. **Shop floor feedback during execution**: Once released, Production Activity Control tracks actual progress. By Week 4, actual output at Work Center 12 is running 15% below planned output due to a tooling issue.
4. **Feedback triggers replan**: The cumulative output deviation from Input/Output Control crosses a threshold, triggering an automatic reschedule recommendation (Reschedule Out action message) on Component X's due date, which MRP then propagates as an updated dependent demand date to the Week 7 assembly order — closing the loop by reflecting shop floor reality back into the plan before the shortage causes an unplanned line-down event.

[Inference] The specific threshold levels for triggering automatic reschedule recommendations (e.g., percentage deviation, number of periods) are configurable per implementation and vary by ERP system and company planning policy; there is no universal standard threshold.

### Common Pitfalls

**Key Points**

- Implementing MRP without CRP, resulting in "open loop" behavior where infeasible plans are released without capacity validation
- Collecting shop floor data (order status, actuals) but not systematically feeding it back into lead time and capacity parameter updates, causing plan accuracy to degrade over time despite data collection effort
- Action message overload: poorly tuned exception thresholds generate excessive reschedule messages, causing planners to ignore or ineffectually process the feedback ("action message fatigue")
- Treating input/output control as a reporting exercise rather than a trigger for actual capacity or schedule adjustment
- Failing to close the loop on supplier lead time feedback, so purchased-item lead times in the item master remain systematically inaccurate

**Next Steps**

- Capacity Requirements Planning (CRP) mechanics and load calculation
- Rough-Cut Capacity Planning (RCCP) vs. CRP distinctions
- Input/Output Control theory and application
- Production Activity Control and shop floor dispatching rules
- MRP II financial integration and business planning feedback
- Action message design and exception management
- Master Production Scheduling (MPS) stability and time fences
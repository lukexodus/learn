## Secondary Reports: Exception, Performance, and Planning Reports


### Overview

Beyond the primary output of planned orders and order releases, MRP systems generate a family of **secondary reports** that support planner decision-making, system health monitoring, and organizational performance measurement. These are broadly grouped into three categories: **exception reports** (flagging conditions requiring planner judgment or intervention), **performance reports** (measuring how well the planning system and the supply chain it governs are actually performing against targets), and **planning reports** (supporting broader analysis, what-if evaluation, and cross-functional visibility beyond the immediate order-level recommendation).

### Category 1: Exception Reports

#### Key Points

- Exception reports surface **conditions where the current plan or data state deviates from expected/valid parameters**, requiring planner attention rather than automatic system action.
- **Common exception message types**:
  - *Reschedule-In*: An open order's due date should be moved earlier because net requirements now show an earlier need.
  - *Reschedule-Out*: An open order's due date should be pushed later because the need has been delayed or reduced.
  - *Cancel*: An open order is no longer needed at all based on current net requirements.
  - *Expedite*: A firm order is at risk of being late relative to a now-more-urgent requirement and requires acceleration.
  - *De-expedite*: The inverse — an order was expedited previously but the urgency has since relaxed.
  - *Item Below Safety Stock*: Projected on-hand balance falls below the configured safety stock threshold in one or more future buckets.
  - *Negative Inventory / Past Due*: Data integrity or overdue-order conditions (see prior chapter items).
  - *Orphaned Order*: An open order has no pegged demand justifying its existence (often caused by upstream demand cancellation).
  - *BOM/Routing Data Exception*: Missing or invalid BOM component, routing operation, or work center data preventing proper explosion or scheduling.
- **Exception report structure** typically groups messages by exception type and/or by priority/severity, often with configurable thresholds (e.g., only surface reschedule messages larger than N days, or shortage messages larger than a dollar-value threshold) to prevent the report from being flooded with immaterial noise.
- **Actionability is the defining trait**: unlike planned order reports (which recommend new supply), exception reports address the *health and validity of the existing plan* — planners are expected to review, investigate root cause, and take corrective action (accept the system suggestion, override it, or fix underlying data).

### Category 2: Performance Reports

#### Key Points

- Performance reports measure **outcomes**, not just plan status — did the planning process actually deliver the service level, inventory efficiency, and schedule adherence the organization needs.
- **Common performance metrics**:
  - *Schedule/Plan Adherence*: Percentage of planned orders released and completed on their originally calculated dates without significant reschedule activity.
  - *Forecast Accuracy*: Measured via MAPE (Mean Absolute Percentage Error), MAD (Mean Absolute Deviation), or bias, comparing forecasted demand against actual demand.
  - *Inventory Turns / Days of Supply*: Measures capital efficiency — how quickly inventory investment converts into consumed/sold material.
  - *Fill Rate / Service Level*: Percentage of demand satisfied from available stock without stockout or backorder.
  - *Supplier On-Time Delivery / Lead Time Adherence*: Actual receipt date vs. promised/planned date for purchased items, used to validate whether configured lead times in the item master reflect real supplier performance.
  - *MRP System Nervousness Index*: A measure (often a count or percentage) of how frequently planned orders change quantity or date between consecutive MRP runs without corresponding real-world demand/supply changes — a diagnostic for parameter mistuning (see prior chapter item on sensitivity analysis).
  - *Planner Productivity / Exception Volume Trend*: Tracks whether exception message volume is trending up or down over time, indicating whether underlying data quality and parameter tuning are improving or degrading.
- **Feedback loop function**: Performance reports close the loop back into parameter tuning — e.g., persistent late supplier deliveries revealed by lead-time adherence reporting should trigger a lead-time master data update, not just repeated expedite exceptions cycle after cycle.

### Category 3: Planning Reports

#### Key Points

- Planning reports support **broader visibility and what-if analysis** beyond the mechanical MRP output, often bridging MRP with S&OP (Sales & Operations Planning), capacity planning, and financial reporting.
- **Common planning report types**:
  - *Pegging Report*: Traces a planned or firm order back through the BOM/demand chain to its ultimate originating demand (sales order, forecast, or higher-level assembly need) — critical for impact analysis when a demand changes or a supply disruption occurs.
  - *Time-Phased Inventory Projection*: The full multi-bucket grid showing gross requirements, scheduled receipts, projected on-hand, and available quantities across the entire planning horizon for a given item — the underlying detail behind summary exception messages.
  - *Capacity/Load Report*: Cross-references planned and released orders against work center or resource capacity (feeding into or validating against Capacity Requirements Planning), surfacing overloaded periods before they become execution problems.
  - *Buyer/Planner Action Report*: A consolidated, often role-filtered view combining planned orders, exceptions, and relevant performance flags for a specific buyer or planner's assigned item portfolio — designed as the primary daily working screen rather than requiring navigation across multiple separate reports.
  - *ABC/XYZ Segmentation Report*: Classifies items by value (ABC) and demand variability (XYZ) to support differentiated planning parameter policy (see prior chapter item on tuning).
  - *What-If Simulation Comparison*: Side-by-side output of a proposed parameter or demand change against the current baseline plan, used before committing changes to live planning data.

### Example: Integrated Daily Planner Workflow

A planner's typical use of these three report categories in sequence:

1. **Performance Report check** (weekly cadence): Reviews forecast accuracy and supplier on-time delivery trend for their portfolio — notices Supplier B's on-time delivery has degraded from 95% to 78% over the past quarter.
2. **Exception Report review** (daily): Sees a cluster of "Expedite" and "Reschedule-In" messages concentrated on items sourced from Supplier B — the pattern now has a probable root cause (deteriorating supplier lead-time reliability) rather than appearing as isolated noise.
3. **Planning Report action**: Runs a Pegging Report on the most critical affected item to confirm which customer orders are at risk, then uses a What-If Simulation to test the effect of increasing that item's lead time and safety stock parameters to reflect the supplier's actual current performance, before committing the change to production planning parameters.

### Diagram: Secondary Report Categories and Feedback Loop (svg_diagram)

```mermaid
flowchart TD
    A[MRP Run Output] --> B[Exception Reports]
    A --> C[Performance Reports]
    A --> D[Planning Reports]
    B --> E[Reschedule In/Out, Cancel, Expedite, Below Safety Stock]
    C --> F[Forecast Accuracy, Fill Rate, Nervousness Index, Supplier OTD]
    D --> G[Pegging, Time-Phased Projection, Capacity Load, What-If Simulation]
    E --> H[Planner Investigates Root Cause]
    F --> H
    G --> H
    H --> I{Root Cause Type}
    I -->|Data/Parameter Issue| J[Update Master Data or Planning Parameters]
    I -->|Genuine Supply/Demand Change| K[Take Order-Level Action]
    J --> L[Feed Back into Next MRP Run]
    K --> L
    L --> A
```

### Common Pitfalls

- **Treating exception reports as a to-do list of individual transactions rather than a diagnostic signal**: Repeatedly clearing the same category of exception (e.g., chronic reschedule-in messages for one supplier) without investigating root cause wastes planner effort on symptoms rather than fixing underlying master data or supplier performance issues.
- **No exception threshold tuning**: Reports flooded with immaterial exceptions (e.g., 1-day reschedules on low-value items) train planners to ignore the report entirely, obscuring genuinely critical exceptions within the noise.
- **Measuring performance only in aggregate**: Company-wide fill rate or inventory turns can mask serious underperformance concentrated in a specific item category or supplier relationship; segmented (by ABC class, by supplier, by product line) performance reporting is typically necessary to identify actionable patterns.
- **Disconnected reporting silos**: When exception, performance, and planning reports are reviewed by different roles without cross-referencing (e.g., procurement reviews supplier performance separately from the planner's exception queue), root-cause patterns that span both are missed. [Inference — the degree of silo risk depends on organizational structure and reporting-tool integration, not the MRP logic itself]
- **Confusing plan adherence with plan quality**: A plan can show high "adherence" (few reschedules) simply because time fences suppress visible changes, not because the underlying plan is actually well-calibrated to real demand and supply conditions — schedule adherence metrics should be interpreted alongside nervousness and forecast accuracy metrics, not in isolation.

### Related Topics

- Exception Message Types and Threshold Configuration
- Pegging and Multi-Level Demand Traceability
- Key Performance Indicators for MRP/ERP Planning Effectiveness
- System Nervousness and Planning Parameter Tuning
- Capacity Requirements Planning (CRP) and Load Leveling
- ABC/XYZ Inventory Segmentation for Differentiated Policy
- Sales & Operations Planning (S&OP) Integration with MRP Outputs
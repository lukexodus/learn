## Preventive, Predictive, and Corrective Maintenance


### Overview

Maintenance strategy within ERP/MRP systems governs how manufacturing equipment availability is protected against failure, and directly affects production scheduling, capacity planning, and material requirements. The three primary strategies — Corrective, Preventive, and Predictive — represent increasing levels of proactivity, cost of implementation, and reliance on data integration between Enterprise Asset Management (EAM) modules and shop-floor systems.

### Core Concepts

**Corrective Maintenance (CM)**

Maintenance performed after a failure or fault has occurred, restoring equipment to operational condition. Also called "run-to-failure" or "reactive maintenance."

**Preventive Maintenance (PM)**

Maintenance performed on a fixed schedule (time-based or usage-based) regardless of equipment condition, intended to reduce the probability of failure.

**Predictive Maintenance (PdM)**

Maintenance triggered by the actual condition of equipment, inferred from sensor data, vibration analysis, thermography, oil analysis, or other condition-monitoring techniques, aiming to intervene just before failure.

**Mean Time Between Failures (MTBF)** and **Mean Time To Repair (MTTR)**

Standard reliability metrics used to benchmark maintenance program effectiveness and plan spare parts inventory.

**Failure Mode and Effects Analysis (FMEA)**

A structured method for identifying potential failure modes, their causes, and effects, used to determine which assets warrant PM or PdM investment versus acceptable run-to-failure risk.

### Comparison of Strategies

| Dimension | Corrective | Preventive | Predictive |
| --- | --- | --- | --- |
| Trigger | Failure event | Fixed schedule/usage | Real-time condition data |
| Planning Horizon | Unplanned/reactive | Planned in advance | Planned with lead-time window |
| Cost Profile | Low upfront, high downtime cost | Moderate, some unnecessary service | Higher upfront (sensors/analytics), lowest downtime cost |
| Data Requirement | None | Historical failure/usage data | Continuous sensor telemetry |
| ERP Integration Complexity | Minimal (work order on demand) | Moderate (maintenance plans, calendars) | High (IoT/SCADA integration, analytics engine) |
| Best Suited For | Low-criticality, low-cost-to-replace assets | Medium-criticality assets with known wear patterns | High-criticality, high-downtime-cost assets |

### Preventive Maintenance in ERP: Mechanics

1. **Maintenance Plan** — Defines the strategy: time-based (e.g., every 90 days), usage-based (e.g., every 5,000 operating hours), or a combination (whichever occurs first)
2. **Task List / Maintenance Item** — Specifies the operations to perform (inspect, lubricate, replace filter), required parts, labor hours, and skills
3. **Scheduling Engine** — Runs a background job (often called a "PM scheduling run") that generates maintenance orders ahead of the due date based on a configurable lead-time offset
4. **Maintenance Order** — A work order analogous to a production order, consuming spare parts from inventory and labor from the maintenance workforce, which can trigger MRP for spare parts replenishment
5. **Completion & History** — Confirmed maintenance orders update equipment history, reset the next due date, and feed reliability metrics

### Predictive Maintenance: Architecture

```mermaid
flowchart LR
    A[IoT Sensors / PLC Data] --> B[Edge Gateway / Historian]
    B --> C[Condition Monitoring Platform]
    C --> D{Threshold or ML Model Anomaly Detected?}
    D -->|No| C
    D -->|Yes| E[Alert Generated]
    E --> F[ERP/EAM Notification Created]
    F --> G[Maintenance Order Auto-Generated]
    G --> H[MRP Triggered for Spare Parts]
    H --> I[Maintenance Scheduled in Available Window]
    I --> J[Work Executed & Equipment History Updated]
    J --> C
```

Predictive systems typically use one or more of:

- **Threshold-based rules** — simple upper/lower bounds on a sensor reading (e.g., vibration RMS > 4.5 mm/s)
- **Statistical process control** — control charts detecting drift or trend
- **Machine learning models** — trained on historical failure signatures to output a remaining-useful-life (RUL) estimate

$$RUL_t = f(x_1, x_2, \ldots, x_n)_{t}$$

where $x_i$ represents sensor feature inputs at time $t$, and $f$ is a trained regression or survival model. [Inference] Exact model architecture (LSTM, gradient-boosted trees, survival analysis) is implementation-specific and not standardized across vendors.

### Integration with MRP and Production Scheduling

- **Capacity Planning** — Scheduled PM/PdM windows are blocked in the capacity plan as unavailable time, reducing available machine hours for production order scheduling
- **Spare Parts MRP** — Maintenance Bills of Material (Maintenance BOMs) define critical spares; PM plans and PdM alerts can generate planned orders for spare parts through standard MRP logic, ensuring parts are on-hand before the maintenance window
- **Work Order Priority Conflicts** — When a PdM alert fires for a high-criticality asset mid-production-run, the system must reconcile maintenance urgency against in-progress production orders, often via a priority/exception message to the planner
- **Downtime Coding** — Corrective maintenance events are coded by failure reason, feeding back into FMEA reviews and influencing whether an asset should be moved from run-to-failure to a scheduled strategy

### Example: PM-Triggered Spare Parts Replenishment

A stamping press has a PM plan requiring die replacement every 50,000 cycles. As cycle count approaches the threshold:

1. Maintenance plan scheduling run generates a maintenance order 2 weeks before due
2. Maintenance BOM lists the replacement die as a required component
3. MRP run detects the maintenance order's dependent demand and checks on-hand inventory
4. If insufficient stock, MRP creates a planned purchase requisition with lead time backward-scheduled from the maintenance order date
5. Purchasing converts to a PO; receipt updates inventory; maintenance order is released once parts and labor are confirmed available

### Key Points

- Strategy selection should follow criticality analysis (often via FMEA or RCM — Reliability Centered Maintenance), not blanket policy
- Over-application of PM ("time-based replacement of parts that haven't worn out") wastes material and labor — a known driver of interest in shifting toward PdM
- PdM ROI depends heavily on sensor deployment cost versus the cost of unplanned downtime for that specific asset; not all equipment justifies PdM investment
- Hybrid strategies are common in practice: critical assets on PdM, moderate-criticality assets on PM, low-cost/low-impact assets on CM

[Inference] Adoption rates and specific ROI figures for PdM vary significantly by industry and are not included here as fixed benchmarks, since they depend on asset base, sensor cost trends, and labor rates specific to each deployment.

### Related Topics

- Reliability Centered Maintenance (RCM) Methodology
- Maintenance Bill of Materials (BOM) Structuring
- IoT Sensor Integration and Historian Platforms
- Capacity Requirements Planning (CRP) Interaction with Maintenance Windows
- Spare Parts Inventory Optimization
- Asset Criticality Ranking and FMEA
## Spare Parts and MRO Inventory Planning

### Overview

Spare Parts and MRO (Maintenance, Repair, and Operations) Inventory Planning addresses a fundamentally different demand pattern than production materials: intermittent, often unpredictable demand driven by equipment failure and wear, where the cost of a stockout (unplanned downtime) can vastly exceed typical holding costs. This makes standard MRP demand-forecasting logic insufficient on its own, requiring criticality-based and reliability-informed inventory policies layered on top of conventional planning methods.

### Core Concepts

**MRO Inventory**

Materials consumed to maintain, repair, or operate production assets rather than to become part of a sold product — spare parts, lubricants, consumables, tools, and maintenance supplies.

**Intermittent (Lumpy) Demand**

A demand pattern characterized by many periods of zero demand interspersed with occasional non-zero demand of variable magnitude — typical of spare parts and poorly suited to standard moving-average or exponential smoothing forecast methods.

**Criticality Classification**

Ranking spare parts by the operational/financial impact of a stockout (not solely by usage volume), typically combining failure probability and consequence severity — often derived from FMEA output.

**Insurance Spares (Strategic Spares)**

Low-usage, high-criticality, often high-cost or long-lead-time parts held in inventory specifically to mitigate catastrophic downtime risk, even though standard EOQ/reorder-point logic would not justify holding them.

**Interchangeability/Commonality**

Identifying parts usable across multiple equipment types, reducing total inventory investment through consolidated stocking.

### Why Standard MRP Logic Falls Short for MRO

Conventional MRP relies on relatively stable, forecastable demand (production BOM explosion) or continuous reorder-point logic assuming roughly normally distributed demand. Spare parts demand violates both assumptions:

| Characteristic | Production Materials | Spare Parts/MRO |
| --- | --- | --- |
| Demand Driver | Sales forecast / production schedule | Equipment failure / wear (stochastic) |
| Demand Pattern | Generally continuous | Intermittent, lumpy, often zero for long periods |
| Forecast Method Fit | Moving average, exponential smoothing | Croston's method, bootstrapping, criticality-based min/max |
| Stockout Consequence | Delayed shipment | Potentially full production line downtime |
| Obsolescence Risk | Moderate (product lifecycle driven) | High (equipment retirement driven), yet some parts must be kept indefinitely |

### Classification Framework

```mermaid
flowchart TD
    A[Spare Part] --> B{Criticality Assessment}
    B -->|High Impact, High Failure Risk| C[Class A: Insurance/Strategic Spare]
    B -->|Moderate Impact| D[Class B: Managed Reorder Point]
    B -->|Low Impact, Low Cost| E[Class C: Min/Max or Vendor-Managed]
    C --> F[Held Regardless of Standard EOQ Economics]
    D --> G[Reorder Point = Lead Time Demand + Safety Stock]
    E --> H[Simple Two-Bin or Consignment Stock]
    F --> I[Periodic Criticality Review]
    G --> I
    H --> I
```

### Inventory Policy Methods

**Reorder Point (ROP) for Moderate-Criticality Spares**

$$ROP = (d_{avg} \times LT) + SS$$

Where $d_{avg}$ is average demand rate, $LT$ is lead time, and $SS$ is safety stock — but for intermittent demand, $d_{avg}$ must be derived using methods suited to lumpy data (e.g., Croston's method) rather than a simple arithmetic mean, which understates variability.

**Criticality-Weighted Safety Stock**

Rather than a uniform service-level target, safety stock targets are differentiated by criticality class — Class A parts may target near-100% availability regardless of carrying cost, while Class C parts target standard service-level/cost tradeoffs.

**Min/Max (Two-Bin) for Low-Value Consumables**

Simple reorder-when-empty logic for high-volume, low-cost consumables (fasteners, lubricants, filters) where planning overhead should be minimized.

**Vendor-Managed Inventory (VMI) / Consignment**

For low-criticality, standardized parts, the supplier owns and replenishes on-site stock, shifting carrying cost and stockout risk to the vendor relationship.

### Integration with Maintenance Planning (PM/PdM)

- **Maintenance BOM-Driven Dependent Demand** — Scheduled PM work orders generate known future demand for specific spares through standard MRP dependent-demand explosion, allowing pre-positioning of parts ahead of the maintenance window
- **PdM Alert Lead Time** — Predictive maintenance alerts provide an early-warning window (remaining useful life estimate) that can trigger expedited procurement before a reactive emergency order becomes necessary
- **Kitting for Planned Work** — Parts for scheduled maintenance are reserved and physically kitted ahead of the work order execution date, reducing wrench-time loss

### Example: Differentiated Policy by Criticality

A facility maintains three spare parts for different equipment:

| Part | Annual Usage | Unit Cost | Lead Time | Criticality | Policy |
| --- | --- | --- | --- | --- | --- |
| Drive motor (single press, no redundancy) | 0.3/year | $18,000 | 16 weeks | Class A | Hold 1 unit permanently (insurance spare); standard ROI math would never justify this stock level |
| Conveyor bearing | 6/year | $85 | 2 weeks | Class B | ROP with safety stock at elevated service level (e.g., 98%) |
| Standard fasteners | 2,000/year | $0.10 | 1 week | Class C | Two-bin, vendor-managed replenishment |

The drive motor illustrates why criticality-based policy overrides standard EOQ: at 0.3 units/year demand, conventional forecasting would suggest carrying no stock, but the 16-week lead time against a single point of failure makes the holding cost negligible relative to potential downtime cost.

### Key Points

- Criticality-based classification (not ABC volume/value analysis alone) is the foundational principle distinguishing MRO inventory planning from standard materials planning
- Intermittent demand forecasting methods (Croston's method and its variants) are more appropriate than standard smoothing techniques for spare parts with sporadic demand history
- Interchangeability analysis across equipment can meaningfully reduce total spare parts inventory investment without increasing risk
- Obsolescence management is bidirectional: parts must be purged when equipment is retired, but critical spares for aging/legacy equipment sometimes must be retained despite appearing "dead" by standard inventory turnover metrics
- Standard EOQ/service-level economics should be treated as a starting point for Class B/C parts only; Class A insurance spares are a risk-management decision, not a pure inventory-optimization one

[Inference] Specific service-level targets, criticality scoring scales, and forecasting model selection vary by organization and industry; the frameworks described represent common practice patterns rather than a single universal standard.

### Related Topics

- Reliability Centered Maintenance (RCM) and Criticality Analysis (FMEA)
- Intermittent Demand Forecasting (Croston's Method)
- Maintenance Bill of Materials (BOM) Structuring
- Vendor-Managed Inventory and Consignment Stock Models
- Safety Stock Optimization Methods
- Obsolescence and Inventory Rationalization
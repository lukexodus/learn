## Net Flow Equation and Order Generation

### Overview

The Net Flow Equation is the core execution formula of DDMRP's fourth component, Demand Driven Planning — the daily (or near-daily) comparison mechanism that determines whether a replenishment order should be generated for a buffered item, and if so, at what quantity. Where Buffer Profiles and Levels established the zone thresholds (Top of Red, Top of Yellow, Top of Green) and Dynamic Adjustments established how those thresholds evolve over time, the Net Flow Equation is the operational logic applied against those thresholds on an ongoing basis to actually trigger and size replenishment orders, replacing conventional MRP's time-phased planned-order-release logic at each decoupling point.

### Key Points

- The **Net Flow Position** is calculated as: On-Hand Inventory + On-Order (Open Supply Orders) − Qualified Sales Order Demand — a single, unified position metric compared directly against the buffer's zone thresholds established under Buffer Profiles and Levels.
- Order generation logic: a new replenishment order is recommended whenever Net Flow Position falls to or below the **Top of Yellow** threshold, sized to bring Net Flow Position back up to the **Top of Green** (Order-Up-To) level.
- **Qualified Sales Order Demand** in the Net Flow Equation is not simply all open sales orders — it applies specific qualification rules (notably a "spike" qualification, where unusually large individual orders may be treated differently than routine demand) to prevent single outlier orders from disproportionately distorting the replenishment signal.
- Unlike conventional MRP's discrete, time-phased planned-order-release calculation (tied to specific due dates offset by lead time), the Net Flow Equation is evaluated continuously/frequently against a **position** (a quantity, not a date-specific schedule), generating an order recommendation whenever the position crosses the Yellow threshold — decoupling order generation from the rigid date-driven cadence of conventional MRP netting.
- The Net Flow Equation, applied specifically at the decoupling points selected under Strategic Inventory Positioning and sized per Buffer Profiles and Levels/Dynamic Adjustments, is the mechanism that completes DDMRP's replacement of full-BOM dependent-demand explosion with position-based, buffer-driven replenishment at each strategic point.

### The Net Flow Equation

$$Net\ Flow\ Position = On\text{-}Hand + On\text{-}Order - Qualified\ Sales\ Order\ Demand$$

- **On-Hand**: Physical inventory currently in stock at the decoupling point.
- **On-Order**: Open supply orders already placed (purchase orders, planned/released production orders) but not yet received — representing supply already "in the pipe."
- **Qualified Sales Order Demand**: Open, confirmed customer/downstream demand against this item, subject to qualification rules (see below) that determine which open orders count toward this subtraction.

```mermaid
flowchart TD
    A["On-Hand Inventory (svg_diagram)"] --> SUM["Net Flow Position"]
    B["+ On-Order<br/>(open supply orders)"] --> SUM
    C["− Qualified Sales<br/>Order Demand"] --> SUM
    SUM --> COMPARE{Compare against<br/>zone thresholds}
    COMPARE -->|"NFP ≤ Top of Yellow"| GEN[Generate replenishment<br/>order recommendation]
    COMPARE -->|"NFP > Top of Yellow"| NOGEN[No order<br/>recommended]
```

### Order Generation Logic

**Trigger condition:**

$$\text{If } NFP \leq Top\ of\ Yellow \implies \text{Generate a replenishment order}$$

**Order quantity:**

$$Order\ Quantity = Top\ of\ Green - NFP$$

This sizing brings the Net Flow Position back up to the full Order-Up-To level (Top of Green) every time an order is triggered — rather than ordering a small, frequent, fixed-size quantity, DDMRP's Green Zone-based order quantity naturally scales with how far the position has fallen below the Yellow threshold at the moment of evaluation.

### The Role of Each Zone in Order Generation

Recall the zone structure from Buffer Profiles and Levels:

| Zone | Role in Order Generation |
| --- | --- |
| Green (Top of Green = Order-Up-To level) | The target level every generated order restores Net Flow Position toward |
| Yellow (Top of Yellow = order trigger threshold) | The threshold that, once crossed, triggers order generation |
| Red (Top of Red = safety/high-alert threshold) | Not itself an order-trigger point (an order should already have been triggered by the time NFP reaches Red) but functions as an execution-priority/alert signal — an item whose NFP has penetrated into Red warrants expediting attention, echoing the buffer-penetration monitoring concept from Buffer Management |

An item is typically considered "on order" and progressing normally through Yellow-zone consumption between trigger events; penetration into Red indicates either unusually high consumption, delayed incoming supply, or both — a condition warranting closer monitoring or expediting, conceptually parallel to DBR's red-zone buffer-penetration alerts, though arising from different underlying position mathematics.

### Qualified Sales Order Demand and Spike Qualification

Not every open sales order is treated identically in the Net Flow Equation. DDMRP applies **qualification rules** to open demand, most notably a **spike qualification**: a single order (or the aggregate of orders due on a single day/short window) that significantly exceeds a defined threshold relative to the item's normal daily/period demand may be treated as a "spike" and qualified into the calculation differently than routine demand — commonly, spike-qualified demand is counted within a shorter, more immediate horizon (rather than across the item's full Decoupled Lead Time horizon used for routine qualified demand) since an unusually large single order represents a materially different fulfillment risk than the same aggregate quantity spread across many routine, smaller orders.

$$\text{Spike threshold} = f(\text{Buffer Zone size, typically a percentage of the Red Zone or Top of Yellow})$$

[Inference: specific spike qualification threshold percentages and horizon definitions are implementation-specific parameters, typically configured per buffer profile rather than governed by a single universal formula.]

Order Spike Qualification prevents a single unusually large order from triggering an oversized replenishment recommendation disproportionate to the item's genuine ongoing variability profile — without this qualification, one large one-time order could otherwise distort the Net Flow Position calculation as though it represented a sustained shift in normal demand.

### Comparison: Net Flow Equation vs. Conventional MRP Net Requirements Logic

| Dimension | Conventional MRP Net Requirements | DDMRP Net Flow Equation |
| --- | --- | --- |
| Core formula | $NR_t = GR_t - (OH_{t-1} + SR_t) + SS$ | $NFP = OnHand + OnOrder - QualifiedDemand$ |
| Basis | Time-phased, period-by-period gross requirements derived from BOM explosion of the MPS | Position-based, comparing current On-Hand + On-Order against qualified open demand |
| Demand source | Forecast/MPS-driven gross requirements cascading through every BOM level | Actual qualified sales order demand at the specific decoupling point |
| Trigger mechanism | Planned order release date determined via lead-time offsetting from a specific due date | Order generated whenever Net Flow Position crosses the Yellow Zone threshold |
| Sensitivity to single large orders | Full pass-through into gross requirements at face value | Moderated via spike qualification rules |
| Propagation through BOM | Full explosion to every dependent level below | Applied independently at each decoupling point; segments between decoupling points do not directly propagate variability to each other (per Strategic Inventory Positioning) |

### Worked Example

An item's buffer zones (from the Buffer Profiles and Levels worked example, using Recalc ADU-updated figures from Dynamic Adjustments) are: Top of Red = 312, Top of Yellow = 832, Top of Green = 988.

Current position: On-Hand = 410 units, On-Order = 200 units (one open purchase order in transit), Qualified Sales Order Demand = 150 units (open customer orders due within the Decoupled Lead Time horizon, none individually flagged as a spike).

$$NFP = 410 + 200 - 150 = 460\ units$$

Since $460 \leq 832$ (Top of Yellow), a replenishment order is triggered:

$$Order\ Quantity = 988 - 460 = 528\ units$$

The system recommends releasing a new order for 528 units. Note that Net Flow Position (460) is still above Top of Red (312), so while an order is triggered, the item is not yet in a high-alert/expedite condition — it is progressing through the Yellow Zone as expected. If, before the newly triggered order arrives, an unusually large single customer order for 300 units is received, spike qualification logic would evaluate whether that order's size relative to the buffer's normal demand pattern warrants qualifying it differently (e.g., counting it only within a shorter near-term horizon) rather than allowing it to immediately and fully reduce Net Flow Position as though it were routine demand.

### Integration with MRP/ERP Systems

- **Execution engine distinct from MRP's planned-order logic**: Because the Net Flow Equation is position-based and evaluated frequently (often daily) rather than tied to conventional MRP's periodic, date-driven regeneration cycle, full DDMRP execution typically requires either a dedicated DDMRP planning module/software or a custom overlay on the ERP's standard order/inventory data, rather than relying on the native MRP netting logic alone.
- **On-Order and Qualified Demand data sourcing**: The Net Flow Equation draws directly on live ERP transactional data — open purchase/production orders (On-Order) and open sales orders (Qualified Demand) — requiring real-time or near-real-time data integration rather than the batch-oriented data snapshots conventional MRP regeneration runs typically use.
- **Coexistence with conventional MRP upstream of decoupling points**: As noted under Strategic Inventory Positioning, segments of the BOM upstream of the outermost decoupling point may remain conventionally MRP-planned; the Net Flow Equation applies specifically at and downstream of the decoupling points, meaning a single ERP environment often runs both conventional MRP logic and Net Flow-based DDMRP execution simultaneously for different items/BOM levels.
- **Priority/execution dashboards**: Many DDMRP-enabled systems present Net Flow Position and zone-penetration status on a color-coded execution dashboard (analogous to DBR's buffer-management dashboards), supporting daily planner review and prioritization of which triggered orders warrant closest attention.

### Common Pitfalls

- Applying the Net Flow Equation without correctly qualifying demand (omitting spike qualification), allowing a single large order to trigger an artificially oversized replenishment recommendation.
- Using stale or batch-delayed On-Order/On-Hand data, undermining the position-based logic's core advantage of reflecting current, real-time supply/demand status.
- Confusing Net Flow Position's order-trigger role (Top of Yellow) with Red Zone penetration's alert/expedite role — an order should typically already be in motion by the time Red Zone is penetrated; treating Red penetration as the *only* trigger point defeats the buffer's protective purpose.
- Neglecting to define clear, consistent Qualified Sales Order Demand rules (what counts, over what horizon), producing inconsistent Net Flow Position calculations across items or planners.
- Running Net Flow Equation logic without having correctly established Decoupled Lead Time and zone sizing (per Buffer Profiles and Levels) and current Dynamic Adjustments — the equation's output is only as reliable as the underlying zone thresholds it is compared against.

### Related Topics

- Buffer Profiles and Levels (zone-sizing formulas the Net Flow Equation is compared against)
- Dynamic Buffer Adjustments (keeps zone thresholds current for accurate Net Flow evaluation)
- Strategic Inventory Positioning (determines where Net Flow logic is applied)
- Buffer Management (comparison to DBR's zone-based execution priority concept)
- Order Spike Qualification and demand horizon rules
- Visible and Collaborative Execution (DDMRP's fifth component, covering cross-functional buffer-status visibility)
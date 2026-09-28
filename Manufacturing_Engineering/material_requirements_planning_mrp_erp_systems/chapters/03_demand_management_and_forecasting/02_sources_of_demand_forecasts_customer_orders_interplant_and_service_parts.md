## Sources of Demand: Forecasts, Customer Orders, Interplant, and Service Parts


### Definition and Core Concept

Every item planned within an MRP/ERP system experiences independent demand from one or more distinct sources, and correctly identifying, capturing, and consolidating each source is a prerequisite for the demand statement discussed under Role of Demand Management in Planning. This topic examines the four principal independent demand sources in detail — statistical forecasts, firm customer orders, interplant/interwarehouse transfers, and service/spare parts demand — including how each is generated, how each behaves differently in the planning system, and how they must be reconciled against one another to avoid double-counting or gaps in the total demand picture.

All four sources share one defining characteristic: they represent **independent demand** — demand originating from outside the firm's own BOM structure — as distinguished from dependent demand, which is mathematically derived via MRP explosion and must never be separately forecast or entered as an additional demand source (see Role of Demand Management in Planning for the independent/dependent distinction).

```mermaid
flowchart TD
    A[Statistical Forecast] --> E[Consolidated Total Demand]
    B[Firm Customer Orders] --> E
    C[Interplant/Interwarehouse Transfer Orders] --> E
    D[Service Parts Demand] --> E
    E --> F[Master Production Schedule]
```

### Source 1: Statistical Forecasts

**Nature**: A projection of expected future demand generated from historical demand data using quantitative forecasting techniques (moving average, exponential smoothing, seasonal decomposition, regression/causal models — covered in depth as their own topic elsewhere in this chapter). Forecasts represent *uncommitted, speculative* demand — no actual customer has yet placed an order for this quantity.

**Behavior in the planning system**: Forecasts populate future time buckets ahead of the point where actual orders are expected to materialize. As actual orders arrive, they **consume** the forecast (reducing the remaining forecast quantity for that period) rather than adding to it, preventing double-counting of the same underlying demand:

$$\text{Remaining Forecast}_t = \max\left(0, \; \text{Original Forecast}_t - \text{Actual Orders Received for Period } t\right)$$

**Time fence interaction**: As introduced under Make to Stock, forecast is typically suppressed entirely inside the **Demand Time Fence (DTF)** — within this near-term window, only actual orders are considered valid demand, since there is insufficient time remaining to react to forecast error by that point. Beyond the **Planning Time Fence (PTF)**, forecast is fully authoritative. Between the two fences, forecast consumption logic (as above) governs the transition.

**Typical use**: Dominant demand source for MTS items (see Make to Stock); a secondary/supporting source even in MTO/ETO environments for planning long-lead-time raw materials ahead of firm orders.

### Source 2: Firm Customer Orders

**Nature**: Actual, confirmed sales orders placed by real, identified customers, specifying exact quantity, requested delivery date, and (where applicable) configuration. Unlike forecast, firm orders represent **committed** demand — the customer has made a purchasing commitment, and the firm has (or should have) confirmed the order is plannable.

**Behavior in the planning system**: Firm orders are always fully authoritative demand regardless of time fence position — they do not need to be "activated" by crossing a fence the way forecast does, because they already represent real, known requirements. Their primary planning interaction is the forecast consumption relationship described above: a firm order for a given item and period reduces the remaining forecast for that same item/period, since the order and the (now partially realized) forecast represent overlapping demand for the same underlying market need.

**Segregation considerations**: In MTO, CTO, and ETO environments (see the corresponding topics), firm customer orders frequently drive **sales-order-specific (segregated) stock and WIP**, meaning the specific inventory or production order tied to that order is not available to satisfy any other demand — a materially different inventory behavior than forecast-driven, generally-available stock in MTS environments.

**Order promising interaction**: Firm orders are the trigger for Available-to-Promise (ATP) or Capable-to-Promise (CTP) evaluation (covered under the CODP-related topics), since the customer expects a delivery date commitment at the moment the order is placed — a requirement that forecast, interplant, and service parts demand sources generally do not carry in the same immediate, customer-facing way.

### Source 3: Interplant/Interwarehouse Transfer Demand

**Nature**: Demand generated internally by the firm's own distribution or manufacturing network — one plant, warehouse, or distribution center requesting replenishment stock from another internal source, rather than from an external customer. This includes:

- **Interplant transfers**: one manufacturing facility supplying semi-finished or finished components to another facility for further processing or final assembly.
- **Interwarehouse/distribution center transfers**: a regional or central warehouse replenishing a downstream distribution center or retail location's stock.

**Behavior in the planning system**: From the perspective of the *supplying* plant/warehouse's MRP, an interplant/interwarehouse transfer requisition behaves essentially like an independent demand source — it is a real requirement that must be netted against available supply, exactly as a customer order or forecast would be, even though the ultimate origin of the demand (an external customer at the far end of the distribution network) is one step removed.

**Distribution Requirements Planning (DRP) linkage**: Interplant/interwarehouse demand is frequently generated by a **Distribution Requirements Planning (DRP)** process running at the downstream location, which itself forecasts or captures demand at that location and translates it into replenishment requirements on the upstream supplying location — effectively cascading the demand consolidation problem across multiple echelons of a distribution network.

$$\text{Transfer Requisition Quantity} = \text{Downstream Location Net Requirement} = \text{Downstream Forecast/Orders} - \text{Downstream On-Hand} - \text{Downstream Scheduled Receipts}$$

**Why this must be tracked as a distinct source rather than folded into local forecast**: If a supplying plant simply forecasts its own aggregate shipment volume without explicitly tracking which portion is destined for each specific internal transfer request, it loses visibility into the true composition of demand and cannot correctly prioritize between internal network replenishment and direct external customer orders during a shortage — a materially different planning problem than simply forecasting total volume.

### Source 4: Service Parts (Spare Parts / Aftermarket) Demand

**Nature**: Demand for individual components or subassemblies sold directly to customers for repair, maintenance, or replacement purposes — distinct from the same component's *dependent* demand as it exists within the BOM of a currently-manufactured finished product. A component can simultaneously have:

- **Dependent demand**: as a component consumed in manufacturing a current-production finished item (correctly derived via MRP explosion, never separately forecast).
- **Independent demand**: as a service/spare part ordered directly by a customer or service technician to repair an already-sold unit in the field.

**Why service parts demand requires separate, explicit forecasting**: Unlike the dependent-demand portion (which MRP calculates automatically from the parent item's build schedule), service parts demand has no parent item driving it in the current period — it depends on the **installed base** of previously sold units still in service, their failure/wear-out rates, and maintenance schedules, none of which is visible to standard BOM-explosion logic. Service parts demand must therefore be independently forecast using techniques suited to this demand pattern, frequently:

- **Installed base modeling**: forecasting based on the number of units in the field and an estimated failure or replacement rate per unit per period, rather than purely historical parts-order history.

$$\text{Service Parts Forecast}_t = \text{Installed Base}_t \times \text{Failure/Replacement Rate}$$

- **Intermittent/lumpy demand forecasting methods**: service parts demand is frequently characterized by many periods of zero demand interspersed with occasional orders (especially for low-failure-rate, expensive components), a demand pattern poorly suited to standard moving-average or exponential smoothing techniques and often requiring specialized methods (e.g., Croston's method) — **[Inference]** the specific applicability and superiority of intermittent-demand methods over standard smoothing techniques is well-established in the forecasting literature generally, though the degree of benefit is dependent on the actual demand pattern of the specific part in question and is typically evaluated empirically rather than assumed universally.

**Long-tail lifecycle consideration**: Service parts demand for a given component frequently persists for years *after* the parent finished product has been discontinued and its dependent demand has therefore dropped to zero — meaning service parts demand planning must continue for components long after the "main" production-driven demand for that same component has ended, requiring the demand management function to explicitly track and maintain forecasts for these components independently of current production schedules.

### Reconciling All Four Sources: The Consolidated Demand Statement

The core planning discipline this topic supports is ensuring these four sources are consolidated correctly — neither double-counted nor omitted — into the single total demand figure MRP/MPS requires:

$$\text{Total Independent Demand}_{i,t} = \underbrace{\text{Remaining Forecast}_{i,t}}_{\text{after consumption by orders}} + \text{Firm Customer Orders}_{i,t} + \text{Interplant/Warehouse Transfer Requisitions}_{i,t} + \text{Service Parts Demand}_{i,t}$$

The critical discipline embedded in this equation is the **forecast consumption term** — without correctly subtracting firm orders already received from the original statistical forecast before adding those same firm orders back in as their own explicit term, the same underlying market demand would be counted twice (once as unconsumed forecast, once as the actual order), leading to systematic over-planning.

### Source Prioritization During Constrained Supply

When total demand from all four sources exceeds available supply/capacity, demand management (in coordination with S&OP and sales/operations leadership) must establish and apply an explicit **allocation priority** across sources, since not all sources are typically treated equally:

| Typical Priority (illustrative, varies by firm policy) | Rationale |
| --- | --- |
| 1. Firm customer orders (especially already-promised delivery dates) | Broken customer commitments carry direct, immediate reputational and contractual cost |
| 2. Service parts demand (especially safety-critical or contractually obligated support) | Failure to supply can trigger contractual penalties (SLAs) or safety issues for equipment already in the field |
| 3. Interplant/interwarehouse transfers | Internal network needs; some flexibility often exists to delay or re-route |
| 4. Remaining unconsumed forecast | Least firm demand signal; most appropriate to defer or reduce first during a genuine shortage |

**[Inference]** This ordering is illustrative of common practice logic rather than a universal rule — actual allocation priority is a policy decision specific to each firm's customer contracts, service level agreements, and strategic account priorities, and can reasonably differ from the ordering shown (e.g., a firm with take-or-pay interplant supply agreements might prioritize transfers above certain customer order categories).

### ERP/MRP System Implications

- **Multiple demand element types**: The system must support distinct demand element/order types (forecast, sales order, stock transfer requisition, service/spare part order) that are visibly distinguishable in planning tables and MRP netting logic, rather than collapsing all sources into a single undifferentiated demand line.
- **Consumption logic configuration**: The forecast-consumption relationship (firm orders reducing remaining forecast) must be explicitly configured, including consumption direction (backward/forward consumption periods) governing how far into adjacent time buckets an order can consume forecast.
- **DRP integration for interplant/interwarehouse demand**: Requires either a dedicated DRP module or equivalent multi-echelon inventory planning logic to correctly cascade downstream location demand into upstream transfer requisitions.
- **Installed base tracking for service parts**: Requires either integration with a service/warranty management system (tracking units sold and still in service) or a separate service parts forecasting module capable of installed-base-based and intermittent-demand forecasting methods distinct from standard finished-goods forecasting.

### Worked Example: Four-Source Consolidation

A pump component has the following demand inputs for the coming month:

- Statistical forecast: 800 units (of which 300 units have already been consumed by firm orders received to date)
- Firm customer orders received: 300 units (already counted in the consumption above)
- Interplant transfer requisition from a sister facility: 150 units
- Service parts orders (independent of current production, from the installed base): 90 units

$$\text{Remaining Forecast} = \max(0, 800 - 300) = 500 \text{ units}$$



$$\text{Total Independent Demand} = 500 \text{ (remaining forecast)} + 300 \text{ (firm orders)} + 150 \text{ (interplant)} + 90 \text{ (service parts)} = 1{,}040 \text{ units}$$

This 1,040-unit total — not the original 800-unit forecast, and not merely the 300 firm orders — is the figure that should drive the Master Production Schedule for this item, illustrating why treating any single source in isolation (most commonly, treating forecast alone as "the demand") systematically understates true total demand whenever interplant and service parts sources are material contributors.

### Common Pitfalls

- Treating the statistical forecast as the complete demand picture and neglecting interplant/interwarehouse and service parts contributions, leading to chronic underplanning for items with material internal-transfer or aftermarket volume.
- Failing to apply forecast consumption logic correctly, double-counting demand that appears both as unconsumed forecast and as the firm order that actually represents the same underlying requirement.
- Forecasting service parts demand using the same statistical methods and history as production-driven (dependent) demand for the same component, ignoring the fundamentally different, installed-base-driven, often-intermittent nature of service parts demand.
- Neglecting to maintain service parts forecasts after a parent product's discontinuation, causing supply gaps for components still needed to support units in the field.
- Applying no explicit source-prioritization policy during a genuine shortage, leaving allocation decisions to ad hoc, inconsistent judgment calls under pressure.

**Next Steps**

- Forecasting Techniques (Moving Average, Exponential Smoothing, Seasonal, Intermittent Demand/Croston's Method)
- Role of Demand Management in Planning
- Distribution Requirements Planning (DRP)
- Independent vs. Dependent Demand and MRP Explosion
- Time Fences and Forecast Consumption Logic
- Service Parts Planning and Installed Base Modeling
- Available-to-Promise (ATP) and Order Promising
- Allocation and Rationing Policy During Supply Shortages
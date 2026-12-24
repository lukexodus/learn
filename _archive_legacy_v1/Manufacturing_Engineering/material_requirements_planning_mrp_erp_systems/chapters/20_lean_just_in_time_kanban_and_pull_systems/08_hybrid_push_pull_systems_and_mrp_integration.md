## Hybrid Push-Pull Systems and MRP Integration

### Overview

A hybrid push-pull system combines the forward-scheduling, forecast-driven logic of MRP (a push mechanism) with the consumption-driven replenishment logic of Kanban/JIT (a pull mechanism) within a single production and materials environment. The objective is to apply push logic where demand is stable, lead times are long, or coordination across many components is required, while applying pull logic where demand is variable at the local level but aggregate consumption is steady enough to support fixed-quantity replenishment.

The most common implementation pattern is the **decoupling point** (also called the **push-pull boundary** or **Order Penetration Point, OPP**): the point in the value stream upstream of which production is driven by forecast/MRP (push) and downstream of which production is driven by actual customer or downstream-process consumption (pull).

### Key Points

- **Push segment**: Governed by MRP planning logic — Master Production Schedule (MPS) explosion via Bill of Materials (BOM), time-phased requirements, planned order releases based on forecast and safety stock.
- **Pull segment**: Governed by Kanban signals — cards, bins, or electronic signals that trigger replenishment only when actual consumption occurs.
- **Decoupling point placement** determines the system's characteristics:
  - Far upstream (raw material) → mostly pull, low WIP, high responsiveness, works when component variety is low.
  - Far downstream (finished goods) → mostly push, higher WIP/finished goods inventory, works when demand is very stable or product variety is high (mass customization delayed to the last stage).
- **Strategic (safety) stock buffer**: Often placed at the decoupling point to absorb demand variability without exposing the push segment to noise.
- **CONWIP (Constant Work-In-Process)** is a related hybrid mechanism: a single card/authorization loop governs total WIP across a segment of the line, blending push (initial release) with pull (WIP cap enforcement).

### Why Pure Systems Break Down

**Pure Push (MRP-only) limitations:**

- Forecast error propagates and amplifies upstream — the bullwhip effect.
- MRP nervousness: small forecast/order changes trigger large schedule reissues (frequent re-explosion of BOM).
- Long planning cycles (daily/weekly batch runs) lag behind real shop-floor conditions.
- Tends to build inventory buffers to cover uncertainty, increasing carrying cost.

**Pure Pull (Kanban-only) limitations:**

- Assumes relatively stable, repetitive demand and short, reliable lead times.
- Struggles with highly variable product mix, engineered-to-order items, or long-lead-time purchased components (e.g., castings, semiconductors with multi-week/month lead times).
- Does not natively handle multi-level BOM explosion, capacity planning, or long-horizon supplier commitments.
- Card/bin count sizing becomes unstable under highly seasonal or trending demand without frequent recalculation.

A hybrid approach captures MRP's strength in **planning and coordination across a complex BOM with long lead times** and Kanban's strength in **execution-level control and inventory discipline** for high-volume, repetitive segments.

### Common Hybrid Architectures

**1. MRP for Planning, Kanban for Execution ("Plan-Execute Split")**

MRP runs at the planning level to determine aggregate requirements, generate long-term supplier schedules, and size Kanban parameters (number of cards, bin quantities). Actual shop-floor replenishment execution is done via Kanban, bypassing MRP's individual work-order dispatching.

- MRP output used for: rough-cut capacity planning, supplier blanket orders/schedules, safety stock targets, kanban loop sizing.
- Kanban used for: daily/hourly replenishment triggers, WIP control, visual management.

$$N = \frac{D \times (L + S)}{C} \times (1 + \alpha)$$

Where $N$ = number of kanban cards, $D$ = average demand rate per period, $L$ = replenishment lead time, $S$ = safety time, $C$ = container quantity, and $\alpha$ = safety factor.

**2. Decoupling Point (Push-Pull Boundary) Architecture**

```mermaid
flowchart LR
    subgraph PUSH["Push Segment (MRP-driven)"]
        RM[Raw Materials] --> SUP[Supplier Scheduling]
        SUP --> FAB[Fabrication]
        FAB --> SUBASM[Subassembly]
    end
    SUBASM --> DP((Decoupling Point<br/>Strategic Buffer))
    subgraph PULL["Pull Segment (Kanban-driven)"]
        DP --> FINAL[Final Assembly]
        FINAL --> PACK[Packaging]
        PACK --> SHIP[Shipping]
    end
    CUST[Customer Demand] -.pull signal.-> FINAL
    CUST -.pull signal.-> DP
```

Materials upstream of the decoupling point are planned via MRP (time-phased, forecast-driven) because component variety, lead time, or supplier constraints make pull impractical. Materials at and downstream of the decoupling point are pulled by kanban signals tied to actual consumption, since final configurations are numerous but built from a limited set of common subassemblies.

**3. Kanban-Sized, MRP-Triggered Reorder ("Rate-Based MRP with Pull Execution")**

MRP calculates a rate-based schedule (e.g., a leveled daily build rate, or *heijunka*), which is then converted into a fixed sequence of kanban pulls. MRP is re-run periodically (weekly/monthly) to recalculate the rate and adjust card counts, but between MRP runs, execution is 100% pull.

**4. Supplier Kanban with MRP-Generated Schedules**

MRP generates long-horizon forecasts sent to suppliers as blanket purchase orders or scheduling agreements (satisfying supplier lead-time and capacity planning needs), while actual releases against that blanket order are triggered by kanban signals (e.g., electronic kanban / e-kanban integrated with the ERP procurement module).

### ERP/MRP System Integration Patterns

Modern ERP systems (SAP, Oracle, Infor, Microsoft Dynamics) support hybrid push-pull natively through the following mechanisms:

| Mechanism | Function | Push/Pull Role |
| --- | --- | --- |
| MRP Type / Procurement Type flags | Item master field designating an item as MRP-planned, Kanban-controlled, or reorder-point controlled | Determines segment per part number |
| Kanban board / control cycle (e.g., SAP PP-KAB) | Defines container quantity, number of kanbans, replenishment strategy (in-house production, external procurement, stock transfer) | Executes pull loop |
| Planning strategy group | Controls whether demand is forecast-driven, make-to-order, or configure-to-order at the item level | Sets decoupling point per BOM level |
| Backflushing | Automatically consumes component inventory upon completion of parent operation without individual transaction postings | Reduces transactional overhead in pull segments |
| Rate-based / repetitive manufacturing module | Period-based production quantities rather than discrete work orders | Bridges MRP output to leveled pull execution |
| Electronic Kanban (e-Kanban) | Digital signal (barcode scan, RFID, IoT sensor) replacing physical card, integrated directly into ERP inventory/procurement transactions | Real-time pull trigger visible to MRP |

**Item Master Configuration Example (conceptual, ERP-agnostic):**



```
Material: SUBASSY-4471
  MRP Type: ND (No MRP - Kanban Controlled)
  Procurement Type: E (In-house production)
  Kanban Control Cycle: KC-4471-01
    Container Qty: 25
    Number of Containers: 6
    Replenishment Strategy: In-house production order on empty-bin signal
    Supplying Plant/Work Center: WC-SUBASM-02

Material: CASTING-1029 (upstream, long lead time)
  MRP Type: PD (MRP-Planned)
  Procurement Type: F (External procurement)
  Planned Delivery Time: 45 days
  Lot Sizing Procedure: EX (Lot-for-lot) or Periodic
  Safety Stock: 120 units
```

Note the split: the long-lead-time casting remains MRP-planned (push) because lead time and supplier scheduling require forward visibility, while the downstream subassembly built from it is kanban-controlled (pull) because it is consumed at a steady, predictable local rate.

### Worked Example

A furniture manufacturer produces 40 chair models from 6 common leg/frame subassemblies and ~35 distinct fabric/finish options.

- **Frame fabrication** (steel tube welding, long-lead purchased steel, batch furnace treatment): MRP-planned. Long supplier lead times (6–8 weeks for tube stock) and batch-efficient furnace scheduling favor push logic with forecast-driven purchasing.
- **Frame subassembly-to-final-assembly**: Kanban-controlled. Only 6 frame variants exist, consumption is steady, and a two-bin kanban system (bin size = 1 day of average demand) keeps WIP low between fabrication and final assembly.
- **Final assembly (fabric/finish application)**: Make-to-order/pull, triggered directly by customer order (configure-to-order strategy in ERP), since 35+ finish combinations make forecasting impractical.

MRP runs weekly to: (1) recalculate steel tube net requirements from the rolling forecast, (2) verify kanban card counts still match current average frame consumption (using the $N$ formula above), and (3) flag any planned order for frame subassembly that would exceed kanban buffer capacity, signaling a need for temporary card increase (e.g., seasonal peak).

### Sizing and Control Considerations

- **Kanban loop re-sizing cadence**: Card/bin counts calculated from MRP-forecasted average demand must be revisited periodically (e.g., monthly, or triggered by a demand change threshold, such as >15% shift in rolling average) — otherwise the pull loop drifts out of sync with true demand and either starves or over-buffers.
- **Buffer stock at the decoupling point** should be sized using safety stock formulas that account for demand variability and combined upstream (push) lead time:

$$SS = z \times \sigma_D \times \sqrt{L}$$

Where $z$ is the service-level factor, $\sigma_D$ is demand standard deviation, and $L$ is the upstream replenishment lead time feeding the decoupling point.

- **MRP nervousness mitigation**: Because kanban-controlled items are excluded from MRP's discrete order generation, the overall system has fewer components subject to schedule "nervousness" (frequent replan-driven order changes), improving planning stability for the push segment.
- **Capacity check overlap**: Even in hybrid systems, MRP-driven Rough-Cut Capacity Planning (RCCP) should still validate that aggregate kanban-loop throughput is achievable against finite work-center capacity; kanban alone does not perform capacity leveling.

### Common Pitfalls

- Placing the decoupling point too far downstream when component variety is actually high upstream, leading to kanban card proliferation and loss of the "simple visual signal" benefit.
- Failing to periodically resynchronize kanban parameters with MRP forecasts, causing chronic stockouts or excess bin inventory as true demand drifts.
- Applying kanban to items with erratic, non-repetitive demand (best served by pure MRP with dynamic lot sizing) — pull mechanisms assume relatively stable consumption rates.
- Treating the hybrid split as permanent rather than a periodically reviewed strategic decision as product mix, supplier lead times, or demand volatility change.

### Related Topics

- Order Penetration Point (OPP) and postponement strategy
- CONWIP systems and generalized kanban
- Heijunka (production leveling) and its role in enabling pull
- Safety stock and safety lead time calculation in MRP
- Two-bin vs. card-based kanban system design
- Electronic Kanban (e-Kanban) and IoT-based replenishment signaling
- Rough-Cut Capacity Planning (RCCP) in hybrid environments
- Bullwhip effect and demand amplification across supply chain tiers
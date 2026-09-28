## Period Order Quantity

### Definition and Purpose

Period Order Quantity (POQ), also called the Periodic Order Quantity or Time-Phased EOQ, is a lot-sizing technique used in Material Requirements Planning (MRP) that converts the classical Economic Order Quantity (EOQ) into a fixed *time interval* rather than a fixed *order quantity*. Instead of ordering the same fixed amount every time (as EOQ does), POQ orders a variable quantity — sized to cover the actual net requirements accumulated over a fixed number of periods.

POQ was developed specifically to address EOQ's poor fit with the lumpy, discrete demand patterns characteristic of MRP-driven dependent demand, while retaining the cost-minimization logic underlying the EOQ derivation.

### Core Logic

The central idea: rather than asking "how much should I order each time?" (the EOQ question), POQ asks "how often should I order?" and then lets the order quantity vary to match whatever the actual net requirements are within that time window.

**Step 1 — Calculate the Economic Order Interval (EOI):**

$$EOI = \dfrac{EOQ}{\bar{d}}$$

Where:

- $EOQ$ = the classical Economic Order Quantity, $\sqrt{\dfrac{2DS}{H}}$
- $\bar{d}$ = average demand per period (e.g., average weekly usage)

The result, $EOI$, is expressed in number of periods (weeks, days) and is typically rounded to the nearest whole number of periods.

**Step 2 — Apply the interval to actual net requirements:**

Each time an order is triggered, the planned order quantity is set equal to the **sum of net requirements** over the next $EOI$ periods — not a fixed EOQ amount. This means the order quantity varies from cycle to cycle, adapting to whatever demand actually appears in the covered window, while the *timing* of orders remains fixed at the calculated interval.

### Worked Example

**Example**

Assume the same base data used for an EOQ calculation:

- Annual demand $D = 12{,}000$ units
- Ordering cost $S = \$50$ per order
- Holding cost $H = \$2$ per unit per year
- Planning periods = weekly (52 weeks/year)

**Step 1: Calculate EOQ**

$$EOQ = \sqrt{\dfrac{2 \times 12{,}000 \times 50}{2}} = \sqrt{600{,}000} \approx 775 \text{ units}$$

**Step 2: Calculate average weekly demand**

$$\bar{d} = \dfrac{12{,}000}{52} \approx 231 \text{ units/week}$$

**Step 3: Calculate EOI**

$$EOI = \dfrac{775}{231} \approx 3.35 \text{ weeks} \rightarrow \text{rounded to } 3 \text{ weeks}$$

So the system will place an order every 3 weeks, but the order quantity will equal whatever the actual net requirements are for that 3-week window.

**Applying POQ to an MRP Net Requirements Table**

Using the same lumpy requirements pattern from the EOQ example:

| Period | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Net Requirements | 150 | 0 | 200 | 100 | 0 | 300 |

With $EOI = 3$ weeks, orders are triggered at Period 1 and Period 4 (every 3 periods):

- **Order 1 (covers Periods 1–3):** $150 + 0 + 200 = 350$ units — planned order release of 350 units in Period 1.
- **Order 2 (covers Periods 4–6):** $100 + 0 + 300 = 400$ units — planned order release of 400 units in Period 4.

Compare this to the fixed-EOQ approach (which ordered a flat 775 units regardless of period content): POQ produces order quantities that track actual demand far more closely, substantially reducing average inventory carried across periods with low or zero requirements.

### POQ vs. EOQ — Comparative Behavior

| Aspect | EOQ | POQ |
| --- | --- | --- |
| What is fixed | Order quantity | Order interval (time) |
| What varies | Order timing (triggered when stock depletes) | Order quantity (matches actual net requirements) |
| Fit for lumpy demand | Poor — orders fixed amount regardless of actual need | Good — order sizes adapt to real requirement pattern |
| Excess inventory risk | Higher, especially in low-demand periods | Lower — no over-ordering beyond the covered window |
| Computational basis | Static formula from average annual data | Same average-based formula, but reapplied dynamically per cycle |
| Typical MRP fit | Independent-demand, stable-consumption items | Dependent-demand items with variable period requirements |

**Key Points**

- POQ retains the same underlying cost-trade-off theory as EOQ (balancing ordering cost against holding cost) but expresses the result as a *cadence* rather than a *batch size*.
- Because order quantity in POQ equals actual accumulated net requirements, POQ produces zero leftover inventory at the end of each covered interval — a marked contrast to EOQ, which frequently carries partial-order remainders into subsequent periods.
- POQ is sometimes described as a heuristic bridge between static lot-sizing (EOQ) and fully dynamic lot-sizing (Wagner-Whitin, Part Period Balancing), since it fixes the interval using a static formula but still allows quantity to respond to actual demand.

### Order-Triggering Logic Flow

```mermaid
flowchart TD
    A[Calculate EOQ from D, S, H] --> B[Calculate Average Period Demand]
    B --> C[Compute EOI = EOQ / Average Period Demand]
    C --> D[Round EOI to Nearest Whole Number of Periods]
    D --> E[Set Fixed Order Interval]
    E --> F{Is Current Period an Order Trigger Period?}
    F -- No --> G[No Order Released]
    F -- Yes --> H[Sum Net Requirements Over Next EOI Periods]
    H --> I[Release Planned Order = Summed Requirements]
    I --> J[Advance to Next Trigger Period]
    J --> F
```

### Advantages and Limitations

**Key Points**

Advantages:

- Directly addresses EOQ's core weakness in MRP: mismatch with lumpy, time-phased demand.
- Reduces average inventory levels and holding cost relative to fixed-quantity EOQ, since order sizes are demand-matched rather than fixed.
- Retains the simplicity of a fixed ordering cadence, which supports supplier scheduling, transportation planning, and production sequencing (predictable order *timing* even though quantity varies).
- Easier for planners and suppliers to coordinate around a known, repeating order rhythm than around the variable-timing trigger points of pure EOQ or Lot-for-Lot.

Limitations:

- Still relies on the same simplifying inputs as EOQ ($D$, $S$, $H$) to derive the interval, so if those estimates are inaccurate, the resulting interval may be suboptimal.
- The interval is fixed for a period of time and does not automatically adjust to sudden demand shifts within the plan; it typically requires periodic recalculation as the parameters used to derive it change [Unverified — recalculation cadence and thresholds are implementation-specific policy choices, not standardized by the technique itself].
- Does not account for supplier minimum order quantities, capacity constraints, or price-break discounts unless additional constraints are layered on top of the base MRP lot-sizing logic.
- Compared to fully dynamic techniques like Wagner-Whitin, POQ is not guaranteed to produce the mathematically optimal (minimum total cost) solution across the entire planning horizon — it is a heuristic improvement over EOQ, not a globally optimal algorithm.

### Practical Implementation Notes

- **ERP Configuration:** POQ is commonly available as a selectable lot-sizing policy at the item-master level in ERP/MRP systems (alongside Lot-for-Lot, Fixed Order Quantity/EOQ, Fixed Period Requirements, etc.), often labeled "Period Order Quantity," "POQ," or "Economic Order Interval."
- **Interval Rounding:** Because $EOI$ is rarely a whole number, systems round to the nearest integer number of periods; rounding direction (up vs. down) can materially affect whether the resulting policy leans toward slightly more or fewer orders than the theoretical optimum.
- **Best-Fit Scenarios:** POQ tends to be favored for components with moderate demand variability — variable enough that fixed-EOQ over-orders, but not so erratic that a fully dynamic algorithm (Wagner-Whitin) is operationally justified given its added computational and planning complexity.
- **Zero-Requirement Trigger Periods:** If the summed net requirement over an interval is zero, no order is released for that cycle even though the trigger period has arrived — the technique orders "on schedule" only when there is something to order.

### Related Topics

- Economic Order Quantity (EOQ) and its derivation
- Wagner-Whitin Algorithm for dynamic optimal lot-sizing
- Part Period Balancing (heuristic dynamic lot-sizing)
- Lot-for-Lot (L4L) lot-sizing technique
- Fixed Period Requirements (FPR) lot-sizing
- Least Unit Cost and Least Total Cost methods
- Safety Stock and Safety Lead Time interactions with lot-sizing policy
- Supplier Minimum Order Quantity (MOQ) constraints in MRP
- Inventory Carrying Cost Analysis
## Lot Sizing Comparison Lab


### Purpose and Scope

This lab exercise runs the identical demand pattern through multiple lot-sizing rules within an MRP netting calculation and compares the resulting planned orders, inventory profiles, and cost outcomes. Where earlier labs focus on getting MRP mechanics working correctly, this exercise isolates a single variable — the lot-sizing rule — to build intuition for how each policy trades off ordering frequency against carried inventory, and how that trade-off manifests differently depending on demand pattern (level, lumpy, or seasonal).

### Prerequisite Concepts (Brief Refresher)

**Lot sizing** is the policy that converts a period's raw Net Requirement (NR) into an actual Planned Order Receipt (POR) quantity. Because NR is the *minimum* quantity needed to avoid a stockout, lot-sizing rules decide whether to order exactly that minimum or round/group it upward according to some cost or operational logic. The four rules covered in this lab were introduced structurally in the spreadsheet MRP model exercise; this lab focuses on their comparative behavior under a shared demand scenario.

### Lab Setup: Shared Demand Scenario

To isolate the lot-sizing variable, all four rules are run against one fixed input:

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gross Requirements | 20 | 0 | 40 | 10 | 0 | 0 | 60 | 15 |

Fixed parameters held constant across all four runs: On-Hand = 10, Safety Stock = 0, Lead Time = 0 (isolates lot-sizing effects from lead-time offset effects), Ordering/Setup Cost $S$ = $50 per order, Holding Cost $H$ = $1 per unit per period.

### Rule 1: Lot-for-Lot (L4L)

**Logic**: `POR = NR` exactly, every period with a non-zero requirement.

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Net Req. | 10 | 0 | 40 | 10 | 0 | 0 | 60 | 15 |
| POR | 10 | 0 | 40 | 10 | 0 | 0 | 60 | 15 |
| End POH | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Result**: 4 orders placed, zero inventory carried at any point. Ordering cost = $4 \times \$50 = \$200$. Holding cost = $0. **Total = $200.**

### Rule 2: Fixed Order Quantity (FOQ)

**Logic**: `POR = CEILING(NR, FixedLotSize)` whenever NR > 0. Using a fixed lot of 50 units:

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Net Req. | 10 | 0 | 40 | 10 | 0 | 0 | 60 | 15 |
| POR | 50 | 0 | 0 | 0 | 0 | 0 | 100 | 0 |
| End POH | 40 | 40 | 0 | 40* | 40 | 40 | 40** | 25 |

*Period 3's requirement of 40 is fully covered by the 40 units carried from Period 1's order; Period 4's requirement of 10 draws the balance to 30, then the next order timing depends on when the next shortfall occurs. **Period 7 requires 100 (rounded from 60) since prior balance was insufficient.

**Result**: 2 orders placed. Ordering cost = $2 \times \$50 = \$100$. Average inventory carried is substantially higher than L4L — holding cost accumulates across the periods where excess stock sits idle (approximate holding cost across the horizon: **~$205**, for an approximate **total of $305**, reflecting the classic FOQ trade-off of fewer orders at the cost of higher carried inventory).

### Rule 3: Period Order Quantity (POQ)

**Logic**: groups net requirements across a fixed number of future periods (here, POQ = 3 periods) into a single order sized to exactly cover that window — combining L4L's "order only what's needed" discipline with FOQ's reduced order frequency.

| Order Placed At Period | Covers Periods | Quantity |
| --- | --- | --- |
| 1 | 1–3 | 50 (10+0+40) |
| 4 | 4–6 | 10 (10+0+0) |
| 7 | 7–8* | 75 (60+15) |

*Depending on horizon boundary handling, Period 7's window may only extend to Period 8 if the horizon ends there.

**Result**: 3 orders placed, quantities matched closely to consumption within each window. Ordering cost = $3 \times \$50 = \$150$. Holding cost is low because each order is sized to its window rather than a flat lot — **approximate total of $165–180**, sitting between L4L and FOQ, which is the expected structural position of POQ.

### Rule 4: Economic Order Quantity (EOQ)

**Logic**: a single static lot size computed once from average demand, then applied as a fixed lot (structurally identical to FOQ in the grid, but the lot size itself is cost-derived rather than arbitrarily chosen).

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Using total demand across the horizon (145 units over 8 periods, annualized or scaled per the model's period convention) as $D$:

$$EOQ = \sqrt{\frac{2 \times 145 \times 50}{1}} \approx 120 \text{ units (illustrative, horizon-scaled)}$$

[Inference] The EOQ formula assumes constant, continuous demand and a steady-state ordering pattern — assumptions that lumpy, discrete-period MRP demand (as in this scenario) violates by construction. Applying a classically-derived EOQ lot size to a lumpy demand profile is a recognized point of theoretical tension in MRP-EOQ integration and typically produces a lot size that either significantly overshoots small periods or requires frequent re-derivation as demand shifts; this is a standard textbook caveat rather than an implementation quirk of any specific system.

**Result**: applying an EOQ-derived fixed lot of roughly 120–150 units produces very few orders (1–2 across the horizon) but very high average inventory, often the highest total cost of the four rules under lumpy demand — illustrating why EOQ is best suited to level, continuous-demand items rather than typical discrete MRP-planned components.

### Comparative Summary

| Rule | Orders Placed | Relative Holding Cost | Best Suited For |
| --- | --- | --- | --- |
| Lot-for-Lot | Highest (4) | Lowest | Expensive, low-volume, or highly variable-demand items |
| Fixed Order Quantity | Low (2) | High | Items with a supplier minimum order quantity or packaging constraint |
| Period Order Quantity | Moderate (3) | Moderate | Items with lumpy but forecastable demand; balances setup and holding cost |
| Economic Order Quantity | Lowest | Highest (under lumpy demand) | Level, continuous-demand items (finished goods with steady sell-through, not typical dependent-demand components) |

### Cost Comparison Chart (Conceptual)

```mermaid
flowchart LR
    subgraph Lot-for-Lot (svg_diagram)
    A1["Ordering: High"] --- A2["Holding: None"]
    end
    subgraph Fixed Order Quantity
    B1["Ordering: Low"] --- B2["Holding: High"]
    end
    subgraph Period Order Quantity
    C1["Ordering: Moderate"] --- C2["Holding: Moderate"]
    end
    subgraph Economic Order Quantity
    D1["Ordering: Lowest"] --- D2["Holding: Highest (lumpy demand)"]
    end
```

### Lab Exercise Instructions

**Key Points**

- **Step 1**: build the shared demand grid in a spreadsheet or ERP sandbox test item, entering identical Gross Requirements across four alternate BOM/lot-sizing configurations (or four copies of the same item under different lot-sizing procedure codes, if the ERP supports item-level lot-sizing procedure assignment).
- **Step 2**: run MRP (or the spreadsheet netting formulas) against each configuration independently, capturing the Planned Order Receipt quantities and timing for each rule.
- **Step 3**: compute total ordering cost (orders × $S$) and total holding cost (sum of period-ending inventory × $H$) for each rule.
- **Step 4**: identify which rule minimizes total cost *for this specific demand pattern*, and explicitly articulate why that answer would change under a smoother, more level demand pattern — this is the core insight the lab is designed to surface: no single lot-sizing rule is universally optimal, and the correct choice is demand-pattern-dependent.
- [Inference] Labs of this type often ask learners to re-run the comparison with a smoother/leveled demand pattern (e.g., a constant Gross Requirement of ~18 units every period) specifically to demonstrate that EOQ's relative cost ranking improves substantially under level demand, reversing its poor showing versus lumpy demand — though the specific secondary scenario used varies by course design.

### Related Topics

**Related Topics**

- Periodic vs. Continuous Review Inventory Policies
- Wagner-Whitin Algorithm: Optimal Dynamic Lot Sizing
- Silver-Meal Heuristic as an Alternative to POQ
- Safety Stock vs. Safety Lead Time Under Lot-Size Variability
- Supplier Minimum Order Quantities and Packaging Constraints in Lot-Size Selection
- Capstone: Selecting Lot-Sizing Rules by Item Segmentation (ABC/XYZ Analysis)
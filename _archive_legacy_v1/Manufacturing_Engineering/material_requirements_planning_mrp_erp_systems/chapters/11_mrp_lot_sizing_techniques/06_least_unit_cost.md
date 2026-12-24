## Least Unit Cost

### Definition and Purpose

Least Unit Cost (LUC) is a dynamic, heuristic lot-sizing technique used in Material Requirements Planning (MRP) that determines order quantities by evaluating, period by period, which cumulative grouping of future net requirements produces the lowest average cost per unit. Unlike static techniques (EOQ, POQ, FPR), which fix either the order quantity or the order interval in advance, LUC recalculates its lot-sizing decision dynamically at each order point by comparing the combined ordering and holding cost per unit across multiple candidate lot sizes, selecting whichever grouping minimizes that per-unit cost.

LUC belongs to the family of "discrete" or "dynamic" lot-sizing heuristics — alongside Least Total Cost (LTC), Part Period Balancing (PPB), and the optimal Wagner-Whitin algorithm — all of which were developed to better handle the lumpy, time-phased demand patterns typical of dependent-demand MRP items, which static techniques like EOQ handle poorly.

### Core Logic

At each period requiring a new order, LUC evaluates a sequence of candidate order quantities, each covering an increasing number of future periods, and selects the one with the lowest unit cost.

**Step 1 — Define the unit cost formula for each candidate grouping:**

$$UC_k = \dfrac{S + H \times \left(\sum_{t=1}^{k} (t-1) \times NR_t\right)}{\sum_{t=1}^{k} NR_t}$$

Where:

- $S$ = fixed ordering/setup cost per order
- $H$ = holding cost per unit per period
- $NR_t$ = net requirement in period $t$
- $k$ = number of periods being grouped into the candidate order (ranging from 1 up to the evaluation horizon)
- $(t-1)$ = number of periods the requirement in period $t$ would be held in inventory if the order is placed to cover period 1 through period $k$ (period 1 requirement is used immediately, so it incurs zero holding periods)

**Step 2 — Evaluate candidates sequentially:**

Starting with $k=1$ (order covers only the next period's requirement), calculate $UC_1$. Then extend to $k=2$ (order covers the next two periods' combined requirement), calculate $UC_2$, and compare it to $UC_1$. Continue extending $k$ as long as the unit cost keeps decreasing.

**Step 3 — Stop at the turning point:**

As soon as extending the grouping causes the unit cost to *increase* rather than decrease (i.e., $UC_k > UC_{k-1}$), the technique stops and selects the *previous* grouping ($k-1$) as the order quantity — this is the local minimum unit cost point.

### Worked Example

**Example**

Assume:

- Ordering cost $S = \$100$ per order
- Holding cost $H = \$1$ per unit per period
- Net requirements over 5 periods:

| Period | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Net Requirements | 50 | 60 | 90 | 30 | 70 |

**Candidate $k=1$ (order covers Period 1 only, quantity = 50):**

No holding cost since nothing is carried forward.

$$UC_1 = \dfrac{100 + 0}{50} = \dfrac{100}{50} = \$2.00/\text{unit}$$

**Candidate $k=2$ (order covers Periods 1–2, quantity = 110):**

Period 2's requirement (60 units) is held for 1 period.

$$UC_2 = \dfrac{100 + 1 \times (0 \times 50 + 1 \times 60)}{50+60} = \dfrac{100 + 60}{110} = \dfrac{160}{110} \approx \$1.45/\text{unit}$$

**Candidate $k=3$ (order covers Periods 1–3, quantity = 200):**

Period 2 held 1 period, Period 3 held 2 periods.

$$UC_3 = \dfrac{100 + 1\times(0\times50 + 1\times60 + 2\times90)}{50+60+90} = \dfrac{100 + 60 + 180}{200} = \dfrac{340}{200} = \$1.70/\text{unit}$$

**Comparison:** $UC_3 (\$1.70) > UC_2 (\$1.45)$ — the unit cost increased, so the technique stops here.

**Decision:** The order quantity is set to the $k=2$ grouping: **110 units**, released in Period 1, covering Periods 1 and 2. The evaluation process then restarts fresh at Period 3 to determine the next order.

**Continuing to the Next Order (starting fresh at Period 3):**

| Period | 3 | 4 | 5 |
| --- | --- | --- | --- |
| Net Requirements | 90 | 30 | 70 |

**Candidate $k=1$ (covers Period 3 only, quantity = 90):**

$$UC_1 = \dfrac{100 + 0}{90} \approx \$1.11/\text{unit}$$

**Candidate $k=2$ (covers Periods 3–4, quantity = 120):**

$$UC_2 = \dfrac{100 + 1\times(0\times90 + 1\times30)}{90+30} = \dfrac{130}{120} \approx \$1.08/\text{unit}$$

**Candidate $k=3$ (covers Periods 3–5, quantity = 190):**

$$UC_3 = \dfrac{100 + 1\times(0\times90 + 1\times30 + 2\times70)}{90+30+70} = \dfrac{100+30+140}{190} = \dfrac{270}{190} \approx \$1.42/\text{unit}$$

**Comparison:** $UC_3 (\$1.42) > UC_2 (\$1.08)$ — stop. Order quantity = **120 units**, released in Period 3, covering Periods 3–4.

**Remaining Requirement:** Period 5 (70 units) becomes its own new order evaluation cycle.

**Final Lot-Sizing Result:**

| Order | Periods Covered | Quantity |
| --- | --- | --- |
| Order 1 | 1–2 | 110 |
| Order 2 | 3–4 | 120 |
| Order 3 | 5 | 70 (evaluated independently) |

### LUC vs. Other Dynamic Lot-Sizing Techniques

| Aspect | Least Unit Cost (LUC) | Least Total Cost (LTC) | Wagner-Whitin |
| --- | --- | --- | --- |
| Decision criterion | Minimizes cost *per unit* for the current grouping | Minimizes total cost by finding where ordering cost ≈ holding cost | Minimizes *total cost across the entire planning horizon* using dynamic programming |
| Optimality | Heuristic — myopic, period-by-period, not globally optimal | Heuristic — myopic, not globally optimal | Mathematically optimal (guaranteed lowest total cost) |
| Computational complexity | Low — simple iterative comparison | Low — simple iterative comparison | Higher — requires evaluating all possible order combinations across the horizon |
| Look-ahead | None — evaluates only forward from the current order point, stops at first local minimum | None — similarly myopic | Full horizon — considers all future periods simultaneously |
| Typical MRP usage | Common, easy to implement in ERP lot-sizing modules | Common, easy to implement | Used selectively due to computational cost, often only for high-value/critical items |

**Key Points**

- LUC is a **myopic heuristic**: it only looks forward from the current order point and stops as soon as local unit cost starts rising, without considering whether a different grouping later in the horizon might produce a better overall (global) result.
- Because of this myopia, LUC can produce a lot-sizing pattern that is more expensive in total than the mathematically optimal Wagner-Whitin solution, even though it is optimizing "correctly" within its own limited look-ahead window [Inference — this is a well-documented structural limitation of single-pass, forward-only heuristics compared to full dynamic-programming approaches, though the magnitude of the gap depends on the specific demand pattern].
- LUC and LTC often (but not always) produce identical results for a given data set, since both are seeking a similar "balance point," but they use different mathematical criteria (per-unit cost vs. total cost equilibrium) and can diverge on certain demand patterns.

### Order Evaluation Logic Flow

```mermaid
flowchart TD
    A[Start at Current Order Point Period] --> B[Set k = 1: Order Covers Next Period Only]
    B --> C[Calculate Unit Cost UC_k]
    C --> D[Extend to k = k+1: Include Next Period's Requirement]
    D --> E[Calculate Unit Cost UC_k_plus_1]
    E --> F{Is UC_k_plus_1 Less Than UC_k?}
    F -- Yes --> G[Adopt k+1 Grouping as New Best; Continue Extending]
    G --> D
    F -- No --> H[Stop: Select Previous Grouping k as Order Quantity]
    H --> I[Release Planned Order Covering Periods 1 through k]
    I --> J[Restart Evaluation at Next Uncovered Period]
    J --> A
```

### Advantages and Limitations

**Key Points**

Advantages:

- Directly responsive to actual period-by-period net requirements, making it well-suited to the lumpy demand patterns typical in MRP-driven dependent demand.
- Computationally simple and fast relative to fully optimal methods like Wagner-Whitin, making it practical for systems that must lot-size large numbers of items each planning cycle.
- Tends to produce lower total inventory-related cost than static techniques (EOQ, fixed lot sizes) when demand is highly variable across periods.
- Conceptually intuitive: the unit-cost trend gives planners a transparent, interpretable stopping rule ("stop when it starts costing more per unit to add another period").

Limitations:

- Myopic by design — does not guarantee a globally optimal (lowest possible total cost) solution across the full planning horizon, unlike Wagner-Whitin.
- Sensitive to the shape of the demand pattern: certain sequences of net requirements can cause LUC to lock in a suboptimal early grouping that a full-horizon algorithm would have avoided [Inference — this is a known characteristic of forward-only heuristic lot-sizing and is documented in classic operations management literature, though the extent of suboptimality is data-dependent].
- Like other discrete lot-sizing heuristics, it does not natively account for supplier minimum order quantities, capacity constraints, or quantity-discount price breaks unless the ERP system layers in additional business rules.
- Requires reliable estimates of both ordering cost ($S$) and per-period holding cost ($H$), which — as with EOQ-family techniques — can be difficult to determine precisely in practice.

### Practical Implementation Notes

- **ERP Configuration:** LUC is typically offered as a selectable lot-sizing rule at the item-master level in ERP/MRP systems, often grouped alongside Least Total Cost and Part Period Balancing under a "dynamic lot-sizing" or "discrete lot-sizing" category, distinct from "fixed lot-sizing" rules (EOQ, POQ, FPR, L4L).
- **Best-Fit Scenarios:** Frequently applied to items with irregular, non-seasonal demand spikes where a fixed lot size or fixed interval would either over-order in slow periods or under-batch in high-demand periods.
- **Recalculation Frequency:** Because LUC recalculates its grouping decision fresh at every order point during each MRP regeneration, it naturally adapts to changing net requirements without requiring manual parameter updates — a practical advantage over static EOQ/POQ approaches that need periodic formula recalculation.
- **Holding Cost Basis:** The holding cost term in the unit-cost formula assumes per-period (not annualized) holding cost; ERP systems must ensure the $H$ value entered is consistent with the planning period granularity (weekly, daily) used in the MRP time-phased record, or the resulting cost comparisons will be distorted.

### Related Topics

- Least Total Cost (LTC) lot-sizing technique
- Wagner-Whitin Algorithm for globally optimal lot-sizing
- Part Period Balancing (heuristic dynamic lot-sizing)
- Economic Order Quantity (EOQ) foundations
- Period Order Quantity (POQ) and Fixed Period Requirements (FPR)
- Lot-for-Lot (L4L) lot-sizing technique
- Holding Cost and Ordering Cost Estimation Methods
- Dynamic Programming Approaches to Inventory Optimization
- MRP Net Requirements Calculation and Time-Phased Records
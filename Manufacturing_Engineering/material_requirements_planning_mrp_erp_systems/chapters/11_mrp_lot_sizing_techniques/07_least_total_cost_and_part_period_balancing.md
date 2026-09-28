## Least Total Cost and Part Period Balancing


### Definition and Purpose

Least Total Cost (LTC) and Part Period Balancing (PPB) are two closely related dynamic, heuristic lot-sizing techniques used in Material Requirements Planning (MRP). Both belong to the same family as Least Unit Cost (LUC) — forward-looking, myopic heuristics that recalculate lot-sizing decisions at each order point by evaluating candidate groupings of future net requirements. Where LUC minimizes cost *per unit*, LTC and PPB instead seek the grouping at which cumulative **ordering cost** and cumulative **holding cost** are most nearly **equal** — the point at which neither cost dominates the other.

PPB is, in essence, a simplified, more computationally convenient variant of LTC: both techniques rest on the same underlying principle, but PPB substitutes a unit-free proxy measure ("part-periods") for the direct dollar-cost comparison used in LTC, avoiding the need to repeatedly recompute dollar costs for every candidate grouping.

### Core Logic — Least Total Cost (LTC)

**Underlying Principle**

Recall from the EOQ derivation that total cost is minimized at the point where annual (or periodic) ordering cost equals holding cost. LTC applies this same balancing principle at the level of individual order groupings rather than as an annualized formula: for each candidate lot size, LTC compares the ordering cost ($S$) against the cumulative holding cost incurred by carrying later periods' requirements forward, and selects the grouping where the two costs are closest to equal.

**Step 1 — Define the comparison for each candidate grouping $k$:**

$$\text{Holding Cost}_k = H \times \sum_{t=1}^{k}(t-1) \times NR_t$$

Where $S$ is the fixed ordering cost, $H$ is the per-unit, per-period holding cost, and $(t-1)$ is the number of periods requirement $NR_t$ is held if included in an order covering periods 1 through $k$.

**Step 2 — Evaluate candidates sequentially:**

Starting at $k=1$, extend the grouping period by period, calculating cumulative holding cost at each step and comparing it against the fixed ordering cost $S$.

**Step 3 — Select the grouping nearest the balance point:**

Continue extending until cumulative holding cost first equals or exceeds $S$. Compare the two groupings that straddle this crossover point — the one just below $S$ (holding cost < ordering cost) and the one just at or above $S$ (holding cost ≥ ordering cost) — and select whichever grouping's holding cost is numerically closer to $S$.

### Worked Example — LTC

**Example**

Assume:

- Ordering cost $S = \$100$ per order
- Holding cost $H = \$1$ per unit per period
- Net requirements over 5 periods:

| Period | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Net Requirements | 50 | 60 | 90 | 30 | 70 |

**$k=1$ (Period 1 only):** Holding cost = $0$ (nothing carried forward).

**$k=2$ (Periods 1–2):** Period 2's 60 units held 1 period.

$$\text{Holding Cost}_2 = 1 \times (0\times50 + 1\times60) = \$60$$

**$k=3$ (Periods 1–3):** Period 2 held 1 period, Period 3 held 2 periods.

$$\text{Holding Cost}_3 = 1 \times (0\times50 + 1\times60 + 2\times90) = 60 + 180 = \$240$$

**Comparison to $S = \$100$:**

- At $k=2$: Holding cost = $60 (below $100, difference = $40)
- At $k=3$: Holding cost = $240 (above $100, difference = $140)

Since $60 is closer to $100 than $240 is, **$k=2$ is selected**. Order quantity = $50+60 = 110$ units, released in Period 1, covering Periods 1–2.

This matches the LUC result for the same data set in this instance, illustrating how the two heuristics often converge, though they are not guaranteed to always agree.

### Core Logic — Part Period Balancing (PPB)

**Underlying Principle: Economic Part-Period (EPP)**

PPB replaces the direct dollar-for-dollar holding-cost-vs-ordering-cost comparison with a simpler, precomputed benchmark called the **Economic Part-Period (EPP)**:

$$EPP = \dfrac{S}{H}$$

The EPP represents the number of "part-periods" (one unit held for one period = one part-period) that would accumulate exactly enough holding cost to equal one ordering cost. Instead of recalculating dollar costs for every candidate grouping, PPB simply accumulates part-periods (units × periods held) and compares that running total directly against the fixed EPP benchmark — avoiding repeated multiplication by $H$ and comparison to $S$ at each step.

**Step 1 — Calculate EPP once (fixed for the item, based on its $S$ and $H$):**

$$EPP = \dfrac{S}{H}$$

**Step 2 — Accumulate part-periods for each candidate grouping:**

$$\text{Part-Periods}_k = \sum_{t=1}^{k}(t-1)\times NR_t$$

**Step 3 — Select the grouping nearest EPP:**

As with LTC, extend the grouping until cumulative part-periods first equal or exceed EPP, then compare the two straddling groupings and select whichever is numerically closer to EPP.

**Optional Refinement — Look-Ahead/Look-Back Adjustment:**

Many PPB implementations add a secondary adjustment step: after identifying the initial candidate grouping, the algorithm checks whether shifting one period's requirement into or out of the current lot (a "look-ahead" to the next period or "look-back" to the prior lot) would produce a part-period total even closer to EPP. This refinement improves PPB's practical accuracy and is a standard feature in many textbook and ERP implementations of the technique [Unverified — the specific look-ahead/look-back logic and whether it is enabled varies by ERP system implementation].

### Worked Example — PPB

**Example (same data as above)**

$$EPP = \dfrac{S}{H} = \dfrac{100}{1} = 100 \text{ part-periods}$$

**$k=1$:** Part-periods = $0$

**$k=2$:** Part-periods = $0\times50 + 1\times60 = 60$

**$k=3$:** Part-periods = $60 + 2\times90 = 240$

**Comparison to $EPP = 100$:**

- At $k=2$: 60 part-periods (difference from EPP = 40)
- At $k=3$: 240 part-periods (difference from EPP = 140)

$k=2$ is closer to EPP, so **$k=2$ is selected** — identical result to LTC in this case (as expected, since PPB's part-period accumulation is mathematically proportional to LTC's holding-cost accumulation whenever $H$ is constant across the comparison).

### LTC vs. PPB — Comparative Behavior

| Aspect | Least Total Cost (LTC) | Part Period Balancing (PPB) |
| --- | --- | --- |
| Comparison metric | Direct dollar cost (holding cost vs. ordering cost $S$) | Unit-free "part-periods" compared against EPP = $S/H$ |
| Computational steps | Requires recalculating holding cost in dollars at each candidate step | Requires only summing part-periods; EPP is computed once per item |
| Refinement step | Not typically included | Look-ahead/look-back adjustment commonly included in practical implementations |
| Underlying principle | Balance point where ordering cost ≈ holding cost | Mathematically equivalent balance point, expressed in part-period units |
| Result vs. LUC | Often matches LUC, but based on a different criterion (total cost balance rather than per-unit minimization) | Often matches LTC (and by extension, often LUC) since both derive from the same EOQ balance logic |

**Key Points**

- LTC and PPB are mathematically closely related: PPB's part-period accumulation is simply the holding-cost accumulation used in LTC, divided by $H$ — so the two techniques will select the identical grouping whenever $H$ is treated as constant across the comparison window.
- The practical appeal of PPB historically was computational: in pre-digital or early computerized MRP systems, avoiding repeated dollar-cost multiplication in favor of a single precomputed EPP benchmark reduced calculation effort — a consideration that carries less weight in modern computing environments but persists as a legacy design pattern in some ERP lot-sizing modules [Inference — this reflects the historical origin of PPB as documented in classic MRP/production-planning literature, though its continued inclusion in modern systems is often for compatibility and familiarity rather than computational necessity].
- Both LTC and PPB are **myopic heuristics**, sharing the same fundamental limitation as LUC: they evaluate only forward from the current order point and do not guarantee a globally optimal total-cost solution across the entire planning horizon, unlike Wagner-Whitin.

### Order Evaluation Logic Flow

```mermaid
flowchart TD
    A[Start at Current Order Point Period] --> B[Calculate EPP = S / H for PPB, or Use S Directly for LTC]
    B --> C[Set k = 1: Order Covers Next Period Only]
    C --> D[Calculate Cumulative Holding Cost or Part-Periods for Grouping k]
    D --> E{Cumulative Value Equal or Exceed Benchmark S or EPP?}
    E -- No --> F[Extend to k = k+1; Include Next Period's Requirement]
    F --> D
    E -- Yes --> G[Compare Grouping k and Grouping k-1 Distances to Benchmark]
    G --> H[Select Grouping With Smaller Distance to Benchmark]
    H --> I{PPB Look-Ahead/Look-Back Enabled?}
    I -- Yes --> J[Test Shifting One Period In or Out for Closer Fit]
    I -- No --> K[Finalize Order Quantity for Selected Grouping]
    J --> K
    K --> L[Release Planned Order Covering Selected Periods]
    L --> M[Restart Evaluation at Next Uncovered Period]
    M --> A
```

### Advantages and Limitations

**Key Points**

Advantages:

- Both techniques directly implement the classic "ordering cost equals holding cost" balance principle from EOQ theory, but apply it dynamically to actual lumpy, period-specific net requirements rather than relying on an annualized average.
- Computationally lightweight relative to Wagner-Whitin, making both practical for large-scale ERP environments running lot-sizing calculations across thousands of items each planning cycle.
- PPB's part-period metric simplifies implementation and avoids repeated cost recalculation, historically valuable for reducing computational load and still useful for computational transparency and auditability.
- Both tend to produce lower total cost than static techniques (fixed EOQ, arbitrary fixed lot sizes) when demand is highly variable across periods, since both adapt lot sizes to the actual pattern of net requirements.

Limitations:

- Myopic by construction — like LUC, neither guarantees the global total-cost minimum across the full planning horizon; both can lock in a locally attractive grouping that a full dynamic-programming approach (Wagner-Whitin) would improve upon [Inference — this is a well-established structural property of forward-only heuristic lot-sizing methods in the operations management literature; the magnitude of any given suboptimality is data-dependent].
- Both require reliable estimates of ordering cost ($S$) and per-period holding cost ($H$), the same data-quality dependency shared with EOQ, POQ, and LUC.
- Neither technique natively incorporates supplier minimum order quantities, capacity constraints, or quantity-discount price breaks without additional business rules layered on by the ERP system.
- The "distance to benchmark" comparison step (choosing whichever grouping is numerically closer to $S$ or EPP) can occasionally produce counterintuitive results when net requirement values are highly skewed, since the comparison only considers the two groupings immediately straddling the crossover point, not the full range of alternatives.

### Practical Implementation Notes

- **ERP Configuration:** Both LTC and PPB are typically offered as selectable "dynamic lot-sizing" or "discrete lot-sizing" rules at the item-master level, usually grouped alongside Least Unit Cost under the same category of forward-heuristic techniques, distinct from fixed-lot rules (EOQ, POQ, FPR) and from Lot-for-Lot.
- **Legacy Prevalence:** PPB has a long history in MRP textbooks and legacy ERP systems dating to early computerized production planning; some modern ERP platforms retain it primarily for continuity with established academic curricula and industry familiarity [Unverified — the degree of PPB's usage in current production ERP deployments versus LTC, LUC, or Wagner-Whitin varies by industry and system vintage].
- **Look-Ahead/Look-Back Configuration:** When implementing or configuring PPB, verify whether the system's version includes the look-ahead/look-back refinement step, as this can materially change the resulting lot sizes compared to a "pure" EPP-threshold-only implementation.
- **Consistency of Time Units:** As with LUC, both $S$ and $H$ must be expressed on a consistent period basis (matching the MRP planning bucket — weekly, daily) to avoid distortion in the cost or part-period comparisons.

### Related Topics

- Least Unit Cost (LUC) lot-sizing technique
- Wagner-Whitin Algorithm for globally optimal lot-sizing
- Economic Order Quantity (EOQ) foundations
- Period Order Quantity (POQ) and Fixed Period Requirements (FPR)
- Lot-for-Lot (L4L) lot-sizing technique
- Holding Cost and Ordering Cost Estimation Methods
- Dynamic Programming Approaches to Inventory Optimization
- Lot-Sizing Technique Selection Criteria by Item Characteristics
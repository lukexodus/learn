## Lot Sizing Selection Criteria and Cost Trade Offs


### Definition and Purpose

Lot sizing selection is the decision-making process by which a planner or ERP configuration determines which lot-sizing technique — among Lot-for-Lot, Economic Order Quantity (EOQ), Period Order Quantity (POQ), Fixed Period Requirements (FPR), Least Unit Cost (LUC), Least Total Cost (LTC)/Part Period Balancing (PPB), Silver-Meal, or Wagner-Whitin — is most appropriate for a given item within an MRP system. No single technique is universally optimal across all items; the correct choice depends on the item's demand pattern, cost structure, value, criticality, and the operational constraints surrounding its procurement or production. This topic synthesizes the comparative trade-offs across the entire family of techniques covered elsewhere in this chapter and provides a structured framework for selection.

### The Core Cost Trade-Off

Every lot-sizing technique in this chapter is, at its foundation, attempting to manage the same two opposing cost forces:

- **Ordering Cost (Setup Cost):** The fixed cost incurred each time an order is placed or a production run is set up, largely independent of order size (administrative processing, supplier transaction costs, machine changeover/setup time).
- **Holding Cost (Carrying Cost):** The cost of keeping inventory on hand, which grows with both quantity and time held (capital cost, storage, insurance, obsolescence, shrinkage).

Ordering more frequently in smaller quantities reduces holding cost but increases total ordering cost; ordering less frequently in larger quantities does the reverse. Every technique in this chapter represents a different mathematical or heuristic approach to finding the point—or approximating the point—where these two costs are balanced to minimize total cost.

**Key Points**

- Static techniques (EOQ, POQ, FPR) fix either the quantity or the interval in advance based on average or policy-driven assumptions.
- Dynamic heuristics (LUC, LTC/PPB, Silver-Meal) recalculate the trade-off period by period using actual net requirements, but evaluate only forward from the current order point (myopic).
- Wagner-Whitin evaluates the trade-off across the entire planning horizon simultaneously, guaranteeing the global cost minimum.
- Lot-for-Lot represents the extreme case of prioritizing zero holding cost at the expense of maximum ordering frequency.

### Comparative Summary of All Techniques

| Technique | Basis | Order Quantity Behavior | Best-Fit Demand Pattern | Optimality |
| --- | --- | --- | --- | --- |
| Lot-for-Lot (L4L) | Orders exactly the net requirement each period | Matches each period's exact requirement, no batching | Highly variable, expensive, or perishable items; JIT-aligned environments | Not cost-optimizing — prioritizes zero holding cost |
| Economic Order Quantity (EOQ) | Fixed quantity from cost-minimizing formula | Same fixed quantity ordered every cycle | Stable, continuous, independent demand | Optimal only under constant-demand assumption; poor fit for lumpy MRP demand |
| Period Order Quantity (POQ) | Fixed interval derived from EOQ/EOI | Variable quantity, matches requirements within fixed interval | Moderately variable dependent demand | Improves on EOQ's fit to lumpy demand, not globally optimal |
| Fixed Period Requirements (FPR) | Fixed interval set by policy/convention | Variable quantity, matches requirements within fixed interval | Items governed by supplier/logistics cycles | Not cost-optimized — administrative alignment priority |
| Least Unit Cost (LUC) | Minimizes cost per unit, forward-looking | Variable, stops at first per-unit cost increase | Lumpy demand, moderate variability | Heuristic — locally minimizing, not globally optimal |
| Least Total Cost (LTC) / Part Period Balancing (PPB) | Balances cumulative ordering vs. holding cost | Variable, stops at cost/part-period crossover nearest balance point | Lumpy demand, moderate variability | Heuristic — locally minimizing, not globally optimal |
| Silver-Meal | Minimizes average cost per period, forward-looking | Variable, stops at first per-period cost increase | Lumpy demand; often closer to Wagner-Whitin than other heuristics | Heuristic — locally minimizing, but frequently near-optimal |
| Wagner-Whitin | Dynamic programming across full horizon | Variable, mathematically optimal grouping | Any pattern, especially high-value/high-impact items | Globally optimal (relative to given cost inputs and horizon) |

### Selection Criteria Framework

**1. Item Value and Criticality (ABC Analysis Alignment)**

- **High-value, high-volume ("A-class") items:** The financial impact of suboptimal lot-sizing is largest here, often justifying the higher computational cost of Wagner-Whitin or, at minimum, a strong heuristic like Silver-Meal.
- **Moderate-value ("B-class") items:** Heuristics such as LUC, LTC/PPB, or Silver-Meal typically offer a good balance of cost-effectiveness and computational efficiency.
- **Low-value, high-volume ("C-class") items:** Simpler static techniques (EOQ, FPR) or even Lot-for-Lot are often sufficient, since the cost of suboptimal lot-sizing on any individual low-value item is small, and computational simplicity across a large item population matters more.

**2. Demand Pattern Characteristics**

- **Smooth, continuous, relatively stable demand** (common for independent-demand items or purchased components with steady consumption): EOQ tends to perform adequately since its constant-demand assumption is not badly violated.
- **Lumpy, discrete, dependent demand** (typical of MRP-driven component and subassembly requirements): Dynamic techniques (POQ, LUC, LTC/PPB, Silver-Meal, Wagner-Whitin) generally outperform static EOQ, since they adapt to the actual period-by-period requirement pattern rather than assuming a constant rate.
- **Highly erratic or intermittent demand** (occasional large spikes with long zero-demand gaps): Lot-for-Lot or Wagner-Whitin tend to be more appropriate, since fixed-interval techniques (POQ, FPR) can either over-order in gap periods or under-batch around spikes.

**3. Cost Data Reliability**

- Techniques that depend on precise ordering cost ($S$) and holding cost ($H$) inputs (EOQ, POQ, LUC, LTC/PPB, Silver-Meal, Wagner-Whitin) are only as reliable as those cost estimates. When $S$ and $H$ are poorly known or unstable, the theoretical advantages of more sophisticated techniques can be undermined by garbage-in-garbage-out effects.
- Lot-for-Lot and Fixed Period Requirements require no cost data at all, making them more robust in environments where accurate cost accounting is unavailable or immature.

**4. Computational and Operational Constraints**

- Wagner-Whitin's computational cost grows with planning horizon length and must be weighed against the number of items requiring lot-sizing during each MRP regeneration cycle; applying it universally across a large item master can be operationally impractical [Unverified — the specific computational threshold depends on system architecture, horizon length, and item count, and varies by ERP platform].
- Heuristics (LUC, LTC/PPB, Silver-Meal) offer a practical middle ground: meaningfully better cost performance than static techniques on lumpy demand, without the computational burden of full dynamic programming.

**5. Supply and Packaging Constraints (Order Modifiers)**

- Regardless of which lot-sizing technique is selected, the presence of significant Minimum Order Quantities, Maximum Order Quantities, or Rounding Multiples can partially override the technique's calculated output. Items with large, binding order modifiers may see diminished practical benefit from sophisticated lot-sizing techniques, since the modifier frequently determines the final quantity regardless of the underlying calculation.

### Selection Decision Flow

```mermaid
flowchart TD
    A[Classify Item via ABC Analysis] --> B{Item Class?}
    B -- A-Class High Value/Volume --> C{Demand Pattern?}
    B -- B-Class Moderate Value --> D{Demand Pattern?}
    B -- C-Class Low Value --> E[Consider EOQ, FPR, or Lot-for-Lot]

    C -- Stable/Continuous --> F[Consider EOQ or POQ]
    C -- Lumpy/Variable --> G[Consider Wagner-Whitin or Silver-Meal]
    C -- Highly Erratic --> H[Consider Lot-for-Lot or Wagner-Whitin]

    D -- Stable/Continuous --> I[Consider EOQ or POQ]
    D -- Lumpy/Variable --> J[Consider LUC, LTC/PPB, or Silver-Meal]
    D -- Highly Erratic --> K[Consider Lot-for-Lot]

    G --> L{Cost Data Reliable?}
    J --> L
    L -- Yes --> M[Proceed with Selected Dynamic Technique]
    L -- No --> N[Consider Lot-for-Lot or FPR as Fallback]

    M --> O{Significant Order Modifiers Present?}
    N --> O
    F --> O
    H --> O
    I --> O
    K --> O
    E --> O
    O -- Yes --> P[Apply MOQ, Maximum, and Rounding Multiple as Final Adjustment]
    O -- No --> Q[Release Planned Order as Calculated]
    P --> Q
```

### Total Cost Comparison — Illustrative Pattern

**Example**

Using the recurring 5-period data set applied throughout this chapter's worked examples ($S=\$100$, $H=\$1$/unit/period, net requirements: 50, 60, 90, 30, 70), the techniques produced the following comparative total costs:

| Technique | Order Groupings | Total Cost |
| --- | --- | --- |
| Lot-for-Lot | 5 separate orders (one per period) | $5 \times \$100 = \$500$ (ordering cost only, zero holding cost) |
| Least Unit Cost | Periods 1–2, 3–4, 5 | $390 (matches Wagner-Whitin in this case) |
| Least Total Cost / PPB | Periods 1–2, 3–4, 5 | $390 (matches Wagner-Whitin in this case) |
| Silver-Meal | Periods 1–2, 3–4, 5 | $390 (matches Wagner-Whitin in this case) |
| Wagner-Whitin | Periods 1–2, 3–4, 5 | $390 (global optimum) |

**Key Points**

- In this particular data set, all four dynamic techniques converge on the identical, optimal grouping — but this convergence is a feature of this specific (relatively smooth) demand pattern, not a general guarantee.
- Lot-for-Lot's total cost ($500) is notably higher than the dynamic techniques ($390) in this example, illustrating the cost penalty of prioritizing zero holding cost when ordering cost is significant relative to holding cost — though Lot-for-Lot remains preferable in scenarios with high holding cost, high obsolescence risk, or negligible ordering cost, where its behavior would instead outperform batching techniques [Inference — this follows directly from the cost trade-off structure underlying all these techniques: the relative magnitude of $S$ versus $H$ determines which approach performs best on a given cost profile].
- On demand patterns with more erratic spikes or longer zero-demand gaps than this example, the heuristics (LUC, LTC/PPB, Silver-Meal) would be more likely to diverge from each other and from the Wagner-Whitin optimum, making the choice of technique more consequential.

### Advantages and Limitations of a Mixed-Technique Strategy

**Key Points**

Advantages:

- Applying different lot-sizing techniques to different items based on their value, demand pattern, and cost-data reliability (rather than a single universal technique) generally captures more of the available cost-minimization benefit where it matters most (high-value items) without incurring unnecessary computational overhead across the full item population.
- Aligning technique selection with ABC classification is a widely used, practical framework that balances sophistication against implementation and computational cost.
- Reassessing technique assignment periodically (as demand patterns, item value, or cost data quality change) helps prevent a technique that was appropriate at implementation from becoming a poor fit over time.

Limitations:

- Maintaining multiple lot-sizing configurations across a large item master increases administrative and governance complexity compared to a single universal rule.
- Selection criteria such as "demand pattern" require ongoing monitoring and classification (e.g., statistical measures of demand variability) to remain accurate, which itself requires system or process investment [Unverified — the specific methods and cadence for demand pattern classification are organization- and system-specific].
- Even with well-chosen techniques, all cost-based lot-sizing approaches remain dependent on the accuracy of underlying ordering cost and holding cost estimates — a limitation that no amount of technique sophistication can fully overcome.

### Practical Implementation Notes

- **ERP Configuration:** Most ERP/MRP systems support lot-sizing technique assignment at the individual item-master level, allowing different techniques for different items rather than a single system-wide setting.
- **Periodic Technique Review:** Because demand patterns, item value, and cost structures evolve, many organizations periodically re-evaluate lot-sizing technique assignments (e.g., during annual ABC analysis refreshes) rather than treating the initial assignment as permanent.
- **Testing Before Broad Rollout:** Given the potential divergence between heuristic techniques and Wagner-Whitin on certain demand patterns, some organizations run comparative cost simulations on historical or representative demand data before finalizing technique assignment for high-value item categories.
- **Documentation of Rationale:** Recording the rationale for each item's lot-sizing technique assignment (e.g., "Wagner-Whitin selected due to A-class status and lumpy demand") supports future audits and re-evaluation as conditions change.

### Related Topics

- Lot-for-Lot (L4L) lot-sizing technique
- Economic Order Quantity (EOQ) and Period Order Quantity (POQ)
- Fixed Period Requirements (FPR) lot-sizing
- Least Unit Cost (LUC), Least Total Cost (LTC), and Part Period Balancing (PPB)
- Silver-Meal Heuristic
- Wagner-Whitin Algorithm
- Order Modifiers: Minimum, Maximum, and Rounding Multiples
- ABC Analysis for Inventory Classification
- Demand Variability Measurement and Forecasting Accuracy
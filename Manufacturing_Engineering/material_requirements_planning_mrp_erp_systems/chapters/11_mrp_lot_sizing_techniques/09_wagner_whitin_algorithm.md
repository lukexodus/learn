## Wagner-Whitin Algorithm

### Definition and Purpose

The Wagner-Whitin Algorithm is a dynamic programming technique used in Material Requirements Planning (MRP) that determines the mathematically **optimal** lot-sizing solution — the sequence of order quantities and timings that minimizes total cost (ordering cost plus holding cost) across an entire finite planning horizon. It was developed by Harvey M. Wagner and Thomson M. Whitin and published in 1958 [Unverified — precise publication details are drawn from standard operations research/inventory theory references and should be treated as widely cited historical attribution].

Unlike the heuristic lot-sizing techniques covered elsewhere in this chapter (Least Unit Cost, Least Total Cost, Part Period Balancing, Silver-Meal) — all of which are **myopic**, evaluating only forward from the current order point and stopping at a local minimum — Wagner-Whitin evaluates **all possible combinations** of order groupings across the full planning horizon simultaneously, using dynamic programming to guarantee that the resulting solution is the global minimum-cost solution, not merely a locally attractive one.

### Core Logic

**Underlying Principle**

Wagner-Whitin rests on a key theoretical property (the "zero-inventory-ordering" or "planning horizon" property): in an optimal solution, an order is never placed unless the inventory position immediately prior to that period is zero. This means optimal order points always coincide with periods where inventory would otherwise stock out — orders are never placed "early" while inventory still exists from a prior order. This property dramatically reduces the number of candidate solutions that need to be evaluated, making the dynamic programming approach computationally tractable.

**Step 1 — Define the planning horizon and cost structure:**

Given net requirements $NR_1, NR_2, \ldots, NR_T$ over $T$ periods, fixed ordering cost $S$, and holding cost $H$ per unit per period, the algorithm seeks to determine which periods should have orders placed (and how much), covering all requirements, such that total cost is minimized.

**Step 2 — Build the cost matrix:**

For every pair of periods $(i, j)$ where $i \leq j$, calculate the cost of a single order placed in period $i$ that covers all net requirements from period $i$ through period $j$:

$$C(i,j) = S + H \times \sum_{t=i}^{j}(t-i)\times NR_t$$

This produces a full matrix of "what would it cost to place one order in period $i$ covering through period $j$" for every feasible combination.

**Step 3 — Apply dynamic programming (backward or forward recursion):**

Define $f(j)$ as the minimum total cost of optimally satisfying all requirements from period 1 through period $j$. The recursive relationship is:

$$f(j) = \min_{1 \leq i \leq j} \left[ f(i-1) + C(i,j) \right]$$

With the base case $f(0) = 0$ (zero cost to satisfy zero periods). This is solved iteratively for $j = 1, 2, \ldots, T$, building up the minimum-cost solution for each successive sub-horizon using previously computed optimal sub-solutions — the defining characteristic of dynamic programming (breaking a large problem into overlapping smaller subproblems and reusing their solutions).

**Step 4 — Trace back the optimal order schedule:**

Once $f(T)$ (the minimum total cost for the entire horizon) is found, the algorithm traces back through the recursion to identify exactly which periods $i$ were selected as order points in the optimal path, and what quantity each order covers.

### Worked Example

**Example**

Using the same data set applied to LUC, LTC/PPB, and Silver-Meal for direct comparison:

- Ordering cost $S = \$100$ per order
- Holding cost $H = \$1$ per unit per period
- Net requirements over 5 periods:

| Period | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Net Requirements | 50 | 60 | 90 | 30 | 70 |

**Building the Cost Matrix $C(i,j)$:**

| Order in period $i$ covers through $j$ | Quantity | Holding Cost | Total Cost $C(i,j)$ |
| --- | --- | --- | --- |
| $C(1,1)$ | 50 | 0 | 100 |
| $C(1,2)$ | 110 | 60 | 160 |
| $C(1,3)$ | 200 | 240 | 340 |
| $C(1,4)$ | 230 | 330 | 430 |
| $C(1,5)$ | 300 | 610 | 710 |
| $C(2,2)$ | 60 | 0 | 100 |
| $C(2,3)$ | 150 | 90 | 190 |
| $C(2,4)$ | 180 | 180 | 280 |
| $C(2,5)$ | 250 | 460 | 560 |
| $C(3,3)$ | 90 | 0 | 100 |
| $C(3,4)$ | 120 | 30 | 130 |
| $C(3,5)$ | 190 | 170 | 270 |
| $C(4,4)$ | 30 | 0 | 100 |
| $C(4,5)$ | 100 | 70 | 170 |
| $C(5,5)$ | 70 | 0 | 100 |

**Forward Recursion:**

$$f(0) = 0$$



$$f(1) = f(0) + C(1,1) = 0 + 100 = 100$$



$$f(2) = \min\left[f(0)+C(1,2),\ f(1)+C(2,2)\right] = \min[0+160,\ 100+100] = \min[160,\ 200] = 160 \quad (\text{via } i=1)$$



$$f(3) = \min\left[f(0)+C(1,3),\ f(1)+C(2,3),\ f(2)+C(3,3)\right] = \min[340,\ 290,\ 260] = 260 \quad (\text{via } i=3)$$



$$f(4) = \min\left[f(0)+C(1,4),\ f(1)+C(2,4),\ f(2)+C(3,4),\ f(3)+C(4,4)\right] = \min[430,\ 380,\ 290,\ 360] = 290 \quad (\text{via } i=3, j=4)$$



$$f(5) = \min\left[f(0)+C(1,5),\ f(1)+C(2,5),\ f(2)+C(3,5),\ f(3)+C(4,5),\ f(4)+C(5,5)\right]$$



$$= \min[710,\ 660,\ 430,\ 430,\ 390] = 390 \quad (\text{via } i=5, j=5)$$

**Trace-back:** $f(5)=390$ came from $f(4) + C(5,5)$, meaning Period 5 is its own order. $f(4)=290$ came from $f(2) + C(3,4)$, meaning one order covers Periods 3–4. $f(2)=160$ came from $f(0) + C(1,2)$, meaning one order covers Periods 1–2.

**Optimal Solution:**

| Order | Periods Covered | Quantity | Total Minimum Cost |
| --- | --- | --- | --- |
| Order 1 | 1–2 | 110 | — |
| Order 2 | 3–4 | 120 | — |
| Order 3 | 5 | 70 | — |
| **Total** |  |  | **$390** |

Notably, this optimal Wagner-Whitin solution is **identical** to the groupings independently produced by LUC, LTC/PPB, and Silver-Meal for this same data set — illustrating that for moderately-shaped demand patterns, myopic heuristics can and often do arrive at the globally optimal answer. This convergence is not guaranteed in general; it reflects the relatively smooth structure of this particular example data set.

### Wagner-Whitin vs. Heuristic Techniques

| Aspect | Wagner-Whitin | Heuristics (LUC, LTC/PPB, Silver-Meal) |
| --- | --- | --- |
| Optimality | Mathematically guaranteed global minimum total cost | Not guaranteed — myopic, locally-minimizing only |
| Computational complexity | Higher — requires building a full $T \times T$ cost matrix and recursive evaluation | Lower — simple forward iteration with early stopping |
| Scalability | Can become computationally expensive as the planning horizon $T$ grows, though the zero-inventory-ordering property keeps it tractable relative to brute-force enumeration [Unverified — practical performance depends on horizon length and specific implementation/optimization] | Scales easily to large numbers of items and long horizons |
| Typical MRP usage | Used selectively — often reserved for high-value, high-volume, or critical items where the cost of suboptimal lot-sizing is significant | Used broadly across the full item population due to computational efficiency |
| Sensitivity to horizon truncation | Solution can differ if the planning horizon is artificially cut short (edge effects at the horizon boundary) [Unverified — this is a documented theoretical consideration in finite-horizon dynamic programming applications, with practical mitigation approaches such as rolling horizons] | Less sensitive to horizon length since each decision is made locally |

**Key Points**

- Wagner-Whitin's guarantee of optimality is its defining advantage over every other lot-sizing technique in this chapter — but that guarantee is scoped strictly to the specified planning horizon and specified cost inputs ($S$, $H$, and net requirements) used in the calculation.
- The zero-inventory-ordering property is what makes Wagner-Whitin computationally feasible: without it, evaluating every conceivable combination of order timings and quantities across a horizon would grow combinatorially and become impractical.
- In practice, many MRP/ERP systems use Wagner-Whitin selectively (e.g., for A-class items in an ABC analysis) rather than universally, reserving heuristic techniques for the broader item population due to Wagner-Whitin's higher computational cost per item.

### Dynamic Programming Recursion Flow

```mermaid
flowchart TD
    A[Define Net Requirements Over Full Horizon T] --> B[Build Cost Matrix C(i,j) for All Feasible Order Groupings]
    B --> C[Set Base Case f(0) = 0]
    C --> D[Compute f(j) for j = 1 to T Using Recursive Minimum]
    D --> E["f(j) = min over i of [f(i-1) + C(i,j)]"]
    E --> F{j Equals T?}
    F -- No --> G[Increment j; Repeat Recursive Calculation]
    G --> D
    F -- Yes --> H[Identify f(T) as Global Minimum Total Cost]
    H --> I[Trace Back Through Recursion to Identify Optimal Order Points]
    I --> J[Determine Order Quantities for Each Selected Period]
    J --> K[Release Planned Orders per Optimal Schedule]
```

### Advantages and Limitations

**Key Points**

Advantages:

- The only technique in this chapter that mathematically guarantees the lowest possible total cost (ordering plus holding) across the entire specified planning horizon.
- Provides a valuable benchmark against which heuristic techniques (LUC, LTC, PPB, Silver-Meal) can be evaluated for accuracy on a given data set.
- The zero-inventory-ordering property gives the algorithm a sound theoretical foundation, rather than relying on ad hoc stopping rules as heuristics do.
- Well-suited to items where the financial impact of suboptimal lot-sizing is significant enough to justify the additional computational investment (typically high-value or high-volume items).

Limitations:

- Computationally more expensive than heuristic methods, particularly as the planning horizon grows, which can make it impractical to apply universally across every item in a large ERP item master during each MRP regeneration cycle [Unverified — the specific computational threshold at which this becomes impractical depends on system architecture, horizon length, and item count].
- Like all lot-sizing techniques covered in this chapter, it assumes accurate, stable inputs for ordering cost ($S$) and holding cost ($H$); the optimality guarantee applies only relative to the cost inputs provided; inaccurate inputs will still yield an "optimal" solution to the wrong problem.
- Does not natively incorporate supplier minimum order quantities, capacity constraints, or quantity-discount price breaks without additional constraints layered into the model.
- Finite-horizon optimization can produce edge effects near the end of the planning window (the algorithm has no visibility beyond period $T$), which is typically mitigated in practice through rolling-horizon reapplication (recalculating the optimal schedule at each new MRP regeneration as the horizon rolls forward) [Unverified — rolling-horizon mitigation is a standard practical technique referenced in operations research literature, though specific implementation details vary by system].
- Assumes deterministic, known demand across the horizon — like the other techniques in this chapter, it does not inherently model demand uncertainty; safety stock or safety lead time must be layered on separately if needed.

### Practical Implementation Notes

- **ERP Configuration:** Wagner-Whitin is less commonly offered as a default, universally-applied lot-sizing rule in mainstream ERP MRP modules compared to Lot-for-Lot, EOQ, or the simpler heuristics; where available, it is often positioned as an advanced or optional setting, sometimes only within specialized Advanced Planning and Scheduling (APS) or supply chain optimization add-ons [Unverified — availability and positioning vary significantly across ERP vendors and should be verified against current product documentation].
- **Selective Application (ABC Analysis Integration):** A common practical pattern is to apply Wagner-Whitin only to high-value or high-volume ("A-class") items identified through ABC analysis, while applying computationally cheaper heuristics (Silver-Meal, LUC) or simpler static rules (EOQ, Lot-for-Lot) to lower-value ("B" and "C" class) items — balancing optimization benefit against computational cost across the full item population.
- **Rolling Horizon Reapplication:** Because net requirements shift with each new MRP regeneration (new customer orders, forecast updates, schedule changes), Wagner-Whitin is typically re-run on a rolling basis at each planning cycle rather than solved once for a fixed horizon — this also mitigates the finite-horizon edge effect by continually pushing the visible horizon forward.
- **Horizon Length Trade-off:** A longer planning horizon captures more future information (improving solution quality) but increases computational cost due to the growing cost matrix; practical implementations must balance horizon length against calculation time, particularly when applied across many items each planning cycle.

### Related Topics

- Silver-Meal Heuristic (close heuristic approximation to Wagner-Whitin)
- Least Unit Cost (LUC) lot-sizing technique
- Least Total Cost (LTC) and Part Period Balancing (PPB)
- Economic Order Quantity (EOQ) foundations
- Lot-for-Lot (L4L) lot-sizing technique
- Dynamic Programming Fundamentals in Operations Research
- ABC Analysis for Item Classification and Technique Selection
- Rolling Horizon Planning in MRP Systems
- Safety Stock and Demand Uncertainty Modeling
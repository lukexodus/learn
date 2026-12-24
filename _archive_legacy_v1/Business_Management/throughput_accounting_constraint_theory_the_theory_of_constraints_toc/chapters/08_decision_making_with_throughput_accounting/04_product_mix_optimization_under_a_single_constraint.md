## Product Mix Optimization under a Single Constraint

### Overview

Product mix optimization addresses the question: when a system's constraint (bottleneck) resource has limited capacity and multiple products compete for that capacity, in what proportions should each product be produced and sold to maximize system profitability? Throughput Accounting (TA) provides a decision rule for this problem that differs sharply from traditional cost-accounting approaches based on per-unit gross margin or fully absorbed cost, and produces a demonstrably different — often opposite — optimal mix.

### Core Definitions (Throughput Accounting)

- **Throughput (T)**: $T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$ per unit, where TVC includes only cost that varies strictly per unit (raw materials, purchased components).
- **Constraint (Bottleneck)**: the single resource in the system whose capacity is less than the demand placed upon it, thereby limiting total system throughput.
- **Throughput per Constraint-Unit ($T/CU$)**: $T$ generated per unit of the constraint resource's capacity consumed by a given product (e.g., dollars of $T$ per constraint-minute or constraint-hour).
- **Operating Expense (OE)**: the largely fixed periodic cost of running the organization.
- **Net Profit (NP)**: $NP = \sum T - OE$.

**Key Points**

- The product mix problem only becomes a genuine optimization problem when a single resource's capacity is insufficient to satisfy total market demand for all products combined — if no such constraint exists (all products can be produced in full to meet demand), no mix trade-off exists and every product with $T > 0$ should simply be produced to the extent the market will absorb.
- TA's product mix rule assumes OE is fixed regardless of mix — that is, mix decisions do not change the organization's fixed cost base in the short term — so maximizing total $T$ is equivalent to maximizing $NP$.

### The Traditional (Flawed) Approach: Ranking by Gross Margin

Traditional cost accounting typically ranks products for prioritization by gross margin percentage or gross margin per unit, computed using fully absorbed unit cost:

$$\text{Gross Margin \%} = \frac{\text{Price} - \text{Fully Absorbed Unit Cost}}{\text{Price}}$$

**Key Points**

- This ranking ignores how much of the truly scarce resource — the constraint — each product consumes. A product with a high gross margin percentage but heavy constraint consumption can generate far less system profit per unit of scarce capacity than a product with a lower gross margin percentage but minimal constraint consumption.
- Fully absorbed unit cost also embeds allocated overhead, which is typically allocated using a base (e.g., labor hours or machine hours) that may not correlate with actual constraint consumption, further distorting the ranking relative to true capacity impact.
- Prioritizing production and sales effort by gross margin ranking under these conditions frequently leads to a mix that appears profitable on a per-unit basis but yields a lower total system Net Profit than the mix TA's $T/CU$ ranking would produce — a discrepancy that becomes larger as constraint scarcity increases.

### The Throughput Accounting Approach: Ranking by $T/CU$

**Step 1 — Identify the constraint.**

Determine which single resource has insufficient capacity relative to total market demand across all products (via capacity/demand analysis of each resource in the routing).

**Step 2 — Calculate $T/CU$ for each product.**

For each product, compute:

$$T/CU = \frac{\text{Price} - \text{TVC}}{\text{Constraint Time Required per Unit}}$$

**Step 3 — Rank products by $T/CU$, highest to lowest.**

This ranking reflects how much system Throughput each product generates per unit of the scarce constraint resource.

**Step 4 — Allocate constraint capacity in rank order until capacity is exhausted.**

Produce the highest-$T/CU$ product to the full extent of market demand for it first, then the next-highest, and so on, until the constraint's available capacity is fully consumed. Remaining unmet demand for lower-ranked products is left unfulfilled (or fulfilled via subcontracting/outsourcing where that option exists — see Make versus Buy Decisions).

### Worked Example

Assume a single constraint resource with 2,400 minutes of capacity available per period, and three products:

| Product | Price | TVC | $T$/unit | Constraint Min/unit | $T/CU$ | Market Demand (units) |
| --- | --- | --- | --- | --- | --- | --- |
| X | $150 | $90 | $60 | 15 | $4.00/min | 100 |
| Y | $100 | $70 | $30 | 5 | $6.00/min | 150 |
| Z | $200 | $110 | $90 | 30 | $3.00/min | 80 |

**Example — Step-by-step allocation:**

1. Rank by $T/CU$: Y ($6.00) > X ($4.00) > Z ($3.00).
2. Allocate to Y first: 150 units × 5 min = 750 minutes. Remaining capacity: 2,400 − 750 = 1,650 minutes.
3. Allocate to X next: 100 units × 15 min = 1,500 minutes. Remaining capacity: 1,650 − 1,500 = 150 minutes.
4. Allocate to Z last: 150 minutes ÷ 30 min/unit = 5 units of Z (out of 80 units of demand; the remaining 75 units of Z demand go unmet this period).

**Resulting Total Throughput:**

$$T_{\text{total}} = (150 \times \$30) + (100 \times \$60) + (5 \times \$90) = \$4{,}500 + \$6{,}000 + \$450 = \$10{,}950$$

Compare this to a naive gross-margin-percentage ranking, which might have prioritized Z first (if Z's traditional margin percentage happened to be highest despite its low $T/CU$) — such a ranking would consume the scarce constraint minutes on Z's 30-minute-per-unit requirement far less efficiently, producing materially lower total Throughput for the same 2,400 minutes of constraint capacity. [Inference: the specific magnitude of the shortfall from a margin-percentage ranking depends on each product's actual margin percentage relative to its $T/CU$, which is not fully specified by the example data alone, though the directional result — that margin-percentage ranking can prioritize lower-$T/CU$ products over higher-$T/CU$ ones — is a general and well-established feature of the two ranking methods diverging.]

### Diagram: Constraint Allocation Waterfall

```mermaid
flowchart TD
    A["Total Constraint Capacity (svg_diagram)<br/>2,400 minutes"] --> B["Rank products by T/CU<br/>(highest to lowest)"]
    B --> C["1st: Product Y<br/>T/CU = $6.00/min<br/>Allocate 750 min (full demand)"]
    C --> D["2nd: Product X<br/>T/CU = $4.00/min<br/>Allocate 1,500 min (full demand)"]
    D --> E["3rd: Product Z<br/>T/CU = $3.00/min<br/>Allocate remaining 150 min<br/>(partial demand: 5 of 80 units)"]
    E --> F["Constraint Capacity Exhausted<br/>Total T = $10,950"]
```

### Handling Multiple Constraints and Dependent Products

**Key Points**

- The single-constraint $T/CU$ ranking method assumes exactly one binding constraint. When more than one resource is simultaneously constrained (a multi-constraint or "network" problem), simple ranking by a single $T/CU$ figure is no longer sufficient, and linear programming or similar optimization techniques are typically required to find the true optimal mix. [Inference: this extension to multi-constraint optimization is a well-recognized limitation of the basic single-ranking method discussed in TOC and operations-research literature, though the specific technique required depends on the number and structure of the binding constraints.]
- Products that share components, require sequential batching, or have minimum order quantities imposed by customers introduce additional real-world complications not captured by the basic ranking formula, and typically require adjusting demand figures or constraint-time figures to reflect these dependencies before applying the ranking.
- Where market demand for a high-$T/CU$ product is effectively unlimited (or very large relative to available capacity), the optimal mix may become to produce that product exclusively up to full constraint capacity, forgoing other products entirely — this remains the correct application of the same ranking logic, simply carried to its limit.

### Interaction with Pricing and Special Orders

**Key Points**

- Product mix ranking directly informs pricing strategy (see: Pricing Decisions using Throughput Logic): raising the price of a low-$T/CU$ product can be used deliberately to either improve its ranking (making more of the constraint's allocation to it worthwhile) or to reduce demand for it (freeing constraint capacity for higher-$T/CU$ alternatives) — either outcome can be profit-improving depending on the goal.
- Special order and make-versus-buy decisions are special cases of the same $T/CU$ ranking logic applied to a single incremental opportunity rather than to the full standing product line, and should be evaluated against the *same* current $T/CU$ ranking of existing products to determine whether they justify displacing any existing constraint allocation.

### Interaction with the Five Focusing Steps

**Key Points**

- Product mix optimization by $T/CU$ ranking is the canonical application of Step 2 ("Exploit the constraint") — ensuring the constraint's limited capacity is allocated to generate the maximum possible system Throughput before considering any capacity-elevating investment.
- Once the optimal mix is determined, all non-constraint resources should be scheduled and paced to support exactly this mix and no more (Step 3, "Subordinate everything else") — producing non-constraint-limited products beyond what the constraint-optimal mix calls for typically only inflates inventory without adding system throughput.
- If the resulting optimal mix consistently leaves substantial high-$T/CU$ demand unmet (as in the Product Z shortfall above, generalized across periods), this becomes a quantified business case for Step 4 ("Elevate the constraint") — since the forgone $T$ from unmet demand can be directly compared against the cost of adding constraint capacity.

### Conclusion

Product mix optimization under Throughput Accounting replaces gross-margin or fully-absorbed-cost-based prioritization with ranking by Throughput per unit of the scarce constraint resource ($T/CU$). Allocating constraint capacity to the highest-$T/CU$ products first, down to the point of capacity exhaustion, maximizes total system Throughput and therefore Net Profit under the standard TA assumption of fixed Operating Expense. This approach frequently produces a materially different — and more profitable — mix than traditional margin-based prioritization, particularly as constraint scarcity increases and as products diverge in how much constraint capacity they consume relative to their price.

**Related Topics**

- Throughput per Constraint-Unit ($T/CU$) Ranking Mechanics
- Pricing Decisions using Throughput Logic
- Accepting or Rejecting Special Orders
- Make versus Buy Decisions under Throughput Accounting
- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, Repeat
- Multi-Constraint Optimization and Linear Programming Approaches
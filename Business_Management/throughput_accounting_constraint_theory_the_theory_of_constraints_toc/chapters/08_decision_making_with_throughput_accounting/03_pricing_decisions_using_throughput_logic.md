## Pricing Decisions using Throughput Logic


### Overview

Pricing is one of the highest-leverage decisions in Throughput Accounting (TA), since it directly determines Throughput ($T$) per unit — the primary lever TOC identifies as most impactful on Net Profit and Return on Investment, more so than cost reduction or even volume growth in isolation. TA reframes pricing away from cost-plus formulas anchored in fully absorbed unit cost, toward a market- and constraint-aware approach centered on maximizing system-level $T$ relative to constraint consumption, while accounting for demand elasticity and market segmentation.

### Core Definitions (Throughput Accounting)

- **Throughput (T)**: $T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$ — TVC includes only cost that varies strictly per unit (raw materials, purchased components, per-unit freight or commission), explicitly excluding labor and overhead.
- **Throughput per Constraint-Unit ($T/CU$)**: $T$ generated per unit of the scarce constraint resource (e.g., per constraint-minute or constraint-hour) consumed by a product.
- **Operating Expense (OE)**: the largely fixed periodic cost of running the organization, not allocated per unit.
- **Net Profit (NP)**: $NP = T - OE$.

**Key Points**

- Because OE is treated as fixed in the short-to-medium term, changes in price flow almost directly into changes in Net Profit — a price increase that does not reduce volume increases $T$ (and thus $NP$) roughly one-for-one on that volume, an effect traditional cost-plus pricing, which frequently misattributes fixed overhead to a per-unit "cost," tends to obscure.
- TA pricing analysis asks: *given the market's willingness to pay and the product's consumption of scarce constraint capacity, what price maximizes system Throughput — not the margin on any single unit in isolation?*

### The Problem with Cost-Plus Pricing under Absorption Costing

Traditional cost-plus pricing computes:

$$\text{Price} = \text{Fully Absorbed Unit Cost} \times (1 + \text{Desired Margin \%})$$

where Fully Absorbed Unit Cost includes an allocation of fixed overhead spread across expected volume.

**Key Points**

- Because the overhead allocation depends on an *assumed* volume, the computed "cost" — and therefore the resulting price — changes mechanically whenever assumed volume changes, even though nothing about the product's actual resource consumption has changed. This can create a self-reinforcing death spiral: falling volume raises the allocated cost per unit, which raises the cost-plus price, which further reduces volume.
- Cost-plus pricing also fails to differentiate between products that consume large amounts of scarce constraint time and products that do not — two products with identical fully absorbed cost can have wildly different $T/CU$, yet cost-plus pricing would price them identically relative to cost, ignoring the fact that constraint time is the truly scarce resource driving system profit.

### The Throughput-Based Pricing Framework

**Step 1 — Establish the floor: Totally Variable Cost.**

No price should be accepted below TVC in ordinary circumstances, since any such sale destroys $T$ (negative contribution) rather than generating it.

**Step 2 — Rank by constraint consumption, not by cost.**

For products competing for the same constraint resource, price and product-mix decisions should be guided by each product's $T/CU$, not by its absorbed cost or its price in isolation. A high-priced product that consumes enormous constraint time can be less valuable to the system than a modestly priced product that consumes very little constraint time.

**Step 3 — Use market segmentation and elasticity, not cost, to justify differential pricing.**

Since OE does not vary with any single sale, the same product can be profitably priced very differently across different market segments (geography, channel, customer type, order timing) as long as each segment's price exceeds TVC and segments do not undermine each other (see special order and market segmentation considerations below).

**Step 4 — Evaluate price changes by their effect on Throughput, not on the price/cost ratio.**

$$\Delta NP \approx \Delta T = (\Delta \text{Price} \times \text{Volume Retained}) + \left[(\text{New Price} - \text{TVC}) \times \Delta \text{Volume}\right]$$

A price *increase* is favorable if the resulting $T$ gain from higher per-unit margin outweighs the $T$ lost from any volume decline; a price *decrease* is favorable if the resulting $T$ gain from added volume (particularly volume that uses idle capacity) outweighs the $T$ lost from lower margin on existing volume.

### Worked Example — Comparing Two Products by $T/CU$, Not List Price

| Product | Price | TVC | $T$/unit | Constraint Time/unit | $T/CU$ |
| --- | --- | --- | --- | --- | --- |
| A | $200 | $120 | $80 | 20 min | $4.00/min |
| B | $90 | $50 | $40 | 5 min | $8.00/min |

**Example**

- Product A appears more attractive on price and even on per-unit margin ($80 vs. $40).
- However, Product B generates **twice the Throughput per minute of scarce constraint time** ($8.00/min vs. $4.00/min).
- If constraint capacity is limited, prioritizing Product B's volume (and pricing/promoting accordingly) generates substantially more system Throughput per unit of the truly scarce resource — a conclusion a cost-plus or margin-percentage-based pricing view would not surface.

### Pricing and Market Segmentation

**Key Points**

- Because $T$ is calculated per transaction relative to TVC (not relative to a shared allocated cost), the same underlying product can carry different prices in different segments without requiring separate "cost" justifications for each — a direct extension of the special-order pricing logic (see: Accepting or Rejecting Special Orders).
- The key constraint on segmented pricing is not cost accounting but market **leakage risk**: if customers or channels in the higher-priced segment can access the lower price (arbitrage, resale, price transparency across regions), segmentation collapses and the lower price effectively becomes the market price for all volume, reducing total $T$ rather than increasing it.
- Effective segmentation typically requires a genuine differentiator between segments (geography, brand, bundling, timing, contract terms) sufficient to prevent this leakage. [Inference: leakage-prevention mechanisms are standard practical pricing-strategy concerns widely discussed alongside throughput-based segmentation, though they sit outside the throughput accounting formalism itself and depend on market-specific structural factors.]

### Diagram: Price/Volume Trade-off through the Throughput Lens

```mermaid
flowchart TD
    A["Proposed price change (svg_diagram)"] --> B{"Does volume change<br/>as a result?"}
    B -->|No volume change| C["ΔNP = ΔPrice × Volume<br/>(direct T impact)"]
    B -->|Volume changes| D{"Does the product/segment<br/>consume constraint capacity?"}
    D -->|No, idle capacity absorbs<br/>volume change| E["Evaluate ΔT from new<br/>volume at new price vs. TVC"]
    D -->|Yes, constraint-bound| F["Compute new T/CU<br/>vs. next-best alternative use<br/>of constraint time"]
    F --> G{"New T/CU still competitive<br/>for constraint allocation?"}
    G -->|Yes| E
    G -->|No| H["Price change likely reduces<br/>system Throughput — reconsider"]
    C --> I["Compare total ΔT to ΔOE<br/>(if any) → ΔNP"]
    E --> I
```

### Pricing at or near the Constraint's Capacity Ceiling

**Key Points**

- When the constraint is fully utilized, the pricing question shifts from "what price maximizes this product's volume" to "what price maximizes $T/CU$ across the entire product mix competing for that fixed capacity" — this may justify *raising* prices on constraint-heavy products even at the cost of some volume loss, since the freed constraint time can be redirected to higher-$T/CU$ alternatives.
- Conversely, for products or segments that do not touch the constraint (use only resources with protective or excess capacity), aggressive volume-driven pricing can be attractive even at thin per-unit margins, since almost any price above TVC contributes positively to $T$ with no competition for scarce capacity and typically minimal incremental OE.
- This produces a coherent, constraint-aware pricing portfolio: premium or volume-optimized pricing on constraint-light products, and $T/CU$-optimized (potentially higher) pricing on constraint-heavy products, rather than a single uniform margin-percentage policy applied across the whole catalog.

### Interaction with the Five Focusing Steps

**Key Points**

- Pricing decisions are a direct lever within Step 2 ("Exploit the constraint") — using price to steer demand and product mix toward the highest $T/CU$ use of scarce constraint capacity.
- For non-constraint-bound products, pricing decisions fall under Step 3 ("Subordinate everything else") — since these products' resources have no opportunity cost from displacement, pricing can be optimized purely for volume-driven $T$ maximization without constraint-allocation trade-offs.
- Sustained evidence that the market would absorb significantly higher volume at current or improved pricing if constraint capacity were larger feeds directly into Step 4 ("Elevate the constraint") — pricing analysis can quantify the potential $T$ upside of a capacity investment, strengthening its business case.

### Conclusion

Throughput-based pricing replaces cost-plus formulas anchored in allocated fixed overhead with a framework centered on Throughput per unit and, where constraint capacity is scarce, Throughput per unit of constraint time. Because Operating Expense is largely fixed and does not track individual pricing or volume decisions, small changes in price can have outsized effects on Net Profit, and products should be prioritized for pricing and promotional emphasis based on their $T/CU$ ranking rather than their absolute margin or their fully absorbed cost. This approach frequently justifies price structures — including differentiated segment pricing and premium pricing on high-constraint-consumption products — that a traditional cost-plus view would not surface or would actively discourage.

**Related Topics**

- Throughput per Constraint-Unit ($T/CU$) Ranking and Product Mix Optimization
- Accepting or Rejecting Special Orders
- Make versus Buy Decisions under Throughput Accounting
- The Five Focusing Steps: Exploit, Subordinate, and Elevate
- Market Segmentation and Price Leakage Risk
- Elasticity of Demand in Constraint-Based Decision Making
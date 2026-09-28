## Constructing a Throughput Based Financial Model


### Purpose and Scope

This capstone deliverable requires building a working financial model grounded in Throughput Accounting (T, I, OE) rather than traditional cost accounting, capable of evaluating specific management decisions — pricing, product mix, capital investment, and constraint-related trade-offs — by their true impact on organizational profitability, as distinct from their apparent impact on unit cost or local efficiency metrics.

**Key Points**

- A Throughput-based financial model must express every decision in terms of its effect on three measures — Throughput (T), Inventory (I), and Operating Expense (OE) — and derive Net Profit and Return on Investment from those three measures rather than from allocated unit costs.
- The model's core discipline is refusing to allocate fixed or semi-fixed costs to individual products or units, since such allocation is precisely the practice that produces the misleading "unit cost" figures responsible for misapplied local efficiency KPIs and flawed product-mix decisions.

### Foundational Definitions

$$T = \text{Sales Revenue} - \text{Totally Variable Cost (TVC)}$$



$$\text{Net Profit (NP)} = T - OE$$



$$\text{Return on Investment (ROI)} = \frac{T - OE}{I}$$



$$\text{Productivity} = \frac{T}{OE}$$



$$\text{Investment Turns} = \frac{T}{I}$$

| Measure | Definition | Key Distinction from Traditional Cost Accounting |
| --- | --- | --- |
| Throughput (T) | The rate at which the system generates money through sales, calculated as revenue minus totally variable cost | Excludes labor and overhead as variable costs unless they genuinely vary directly with each additional unit sold — most labor and overhead are treated as Operating Expense, not as a cost subtracted per unit |
| Inventory (I) | Money the system has invested in things it intends to sell, valued at totally variable cost only | Does not include allocated labor or overhead value-added, unlike traditional inventory valuation under absorption costing |
| Operating Expense (OE) | All money the system spends to turn Inventory into Throughput | Treated as a single period cost rather than allocated per unit or per product line |

**Key Points**

- Totally Variable Cost (TVC) is defined narrowly — it includes only costs that vary strictly with each additional unit produced or sold (raw materials, per-unit sales commissions, per-unit shipping), explicitly excluding direct labor in most modern manufacturing and service contexts, since labor cost typically does not vary in the short run with one additional unit produced.
- This narrow definition of TVC is the single most consequential modeling choice distinguishing a Throughput-based model from a traditional cost-accounting model, since it is precisely the reallocation of labor and overhead from "cost per unit" into a period-based Operating Expense that eliminates the distortions caused by cost allocation.

### Model Architecture

```mermaid
flowchart TD
    A[Input: Sales price and volume by product/SKU] --> B[Input: Totally Variable Cost per unit by product/SKU]
    B --> C[Calculate Throughput per unit: Price minus TVC]
    C --> D[Calculate Total Throughput: sum of Throughput per unit times volume, across all products]
    E[Input: Period Operating Expense - all labor, overhead, fixed costs] --> F[Calculate Net Profit: Total Throughput minus OE]
    D --> F
    G[Input: Investment/Inventory tied up in the system] --> H[Calculate ROI: Net Profit divided by Investment]
    F --> H
    F --> I[Decision layer: evaluate proposed changes against Net Profit and ROI impact]
    H --> I
```

**Key Points**

- The model should be structured with Throughput calculated at the individual product or order level first, then aggregated to the system-wide Total Throughput figure, since decisions about individual products (accept/reject an order, change a price) require Throughput-per-unit granularity while overall profitability requires the aggregated figure.
- Operating Expense should be modeled as a single pool at the system or facility level rather than allocated across products, reflecting the Throughput Accounting principle that OE is incurred to run the system as a whole, not to produce any specific unit.

### Incorporating the Constraint Explicitly

A Throughput-based model becomes genuinely decision-useful, rather than merely a relabeled income statement, once it explicitly incorporates the system's constraint into product-mix and pricing decisions.

$$\text{Throughput per Constraint Unit} = \frac{\text{Throughput per Unit of Product}}{\text{Constraint Time Required per Unit of Product}}$$

| Product | Selling Price | TVC per Unit | Throughput per Unit | Constraint Minutes per Unit | Throughput per Constraint Minute |
| --- | --- | --- | --- | --- | --- |
| Product A | $100 | $40 | $60 | 10 | $6.00 |
| Product B | $150 | $90 | $60 | 5 | $12.00 |
| Product C | $80 | $20 | $60 | 15 | $4.00 |

**Key Points**

- All three illustrative products above show identical Throughput per unit ($60), which would suggest indifference between them under a naive per-unit view — but ranking by Throughput per constraint minute reveals Product B as by far the most attractive use of scarce constraint capacity, and Product C as the least attractive, despite identical per-unit Throughput.
- This ranking-by-constraint-unit calculation is the specific mechanism by which a Throughput-based model corrects the classic product-mix error that a traditional unit-cost or unit-margin model would miss entirely, since unit cost or unit margin alone contains no information about how much of the scarce constraint resource each product consumes.
- When the constraint is not fully loaded (demand does not exceed available constraint capacity), this ranking calculation is unnecessary for mix decisions — it becomes decision-relevant specifically when constraint capacity is the binding limitation on total output.

### Evaluating Specific Decision Types Within the Model

| Decision Type | Throughput-Based Evaluation Approach |
| --- | --- |
| Accept a special/discounted order | Compare the order's Throughput contribution (price minus TVC) against zero, not against fully-allocated unit cost; accept if positive Throughput results and sufficient non-constraint or constraint capacity exists, since OE is treated as already committed |
| Add or drop a product line | Evaluate the change in Total Throughput against the change in Operating Expense the line uniquely causes (avoidable OE), not against an allocated share of fixed overhead the line does not actually cause |
| Capital investment (Elevate step) | Evaluate using $\Delta T - \Delta OE$ against required Investment $I$, expressed as $\Delta ROI$, rather than payback period based on unit-cost savings alone |
| Pricing decision | Model price elasticity's effect on Total Throughput directly (volume × Throughput per unit), rather than pricing to a fixed markup over allocated unit cost |
| Outsourcing a process step | Compare the cost of outsourcing (added TVC or OE) against the Throughput gained by freeing constraint capacity for higher-Throughput-per-constraint-unit products, not merely against the step's allocated internal cost |

**Key Points**

- The "accept a special order" evaluation directly illustrates why traditional cost accounting frequently produces wrong decisions: a fully-allocated unit cost that appears higher than a proposed discounted price would lead to rejecting an order that, viewed correctly through Throughput and available capacity, would actually increase Net Profit.
- Because OE is modeled as a single, largely fixed period pool rather than allocated per unit, most incremental decisions (accepting an order within existing capacity, running an additional shift only if it requires no new fixed OE) can be evaluated purely on their Throughput contribution.

### Common Modeling Pitfalls to Avoid

**Key Points**

- Reintroducing cost allocation "for comparison purposes" (e.g., calculating and displaying a fully-allocated unit cost alongside the Throughput figures) risks reintroducing the same misapplied local efficiency and product-mix distortions the model is built to avoid, since decision-makers may unconsciously revert to the allocated figure when it is present.
- Treating direct labor as a variable cost (subtracted per unit to calculate Throughput) rather than as Operating Expense is a common modeling error, particularly in contexts where labor cost does not actually scale with each incremental unit — this single choice can silently reintroduce cost-world logic into an otherwise correctly structured model.
- Failing to identify and explicitly model the system's constraint means the model can calculate Net Profit and ROI correctly at the aggregate level, but cannot correctly answer product-mix or capacity-allocation questions, which specifically require the Throughput-per-constraint-unit calculation.
- Static, one-time model construction without a mechanism to re-identify the constraint as it shifts (per the Five Focusing Steps' Repeat stage) will produce increasingly inaccurate product-mix rankings as the true constraint moves elsewhere in the system.

### Illustrative Output Structure

| Model Output Section | Content |
| --- | --- |
| Product-level Throughput table | Price, TVC, Throughput per unit, constraint consumption per unit, Throughput per constraint unit — ranked |
| System-level summary | Total Throughput, Operating Expense, Net Profit, Investment, ROI, Productivity, Investment Turns |
| Decision scenarios | Side-by-side comparison of Net Profit and ROI under current state versus a proposed decision (new order, product mix change, capital investment) |
| Sensitivity section | Net Profit and ROI recalculated under varying constraint-capacity assumptions, illustrating how rankings shift if the constraint changes |

### Conclusion

Constructing a genuinely Throughput-based financial model requires more than relabeling a traditional income statement with T, I, and OE terminology — it requires strictly excluding allocated fixed costs from per-unit calculations, correctly classifying labor and overhead as period Operating Expense rather than variable cost, and explicitly incorporating the system's identified constraint through a Throughput-per-constraint-unit ranking mechanism, since this last element is specifically what allows the model to answer product-mix, pricing, and capital-investment questions correctly where a traditional unit-cost model would systematically mislead decision-makers.

**Related Topics**

- Thomas Corbett and Throughput Accounting literature
- Misapplied local efficiency KPIs and cost-world versus throughput-world thinking
- Designing a full Five Focusing Steps implementation plan
- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, Repeat
- Manufacturing turnarounds using the Five Focusing Steps
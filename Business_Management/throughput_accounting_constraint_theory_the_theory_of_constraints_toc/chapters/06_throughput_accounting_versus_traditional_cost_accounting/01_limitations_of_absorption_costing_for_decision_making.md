## Limitations of Absorption Costing for Decision Making


### Overview

Absorption Costing (also called Full Costing) is the traditional cost accounting method that allocates all manufacturing costs — direct materials, direct labor, variable overhead, and fixed manufacturing overhead — to individual units of product. While required for external financial reporting under GAAP and IFRS, Throughput Accounting theory holds that Absorption Costing systematically produces misleading signals when used for internal operational and strategic decision-making, particularly in environments constrained by a bottleneck resource.

### Key Points

- Absorption Costing allocates fixed overhead per unit, creating an illusion that overhead cost varies with volume
- Cost allocation depends on arbitrary allocation bases (machine hours, labor hours, units produced), which can distort product-level profitability
- It encourages overproduction to "absorb" fixed costs, inflating reported profit through inventory buildup
- It obscures the true financial impact of decisions involving a system constraint (bottleneck)
- It treats direct labor as a variable cost, which is often untrue in modern, largely automated or salaried manufacturing environments

### Structural Mechanics of the Distortion

#### Fixed Cost Allocation

Under Absorption Costing, fixed manufacturing overhead (rent, depreciation, supervisory salaries) is divided across the units produced in a period:

$$\text{Overhead per Unit} = \frac{\text{Total Fixed Manufacturing Overhead}}{\text{Units Produced}}$$

Because the denominator changes with production volume, the same fixed-cost pool produces a *different* "cost per unit" figure depending on how much was manufactured — even though nothing about the actual cash outflow changed. This creates the central distortion Throughput Accounting rejects: it makes a genuinely fixed, period-based expense appear to behave like a variable, per-unit expense.

#### Example: Volume Effect on Reported Unit Cost

A plant has $100,000 in fixed manufacturing overhead per month.

| Units Produced | Overhead per Unit |
| --- | --- |
| 10,000 | $10.00 |
| 20,000 | $5.00 |
| 50,000 | $2.00 |

Nothing in the plant's actual cash spending changed across these three scenarios, yet the reported "cost" of each unit swings by 5x. A manager reviewing per-unit cost reports could conclude the product became more profitable simply because more units were made — regardless of whether those units could actually be sold.

### The Overproduction Incentive

Because unsold units carry their allocated fixed overhead onto the balance sheet as inventory (an asset) rather than expensing it immediately on the income statement, Absorption Costing allows reported net income to rise purely by producing more inventory than is sold in a period.

$$\text{Net Income (Absorption)} = \text{Net Income (Variable Costing)} + (\text{Units Produced} - \text{Units Sold}) \times \text{Fixed OH per Unit}$$

This creates a direct financial incentive for plant managers to keep every resource running at maximum local efficiency, producing excess inventory ahead of actual demand — precisely the behavior Throughput Accounting identifies as destructive to overall system flow and cash position, since that inventory ties up capital and floor space without generating Throughput (a sale).

### Misleading Product Profitability Rankings

Absorption Costing typically allocates overhead using a base such as direct labor hours or machine hours. Products that consume less of the allocation base appear artificially more profitable, and vice versa, regardless of their actual impact on the constraint resource or their true contribution margin.

#### Example: Allocation Base Distortion

Two products share a factory with $50,000 in monthly overhead, allocated by labor hours.

|  | Product A | Product B |
| --- | --- | --- |
| Sales Price | $100 | $120 |
| Raw Material (TVC) | $40 | $40 |
| Labor Hours per Unit | 0.5 | 2.0 |
| Allocated Overhead (at $20/labor-hr)* | $10 | $40 |
| Reported "Full Cost" | $50 | $80 |
| Reported "Profit" per Unit | $50 | $40 |

*Allocation rate derived from total overhead ÷ total labor hours in the period.

Absorption Costing reports Product A as more profitable per unit ($50 vs $40). But using the Throughput Accounting lens, Throughput per unit ($T = \text{Sales Price} - TVC$) is $60 for A and $80 for B. If Product B consumes proportionally less time on the actual constraint resource than its labor-hour allocation suggests, Absorption Costing's ranking can directly reverse the correct production priority — leading management to favor the less profitable product.

### Distortion in Make-or-Buy and Discontinuation Decisions

Absorption Costing includes allocated fixed overhead in the "full cost" of a product or component. This creates two classic decision-making errors:

1. **False discontinuation signals**: A product line showing an accounting loss under Absorption Costing (because it "absorbs" a share of fixed overhead) may actually be generating positive Throughput. Discontinuing it removes that Throughput contribution while the underlying fixed costs — which were never actually caused by that product — remain unchanged, worsening total profitability.
2. **False make-or-buy signals**: Comparing an outside supplier's quote against the internally allocated "full cost" (which includes fixed overhead the company will keep paying regardless) can make outsourcing appear cheaper than it truly is, since the fixed overhead does not disappear when production is moved externally.

### Obscuring the Constraint

Perhaps the most significant limitation from a Throughput Accounting perspective: Absorption Costing has no mechanism to represent the existence of a system constraint (bottleneck). It treats every resource-hour and every product's cost structure independently, with no signal indicating that time on the constraint resource is categorically more valuable than time on a non-constraint resource.

$$\text{Value of one hour on the constraint} = \frac{\sum T_i}{\text{Constraint hours available}}$$

Absorption Costing's uniform overhead-absorption logic cannot express this — a labor-hour on an idle, non-constraint machine is treated identically to a labor-hour on the fully-loaded bottleneck, even though losing an hour on the constraint destroys system Throughput while losing an hour elsewhere typically costs nothing.

### Diagram: Divergent Signals from the Same Data

```mermaid
flowchart TD
    RAW[Raw Cost & Production Data] --> AC[Absorption Costing Engine]
    RAW --> TA[Throughput Accounting Engine]

    AC --> AC1["Per-Unit Full Cost
    (fixed OH allocated)"]
    AC1 --> AC2["Product Profitability
    Ranking A"]
    AC1 --> AC3["Overproduction
    Incentive"]

    TA --> TA1["T, I, OE
    (no allocation)"]
    TA1 --> TA2["Product Profitability
    Ranking B (by T/constraint-min)"]
    TA1 --> TA3["Produce only
    to Drum pace"]

    AC2 -. "may contradict" .-> TA2
```

### Summary Comparison

| Decision Context | Absorption Costing Signal | Risk Introduced |
| --- | --- | --- |
| Product mix prioritization | Ranks by allocated "full cost" margin | Can favor low-Throughput, low-constraint-load products |
| Production volume | More output lowers unit cost, raises reported profit | Encourages overproduction and excess inventory |
| Discontinuation | Loss-making products flagged by allocated overhead | May cut products that were covering real fixed costs |
| Make-or-buy | Compares external quote to internally allocated cost | Can favor outsourcing that doesn't reduce actual spending |
| Constraint management | No representation of constraint resource value | Cannot guide correct exploitation of the bottleneck |

[Inference] The severity of these distortions is proportional to the ratio of allocated fixed overhead to variable cost in a given industry; capital-intensive or highly automated operations (where fixed overhead is a large share of total cost) are generally described in Throughput Accounting literature as most susceptible to Absorption Costing's decision-making distortions, though the exact magnitude varies by specific cost structure and is not a fixed, universally quoted figure.

**Related Topics**

- Throughput, Inventory, and Operating Expense (T, I, OE) — Core Definitions
- Variable Costing versus Absorption Costing
- Product Mix Optimization by Throughput per Constraint-Minute
- The Five Focusing Steps of Constraint Management
- Cost-Volume-Profit Analysis under Traditional Cost Accounting
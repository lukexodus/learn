## Absorption vs Variable Costing

### Overview

Absorption costing and variable costing are two distinct methods for determining how much of an organization's fixed manufacturing or service-delivery overhead is included in the cost of a unit of output, directly extending the overhead allocation mechanics from Item "Overhead, Cost Pools, and Allocation Bases" into a specific methodological choice with material consequences for reported unit cost and, by extension, TCO comparisons that rely on a system's or product's "cost per unit."

### Definitions

**Absorption Costing** (also called full costing): A costing method in which all manufacturing or service-delivery costs — both variable and fixed — are assigned to (absorbed into) the cost of each unit produced. Fixed overhead is allocated across units using an allocation base, consistent with the mechanics described in Item "Overhead, Cost Pools, and Allocation Bases."

**Variable Costing** (also called direct or marginal costing): A costing method in which only variable production/delivery costs are assigned to each unit's cost. Fixed overhead is treated as a period expense, recognized in full during the period incurred rather than allocated across units.

### Cost Treatment Comparison

| Cost Component | Absorption Costing | Variable Costing |
| --- | --- | --- |
| Direct materials/inputs | Included in unit cost | Included in unit cost |
| Direct labor | Included in unit cost | Included in unit cost |
| Variable overhead | Included in unit cost | Included in unit cost |
| Fixed overhead | Included in unit cost (allocated per unit) | Excluded from unit cost; expensed in full as a period cost |

### Formula Comparison

**Absorption Costing Unit Cost**:

$$\text{Unit Cost}_{\text{absorption}} = \text{Variable Cost per Unit} + \frac{\text{Total Fixed Overhead}}{\text{Units Produced}}$$

**Variable Costing Unit Cost**:

$$\text{Unit Cost}_{\text{variable}} = \text{Variable Cost per Unit}$$

Fixed overhead is instead expensed separately in full for the period, regardless of units produced:

$$\text{Period Expense}_{\text{variable}} = \text{Total Fixed Overhead (expensed once, not per unit)}$$

### Why the Distinction Matters

#### 1. Unit Cost Sensitivity to Production Volume (Absorption Only)

Under absorption costing, per-unit cost changes with production volume even when nothing about the underlying process has changed, because fixed overhead is spread across a variable denominator. This directly parallels the economies-of-scale mechanic described in Item "Economies of Scale and Scope," but here it is an *accounting artifact of the costing method chosen*, not necessarily a true change in the organization's underlying cost structure.

$$\text{As Units Produced} \uparrow, \quad \text{Absorption Unit Cost} \downarrow \text{ (holding fixed overhead constant)}$$

Under variable costing, per-unit cost remains constant regardless of volume, since fixed overhead is never allocated per unit at all.

#### 2. Risk of Misleading Make-or-Buy Comparisons

A common and material error: comparing an in-house "make" option's absorption-costed unit cost (which includes an allocated share of existing fixed overhead) against a vendor's quoted per-unit "buy" price (which reflects the vendor's own marginal pricing, not the organization's fixed cost structure). This is functionally the same category of error introduced in Item "Avoidable vs Unavoidable Costs": an absorption-costed unit price often includes unavoidable fixed overhead that would persist regardless of the make-or-buy decision, making the comparison biased against the "buy" option if not corrected.

**Correct practice for make-or-buy decisions**: Use variable (or clearly identified incremental) cost for the "make" option's comparison basis, since fixed overhead that continues regardless of the decision is not a relevant cost per the framework established in Item "Relevant vs Irrelevant Costs."

#### 3. Reported Profitability Differences at Different Inventory Levels

[Unverified] Under standard accounting treatment, absorption costing can defer some fixed overhead into inventory value when production exceeds sales in a period, while variable costing expenses all fixed overhead immediately regardless of inventory changes — this can cause reported period profitability to differ between the two methods even with identical underlying costs and sales; the specific accounting mechanics depend on applicable standards and are generally most relevant to manufacturing inventory contexts rather than most technology/service TCO scenarios.

### Illustrative Numerical Example

An organization is evaluating the "cost per transaction" of an in-house-processed transaction against a vendor's quoted $2.00/transaction fee. The in-house system has $50,000/year in fixed infrastructure and licensing costs (unavoidable regardless of transaction volume) and $0.50/transaction in variable processing cost.

| Transactions/Year | Absorption Cost/Transaction | Variable Cost/Transaction |
| --- | --- | --- |
| 50,000 | $0.50 + ($50,000 / 50,000) = $1.50 | $0.50 |
| 100,000 | $0.50 + ($50,000 / 100,000) = $1.00 | $0.50 |
| 200,000 | $0.50 + ($50,000 / 200,000) = $0.75 | $0.50 |

At 50,000 transactions/year, absorption costing ($1.50/transaction) appears cheaper than the vendor's $2.00/transaction quote — but if the $50,000 fixed cost is unavoidable regardless of whether the organization keeps processing in-house or switches to the vendor (e.g., it's a shared platform license also used for other purposes), the *relevant* comparison is the variable cost ($0.50/transaction) against the vendor's $2.00/transaction, a much larger gap favoring the in-house option — or, if the fixed cost *would* actually be eliminated by switching, the full absorption cost is the correct comparison. The correct choice depends entirely on applying the avoidability test from Item "Avoidable vs Unavoidable Costs" to the $50,000 fixed component.

### Illustrative Diagram: Absorption vs. Variable Costing Decision Impact (svg_diagram)

```mermaid
flowchart TD
    A[Cost per Unit Needed for Make-or-Buy Comparison] --> B{Is fixed overhead avoidable if make option is dropped?}
    B -->|Yes: overhead disappears if discontinued| C[Use Absorption Cost per Unit for Comparison]
    B -->|No: overhead persists regardless of decision| D[Use Variable Cost per Unit for Comparison]
    D --> E[Compare Variable Cost vs Vendor Quoted Price]
    C --> F[Compare Full Absorption Cost vs Vendor Quoted Price]
    E --> G[Decision Reflects True Incremental Economics]
    F --> G
```

**Key Points**

- Absorption costing includes fixed overhead in unit cost via allocation; variable costing excludes fixed overhead from unit cost, treating it as a period expense
- Absorption unit cost changes with production volume as an accounting artifact, even when the underlying cost structure is unchanged, since fixed overhead is spread across a variable denominator
- Comparing an absorption-costed "make" unit cost against a vendor's marginal "buy" price is a common make-or-buy error when the underlying fixed overhead is actually unavoidable regardless of the decision
- The correct costing basis for a make-or-buy comparison depends on applying the avoidability test to the fixed overhead component, not on which costing method is conventionally used for financial reporting

**Related Topics**

- Overhead, Cost Pools, and Allocation Bases
- Avoidable vs Unavoidable Costs
- Relevant vs Irrelevant Costs
- Economies of Scale and Scope
- Fixed, Variable, and Semi Variable Costs
- Make-or-Buy Decision Frameworks
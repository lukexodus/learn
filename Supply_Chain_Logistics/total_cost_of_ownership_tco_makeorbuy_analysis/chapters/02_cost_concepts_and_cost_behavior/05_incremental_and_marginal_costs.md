## Incremental and Marginal Costs

### Overview

Incremental and marginal cost analysis isolates the cost impact of a specific decision or unit change, deliberately excluding costs that remain unaffected by that decision. This is the core analytical technique that operationalizes the sunk-cost exclusion principle (Item "Sunk Costs and the Sunk Cost Fallacy") and the marginal-vs-fully-loaded distinction for indirect costs (Item "Direct vs Indirect Costs") into a single forward-looking comparison method.

### Definitions

**Marginal Cost**: The cost of producing or consuming one additional unit of output, usage, or capacity.

$$MC = \frac{\Delta \text{Total Cost}}{\Delta Q}$$

Where $\Delta \text{Total Cost}$ is the change in total cost and $\Delta Q$ is the change in quantity (typically one unit).

**Incremental Cost**: The total additional cost caused by a specific decision, project, or discrete change in scope — a broader concept than marginal cost, which applies specifically to per-unit changes. Incremental cost can refer to a lump change (e.g., adding a new module to a system) rather than strictly one additional unit.

**Relationship**: Marginal cost is a special case of incremental cost where the increment in question is exactly one unit of output. In practice, "incremental cost" is used for discrete decisions (add a feature, onboard a new department) while "marginal cost" is used for continuous or per-unit scaling (each additional GB stored, each additional API call).

### Why This Matters for TCO and Make-or-Buy Analysis

A correctly scoped TCO comparison should generally evaluate the **incremental cost caused by each option**, not the fully-loaded cost of resources that exist and would be incurred regardless of the decision. This directly parallels the sunk-cost exclusion principle: a cost that does not change based on the decision made should not influence the comparison.

$$\text{Incremental Cost of Option} = \text{Total Cost With Option} - \text{Total Cost Without Option}$$

### Marginal Cost in Consumption-Based Pricing

Marginal cost analysis is especially relevant for variable and semi-variable cost structures (Item "Fixed, Variable, and Semi Variable Costs"), where the cost of each additional unit of usage must be understood to forecast TCO at different volume levels.

**Example structure — cloud storage service**:

- First 100 GB: included in base fee (marginal cost = $0 within this range)
- 101–500 GB: $0.02/GB (marginal cost = $0.02 per additional GB)
- 501+ GB: $0.015/GB (marginal cost drops due to volume discount tier)

This tiered marginal cost structure means the *average* cost per GB is not constant, and a TCO model projecting future storage growth must apply the correct marginal rate at each volume tier rather than a single blended average rate.

### Incremental Cost in Discrete Decisions

For discrete make-or-buy or scope decisions, incremental cost analysis asks: "what changes in total organizational cost if this specific option is chosen, holding everything else constant?"

**Decision-relevant costs** (included in incremental analysis):

- New costs that only arise if the option is chosen
- Costs that increase due to the option (e.g., additional support staff needed)
- Costs that are avoided if the option is chosen (treated as negative increments, or cost savings)

**Decision-irrelevant costs** (excluded from incremental analysis):

- Sunk costs (identical regardless of option)
- Costs that would be incurred identically under any option, including doing nothing
- Fully-loaded allocations of shared indirect costs that would exist with or without this specific decision

### Comparative Table: Marginal vs. Incremental vs. Fully-Loaded Cost

| Concept | Scope | Typical Use |
| --- | --- | --- |
| Marginal Cost | Cost of one additional unit | Usage-based pricing forecasts, capacity planning |
| Incremental Cost | Total cost change caused by a discrete decision | Make-or-buy comparisons, project scope decisions |
| Fully-Loaded Cost | Total cost including proportional share of all shared/indirect resources | Departmental budgeting, cost recovery/chargeback models |

### Illustrative Diagram: Incremental Cost Isolation (svg_diagram)

```mermaid
flowchart TD
    A[Baseline Organizational Cost: current state] --> B{Decision: Adopt New Option?}
    B -->|No| A
    B -->|Yes| C[Total Cost With Option]
    C --> D[Incremental Cost = Total With Option minus Baseline]
    D --> E{Cost Component Type}
    E --> F[New cost only if option chosen: Include]
    E --> G[Cost avoided if option chosen: Include as negative increment]
    E --> H[Sunk cost, identical regardless: Exclude]
    E --> I[Shared indirect cost unaffected by decision: Exclude]
```

### Practical Application to Volume Forecasting

When TCO models must project costs across a growth horizon (e.g., increasing user count or data volume over 3–5 years), marginal cost — not average historical cost — should be applied to each incremental unit of projected growth, particularly when the underlying pricing structure is tiered.

$$\text{Total Projected Cost} = \sum_{\text{tier}} (MC_{\text{tier}} \times Q_{\text{tier}})$$

**Example**

An organization is deciding whether to add a records-retention module to an existing document management system (buy an add-on) or build the equivalent functionality in-house.

- **Incremental cost of buying the add-on**: the add-on license fee plus configuration effort — this is the full incremental cost, since none of it would be incurred without this decision.
- **Incremental cost of building in-house**: only the *additional* developer time, testing, and infrastructure required specifically for this module — not a proportional share of the existing system's total development cost, since that cost was already incurred (sunk) and is identical whether or not the new module is built.
- If the existing system runs on shared infrastructure with spare capacity, the marginal infrastructure cost of the new module may be near zero, whereas building the same module as a standalone system would carry its own full infrastructure cost — the correct comparison isolates these incremental differences rather than comparing fully-loaded totals.

**Key Points**

- Marginal cost is the cost of one additional unit; incremental cost is the total cost change caused by a discrete decision — marginal cost is a special case of incremental cost
- TCO and make-or-buy comparisons should generally use incremental cost, excluding costs unaffected by the decision (paralleling sunk-cost exclusion)
- Tiered or non-linear pricing structures require applying the correct marginal rate at each volume tier rather than a single average rate
- Fully-loaded cost serves a different purpose (departmental budgeting, chargeback) than incremental cost (decision-making) and the two should not be conflated

**Related Topics**

- Sunk Costs and the Sunk Cost Fallacy
- Direct vs Indirect Costs
- Fixed, Variable, and Semi Variable Costs
- Tiered and Volume-Discount Pricing Models in Cloud TCO
- Differential (Relevant) Cost Analysis Techniques
- Break-Even Analysis Using Fixed and Variable Cost Components
## Normalizing Alternatives for Fair Comparison

### Definition and Purpose

Normalization, in the context of Total Cost of Ownership (TCO) analysis, is the set of adjustments applied to competing alternatives so that their cost figures are placed on a genuinely comparable basis before being ranked or decided upon. Without normalization, a TCO comparison can appear rigorous while actually comparing mismatched scopes, timeframes, currencies, or units — producing a confident but invalid conclusion. Normalization is not a single step but a cross-cutting discipline applied throughout model construction, particularly critical in make-or-buy analysis where the alternatives (internal production vs. external vendor, Option A vs. Option B) often differ structurally in how their costs are packaged, timed, and reported.

The central risk normalization addresses: two alternatives can have identical "true" economic cost, yet appear different in a TCO model purely due to inconsistent treatment — not because one option is actually cheaper.

### Dimensions Requiring Normalization

#### 1. Scope Normalization

Ensures each alternative's cost figure reflects the same functional scope of work or deliverable.

- **Common failure**: a vendor's quoted price excludes installation, training, or ongoing support (billed separately or bundled elsewhere), while an internal "make" estimate implicitly includes these, making the vendor option look artificially cheaper
- **Correction**: build a scope checklist covering every activity required to deliver equivalent functional capability, and verify each alternative's cost figure against the same checklist (this checklist should align directly with the organization's cost element list, ensuring both alternatives are populated against an identical schema)

#### 2. Time Horizon Normalization

Ensures all alternatives are evaluated over the same period.

- **Common failure**: Option A is quoted with a 3-year contract term while Option B is evaluated over a 5-year asset life, making direct total comparison meaningless
- **Correction**: define a single analysis horizon for all alternatives; for options with differing natural lifespans (e.g., a leased asset with a 3-year term vs. a purchased asset with a 10-year useful life), either extend the shorter option with a renewal/replacement assumption or annualize all costs to a common per-year basis

#### 3. Time Value of Money Normalization

Ensures cash flows occurring at different points in time are placed on equivalent economic footing.

- **Common failure**: comparing an alternative with cost concentrated upfront (capital purchase) against one with cost spread evenly over time (subscription/lease) using undiscounted nominal totals, which ignores the financial cost of paying earlier
- **Correction**: apply a consistent discount rate to all alternatives and compare on a present value basis:

$$PV = \sum_{t=0}^{n} \frac{C_t}{(1+r)^t}$$

Using the same $r$ (discount rate) and $n$ (horizon) across every alternative is essential — varying the discount rate between options to reflect perceived risk differences is a legitimate technique in some frameworks, but must be applied deliberately and disclosed, not left as an inconsistency.

#### 4. Volume/Unit Basis Normalization

Ensures costs are expressed per equivalent unit of output or consumption.

- **Common failure**: comparing a per-unit manufacturing cost (make) against a total contract price (buy) without dividing by the same production volume
- **Correction**: express all alternatives on a common unit basis, such as cost per unit produced, cost per transaction, or cost per employee-year, in addition to (not instead of) the total cost figure

#### 5. Currency and Inflation Normalization

Ensures monetary values are expressed consistently.

- **Common failure**: mixing nominal (inflated future) dollars for one alternative with real (constant) dollars for another, or comparing costs quoted in different currencies without a consistent exchange rate assumption
- **Correction**: fix a single currency and a single treatment (nominal or real) for the entire model, and apply any currency conversion using a documented, consistent rate and date

#### 6. Risk and Contingency Normalization

Ensures that the treatment of uncertainty is applied evenhandedly.

- **Common failure**: adding a contingency/risk buffer to the internal "make" estimate (reflecting known execution risk) while taking a vendor's fixed-price quote at face value without considering the vendor's own risk of scope creep, change orders, or price escalation clauses
- **Correction**: apply a consistent risk-adjustment methodology to both alternatives, informed by each option's actual contractual risk allocation (e.g., who bears the cost of unforeseen circumstances under each option's contract terms)

**Key Points**

- Normalization failures are typically invisible in the model's arithmetic — the formulas can be entirely correct while the inputs being compared are not equivalent.
- The burden of normalization is asymmetric: a vendor's marketing quote is optimized to look complete and low, while an internal cost estimate is often built by engineers or operations staff seeking to be thorough, creating a structural bias toward the "buy" option unless explicitly corrected.
- Every normalization adjustment should be documented in the assumption register together with its rationale, since these adjustments are common points of stakeholder challenge.

### Normalization Checklist Structure

A practical normalization checklist applied to every alternative before final comparison:

| Dimension | Question to Verify |
| --- | --- |
| Scope | Does this alternative's cost include the same functional deliverables as all others? |
| Horizon | Is this alternative evaluated over the same time period as all others? |
| Timing/PV | Has this alternative's cash flow been discounted using the same rate and base year? |
| Volume basis | Is this alternative's cost expressed per the same unit of output? |
| Currency/Inflation | Is this alternative in the same currency and nominal/real basis? |
| Risk treatment | Has this alternative received an equivalent, contract-appropriate risk adjustment? |
| Hidden costs | Have indirect/hidden costs (transition, training, opportunity cost) been applied symmetrically? |

**Example**

A company comparing an in-house software development team ("make") against a Software-as-a-Service subscription ("buy") over a 5-year horizon might initially see:

- Make (raw): $1,200,000 (developer salaries only)
- Buy (raw): $900,000 (subscription fees only)

Before normalization, "buy" appears cheaper. Applying the normalization checklist reveals:

- Make is missing: infrastructure hosting cost (+$150,000), internal IT support overhead (+$80,000), and does not need to account for a data migration cost since the system is already internal
- Buy is missing: data migration cost (+$60,000), staff training on the new system (+$40,000), internal vendor management labor (+$50,000), and a contract escalation clause increasing fees 5%/year, which compounds to a materially higher 5-year total than the flat headline price implies

After normalization:

- Make (normalized): $1,430,000
- Buy (normalized): $1,050,000 + escalation impact ≈ $1,205,000

The conclusion (buy remains cheaper) may not change, but the *margin* narrows substantially — which matters for how much confidence the decision-maker should place in the recommendation and how sensitive it may be to further assumption refinement.

### Normalization Workflow

```mermaid
flowchart TD
    A[Raw Cost Figures per Alternative] --> B{Scope Check}
    B -->|Mismatch found| B1[Add missing cost elements to underscoped alternative]
    B -->|Aligned| C{Horizon Check}
    B1 --> C
    C -->|Mismatch found| C1[Extend or annualize to common horizon]
    C -->|Aligned| D{Time Value Check}
    C1 --> D
    D -->|Undiscounted mix| D1[Apply consistent discount rate to all]
    D -->|Aligned| E{Unit Basis Check}
    D1 --> E
    E -->|Mismatch found| E1[Convert to common per-unit basis]
    E -->|Aligned| F{Currency/Inflation Check}
    E1 --> F
    F -->|Mismatch found| F1[Convert to single currency/basis]
    F -->|Aligned| G{Risk Treatment Check}
    F1 --> G
    G -->|Asymmetric| G1[Apply equivalent risk adjustment methodology]
    G -->|Aligned| H[Normalized, Comparable TCO Figures]
    G1 --> H
```

### Special Considerations for Make-or-Buy Analysis

Normalization in make-or-buy decisions carries a specific additional concern: **allocated vs. avoidable cost**. Internal ("make") costs often include allocated overhead (e.g., a share of factory floor depreciation or corporate IT costs) that would continue to be incurred by the organization *regardless* of the make-or-buy decision, because the resource is shared across other activities. Including such non-avoidable allocated costs in the "make" total can unfairly penalize the internal option relative to "buy," since outsourcing would not actually eliminate that cost from the organization's books.

- **Correction principle**: for decision-relevant TCO comparisons, isolate and separately report **avoidable costs** (costs that would genuinely disappear if the activity were outsourced) from **non-avoidable allocated costs** (costs that persist regardless of the decision), and base the primary comparison on avoidable costs while disclosing allocated costs as a secondary consideration.

[Inference] The appropriate treatment of allocated overhead in make-or-buy analysis is a matter of some methodological debate in management accounting; some frameworks argue allocated costs should always be excluded from the decision-relevant comparison, while others argue a fully-loaded cost view is necessary for long-term strategic accuracy. The choice should be made deliberately and disclosed rather than left as an implicit default.

### Common Normalization Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Comparing vendor list price to internal fully-loaded cost | Systematically favors "buy" |
| Ignoring vendor contract escalation clauses | Understates long-term "buy" cost |
| Applying contingency to "make" only | Systematically favors "buy" |
| Mismatched time horizons | Invalidates total cost comparison entirely |
| Failing to isolate avoidable vs. non-avoidable overhead | Penalizes "make" with costs that wouldn't actually disappear |
| Comparing nominal vendor quote to discounted internal cash flow | Introduces an unstated time-value bias |

**Related Topics**

- Building the Cost Element List
- Model Architecture and Structure
- Documenting Assumptions
- Time Value of Money and Discounting in TCO Models
- Direct vs. Indirect Cost Allocation Methods
- Make-or-Buy Decision Matrix Construction
- Sensitivity Analysis and Scenario Modeling
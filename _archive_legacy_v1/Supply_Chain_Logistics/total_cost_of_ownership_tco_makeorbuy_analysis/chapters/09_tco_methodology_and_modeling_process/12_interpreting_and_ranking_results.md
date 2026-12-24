## Interpreting and Ranking Results

### Definition and Purpose

Interpreting and ranking results is the final analytical stage of the Total Cost of Ownership (TCO) modeling process, in which the validated, normalized cost outputs produced by the model are translated into a defensible ordering of alternatives and a clear recommendation. This stage is distinct from model construction, validation, and scenario design in that its primary concern is not computational accuracy but **decision-relevant interpretation**: determining which differences in TCO output are meaningful enough to drive a decision, and which fall within a margin of uncertainty that should not be treated as decisive.

A common failure at this stage is treating the model's headline output number with false precision — presenting "Option A costs $4,812,340 versus Option B's $4,798,110" as though the four-figure difference constitutes a real basis for choosing Option B, when both figures rest on assumptions with far wider uncertainty bands than that difference implies.

### From Raw Output to Ranking: Core Steps

#### Step 1: Confirm Comparability Before Ranking

Before any ranking is performed, the analyst must confirm that the normalization principles applied earlier in the modeling process (consistent scope, time horizon, discounting, and risk treatment) have in fact been carried through to the final output figures being compared. Ranking normalized figures is valid; ranking figures that have not been confirmed as comparable simply propagates any unresolved bias into the final recommendation.

#### Step 2: Rank on Multiple Bases, Not Just the Headline Total

A single ranked list based on undiscounted nominal total cost can differ from a ranking based on present value, and can differ again from a ranking based on cost-per-unit. Presenting only one ranked view risks concealing a result that would look different under an equally valid alternative framing.

| Ranking Basis | What It Reveals |
| --- | --- |
| Total nominal cost | Simple, intuitive, but ignores time value of money |
| Present value (discounted) | Reflects the true economic cost accounting for timing of cash flows |
| Cost per unit of output | Reveals efficiency independent of scale/volume assumptions |
| Avoidable cost only (excluding non-avoidable allocated overhead) | Reflects the decision-relevant cost specifically attributable to the choice |
| Risk-adjusted expected cost | Incorporates the probability-weighted impact of identified risk events |

#### Step 3: Assess Whether the Ranking Is Sensitive to Key Assumptions

Because every cost figure carries some estimation uncertainty, a ranking should be considered provisional until checked against the sensitivity analysis performed on the model's highest-impact assumptions. If the ranking between the top two alternatives flips within a plausible assumption range, this must be disclosed as part of the interpretation rather than presented as a settled conclusion.

**Key Points**

- A ranking is only as credible as the normalization and validation steps that preceded it — interpretation cannot correct for an uncorrected upstream bias.
- The magnitude of the gap between ranked alternatives should always be interpreted relative to the model's disclosed uncertainty range, not treated as exact.
- Multiple valid ranking bases can produce different orderings; the analyst's job is to surface this rather than to select whichever basis supports a preferred conclusion.

### Statistical and Practical Significance of Differences

#### The Concept of a "Materiality Band"

Given that cost elements were estimated with varying confidence (as recorded in the assumption register), the model's headline output should be understood as having an implicit uncertainty range, not a single exact value. A materiality band — informed directly by the sensitivity analysis range for the most impactful assumptions — establishes how large a gap between alternatives must be before it is treated as decision-relevant.

```mermaid
flowchart TD
    A[Ranked TCO Outputs for All Alternatives] --> B{Gap Between Top Two Alternatives}
    B -->|Gap exceeds materiality band| C[Ranking Treated as Robust]
    B -->|Gap within materiality band| D[Ranking Treated as Inconclusive on Cost Alone]
    C --> E[Proceed to Recommendation Based Primarily on Cost]
    D --> F[Incorporate Non-Cost Criteria / Qualitative Factors]
    F --> G[Recommendation Based on Combined Cost + Qualitative Judgment]
    E --> H[Document Ranking Rationale]
    G --> H
```

**Example**

Consider a make-or-buy comparison with the following present-value TCO outputs and a sensitivity-derived materiality band of ±$150,000 (reflecting the combined uncertainty of the two highest-impact assumptions identified in sensitivity analysis):

| Alternative | Present Value TCO | Gap vs. Lowest |
| --- | --- | --- |
| Buy — Vendor A | $3.10M | — |
| Buy — Vendor B | $3.18M | +$80,000 |
| Make — In-house | $3.42M | +$320,000 |

Here, Vendor A and Vendor B are separated by $80,000 — within the ±$150,000 materiality band — meaning the model cannot confidently distinguish between them on cost alone; the ranking between these two should be treated as a statistical tie, and the decision between them should rely on non-cost factors (e.g., contract flexibility, service quality, strategic fit). The in-house option, however, is separated from the lowest-cost alternative by $320,000, comfortably outside the materiality band, so it can be confidently ranked as the more expensive option.

### Incorporating Non-Cost (Qualitative) Criteria

TCO ranking is a cost-focused analysis, but a defensible final recommendation typically situates the cost ranking within a broader decision framework, particularly when cost differences fall within the materiality band or when strategic considerations exist that TCO does not capture (e.g., loss of internal capability, supplier concentration risk, intellectual property control, flexibility to scale).

A common technique is a **weighted decision matrix** that combines the TCO ranking with qualitative factors:

| Criterion | Weight | Vendor A Score | Vendor B Score | In-house Score |
| --- | --- | --- | --- | --- |
| TCO (lower cost = higher score) | 40% | 9 | 8 | 5 |
| Supplier/execution risk | 20% | 6 | 7 | 9 |
| Strategic control/IP retention | 20% | 4 | 4 | 10 |
| Scalability/flexibility | 20% | 8 | 7 | 5 |
| **Weighted Total** |  | **7.0** | **6.7** | **7.0** |

[Inference] Weighted decision matrices are a standard multi-criteria decision technique used to combine quantitative and qualitative factors, but the specific weights and scores are inherently judgment-based inputs set by the organization; the technique's output is only as objective as the weighting process behind it, and the weights themselves should be agreed upon and documented before scores are assigned, to reduce the risk of reverse-engineering weights to justify a predetermined conclusion.

### Presenting the Ranking to Decision-Makers

**Output**

An effective results presentation typically layers information from most to least aggregated, allowing decision-makers to drill down as needed:

1. **Headline recommendation**: a single clear statement of the recommended alternative and the primary basis for the recommendation
2. **Ranked summary table**: all alternatives with their TCO figures across the relevant bases (nominal, present value, per-unit)
3. **Materiality assessment**: explicit statement of whether the gap between the top alternatives is robust or within the uncertainty band
4. **Sensitivity highlights**: the one or two assumptions most capable of changing the ranking, and under what conditions
5. **Qualitative factors**: any non-cost considerations that informed the final recommendation, especially where they were decisive within a materiality band tie
6. **Caveats and exclusions**: cost elements or scenarios explicitly out of scope, consistent with what was documented during cost element list construction

### Common Interpretation Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Presenting the headline number with false precision | Decision-makers over-trust marginal differences that are not statistically meaningful |
| Ranking on a single basis (e.g., nominal total only) | Conceals a different ranking that would emerge under present value or per-unit bases |
| Ignoring the materiality band from sensitivity analysis | Treats a cost tie as a clear winner |
| Omitting qualitative/strategic factors entirely | Produces a recommendation that ignores real decision-relevant risk |
| Reverse-engineering weights in a decision matrix to justify a preferred outcome | Undermines the legitimacy and auditability of the recommendation |
| Failing to disclose scope exclusions when presenting the ranking | Decision-makers may assume the ranking is more comprehensive than it is |

### Documenting the Final Recommendation

Consistent with the version control and audit trail practices established earlier in the modeling process, the final ranking and recommendation should be archived together with the model, the assumption register, and the peer review record, so that the complete chain of reasoning — from cost element scoping through to final recommendation — can be reconstructed if outcomes are later reviewed against the original decision.

**Related Topics**

- Sensitivity Analysis and Scenario Modeling
- Scenario and Baseline Design
- Model Validation and Peer Review
- Normalizing Alternatives for Fair Comparison
- Make-or-Buy Decision Matrix Construction
- Communicating TCO Results to Decision-Makers
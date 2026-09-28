## Common Modeling Errors and Biases


### Definition and Purpose

Common modeling errors and biases refers to the recurring categories of mistakes — both mechanical and cognitive — that compromise the accuracy and credibility of Total Cost of Ownership (TCO) models. This topic functions as a cross-cutting synthesis: rather than introducing new modeling technique, it consolidates the failure modes that the preceding stages of the TCO methodology (cost element scoping, model architecture, assumption documentation, normalization, discounting, scenario design, validation, and interpretation) are specifically designed to prevent. Understanding these errors and biases as a coherent taxonomy — rather than as scattered warnings attached to individual stages — helps analysts and reviewers recognize failure patterns that may span multiple stages simultaneously or recur in predictable forms across different models.

Errors and biases in TCO modeling fall into two fundamentally different categories requiring different countermeasures: **mechanical errors**, which are objective mistakes in construction or calculation, and **cognitive biases**, which are systematic distortions in judgment that occur even when the underlying arithmetic is correct.

### Mechanical Errors

Mechanical errors are objectively verifiable mistakes in how the model is built or calculated — the category addressed primarily through the verification techniques covered under model validation and peer review.

| Error Type | Description | Typical Detection Method |
| --- | --- | --- |
| Formula inconsistency | Formulas applied inconsistently across rows, columns, or periods | Formula auditing, cross-footing |
| Broken or circular references | Cell references pointing to unintended locations or creating calculation loops | Reference integrity checks |
| Unit mismatch | Summing values expressed in different currencies, time bases, or scales | Unit consistency checks |
| Double-counting | The same cost captured in two different cost elements | Cost element list cross-check against the completed model |
| Omission | A material cost element entirely absent from the model | Completeness review against a reference cost element checklist |
| Incorrect aggregation | Subtotals that do not correctly roll up to the grand total | Roll-up reconciliation |

### Cognitive and Structural Biases

Cognitive and structural biases are systematic distortions that can produce a misleading TCO conclusion even in a mechanically flawless model. These are generally harder to detect than mechanical errors because they do not manifest as an obvious calculation mistake — the model runs correctly and produces a confident-looking output that is nonetheless directionally wrong.

#### Optimism Bias

The tendency to systematically underestimate costs, timelines, and risks, particularly for a preferred or favored alternative.

- **Manifestation in TCO**: assuming best-case implementation timelines, underestimating integration effort, or assuming risk events will not materialize for a favored option
- **Countermeasure**: the three-point scenario design (optimistic/base/pessimistic cases) established during scenario and baseline design specifically exists to surface and bound this bias rather than relying on a single point estimate

#### Anchoring Bias

The tendency to rely too heavily on an initial figure (such as a vendor's first quote or a prior year's budget) when estimating subsequent costs, even when better information becomes available.

- **Manifestation in TCO**: treating an initial vendor quote as the ceiling for negotiation-adjusted analysis, or carrying forward a prior model's assumption values into a new decision without re-sourcing (a specific pitfall previously identified in template reuse)
- **Countermeasure**: documented, dated assumption sourcing (per the assumption register) makes anchoring visible by requiring an explicit rationale for each value rather than an implicit carryover

#### Confirmation Bias

The tendency to seek, interpret, or weight information in a way that confirms a pre-existing preference for a particular alternative.

- **Manifestation in TCO**: applying more scrutiny and skepticism to cost estimates for the disfavored alternative than the favored one, or selectively benchmarking only against sources that support the preferred conclusion
- **Countermeasure**: independent peer review by someone without a stake in the outcome is the primary structural defense, since self-review is inherently vulnerable to the reviewer's own preferences

#### Asymmetric Scrutiny Bias (Make-vs-Buy Specific)

A pattern particularly common in make-or-buy analysis where internal ("make") costs are estimated with exhaustive, conservative thoroughness by operationally knowledgeable staff, while external ("buy") costs are taken largely at face value from a vendor's marketing-optimized quote.

- **Manifestation in TCO**: the "make" estimate includes detailed allocated overhead, contingency buffers, and risk adjustments, while the "buy" estimate reflects only the headline contract price without accounting for hidden vendor costs (contract escalation clauses, change order risk, transition costs)
- **Countermeasure**: the normalization checklist established for fair comparison exists specifically to enforce symmetric treatment across alternatives

#### Sunk Cost Fallacy

The tendency to let past, non-recoverable investments influence a forward-looking decision that should only consider future costs.

- **Manifestation in TCO**: favoring continuation of an in-house capability because of the amount already invested in building it, even when that historical investment is irrelevant to the forward-looking cost comparison
- **Countermeasure**: a correctly scoped TCO model should only include future costs from the decision point forward; the baseline design principle of representing a genuine forward-looking "status quo" cost trajectory, rather than embedding historical sunk costs, is the direct structural defense

#### False Precision Bias

The tendency to present a modeled output with more numerical precision than the underlying assumptions justify, leading decision-makers to over-trust marginal differences.

- **Manifestation in TCO**: reporting a five-alternative ranking to the nearest dollar when several inputs are order-of-magnitude estimates, or treating a narrow gap between alternatives as decisive
- **Countermeasure**: the materiality band concept applied during interpreting and ranking results exists specifically to prevent over-interpretation of statistically insignificant differences

#### Escalation of Commitment

A closely related bias to sunk cost fallacy, in which decision-makers continue investing in or defending a chosen course of action specifically because they have already publicly committed to it, resisting evidence that would otherwise prompt reconsideration.

- **Manifestation in TCO**: dismissing a material re-evaluation trigger surfaced during model maintenance and refresh cycles because the original decision has already been implemented and reversing course would be organizationally uncomfortable
- **Countermeasure**: a defined escalation protocol that requires re-evaluation triggers to be reviewed on their merits, independent of the political cost of revisiting a prior decision

### Bias and Error Interaction Map

```mermaid
flowchart TD
    A[TCO Modeling Process] --> B[Mechanical Errors]
    A --> C[Cognitive/Structural Biases]

    B --> B1[Formula Inconsistency]
    B --> B2[Double-Counting / Omission]
    B --> B3[Unit Mismatch]
    B --> B4[Aggregation Errors]

    C --> C1[Optimism Bias]
    C --> C2[Anchoring Bias]
    C --> C3[Confirmation Bias]
    C --> C4[Asymmetric Scrutiny - Make vs Buy]
    C --> C5[Sunk Cost Fallacy]
    C --> C6[False Precision]
    C --> C7[Escalation of Commitment]

    B1 --> D[Detected via Verification / Peer Review]
    B2 --> D
    B3 --> D
    B4 --> D

    C1 --> E[Detected via Scenario Design + Independent Review]
    C2 --> E
    C3 --> E
    C4 --> E
    C5 --> F[Detected via Correct Baseline Scoping]
    C6 --> G[Detected via Materiality Band Interpretation]
    C7 --> H[Detected via Defined Escalation Protocol]
```

**Example**

A manufacturer evaluating whether to continue producing a component in-house or switch to a contract manufacturer might exhibit several of these biases simultaneously if left unchecked:

- The operations team, wanting to preserve their function (confirmation bias, asymmetric scrutiny), builds a detailed in-house cost estimate but treats the vendor's headline quote at face value without probing for contract escalation clauses
- The in-house estimate implicitly reflects optimism about achieving planned efficiency improvements that have not yet been demonstrated (optimism bias)
- A prior capital investment in the current production line is cited as a reason to continue in-house production, despite being economically irrelevant to the forward-looking decision (sunk cost fallacy)
- The final comparison is presented as "in-house: $4,102,450 vs. outsource: $4,096,220" — a functionally meaningless four-figure difference presented as though it were decisive (false precision)

Applying the countermeasures established throughout the TCO methodology — independent peer review, a symmetric normalization checklist, three-point scenario design, correct baseline scoping that excludes sunk costs, and a materiality band for interpretation — would surface and correct each of these distortions before the model is used to support the decision.

### Detection and Countermeasure Summary

| Bias/Error | Primary Structural Countermeasure |
| --- | --- |
| Formula/calculation errors | Verification techniques in model validation |
| Optimism bias | Three-point scenario design (best/base/worst case) |
| Anchoring bias | Documented, dated, re-sourced assumption register |
| Confirmation bias | Independent peer review |
| Asymmetric scrutiny (make vs. buy) | Normalization checklist for fair comparison |
| Sunk cost fallacy | Correctly scoped, forward-looking baseline design |
| False precision | Materiality band in results interpretation |
| Escalation of commitment | Defined re-evaluation escalation protocol during maintenance |

### Broader Organizational Countermeasures

Beyond the specific technique-level countermeasures embedded in each modeling stage, several organizational practices reduce the incidence of these errors and biases more broadly:

- **Mandatory independent peer review** for any model supporting a decision above a defined materiality threshold, rather than optional or ad hoc review
- **Standardized templates and frameworks** that reduce the opportunity for idiosyncratic, undocumented modeling choices to introduce bias
- **Blind or partially blind review**, where feasible, in which a reviewer assesses assumption reasonableness without being told which alternative the original analyst favored
- **Post-decision actuals tracking**, feeding back into future model calibration and helping the organization learn which specific biases have historically affected its own estimates

[Inference] The relative prevalence of specific biases likely varies by organizational culture, incentive structure, and the specific stakeholders involved in a given decision; while the bias categories described here are well-established in the general decision-science and cost-estimating literature, their specific magnitude in any particular organization's models is an empirical question best answered through the organization's own actuals-tracking and variance-analysis history rather than assumed uniformly.

### Common Pitfalls in Addressing Bias

| Pitfall | Consequence |
| --- | --- |
| Treating bias mitigation as a one-time training topic rather than a structural process requirement | Biases resurface despite awareness, since awareness alone is a weak countermeasure |
| Assuming mechanical error-checking (formula audits) also catches cognitive bias | Leaves the most consequential distortions (asymmetric scrutiny, optimism bias) undetected |
| Selecting a peer reviewer who shares the same organizational incentive as the original analyst | Confirmation bias persists even with a "second pair of eyes" |
| Discontinuing actuals tracking after a decision is implemented | Organization never learns which specific biases have historically distorted its models |

**Related Topics**

- Model Validation and Peer Review
- Normalizing Alternatives for Fair Comparison
- Scenario and Baseline Design
- Interpreting and Ranking Results
- Documenting Assumptions
- Model Maintenance and Refresh Cycles
- Audit Trails and Reproducibility
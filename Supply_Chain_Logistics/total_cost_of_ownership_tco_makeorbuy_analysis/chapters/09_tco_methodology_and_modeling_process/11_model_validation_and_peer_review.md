## Model Validation and Peer Review

### Definition and Purpose

Model validation is the systematic process of verifying that a Total Cost of Ownership (TCO) model is mathematically correct, internally consistent, and produces outputs that reasonably represent economic reality. Peer review is the complementary governance practice of having an independent party — someone who did not build the model — examine its structure, assumptions, and logic before the model is used to support a decision. Together, these two practices form the primary quality-control checkpoint in the TCO modeling process, distinct from earlier stages such as building the cost element list or documenting assumptions, which concern *what* goes into the model rather than *whether the model works correctly*.

Validation and review matter because spreadsheet- and model-based errors are common and often invisible to the model's own author, who is prone to confirmation bias regarding their own logic. Industry research on spreadsheet error rates consistently finds that a substantial proportion of financial models in active use contain at least one material error — underscoring why independent review is treated as a standard governance requirement rather than an optional courtesy step.

### Two Distinct Validation Dimensions

| Dimension | Question Addressed | Failure Mode If Skipped |
| --- | --- | --- |
| Verification | Is the model built correctly? (formulas, logic, structure) | Mechanical errors: broken references, formula inconsistency, unit mismatches |
| Validation | Does the model represent reality reasonably well? (assumptions, scope, methodology) | Conceptual errors: wrong cost elements, unrealistic assumptions, flawed methodology |

A model can be perfectly verified (arithmetically flawless) while still being invalid (built on the wrong assumptions or missing entire cost categories), and vice versa. Both dimensions require distinct review techniques.

**Key Points**

- Verification checks *how the model computes*; validation checks *what the model represents*. A review process that only checks formulas without questioning assumptions will miss conceptual errors entirely.
- Peer review should be performed by someone with no authorship stake in the model's outcome, ideally someone with domain expertise sufficient to challenge assumptions, not merely check arithmetic.
- Validation is not a one-time gate at the end of modeling — it should occur at defined checkpoints throughout construction, since errors compound and become harder to isolate the later they are caught.

### Verification Techniques (Mechanical Correctness)

#### Structural Checks

- **Formula consistency**: confirming that formulas are applied uniformly across rows/columns/periods, with no manually overridden or inconsistent cells
- **Reference integrity**: confirming no broken links, circular references, or references pointing to unintended cells
- **Unit consistency**: confirming that all cost elements being summed share the same currency, time basis (annual vs. monthly), and scale (thousands vs. units)

#### Reconciliation Checks

- **Roll-up reconciliation**: confirming that subtotals sum correctly to the grand total, and that no cost element is double-counted or omitted from aggregation
- **Cross-footing**: verifying that totals computed by summing rows match totals computed by summing columns, where the model structure allows this cross-check

#### Extreme-Value and Boundary Testing

- **Zero/null input testing**: setting an input to zero and confirming the model responds as expected (e.g., a zero-volume input should produce zero variable cost, not an error or an unrelated non-zero output)
- **Extreme-value testing**: setting inputs to unrealistically high or low values to confirm the model degrades sensibly rather than breaking or producing nonsensical outputs
- **Known-case testing**: running the model against a scenario with an independently known or previously validated answer, and confirming the model reproduces it

### Validation Techniques (Conceptual Soundness)

#### Assumption Scrutiny

- Reviewing the assumption register (established during assumption documentation) to confirm each assumption is sourced, reasonable, and appropriately labeled by confidence level
- Checking whether assumptions are applied symmetrically across alternatives, consistent with the normalization principles applied when comparing options

#### Completeness Review

- Cross-checking the model's cost element list against an independent reference framework or checklist to identify potential omissions
- Confirming that hidden or indirect costs (transition costs, opportunity costs, risk-adjusted costs) have not been silently dropped

#### Benchmark Comparison

- Comparing the model's output order of magnitude against external benchmarks, industry TCO studies, or the organization's own historical actuals for comparable decisions
- Investigating any large unexplained divergence from benchmark expectations, since it may indicate either a legitimate unique circumstance or a modeling error

#### Reasonableness/Sanity Checks

- Confirming that directional relationships behave as expected (e.g., increasing the discount rate should decrease present value; increasing volume should proportionally increase variable but not fixed costs)
- Testing the "does this pass the smell test" heuristic with a subject matter expert who has direct operational familiarity with the cost elements involved, independent of the model itself

### Peer Review Process Structure

```mermaid
flowchart TD
    A[Model Draft Complete] --> B[Self-Review by Author]
    B --> C{Author Verification Checklist Passed?}
    C -->|No| B
    C -->|Yes| D[Independent Peer Review Assigned]
    D --> E[Reviewer: Verification Pass]
    D --> F[Reviewer: Validation Pass]
    E --> G{Mechanical Issues Found?}
    F --> H{Conceptual Issues Found?}
    G -->|Yes| I[Return to Author for Correction]
    H -->|Yes| I
    G -->|No| J[Sign-Off Pending Validation]
    H -->|No| J
    I --> B
    J --> K[Reviewer Sign-Off]
    K --> L[Model Approved for Decision Use]
    L --> M[Archive Model + Assumption Register + Review Record]
```

### Roles in the Review Process

| Role | Responsibility |
| --- | --- |
| Model author/analyst | Builds the model, performs self-review, addresses reviewer findings |
| Independent peer reviewer | Examines the model for verification and validation issues; typically another analyst or finance team member not involved in construction |
| Subject matter expert (SME) | Validates domain-specific assumptions (e.g., an operations manager validating labor cost assumptions, a procurement lead validating vendor pricing assumptions) |
| Finance/governance sign-off | Confirms the model adheres to organizational modeling standards (discount rate policy, currency treatment, materiality thresholds) before it is used to support a formal decision |

**Example**

A peer reviewer examining a make-or-buy TCO model for outsourcing a logistics function might follow this structured pass:

1. **Verification pass**: trace three cost elements from the summary output back to their source formulas to confirm no broken references; set the shipment volume input to zero and confirm variable transportation costs also go to zero while fixed contract costs remain unchanged
2. **Completeness check**: compare the model's cost element list against the organization's standard cost element checklist for outsourcing decisions; identify that "contract exit penalty" was omitted from the buy scenario
3. **Symmetry check**: confirm that the "make" scenario's overhead allocation and the "buy" scenario's vendor management labor have been treated as separately disclosed avoidable vs. non-avoidable costs consistent with the normalization approach applied to the rest of the comparison
4. **Benchmark check**: compare the model's implied cost-per-shipment against the organization's known current cost-per-shipment; flag a 40% unexplained divergence for author clarification
5. **Sign-off**: document findings, require the author to add the missing exit penalty cost element and resolve the benchmark divergence, then re-review before approving

### Documentation of Review Findings

A structured review record, analogous in rigor to the assumption register, should capture:

| Field | Purpose |
| --- | --- |
| Review ID | Unique reference |
| Reviewer name/role | Accountability for the review |
| Date of review | Timestamp for version control |
| Finding description | What issue was identified |
| Severity | Critical / material / minor |
| Category | Verification issue vs. validation issue |
| Resolution | How the author addressed the finding |
| Sign-off status | Approved / approved with conditions / rejected pending revision |

### Common Pitfalls in Model Review

| Pitfall | Consequence |
| --- | --- |
| Self-review only, no independent reviewer | Author's blind spots and confirmation bias go unchallenged |
| Reviewer checks formulas only, not assumptions | Conceptual/validation errors pass through undetected |
| Review performed only once at project completion | Errors compound and become costly to unwind late in the process |
| No documented review record | Review process itself becomes unauditable; cannot demonstrate governance rigor later |
| Reviewer lacks domain expertise in the relevant cost categories | Assumption plausibility cannot be meaningfully challenged |
| Skipping benchmark comparison | Model may be internally consistent yet dramatically misaligned with real-world cost levels |

### Relationship to Ongoing Model Governance

Model validation and peer review is not a terminal step disconnected from later stages; it directly feeds the model's **version control and audit trail**, since every significant revision made in response to review findings should itself be logged. For long-horizon TCO models subject to periodic reassessment, the original peer review record also serves as the baseline reference against which future re-validation cycles are compared, ensuring that model quality is sustained rather than degrading silently across successive updates.

**Next Steps**

- Documenting Assumptions
- Model Architecture and Structure
- Normalizing Alternatives for Fair Comparison
- Sensitivity Analysis and Scenario Modeling
- Communicating TCO Results to Decision-Makers
- Risk-Adjusted Costing and Contingency Reserves
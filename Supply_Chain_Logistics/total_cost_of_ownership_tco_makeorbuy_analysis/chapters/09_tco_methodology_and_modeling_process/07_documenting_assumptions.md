## Documenting Assumptions

### Definition and Purpose

Assumption documentation is the discipline of explicitly recording every non-observed input, estimation method, and boundary condition used in a Total Cost of Ownership (TCO) model. Because a TCO model necessarily projects costs into the future and often relies on data that cannot be directly measured at the time of analysis, the credibility and defensibility of the model's output rests almost entirely on how well its underlying assumptions are documented, sourced, and made available for scrutiny. An undocumented assumption is functionally indistinguishable from a hidden error: both are invisible to reviewers and both can silently invalidate a conclusion.

Assumption documentation serves four distinct purposes:

- **Transparency**: allows reviewers and decision-makers to see what the model relies on, not just what it outputs
- **Traceability**: enables the source and derivation of every number to be reconstructed later
- **Auditability**: supports internal or external audit review of the analysis
- **Reusability**: allows the model to be updated efficiently when a single assumption changes, without re-deriving the entire model

### What Qualifies as an Assumption

Not every input to a TCO model is an assumption in the technical sense. A useful distinction:

| Input Type | Definition | Example |
| --- | --- | --- |
| Fact/Actual | Directly observed or contractually fixed | Purchase price on a signed quote |
| Assumption | A value or condition asserted to hold, not directly observed | Expected useful life of the asset |
| Estimate | A derived value computed via a method, itself resting on assumptions | Projected year-3 maintenance cost |
| Constraint/Boundary condition | A scope-defining decision about the model itself | Time horizon, discount rate policy, currency |

All four categories require documentation, but assumptions and boundary conditions carry the highest risk if undocumented, since they are the least visible in the model's numerical output.

**Key Points**

- An assumption that is not written down does not become "safer" by being obvious to the analyst at the time of modeling — it becomes invisible to everyone else, including the analyst's future self.
- The goal of documentation is not to eliminate uncertainty but to make uncertainty explicit and inspectable.
- Assumptions should be documented at the time they are made, not reconstructed retroactively at the end of the modeling process.

### Standard Fields for an Assumption Register

A structured assumption register (sometimes called an "assumptions log") typically captures the following fields for each entry:

| Field | Purpose |
| --- | --- |
| Assumption ID | Unique reference for traceability from model cells to the register |
| Description | Plain-language statement of the assumption |
| Applies to | Which cost element(s) or model section it affects |
| Value/Range | The specific value used, or a range if uncertain |
| Source | Where the assumption came from (quote, benchmark, expert judgment, historical data, industry report) |
| Rationale | Why this value was chosen over alternatives |
| Owner | Who is accountable for validating and updating the assumption |
| Date set | When the assumption was established |
| Confidence level | High/medium/low, or a quantified uncertainty band |
| Sensitivity flag | Whether the model's output is highly sensitive to this assumption |
| Review status | Whether it has been validated, is pending review, or is provisional |

**Example**

For a make-or-buy TCO model comparing in-house manufacturing to outsourcing, a sample assumption register entry might read:

| Field | Entry |
| --- | --- |
| Assumption ID | A-014 |
| Description | Annual labor cost escalation rate |
| Applies to | Direct labor (make scenario), vendor management labor (buy scenario) |
| Value/Range | 3.5% per year (range: 2.5%–4.5%) |
| Source | Internal HR compensation planning forecast, FY2026 |
| Rationale | Matches organization's approved multi-year compensation planning assumption |
| Owner | Finance Business Partner, Operations |
| Date set | 2026-03-01 |
| Confidence level | Medium |
| Sensitivity flag | Yes — TCO output changes >8% across the stated range |
| Review status | Validated |

### Categorizing Assumptions by Risk

Not all assumptions carry equal weight. A practical triage approach classifies each assumption along two dimensions — **uncertainty** (how confident is the estimate) and **impact** (how much does the model output change if the assumption is wrong) — to prioritize which assumptions need the most rigorous sourcing and the most prominent disclosure.

```mermaid
quadrantChart
    title Assumption Risk Triage
    x-axis Low Uncertainty --> High Uncertainty
    y-axis Low Impact --> High Impact
    quadrant-1 Monitor Closely
    quadrant-2 Validate Before Use
    quadrant-3 Low Priority
    quadrant-4 Document but Deprioritize
    Discount rate: [0.3, 0.4]
    Useful life estimate: [0.7, 0.8]
    Energy price escalation: [0.6, 0.5]
    Office supplies cost: [0.2, 0.1]
    Vendor SLA penalty rate: [0.75, 0.7]
```

[Inference] This risk-based triage approach is a widely used practice in cost estimating and risk management generally, but the specific quadrant thresholds and labels are illustrative; organizations should calibrate materiality and uncertainty thresholds to their own model scale and decision stakes rather than adopting fixed universal cutoffs.

### Distinguishing Assumption Types by Derivation Method

Documentation should record *how* an assumption was derived, since this materially affects how much weight a reviewer should give it:

- **Contractual/Fixed**: sourced directly from a signed agreement (highest confidence)
- **Historical/Actuals-based**: derived from the organization's own historical cost data (high confidence, assumes future resembles past)
- **Benchmark/Industry data**: sourced from external published benchmarks or comparable organizations (moderate confidence, subject to comparability caveats)
- **Parametric/Modeled**: derived from a formula or statistical relationship (e.g., cost scaling with volume) (confidence depends on model validity)
- **Expert judgment**: elicited from subject matter experts absent hard data (lowest objective confidence, but often unavoidable for novel or unprecedented cost elements)

Each of these should be labeled explicitly in the register rather than left implicit, since a reviewer's confidence in a $500,000 projected cost differs substantially depending on whether it rests on a signed vendor quote or an unstructured expert guess.

### Handling Uncertain or Provisional Assumptions

Where a value is genuinely uncertain and not yet validated, documentation should:

- Flag the assumption explicitly as provisional (e.g., using an [Unverified] or [Speculation] tag rather than presenting it as fact)
- Record a plausible range rather than a single point estimate where feasible
- Note the specific condition or event that would resolve the uncertainty (e.g., "pending vendor's final quote," "pending Q3 actuals")
- Feed the range into sensitivity analysis so decision-makers can see how much the uncertainty matters to the conclusion, rather than only seeing a single deterministic total

### Version Control for Assumptions

Because TCO models are often revised iteratively as better information becomes available, the assumption register should be version-controlled alongside the model itself:

- Each assumption change should be logged with the prior value, the new value, the reason for the change, and the date
- Material assumption changes that shift the model's headline conclusion should be flagged prominently to decision-makers, not buried in a changelog
- A "frozen" or "baseline" version of the assumption set should be preserved for any analysis that has already informed a decision, so that later revisions do not retroactively and silently alter a decision's documented rationale

### Common Documentation Failures

| Failure Mode | Consequence |
| --- | --- |
| Assumptions embedded only in formula cells with no register | Model becomes unauditable once the original analyst leaves |
| Point estimates presented without disclosed uncertainty | Decision-makers overestimate model precision |
| No source attribution | Reviewers cannot assess assumption credibility |
| Stale assumptions never revisited | Model output silently diverges from current reality |
| Asymmetric documentation rigor across make vs. buy alternatives | Introduces unstated bias into the comparison |
| Mixing facts and assumptions without distinction | Obscures which parts of the model carry estimation risk |

### Governance Practices

Mature TCO practice typically embeds assumption documentation into a broader model governance process:

- **Peer review checkpoint**: a second analyst or finance reviewer validates the assumption register before the model is used to support a decision
- **Assumption ownership**: each assumption has a named accountable owner, not just an author
- **Periodic re-validation cadence**: assumptions underlying long-horizon models are scheduled for periodic review (e.g., annually) rather than left static for the life of the model
- **Linkage to decision record**: the assumption register is archived alongside the final decision memo so that if outcomes later diverge from projections, the original basis for the decision can be reconstructed and evaluated

**Next Steps**

- Sensitivity Analysis and Scenario Modeling
- Cost Estimation Techniques
- Model Validation and Quality Assurance Techniques
- Risk-Adjusted Costing and Contingency Reserves
- Make-or-Buy Decision Matrix Construction
- Communicating TCO Results to Decision-Makers
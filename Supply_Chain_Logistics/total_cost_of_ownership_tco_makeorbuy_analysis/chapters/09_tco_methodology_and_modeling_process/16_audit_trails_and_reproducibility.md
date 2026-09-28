## Audit Trails and Reproducibility

### Definition and Purpose

Audit trails and reproducibility refer to the practices and artifacts that allow a Total Cost of Ownership (TCO) model's outputs, and the decision built upon them, to be independently reconstructed and verified at any point after the analysis was performed — whether by an internal auditor, a new analyst inheriting the model, a regulator, or the original team revisiting a past decision. This capability depends directly on the discipline established in several earlier stages of the TCO methodology: documenting assumptions, model validation and peer review, and version-controlled model maintenance. Audit trails and reproducibility represent the *consolidated governance outcome* of applying that discipline consistently, rather than a separate analytical technique in their own right.

A model is reproducible when a party who did not build it — given the same documented inputs, assumptions, and methodology — can arrive at the same output. A model has a complete audit trail when every material figure in that output can be traced backward to its source, its derivation method, and the individual accountable for it. Both properties matter because TCO analyses often inform decisions with financial, contractual, or regulatory consequences that may be scrutinized long after the original modeling work is complete and the original analyst may no longer be available to explain it.

### Why Reproducibility Matters

| Driver | Consequence If Absent |
| --- | --- |
| Personnel turnover | Original analyst leaves; no one can explain or update the model |
| Internal audit or compliance review | Model cannot withstand scrutiny; findings cannot be substantiated |
| Post-decision variance investigation | When actuals diverge from projections, it becomes impossible to determine whether the original model or a genuine change in circumstances is responsible |
| Regulatory or contractual dispute | An unreproducible model cannot serve as defensible evidence of due diligence |
| Model reuse for future related decisions | A future analyst cannot confidently build on or adapt a model whose logic cannot be verified |

**Key Points**

- Reproducibility is not a property that can be added retroactively to a finished model with reasonable effort — it must be designed in from the start of model construction, through consistent documentation practices at each stage.
- An audit trail is only as strong as its weakest link: if even one material assumption or calculation step lacks documented sourcing, the chain of traceability is broken at that point.
- Reproducibility serves both defensive purposes (withstanding audit or dispute) and constructive purposes (enabling efficient model maintenance, refresh, and reuse via templates).

### Core Components of an Audit Trail

#### 1. Assumption Traceability

Every assumption used in the model should be traceable to its register entry (established during assumption documentation), which in turn records its source, rationale, owner, and confidence level. A reviewer should be able to select any input cell in the model and determine, without needing to consult the original analyst, where that value came from.

#### 2. Calculation Traceability

The model's architecture (established during model architecture design) should support tracing any output figure backward through its calculation chain to its constituent inputs, without encountering opaque, undocumented, or non-standard formula logic. This is substantially easier in a modular or object-based architecture with clearly separated layers than in a densely interlinked flat spreadsheet.

#### 3. Version History

Every material revision to the model — whether from initial peer review findings, a scheduled refresh cycle, or a scope change — should be preserved as a distinct, timestamped version, rather than overwritten. This allows a reviewer to reconstruct not only the current state of the model but the state that existed at the time any particular decision was made.

#### 4. Decision Linkage

The specific model version, assumption register snapshot, and presented results (established during presenting results to decision-makers) that informed a given decision should be explicitly linked and archived together, so the decision's basis can be reconstructed even if the model has since been refreshed or superseded.

#### 5. Review and Sign-Off Record

The peer review findings and sign-off record (established during model validation and peer review) should be preserved as part of the audit trail, documenting not just that a review occurred but what was found and how it was resolved.

### Audit Trail Architecture

```mermaid
flowchart TD
    A[Decision-Supporting TCO Model] --> B[Assumption Register: Sourced, Dated, Owned]
    A --> C[Model Version History: Timestamped, Change-Logged]
    A --> D[Validation/Peer Review Record: Findings and Resolutions]
    A --> E[Cost Element List: Scope Documentation]
    A --> F[Presented Results Archive: Recommendation, Confidence Level]
    B --> G[Consolidated Decision Package]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H{Later Inquiry: Audit, Dispute, or Variance Investigation}
    H --> I[Trace Specific Output Figure Backward Through Package]
    I --> J[Reconstruct Original Basis for Decision]
```

**Example**

An internal auditor reviewing a make-or-buy decision two years after it was made, following an unexpected cost overrun in the "buy" alternative that was selected, would ideally be able to:

1. Retrieve the archived decision package, including the specific model version used at decision time
2. Trace the projected cost figure for the overrun category (e.g., vendor management labor) back to its assumption register entry, finding its original source, confidence level, and stated rationale
3. Review the peer review record to determine whether this specific assumption was flagged as high-risk or low-confidence during original review
4. Compare the original assumption against actuals data collected through subsequent model maintenance and refresh cycles to determine whether the overrun reflects a foreseeable estimation gap or a genuine unforeseen change in circumstances
5. Reconstruct, with confidence, whether the original decision was reasonable given the information available at the time — which is a materially different and more defensible finding than simply observing that actual costs exceeded projections

Without a complete audit trail, this reconstruction would be reduced to guesswork or reliance on the original analyst's memory, if available at all.

### Reproducibility Testing

A practical test of reproducibility is to have someone other than the original author attempt to independently regenerate the model's key outputs using only the documented assumption register, cost element list, and stated methodology, without access to the original analyst for clarification. This test is conceptually distinct from the verification and validation checks performed during peer review, since it specifically probes whether the *documentation itself* is sufficient, rather than whether the model's internal logic is correct.

| Reproducibility Test Outcome | Interpretation |
| --- | --- |
| Independent party reproduces the output within an acceptable tolerance using only documented inputs | Model and its documentation are reproducible |
| Independent party cannot reproduce the output due to missing or ambiguous documented assumptions | Documentation gap identified; audit trail is incomplete |
| Independent party reproduces a different output due to differing interpretation of a documented methodology step | Methodology documentation lacks sufficient precision |

### Standard Documentation Practices Supporting Reproducibility

| Practice | Contribution to Reproducibility |
| --- | --- |
| Consistent assumption register format across all models | Reviewers know where to look regardless of which analyst built the model |
| Standard model architecture/template use | Reduces idiosyncratic, undocumented structural choices unique to one analyst's habits |
| Explicit labeling of estimation confidence ([Inference], [Unverified], or equivalent tags) | Distinguishes documented fact from analyst judgment at the point of use, not just in a separate register |
| Locked baseline versions | Preserves the exact state used for a specific decision, immune to later refresh-cycle changes |
| Centralized, access-controlled model and documentation repository | Prevents loss of audit trail components due to local file storage, informal sharing, or personnel turnover |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assumptions documented only in the original analyst's memory or informal notes | Audit trail collapses entirely if that analyst is unavailable |
| Model files overwritten in place rather than version-controlled | The specific version used for a past decision cannot be reconstructed |
| Peer review conducted but findings not documented in a retrievable record | Cannot demonstrate governance rigor was actually applied |
| Decision package components (model, assumptions, review record, presented results) stored in disparate, unlinked locations | Reconstruction requires reassembling scattered artifacts, if they can be found at all |
| Treating audit trail documentation as a compliance formality rather than a genuine reconstruction tool | Documentation becomes superficial and fails the reproducibility test when actually needed |
| No reproducibility testing performed before archiving | Documentation gaps go undiscovered until an actual audit or dispute exposes them |

### Relationship to the Broader TCO Methodology

Audit trails and reproducibility are not a discrete modeling technique but the accumulated product of disciplined practice at every prior stage: a complete cost element list with documented scope boundaries, a rigorously sourced assumption register, a validated and peer-reviewed model, and an archived record of presented results and refresh history. Organizations that treat these individual disciplines as optional or perfunctory will find, often only when an audit trail is actually needed under pressure, that reconstruction is impossible — underscoring why reproducibility should be treated as a continuous design requirement throughout the modeling process rather than a checklist item addressed only at the end.

**Related Topics**

- Documenting Assumptions
- Model Validation and Peer Review
- Model Maintenance and Refresh Cycles
- Presenting Results to Decision Makers
- TCO Templates and Standard Frameworks
- Post-Decision Monitoring and Actuals Tracking
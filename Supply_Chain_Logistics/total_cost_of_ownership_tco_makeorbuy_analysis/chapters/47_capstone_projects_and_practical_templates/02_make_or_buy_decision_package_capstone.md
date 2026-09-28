## Make or Buy Decision Package Capstone


### Overview

This capstone item provides a complete, ready-to-use **decision package** template — the specific set of documents, artifacts, and approval materials a practitioner assembles to present a Make-or-Buy recommendation to decision-makers for formal sign-off. Where the End-to-End TCO Model Capstone covered *how to build the analysis*, this item covers *how to package and present it* for organizational decision and governance purposes: the executive summary, approval structure, supporting appendices, and sign-off workflow that turn a completed TCO model into an actionable, auditable business decision.

### Why a Standardized Decision Package Matters

A rigorous TCO analysis that is not packaged in a form decision-makers can efficiently review and approve fails to deliver its full value. Several case studies in this curriculum illustrated decision packages that combined financial and qualitative findings effectively (the public sector procurement case's weighted scorecard, the manufacturing case's combined financial-and-strategic conclusion); a standardized package template ensures this combination happens by default rather than depending on each practitioner's individual habits.

### Decision Package Structure

```mermaid
flowchart TD
    A[Make or Buy Decision Package] --> B[1. Executive Summary]
    A --> C[2. Decision Context and Scoping Statement]
    A --> D[3. Options Evaluated]
    A --> E[4. Financial Analysis Summary]
    A --> F[5. Risk Assessment Summary]
    A --> G[6. Qualitative and Strategic Fit Summary]
    A --> H[7. Recommendation and Rationale]
    A --> I[8. Implementation and Governance Plan]
    A --> J[9. Approval and Sign-Off Record]
    A --> K[10. Technical Appendices]
```

### Section 1: Executive Summary

A one-page summary written for a time-constrained senior decision-maker, containing:

- The decision being made, in one sentence
- The recommended option, stated clearly upfront (not buried at the end)
- The headline financial result (e.g., risk-adjusted TCO comparison across options, with the recommended option's advantage stated in both percentage and absolute terms)
- The single most important qualitative or risk factor supporting the recommendation
- The requested decision/approval being sought from the reader

This section should be genuinely readable in under two minutes; if it cannot be, it is not yet a proper executive summary regardless of how much detail it contains.

### Section 2: Decision Context and Scoping Statement

Restate, in business terms rather than technical modeling language, the decision-forcing event and why action is required now (e.g., "the incumbent supplier has proposed a 22% price increase at contract renewal" or "the legacy system's vendor support has ended"). Include the decision horizon and why that horizon was selected.

### Section 3: Options Evaluated

List every option carried through to final comparison, including any hybrid or phased options — several case studies in this curriculum (successful insourcing's retained-3PL-overflow arrangement, the supplier selection case's dual-sourcing outcome) demonstrate that the eventual recommendation is not always a "pure" Make or Buy option, and the decision package should make clear that hybrid alternatives were genuinely considered rather than defaulting to a binary framing.

### Section 4: Financial Analysis Summary

Present the core TCO comparison table (base case, discounted, risk-adjusted) at a level of detail appropriate for the audience — summarized cost categories rather than every underlying line item, with a pointer to the technical appendix for full detail. Include:

| Element | Presentation Guidance |
| --- | --- |
| Base-case TCO by option | Summary table, not full underlying spreadsheet |
| Discount rate and horizon used | Stated explicitly with brief justification |
| Risk-adjustment impact | Shown as a distinct line so readers can see nominal versus risk-adjusted results separately |
| Sensitivity/breakeven findings | Summarized as "the recommendation holds unless [input] changes by more than [threshold]" |

### Section 5: Risk Assessment Summary

Summarize the named risk events identified during analysis (per the End-to-End TCO Model Capstone's Phase 5 methodology), their relative magnitude, and — critically — the specific mitigation measures proposed for inclusion in contract terms or implementation planning. This section should read as actionable risk management, not merely a list of concerns.

### Section 6: Qualitative and Strategic Fit Summary

Present the qualitative scorecard results (strategic/core competency fit, organizational governance readiness, schedule risk, workforce impact) in a format a non-financial reviewer can assess independently of the financial analysis — this section should be capable of standing alone as a check on whether the financial recommendation makes strategic sense.

### Section 7: Recommendation and Rationale

State the final recommendation explicitly, and — this is the section most frequently done poorly in practice — explicitly reconcile the financial and qualitative findings, particularly if they point in different directions or if the recommendation diverges from the pure lowest-TCO option. If divergence exists, state plainly why the qualitative or risk factors are judged to outweigh the financial difference, following the reasoning pattern demonstrated in the public sector procurement case study.

```mermaid
flowchart TD
    A[Financial Analysis Points to Option X] --> B{Qualitative Analysis Agrees?}
    B -- Yes --> C[Straightforward Recommendation: Option X]
    B -- No, Points to Option Y --> D[Explicit Reconciliation Required]
    D --> E[State Which Factor Outweighs and Why]
    E --> F[Recommendation with Documented Trade-off Reasoning]
```

### Section 8: Implementation and Governance Plan

Outline the practical execution plan if the recommendation is approved: transition timeline, phasing approach (parallel-run, pilot-then-scale, or clean-cutover — referencing the phased-transition patterns demonstrated in the contract manufacturing and CMO case studies), governance/oversight structure for the ongoing relationship or asset, and — critically — the scheduled Post Implementation Review checkpoints and comparison basis, directly carrying forward Phase 10 of the End-to-End TCO Model Capstone.

### Section 9: Approval and Sign-Off Record

A formal record structure, adaptable to organizational governance requirements:

| Field | Purpose |
| --- | --- |
| Prepared by / Date | Accountability for analysis |
| Reviewed by / Date | Peer or technical review checkpoint |
| Approved by / Date | Formal decision authority sign-off |
| Approval conditions (if any) | Any conditions attached to approval (e.g., "subject to final contract terms including data portability clause") |
| Escalation/dissent notes | Space to record any documented disagreement or minority view, preserving the decision's audit trail |

This section is particularly important in regulated or public sector contexts, where an audit trail demonstrating the decision process was followed (as emphasized in the public sector procurement case study) may be a formal compliance requirement, not merely good practice.

### Section 10: Technical Appendices

The full underlying detail, referenced but not embedded in the main package body:

- Complete cost inventory and calculation detail (from End-to-End TCO Model Capstone Phases 2–6)
- Full sensitivity analysis workings
- Vendor/supplier quotes and qualification documentation
- Any specialist input (e.g., legal review of contract terms, technical architecture review)

### Decision Package Assembly Workflow

```mermaid
flowchart LR
    A[Completed TCO Model - per End-to-End Capstone] --> B[Draft Sections 1-8]
    B --> C[Internal Peer/Technical Review]
    C --> D[Revise Based on Review Feedback]
    D --> E[Route for Formal Approval - Section 9]
    E --> F{Approved?}
    F -- Yes --> G[Execute Implementation Plan]
    F -- No/Conditional --> H[Address Conditions and Resubmit]
    G --> I[Activate Scheduled PIR Checkpoints]
```

### Adapting the Package to Decision Scale

Consistent with the proportionality principle covered in public sector guidance, not every Make-or-Buy decision warrants the full ten-section package at maximum depth:

- **Low-complexity/low-value decisions**: A condensed package (Sections 1, 4, and 7 only) may be sufficient, with the remaining analysis retained informally rather than formally documented.
- **High-complexity/high-value or regulated decisions**: The full ten-section structure, with particular rigor in Sections 5 (risk), 9 (approval/audit trail), and the full technical appendix, is warranted.

### Common Pitfalls

- Leading with detailed financial tables rather than a clear executive summary, forcing time-constrained decision-makers to extract the recommendation themselves from dense material.
- Presenting only the option that ultimately won, without documenting that alternative and hybrid options were genuinely evaluated — weakening the package's credibility and audit defensibility.
- Failing to explicitly reconcile financial and qualitative findings when they diverge, leaving reviewers uncertain whether the qualitative factors were genuinely weighed or merely mentioned in passing.
- Omitting the Post Implementation Review scheduling from the implementation plan, repeating the delayed-reassessment pattern that allowed the backsourcing case's problems to compound for years.
- Applying the full ten-section package uniformly regardless of decision scale, creating unnecessary documentation burden on low-complexity decisions that could be handled with a condensed package.

### Next Steps

- Adapt this ten-section template into your organization's own standard document format, ensuring Sections 1 and 7 in particular are calibrated to how your specific decision-makers prefer to consume information.
- Build a condensed-package variant for low-complexity decisions alongside the full package, so the proportionality principle can be applied consistently rather than defaulting to either extreme.
- Pair this decision package template with the End-to-End TCO Model Capstone as a two-part workflow: model first, then package — ensuring the underlying analytical rigor is never sacrificed for presentation polish.
- Establish an organizational archive of completed decision packages, creating the same kind of comparable-experience base referenced in the Post Implementation Review and Lessons Learned items, so future packages can draw on documented prior outcomes rather than starting from a blank template each time.
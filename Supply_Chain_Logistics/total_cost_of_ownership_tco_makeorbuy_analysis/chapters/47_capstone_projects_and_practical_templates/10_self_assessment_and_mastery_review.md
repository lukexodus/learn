## Self Assessment and Mastery Review


### Purpose

The self-assessment and mastery review is the closing capstone instrument, designed to verify that a learner can independently execute the full Total Cost of Ownership (TCO) and make-or-buy analysis workflow end to end, rather than having only completed individual templates in isolation. Where each preceding capstone deliverable (the checklists, the assumption log, the cost breakdown structure, the supplier comparison, the risk register, and the executive memo) tests competence in a single artifact, this review tests the ability to sequence, integrate, and defend the artifacts as a coherent decision package.

**Key Points**

- Mastery is demonstrated through integration, not recall — the review tests whether the learner can move correctly between artifacts, not whether they can define terms.
- Self-assessment should be evidence-based: each competency claim should be checked against an actual work product produced earlier in the study, not judged from memory or confidence alone.
- Gaps identified here should route back to the specific prior module or template responsible for that competency, rather than triggering a generic re-study of the whole curriculum.

### Competency Domains Under Review

| Domain | Core Question Being Assessed |
| --- | --- |
| Scope and Boundary Definition | Can the learner correctly define what belongs inside a TCO analysis for a given decision, and defend exclusions? |
| Cost Structure Design | Can the learner build a Cost Breakdown Structure that applies symmetrically to both make and buy options? |
| Financial Methodology | Can the learner correctly apply discounting, NPV, and consistent time horizons across both options? |
| Assumption and Data Discipline | Can the learner distinguish verified, estimated, inferred, and speculative inputs and log them appropriately? |
| Supplier/Vendor Evaluation | Can the learner design and apply a weighted, multi-criteria supplier comparison rather than a price-only comparison? |
| Risk Identification and Scoring | Can the learner identify option-specific risks, score them by likelihood and impact, and propose proportionate mitigations? |
| Sensitivity and Scenario Analysis | Can the learner identify the highest-impact variables and test the robustness of a recommendation against them? |
| Qualitative/Strategic Integration | Can the learner reconcile a financial result with non-monetized strategic factors rather than ignoring one or the other? |
| Executive Communication | Can the learner compress the full analysis into a decision-ready memo that leads with the recommendation? |

### Self-Assessment Scoring Rubric

| Level | Descriptor |
| --- | --- |
| 1 — Not Demonstrated | No completed artifact exists, or the artifact contains fundamental structural errors (e.g., asymmetric cost categories between options) |
| 2 — Developing | Artifact exists but is incomplete or requires significant correction (e.g., missing sensitivity testing, undated assumptions) |
| 3 — Competent | Artifact meets the checklist standard for its type with only minor gaps |
| 4 — Proficient | Artifact is checklist-complete and correctly cross-referenced to other artifacts (e.g., risk register linked into the executive memo) |
| 5 — Mastery | Learner can explain and defend every design choice in the artifact, including trade-offs considered and rejected alternatives |

**Example**

A learner reviewing their own Cost Breakdown Structure finds that both the make and buy columns are populated at Level 3 detail, tagged consistently for direct/indirect and fixed/variable, and each value is cross-referenced to an assumption log ID — meeting the Level 4 (Proficient) standard. However, on requesting the learner to explain why facilities overhead was allocated at 60% rather than 100% to the make option, no documented rationale exists. This gap places the actual score at Level 3 (Competent) rather than Level 5 (Mastery), and routes the learner back to the Cost Breakdown Structure Template's guidance on indirect/fixed cost allocation to close the gap before proceeding.

### Structured Self-Review Questions

For each capstone artifact previously produced, the learner should be able to answer the following without external reference:

- [ ] What is the single most material assumption in this artifact, and what happens to the recommendation if it proves wrong?
- [ ] Which cost or risk category was hardest to estimate, and how was that uncertainty disclosed rather than hidden?
- [ ] If a peer reviewer challenged the headline recommendation, what is the strongest counter-argument, and how would it be addressed?
- [ ] Which line items in the Cost Breakdown Structure came from verified sources versus estimates, and does the balance between them affect how confidently the conclusion should be stated?
- [ ] Does the executive memo's recommendation match what the full model and risk register actually support, or does it overstate certainty relative to the underlying analysis?

### Mastery Review Workflow

```mermaid
flowchart TD
    A[Assemble All Capstone Artifacts] --> B[Score Each Domain via Rubric]
    B --> C{Any Domain Below Level 3?}
    C -->|Yes| D[Identify Specific Gap]
    D --> E[Route Back to Corresponding Module/Template]
    E --> F[Revise Artifact]
    F --> B
    C -->|No| G[Conduct Cross-Artifact Integration Check]
    G --> H{Artifacts Consistently Cross-Referenced?}
    H -->|No| I[Reconcile Discrepancies Across Artifacts]
    I --> G
    H -->|Yes| J[Simulate Peer Review / Defend Recommendation]
    J --> K{Recommendation Holds Under Challenge?}
    K -->|No| L[Revisit Sensitivity Analysis and Qualitative Factors]
    L --> J
    K -->|Yes| M[Mastery Review Complete]
```

### Integration Consistency Check

A distinguishing feature of the mastery-level review, as opposed to per-artifact checklists, is verifying that the artifacts agree with each other rather than merely being individually complete. Common integration failures to check for:

- Does the discount rate used in the Cost Breakdown Structure match the rate cited in the executive memo's scope and assumptions section?
- Do the risks scored in the risk register that were marked "High" materiality actually appear in the memo's sensitivity and risk section, or were they dropped in the compression to executive summary?
- Does the supplier selected via the weighted comparison template match the vendor pricing actually used in the Cost Breakdown Structure's buy column?
- Are assumption log entries flagged "Speculative" with "High" materiality resolved (upgraded to Estimated or better) before the recommendation is finalized, per the assumption log's own maintenance workflow?

[Inference] A learner who scores well on every individual artifact but fails multiple items in this integration check has likely treated the capstone as a set of separate exercises rather than a single connected analysis — this pattern is itself diagnostic and suggests the review should re-emphasize how artifacts reference one another before re-testing individual competencies.

### Readiness Criteria for Completion

The self-assessment and mastery review should be considered complete only when:

- [ ] Every competency domain scores at Level 3 (Competent) or above
- [ ] No unresolved discrepancies remain across the integration consistency check
- [ ] The learner can verbally or in writing defend the final recommendation against at least one substantive counter-argument without referring back to notes
- [ ] The executive memo, if submitted cold to an uninformed reader, would be sufficient on its own for that reader to understand and act on the recommendation

**Conclusion**

Mastery in TCO and make-or-buy analysis is demonstrated not by the ability to complete any single template correctly, but by the ability to move fluently between them — recognizing when a change in one artifact (a revised assumption, a newly identified risk) must propagate to every other artifact that depends on it. This review closes the curriculum by testing exactly that fluency.

**Next Steps**

- Peer Review and Independent Audit Protocols for Completed TCO Analyses
- Applying the Full Capstone Workflow to a Novel Sourcing Decision
- Continuous Post-Decision Monitoring and Model Recalibration
- Advanced Scenario Modeling Beyond the Capstone Templates
- Cross-Functional Stakeholder Facilitation for Contested Recommendations
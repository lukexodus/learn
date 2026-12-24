## Feasibility Studies and Business Cases


### Definition and Scope

A feasibility study is the structured investigation conducted early in the sourcing decision lifecycle to determine whether a proposed make-or-buy option is practically viable before committing significant analytical or organizational resources to a full evaluation. A business case is the formal document that synthesizes the outputs of that feasibility work — alongside the risk-adjusted TCO comparison, weighted scoring, strategic factor integration, and scenario analysis already established throughout this material — into the decision-ready package submitted for organizational approval. Where the end-to-end make-or-buy decision process defined the full sequential workflow from trigger to governance, this topic addresses two specific artifacts that occupy identifiable positions within that workflow: the feasibility study sits near Stage 1–3 (an early viability filter before deep analytical investment), and the business case sits at Stage 9 (the formal decision-and-approval artifact synthesizing everything that preceded it).

### Feasibility Study: Purpose and Position in the Process

**Key Points**

- A feasibility study exists to answer a narrower, prior question than the full risk-adjusted comparison: not "which alternative is best," but "is this alternative viable at all, and does it warrant the analytical investment of proceeding further."
- Conducting a feasibility study before committing to full end-to-end process depth is itself an application of the resource-proportionality principle established for process scaling by materiality.

```mermaid
flowchart TD
    A[Sourcing Trigger Identified] --> B[Feasibility Study]
    B --> C{Viable and Worth Full Analysis}
    C -->|No| D[Decision Terminated Early Low Sunk Cost]
    C -->|Yes| E[Proceed to Full Risk Adjusted Analysis and Business Case Development]
    E --> F[Business Case Submitted for Approval]
```

This early-filter function directly parallels the failed internal execution pattern examined previously: an organization that proceeds directly to full-scale commitment without first testing basic viability risks the same optimism-bias-driven overinvestment that phased commitment and go/no-go gates were designed to prevent under internal execution risk mitigation. A feasibility study is, in effect, the first go/no-go gate in that staged-commitment sequence, applied at the very front of the process before either the "make" or "buy" path has been meaningfully resourced.

### Core Components of a Feasibility Study

**Technical/Operational Feasibility**

Assesses whether the proposed sourcing option can actually function as intended given technical constraints, required integrations, or operational dependencies. For a "make" option, this connects directly to the skill gap assessment established under internal execution risk mitigation — an honest audit of whether the organization possesses or can reasonably acquire the required capability. For a "buy" option, this assesses whether a genuinely qualified supplier market exists for the required specification, connecting to the market maturity criterion established in the Stage 2 strategic screen.

**Financial Feasibility**

A preliminary, lighter-weight cost estimate — distinct from the full nominal and risk-adjusted TCO calculation developed later in the process — intended only to determine whether the option falls within a plausible budget range worth pursuing further. This preliminary estimate deliberately trades precision for speed, since its purpose is early screening rather than final decision support.

**Legal/Regulatory Feasibility**

A preliminary screen for any disqualifying legal or regulatory barriers — connecting to the regulatory and compliance risk category established previously — sufficient to determine whether a Tier 1 statutory obstacle exists that would make the option non-viable regardless of favorable cost or technical characteristics, without yet conducting the full compliance due diligence appropriate to a committed sourcing decision.

**Schedule Feasibility**

An assessment of whether the option can realistically be implemented within the timeline required by the original trigger (established in Stage 1 of the end-to-end process), incorporating a preliminary view of ramp-up time for a "make" option or supplier onboarding time for a "buy" option.

### Feasibility Study Output: A Structured Go/No-Go Recommendation

**Key Points**

- The feasibility study output should be a clear recommendation with explicit reasoning, not merely a data compilation, since its purpose is to filter which candidate options warrant continued investment.

A well-structured feasibility study output includes: a summary viability rating for each dimension assessed (technical, financial, legal, schedule); an explicit recommendation (proceed to full analysis, proceed with caveats/conditions, or terminate); and, critically, an identification of which specific uncertainties would most benefit from deeper investigation in the full risk-adjusted analysis phase that follows — directly informing which risk categories from the risk assessment chapter warrant the most attention during the subsequent Stage 5 risk identification step.

| Feasibility Dimension | Viability Rating | Key Uncertainty Flagged for Deeper Analysis |
| --- | --- | --- |
| Technical/Operational | Viable | Integration complexity with existing systems |
| Financial | Viable, moderate confidence | Preliminary estimate has wide range; needs full TCO |
| Legal/Regulatory | Viable with conditions | Cross-border data transfer implications need full regulatory risk assessment |
| Schedule | Viable | Supplier onboarding timeline unconfirmed |

**Recommendation**: Proceed to full risk-adjusted analysis, with particular attention to regulatory/compliance risk and data privacy/security risk during Stage 5 risk identification, given the cross-border data transfer flag surfaced during the legal feasibility screen.

### The Business Case: Synthesizing the Full Analytical Chain

**Key Points**

- The business case is not a new analytical exercise; it is the formal packaging of every framework already established in this material, structured for organizational decision-making and approval.
- A business case that omits any of the established analytical components (risk-adjusted TCO, risk heat map, sensitivity/scenario analysis, mitigation plan) presents an incomplete basis for approval, regardless of how compelling the components it does include may appear.

The business case draws together, in a single decision-ready document, the outputs already developed at each stage of the frameworks established throughout this material:

```mermaid
flowchart TD
    A[Feasibility Study Findings] --> H[Business Case Document]
    B[Nominal and Risk Adjusted TCO Comparison] --> H
    C[Risk Scoring and Heat Map] --> H
    D[Sensitivity and Scenario Analysis] --> H
    E[Weighted Scoring Across Alternatives] --> H
    F[Strategic Factor Integration] --> H
    G[Mitigation and Contingency Plan Summary] --> H
    H --> I[Approval Decision Stage 9]
```

### Standard Business Case Structure

**1. Executive Summary**

A concise statement of the recommended sourcing decision, the primary financial and risk basis for that recommendation, and the approval being requested — written for a decision-maker who may not review the full supporting detail.

**2. Background and Trigger**

The originating trigger (from Stage 1 of the end-to-end process) and the strategic screen outcome (from Stage 2), establishing why this decision is being brought forward and whether it has been classified as core/strategic or commodity/non-core.

**3. Feasibility Summary**

A condensed version of the feasibility study findings, establishing that basic viability has already been confirmed before the reader engages with the more detailed analysis that follows.

**4. Alternatives Considered**

The specific sourcing alternatives evaluated (e.g., specific suppliers, or the in-house option), with enough description that a reviewer unfamiliar with the specific market can understand what is being compared.

**5. Financial Analysis**

The nominal TCO comparison, the risk-adjusted TCO comparison incorporating the applicable probability-weighted risk terms, and the sensitivity analysis demonstrating whether the recommendation is robust across plausible variation in key uncertain inputs — presented with the same decomposed, auditable structure established in the risk-adjusted comparison topic, rather than as a single opaque final figure.

**6. Risk Assessment**

The risk heat map and composite risk scores for each alternative, with explicit flagging of any Tier 1 catastrophic-impact risk in any individual category (per the tail-risk override principle established in risk scoring), regardless of how favorably the aggregate financial analysis resolves.

**7. Strategic and Qualitative Factors**

Any strategic factors invoked, having passed through the partial-quantification discipline established under combining total cost and strategic factors, with the residual qualitative component clearly distinguished from what has already been captured in the financial analysis.

**8. Weighted Scoring Summary** (where multiple alternatives are compared)

The composite weighted scores and the accompanying weight-sensitivity analysis, flagging explicitly if the ranking is not robust to plausible variation in criteria weights.

**9. Mitigation, Contingency, and Continuity Plan**

The specific mitigation strategies selected (with net mitigation benefit justification), the contingency plan for the highest-priority residual risks, and the continuity readiness assessment ($CRG$) for the recommended alternative.

**10. Recommendation and Requested Approval**

The specific decision being requested, the appropriate approval level per the materiality-based escalation threshold established in risk scoring and portfolio prioritization governance, and any documented override rationale if the recommendation proceeds despite a flagged tail risk or a non-robust sensitivity/scenario outcome.

### Scaling Feasibility Studies and Business Cases by Materiality

**Key Points**

- Consistent with the process-scaling principle established throughout this material, the depth of both the feasibility study and business case should scale with the materiality tier established during portfolio prioritization, rather than applying uniform documentation rigor regardless of decision significance.

| Materiality Tier | Feasibility Study Depth | Business Case Depth |
| --- | --- | --- |
| High (Strategic/highest-priority) | Full four-dimension feasibility assessment with formal documentation | Full ten-section business case with quantitative risk-adjusted TCO, scenario analysis, and weighted scoring |
| Medium | Abbreviated feasibility check, primarily technical and financial | Condensed business case omitting scenario planning and formal weighted scoring, retaining core financial and risk sections |
| Low (routine/commodity) | Informal viability check, often undocumented | Brief justification memo rather than a formal business case document |

### Common Failure Patterns

1. **Skipping feasibility and proceeding directly to full analysis** — committing significant analytical resources to a full risk-adjusted comparison and business case before confirming basic technical, financial, legal, or schedule viability, risking substantial wasted effort if a disqualifying feasibility issue surfaces late.
2. **Business case as retrospective justification** — assembling the business case narrative after an informal decision has effectively already been made, reducing the document to a persuasive artifact rather than a genuine synthesis of the analytical frameworks established throughout this material, echoing the same "risk assessment as compliance formality" failure pattern identified in the end-to-end decision process.
3. **Omitting sensitivity and scenario analysis from the business case** — presenting a single base-case risk-adjusted TCO figure without the accompanying robustness testing, denying decision-makers visibility into how confident the recommendation actually is.
4. **Feasibility findings not carried forward** — conducting a thorough feasibility study but failing to explicitly connect its flagged uncertainties (as in the cross-border data transfer example above) to the risk categories prioritized during the subsequent Stage 5 risk identification step, duplicating early-stage discovery work unnecessarily.
5. **Uniform documentation rigor regardless of materiality** — producing full ten-section business cases for routine, low-materiality decisions, consuming organizational review capacity that the process-scaling and portfolio prioritization frameworks are specifically designed to conserve for higher-priority decisions.

### Governance Integration

**Key Points**

- Feasibility study and business case requirements should be formally tied to the same materiality thresholds and approval levels established throughout the governance practices in this material, rather than left to individual preparer discretion.

1. **Mandatory feasibility gate before full analytical investment** — establishing organizational policy requiring a documented feasibility check before committing to the full risk-adjusted TCO, weighted scoring, and scenario analysis effort for any decision above a defined materiality threshold.
2. **Standardized business case template scaled by tier** — providing a consistent template structure (per the ten-section outline above) with explicitly scoped-down versions for medium and low materiality tiers, ensuring comparability across decisions while avoiding uniform over-documentation.
3. **Business case as the formal approval artifact** — requiring that the business case, not an informal presentation or verbal recommendation, serve as the actual record submitted for Stage 9 approval, ensuring the documented analytical chain (feasibility through mitigation planning) is preserved for future reference and post-decision governance.
4. **Linkage to post-decision governance** — ensuring the business case's projected figures (risk-adjusted TCO, risk scores, mitigation benefit estimates) are explicitly carried forward as the baseline against which the balanced scorecard's financial and learning/growth perspectives are measured during ongoing relationship monitoring.

### Behavioral and Contractual Caveats

A feasibility study and business case improve decision quality by front-loading viability screening and by requiring the full analytical chain to be documented and synthesized before approval, but neither artifact guarantees the underlying estimates are accurate, and both are only as reliable as the honesty and rigor applied at each preceding analytical stage they draw upon. [Unverified: the actual quality improvement attributable to formal feasibility study and business case processes, relative to less formal decision approaches, depends on organizational discipline in preparing these documents with genuine analytical rigor rather than as retrospective justification, and is not guaranteed by the existence of the documents themselves.] Feasibility studies and business cases should therefore be treated as structured synthesis and communication instruments that make the full analytical basis for a sourcing decision transparent and reviewable, rather than as independent guarantees of decision quality separate from the rigor of the underlying analysis they document.

**Related Topics**

- End to End Make or Buy Decision Process
- Risk Adjusted Make or Buy Comparison
- Applying Weighted Scoring to Sourcing Decisions
- Scenario Planning for Sourcing Strategy
- Combining Total Cost and Strategic Factors
- Balanced Scorecard for Sourcing Evaluation
- Prioritizing Sourcing Decisions Across a Portfolio
- Internal Execution and Capacity Risk
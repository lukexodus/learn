## Make or Buy Decision Checklist


### Purpose

The make-or-buy decision checklist is applied at a different stage than a Total Cost of Ownership (TCO) analysis checklist: where the TCO checklist verifies the integrity of a financial model, this checklist verifies that the decision as a whole — financial and non-financial — has been examined across every dimension that determines whether outsourcing or internal production is actually viable, not merely cheaper on paper. It is used both as a pre-analysis scoping tool (to ensure the right questions are asked before modeling begins) and as a final pre-decision gate.

**Key Points**

- A TCO result showing one option cheaper does not by itself constitute a complete make-or-buy decision; feasibility, capability, and strategic fit gates must also clear.
- The checklist is organized around the classical make-or-buy decision dimensions: strategic, financial, operational, quality/risk, and legal/contractual.
- A "fail" on any strategic or capability item should trigger escalation even if the financial case favors proceeding, since these represent constraints TCO cannot price adequately.

### Section 1: Strategic Fit

- [ ] Has the function been classified as core (a source of competitive differentiation) or non-core (a commodity support activity)?
- [ ] If core, has a clear rationale been documented for why outsourcing would not erode competitive advantage?
- [ ] Does the decision align with the organization's stated sourcing strategy or vertical integration policy, if one exists?
- [ ] Has the impact on organizational learning and future capability development been considered (i.e., does outsourcing now foreclose the option to build the capability internally later)?
- [ ] Has senior leadership sign-off been obtained for decisions affecting strategically sensitive functions?

### Section 2: Financial Viability

- [ ] Has a complete TCO analysis been performed and independently reviewed?
- [ ] Does the financial case hold across the sensitivity/scenario range, or is it marginal?
- [ ] Have all transition costs (entry) and exit costs (contract termination, re-insourcing) been included in the comparison?
- [ ] Has the impact on capital budgets versus operating budgets been assessed (capital expenditure vs. operating expenditure treatment can affect approval pathways independent of total cost)?
- [ ] Has currency, tax, and jurisdictional cost variation been accounted for, where applicable?

### Section 3: Operational Feasibility

- [ ] Does internal capacity exist to execute the "make" option at the required volume and quality, both now and across the analysis horizon?
- [ ] Does at least one qualified vendor exist for the "buy" option, and has vendor capability been independently verified (not solely through vendor self-representation)?
- [ ] Has lead time and scalability been assessed for both options under demand volatility?
- [ ] Has the impact on adjacent internal processes been mapped (e.g., does outsourcing this function create new coordination or handoff costs elsewhere)?
- [ ] Is the required internal expertise to manage a vendor relationship (contract management, quality oversight) available, or does it need to be built?

### Section 4: Quality and Risk

- [ ] Have quality standards and acceptable performance thresholds been defined and made measurable (e.g., via service-level agreement metrics) for the buy option?
- [ ] Has supply chain or vendor concentration risk been assessed (single-source dependency, vendor financial stability)?
- [ ] Has business continuity risk been assessed for both options (e.g., vendor failure, internal key-person dependency)?
- [ ] Has data security, confidentiality, and intellectual property exposure been evaluated for the buy option?
- [ ] Has regulatory or compliance risk been assessed, including whether outsourcing shifts liability or compliance obligations in ways the organization has accounted for?

### Section 5: Legal and Contractual Readiness

- [ ] Has a contract structure been identified that includes clear performance metrics, penalty/remedy clauses, and exit provisions?
- [ ] Has the contract term been aligned with the TCO analysis horizon (mismatches here commonly invalidate the financial comparison)?
- [ ] Have termination-for-convenience and termination-for-cause provisions been reviewed?
- [ ] Has intellectual property ownership (for any work product, data, or process improvements generated under the contract) been addressed?
- [ ] Has legal counsel reviewed the proposed agreement prior to executive approval?

### Section 6: Organizational and Change Impact

- [ ] Has the workforce impact been assessed, including headcount changes, redeployment options, and any required reskilling?
- [ ] Has a change management and communication plan been drafted for the affected function?
- [ ] Have labor relations, union agreements, or employment law obligations relevant to the affected roles been reviewed?
- [ ] Has a timeline for transition been established that accounts for knowledge transfer and parallel-run/cutover periods?

### Decision Gate Logic

```mermaid
flowchart TD
    A[TCO Analysis Complete] --> B{Strategic Fit Cleared?}
    B -->|No| C[Escalate for Strategic Review]
    B -->|Yes| D{Financial Case Robust?}
    D -->|No/Marginal| E[Consider Phased or Hybrid Option]
    D -->|Yes| F{Operational Feasibility Confirmed?}
    F -->|No| G[Reject Buy Option / Reassess Make Option]
    F -->|Yes| H{Quality/Risk Acceptable?}
    H -->|No| I[Add Risk Mitigation Requirements]
    H -->|Yes| J{Legal/Contractual Terms Adequate?}
    J -->|No| K[Return to Contract Negotiation]
    J -->|Yes| L[Proceed to Executive Briefing]
    C --> L
    E --> L
    I --> L
```

### Weighted Decision Scoring (Optional Supplementary Tool)

Where a single checklist pass produces ambiguous or conflicting signals, a weighted scoring matrix can help make the qualitative reasoning as explicit as the financial reasoning. Each dimension is scored (e.g., 1–5) and multiplied by an organization-assigned weight reflecting its relative importance to the specific decision.

| Dimension | Weight | Make Score | Buy Score | Make Weighted | Buy Weighted |
| --- | --- | --- | --- | --- | --- |
| Financial (TCO) | 0.35 | 3 | 4 | 1.05 | 1.40 |
| Strategic fit | 0.25 | 4 | 2 | 1.00 | 0.50 |
| Operational feasibility | 0.20 | 3 | 4 | 0.60 | 0.80 |
| Quality/risk | 0.15 | 3 | 3 | 0.45 | 0.45 |
| Legal/contractual readiness | 0.05 | 4 | 3 | 0.20 | 0.15 |
| **Total** | 1.00 |  |  | **3.30** | **3.30** |

[Inference] A tied or near-tied weighted score, as in this illustrative example, typically indicates that the decision is genuinely close and may warrant a hybrid or phased approach (e.g., piloting the buy option on a limited scope) rather than a full binary commitment, since forcing a decision on a marginal score understates the actual uncertainty involved.

### Example Use Case

**Example**

An organization evaluating outsourced IT help desk support clears the financial and operational sections easily — vendor pricing is favorable and mature vendors exist. However, Section 4 (Quality and Risk) surfaces that the vendor under consideration handles a competitor's data on the same shared infrastructure, and Section 1 (Strategic Fit) flags that first-line IT support is a channel through which the organization gathers early signal on emerging system issues, an informal but real strategic function not captured in the TCO model. The decision proceeds to escalation rather than automatic approval, despite a favorable financial case.

**Conclusion**

The make-or-buy decision checklist exists precisely because TCO analysis, however rigorous, answers only the financial half of the question. A decision that clears the financial bar but fails a strategic, operational, or risk gate is not a completed analysis — it is an incomplete one that happens to have a number attached.

**Next Steps**

- Weighted Scoring Models for Multi-Criteria Sourcing Decisions
- Vendor Due Diligence and Capability Verification Frameworks
- Service-Level Agreement Design for Outsourced Functions
- Contract Exit Clause Analysis and Vendor Lock-In Risk
- Change Management Planning for Outsourcing Transitions
- Executive Briefing and Recommendation Memo Construction
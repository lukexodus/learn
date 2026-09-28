## TCO Analysis Checklist


### Purpose

The TCO analysis checklist functions as a quality-control instrument applied before an analysis is finalized and circulated. It is not a methodology in itself but a verification pass against the methodology, structured to catch the most common sources of analytical failure: scope omission, inconsistent time horizons, unstated assumptions, and unreconciled qualitative factors. It is typically used at three checkpoints: after initial model construction, before peer/technical review, and immediately before executive submission.

**Key Points**

- The checklist is a gating mechanism, not a formality — an analysis that fails a checklist item should not proceed to the next stage until resolved.
- Each checklist section maps to a specific failure mode observed repeatedly in make-or-buy and TCO practice.
- The checklist should be versioned and retained as part of the audit trail supporting the final recommendation.

### Section 1: Scope and Boundary Definition

- [ ] Is the unit of analysis explicitly defined (per-unit, per-project, per-facility, enterprise-wide)?
- [ ] Are both direct and indirect cost categories identified and consistently applied to both the make and buy options?
- [ ] Is the analysis time horizon stated explicitly, and does it match the useful life of the asset or the contract term under evaluation?
- [ ] Are one-time (non-recurring) costs distinguished from recurring costs in the cost taxonomy?
- [ ] Has the boundary of the analysis been agreed with stakeholders in writing (to prevent later disputes over "what should have been included")?

### Section 2: Cost Category Completeness

A complete TCO model spans the full cost lifecycle rather than only the most visible acquisition costs. The checklist should verify inclusion (or documented exclusion) of each of the following:

| Cost Category | Applies to Make | Applies to Buy | Verified in Model? |
| --- | --- | --- | --- |
| Acquisition/capital cost | Yes | Sometimes |  |
| Installation/implementation | Yes | Yes |  |
| Direct labor | Yes | Embedded in price |  |
| Indirect labor/management overhead | Yes | Reduced but not zero |  |
| Training | Yes | Often yes |  |
| Maintenance and support | Yes | Sometimes bundled |  |
| Consumables/materials | Yes | Sometimes bundled |  |
| Downtime/quality cost | Yes | Yes |  |
| Contract administration/vendor management | No | Yes |  |
| Transition/switching cost | N/A | Yes (entry and exit) |  |
| Disposal/decommissioning/exit cost | Yes | Yes |  |
| Opportunity cost of capital | Yes | Yes |  |

[Unverified] Organizations frequently underestimate contract administration and vendor management overhead on the buy side, since this cost is diffuse across procurement, legal, and operational staff rather than appearing as a single line item — this checklist row exists specifically to force that reconciliation.

### Section 3: Financial Methodology Integrity

- [ ] Is a consistent discount rate applied across both options, and is the rate's source (e.g., weighted average cost of capital) documented?
- [ ] Are cash flows expressed in consistent terms (nominal vs. real; inflation-adjusted or not) across the full horizon?
- [ ] Has Net Present Value (NPV) or an equivalent time-adjusted metric been calculated, rather than relying on simple undiscounted cost totals?
- [ ] Are tax effects (depreciation shields, tax treatment of lease vs. capital expenditure) either included or explicitly and reasonably excluded?
- [ ] Has currency and geographic cost variation been normalized, if the comparison spans multiple markets?

$$NPV = \sum_{t=0}^{n} \frac{CF_t}{(1+r)^t}$$

where $CF_t$ is the net cost cash flow in period $t$ and $r$ is the discount rate.

### Section 4: Assumptions and Data Quality

- [ ] Is every input assumption (labor rates, escalation percentages, utilization rates, vendor pricing) sourced and dated?
- [ ] Are assumptions that materially affect the outcome flagged and separated from assumptions that are immaterial to the conclusion?
- [ ] Has stale data (e.g., vendor quotes older than a defined threshold, commonly 6–12 months) been refreshed or explicitly caveated?
- [ ] Is there a documented log distinguishing verified facts from estimated or inferred figures?

### Section 5: Sensitivity and Risk Validation

- [ ] Has a sensitivity analysis been run on at least the three or four highest-impact assumptions?
- [ ] Has a breakeven point been identified for the key assumption(s) driving the recommendation?
- [ ] Does the recommendation hold under a reasonable worst-case scenario, or is it flagged as marginal if it does not?
- [ ] Are qualitative risks (vendor viability, regulatory change, supply chain disruption) listed even where they cannot be fully monetized?

### Section 6: Qualitative and Strategic Factors

- [ ] Has core competency alignment been assessed (is this function a source of competitive differentiation)?
- [ ] Has capacity/scalability feasibility been assessed independent of cost?
- [ ] Has vendor lock-in and switching cost risk been evaluated for the buy option?
- [ ] Have organizational change and workforce impacts been identified, particularly where the decision affects headcount or required new skill sets?
- [ ] Has data security, intellectual property, or regulatory exposure been assessed where relevant?

### Section 7: Output and Communication Readiness

- [ ] Does the comparative summary table use a consistent format and cost taxonomy across both options?
- [ ] Is there a single, clearly stated headline recommendation, rather than an ambiguous "it depends" without further resolution?
- [ ] Have both quantitative and qualitative findings been reconciled explicitly, particularly where they point in different directions?
- [ ] Has the analysis been reviewed by at least one party independent of the team that built the model (peer or technical review)?
- [ ] Is the full model and assumptions log retained and referenced as an appendix or attachment for auditability?

### Checklist Application Workflow

```mermaid
flowchart TD
    A[Model Construction Complete] --> B[Apply Scope & Cost Category Checklist]
    B --> C{Gaps Found?}
    C -->|Yes| D[Return to Model for Revision]
    D --> B
    C -->|No| E[Apply Methodology & Assumptions Checklist]
    E --> F{Gaps Found?}
    F -->|Yes| D
    F -->|No| G[Apply Sensitivity & Qualitative Checklist]
    G --> H{Gaps Found?}
    H -->|Yes| D
    H -->|No| I[Apply Output Readiness Checklist]
    I --> J[Proceed to Executive Briefing Draft]
```

### Example Use Case

**Example**

A facilities team evaluating whether to bring janitorial services in-house runs the checklist before finalizing their model. Section 2 flags that supervisory overhead for an in-house team had not been included, only direct cleaning staff wages. Section 5 flags that the sensitivity analysis had only tested labor cost escalation, not turnover-driven retraining cost, which turns out to be the second-largest driver of variance. Both gaps are corrected before the model proceeds to the executive briefing stage, materially narrowing the projected cost advantage of the in-house option from 18% to 6%.

**Conclusion**

A TCO analysis is only as credible as its weakest unexamined assumption. The checklist exists to surface that weakness before a stakeholder does, converting an internally consistent model into one that can withstand external scrutiny.

**Next Steps**

- Cost Taxonomy Design for Make-or-Buy Models
- Discount Rate Selection and Net Present Value Methodology for TCO
- Sensitivity and Scenario Analysis Techniques for Capital Decisions
- Peer Review Protocols for Financial Models
- Executive Briefing and Recommendation Memo Construction
- Vendor Quote Validation and Data Currency Standards
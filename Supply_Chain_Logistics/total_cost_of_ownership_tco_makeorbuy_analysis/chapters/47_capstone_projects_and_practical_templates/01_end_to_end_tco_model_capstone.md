## End to End TCO Model Capstone


### Overview

This capstone item provides a complete, self-contained, end-to-end Total Cost of Ownership (TCO) modeling template that integrates the methodology, formulas, and structural lessons covered throughout this curriculum into a single reusable analytical framework. Rather than presenting a new case study, this item is a practical build guide: a step-by-step specification for constructing a comprehensive TCO model from intake through final recommendation, suitable for direct application to a practitioner's own real-world Make-or-Buy or capital investment decision.

### Capstone Structure

```mermaid
flowchart TD
    A[Phase 1: Decision Intake and Scoping] --> B[Phase 2: Baseline Cost Structure Definition]
    B --> C[Phase 3: Relevant Cost Isolation]
    C --> D[Phase 4: Capital and Opportunity Cost Integration]
    D --> E[Phase 5: Risk-Adjustment Layer]
    E --> F[Phase 6: Discounted Multi-Year TCO Calculation]
    F --> G[Phase 7: Qualitative and Strategic Fit Overlay]
    G --> H[Phase 8: Sensitivity Analysis]
    H --> I[Phase 9: Final Recommendation and Documentation]
    I --> J[Phase 10: Post Implementation Review Planning]
```

### Phase 1: Decision Intake and Scoping

Before any calculation begins, define the decision boundary precisely:

- **Decision statement**: A single clear sentence stating exactly what is being decided (e.g., "Whether to continue in-house production of Component X or transition to External Supplier Y").
- **Decision horizon**: The number of years over which the TCO comparison will be modeled, chosen to match the underlying asset or contract life (a single component may warrant a 3–5 year horizon; a facility or major equipment decision may warrant 10–25 years, as seen in the life cycle costing and energy investment cases).
- **Options under consideration**: Explicitly enumerate every option being compared — not just a binary Make/Buy, but any credible variant (e.g., dual-sourcing, phased transition, hybrid retained-relationship models), since several case studies in this curriculum ultimately selected a hybrid option rather than a pure Make or pure Buy.
- **Decision-forcing event**: Identify what is triggering the need for this decision now (a capital refresh deadline, a lease expiration, a vendor price increase, an audit finding), since this context often constrains the feasible timeline for analysis and implementation.

### Phase 2: Baseline Cost Structure Definition

Build a complete cost inventory for each option under consideration, organized by standard life cycle costing categories consistent with IEC 60300-3-3 structure:

| Cost Category | Description | Applies To |
| --- | --- | --- |
| Acquisition | Purchase price, capital investment, initial licensing, procurement process cost | All options |
| Implementation/Transition | One-time setup, migration, qualification, training | Options representing a change from current state |
| Operating | Ongoing consumables, energy, labor, subscription/licensing fees | All options |
| Maintenance | Preventive/corrective maintenance, support contracts, rework | All options |
| Disposal/Exit | Decommissioning, contract termination, data portability, salvage value | All options, particularly emphasized per public sector guidance norms |

### Phase 3: Relevant Cost Isolation

Apply the relevant-cost/differential-cost principle demonstrated in the manufacturing case study: explicitly separate costs that differ between options (relevant) from costs that are identical regardless of the decision or are sunk (irrelevant), and exclude the latter from the comparison entirely.

$$Relevant\ Cost_{option} = Total\ Cost_{option} - Sunk\ Costs - Common\ Costs\ Across\ All\ Options$$

Document this exclusion explicitly in the model rather than silently omitting sunk costs, so reviewers can verify the exclusion logic rather than simply trusting a final number.

### Phase 4: Capital and Opportunity Cost Integration

Given the recurring pattern (identified in the lessons-learned synthesis) that capital avoidance is frequently the decisive factor, this phase requires explicit, prominent treatment:

- **Capital investment required**: State clearly for each option whether new capital investment is required, and its amount.
- **Capital avoided**: State clearly whether choosing a given option avoids capital investment that would otherwise be required (e.g., avoiding a hardware refresh, avoiding new equipment purchase).
- **Opportunity cost of freed capacity or resources**: If an option frees capacity, labor, or facility space with genuine alternative productive use, quantify and credit that value to the option, as demonstrated in the manufacturing Make-or-Buy case.

### Phase 5: Risk-Adjustment Layer

$$TCO_{risk-adjusted} = TCO_{nominal} + \sum_{i=1}^{n} P_i \times I_i + C_{mitigation}$$

For each option, identify 3–5 specific, named risk events (not generic "risk" line items), estimate a probability and impact for each within the decision horizon, and sum their expected value contribution. Document the source or reasoning behind each probability/impact estimate (structured scenario workshop, historical organizational data, industry benchmark) so the estimate's basis is auditable rather than presented as an unsupported number.

```mermaid
flowchart LR
    A[Identify Named Risk Events Per Option] --> B[Estimate Probability - P sub i]
    A --> C[Estimate Impact if Realized - I sub i]
    B --> D[Calculate Expected Value: P times I]
    C --> D
    D --> E[Sum Across All Identified Risks]
    E --> F[Add to Nominal TCO]
    F --> G[Risk-Adjusted TCO Per Option]
```

### Phase 6: Discounted Multi-Year TCO Calculation

$$TCO_{option} = C_{acq} + C_{transition} + \sum_{t=1}^{n} \frac{C_{op,t} + C_{maint,t}}{(1+r)^t} + \frac{C_{disposal,n} - S_{salvage,n}}{(1+r)^n} + Risk_{adjustment}$$

- Select a discount rate appropriate to the context: an organizationally mandated internal rate for private-sector decisions, or the applicable jurisdiction's published public-sector discount rate policy (e.g., consistent with OMB Circular A-94-style guidance) for public sector decisions.
- If volumes, usage, or costs are expected to change materially over the horizon (growth or decline), model year-by-year variation explicitly rather than applying a single flat annual figure, particularly important given the fixed-cost-versus-variable-cost pattern identified in the lessons-learned synthesis.

### Phase 7: Qualitative and Strategic Fit Overlay

Following the pattern demonstrated across every case study in this curriculum, pair the quantitative result with an explicit qualitative assessment using a structured scorecard:

| Qualitative Criterion | Assessment Approach |
| --- | --- |
| Strategic/core competency fit | Is this function/asset a genuine differentiator, or commoditized? |
| Organizational capability and governance readiness | Does the organization have adequate oversight capacity for the chosen option (particularly relevant for Buy/outsource options, per the backsourcing case's governance-gap lesson)? |
| Schedule/implementation risk relative to any hard deadline | Does a decision-forcing event (lease expiration, vendor end-of-life) constrain which option is feasible regardless of marginal cost differences? |
| Workforce and organizational change impact | Has a transition plan been assessed, not merely treated as a cost externality? |

### Phase 8: Sensitivity Analysis

Identify the 2–3 most uncertain or impactful inputs in the model (commonly: discount rate, volume/growth forecast, and the largest risk-adjustment probability/impact estimate) and test how much each would need to change before the model's ranking of options reverses. Document this explicitly as a "breakeven" or "tipping point" value for each tested input, rather than only presenting a single base-case result.

```mermaid
flowchart TD
    A[Identify Top 2-3 Uncertain Inputs] --> B[Test Range of Plausible Values for Each]
    B --> C{Does Ranking of Options Change?}
    C -- Yes, at Identifiable Threshold --> D[Document Breakeven/Tipping Point]
    C -- No, Ranking Robust Across Range --> E[Document Robustness Finding]
    D --> F[Present Both Base Case and Sensitivity Findings]
    E --> F
```

### Phase 9: Final Recommendation and Documentation

Assemble the complete business case incorporating all prior phases into a single defensible document:

- Base-case TCO comparison (discounted, risk-adjusted) across all options
- Explicit statement of sunk/excluded costs and the reasoning for exclusion
- Sensitivity analysis findings and any identified breakeven points
- Qualitative/strategic fit scorecard results
- Final recommendation, explicitly noting whether it aligns with or diverges from the pure lowest-TCO option, and if diverging, the specific qualitative reasoning that justifies the divergence (as in the public sector procurement case, where implementation-risk weighting legitimately outweighed a competing option's cost advantage)

### Phase 10: Post Implementation Review Planning

Before finalizing the business case, explicitly schedule the future Post Implementation Review checkpoints (early-warning check, formal PIR, and any long-horizon mid-life check for multi-year assets), and specify which original projections and assumptions will be the specific comparison basis for that future review — directly building the feedback loop described in the Post Implementation Review methodology item, and avoiding the delayed-reassessment failure pattern illustrated in the backsourcing case study.

### Capstone Template Checklist

Use this as a final completeness check before presenting any TCO/Make-or-Buy business case built using this framework:

- [ ] Decision statement, horizon, and all credible options (including hybrids) explicitly stated
- [ ] Complete cost inventory built across acquisition, transition, operating, maintenance, and disposal/exit categories for every option
- [ ] Sunk and common costs explicitly identified and excluded, with reasoning documented
- [ ] Capital investment and capital avoidance explicitly quantified and prominently weighted
- [ ] Opportunity cost of freed capacity/resources quantified where applicable
- [ ] 3–5 named risk events per option with sourced probability/impact estimates
- [ ] Appropriate discount rate selected and justified for the specific context
- [ ] Year-by-year variation modeled where growth/decline is material
- [ ] Qualitative/strategic fit scorecard completed alongside financial analysis
- [ ] Sensitivity analysis conducted on top uncertain inputs with breakeven points documented
- [ ] Final recommendation explicitly reconciles financial and qualitative findings
- [ ] Post Implementation Review checkpoints and comparison basis scheduled in advance

### Common Pitfalls

- Skipping Phase 1's explicit scoping step and proceeding directly to calculation, resulting in an analysis that compares poorly matched or ambiguously defined options.
- Treating this ten-phase structure as requiring equal depth on every decision; per the proportionality principle covered in public sector guidance, a low-complexity decision may warrant a lighter-weight pass through these phases rather than full rigor on each one.
- Completing the quantitative phases (2–6) thoroughly while treating the qualitative overlay (Phase 7) as an afterthought, repeating the incomplete-business-case pattern flagged throughout this curriculum's case studies.
- Presenting only a single base-case number without the sensitivity analysis from Phase 8, leaving decision-makers unable to assess how much confidence to place in the recommendation.
- Omitting Phase 10 entirely, repeating the delayed-reassessment failure pattern that allowed the backsourcing case's problems to compound for years before formal action.

### Next Steps

- Apply this ten-phase template to a real, current Make-or-Buy or capital investment decision in your own organization, using your personal TCO toolkit's reusable templates to accelerate Phases 2 through 6.
- Use the capstone checklist as a peer-review or self-review gate before presenting any TCO business case to decision-makers.
- Schedule the Phase 10 Post Implementation Review checkpoints in your calendar or project management system at the time the decision is made, not as a future action item to be defined later.
- Revisit the lessons-learned pattern recognition item periodically while building a new model, using it as a checklist of likely blind spots specific to the type of decision being analyzed.
## Common Objectives and Success Metrics


### Overview

A make-or-buy analysis requires an explicit definition of what "success" means before the decision is made, not after. Without pre-defined objectives and metrics, post-implementation review (established as Phase 9 of the decision lifecycle) has no baseline against which to evaluate outcomes, and stakeholders retroactively justify whichever result occurred. This section catalogs the standard categories of objectives pursued through make-or-buy decisions and the metrics used to measure whether each objective was achieved.

### Categories of Objectives

**Key Points**

Make-or-buy decisions are rarely driven by a single objective; in practice, organizations pursue a weighted combination of the following categories, with the weighting itself determined by the decision-rights process:

| Objective Category | Typical Driver | Favors |
| --- | --- | --- |
| Cost minimization | Budget pressure, margin improvement | Whichever option has lower TCO |
| Speed to market | Competitive pressure, revenue timing | Buy (usually) |
| Quality and reliability | Customer experience, SLA commitments | Depends on vendor maturity vs. internal capability |
| Strategic control / IP ownership | Competitive differentiation, regulatory requirement | Build (usually) |
| Risk reduction | Compliance, vendor concentration concerns | Depends on risk type |
| Scalability and flexibility | Growth planning, uncertain future demand | Depends on architecture |
| Talent and capability development | Long-term organizational capacity building | Build (usually) |

### Cost Minimization Objectives and Metrics

- **Metric: Realized TCO vs. Modeled TCO**. The primary lagging indicator — computed at the Phase 9 post-implementation review by comparing actual direct, indirect, and opportunity costs against the Phase 5 model.

$$\text{TCO Variance} = \frac{TCO_{\text{actual}} - TCO_{\text{modeled}}}{TCO_{\text{modeled}}} \times 100\%$$

- **Metric: Cost per unit of output**. Normalizes total cost against a relevant volume measure (e.g., cost per transaction processed, cost per user seat, cost per API call) to enable comparison across options with different absolute scale.
- **Metric: Budget predictability (variance of actual spend around forecast)**. A "buy" decision with a fixed subscription fee typically scores well here; a "build" decision is more exposed to estimation variance, particularly in the first delivery cycle.

`[Inference]` Cost minimization metrics are the easiest to quantify but the most prone to narrow framing — a model that captures only license fees vs. engineering salary, while omitting opportunity cost and indirect overhead, will show favorable "cost minimization" results for whichever option was already preferred, independent of true economic outcome.

### Speed to Market Objectives and Metrics

- **Metric: Time-to-value (TTV)**. Elapsed time from decision approval to the capability being usable in production, measured in weeks or months.
- **Metric: Time-to-first-customer-impact**. A stricter variant of TTV measuring when the capability first produces a measurable effect on a customer-facing metric (conversion rate, retention, satisfaction score) rather than merely reaching internal production status.
- **Metric: Roadmap displacement**. The opportunity cost of delayed adjacent work, measured as the number of other planned features/initiatives delayed by the engineering resources committed to a "build" option.

**Example**: If a "buy" option achieves production readiness in 6 weeks versus a "build" estimate of 20 weeks, the Time-to-Value differential of 14 weeks should be assigned an explicit cost (revenue delay, competitive exposure) and incorporated into the TCO opportunity-cost line, not treated as a separate unweighted qualitative factor.

### Quality and Reliability Objectives and Metrics

- **Metric: Service Level Objective (SLO) attainment**. Availability (e.g., 99.9% uptime), latency percentiles (p50/p95/p99), and error rate, measured post-implementation against the Phase 2 non-functional requirements.
- **Metric: Defect/incident rate**. Number and severity of production incidents attributable to the chosen option in a defined period post-launch, benchmarked where possible against the previous system or a comparable industry baseline.
- **Metric: Mean Time to Recovery (MTTR)**. For a "buy" decision, MTTR is partly outside organizational control (dependent on vendor incident response); for a "build" decision, MTTR reflects internal operational maturity. This distinction matters when attributing responsibility for reliability outcomes.

`[Inference]` Quality metrics for a "buy" decision are only partially within organizational control, meaning a fair post-implementation review should distinguish vendor-caused quality shortfalls (relevant to future vendor selection) from integration-caused quality shortfalls (relevant to internal implementation practices).

### Strategic Control and IP Ownership Objectives and Metrics

- **Metric: Degree of customization achieved**. Percentage of required functional specifications met without vendor-imposed constraints, relevant primarily for "buy and customize" or hybrid options.
- **Metric: Data portability score**. A qualitative or semi-quantitative assessment of how easily organizational data could be extracted and migrated away from the chosen solution — directly informed by the contract exit clauses negotiated during Phase 7b.
- **Metric: IP ownership clarity**. Binary or categorical assessment of whether the organization holds full, partial, or no IP rights over the resulting system — most relevant when "outsourced build" is the selected option, since IP assignment terms in the development contract determine the actual outcome.

These metrics are inherently less quantifiable in dollar terms than cost or speed metrics, and organizations frequently convert them into a **weighted scorecard** contribution (as introduced in the enterprise decision-rule discussion) rather than attempting false precision through monetization.

### Risk Reduction Objectives and Metrics

- **Metric: Vendor concentration ratio**. Percentage of critical business capability dependent on a single vendor relationship; used to track whether a "buy" decision is increasing single-point-of-failure exposure across the organization's overall vendor portfolio, not just for the individual decision in isolation.
- **Metric: Compliance audit pass rate**. Whether the chosen option passes required regulatory or contractual audits (SOC 2, ISO 27001, industry-specific requirements) on the first attempt, and the remediation cost/time if not.
- **Metric: Key-person dependency**. For "build" options, the number of individuals with sufficient system knowledge to maintain it without significant onboarding/ramp time — a common latent risk that materializes as elevated cost or downtime upon staff attrition.

### Scalability and Flexibility Objectives and Metrics

- **Metric: Marginal cost of scale**. The incremental cost of serving the next unit of volume (next 1,000 users, next 1M transactions), which differs structurally between a "build" option (often near-zero marginal infrastructure cost beyond compute, but engineering effort for scaling work) and a "buy" option (often tiered/step-function pricing set by the vendor).
- **Metric: Option value / re-decision flexibility**. A qualitative assessment of how easily the organization could reverse or modify the decision if requirements change materially within the planning horizon — related to, but distinct from, the vendor lock-in and switching-cost considerations addressed separately in the decision-rights and lifecycle discussions.

### Talent and Capability Development Objectives and Metrics

- **Metric: Internal skill acquisition**. Number of engineers who gain demonstrable proficiency in a strategically relevant technology domain as a byproduct of a "build" decision — relevant when the decision is partly justified on the basis of long-term organizational capability building rather than the immediate capability alone.
- **Metric: Retention impact**. `[Speculation]` Some organizations informally track whether engineering retention improves following high-visibility build projects, on the theory that engineers value ownership of impactful systems; this causal link is difficult to isolate from other retention drivers and is not rigorously established in the available literature.

### Composite Success Scorecard

**Key Points**

Because objectives often conflict (cost minimization vs. speed to market vs. strategic control), mature organizations formalize a weighted composite scorecard evaluated at Phase 9 rather than judging success against a single metric:

$$\text{Success Score} = \sum_{i=1}^{n} w_i \cdot \text{NormalizedMetric}_i$$

where weights $w_i$ are set during Phase 2/6 (before the decision, to avoid post-hoc rationalization) and $\text{NormalizedMetric}_i$ scales each metric (cost variance, TTV, SLO attainment, etc.) onto a common 0–1 or 0–100 scale for aggregation.

```mermaid
flowchart LR
    A[Define Objectives - Phase 2/6] --> B[Assign Metric per Objective]
    B --> C[Assign Weight per Objective]
    C --> D[Capture Baseline/Target Values]
    D --> E[Execute Decision - Phase 7a/7b]
    E --> F[Measure Actuals - Phase 9]
    F --> G[Compute Composite Success Score]
    G --> H{Score Meets Threshold?}
    H -->|Yes| I[Confirm Decision - Update Playbook]
    H -->|No| J[Trigger Review - Possible Lifecycle Re-Entry]
```

### Common Pitfalls in Objective and Metric Setting

- **Post-hoc metric selection**: Defining success metrics after the decision is implemented, rather than during Phase 2/6, allows unconscious (or conscious) selection of whichever metrics make the actual outcome look favorable.
- **Single-metric optimization**: Judging a decision purely on cost while ignoring quality or speed outcomes (or vice versa) produces a distorted picture, since virtually every real make-or-buy decision involves trade-offs across categories.
- **Vanity metrics without a control or baseline**: Reporting an absolute figure (e.g., "99.9% uptime achieved") without a defined target or a comparison to the previous system's baseline provides limited evaluative value.
- **Ignoring measurement cost**: Some metrics (e.g., detailed cost-per-transaction attribution) require instrumentation investment to measure accurately; the cost of measurement itself should be a proportionate fraction of the decision's overall stakes.

**Related Topics**

- TCO Model Components: Direct Costs, Indirect Costs, and Opportunity Costs
- Post-Implementation Review Design and Variance Analysis
- Weighted Scorecard Methodologies for Multi-Criteria Decisions
- SLO/SLA Design and Vendor Contract Alignment
- Vendor Concentration Risk Management Across a Technology Portfolio
- Baseline and Target-Setting Practices for Technology Decisions
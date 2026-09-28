## Balancing Cost and Non Cost Criteria

### Overview

Balancing cost and non-cost criteria is the analytical discipline of integrating quantitative financial data — such as Total Cost of Ownership (TCO) — with qualitative or semi-quantitative factors like risk, strategic alignment, vendor reliability, and quality of service into a single, coherent decision framework. This balancing act sits at the core of make-or-buy analysis: a purely cost-driven decision can overlook material risks, while a purely qualitative decision can ignore fiscal discipline. The methods and principles here formalize how the trade-off between these two dimensions is structured, weighted, and defended.

### Why Balancing Is Necessary

**Key Points**

- Cost data (TCO) is objective, comparable, and auditable, but incomplete as a sole decision basis.
- Non-cost factors (quality, risk, strategic fit) are often decisive to long-term outcomes but resist precise quantification.
- Decisions based solely on cost risk selecting an option that is cheap upfront but costly in realized risk, poor support, or strategic misalignment.
- Decisions based solely on qualitative judgment risk being financially indefensible or perceived as biased.
- [Confirmed] This tension is the foundational rationale behind Best Value Evaluation and Multi-Criteria Decision Analysis methods, both of which formalize the cost/non-cost trade-off rather than leaving it implicit.

### Categorizing Criteria

#### Cost Criteria

Derived from TCO modeling, typically includes:

- Acquisition/purchase cost
- Implementation and integration cost
- Ongoing maintenance and support cost
- Training cost
- Decommissioning/exit cost
- Opportunity cost of capital tied up (relevant in Build vs. Buy comparisons)

Cost criteria are naturally quantitative and expressed in a common currency unit, making direct comparison straightforward — the primary analytical challenge is completeness and time-horizon consistency (e.g., discounting future costs appropriately) rather than incommensurability.

#### Non-Cost Criteria

Typically grouped into several sub-categories:

1. **Quality/Technical Fit** — how well the alternative meets functional and non-functional requirements
2. **Risk** — implementation risk, vendor viability risk, integration risk, security risk
3. **Strategic Value** — alignment with long-term organizational direction, flexibility, extensibility
4. **Vendor/Partner Factors** — reliability, support responsiveness, track record
5. **Organizational Impact** — change management burden, training requirements, disruption to operations

Non-cost criteria are frequently ordinal (ranked) or expressed on rating scales rather than ratio-scale monetary units, which creates the central analytical difficulty: they are not directly commensurable with cost figures.

### The Commensurability Problem

The central technical challenge in balancing cost and non-cost criteria is that they exist on fundamentally different measurement scales:

- Cost: ratio scale, monetary units, directly summable
- Non-cost: often ordinal or interval scale, unitless or scored (e.g., 1–10, Low/Medium/High)

Combining them requires either:

1. **Normalization** — converting all criteria to a common dimensionless scale (e.g., 0–1 or 0–100) before combining
2. **Monetization** — attempting to express non-cost factors in monetary terms (e.g., assigning a dollar-equivalent risk cost to "Implementation Risk")
3. **Separate presentation with trade-off narrative** — keeping cost and non-cost scores distinct and requiring an explicit, documented judgment call rather than a single blended score

[Inference] Monetization is generally considered the most rigorous approach when feasible, since it preserves a single unit of analysis, but it is often impractical for factors like strategic alignment or organizational culture fit, where a credible dollar-equivalent is difficult to defend — this is a recognized limitation discussed across procurement and decision-science literature rather than a fixed rule.

### Normalization Techniques

To combine differently-scaled criteria, raw values are typically normalized before weighting:

**Linear (Min-Max) Normalization**

$$x'_{ik} = \frac{x_{ik} - x_{i,min}}{x_{i,max} - x_{i,min}}$$

Scales each criterion to a 0–1 range based on the observed range of values across alternatives.

**Cost-Inversion for Cost Criteria**

Since lower cost is preferable (unlike most quality/benefit scores where higher is better), cost criteria are typically inverted during normalization:

$$x'_{ik} = \frac{x_{i,max} - x_{ik}}{x_{i,max} - x_{i,min}}$$

This ensures that, after normalization, a higher score consistently means "better" across all criteria — a necessary precondition before applying a Weighted Sum Model or similar aggregation.

### Weighting Approaches

Once normalized, criteria are combined using weights reflecting relative importance. Common elicitation techniques:

| Technique | Description |
| --- | --- |
| Direct Rating | Stakeholders directly assign percentage weights summing to 100% |
| SWING Weighting | Stakeholders rank the value of moving each criterion from its worst to best level, calibrating relative importance |
| SMART (Simple Multi-Attribute Rating Technique) | Combines direct rating with explicit value functions per criterion |
| Pairwise Comparison (AHP-style) | Derives weights from pairwise judgments with consistency checking |

**Key Points**

- Direct rating is fastest but most vulnerable to inconsistent or poorly calibrated stakeholder judgment.
- Pairwise comparison methods (AHP) provide the strongest internal consistency validation but require more analytical overhead.
- Weight elicitation should ideally occur *before* alternatives are scored, to reduce the risk of weights being reverse-engineered to favor a preferred outcome.

### Balancing Framework Diagram

```mermaid
flowchart TD
    A[Identify Cost Criteria via TCO Model] --> C[Normalize All Criteria to Common Scale]
    B[Identify Non-Cost Criteria: Quality, Risk, Strategic Fit] --> C
    C --> D[Elicit Criteria Weights]
    D --> E{Monetization Feasible?}
    E -->|Yes| F[Convert Non-Cost Factors to Dollar-Equivalent]
    E -->|No| G[Apply Weighted Normalized Scoring]
    F --> H[Combine into Single Monetary Comparison]
    G --> I[Combine into Single Weighted Score]
    H --> J[Document Trade-off Rationale]
    I --> J
    J --> K[Finalize Decision]
```

### Worked Example: Monetizing a Non-Cost Factor

**Example**

Suppose "Implementation Risk" is scored qualitatively as follows for two alternatives:

- Buy SaaS: Low risk (10% estimated probability of significant schedule/cost overrun)
- Build In-House: High risk (35% estimated probability of significant schedule/cost overrun)

If a significant overrun is estimated to cost an additional $150,000 in remediation and delay costs, the risk can be monetized as an expected value:

$$E[\text{Risk Cost}]_{SaaS} = 0.10 \times \$150{,}000 = \$15{,}000$$



$$E[\text{Risk Cost}]_{Build} = 0.35 \times \$150{,}000 = \$52{,}500$$

**Output**

These risk-adjusted figures ($15,000 for SaaS vs. $52,500 for Build) can now be added directly to each option's base TCO, producing a single risk-adjusted TCO figure that incorporates what was originally a qualitative risk rating. [Inference] The probability estimates themselves (10% and 35%) are illustrative inputs for this example; in practice, such estimates should be derived from historical project data, vendor track records, or structured expert elicitation rather than assumed, since the monetized output is only as credible as the underlying probability and impact estimates.

### Common Pitfalls

- **False precision**: Assigning a specific dollar value to a genuinely uncertain qualitative factor can create misleading confidence in the result if the underlying probability/impact estimates are weak.
- **Weight manipulation**: Adjusting weights after seeing preliminary scores to steer toward a predetermined outcome undermines the defensibility of the analysis.
- **Ignoring scale sensitivity**: Min-max normalization is sensitive to outliers — a single extreme alternative can compress the effective range for all others.
- **Treating all non-cost criteria as equally uncertain**: Some non-cost factors (e.g., contractually guaranteed SLA terms) are nearly as certain as cost figures, while others (e.g., "cultural fit") are highly subjective; treating them with equal rigor in a monetization exercise can be misleading.
- **Double-counting risk**: If risk is already reflected in a vendor's price (e.g., a risk premium built into a fixed-price contract), separately adding a risk adjustment can overstate the true risk-adjusted cost.

### Choosing Between Monetization and Multi-Criteria Scoring

| Consideration | Favors Monetization | Favors Multi-Criteria Scoring |
| --- | --- | --- |
| Non-cost factor has a clear causal cost link (e.g., downtime, delay) | Yes | — |
| Non-cost factor is strategic/qualitative (e.g., brand alignment) | — | Yes |
| Decision-makers want a single bottom-line number | Yes | — |
| Stakeholders have diverging values/priorities that resist reduction to dollars | — | Yes |
| Regulatory/audit environment demands transparent, separable rationale | — | Often preferred |

**Conclusion**

Balancing cost and non-cost criteria requires deliberately choosing how to bridge the measurement gap between objective financial data and subjective qualitative judgment — whether through monetization, normalization and weighted scoring, or explicit separate presentation with narrative trade-off analysis. The right approach depends on how directly a non-cost factor translates into financial impact and how much analytical rigor and transparency the decision context demands. This balancing discipline underlies both Best Value Evaluation and broader Multi-Criteria Decision Analysis methods applied to make-or-buy decisions.

**Related Topics**

- Multi-Criteria Decision Analysis Methods
- Best Value Evaluation
- Analytic Hierarchy Process
- Risk-adjusted Total Cost of Ownership modeling
- Criteria weighting elicitation techniques (SWING, SMART, pairwise comparison)
- Expected value analysis for risk quantification
## Risk Assessment Methods: Likelihood, Impact, and Detectability


### Overview

Risk assessment methods based on likelihood, impact, and detectability provide a structured, comparable way to score and prioritize the diverse risk types covered elsewhere in this chapter — operational, quality, capacity, financial, geopolitical, climate, pandemic, cyber, labor, physical security, and reputational — on a common scale. Rather than treating each risk type's severity as a purely qualitative judgment, these methods decompose risk into component dimensions that can be scored, multiplied, or otherwise combined into a single prioritization metric, most commonly a **Risk Priority Number (RPN)**.

### Core Dimensions

#### Likelihood (Occurrence)

Likelihood, sometimes called occurrence, quantifies the probability or frequency with which a given risk event is expected to occur within a defined time horizon.

- **Qualitative scales**: ordinal categories such as Rare, Unlikely, Possible, Likely, Almost Certain, typically mapped to a numeric scale (e.g., 1–5) for scoring purposes.
- **Quantitative estimation**, where historical incident frequency data exists (e.g., a supplier's historical on-time delivery failure rate, a region's historical natural disaster frequency), expressed as a probability per unit time, such as $P(event) = \frac{Number\ of\ occurrences}{Total\ time\ periods\ observed}$.
- **Expert elicitation**, used where historical data is sparse or the risk is novel (e.g., an emerging geopolitical scenario), typically structured through techniques such as Delphi method consensus-building among subject matter experts to reduce individual bias.

#### Impact (Severity)

Impact, or severity, quantifies the magnitude of consequence if the risk event occurs, typically assessed across multiple consequence categories rather than a single dimension.

- **Financial impact**: direct cost (expediting, rework, penalty clauses), revenue loss (stockout, lost sales), and indirect cost (increased future risk premium, insurance rate impact).
- **Operational impact**: duration of disruption, scope (single SKU vs. entire product line vs. entire facility), and recovery time.
- **Reputational impact**: qualitative but scorable based on anticipated media/stakeholder reaction severity and duration.
- **Safety and regulatory impact**: potential for injury, regulatory penalty, or loss of operating license, often treated as a separate, non-tradeable severity ceiling in some frameworks (i.e., a risk with severe safety impact may be automatically escalated regardless of its calculated composite score).

#### Detectability

Detectability quantifies how likely existing controls are to identify the risk condition **before** it manifests as a realized disruption, distinguishing it from likelihood (probability of occurrence) and impact (consequence if it occurs).

- **High detectability**: risks with strong leading indicators and monitoring coverage (e.g., a supplier's declining financial ratios tracked through continuous credit monitoring).
- **Low detectability**: risks with weak or absent leading indicators, or monitoring gaps (e.g., sub-tier ethical violations with no established traceability program, or a zero-day cyber vulnerability with no prior signature).
- Detectability is typically scored inversely: a *lower* detectability score corresponds to a *higher* residual risk, since undetected risks cannot be proactively mitigated before impact.

### Composite Scoring: The Risk Priority Number (RPN)

The most widely used composite method, adapted from Failure Mode and Effects Analysis (FMEA) methodology, combines the three dimensions multiplicatively:

$$RPN = Likelihood \times Impact \times Detectability$$

Each dimension is typically scored on a common ordinal scale (commonly 1–10 or 1–5), producing an RPN range used to rank and prioritize risks for mitigation investment. A risk with a lower detectability score contributes to a *higher* RPN under the inverse-scoring convention described above, reflecting elevated residual exposure from the control gap.

```mermaid
flowchart TD
    A[Identify risk event] --> B[Score Likelihood: 1-10]
    A --> C[Score Impact: 1-10]
    A --> D[Score Detectability: 1-10, inverse scale]
    B --> E[Calculate RPN = L x I x D]
    C --> E
    D --> E
    E --> F{RPN exceeds threshold?}
    F -- Yes --> G[Prioritize for mitigation investment]
    F -- No --> H[Monitor at baseline cadence]
```

[Inference] The specific numeric threshold used to trigger mandatory mitigation action is organization- and industry-specific, and no universal RPN cutoff applies across all contexts.

### Alternative and Complementary Frameworks

#### Two-Dimensional Risk Matrix

A simpler, widely used alternative plots only **Likelihood** against **Impact** on a grid (commonly 5×5), omitting detectability as a separate axis. This approach is faster to apply and easier to communicate visually but does not distinguish between a well-monitored risk and a blind-spot risk of otherwise identical likelihood and impact, which is the specific gap the three-dimensional RPN method is designed to close.

#### Value at Risk (VaR) and Expected Loss Methods

Where sufficient quantitative data exists, likelihood and impact can be combined probabilistically rather than through ordinal scoring:

$$Expected\ Loss = \sum_{i} P(event_i) \times Impact(event_i)$$

This approach is more data-intensive but produces a monetized output directly comparable to mitigation investment cost, supporting a more direct cost-benefit justification than an ordinal RPN score, which is inherently relative rather than monetized. [Inference] The practical applicability of this method depends heavily on data quality and historical event frequency, and is less reliable for low-frequency, high-impact "black swan" style events such as rare geopolitical shocks.

#### Bowtie Analysis

A visual method that separates a risk event into its **preventive controls** (left side, addressing likelihood reduction) and its **mitigative/recovery controls** (right side, addressing impact reduction) around a central "top event," making it particularly useful for communicating the specific control gaps that a detectability score is meant to summarize numerically.

### Application Across Risk Types

| Risk Type | Likelihood Estimation Basis | Detectability Consideration |
| --- | --- | --- |
| Operational | Historical downtime/defect frequency | Generally high (OEE, SPC provide strong signals) |
| Supplier Financial | Credit score trend, Altman Z-Score trend | Moderate to high with continuous monitoring; low for private, unmonitored suppliers |
| Geopolitical | Country risk indices, scenario probability | Variable; conflict escalation often low detectability, tariff policy often moderate |
| Climate/Natural Disaster | Historical hazard frequency, climate model projection | High for acute events with forecast lead time; low for sudden-onset events (earthquake) |
| Cyber | Threat intelligence-informed estimation | Highly variable; known vulnerability classes high, zero-day exploits very low |
| Reputational/Ethical | Sub-tier audit coverage, historical violation base rates | Often low without dedicated traceability programs |

### Practical Considerations and Limitations

- **Scoring subjectivity**: ordinal scales for likelihood, impact, and detectability rely on assessor judgment, and inter-rater consistency typically requires calibration sessions or defined scoring rubrics to be meaningful for cross-supplier or cross-risk-type comparison.
- **Multiplicative scoring artifacts**: because RPN is a product of three scores, different combinations of likelihood, impact, and detectability can produce an identical RPN despite representing meaningfully different risk profiles (e.g., high-likelihood/low-impact vs. low-likelihood/high-impact), which is why some frameworks apply a severity floor that overrides the composite score for the highest-impact categories (such as safety risk) regardless of calculated RPN.
- **Dynamic reassessment requirement**: all three dimensions can shift over time (a new monitoring capability improves detectability; a geopolitical event changes likelihood), so RPN and matrix-based assessments are generally treated as living scores requiring a defined reassessment cadence rather than a one-time calculation.

**Next Steps**

- Failure Mode and Effects Analysis (FMEA) Methodology in Supply Chain Context
- Risk Matrix Design and Threshold Calibration
- Bowtie Analysis for Control Gap Visualization
- Expected Loss Modeling and Value at Risk Applications in Procurement
- Building a Cross-Risk-Type Composite Supplier Risk Score
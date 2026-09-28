## Weighted Scoring Models

### Definition and Scope

A Weighted Scoring Model (WSM) is a decision-support technique that evaluates alternatives against multiple criteria by scoring each alternative on each criterion, applying a weight reflecting each criterion's relative importance, and aggregating the weighted scores into a single composite value used to rank the alternatives. WSM is the most widely used practical implementation of Multi-Criteria Decision Analysis (MCDA), and is the natural mechanism through which the tangible benefit categories (productivity, revenue, quality, CX/retention), intangible benefits, optionality value, and CBA/CEA outputs covered elsewhere in this chapter are combined into a single, defensible Make-or-Buy recommendation.

Where Cost Benefit Analysis forces every input into monetary terms and Cost Effectiveness Analysis compares cost against a single non-monetary outcome, WSM explicitly accommodates multiple criteria of different types and units simultaneously — dollar figures, ordinal intangible scores, binary compliance flags — without requiring they first be converted into a common unit. This makes WSM the integration layer that resolves the CBA/CEA/intangible-valuation outputs from prior topics into one decision.

### Core Formula

**Simple Additive Weighting (SAW)** — the standard weighted scoring formula:

$$S_i = \sum_{j=1}^{n} w_j \times s_{ij}$$

Where $S_i$ is the composite score for alternative $i$, $w_j$ is the weight assigned to criterion $j$ (with $\sum_{j=1}^{n} w_j = 1$), and $s_{ij}$ is the normalized score of alternative $i$ on criterion $j$.

**Normalization** is required before weighting, since raw criterion values are typically on incompatible scales (dollars, percentages, ordinal 1–5 scores). The standard linear normalization for a benefit criterion (higher raw value = better):

$$s_{ij} = \frac{x_{ij} - x_{j}^{min}}{x_{j}^{max} - x_{j}^{min}}$$

For a cost criterion (lower raw value = better), the normalization is inverted:

$$s_{ij} = \frac{x_{j}^{max} - x_{ij}}{x_{j}^{max} - x_{j}^{min}}$$

Where $x_{ij}$ is alternative $i$'s raw value on criterion $j$, and $x_j^{min}$, $x_j^{max}$ are the minimum and maximum raw values observed across all alternatives being compared for that criterion.

### Illustrative SVG: Weighted Scoring Model Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Weighted Scoring Model Structure (svg_diagram)</text>

<text x="150" y="60" font-size="12" font-weight="bold">Criteria</text>

<text x="330" y="60" font-size="12" font-weight="bold">Weight</text>

<text x="480" y="60" font-size="12" font-weight="bold">Option A Score</text>

<text x="650" y="60" font-size="12" font-weight="bold">Option B Score</text>

<line x1="40" y1="70" x2="730" y2="70" stroke="#333" />

<text x="150" y="100" font-size="11">TCO (5yr, inverted)</text>

<text x="330" y="100" font-size="11" text-anchor="middle">0.30</text>

<rect x="440" y="88" width="80" height="14" fill="`#3498db`" opacity="0.3" />

<rect x="440" y="88" width="56" height="14" fill="`#3498db`" />

<text x="530" y="100" font-size="10">0.70</text>

<rect x="610" y="88" width="80" height="14" fill="`#3498db`" opacity="0.3" />

<rect x="610" y="88" width="40" height="14" fill="`#3498db`" />

<text x="700" y="100" font-size="10">0.50</text>

<text x="150" y="140" font-size="11">Productivity Gain</text>

<text x="330" y="140" font-size="11" text-anchor="middle">0.20</text>

<rect x="440" y="128" width="80" height="14" fill="`#27ae60`" opacity="0.3" />

<rect x="440" y="128" width="48" height="14" fill="`#27ae60`" />

<text x="530" y="140" font-size="10">0.60</text>

<rect x="610" y="128" width="80" height="14" fill="`#27ae60`" opacity="0.3" />

<rect x="610" y="128" width="64" height="14" fill="`#27ae60`" />

<text x="700" y="140" font-size="10">0.80</text>

<text x="150" y="180" font-size="11">Optionality/Flexibility</text>

<text x="330" y="180" font-size="11" text-anchor="middle">0.15</text>

<rect x="440" y="168" width="80" height="14" fill="`#8e44ad`" opacity="0.3" />

<rect x="440" y="168" width="72" height="14" fill="`#8e44ad`" />

<text x="530" y="180" font-size="10">0.90</text>

<rect x="610" y="168" width="80" height="14" fill="`#8e44ad`" opacity="0.3" />

<rect x="610" y="168" width="32" height="14" fill="`#8e44ad`" />

<text x="700" y="180" font-size="10">0.40</text>

<text x="150" y="220" font-size="11">CX / Retention Effect</text>

<text x="330" y="220" font-size="11" text-anchor="middle">0.20</text>

<rect x="440" y="208" width="80" height="14" fill="`#e67e22`" opacity="0.3" />

<rect x="440" y="208" width="40" height="14" fill="`#e67e22`" />

<text x="530" y="220" font-size="10">0.50</text>

<rect x="610" y="208" width="80" height="14" fill="`#e67e22`" opacity="0.3" />

<rect x="610" y="208" width="56" height="14" fill="`#e67e22`" />

<text x="700" y="220" font-size="10">0.70</text>

<text x="150" y="260" font-size="11">Institutional Trust</text>

<text x="330" y="260" font-size="11" text-anchor="middle">0.15</text>

<rect x="440" y="248" width="80" height="14" fill="`#c0392b`" opacity="0.3" />

<rect x="440" y="248" width="64" height="14" fill="`#c0392b`" />

<text x="530" y="260" font-size="10">0.80</text>

<rect x="610" y="248" width="80" height="14" fill="`#c0392b`" opacity="0.3" />

<rect x="610" y="248" width="40" height="14" fill="`#c0392b`" />

<text x="700" y="260" font-size="10">0.50</text>

<line x1="40" y1="285" x2="730" y2="285" stroke="#333" />
<text x="150" y="310" font-size="12" font-weight="bold">Composite Score</text>
<text x="480" y="310" font-size="13" font-weight="bold" fill="#27ae60">0.708</text>
<text x="650" y="310" font-size="13" font-weight="bold">0.610</text>
</svg>

### Weight Elicitation Methods

The reliability of a WSM depends heavily on how weights are derived, not just how scores are assigned. Common elicitation approaches:

**1. Direct Rating**

Stakeholders assign weights directly (e.g., "distribute 100 points across these criteria"). Simple to administer but prone to inconsistency, especially with more than 5–6 criteria, since stakeholders struggle to reason about many simultaneous trade-offs directly.

**2. Ranking-Based (Rank Sum / Rank Reciprocal)**

Stakeholders rank criteria in order of importance, and weights are derived mathematically from the rank order (e.g., rank sum: $w_j = \frac{n - r_j + 1}{\sum(n - r_j + 1)}$, where $r_j$ is criterion $j$'s rank). Reduces cognitive burden relative to direct rating but produces less granular weight differentiation.

**3. Pairwise Comparison (Analytic Hierarchy Process — AHP)**

Stakeholders compare criteria two at a time ("how much more important is Criterion A than Criterion B, on a 1–9 scale"), and weights are derived via eigenvector calculation from the resulting comparison matrix. Generally regarded as the most rigorous elicitation method because it produces a built-in consistency check (the Consistency Ratio, CR) that flags contradictory stakeholder judgments, at the cost of higher administration effort — pairwise comparisons scale as $\binom{n}{2}$, becoming burdensome beyond roughly 7–9 criteria.

$$CR = \frac{CI}{RI}, \quad CI = \frac{\lambda_{max} - n}{n - 1}$$

Where $\lambda_{max}$ is the principal eigenvalue of the pairwise comparison matrix, $n$ is the number of criteria, and $RI$ is a random-index benchmark value for matrices of that size. A $CR$ above approximately 0.10 is conventionally treated as indicating the stakeholder's judgments are too internally inconsistent to trust without revisiting the comparisons — **[Unverified]** the 0.10 threshold is the widely cited convention in AHP literature but is itself a rule of thumb rather than a mathematically derived cutoff, and some practitioners apply stricter or more lenient thresholds depending on decision stakes.

**4. Swing Weighting**

Stakeholders evaluate the practical importance of moving each criterion from its worst to best observed value across alternatives (the "swing"), which tends to produce weights more directly grounded in the actual decision context than abstract importance ratings, since it forces consideration of the criterion's realistic range rather than its importance in the abstract.

### Process Flow: WSM Construction Workflow

```mermaid
flowchart TD
    A[Define Alternatives to be Compared] --> B[Identify Decision Criteria]
    B --> C[Confirm Criteria are Mutually Exclusive and Collectively Relevant]
    C --> D[Elicit Weights: Direct / Rank / AHP / Swing]
    D --> E{AHP Consistency Ratio Acceptable?}
    E -->|No| D
    E -->|Yes| F[Score Each Alternative per Criterion]
    F --> G[Normalize Raw Scores]
    G --> H[Compute Weighted Composite Score per Alternative]
    H --> I[Rank Alternatives by Composite Score]
    I --> J[Sensitivity Analysis on Weights]
    J --> K{Ranking Stable Across Plausible Weight Ranges?}
    K -->|Yes| L[Present as Robust Recommendation]
    K -->|No| M[Flag as Weight-Sensitive; Present with Caveats]
```

### Sensitivity Analysis on Weights

Because weights are inherently subjective inputs — even when elicited via a rigorous method like AHP — a defensible WSM output requires demonstrating how sensitive the final ranking is to reasonable variation in the weights, not just presenting the composite scores under one fixed weight set:

- **One-at-a-time weight variation**: incrementally adjust one criterion's weight (redistributing the difference proportionally across the others) and observe whether the alternative ranking changes, identifying the weight range over which each alternative remains the top choice.
- **Tornado diagram**: visualizes which criteria's weight has the largest effect on the ranking outcome, directing stakeholder attention toward getting those specific weights right rather than treating all weight elicitation effort as equally important.
- **Extreme-scenario testing**: computing the composite ranking under a small number of plausible alternative weighting schemes reflecting different stakeholder priorities (e.g., a cost-prioritized scheme vs. a flexibility-prioritized scheme), to see whether the recommendation is robust across genuinely different value systems, not just minor numeric perturbation.

### Common Pitfalls

- **Criteria redundancy (double-counting)**: including multiple criteria that substantially overlap (e.g., "Customer Satisfaction" and "Net Promoter Score" as separate weighted criteria when they measure closely related constructs), which implicitly over-weights that underlying construct relative to the stated weights.
- **Scale compression artifacts**: normalizing scores using only the observed min/max across the specific alternatives being compared, which can produce a distorted spread if the alternatives happen to cluster closely on one criterion but differ widely on another — the composite score is sensitive to which alternatives happen to be included in the comparison set, not just their absolute merits.
- **False precision in scoring**: assigning scores to the second decimal place for criteria that are fundamentally ordinal or subjectively assessed (e.g., institutional trust, strategic alignment), implying a level of measurement precision the underlying judgment does not support.
- **Weight elicitation without stakeholder alignment**: deriving weights from a single decision-maker or a narrow group when the decision affects a broader stakeholder population, producing a composite score that reflects one perspective's priorities while presented as an objective ranking.
- **Skipping sensitivity analysis**: presenting the composite score ranking as definitive without testing whether it holds across plausible weight variation, which is the single most common methodological gap that undermines confidence in WSM outputs during stakeholder review.
- **Compensatory aggregation masking unacceptable criteria**: because SAW is fully compensatory (a very high score on one criterion can offset a very low score on another), an alternative that is unacceptable on a critical criterion (e.g., a security/compliance failure) can still achieve a high composite score — this is typically addressed by applying hard eliminatory thresholds ("gates") on critical criteria before WSM aggregation, rather than relying on the weighted composite alone to surface disqualifying weaknesses.

### Application to Make-or-Buy Decisions

| WSM Element | "Make" Consideration | "Buy" Consideration |
| --- | --- | --- |
| Typical criteria profile | Tends to score higher on customization fit, optionality/flexibility, and institutional knowledge capital | Tends to score higher on time-to-value, initial cost, and vendor-provided quality assurance maturity |
| Weight sensitivity | A "make" recommendation is often more sensitive to the weight placed on optionality and customization-fit criteria | A "buy" recommendation is often more sensitive to the weight placed on upfront cost and time-to-market criteria |
| Gating criteria relevance | Internal build may need a data-sovereignty/security gate reflecting internal control, or a capacity gate reflecting whether the team can realistically deliver | Vendor options may need a gate on data residency/compliance requirements, contract termination terms, or demonstrated reference-customer track record |

**[Inference]** Because Make-or-Buy composite scores are frequently close between alternatives once multiple criteria are weighted and normalized, sensitivity analysis on weights is particularly important in this specific decision type — a Make-or-Buy recommendation presented without demonstrated ranking stability across plausible weight ranges should be treated as provisional rather than conclusive.

### Key Points

- WSM aggregates multiple criteria of different types and units into a single composite score via normalized, weighted, additive scoring — the practical mechanism implementing MCDA.
- Weight elicitation method matters: AHP's pairwise comparison with a built-in consistency check is generally the most rigorous but highest-effort approach; swing weighting grounds weights in the actual decision context more directly than abstract importance ratings.
- Sensitivity analysis on weights (one-at-a-time variation, tornado diagrams, extreme-scenario testing) is required to establish whether a ranking is robust or merely an artifact of one specific weight set.
- SAW's fully compensatory nature means a critical disqualifying weakness can be masked by strong performance elsewhere unless hard gating thresholds are applied before aggregation.
- WSM is the natural integration layer for combining CBA/CEA monetary outputs with intangible and optionality scores from elsewhere in this chapter into one Make-or-Buy recommendation.

**Related Topics**

- Multi-Criteria Decision Analysis (MCDA) Weighting Methods
- Analytic Hierarchy Process (AHP) and Pairwise Comparison Consistency
- Cost Benefit Analysis
- Cost Effectiveness Analysis
- Valuing Intangible Benefits
- Gating Criteria and Disqualification Thresholds in Vendor Evaluation
## Multi Criteria Decision Analysis Methods


### Overview

Multi-Criteria Decision Analysis (MCDA), also called Multi-Criteria Decision Making (MCDM), is a family of structured methodologies for evaluating and ranking alternatives against multiple, often conflicting, criteria. In the context of Total Cost of Ownership (TCO) and make-or-buy analysis, MCDA methods allow decision-makers to combine quantitative cost data with qualitative factors — risk, strategic fit, vendor reliability, scalability — into a single, defensible comparative framework.

Unlike single-criterion optimization (e.g., "choose the lowest TCO"), MCDA explicitly models trade-offs, enabling organizations to justify decisions where the cheapest option is not necessarily the best option.

### Why MCDA Matters for TCO and Make-or-Buy Decisions

**Key Points**

- Pure TCO comparisons capture cost but ignore risk, quality, and strategic considerations.
- Make-or-buy decisions frequently involve stakeholders with different priorities (Finance vs. Engineering vs. Security).
- MCDA provides a transparent, auditable trail for how a final decision was reached — important for public-sector procurement, compliance, and governance reviews.
- Sensitivity analysis within MCDA frameworks reveals how robust a decision is to changes in criteria weighting.

### Categories of MCDA Methods

MCDA methods are broadly grouped into three families based on their underlying mathematical approach.

#### 1. Value/Utility-Based Methods

These methods assign a numerical utility or value score to each alternative based on weighted criteria, then aggregate into a single score.

**Weighted Sum Model (WSM)**

The simplest approach. Each alternative's score is:

$$S_k = \sum_{i=1}^{n} w_i \cdot x_{ik}$$

Where $w_i$ is the weight of criterion $i$, and $x_{ik}$ is the normalized performance of alternative $k$ on criterion $i$.

[Confirmed] WSM is valid only when criteria are measured on comparable (commensurable) scales, typically after normalization.

**Weighted Product Model (WPM)**

Rather than summing weighted values, WPM multiplies normalized ratios raised to the power of their weight:

$$S_k = \prod_{i=1}^{n} (x_{ik})^{w_i}$$

WPM is dimensionless and avoids some normalization pitfalls of WSM but is less intuitive to stakeholders.

**Multi-Attribute Utility Theory (MAUT)**

A more rigorous extension of WSM that models each criterion's utility as a function (often nonlinear) of its raw value, capturing diminishing returns or risk aversion, before combining via weighted aggregation. Requires elicitation of utility functions per criterion, which increases analytical overhead but improves accuracy when preferences are non-linear.

#### 2. Pairwise Comparison / Priority-Based Methods

**Analytic Hierarchy Process (AHP)**

Decomposes a decision into a hierarchy of goal, criteria, and alternatives, deriving weights via pairwise comparison matrices and eigenvector calculations, with a built-in Consistency Ratio (CR) to detect judgment errors. [Confirmed — CR threshold of ≤0.10 is the standard convention.]

**Analytic Network Process (ANP)**

A generalization of AHP that allows for dependencies and feedback loops between criteria and alternatives, rather than assuming a strict unidirectional hierarchy. Useful when criteria interact (e.g., "Vendor Reliability" influences "Implementation Risk").

#### 3. Outranking Methods

These methods compare alternatives pairwise without necessarily reducing everything to a single score, instead building a preference or outranking relation.

**ELECTRE (Elimination and Choice Expressing Reality)**

Establishes outranking relationships based on concordance (evidence supporting that one alternative is at least as good as another) and discordance (evidence against that claim) indices. Alternatives that cannot be clearly ranked remain "incomparable," which better reflects real decision ambiguity than forcing a strict ranking. [Inference — the value of preserving incomparability versus forcing a full ranking is a documented design trade-off discussed in MCDA literature, and practitioner opinion on its practical utility varies.]

**PROMETHEE (Preference Ranking Organization Method for Enrichment Evaluation)**

Builds pairwise preference degrees using a chosen preference function per criterion, then derives outranking flows (positive, negative, and net) to rank alternatives. PROMETHEE I provides a partial ranking; PROMETHEE II provides a complete ranking.

#### 4. Distance-Based / Ideal-Point Methods

**TOPSIS (Technique for Order Preference by Similarity to Ideal Solution)**

Ranks alternatives by their geometric distance from an ideal solution (best possible values across all criteria) and a negative-ideal solution (worst possible values). The alternative closest to the ideal and farthest from the negative-ideal is preferred:

$$C_k = \frac{D_k^-}{D_k^+ + D_k^-}$$

Where $D_k^+$ is the Euclidean distance to the ideal solution, $D_k^-$ is the distance to the negative-ideal solution, and $C_k$ is the relative closeness coefficient (higher is better).

### Comparative Summary Table

| Method | Approach | Handles Qualitative Data | Consistency Checking | Complexity |
| --- | --- | --- | --- | --- |
| WSM | Weighted sum | Limited | No | Low |
| WPM | Weighted product | Limited | No | Low |
| MAUT | Utility functions + weighted sum | Yes (via utility elicitation) | No | Medium-High |
| AHP | Pairwise comparison, eigenvector | Yes | Yes (CR) | Medium |
| ANP | Pairwise comparison with feedback | Yes | Yes (CR) | High |
| ELECTRE | Outranking (concordance/discordance) | Yes | No | High |
| PROMETHEE | Outranking flows | Yes | No | Medium-High |
| TOPSIS | Distance from ideal solution | Limited | No | Low-Medium |

### Method Selection Framework

```mermaid
flowchart TD
    A[Define Decision Problem] --> B{Are criteria commensurable / easily normalized?}
    B -->|Yes, simple case| C[Consider WSM or TOPSIS]
    B -->|No, mixed qualitative/quantitative| D{Need consistency validation of judgments?}
    D -->|Yes| E[Use AHP]
    D -->|No, but criteria interact| F[Use ANP]
    E --> G{Criteria have dependencies/feedback?}
    G -->|Yes| F
    G -->|No| H[Proceed with AHP synthesis]
    C --> I{Need partial ranking with incomparability allowed?}
    I -->|Yes| J[Use ELECTRE or PROMETHEE I]
    I -->|No, need full ranking| K[Use PROMETHEE II or TOPSIS]
```

### Application Workflow in a Make-or-Buy Context

**Example**

1. **Define the goal**: "Select optimal sourcing strategy for [capability]"
2. **Identify criteria**: Acquisition Cost, Maintenance Cost, Implementation Risk, Vendor Lock-in, Data Security, Time-to-Deploy
3. **Identify alternatives**: Build In-House, Buy SaaS, Buy On-Premise, Hybrid
4. **Select method(s)**:
   - Use TCO models to generate quantitative cost criteria
   - Use AHP or PROMETHEE to incorporate qualitative risk/strategic criteria
   - Cross-validate rankings using two different methods (e.g., AHP and TOPSIS) to test robustness
5. **Perform sensitivity analysis**: Vary criteria weights ±10-20% to observe rank stability
6. **Document and present**: Provide the full weighting rationale and consistency metrics as part of the procurement decision record

### Sensitivity and Robustness Analysis

**Key Points**

- A ranking that changes dramatically under small weight perturbations indicates a fragile decision that may warrant further stakeholder alignment before finalizing.
- Common technique: vary one criterion's weight while proportionally redistributing the remainder, then re-plot alternative rankings.
- [Unverified] The specific magnitude of "acceptable" rank instability is context-dependent and not standardized across MCDA literature; organizations typically define their own tolerance thresholds based on decision stakes.

### Common Pitfalls

- **Criteria double-counting**: including overlapping criteria (e.g., "Cost" and "Budget Impact") inflates their combined weight inadvertently.
- **Rank reversal**: in some methods (notably AHP in its original formulation), adding or removing an alternative can reverse the relative ranking of two unrelated alternatives. [Inference — this is a documented and debated critique in MCDA literature, with proposed variants such as the "ideal mode" or referenced normalization methods aimed at mitigating it.]
- **Over-precision in qualitative scoring**: applying false numerical precision to inherently subjective judgments can create a misleading appearance of rigor.
- **Ignoring consistency checks**: skipping validation (e.g., AHP's Consistency Ratio) risks basing decisions on contradictory judgments.

**Conclusion**

MCDA methods provide a structured, transparent bridge between quantitative TCO analysis and the qualitative, strategic considerations inherent in make-or-buy decisions. No single method is universally superior; selection depends on the nature of the criteria (commensurable vs. mixed), the need for consistency validation, whether criteria interact, and whether a full or partial ranking is required. Combining multiple methods for cross-validation is a common practice in high-stakes procurement decisions.

**Related Topics**

- Analytic Hierarchy Process (AHP) — detailed pairwise comparison methodology
- Sensitivity analysis and robustness testing in decision models
- Criteria weighting elicitation techniques (direct rating, SWING, SMART)
- Group decision-making and preference aggregation
- Fuzzy MCDA methods for handling uncertain or imprecise judgments
- Integrating Monte Carlo simulation with MCDA for risk-adjusted TCO scoring
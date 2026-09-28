## Applying Weighted Scoring to Sourcing Decisions

### Definition and Scope

Weighted scoring applied to sourcing decisions is a structured multi-criteria decision analysis technique that converts qualitative and quantitative evaluation factors — cost, risk, quality, strategic fit, supplier capability, and other decision-relevant dimensions — into a single comparable numeric score for each sourcing alternative. Where the risk scoring and heat map methodology developed previously focused specifically on aggregating *risk* categories, weighted scoring as addressed here generalizes that same mathematical structure to the *full* sourcing decision, incorporating non-risk criteria (cost competitiveness, quality, delivery capability, strategic alignment) alongside the risk dimension within a single unified scoring model.

This technique sits within the end-to-end make-or-buy decision process primarily as a **decision-support mechanism for comparing multiple qualified alternatives** (e.g., three competing suppliers, or a supplier versus an in-house option) once the risk-adjusted TCO comparison and risk identification stages have produced the necessary underlying data.

### Why Weighted Scoring Is Necessary Beyond Risk-Adjusted TCO

**Key Points**

- Risk-adjusted TCO comparison (developed previously) produces a single dollar figure per alternative, which is precise for cost/risk trade-offs but cannot easily incorporate criteria that do not translate cleanly into a dollar cost, such as strategic alignment or qualitative supplier relationship factors.
- Weighted scoring provides a common framework for combining cost, risk, and non-cost strategic criteria into one comparable output, at some cost to the mathematical precision that a pure dollar-based comparison offers.

Sourcing decisions frequently involve criteria that resist direct dollar quantification even when they are decision-relevant:

| Criterion Type | Example | Quantifiable via TCO/Risk Formulas? |
| --- | --- | --- |
| Direct cost | Unit price, contract value | Yes — captured in $TCO_{nominal}$ |
| Risk exposure | IP leakage, lock-in, compliance | Yes — captured via $EIEC$, $SCE$, $ECLC$, etc. |
| Strategic alignment | Fit with long-term technology roadmap | Difficult to quantify precisely in dollar terms |
| Cultural/relationship fit | Communication style, responsiveness | Difficult to quantify precisely in dollar terms |
| Innovation capability | Supplier's track record of proactive improvement | Difficult to quantify precisely in dollar terms |
| Geographic/logistical fit | Proximity, time zone alignment for collaboration | Partially quantifiable (logistics cost) but partly qualitative |

Weighted scoring provides the mechanism for incorporating this second category of criteria into a decision framework that also reflects the rigorously quantified cost and risk analysis from the preceding chapter, rather than forcing an artificial choice between a fully quantitative approach that ignores real but hard-to-price factors, or a purely qualitative approach that discards the precision already developed.

### Core Methodology

**Step 1: Criteria Selection**

The first step defines the specific evaluation criteria relevant to the sourcing decision at hand. Criteria should be:

- **Decision-relevant**: each criterion should plausibly influence which alternative is preferred, avoiding criteria included merely for comprehensiveness.
- **Non-redundant**: overlapping criteria (e.g., separately scoring both "vendor lock-in risk" and "contract flexibility" when they measure substantially the same underlying concern) can cause the same underlying factor to be double-weighted, distorting the composite score, echoing the double-counting failure pattern identified in risk-adjusted comparison.
- **Independently assessable**: each criterion should be scoreable without requiring resolution of another criterion first.

**Step 2: Weight Assignment**

Each criterion receives a weight reflecting its relative importance to the specific decision, with all weights summing to 1.0 (or 100%):

$$\sum_{i=1}^{n} w_i = 1$$

Weight assignment should connect directly back to the strategic screen conducted during the end-to-end decision process: a decision that screened as core/strategic would reasonably assign higher weight to strategic alignment and IP-risk-related criteria, while a commodity/non-core decision would reasonably weight cost competitiveness more heavily, mirroring the same weighting logic established for risk category weights in the risk scoring methodology.

**Step 3: Alternative Scoring**

Each sourcing alternative is scored against each criterion, typically on a normalized scale (commonly 1–5 or 1–10), where the underlying risk-adjusted TCO figures and risk scores developed previously can be converted into normalized criterion scores rather than re-assessed from scratch.

**Step 4: Weighted Score Calculation**

$$WS_j = \sum_{i=1}^{n} w_i \times S_{ij}$$

Where $WS_j$ is the total weighted score for alternative $j$, $w_i$ is the weight for criterion $i$, and $S_{ij}$ is alternative $j$'s normalized score on criterion $i$.

```mermaid
flowchart TD
    A[Select Decision Criteria] --> B[Assign Criteria Weights]
    B --> C[Score Each Alternative Per Criterion]
    C --> D[Calculate Weighted Score Per Alternative]
    D --> E[Rank Alternatives by Composite Score]
    E --> F[Sensitivity Check on Weights and Scores]
    F --> G[Decision Recommendation]
```

### Worked Example: Scoring Three Sourcing Alternatives

Consider a decision comparing three alternatives for a moderately sensitive software function: Supplier A (offshore, lowest cost), Supplier B (nearshore, moderate cost), and an in-house build.

**Criteria and Weights** (informed by a strategic screen indicating moderate strategic sensitivity):

| Criterion | Weight |
| --- | --- |
| Risk-adjusted TCO (lower cost scores higher) | 0.30 |
| Composite risk score (from heat map methodology; lower risk scores higher) | 0.25 |
| Strategic alignment / IP sensitivity fit | 0.20 |
| Delivery/quality track record | 0.15 |
| Continuity/exit readiness (from business continuity planning) | 0.10 |

**Normalized Scores (1–5 scale, 5 = most favorable)**

| Criterion | Supplier A | Supplier B | In-House |
| --- | --- | --- | --- |
| Risk-adjusted TCO | 5 | 3 | 2 |
| Composite risk score | 2 | 4 | 3 |
| Strategic alignment | 2 | 3 | 5 |
| Delivery/quality track record | 3 | 4 | 3 |
| Continuity/exit readiness | 2 | 4 | 4 |

**Weighted Score Calculation**

$$WS_{SupplierA} = (0.30 \times 5) + (0.25 \times 2) + (0.20 \times 2) + (0.15 \times 3) + (0.10 \times 2) = 1.5 + 0.5 + 0.4 + 0.45 + 0.2 = 3.05$$



$$WS_{SupplierB} = (0.30 \times 3) + (0.25 \times 4) + (0.20 \times 3) + (0.15 \times 4) + (0.10 \times 4) = 0.9 + 1.0 + 0.6 + 0.6 + 0.4 = 3.5$$



$$WS_{InHouse} = (0.30 \times 2) + (0.25 \times 3) + (0.20 \times 5) + (0.15 \times 3) + (0.10 \times 4) = 0.6 + 0.75 + 1.0 + 0.45 + 0.4 = 3.2$$

In this worked example, Supplier B produces the highest composite weighted score (3.5) despite Supplier A having the most favorable nominal cost score, illustrating the central value of the methodology: incorporating risk, strategic fit, and continuity readiness alongside cost can shift the recommended alternative away from the option that would be selected on cost alone. [Inference: the specific scores, weights, and resulting ranking in this example are illustrative of the methodology's mechanics; actual criteria weights and alternative scores in a real decision are organization- and decision-specific.]

### Sensitivity Analysis on Weighted Scores

**Key Points**

- As with the risk-adjusted TCO sensitivity analysis, a weighted score comparison should be tested against plausible variation in the assigned weights, since weight assignment is inherently subjective and different (still defensible) stakeholders may reasonably assign different weights to the same criteria.

A robust weighted scoring exercise varies the weight assignments across a plausible range and checks whether the ranking of alternatives remains stable:

| Weighting Scenario | Cost Weight | Risk Weight | Strategic Weight | Top-Ranked Alternative |
| --- | --- | --- | --- | --- |
| Cost-prioritized | 0.45 | 0.20 | 0.10 | Supplier A |
| Base case (as above) | 0.30 | 0.25 | 0.20 | Supplier B |
| Strategy-prioritized | 0.15 | 0.25 | 0.35 | In-House |

This sensitivity table reveals that, in this illustrative example, the ranking is **not robust** to weighting assumptions — the recommended alternative changes depending on which stakeholder perspective (cost-focused versus strategy-focused) sets the weights. This is a critical and common finding in practice: rather than treating the base-case weighted score as a definitive answer, this result indicates that the decision genuinely hinges on an organizational judgment call about relative priorities, which should be surfaced explicitly to decision-makers rather than obscured behind a single composite number. This mirrors the same caution established for risk-adjusted TCO sensitivity: when a recommendation is not robust across a plausible range of inputs, further deliberation (or, where feasible, further diligence to narrow key uncertain inputs) is more defensible than mechanical adherence to a single base-case output.

### Common Weighted Scoring Model Variants

**Simple Additive Weighting (SAW)** — the linear weighted-sum model demonstrated above; the most common approach due to its transparency and ease of communication to non-specialist stakeholders, but it assumes criteria are independent and that trade-offs between criteria are linear, which may not hold for all decision contexts.

**Analytic Hierarchy Process (AHP)** — a more structured variant that derives weights through pairwise comparison of criteria rather than direct weight assignment, which can produce more internally consistent weights but requires significantly more input effort from evaluators. [Unverified: whether the additional rigor of pairwise comparison methods like AHP produces materially better real-world sourcing decisions compared to simpler direct-weighting approaches is not something that can be generalized across all organizational contexts; the appropriate level of methodological sophistication depends on decision materiality and available evaluation resources.]

**Threshold/gate scoring** — a hybrid approach where certain criteria (typically Tier 1 risk categories, such as a disqualifying IP leakage exposure) function as pass/fail gates rather than weighted inputs, with an alternative excluded entirely if it fails a gate criterion regardless of how favorably it scores on other weighted dimensions. This variant directly implements the tail-risk override principle established in risk scoring, ensuring a catastrophic-impact risk cannot be mathematically averaged away by strong performance on unrelated criteria.

### Integration With the Broader Decision Framework

Weighted scoring does not replace the risk-adjusted TCO comparison or the risk heat map; it consumes their outputs as normalized inputs within a broader multi-criteria model. The relationship across the frameworks developed in this material can be summarized as:

- **Risk-adjusted TCO comparison** produces a precise dollar-denominated comparison for cost and risk dimensions specifically.
- **Risk scoring and heat maps** produce a qualitative/hybrid risk priority view, useful both standalone and as a normalized input criterion within weighted scoring.
- **Weighted scoring** synthesizes both of the above alongside additional non-cost, non-risk strategic and qualitative criteria into a single comparative ranking across multiple alternatives.

This layering allows an organization to preserve the analytical rigor developed for cost and risk specifically, while still formally incorporating the strategic and qualitative factors that a pure dollar-based comparison cannot capture on its own.

### Common Failure Patterns

1. **Weight manipulation to justify a predetermined outcome** — assigning weights after informally knowing which alternative is preferred, effectively reverse-engineering the weighting scheme to produce a desired result rather than genuinely reflecting organizational priorities. This is best mitigated by assigning weights *before* scoring alternatives, and via independent review of the weighting scheme, mirroring the independent review mitigation established for internal risk estimates.
2. **Criteria overlap causing double-weighting** — including multiple criteria that substantially measure the same underlying factor (e.g., both "supplier financial stability" and "continuity risk" capturing largely overlapping concerns), inflating that factor's effective influence on the composite score beyond its intended weight.
3. **Omitting sensitivity analysis on weights** — presenting a single base-case weighted score as definitive without testing whether the ranking is robust to plausible variation in weight assignment, particularly problematic when different stakeholder groups would reasonably assign different weights.
4. **Failing to gate on disqualifying risks** — allowing a Tier 1 catastrophic risk (e.g., severe IP leakage exposure) to be mathematically diluted by strong scores on unrelated criteria, when a threshold/gate approach would more appropriately exclude that alternative outright regardless of its composite score.
5. **False precision in alternative scoring** — assigning numerically precise scores (e.g., distinguishing a 3 from a 4 on a qualitative criterion) without a clearly defined scoring rubric, introducing evaluator inconsistency that undermines the apparent rigor of the composite calculation.

### Behavioral and Contractual Caveats

Weighted scoring provides a structured, transparent, and auditable framework for combining heterogeneous decision criteria, but the composite score is only as reliable as the honesty of the weight assignments and the consistency of the underlying criterion scoring; it does not eliminate subjectivity, it organizes and makes that subjectivity explicit and reviewable. [Unverified: the degree to which formal weighted scoring produces better real-world sourcing outcomes compared to less structured deliberation depends on organizational discipline in applying the methodology honestly, and is not guaranteed by the mathematical structure of the model itself.] Weighted scoring outputs should therefore inform, rather than mechanically replace, decision-maker judgment, particularly in cases where sensitivity analysis reveals the ranking is not robust to plausible variation in weight assignment.

**Related Topics**

- Risk Scoring and Heat Maps
- Risk Adjusted Make or Buy Comparison
- Analytic Hierarchy Process for Structured Weight Derivation
- Threshold and Gate Criteria Design in Multi-Criteria Decision Models
- End to End Make or Buy Decision Process
- Sensitivity Analysis Techniques for Uncertain Cost Estimates
- Supplier Evaluation and Qualification Criteria Design
- Business Continuity and Exit Planning
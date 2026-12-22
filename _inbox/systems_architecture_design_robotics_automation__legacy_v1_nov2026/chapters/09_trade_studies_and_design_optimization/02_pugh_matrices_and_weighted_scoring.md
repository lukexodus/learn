## Pugh Matrices and Weighted Scoring


### Overview

Pugh matrices and weighted scoring matrices are two of the most widely used structured methods for comparing design alternatives in a trade study. Both arrange alternatives in columns and evaluation criteria in rows, but they differ in rigor and purpose:

- **Pugh matrix (Pugh concept selection)**: compares each alternative against a fixed baseline, called the **datum**, using relative symbols (better, same, worse). It is qualitative, fast, and intended to surface strengths and weaknesses and to generate hybrid concepts.
- **Weighted scoring matrix (weighted sum model, decision matrix)**: assigns each criterion an importance weight and each alternative an absolute score per criterion, then aggregates them into a single number per alternative. It is quantitative and is used to rank alternatives and document a rationale.

In Systems Architecture & Design for robotics and automation, typical applications include selecting a gripper type, a locomotion concept, a sensor suite, a motion controller, a communication bus, or a control architecture, especially early in concept development, when data are sparse and many options remain open.

**Key Points**

- The two methods are complementary: Pugh matrices narrow and improve the field, and weighted scoring ranks the survivors.
- Both produce structured, traceable evidence for a decision; neither produces an objective truth. Inputs are largely subjective judgments.
- Results should always be subjected to sensitivity analysis before they are used to justify a selection.

---

### Where the Methods Fit in a Trade Study

```mermaid
flowchart TD
    A["Define decision and requirements"] --> B["Generate candidate concepts"]
    B --> C["Screen: hard constraints (pass/fail)"]
    C --> D["Pugh matrix: compare to datum"]
    D --> E["Merge strengths, drop weak concepts"]
    E --> F{"Iterate Pugh with new datum?"}
    F -- "Yes" --> D
    F -- "No" --> G["Weighted scoring matrix"]
    G --> H["Sensitivity analysis"]
    H --> I{"Ranking stable?"}
    I -- "No" --> J["Refine criteria, scores, weights"]
    J --> G
    I -- "Yes" --> K["Select concept and document rationale"]
```

---

### Preparing the Matrix

#### Alternatives

Generate alternatives broadly before evaluating them. Include a baseline (the current design, an industry-standard solution, or a well-understood reference) so that every other option has a meaningful point of comparison.

#### Screening Hard Constraints

Apply must-have requirements as **pass/fail gates** before either matrix is built. A concept that violates a safety, regulatory, or interface requirement should be eliminated, not scored. Otherwise the compensatory arithmetic of a weighted sum can allow strength elsewhere to mask a disqualifying weakness.

#### Selecting Criteria

Criteria should be derived from requirements and stakeholder needs and should satisfy the following properties:

| Property | Meaning |
| --- | --- |
| Relevant | Traceable to a requirement or fundamental objective |
| Discriminating | Alternatives actually differ on it; a criterion on which all options tie adds no information |
| Non-redundant | Does not double-count the same underlying effect (for example, mass and cost that scale together) |
| Measurable | Has a unit, rating scale, or defined evaluation procedure |
| Comparable in level | Criteria are at a similar level of abstraction |
| Complete | Covers all significant concerns |

Criteria are classed as **benefit** (higher is better, such as payload) or **cost** (lower is better, such as energy per task). Define each criterion in writing, including how it will be measured, so that different evaluators interpret it consistently.

---

### Pugh Matrix

#### Structure

The Pugh matrix has criteria as rows and concepts as columns. One concept is designated the **datum**. Each other concept is rated against the datum on every criterion:

| Symbol | Meaning relative to datum |
| --- | --- |
| $+$ | Better than datum |
| $0$ (or S) | Same as datum |
| $-$ | Worse than datum |

Some practitioners use an extended scale of $++$, $+$, $0$, $-$, $--$ or $+2$ to $-2$ for finer discrimination. The datum's own column is filled with $0$ (or S) by definition.

#### Summary Rows

For each concept, tally:

$$N_{+} = \#\{+\}, \qquad N_{-} = \#\{-\}, \qquad N_{0} = \#\{0\}$$



$$N_{net} = N_{+} - N_{-}$$

When criteria weights are used (a weighted Pugh variant), the net becomes:

$$N_{net}^{w} = \sum_{j} w_j \, s_j, \qquad s_j \in \{-1, 0, +1\}$$

Unweighted Pugh treats all criteria as equally important, which is a strong assumption; the weighted variant partially relaxes it but moves the method toward weighted scoring.

#### Procedure

1. **Define criteria** and, optionally, weights.
2. **Choose the datum.** Pick a concept that is well understood, often the incumbent or a strong baseline.
3. **Rate each concept** against the datum, criterion by criterion, ideally by a cross-functional team, with each rating discussed and justified.
4. **Sum** the $+$, $-$, and $0$ counts per concept.
5. **Analyze the pattern**, not only the totals: which concepts are strong where the datum is weak, and vice versa?
6. **Improve concepts.** Attempt to fix a concept's $-$ ratings by borrowing features from concepts that score $+$ on that criterion.
7. **Iterate.** Replace the datum with the strongest (possibly hybrid) concept and repeat until the field converges.

Because Pugh matrices are relative to the datum, changing the datum changes the ratings. Re-running with a different datum is a useful robustness check: a concept that remains strong regardless of datum is more credibly strong.

**Example**

Selecting an end-effector concept for a bin-picking cell. Datum: two-finger parallel gripper.

| Criterion | Datum: Parallel gripper | A: Vacuum suction | B: Adaptive soft gripper | C: Hybrid suction + fingers |
| --- | --- | --- | --- | --- |
| Part-variety coverage | 0 | + | + | + |
| Grasp reliability on porous parts | 0 | − | 0 | + |
| Cycle time | 0 | + | − | 0 |
| Payload capacity | 0 | 0 | − | 0 |
| Unit cost | 0 | + | − | − |
| Integration complexity | 0 | + | 0 | − |
| Maintenance burden | 0 | 0 | − | − |
| $N_+$ | 0 | 4 | 1 | 2 |
| $N_-$ | 0 | 1 | 4 | 3 |
| $N_0$ | 7 | 2 | 2 | 2 |
| $N_{net}$ | 0 | +3 | −3 | −1 |

**Conclusion**

Vacuum suction (A) outperforms the datum on four criteria and is worse on one (porous parts). The pattern suggests a follow-up round: create a hybrid that adds a fallback mechanism for porous parts to A, then use the improved A as the new datum. The adaptive soft gripper (B) trails on most criteria and could be dropped unless a specific requirement favors it. These conclusions apply only to the illustrative ratings shown.

#### Strengths and Limitations of Pugh

| Strengths | Limitations |
| --- | --- |
| Fast; needs no numeric data | Ratings depend on the datum |
| Encourages team discussion and shared understanding | Equal weighting by default can mislead |
| Highlights where a concept is weak, enabling hybrid concepts | Coarse three-level scale hides magnitude of differences |
| Reduces early anchoring on a single favorite | Net count treats one large deficiency and one trivial one alike |
| Works with qualitative or incomplete information | Not a defensible final ranking on its own for high-stakes choices |

---

### Weighted Scoring Matrix

#### Model

Let there be $m$ alternatives and $n$ criteria. Each criterion $j$ has a weight $w_j$ and each alternative $i$ receives a score $s_{ij}$ on that criterion. The total score is:

$$S_i = \sum_{j=1}^{n} w_j \, s_{ij}, \qquad w_j \ge 0, \quad \sum_{j=1}^{n} w_j = 1$$

If weights are entered as raw points (for example, 1 to 10), normalize them first:

$$w_j = \frac{p_j}{\sum_{k} p_k}$$

The additive model is **compensatory** (a low score on one criterion can be offset by a high score on another) and assumes criteria are **preferentially independent**, meaning the preferred trade-off on one criterion does not depend on the levels of the others.

#### Scoring Scales

| Approach | Description | Notes |
| --- | --- | --- |
| Ordinal rating (1 to 5, 1 to 10) | Evaluators assign anchored ratings | Fast; risk of treating ordinal values as cardinal |
| Anchored rating scale | Each level has a written definition (for example, "5 = meets threshold with more than 20% margin") | Improves consistency between evaluators |
| Measured value with normalization | Use actual engineering values, then rescale | Preferred when data exist |
| Value function | Map measured value to $[0, 1]$ through a curve | Captures diminishing returns or thresholds |

**Min-max normalization** converts measured values $x_{ij}$ to a common scale.

For a benefit criterion:

$$s_{ij} = \frac{x_{ij} - \min_i x_{ij}}{\max_i x_{ij} - \min_i x_{ij}}$$

For a cost criterion:

$$s_{ij} = \frac{\max_i x_{ij} - x_{ij}}{\max_i x_{ij} - \min_i x_{ij}}$$

Min-max scores depend on which alternatives are in the set, so adding or removing an option can change the relative ranking of the others (a form of rank reversal). Fixed reference bounds (for example, requirement threshold and objective values) avoid this dependence.

#### Threshold and Objective Scaling

A more stable alternative to min-max uses a **threshold** $x^{T}$ (minimum acceptable) and an **objective** $x^{O}$ (desired) from the requirements:

$$s_{ij} = \min\left(1, \max\left(0, \frac{x_{ij} - x_j^{T}}{x_j^{O} - x_j^{T}}\right)\right)$$

Values at or below threshold score 0, and values at or above objective score 1. This ties the score directly to requirements and does not change when alternatives are added.

#### Eliciting Weights

| Method | Description | Notes |
| --- | --- | --- |
| Direct point allocation | Distribute 100 points across criteria | Simple; prone to anchoring |
| Ranking then rank-order centroid | Rank criteria, convert to weights | Needs only ranks |
| Swing weighting | Compare the value of moving each criterion from worst to best level | Accounts for the range of performance |
| Pairwise comparison (AHP) | Compare criteria two at a time | Provides a consistency check |
| Stakeholder-averaged weights | Aggregate independent weightings across stakeholders | Reduces individual bias; conflicting groups may need explicit negotiation |

Rank-order centroid weights for $n$ criteria ranked $1$ (most important) through $n$:

$$w_k = \frac{1}{n}\sum_{i=k}^{n}\frac{1}{i}$$

Weights should reflect the **range** of performance across alternatives. A criterion described as "very important" but on which all alternatives perform nearly the same should not dominate the result, and swing weighting captures this directly.

Elicit weights **before** scoring alternatives and record them, to reduce the temptation to tune weights toward a preferred outcome.

**Example**

Weighted scoring for the surviving end-effector concepts from the Pugh analysis, using anchored 1 to 5 ratings (5 = best).

| Criterion | Weight | Parallel gripper | Vacuum suction | Hybrid suction + fingers |
| --- | --- | --- | --- | --- |
| Part-variety coverage | 0.25 | 2 | 4 | 5 |
| Grasp reliability | 0.25 | 4 | 3 | 5 |
| Cycle time | 0.20 | 3 | 5 | 4 |
| Unit cost | 0.15 | 4 | 5 | 2 |
| Integration complexity | 0.15 | 4 | 4 | 2 |

Computation:

- Parallel gripper: $0.25(2) + 0.25(4) + 0.20(3) + 0.15(4) + 0.15(4) = 0.50 + 1.00 + 0.60 + 0.60 + 0.60 = 3.30$
- Vacuum suction: $0.25(4) + 0.25(3) + 0.20(5) + 0.15(5) + 0.15(4) = 1.00 + 0.75 + 1.00 + 0.75 + 0.60 = 4.10$
- Hybrid: $0.25(5) + 0.25(5) + 0.20(4) + 0.15(2) + 0.15(2) = 1.25 + 1.25 + 0.80 + 0.30 + 0.30 = 3.90$

**Output**



```
Vacuum suction:  4.10
Hybrid:          3.90
Parallel gripper: 3.30
```

Vacuum suction ranks first, but its margin over the hybrid (0.20 on a 5-point scale) is small relative to plausible rating uncertainty, so sensitivity analysis is required before concluding.

---

### Implementation

```python
import numpy as np
from typing import Dict, List

def normalize_weights(points: Dict[str, float]) -> Dict[str, float]:
    total = sum(points.values())
    if total <= 0:
        raise ValueError("Weights must sum to a positive value")
    return {k: v / total for k, v in points.items()}

def weighted_scores(weights: Dict[str, float],
                    scores: Dict[str, Dict[str, float]]) -> Dict[str, float]:
    """scores[alt][criterion] -> total weighted score per alternative."""
    missing = [c for c in weights
               if any(c not in s for s in scores.values())]
    if missing:
        raise KeyError(f"Missing scores for criteria: {missing}")
    return {alt: sum(weights[c] * s[c] for c in weights)
            for alt, s in scores.items()}

def pugh_summary(ratings: Dict[str, Dict[str, int]]) -> Dict[str, Dict[str, int]]:
    """ratings[concept][criterion] in {-1, 0, +1} relative to datum."""
    out = {}
    for concept, r in ratings.items():
        vals = list(r.values())
        out[concept] = {
            "plus": sum(v > 0 for v in vals),
            "minus": sum(v < 0 for v in vals),
            "same": sum(v == 0 for v in vals),
            "net": sum(vals),
        }
    return out

weights = normalize_weights({
    "coverage": 25, "reliability": 25, "cycle_time": 20,
    "cost": 15, "integration": 15,
})
scores = {
    "parallel": {"coverage": 2, "reliability": 4, "cycle_time": 3, "cost": 4, "integration": 4},
    "vacuum":   {"coverage": 4, "reliability": 3, "cycle_time": 5, "cost": 5, "integration": 4},
    "hybrid":   {"coverage": 5, "reliability": 5, "cycle_time": 4, "cost": 2, "integration": 2},
}
for alt, total in sorted(weighted_scores(weights, scores).items(),
                         key=lambda kv: kv[1], reverse=True):
    print(f"{alt}: {total:.2f}")
```

---

### Sensitivity Analysis

A ranking that changes under small, plausible input changes is not a reliable basis for a decision. Common techniques:

| Technique | Purpose |
| --- | --- |
| One-at-a-time weight variation | Find the **switch point**, the weight value at which the top rank changes |
| Score perturbation | Vary uncertain ratings by $\pm 1$ level and check whether the ranking holds |
| Monte Carlo over weights and scores | Estimate the probability that each alternative ranks first |
| Dominance check | Confirm the winner is not dominated on important criteria |
| Cross-method check | Compare against a different method (for example, AHP or TOPSIS) |

**Switch point for one weight.** When weight $w_k$ changes to $w_k'$ and the remaining weights are rescaled proportionally:

$$w_j' = w_j \cdot \frac{1 - w_k'}{1 - w_k}, \qquad j \ne k$$

Then recompute $S_i$ for each alternative and find the $w_k'$ at which two alternatives tie.

**Example**

Vary the weight on unit cost in the end-effector example from 0.15 to 0.35. Using the proportional rescaling above, the remaining weights are multiplied by $\frac{1 - 0.35}{1 - 0.15} = 0.7647$:

| Criterion | Rescaled weight |
| --- | --- |
| Part-variety coverage | 0.1912 |
| Grasp reliability | 0.1912 |
| Cycle time | 0.1529 |
| Unit cost | 0.3500 |
| Integration complexity | 0.1147 |

- Vacuum suction: $0.1912(4) + 0.1912(3) + 0.1529(5) + 0.35(5) + 0.1147(4) = 0.7648 + 0.5736 + 0.7645 + 1.75 + 0.4588 = 4.3117$
- Hybrid: $0.1912(5) + 0.1912(5) + 0.1529(4) + 0.35(2) + 0.1147(2) = 0.956 + 0.956 + 0.6116 + 0.7 + 0.2294 = 3.453$

Raising the cost weight widens vacuum suction's lead, so the top rank is robust in that direction. The more informative test is the opposite direction (lower cost weight, higher reliability weight), where the hybrid could overtake.

```python
import numpy as np

rng = np.random.default_rng(seed=0)

def rank_first_probability(score_matrix, base_weights,
                           n_draws=10000, concentration=50):
    """
    score_matrix: (m, n) array of scores (higher is better)
    base_weights: (n,) nominal weights summing to 1
    Returns the probability each alternative ranks first when weights
    are drawn from a Dirichlet distribution centered on base_weights.
    """
    S = np.asarray(score_matrix, dtype=float)
    base = np.asarray(base_weights, dtype=float)
    wins = np.zeros(S.shape[0])
    for _ in range(n_draws):
        w = rng.dirichlet(base * concentration)
        wins[np.argmax(S @ w)] += 1
    return wins / n_draws
```

The `concentration` parameter sets how tightly sampled weights cluster around the nominal weights; choose it to reflect genuine disagreement among stakeholders.

---

### Comparison of Pugh and Weighted Scoring

| Aspect | Pugh matrix | Weighted scoring matrix |
| --- | --- | --- |
| Purpose | Screen, learn, and improve concepts | Rank and document a selection |
| Reference | Relative to a datum | Absolute scores |
| Data needed | Minimal, qualitative | Ratings or measured values plus weights |
| Weights | Usually none (optional) | Required |
| Output | Pattern of strengths and weaknesses; net counts | Numeric ranking |
| Best stage | Early concept development | Mid to late concept selection |
| Main risk | Datum bias, coarse resolution | False precision, weight manipulation |
| Effort | Low | Low to medium |

---

### Common Pitfalls

- **Skipping the hard-constraint screen**: allowing a non-compliant concept to win through compensation.
- **Datum bias**: treating a Pugh result as absolute when it depends on the chosen datum.
- **Weights chosen after scoring**: tuning weights until the preferred concept wins. Fix and record weights first.
- **Double counting**: including correlated criteria (mass, cost, and part count) that inflate one underlying concern.
- **Too many criteria**: dilutes the weight on each and hides the few criteria that actually discriminate. A common heuristic is to keep the set focused, often on the order of 5 to 12 criteria [Inference: no universal optimum exists; the appropriate number depends on the problem].
- **Ordinal treated as cardinal**: multiplying and adding rating-scale values assumes equal spacing between levels, which is often not justified. Anchored scales reduce, but do not remove, this issue.
- **False precision**: reporting totals to several decimals when inputs are rough judgments.
- **Group effects**: dominant voices and anchoring during scoring sessions. Score independently first, then discuss disagreements.
- **Ignoring uncertainty**: treating estimated performance as exact when later test data will differ.
- **Skipping sensitivity analysis**: accepting the top-ranked option without checking stability.
- **Using the matrix to justify a foregone conclusion**: the method should inform the decision, not decorate it.

---

### Documentation Template

A traceable record should contain:

1. Decision statement, decision maker, date, and participants.
2. Alternatives considered and the rationale for any excluded, including the hard-constraint screen.
3. Criteria with definitions, units, direction (benefit or cost), and traceability to requirements.
4. Datum selection and rationale (Pugh).
5. Weight elicitation method and the resulting weights.
6. Scoring scale definitions and the source and confidence of each score.
7. Results, sensitivity analysis, and any cross-method comparison.
8. Recommendation, residual risks, and conditions that would trigger revisiting the decision.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Analytic Hierarchy Process (AHP) and TOPSIS
- Quality Function Deployment (House of Quality)
- Multi-Objective Optimization and Pareto Fronts
- Requirements Traceability and Threshold/Objective Definition
- Monte Carlo Simulation for Design Uncertainty
- Group Decision Making and Preference Elicitation
- Architecture Trade-off Analysis Method (ATAM)
- Technology Readiness and Risk-Informed Selection
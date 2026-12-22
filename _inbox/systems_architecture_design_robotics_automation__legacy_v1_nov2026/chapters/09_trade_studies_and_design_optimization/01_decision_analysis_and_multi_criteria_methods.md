## Decision Analysis and Multi Criteria Methods


### Overview

Decision analysis is the disciplined use of models to compare alternatives when outcomes, preferences, and uncertainties interact. In Systems Architecture & Design for robotics and automation, it supports trade studies such as choosing a locomotion concept, selecting a sensor suite, allocating functions between hardware and software, or choosing a control architecture. Multi-Criteria Decision Analysis (MCDA), also called Multi-Criteria Decision Making (MCDM), is the family of methods that evaluate alternatives against several, often conflicting, criteria (cost, mass, latency, safety, reliability, schedule risk).

Methods fall into four broad groups:

- **Scoring and value-function methods**: Weighted Sum Model (WSM), Multi-Attribute Utility Theory (MAUT), Multi-Attribute Value Theory (MAVT), Simple Multi-Attribute Rating Technique (SMART).
- **Pairwise and hierarchical methods**: Analytic Hierarchy Process (AHP), Analytic Network Process (ANP).
- **Distance-to-ideal and outranking methods**: TOPSIS, VIKOR, ELECTRE, PROMETHEE.
- **Uncertainty-aware methods**: decision trees, expected value and expected utility, Monte Carlo sensitivity analysis, robust and regret-based criteria.

Related supporting techniques include Pareto-dominance filtering, Pugh concept selection, Quality Function Deployment (QFD), and sensitivity analysis.

**Key Points**

- The method matters less than a well-structured problem: clear alternatives, defensible criteria, traceable weights, and documented sensitivity checks.
- Different MCDA methods can rank the same alternatives differently; agreement across two or more methods increases confidence in a result.
- Scores and weights are usually subjective inputs. Rankings should be treated as decision support, not as objective truth.

---

### Decision Analysis Process

```mermaid
flowchart TD
    A["Frame decision: objective, scope, stakeholders"] --> B["Generate alternatives"]
    B --> C["Define criteria and measures"]
    C --> D["Screen: feasibility and Pareto dominance"]
    D --> E["Assess performance of each alternative"]
    E --> F["Elicit weights and preferences"]
    F --> G["Aggregate with chosen MCDA method"]
    G --> H["Sensitivity and uncertainty analysis"]
    H --> I{"Ranking stable?"}
    I -- "No" --> J["Refine criteria, data, or weights"]
    J --> E
    I -- "Yes" --> K["Recommend and document rationale"]
```

#### Step 1: Frame the Decision

State the decision, the decision maker, the constraints (budget, schedule, regulatory), and the stakeholders whose preferences matter. Distinguish **fundamental objectives** (what is ultimately valued, for example safe and productive operation) from **means objectives** (how it is achieved, for example redundant sensing).

#### Step 2: Generate Alternatives

Generate alternatives broadly before evaluating. Include a baseline (existing design or "do nothing") so improvements are measurable.

#### Step 3: Define Criteria

Good criteria are:

| Property | Meaning |
| --- | --- |
| Relevant | Tied to a fundamental objective |
| Measurable | Has a defined unit or rating scale |
| Non-redundant | Does not double-count the same effect |
| Independent | Preferences on one criterion do not depend on levels of another (required for additive models) |
| Complete | Covers all important concerns |
| Operational | Can be assessed with available data |

Criteria are classed as **benefit** (higher is better, for example payload capacity) or **cost** (lower is better, for example energy per task).

#### Step 4: Screen Alternatives

Remove alternatives that violate hard constraints (must-have requirements), then remove **dominated** alternatives. Alternative $A$ dominates $B$ if $A$ is at least as good on every criterion and strictly better on at least one.

#### Step 5: Assess Performance

Populate a **decision matrix** with quantitative estimates from analysis, simulation, test, or vendor data, or with calibrated ordinal ratings when quantification is impractical. Record the source and confidence of each entry.

---

### Decision Matrix and Normalization

Let there be $m$ alternatives and $n$ criteria. The decision matrix is $X = [x_{ij}]$, where $x_{ij}$ is the performance of alternative $i$ on criterion $j$. Because criteria have different units, values must be normalized before aggregation.

**Linear min-max normalization**

For a benefit criterion:

$$r_{ij} = \frac{x_{ij} - \min_i x_{ij}}{\max_i x_{ij} - \min_i x_{ij}}$$

For a cost criterion:

$$r_{ij} = \frac{\max_i x_{ij} - x_{ij}}{\max_i x_{ij} - \min_i x_{ij}}$$

**Vector normalization** (used by TOPSIS):

$$r_{ij} = \frac{x_{ij}}{\sqrt{\sum_{i=1}^{m} x_{ij}^2}}$$

Normalization choice can change rankings, particularly for min-max scaling, because it depends on the set of alternatives considered. This dependence is one source of **rank reversal** (see Pitfalls).

---

### Weight Elicitation

Weights $w_j \ge 0$ with $\sum_j w_j = 1$ express the relative importance of criteria. Weights should reflect the *range* of performance across alternatives, not abstract importance alone: a criterion that is "important" but varies little across alternatives should carry little weight in the final choice.

| Method | Description | Notes |
| --- | --- | --- |
| Direct assignment | Stakeholders assign weights directly | Fast; prone to anchoring |
| Point allocation | Distribute 100 points across criteria | Simple; difficult with many criteria |
| Swing weighting | Rank the value of "swinging" each criterion from worst to best, then assign relative values | Accounts for range; recommended for MAUT/SMART |
| Rank-order centroid (ROC) | Convert a rank ordering into weights | Needs only ranks |
| Pairwise comparison (AHP) | Compare criteria two at a time on a 1 to 9 scale | Provides consistency check |
| Entropy weighting | Derive weights from data dispersion in the matrix | Objective, but ignores stakeholder priorities |

**Rank-order centroid weights** for $n$ criteria ranked $1$ (most important) to $n$:

$$w_k = \frac{1}{n}\sum_{i=k}^{n}\frac{1}{i}$$

**Example**

For $n = 3$:

- $w_1 = \frac{1}{3}\left(1 + \frac{1}{2} + \frac{1}{3}\right) = 0.6111$
- $w_2 = \frac{1}{3}\left(\frac{1}{2} + \frac{1}{3}\right) = 0.2778$
- $w_3 = \frac{1}{3}\cdot\frac{1}{3} = 0.1111$

These sum to 1.0.

---

### Weighted Sum Model and SMART

The **Weighted Sum Model** scores each alternative as:

$$S_i = \sum_{j=1}^{n} w_j \, r_{ij}$$

SMART uses the same additive form with single-attribute value functions $v_j(x_{ij})$ (often linear) and swing-derived weights. The additive form assumes **preferential independence** among criteria, and that trade-offs are compensatory (a weak score on one criterion can be offset by a strong score on another). When a criterion must never fall below a threshold (safety, for example), enforce it as a constraint in screening rather than relying on compensation.

---

### Multi-Attribute Utility Theory (MAUT)

MAUT models risk attitude by using **utility functions** $u_j(x)$ scaled to $[0, 1]$ rather than value functions. The additive multi-attribute utility is:

$$U(A_i) = \sum_{j=1}^{n} k_j \, u_j(x_{ij})$$

where $k_j$ are scaling constants. The additive form is valid under **additive independence** and requires further conditions (mutual utility independence) for multiplicative forms. For uncertain outcomes, the preferred alternative maximizes **expected utility**:

$$E[U(A_i)] = \sum_{s} p_s \, U(A_i \mid s)$$

where $p_s$ is the probability of scenario $s$.

A common single-attribute utility form is exponential, where risk tolerance is expressed by a parameter $\rho$:

$$u(x) = \frac{1 - e^{-(x - x_{min})/\rho}}{1 - e^{-(x_{max} - x_{min})/\rho}}$$

Smaller $\rho$ corresponds to stronger risk aversion (for a benefit criterion).

---

### Analytic Hierarchy Process (AHP)

AHP decomposes a problem into a hierarchy (goal, criteria, sub-criteria, alternatives) and derives priorities from pairwise comparisons.

#### Procedure

1. Build the hierarchy.
2. For each level, form a pairwise comparison matrix $A = [a_{ij}]$ using Saaty's 1 to 9 scale, where $a_{ij}$ states how much more important element $i$ is than element $j$, and $a_{ji} = 1/a_{ij}$.
3. Compute the priority vector $w$ as the principal right eigenvector of $A$:

$$A w = \lambda_{max} w$$

4. Check consistency:

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $RI$ is the Random Index for matrix size $n$. A commonly cited guideline is $CR \le 0.10$; comparisons exceeding it should be reviewed.

5. Synthesize: global priority of each alternative is the weighted sum of its local priorities through the hierarchy.

**Example**

Three criteria (Latency, Cost, Robustness) with the pairwise matrix:

|  | Latency | Cost | Robustness |
| --- | --- | --- | --- |
| Latency | 1 | 3 | 1/2 |
| Cost | 1/3 | 1 | 1/4 |
| Robustness | 2 | 4 | 1 |

```python
import numpy as np

A = np.array([
    [1.0, 3.0, 1/2],
    [1/3, 1.0, 1/4],
    [2.0, 4.0, 1.0],
])

# Principal eigenvector
eigvals, eigvecs = np.linalg.eig(A)
k = np.argmax(eigvals.real)
lam_max = eigvals[k].real
w = np.abs(eigvecs[:, k].real)
w = w / w.sum()

n = A.shape[0]
CI = (lam_max - n) / (n - 1)
RI = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12, 6: 1.24,
      7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}[n]
CR = CI / RI if RI > 0 else 0.0

print("weights:", np.round(w, 4))
print("lambda_max:", round(lam_max, 4))
print("CI:", round(CI, 4), "CR:", round(CR, 4))
```

**Output**

Approximate values (exact digits may differ slightly by numerical library):



```
weights: [0.3196 0.1222 0.5582]
lambda_max: 3.0183
CI: 0.0092 CR: 0.0158
```

The $CR$ is well below 0.10, so the comparisons are acceptably consistent, and Robustness receives the largest weight.

---

### TOPSIS

The Technique for Order of Preference by Similarity to Ideal Solution ranks alternatives by their geometric distance to an ideal and an anti-ideal point.

#### Procedure

1. Vector-normalize the matrix to obtain $r_{ij}$.
2. Apply weights: $v_{ij} = w_j \, r_{ij}$.
3. Determine the ideal $v_j^{+}$ (best value per criterion) and anti-ideal $v_j^{-}$ (worst value per criterion), accounting for benefit versus cost direction.
4. Compute Euclidean separation:

$$d_i^{+} = \sqrt{\sum_{j}(v_{ij} - v_j^{+})^2}, \qquad
d_i^{-} = \sqrt{\sum_{j}(v_{ij} - v_j^{-})^2}$$

5. Compute closeness coefficient and rank in descending order:

$$C_i = \frac{d_i^{-}}{d_i^{+} + d_i^{-}}$$

```python
import numpy as np

def topsis(X, weights, benefit):
    """
    X: (m, n) decision matrix
    weights: (n,) summing to 1
    benefit: (n,) bool, True if higher is better
    """
    X = np.asarray(X, dtype=float)
    w = np.asarray(weights, dtype=float)
    R = X / np.sqrt((X ** 2).sum(axis=0))
    V = R * w
    ideal = np.where(benefit, V.max(axis=0), V.min(axis=0))
    anti = np.where(benefit, V.min(axis=0), V.max(axis=0))
    d_pos = np.sqrt(((V - ideal) ** 2).sum(axis=1))
    d_neg = np.sqrt(((V - anti) ** 2).sum(axis=1))
    return d_neg / (d_pos + d_neg)

# Sensor suite trade: [range_m, cost_usd, power_W, mass_kg]
X = [
    [100, 8000, 25, 1.2],   # Lidar-centric
    [60,  2500, 10, 0.6],   # Camera-centric
    [80,  5000, 18, 0.9],   # Fused
]
weights = [0.35, 0.25, 0.20, 0.20]
benefit = np.array([True, False, False, False])

C = topsis(X, weights, benefit)
for name, c in zip(["Lidar-centric", "Camera-centric", "Fused"], C):
    print(f"{name}: {c:.3f}")
```

The script prints a closeness coefficient per alternative; the highest value ranks first. The result depends on the assumed weights and data, which are illustrative.

---

### Outranking Methods

Outranking methods build a preference relation between alternatives pair by pair instead of collapsing everything into one score, and they are **partially non-compensatory**.

| Method | Idea | Output |
| --- | --- | --- |
| ELECTRE (I, II, III, TRI) | Builds concordance (support for "A is at least as good as B") and discordance (strength of opposition) indices; applies thresholds | Kernel of preferred alternatives or a partial or complete ranking |
| PROMETHEE I and II | Uses preference functions of criterion differences to compute leaving flow $\phi^{+}$ and entering flow $\phi^{-}$ | Partial ranking (I) or complete ranking by net flow $\phi = \phi^{+} - \phi^{-}$ (II) |
| VIKOR | Ranks by a compromise between group utility and individual regret | Compromise solution with acceptability conditions |

For PROMETHEE, the net flow of alternative $a$ is:

$$\phi(a) = \frac{1}{m-1}\sum_{b \ne a}\sum_{j} w_j\left[P_j(a,b) - P_j(b,a)\right]$$

where $P_j(a,b)$ is the preference degree of $a$ over $b$ on criterion $j$, defined by a chosen preference function (usual, linear, Gaussian, and others).

Outranking methods suit cases where criteria are hard to trade off, where veto behavior is wanted (a very poor score on one criterion should block an alternative), or where the data are ordinal.

---

### Pareto Analysis and Screening

The **Pareto front** is the set of non-dominated alternatives. It is the appropriate output when preferences are not yet known, since it isolates the alternatives worth debating without imposing weights.

```python
import numpy as np

def pareto_front(X, benefit):
    """Return indices of non-dominated rows."""
    X = np.asarray(X, dtype=float)
    S = np.where(benefit, X, -X)  # convert all to "higher is better"
    m = len(S)
    keep = []
    for i in range(m):
        dominated = any(
            np.all(S[j] >= S[i]) and np.any(S[j] > S[i])
            for j in range(m) if j != i
        )
        if not dominated:
            keep.append(i)
    return keep
```

For continuous design spaces with many alternatives, multi-objective optimization (for example, evolutionary algorithms such as NSGA-II) generates an approximate Pareto front, and MCDA is then applied to choose among front members.

---

### Pugh Concept Selection

The Pugh matrix compares alternatives against a **datum** (baseline) on each criterion using $+$ (better), $0$ (same), or $-$ (worse). It is fast and useful early in concept development when quantitative data are scarce.

| Criterion | Datum | Concept A | Concept B |
| --- | --- | --- | --- |
| Reach | 0 | + | 0 |
| Payload | 0 | 0 | + |
| Cost | 0 | − | + |
| Safety | 0 | + | 0 |
| **Net (+ minus −)** | 0 | +1 | +2 |

Pugh selection is primarily used to generate and refine concepts (strong elements of one concept can be merged into another) rather than to make a final choice.

---

### Decision Analysis Under Uncertainty

When outcomes are uncertain, model the uncertainty explicitly.

#### Expected Value

$$EV(A_i) = \sum_{s} p_s \, v(A_i, s)$$

#### Decision Tree

A decision tree uses decision nodes (choices), chance nodes (uncertain events with probabilities), and terminal payoffs. Evaluate by **rolling back** from the leaves: at chance nodes take the expected value; at decision nodes take the best branch.

**Example**

A team can build a custom gripper (cost $200k) or buy a commercial unit (cost $80k). The custom design succeeds with probability 0.7 (payoff $500k) and otherwise yields $100k of partial value. The commercial unit yields $300k with certainty.

- Custom: $0.7 \cdot 500 + 0.3 \cdot 100 - 200 = 350 + 30 - 200 = 180$ (in $k)
- Commercial: $300 - 80 = 220$ (in $k)

On expected net value, buying is preferred. The conclusion depends on the assumed probabilities, which should be tested with sensitivity analysis.

#### Decision Criteria Without Probabilities

| Criterion | Rule |
| --- | --- |
| Maximin (Wald) | Choose the alternative whose worst outcome is best |
| Maximax | Choose the alternative whose best outcome is best |
| Hurwicz | Weighted blend of best and worst outcomes with optimism coefficient $\alpha$ |
| Minimax regret (Savage) | Minimize the maximum shortfall relative to the best choice in each scenario |

#### Value of Information

The expected value of perfect information (EVPI) bounds how much it is worth paying to resolve uncertainty (for example, by prototyping):

$$EVPI = E\left[\max_i v(A_i, s)\right] - \max_i E\left[v(A_i, s)\right]$$



---

### Sensitivity and Robustness Analysis

A ranking that flips under small, plausible changes to inputs is not a reliable basis for a decision.

| Technique | Purpose |
| --- | --- |
| One-at-a-time weight variation | Find the weight value at which the top rank changes (switch point) |
| Monte Carlo over weights and scores | Estimate the probability each alternative is ranked first |
| Tornado diagram | Rank which inputs most influence the result |
| Cross-method comparison | Check agreement between WSM, AHP, TOPSIS, and PROMETHEE |
| Scenario analysis | Evaluate rankings under distinct futures (for example, high versus low component cost) |

```python
import numpy as np

rng = np.random.default_rng(seed=0)

def monte_carlo_rank_probs(R, base_w, n_draws=10000, concentration=50):
    """
    R: (m, n) normalized benefit-oriented scores
    base_w: (n,) nominal weights summing to 1
    Draw perturbed weights from a Dirichlet centered on base_w.
    Returns probability each alternative ranks first.
    """
    R = np.asarray(R, dtype=float)
    m = R.shape[0]
    wins = np.zeros(m)
    for _ in range(n_draws):
        w = rng.dirichlet(np.asarray(base_w) * concentration)
        wins[np.argmax(R @ w)] += 1
    return wins / n_draws
```

The `concentration` parameter controls how tightly sampled weights cluster around the nominal weights; larger values mean less variation. Choose it to reflect the genuine uncertainty in stakeholder preferences.

---

### Method Comparison

| Method | Data type | Compensatory | Handles uncertainty | Effort | Typical use |
| --- | --- | --- | --- | --- | --- |
| Pugh | Ordinal | Partly | No | Low | Early concept screening |
| WSM / SMART | Cardinal | Yes | Limited | Low | General trade studies |
| MAUT | Cardinal | Yes | Yes (expected utility) | High | Risky, high-stakes decisions |
| AHP | Ordinal (pairwise) | Yes | Limited | Medium | Many qualitative criteria |
| TOPSIS | Cardinal | Yes | No | Low | Ranking with distance intuition |
| ELECTRE / PROMETHEE | Cardinal or ordinal | Partly | Some extensions | Medium | Non-compensatory preferences |
| Decision tree | Cardinal with probabilities | Yes | Yes | Medium | Sequential, uncertain decisions |

---

### Worked Example: Selecting a Mobile Manipulator Drive Concept

Criteria (benefit or cost, weight): payload capacity (benefit, 0.30), energy per task (cost, 0.25), maneuverability (benefit, 0.25), unit cost (cost, 0.20).

| Alternative | Payload (kg) | Energy (Wh/task) | Maneuverability (1-10) | Cost ($k) |
| --- | --- | --- | --- | --- |
| Differential drive | 60 | 40 | 6 | 12 |
| Mecanum | 40 | 55 | 9 | 18 |
| Tracked | 100 | 70 | 4 | 25 |

Min-max normalized scores $r_{ij}$ (payload range 40 to 100, energy 40 to 70, maneuverability 4 to 9, cost 12 to 25):

| Alternative | Payload | Energy | Maneuver. | Cost |
| --- | --- | --- | --- | --- |
| Differential drive | 0.333 | 1.000 | 0.400 | 1.000 |
| Mecanum | 0.000 | 0.500 | 1.000 | 0.538 |
| Tracked | 1.000 | 0.000 | 0.000 | 0.000 |

Weighted sums:

- Differential drive: $0.30(0.333) + 0.25(1.000) + 0.25(0.400) + 0.20(1.000) = 0.100 + 0.250 + 0.100 + 0.200 = 0.650$
- Mecanum: $0.30(0.000) + 0.25(0.500) + 0.25(1.000) + 0.20(0.538) = 0 + 0.125 + 0.250 + 0.108 = 0.483$
- Tracked: $0.30(1.000) + 0 + 0 + 0 = 0.300$

**Conclusion**

Differential drive ranks first under these weights. Checking sensitivity is essential: if payload weight rises substantially, the tracked concept becomes more competitive, and the switch point can be found by varying $w_{payload}$ while rescaling the other weights proportionally. The data are illustrative, not vendor measurements.

---

### Common Pitfalls

- **Rank reversal**: adding or removing an alternative can change relative rankings in AHP, TOPSIS, and min-max-normalized WSM. This is a known property of these methods, not necessarily an error, but it should be tested.
- **Double counting**: correlated criteria (mass and cost that scale together) inflate the influence of one underlying concern.
- **Weights detached from ranges**: assigning weights by abstract importance without considering the spread of alternatives on each criterion.
- **Full compensation of safety**: allowing strong performance elsewhere to offset an unacceptable safety or compliance score. Use pass/fail constraints instead.
- **False precision**: reporting scores to many decimals when inputs are rough estimates.
- **Anchoring and group bias**: stakeholders influencing one another during elicitation; use independent elicitation followed by discussion.
- **Ordinal treated as cardinal**: averaging or multiplying rating-scale values without justification.
- **Single-method reliance**: trusting one ranking without cross-checks or sensitivity analysis.
- **Post-hoc rationalization**: choosing weights to reproduce a preferred answer. Fix weights before scoring, and document them.
- **Ignoring uncertainty in scores**: treating estimated performance as exact when test data will later differ.

---

### Documentation Template

A traceable trade study record should include:

1. Decision statement, decision maker, and date.
2. Alternatives considered and the rationale for any excluded.
3. Criteria, units, direction (benefit or cost), and hard constraints.
4. Data sources and confidence for each matrix entry.
5. Weight elicitation method and participants.
6. Aggregation method(s) and the normalization used.
7. Results, sensitivity analysis, and cross-method comparison.
8. Recommendation, residual risks, and conditions that would trigger revisiting the decision.

---

### Related Topics

- Trade Study Planning and Requirements Traceability
- Quality Function Deployment (House of Quality)
- Multi-Objective Optimization and Pareto Front Generation
- Design of Experiments and Surrogate Modeling
- Risk-Informed Decision Making and Failure Mode Analysis
- Cost-Effectiveness and Life-Cycle Cost Analysis
- Monte Carlo Simulation for Design Uncertainty
- Bayesian Decision Analysis and Value of Information
- Group Decision Making and Preference Elicitation
- Architecture Trade-off Analysis Method (ATAM)
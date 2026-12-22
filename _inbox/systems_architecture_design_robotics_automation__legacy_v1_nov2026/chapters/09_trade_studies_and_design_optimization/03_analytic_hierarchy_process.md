## Analytic Hierarchy Process


### Overview

The Analytic Hierarchy Process (AHP) is a structured multi-criteria decision method developed by Thomas L. Saaty in the 1970s. It decomposes a decision into a hierarchy (goal, criteria, optional sub-criteria, alternatives), elicits judgments through pairwise comparisons, converts those judgments into ratio-scale priorities, and synthesizes them into an overall ranking. A distinguishing feature is its built-in consistency check, which quantifies how self-contradictory a set of judgments is.

In Systems Architecture & Design for robotics and automation, AHP is commonly applied to trade studies with many qualitative or hard-to-measure criteria, such as selecting a control architecture, a sensor suite, a communication bus, a locomotion concept, or a robot vendor.

**Key Points**

- AHP derives weights and alternative scores from relative (pairwise) judgments rather than absolute ratings, which many evaluators find easier and more consistent.
- The principal eigenvector of a reciprocal comparison matrix yields the priority vector; the consistency ratio flags contradictory judgments.
- AHP is compensatory and its outputs depend on subjective judgments; sensitivity analysis is required before a ranking is used to justify a decision.
- AHP is known to be susceptible to rank reversal when alternatives are added or removed under the standard (distributive) synthesis mode.

---

### Process Overview

```mermaid
flowchart TD
    A["Define decision goal and scope"] --> B["Screen hard constraints (pass/fail)"]
    B --> C["Build hierarchy: goal, criteria, sub-criteria, alternatives"]
    C --> D["Pairwise compare criteria at each level"]
    D --> E["Compute priority vector (eigenvector)"]
    E --> F{"CR <= 0.10?"}
    F -- "No" --> G["Review and revise judgments"]
    G --> D
    F -- "Yes" --> H["Pairwise compare alternatives per criterion"]
    H --> I["Check consistency for each matrix"]
    I --> J["Synthesize global priorities"]
    J --> K["Sensitivity analysis"]
    K --> L["Recommend and document rationale"]
```

---

### Building the Hierarchy

A hierarchy has at minimum three levels:

| Level | Content | Example (sensor suite selection) |
| --- | --- | --- |
| Goal | The decision objective | Select the perception sensor suite |
| Criteria | Factors that determine goodness | Range, robustness, cost, power, integration effort |
| Sub-criteria (optional) | Refinement of a criterion | Robustness: weather tolerance, lighting tolerance |
| Alternatives | Options being compared | Lidar-centric, camera-centric, fused |

Guidelines for constructing hierarchies:

- Keep the number of elements compared under any single parent small. Saaty's guidance is roughly seven plus or minus two, which limits the size of each pairwise matrix and keeps judgments cognitively manageable.
- Elements at one level should be of comparable importance or scale, so that the 1 to 9 scale is meaningful.
- Criteria should be non-redundant; correlated criteria (for example mass and cost that scale together) effectively double-count a single concern.
- Apply must-have requirements as pass/fail screens before building the hierarchy, because AHP's compensatory arithmetic can otherwise allow strength on one criterion to mask a disqualifying weakness.

---

### Pairwise Comparison

#### Saaty Fundamental Scale

| Intensity $a_{ij}$ | Meaning (element $i$ relative to $j$) |
| --- | --- |
| 1 | Equal importance |
| 3 | Moderate importance |
| 5 | Strong importance |
| 7 | Very strong importance |
| 9 | Extreme importance |
| 2, 4, 6, 8 | Intermediate values |
| Reciprocals | If $i$ has intensity $a_{ij}$ relative to $j$, then $a_{ji} = 1/a_{ij}$ |

#### Pairwise Comparison Matrix

For $n$ elements, the judgments form a positive reciprocal matrix $A = [a_{ij}]$ with:

$$a_{ii} = 1, \qquad a_{ji} = \frac{1}{a_{ij}}$$

Only $n(n-1)/2$ comparisons are needed, since the diagonal is fixed and the lower triangle follows by reciprocity.

If judgments were perfectly consistent, $a_{ij} = w_i / w_j$ and $a_{ik} = a_{ij}\, a_{jk}$ for all $i, j, k$. Real judgments rarely satisfy this exactly, which motivates the eigenvector method and the consistency check.

---

### Deriving Priorities

#### Principal Eigenvector Method

The priority vector $w$ is the normalized principal right eigenvector of $A$:

$$A w = \lambda_{max} w, \qquad \sum_i w_i = 1$$

For a perfectly consistent matrix, $\lambda_{max} = n$. For an inconsistent positive reciprocal matrix, $\lambda_{max} \ge n$ (a standard result), so the excess measures inconsistency.

#### Approximation Methods

When computing eigenvectors by hand, common approximations are:

**Row geometric mean (logarithmic least squares):**

$$w_i = \frac{\left(\prod_{j=1}^{n} a_{ij}\right)^{1/n}}{\sum_{k=1}^{n}\left(\prod_{j=1}^{n} a_{kj}\right)^{1/n}}$$

**Column normalization and row averaging:**

$$w_i \approx \frac{1}{n}\sum_{j=1}^{n}\frac{a_{ij}}{\sum_{k} a_{kj}}$$

The geometric mean method coincides with the eigenvector solution for perfectly consistent matrices; for inconsistent ones the results differ slightly.

**Power iteration** offers a simple numerical route: repeatedly compute $w^{(t+1)} = A w^{(t)} / \lVert A w^{(t)} \rVert_1$ until convergence.

---

### Consistency Analysis

#### Consistency Index and Ratio

$$CI = \frac{\lambda_{max} - n}{n - 1}, \qquad CR = \frac{CI}{RI}$$

where $RI$ is the Random Index, the mean $CI$ of randomly generated reciprocal matrices of size $n$.

Commonly cited Random Index values (Saaty's table; values vary slightly across published simulations):

| $n$ | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $RI$ | 0.00 | 0.00 | 0.58 | 0.90 | 1.12 | 1.24 | 1.32 | 1.41 | 1.45 | 1.49 |

A widely cited guideline is $CR \le 0.10$ (some sources use 0.05 for $n = 3$ and 0.08 for $n = 4$). These are conventions rather than mathematically derived limits. A matrix that exceeds the guideline should be reviewed, not mechanically adjusted; the goal is to find and reconsider the most contradictory judgments.

**Key Points**

- Consistency is not correctness: a perfectly consistent set of judgments can still be wrong or biased.
- Acceptable $CR$ does not validate the hierarchy structure or the criteria choice.
- To locate the offending judgment, compare each $a_{ij}$ with the implied ratio $w_i / w_j$; the largest discrepancies are review candidates.

---

### Synthesis

#### Distributive Synthesis (Ideal Standard AHP)

Let $w_j$ be the weight of criterion $j$ and $p_{ij}$ the local priority of alternative $i$ under criterion $j$ (each column of local priorities sums to 1). The global priority is:

$$P_i = \sum_{j=1}^{n} w_j \, p_{ij}$$

For a multi-level hierarchy, weights multiply down the branches: a sub-criterion's global weight is its local weight times its parent's weight.

#### Ideal Synthesis

To reduce rank reversal when adding near-copies of an alternative, the ideal mode divides each local priority by the largest local priority under that criterion before weighting:

$$p_{ij}^{ideal} = \frac{p_{ij}}{\max_i p_{ij}}, \qquad P_i^{ideal} = \sum_j w_j \, p_{ij}^{ideal}$$

The results are then renormalized. The ideal mode preserves rankings when a non-best alternative is added but changes the meaning of the scores. Which mode to use is a modeling choice and should be documented.

---

### Worked Example: Selecting a Robot Control Architecture

**Goal**: choose a control architecture for an indoor delivery robot.

**Criteria**: Reactivity (R), Long-horizon planning (P), Safety verifiability (S).

**Alternatives**: Reactive (A1), Three-layer hybrid (A2), Deliberative (A3).

#### Step 1: Criteria Comparison

|  | R | P | S |
| --- | --- | --- | --- |
| R | 1 | 3 | 1/2 |
| P | 1/3 | 1 | 1/4 |
| S | 2 | 4 | 1 |

Row geometric means:

- R: $(1 \cdot 3 \cdot 0.5)^{1/3} = 1.5^{1/3} = 1.1447$
- P: $(0.3333 \cdot 1 \cdot 0.25)^{1/3} = 0.08333^{1/3} = 0.4368$
- S: $(2 \cdot 4 \cdot 1)^{1/3} = 8^{1/3} = 2.0000$

Sum $= 3.5815$, so:

$$w_R = 0.3196, \quad w_P = 0.1220, \quad w_S = 0.5585$$

The eigenvector solution is very close to these values. The approximation is used here for hand-verifiability.

#### Step 2: Consistency Check for the Criteria Matrix

Compute $Aw$ (using the weights above):

- Row R: $1(0.3196) + 3(0.1220) + 0.5(0.5585) = 0.3196 + 0.3660 + 0.2793 = 0.9649$
- Row P: $0.3333(0.3196) + 1(0.1220) + 0.25(0.5585) = 0.1065 + 0.1220 + 0.1396 = 0.3681$
- Row S: $2(0.3196) + 4(0.1220) + 1(0.5585) = 0.6392 + 0.4880 + 0.5585 = 1.6857$

Ratios $(Aw)_i / w_i$: $3.0192$, $3.0172$, $3.0183$. Then:

$$\lambda_{max} \approx 3.018, \quad CI = \frac{3.018 - 3}{2} = 0.009, \quad CR = \frac{0.009}{0.58} \approx 0.016$$

$CR$ is far below 0.10, so the judgments are acceptably consistent.

#### Step 3: Alternatives Under Each Criterion

Local priorities (derived the same way from pairwise matrices; values are illustrative):

| Alternative | Reactivity | Planning | Safety verifiability |
| --- | --- | --- | --- |
| Reactive (A1) | 0.640 | 0.070 | 0.140 |
| Three-layer hybrid (A2) | 0.260 | 0.290 | 0.430 |
| Deliberative (A3) | 0.100 | 0.640 | 0.430 |

Each column sums to 1.000.

#### Step 4: Synthesis

- A1: $0.3196(0.640) + 0.1220(0.070) + 0.5585(0.140) = 0.2045 + 0.0085 + 0.0782 = 0.2912$
- A2: $0.3196(0.260) + 0.1220(0.290) + 0.5585(0.430) = 0.0831 + 0.0354 + 0.2402 = 0.3587$
- A3: $0.3196(0.100) + 0.1220(0.640) + 0.5585(0.430) = 0.0320 + 0.0781 + 0.2402 = 0.3503$

**Output**



```
Three-layer hybrid (A2):  0.359
Deliberative (A3):        0.350
Reactive (A1):            0.291
```

**Conclusion**

The hybrid ranks first, but its margin over the deliberative option is about 0.009, which is well within plausible judgment uncertainty. The ranking should not be treated as decisive; sensitivity analysis (below) is required, and additional discrimination between A2 and A3 (for example a more detailed safety sub-criteria breakdown) may be warranted. All numbers are illustrative, not measured data.

---

### Implementation

```python
import numpy as np

RI_TABLE = {1: 0.0, 2: 0.0, 3: 0.58, 4: 0.90, 5: 1.12,
            6: 1.24, 7: 1.32, 8: 1.41, 9: 1.45, 10: 1.49}

def validate_reciprocal(A, tol=1e-9):
    A = np.asarray(A, dtype=float)
    n = A.shape[0]
    if A.shape != (n, n):
        raise ValueError("Matrix must be square")
    if np.any(A <= 0):
        raise ValueError("Entries must be positive")
    if not np.allclose(A * A.T, np.ones((n, n)), atol=tol):
        raise ValueError("Matrix must be reciprocal: a_ij * a_ji = 1")
    return A

def ahp_priorities(A):
    """Return (weights, lambda_max, CI, CR) via the principal eigenvector."""
    A = validate_reciprocal(A)
    n = A.shape[0]
    eigvals, eigvecs = np.linalg.eig(A)
    k = np.argmax(eigvals.real)
    lam = eigvals[k].real
    w = np.abs(eigvecs[:, k].real)
    w = w / w.sum()
    ci = (lam - n) / (n - 1) if n > 1 else 0.0
    if n > 10:
        raise ValueError("RI table defined only up to n = 10")
    ri = RI_TABLE[n]
    cr = ci / ri if ri > 0 else 0.0
    return w, lam, ci, cr

def geometric_mean_priorities(A):
    A = validate_reciprocal(A)
    g = np.prod(A, axis=1) ** (1.0 / A.shape[0])
    return g / g.sum()

def synthesize(criteria_weights, local_priorities):
    """
    criteria_weights: (n_criteria,)
    local_priorities: (n_alternatives, n_criteria), columns sum to 1
    Returns global priorities (distributive mode).
    """
    return np.asarray(local_priorities) @ np.asarray(criteria_weights)

criteria = [[1, 3, 1/2],
            [1/3, 1, 1/4],
            [2, 4, 1]]
w, lam, ci, cr = ahp_priorities(criteria)
print("weights:", np.round(w, 4))
print("lambda_max:", round(lam, 4), "CI:", round(ci, 4), "CR:", round(cr, 4))

local = np.array([[0.640, 0.070, 0.140],
                  [0.260, 0.290, 0.430],
                  [0.100, 0.640, 0.430]])
print("global:", np.round(synthesize(w, local), 4))
```

Exact digits may differ slightly between numerical libraries. The RI lookup above covers $n \le 10$; larger matrices should be avoided or restructured into sub-criteria.

---

### Group Decision Making

When multiple stakeholders provide judgments, aggregate them with the **Aggregation of Individual Judgments (AIJ)** method using the element-wise geometric mean, which preserves the reciprocal property:

$$a_{ij}^{group} = \left(\prod_{k=1}^{K} a_{ij}^{(k)}\right)^{1/K}$$

An alternative is **Aggregation of Individual Priorities (AIP)**, which combines each stakeholder's final priority vectors (often by geometric or weighted arithmetic mean). AIJ suits a group acting as a single synergistic decision maker; AIP suits cases where individuals retain separate value systems. Elicit judgments independently first, then discuss large disagreements, to reduce anchoring and dominant-voice effects.

```python
import numpy as np

def aggregate_judgments(matrices):
    """Element-wise geometric mean of a list of reciprocal matrices (AIJ)."""
    stack = np.stack([np.asarray(m, dtype=float) for m in matrices])
    return np.exp(np.log(stack).mean(axis=0))
```

---

### Sensitivity Analysis

| Technique | Purpose |
| --- | --- |
| One-at-a-time weight variation | Find the switch point at which the top alternative changes |
| Monte Carlo over criteria weights | Estimate the probability each alternative ranks first |
| Judgment perturbation | Shift selected $a_{ij}$ by one scale step and recompute |
| Mode comparison | Compare distributive and ideal synthesis results |
| Cross-method check | Compare against WSM, TOPSIS, or PROMETHEE |

When weight $w_k$ is changed to $w_k'$ and the other weights are rescaled proportionally:

$$w_j' = w_j \cdot \frac{1 - w_k'}{1 - w_k}, \qquad j \ne k$$

**Example**

Vary the safety verifiability weight in the worked example from 0.5585 to 0.30. The rescale factor is $\frac{1 - 0.30}{1 - 0.5585} = 1.5855$, so $w_R = 0.5067$ and $w_P = 0.1934$:

- A1: $0.5067(0.640) + 0.1934(0.070) + 0.30(0.140) = 0.3243 + 0.0135 + 0.0420 = 0.3798$
- A2: $0.5067(0.260) + 0.1934(0.290) + 0.30(0.430) = 0.1317 + 0.0561 + 0.1290 = 0.3168$
- A3: $0.5067(0.100) + 0.1934(0.640) + 0.30(0.430) = 0.0507 + 0.1238 + 0.1290 = 0.3035$

The reactive alternative overtakes the hybrid when safety verifiability is weighted much lower, which shows the ranking is sensitive to that single weight and identifies it as the judgment deserving the most scrutiny.

```python
import numpy as np

rng = np.random.default_rng(seed=0)

def rank_first_probability(local_priorities, base_weights,
                           n_draws=10000, concentration=50):
    """Probability each alternative ranks first under Dirichlet-perturbed weights."""
    L = np.asarray(local_priorities, dtype=float)
    base = np.asarray(base_weights, dtype=float)
    wins = np.zeros(L.shape[0])
    for _ in range(n_draws):
        w = rng.dirichlet(base * concentration)
        wins[np.argmax(L @ w)] += 1
    return wins / n_draws
```

The `concentration` parameter controls how tightly sampled weights cluster around nominal values; choose it to reflect real stakeholder disagreement.

---

### Extensions and Variants

| Variant | Idea | Notes |
| --- | --- | --- |
| Analytic Network Process (ANP) | Models dependencies and feedback among criteria and alternatives using a supermatrix | Handles interdependence; substantially higher elicitation effort |
| Fuzzy AHP | Represents judgments as fuzzy numbers to capture vagueness | Several competing formulations exist; results depend on the chosen method |
| Absolute measurement (rating mode) | Rates alternatives against fixed intensity categories rather than pairwise | Avoids rank reversal from adding alternatives; suits large alternative sets |
| Geometric mean (LLSM) prioritization | Uses row geometric means instead of the eigenvector | Simple; equals eigenvector for consistent matrices |
| AHP with TOPSIS or PROMETHEE | AHP derives weights, another method ranks alternatives | Common hybrid in engineering trade studies |

---

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Handles qualitative and quantitative criteria together | Subjective judgments; results reflect evaluator bias |
| Pairwise comparison is cognitively easier than absolute weighting | Number of comparisons grows as $n(n-1)/2$ per matrix |
| Built-in consistency measure | Consistency does not imply validity |
| Transparent, decomposable structure | Rank reversal under distributive synthesis |
| Supports group aggregation | The 1 to 9 scale bounds expressible ratios and is debated in the literature |
| Widely supported by software and documented practice | Compensatory: a strong score can mask a weak safety score unless screened out |

---

### Common Pitfalls

- **Skipping the hard-constraint screen**: allowing a non-compliant alternative to win through compensation.
- **Comparing elements of very different scale**: the 1 to 9 scale cannot express, for example, a 50:1 difference; restructure the hierarchy instead.
- **Redundant or overlapping criteria**: inflates the influence of one underlying concern.
- **Too many elements under one parent**: increases inconsistency and evaluator fatigue.
- **Forcing consistency**: adjusting judgments merely to reach $CR \le 0.10$ without reconsidering their meaning.
- **Confusing importance with range**: weighting criteria by abstract importance while alternatives barely differ on them; consider the actual spread of performance when judging.
- **Ignoring rank reversal**: adding or removing alternatives can change relative rankings in the distributive mode; test for it and consider ideal or absolute mode.
- **False precision**: reporting priorities to many decimals when inputs are coarse judgments.
- **Group bias**: dominant voices and anchoring; elicit independently before discussion.
- **Skipping sensitivity analysis**: accepting a narrow margin as a decisive result.
- **Applying AHP to data that are already quantitative**: converting measured values into pairwise judgments discards information; use measured values with normalization where they exist.

---

### Documentation Template

1. Decision statement, decision maker, date, and participants.
2. Alternatives considered, including the hard-constraint screen and any exclusions.
3. Hierarchy diagram with criteria definitions and traceability to requirements.
4. Elicitation method (individual, group, AIJ or AIP) and participants.
5. All pairwise matrices, derived weights, and $CR$ values.
6. Synthesis mode (distributive or ideal) and rationale.
7. Results, sensitivity analysis, and cross-method comparison.
8. Recommendation, residual risks, and conditions that would trigger revisiting the decision.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Pugh Matrices and Weighted Scoring
- TOPSIS and Outranking Methods (ELECTRE, PROMETHEE)
- Analytic Network Process
- Quality Function Deployment (House of Quality)
- Swing Weighting and Multi-Attribute Utility Theory
- Group Decision Making and Preference Elicitation
- Monte Carlo Simulation for Design Uncertainty
- Architecture Trade-off Analysis Method (ATAM)
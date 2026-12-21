## TOPSIS

The Technique for Order of Preference by Similarity to Ideal Solution (TOPSIS) is a multi-criteria decision-making (MCDM) method introduced by Hwang and Yoon (1981). Its core idea is that the best alternative should be the one closest to a hypothetical positive ideal solution (the best attainable value on every criterion) and farthest from a negative ideal solution (the worst attainable value on every criterion). Each alternative receives a relative closeness score between 0 and 1, and alternatives are ranked by that score.

In facility and site selection, TOPSIS ranks candidate sites that have been scored on mixed criteria (transport access, labor, land cost, distance to demand, risk). It is compensatory, meaning a strong score on one criterion can offset a weak score on another, and it does not by itself derive criteria weights. Weights come from an external source, such as direct elicitation, the Analytic Hierarchy Process (AHP, which derives weights from pairwise comparisons) or objective data-driven schemes.

**Key Points**

- TOPSIS needs a decision matrix of alternatives by criteria, a weight vector, and a benefit or cost direction for every criterion.
- It is simple to implement and produces a complete ranking, but the result depends on the normalization method, the distance metric, the weights and the set of alternatives considered.
- Use it after hard-constraint screening (for example, excluding flood-zone parcels) so that infeasible sites cannot be compensated by strong scores elsewhere.

### Role in Logistics Site Selection

- **Typical decision:** Rank 4 to 30 pre-screened candidate sites (distribution centers, cross-docks, terminals, depots) on 5 to 15 criteria.
- **Position in the workflow:** A continuous-space model such as the center-of-gravity method (which places a facility at the demand-weighted centroid, approximately $x^*=\frac{\sum_i V_ix_i}{\sum_i V_i}$ for volumes $V_i$ at coordinates $x_i$) suggests a promising zone. Real parcels in or near that zone are then scored with TOPSIS on criteria the continuous model ignores (labor, risk, zoning, expansion room).
- **Inputs:** Measured data (distances, rents, workforce counts), expert scores (1 to 10), or a mix of both.
- **Output:** A closeness coefficient per site, usable directly as a ranking or as a qualitative-suitability score fed into an optimization model.

### Geometric Intuition

(svg_diagram) Positive and negative ideal solutions in a two-criterion weighted space:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" font-family="Arial, Helvetica, sans-serif">
<title>TOPSIS Geometry in Two Criteria (svg_diagram)</title>
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">TOPSIS Geometry in Two Criteria (svg_diagram)</text>
<line x1="70" y1="340" x2="600" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#ax)" />
<line x1="70" y1="340" x2="70" y2="46" stroke="#333333" stroke-width="2" marker-end="url(#ax)" />
<text x="335" y="366" text-anchor="middle" font-size="13" fill="#1a1a1a">Weighted criterion 1 (benefit)</text>
<text x="26" y="200" text-anchor="middle" font-size="13" fill="#1a1a1a" transform="rotate(-90 26 200)">Weighted criterion 2 (benefit)</text>
<line x1="400" y1="140" x2="540" y2="80" stroke="#2E7D32" stroke-width="2" />
<line x1="400" y1="140" x2="120" y2="300" stroke="#C62828" stroke-width="2" stroke-dasharray="7 5" />
<text x="482" y="124" font-size="14" font-weight="bold" fill="#2E7D32">S+ (to PIS)</text>
<text x="232" y="206" font-size="14" font-weight="bold" fill="#C62828">S- (to NIS)</text>
<circle cx="540" cy="80" r="9" fill="#2E7D32" />
<text x="520" y="64" font-size="13" font-weight="bold" fill="#1a1a1a">PIS</text>
<circle cx="120" cy="300" r="9" fill="#C62828" />
<text x="104" y="324" font-size="13" font-weight="bold" fill="#1a1a1a">NIS</text>
<circle cx="400" cy="140" r="8" fill="#1565C0" />
<text x="410" y="162" font-size="13" fill="#1a1a1a">Site A</text>
<circle cx="300" cy="260" r="8" fill="#1565C0" />
<text x="312" y="282" font-size="13" fill="#1a1a1a">Site B</text>
<circle cx="470" cy="270" r="8" fill="#1565C0" />
<text x="482" y="292" font-size="13" fill="#1a1a1a">Site C</text>

<text x="335" y="390" text-anchor="middle" font-size="13" fill="`#1a1a1a`">Closeness C = S- / (S+ + S-)</text>

</svg>

Site A lies close to the positive ideal and far from the negative ideal, so its closeness coefficient is high. A site that is near the positive ideal on one axis but near the negative ideal on the other (Site C) receives an intermediate score, which reflects the compensatory nature of the method.

### Formal Procedure

Let there be $m$ alternatives and $n$ criteria. Let $J_B$ denote the benefit criteria (larger is better) and $J_C$ the cost criteria (smaller is better).

**Step 1: Decision matrix.** $X=[x_{ij}]_{m\times n}$, where $x_{ij}$ is the performance of alternative $i$ on criterion $j$.

**Step 2: Normalization.** Vector (Euclidean) normalization is the original and most common choice:

$$r_{ij}=\frac{x_{ij}}{\sqrt{\sum_{i=1}^{m}x_{ij}^{2}}}$$

**Step 3: Weighting.** With weights $w_j\ge 0$ and $\sum_j w_j=1$:

$$v_{ij}=w_j\,r_{ij}$$

**Step 4: Ideal and anti-ideal solutions.**

$$v_j^{+}=\begin{cases}\max_i v_{ij}&j\in J_B\\ \min_i v_{ij}&j\in J_C\end{cases}\qquad v_j^{-}=\begin{cases}\min_i v_{ij}&j\in J_B\\ \max_i v_{ij}&j\in J_C\end{cases}$$

**Step 5: Separation measures** (Euclidean):

$$S_i^{+}=\sqrt{\sum_{j=1}^{n}\left(v_{ij}-v_j^{+}\right)^2},\qquad S_i^{-}=\sqrt{\sum_{j=1}^{n}\left(v_{ij}-v_j^{-}\right)^2}$$

**Step 6: Relative closeness coefficient.**

$$C_i=\frac{S_i^{-}}{S_i^{+}+S_i^{-}},\qquad 0\le C_i\le 1$$

**Step 7: Ranking.** Sort alternatives by $C_i$ in descending order. $C_i=1$ means the alternative coincides with the positive ideal, and $C_i=0$ means it coincides with the negative ideal. The score is undefined only in the degenerate case $S_i^{+}+S_i^{-}=0$, when the ideal and anti-ideal points coincide.

```mermaid
flowchart TD
    A["Define alternatives and criteria"] --> B["Build decision matrix X"]
    B --> C["Screen out infeasible sites (hard constraints)"]
    C --> D["Normalize columns"]
    D --> E["Assign weights and compute V"]
    E --> F["Determine PIS and NIS per criterion"]
    F --> G["Compute S plus and S minus"]
    G --> H["Compute closeness coefficient C"]
    H --> I["Rank alternatives by C"]
    I --> J["Sensitivity and robustness checks"]
    J --> K["Decision or hand-off to optimization"]
```

### Design Choices

#### Normalization Options

| Method | Formula (benefit criterion) | Cost handling | Notes |
| --- | --- | --- | --- |
| Vector | $\frac{x_{ij}}{\sqrt{\sum_i x_{ij}^2}}$ | Select the minimum as the ideal | Original TOPSIS choice. The result depends on the other alternatives through the column norm |
| Linear max | $\frac{x_{ij}}{\max_i x_{ij}}$ | $\frac{\min_i x_{ij}}{x_{ij}}$ | All columns become benefit-type, so the ideal is the maximum of every column |
| Min-max | $\frac{x_{ij}-\min_i x_{ij}}{\max_i x_{ij}-\min_i x_{ij}}$ | $\frac{\max_i x_{ij}-x_{ij}}{\max_i x_{ij}-\min_i x_{ij}}$ | Maps each column to $[0,1]$. It exaggerates small spreads, because the worst site always scores 0 |

When a normalization converts cost criteria into benefit-type values, the ideal and anti-ideal are the column maximum and minimum, respectively, for every criterion. Applying the original benefit/cost selection rule on top of such a transformation inverts the cost criteria twice and gives wrong results.

#### Distance Metrics

The Minkowski family generalizes the separation measures:

$$S_i^{\pm}=\left(\sum_{j=1}^{n}\left\lvert v_{ij}-v_j^{\pm}\right\rvert^{p}\right)^{1/p}$$

- $p=1$ (Manhattan) is fully compensatory and treats deviations linearly.
- $p=2$ (Euclidean) is the standard choice and penalizes large single-criterion gaps moderately.
- $p\to\infty$ (Chebyshev) takes the maximum deviation and is the least compensatory.

#### Weight Sources

| Source | Basis | Comment |
| --- | --- | --- |
| Direct assignment or point allocation | Expert or stakeholder judgment | Fast, but prone to bias |
| AHP or ANP | Pairwise comparison with consistency check | Common in logistics studies. The Analytic Network Process (ANP) extends AHP to dependent criteria |
| Entropy weighting | Data contrast across alternatives | Objective: a criterion on which all alternatives look alike gets low weight |
| CRITIC | Contrast intensity plus inter-criteria correlation | Objective. Penalizes redundant (correlated) criteria |
| Equal weights | No preference information | Useful as a baseline for sensitivity analysis |

The Shannon-entropy weighting scheme uses:

$$p_{ij}=\frac{x_{ij}}{\sum_{i=1}^{m}x_{ij}},\quad E_j=-\frac{1}{\ln m}\sum_{i=1}^{m}p_{ij}\ln p_{ij},\quad w_j=\frac{1-E_j}{\sum_{k=1}^{n}(1-E_k)}$$

Entropy weights measure how much a criterion differentiates the alternatives, not how important it is to the decision-maker. A criterion that matters greatly but varies little across candidate sites receives a small entropy weight.

### Worked Example: Four-Site Distribution-Center Ranking

**Example**

An operator ranks four pre-screened candidate sites on five criteria. The data are illustrative.

| Criterion | Type | Unit | Weight |
| --- | --- | --- | --- |
| C1 Transport access score | Benefit | 1–10 | 0.30 |
| C2 Labor pool within 30-minute commute | Benefit | thousand workers | 0.15 |
| C3 Land and rent cost | Cost | USD/m² | 0.20 |
| C4 Distance to demand centroid | Cost | km | 0.25 |
| C5 Flood-risk index | Cost | 1–10 | 0.10 |

Decision matrix $X$:

| Site | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| S1 | 8 | 45 | 120 | 35 | 7 |
| S2 | 6 | 60 | 80 | 22 | 4 |
| S3 | 9 | 30 | 150 | 28 | 8 |
| S4 | 5 | 55 | 60 | 50 | 3 |

**Step 2: Vector normalization.** The column norms are 14.3527, 97.7241, 216.5641, 70.6612 and 11.7473.

| Site | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| S1 | 0.5574 | 0.4605 | 0.5541 | 0.4953 | 0.5959 |
| S2 | 0.4180 | 0.6140 | 0.3694 | 0.3113 | 0.3405 |
| S3 | 0.6271 | 0.3070 | 0.6926 | 0.3963 | 0.6810 |
| S4 | 0.3484 | 0.5628 | 0.2771 | 0.7076 | 0.2554 |

**Step 3: Weighted normalized matrix $V$.**

| Site | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| S1 | 0.1672 | 0.0691 | 0.1108 | 0.1238 | 0.0596 |
| S2 | 0.1254 | 0.0921 | 0.0739 | 0.0778 | 0.0341 |
| S3 | 0.1881 | 0.0460 | 0.1385 | 0.0991 | 0.0681 |
| S4 | 0.1045 | 0.0844 | 0.0554 | 0.1769 | 0.0255 |

**Step 4: Ideal and anti-ideal solutions.**

|  | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| PIS $v_j^+$ | 0.1881 | 0.0921 | 0.0554 | 0.0778 | 0.0255 |
| NIS $v_j^-$ | 0.1045 | 0.0460 | 0.1385 | 0.1769 | 0.0681 |

**Steps 5 to 7: Separation, closeness and rank.**

| Site | $S_i^+$ | $S_i^-$ | $C_i$ | Rank |
| --- | --- | --- | --- | --- |
| S1 | 0.0855 | 0.0901 | 0.5131 | 3 |
| S2 | 0.0659 | 0.1331 | 0.6687 | 1 |
| S3 | 0.1063 | 0.1142 | 0.5181 | 2 |
| S4 | 0.1299 | 0.1010 | 0.4374 | 4 |

**Interpretation**

S2 is clearly first. It has the best labor pool, the lowest distance to demand and the lowest risk among the viable options on most criteria, even though its transport score is not the highest. S3 has the best transport score but the highest land cost and flood risk. The gap between S3 (0.5181) and S1 (0.5131) is only 0.005, which should be treated as a near-tie and not as a meaningful ranking difference.

### Sensitivity and Robustness Analysis

#### Normalization, Metric and Weight Variants

| Configuration | S1 | S2 | S3 | S4 | Ranking |
| --- | --- | --- | --- | --- | --- |
| Vector, $p=2$ (base case) | 0.5131 | 0.6687 | 0.5181 | 0.4374 | S2 > S3 > S1 > S4 |
| Linear max, $p=2$ | 0.4315 | 0.6120 | 0.4925 | 0.4348 | S2 > S3 > S4 > S1 |
| Min-max, $p=2$ | 0.5597 | 0.6020 | 0.5664 | 0.3956 | S2 > S3 > S1 > S4 |
| Vector, $p=1$ | 0.4938 | 0.7469 | 0.4555 | 0.4629 | S2 > S1 > S4 > S3 |
| Vector, $p=3$ | 0.5225 | 0.6381 | 0.5275 | 0.4347 | S2 > S3 > S1 > S4 |
| Vector, Chebyshev | 0.5309 | 0.6124 | 0.5015 | 0.4562 | S2 > S1 > S3 > S4 |
| Vector, equal weights | 0.4245 | 0.7390 | 0.3824 | 0.5707 | S2 > S4 > S1 > S3 |
| Vector, entropy weights | 0.3380 | 0.7921 | 0.2847 | 0.6689 | S2 > S4 > S1 > S3 |

The entropy weights for C1 to C5 are 0.1102, 0.1316, 0.2506, 0.1985 and 0.3091.

S2 ranks first in every configuration, so that conclusion is robust. The order of S1, S3 and S4 changes with the metric and weights.

#### One-at-a-Time Weight Sweep

The weight of C1 (transport access) is varied while the other four weights keep their relative proportions.

| Weight of C1 | S1 | S2 | S3 | S4 | Ranking |
| --- | --- | --- | --- | --- | --- |
| 0.05 | 0.4399 | 0.8580 | 0.4249 | 0.5027 | S2 > S4 > S1 > S3 |
| 0.15 | 0.4552 | 0.8003 | 0.4447 | 0.4898 | S2 > S4 > S1 > S3 |
| 0.30 (base case) | 0.5131 | 0.6687 | 0.5181 | 0.4374 | S2 > S3 > S1 > S4 |
| 0.40 | 0.5679 | 0.5760 | 0.5879 | 0.3815 | S3 > S2 > S1 > S4 |
| 0.45 | 0.5966 | 0.5308 | 0.6256 | 0.3494 | S3 > S1 > S2 > S4 |
| 0.60 | 0.6742 | 0.4056 | 0.7402 | 0.2462 | S3 > S1 > S2 > S4 |

S2 remains first until the transport weight reaches roughly 0.40. Beyond that, S3 takes over. This tells the decision-makers that the choice between S2 and S3 hinges on whether transport access carries a weight well above the elicited 0.30.

#### Monte Carlo Rank Acceptability

Weights were sampled from a Dirichlet distribution centered on the base weights (concentration parameter 50 times the base weights, 10,000 draws, seed 42, vector normalization, $p=2$). The shares are the fraction of draws in which a site obtains each rank. They depend on the assumed distribution and seed and are illustrative.

| Site | Rank 1 | Rank 2 | Rank 3 | Rank 4 |
| --- | --- | --- | --- | --- |
| S1 | 1.1% | 25.4% | 71.6% | 2.0% |
| S2 | 92.0% | 3.6% | 4.5% | 0.0% |
| S3 | 6.9% | 46.4% | 18.5% | 28.1% |
| S4 | 0.0% | 24.6% | 5.5% | 69.9% |

#### Rank Reversal

Adding or removing an alternative can change the relative order of the existing ones, because normalization and the ideal points are recomputed from the alternative set. The following case adds a site S5 that is strictly worse than every other site on every criterion: (4, 25, 160, 55, 9).

| Site | $C_i$ before | $C_i$ after adding S5 | Rank before | Rank after |
| --- | --- | --- | --- | --- |
| S1 | 0.5131 | 0.6047 | 3 | 2 |
| S2 | 0.6687 | 0.6788 | 1 | 1 |
| S3 | 0.5181 | 0.5874 | 2 | 3 |
| S4 | 0.4374 | 0.4675 | 4 | 4 |
| S5 | n/a | 0.0000 | n/a | 5 |

Adding a dominated alternative reverses S1 and S3. S5 becomes the worst value on every criterion, so the anti-ideal point moves and the column norms change. Rank reversal of this kind is documented in the MCDM literature for TOPSIS. The practical mitigation is to fix the candidate set before scoring, or to define the ideal and anti-ideal points from external reference values (for example, aspiration and reservation levels) instead of from the candidates.

### Reference Implementation (Python)

Floating-point results can differ in the last digit depending on the NumPy build.

```python
import numpy as np

def topsis(X, w, benefit, norm="vector", p=2.0):
    """Return dict with closeness coefficient C and rank (1 = best)."""
    X = np.asarray(X, float)
    w = np.asarray(w, float); w = w / w.sum()
    benefit = np.asarray(benefit, bool)

    if norm == "vector":                       # direction handled at ideal selection
        R = X / np.sqrt((X ** 2).sum(axis=0))
        max_is_best = benefit
    elif norm == "max":                        # all columns become benefit-type
        R = np.where(benefit, X / X.max(axis=0), X.min(axis=0) / X)
        max_is_best = np.ones_like(benefit)
    elif norm == "minmax":
        lo, hi = X.min(axis=0), X.max(axis=0)
        R = np.where(benefit, (X - lo) / (hi - lo), (hi - X) / (hi - lo))
        max_is_best = np.ones_like(benefit)
    else:
        raise ValueError("norm must be 'vector', 'max' or 'minmax'")

    V = R * w
    pis = np.where(max_is_best, V.max(axis=0), V.min(axis=0))
    nis = np.where(max_is_best, V.min(axis=0), V.max(axis=0))
    if np.isinf(p):
        s_plus, s_minus = np.abs(V - pis).max(axis=1), np.abs(V - nis).max(axis=1)
    else:
        s_plus  = (np.abs(V - pis) ** p).sum(axis=1) ** (1 / p)
        s_minus = (np.abs(V - nis) ** p).sum(axis=1) ** (1 / p)
    C = s_minus / (s_plus + s_minus)           # undefined if both are 0
    return dict(V=V, pis=pis, nis=nis, s_plus=s_plus, s_minus=s_minus,
                C=C, rank=(-C).argsort().argsort() + 1)

sites   = ["S1", "S2", "S3", "S4"]
X = [[8, 45, 120, 35, 7],
     [6, 60,  80, 22, 4],
     [9, 30, 150, 28, 8],
     [5, 55,  60, 50, 3]]
weights = [0.30, 0.15, 0.20, 0.25, 0.10]
benefit = [True, True, False, False, False]

res = topsis(X, weights, benefit)
print("PIS    :", np.round(res["pis"], 4))
print("NIS    :", np.round(res["nis"], 4))
print("S+     :", np.round(res["s_plus"], 4))
print("S-     :", np.round(res["s_minus"], 4))
print("C      :", np.round(res["C"], 4))
print("Rank   :", res["rank"])

# Rank-reversal test: add a strictly dominated site
X5 = X + [[4, 25, 160, 55, 9]]
r5 = topsis(X5, weights, benefit)
print("With dominated S5 -> C:", np.round(r5["C"], 4), "rank:", r5["rank"])

# Robustness loop over variants
for norm, p in [("vector", 2), ("max", 2), ("minmax", 2), ("vector", 1), ("vector", np.inf)]:
    r = topsis(X, weights, benefit, norm=norm, p=p)
    print(norm, p, np.round(r["C"], 4), r["rank"])
```

**Output**

```plaintext
PIS    : [0.1881 0.0921 0.0554 0.0778 0.0255]
NIS    : [0.1045 0.046  0.1385 0.1769 0.0681]
S+     : [0.0855 0.0659 0.1063 0.1299]
S-     : [0.0901 0.1331 0.1142 0.101 ]
C      : [0.5131 0.6687 0.5181 0.4374]
Rank   : [3 1 2 4]
With dominated S5 -> C: [0.6047 0.6788 0.5874 0.4675 0.    ] rank: [2 1 3 4 5]
```

### Extensions and Variants

#### Fuzzy TOPSIS

When judgments are linguistic ("good", "very poor"), each rating becomes a triangular fuzzy number $\tilde x=(l,m,u)$. In the commonly used formulation (Chen, 2000), benefit ratings are normalized by the column maximum of $u$ and cost ratings by the column minimum of $l$. The fuzzy ideal is $\tilde v^{+}=(1,1,1)$ and the fuzzy anti-ideal is $\tilde v^{-}=(0,0,0)$. The distance between two triangular fuzzy numbers uses the vertex method:

$$d(\tilde a,\tilde b)=\sqrt{\tfrac13\left[(l_a-l_b)^2+(m_a-m_b)^2+(u_a-u_b)^2\right]}$$

#### Group TOPSIS

- **Aggregate before TOPSIS:** Combine the experts' decision matrices (arithmetic or geometric mean) and weights, then run TOPSIS once.
- **Aggregate after TOPSIS:** Run TOPSIS per expert and combine the closeness coefficients or ranks (for example, with Borda-type rank aggregation).

#### Other Variants

- **Fixed-reference or aspiration-based TOPSIS:** The ideal and anti-ideal are set from external targets, which removes dependence on the candidate set and avoids the reversal shown above.
- **Interval and grey TOPSIS:** Inputs are intervals or grey numbers to represent uncertain data.
- **Hybrid weighting:** AHP/ANP (subjective) weights are combined with entropy or CRITIC (objective) weights, for example by a multiplicative or convex combination.
- **GIS-TOPSIS:** The method is applied per raster cell or parcel to produce a suitability surface.
- **TOPSIS plus optimization:** Closeness coefficients feed a mixed-integer facility-location model as a suitability term or constraint.

### Comparison with Related Methods

| Aspect | Weighted sum (WSM) | AHP | TOPSIS | VIKOR |
| --- | --- | --- | --- | --- |
| Principle | Sum of weighted scores | Hierarchical pairwise comparison | Distance to ideal and anti-ideal | Compromise ranking by group utility and individual regret |
| Weights from | External | Derived internally | External | External |
| Handles mixed units | After normalization | Via pairwise ratios | After normalization | After normalization |
| Compensation | Full | Full | Full to partial (depends on $p$) | Controlled by the strategy weight |
| Rank reversal | Typically not (for fixed normalization) | Possible | Possible | Possible |
| Effort | Low | Medium to high | Low | Low |

### Limitations and Pitfalls

- **Compensatory behavior:** A site can rank well despite a critical weakness. Apply exclusion rules (for example, flood-zone prohibition) first.
- **Dependence on the alternative set:** Normalization and ideal points change when alternatives are added or removed, which can reverse rankings.
- **Method sensitivity:** Different normalization or distance choices can change the middle and lower ranks, as the variant table shows.
- **Independence assumption:** Criteria are treated as independent. Strongly correlated criteria (road access and transport time) effectively double-count a factor. Merge them, or use CRITIC or ANP to account for dependence.
- **No consistency check:** TOPSIS does not validate weights or scores, unlike the consistency ratio in AHP.
- **Closeness is relative:** $C_i$ is not an absolute suitability score, and a value near 0.5 is not "average". Differences in the third decimal are rarely meaningful.
- **Weight quality governs outcomes:** Poorly elicited or purely data-driven weights can dominate the result. Report weight sources and sensitivity.
- **Behavior may vary:** Software implementations differ in how they handle cost criteria under non-vector normalizations and in how they treat zero or constant columns. Verify against a hand-computed example.

### Practical Guidelines for Site Selection

1. Screen for hard constraints (zoning, flood-zone prohibition, minimum plot size) before ranking.
2. Keep the number of criteria to what can be defended, and merge or remove overlapping ones.
3. Use measured data where it exists, and anchor expert scores with a documented scale.
4. State the weight source. If weights come from AHP or ANP, retain their consistency checks.
5. Fix the candidate set before scoring, and re-run the analysis if it changes.
6. Report the sensitivity to weights, normalization and distance metric, and treat close scores as ties.
7. Record the full decision matrix, weights, ideal points and results so the ranking is auditable.

**Conclusion**

TOPSIS gives a transparent, low-effort ranking of candidate sites by their geometric closeness to an ideal profile. In the worked example, S2 is first under every configuration tested, while the order of the remaining sites depends on the metric, normalization and weights. The method is most trustworthy when hard constraints are screened beforehand, the weights are well justified and the sensitivity analysis is reported alongside the ranking.

**Related Topics**

- Weighted scoring and weighted factor-rating models
- Analytic Hierarchy Process (AHP) and Analytic Network Process (ANP) for criteria weighting
- VIKOR and PROMETHEE outranking and compromise methods
- Entropy, CRITIC and other objective weighting methods
- Fuzzy MCDM and uncertainty in expert judgments
- Rank reversal and robustness analysis in MCDM
- GIS-based suitability analysis for logistics sites
- Center-of-gravity and p-median models for generating candidate zones

**Next Steps**

- Apply TOPSIS to a candidate list produced by a center-of-gravity or p-median analysis, and compare the ranking with the quantitative cost result.
- Combine AHP-derived and entropy-derived weights and test how the rankings shift.
- Implement a fixed-reference TOPSIS variant and verify that adding a dominated alternative no longer changes the order of existing sites.
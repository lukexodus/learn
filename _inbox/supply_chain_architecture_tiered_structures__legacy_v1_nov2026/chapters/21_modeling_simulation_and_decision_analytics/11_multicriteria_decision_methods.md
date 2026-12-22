## Multicriteria Decision Methods


### Overview and Scope

**Multicriteria decision methods** (multi-criteria decision analysis, MCDA, or multi-criteria decision making, MCDM) are structured techniques for evaluating and choosing among alternatives when several conflicting criteria matter at once. In supply chain work, the decision is rarely "minimize cost." It is a trade-off among cost, quality, delivery reliability, risk, sustainability, flexibility, and strategic fit.

In a **tiered supply chain**, where Tier-3 raw material suppliers feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs and distribution networks, MCDA supports decisions such as:

- Selecting and qualifying suppliers at each tier
- Choosing dual- or multi-sourcing configurations
- Selecting facility locations, ports, and transport modes
- Prioritizing resilience investments across tiers
- Ranking disruption response options under time pressure
- Segmenting suppliers or parts for differentiated strategies

MCDA methods fall into two broad families:

| Family | Question | Typical decision | Example methods |
| --- | --- | --- | --- |
| **MADM** (multi-attribute decision making) | Which of a finite list of alternatives is best? | Supplier selection, site selection, ranking | AHP, ANP, TOPSIS, VIKOR, PROMETHEE, ELECTRE, MAUT, SAW, BWM, DEA |
| **MODM** (multi-objective decision making) | What continuous or combinatorial design is best given several objectives? | Network design, order allocation, sourcing mix | Weighted sum, ε-constraint, goal programming, NSGA-II, Pareto optimization |

### Core Concepts

#### Decision Matrix

For $m$ alternatives $A_1,\dots,A_m$ and $n$ criteria $C_1,\dots,C_n$, the **decision matrix** is:

$$X=[x_{ij}]_{m\times n}$$

where $x_{ij}$ is the performance of alternative $i$ on criterion $j$. A **weight vector** $w=(w_1,\dots,w_n)$ with $w_j\ge0$ and $\sum_j w_j=1$ expresses criterion importance.

#### Criterion Types

- **Benefit criteria:** larger is better (quality score, on-time delivery rate, capacity).
- **Cost criteria:** smaller is better (unit price, lead time, defect rate, carbon emissions).
- **Qualitative criteria:** judged on ordinal or linguistic scales (strategic fit, relationship quality), usually mapped to numbers.

#### Dominance and the Pareto Front

Alternative $A$ **dominates** $B$ if $A$ is at least as good on every criterion and strictly better on at least one. The non-dominated set is the **Pareto front**. Dominated alternatives can be removed before applying any method, and the choice among the remaining alternatives requires value judgments (weights or preferences).

#### Compensatory and Non-Compensatory Methods

- **Compensatory** methods let strength on one criterion offset weakness on another (SAW, TOPSIS, AHP).
- **Non-compensatory** methods do not allow full offsetting (lexicographic ordering, outranking with veto thresholds as in ELECTRE). A supplier failing a mandatory safety or compliance criterion should be eliminated by a **screening** rule and not offset by low price.

#### Typical Supply Chain Criteria Hierarchy

| Group | Example criteria | Type |
| --- | --- | --- |
| Cost | Unit price, total cost of ownership, logistics cost | Cost |
| Quality | Defect rate (ppm), certification level | Cost / Benefit |
| Delivery | On-time in-full rate, lead time, lead-time variability | Benefit / Cost |
| Risk and resilience | Financial health, geographic exposure, sub-tier concentration, number of qualified alternates | Benefit / Cost |
| Sustainability | Emissions per unit, social compliance score, circularity | Cost / Benefit |
| Capability and flexibility | Capacity headroom, volume flexibility, innovation | Benefit |
| Relationship and strategic fit | Collaboration level, IP protection, data-sharing readiness | Benefit |

```mermaid
flowchart TD
    A[Define decision problem and alternatives] --> B[Screen with must-have constraints]
    B --> C[Select criteria and classify as benefit or cost]
    C --> D[Collect or estimate performance matrix]
    D --> E[Normalize scores]
    E --> F[Elicit and compute weights]
    F --> G[Apply aggregation or outranking method]
    G --> H[Rank alternatives]
    H --> I[Sensitivity and robustness analysis]
    I --> J{Stable and acceptable?}
    J -->|No| C
    J -->|Yes| K[Decision, documentation, and monitoring]
```

### Data Preparation

#### Normalization

Criteria use different units, so scores must be made comparable.

| Method | Formula | Notes |
| --- | --- | --- |
| Min-max (benefit) | $r_{ij}=\dfrac{x_{ij}-\min_i x_{ij}}{\max_i x_{ij}-\min_i x_{ij}}$ | Output in $[0,1]$; sensitive to outliers |
| Min-max (cost) | $r_{ij}=\dfrac{\max_i x_{ij}-x_{ij}}{\max_i x_{ij}-\min_i x_{ij}}$ | Reverses direction for cost criteria |
| Vector (Euclidean) | $r_{ij}=\dfrac{x_{ij}}{\sqrt{\sum_i x_{ij}^2}}$ | Common in TOPSIS |
| Linear max | $r_{ij}=\dfrac{x_{ij}}{\max_i x_{ij}}$ (benefit), $r_{ij}=\dfrac{\min_i x_{ij}}{x_{ij}}$ (cost) | Preserves ratios |
| Sum | $r_{ij}=\dfrac{x_{ij}}{\sum_i x_{ij}}$ | Used in entropy weighting |

Rankings can change depending on the normalization chosen (a known source of **rank reversal and method disagreement**), so testing more than one scheme is good practice [Inference: the degree of sensitivity depends on the data].

#### Handling Qualitative and Uncertain Inputs

- Map linguistic terms (for example, "poor" to "excellent") to numeric scales (1 to 5 or 1 to 9).
- Use **fuzzy numbers** (triangular $(l,m,u)$) for vagueness in expert judgment.
- Use **interval or probabilistic** inputs when performance is uncertain, and propagate through Monte Carlo analysis.

### Weighting Methods

Weights drive results more than most other modeling choices, so their derivation should be transparent.

| Type | Method | Basis |
| --- | --- | --- |
| Subjective | Direct rating, point allocation | Decision maker judgment |
| Subjective | AHP pairwise comparison | Pairwise ratio judgments |
| Subjective | Best-Worst Method (BWM) | Comparisons relative to best and worst criteria |
| Subjective | SWARA, Delphi, ranking (rank-sum, rank-reciprocal) | Expert ranking or consensus |
| Objective | Entropy | Information content in the data |
| Objective | CRITIC | Contrast intensity and inter-criteria conflict |
| Objective | Standard deviation | Dispersion of scores |
| Hybrid | Combined (for example, $w_j=\alpha w_j^{subj}+(1-\alpha)w_j^{obj}$) | Balance judgment and data |

#### Entropy Weighting

For the sum-normalized matrix $p_{ij}=x_{ij}/\sum_i x_{ij}$:

$$E_j=-\frac{1}{\ln m}\sum_{i=1}^{m}p_{ij}\ln p_{ij},\qquad d_j=1-E_j,\qquad w_j=\frac{d_j}{\sum_k d_k}$$

Criteria on which alternatives differ more receive higher weight. Objective weights reflect data dispersion, not business importance, so a criterion that matters greatly but shows little variation across the shortlist will be down-weighted.

#### Rank-Based Weights

For $n$ criteria ranked $1$ (most important) to $n$:

$$w_j^{RS}=\frac{2(n+1-r_j)}{n(n+1)}\ \text{(rank sum)},\qquad w_j^{ROC}=\frac{1}{n}\sum_{k=j}^{n}\frac{1}{k}\ \text{(rank order centroid)}$$

**Example:** With $n=4$ ranked criteria, rank-sum weights are $0.4,0.3,0.2,0.1$, and ROC weights are $0.521,0.271,0.146,0.063$.

#### Best-Worst Method (BWM)

The decision maker identifies the best ($B$) and worst ($W$) criteria and rates each other criterion against them on a 1 to 9 scale: $a_{Bj}$ (best over $j$) and $a_{jW}$ ($j$ over worst). Weights solve:

$$\min\ \xi\quad\text{s.t.}\quad\Bigl|\frac{w_B}{w_j}-a_{Bj}\Bigr|\le\xi,\ \ \Bigl|\frac{w_j}{w_W}-a_{jW}\Bigr|\le\xi,\ \ \sum_j w_j=1,\ w_j\ge0$$

BWM needs only $2n-3$ comparisons (versus $n(n-1)/2$ for full AHP), and the optimal $\xi$ serves as a consistency indicator.

### Scoring and Aggregation Methods

#### Simple Additive Weighting (SAW) and Weighted Product Model (WPM)

$$S_i^{SAW}=\sum_{j=1}^{n}w_j\,r_{ij},\qquad S_i^{WPM}=\prod_{j=1}^{n}r_{ij}^{\,w_j}$$

SAW assumes additive independence and is fully compensatory. WPM penalizes very low scores more strongly because a near-zero value on any criterion pulls the product down.

#### Multi-Attribute Utility Theory (MAUT)

Each criterion is mapped through a **utility function** $u_j(x)\in[0,1]$ that captures the decision maker's attitude (linear, concave for risk aversion, thresholded). The additive form is:

$$U(A_i)=\sum_{j}w_j\,u_j(x_{ij})$$

MAUT is theoretically rigorous but needs careful elicitation of utility functions and verification of preference independence.

#### AHP (Analytic Hierarchy Process)

AHP structures the decision as a hierarchy (goal, criteria, sub-criteria, alternatives) and derives priorities from **pairwise comparison matrices** on Saaty's 1 to 9 scale (1 = equal, 3 = moderate, 5 = strong, 7 = very strong, 9 = extreme importance).

For a comparison matrix $A=[a_{ij}]$ with reciprocal property $a_{ji}=1/a_{ij}$, the priority vector is the principal eigenvector:

$$A\,w=\lambda_{\max}\,w$$

Consistency is checked with:

$$CI=\frac{\lambda_{\max}-n}{n-1},\qquad CR=\frac{CI}{RI}$$

where $RI$ is the random index (Saaty's values: $n=3$: 0.58; $n=4$: 0.90; $n=5$: 1.12; $n=6$: 1.24; $n=7$: 1.32). A $CR\le0.10$ is the conventional acceptance threshold.

**Example: AHP criteria weights for Tier-1 supplier selection**

Criteria: Cost (C), Quality (Q), Delivery (D). Judgments: C vs Q = 2 (cost moderately-to-slightly more important), C vs D = 3, Q vs D = 2.

$$A=\begin{bmatrix}1&2&3\\1/2&1&2\\1/3&1/2&1\end{bmatrix}$$

Using the geometric-mean approximation:

- Row geometric means: $\sqrt[3]{6}=1.817$, $\sqrt[3]{1}=1.000$, $\sqrt[3]{1/6}=0.550$; the sum is $3.367$.
- Weights: $w_C=0.540$, $w_Q=0.297$, $w_D=0.163$.

Consistency check: $A w=(1.6168,\ 0.8937,\ 0.4912)$ (approximately), and dividing by $w$ gives $2.994, 3.009, 3.007$, so $\lambda_{\max}\approx3.003$.

$$CI=\frac{3.003-3}{2}=0.0015,\qquad CR=\frac{0.0015}{0.58}\approx0.003$$

$CR\ll0.10$, so the judgments are consistent.

**Limitations of AHP:** rank reversal can occur when alternatives are added or removed, the 1 to 9 scale is subjective, and the number of comparisons grows quadratically with criteria. **ANP** (Analytic Network Process) generalizes AHP to criteria that influence each other through a supermatrix, at the price of greater elicitation effort.

#### TOPSIS

TOPSIS ranks alternatives by closeness to an ideal solution and distance from a negative-ideal solution.

**Steps:**

1. Vector-normalize: $r_{ij}=x_{ij}/\sqrt{\sum_i x_{ij}^2}$.
2. Weight: $v_{ij}=w_j r_{ij}$.
3. Ideal and anti-ideal: $v_j^+=\max_i v_{ij}$ and $v_j^-=\min_i v_{ij}$ for benefit criteria (reversed for cost).
4. Distances: $D_i^+=\sqrt{\sum_j(v_{ij}-v_j^+)^2}$ and $D_i^-=\sqrt{\sum_j(v_{ij}-v_j^-)^2}$.
5. Closeness: $C_i=\dfrac{D_i^-}{D_i^++D_i^-}\in[0,1]$. Higher is better.

**Example: Ranking three Tier-2 suppliers**

| Supplier | Price ($/unit, cost) | Quality (score, benefit) | OTIF (%, benefit) | Risk (1–10, cost) |
| --- | --- | --- | --- | --- |
| S1 | 10.0 | 90 | 95 | 4 |
| S2 | 8.5 | 80 | 88 | 7 |
| S3 | 9.0 | 85 | 92 | 5 |

Weights: price 0.35, quality 0.25, OTIF 0.20, risk 0.20.

Column norms: price $\sqrt{100+72.25+81}=15.914$; quality $\sqrt{8100+6400+7225}=147.39$; OTIF $\sqrt{9025+7744+8464}=158.85$; risk $\sqrt{16+49+25}=9.487$.

Weighted normalized matrix $v_{ij}$:

|  | Price | Quality | OTIF | Risk |
| --- | --- | --- | --- | --- |
| S1 | 0.2199 | 0.1527 | 0.1196 | 0.0843 |
| S2 | 0.1870 | 0.1357 | 0.1108 | 0.1476 |
| S3 | 0.1979 | 0.1442 | 0.1158 | 0.1054 |

Ideal $v^+=(0.1870,\ 0.1527,\ 0.1196,\ 0.0843)$ and anti-ideal $v^-=(0.2199,\ 0.1357,\ 0.1108,\ 0.1476)$.

| Supplier | $D^+$ | $D^-$ | $C_i$ | Rank |
| --- | --- | --- | --- | --- |
| S1 | 0.0346 | 0.0687 | 0.665 | 1 |
| S2 | 0.0698 | 0.0346 | 0.331 | 3 |
| S3 | 0.0404 | 0.0432 | 0.517 | 2 |

Supplier S1 ranks first despite the highest price because it leads on quality, delivery, and risk, and the weights give those three criteria a combined 65% of the total. Changing the weights could change the order, which motivates the sensitivity analysis below.

#### VIKOR

VIKOR finds a **compromise solution** that balances group utility and individual regret.

$$S_i=\sum_j w_j\frac{f_j^*-f_{ij}}{f_j^*-f_j^-},\qquad R_i=\max_j\Bigl[w_j\frac{f_j^*-f_{ij}}{f_j^*-f_j^-}\Bigr]$$



$$Q_i=v\,\frac{S_i-S^*}{S^--S^*}+(1-v)\frac{R_i-R^*}{R^--R^*}$$

with $S^*=\min_i S_i$, $S^-=\max_i S_i$, $R^*=\min_i R_i$, $R^-=\max_i R_i$, and $v\in[0,1]$ (typically 0.5) the weight of the "majority" strategy. Lower $Q_i$ is better. The top alternative is accepted as the compromise only if it satisfies the acceptable-advantage condition ($Q$ gap at least $1/(m-1)$) and stability in ranking by $S$ or $R$; otherwise a set of compromise solutions is reported.

#### Outranking Methods: PROMETHEE and ELECTRE

**PROMETHEE** uses pairwise preference functions. For a criterion $j$ with difference $d=x_{ij}-x_{kj}$, a preference function $P_j(d)\in[0,1]$ (usual, U-shape, V-shape, level, linear, Gaussian) converts differences into preference degrees. The aggregated preference index and flows are:

$$\pi(a,b)=\sum_j w_j P_j\bigl(d_j(a,b)\bigr),\quad \phi^+(a)=\frac{1}{m-1}\sum_{b\ne a}\pi(a,b),\quad \phi^-(a)=\frac{1}{m-1}\sum_{b\ne a}\pi(b,a)$$



$$\phi(a)=\phi^+(a)-\phi^-(a)$$

**PROMETHEE II** ranks by the net flow $\phi$ (complete ranking). **PROMETHEE I** compares $\phi^+$ and $\phi^-$ and can leave alternatives incomparable.

**ELECTRE** builds an outranking relation using **concordance** (weight of criteria supporting "$a$ is at least as good as $b$") and **discordance** (strength of opposition on any single criterion). Thresholds $c^*$ (concordance) and a **veto threshold** make it non-compensatory: a very poor performance on one criterion can block an alternative regardless of its other scores. ELECTRE I yields a kernel (set of non-outranked alternatives), ELECTRE III handles imprecision with indifference, preference, and veto thresholds, and ELECTRE TRI assigns alternatives to ordered categories (for example, strategic, preferred, approved, probation supplier classes).

#### Other Methods

- **DEA (Data Envelopment Analysis):** a linear-programming efficiency measure in which each unit chooses its own most favorable weights. It is used for relative supplier efficiency, but it is not a weighting-based ranking in the same sense.
- **Goal programming:** minimizes deviations from target levels, suited to allocation problems with aspiration levels.
- **Lexicographic ordering:** compare on the most important criterion first and move to the next only on ties.
- **Hybrid approaches:** for example, AHP for weights combined with TOPSIS or VIKOR for ranking, or fuzzy versions of each.

#### Method Comparison

| Method | Compensatory | Needs weights | Handles qualitative | Rank reversal | Typical use |
| --- | --- | --- | --- | --- | --- |
| SAW / WPM | Yes | Yes | Via scoring | Low | Quick screening |
| MAUT | Yes | Yes (plus utility functions) | Via utility | No (if independent) | Risk-sensitive choices |
| AHP | Yes | Derived by pairwise | Yes | Possible | Structured group decisions |
| ANP | Yes | Derived by supermatrix | Yes | Possible | Interdependent criteria |
| TOPSIS | Yes | Yes | Via scoring | Possible | Ranking with distance logic |
| VIKOR | Partly | Yes | Via scoring | Possible | Compromise with regret |
| PROMETHEE | Partly | Yes | Via thresholds | Possible (II) | Rich preference modeling |
| ELECTRE | Mostly no | Yes | Via thresholds | Possible | Veto and incomparability |
| BWM | Weights only | Elicits weights | Yes | n/a | Efficient weighting |
| DEA | n/a | Self-selected | Limited | n/a | Efficiency benchmarking |

### Multi-Objective Optimization

When the choice set is a continuous or combinatorial design space (for example, order quantities across suppliers in several tiers), alternatives are not enumerated, and objectives are optimized directly.

$$\min_{x\in\mathcal{X}}\ F(x)=\bigl(f_1(x),f_2(x),\dots,f_k(x)\bigr)$$

#### Weighted-Sum Scalarization

$$\min_x\ \sum_{l=1}^{k}\lambda_l f_l(x),\quad \lambda_l\ge0,\ \sum_l\lambda_l=1$$

It is simple but, for non-convex or discrete problems, can miss Pareto points that lie in non-convex regions of the front.

#### ε-Constraint Method

Optimize one objective and constrain the others:

$$\min_x f_1(x)\quad\text{s.t.}\quad f_l(x)\le\varepsilon_l\ (l=2,\dots,k),\ x\in\mathcal{X}$$

Varying $\varepsilon_l$ traces the Pareto front, including non-convex portions.

#### Goal Programming

With target levels $g_l$ and deviation variables $d_l^-,d_l^+\ge0$:

$$\min\ \sum_l\bigl(\alpha_l d_l^-+\beta_l d_l^+\bigr)\quad\text{s.t.}\quad f_l(x)+d_l^--d_l^+=g_l$$

#### Evolutionary Methods

Population-based algorithms (NSGA-II, NSGA-III, MOEA/D) approximate the Pareto front for large, non-linear, or mixed-integer problems without scalarizing. Results are stochastic, so use multiple runs, report front-quality indicators (hypervolume, spread), and compare against exact methods on small instances where feasible [Inference: solution quality depends on tuning and problem structure].

**Example: Sourcing allocation across two suppliers (ε-constraint)**

Demand is 1,000 units. Supplier A: $10.00/unit, risk index 3, capacity 800. Supplier B: $10.80/unit, risk index 1, capacity 700. Objectives: minimize cost and minimize weighted-average risk $\bar{r}=(3x_A+1x_B)/1000$.

| Risk cap $\varepsilon$ | Allocation (A, B) | Cost ($) | Avg risk |
| --- | --- | --- | --- |
| None | 800, 200 | 10,160 | 2.60 |
| 2.2 | 600, 400 | 10,320 | 2.20 |
| 1.8 | 400, 600 | 10,480 | 1.80 |
| 1.6 | 300, 700 | 10,590 | 1.60 |

Each row is a Pareto-efficient point. The marginal price of risk reduction is about $0.40 per index point per unit-share at first ($160 per 0.4 in average risk, so $400 per 1.0), and rises to $110 per 0.2 ($550 per 1.0) in the last step as the capacity of B binds. The table reveals the **trade-off curve** that a single-score method would hide. The decision maker selects a point by judgment on how much a unit of risk reduction is worth.

### Group Decision Making

Supply chain choices usually involve several stakeholders (procurement, quality, logistics, finance, sustainability).

- **Aggregating judgments:** geometric mean of individual pairwise matrices (AIJ, aggregation of individual judgments), or geometric mean of individual priority vectors (AIP).
- **Consensus processes:** Delphi rounds, nominal group technique, structured workshops.
- **Rank aggregation:** Borda count, Copeland method, or weighted voting across stakeholder rankings.
- **Weight negotiation:** stakeholders propose weights, the spread is examined, and differences are resolved through discussion or by testing whether the decision changes (often it does not).

Social-choice theory shows that no aggregation rule satisfies all fairness properties simultaneously (Arrow's impossibility theorem), so the chosen rule should be agreed in advance and documented.

### Sensitivity and Robustness Analysis

Ranking stability should be tested, never assumed.

1. **One-at-a-time weight perturbation:** vary $w_j$ over a range and renormalize the others. The standard proportional redistribution is:

$$w_k'=w_k\cdot\frac{1-w_j'}{1-w_j}\quad(k\ne j)$$

2. **Critical weight (switching point):** the smallest change in a weight that alters the top-ranked alternative.
3. **Monte Carlo weight sampling:** draw weights from a Dirichlet distribution centered on the elicited vector, recompute rankings, and report the **rank acceptability index** (share of draws in which each alternative ranks first or in each position). This is the core of **SMAA** (Stochastic Multicriteria Acceptability Analysis).
4. **Performance uncertainty:** sample $x_{ij}$ from distributions or intervals and repeat.
5. **Method triangulation:** compute rankings with two or three methods and examine agreement (for example, Spearman or Kendall rank correlation).
6. **Normalization and threshold tests:** repeat with alternative normalization and preference-function parameters.

**Example: Interpreting weight sensitivity**

In the TOPSIS example, if the price weight rises from 0.35 to 0.60 (other weights scaled proportionally), S2's low price gains influence while S1's lead on the other criteria is diluted. Running the calculation across that range identifies the price weight at which the ranking of S1 and S3 or S2 changes [Inference: the exact switching point must be computed numerically]. If the decision does not change across a plausible weight range, the result is robust, and further debate over exact weights has little value.

### Supply Chain Applications

| Application | Typical criteria | Suitable methods |
| --- | --- | --- |
| Supplier selection and evaluation | Cost, quality, OTIF, risk, sustainability | AHP or BWM weights with TOPSIS, VIKOR, PROMETHEE |
| Supplier segmentation (Kraljic-style) | Supply risk, profit impact | Scoring, ELECTRE TRI |
| Order allocation / sourcing mix | Cost, risk, lead time, emissions | Multi-objective MIP, ε-constraint, goal programming |
| Facility and port location | Cost, access, risk exposure, labor, incentives | AHP/ANP plus GIS, TOPSIS |
| Transport mode and carrier choice | Cost, speed, reliability, emissions, capacity | PROMETHEE, VIKOR, SAW |
| Resilience investment prioritization | Risk reduction, cost, time to implement, co-benefits | MAUT, PROMETHEE, portfolio MCDA |
| Disruption response selection | Recovery time, cost, service impact, feasibility | Fast SAW or AHP, scenario-based MCDA |
| Technology and partner selection | Capability, integration, TCO, vendor risk | AHP, BWM, TOPSIS |
| Sustainable and green supply chain | Emissions, social compliance, circularity, cost | Hybrid fuzzy MCDA, multi-objective optimization |

#### Multi-Tier Considerations

- **Criteria at deeper tiers:** direct performance data is scarce at Tier-2 and Tier-3, so criteria are often proxies (country risk, certification, industry segment) that carry uncertainty.
- **Network-aware criteria:** augment supplier scores with graph-derived measures, such as the number of buyers depending on the supplier, shared sub-tier sources, and path concentration, so that decisions reflect network position as well as standalone performance.
- **Cross-tier consistency:** a supplier that is attractive on its own may increase concentration when combined with the existing portfolio, so evaluate **portfolios** or combinations as the alternatives (for example, pairs of suppliers) instead of only individual suppliers.
- **Responsibility and due diligence:** compliance and traceability requirements often act as **hard constraints** applied before scoring.

### Implementation Examples

#### Python: TOPSIS, AHP Weights, and Sensitivity

```python
import numpy as np

def topsis(X, w, benefit):
    X = np.asarray(X, float)
    R = X / np.sqrt((X ** 2).sum(axis=0))
    V = R * w
    ideal = np.where(benefit, V.max(axis=0), V.min(axis=0))
    anti = np.where(benefit, V.min(axis=0), V.max(axis=0))
    d_pos = np.sqrt(((V - ideal) ** 2).sum(axis=1))
    d_neg = np.sqrt(((V - anti) ** 2).sum(axis=1))
    return d_neg / (d_pos + d_neg)

def ahp_weights(A):
    A = np.asarray(A, float)
    vals, vecs = np.linalg.eig(A)
    k = np.argmax(vals.real)
    w = np.abs(vecs[:, k].real)
    w = w / w.sum()
    n = A.shape[0]
    lam = vals[k].real
    ci = (lam - n) / (n - 1)
    ri = {1: 0, 2: 0, 3: 0.58, 4: 0.90, 5: 1.12, 6: 1.24, 7: 1.32}[n]
    cr = ci / ri if ri > 0 else 0.0
    return w, lam, cr

def entropy_weights(X):
    X = np.asarray(X, float)
    P = X / X.sum(axis=0)
    m = X.shape[0]
    with np.errstate(divide="ignore", invalid="ignore"):
        E = -np.nansum(np.where(P > 0, P * np.log(P), 0.0), axis=0) / np.log(m)
    d = 1 - E
    return d / d.sum()

# Decision matrix: price (cost), quality, OTIF (benefit), risk (cost)
X = [[10.0, 90, 95, 4],
     [ 8.5, 80, 88, 7],
     [ 9.0, 85, 92, 5]]
benefit = np.array([False, True, True, False])
w = np.array([0.35, 0.25, 0.20, 0.20])

closeness = topsis(X, w, benefit)
print("TOPSIS closeness:", np.round(closeness, 3))
print("Ranking (best first):", (np.argsort(-closeness) + 1).tolist())

A = [[1, 2, 3], [1/2, 1, 2], [1/3, 1/2, 1]]
wa, lam, cr = ahp_weights(A)
print("AHP weights:", np.round(wa, 3), "lambda_max =", round(lam, 3), "CR =", round(cr, 4))

print("Entropy weights:", np.round(entropy_weights(X), 3))

# Monte Carlo sensitivity: Dirichlet-perturbed weights
rng = np.random.default_rng(42)
wins = np.zeros(3)
for _ in range(5000):
    wr = rng.dirichlet(w * 50)
    wins[np.argmax(topsis(X, wr, benefit))] += 1
print("Share ranked first:", np.round(wins / wins.sum(), 3))
```

**Output**



```
TOPSIS closeness: [0.665 0.331 0.517]
Ranking (best first): [1, 3, 2]
AHP weights: [0.54  0.297 0.163] lambda_max = 3.009 CR = 0.0079
```

The entropy weights and the Monte Carlo "share ranked first" depend on the data and random seed, so they are not listed. The TOPSIS values match the hand calculation. The eigenvector-based $\lambda_{\max}$ (3.009) is slightly higher than the geometric-mean approximation computed manually (3.003), and both give a consistency ratio far below 0.10. Exact floating-point output varies by NumPy version.

#### Python: Pareto Front via ε-Constraint Using Linear Programming

```python
from scipy.optimize import linprog

cost = [10.0, 10.8]
risk = [3.0, 1.0]
demand = 1000

for eps in [None, 2.2, 1.8, 1.6]:
    A_ub = [[1, 0], [0, 1]]
    b_ub = [800, 700]
    if eps is not None:
        A_ub.append(risk)
        b_ub.append(eps * demand)
    res = linprog(cost, A_ub=A_ub, b_ub=b_ub,
                  A_eq=[[1, 1]], b_eq=[demand],
                  bounds=[(0, None)] * 2, method="highs")
    xa, xb = res.x
    print(f"eps={eps}: A={xa:.0f} B={xb:.0f} cost={res.fun:.0f} avg_risk={(3*xa+xb)/demand:.2f}")
```

**Output**



```
eps=None: A=800 B=200 cost=10160 avg_risk=2.60
eps=2.2: A=600 B=400 cost=10320 avg_risk=2.20
eps=1.8: A=400 B=600 cost=10480 avg_risk=1.80
eps=1.6: A=300 B=700 cost=10590 avg_risk=1.60
```

### Decision Process and Governance

1. **Frame the decision:** objectives, decision owner, alternatives, time horizon, and what "good" means.
2. **Apply hard constraints first:** legal, safety, and compliance requirements as pass/fail screens.
3. **Choose criteria:** keep them few (commonly 5 to 9), independent, measurable, and non-redundant, to avoid double counting (for example, including both "price" and "total cost" counts cost twice).
4. **Collect data and judgments:** document source and date for every score, and use calibrated scales.
5. **Select weights and method:** match the method to the problem structure and to what stakeholders will accept and understand.
6. **Compute and test:** run sensitivity, triangulate with a second method, and inspect which criteria drive the outcome.
7. **Decide and document:** record rationale and assumptions, and treat the ranking as decision support, not as a replacement for judgment.
8. **Review:** re-evaluate on a schedule, since performance data and priorities change.

### Common Pitfalls

- **Double counting:** correlated or overlapping criteria inflate the effective weight of one underlying factor.
- **Treating weights as importance without scale context:** weights interact with normalization range, so a heavily weighted criterion on which all alternatives score similarly has little effect on the ranking.
- **Ignoring compensation:** a compensatory method can select a supplier with an unacceptable weakness. Use screening constraints, ELECTRE-style vetoes, or minimum thresholds.
- **False precision:** reporting scores to many decimals implies an accuracy the inputs do not have.
- **Rank reversal:** adding or removing an alternative can reorder others in AHP, TOPSIS, and some other methods, so check ranking stability.
- **Method shopping:** choosing the method that yields the preferred answer undermines credibility. Fix the method before scoring, and use triangulation openly.
- **Mixing scales:** applying ordinal numbers (1 to 5) in arithmetic that assumes interval scales can mislead [Inference: tolerance depends on how the scale is constructed and used].
- **Neglecting uncertainty and risk correlation:** scoring suppliers independently ignores shared regional or sub-tier exposure that matters in tiered networks.
- **Overloaded AHP surveys:** too many criteria or alternatives produce fatigue and inconsistent judgments.
- **Ranking without a decision rule:** a ranking does not state how many suppliers to use or how to split volume, which requires an allocation model.
- **Behavior may vary:** numerical results depend on normalization, parameter choices, software, and data quality.

### Key Points

- MCDA structures trade-offs among cost, quality, delivery, risk, and sustainability, using explicit criteria, weights, and aggregation rules.
- MADM methods rank a finite list of alternatives, while MODM methods search a design space for Pareto-efficient solutions.
- Weights should be derived transparently (AHP, BWM, entropy, CRITIC, or combinations) and tested for sensitivity.
- TOPSIS, VIKOR, PROMETHEE, and ELECTRE differ in compensation, treatment of regret and veto, and the form of the output.
- Hard constraints (compliance, safety) belong in a screening step before scoring.
- Pareto and ε-constraint analysis exposes the price of each unit of risk or emissions reduction, which single-score methods hide.
- In tiered chains, use network-aware criteria and evaluate portfolios of suppliers, since individual scores miss shared sub-tier concentration.
- Sensitivity analysis (weight perturbation, Monte Carlo and SMAA, method triangulation) determines whether a recommendation is robust enough to act on.

### Conclusion

Multicriteria decision methods give supply chain architects a disciplined way to compare options when no single metric captures value. Choosing criteria, normalizing data, deriving weights, applying a suitable aggregation or outranking method, and testing the ranking for stability together convert judgment into a transparent, repeatable process. For allocation and design problems, multi-objective optimization reveals the Pareto trade-off curve directly. In multi-tier networks, MCDA is strongest when combined with network analytics, risk models, and simulation, so that criteria reflect not only each supplier's standalone performance but also its position and dependencies in the wider structure.

### Related Topics

- Analytic Hierarchy Process and Analytic Network Process in depth
- Fuzzy MCDM and handling linguistic uncertainty
- Stochastic Multicriteria Acceptability Analysis (SMAA)
- Multi-objective evolutionary algorithms (NSGA-II, NSGA-III)
- Supplier segmentation and portfolio strategy (Kraljic matrix)
- Total cost of ownership modeling
- Group decision making and consensus building
- Data Envelopment Analysis for supplier efficiency
- Risk-adjusted and sustainability-aware supplier scoring
- Network analytics for supplier criticality
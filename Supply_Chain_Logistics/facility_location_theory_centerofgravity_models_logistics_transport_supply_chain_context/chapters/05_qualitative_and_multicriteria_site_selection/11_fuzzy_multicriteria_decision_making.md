## Fuzzy Multi-Criteria Decision Making


### Overview

**Multi-Criteria Decision Making (MCDM)** evaluates a finite set of alternatives (here, candidate or existing sites) against several, often conflicting, criteria. Classical MCDM methods such as the Analytic Hierarchy Process (AHP), TOPSIS, VIKOR, ELECTE, and PROMETHEE need crisp numbers: a score of 7, a weight of 0.35. Site selection rarely supplies such numbers:

- Many criteria are **qualitative** (community acceptance, regulatory climate, expansion potential, labor skill quality).
- Quantitative criteria are **uncertain** (a land price quoted as a range, a forecast demand, a projected build cost).
- Experts express judgments **linguistically** ("accessibility is *good*", "cost is *moderately more important* than risk") and are not able to defend a single exact number.

**Fuzzy MCDM** combines MCDM with **fuzzy set theory** (Zadeh, 1965). Vague judgments are modeled as **fuzzy numbers** with a graded membership function, propagated through the MCDM calculation using fuzzy arithmetic, and converted to a crisp ranking at the end.

**Key Points**

- Fuzzy sets model *vagueness* (imprecise meaning, such as "good access"). They do not model *randomness* (the likelihood of an event); the two are complementary, and the distinction affects how results should be interpreted.
- The most common representation in logistics and site selection is the **triangular fuzzy number (TFN)** $(l,m,u)$ because it is easy to elicit, easy to compute with, and adequate for most linguistic scales.
- Fuzzy MCDM is a **family**: fuzzy AHP, fuzzy ANP, fuzzy TOPSIS, fuzzy VIKOR, fuzzy BWM, fuzzy DEMATEL, fuzzy PROMETHEE, and many more. They differ in *what they compute* (weights, rankings, causal structure) but share the same fuzzy building blocks.
- Fuzzification does not automatically improve decisions. Its value depends on the quality of the elicitation, on sensitivity analysis, and on whether a crisp model would reach the same conclusion.

---

### Fuzzy Set Foundations

#### Fuzzy Sets and Membership Functions

A **fuzzy set** $\tilde A$ on a universe $X$ is defined by a membership function $\mu_{\tilde A}:X\to[0,1]$. The value $\mu_{\tilde A}(x)$ is the degree to which $x$ belongs to $\tilde A$. A crisp set is the special case where $\mu\in\{0,1\}$.

| Term | Definition |
| --- | --- |
| **Support** | $\{x:\mu_{\tilde A}(x)>0\}$ |
| **Core** | $\{x:\mu_{\tilde A}(x)=1\}$ |
| **$\alpha$-cut** | $\tilde A_\alpha=\{x:\mu_{\tilde A}(x)\ge\alpha\}$, a crisp set for each $\alpha\in(0,1]$ |
| **Normal fuzzy set** | A set with at least one $x$ where $\mu=1$ |
| **Convex fuzzy set** | All $\alpha$-cuts are intervals |
| **Fuzzy number** | A normal, convex fuzzy set on the real line with a bounded support |

The **extension principle** lifts a crisp function $f$ to fuzzy arguments: $\mu_{f(\tilde A)}(y)=\sup_{x:\,f(x)=y}\mu_{\tilde A}(x)$. All fuzzy arithmetic below is a special case or approximation of this principle.

#### Triangular and Trapezoidal Fuzzy Numbers

A **triangular fuzzy number** $\tilde a=(l,m,u)$, with $l\le m\le u$, has the membership function

$$\mu_{\tilde a}(x)=
\begin{cases}
\dfrac{x-l}{m-l}, & l\le x\le m\\[2mm]
\dfrac{u-x}{u-m}, & m\le x\le u\\[2mm]
0, & \text{otherwise}
\end{cases}$$

Here $m$ is the most likely value, and $l$, $u$ are the pessimistic and optimistic bounds. A **trapezoidal fuzzy number** $(l,m_1,m_2,u)$ has a flat top and suits judgments with a plateau of equally plausible values.

The $\alpha$-cut of a TFN is the interval $[\,l+\alpha(m-l),\;u-\alpha(u-m)\,]$.

#### Fuzzy Arithmetic on TFNs

For positive TFNs $\tilde a=(l_1,m_1,u_1)$ and $\tilde b=(l_2,m_2,u_2)$:

| Operation | Result |
| --- | --- |
| Addition | $\tilde a\oplus\tilde b=(l_1+l_2,\;m_1+m_2,\;u_1+u_2)$ |
| Subtraction | $\tilde a\ominus\tilde b=(l_1-u_2,\;m_1-m_2,\;u_1-l_2)$ |
| Multiplication | $\tilde a\otimes\tilde b\approx(l_1l_2,\;m_1m_2,\;u_1u_2)$ |
| Division | $\tilde a\oslash\tilde b\approx(l_1/u_2,\;m_1/m_2,\;u_1/l_2)$ |
| Scalar $k>0$ | $k\tilde a=(kl_1,\;km_1,\;ku_1)$ |
| Inverse | $\tilde a^{-1}\approx(1/u_1,\;1/m_1,\;1/l_1)$ |

The product and quotient of two TFNs is not exactly triangular. The component-wise formulas above are the standard approximation and are exact at the three defining points.

**Example.** $(1,2,3)\oplus(2,3,5)=(3,5,8)$ and $(1,2,3)\otimes(2,3,5)\approx(2,6,15)$.

#### Distance Between TFNs

The **vertex method** distance is used by fuzzy TOPSIS and many similar methods:

$$d(\tilde a,\tilde b)=\sqrt{\tfrac13\big[(l_1-l_2)^2+(m_1-m_2)^2+(u_1-u_2)^2\big]}$$

**Example.** $d\big((1,2,3),(2,3,5)\big)=\sqrt{\tfrac13(1+1+4)}=\sqrt2\approx1.414$.

#### Defuzzification

Defuzzification converts a fuzzy number to a crisp value. Common choices for a TFN:

| Method | Formula | Notes |
| --- | --- | --- |
| Centroid / best nonfuzzy performance (BNP) | $(l+m+u)/3$ | Simple, symmetric treatment |
| Graded mean integration | $(l+4m+u)/6$ | Weights the most likely value more |
| Mid-$\alpha$-cut | e.g., $\tfrac12[(l+m)/2+(m+u)/2]$ | Average of cut midpoints |
| Center of area for general shapes | $\int x\mu(x)dx\big/\!\int\mu(x)dx$ | For non-triangular shapes |

**Example.** For $(2,3,5)$: centroid $=10/3\approx3.33$; graded mean $=(2+12+5)/6\approx3.17$; the 0.5-cut is $[2.5,\,4]$.

Different defuzzification methods can produce different rankings when alternatives are close, so the choice should be reported and, ideally, tested in a sensitivity analysis.

#### Linguistic Variables

A **linguistic variable** (Zadeh) is a variable whose values are words, each defined by a fuzzy set. For example, the variable "Accessibility" takes values *Poor, Fair, Good, Very Good*, each mapped to a TFN. Practical guidance:

- Use an odd number of terms, typically 5 to 9, because people discriminate reliably only among a handful of categories.
- Let the terms overlap, so adjacent terms share some membership.
- Keep one scale per criterion type and document it, so the experts interpret the words consistently.

**A commonly used rating scale** (alternatives rated on a 0–10 scale; adopted in Chen's fuzzy TOPSIS):

| Term | Abbr. | TFN |
| --- | --- | --- |
| Very Poor | VP | (0, 0, 1) |
| Poor | P | (0, 1, 3) |
| Medium Poor | MP | (1, 3, 5) |
| Fair | F | (3, 5, 7) |
| Medium Good | MG | (5, 7, 9) |
| Good | G | (7, 9, 10) |
| Very Good | VG | (9, 10, 10) |

**A commonly used importance scale** (criteria weights on a 0–1 scale):

| Term | TFN |
| --- | --- |
| Very Low | (0, 0, 0.1) |
| Low | (0, 0.1, 0.3) |
| Medium Low | (0.1, 0.3, 0.5) |
| Medium | (0.3, 0.5, 0.7) |
| Medium High | (0.5, 0.7, 0.9) |
| High | (0.7, 0.9, 1.0) |
| Very High | (0.9, 1.0, 1.0) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" aria-labelledby="t2">
<title id="t2">Membership functions of the seven-term rating scale (svg_diagram)</title>
<text x="340" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">Linguistic Rating Scale as Triangular Fuzzy Numbers (svg_diagram)</text>
<polygon points="60,280 60,80 114,280" fill="#d9534f" fill-opacity="0.28" stroke="#d9534f" stroke-width="1.5" />
<polygon points="60,280 114,80 222,280" fill="#f0ad4e" fill-opacity="0.28" stroke="#f0ad4e" stroke-width="1.5" />
<polygon points="114,280 222,80 330,280" fill="#e6c229" fill-opacity="0.28" stroke="#e6c229" stroke-width="1.5" />
<polygon points="222,280 330,80 438,280" fill="#8bc34a" fill-opacity="0.28" stroke="#8bc34a" stroke-width="1.5" />
<polygon points="330,280 438,80 546,280" fill="#26a69a" fill-opacity="0.28" stroke="#26a69a" stroke-width="1.5" />
<polygon points="438,280 546,80 600,280" fill="#4a90d9" fill-opacity="0.28" stroke="#4a90d9" stroke-width="1.5" />
<polygon points="546,280 600,80 600,280" fill="#5c6bc0" fill-opacity="0.28" stroke="#5c6bc0" stroke-width="1.5" />
<line x1="60" y1="280" x2="620" y2="280" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="280" x2="60" y2="70" stroke="currentColor" stroke-width="1.5" />
<g font-size="11" fill="currentColor" font-family="sans-serif" text-anchor="middle">
<text x="60" y="296">0</text>
<text x="114" y="296">1</text>
<text x="168" y="296">2</text>
<text x="222" y="296">3</text>
<text x="276" y="296">4</text>
<text x="330" y="296">5</text>
<text x="384" y="296">6</text>
<text x="438" y="296">7</text>
<text x="492" y="296">8</text>
<text x="546" y="296">9</text>
<text x="600" y="296">10</text>
</g>
<g font-size="11" fill="currentColor" font-family="sans-serif" text-anchor="end">
<text x="52" y="284">0</text>
<text x="52" y="184">0.5</text>
<text x="52" y="84">1</text>
</g>
<g font-size="12" font-weight="bold" fill="currentColor" font-family="sans-serif" text-anchor="middle">
<text x="66" y="68">VP</text>
<text x="118" y="68">P</text>
<text x="222" y="68">MP</text>
<text x="330" y="68">F</text>
<text x="438" y="68">MG</text>
<text x="540" y="68">G</text>
<text x="598" y="68">VG</text>
</g>
<text x="330" y="320" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Rating on a 0 to 10 scale (horizontal) versus membership degree (vertical)</text>
</svg>

---

### The Fuzzy MCDM Pipeline

```mermaid
flowchart TD
    A[Define goal, alternatives and criteria hierarchy] --> B[Select decision makers and experts]
    B --> C[Choose linguistic term sets and membership functions]
    C --> D[Collect linguistic or interval judgments]
    D --> E[Aggregate group judgments into fuzzy numbers]
    E --> F[Derive criteria weights<br/>fuzzy AHP, fuzzy BWM, fuzzy ANP]
    E --> G[Build fuzzy decision matrix]
    F --> H[Rank alternatives<br/>fuzzy TOPSIS, VIKOR, PROMETHEE, ELECTRE]
    G --> H
    H --> I[Defuzzify and obtain ranking]
    I --> J[Sensitivity analysis and validation]
    J -->|Unstable or implausible| C
    J -->|Stable| K[Decision and shortlist]
```

#### Position in the Site Selection Process

Fuzzy MCDM is typically a **second-stage** tool. A first stage generates a manageable candidate set using quantitative models (center-of-gravity, p-median, and covering models). Fuzzy MCDM then evaluates the shortlist on the criteria those models cannot capture: regulatory environment, labor skills, community acceptance, expansion potential, hazard exposure, and strategic fit. Quantitative cost and distance outputs from the first stage can enter the fuzzy decision matrix as TFNs, for example (minimum, expected, maximum) cost.

**Typical criteria groups for logistics sites**

| Group | Example criteria |
| --- | --- |
| Cost | Land price, construction cost, operating cost, taxes and incentives |
| Accessibility | Highway, rail, port and airport access; congestion; proximity to customers and suppliers |
| Infrastructure | Utilities, telecommunications, available industrial space |
| Labor | Availability, skills, wage level, turnover |
| Risk | Flood, seismic, political, supply disruption |
| Environment and society | Emissions, noise, zoning, community acceptance |
| Strategic | Expansion potential, market growth, fit with network design |

---

### Group Judgment Aggregation

With $K$ decision makers rating an item $\tilde x^{k}=(l^k,m^k,u^k)$, common aggregation rules are:

| Rule | Formula | Remarks |
| --- | --- | --- |
| Min–mean–max (Chen) | $\big(\min_k l^k,\;\tfrac1K\sum_k m^k,\;\max_k u^k\big)$ | Keeps the full range of opinions; the aggregated support widens as opinions diverge |
| Arithmetic mean | $\tfrac1K\sum_k\tilde x^k$ | Treats experts equally; simple |
| Geometric mean (Buckley) | $\big(\prod_k\tilde x^k\big)^{1/K}$ | Natural for reciprocal pairwise comparisons |
| Weighted aggregation | $\sum_k\omega_k\tilde x^k$, with $\sum\omega_k=1$ | Reflects different expertise levels |

For AHP-type reciprocal matrices, the geometric mean preserves the reciprocal property, so it is the usual choice there. Whichever rule is used, it should be fixed before the data are examined.

---

### Fuzzy Weighting Methods

#### Fuzzy AHP

AHP derives weights from pairwise comparisons organized in a matrix. In **fuzzy AHP**, each comparison $\tilde a_{ij}$ is a TFN expressing how much more important criterion $i$ is than $j$, with $\tilde a_{ji}=\tilde a_{ij}^{-1}$ and $\tilde a_{ii}=(1,1,1)$.

**A commonly used TFN scale for pairwise comparisons**

| Linguistic judgment | TFN | Reciprocal TFN |
| --- | --- | --- |
| Equal importance | (1, 1, 1) | (1, 1, 1) |
| Weak / slight | (1, 2, 3) | (1/3, 1/2, 1) |
| Moderate | (2, 3, 4) | (1/4, 1/3, 1/2) |
| Moderately strong | (3, 4, 5) | (1/5, 1/4, 1/3) |
| Strong | (4, 5, 6) | (1/6, 1/5, 1/4) |
| Very strong | (6, 7, 8) | (1/8, 1/7, 1/6) |
| Extreme | (9, 9, 9) | (1/9, 1/9, 1/9) |

Scales differ across studies, so the one used should always be stated.

**Buckley's geometric mean method.** Compute the fuzzy geometric mean of each row and normalize:

$$\tilde r_i=\Big(\prod_{j=1}^{n}\tilde a_{ij}\Big)^{1/n},\qquad
\tilde w_i=\tilde r_i\otimes\big(\tilde r_1\oplus\cdots\oplus\tilde r_n\big)^{-1}$$

The $1/n$ power is applied component-wise to $l$, $m$, and $u$. The fuzzy weights $\tilde w_i$ are then defuzzified and normalized to sum to 1 if crisp weights are needed.

**Chang's extent analysis.** An alternative approach computes a *synthetic extent* for each criterion and compares the extents with the **degree of possibility**

$$V(\tilde M_2\ge\tilde M_1)=
\begin{cases}
1, & m_2\ge m_1\\
0, & l_1\ge u_2\\[1mm]
\dfrac{l_1-u_2}{(m_2-u_2)-(m_1-l_1)}, & \text{otherwise}
\end{cases}$$

The weight of a criterion is the minimum degree of possibility over its comparisons with all others, normalized. This method is popular because it is quick to apply by hand, but it has well-documented drawbacks: it can assign zero weight to a criterion, which removes that criterion from the decision entirely, and it discards much of the fuzzy information. For this reason, many authors prefer Buckley's method or fuzzy BWM when weights matter.

**Consistency.** A fuzzy matrix has no single universally accepted consistency measure. A common practical check defuzzifies the matrix (for example, using the middle values $m$) and applies the classical consistency ratio $CR=CI/RI$ with $CI=(\lambda_{\max}-n)/(n-1)$, accepting $CR<0.1$.

#### Other Weighting Methods

| Method | Idea | Typical use |
| --- | --- | --- |
| **Fuzzy ANP** | Network structure; models interdependence among criteria through a supermatrix | Criteria that influence each other (e.g., infrastructure and cost) |
| **Fuzzy BWM** (Best–Worst Method) | Compare the best and worst criteria with all others; fewer comparisons ($2n-3$), usually higher consistency | Many criteria; limited expert time |
| **Fuzzy DEMATEL** | Experts rate direct influence among criteria; yields cause–effect groups and prominence | Understanding interrelationships before weighting |
| **Entropy / statistical weights** | Derive weights from data dispersion | Objective complement to expert weights |

---

### Fuzzy Ranking Methods

#### Fuzzy Simple Additive Weighting

The fuzzy score of alternative $i$ is $\tilde S_i=\bigoplus_{j}\tilde w_j\otimes\tilde r_{ij}$, defuzzified for ranking. It is easy to explain but fully compensatory: a very poor criterion can be offset by a very good one.

#### Fuzzy TOPSIS

TOPSIS ranks alternatives by their closeness to an ideal solution and distance from an anti-ideal one. In the common Chen-style formulation:

**1. Aggregate** the group ratings into a fuzzy decision matrix $\tilde x_{ij}=(a_{ij},b_{ij},c_{ij})$.

**2. Normalize.** For benefit-type criteria and cost-type criteria respectively, with $c_j^*=\max_i c_{ij}$ and $a_j^-=\min_i a_{ij}$:

$$\tilde r_{ij}=\Big(\frac{a_{ij}}{c_j^*},\frac{b_{ij}}{c_j^*},\frac{c_{ij}}{c_j^*}\Big)\;\;(\text{benefit}),\qquad
\tilde r_{ij}=\Big(\frac{a_j^-}{c_{ij}},\frac{a_j^-}{b_{ij}},\frac{a_j^-}{a_{ij}}\Big)\;\;(\text{cost})$$

**3. Weight:** $\tilde v_{ij}=\tilde r_{ij}\otimes\tilde w_j$.

**4. Define ideal solutions:** the fuzzy positive ideal $\tilde v_j^*=(1,1,1)$ and fuzzy negative ideal $\tilde v_j^-=(0,0,0)$ for every criterion.

**5. Compute distances** with the vertex method:

$$d_i^*=\sum_{j=1}^{n}d(\tilde v_{ij},\tilde v_j^*),\qquad
d_i^-=\sum_{j=1}^{n}d(\tilde v_{ij},\tilde v_j^-)$$

**6. Closeness coefficient:**

$$CC_i=\frac{d_i^-}{d_i^*+d_i^-}\in[0,1]$$

Alternatives are ranked by descending $CC_i$. Because distances are crisp numbers, no fuzzy ranking step is needed, which is a major reason for the method's popularity.

#### Fuzzy VIKOR

VIKOR seeks a **compromise** solution by combining group utility and individual regret. After defuzzifying (or applying fuzzy arithmetic to) the best value $f_j^*$ and worst value $f_j^-$ of each criterion:

$$S_i=\sum_j w_j\frac{f_j^*-f_{ij}}{f_j^*-f_j^-},\qquad
R_i=\max_j\Big[w_j\frac{f_j^*-f_{ij}}{f_j^*-f_j^-}\Big],\qquad
Q_i=v\frac{S_i-S^*}{S^--S^*}+(1-v)\frac{R_i-R^*}{R^--R^*}$$

Here $S^*=\min_iS_i$, $S^-=\max_iS_i$, $R^*=\min_iR_i$, $R^-=\max_iR_i$, and $v\in[0,1]$ weights the strategy of "majority of criteria" against "minimum regret" (commonly $v=0.5$). The best alternative has the smallest $Q_i$ and must also satisfy an acceptable-advantage and acceptable-stability condition; otherwise a set of compromise solutions is reported.

#### Outranking and Other Methods

| Method | Principle | Remarks |
| --- | --- | --- |
| Fuzzy ELECTRE | Pairwise concordance and discordance with fuzzy thresholds | Partially non-compensatory; handles veto |
| Fuzzy PROMETHEE | Preference functions on fuzzy differences; net flows | Useful when preference thresholds are expressible |
| Fuzzy COPRAS, WASPAS, MULTIMOORA, CODAS | Alternative aggregation and ranking rules | Frequently used as cross-checks against TOPSIS |
| Fuzzy DEA | Efficiency with fuzzy inputs and outputs | Links to efficiency-based site screening |

#### Extended Fuzzy Representations

When a single membership degree cannot express hesitation or disagreement, richer structures are used:

| Type | Key idea |
| --- | --- |
| **Type-2 fuzzy sets** | Membership grades are themselves fuzzy; captures uncertainty about the membership function |
| **Intuitionistic fuzzy sets** (Atanassov) | Membership $\mu$ and non-membership $\nu$ with $\mu+\nu\le1$; hesitancy $\pi=1-\mu-\nu$ |
| **Pythagorean fuzzy sets** (Yager) | $\mu^2+\nu^2\le1$; admits a larger range of $(\mu,\nu)$ pairs |
| **Hesitant fuzzy sets** | A set of possible membership values for each element |
| **Neutrosophic sets** | Independent truth, indeterminacy, and falsity degrees |

These extensions add expressive power at the cost of more complex elicitation and aggregation. Whether the added complexity yields better decisions in a given site-selection study is something the analyst should justify rather than assume.

---

### Worked Example: Fuzzy AHP–TOPSIS for a Distribution Center Site

#### Problem Setup

Four candidate sites for a regional distribution center are evaluated on four criteria. All data are **fictional and illustrative**.

| Alternative | Description |
| --- | --- |
| S1 | Port Zone |
| S2 | Industrial Park |
| S3 | Airport Corridor |
| S4 | Inland Hub |

| Criterion | Type | Source of data |
| --- | --- | --- |
| C1 Annual land and operating cost ($M) | Cost | Estimator's range as a TFN (minimum, expected, maximum) |
| C2 Transport accessibility | Benefit | Linguistic ratings from 3 experts |
| C3 Labor availability | Benefit | Linguistic ratings from 3 experts |
| C4 Resilience (freedom from flood and congestion risk) | Benefit | Linguistic ratings from 3 experts |

#### Stage 1: Criteria Weights by Fuzzy AHP

Pairwise comparisons (upper triangle; the rest are reciprocals):

| Pair | Judgment (TFN) |
| --- | --- |
| C1 vs C2 | (1, 2, 3) |
| C1 vs C3 | (2, 3, 4) |
| C1 vs C4 | (1, 2, 3) |
| C2 vs C3 | (1, 2, 3) |
| C2 vs C4 | (1, 1, 1) |
| C3 vs C4 | (1/3, 1/2, 1) |

Applying Buckley's method:

| Criterion | Fuzzy weight $\tilde w$ | Centroid | Normalized weight |
| --- | --- | --- | --- |
| C1 Cost | (0.201, 0.423, 0.786) | 0.470 | 0.412 |
| C2 Accessibility | (0.128, 0.227, 0.422) | 0.259 | 0.227 |
| C3 Labor | (0.069, 0.122, 0.270) | 0.154 | 0.135 |
| C4 Resilience | (0.128, 0.227, 0.422) | 0.259 | 0.227 |

The defuzzified middle-value matrix has $\lambda_{\max}\approx4.010$ and $CR\approx0.004$, well under 0.1, so the judgments are consistent.

#### Stage 2: Fuzzy Decision Matrix

Expert ratings (Expert 1, Expert 2, Expert 3) using the rating scale defined earlier:

| Site | C2 Accessibility | C3 Labor | C4 Resilience | C1 Cost TFN ($M) |
| --- | --- | --- | --- | --- |
| S1 | VG, VG, G | MG, F, MG | MP, F, MP | (13, 15, 18) |
| S2 | G, MG, G | G, G, VG | MG, G, MG | (9, 11, 14) |
| S3 | VG, G, VG | F, MG, F | G, MG, G | (12, 14, 17) |
| S4 | F, MP, F | MG, G, MG | F, F, MG | (7, 8, 10) |

Aggregating with the min–mean–max rule:

| Site | C1 | C2 | C3 | C4 |
| --- | --- | --- | --- | --- |
| S1 | (13, 15, 18) | (7, 9.67, 10) | (3, 6.33, 9) | (1, 3.67, 7) |
| S2 | (9, 11, 14) | (5, 8.33, 10) | (7, 9.33, 10) | (5, 7.67, 10) |
| S3 | (12, 14, 17) | (7, 9.67, 10) | (3, 5.67, 9) | (5, 8.33, 10) |
| S4 | (7, 8, 10) | (1, 4.33, 7) | (5, 7.67, 10) | (3, 5.67, 9) |

#### Stage 3: Normalization and Ranking

C1 is normalized as a cost criterion using $a^-=7$; C2–C4 as benefit criteria using $c^*=10$. For example, S1 on C1 becomes $(7/18,\,7/15,\,7/13)=(0.389,\,0.467,\,0.538)$. After weighting by the fuzzy AHP weights and computing distances to $(1,1,1)$ and $(0,0,0)$:

| Site | $d^*$ | $d^-$ | $CC$ | Rank |
| --- | --- | --- | --- | --- |
| S1 Port Zone | 3.318 | 0.878 | 0.209 | 4 |
| S2 Industrial Park | 3.150 | 1.097 | 0.258 | 1 |
| S3 Airport Corridor | 3.217 | 0.991 | 0.236 | 3 |
| S4 Inland Hub | 3.203 | 1.087 | 0.253 | 2 |

The absolute $CC$ values are small because the weights sum to less than one in the fuzzy sense and the ideal point is $(1,1,1)$ for every criterion; only the *relative* order and gaps matter, and $CC$ values should not be compared across different studies.

#### Stage 4: Sensitivity to the Cost Weight

The first and second places are only 0.005 apart, so the order of S2 and S4 deserves scrutiny. Multiplying the fuzzy weight of C1 by a factor $f$ while leaving the other weights unchanged gives:

| Factor $f$ on C1 weight | $CC$: S1 | S2 | S3 | S4 | Ranking |
| --- | --- | --- | --- | --- | --- |
| 0.5 | 0.178 | 0.215 | 0.202 | 0.198 | S2, S3, S4, S1 |
| 1.0 (base) | 0.209 | 0.258 | 0.236 | 0.253 | S2, S4, S3, S1 |
| 1.5 | 0.240 | 0.298 | 0.268 | 0.301 | S4, S2, S3, S1 |
| 2.0 | 0.268 | 0.332 | 0.297 | 0.338 | S4, S2, S3, S1 |
| 3.0 | 0.318 | 0.379 | 0.347 | 0.380 | S4, S2, S3, S1 |

(No renormalization of the weights is applied here, so the absolute $CC$ values shift with $f$; only the ordering is of interest.)

**Interpretation.** S1 is consistently last and S3 consistently third in this range (apart from the lowest weight, where S3 moves to second). The top position is **not robust**: S2 leads when cost matters less, S4 overtakes it when the cost weight is raised by roughly 50%. A decision maker should therefore treat S2 and S4 as a short list, and resolve the tie with additional criteria, tighter cost estimates, or a negotiation about the cost weight, rather than reporting S2 as the winner.

#### Python Implementation

```python
import numpy as np

SCALE = {"VP": (0, 0, 1), "P": (0, 1, 3), "MP": (1, 3, 5), "F": (3, 5, 7),
         "MG": (5, 7, 9), "G": (7, 9, 10), "VG": (9, 10, 10)}

def inv(t):                       # TFN inverse
    return (1 / t[2], 1 / t[1], 1 / t[0])

def buckley_weights(upper, n):
    """upper: dict {(i, j): TFN} for i < j. Returns fuzzy weights (list of TFNs)."""
    A = [[(1, 1, 1)] * n for _ in range(n)]
    for (i, j), t in upper.items():
        A[i][j], A[j][i] = t, inv(t)
    r = [tuple(np.prod([A[i][j][k] for j in range(n)]) ** (1 / n) for k in range(3))
         for i in range(n)]
    sl, sm, su = (sum(x[k] for x in r) for k in range(3))
    return [(x[0] / su, x[1] / sm, x[2] / sl) for x in r]

def aggregate(terms):             # min-mean-max rule
    t = [SCALE[x] for x in terms]
    return (min(a[0] for a in t), sum(a[1] for a in t) / len(t), max(a[2] for a in t))

def dist(x, y):                   # vertex-method distance
    return float(np.sqrt(sum((p - q) ** 2 for p, q in zip(x, y)) / 3))

def fuzzy_topsis(D, w, types):
    """D: {alt: [TFN per criterion]}, w: fuzzy weights, types: 'benefit' / 'cost'."""
    alts, n = list(D), len(w)
    R = {a: [] for a in alts}
    for j in range(n):
        col = [D[a][j] for a in alts]
        if types[j] == "benefit":
            cstar = max(t[2] for t in col)
            for a in alts:
                R[a].append(tuple(v / cstar for v in D[a][j]))
        else:
            amin = min(t[0] for t in col)
            for a in alts:
                t = D[a][j]
                R[a].append((amin / t[2], amin / t[1], amin / t[0]))
    out = {}
    for a in alts:
        V = [tuple(R[a][j][k] * w[j][k] for k in range(3)) for j in range(n)]
        dp = sum(dist(v, (1, 1, 1)) for v in V)
        dm = sum(dist(v, (0, 0, 0)) for v in V)
        out[a] = (dp, dm, dm / (dp + dm))
    return out

# --- data from the worked example ---
upper = {(0, 1): (1, 2, 3), (0, 2): (2, 3, 4), (0, 3): (1, 2, 3),
         (1, 2): (1, 2, 3), (1, 3): (1, 1, 1), (2, 3): (1/3, 1/2, 1)}
w = buckley_weights(upper, 4)

cost = {"S1": (13, 15, 18), "S2": (9, 11, 14), "S3": (12, 14, 17), "S4": (7, 8, 10)}
ratings = {
    "S1": [["VG", "VG", "G"], ["MG", "F", "MG"], ["MP", "F", "MP"]],
    "S2": [["G", "MG", "G"], ["G", "G", "VG"], ["MG", "G", "MG"]],
    "S3": [["VG", "G", "VG"], ["F", "MG", "F"], ["G", "MG", "G"]],
    "S4": [["F", "MP", "F"], ["MG", "G", "MG"], ["F", "F", "MG"]],
}
D = {a: [cost[a]] + [aggregate(t) for t in ratings[a]] for a in cost}
types = ["cost", "benefit", "benefit", "benefit"]

res = fuzzy_topsis(D, w, types)
for a, (dp, dm, cc) in sorted(res.items(), key=lambda kv: -kv[1][2]):
    print(a, round(dp, 4), round(dm, 4), round(cc, 4))
```

**Output** (values from running the computation above; small numerical differences are possible across platforms):



```
S2 3.1496 1.0973 0.2584
S4 3.2032 1.0868 0.2533
S3 3.2165 0.991 0.2355
S1 3.3177 0.878 0.2093
```

---

### Choosing a Method

| Need | Suggested approach |
| --- | --- |
| Few criteria; experts comfortable with pairwise comparison | Fuzzy AHP (Buckley) for weights |
| Many criteria; limited expert time; consistency matters | Fuzzy BWM |
| Criteria clearly interact | Fuzzy DEMATEL to map influences, then fuzzy ANP |
| Rank alternatives with a simple, transparent procedure | Fuzzy TOPSIS |
| Need a compromise solution with a stated stability test | Fuzzy VIKOR |
| Want to limit compensation between criteria, allow veto | Fuzzy ELECTRE or PROMETHEE |
| Hesitation or conflicting evidence is central | Intuitionistic, Pythagorean, or hesitant fuzzy variants |

A good practice is to apply **two different ranking methods** (for example, TOPSIS and VIKOR) and treat agreement between them as a mild robustness signal.

---

### Validation and Sensitivity Analysis

- **Weight sensitivity.** Vary each criterion weight over a plausible range, as in the worked example, and record rank changes. Report the weight thresholds at which the top choice flips.
- **Membership sensitivity.** Replace the term set with a wider or narrower one, or shift the TFN parameters by a fixed percentage, and check whether the ranking holds.
- **Defuzzification sensitivity.** Compare centroid, graded mean, and mid-$\alpha$-cut results.
- **Method comparison.** Compare the fuzzy ranking with the crisp version of the same method (using the middle values) and with a second MCDM method. Large disagreements indicate that the conclusion depends on modeling choices.
- **Monte Carlo analysis.** Sample crisp values from within each TFN's support (or from a triangular distribution with the same parameters) and compute how often each alternative ranks first. This also provides a probability-style summary of the ranking's stability, although interpreting fuzzy numbers as probability distributions is a modeling choice and not a property of fuzzy sets.
- **Expert agreement.** Measure dispersion among experts (for example, the width of the aggregated support). Wide spreads on a critical criterion suggest a need for further discussion or data.

---

### Common Pitfalls and Limitations

- **Spurious precision.** A $CC$ to four decimals suggests accuracy that the linguistic inputs do not support. Report rankings and robustness, not only scores.
- **Subjective membership functions.** The shapes and overlaps of the linguistic terms are chosen by the analyst. Different reasonable choices can give different rankings.
- **Information loss in defuzzification.** Collapsing a fuzzy number to a single value discards the uncertainty information that fuzzification was meant to preserve.
- **Fuzzy arithmetic approximations.** Multiplication, division, and powers of TFNs are approximated component-wise; repeated operations can inflate the spread of the results (the *dependency problem*).
- **Weighting method pitfalls.** Chang's extent analysis can yield zero weights; fuzzy AHP consistency checks are not standardized.
- **Compensation.** TOPSIS and weighted-sum models let strong criteria offset weak ones. If a minimum standard is essential (for example, flood risk below a legal threshold), apply it as a **screening constraint** before ranking.
- **Rank reversal.** Adding or removing an alternative can change the order in some methods, including TOPSIS and AHP.
- **Double counting.** Correlated criteria (for example, "highway access" and "congestion") effectively increase the weight of one underlying factor.
- **Is fuzzy better than crisp?** The literature contains debate on whether the added modeling complexity improves decision quality over a crisp model combined with thorough sensitivity analysis [Inference: the answer depends on the elicitation quality and on the degree of genuine vagueness in the inputs].
- **Results depend on the chosen scales and aggregation rules**, which differ across studies, so findings should not be transferred between applications without recalibration.

---

### Implementation Checklist

1. State the decision goal, the alternatives, and the screening constraints that eliminate infeasible sites.
2. Build a criteria hierarchy; remove redundant or overlapping criteria.
3. Select the expert panel and document their expertise.
4. Choose the linguistic term sets and membership functions; test that experts interpret them consistently.
5. Collect judgments; use TFN ranges directly for quantitative data that are uncertain.
6. Aggregate group judgments with a pre-declared rule.
7. Derive weights (fuzzy AHP, BWM, or ANP) and check consistency.
8. Normalize with the correct benefit/cost treatment and rank alternatives.
9. Run weight, membership, defuzzification, and cross-method sensitivity checks.
10. Present a robust shortlist with the conditions under which the order changes.

**Conclusion**

Fuzzy MCDM extends classical multi-criteria methods so that vague, linguistic, and range-valued site assessments can be used without forcing experts into false precision. Triangular fuzzy numbers, a transparent aggregation rule, a weighting method such as fuzzy AHP or BWM, and a ranking method such as fuzzy TOPSIS or VIKOR form a workable core toolkit. The method's value lies less in the final score than in making assumptions explicit and testing how stable the ranking is: in the worked example, the top two sites swapped places under moderate changes to a single weight, which is precisely the kind of finding a sensitivity analysis is meant to surface.

**Related Topics**

- Fuzzy Best–Worst Method and its consistency ratio
- Fuzzy ANP and supermatrix computation for interdependent criteria
- Fuzzy DEMATEL for criteria interaction analysis
- Intuitionistic, Pythagorean, and q-rung orthopair fuzzy MCDM
- Type-2 fuzzy sets for membership uncertainty
- Fuzzy PROMETHEE and ELECTRE outranking methods
- Hybrid DEA–fuzzy MCDM for site screening
- Fuzzy and stochastic extensions of center-of-gravity and covering location models
- Group decision-making consensus models and expert weighting
- Global sensitivity analysis and Monte Carlo ranking for MCDM
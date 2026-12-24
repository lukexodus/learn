## Brown-Gibson Composite Model

### Introduction and Scope

The **Brown-Gibson composite model** is a facility-location evaluation method, published by P. A. Brown and D. F. Gibson (AIIE Transactions, 1972) and widely presented in facilities-planning textbooks. It combines three kinds of information into a single **Location Measure (LM)** for each candidate site:

1. **Critical factors**: pass/fail conditions that eliminate a site outright.
2. **Objective factors**: measurable factors, reduced to a single annual cost per site.
3. **Subjective factors**: qualitative factors, rated by structured pairwise comparison.

The model is a hybrid of three ideas:

- A **non-compensatory gate**, because a failed critical factor cannot be offset by strengths elsewhere.
- A **cost-based measure**, because objective factors enter only through total cost.
- A **weighted judgment score**, because subjective factors are rated through pairwise preferences.

A single parameter $k$ sets the relative importance of objective versus subjective considerations.

**Typical logistics applications:**

- Selecting a distribution center, cross-dock, or fulfillment node when cost differences are modest and qualitative factors (labor climate, permitting, community attitude) matter
- Comparing regional hub or plant locations after an initial screening has produced a short list
- Deciding among sites that are all cost-competitive, where the decision turns on non-cost considerations

### Context: Two Building Blocks

Two methods underlie the model, summarized here so the model can be read on its own:

- **Total cost analysis** sums the annual costs of transportation, labor, facility, utilities, taxes, and similar items for each site into one figure $C_i$.
- **Factor rating (weighted scoring)** ranks sites by $S_i = \sum_j w_j s_{ij}$, where $w_j$ are normalized factor weights and $s_{ij}$ are site scores. Brown-Gibson differs in that it separates cost from judgment, gates on critical factors, and builds its subjective scores from pairwise comparisons instead of direct ratings.

The center-of-gravity (COG) model is often used upstream. It locates the volume-weighted geometric ideal, and Brown-Gibson then evaluates real candidate sites near it.

### Mathematical Formulation

Let:

- $I = \{1,\dots,m\}$ be the candidate sites
- $J_C$ be the critical factors, $J_S$ the subjective factors with $|J_S| = n$
- $C_i$ be the total annual cost of site $i$
- $k \in [0,1]$ be the weight on objective factors

The composite measure is:

$$LM_i = CFM_i \times \left[\, k \cdot OFM_i + (1-k) \cdot SFM_i \,\right]$$

#### Critical Factor Measure (CFM)

Each critical factor $j$ yields a binary indicator $c_{ij} \in \{0,1\}$ for site $i$ (1 means the requirement is met):

$$CFM_i = \prod_{j \in J_C} c_{ij}$$

A single failure sets $CFM_i = 0$ and therefore $LM_i = 0$, regardless of any other strength.

#### Objective Factor Measure (OFM)

All measurable factors are expressed as a total annual cost $C_i$ (the objective factor cost). The measure is the normalized inverse cost:

$$OFM_i = \frac{1/C_i}{\sum_{l=1}^{m} 1/C_l} = \frac{1}{C_i \sum_{l} (1/C_l)}$$

Properties:

- $OFM_i \in (0,1)$ and $\sum_i OFM_i = 1$ across the sites included in the normalization.
- The ratio of two sites' measures equals the inverse ratio of their costs: $OFM_a / OFM_b = C_b / C_a$.
- A lower cost gives a higher measure.

When capital and operating costs occur at different times, convert capital to an annual equivalent using the capital recovery factor, with investment $I_i$, discount rate $r$, and horizon $T$ years:

$$C_i = V_i + I_i \cdot \frac{r}{1-(1+r)^{-T}}$$

where $V_i$ is the annual operating cost.

#### Subjective Factor Measure (SFM)

The subjective measure has two stages, both based on pairwise comparison.

**Stage 1: factor weights.** Every pair of subjective factors is compared. The factor judged more important receives 1 point and the other 0 (many implementations give 0.5 each for a tie). With $n$ factors there are $n(n-1)/2$ comparisons. The weight of factor $j$ is:

$$w_j = \frac{\text{points}_j}{\sum_{q \in J_S} \text{points}_q} = \frac{\text{points}_j}{n(n-1)/2}$$

**Stage 2: site preference per factor.** For each factor $j$, every pair of sites is compared in the same way. With $m$ sites there are $m(m-1)/2$ comparisons, and the relative preference of site $i$ on factor $j$ is:

$$S_{ij} = \frac{\text{points}_{ij}}{m(m-1)/2}, \qquad \sum_i S_{ij} = 1$$

**Aggregation:**

$$SFM_i = \sum_{j \in J_S} w_j \, S_{ij}, \qquad \sum_i SFM_i = 1$$

#### Objective Weight $k$

If the decision maker states that objective factors are $r$ times as important as subjective factors:

$$k = \frac{r}{1+r}, \qquad r = \frac{k}{1-k}$$

| Stated importance of objective vs subjective | $r$ | $k$ |
| --- | --- | --- |
| Equal | 1 | 0.500 |
| Objective twice as important | 2 | 0.667 |
| Objective three times as important | 3 | 0.750 |
| Subjective twice as important | 0.5 | 0.333 |
| Subjective three times as important | 1/3 | 0.250 |

### Procedure

```mermaid
flowchart TD
    A["Define candidate sites"] --> B["Identify critical factors"]
    B --> C["Compute CFM per site: 1 if all pass, else 0"]
    C --> D["Remove sites with CFM = 0 before normalizing"]
    D --> E["Compute total annual cost C_i for each remaining site"]
    E --> F["OFM_i = (1/C_i) / sum of (1/C_l)"]
    D --> G["Select subjective factors"]
    G --> H["Pairwise-compare factors to get weights w_j"]
    H --> I["Pairwise-compare sites on each factor to get S_ij"]
    I --> J["SFM_i = sum of w_j * S_ij"]
    F --> K["Choose k from relative importance r: k = r/(1+r)"]
    J --> K
    K --> L["LM_i = CFM_i * (k*OFM_i + (1-k)*SFM_i)"]
    L --> M["Sensitivity analysis on k, weights, and costs"]
    M --> N["Select highest LM and document rationale"]
```

### Worked Example

A company shortlists four candidate sites (A, B, C, D) for a regional distribution center.

#### Step 1: Critical factors

Three requirements are treated as pass/fail: zoning permits distribution use, utility capacity of at least 5 MVA is available, and the buildable area meets the minimum.

| Site | Zoning | Utility capacity | Minimum area | $CFM_i$ |
| --- | --- | --- | --- | --- |
| A | 1 | 1 | 1 | 1 |
| B | 1 | 1 | 1 | 1 |
| C | 1 | 1 | 1 | 1 |
| D | 1 | 0 | 1 | **0** |

Site D fails the utility requirement and is eliminated. D is also the cheapest site, which shows why the gate is non-compensatory: a low cost cannot rescue an infeasible site.

**Practice note:** Remove infeasible sites *before* normalizing OFM and SFM. If they stay in the normalization, they absorb share, the surviving measures no longer sum to 1, and the blend between OFM and SFM shifts without any change in the real alternatives.

#### Step 2: Objective factor measure

Annual costs in USD millions:

| Cost category | Site A | Site B | Site C | Site D (excluded) |
| --- | --- | --- | --- | --- |
| Transportation | 2.30 | 2.00 | 1.55 | 1.30 |
| Labor | 1.70 | 1.55 | 1.20 | 1.05 |
| Facility and utilities | 0.95 | 0.85 | 0.70 | 0.65 |
| Taxes and other | 0.45 | 0.40 | 0.45 | 0.40 |
| **Total $C_i$** | **5.40** | **4.80** | **3.90** | 3.40 |

Inverse costs for the feasible sites: $1/5.40 = 0.18519$, $1/4.80 = 0.20833$, $1/3.90 = 0.25641$, with sum $0.64993$.

**Output**

| Site | $1/C_i$ | $OFM_i$ |
| --- | --- | --- |
| A | 0.18519 | 0.2849 |
| B | 0.20833 | 0.3205 |
| C | 0.25641 | 0.3945 |
| **Sum** | 0.64993 | 1.0000 (to rounding) |

#### Step 3: Subjective factors

Four subjective factors are used: Labor climate (L), Community attitude (M), Regulatory environment (R), and Expansion potential (X).

**Factor weights by pairwise comparison** (6 comparisons; 1 point to the winner, 0.5 each for a tie):

| Comparison | Outcome | Points awarded |
| --- | --- | --- |
| L vs M | L more important | L 1 |
| L vs R | R more important | R 1 |
| L vs X | L more important | L 1 |
| M vs R | R more important | R 1 |
| M vs X | Equal | M 0.5, X 0.5 |
| R vs X | R more important | R 1 |

| Factor | Points | Weight $w_j$ |
| --- | --- | --- |
| Labor climate (L) | 2.0 | 0.3333 |
| Community attitude (M) | 0.5 | 0.0833 |
| Regulatory environment (R) | 3.0 | 0.5000 |
| Expansion potential (X) | 0.5 | 0.0833 |
| **Total** | 6.0 | 1.0000 |

**Site preferences per factor** (3 comparisons per factor, so $S_{ij}$ = points / 3):

| Factor | Site ordering | Points (A, B, C) | $S_{Aj}$ | $S_{Bj}$ | $S_{Cj}$ |
| --- | --- | --- | --- | --- | --- |
| Labor climate | C > B > A | 0, 1, 2 | 0.0000 | 0.3333 | 0.6667 |
| Community attitude | B > A > C | 1, 2, 0 | 0.3333 | 0.6667 | 0.0000 |
| Regulatory environment | B > A = C | 0.5, 2, 0.5 | 0.1667 | 0.6667 | 0.1667 |
| Expansion potential | C > A > B | 1, 0, 2 | 0.3333 | 0.0000 | 0.6667 |

**Aggregation**, for example Site B:

$$SFM_B = 0.3333(0.3333) + 0.0833(0.6667) + 0.5000(0.6667) + 0.0833(0) = 0.1111 + 0.0556 + 0.3333 + 0 = 0.5000$$

**Output**

| Site | Labor | Community | Regulatory | Expansion | $SFM_i$ |
| --- | --- | --- | --- | --- | --- |
| A | 0.0000 | 0.0278 | 0.0833 | 0.0278 | 0.1389 |
| B | 0.1111 | 0.0556 | 0.3333 | 0.0000 | 0.5000 |
| C | 0.2222 | 0.0000 | 0.0833 | 0.0556 | 0.3611 |
| **Sum** |  |  |  |  | 1.0000 |

#### Step 4: Location measure at $k = 0.5$

$$LM_A = 0.5(0.2849) + 0.5(0.1389) = 0.2119$$

**Output**

| Site | $CFM$ | $OFM$ | $SFM$ | $LM$ at $k=0.5$ | Rank |
| --- | --- | --- | --- | --- | --- |
| A | 1 | 0.2849 | 0.1389 | 0.2119 | 3 |
| B | 1 | 0.3205 | 0.5000 | 0.4103 | 1 |
| C | 1 | 0.3945 | 0.3611 | 0.3778 | 2 |
| D | 0 | not computed | not computed | 0 | excluded |

#### Step 5: Sensitivity to $k$

$LM_i(k) = SFM_i + k\,(OFM_i - SFM_i)$ is linear in $k$, with slope $OFM_i - SFM_i$.

| $k$ | Site A | Site B | Site C | Ranking |
| --- | --- | --- | --- | --- |
| 0.3 | 0.1827 | 0.4462 | 0.3711 | B > C > A |
| 0.5 | 0.2119 | 0.4103 | 0.3778 | B > C > A |
| 0.7 | 0.2411 | 0.3744 | 0.3845 | C > B > A |
| 0.9 | 0.2703 | 0.3385 | 0.3912 | C > B > A |

The value of $k$ at which sites $a$ and $b$ tie follows from setting $LM_a = LM_b$:

$$k^{*} = \frac{SFM_b - SFM_a}{\left(SFM_b - SFM_a\right) + \left(OFM_a - OFM_b\right)}$$

For B versus C (taking $a = C$ and $b = B$):

$$k^{*} = \frac{0.5000 - 0.3611}{(0.5000 - 0.3611) + (0.3945 - 0.3205)} = \frac{0.1389}{0.1389 + 0.0740} \approx 0.652$$

Site B ranks first for $k < 0.652$, and Site C ranks first above that. In terms of stated importance, C overtakes B only if objective factors are judged at least $r = 0.652/0.348 \approx 1.88$ times as important as subjective ones.

Site A is dominated: both B and C have higher $OFM$ and higher $SFM$, so A ranks last for every $k$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="100%" role="img" aria-label="Line chart of location measure for Sites A, B and C as a function of objective weight k, showing B and C crossing at k of about 0.652">
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Location Measure Versus Objective Weight k (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" opacity="0.35">
<line x1="90" y1="60" x2="90" y2="330" />
<line x1="230" y1="60" x2="230" y2="330" />
<line x1="370" y1="60" x2="370" y2="330" />
<line x1="510" y1="60" x2="510" y2="330" />
<line x1="650" y1="60" x2="650" y2="330" />
<line x1="90" y1="90" x2="650" y2="90" />
<line x1="90" y1="150" x2="650" y2="150" />
<line x1="90" y1="210" x2="650" y2="210" />
<line x1="90" y1="270" x2="650" y2="270" />
<line x1="90" y1="330" x2="650" y2="330" />
</g>
<line x1="90" y1="330" x2="650" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="60" x2="90" y2="330" stroke="currentColor" stroke-width="1.5" />
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="348">0</text>
<text x="230" y="348">0.25</text>
<text x="370" y="348">0.50</text>
<text x="510" y="348">0.75</text>
<text x="650" y="348">1.00</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="end">
<text x="80" y="334">0.1</text>
<text x="80" y="274">0.2</text>
<text x="80" y="214">0.3</text>
<text x="80" y="154">0.4</text>
<text x="80" y="94">0.5</text>
</g>
<text x="370" y="372" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Objective weight k (0 = subjective only, 1 = cost only)</text>
<text transform="translate(26,195) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Location measure LM</text>
<line x1="370" y1="60" x2="370" y2="330" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="376" y="74" font-family="sans-serif" font-size="12" fill="currentColor">Base case k = 0.5</text>
<line x1="90" y1="306.67" x2="650" y2="219.04" stroke="#E15759" stroke-width="2.5" />
<line x1="90" y1="90" x2="650" y2="197.67" stroke="#4E79A7" stroke-width="2.5" />
<line x1="90" y1="173.33" x2="650" y2="153.29" stroke="#59A14F" stroke-width="2.5" />
<g stroke="currentColor" stroke-width="1.2">
<circle cx="370" cy="262.9" r="5" fill="#E15759" />
<circle cx="370" cy="143.8" r="5" fill="#4E79A7" />
<circle cx="370" cy="163.3" r="5" fill="#59A14F" />
</g>
<circle cx="455.4" cy="160.25" r="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="455" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">B = C at k = 0.652</text>
<g font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">
<text x="658" y="223">Site A</text>
<text x="658" y="201">Site B</text>
<text x="658" y="157">Site C</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<rect x="150" y="394" width="12" height="12" fill="#E15759" /><text x="168" y="404">Site A</text>
<rect x="270" y="394" width="12" height="12" fill="#4E79A7" /><text x="288" y="404">Site B</text>
<rect x="390" y="394" width="12" height="12" fill="#59A14F" /><text x="408" y="404">Site C</text>
<text x="150" y="428">Circles mark LM values at the base case k = 0.5</text>
</g>
</svg>

#### Step 6: Calibration check on effective influence

The nominal value of $k$ does not equal the effective influence of each side. Both measures are share-normalized, but their spreads across the feasible sites differ:

| Measure | Minimum | Maximum | Range |
| --- | --- | --- | --- |
| $OFM$ | 0.2849 | 0.3945 | 0.1096 |
| $SFM$ | 0.1389 | 0.5000 | 0.3611 |

At $k = 0.5$, the subjective side moves the ranking about $0.3611 / 0.1096 \approx 3.3$ times as much as the cost side, despite the equal nominal weight. The causes are:

- Total costs differ by only about 38% between the cheapest and most expensive feasible site, and inverse-cost shares for $m$ sites cluster near $1/m$ when costs are similar.
- Pairwise point shares can reach zero or concentrate sharply, so $SFM$ spreads widely.

**Conclusion:** At equal stated importance, B is preferred, and C leads only when objective factors are weighted nearly twice as heavily. Before finalizing $k$, the decision maker should confirm that the effective trade-off is intended: B's $0.9M higher annual cost (about 23% above C's) is accepted in exchange for a substantially higher qualitative standing.

### Key Properties of the Model

- **Normalization to unity.** When all $CFM_i = 1$ and normalization covers the same set of sites, $\sum_i LM_i = 1$, so $LM_i$ can be read as a relative share.
- **Linearity in $k$.** Each site's measure is a straight line in $k$, so any pair of sites crosses at most once, and the ranking can be summarized by a few switch points.
- **Dominance.** If site $a$ has $OFM_a \ge OFM_b$ and $SFM_a \ge SFM_b$ with at least one strict inequality, then $a$ outranks $b$ for every $k \in (0,1)$.
- **Marginal sensitivity.** $\partial LM_i / \partial k = OFM_i - SFM_i$ shows which sites gain or lose as cost is emphasized. A site with $OFM_i > SFM_i$ gains as $k$ rises.
- **Candidate-set dependence.** OFM and SFM are normalized separately across the candidate set. Adding or removing a site rescales them by different amounts, so the ranking among the remaining sites can change. Re-run the analysis if the set changes.

### Implementation

#### Python

The code reproduces the worked example, the switch point, and a Monte Carlo test that varies $k$ and the subjective factor weights. Library behavior and printed formatting may vary by NumPy and pandas version.

```python
import numpy as np
import pandas as pd
from itertools import combinations

sites = ["A", "B", "C", "D"]

# --- 1. Critical factors -----------------------------------------------
critical = pd.DataFrame(
    {"Zoning": [1, 1, 1, 1],
     "Utility capacity": [1, 1, 1, 0],
     "Minimum area": [1, 1, 1, 1]},
    index=sites,
)
CFM = critical.prod(axis=1)
feasible = CFM[CFM == 1].index            # screen BEFORE normalizing

# --- 2. Objective factor measure ---------------------------------------
cost = pd.DataFrame(
    {"Transportation": [2.30, 2.00, 1.55, 1.30],
     "Labor": [1.70, 1.55, 1.20, 1.05],
     "Facility and utilities": [0.95, 0.85, 0.70, 0.65],
     "Taxes and other": [0.45, 0.40, 0.45, 0.40]},
    index=sites,
)
TC = cost.sum(axis=1)
inv = 1 / TC[feasible]
OFM = inv / inv.sum()

# --- 3. Subjective factor measure --------------------------------------
def pairwise_shares(items, outcomes):
    """outcomes maps (a, b) -> winner name or 'tie'. Returns point shares."""
    pts = {i: 0.0 for i in items}
    for a, b in combinations(items, 2):
        res = outcomes[(a, b)]
        if res == "tie":
            pts[a] += 0.5
            pts[b] += 0.5
        else:
            pts[res] += 1.0
    s = pd.Series(pts)
    return s / s.sum()

factors = ["Labor climate", "Community attitude",
           "Regulatory environment", "Expansion potential"]
fw = pairwise_shares(factors, {
    ("Labor climate", "Community attitude"): "Labor climate",
    ("Labor climate", "Regulatory environment"): "Regulatory environment",
    ("Labor climate", "Expansion potential"): "Labor climate",
    ("Community attitude", "Regulatory environment"): "Regulatory environment",
    ("Community attitude", "Expansion potential"): "tie",
    ("Regulatory environment", "Expansion potential"): "Regulatory environment",
})

site_outcomes = {
    "Labor climate": {("A", "B"): "B", ("A", "C"): "C", ("B", "C"): "C"},
    "Community attitude": {("A", "B"): "B", ("A", "C"): "A", ("B", "C"): "B"},
    "Regulatory environment": {("A", "B"): "B", ("A", "C"): "tie", ("B", "C"): "B"},
    "Expansion potential": {("A", "B"): "A", ("A", "C"): "C", ("B", "C"): "C"},
}
S = pd.DataFrame(
    {f: pairwise_shares(list(feasible), site_outcomes[f]) for f in factors}
)                                          # rows = sites, columns = factors
SFM = S.mul(fw, axis=1).sum(axis=1)

# --- 4. Location measure -----------------------------------------------
def LM(k):
    blend = (k * OFM + (1 - k) * SFM).reindex(sites).fillna(0.0)
    return CFM * blend

def switch_k(i, l):
    """k at which sites i and l tie in LM."""
    num = SFM[i] - SFM[l]
    den = num + (OFM[l] - OFM[i])
    return num / den

print(TC.round(2).to_dict())               # {'A': 5.4, 'B': 4.8, 'C': 3.9, 'D': 3.4}
print(OFM.round(4).to_dict())              # {'A': 0.2849, 'B': 0.3205, 'C': 0.3945}
print(SFM.round(4).to_dict())              # {'A': 0.1389, 'B': 0.5, 'C': 0.3611}
print(LM(0.5).round(4).to_dict())          # {'A': 0.2119, 'B': 0.4103, 'C': 0.3778, 'D': 0.0}
print(round(switch_k("B", "C"), 3))        # 0.652

# --- 5. Monte Carlo: vary k and the subjective factor weights ----------
rng = np.random.default_rng(11)
N = 10_000
k_draw = rng.uniform(0.3, 0.8, size=N)
W = rng.dirichlet(30 * fw.values, size=N)          # N x n_factors
SFM_mc = W @ S.values.T                            # N x n_sites
LM_mc = k_draw[:, None] * OFM.values[None, :] + (1 - k_draw[:, None]) * SFM_mc
winners = LM_mc.argmax(axis=1)
share = {s: float((winners == j).mean()) for j, s in enumerate(feasible)}
print(share)                                       # depends on seed, N, ranges
```

**Output**

The deterministic values are shown in the comments. The Monte Carlo win shares depend on the random seed, the sample size, the range of $k$, and the Dirichlet concentration, so they are not reported here.

#### Spreadsheet

With feasible-site costs in `C2:C4`, OFM values in `D2:D4`, and SFM values in `E2:E4`:

- Objective measure: `=(1/C2)/SUMPRODUCT(1/$C$2:$C$4)`
- Subjective measure: `=SUMPRODUCT($B$8:$B$11, F2:F5)` with factor weights in `B8:B11` and the site's preference shares in `F2:F5` (use `TRANSPOSE` or arrange data consistently)
- Location measure: `=G2*(k_cell*D2+(1-k_cell)*E2)` where `G2` holds the CFM flag
- Switch point: `=(E3-E4)/((E3-E4)+(D4-D3))` for sites in rows 3 and 4

### Extensions and Variants

| Variant | Modification | Benefit | Trade-off |
| --- | --- | --- | --- |
| Threshold gating | Replace the binary critical factor with a minimum acceptable score or capacity | Handles near-misses and tunable limits | Requires defensible thresholds |
| Direct-rating SFM | Use anchored 1-to-10 ratings with swing or point-allocation weights | Avoids the zero-weight and zero-score quirk of pairwise points | Loses the forced-discrimination feature of pairwise comparison |
| AHP-based SFM | Derive weights and site preferences with Analytic Hierarchy Process pairwise ratios on a 1-to-9 scale | Captures intensity of preference and provides a consistency ratio | Many more judgments required |
| Min-max cost normalization | Replace inverse-cost shares with a bounded cost scale | Controls the cost-versus-judgment spread mismatch | Depends on the chosen reference range |
| Scenario costs | Compute $OFM$ under low, base, and high cost scenarios | Exposes forecast risk | More results to interpret |
| Cost-versus-score frontier | Keep $C_i$ and $SFM_i$ separate and apply dominance | No need to choose $k$; the trade-off is explicit | Requires a judgment on price per subjective point |

### Limitations, Pitfalls, and Mitigations

**Methodological limitations**

- **Zero weights and zero scores.** Under strict 0/1 pairwise points, the least important factor receives weight zero, and the weakest site on a factor receives a score of zero. Allow ties, use a constant offset, or use a direct-rating variant if this distorts the result.
- **Cost-only objective side.** OFM captures only what can be expressed as cost. Service-level benefits, revenue effects, and risk must be converted to cost (for example as a service-failure penalty or expected loss) or placed on the subjective side.
- **Mismatched dispersion.** Share-normalized measures can have very different spreads, so $k$ does not equal effective influence (see Step 6).
- **Forced pairwise preferences ignore intensity.** A narrow win and a landslide receive the same point. The model also assumes the pairwise judgments are mutually consistent, and no consistency check is built in.
- **Candidate-set dependence.** Adding or removing a site changes normalization and can reorder the other sites.
- **Binary gate.** A hard cutoff makes the model sensitive to how critical factors are defined.
- **Double counting.** A factor that appears in cost (for example wage rate) must not also be rated as a subjective factor (for example "labor attractiveness") without separating the components.

**Behavioral biases**

- **Advocacy bias:** choosing $k$ or the pairwise outcomes after seeing which site they favor.
- **Halo effect:** a favorable overall impression of a site inflating its pairwise wins.
- **Anchoring:** early cost figures steering the choice of $k$.

**Mitigations**

- Fix critical factors, factor definitions, and $k$ before reviewing site-level results.
- Collect pairwise judgments independently from several evaluators, then aggregate and report dispersion.
- Report switch points and the corresponding value of $r$, not only the ranking at one $k$.
- Test cost scenarios and factor-weight perturbations (for example by Monte Carlo).
- Cross-check the winner against a cost-only ranking and a risk review.

### Best Practice Checklist

1. Define the candidate set and the critical factors, with documented thresholds and data sources.
2. Remove sites with $CFM = 0$ before computing OFM and SFM.
3. Build total annual cost on a consistent time basis, annualizing capital with a documented discount rate and horizon.
4. Select subjective factors that are non-redundant and not already reflected in cost.
5. Elicit factor weights and site preferences by structured pairwise comparison, using multiple independent evaluators.
6. Choose $k$ from an explicit importance ratio $r$, and record the rationale.
7. Compute $LM_i$, then check the effective spread of OFM and SFM.
8. Report switch points, dominance relationships, and the implied importance ratio at each switch.
9. Run sensitivity analysis on $k$, factor weights, and cost scenarios.
10. Document assumptions, evaluators, dates, and data sources.

**Key Points**

- The model is $LM_i = CFM_i \times [k \cdot OFM_i + (1-k) \cdot SFM_i]$, combining a non-compensatory gate, a cost-based measure, and a pairwise-comparison judgment measure.
- OFM is the normalized inverse of total annual cost, and SFM is built from pairwise comparisons of factors and of sites.
- The parameter $k = r/(1+r)$ expresses the relative importance of objective versus subjective factors, but its effective influence depends on the spread of OFM and SFM across the candidates.
- Because $LM_i$ is linear in $k$, switch points and dominance give a compact, transparent summary of robustness.
- Screening infeasible sites before normalizing, allowing ties in pairwise comparisons, and reporting the implied cost-versus-judgment trade-off address the model's main weaknesses.

**Related Topics**

- Critical-factor screening and knockout criteria
- Factor rating and weighted scoring models
- Analytic Hierarchy Process (AHP) for site selection
- Swing weighting and rank-based weight elicitation
- Total landed cost modeling for location comparison
- Cost-versus-score efficient frontier and dominance analysis
- Stochastic multicriteria acceptability analysis (SMAA)
- Delphi method and group elicitation of pairwise judgments
- Center-of-gravity model as an upstream location screen
- Risk monetization and expected-cost conversion of qualitative factors
## ELECTRE and PROMETHEE Outranking Methods


Outranking methods are multi-criteria decision-making (MCDM) techniques that compare alternatives pairwise and build a binary relation of the form "alternative $a$ is at least as good as alternative $b$". Compensatory methods, such as weighted sums or distance-to-ideal approaches like TOPSIS, collapse all criteria into a single score. Outranking methods avoid that and keep the relation between alternatives explicit. Two alternatives may therefore be declared incomparable, and a very poor score on one criterion can block an otherwise strong alternative.

The two best-known families are:

- **ELECTRE** (ÉLimination Et Choix Traduisant la REalité), developed by Bernard Roy and colleagues from the 1960s onward. It builds a crisp or valued outranking relation from concordance (support) and discordance (opposition, veto) and then exploits that relation.
- **PROMETHEE** (Preference Ranking Organization METHod for Enrichment of Evaluations), developed by Jean-Pierre Brans from the early 1980s. It builds a valued preference index from per-criterion preference functions and aggregates it into positive, negative and net outranking flows.

### Why Outranking Fits Site Selection

- **Mixed, incommensurable criteria:** Transport scores, workforce counts, rents, distances and risk indices have different units and cannot always be traded off at a fixed rate.
- **Limited compensation:** A site with a prohibitive flood risk or an extreme land cost should not be rescued by excellent transport access. Veto thresholds in ELECTRE express this directly.
- **Honest incomparability:** Two sites with opposite strengths may be genuinely hard to rank. Partial rankings (ELECTRE III, PROMETHEE I) expose that instead of forcing a total order.
- **Three problem types:** Choose the best site(s) (choice), rank all sites (ranking), or assign sites to ordered classes such as "recommended", "acceptable" and "reject" (sorting).
- **Imprecise data:** Indifference and preference thresholds model measurement noise, such as a 2 km difference in drive distance.

**Key Points**

- Outranking methods answer "is $a$ at least as good as $b$?" before they answer "which is best?".
- ELECTRE emphasizes non-compensation (veto) and produces partial results that need an exploitation procedure. PROMETHEE emphasizes preference functions and flows, and PROMETHEE II delivers a complete ranking.
- Weights in outranking methods are importance or voting weights, not trade-off rates. They should be elicited with that meaning in mind.

### Outranking Fundamentals

#### Basic Preference Relations

For two alternatives $a$ and $b$, an outranking analysis may conclude one of four situations:

| Relation | Symbol | Meaning |
| --- | --- | --- |
| Preference | $aPb$ | $a$ is strictly preferred to $b$ |
| Indifference | $aIb$ | The two are equivalent for the decision-maker |
| Incomparability | $aRb$ | Neither can be established as at least as good as the other |
| Outranking | $aSb$ | $a$ is at least as good as $b$ (preference or indifference) |

#### Concordance and Discordance

Let $g_j(a)$ be the performance of $a$ on criterion $j$, oriented so that larger is better (cost criteria are negated), and let $w_j$ be the criterion weight with $\sum_j w_j=1$. Two ideas drive ELECTRE:

- **Concordance:** the share of criteria weight that supports "$a$ is at least as good as $b$".
- **Discordance:** the strength of opposition on criteria where $b$ is better than $a$, with veto power when the gap is too large.

#### Pseudo-Criteria and Thresholds

Real measurements are imprecise, so a pseudo-criterion adds three thresholds per criterion with $q_j\le p_j\le v_j$:

| Threshold | Name | Meaning |
| --- | --- | --- |
| $q_j$ | Indifference | Differences up to $q_j$ are negligible |
| $p_j$ | Preference | Differences of at least $p_j$ are decisive |
| $v_j$ | Veto | Differences of at least $v_j$ block the outranking regardless of other criteria |

PROMETHEE uses the same ideas through preference functions that map a performance difference to a preference degree in $[0,1]$.

### The ELECTRE Family

| Method | Problem | Key features |
| --- | --- | --- |
| ELECTRE I | Choice | Crisp outranking from concordance and discordance thresholds; kernel of the outranking graph |
| ELECTRE IS | Choice | Pseudo-criteria version of ELECTRE I |
| ELECTRE II | Ranking | Strong and weak outranking relations; ranking from the graph |
| ELECTRE III | Ranking | Pseudo-criteria and a valued (credibility) relation; descending and ascending distillation |
| ELECTRE IV | Ranking | No criterion weights; uses nested outranking relations |
| ELECTRE TRI | Sorting | Assigns alternatives to ordered categories using reference profiles |

#### ELECTRE I in Detail

**Concordance index.**

$$c(a,b)=\sum_{j:\;g_j(a)\ge g_j(b)}w_j$$

**Discordance index** (one common variant, normalized by each criterion's range $R_j=\max_i g_j(i)-\min_i g_j(i)$):

$$d(a,b)=\max\left\{0,\;\max_j\frac{g_j(b)-g_j(a)}{R_j}\right\}$$

**Outranking relation.** For thresholds $\hat c$ (minimum concordance) and $\hat d$ (maximum discordance):

$$aSb\iff c(a,b)\ge\hat c\;\text{ and }\;d(a,b)\le\hat d$$

**Exploitation: the kernel.** A kernel $K$ of the outranking graph is a set of alternatives that is internally stable (no member outranks another) and externally stable (every alternative outside $K$ is outranked by some member of $K$). If the graph has cycles, strongly connected components are collapsed before the kernel is computed. Kernel definitions and discordance normalizations differ across texts and software, so results should be checked against the variant used.

(svg_diagram) Partial concordance and discordance as functions of the performance gap on one criterion (ELECTRE III):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" font-family="Arial, Helvetica, sans-serif">
<title>ELECTRE III Thresholds: Partial Concordance and Discordance (svg_diagram)</title>
<rect width="680" height="340" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">ELECTRE III Thresholds (svg_diagram)</text>
<line x1="60" y1="270" x2="650" y2="270" stroke="#333333" stroke-width="2" />
<line x1="60" y1="270" x2="60" y2="50" stroke="#333333" stroke-width="2" />
<text x="355" y="312" text-anchor="middle" font-size="13" fill="#1a1a1a">Gap in favor of b: g_j(b) - g_j(a)</text>
<text x="26" y="160" text-anchor="middle" font-size="13" fill="#1a1a1a" transform="rotate(-90 26 160)">Index value (0 to 1)</text>
<text x="50" y="274" text-anchor="end" font-size="12" fill="#1a1a1a">0</text>
<text x="50" y="74" text-anchor="end" font-size="12" fill="#1a1a1a">1</text>
<line x1="200" y1="270" x2="200" y2="70" stroke="#777777" stroke-width="1" stroke-dasharray="4 4" />
<line x1="350" y1="270" x2="350" y2="70" stroke="#777777" stroke-width="1" stroke-dasharray="4 4" />
<line x1="520" y1="270" x2="520" y2="70" stroke="#777777" stroke-width="1" stroke-dasharray="4 4" />
<text x="200" y="290" text-anchor="middle" font-size="13" fill="#1a1a1a">q</text>
<text x="350" y="290" text-anchor="middle" font-size="13" fill="#1a1a1a">p</text>
<text x="520" y="290" text-anchor="middle" font-size="13" fill="#1a1a1a">v</text>
<polyline points="60,70 200,70 350,270 640,270" fill="none" stroke="#1565C0" stroke-width="3" />
<polyline points="60,270 350,270 520,70 640,70" fill="none" stroke="#C62828" stroke-width="3" />
<text x="90" y="62" font-size="13" font-weight="bold" fill="#1565C0">Partial concordance c_j</text>
<text x="560" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="#C62828">Discordance d_j</text>
</svg>

#### ELECTRE III in Detail

**Partial concordance.** With $\Delta=g_j(b)-g_j(a)$:

$$c_j(a,b)=\begin{cases}1&\Delta\le q_j\\[2pt]\dfrac{p_j-\Delta}{p_j-q_j}&q_j<\Delta<p_j\\[4pt]0&\Delta\ge p_j\end{cases}$$

**Global concordance.**

$$C(a,b)=\sum_{j}w_j\,c_j(a,b)$$

**Partial discordance.**

$$d_j(a,b)=\begin{cases}0&\Delta\le p_j\\[2pt]\dfrac{\Delta-p_j}{v_j-p_j}&p_j<\Delta<v_j\\[4pt]1&\Delta\ge v_j\end{cases}$$

**Credibility of the outranking.** Let $J(a,b)=\{j:d_j(a,b)>C(a,b)\}$:

$$\sigma(a,b)=\begin{cases}C(a,b)&J(a,b)=\varnothing\\[2pt]C(a,b)\displaystyle\prod_{j\in J(a,b)}\dfrac{1-d_j(a,b)}{1-C(a,b)}&\text{otherwise}\end{cases}$$

A discordance of 1 on any criterion drives $\sigma$ to zero, which is the veto effect. Because the thresholds are absolute, $\sigma(a,b)$ depends only on $a$ and $b$.

**Exploitation by distillation.** Define a discrimination threshold $s(\lambda)=\alpha+\beta\lambda$. Commonly used default values are $\alpha=0.30$ and $\beta=-0.15$.

1. **Descending distillation:** Repeatedly extract the class of alternatives with the best qualification $Q(a)=\text{strength}(a)-\text{weakness}(a)$. Strength counts the alternatives $b$ that $a$ clearly outranks at the current cutting level, and weakness counts those that clearly outrank $a$. This yields a ranking from best to worst.
2. **Ascending distillation:** Repeatedly extract the class with the worst qualification, then reverse the order.
3. **Final partial preorder:** The intersection of the two preorders. $a$ is preferred to $b$ only if neither preorder ranks $b$ above $a$. Disagreement between the two preorders yields incomparability.

Distillation conventions (the choice of $\alpha$ and $\beta$, tie handling, the restart of the cutting level inside a class) differ between implementations, so the result may vary between software packages.

#### ELECTRE TRI (Sorting)

ELECTRE TRI assigns each alternative to one of $k$ ordered categories $C_1$ (worst) to $C_k$ (best) using reference profiles $b_1,\dots,b_{k-1}$ that bound the categories. With a cutting level $\lambda\in[0.5,1]$, $aSb_h$ holds when $\sigma(a,b_h)\ge\lambda$ and $\sigma(b_h,a)$ is computed analogously.

- **Pessimistic rule:** Compare $a$ with profiles from the top down and assign $a$ to the category just above the first profile $b_h$ that $a$ outranks.
- **Optimistic rule:** Compare $a$ with profiles from the bottom up and assign $a$ to the category just below the first profile that is strictly preferred to $a$.

The two rules coincide when the alternative is comparable with the profiles, and they differ when it is incomparable with some profile. In site selection this is useful for pre-screening a long list into "shortlist", "reserve" and "reject" classes before detailed analysis.

### The PROMETHEE Family

| Method | Output | Notes |
| --- | --- | --- |
| PROMETHEE I | Partial ranking | Intersection of the positive-flow and negative-flow rankings; incomparability allowed |
| PROMETHEE II | Complete ranking | Ranking by net flow |
| PROMETHEE III | Interval-based ranking | Uses intervals around net flows to treat near-ties as indifference |
| PROMETHEE IV | Complete or partial ranking | Continuous set of alternatives |
| PROMETHEE V | Subset selection | Adds 0–1 linear constraints to select a portfolio |
| PROMETHEE VI | Sensitivity | Ranges for weights (the "human brain" representation) |
| GAIA | Visual analysis | Principal-component plane of unicriterion net flows |

#### Preference Functions

For each criterion $j$, the performance difference $d_j(a,b)=g_j(a)-g_j(b)$ (larger is better) is mapped to a preference degree $P_j(a,b)=F_j(d_j(a,b))$, with $P_j=0$ for $d_j\le 0$ except where noted.

| Type | Name | Parameters | $F_j(d)$ for $d>0$ |
| --- | --- | --- | --- |
| 1 | Usual | none | $1$ |
| 2 | U-shape (quasi) | $q$ | $0$ if $d\le q$, else $1$ |
| 3 | V-shape (linear) | $p$ | $\min(d/p,\,1)$ |
| 4 | Level | $q,\,p$ | $0$ if $d\le q$; $0.5$ if $q<d\le p$; $1$ if $d>p$ |
| 5 | Linear (V-shape with indifference) | $q,\,p$ | $0$ if $d\le q$; $\frac{d-q}{p-q}$ if $q<d<p$; $1$ if $d\ge p$ |
| 6 | Gaussian | $s$ | $1-\exp\left(-\frac{d^2}{2s^2}\right)$ |

#### Flows and Rankings

**Aggregated preference index.**

$$\pi(a,b)=\sum_{j}w_j\,P_j(a,b)$$

**Positive, negative and net flows** for $m$ alternatives:

$$\phi^{+}(a)=\frac1{m-1}\sum_{b\ne a}\pi(a,b),\qquad \phi^{-}(a)=\frac1{m-1}\sum_{b\ne a}\pi(b,a),\qquad \phi(a)=\phi^{+}(a)-\phi^{-}(a)$$

The leaving flow $\phi^{+}$ measures how strongly $a$ outranks the others, the entering flow $\phi^{-}$ how strongly it is outranked, and $\phi\in[-1,1]$ with $\sum_a\phi(a)=0$.

**PROMETHEE I.** $aPb$ if $\phi^{+}(a)\ge\phi^{+}(b)$ and $\phi^{-}(a)\le\phi^{-}(b)$ with at least one strict inequality. $aIb$ if both flows are equal. Otherwise $aRb$.

**PROMETHEE II.** $aPb$ if $\phi(a)>\phi(b)$, and $aIb$ if $\phi(a)=\phi(b)$.

**Unicriterion net flows** show how each alternative performs on each criterion:

$$\phi_j(a)=\frac1{m-1}\sum_{b\ne a}\left[P_j(a,b)-P_j(b,a)\right],\qquad \phi(a)=\sum_j w_j\,\phi_j(a)$$

**GAIA plane.** A principal-component analysis of the matrix of unicriterion flows projects alternatives and criterion axes onto a plane. The quality indicator $\delta$ is the share of variance the plane retains. A weight-based "decision stick" shows the direction of the aggregated preference.

**PROMETHEE V** selects a subset (for example, a set of facilities) by maximizing the sum of net flows under linear constraints:

$$\max\sum_{i}\phi(i)\,x_i\quad\text{s.t.}\quad\sum_i c_i x_i\le B,\;\;\sum_i x_i=k,\;\;x_i\in\{0,1\}$$

where $c_i$ is the cost of site $i$, $B$ a budget and $k$ the number of facilities to open. Further constraints, such as regional coverage, can be added.

```mermaid
flowchart TD
    A["Candidate sites and criteria (after hard-constraint screening)"] --> B["Choose problem type: choice, ranking or sorting"]
    B --> C{"Method family"}
    C -->|ELECTRE| D["Set weights and thresholds q, p, v"]
    D --> E["Concordance and discordance, or credibility"]
    E --> F["Exploitation: kernel, distillation or TRI assignment"]
    C -->|PROMETHEE| G["Set weights and preference functions"]
    G --> H["Pairwise preference indices"]
    H --> I["Positive, negative and net flows"]
    I --> J["Partial (I) or complete (II) ranking, GAIA"]
    F --> K["Sensitivity analysis on weights and thresholds"]
    J --> K
    K --> L["Decision or hand-off to optimization"]
```

### Worked Example: Five-Site Distribution-Center Selection

**Example**

A logistics operator evaluates five pre-screened candidate sites on five criteria. The data are illustrative.

| Criterion | Direction | Unit | Weight | Range $R_j$ |
| --- | --- | --- | --- | --- |
| C1 Transport access score | Maximize | 1–10 | 0.30 | 4 |
| C2 Labor pool within 30-minute commute | Maximize | thousand workers | 0.15 | 30 |
| C3 Land and rent cost | Minimize | USD/m² | 0.20 | 90 |
| C4 Distance to demand centroid | Minimize | km | 0.25 | 28 |
| C5 Flood-risk index | Minimize | 1–10 | 0.10 | 5 |

| Site | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| S1 | 8 | 45 | 120 | 35 | 7 |
| S2 | 6 | 60 | 80 | 22 | 4 |
| S3 | 9 | 30 | 150 | 28 | 8 |
| S4 | 5 | 55 | 60 | 50 | 3 |
| S5 | 7 | 50 | 100 | 30 | 5 |

#### ELECTRE I

Concordance $c(a,b)$ (row $a$, column $b$):

|  | S1 | S2 | S3 | S4 | S5 |
| --- | --- | --- | --- | --- | --- |
| S1 | – | 0.30 | 0.45 | 0.55 | 0.30 |
| S2 | 0.70 | – | 0.70 | 0.70 | 0.70 |
| S3 | 0.55 | 0.30 | – | 0.55 | 0.55 |
| S4 | 0.45 | 0.30 | 0.45 | – | 0.45 |
| S5 | 0.70 | 0.30 | 0.45 | 0.55 | – |

Discordance $d(a,b)$ (range-normalized):

|  | S1 | S2 | S3 | S4 | S5 |
| --- | --- | --- | --- | --- | --- |
| S1 | – | 0.6000 | 0.2500 | 0.8000 | 0.4000 |
| S2 | 0.5000 | – | 0.7500 | 0.2222 | 0.2500 |
| S3 | 0.5000 | 1.0000 | – | 1.0000 | 0.6667 |
| S4 | 0.7500 | 1.0000 | 1.0000 | – | 0.7143 |
| S5 | 0.2500 | 0.3333 | 0.5000 | 0.4444 | – |

With $\hat c=0.65$ and $\hat d=0.60$, the outranking relations are S2 S S1, S2 S S4, S2 S S5 and S5 S S1. S3 neither outranks nor is outranked by any site, because its strong transport score is offset by high land cost and flood risk, and its weak labor pool and distance performance trigger large discordance in the other direction. The kernel is {S2, S3}.

(svg_diagram) Outranking graph for the worked example:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>ELECTRE I Outranking Graph (svg_diagram)</title>
<rect width="680" height="360" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">ELECTRE I Outranking Graph (svg_diagram)</text>
<line x1="250" y1="98" x2="250" y2="162" stroke="#444444" stroke-width="2" marker-end="url(#og)" />
<line x1="229" y1="209" x2="151" y2="281" stroke="#444444" stroke-width="2" marker-end="url(#og)" />
<line x1="237" y1="95" x2="143" y2="275" stroke="#444444" stroke-width="2" marker-end="url(#og)" />
<line x1="273" y1="86" x2="407" y2="175" stroke="#444444" stroke-width="2" marker-end="url(#og)" />
<circle cx="250" cy="70" r="28" fill="#E6F4EA" stroke="#2E7D32" stroke-width="4" />
<text x="250" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">S2</text>
<circle cx="580" cy="70" r="28" fill="#E6F4EA" stroke="#2E7D32" stroke-width="4" />
<text x="580" y="75" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">S3</text>
<circle cx="250" cy="190" r="28" fill="#FFF4E0" stroke="#B26B00" stroke-width="2" />
<text x="250" y="195" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">S5</text>
<circle cx="130" cy="300" r="28" fill="#FFF4E0" stroke="#B26B00" stroke-width="2" />
<text x="130" y="305" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">S1</text>
<circle cx="430" cy="190" r="28" fill="#FFF4E0" stroke="#B26B00" stroke-width="2" />
<text x="430" y="195" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">S4</text>
<text x="340" y="344" text-anchor="middle" font-size="13" fill="#1a1a1a">Arrow a to b: a outranks b (c at least 0.65, d at most 0.60). Green outline: kernel members.</text>
</svg>

**Threshold sensitivity (ELECTRE I).**

| $\hat c$ | $\hat d$ | Outranking relations | Kernel |
| --- | --- | --- | --- |
| 0.65 | 0.60 | S2→S1, S2→S4, S2→S5, S5→S1 | S2, S3 |
| 0.70 | 0.40 | S2→S4, S2→S5, S5→S1 | S1, S2, S3 |
| 0.55 | 0.70 | S2→S1, S2→S4, S2→S5, S3→S1, S3→S5, S5→S1, S5→S4 | S2, S3 |
| 0.75 | 0.60 | none | all five sites |
| 0.60 | 0.30 | S2→S4, S2→S5, S5→S1 | S1, S2, S3 |

The kernel is stable in S2 and S3 across moderate thresholds but grows when the thresholds become stricter. This is typical, because stricter thresholds produce fewer outranking arcs and a larger kernel.

#### ELECTRE III

Thresholds:

| Criterion | $q_j$ | $p_j$ | $v_j$ |
| --- | --- | --- | --- |
| C1 Transport access score | 1 | 2 | 4 |
| C2 Labor pool (thousand) | 5 | 10 | 30 |
| C3 Land cost (USD/m²) | 10 | 30 | 80 |
| C4 Distance (km) | 3 | 8 | 25 |
| C5 Flood-risk index | 1 | 2 | 5 |

Credibility matrix $\sigma(a,b)$:

|  | S1 | S2 | S3 | S4 | S5 |
| --- | --- | --- | --- | --- | --- |
| S1 | – | 0.2857 | 0.8000 | 0.3621 | 0.7000 |
| S2 | 0.7000 | – | 0.7000 | 0.9000 | 1.0000 |
| S3 | 0.6500 | 0.0000 | – | 0.0000 | 0.5500 |
| S4 | 0.4091 | 0.0000 | 0.0000 | – | 0.2406 |
| S5 | 1.0000 | 0.5000 | 0.7000 | 0.7000 | – |

The zero entries come from vetoes. For example, $\sigma(\text{S3},\text{S2})=0$ because S2's labor pool exceeds S3's by 30 thousand workers, which equals the veto threshold. $\sigma(\text{S3},\text{S4})=0$ because S4's land cost is 90 USD/m² below S3's. $\sigma(\text{S4},\text{S2})=0$ because S4 is 28 km farther from demand than S2.

Distillation with $\alpha=0.30$ and $\beta=-0.15$:

| Preorder | Classes (best to worst) |
| --- | --- |
| Descending | {S2}, {S5}, {S1, S3, S4} |
| Ascending | {S2}, {S3}, {S5}, {S1, S4} |

Final relations: S2 is preferred to every other site. S3 and S5 are each preferred to S1 and S4, S3 and S5 are incomparable with each other, and S1 and S4 are indifferent. The partial preorder is therefore S2 ≻ {S3 ∥ S5} ≻ {S1 ~ S4}.

#### PROMETHEE

Preference functions and parameters:

| Criterion | Function | Parameters |
| --- | --- | --- |
| C1 Transport access score | V-shape (type 3) | $p=4$ |
| C2 Labor pool (thousand) | Linear (type 5) | $q=5,\;p=25$ |
| C3 Land cost (USD/m²) | V-shape (type 3) | $p=80$ |
| C4 Distance (km) | Linear (type 5) | $q=3,\;p=20$ |
| C5 Flood-risk index | Usual (type 1) | none |

Aggregated preference indices $\pi(a,b)$:

|  | S1 | S2 | S3 | S4 | S5 |
| --- | --- | --- | --- | --- | --- |
| S1 | – | 0.1500 | 0.2500 | 0.4015 | 0.0750 |
| S2 | 0.4221 | – | 0.4691 | 0.3250 | 0.2610 |
| S3 | 0.1338 | 0.2250 | – | 0.5500 | 0.1500 |
| S4 | 0.2875 | 0.1500 | 0.4500 | – | 0.2000 |
| S5 | 0.1794 | 0.0750 | 0.3375 | 0.4000 | – |

Flows and ranking:

| Site | $\phi^{+}$ | $\phi^{-}$ | $\phi$ | PROMETHEE II rank |
| --- | --- | --- | --- | --- |
| S1 | 0.2191 | 0.2557 | −0.0366 | 3 |
| S2 | 0.3693 | 0.1500 | 0.2193 | 1 |
| S3 | 0.2647 | 0.3767 | −0.1119 | 4 |
| S4 | 0.2719 | 0.4191 | −0.1472 | 5 |
| S5 | 0.2480 | 0.1715 | 0.0765 | 2 |

PROMETHEE I relations: S2 is preferred to all other sites, and S5 is preferred to S1. All other pairs (S1–S3, S1–S4, S3–S4, S3–S5, S4–S5) are incomparable, because one site has the higher leaving flow while the other has the lower entering flow.

Unicriterion net flows $\phi_j(a)$:

| Site | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- |
| S1 | 0.3125 | −0.0625 | −0.2812 | −0.0588 | −0.5000 |
| S2 | −0.3125 | 0.4375 | 0.3438 | 0.5147 | 0.5000 |
| S3 | 0.6250 | −0.8125 | −0.7188 | 0.2647 | −1.0000 |
| S4 | −0.6250 | 0.3125 | 0.6250 | −0.9265 | 1.0000 |
| S5 | 0.0000 | 0.1250 | 0.0312 | 0.2059 | 0.0000 |

The GAIA plane retains about 98.5% of the variance of this matrix ($\delta\approx0.985$), which is high partly because the example has only five alternatives and five criteria.

#### Cross-Method Comparison of Results

| Site | ELECTRE I | ELECTRE III | PROMETHEE I | PROMETHEE II |
| --- | --- | --- | --- | --- |
| S2 | In kernel, outranks S1, S4, S5 | First | Preferred to all | 1 |
| S5 | Outranks S1, outranked by S2 | After S2; incomparable with S3 | Preferred to S1 | 2 |
| S1 | Outranked by S2 and S5 | Last class (with S4) | Dominated by S2 and S5 | 3 |
| S3 | In kernel (isolated) | After S2; incomparable with S5 | Incomparable with S1, S4, S5 | 4 |
| S4 | Outranked by S2 | Last class (with S1) | Incomparable with S1, S3, S5 | 5 |

S2 is first under every method. The interesting case is S3. ELECTRE I keeps it in the kernel because nothing outranks it, and ELECTRE III and PROMETHEE I leave it incomparable with S5. PROMETHEE II ranks it fourth because its net flow compensates its transport strength against poor performance elsewhere. This is the practical difference between non-compensatory exploitation of outranking relations and a compensatory aggregation of flows.

**Conclusion**

S2 is a robust choice across all four procedures. The second tier (S5, S3, S1) depends on how much compensation the decision-makers accept. The partial results (ELECTRE III, PROMETHEE I) say honestly that S3 and S5 are not comparable, and the complete ranking (PROMETHEE II) hides that fact behind a single net flow.

### Sensitivity and Robustness (PROMETHEE II)

#### Weight of C1 (Transport Access)

The C1 weight was varied while the other four weights kept their relative proportions. Net flows are linear in this weight, so crossover points can be found exactly.

| C1 weight | Ranking (best to worst) |
| --- | --- |
| 0.05 | S2 > S5 > S4 > S1 > S3 |
| 0.15 | S2 > S5 > S4 > S1 > S3 |
| 0.30 (base case) | S2 > S5 > S1 > S3 > S4 |
| 0.45 | S2 > S5 > S3 > S1 > S4 |
| 0.50 | S3 > S2 > S1 > S5 > S4 |
| 0.60 | S3 > S1 > S5 > S2 > S4 |

Selected pairwise crossover weights for C1: S1/S4 at about 0.206, S3/S4 at about 0.280, S1/S3 at about 0.436, S2/S3 at about 0.483, S1/S5 at about 0.486, S1/S2 at about 0.503 and S2/S5 at about 0.520. S2 stays first until the transport weight reaches roughly 0.48.

#### Weights and Preference Functions

| Configuration | S1 | S2 | S3 | S4 | S5 | Ranking |
| --- | --- | --- | --- | --- | --- | --- |
| Base case | −0.0366 | 0.2193 | −0.1119 | −0.1472 | 0.0765 | S2 > S5 > S1 > S3 > S4 |
| Equal weights | −0.1180 | 0.2967 | −0.3283 | 0.0772 | 0.0724 | S2 > S4 > S5 > S1 > S3 |
| Usual function on all criteria | −0.2000 | 0.4000 | −0.0250 | −0.1750 | 0.0000 | S2 > S5 > S3 > S4 > S1 |
| V-shape, $p$ = criterion range | −0.0373 | 0.2001 | −0.0675 | −0.1568 | 0.0615 | S2 > S5 > S1 > S3 > S4 |
| Gaussian, $s=0.5\times$ std. dev. of criterion | −0.1099 | 0.3253 | −0.0812 | −0.1917 | 0.0575 | S2 > S5 > S3 > S1 > S4 |

S2 first is stable in every configuration. The order of the lower four sites depends on the weights and on the preference functions.

#### Rank Reversal

PROMETHEE II is known to allow rank reversal when alternatives are added or removed, because flows are averaged over the alternative set. Adding a sixth site S6 with performances (3, 57, 131, 38, 6) changes the order of two existing sites:

| Site | $\phi$ before | $\phi$ after adding S6 | Rank before | Rank after |
| --- | --- | --- | --- | --- |
| S1 | −0.0366 | 0.0057 | 3 | 3 |
| S2 | 0.2193 | 0.3042 | 1 | 1 |
| S3 | −0.1119 | −0.0685 | 4 | 5 |
| S4 | −0.1472 | −0.0588 | 5 | 4 |
| S5 | 0.0765 | 0.1684 | 2 | 2 |
| S6 | n/a | −0.3511 | n/a | 6 |

S3 and S4 swap. In ELECTRE III the pairwise credibility $\sigma(a,b)$ uses only $a$, $b$ and absolute thresholds, so adding an alternative cannot change it. The distillation stage, however, depends on the whole set, so the final preorder can still change. The ELECTRE I variant above normalizes discordance by criterion ranges and so also depends on the set.

### Parameter Elicitation Guidance

- **Weights:** In ELECTRE they act as voting power, and in PROMETHEE as importance in a linear aggregation. They are not substitution rates. Common elicitation techniques include direct allocation, the revised Simos (card) procedure and pairwise comparison. Whether AHP-derived weights are appropriate for outranking is debated in the literature, so the elicitation question should be worded in terms of importance.
- **Indifference threshold $q$:** Set it at the size of differences that are within measurement error or practically irrelevant, for example a drive-distance difference the operator would not pay to avoid.
- **Preference threshold $p$:** Set it at the difference beyond which the decision-maker is clearly in favor of the better site.
- **Veto threshold $v$:** Set it at the difference that makes a site unacceptable regardless of other advantages, for example a flood-risk gap that would void insurance. Keep $q\le p\le v$.
- **Credibility and flow thresholds:** $\hat c$ is typically between 0.6 and 0.8 and $\hat d$ is set relative to the veto logic [Inference: these ranges are practitioner conventions, not fixed rules]. The cutting level $\lambda$ in ELECTRE TRI is typically between 0.5 and 1.
- **Documentation:** Record every threshold and the reason for it, since results are only meaningful relative to those choices.

### Reference Implementation (Python)

The script reproduces the worked example. Distillation tie-handling and cutting-level conventions can differ from other software, so results may vary between implementations. Floating-point output can differ in the last digit depending on the NumPy build.

```python
import numpy as np

names = ["S1", "S2", "S3", "S4", "S5"]
X = np.array([[8, 45, 120, 35, 7],
              [6, 60,  80, 22, 4],
              [9, 30, 150, 28, 8],
              [5, 55,  60, 50, 3],
              [7, 50, 100, 30, 5]], float)
w = np.array([0.30, 0.15, 0.20, 0.25, 0.10])
maximize = np.array([True, True, False, False, False])
G = np.where(maximize, X, -X)            # larger is better for every column
m, n = G.shape

# ------------------------------------------------------------------ ELECTRE I
def electre_I(G, w, c_hat, d_hat):
    rng = G.max(0) - G.min(0)
    m = len(G)
    C = np.zeros((m, m)); D = np.zeros((m, m))
    for a in range(m):
        for b in range(m):
            if a != b:
                C[a, b] = w[G[a] >= G[b]].sum()
                D[a, b] = max(0.0, ((G[b] - G[a]) / rng).max())
    S = (C >= c_hat) & (D <= d_hat)
    np.fill_diagonal(S, False)
    return C, D, S

def kernel_acyclic(S):
    """Kernel of an acyclic outranking graph (cycles need extra treatment)."""
    rem, ker = set(range(len(S))), set()
    while rem:
        free = [a for a in rem if not any(S[b, a] for b in rem if b != a)]
        if not free:
            raise ValueError("cycle detected: collapse strongly connected components")
        ker |= set(free)
        rem -= set(free) | {b for a in free for b in rem if S[a, b]}
    return sorted(ker)

# ----------------------------------------------------------------- ELECTRE III
def credibility(G, w, q, p, v):
    m, n = G.shape
    sigma = np.zeros((m, m))
    for a in range(m):
        for b in range(m):
            if a == b: continue
            diff = G[b] - G[a]                                   # > 0: b better
            cj = np.where(diff <= q, 1.0, np.where(diff >= p, 0.0, (p - diff) / (p - q)))
            dj = np.where(diff <= p, 0.0, np.where(diff >= v, 1.0, (diff - p) / (v - p)))
            Cg = (w * cj).sum()
            s = Cg
            for j in range(n):
                if dj[j] > Cg:
                    s *= (1 - dj[j]) / (1 - Cg)
            sigma[a, b] = s
    return sigma

ALPHA, BETA = 0.30, -0.15
s_of = lambda lam: ALPHA + BETA * lam

def distill(sigma, idx, descending=True):
    D, lam = list(idx), 0.0
    if len(D) > 1:
        lam = max(sigma[a, b] for a in D for b in D if a != b)
    while len(D) > 1:
        cands = [sigma[a, b] for a in D for b in D if a != b and sigma[a, b] < lam - s_of(lam)]
        cut = max(cands) if cands else 0.0
        Q = {}
        for a in D:
            strength = sum(1 for b in D if b != a and sigma[a, b] > cut
                           and sigma[a, b] > sigma[b, a] + s_of(sigma[a, b]))
            weakness = sum(1 for b in D if b != a and sigma[b, a] > cut
                           and sigma[b, a] > sigma[a, b] + s_of(sigma[b, a]))
            Q[a] = strength - weakness
        best = max(Q.values()) if descending else min(Q.values())
        newD = [a for a in D if Q[a] == best]
        if cut == 0.0:
            return newD
        D, lam = newD, cut
    return D

def preorder(sigma, descending=True):
    rem, classes = list(range(len(sigma))), []
    while rem:
        d = distill(sigma, rem, descending)
        classes.append(sorted(d))
        rem = [a for a in rem if a not in d]
    return classes

def electre_III_final(sigma):
    down = preorder(sigma, True)
    up = preorder(sigma, False)[::-1]                # ascending extracts worst first
    rd = {a: i for i, c in enumerate(down) for a in c}
    ru = {a: i for i, c in enumerate(up) for a in c}
    rel = {}
    for a in range(len(sigma)):
        for b in range(a + 1, len(sigma)):
            if rd[a] == rd[b] and ru[a] == ru[b]: rel[(a, b)] = "I"
            elif rd[a] <= rd[b] and ru[a] <= ru[b]: rel[(a, b)] = "P"      # a preferred to b
            elif rd[b] <= rd[a] and ru[b] <= ru[a]: rel[(a, b)] = "P-"     # b preferred to a
            else: rel[(a, b)] = "R"
    return down, up, rel

# ------------------------------------------------------------------ PROMETHEE
def pref(kind, d, q=0.0, p=1.0, s=1.0):
    d = np.asarray(d, float)
    if kind == "usual":  return (d > 0).astype(float)
    if kind == "ushape": return (d > q).astype(float)
    if kind == "vshape": return np.clip(d / p, 0, 1) * (d > 0)
    if kind == "level":  return np.where(d <= q, 0.0, np.where(d <= p, 0.5, 1.0))
    if kind == "linear": return np.where(d <= q, 0.0, np.where(d >= p, 1.0, (d - q) / (p - q)))
    if kind == "gauss":  return np.where(d <= 0, 0.0, 1 - np.exp(-d ** 2 / (2 * s ** 2)))
    raise ValueError(kind)

def promethee(G, w, cfg):
    m, n = G.shape
    P = np.zeros((m, m, n))
    for j, (kind, kw) in enumerate(cfg):
        for a in range(m):
            for b in range(m):
                if a != b:
                    P[a, b, j] = pref(kind, G[a, j] - G[b, j], **kw)
    pi = (P * w).sum(axis=2)
    phi_p = pi.sum(axis=1) / (m - 1)
    phi_m = pi.sum(axis=0) / (m - 1)
    return pi, phi_p, phi_m, phi_p - phi_m

def promethee_I(phi_p, phi_m, tol=1e-12):
    rel = {}
    for a in range(len(phi_p)):
        for b in range(a + 1, len(phi_p)):
            ge_p, le_m = phi_p[a] >= phi_p[b] - tol, phi_m[a] <= phi_m[b] + tol
            le_p, ge_m = phi_p[a] <= phi_p[b] + tol, phi_m[a] >= phi_m[b] - tol
            if ge_p and le_m and le_p and ge_m: rel[(a, b)] = "I"
            elif ge_p and le_m: rel[(a, b)] = "P"
            elif le_p and ge_m: rel[(a, b)] = "P-"
            else: rel[(a, b)] = "R"
    return rel

cfg = [("vshape", dict(p=4)), ("linear", dict(q=5, p=25)), ("vshape", dict(p=80)),
       ("linear", dict(q=3, p=20)), ("usual", {})]

if __name__ == "__main__":
    np.set_printoptions(precision=4, suppress=True, linewidth=120)
    C, D, S = electre_I(G, w, 0.65, 0.60)
    print("ELECTRE I outranking:", [(names[a], names[b]) for a in range(m) for b in range(m) if S[a, b]])
    print("Kernel:", [names[k] for k in kernel_acyclic(S)])

    q = np.array([1, 5, 10, 3, 1.]); p = np.array([2, 10, 30, 8, 2.]); v = np.array([4, 30, 80, 25, 5.])
    sigma = credibility(G, w, q, p, v)
    down, up, rel = electre_III_final(sigma)
    print("ELECTRE III descending:", [[names[a] for a in c] for c in down])
    print("ELECTRE III ascending :", [[names[a] for a in c] for c in up])
    print("Relations:", {f"{names[a]}-{names[b]}": r for (a, b), r in rel.items()})

    pi, fp, fm, phi = promethee(G, w, cfg)
    print("phi+", fp); print("phi-", fm); print("phi ", phi)
    print("PROMETHEE II order:", [names[i] for i in np.argsort(-phi)])
    print("PROMETHEE I:", {f"{names[a]}-{names[b]}": r for (a, b), r in promethee_I(fp, fm).items()})
```

**Output**

```plaintext
ELECTRE I outranking: [('S2', 'S1'), ('S2', 'S4'), ('S2', 'S5'), ('S5', 'S1')]
Kernel: ['S2', 'S3']
ELECTRE III descending: [['S2'], ['S5'], ['S1', 'S3', 'S4']]
ELECTRE III ascending : [['S2'], ['S3'], ['S5'], ['S1', 'S4']]
Relations: {'S1-S2': 'P-', 'S1-S3': 'P-', 'S1-S4': 'I', 'S1-S5': 'P-', 'S2-S3': 'P', 'S2-S4': 'P', 'S2-S5': 'P', 'S3-S4': 'P', 'S3-S5': 'R', 'S4-S5': 'P-'}
phi+ [0.2191 0.3693 0.2647 0.2719 0.248 ]
phi- [0.2557 0.15   0.3767 0.4191 0.1715]
phi  [-0.0366  0.2193 -0.1119 -0.1472  0.0765]
PROMETHEE II order: ['S2', 'S5', 'S1', 'S3', 'S4']
PROMETHEE I: {'S1-S2': 'P-', 'S1-S3': 'R', 'S1-S4': 'R', 'S1-S5': 'P-', 'S2-S3': 'P', 'S2-S4': 'P', 'S2-S5': 'P', 'S3-S4': 'R', 'S3-S5': 'R', 'S4-S5': 'R'}
```

In the relations output, `P` means the first site is preferred to the second, `P-` means the second is preferred to the first, `I` is indifference and `R` is incomparability.

### ELECTRE and PROMETHEE Compared

| Aspect | ELECTRE | PROMETHEE |
| --- | --- | --- |
| Core idea | Concordance and discordance with veto | Preference functions and outranking flows |
| Compensation | Limited (veto stops it) | Present in the flows, limited by the preference functions |
| Parameters | Weights, $q,p,v$, thresholds $\hat c,\hat d$ or $\lambda$, distillation parameters | Weights and one preference function (with $q,p$ or $s$) per criterion |
| Outputs | Kernel, partial preorder, categories | Partial (I) or complete (II) ranking, GAIA, subset (V) |
| Incomparability | Explicit | Explicit in PROMETHEE I, absent in PROMETHEE II |
| Transparency | Parameter-rich; exploitation steps can be hard to explain | Flows are easy to explain; GAIA gives a visual aid |
| Typical use in siting | Pre-screening, sorting, veto-driven risk criteria | Ranking and portfolio selection under constraints |

In contrast with a distance-to-ideal method such as TOPSIS (which scores each alternative by its geometric closeness to a hypothetical best and worst point), both outranking families use pairwise relations and do not require a single commensurable score.

### Limitations and Pitfalls

- **Parameter burden:** ELECTRE III needs three thresholds per criterion plus distillation settings, and the elicitation can dominate the effort.
- **Exploitation dependence:** Different kernel or distillation conventions can change the final result from the same outranking relation.
- **Cycles:** ELECTRE I outranking graphs can contain cycles, which need special handling before a kernel can be defined.
- **Rank reversal:** PROMETHEE II can reverse rankings when the alternative set changes, as shown above. ELECTRE distillation is set-dependent as well.
- **Weight semantics:** Weights are importance coefficients and not trade-offs. Weights taken from a method that interprets them as scaling constants can distort outranking results [Inference, based on the methodological debate in the literature].
- **Boundary effects:** Values that sit exactly at a threshold (for example, a gap equal to $v_j$) can flip a relation, which is why testing thresholds slightly above and below the elicited values is useful.
- **Incomparability may be unwelcome:** Where a decision must produce a single winner, a partial result needs a tie-breaking rule that should be stated openly.
- **Software variation:** Packages differ in discordance normalization, threshold handling and distillation details [Unverified: behavior of specific versions of tools such as Visual PROMETHEE or diviz], so validate any tool against a small hand-computed case.

### Practical Guidelines for Logistics Site Selection

1. Screen out infeasible sites by hard constraints before running any outranking method.
2. Choose the problem type first: ELECTRE TRI for long-list sorting, ELECTRE III or PROMETHEE for ranking, ELECTRE I for a shortlist, PROMETHEE V for portfolio selection under a budget.
3. Use veto thresholds only for criteria with real unacceptability, such as flood exposure, regulatory risk or extreme cost.
4. Take $q$, $p$ and $v$ from measurable considerations (measurement error, decisive gaps, deal-breaking gaps) and have domain experts validate them.
5. Run the analysis with at least two methods or parameter sets and report where they agree.
6. Report weight and threshold sensitivity, and treat close flows or credibilities as ties.
7. Keep a record of the decision matrix, thresholds, preference functions, relations and sensitivity results to make the choice auditable.

**Related Topics**

- Weighted scoring and weighted factor-rating models
- TOPSIS and other distance-to-ideal methods
- Analytic Hierarchy Process (AHP) and Analytic Network Process (ANP) for weighting
- Simos–Roy–Figueira (SRF) and revised Simos weighting procedures
- VIKOR and other compromise-ranking methods
- Rank reversal and robustness analysis in MCDM
- Stochastic multicriteria acceptability analysis (SMAA)
- Portfolio and subset selection with constrained optimization for multi-facility location

**Next Steps**

- Apply ELECTRE TRI to a long list of parcels using reference profiles that encode the operator's minimum acceptable standards.
- Extend PROMETHEE V to choose a set of facilities with a budget and regional coverage constraints, and compare the result with a cost-minimizing location model.
- Run a Monte Carlo analysis on weights and thresholds, and report how often each site is ranked first.
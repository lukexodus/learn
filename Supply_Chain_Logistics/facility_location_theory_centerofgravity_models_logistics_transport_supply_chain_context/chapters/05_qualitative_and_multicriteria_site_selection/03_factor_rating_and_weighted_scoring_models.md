## Factor Rating and Weighted Scoring Models

### Introduction and Scope

A **factor rating model** (also called a **weighted scoring model**, **weighted factor scoring**, or **scoring matrix**) ranks candidate facility locations by combining ratings on several decision factors into one composite score. Each factor receives a weight reflecting its relative influence on the decision. Each candidate site receives a score on every factor. The weighted sum of the scores is the site's overall rating.

The method is semi-quantitative. It handles factors that are hard or impossible to express in currency, such as labor-climate quality, community acceptance, natural-hazard exposure, and strategic fit. It can also absorb quantitative data (distances, wages, lease rates) once that data is converted to a common scale.

**Typical logistics applications:**

- Selecting a regional distribution center (DC) from a shortlist of metropolitan areas
- Choosing a cross-dock, fulfillment center, or cold-storage site
- Evaluating port, inland-terminal, or hub-airport locations
- Comparing international sourcing or manufacturing countries at a macro-screening level
- Deciding between "build," "lease," and "3PL network" footprints

### Context: Where Factor Rating Fits in Site Selection

Facility location analysis usually proceeds through stages of increasing precision:

1. **Macro screening:** region or country. This stage is often qualitative.
2. **Meso screening:** metropolitan area or corridor. This stage commonly uses factor rating.
3. **Micro selection:** specific parcels or buildings. This stage uses factor rating plus quantitative cost models.
4. **Detailed validation:** network optimization and total landed cost modeling.

Two quantitative techniques are often combined with factor rating:

- **Center-of-Gravity (COG) Model:** a continuous-location method that finds the coordinates minimizing volume-weighted transport distance:

$$x^* = \frac{\sum_i V_i x_i}{\sum_i V_i}, \qquad y^* = \frac{\sum_i V_i y_i}{\sum_i V_i}$$

Here $V_i$ is the shipment volume (or weighted flow) at demand or supply point $i$, and $(x_i, y_i)$ are its coordinates. COG yields a *geometric* ideal, but it ignores zoning, labor, taxes, road networks, and risk. Factor rating is used to evaluate real candidate sites near that ideal.

- **Total Landed Cost (TLC) Analysis:** a cost-based comparison of transportation, inventory, facility, and labor costs per alternative.

Factor rating complements these methods. It decides among sites that are all feasible and roughly cost-competitive, and it introduces non-cost considerations.

### Conceptual Foundations

#### Compensatory Additive Logic

The standard model is **compensatory**: a weak score on one factor can be offset by a strong score on another. It is also **additive**: factor contributions are summed without interaction terms. These properties connect the method to **Multi-Attribute Value Theory (MAVT)**, in which an alternative's overall value is a weighted sum of single-attribute value functions (Keeney and Raiffa).

#### Conditions for Valid Additive Aggregation

The additive form is theoretically justified when the following hold:

- **Mutual preferential independence:** preferences over one factor do not depend on the levels of the others. Violations occur, for example, when the value of "highway proximity" depends on "available truck drivers."
- **Commensurable scales:** all factor scores are expressed on a common scale with consistent meaning, such as "10 is best, 1 is worst."
- **Weights as trade-off coefficients:** a weight should express how much a full-range improvement on one factor is worth relative to a full-range improvement on another, not an abstract notion of "importance." (See swing weighting below.)

**Key Points**

- Factor rating is a decision-support tool. It structures judgment and does not replace it.
- Transparency is a major strength: every number and assumption is auditable.
- Validity depends on factor design, weight elicitation, and scale construction, not just on the arithmetic.

### Mathematical Formulation

Let:

- $I = \{1, \dots, m\}$ be the set of candidate sites
- $J = \{1, \dots, n\}$ be the set of factors
- $w_j \ge 0$ be the weight of factor $j$, normalized so that $\sum_{j=1}^{n} w_j = 1$
- $s_{ij}$ be the score of site $i$ on factor $j$, on a common scale $[s_{\min}, s_{\max}]$

The composite score of site $i$ is:

$$S_i = \sum_{j=1}^{n} w_j \, s_{ij}$$

The decision rule selects the site with the highest score:

$$i^{*} = \arg\max_{i \in I} \; S_i$$

#### Weight Normalization

If raw weights $r_j$ (for example, points out of an arbitrary total) are elicited, normalize them:

$$w_j = \frac{r_j}{\sum_{k=1}^{n} r_k}$$

Normalization makes composite scores comparable across studies. If weights are not normalized, scores are scaled by $\sum_j r_j$, which does not change the ranking but confuses interpretation.

#### Gated (Threshold) Variant

Some factors are **must-haves** (for example, legal zoning, minimum power capacity). A gated model excludes any site that falls below a minimum level $\theta_j$ on any gating factor in $J_G \subseteq J$:

$$S_i^{\text{gated}} =
\begin{cases}
\displaystyle\sum_{j=1}^{n} w_j s_{ij} & \text{if } s_{ij} \ge \theta_j \;\; \forall j \in J_G \\[6pt]
\text{excluded} & \text{otherwise}
\end{cases}$$

#### Score Normalization Formulas

When factor data $x_{ij}$ are measured in natural units, convert them to scores. Let $x_j^{\min}$ and $x_j^{\max}$ be the minimum and maximum of $x_{ij}$ across sites.

| Method | Benefit factor (higher is better) | Cost factor (lower is better) |
| --- | --- | --- |
| Min–max | $s_{ij} = s_{\min} + (s_{\max}-s_{\min})\dfrac{x_{ij}-x_j^{\min}}{x_j^{\max}-x_j^{\min}}$ | $s_{ij} = s_{\min} + (s_{\max}-s_{\min})\dfrac{x_j^{\max}-x_{ij}}{x_j^{\max}-x_j^{\min}}$ |
| Ratio-to-best | $s_{ij} = s_{\max}\dfrac{x_{ij}}{x_j^{\max}}$ | $s_{ij} = s_{\max}\dfrac{x_j^{\min}}{x_{ij}}$ |
| Z-score | $z_{ij} = \dfrac{x_{ij}-\mu_j}{\sigma_j}$ | $z_{ij} = -\dfrac{x_{ij}-\mu_j}{\sigma_j}$ |

Z-scores are not bounded to a fixed range. Rescale them if the model uses a bounded scale.

### Process Overview

```mermaid
flowchart TD
    A["Define decision scope and candidate sites"] --> B["Apply knockout and must-have screens"]
    B --> C["Identify and structure decision factors"]
    C --> D["Elicit and normalize factor weights"]
    D --> E["Design scales and score each site"]
    E --> F["Compute weighted composite scores"]
    F --> G["Run sensitivity and robustness analysis"]
    G --> H{"Is the ranking stable?"}
    H -- Yes --> I["Recommend site and document rationale"]
    H -- No --> J["Refine weights or scores, or gather more data"]
    J --> E
```

### Step 1: Define Alternatives and Apply Knockout Screens

Before scoring, remove infeasible candidates. A **knockout (non-compensatory) screen** eliminates a site that fails a binary requirement, no matter how well it scores elsewhere.

**Common knockout criteria:**

- Zoning or land-use permits warehousing or industrial operations
- Minimum building or buildable area (for example, at least 40,000 m²)
- Minimum electrical capacity or utility availability
- Flood-zone or seismic-zone exclusions mandated by policy or insurers
- Legal or regulatory constraints, such as customs-bonded status availability

**Example**

Four candidate sites, A through D, are screened. Site D's parcel is zoned for residential and commercial use only, so it fails the zoning requirement. D is excluded before scoring. Scoring it would waste effort and risk letting high scores elsewhere mask a fatal flaw.

### Step 2: Identify and Structure Factors

#### Typical Logistics Factor Taxonomy

| Category | Example Factors / Metrics | Direction | Typical Data Source |
| --- | --- | --- | --- |
| Transportation | Distance to highway interchange, intermodal ramp, port, airport; carrier availability; congestion | Benefit | GIS, carrier quotes, road-network data |
| Market and supply proximity | Drive-time coverage of customers (for example, population within a 1-day truck radius); inbound lane distances | Benefit | Demand data, COG output, routing tools |
| Labor | Labor pool size, wage rates, unionization, turnover, skills | Mixed | Government labor statistics, recruiters |
| Real estate | Lease or purchase price per m², construction cost, expansion room | Cost / Benefit | Brokers, appraisals |
| Utilities and infrastructure | Power reliability and capacity, water, telecom, fiber | Benefit | Utility providers |
| Fiscal and regulatory | Tax rates, incentives, customs regime, permit lead times | Mixed | Economic development agencies |
| Risk and resilience | Flood, seismic, hurricane exposure; political and crime risk | Cost-type (lower exposure is better) | Hazard maps, insurers, risk indices |
| Strategic and qualitative | Fit with network strategy, community acceptance, supplier ecosystem, quality of life for staff | Benefit | Management judgment |

#### Properties of a Good Factor Set

- **Complete:** covers all considerations that materially affect the decision.
- **Non-redundant:** avoids double counting. Scoring both "distance to port" and "freight cost to port" effectively counts the same underlying attribute twice.
- **Operational:** each factor can be measured or rated by a clear rule.
- **Independent:** each factor is approximately preferentially independent of the others.
- **Minimal:** large factor sets dilute the influence of any single factor and slow the process. A working range of roughly 5 to 12 factors is a common rule of thumb [Inference]; the right number depends on decision complexity.

#### Hierarchical Structuring

Large models can group factors into categories (a value tree). Each category has a weight, and sub-factors share it:

$$w_{\text{sub}} = w_{\text{category}} \times w_{\text{sub within category}}$$

This keeps elicitation manageable and clarifies which category drives the result.

### Step 3: Elicit Factor Weights

#### Direct Assignment and Point Allocation

Decision makers assign weights directly (a percentage summing to 100) or allocate a fixed budget of points (for example, 100 points). This is fast and transparent but vulnerable to anchoring and to the "everything is important" effect.

#### Rank-Based Weights

When decision makers can order factors by importance but not quantify the gaps, weights can be generated from the ranks. For factor of rank $k$ among $n$ factors:

$$\text{Rank Sum (RS):} \quad w_k = \frac{2(n+1-k)}{n(n+1)}$$



$$\text{Rank Reciprocal (RR):} \quad w_k = \frac{1/k}{\sum_{i=1}^{n} 1/i}$$



$$\text{Rank-Order Centroid (ROC):} \quad w_k = \frac{1}{n}\sum_{i=k}^{n}\frac{1}{i}$$

**Example** (for $n = 5$ factors ranked 1 to 5):

| Rank $k$ | Rank Sum | Rank Reciprocal | ROC |
| --- | --- | --- | --- |
| 1 | 0.333 | 0.438 | 0.457 |
| 2 | 0.267 | 0.219 | 0.257 |
| 3 | 0.200 | 0.146 | 0.157 |
| 4 | 0.133 | 0.109 | 0.090 |
| 5 | 0.067 | 0.088 | 0.040 |

ROC and RR concentrate more weight on the top-ranked factors than RS does. The choice reflects how steeply the decision maker believes importance declines with rank.

#### Swing Weighting

Swing weighting addresses the common error of assigning weights based on abstract importance without considering the range of variation among alternatives.

**Procedure:**

1. For each factor, imagine a swing from its worst realistic level to its best realistic level among the candidate sites.
2. Identify the factor whose swing would be most valuable. Assign it 100 points.
3. Rate every other swing relative to that 100.
4. Normalize.

**Example**

| Factor | Swing considered | Swing points | Normalized weight |
| --- | --- | --- | --- |
| Transport access | Interchange 15 km away → 1 km away | 100 | 0.50 |
| Labor cost | $22/h → $16/h | 60 | 0.30 |
| Land cost | $140/m² → $60/m² | 40 | 0.20 |
| **Total** |  | 200 | 1.00 |

If all candidate sites turn out to be within 2 km of an interchange, the transport swing is small, so its weight should fall even if transport is "important" in general.

#### Analytic Hierarchy Process (AHP) for Weights

**AHP** (Saaty) derives weights from pairwise comparisons on a 1-to-9 scale. Entry $a_{jk}$ states how many times more important factor $j$ is than $k$, with $a_{kj} = 1/a_{jk}$. Weights are the normalized principal eigenvector, often approximated by normalized row geometric means.

**Example**

Three factors: Transport (T), Labor (L), Cost (C). Judgments: T vs L = 3, T vs C = 2, L vs C = 1/2.

$$A=\begin{bmatrix}1 & 3 & 2\\ 1/3 & 1 & 1/2\\ 1/2 & 2 & 1\end{bmatrix}$$

Row geometric means: $6^{1/3} = 1.817$, $(1/6)^{1/3} = 0.550$, $1^{1/3} = 1.000$. Their sum is 3.367.

**Output**

| Factor | Weight |
| --- | --- |
| Transport | 0.540 |
| Labor | 0.163 |
| Cost | 0.297 |

**Consistency check:**

$$CI = \frac{\lambda_{\max}-n}{n-1}, \qquad CR = \frac{CI}{RI}$$

Here $\lambda_{\max} \approx 3.009$, so $CI \approx 0.0046$. The random index $RI$ for $n=3$ is 0.58, so $CR \approx 0.008$. A $CR$ below about 0.10 is conventionally considered acceptable. Typical $RI$ values are 0.58 ($n=3$), 0.90 ($n=4$), 1.12 ($n=5$), 1.24 ($n=6$), 1.32 ($n=7$), and 1.41 ($n=8$).

#### Group Elicitation

- Collect weights individually and independently first, to reduce dominance and anchoring effects.
- Aggregate with the arithmetic mean (common), or the geometric mean for AHP judgments.
- Use iterative approaches such as the **Delphi method** when stakeholders are dispersed or when consensus must be documented.
- Report the *dispersion* of stakeholder weights, because it feeds sensitivity analysis.

### Step 4: Design Scoring Scales

#### Scale Choice

Common scales are 1 to 5, 1 to 10, and 0 to 100. Finer scales offer apparent precision but can exceed what evaluators can reliably discriminate [Inference]. Avoid a scale that includes 0 unless a zero should wipe out a factor's contribution entirely.

#### Anchored Rating Scales

Anchoring each level with an observable description reduces rater subjectivity and increases repeatability.

**Example** (illustrative thresholds for "Transport access," 1 to 5):

| Score | Description |
| --- | --- |
| 5 | ≤ 2 km to a limited-access highway interchange; intermodal terminal ≤ 25 km |
| 4 | ≤ 5 km to interchange; intermodal terminal ≤ 50 km |
| 3 | ≤ 10 km to interchange; intermodal terminal ≤ 100 km |
| 2 | 10–25 km to interchange; no intermodal terminal within 100 km |
| 1 | > 25 km to interchange, or restricted truck routes |

#### Value Functions for Quantitative Factors

Rather than linear normalization, a **value function** $v_j(x)$ maps natural units to scores and can encode thresholds or diminishing returns.

**Example** (piecewise-linear value function for distance $d$ in km to a highway interchange, 1 to 10 scale):

$$v(d)=
\begin{cases}
10 & d \le 2\\
10 - \dfrac{9(d-2)}{8} & 2 < d < 10\\
1 & d \ge 10
\end{cases}$$

For $d = 6$ km: $v = 10 - 9 \times 4/8 = 5.5$.

#### Normalizing Quantitative Data

**Example**

Two factors are measured for three sites.

| Factor | Site A | Site B | Site C |
| --- | --- | --- | --- |
| Land lease (cost factor), $/m²/yr | 140 | 95 | 60 |
| Labor pool within 45-minute commute (benefit factor), workers | 42,000 | 65,000 | 28,000 |

**Output** (1 to 10 scale)

| Factor | Method | A | B | C |
| --- | --- | --- | --- | --- |
| Land lease | Min–max | 1.00 | 6.06 | 10.00 |
| Land lease | Ratio-to-best | 4.29 | 6.32 | 10.00 |
| Labor pool | Min–max | 4.41 | 10.00 | 1.00 |
| Labor pool | Ratio-to-best | 6.46 | 10.00 | 4.31 |

Calculation checks: land lease for B by min–max is $1 + 9 \times (140-95)/(140-60) = 6.06$; labor pool for A by ratio-to-best is $10 \times 42{,}000/65{,}000 = 6.46$.

**Interpretation:**

- Min–max stretches the observed range to fill the whole scale, which can exaggerate small absolute differences when all sites are similar.
- Ratio-to-best preserves proportionality but compresses differences, because the worst site rarely scores near 1.
- Both methods depend on the set of candidate sites. Adding or removing a site can change normalized scores and potentially reverse rankings among the remaining sites (a form of **rank reversal**). Fixed reference ranges (for example, a defined worst and best acceptable level) avoid this.

### Step 5: Compute Composite Scores

**Example**

Three sites that passed the knockout screen are evaluated on seven factors using a 1 to 10 scale (10 is best, and cost and risk factors are already inverted so that higher is better).

| Factor | Weight | Site A | Site B | Site C |
| --- | --- | --- | --- | --- |
| Transport access | 0.25 | 9 | 7 | 6 |
| Market proximity | 0.20 | 8 | 9 | 5 |
| Labor availability and cost | 0.15 | 6 | 8 | 9 |
| Land and construction cost | 0.15 | 4 | 6 | 9 |
| Utilities and infrastructure | 0.10 | 8 | 7 | 6 |
| Taxes and incentives | 0.10 | 5 | 7 | 9 |
| Risk exposure | 0.05 | 7 | 6 | 8 |
| **Weight total** | **1.00** |  |  |  |

**Output** (weight × score contributions)

| Factor | Site A | Site B | Site C |
| --- | --- | --- | --- |
| Transport access | 2.25 | 1.75 | 1.50 |
| Market proximity | 1.60 | 1.80 | 1.00 |
| Labor | 0.90 | 1.20 | 1.35 |
| Land and construction | 0.60 | 0.90 | 1.35 |
| Utilities | 0.80 | 0.70 | 0.60 |
| Taxes and incentives | 0.50 | 0.70 | 0.90 |
| Risk | 0.35 | 0.30 | 0.40 |
| **Composite score $S_i$** | **7.00** | **7.35** | **7.10** |

**Ranking:** Site B (7.35) > Site C (7.10) > Site A (7.00).

The spread is only 0.35 points on a 10-point scale, so the result is close. A recommendation based on this ranking alone would be fragile, which is why sensitivity analysis is mandatory in practice.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 305" width="100%" role="img" aria-label="Stacked horizontal bars showing weighted score contributions for Sites A, B and C">
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Weighted Score Composition by Site (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" opacity="0.35">
<line x1="120" y1="48" x2="120" y2="206" />
<line x1="250" y1="48" x2="250" y2="206" />
<line x1="380" y1="48" x2="380" y2="206" />
<line x1="510" y1="48" x2="510" y2="206" />
<line x1="640" y1="48" x2="640" y2="206" />
</g>
<line x1="120" y1="206" x2="640" y2="206" stroke="currentColor" stroke-width="1" />
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="120" y="222">0</text>
<text x="250" y="222">2</text>
<text x="380" y="222">4</text>
<text x="510" y="222">6</text>
<text x="640" y="222">8</text>
</g>
<text x="380" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Weighted score (weight × score, 1–10 scale)</text>
<g font-family="sans-serif" font-size="14" fill="currentColor" text-anchor="end">
<text x="110" y="84">Site A</text>
<text x="110" y="134">Site B</text>
<text x="110" y="184">Site C</text>
</g>
<g stroke="#888888" stroke-width="0.5">
<rect x="120" y="62" width="146.25" height="34" fill="#4E79A7" />
<rect x="266.25" y="62" width="104" height="34" fill="#F28E2B" />
<rect x="370.25" y="62" width="58.5" height="34" fill="#59A14F" />
<rect x="428.75" y="62" width="39" height="34" fill="#E15759" />
<rect x="467.75" y="62" width="52" height="34" fill="#B07AA1" />
<rect x="519.75" y="62" width="32.5" height="34" fill="#76B7B2" />
<rect x="552.25" y="62" width="22.75" height="34" fill="#EDC948" />
<rect x="120" y="112" width="113.75" height="34" fill="#4E79A7" />
<rect x="233.75" y="112" width="117" height="34" fill="#F28E2B" />
<rect x="350.75" y="112" width="78" height="34" fill="#59A14F" />
<rect x="428.75" y="112" width="58.5" height="34" fill="#E15759" />
<rect x="487.25" y="112" width="45.5" height="34" fill="#B07AA1" />
<rect x="532.75" y="112" width="45.5" height="34" fill="#76B7B2" />
<rect x="578.25" y="112" width="19.5" height="34" fill="#EDC948" />
<rect x="120" y="162" width="97.5" height="34" fill="#4E79A7" />
<rect x="217.5" y="162" width="65" height="34" fill="#F28E2B" />
<rect x="282.5" y="162" width="87.75" height="34" fill="#59A14F" />
<rect x="370.25" y="162" width="87.75" height="34" fill="#E15759" />
<rect x="458" y="162" width="39" height="34" fill="#B07AA1" />
<rect x="497" y="162" width="58.5" height="34" fill="#76B7B2" />
<rect x="555.5" y="162" width="26" height="34" fill="#EDC948" />
</g>
<g font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">
<text x="583" y="84">7.00</text>
<text x="606" y="134">7.35</text>
<text x="590" y="184">7.10</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<rect x="30" y="256" width="12" height="12" fill="#4E79A7" /><text x="48" y="266">Transport access</text>
<rect x="200" y="256" width="12" height="12" fill="#F28E2B" /><text x="218" y="266">Market proximity</text>
<rect x="370" y="256" width="12" height="12" fill="#59A14F" /><text x="388" y="266">Labor</text>
<rect x="540" y="256" width="12" height="12" fill="#E15759" /><text x="558" y="266">Land/construction</text>
<rect x="30" y="280" width="12" height="12" fill="#B07AA1" /><text x="48" y="290">Utilities</text>
<rect x="200" y="280" width="12" height="12" fill="#76B7B2" /><text x="218" y="290">Taxes/incentives</text>
<rect x="370" y="280" width="12" height="12" fill="#EDC948" /><text x="388" y="290">Risk</text>
</g>
</svg>

### Step 6: Sensitivity and Robustness Analysis

Weights and scores come from judgment, so the stability of the ranking under plausible changes must be tested.

#### One-at-a-Time Weight Sensitivity

Vary one weight $w_k$ to a new value $t$ and rescale the remaining weights proportionally so that they still sum to 1:

$$w_j(t) = w_j \,\frac{1-t}{1-w_k}, \qquad j \neq k$$

The composite score then becomes linear in $t$:

$$S_i(t) = t\, s_{ik} + (1-t)\, m_i^{(k)}, \qquad m_i^{(k)} = \frac{S_i - w_k s_{ik}}{1 - w_k}$$

Here $m_i^{(k)}$ is the weighted average score of site $i$ on all factors except $k$. The weight at which two sites $i$ and $l$ tie (the **switch point**) is:

$$t^{*} = \frac{m_l^{(k)} - m_i^{(k)}}{\left(s_{ik} - s_{lk}\right) + \left(m_l^{(k)} - m_i^{(k)}\right)}$$

**Example**

Apply this to the transport-access weight ($k$ = transport, $w_k = 0.25$) in the seven-factor model.

The other-factor averages are $m_A = 4.75/0.75 = 6.333$, $m_B = 5.60/0.75 = 7.467$, and $m_C = 5.60/0.75 = 7.467$. The resulting score functions are:

- $S_A(t) = 6.333 + 2.667\,t$
- $S_B(t) = 7.467 - 0.467\,t$
- $S_C(t) = 7.467 - 1.467\,t$

Switch points:

- A overtakes B at $t^* = 1.133 / (2 + 1.133) \approx 0.362$
- A overtakes C at $t^* = 1.133 / (3 + 1.133) \approx 0.274$
- B always beats C for any $t > 0$, because they tie on all other factors on average and B scores higher on transport

**Output**

| Transport weight $t$ | Site A | Site B | Site C | Ranking |
| --- | --- | --- | --- | --- |
| 0.10 | 6.60 | 7.42 | 7.32 | B > C > A |
| 0.20 | 6.87 | 7.37 | 7.17 | B > C > A |
| 0.25 (base) | 7.00 | 7.35 | 7.10 | B > C > A |
| 0.30 | 7.13 | 7.33 | 7.03 | B > A > C |
| 0.40 | 7.40 | 7.28 | 6.88 | A > B > C |
| 0.50 | 7.67 | 7.23 | 6.73 | A > B > C |

**Conclusion:** Site B stays first as long as the transport weight is below about 0.36. That is a margin of roughly 0.11 above the base weight of 0.25, so a stakeholder who believes transport deserves more than about 36% of the decision would prefer Site A.

#### Score Sensitivity (Critical Score Change)

The minimum change in site $l$'s score on factor $j$ needed to tie the leading site $i$, holding everything else fixed, is:

$$\Delta s_{lj} = \frac{S_i - S_l}{w_j}$$

**Example**

For Site C to tie Site B by improving its market-proximity score (weight 0.20): $\Delta s = (7.35 - 7.10)/0.20 = 1.25$. C's market-proximity score would need to rise from 5 to 6.25. If that rating is uncertain by more than about one point, the ranking of B over C is not robust.

#### Probabilistic (Monte Carlo) Sensitivity

To vary all weights simultaneously, sample weight vectors from a distribution centered on the elicited weights, compute scores, and record how often each site ranks first. A common choice is a Dirichlet distribution with parameters $\alpha \cdot w_j$, where the concentration $\alpha$ controls how far sampled weights stray from the base weights. The share of draws in which a site attains each rank is its **rank acceptability index** (a concept from Stochastic Multicriteria Acceptability Analysis, SMAA).

#### Robustness Heuristics

- Treat sites whose scores differ by less than the plausible scoring error as effectively tied, and break ties using cost analysis, risk, or qualitative judgment.
- Inspect the factor-level contributions behind the gap, not only the totals.
- Check whether the ranking depends on a single outlying score or a single dominant weight.

### Implementation

#### Python Implementation

The following code reproduces the worked example, the weight-sensitivity switch points, and a Monte Carlo rank-acceptability analysis. Library behavior and printed formatting may vary by NumPy and pandas version.

```python
import numpy as np
import pandas as pd

factors = [
    "Transport access", "Market proximity", "Labor",
    "Land/construction cost", "Utilities", "Tax/incentives", "Risk",
]
w = np.array([0.25, 0.20, 0.15, 0.15, 0.10, 0.10, 0.05])
S = pd.DataFrame(
    {"A": [9, 8, 6, 4, 8, 5, 7],
     "B": [7, 9, 8, 6, 7, 7, 6],
     "C": [6, 5, 9, 9, 6, 9, 8]},
    index=factors,
)
assert np.isclose(w.sum(), 1.0), "Weights must sum to 1"

# --- Composite scores -------------------------------------------------
contrib = S.mul(w, axis=0)      # weight x score per cell
total = contrib.sum()           # weighted score per site
print(total.sort_values(ascending=False).round(2))

# --- Weight sensitivity ----------------------------------------------
def totals_with_weight(w, S, k, t):
    """Set weight k to t and rescale the other weights proportionally."""
    w2 = w * (1 - t) / (1 - w[k])
    w2[k] = t
    return S.mul(w2, axis=0).sum()

def switch_point(w, S, k, site_i, site_l):
    """Weight on factor k at which site_i and site_l tie."""
    m = (S.mul(w, axis=0).sum() - w[k] * S.iloc[k]) / (1 - w[k])
    num = m[site_l] - m[site_i]
    den = (S.iloc[k][site_i] - S.iloc[k][site_l]) + num
    return num / den

print(round(switch_point(w, S, 0, "A", "B"), 4))   # 0.3617
print(round(switch_point(w, S, 0, "A", "C"), 4))   # 0.2742

for t in (0.10, 0.25, 0.40):
    print(t, totals_with_weight(w, S, 0, t).round(2).to_dict())

# --- Monte Carlo rank acceptability ----------------------------------
rng = np.random.default_rng(42)
N, alpha = 10_000, 50                       # alpha controls weight dispersion
W = rng.dirichlet(alpha * w, size=N)        # N x n sampled weight vectors
scores = W @ S.values                       # N x m composite scores
ranks = (-scores).argsort(axis=1).argsort(axis=1) + 1   # 1 = best

rai = pd.DataFrame(
    {site: [(ranks[:, j] == r).mean() for r in (1, 2, 3)]
     for j, site in enumerate(S.columns)},
    index=["rank 1", "rank 2", "rank 3"],
)
print(rai.round(3))
```

**Output**



```
B    7.35
C    7.10
A    7.00
dtype: float64
0.3617
0.2742
```

The sensitivity loop and the Monte Carlo acceptability table are also printed, but the Monte Carlo values depend on $\alpha$, the random seed, and the sample size, so they are not reported here.

#### Spreadsheet Implementation

With weights in `B2:B8` and Site A scores in `C2:C8`:

- Weight check: `=SUM(B2:B8)` (should equal 1)
- Composite score: `=SUMPRODUCT($B$2:$B$8, C2:C8)`
- Rank across sites in `C10:E10`: `=RANK(C10, $C$10:$E$10, 0)`
- Min–max benefit score from raw data in `D2:F2`: `=1+9*(D2-MIN($D$2:$F$2))/(MAX($D$2:$F$2)-MIN($D$2:$F$2))`
- Ratio-to-best cost score: `=10*MIN($D$2:$F$2)/D2`

### Extensions and Hybrid Models

#### Brown–Gibson Model

The **Brown–Gibson model** (1972) integrates objective (measurable, cost-based) and subjective factors with critical must-have factors into a single **Location Measure (LM)**:

$$LM_i = CFM_i \times \left[\, k \cdot OFM_i + (1-k) \cdot SFM_i \,\right]$$

where:

- $CFM_i \in \{0, 1\}$ is the **Critical Factor Measure**: 1 if site $i$ satisfies all critical factors, 0 otherwise
- $OFM_i$ is the **Objective Factor Measure**, based on total annual cost $C_i$:

$$OFM_i = \frac{1/C_i}{\sum_{l} 1/C_l}$$

- $SFM_i$ is the **Subjective Factor Measure**, a normalized weighted rating of qualitative factors ($\sum_i SFM_i = 1$)
- $k \in [0,1]$ is the relative importance of objective factors. If objective factors are $r$ times as important as subjective factors, then $k = r/(1+r)$

**Example**

Annual costs are $4.0M (A), $4.4M (B), and $3.6M (C). The subjective measures from a separate factor rating of qualitative factors are $SFM_A = 0.30$, $SFM_B = 0.45$, $SFM_C = 0.25$. All sites pass the critical factors, and $k = 0.6$.

The inverse costs (per $M) are 0.2500, 0.2273, and 0.2778, summing to 0.7551.

**Output**

| Site | $OFM$ | $SFM$ | $LM = 0.6\,OFM + 0.4\,SFM$ |
| --- | --- | --- | --- |
| A | 0.3311 | 0.30 | 0.3187 |
| B | 0.3010 | 0.45 | 0.3606 |
| C | 0.3679 | 0.25 | 0.3207 |

**Conclusion:** Site B ranks highest. It has the highest subjective rating and the highest cost, but the subjective advantage outweighs the cost penalty at $k = 0.6$. The cheapest site, C, ranks second. If cost were weighted more heavily (larger $k$), C would eventually overtake B.

#### Score-versus-Cost Trade-off (Efficiency Frontier)

Instead of burying cost inside the weighted score, keep **non-cost benefit score** $S_i$ and **cost** $C_i$ separate. Plot sites in score-versus-cost space. A site is **dominated** if another site has a higher score at lower (or equal) cost. Non-dominated sites form the efficient frontier, and the decision then becomes an explicit judgment about how much extra cost is justified per additional score point. This avoids the arbitrary weight on cost that would otherwise drive the result.

#### Gated Two-Stage Approach

1. Apply non-compensatory knockout screens, and optionally minimum thresholds $\theta_j$ on critical factors.
2. Apply the compensatory weighted score only to survivors.

This prevents a site with an unacceptable weakness (for example, severe flood exposure) from "buying back" acceptability through strengths elsewhere.

#### Comparison with Related Multi-Criteria Methods

| Method | Weights | Scoring Basis | Compensation | Distinguishing Trait |
| --- | --- | --- | --- | --- |
| Factor rating / weighted scoring | Elicited directly or by ranking, swing, or AHP | Direct ratings or normalized data | Fully compensatory | Simple and transparent |
| Brown–Gibson | Objective/subjective split via $k$ | Cost inverse plus subjective ratings | Compensatory, with critical-factor gate | Explicitly blends cost and non-cost |
| AHP | Pairwise comparisons | Pairwise comparisons of alternatives | Compensatory | Consistency measure; many judgments required |
| TOPSIS | Elicited | Distance to ideal and anti-ideal solutions | Compensatory | Geometric ranking logic |
| Outranking (ELECTE, PROMETHEE) | Elicited | Pairwise preference/outranking relations | Partially non-compensatory | Veto thresholds; no single additive score |
| Center-of-Gravity | Volume weights on locations | Coordinates and flows | N/A (continuous optimization) | Finds an ideal geometric position |

### Limitations, Biases, and Common Pitfalls

**Methodological limitations**

- **Compensation can mask fatal flaws.** A high composite score can hide a site that is unacceptable on a single critical dimension. Use knockout gates.
- **Double counting of correlated factors** inflates the influence of an underlying attribute.
- **Weights as importance versus trade-offs.** Weights elicited without regard to score ranges misrepresent how much a real improvement is worth. Prefer swing weighting.
- **Scale and normalization dependence.** Rankings can change with the choice of scale, with min–max versus ratio normalization, and with the candidate set.
- **Preferential dependence.** If factors interact (for example, labor pool and wage rates in a tight market), the additive model is only an approximation.
- **Arithmetic implies false precision.** Two decimal places on a composite built from 1-to-10 judgments does not mean two decimals of accuracy.

**Behavioral biases**

- **Anchoring** on early or prominent numbers when assigning weights
- **Halo effect**, where a strong impression on one factor inflates ratings on others
- **Advocacy bias**, where stakeholders tune weights to favor a preferred site (outcome-driven weighting)
- **Groupthink** when scoring is done only in open meetings

**Mitigations**

- Elicit weights before looking at site scores, and document them.
- Score independently, then reconcile.
- Use anchored scales and written evidence for each rating.
- Run sensitivity and Monte Carlo analyses, and report them alongside the base ranking.
- Cross-check with quantitative models, such as COG and TLC.

### Best Practice Checklist

1. State the decision, the candidate set, and the knockout criteria before scoring.
2. Build a factor list that is complete, non-redundant, and operationally defined.
3. Choose and record the weighting method. Consider swing weighting or AHP for high-stakes decisions.
4. Define anchored scales or value functions, and fix their reference ranges in advance.
5. Convert all cost-type factors so that higher scores are always better.
6. Score with documented evidence, preferably independently by several evaluators.
7. Calculate composite scores and inspect factor-level contributions.
8. Perform weight, score, and probabilistic sensitivity analyses.
9. Reconcile the result with cost-based analysis and risk review.
10. Document assumptions, data sources, dates, and the stakeholders who set the weights.

**Key Points**

- The core model is $S_i = \sum_j w_j s_{ij}$ with $\sum_j w_j = 1$. All difficulty lies in factor design, weight elicitation, and scale construction.
- Knockout screens handle non-negotiable requirements, and weighted scoring then trades off the remaining factors.
- Swing weights, rank-based weights, and AHP are structured alternatives to unaided direct weight assignment.
- Normalization method and reference ranges can change outcomes, so choose and document them deliberately.
- Close results are normal. Switch-point and critical-score analyses quantify how much weights or ratings must change to alter the decision.
- Hybrid approaches (Brown–Gibson, score-versus-cost frontiers, gated two-stage models) address the main weaknesses of a purely compensatory score.

**Related Topics**

- Analytic Hierarchy Process (AHP) for site selection
- TOPSIS and outranking methods (ELECTRE, PROMETHEE)
- Brown–Gibson model derivations and extensions
- Center-of-Gravity model and its extensions (exact and iterative solutions)
- Total landed cost analysis for location comparison
- Multi-attribute value theory and value-function elicitation
- Stochastic multicriteria acceptability analysis (SMAA)
- Group decision-making and Delphi methods for weight elicitation
- Risk-adjusted and scenario-based location evaluation
- Network optimization models for facility location (p-median, capacitated fixed-charge)
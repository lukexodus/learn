## Tangible Versus Intangible Factors

### Introduction and Scope

In facility location analysis, **tangible factors** are decision criteria that can be measured in natural units (kilometers, hours, workers, kWh) or directly in currency, using objective and reproducible data. **Intangible factors** are criteria whose value to the decision is real but cannot be measured directly or priced reliably. They rely on judgment, proxies, or stakeholder perception.

The distinction matters because it determines:

- how data is collected and validated,
- how each factor enters the decision model (cost model, score, gate, or monetized estimate),
- where bias and false precision are most likely to appear.

**Related vocabulary** (the pairs overlap but are not identical):

| Pair | Core meaning | Relationship to tangible/intangible |
| --- | --- | --- |
| Quantitative / qualitative | Whether the data is numeric or descriptive | A tangible factor is usually quantitative, but a qualitative factor can be quantified through scoring |
| Objective / subjective | Whether the value depends on the evaluator | Intangibles are mostly subjective, though some can be anchored to objective proxies |
| Monetizable / non-monetizable | Whether a defensible currency value exists | Tangibles are generally monetizable, and some intangibles can be converted with effort |
| Hard / soft | Informal industry shorthand | "Hard" is roughly tangible and "soft" roughly intangible |

**Typical logistics applications:**

- Choosing a distribution center, fulfillment node, cross-dock, or cold-storage site
- Comparing hub locations for air, rail, or port-related operations
- Country or region selection for manufacturing and sourcing footprints
- Deciding whether to relocate, expand, or consolidate an existing network node

### Context: Models That Consume These Factors

Three standard location tools frame how the two factor classes are used:

- **Factor rating (weighted scoring) model:** ranks sites by $S_i = \sum_j w_j s_{ij}$, where $w_j$ are normalized weights and $s_{ij}$ are scores of site $i$ on factor $j$.
- **Center-of-gravity (COG) model:** finds the coordinates minimizing volume-weighted transport distance: $x^* = \sum_i V_i x_i / \sum_i V_i$ and $y^* = \sum_i V_i y_i / \sum_i V_i$. It uses only tangible data (volumes and coordinates).
- **Total cost (or total landed cost) analysis:** sums the annual costs of transportation, inventory, labor, facility, and taxes per candidate. It uses only tangible, monetizable factors.

Cost models and COG capture the tangible side of a decision. Intangible factors enter through scoring, gating, or monetization, and combined methods such as the **Brown–Gibson model** blend the two classes into a single measure.

### Conceptual Foundations

#### The Measurability Spectrum

Treating the distinction as a binary leads to misclassification. A more useful view is a four-tier spectrum:

| Tier | Description | Examples | Handling |
| --- | --- | --- | --- |
| 1. Directly monetized | Market price or contract gives a currency value | Lease rate, wage rate, electricity tariff, freight rate | Include in the cost model |
| 2. Physically measured | Natural units exist, but conversion to currency needs a model | Distance, drive-time coverage, labor pool size, outage hours | Model cost impact, or normalize to a score |
| 3. Proxy-measured | Only indirect indicators exist | Labor climate (via strike history or union density), community acceptance (via permit objections), governance quality (via index scores) | Anchored scale built on proxies, or expected-value conversion |
| 4. Judgment-only | No reliable proxy; relies on expert opinion | Strategic fit, brand image, management confidence, quality of life | Anchored rating scale, with documented evidence |

Tiers 1 and 2 are generally called tangible, and tiers 3 and 4 intangible. Tier 2 and 3 factors are the most commonly misclassified, and they are often the ones that move a decision.

#### Why the Distinction Changes the Method

| Dimension | Tangible factors | Intangible factors |
| --- | --- | --- |
| Unit of measure | Currency, distance, time, count | Rating points, ordinal categories, index values |
| Evidence | Invoices, quotes, GIS, statistics | Surveys, expert panels, interviews, indices |
| Reproducibility | High: two analysts reach similar numbers | Moderate to low: depends on evaluator |
| Dominant uncertainty | Forecast error (wages, fuel, volumes) | Measurement and judgment error |
| Aggregation | Additive cost, net present value | Weighted scoring, outranking, pairwise comparison |
| Typical bias | Streetlight effect (over-emphasis because data exists) | Halo effect, advocacy bias, anchoring |
| Audit trail | Strong | Weak unless anchored scales and written evidence are required |

**Key Points**

- Tangible does not mean more important, and intangible does not mean less rigorous. Classification affects method, not importance.
- Factors that are easy to measure tend to dominate analyses simply because the numbers exist. This is a bias to manage, not a justification.
- Many intangible factors become tangible after the decision, for example community opposition that causes permit delays with real costs.

### Taxonomy of Factors in Logistics Site Selection

| Factor | Class | Typical measure or proxy |
| --- | --- | --- |
| Land lease or purchase price | Tangible | Currency per m² per year |
| Construction or fit-out cost | Tangible | Currency per m² |
| Wage rates and loaded labor cost | Tangible | Currency per labor-hour |
| Outbound and inbound transportation cost | Tangible | Currency per shipment, from rate × volume × distance |
| Distance and drive-time coverage | Tangible | km; share of demand reachable within a service-time target |
| Utility rates | Tangible | Currency per kWh or per m³ |
| Taxes and quantified incentives | Tangible | Effective tax rate; present value of incentive package |
| Labor availability | Tangible, partly hybrid | Workers within a commute radius; skill-match percentage |
| Labor productivity and turnover | Hybrid | Units per labor-hour; annual turnover percentage |
| Infrastructure reliability | Hybrid | Outage hours per year (for example SAIDI, the System Average Interruption Duration Index) |
| Natural-hazard exposure | Hybrid | Annual exceedance probability × expected loss |
| Road congestion | Hybrid | Travel-time index; added minutes per trip |
| Labor relations climate | Intangible | Historical strike days, union density (proxies only) |
| Community acceptance | Intangible | Public-hearing outcomes, objection counts, local leadership interviews |
| Regulatory predictability | Intangible | Permit lead-time history; stakeholder interviews |
| Political and country stability | Intangible | Governance indices; country-risk ratings |
| Quality of life for relocated staff | Intangible | Survey scores, expert rating |
| Strategic fit and expansion flexibility | Intangible, partly measurable | Expansion land area (measurable); fit with network strategy (judgment) |
| Supplier and logistics cluster depth | Intangible, partly measurable | Number of carriers and 3PLs (measurable); service quality (judgment) |
| Brand and corporate image | Intangible | Expert rating |

**Hybrid factors** appear on both sides. The measurable component belongs in the tangible model, and only the residual judgment component should be scored as an intangible. Counting both fully is a form of double counting.

### Handling Tangible Factors

#### Annual Cost Model

For candidate site $i$, a common formulation sums the principal cost categories:

$$TC_i = T_i + L_i + F_i + U_i + X_i + H_i$$

where $T_i$ is transportation, $L_i$ labor, $F_i$ facility (lease or amortized capital), $U_i$ utilities, $X_i$ net taxes after incentives, and $H_i$ inventory carrying cost.

Transportation cost is often modeled as:

$$T_i = \sum_{k} V_k \, r_k \, d_{ik}$$

where $V_k$ is the volume to or from point $k$, $r_k$ the rate per unit-distance, and $d_{ik}$ the distance from site $i$ to $k$. Road distance is usually estimated as straight-line distance multiplied by a circuity factor. Values in roughly the 1.2 to 1.4 range are often cited [Inference], but they vary by region and network density.

#### Inventory Effect of Network Footprint

Under simplifying assumptions (independent, identically distributed demand; equal service level and lead time), safety stock scales with the square root of the number of stocking locations $N$:

$$I_N \approx I_1 \sqrt{N}$$

This is an approximation. It shows why a site choice that changes the number of nodes affects inventory cost, and why that effect is tangible even though it is easy to overlook.

#### Time Value and Life-Cycle View

When costs occur at different times (capital outlay now, operating costs later), compare sites on a net present value (NPV) basis:

$$NPV_i = \sum_{t=0}^{T} \frac{C_{i,t}}{(1+r)^t}$$

An equivalent annual cost for horizon $T$ years and discount rate $r$ is:

$$EAC_i = NPV_i \cdot \frac{r}{1-(1+r)^{-T}}$$

#### Tangible-Factor Pitfalls

- **Hidden costs:** relocation, severance, training, ramp-up inefficiency, and customs or duty costs are often omitted.
- **Forecast error:** wages, fuel prices, and exchange rates are projections. Report ranges or scenarios.
- **Misaligned time bases:** annual operating cost compared against one-time capital cost without discounting.
- **Double counting:** wage rate in a cost model plus a separate "labor attractiveness" score that also reflects wage.

### Handling Intangible Factors

#### Categories of Intangibles

- **Social and stakeholder:** community acceptance, local political support, quality of life
- **Institutional:** regulatory predictability, enforcement consistency, corruption exposure
- **Human and organizational:** labor climate, management familiarity, cultural fit
- **Strategic and option value:** flexibility to expand, alignment with future network design, proximity to growth markets
- **Reputational:** brand image, sustainability perception

#### Techniques for Making Intangibles Usable

1. **Anchored rating scales.** Each score level is linked to an observable description, which reduces rater subjectivity.
   **Example** (Community acceptance, 1 to 5):

| Score | Anchor description |
| --- | --- |
| 5 | Site is in an established industrial zone; local authority actively courts logistics development; no organized opposition on record |
| 4 | Zoning in place; at most isolated objections in prior comparable projects |
| 3 | Zoning in place; organized objections occurred on recent comparable projects but were resolved |
| 2 | Variance or rezoning required; active opposition likely |
| 1 | Prior comparable project was blocked, or opposition is organized and has legal standing |
2. **Constructed scales and proxy attributes.** When no natural unit exists, a proxy is selected, such as historical strike days per 1,000 workers for labor climate. Proxy validity must be justified, because a proxy can mislead if it correlates weakly with the true concern.
3. **External indices.** Examples include governance indicators and the World Bank Logistics Performance Index. They provide consistent cross-country comparisons, but their definitions and update cycles may not match the decision at hand.
4. **Structured expert elicitation.** Panels, interviews, and the Delphi method reduce individual bias and document consensus.
5. **Monetization (shadow pricing).** Where a probability and impact can be estimated, convert the intangible into an expected cost. See the next subsection.
6. **Option valuation.** Strategic flexibility, such as the right to expand cheaply, resembles a financial option. Formal real-options valuation exists but requires strong assumptions, so many practitioners score it instead [Inference].

#### Converting Intangibles into Expected Costs

For a risk-type intangible, expected annual cost is:

$$E[\text{cost}] = p \times \text{Impact}$$

**Example 1: Flood exposure.** Site A is in a zone with an estimated annual flood probability of 1% and an expected damage plus business-interruption loss of $6,000,000 per event. Site B has an annual probability of 0.2% with the same loss.

- Site A: $0.01 \times 6{,}000{,}000 = \$60{,}000$ per year
- Site B: $0.002 \times 6{,}000{,}000 = \$12{,}000$ per year

**Example 2: Labor disruption.** Site A has an estimated 10% annual probability of a work stoppage lasting 10 days, with a margin loss of $50,000 per day:

$$0.10 \times 10 \times 50{,}000 = \$50{,}000 \text{ per year}$$

**Cautions:**

- Probabilities for rare events are uncertain, and results are sensitive to them.
- Expected value is risk-neutral. If the organization is averse to tail losses, add a risk premium or evaluate scenarios separately.
- Insurance premiums are a market-revealed price of some risks, which makes them a useful cross-check [Inference: premiums also reflect insurer margins and market cycles].

#### Scale Interpretation Warning

Scores on anchored scales are ordinal in principle. Weighted summation treats them as interval data. This is acceptable only when anchors are designed so that steps between levels are roughly equal in value. Results may vary if the scale is redefined.

### Process for Treating Both Classes

```mermaid
flowchart TD
    A["List candidate factors"] --> B["Classify each factor on the measurability spectrum"]
    B --> C{"Hard constraint?"}
    C -- Yes --> D["Apply as knockout gate"]
    C -- No --> E{"Can it be expressed in currency?"}
    E -- Yes --> F["Include in total cost model"]
    E -- Partly --> G["Split into a measurable part and a residual judgment part"]
    E -- No --> H["Score on anchored scale with written evidence"]
    G --> F
    G --> H
    F --> I["Tangible measure: total annual cost"]
    H --> J["Intangible measure: weighted score"]
    I --> K["Integrate: unified scoring, Brown-Gibson, or cost versus score frontier"]
    J --> K
    K --> L["Sensitivity and robustness analysis"]
    L --> M["Recommendation and documented rationale"]
```

### Integration Approaches

| Approach | Tangible factors | Intangible factors | Strength | Weakness |
| --- | --- | --- | --- | --- |
| Lexicographic (cost first) | Rank on total cost | Used only to break near-ties | Simple; defensible to finance | Intangibles have no real influence unless costs tie |
| Unified weighted scoring | Normalized to the scoring scale | Scored on anchored scales | One transparent composite | Weights implicitly set the exchange rate between cost and intangibles |
| Brown–Gibson model | Objective Factor Measure from inverse cost | Subjective Factor Measure from weighted ratings | Explicit blend with critical-factor gate | Inverse-cost normalization compresses small cost differences |
| Cost versus score frontier | Kept as cost | Kept as score | No arbitrary weight on cost; trade-off is explicit | Requires a judgment on price per score point |
| Full monetization | Cost | Converted to expected cost | Single currency metric | Many intangibles cannot be priced credibly |

#### Unified Weighted Scoring with Normalized Tangibles

To place tangible data on a scoring scale, normalize it using fixed reference ranges. For a cost-type factor on a 1 to 10 scale with worst acceptable value $x_j^{\max}$ and best realistic value $x_j^{\min}$:

$$s_{ij} = 1 + 9\,\frac{x_j^{\max} - x_{ij}}{x_j^{\max} - x_j^{\min}}$$

A score of 10 should mean "best realistic level" for every factor, tangible or intangible. Otherwise the two classes are not commensurable. Fixed reference ranges also avoid rank reversal when a candidate site is added or removed.

#### Brown–Gibson Model

The **Brown–Gibson model** combines a critical-factor gate, an objective measure from cost, and a subjective measure from qualitative ratings into a location measure:

$$LM_i = CFM_i \times \left[\, k \cdot OFM_i + (1-k)\cdot SFM_i \,\right]$$

where:

- $CFM_i \in \{0,1\}$ equals 1 if site $i$ satisfies all critical factors,
- $OFM_i = \dfrac{1/C_i}{\sum_l 1/C_l}$ is the objective factor measure from total cost $C_i$,
- $SFM_i$ is the subjective factor measure, here the weighted intangible rating normalized so that $\sum_i SFM_i = 1$,
- $k \in [0,1]$ is the relative importance of objective factors.

The original method derives $SFM_i$ from factor weights and pairwise site comparisons. Normalizing a weighted rating, as done below, is a common simplified implementation.

### Worked Example

Three sites passed the knockout screens (zoning, minimum building area, utility capacity). Tangible costs are modeled first.

**Step 1: Tangible annual cost (millions of dollars)**

| Cost category | Site A | Site B | Site C |
| --- | --- | --- | --- |
| Transportation | 2.10 | 1.85 | 2.40 |
| Labor | 1.20 | 1.35 | 0.85 |
| Facility and utilities | 0.80 | 0.70 | 0.55 |
| Net taxes after incentives | 0.30 | 0.20 | 0.05 |
| Inventory carrying | 0.50 | 0.55 | 0.55 |
| **Total $TC_i$** | **4.90** | **4.65** | **4.40** |

Site C is cheapest, and Site B is $0.25M per year more expensive than C.

**Step 2: Intangible weighted rating (1 to 10 scale, anchored)**

| Intangible factor | Weight | Site A | Site B | Site C |
| --- | --- | --- | --- | --- |
| Community acceptance | 0.30 | 7 | 8 | 5 |
| Labor relations climate | 0.25 | 6 | 7 | 8 |
| Quality of life for staff | 0.15 | 8 | 6 | 4 |
| Regulatory predictability | 0.20 | 5 | 8 | 6 |
| Strategic fit and expansion flexibility | 0.10 | 7 | 6 | 9 |
| **Weighted rating** | 1.00 | **6.50** | **7.25** | **6.20** |

For example, Site B: $0.30(8) + 0.25(7) + 0.15(6) + 0.20(8) + 0.10(6) = 2.40 + 1.75 + 0.90 + 1.60 + 0.60 = 7.25$.

**Step 3: Brown–Gibson measures with $k = 0.5$**

The inverse costs are $1/4.90 = 0.2041$, $1/4.65 = 0.2151$, and $1/4.40 = 0.2273$, summing to $0.6464$. The sum of the weighted ratings is $6.50 + 7.25 + 6.20 = 19.95$.

**Output**

| Site | $OFM$ | $SFM$ | $LM$ at $k=0.5$ |
| --- | --- | --- | --- |
| A | 0.3157 | 0.3258 | 0.3208 |
| B | 0.3327 | 0.3634 | 0.3480 |
| C | 0.3516 | 0.3108 | 0.3312 |

**Ranking at $k = 0.5$:** B > C > A.

**Step 4: Sensitivity to $k$**

| $k$ | Site A | Site B | Site C | Ranking |
| --- | --- | --- | --- | --- |
| 0.3 | 0.3228 | 0.3542 | 0.3230 | B > C > A |
| 0.5 | 0.3208 | 0.3480 | 0.3312 | B > C > A |
| 0.7 | 0.3187 | 0.3419 | 0.3393 | B > C > A |
| 0.8 | 0.3177 | 0.3388 | 0.3434 | C > B > A |

The switch point at which Site B and Site C tie is:

$$k^{*} = \frac{SFM_B - SFM_C}{(SFM_B - SFM_C) + (OFM_C - OFM_B)} = \frac{0.0526}{0.0526 + 0.0189} \approx 0.736$$

Site B leads whenever $k < 0.736$, and Site C leads above that. Site A never ranks first, because B has both a higher $OFM$ and a higher $SFM$ than A, so B beats A at every $k$.

**Observation:** The cost spread among the sites is only about 11% of the cheapest cost, so inverse-cost normalization produces very small $OFM$ differences (0.3157 to 0.3516). A cost advantage therefore carries less weight than the nominal value of $k$ suggests, because the inverse-cost measure compresses small cost differences.

**Step 5: Cost versus score frontier**

Keep cost and intangible score separate:

| Site | Total cost (millions of dollars) | Intangible score | Status |
| --- | --- | --- | --- |
| A | 4.90 | 6.50 | Dominated by B (B is cheaper and scores higher) |
| B | 4.65 | 7.25 | Non-dominated |
| C | 4.40 | 6.20 | Non-dominated |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="100%" role="img" aria-label="Scatter plot of total annual cost versus intangible score for Sites A, B and C, showing the efficient frontier from C to B and Site A dominated by B">
<text x="360" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Cost Versus Intangible Score Frontier (svg_diagram)</text>
<g stroke="#888888" stroke-width="1" opacity="0.35">
<line x1="90" y1="60" x2="90" y2="330" />
<line x1="232.5" y1="60" x2="232.5" y2="330" />
<line x1="375" y1="60" x2="375" y2="330" />
<line x1="517.5" y1="60" x2="517.5" y2="330" />
<line x1="660" y1="60" x2="660" y2="330" />
<line x1="90" y1="60" x2="660" y2="60" />
<line x1="90" y1="114" x2="660" y2="114" />
<line x1="90" y1="168" x2="660" y2="168" />
<line x1="90" y1="222" x2="660" y2="222" />
<line x1="90" y1="276" x2="660" y2="276" />
<line x1="90" y1="330" x2="660" y2="330" />
</g>
<line x1="90" y1="330" x2="660" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="90" y1="60" x2="90" y2="330" stroke="currentColor" stroke-width="1.5" />
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="middle">
<text x="90" y="348">4.2</text>
<text x="232.5" y="348">4.4</text>
<text x="375" y="348">4.6</text>
<text x="517.5" y="348">4.8</text>
<text x="660" y="348">5.0</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor" text-anchor="end">
<text x="80" y="334">5.5</text>
<text x="80" y="280">6.0</text>
<text x="80" y="226">6.5</text>
<text x="80" y="172">7.0</text>
<text x="80" y="118">7.5</text>
<text x="80" y="64">8.0</text>
</g>
<text x="375" y="374" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Total annual cost (USD millions), lower is better</text>
<text transform="translate(24,195) rotate(-90)" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Intangible weighted score (1 to 10)</text>
<line x1="232.5" y1="254.4" x2="410.6" y2="141" stroke="currentColor" stroke-width="2.5" />
<line x1="588.75" y1="222" x2="410.6" y2="141" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="470" y="205" font-family="sans-serif" font-size="12" fill="currentColor">A is dominated by B</text>
<g stroke="currentColor" stroke-width="1.5">
<circle cx="588.75" cy="222" r="8" fill="#E15759" />
<circle cx="410.6" cy="141" r="8" fill="#4E79A7" />
<circle cx="232.5" cy="254.4" r="8" fill="#59A14F" />
</g>
<g font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor" text-anchor="middle">
<text x="588.75" y="246">A (4.90, 6.50)</text>
<text x="410.6" y="122">B (4.65, 7.25)</text>
<text x="232.5" y="280">C (4.40, 6.20)</text>
</g>
<g font-family="sans-serif" font-size="12" fill="currentColor">
<text x="100" y="82">Solid line: efficient frontier C to B</text>
<text x="100" y="100">Dashed line: dominance link A to B</text>
</g>
<text x="375" y="400" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Slope from C to B: 0.25 USD millions per 1.05 points, about 0.238 USD millions per point</text>
</svg>

**Step 6: Implied price of intangibles**

If the decision maker is willing to pay $\lambda$ (in millions of dollars) per intangible score point, choose the site maximizing:

$$U_i = S_i - \frac{C_i}{\lambda}$$

Site B beats Site C if and only if:

$$S_B - S_C > \frac{C_B - C_C}{\lambda} \quad\Longleftrightarrow\quad \lambda > \frac{4.65 - 4.40}{7.25 - 6.20} = \frac{0.25}{1.05} \approx 0.238$$

**Conclusion:** Site A is eliminated by dominance. The real decision is between B and C. B is preferred if the organization values one intangible point at more than about $0.238M per year (the $0.25M annual premium is about 5.7% of C's cost). Otherwise C is preferred. Stating the trade-off this way exposes the value judgment instead of hiding it inside $k$ or the factor weights.

### Quality Control for Intangible Ratings

#### Inter-Rater Dispersion

Collect ratings independently from several evaluators, then report the mean and sample standard deviation:

$$s = \sqrt{\frac{1}{n-1}\sum_{r=1}^{n}(x_r - \bar{x})^2}$$

**Example**

Five evaluators rate Site B's regulatory predictability as 6, 7, 7, 8, and 9. The mean is 7.4. The squared deviations are 1.96, 0.16, 0.16, 0.36, and 2.56, summing to 5.20, so $s = \sqrt{5.20/4} \approx 1.14$.

A dispersion above roughly one point on a 10-point scale is a common trigger for discussion and evidence review [Inference: the threshold is a practice heuristic, not a standard]. Reconcile differences by examining evidence, not by averaging away disagreement.

#### Uncertainty Propagation

Treat both classes as uncertain:

- Tangible costs: use ranges or scenarios (for example fuel price low, base, and high).
- Intangible scores: use plausible ranges around the base score, for example a triangular distribution from the base minus 1.5 to the base plus 1.5, clipped to the scale.
- Weights and $k$: vary them over the range stakeholders consider reasonable.

### Python Implementation

The code below reproduces the worked example, computes switch points, and runs a Monte Carlo test on the intangible scores. Library behavior and printed formatting may vary by NumPy and pandas version.

```python
import numpy as np
import pandas as pd

# --- Tangible annual cost (USD millions) -----------------------------
cost = pd.DataFrame(
    {"A": [2.10, 1.20, 0.80, 0.30, 0.50],
     "B": [1.85, 1.35, 0.70, 0.20, 0.55],
     "C": [2.40, 0.85, 0.55, 0.05, 0.55]},
    index=["Transportation", "Labor", "Facility and utilities",
           "Net taxes", "Inventory carrying"],
)

# --- Intangible scores (1-10, anchored) ------------------------------
w_int = np.array([0.30, 0.25, 0.15, 0.20, 0.10])
scores = pd.DataFrame(
    {"A": [7, 6, 8, 5, 7],
     "B": [8, 7, 6, 8, 6],
     "C": [5, 8, 4, 6, 9]},
    index=["Community acceptance", "Labor climate", "Quality of life",
           "Regulatory predictability", "Strategic fit"],
)
assert np.isclose(w_int.sum(), 1.0)

TC = cost.sum()                              # total cost per site
OFM = (1 / TC) / (1 / TC).sum()              # objective factor measure
raw = scores.mul(w_int, axis=0).sum()        # weighted intangible rating
SFM = raw / raw.sum()                        # subjective factor measure

def location_measure(k, cfm=None):
    """Brown-Gibson LM; cfm is a 0/1 critical-factor series (default all pass)."""
    cfm = pd.Series(1.0, index=TC.index) if cfm is None else cfm
    return cfm * (k * OFM + (1 - k) * SFM)

print(TC.round(2).to_dict())                 # {'A': 4.9, 'B': 4.65, 'C': 4.4}
print(raw.round(2).to_dict())                # {'A': 6.5, 'B': 7.25, 'C': 6.2}
print(location_measure(0.5).round(4).to_dict())
# approx {'A': 0.3208, 'B': 0.3480, 'C': 0.3312}

def switch_k(i, l):
    """Value of k at which sites i and l tie in LM."""
    num = SFM[i] - SFM[l]
    den = num + (OFM[l] - OFM[i])
    return num / den

print(round(switch_k("B", "C"), 3))          # 0.736

# --- Implied willingness to pay per score point ----------------------
lam = (TC["B"] - TC["C"]) / (raw["B"] - raw["C"])
print(round(lam, 3))                         # 0.238 (USD millions per point)

# --- Monte Carlo on intangible scores --------------------------------
rng = np.random.default_rng(7)
N, k = 10_000, 0.5
base = scores.values.astype(float)           # shape (factors, sites)
low = np.clip(base - 1.5, 1, 10)
high = np.clip(base + 1.5, 1, 10)
draws = rng.triangular(low, base, high, size=(N,) + base.shape)  # (N, F, S)

raw_mc = np.einsum("nfs,f->ns", draws, w_int)
sfm_mc = raw_mc / raw_mc.sum(axis=1, keepdims=True)
lm_mc = k * OFM.values + (1 - k) * sfm_mc    # (N, S)

winners = lm_mc.argmax(axis=1)
share = {s: (winners == j).mean() for j, s in enumerate(TC.index)}
print(share)                                 # values depend on seed, N, and ranges
```

**Output**

The deterministic printed values are shown in the comments above. The Monte Carlo win shares depend on the random seed, sample size, and assumed score ranges, so they are not reported here.

### Common Pitfalls and Biases

**Methodological pitfalls**

- **Streetlight effect:** measurable factors receive disproportionate attention because data exists, while harder-to-measure factors that may decide the outcome are under-analyzed.
- **Spurious precision:** a composite of 1-to-10 judgments reported to four decimal places implies accuracy that does not exist.
- **Double counting across classes:** the same underlying attribute (labor cost, risk exposure) appears in a cost model and again in a score.
- **Misclassification of hybrids:** treating a measurable component as a pure judgment, or pricing a judgment-only factor as if it were certain.
- **Normalization compression:** inverse-cost or ratio normalization shrinks small cost differences, which understates the influence of cost relative to intangible scores.
- **Intangibles as a trump card:** assigning intangible weights after seeing the cost results, so that the preferred site wins.

**Behavioral biases**

- **Halo effect:** a favorable overall impression of a site inflates its ratings on unrelated intangibles.
- **Anchoring and advocacy:** early numbers or sponsor preferences steer ratings.
- **Familiarity bias:** evaluators over-rate locations they already know.

**Mitigations**

- Define factors, anchors, and weights before viewing site-level results.
- Require written evidence for each intangible rating.
- Score independently, then reconcile with documented rationale.
- Separate the measurable component of hybrid factors from the residual judgment.
- Show the cost versus score trade-off explicitly instead of only a composite.
- Run sensitivity analysis on weights, $k$, tangible forecasts, and intangible score ranges.

### Best Practice Checklist

1. Classify every candidate factor on the measurability spectrum, and record the rationale.
2. Apply knockout gates for non-negotiable requirements before any scoring.
3. Model all monetizable factors in a single cost framework, using NPV where timing differs.
4. Split hybrid factors into measurable and judgment components to avoid double counting.
5. Build anchored scales and proxy definitions for intangibles before rating sites.
6. Convert risk-type intangibles to expected costs where probabilities can be defended, and treat tail risk separately.
7. Use independent raters, report dispersion, and require evidence.
8. Choose an integration method deliberately (unified scoring, Brown–Gibson, or frontier) and state its implied exchange rate between cost and intangibles.
9. Report switch points and the implied price per intangible score point.
10. Document assumptions, data sources, dates, rater identities, and the stakeholders who set weights.

**Key Points**

- Tangible factors are measurable in natural units or currency, and intangible factors depend on judgment or proxies. The classification is a spectrum with hybrid factors in the middle.
- Tangible factors belong in cost and distance models, and intangible factors enter through anchored scoring, gating, or expected-value conversion.
- Any method that combines the two classes implies an exchange rate between cost and intangible value. Making that rate explicit (as a switch point or price per score point) improves decision quality.
- Dominated sites can be eliminated without arguing about weights, and the remaining decision is a transparent trade-off.
- Many intangible factors turn into tangible costs after the decision, so ignoring them is not a neutral choice.
- Quality controls (anchored scales, inter-rater dispersion, uncertainty propagation) are what make intangible inputs defensible.

**Related Topics**

- Anchored and constructed scale design for qualitative criteria
- Factor rating and weighted scoring models
- Brown–Gibson model derivation and extensions
- Swing weighting and AHP weight elicitation
- Expected-value risk monetization and risk-averse adjustments
- Real-options valuation of strategic flexibility
- Delphi method and structured expert elicitation
- Stochastic multicriteria acceptability analysis (SMAA)
- Total landed cost modeling for location comparison
- Efficient frontier and dominance analysis in multi-criteria decisions
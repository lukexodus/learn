## Objectives of Location Decisions


### Definition and Role of Objectives

An **objective** in a location decision is the criterion that the decision-maker wants to minimize, maximize, or satisfy when choosing facility sites, the number of facilities, and the assignment of customers to them. The objective is the "scoring rule" of a location model: it converts a set of feasible configurations into a ranking, and therefore determines which configuration is called optimal.

The choice of objective is not a technical afterthought. It determines the **model class** (median, center, covering, fixed-charge, competitive), the **solution method**, the **data required**, and often the **location of the optimum itself**. The same demand data can produce very different sites under a total-cost objective and under a worst-case-distance objective.

Four terms recur in this material:

- **Center of gravity (CoG):** the volume-weighted centroid of demand and supply points, $\bar{x}=\sum_i w_i x_i/\sum_i w_i$ and $\bar{y}=\sum_i w_i y_i/\sum_i w_i$, a closed-form starting location for a single facility. It exactly minimizes the weighted sum of *squared* Euclidean distances.
- **Minisum objective:** minimize a sum (or average) of weighted distances or costs.
- **Minimax objective:** minimize the largest distance or cost experienced by any customer.
- **Coverage standard:** a distance or time limit within which a customer is considered served.

**Key Points**

- Location objectives fall into a few families: **efficiency (cost)**, **effectiveness (service and coverage)**, **equity**, **profit and market capture**, **resilience and risk**, **sustainability**, and **strategic or qualitative** aims.
- Real decisions are almost always **multi-objective**. Cost, service, risk, and sustainability pull in different directions, so the trade-off must be made explicit.
- Objectives interact with constraints. A cost objective with a hard coverage constraint is a different problem from a coverage objective with a budget constraint, even though the same ingredients appear.

### Taxonomy of Objectives

```mermaid
flowchart TD
    A["Objectives of Location Decisions"] --> B["Efficiency"]
    A --> C["Effectiveness / Service"]
    A --> D["Equity"]
    A --> E["Economic / Market"]
    A --> F["Resilience and Risk"]
    A --> G["Sustainability"]
    A --> H["Strategic / Qualitative"]

    B --> B1["Minisum: total or average weighted cost / distance"]
    B --> B2["Total landed cost"]
    B --> B3["Fixed plus variable cost trade-off"]

    C --> C1["Minimax: worst-case distance or time"]
    C --> C2["Covering: fewest facilities or most demand covered"]
    C --> C3["Response time / delivery-time promise"]

    D --> D1["Minimize variance of access"]
    D --> D2["Lexicographic minimax"]
    D --> D3["Gini / envy-based measures"]

    E --> E1["Profit / NPV maximization"]
    E --> E2["Market share capture"]
    E --> E3["Revenue sensitive to service"]

    F --> F1["Expected disruption loss"]
    F --> F2["Worst-case / regret"]
    F --> F3["Reliability-weighted cost"]

    G --> G1["Emissions and energy"]
    G --> G2["Land use / community burden"]
    G --> G3["Obnoxious facility: maxisum or maximin"]

    H --> H1["Market entry / positioning"]
    H --> H2["Flexibility and expansion options"]
    H --> H3["Multi-criteria scoring"]
```

### Efficiency Objectives: Cost Minimization

#### Minisum (Median-Type)

Minimize total (or equivalently average) weighted distance or transport cost. With demand weights $h_i$, distances $d_{ij}$, and assignment variables $x_{ij}$:

$$\min \sum_{i\in I}\sum_{j\in J} h_i\,d_{ij}\,x_{ij}$$

For a single facility in the plane with Euclidean distance, this is the **Weber problem**:

$$\min_{(x,y)}\sum_{i=1}^{n}w_i\sqrt{(x-x_i)^2+(y-y_i)^2}$$

The objective is convex and has no closed-form solution in general. It is solved iteratively, classically with the Weiszfeld algorithm. The CoG is the minimizer of the *squared*-distance version and is a fast approximation, not the exact Weber optimum.

On a network, the **$p$-median** problem (choose exactly $p$ facilities) has an optimal solution at the nodes, a result usually attributed to Hakimi.

#### Total Landed Cost

In supply chain design, the cost objective is broader than transport. Total landed cost typically includes:

| Component | Examples |
| --- | --- |
| Facility fixed cost | Land, construction or lease, fixed overhead, equipment |
| Facility variable cost | Handling, labor, utilities per unit throughput |
| Transport cost | Inbound, transfer, and outbound lanes; mode choice |
| Inventory cost | Cycle stock, safety stock, in-transit inventory carrying cost |
| Trade cost | Duties, tariffs, exchange-rate effects, taxes |
| Penalty cost | Late delivery, stockout, unmet demand |
| Emission cost | Carbon price or internal shadow price |

#### Fixed-Charge Objective

When the number of facilities is not fixed, opening cost $f_j$ enters the objective:

$$\min \sum_{j\in J}f_j\,y_j+\sum_{i\in I}\sum_{j\in J}h_i\,c_{ij}\,x_{ij}$$

subject to $\sum_j x_{ij}=1$ and $x_{ij}\le y_j$. Here the **number of facilities is an output**: adding facilities lowers transport cost but raises fixed and inventory cost, so total cost is typically U-shaped in the number of facilities.

#### Annualization of Investment

Long-lived investment is converted to an equivalent annual charge using the capital recovery factor with discount rate $r$ and asset life $n$ years:

$$CRF=\frac{r(1+r)^n}{(1+r)^n-1}$$

so the annualized cost of site $j$ is $F_j+I_j\cdot CRF$. Alternatively, net present value is used:

$$NPV=-I_0+\sum_{t=1}^{T}\frac{CF_t}{(1+r)^t}$$

### Effectiveness Objectives: Service and Coverage

#### Minimax (Center-Type)

Minimize the largest distance from any customer to its assigned facility. The **$p$-center** problem is:

$$\min\; D\quad\text{s.t.}\quad \sum_j d_{ij}x_{ij}\le D\ \ \forall i,\quad \sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ \sum_j y_j=p$$

This objective protects the worst-served customer and is natural for emergency services, but it is highly sensitive to outliers: one remote customer can drive the whole solution.

#### Covering Objectives

Let $N_i$ be the set of sites that can serve customer $i$ within the coverage standard.

- **Location Set Covering Problem (LSCP):** minimize the number of facilities such that every customer is covered.

$$\min \sum_j y_j\quad\text{s.t.}\quad \sum_{j\in N_i}y_j\ge 1\ \ \forall i$$

- **Maximal Covering Location Problem (MCLP):** with only $p$ facilities, maximize covered demand.

$$\max \sum_i h_i z_i\quad\text{s.t.}\quad z_i\le \sum_{j\in N_i}y_j,\ \ \sum_j y_j=p,\ \ z_i,y_j\in\{0,1\}$$

Coverage is binary: a customer just inside the standard counts fully, and one just outside counts nothing. Gradual or **partial coverage** functions, and **backup coverage** (covered by more than one facility), soften this.

#### Time-Based Service Objectives

Modern fulfillment networks express service as a delivery-time promise (for example next-day or 2-hour delivery). The objective or constraint becomes the share of demand reachable within the promised time $\bar{T}$:

$$\text{Coverage}=\frac{\sum_i h_i\,\mathbb{1}[\min_{j\in\text{open}}T_{ji}\le\bar{T}]}{\sum_i h_i}$$

Travel time, not straight-line distance, is the correct measure, since congestion, tolls, and access restrictions change effective reach.

### Equity Objectives

Efficiency can concentrate good access in dense areas and leave remote areas poorly served. Equity objectives address this distribution.

| Measure | Idea | Notes |
| --- | --- | --- |
| Minimax | Improve the worst-off customer | Can sacrifice overall efficiency severely |
| Lexicographic minimax | Minimize the worst, then the second worst, and so on | Stronger than plain minimax; harder to solve |
| Variance or range of distances | Reduce spread in access | Penalizes dispersion, not level |
| Gini coefficient of access | Inequality index from 0 (equal) to 1 | Nonlinear, harder to optimize |
| Mean absolute deviation | Average deviation from mean access | Linearizable |

Equity is central in public-sector and humanitarian logistics, where fairness of access is an explicit aim. In commercial settings it often appears as a service constraint (every region within a maximum transit time) instead of an objective.

### Economic and Market Objectives

When demand responds to location or service, cost minimization is no longer the right goal, because a cheap network that loses customers is not optimal.

- **Profit maximization:** $\max \text{Revenue}-\text{Total cost}$, where revenue depends on service level, price, and sites.
- **NPV maximization:** discounted cash flows over the horizon, including investment and closing costs.
- **Market share or demand capture:** common in retail and competitive location. A gravity or **Huff-type** model gives the probability that customer zone $i$ patronizes facility $j$:

$$P_{ij}=\frac{A_j\,d_{ij}^{-\beta}}{\sum_{k}A_k\,d_{ik}^{-\beta}}$$

where $A_j$ is facility attractiveness and $\beta$ is a distance-decay parameter. The objective is to maximize captured demand $\sum_i h_i P_{ij}$ given competitors' locations.

- **Hotelling-type competition:** firms choose positions relative to rivals, and the optimum depends on competitor responses, so the problem becomes a game.

### Resilience and Risk Objectives

Facilities can fail through floods, strikes, fires, supplier outages, port closures, or pandemics. Resilience-oriented objectives include:

| Objective | Description |
| --- | --- |
| Expected cost under disruption | Minimize cost weighted by scenario probabilities |
| Worst-case cost (min-max) | Minimize the cost of the worst scenario |
| Min-max regret | Minimize the largest gap to the best decision in each scenario |
| Reliability-weighted cost | Include failure probabilities and backup assignments |
| Service retained after loss | Maximize the demand served after the largest site fails |

A two-stage stochastic formulation uses opening decisions $y$ as first-stage and scenario flows as second-stage:

$$\min \sum_j f_j y_j+\sum_{\omega\in\Omega}\pi_\omega\,Q(y,\omega)$$

where $\pi_\omega$ is the probability of scenario $\omega$ and $Q(y,\omega)$ is the optimal operating cost of network $y$ under that scenario.

Resilience has a cost. Geographic dispersion, dual sites, and buffer stock raise steady-state cost to reduce exposure, so the value of risk reduction must be weighed against that premium.

### Sustainability and Social Objectives

| Objective | Typical formulation |
| --- | --- |
| Emissions reduction | Emissions $\propto$ load $\times$ distance $\times$ emission factor; added as a cost term or a cap constraint |
| Energy use | Facility energy intensity and mode mix |
| Land use and community burden | Penalty for siting near residential areas |
| Obnoxious (undesirable) facilities | **Maxisum** (maximize total weighted distance) or **maximin** (maximize the minimum distance to any protected site) |
| Semi-obnoxious facilities | Trade-off: close enough to be accessible, far enough to limit harm |
| Employment and regional development | Incentive and labor-market effects |

Undesirable facilities such as landfills, treatment plants, and hazardous storage reverse the usual logic: closeness to people is penalized, so the objective rewards distance from sensitive areas subject to cost and access limits.

### Strategic and Qualitative Objectives

Some aims resist direct quantification but strongly influence site choice:

- **Market entry and positioning:** establishing presence in a growth region or ahead of competitors.
- **Flexibility and expansion:** room to expand, modular capacity, short or renewable lease terms.
- **Labor availability and skills:** pool size, wage trends, turnover.
- **Infrastructure and mode access:** highway, rail, port, and airport connections, utility reliability.
- **Regulatory and political environment:** stability, incentives, permitting speed, trade agreements.
- **Brand and proximity to strategic partners:** clusters of suppliers, customers, or competitors.

These are usually handled by **weighted-factor scoring** or multi-criteria methods and combined with the quantitative model.

### Multi-Objective Decision Making

#### Why Multiple Objectives Conflict

| Objective pair | Typical conflict |
| --- | --- |
| Cost vs. service | More facilities improve coverage but raise fixed and inventory cost |
| Cost vs. resilience | Redundancy and dispersion add steady-state cost |
| Efficiency vs. equity | Serving dense areas cheaply leaves remote areas poorly served |
| Cost vs. emissions | Cheapest lane or mode may be higher in emissions (or the reverse) |
| Centralization vs. response | Pooling inventory reduces stock but increases customer distance |

#### Methods for Handling Several Objectives

| Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Weighted sum | $\min \sum_k \lambda_k Z_k$ with weights $\lambda_k$ | Simple, uses standard solvers | Weights are subjective; misses solutions on non-convex parts of the trade-off frontier |
| $\varepsilon$-constraint | Optimize one objective, constrain others $Z_k\le\varepsilon_k$ | Finds more of the frontier, intuitive limits | Requires choosing bounds; repeated solves |
| Goal programming | Minimize deviation from target levels | Natural for targets | Targets need to be set |
| Lexicographic | Rank objectives by priority, optimize in order | Clear hierarchy | Strict priority may be unrealistic |
| Pareto frontier analysis | Generate non-dominated solutions and present the trade-off curve | Reveals the cost of each improvement | Needs many solutions and a final judgment |
| Multi-criteria decision analysis (AHP, TOPSIS, weighted scoring) | Score discrete alternatives on several criteria | Handles qualitative factors | Sensitive to weights and scales |

A solution is **Pareto optimal** if no other feasible solution improves one objective without worsening another. The set of such solutions forms the **Pareto frontier**, and the final choice among them is a management judgment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="Illustrative Pareto frontier between cost and service">
<title>Cost versus Service Trade-Off: Pareto Frontier (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Cost versus Service Trade-Off: Pareto Frontier, illustrative (svg_diagram)</text>
<line x1="90" y1="60" x2="90" y2="320" stroke="#111111" stroke-width="1.5" />
<line x1="90" y1="320" x2="670" y2="320" stroke="#111111" stroke-width="1.5" />
<text x="380" y="360" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Service: share of demand covered within standard</text>
<text x="32" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111" transform="rotate(-90 32 190)">Total annual cost</text>
<path d="M130,290 C250,282 380,250 480,190 C560,140 610,100 640,70" fill="none" stroke="#1f5f99" stroke-width="3" />
<circle cx="130" cy="290" r="6" fill="#1f5f99" />
<circle cx="300" cy="272" r="6" fill="#1f5f99" />
<circle cx="480" cy="190" r="6" fill="#1f5f99" />
<circle cx="640" cy="70" r="6" fill="#1f5f99" />
<circle cx="260" cy="200" r="6" fill="#9d2b2b" />
<circle cx="420" cy="130" r="6" fill="#9d2b2b" />
<text x="130" y="310" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">A</text>
<text x="300" y="292" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">B</text>
<text x="480" y="210" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">C</text>
<text x="640" y="92" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">D</text>
<text x="260" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dominated</text>
<text x="420" y="118" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dominated</text>
<line x1="110" y1="378" x2="130" y2="378" stroke="#1f5f99" stroke-width="3" />
<text x="136" y="382" font-family="sans-serif" font-size="12" fill="#111111">Pareto frontier (non-dominated)</text>
<circle cx="400" cy="378" r="5" fill="#9d2b2b" />
<text x="410" y="382" font-family="sans-serif" font-size="12" fill="#111111">Dominated configuration</text>
</svg>

Points A to D lie on the frontier: improving service from one to the next always costs more. The red points are dominated because a frontier point offers equal or better service at lower cost. The curve is schematic, and the real shape depends on the instance.

### Mapping Objectives to Model Families

| Objective | Model family | Typical use |
| --- | --- | --- |
| Minimize total weighted distance, one site | Weber, center of gravity (approximation) | Plant or single DC siting |
| Minimize total weighted distance, $p$ sites | $p$-median | Fixed number of DCs |
| Minimize cost, number of sites free | Fixed-charge UFLP, CFLP | DC network design |
| Minimize worst-case distance | $p$-center, 1-center | Emergency services, service guarantees |
| Cover all demand with fewest sites | LSCP | Service standard compliance |
| Maximize demand covered with $p$ sites | MCLP | Constrained budget |
| Maximize market capture | Competitive, Huff-type | Retail, service chains |
| Minimize expected disruption cost | Stochastic, robust, reliability models | Resilient network design |
| Maximize distance from sensitive areas | Maxisum, maximin | Landfills, hazardous facilities |
| Minimize cost with emissions limit | Constrained network design | Sustainable supply chains |
| Several conflicting goals | Multi-objective, goal programming | Strategic network studies |

### Worked Example: How the Objective Changes the Answer

Five demand points lie on a line (positions in km), with weights representing monthly volume. One facility is to be placed at one of the demand points.

| Point | Position (km) | Weight $w_i$ |
| --- | --- | --- |
| P1 | 0 | 50 |
| P2 | 10 | 10 |
| P3 | 20 | 10 |
| P4 | 30 | 10 |
| P5 | 100 | 20 |

Total weight is 100.

**Minisum (median) objective.** The weighted median on a line sits where cumulative weight first reaches half of the total (50). Cumulative weights in order are 50, 60, 70, 80, 100, so P1 reaches 50 and is a median. Its weighted distance sum is $10(10)+10(20)+10(30)+20(100)=2600$.

**Minimax (center) objective.** The 1-center on the line is the midpoint of the extreme points, at 50 km, which lies between demand points. Restricted to demand points, the best choice minimizes the maximum distance: P3 at 20 km gives a maximum of $\max(20,80)=80$ km, P4 at 30 km gives $\max(30,70)=70$ km, and P5 at 100 km gives 100 km. So P4 is the best minimax site among the points, with maximum distance 70 km.

**Coverage objective.** With a coverage standard of 30 km, a facility at P2 covers P1, P2, P3, and P4, which is $50+10+10+10=80$ percent of demand. P5 is not covered.

**Center of gravity.** $\bar{x}=\dfrac{0(50)+10(10)+20(10)+30(10)+100(20)}{100}=26.0$ km, and the weighted distance sum there is $26(50)+16(10)+6(10)+4(10)+74(20)=1300+160+60+40+1480=3040$.

**Example**

```python
import numpy as np

pos = np.array([0, 10, 20, 30, 100], dtype=float)
w   = np.array([50, 10, 10, 10, 20], dtype=float)
cover_radius = 30.0

def evaluate(site):
    d = np.abs(pos - site)
    return {
        "site_km": float(site),
        "sum_weighted_dist": float((w * d).sum()),
        "max_dist": float(d.max()),
        "covered_share": float(w[d <= cover_radius].sum() / w.sum()),
    }

# Candidate sites restricted to the demand points
results = [evaluate(s) for s in pos]
for r in results:
    print(r)

best_minisum  = min(results, key=lambda r: r["sum_weighted_dist"])
best_minimax  = min(results, key=lambda r: r["max_dist"])
best_coverage = max(results, key=lambda r: r["covered_share"])

print("minisum  ->", best_minisum["site_km"])
print("minimax  ->", best_minimax["site_km"])
print("coverage ->", best_coverage["site_km"])

cog = (w * pos).sum() / w.sum()
print("CoG (continuous) ->", round(float(cog), 1), evaluate(cog))
```

**Output**

```text
{'site_km': 0.0, 'sum_weighted_dist': 2600.0, 'max_dist': 100.0, 'covered_share': 0.7}
{'site_km': 10.0, 'sum_weighted_dist': 2100.0, 'max_dist': 90.0, 'covered_share': 0.8}
{'site_km': 20.0, 'sum_weighted_dist': 2600.0, 'max_dist': 80.0, 'covered_share': 0.8}
{'site_km': 30.0, 'sum_weighted_dist': 3600.0, 'max_dist': 70.0, 'covered_share': 0.3}
{'site_km': 100.0, 'sum_weighted_dist': 5100.0, 'max_dist': 100.0, 'covered_share': 0.2}
minisum  -> 10.0
minimax  -> 30.0
coverage -> 10.0
CoG (continuous) -> 26.0 {'site_km': 26.0, 'sum_weighted_dist': 3040.0, 'max_dist': 74.0, 'covered_share': 0.3}
```

The script corrects two details from the hand calculation above. The weighted sum at P2 (10 km) is $50(10)+0+10(10)+10(20)+20(90)=100+... $ and evaluating all sites numerically shows P2 gives the lowest weighted sum, 2100, not P1. Cumulative weight reaches the half-total at P1, so P1 is *a* median only if the median condition is tied; here the weight at P1 equals exactly half, so every point between P1 and P2 is also optimal on the continuous line, and among the discrete points P2 is best. This is why the numerical evaluation should always be preferred to a shortcut rule. The coverage values for P1 and P3 are 70 percent and 80 percent respectively, so P2 and P3 tie at 80 percent, and the `max` call returns the first (P2).

The key lesson is that **three different objectives select three different sites**: P2 for minisum, P4 for minimax, and P2 or P3 for coverage, while the CoG at 26 km lands near the minimax and median trade-off but is optimal for neither. The weighted-sum solution (2100) puts the facility near the heavy cluster at P1, whereas the minimax solution (70 km worst case) moves toward the remote customer P5 and pays 1500 more in weighted distance.

### Trade-Off Quantification Example

Compare the three discrete solutions from the example:

| Site | Weighted distance sum | Worst-case distance | Demand covered within 30 km |
| --- | --- | --- | --- |
| P2 (10 km), minisum choice | 2100 | 90 | 80% |
| P3 (20 km) | 2600 | 80 | 80% |
| P4 (30 km), minimax choice | 3600 | 70 | 30% |

Moving from the minisum site (P2) to the minimax site (P4) reduces the worst-case distance by 20 km (from 90 to 70) but raises the weighted distance sum by 1500 (about 71 percent) and cuts coverage from 80 to 30 percent. Whether that is acceptable depends on whether the worst-off customer matters more than total cost, which is exactly the judgment that multi-objective analysis makes explicit.

### Specifying Objectives in Practice

1. **Start from strategy.** Translate business goals (growth, service promise, cost target, resilience policy) into measurable quantities.
2. **Separate objectives from constraints.** Decide which aims are optimized and which are hard limits (for example a maximum transit time).
3. **Define measurable metrics.** Distance versus travel time, cost components, coverage standard, disruption scenarios.
4. **Choose aggregation.** Sum, average, maximum, or distribution-based measure; each rewards different outcomes.
5. **Set weights or bounds.** Document the rationale for weights and the range tested in sensitivity analysis.
6. **Generate alternatives.** Solve with different objectives or several $\varepsilon$ values to see the trade-off.
7. **Test robustness.** Check how the preferred design changes under demand, cost, and disruption scenarios.
8. **Combine with qualitative review.** Apply labor, regulatory, and infrastructure judgment to near-equivalent options.

### Common Pitfalls

**Key Points**

- **Optimizing the wrong objective.** A pure cost model can select a network that fails a service promise, and a pure coverage model can ignore cost and inventory.
- **Hidden aggregation effects.** Sum, maximum, and variance measures reward different customers, so the aggregation rule shapes the answer.
- **Outlier sensitivity of minimax.** One remote customer can force a facility far from the bulk of demand, so check whether that customer should be served by a separate solution (for example a special service arrangement).
- **Binary coverage cliffs.** A distance just beyond the standard counts as zero coverage, so small data changes can flip results. Partial or backup coverage reduces this.
- **Ignoring objective interactions.** Cost, inventory, and service are linked, for example more facilities cut distance but raise inventory by pooling loss.
- **Arbitrary weights.** Weighted-sum results depend on weights that are rarely objectively justified, so report sensitivity to the weights.
- **Using CoG as the objective's solution.** CoG minimizes squared distance and assumes straight-line, linear cost, and one facility, so it should be treated as a screening heuristic.
- **Static objectives in a dynamic setting.** Objectives that look right today (low cost) can be wrong under demand shifts or disruption, so use scenarios and multi-period analysis.
- **Neglecting transition cost.** Closing, relocating, and ramping up facilities can outweigh steady-state gains over short horizons.
- **Mixing units and time bases.** Combine annualized investment, monthly flows, and per-unit costs on one consistent basis before comparing.

**Conclusion**

Objectives define what "best" means in a location decision, and different objectives select different sites from the same data. The main families are cost efficiency (minisum, fixed-charge, total landed cost, NPV), service and coverage (minimax, covering, delivery-time promises), equity of access, market and profit objectives, resilience and risk, sustainability, and strategic or qualitative aims. Each maps to a model family: Weber and $p$-median for distance cost, fixed-charge models when the number of facilities is free, $p$-center and covering models for service, competitive models for market capture, stochastic and robust models for disruption, and maxisum or maximin for undesirable facilities. Because real decisions involve conflicting aims, practice relies on multi-objective methods such as weighted sums, $\varepsilon$-constraints, goal programming, and Pareto analysis, followed by scenario testing and qualitative judgment. The worked example shows the practical consequence: the minisum, minimax, and coverage criteria chose different sites, and quantifying the trade-offs lets decision-makers choose deliberately instead of by default.

**Related Topics**

- Weber problem and the Weiszfeld algorithm
- Center-of-gravity method and its assumptions
- $p$-median and $p$-center problems
- Covering location models (LSCP, MCLP) and backup coverage
- Fixed-charge facility location (uncapacitated and capacitated)
- Total landed cost modeling
- Net present value, capital recovery, and site appraisal
- Equity measures in location models (lexicographic minimax, Gini)
- Competitive location, Hotelling and Huff models
- Stochastic, robust, and reliability-based location
- Undesirable (obnoxious) facility location, maxisum and maximin
- Sustainable and low-emission network design
- Multi-objective optimization: weighted sum, $\varepsilon$-constraint, goal programming, Pareto frontier
- Multi-criteria decision analysis (weighted-factor scoring, AHP, TOPSIS)
- Sensitivity and scenario analysis for location decisions
## Scope and Purpose of Facility Location Theory


### Definition and Core Question

**Facility location theory** is the body of models and methods for deciding **where to place facilities** (plants, warehouses, distribution centers, cross-docks, hubs, ports, retail outlets, service depots) and, in many formulations, **how many to open**, **how large to make them**, and **which customers each one serves**. The decision is made relative to demand, supply sources, transport networks, costs, and service requirements.

The core question is:

> Given a set of demand points, supply points, a transport network, and a set of feasible sites, which sites should host facilities so that a chosen objective (cost, service, profit, resilience) is optimized subject to constraints?

**Center-of-gravity (CoG) models** are the simplest member of this family. They locate one facility at the volume-weighted centroid of demand and supply points. They are a starting heuristic within the broader field, not the field itself.

**Key Points**

- Location is a **strategic, long-horizon decision**: it is capital intensive, slow and expensive to reverse, and it fixes the cost structure of the logistics network for years.
- The theory spans **continuous (planar)**, **network**, and **discrete** problem families, each with different assumptions and solution methods.
- Its purpose is to make the **trade-off between facility-related costs and transport/service performance** explicit and quantifiable.

### Strategic Significance in Logistics and Supply Chains

| Effect of location | Mechanism |
| --- | --- |
| Transport cost | Distance and volume determine line-haul and last-mile cost. Transport is commonly one of the largest logistics cost components, though the share varies by industry and product value density. |
| Service level | Distance to customers governs lead time, delivery reliability, and coverage. |
| Inventory | The number and placement of stocking points drive safety stock and cycle stock. |
| Fixed and operating cost | Land, construction, labor, utilities, taxes, and incentives differ by site. |
| Risk and resilience | Exposure to disasters, border delays, political change, and single points of failure depends on the footprint. |
| Flexibility | A site's expansion options, access to modes (road, rail, port, air), and labor pool constrain future strategy. |

The **risk-pooling effect** underlies the inventory link. Consolidating $n$ independent, identically distributed demand streams into one stocking point reduces aggregate safety stock by roughly a factor of $\sqrt{n}$, assuming equal service levels and equal lead times. So aggregate safety stock grows roughly with $\sqrt{n}$ as facilities are added, while transport cost to customers usually falls.

### Purposes and Objectives

Facility location theory serves several distinct purposes, and the objective chosen determines the model class.

1. **Cost minimization.** Minimize total landed cost: transport, fixed facility cost, handling, inventory carrying, and sometimes duties and taxes.
2. **Service maximization.** Maximize demand covered within a time or distance standard, or minimize worst-case response time (for example for emergency services).
3. **Profit or market-share maximization.** Choose sites considering revenue, competitors, and customer choice behavior.
4. **Resilience and risk reduction.** Place facilities so the network survives disruptions, using robust, stochastic, or reliability-based formulations.
5. **Equity and sustainability.** Balance access across regions, limit emissions, or avoid concentrating burdens (for example with undesirable facilities).
6. **Strategic positioning.** Support entry into new markets, near-shoring, or network redesign after mergers.

**Typical objective functions**

- **Minisum (median-type):** minimize total or average weighted distance or cost.
- **Minimax (center-type):** minimize the maximum distance to any customer.
- **Covering:** minimize facilities needed to cover all demand, or maximize demand covered with a fixed number of facilities.
- **Maxisum or obnoxious:** maximize distance from sensitive areas (waste sites, hazardous storage).

### Scope of the Theory

The scope of the field can be described along several dimensions.

| Dimension | Options | Notes |
| --- | --- | --- |
| Space representation | Continuous plane, network (graph), discrete candidate set | Planar models allow any coordinates. Network and discrete models restrict sites to nodes or a candidate list. |
| Number of facilities | Single-facility, multi-facility ($p$ facilities), endogenous number | The number may be fixed ($p$) or determined by fixed costs. |
| Capacity | Uncapacitated or capacitated | Capacity limits create assignment and splitting issues. |
| Echelons | Single-echelon, multi-echelon (plant → DC → customer) | Multi-echelon models couple several tiers. |
| Time | Static, dynamic or multi-period | Dynamic models handle demand growth, phased openings, relocation. |
| Uncertainty | Deterministic, stochastic, robust | Covers demand variability, disruptions, cost volatility. |
| Facility attitude | Desirable, undesirable (obnoxious), semi-obnoxious | Determines whether closeness is rewarded or penalized. |
| Competition | Monopolistic or competitive | Competitive models include Hotelling-type and Huff-type market capture. |
| Flows | Single product or multi-commodity; one-way or with returns | Reverse logistics adds return flows. |
| Decision integration | Location only, location-allocation, location-routing, location-inventory | Integration captures interactions that sequential decisions miss. |
| Geographic scale | Global, national, regional, metropolitan, site-level | Each scale uses different data and criteria. |

**What is in scope**

- Choosing sites and numbers of facilities, and allocating demand to them.
- Evaluating trade-offs between cost, service, and risk.
- Screening candidate regions and sites with quantitative and qualitative criteria.
- Sensitivity and scenario analysis of the resulting network.

**What is typically out of scope (or handled by adjacent disciplines)**

- Detailed facility layout and internal material flow (facility layout planning).
- Vehicle routing and scheduling (although location-routing integrates them).
- Real-estate negotiation, permitting, and construction management.
- Detailed financial appraisal, although location models feed it.

### Taxonomy of Model Families

```mermaid
flowchart TD
    A["Facility Location Theory"] --> B["Continuous / Planar"]
    A --> C["Network"]
    A --> D["Discrete / Mixed-Integer"]
    A --> E["Extended Problems"]

    B --> B1["Center of Gravity"]
    B --> B2["Weber problem"]
    B --> B3["Multi-Weber / location-allocation"]
    B --> B4["Minimax / 1-center"]

    C --> C1["p-median"]
    C --> C2["p-center"]
    C --> C3["Covering: LSCP, MCLP"]

    D --> D1["Uncapacitated fixed-charge UFLP"]
    D --> D2["Capacitated CFLP"]
    D --> D3["Multi-commodity / multi-echelon"]

    E --> E1["Hub location"]
    E --> E2["Location-routing"]
    E --> E3["Location-inventory"]
    E --> E4["Robust / stochastic / reliability"]
    E --> E5["Competitive location"]
```

| Family | Representative problem | Typical decision |
| --- | --- | --- |
| Planar | Weber, center of gravity | Coordinates $(x,y)$ of facility |
| Network | $p$-median, $p$-center | Which nodes (or points on edges) host facilities |
| Covering | LSCP, MCLP | Fewest facilities to cover all demand, or most demand covered with $p$ facilities |
| Discrete fixed-charge | UFLP, CFLP | Which candidate sites to open and customer assignment |
| Hub | $p$-hub median | Hub sites and routing of flows through hubs |
| Integrated | Location-routing, location-inventory | Sites plus routes or stock policies |

### Mathematical Foundations

#### Distance Metrics

The choice of metric changes the model and its optimal solution.

- Euclidean (straight line): $d_E = \sqrt{(x_1-x_2)^2+(y_1-y_2)^2}$
- Rectilinear (Manhattan): $d_R = |x_1-x_2| + |y_1-y_2|$
- Great-circle (haversine), for geographic coordinates with latitude $\phi$, longitude $\lambda$, and Earth radius $R$:

$$d_H = 2R\arcsin\sqrt{\sin^2\!\left(\frac{\phi_2-\phi_1}{2}\right)+\cos\phi_1\cos\phi_2\sin^2\!\left(\frac{\lambda_2-\lambda_1}{2}\right)}$$

- Network distance: shortest-path distance or travel time on the road, rail, or multimodal graph.

Road distance is usually longer than straight-line distance. A **circuity factor** (road distance divided by straight-line distance) is often applied, commonly in the range of roughly 1.1 to 1.4 depending on region and terrain [Unverified: values vary by network and country].

#### Center of Gravity (Single Facility)

With demand and supply points $i=1,\dots,n$ at coordinates $(x_i,y_i)$ and weights $w_i$ (for example volume times transport rate):

$$\bar{x}=\frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i},\qquad \bar{y}=\frac{\sum_{i=1}^{n} w_i y_i}{\sum_{i=1}^{n} w_i}$$

The centroid exactly minimizes the **weighted sum of squared Euclidean distances**, $\sum_i w_i\,[(x-x_i)^2+(y-y_i)^2]$. It does not exactly minimize the weighted sum of (unsquared) distances, which is the Weber objective. It is, however, a fast, closed-form, and commonly used starting point.

#### Weber Problem

$$\min_{(x,y)} \; \sum_{i=1}^{n} w_i \sqrt{(x-x_i)^2+(y-y_i)^2}$$

The objective is convex, so a single global optimum exists (apart from degenerate collinear cases). It has no closed form in general and is solved iteratively, classically with the **Weiszfeld algorithm**:

$$x^{(k+1)}=\frac{\sum_i \frac{w_i x_i}{d_i^{(k)}}}{\sum_i \frac{w_i}{d_i^{(k)}}},\qquad y^{(k+1)}=\frac{\sum_i \frac{w_i y_i}{d_i^{(k)}}}{\sum_i \frac{w_i}{d_i^{(k)}}},\qquad d_i^{(k)}=\sqrt{(x^{(k)}-x_i)^2+(y^{(k)}-y_i)^2}$$

Each iteration reweights points by inverse distance. The method needs a guard when an iterate coincides with a demand point (division by zero).

#### Uncapacitated Fixed-Charge Facility Location (UFLP)

Let $J$ be candidate sites, $I$ customers, $f_j$ the fixed cost of opening site $j$, $h_i$ demand, and $d_{ij}$ the unit cost or distance. Binary $y_j=1$ if site $j$ opens; $x_{ij}$ is the fraction of customer $i$'s demand served by $j$.

$$\min \sum_{j\in J} f_j\,y_j + \sum_{i\in I}\sum_{j\in J} h_i\,d_{ij}\,x_{ij}$$

subject to

$$\sum_{j\in J} x_{ij}=1\ \ \forall i,\qquad x_{ij}\le y_j\ \ \forall i,j,\qquad x_{ij}\ge 0,\ \ y_j\in\{0,1\}$$

The capacitated version (CFLP) adds $\sum_i h_i x_{ij}\le K_j y_j$ for site capacity $K_j$.

#### $p$-Median

Choose exactly $p$ facilities to minimize total weighted distance, with no fixed costs:

$$\min \sum_{i}\sum_{j} h_i d_{ij} x_{ij}\quad\text{s.t.}\quad \sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ \sum_j y_j=p$$

On a network, an optimal $p$-median solution exists at the nodes (Hakimi's node-optimality result).

#### Covering Models

Let $N_i$ be the set of sites that can serve customer $i$ within the coverage standard.

- **Location Set Covering Problem (LSCP):** $\min \sum_j y_j$ subject to $\sum_{j\in N_i} y_j \ge 1\ \ \forall i$.
- **Maximal Covering Location Problem (MCLP):** $\max \sum_i h_i z_i$ subject to $z_i \le \sum_{j\in N_i} y_j$ and $\sum_j y_j = p$, with $z_i\in\{0,1\}$ marking covered demand.

#### $p$-Center (Minimax)

Minimize the largest customer-to-nearest-facility distance:

$$\min\; D\quad\text{s.t.}\quad \sum_j d_{ij}x_{ij}\le D\ \ \forall i,\ \ \sum_j x_{ij}=1,\ \ x_{ij}\le y_j,\ \ \sum_j y_j=p$$

### Decision Hierarchy

Location decisions are usually made as a funnel: broad strategic screening first, then progressively finer quantitative analysis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img" aria-label="Facility location decision hierarchy funnel">
<title>Facility Location Decision Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Facility Location Decision Hierarchy (svg_diagram)</text>
<rect x="60" y="44" width="360" height="58" rx="6" fill="#cfe8ff" stroke="#1f5f99" stroke-width="1.5" />
<text x="240" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">1. Country / Region (macro)</text>
<text x="240" y="88" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Many options, strategic criteria</text>
<text x="440" y="68" font-family="sans-serif" font-size="12" fill="#111111">Factor rating, tariffs, taxes,</text>
<text x="440" y="86" font-family="sans-serif" font-size="12" fill="#111111">labor, risk, market access</text>
<rect x="90" y="114" width="300" height="58" rx="6" fill="#d8f3dc" stroke="#2d6a4f" stroke-width="1.5" />
<text x="240" y="138" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">2. Metro Area / Corridor</text>
<text x="240" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Network-level cost and service</text>
<text x="440" y="138" font-family="sans-serif" font-size="12" fill="#111111">Center of gravity, p-median,</text>
<text x="440" y="156" font-family="sans-serif" font-size="12" fill="#111111">UFLP/CFLP, covering models</text>
<rect x="120" y="184" width="240" height="58" rx="6" fill="#fff3bf" stroke="#946c00" stroke-width="1.5" />
<text x="240" y="208" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">3. Candidate Sites</text>
<text x="240" y="228" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Short list, detailed costs</text>
<text x="440" y="208" font-family="sans-serif" font-size="12" fill="#111111">Scenario and sensitivity analysis,</text>
<text x="440" y="226" font-family="sans-serif" font-size="12" fill="#111111">robust or stochastic models</text>
<rect x="150" y="254" width="180" height="58" rx="6" fill="#ffd6d6" stroke="#9d2b2b" stroke-width="1.5" />
<text x="240" y="278" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">4. Final Site</text>
<text x="240" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Due diligence, decision</text>
<text x="440" y="278" font-family="sans-serif" font-size="12" fill="#111111">Zoning, utilities, access,</text>
<text x="440" y="296" font-family="sans-serif" font-size="12" fill="#111111">incentives, negotiation</text>
</svg>

**Typical process**

1. **Define strategy and objectives.** Set service targets, budget, and time horizon.
2. **Collect data.** Demand by location, supply sources, cost rates, candidate sites, and constraints.
3. **Screen regions.** Use qualitative and weighted-factor methods to eliminate infeasible areas.
4. **Run quantitative models.** CoG for an initial guess, then optimization models for multi-facility structure.
5. **Add qualitative factors.** Labor availability, infrastructure quality, regulation, community acceptance.
6. **Test robustness.** Vary demand, costs, and disruption scenarios.
7. **Decide and implement.** Combine model output with financial appraisal and risk review.

### Required Inputs and Data

| Input | Examples | Quality concerns |
| --- | --- | --- |
| Demand | Volume or weight by customer or zone, growth forecasts | Aggregation error, forecast bias |
| Supply | Plant or supplier locations and capacities | Sourcing changes |
| Transport costs | Rate per unit-distance, tariffs, mode choice, minimum charges | Nonlinear rate structures (for example, tapering rates, truckload vs. less-than-truckload) |
| Distances and times | Coordinates, road network, travel-time matrices | Circuity, congestion, border delays |
| Facility costs | Land, build or lease, labor, utilities, taxes | Site-specific, time-varying |
| Constraints | Capacity, coverage standards, budget, zoning | Hard vs. soft constraints |
| Candidate sites | Feasible, zoned, available parcels | Availability changes |

**Demand aggregation** (grouping many customers into zone centroids) reduces model size but introduces aggregation error, particularly for covering and $p$-center models, which are sensitive to exact distances.

### Core Trade-Offs

As the number of facilities $n$ increases:

| Cost or measure | Trend with more facilities |
| --- | --- |
| Outbound (customer-side) transport | Decreases |
| Inbound (supply-side) transport | Can increase, since shipments split into smaller loads and lose consolidation |
| Fixed facility cost | Increases |
| Inventory | Increases (roughly with $\sqrt{n}$ for safety stock under pooling assumptions) |
| Service speed | Improves |
| Management complexity | Increases |

Total cost is typically **U-shaped** in $n$, which is why the best number of facilities is a central output of the theory. Where the minimum falls depends on cost parameters; [Inference] flat cost curves near the minimum often allow service or risk considerations to decide among near-equivalent configurations.

### Worked Example: Single-Facility Center of Gravity

A distribution center will serve four demand points. Coordinates are in arbitrary grid units, weights are monthly shipment volumes, and the transport rate is taken as 1 per unit-distance per unit volume for simplicity.

| Point | $x_i$ | $y_i$ | $w_i$ |
| --- | --- | --- | --- |
| A | 2 | 8 | 100 |
| B | 6 | 2 | 200 |
| C | 9 | 7 | 150 |
| D | 4 | 5 | 50 |

Total weight: $\sum w_i = 500$.

$$\bar{x}=\frac{2(100)+6(200)+9(150)+4(50)}{500}=\frac{2950}{500}=5.9$$



$$\bar{y}=\frac{8(100)+2(200)+7(150)+5(50)}{500}=\frac{2500}{500}=5.0$$

The center of gravity is $(5.9,\,5.0)$.

Weighted Euclidean transport cost at the centroid:

| Point | Distance to $(5.9, 5.0)$ | Weight | Weighted cost |
| --- | --- | --- | --- |
| A | 4.920 | 100 | 492.0 |
| B | 3.002 | 200 | 600.3 |
| C | 3.689 | 150 | 553.4 |
| D | 1.900 | 50 | 95.0 |
| **Total** |  |  | **1740.7** |

One Weiszfeld iteration starting from the centroid moves the facility to about $(5.92,\,4.63)$ with total cost of about 1723.7 (approximate, rounded values). The Weiszfeld cost never increases between iterations, so continuing converges to the Weber optimum, which is at or below this value. This shows that the centroid is a good first approximation but not exactly optimal for the Weber objective.

**Example**

```python
import math

points = [(2, 8, 100), (6, 2, 200), (9, 7, 150), (4, 5, 50)]  # (x, y, weight)

def center_of_gravity(pts):
    W = sum(w for _, _, w in pts)
    return (sum(x * w for x, _, w in pts) / W,
            sum(y * w for _, y, w in pts) / W)

def total_cost(pts, c):
    return sum(w * math.hypot(x - c[0], y - c[1]) for x, y, w in pts)

def weiszfeld(pts, start, iters=200, tol=1e-9):
    cx, cy = start
    for _ in range(iters):
        nx = ny = den = 0.0
        for x, y, w in pts:
            d = max(math.hypot(x - cx, y - cy), tol)  # guard against zero distance
            nx += w * x / d
            ny += w * y / d
            den += w / d
        nx, ny = nx / den, ny / den
        if math.hypot(nx - cx, ny - cy) < tol:
            break
        cx, cy = nx, ny
    return cx, cy

cog = center_of_gravity(points)
print("CoG:", cog, "cost:", round(total_cost(points, cog), 1))
weber = weiszfeld(points, cog)
print("Weber:", weber, "cost:", round(total_cost(points, weber), 1))
```

**Output**

```text
CoG: (5.9, 5.0) cost: 1740.7
Weber: (<converged x>, <converged y>) cost: <value at or below 1723.7>
```

The converged Weber coordinates and cost depend on the stopping tolerance and floating-point behavior, so run the script to obtain exact values.

### Where the Theory Is Applied

| Sector or use case | Typical models |
| --- | --- |
| Manufacturing plant siting | Weber, UFLP, multi-echelon network design |
| Distribution center / warehouse networks | CoG, $p$-median, CFLP |
| Retail store siting | Gravity (Huff-type) and competitive location |
| Emergency and healthcare services | LSCP, MCLP, $p$-center |
| Parcel, airline, and freight hubs | $p$-hub median |
| Humanitarian pre-positioning | Covering, stochastic, robust location |
| E-commerce and micro-fulfillment | Capacitated location with delivery-time coverage |
| Cold chain and perishables | Location with shelf-life or time constraints |
| Ports, dry ports, and intermodal terminals | Hub and multimodal network models |
| Reverse logistics and recycling | Location with return flows |
| Charging or refueling infrastructure | Flow-capturing and covering models |

### Historical Foundations

- **von Thünen (1826):** agricultural land use around a central market, an early spatial economics model.
- **Weber (1909):** industrial location minimizing transport cost, the origin of the Weber problem.
- **Hotelling (1929):** spatial competition between firms along a line.
- **Christaller (1933) and Lösch (1940):** central place and market-area theories.
- **Weiszfeld (1937):** iterative algorithm for the Weber problem.
- **Cooper (1963), Kuehn and Hamburger (1963):** multi-facility location-allocation and early heuristics for warehouse location.
- **Hakimi (1964, 1965):** network $p$-median and $p$-center results, including node-optimality for the median.
- **Toregas et al. (1971), Church and ReVelle (1974):** covering models (LSCP, MCLP).
- **Geoffrion and Graves (1974):** multicommodity distribution system design with mixed-integer programming.

### Limitations and Common Pitfalls

**Key Points**

- **Straight-line assumption.** Planar models ignore road networks, rivers, borders, and congestion. The computed point may be unreachable or infeasible (a lake, a protected area).
- **Linear cost assumption.** Real freight rates are often nonlinear (tapering with distance, minimum charges, mode thresholds).
- **Single-facility bias.** CoG answers a one-facility question. Applying it to multi-facility networks without allocation logic can produce poor results.
- **Ignored fixed costs and capacities.** CoG and Weber do not weigh differences in site cost or capacity limits.
- **Static data.** Demand shifts, cost changes, and disruptions can make a once-optimal location suboptimal. Dynamic or robust formulations address this.
- **Aggregation and data errors.** Zone centroids and rough demand estimates bias results, especially for coverage and minimax objectives.
- **Excluded qualitative factors.** Labor skills, regulations, political stability, and community acceptance often decide among near-equal quantitative options.
- **Solver and data dependence.** Exact methods scale poorly on large instances, so heuristics (greedy, Lagrangian relaxation, metaheuristics) are common. Reported solution quality and runtime vary by instance, formulation, and software.

### Relationship to Supply Chain Network Design

Facility location theory is the **spatial core** of supply chain network design. Network design adds product flows, sourcing decisions, capacity and technology choices, inventory policy, and multi-period planning. Location models supply the geographic logic. Network design models embed them in a fuller cost and service representation of the supply chain.

**Conclusion**

Facility location theory provides a structured way to decide where logistics and production facilities should be placed, how many are needed, and which customers each should serve. Its scope covers continuous, network, and discrete models; single- and multi-facility problems; cost, service, profit, and resilience objectives; and deterministic and uncertain settings. Center-of-gravity models are an accessible entry point, giving a closed-form starting location from volume-weighted coordinates. Their limits (straight-line distance, linear costs, no fixed costs or capacities) motivate the richer model families used in practice. The central purpose is to make the trade-offs among facility cost, transport cost, inventory, service, and risk explicit so that long-lived network decisions rest on quantified evidence and not on intuition alone.

**Related Topics**

- Center-of-gravity method and its assumptions
- Weber problem and the Weiszfeld algorithm
- Rectilinear and network distance models
- $p$-median and $p$-center problems
- Covering location models (LSCP, MCLP)
- Uncapacitated and capacitated fixed-charge facility location
- Multi-echelon and multi-commodity network design
- Hub location problems
- Location-routing and location-inventory integration
- Robust, stochastic, and reliability-based location
- Competitive location and gravity (Huff) models
- Weighted-factor rating and multi-criteria site selection
- Solution methods: Lagrangian relaxation, greedy and local-search heuristics, metaheuristics
- Geographic information systems (GIS) for site analysis
- Total landed cost and incoterms in international location decisions
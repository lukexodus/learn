## Limitations of Classical Theories in Modern Logistics


### Overview

Classical location theory (Von Thünen land-use rings, Weber least-cost industrial location, Hotelling spatial competition, Christaller central place theory, Lösch's economic landscape) and its logistics descendant, the **center-of-gravity (CoG) method**, give closed-form or near-closed-form answers to the question "where should a facility go?". They do this by assuming a simplified world: a uniform plane, straight-line distances, linear transport cost, a single facility and a single product. Modern logistics networks violate nearly every one of these assumptions.

This reference documents each limitation, shows where it comes from mathematically, quantifies it with verified numerical examples, and maps it to the model families that replace or supplement the classical approach.

**Key Points**

- Classical models are best seen as **screening and intuition tools**, not decision-grade optimizers.
- The CoG formula is the exact minimizer of a *squared*-distance objective, not of true transport cost.
- Real cost structures (tapering rates, minimum charges, fixed terminal costs, inventory, risk) change both the *location* and the *number* of facilities.
- Service-time constraints (same-day or next-day delivery) turn location into a **covering** problem that cost-minimizing centroid logic cannot represent.
- The classical optimum is often a *flat* optimum: cost differences between nearby sites are small, so the non-transport factors usually decide.

### Classical Baseline

#### Refresher of the Models

| Model | Origin | Core question | Key assumptions |
| --- | --- | --- | --- |
| Von Thünen land-use model | 1826 | How does distance to a market organize land use and rent? | Single central market, uniform plain, transport cost proportional to weight and distance |
| Weber least-cost location | 1909 | Where should a plant sit to minimize transport (plus labor and agglomeration) cost? | Fixed market and raw-material points, Euclidean distance, linear cost, fixed input coefficients |
| Hotelling spatial competition | 1929 | Where do competing sellers locate on a line? | Uniform consumers, inelastic demand, fixed prices, linear transport cost |
| Christaller central place theory | 1933 | How are the size and spacing of service centers organized? | Uniform population and purchasing power, isotropic plane, consumers visit the nearest center |
| Lösch economic landscape | 1940 | What is the profit-maximizing spatial equilibrium of market areas? | Uniform demand density, homogeneous plain, free entry |
| Center-of-gravity method | Logistics adaptation | Where should a single facility go given weighted demand points? | Point demands, Euclidean plane, weights represent volume |

#### Mathematical Core

The **Weber problem** finds the point $x$ minimizing weighted Euclidean distance to $m$ points $a_i$ with weights $w_i$:

$$\min_{x\in\mathbb{R}^2} f(x)=\sum_{i=1}^{m} w_i\,\lVert x-a_i\rVert_2$$

The **center-of-gravity** solution is the weighted centroid:

$$x^{CG}=\frac{\sum_{i=1}^{m} w_i a_i}{\sum_{i=1}^{m} w_i}$$

$x^{CG}$ is the exact minimizer of $\sum_i w_i\lVert x-a_i\rVert_2^2$ (squared distance). It is **not** the minimizer of the Weber objective above. The Weber minimizer has no closed form in general and is computed with the **Weiszfeld iteration**:

$$x^{(k+1)}=\frac{\sum_{i} w_i a_i/\lVert x^{(k)}-a_i\rVert}{\sum_{i} w_i/\lVert x^{(k)}-a_i\rVert}$$

The iteration is undefined if an iterate coincides with a demand point $a_i$. A demand point $a_k$ is itself the Weber optimum when its weight dominates the pull of all other points:

$$\left\lVert \sum_{i\ne k} w_i\,\frac{a_i-a_k}{\lVert a_i-a_k\rVert}\right\rVert \le w_k$$

### Assumption Audit

| Classical assumption | Modern reality | Consequence for the model |
| --- | --- | --- |
| Isotropic plane, Euclidean distance | Road, rail, sea and air networks with barriers, tolls, congestion and one-way constraints | Biased distances; the continuous optimum may be infeasible (water, mountains, protected land) |
| Cost proportional to weight × distance | Tapering rates, step functions, minimum charges, dimensional weight, backhaul imbalance, FTL/LTL thresholds | Wrong site ranking; objective becomes non-convex |
| Transport cost is the dominant cost | Inventory, labor, rent, taxes, tariffs, carbon cost and risk often dominate for high-value goods | Transport-only optimum is not the total-cost optimum |
| One facility, one product, one stage | Multi-echelon networks, hubs, cross-docks, omnichannel fulfillment, reverse flows | Allocation and consolidation effects are invisible |
| Deterministic, static demand | Volatile, seasonal, channel-shifting demand; 10–30 year facility lifetimes | Decisions are fragile to forecast error |
| Single objective (cost) | Cost, service time, emissions, resilience, regulatory constraints | Pareto trade-offs cannot be expressed |
| Consumers travel to the center | Goods travel to consumers (e-commerce, quick commerce) | Threshold and range logic of central place theory is weakened |
| Fixed prices, inelastic demand | Endogenous delivery pricing, platform competition | Hotelling-type equilibria no longer hold |

(svg_diagram) The figure below shows how the CoG point and the true Weber optimum differ on a small four-point instance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 360" role="img" font-family="sans-serif">
<title>Center-of-Gravity vs Weber Optimum (svg_diagram)</title>
<text x="210" y="22" text-anchor="middle" font-size="13" fill="currentColor">Center-of-Gravity vs Weber Optimum (svg_diagram)</text>
<rect x="30" y="36" width="350" height="290" fill="none" stroke="currentColor" stroke-opacity="0.35" />
<line x1="232" y1="118" x2="40" y2="310" stroke="currentColor" stroke-opacity="0.45" stroke-dasharray="4 3" />
<line x1="232" y1="118" x2="360" y2="310" stroke="currentColor" stroke-opacity="0.45" stroke-dasharray="4 3" />
<line x1="232" y1="118" x2="40" y2="54" stroke="currentColor" stroke-opacity="0.45" stroke-dasharray="4 3" />
<line x1="149" y1="156" x2="226" y2="122" stroke="#d9534f" stroke-width="1.5" stroke-dasharray="2 3" />
<circle cx="40" cy="310" r="6" fill="#4a90d9" />
<circle cx="360" cy="310" r="6" fill="#4a90d9" />
<circle cx="40" cy="54" r="6" fill="#4a90d9" />
<circle cx="232" cy="118" r="8" fill="#2e9e5b" />
<polygon points="149,148 157,156 149,164 141,156" fill="#d9534f" />
<text x="50" y="300" font-size="11" fill="currentColor">A (0,0) w=100</text>
<text x="352" y="300" font-size="11" text-anchor="end" fill="currentColor">B (100,0) w=50</text>
<text x="50" y="72" font-size="11" fill="currentColor">C (0,80) w=150</text>
<text x="244" y="108" font-size="11" fill="currentColor">D (60,60) w=200</text>
<text x="244" y="122" font-size="11" fill="currentColor">Weber optimum, cost 21,578</text>
<text x="149" y="182" font-size="11" text-anchor="middle" fill="currentColor">CoG (34,48), cost 22,693</text>
<text x="210" y="346" font-size="11" text-anchor="middle" fill="currentColor">Euclidean objective gap of CoG: 5.17%</text>
</svg>

### Limitation 1: Geometry (Euclidean Plane vs Real Networks)

#### The Problem

Classical models measure distance along straight lines. Real freight moves on networks, so the effective distance is longer and direction-dependent.

- **Circuity factor:** network distance is commonly approximated as $d_{net}\approx \kappa\, d_{Euclid}$, with $\kappa$ often cited in the range of roughly 1.2–1.4. The value varies by region, network density and terrain.
- **$\ell_p$ distance:** road distance is sometimes modeled as $d_p=(|\Delta x|^p+|\Delta y|^p)^{1/p}$. Empirical fits for road networks commonly land between about $p=1.5$ and $p=1.8$, depending on the study region.
- **Travel time vs distance:** congestion, tolls, speed limits, ferries and time-of-day effects make time, not distance, the real impedance.
- **Feasibility:** the continuous optimum can fall in a lake, a floodplain, a protected area or a residential zone.

#### The Metric Changes the Answer

For the rectilinear ($\ell_1$) metric the problem **separates by axis**, and the optimum is a pair of *weighted medians*. This is a different answer from the centroid, and it can be non-unique.

**Example**

Using the four demand points $A(0,0)$ with $w=100$, $B(100,0)$ with $w=50$, $C(0,80)$ with $w=150$ and $D(60,60)$ with $w=200$:

- Total weight is 500, so $x^{CG}=(17000/500,\;24000/500)=(34,48)$.
- Weighted median of $x$: cumulative weight reaches exactly half (250) at $x=0$, so any $x\in[0,60]$ is optimal.
- Weighted median of $y$: $y=60$.

| Location | Euclidean cost | Rectilinear cost |
| --- | --- | --- |
| CoG $(34,48)$ | 22,693 | 31,400 |
| $D=(60,60)$ | 21,578 | 29,000 |
| $(0,60)$ | 26,831 | 29,000 |

Under the rectilinear metric the optimal set is a whole segment, and the CoG is about 8.3% worse than the optimum. The segment endpoints $(60,60)$ and $(0,60)$ tie under $\ell_1$ but differ by roughly 24% under the Euclidean metric. **The "optimal" site depends on the distance metric**, so the metric must be validated against real routing data.

**Key Points**

- Build travel-time or distance matrices from routing engines or GIS network analysis, not from coordinates.
- Restrict the search to a **discrete candidate set** of zoned, serviceable, purchasable sites.
- Calibrate $\kappa$ or $p$ per region instead of using a global constant.

### Limitation 2: Cost Structure (Linear, Distance-Proportional Cost)

Weber's formulation assumes cost $= t\cdot w\cdot d$. Real freight pricing departs from this in several ways.

| Real pricing feature | Effect on location logic |
| --- | --- |
| Tapering (economies of distance), e.g. $c(d)=f+r\,d^{\beta}$ with $0<\beta<1$ | Concave cost; long hauls are relatively cheap, so consolidation and fewer facilities become attractive |
| Fixed per-shipment or terminal handling cost | Cost is not zero at zero distance; distance-only models understate the cost of many small shipments |
| Step functions and minimum charges (zone pricing, FTL vs LTL breakpoints) | Discontinuities; small moves can change cost sharply |
| Dimensional (volumetric) weight in parcel and air freight | Cost depends on cube, not just mass; "weight" in the model is the wrong weight |
| Backhaul imbalance | Inbound and outbound rates differ; the same weight on two flows is not equally costly |
| Mode choice (road, rail, ocean, air) | Cost depends on infrastructure access, not only on distance |

**Mathematical consequence.** With a concave increasing function $g$ of distance, the objective $\sum_i w_i\,g(\lVert x-a_i\rVert)$ is generally **non-convex**. The convergence guarantees of the Weiszfeld iteration then no longer apply, and local minima can appear. Multi-start search or discrete enumeration of candidate sites is the safer approach. Exact behavior depends on the parameters.

**Weber's material index and weight-loss logic.** Weber's classification of materials as *ubiquitous* or *localized*, and his weight-loss ratio, assume that weight drives transport cost and that inputs are used in fixed proportions. Two refinements are well established in the location literature: Isard and Moses extended the theory to factor substitution (Moses, 1958), and modern value-dense goods (electronics, pharmaceuticals) often have transport as a small share of landed cost. The share varies widely by industry, and for such goods time, inventory and risk dominate.

### Limitation 3: Missing Cost Components and the Facility-Count Trade-off

#### Total-Cost View

A realistic objective is:

$$TC = \underbrace{T}_{\text{transport}} + \underbrace{F}_{\text{facility fixed}} + \underbrace{H}_{\text{handling}} + \underbrace{I}_{\text{inventory}} + \underbrace{L}_{\text{labor, rent, tax}} + \underbrace{E}_{\text{emissions}} + \underbrace{R}_{\text{risk}}$$

The CoG method optimizes only a rough proxy of $T$ for a single facility. It cannot say *how many* facilities to open.

#### Square-Root Law of Inventory Pooling

If a system with total daily demand standard deviation $\sigma$ is split equally across $n$ facilities with independent demands, each facility sees standard deviation $\sigma/\sqrt{n}$. With replenishment lead time $L$ (days) and service factor $z$, the total safety stock is:

$$SS(n)=n\cdot z\,\frac{\sigma}{\sqrt{n}}\sqrt{L}=z\,\sigma\sqrt{L}\,\sqrt{n}$$

Safety stock therefore grows with $\sqrt{n}$ (the **square-root law**, which assumes independence and equal splits). Transport cost falls with more facilities, while fixed and inventory cost rise.

#### Stylized Facility-Count Model

For uniformly distributed demand over area $A$ and well-placed facilities, average Euclidean distance to the nearest facility scales as $\bar d\approx k\sqrt{A/n}$, with $k\approx0.377$ for roughly circular service areas. With annual volume $D$ and a rate $r$ per unit-km:

$$TC(n)=\underbrace{r\,D\,k\sqrt{A}}_{a}\,n^{-1/2}+F\,n+\underbrace{z\,\sigma\sqrt{L}\,h}_{c}\,n^{1/2}$$

Without the inventory term ($c=0$), setting $dTC/dn=0$ gives the closed form:

$$n^*=\left(\frac{a}{2F}\right)^{2/3}$$

With $c>0$ there is no closed form, and the optimum shifts to fewer facilities.

**Example (Python, executed)**

The parameters are illustrative assumptions: $D=2{,}000{,}000$ units/yr, $r=\$0.01$ per unit-km, $A=400{,}000$ km², $F=\$600{,}000$ per facility per year, $\sigma=1500$ units/day, $L=9$ days, $z=1.65$, $h=\$40$ per unit per year.

```python
import numpy as np

# ---------- Part 1: CoG vs Weber optimum ----------
pts = np.array([[0,0],[100,0],[0,80],[60,60]], float)
w = np.array([100,50,150,200], float)

def cog(p, w):
    return (w[:,None]*p).sum(0)/w.sum()

def euclid_cost(x, p, w):
    return float((w*np.linalg.norm(p-x,axis=1)).sum())

def weiszfeld(p, w, tol=1e-10, max_iter=100000):
    x = cog(p, w)
    for k in range(max_iter):
        d = np.linalg.norm(p-x,axis=1)
        if np.any(d < 1e-9):
            return x, k, "hit demand point"
        wd = w/d
        x_new = (wd[:,None]*p).sum(0)/wd.sum()
        if np.linalg.norm(x_new-x) < tol:
            return x_new, k, "converged"
        x = x_new
    return x, max_iter, "max_iter"

def is_optimal_at_point(k, p, w):
    others = [i for i in range(len(p)) if i != k]
    v = sum(w[i]*(p[i]-p[k])/np.linalg.norm(p[i]-p[k]) for i in others)
    return float(np.linalg.norm(v)), float(w[k])

x_cog = cog(pts, w)
x_w, it, status = weiszfeld(pts, w)
print("CoG:", x_cog, "cost", round(euclid_cost(x_cog, pts, w),1))
print("Weiszfeld:", np.round(x_w,3), "iters", it, status, "cost", round(euclid_cost(x_w, pts, w),1))
print("Optimality check at D:", is_optimal_at_point(3, pts, w))
print("cost at D:", round(euclid_cost(pts[3], pts, w),1))
print("gap %:", round(100*(euclid_cost(x_cog,pts,w)/euclid_cost(pts[3],pts,w)-1),2))

# ---------- Part 2: number of facilities ----------
D = 2_000_000; r = 0.01; k = 0.377; A = 400_000
F = 600_000; sigma = 1500; L = 9; z = 1.65; h = 40
a = r*D*k*np.sqrt(A)
c = z*sigma*np.sqrt(L)*h
print("a =", round(a), "c =", round(c))
def tc(n, inv=True):
    return a/np.sqrt(n) + F*n + (c*np.sqrt(n) if inv else 0)
for n in range(1,7):
    print(n, round(tc(n,False)/1e6,3), round(tc(n,True)/1e6,3))
print("closed-form n* (no inv):", round((a/(2*F))**(2/3),2))
```

**Output**

```text
CoG: [34. 48.] cost 22693.3
Weiszfeld: [60. 60.] iters 1061 converged cost 21577.7
Optimality check at D: (196.30915912339822, 200.0)
cost at D: 21577.7
gap %: 5.17
a = 4768715 c = 297000
1 5.369 5.666
2 4.572 4.992
3 4.553 5.068
4 4.784 5.378
5 5.133 5.797
6 5.547 6.274
closed-form n* (no inv): 2.51
```

**Interpretation**

- The Weber optimum coincides with demand point $D$, because $196.3\le 200$ satisfies the dominance condition. The Weber optimum stays at $D$ for any $w_D\ge196.3$ (others fixed), while the CoG moves continuously with every weight. The CoG is 5.17% worse on the true Euclidean objective.
- Weiszfeld took 1,061 iterations at tolerance $10^{-10}$. Convergence is slow when the optimum sits on a demand point.
- Costs below are in millions of dollars per year. Excluding inventory, $n=3$ minimizes cost (4.553). Including the square-root-law inventory term, $n=2$ minimizes cost (4.992). A transport-plus-fixed-cost model therefore recommends a larger network than the total-cost model.

| $n$ | Transport + fixed ($M/yr) | Plus safety-stock cost ($M/yr) |
| --- | --- | --- |
| 1 | 5.369 | 5.666 |
| 2 | 4.572 | 4.992 |
| 3 | 4.553 | 5.068 |
| 4 | 4.784 | 5.378 |
| 5 | 5.133 | 5.797 |
| 6 | 5.547 | 6.274 |

These numbers come from a stylized model with assumed parameters, and real results depend on actual demand distribution, correlation across regions and cost data.

### Limitation 4: Demand Representation

**Aggregation error.** Classical and CoG models place demand at point locations, which usually are centroids of zones, ZIP codes or municipalities. Replacing many customers by one point introduces distance-measurement error that is documented in the location-science literature (e.g., Hillsman and Rhoda, 1978; Current and Schilling, 1987). Errors grow with zone size and with proximity to a facility.

**Point estimates of weights.** The CoG treats weights as known constants. In practice:

- Demand is stochastic, seasonal and promotion-driven.
- E-commerce and omnichannel mix shifts demand geographically.
- Weights in the CoG are often historical volume, not forecast volume.

**Sticky vs smooth response.** As the example above shows, the CoG moves smoothly with every weight change, while the Weber optimum can remain pinned at a demand point across a wide weight range and then jump. Sensitivity analysis must therefore be run on the model actually used for the decision, not assumed from the CoG.

**Time horizon.** Facilities last 10–30 years or more, and demand patterns change faster. Static models give no way to hedge against future shifts.

**Key Points**

- Use disaggregated demand (individual addresses or small grid cells) where data allows.
- Test sensitivity of the decision to ±X% demand changes by region.
- Use scenario analysis, stochastic programming or robust optimization for long-lived assets.

### Limitation 5: Service Level and Time-Based Competition

Cost-minimizing models treat all customers as equally acceptable to serve at any distance. Modern fulfillment promises (same-day, next-day, two-hour) impose **maximum-distance or maximum-time constraints**:

$$t_{ij}\le T_{max}\quad\text{for every assigned pair }(i,j)$$

This converts the problem from a median-type problem into a **covering** or **center-type** problem.

| Problem family | Objective | Typical use |
| --- | --- | --- |
| $p$-median | Minimize weighted total distance | Cost-focused network design |
| $p$-center | Minimize the maximum distance, $\min\max_i d(i,x)$ | Emergency or time-critical service |
| Set covering | Minimum facilities so every customer is within $T_{max}$ | Guaranteed service radius |
| Maximal covering (MCLP) | Maximize covered demand for $p$ facilities | Budget-limited coverage |

**Example.** With a 75-unit coverage radius in the four-point instance, the CoG at $(34,48)$ fails to cover $B$ (distance ≈ 81.6), and the Weber optimum at $D$ fails to cover $A$ (distance ≈ 84.9). No single facility satisfies the service constraint, and the problem must become a multi-facility one.

### Limitation 6: Multi-Echelon, Multi-Commodity and Network Structure

The CoG answers a *single-facility, single-stage* question. Real networks have several layers and interacting flows.

- **Multi-echelon:** plants → regional DCs → cross-docks → last-mile depots. The location of one tier changes the best location of another.
- **Hub-and-spoke:** inter-hub links carry consolidated flow at a discount. In hub location models, cost for a route $i\to k\to m\to j$ is $\chi\,d_{ik}+\alpha\,d_{km}+\delta\,d_{mj}$, where $\alpha<1$ is the inter-hub discount factor.
- **Multi-facility location-allocation:** with several facilities, customers must also be assigned to them. The alternating location-allocation heuristic (Cooper, 1963) generalizes the Weber problem, but it reaches local optima and is sensitive to starting points.
- **Multi-commodity, shared-capacity flows:** products share trucks, docks and storage, so costs are not separable by product.
- **Reverse logistics:** returns, recycling and refurbishment add flows in the opposite direction with different cost structures.
- **Joint decisions:** location, inventory and routing interact (e.g., inventory-location models such as Daskin, Coullard and Shen, 2002; location-routing problems).

### Limitation 7: Competition, Market Structure and Spatial Theories

#### Hotelling

Hotelling's result of *minimum differentiation* (two sellers cluster at the center) relies on fixed prices and inelastic demand. d'Aspremont, Gabszewicz and Thisse (1979) showed that when firms choose prices as well, the equilibrium fails to exist for nearby firms under linear transport costs, and that with quadratic transport costs firms prefer *maximum* differentiation. Modern delivery competition, with endogenous delivery fees, platform pricing and service-time promises, is closer to the price-competition case than to Hotelling's original setting.

#### Central Place Theory and Lösch

- Christaller's hexagonal hierarchies (marketing, transport and administrative principles with $K=3,4,7$) assume that consumers *travel to* the nearest center and that purchasing power is uniform.
- E-commerce, quick-commerce and ICT decouple retail from consumer travel, so the **range** and **threshold** of a good depend on delivery capability rather than on customer trips.
- The nested-hierarchy idea can still serve as a heuristic for tiering a distribution network (central DC, regional hubs, local depots), though that use is an interpretation, not a validated prediction of the theory.

#### Von Thünen

Single-market bid-rent rings do not capture multiple demand nuclei, zoning, highway access or labor availability. A well-documented phenomenon often called **logistics sprawl** (relocation of warehouses to metropolitan peripheries as urban land costs rise) is consistent with rent gradients in direction, but its pattern is driven by land-use regulation, highway interchanges and labor pools that the classical model omits.

**Agglomeration.** Classical models usually treat facilities independently. Real logistics clusters (logistics parks, port-adjacent zones, retail clusters) arise from shared infrastructure, labor pools and carrier density, which are positive externalities that a centroid cannot represent.

### Limitation 8: Externalities, Policy, Risk and Sustainability

| Factor | Why classical models miss it | Typical modeling extension |
| --- | --- | --- |
| Tariffs, duties, free-trade zones, tax incentives | Costs depend on jurisdiction, not distance | Add location-specific fixed and variable terms; scenario analysis |
| Labor market and wages | Weber's labor-cost isoquants treat labor as a simple differential | Include wage, availability and turnover by site |
| Zoning, permits, local regulation | Feasibility is binary and geographic | Candidate-site screening before optimization |
| Carbon and low-emission-zone policy | Emissions scale with load, distance and mode | Add $\tau\cdot e\cdot w\cdot d$ or constraints |
| Disruption risk (port closure, flood, labor action) | Expected cost depends on failure probability and backup | Reliability location models (e.g., Snyder and Daskin, 2005); robust optimization |
| Currency and lead-time variability | Costs are random and correlated | Stochastic programming |

### Limitation 9: Static, Deterministic, Single-Objective Formulation

Classical models give one number for one objective at one time. Modern network design requires:

- **Multi-objective analysis:** cost, service, emissions and resilience form a Pareto frontier. Multi-criteria methods (e.g., AHP, TOPSIS) and explicit trade-off curves help.
- **Uncertainty handling:** scenario-based stochastic programming, robust optimization or simulation.
- **Dynamics:** phased expansion, flexible leases and option value of waiting.

(mermaid) The following diagram links each assumption to its modern failure mode and replacement method.

```mermaid
flowchart TD
    A1["Isotropic plane, Euclidean distance"] --> B1["Road networks, barriers, congestion"] --> C1["Infeasible or biased optimum"] --> D1["Travel-time matrices, GIS, discrete candidate sites"]
    A2["Linear cost per unit weight and distance"] --> B2["Tapering, steps, minimum charges, backhaul"] --> C2["Wrong site ranking, non-convex objective"] --> D2["Piecewise or concave cost models, MILP"]
    A3["Transport-only objective"] --> B3["Inventory, rent, labor, tax, carbon"] --> C3["Facility count and location misjudged"] --> D3["Total landed cost, inventory-location models"]
    A4["Single facility, single stage"] --> B4["Multi-echelon networks, hubs, omnichannel"] --> C4["Allocation and consolidation ignored"] --> D4["Location-allocation, hub location, location-routing"]
    A5["Deterministic static demand"] --> B5["Volatility, disruption, long asset life"] --> C5["Fragile decisions"] --> D5["Stochastic, robust, scenario-based design"]
    A6["Single cost objective"] --> B6["Service time, emissions, resilience"] --> C6["Hidden trade-offs"] --> D6["Covering models, multi-objective optimization"]
```

### Worked Example: Discrete Candidates, Concave Rates and Coverage

This second script contrasts the CoG location with a **discrete, constraint-aware** evaluation. Parameters are illustrative assumptions:

- Network distance uses a circuity factor of 1.25.
- Cost per shipment is $8+0.9\,d^{0.9}$ (concave, with a fixed component).
- Each customer must be within 85 km of its assigned facility.
- Candidate site $S_1$ is the CoG location but is flagged infeasible (for example, a floodplain).
- Annual volumes are in shipments.

```python
import itertools, numpy as np

demand = {"A":(0,0,10_000), "B":(100,0,5_000), "C":(0,80,15_000), "D":(60,60,20_000)}
cands  = {"S1":(34,48,400_000,False),  # CoG location, flagged infeasible (e.g., floodplain)
          "S2":(60,60,520_000,True),
          "S3":(20,50,380_000,True),
          "S4":(45,30,350_000,True),
          "S5":(80,20,300_000,True)}
CIRC, F0, R, BETA, MAXD = 1.25, 8.0, 0.9, 0.9, 85.0

def net_d(a, b):
    return CIRC*float(np.hypot(a[0]-b[0], a[1]-b[1]))

def ship_cost(d):          # concave, tapering cost per shipment
    return F0 + R*d**BETA

def evaluate(sites, cover=True):
    fixed = sum(cands[s][2] for s in sites)
    total = fixed; assign = {}
    for k,(x,y,q) in demand.items():
        best = min(sites, key=lambda s: net_d((x,y), cands[s][:2]))
        d = net_d((x,y), cands[best][:2])
        if cover and d > MAXD:
            return None
        total += q*ship_cost(d); assign[k] = best
    return total, assign

feasible = [s for s,v in cands.items() if v[3]]
for label, pool in (("all incl. infeasible S1", list(cands)), ("feasible only", feasible)):
    res = []
    for r in (1,2,3):
        for combo in itertools.combinations(pool, r):
            out = evaluate(combo)
            if out: res.append((out[0], combo, out[1]))
    res.sort()
    print("==", label)
    for t,c,a in res[:3]:
        print(f"  {c}  total={t:,.0f}  assign={a}")
print("Single-site S1 (CoG) without coverage rule:", f"{evaluate(('S1',), cover=False)[0]:,.0f}")
print("Single-site S1 (CoG) with coverage rule  :", evaluate(('S1',), cover=True))
print("Single-site S2 without coverage rule     :", f"{evaluate(('S2',), cover=False)[0]:,.0f}")
```

**Output**

```text
== all incl. infeasible S1
  ('S2', 'S3', 'S5')  total=2,524,815  assign={'A': 'S3', 'B': 'S5', 'C': 'S3', 'D': 'S2'}
  ('S2', 'S4')  total=2,586,494  assign={'A': 'S4', 'B': 'S4', 'C': 'S2', 'D': 'S2'}
  ('S1', 'S5')  total=2,617,105  assign={'A': 'S1', 'B': 'S5', 'C': 'S1', 'D': 'S1'}
== feasible only
  ('S2', 'S3', 'S5')  total=2,524,815  assign={'A': 'S3', 'B': 'S5', 'C': 'S3', 'D': 'S2'}
  ('S2', 'S4')  total=2,586,494  assign={'A': 'S4', 'B': 'S4', 'C': 'S2', 'D': 'S2'}
  ('S4',)  total=2,625,245  assign={'A': 'S4', 'B': 'S4', 'C': 'S4', 'D': 'S4'}
Single-site S1 (CoG) without coverage rule: 2,494,786
Single-site S1 (CoG) with coverage rule  : None
Single-site S2 without coverage rule     : 2,466,788
```

**Interpretation**

- Without a coverage rule, the single CoG site costs 2,494,786 against 2,466,788 for the single site at $S_2$, a gap of about 1.1%. This illustrates the **flat-optimum** property: transport-cost differences between nearby sites are small.
- With the 85 km coverage rule, the single CoG site is **infeasible** (customer $B$ lies about 102 km away by network distance). The cheapest feasible network is the three-site solution $\{S_2,S_3,S_5\}$ at 2,524,815.
- The best feasible network costs about 2.4% more than the cheapest unconstrained single site, but it is the only type of solution that satisfies the service promise. The *structure* of the network (one site vs three) is determined by the service constraint, which the centroid method cannot express.
- Brute-force enumeration works only for small candidate sets. Realistic instances use mixed-integer programming or heuristics.

### Integrated Formulation

A model that addresses most of the limitations above is the **capacitated, single-sourced, service-constrained fixed-charge location model with safety stock**. Let $y_j\in\{0,1\}$ indicate that site $j$ is open and $x_{ij}\in\{0,1\}$ indicate that customer $i$ is assigned to site $j$. Let $d_i$ be mean demand, $\sigma_i^2$ demand variance (assumed independent across customers), $K_j$ capacity, $t_{ij}$ travel time and $c_{ij}$ the (possibly concave, network-based) cost of serving $i$ from $j$.

$$\min \sum_j f_j y_j+\sum_i\sum_j d_i\,c_{ij}\,x_{ij}+\sum_j h\,z\sqrt{L\sum_i \sigma_i^2 x_{ij}}$$

subject to:

$$\sum_j x_{ij}=1\quad\forall i,\qquad x_{ij}\le y_j\quad\forall i,j$$



$$\sum_i d_i x_{ij}\le K_j\,y_j\quad\forall j,\qquad x_{ij}=0\ \text{if}\ t_{ij}>T_{max}$$

The square-root term is nonlinear but conic-representable, so mixed-integer second-order cone solvers or Lagrangian methods can handle it. Whether a given solver handles the instance size in practice depends on the data and solver version.

### Extensions That Address Each Limitation

| Limitation | Replacement or complement | Tooling examples |
| --- | --- | --- |
| Euclidean geometry | Network distance, travel-time matrices, $\ell_p$ metrics | GIS network analysis, routing APIs, OpenStreetMap-based engines |
| Linear cost | Piecewise-linear or concave cost, MILP with step costs | MILP solvers, constraint programming |
| Transport-only objective | Total landed cost, inventory-location models | Optimization modeling libraries (e.g., PuLP, Pyomo, OR-Tools) |
| Single facility | $p$-median, UFLP, CFLP, location-allocation | MILP or heuristics (Teitz-Bart, Lagrangian) |
| No service constraint | Set covering, MCLP, $p$-center | Covering formulations |
| Single stage | Multi-echelon, hub location, location-routing | Specialized hub and routing solvers |
| Deterministic demand | Stochastic, robust and scenario-based design; simulation | Scenario trees, Monte Carlo, discrete-event simulation |
| Single objective | Multi-objective optimization, Pareto analysis | Epsilon-constraint, weighted-sum, MCDM methods |
| Static assets | Multi-period and real-options design | Dynamic programming, multi-period MILP |
| Network-wide validation | Digital twin of the supply chain | Network-design and simulation platforms |

### When Classical Models Remain Useful

| Use classical models (CoG, Weber, Weiszfeld) when | Avoid relying on them when |
| --- | --- |
| Doing a first-cut screening of a region for candidate sites | Making the final site decision for a long-lived facility |
| Generating a warm start for a solver or heuristic | Service-time promises or capacity limits bind |
| Sanity-checking the output of a complex model | Cost structure is strongly nonlinear or fixed-cost-dominated |
| Communicating a strategic intuition to non-specialists | Several facilities, echelons or commodities interact |
| Data is sparse and a rough answer is enough | Risk, tariffs or emissions policy materially affect the decision |

**Recommended workflow**

1. Compute CoG and Weber points as a rough geographic guide.
2. Build a candidate-site set with real feasibility screening (zoning, access, labor, utilities).
3. Compute network travel-time and cost matrices from real routing data.
4. Solve a total-cost, service-constrained location model.
5. Stress-test with scenarios (demand, cost, disruption, policy) and compare against the classical result.
6. Decide using the full cost, service and risk picture, not the transport-only distance.

Behavior of heuristics and solvers varies with instance structure, data and software versions, so validate results on the specific problem.

**Conclusion**

Classical theories remain valuable for intuition and screening, but each of their core assumptions (uniform plane, linear distance cost, single facility, transport-dominated cost, deterministic demand, single objective) fails in modern logistics. The CoG method is an exact solution only to a squared-distance problem, and the true Weber optimum can differ materially from it. Real decisions hinge on network distances, nonlinear rates, inventory pooling, service-time constraints, multi-echelon structure and risk. Modern network design therefore uses discrete, constraint-aware, total-cost optimization, with classical results serving as starting points and sanity checks.

**Related Topics**

- Weber problem solution methods and Weiszfeld convergence analysis
- $p$-median, uncapacitated and capacitated facility location models
- Covering location models (set covering, MCLP, $p$-center)
- Hub location and hub-and-spoke network design
- Location-routing and inventory-location integration
- Demand aggregation error and data preparation
- Supply chain network design under uncertainty and disruption
- Multi-objective and sustainable network design
- Geographic information systems for logistics network analysis
- Supply chain digital twins and simulation-based validation
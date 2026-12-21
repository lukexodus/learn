## Step Cost and Zone-Based Rate Functions

### Overview

A **step cost function** is a transport cost function that is piecewise constant in distance, weight, or both: the charge stays flat within a band and jumps discontinuously when a threshold is crossed. A **zone-based rate function** is the most common practical realization. The service territory is partitioned into zones (concentric rings, postal-code groups, or administratively defined regions), and every origin-destination pair mapped to the same zone pair pays the same rate regardless of its exact separation.

Parcel carriers, less-than-truckload (LTL) carriers, postal services, ride-hailing and taxi tariffs, and many private contract rate cards use this structure. Because the cost is a function of a zone index rather than of continuous distance, it behaves very differently in facility location models than linear, concave, or convex continuous cost.

Two related ideas should be kept apart:

- **Step in distance (zone pricing):** cost depends on which distance band or zone the lane falls in.
- **Step in weight or volume (weight breaks):** cost depends on which shipment-size band the load falls in, with a per-unit rate that usually decreases as the band rises.

Real tariffs often combine both in a two-dimensional rate matrix.

**Key Points**

- A step cost function is discontinuous, so it is neither convex nor concave. Gradient methods and the Weiszfeld iteration do not apply directly.
- Within a zone, moving a facility changes nothing about cost. Zone boundaries are where the objective changes, so optimal locations are driven by boundary geometry.
- The objective is piecewise constant over the plane, which means optimal solutions form regions rather than single points, and many equally good solutions can exist.
- Step-cost problems are naturally solved by enumeration over zone assignments, mixed-integer programming (MIP), or candidate-point methods.
- The behavioural consequence is a cost cliff: a shipment just inside a zone boundary is much cheaper than one just outside, which creates incentives for boundary-aware network design.
- Real tariffs are often approximated by smoothing for analytical work, but smoothing can hide the cliff effects that matter most for decisions.

### Formal Definitions

Let $d\ge 0$ be distance and let $0=b_0<b_1<b_2<\dots<b_K$ be zone boundaries with $b_K=\infty$ for the last zone. A **distance step cost function** with rates $r_1,\dots,r_K$ is

$$c(d)=\sum_{k=1}^{K} r_k\,\mathbb{1}\big[b_{k-1}<d\le b_k\big]$$

A common variant adds a fixed charge $F$ and a per-unit-weight multiplier $w$:

$$c(d,w)=F+w\cdot r_{z(d)}$$

where $z(d)$ is the zone index of distance $d$.

A **zone-based rate function** for a network with origin zones $\mathcal{Z}_O$ and destination zones $\mathcal{Z}_D$ uses a zone map $\zeta:\text{locations}\to\mathcal{Z}$ and a rate matrix $R=[R_{pq}]$:

$$c(x,a_i,w_i)=w_i\,R_{\zeta(x)\,\zeta(a_i)}$$

If rates are symmetric, $R_{pq}=R_{qp}$. Many carriers use an asymmetric or direction-dependent matrix, especially when zones are defined from the origin only (so the destination zone is "zone 5 from this origin" and the reverse lane might be "zone 6").

A **weight-break** function with weight thresholds $0=q_0<q_1<\dots<q_M$ and unit rates $u_1\ge u_2\ge\dots\ge u_M$ is

$$c(q)=\sum_{m=1}^{M}\mathbb{1}\big[q_{m-1}<q\le q_m\big]\,u_m\,q$$

Because $u_m$ decreases as the band rises, total cost can actually **decrease** when the load crosses a break. The rational shipper then ships at the next break weight even if the real weight is lower (the "weight-break effect," or "bumping up" to the next band). The effective cost is

$$c^{\text{eff}}(q)=\min_{m:\,q_m\ge q}\ u_m\,q_m \ \ \text{(over breaks at or above } q\text{, and also } u_{m(q)}\,q\text{)}$$

Step cost functions are upper semicontinuous or lower semicontinuous depending on whether the boundary value belongs to the lower or upper band. This convention (for example, "up to and including 500 km") matters for optimization because it decides whether a minimizer exists at a boundary.

### Anatomy of a Zone Structure

Typical zone constructions include:

| Zone type | Definition | Example |
| --- | --- | --- |
| Concentric ring (radial) | Bands by straight-line or network distance from the origin | Zone 1 = 0 to 50 km, Zone 2 = 50 to 150 km |
| Grid or postal-code group | Origin and destination 3-digit or 5-digit postal prefixes mapped to a zone number | Parcel zone charts |
| Administrative region | States, provinces, counties, or metropolitan areas | Regional trucking rates |
| Corridor or lane-based | Named lane pairs with negotiated rates | Contract truckload lanes |
| Time-band | Bands by transit time rather than distance | Ground (1 to 5 days) versus air |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img">
<title>Step Cost Function and Zone Rings (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Step Cost Function and Zone Rings (svg_diagram)</text>
<line x1="60" y1="320" x2="360" y2="320" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="60" x2="60" y2="320" stroke="currentColor" stroke-width="1.5" />
<text x="210" y="360" text-anchor="middle" font-size="12" fill="currentColor">Distance d</text>
<text x="22" y="190" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 190)">Cost c(d)</text>
<text x="60" y="336" text-anchor="middle" font-size="11" fill="currentColor">0</text>
<text x="140" y="336" text-anchor="middle" font-size="11" fill="currentColor">b1</text>
<text x="220" y="336" text-anchor="middle" font-size="11" fill="currentColor">b2</text>
<text x="300" y="336" text-anchor="middle" font-size="11" fill="currentColor">b3</text>
<text x="52" y="294" text-anchor="end" font-size="11" fill="currentColor">r1</text>
<text x="52" y="234" text-anchor="end" font-size="11" fill="currentColor">r2</text>
<text x="52" y="174" text-anchor="end" font-size="11" fill="currentColor">r3</text>
<text x="52" y="114" text-anchor="end" font-size="11" fill="currentColor">r4</text>
<polyline fill="none" stroke="#1f77b4" stroke-width="3" points="60,290 140,290" />
<polyline fill="none" stroke="#1f77b4" stroke-width="3" points="140,230 220,230" />
<polyline fill="none" stroke="#1f77b4" stroke-width="3" points="220,170 300,170" />
<polyline fill="none" stroke="#1f77b4" stroke-width="3" points="300,110 360,110" />
<line x1="140" y1="290" x2="140" y2="230" stroke="#1f77b4" stroke-width="1" stroke-dasharray="4 3" />
<line x1="220" y1="230" x2="220" y2="170" stroke="#1f77b4" stroke-width="1" stroke-dasharray="4 3" />
<line x1="300" y1="170" x2="300" y2="110" stroke="#1f77b4" stroke-width="1" stroke-dasharray="4 3" />
<circle cx="140" cy="290" r="4" fill="#1f77b4" />
<circle cx="140" cy="230" r="4" fill="none" stroke="#1f77b4" stroke-width="2" />
<circle cx="220" cy="230" r="4" fill="#1f77b4" />
<circle cx="220" cy="170" r="4" fill="none" stroke="#1f77b4" stroke-width="2" />
<circle cx="300" cy="170" r="4" fill="#1f77b4" />
<circle cx="300" cy="110" r="4" fill="none" stroke="#1f77b4" stroke-width="2" />
<circle cx="520" cy="190" r="26" fill="#1f77b4" fill-opacity="0.45" stroke="#1f77b4" />
<circle cx="520" cy="190" r="56" fill="none" stroke="#1f77b4" stroke-width="1.5" />
<circle cx="520" cy="190" r="86" fill="none" stroke="#1f77b4" stroke-width="1.5" />
<circle cx="520" cy="190" r="116" fill="none" stroke="#1f77b4" stroke-width="1.5" />
<circle cx="520" cy="190" r="4" fill="currentColor" />
<text x="520" y="194" text-anchor="middle" font-size="10" fill="currentColor">O</text>
<text x="520" y="150" text-anchor="middle" font-size="11" fill="currentColor">Z1</text>
<text x="520" y="120" text-anchor="middle" font-size="11" fill="currentColor">Z2</text>
<text x="520" y="90" text-anchor="middle" font-size="11" fill="currentColor">Z3</text>
<text x="520" y="60" text-anchor="middle" font-size="11" fill="currentColor">Z4</text>
<text x="520" y="350" text-anchor="middle" font-size="12" fill="currentColor">Zone rings around origin O</text>
</svg>

The left panel shows a cost staircase with filled dots marking the included boundary value and open circles marking the excluded one (here boundaries belong to the lower band). The right panel shows how the same rates correspond to concentric zones around origin $O$.

### Step Costs Versus Continuous Cost Shapes

| Property | Linear | Concave / Convex | Step / Zone-based |
| --- | --- | --- | --- |
| Continuity | Continuous | Continuous | Discontinuous |
| Marginal cost | Constant | Smoothly varying | Zero within a band, infinite at a jump |
| Objective landscape | Convex (Weber) | Non-convex / strictly convex | Piecewise constant |
| Optimal location | Unique point | Point | Often a region, many ties |
| Gradient information | Available | Available | None, except at boundaries |
| Typical method | Weiszfeld | Global search / closed form | Enumeration, MIP, boundary search |
| Sensitivity to small location shift | Smooth | Smooth | Zero or a sudden jump |

A continuous function can approximate a step function arbitrarily well with a steep sigmoid, for instance

$$c_\kappa(d)=\sum_{k=1}^{K-1}(r_{k+1}-r_k)\,\sigma\big(\kappa(d-b_k)\big)+r_1,\qquad \sigma(s)=\frac{1}{1+e^{-s}}$$

Large $\kappa$ approaches the staircase. This is useful for gradient-based exploration, but the approximation introduces flat regions with vanishing gradients, so global methods are still advisable.

### Impact on Facility Location

#### Zone Boundaries as Decision Drivers

If the facility position $x$ moves slightly while every customer stays in its original zone relative to $x$, total cost does not change. The cost surface over the plane is therefore a patchwork of constant-value cells bounded by the **zone boundary curves** (circles for concentric zones, polygons for postal zones). Candidate optimal locations can be restricted to:

- a representative point in each cell of the arrangement of boundary curves, or
- points on the boundaries themselves, depending on whether boundaries belong to the lower or upper band.

#### Cell Enumeration

For concentric distance zones with common boundary radii $b_1,\dots,b_{K-1}$ around each customer $a_i$, the arrangement is formed by $n(K-1)$ circles. The number of cells grows polynomially in $n$ and $K$ (at most on the order of $(nK)^2$ in the plane), so exact enumeration is feasible for small to moderate instances.

#### Rectilinear and Network Zones

Under rectilinear distance the zone boundaries become diamonds (balls of the $L_1$ norm), and the arrangement of boundaries is easier to compute. Under network distance, zones are defined by shortest-path thresholds, and candidate facility sites are typically restricted to nodes, which turns the problem into a discrete evaluation over the node set.

#### Cliff Effects and Boundary Clustering

Because cost drops sharply when a customer enters a closer zone, optimal sites tend to sit **just inside** zone boundaries of many heavy customers simultaneously. This leads to:

- **Boundary-hugging solutions:** optimal positions placed so that several customers fall in a cheaper band at once.
- **Instability:** a small shift in demand weights or in the tariff boundary can move the optimal site discretely.
- **Multiple optima:** many positions inside the same cell have identical cost, so secondary criteria (land cost, accessibility, risk) should break ties.

#### Covering Interpretation

A single-zone step function is exactly a covering function. The classical **maximal covering location problem** uses $c(d)=\mathbb{1}[d>D]$ as a penalty for uncovered demand. A multi-zone step function is a **multi-level (gradual-step) coverage** model, where each ring represents a service level with its own cost or benefit.

### Mathematical Programming Formulations

#### Single-Source, Discrete-Site Formulation with Zone Rates

Let $J$ be candidate sites, $I$ demand nodes with weight $w_i$, and $K$ zones. Let $z_{ij}\in\{1,\dots,K\}$ be the precomputed zone of lane $(j,i)$ and $r_k$ its rate. Choose $p$ sites:

$$\min\ \sum_{i\in I}\sum_{j\in J} w_i\,r_{z_{ij}}\,y_{ij}$$

subject to

$$\sum_{j\in J}y_{ij}=1\ \ \forall i,\qquad y_{ij}\le x_j\ \ \forall i,j,\qquad \sum_{j\in J}x_j=p,\qquad x_j,y_{ij}\in\{0,1\}$$

This is a $p$-median problem whose "distance" coefficients are zone rates $c_{ij}=w_i\,r_{z_{ij}}$. It is a standard MIP, and because the coefficients are precomputed, the discontinuity never enters the optimization. This is the preferred approach when candidate sites are known in advance.

#### Continuous-Location Formulation with Zone Indicator Variables

When the site $x$ can be anywhere, introduce binary variables $u_{ik}=1$ if customer $i$ falls in zone $k$ relative to $x$:

$$\min\ \sum_{i}\sum_{k} w_i\,r_k\,u_{ik}$$

subject to

$$\sum_{k}u_{ik}=1,\qquad b_{k-1}\,u_{ik}-M_{ik}(1-u_{ik})\le \|x-a_i\|\le b_k\,u_{ik}+M_{ik}(1-u_{ik})$$

with sufficiently large big-$M$ constants. For Euclidean norms these are second-order-cone constraints combined with binaries (mixed-integer second-order-cone programming), so solve times grow quickly. For rectilinear distance, the norm constraints are linear after introducing auxiliary variables, which gives a MIP.

#### Weight-Break Reformulation

To handle weight-break rates in a shipment-consolidation model, introduce a binary $\delta_m$ per band and continuous $q$ with

$$\sum_m \delta_m=1,\qquad q_{m-1}\,\delta_m\le q_m^{\text{used}}\le q_m\,\delta_m,\qquad \text{cost}=\sum_m u_m\,q_m^{\text{used}}$$

Combined with a concave tendency across bands (decreasing $u_m$), this is a typical fixed-charge-like MIP.

```mermaid
flowchart TD
    A["Step or zone-based tariff"] --> B{"Candidate sites known?"}
    B -->|Yes| C["Precompute zone matrix z_ij"]
    C --> D["p-median MIP with rate coefficients"]
    B -->|No| E{"Distance metric"}
    E -->|Rectilinear| F["MIP with linear norm constraints"]
    E -->|Euclidean| G["Cell enumeration or MISOCP"]
    E -->|Network| H["Restrict to graph nodes"]
    H --> C
    D --> I["Tie-break by secondary criteria"]
    F --> I
    G --> I
```

### Worked Examples

#### Example 1: Evaluating a Concentric Zone Tariff

A carrier charges per tonne: $12 for 0 to 50 km, $18 for 50 to 150 km, $26 for 150 to 300 km, and $34 for beyond 300 km. Boundaries are included in the lower band (so exactly 50 km is zone 1).

| Distance (km) | Zone | Rate ($/t) |
| --- | --- | --- |
| 30 | 1 | 12 |
| 50 | 1 | 12 |
| 51 | 2 | 18 |
| 150 | 2 | 18 |
| 200 | 3 | 26 |
| 400 | 4 | 34 |

Moving one kilometre from 50 km to 51 km raises the rate by $6 per tonne (a 50% jump). For a 20-tonne shipment that is a $120 increase for a one-kilometre difference, which is the cost cliff.

#### Example 2: Boundary-Driven Site Choice on a Line

Three customers sit on a line at positions $0$, $100$, and $220$ km with weights $(30,\,50,\,20)$ tonnes. Use the tariff from Example 1. Evaluate candidate facility positions $x$.

**At $x=100$:** distances are $100$, $0$, $120$. Zones: 2, 1, 2. Cost:

$$30(18)+50(12)+20(18)=540+600+360=1{,}500$$

**At $x=70$:** distances are $70$, $30$, $150$. Zones: 2, 1, 2 (150 km is included in zone 2). Cost: $30(18)+50(12)+20(18)=1{,}500$.

**At $x=60$:** distances are $60$, $40$, $160$. Zones: 2, 1, 3. Cost: $30(18)+50(12)+20(26)=540+600+520=1{,}660$.

**At $x=50$:** distances are $50$, $50$, $170$. Zones: 1, 1, 3. Cost: $30(12)+50(12)+20(26)=360+600+520=1{,}480$.

**At $x=60$ versus $x=50$:** the cost at $x=50$ is lower than at $x=100$, because customer 1 enters zone 1 (distance exactly 50) at the price of customer 3 falling into zone 3. A continuous linear model would place the optimum at the median $x=100$, so the step structure shifts the optimum toward the boundary of customer 1's cheapest band. Checking other positions such as $x=70$ through $x=100$ gives 1,500, so the best value found is $1,480 at $x=50$, and positions in a small interval around 50 km can also achieve it (for instance $x=50$ exactly is the boundary-inclusive point). Verify numerically on an actual instance.

#### Example 3: Zone Matrix Lookup

A parcel network has origin zones A, B, C and destination zones 1, 2, 3 with rate matrix (dollars per parcel):

| Origin \ Destination | 1 | 2 | 3 |
| --- | --- | --- | --- |
| A | 6 | 8 | 12 |
| B | 8 | 6 | 9 |
| C | 12 | 9 | 6 |

A hub in zone B serving 200, 300, and 100 parcels per week into destination zones 1, 2, 3 costs $200(8)+300(6)+100(9)=1{,}600+1{,}800+900=4{,}300$. A hub in zone A costs $200(6)+300(8)+100(12)=1{,}200+2{,}400+1{,}200=4{,}800$. The hub in zone B is cheaper by $500 per week. Within zone B, moving the hub does not change the cost, so choose the site by land cost and access.

#### Example 4: Weight-Break Bumping

A carrier's unit rates are $2.00 per kg up to 100 kg, $1.50 per kg from 100 to 500 kg, and $1.00 per kg above 500 kg.

| Actual weight $q$ (kg) | Billed at actual | Billed at 500 kg |
| --- | --- | --- |
| 90 | $2.00(90)=180$ | $1.50(500)=750$ (not useful) |
| 95 | $2.00(95)=190$ | $1.50(100)=150$ (bump to 100 kg) |
| 450 | $1.50(450)=675$ | $1.00(500)=500$ (bump to 500 kg) |

At 95 kg, declaring 100 kg costs $150 instead of $190. At 450 kg, declaring 500 kg costs $500 instead of $675. The shipper's effective cost function is therefore the lower envelope of the billed values at each break and is not a simple staircase. Carriers may have rules that restrict this practice, so behaviour varies by contract and jurisdiction.

### Implementation

#### Zone Lookup, Tariff Evaluation, and Candidate Site Search (Python)

```python
import numpy as np

def zone_index(d, breaks):
    """breaks: increasing upper bounds of zones 1..K-1; boundary belongs to lower zone.
       Returns zone index starting at 0."""
    return np.searchsorted(np.asarray(breaks, dtype=float), d, side="left")

def step_cost(d, breaks, rates):
    z = zone_index(d, breaks)
    return np.asarray(rates, dtype=float)[z]

def weight_break_cost(q, thresholds, unit_rates, allow_bump=True):
    """thresholds: upper weight for each band except last, e.g. [100, 500]
       unit_rates: per-kg rates, len(unit_rates) == len(thresholds)+1"""
    thresholds = np.asarray(thresholds, dtype=float)
    unit_rates = np.asarray(unit_rates, dtype=float)
    m = int(np.searchsorted(thresholds, q, side="left"))
    best = unit_rates[m] * q
    if allow_bump:
        for k in range(m + 1, len(unit_rates)):
            lower_bound = thresholds[k - 1]
            best = min(best, unit_rates[k] * max(lower_bound, q))
    return best

def evaluate_site(x, A, w, breaks, rates):
    d = np.abs(A - x)                     # 1D example; use np.linalg.norm for 2D
    return float(np.sum(w * step_cost(d, breaks, rates)))

def best_site_1d(A, w, breaks, rates):
    A = np.asarray(A, dtype=float)
    # Candidate points: demand points and points at each boundary distance
    # offset from each demand point, on both sides.
    cands = set(A.tolist())
    for a in A:
        for b in breaks:
            cands.add(a + b)
            cands.add(a - b)
    lo, hi = A.min(), A.max()
    cands = sorted(c for c in cands if lo <= c <= hi)
    costs = [evaluate_site(c, A, w, breaks, rates) for c in cands]
    i = int(np.argmin(costs))
    return cands[i], costs[i]

breaks = [50, 150, 300]
rates = [12, 18, 26, 34]
A = np.array([0.0, 100.0, 220.0])
w = np.array([30.0, 50.0, 20.0])

print(step_cost([30, 50, 51, 150, 200, 400], breaks, rates))
print(best_site_1d(A, w, breaks, rates))
print(weight_break_cost(95, [100, 500], [2.0, 1.5, 1.0]))
print(weight_break_cost(450, [100, 500], [2.0, 1.5, 1.0]))
```

**Output**

```plaintext
[12 12 18 18 26 34]
(50.0, 1480.0)
150.0
500.0
```

The first line reproduces the zone assignments in Example 1. The second line reports the best candidate site on the line, which matches the boundary-driven result in Example 2 (a site at 50 km with cost $1,480). The last two lines reproduce the weight-break bumping results of Example 4. Exact printed formatting depends on the NumPy version and print options.

The candidate set in `best_site_1d` is justified because the objective is piecewise constant, so changes can only occur at points where some customer crosses a zone boundary. Including the boundary points and demand points therefore covers every distinct cost level on the line. The cost at positions strictly between candidates equals the cost at one of the neighbouring candidates (or on one side, depending on the boundary convention).

#### Discrete p-Median with Zone Rates (Python, PuLP-style)

```python
import numpy as np
import pulp

def zone_pmedian(W, Z, rates, p):
    """W: demand weights (n,), Z: zone matrix (n, m) of zone indices,
       rates: per-zone rates, p: number of sites to open."""
    n, m = Z.shape
    cost = W[:, None] * np.asarray(rates)[Z]
    prob = pulp.LpProblem("zone_pmedian", pulp.LpMinimize)
    x = [pulp.LpVariable(f"x_{j}", cat="Binary") for j in range(m)]
    y = [[pulp.LpVariable(f"y_{i}_{j}", cat="Binary") for j in range(m)] for i in range(n)]
    prob += pulp.lpSum(cost[i, j] * y[i][j] for i in range(n) for j in range(m))
    for i in range(n):
        prob += pulp.lpSum(y[i][j] for j in range(m)) == 1
        for j in range(m):
            prob += y[i][j] <= x[j]
    prob += pulp.lpSum(x) == p
    prob.solve(pulp.PULP_CBC_CMD(msg=False))
    open_sites = [j for j in range(m) if x[j].value() > 0.5]
    return open_sites, pulp.value(prob.objective)
```

The model is a standard $p$-median where the cost matrix is built from the zone lookup. Solver names and APIs can vary by PuLP version, so verify against the installed release. For large instances, consider a Lagrangian or heuristic approach.

### Calibration and Data Preparation

1. **Obtain the rate card:** zone chart (origin-destination postal prefix to zone number), rate table by zone and weight band, and surcharge rules (fuel, residential, remote area).
2. **Normalize boundaries:** record whether boundary distances belong to the lower or upper band, and whether zones are measured by straight-line, road, or tariff-assigned distance.
3. **Build the zone matrix** $z_{ij}$ for all candidate site and demand pairs, using the carrier's actual zone chart rather than your own distance calculation whenever possible.
4. **Model surcharges explicitly:** fuel surcharge as a multiplicative factor, residential and remote-area fees as additive terms, and minimum charges as a floor.
5. **Estimate effective rates from invoices** when the rate card is unavailable by regressing realized cost on zone dummy variables, which recovers the step structure directly:

$$c_\ell=\sum_{k}\beta_k\,\mathbb{1}[z_\ell=k]+\varepsilon_\ell$$

6. **Validate** by recomputing historical invoice totals with the model and comparing within tolerance.

```mermaid
flowchart LR
    A["Rate card and zone chart"] --> B["Parse boundaries and conventions"]
    B --> C["Build zone matrix z_ij"]
    C --> D["Add surcharges and minimums"]
    D --> E["Validate against past invoices"]
    E --> F{"Within tolerance?"}
    F -->|No| G["Check zone chart, weight breaks, accessorials"]
    G --> C
    F -->|Yes| H["Use in location model"]
```

### Practical Considerations and Pitfalls

- **Zone definition mismatch.** Carrier zones are often derived from the origin's postal code, so the zone for lane $A\to B$ may differ from the zone for $B\to A$. Model direction explicitly.
- **Boundary conventions.** Treat "up to and including" versus "less than" consistently, since it changes optima at boundaries.
- **Tariff changes.** Rate cards are revised periodically and often by negotiated discount, so model results should be stress-tested over alternative rate cards.
- **Discount structures.** Percentage discounts and minimum-charge rules can interact with the step structure and change effective boundaries.
- **Accessorials.** Surcharges can be larger than the base step differences for some lanes, so omitting them can reverse a site ranking.
- **Aggregation error.** If demand is aggregated into zones, customers inside a zone are assumed to share a single rate, which may hide real boundary crossings.
- **Non-uniqueness.** Because many sites are equally good, report the whole optimal region and apply secondary criteria.
- **Smoothing risk.** Replacing steps with continuous curves for convenience can understate the economic value of locating just inside a boundary.
- **Behavioural response.** Shippers and carriers adapt to cliffs (bumping weights, shifting origin points, splitting shipments), so observed costs may differ from nominal tariff costs.
- **Behaviour may vary.** Tariff rules, rounding practices, and contract terms differ across carriers, modes, and jurisdictions, so the formulas above describe model structure and not a particular carrier's rules.

### Choosing Between Step and Smooth Cost Models

| Situation | Recommended model | Rationale |
| --- | --- | --- |
| Actual carrier rate card available | Step or zone-based | Matches billing exactly |
| Early-stage strategic design with uncertain tariffs | Smooth (linear or power) | Simple and robust to tariff changes |
| Candidate sites known in advance | Zone matrix with $p$-median MIP | Discontinuity disappears into coefficients |
| Continuous site selection with firm tariffs | Cell enumeration or boundary search | Exact for piecewise-constant objective |
| Sensitivity to cost cliffs is a key question | Step model with scenario analysis | Smoothing would hide the cliffs |
| Very large networks | Smooth approximation plus step refinement | Scalability then accuracy |

```mermaid
flowchart TD
    A["Select cost model"] --> B{"Billing rate card available?"}
    B -->|Yes| C{"Sites predefined?"}
    B -->|No| D["Smooth cost for screening"]
    C -->|Yes| E["Zone matrix + p-median MIP"]
    C -->|No| F["Boundary-aware search or MISOCP"]
    D --> G["Refine with step model on short list"]
    E --> H["Sensitivity analysis on rates"]
    F --> H
    G --> H
```

### Limitations

- Step functions discard distance information inside a band, so they cannot rank two sites in the same cell.
- Continuous-location formulations with zone indicators are computationally heavy, and exact solutions are practical only for modest instance sizes.
- Rate cards describe prices, not true resource costs, so a location chosen to exploit a price cliff may be fragile if the tariff changes.
- Models rarely capture behavioural gaming, negotiated discounts, or carrier capacity constraints.

**Conclusion**

Step cost and zone-based rate functions represent how freight and parcel services are actually priced: flat within a band and jumping at defined boundaries. This structure makes the cost surface piecewise constant, which removes gradient information, creates cost cliffs and boundary-hugging optima, and yields regions of equally good solutions rather than unique points. The practical approach is to precompute zone indices from the real rate card and solve a discrete $p$-median (or related) MIP when candidate sites are known, to use cell enumeration or boundary-aware search in continuous settings, and to apply secondary criteria to break ties. Smooth approximations are useful for early screening but should be replaced by the true step structure before finalizing decisions.

**Related Topics**

- Linear, concave, and convex transport cost functions
- Tapering rates and weight-break (rate-break) economics
- Maximal covering and multi-level covering location models
- $p$-Median and fixed-charge facility location MIP formulations
- Postal-code and zone chart construction for parcel and LTL carriers
- Rectilinear (Manhattan) and network distance zone geometry
- Mixed-integer second-order-cone programming for continuous location
- Accessorial charges, fuel surcharges, and minimum-charge rules
- Distance decay functions and cost-driven demand response
- Sensitivity analysis and robust optimization under tariff uncertainty
## Agglomeration and Deglomeration Forces

### Overview

**Agglomeration forces** are the economic advantages that pull firms, facilities, or activities toward spatial concentration. **Deglomeration forces** (also called dispersion or centrifugal forces) are the disadvantages of concentration that push them apart. The balance between the two determines whether activity clusters, how large a cluster becomes, and where satellite or peripheral sites emerge.

Classical Weber-type location models and center-of-gravity models place a facility by minimizing transport cost. They treat site-specific rent, wages, and the presence of neighboring firms as exogenous or ignore them. Agglomeration and deglomeration forces are the main reason real facility locations depart from the pure transport-cost optimum. They explain why distribution centers cluster around ports and interchange hubs, why logistics parks form, and why warehouse growth later spills toward cheaper land at the metropolitan edge.

**Terminology used in this document:**

| Term | Meaning |
| --- | --- |
| Weber problem | Find the point $x$ minimizing $\sum_i w_i\lVert x-p_i\rVert$, the weighted sum of Euclidean distances to demand/supply nodes $p_i$ with weights $w_i$ (tonnage × freight rate) |
| Center of gravity (centroid) | The weighted mean $\bar{x}=\sum_i w_i p_i/\sum_i w_i$. It minimizes the weighted sum of *squared* distances and is a common starting point for solving the Weber problem |
| Isodapane | A contour connecting points with equal *additional* transport cost relative to the least-cost location |
| Critical isodapane | The isodapane whose additional cost equals the savings a firm would gain from moving (for example, labor-cost or agglomeration savings). Beyond it, relocating is unprofitable |

### Historical and Theoretical Foundations

| Contribution | Core idea |
| --- | --- |
| Marshall (1890) | External economies from three sources: labor market pooling, shared specialized inputs, and knowledge spillovers |
| Weber (1909) | Industrial location is driven by transport cost, labor cost, and an *agglomerative/deglomerative* factor. Clustering occurs when the savings from concentration exceed the extra transport cost of leaving each firm's least-cost site |
| Hotelling (1929) | Spatial competition model showing a competition-driven tendency toward co-location ("minimum differentiation") under restrictive assumptions |
| Hoover (1937, 1948) | Tripartite classification of agglomeration economies: scale, localization, urbanization |
| Isard (1956) | Substitution-based, general-equilibrium-style extension of Weber's framework |
| Alonso (1964) | Bid-rent theory, which supplies the land-rent mechanism behind deglomeration |
| Henderson (1974) | System-of-cities model with an inverted-U relation between city size and per-capita welfare |
| Krugman (1991); Fujita, Krugman, Venables (1999) | New Economic Geography: increasing returns, transport costs, and mobile factors generate endogenous core–periphery patterns |
| Duranton and Puga (2004) | Microfoundations of urban agglomeration economies: *sharing*, *matching*, *learning* |

Weber distinguished two kinds of agglomeration advantage. One arises from enlarging a single plant. The other arises from the spatial concentration of several plants. His deglomerative factors were chiefly rising ground rents and related costs of dense concentration. These push industries toward cheaper peripheral sites once clustering has gone far enough.

### Taxonomy of Agglomeration Forces

Hoover's classification separates benefits by the scope over which they operate:

- **Scale economies (internal):** Unit costs fall as a single facility grows. Spatial concentration of that firm's activity is the result, not an external effect.
- **Localization economies (external, industry-specific):** Benefits depend on how many firms of the *same* industry are nearby.
- **Urbanization economies (external, industry-general):** Benefits depend on overall size and diversity of the local economy, such as infrastructure, service variety, and consumer markets.

| Force | Mechanism | Logistics manifestation |
| --- | --- | --- |
| Labor pooling (matching) | Thick labor markets reduce search cost and vacancy duration | Drivers, forklift operators, and warehouse supervisors available around a gateway |
| Input sharing | Specialized suppliers become viable above a minimum local demand | Customs brokers, bonded warehouse operators, container repair, and maintenance depots |
| Knowledge spillovers (learning) | Informal diffusion of methods and practices | Adoption of cross-docking or automation practices among neighbors |
| Carrier density and network effects | More shippers raise service frequency and the chance of backhaul matches | Lower empty-running share, more departures per week, better truckload rates |
| Shared infrastructure | Fixed-cost assets spread over many users | Intermodal rail ramps, port terminals, cold-chain power, rail sidings |
| Demand linkages (market access) | Firms prefer locations near large markets | Fulfillment centers near dense consumer populations |
| Supply linkages | Proximity to many suppliers lowers input cost | Assembly and consolidation sites near supplier parks |
| Information and comparison externalities | Concentration lowers buyers' search costs | Wholesale and retail districts; freight marketplaces |
| Policy-induced | Incentives, free trade zones, planned logistics parks | Freight villages and special economic zones |

Empirical studies of productivity typically report that doubling the size of an urban area is associated with a productivity increase on the order of a few percent. Reviews often cite roughly 2–8%, though estimates vary by method, industry, and period.

### Taxonomy of Deglomeration Forces

| Force | Mechanism | Logistics manifestation |
| --- | --- | --- |
| Land rent and scarcity | Bid-rent rises toward high-accessibility locations; land-intensive uses are priced out | Warehouses relocate from port-adjacent land to the metropolitan fringe |
| Congestion | Delay and unreliability grow with traffic volume | Port gate queues, arterial road delay, rail yard saturation |
| Labor market tightness | Competing employers bid up wages and raise turnover | Wage inflation for drivers and warehouse staff where many firms recruit |
| Competition | Local competitors share the same demand and bid for the same resources | Price competition among co-located carriers or warehouses |
| Environmental and social constraints | Noise, emissions, and community opposition lead to restrictive rules | Truck bans, emission zones, zoning limits, and permit delays |
| Infrastructure capacity limits | Utilities and intermodal capacity saturate | Grid constraints for cold storage or electrified fleets |
| Risk concentration | Correlated exposure to disasters, strikes, or disruption | Single-region flood, earthquake, or labor-action exposure |
| Spillover leakage | Proprietary knowledge diffuses to rivals | Firms with unique processes avoid clustering with competitors |

**Key Points**

- Agglomeration and deglomeration forces usually operate simultaneously. A cluster's size and stability depend on their *net* effect.
- Many of these forces are *external* to the individual firm, so no single firm internalizes the full cost or benefit of its entry decision.
- Both sets of forces have spatial footprints. Their strength typically attenuates with distance, so they function as location-dependent surfaces rather than constants.

### Weber's Formal Treatment

**Step 1: transport-cost minimization.** For firm $j$ with weighted nodes $p_{ji}$, find the least-cost site:

$$x_j^*=\arg\min_x T_j(x),\qquad T_j(x)=\sum_i w_{ji}\lVert x-p_{ji}\rVert$$

The Weiszfeld iteration is a standard fixed-point scheme for this problem:

$$x^{(k+1)}=\frac{\sum_i w_i p_i/\lVert x^{(k)}-p_i\rVert}{\sum_i w_i/\lVert x^{(k)}-p_i\rVert}$$

**Step 2: additional transport cost (isodapanes).** Define the penalty for locating away from the least-cost site:

$$\Delta_j(x)=T_j(x)-T_j(x_j^*)\ge 0$$

An isodapane is a level set $\{x:\Delta_j(x)=c\}$. When distance is measured with a norm, $T_j$ is convex, so these level sets bound convex regions.

**Step 3: critical isodapane.** Let $A_j$ be the cost saving available to firm $j$ from co-locating with others (agglomeration economy). The critical isodapane region is:

$$\mathcal{C}_j=\{x:\Delta_j(x)\le A_j\}$$

**Step 4: agglomeration condition.** Firms $1,\dots,n$ can all gain by clustering at $x$ if

$$x\in\bigcap_{j=1}^{n}\mathcal{C}_j$$

A weaker joint condition (satisfied only if gainers can compensate losers) is:

$$\sum_{j=1}^{n}\big[A_j-\Delta_j(x)\big]\ge 0$$

**Step 5: cluster site.** The site maximizing the joint net benefit solves $\min_x\sum_j\Delta_j(x)$.

**Simplifying assumption.** If $\Delta_j(x)$ is approximated by a linear penalty $\tau_j\lVert x-x_j^*\rVert$, the cluster-site problem becomes a Weber problem in which each firm's least-cost site is a node weighted by $\tau_j$, and the critical isodapane becomes a circle of radius $A_j/\tau_j$. This is an approximation. The exact $\Delta_j$ is typically smoother near $x_j^*$ and produces non-circular isodapanes.

**Deglomeration in the same framework.** Add a cost $D_j(x,n)$ that rises with local density $n$ (rent, congestion, wage pressure). Firm $j$'s total cost at $x$ with $n$ co-located firms becomes:

$$C_j(x,n)=T_j(x)+L_j(x)+D_j(x,n)-A_j(x,n)$$

A cluster is locationally stable when no firm can lower $C_j$ by moving unilaterally.

```mermaid
flowchart TD
    A["Step 1: Find least-cost site per firm<br/>minimize transport cost T_j(x)"] --> B["Step 2: Compute extra cost Delta_j(x)<br/>build isodapanes around each site"]
    B --> C["Step 3: Build critical isodapane C_j<br/>where Delta_j(x) <= A_j"]
    C --> D{"Intersection of all C_j<br/>non-empty?"}
    D -- "No" --> E["Firms stay at their<br/>own least-cost sites"]
    D -- "Yes" --> F["Select cluster site<br/>maximizing net benefit"]
    F --> G{"Deglomeration cost D(n)<br/>exceeds benefit A(n)?"}
    G -- "No" --> H["Stable cluster"]
    G -- "Yes" --> I["Dispersal: satellite sites,<br/>cheaper peripheral locations"]
```

### Worked Example: Isodapane Intersection

Three firms have least-cost sites at $F_1=(0,0)$, $F_2=(40,0)$, $F_3=(20,30)$ (coordinates in km). Each saves a fixed annual amount $A_j$ by co-locating. The displacement penalty is approximated as linear with rates $\tau_j$ (illustrative values).

| Firm | Least-cost site (km) | $A_j$ ($k/yr) | $\tau_j$ ($k/km/yr) | Critical radius $A_j/\tau_j$ (km) |
| --- | --- | --- | --- | --- |
| $F_1$ | (0, 0) | 60 | 2.0 | 30 |
| $F_2$ | (40, 0) | 50 | 2.5 | 20 |
| $F_3$ | (20, 30) | 45 | 1.5 | 30 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 450" width="480" height="450" font-family="sans-serif" font-size="12">
<title>Critical Isodapane Intersection (svg_diagram)</title>
<text x="240" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Critical Isodapane Intersection (svg_diagram)</text>
<circle cx="180" cy="280" r="120" fill="#1565c0" fill-opacity="0.15" stroke="#1565c0" stroke-width="2" />
<circle cx="340" cy="280" r="80" fill="#c62828" fill-opacity="0.15" stroke="#c62828" stroke-width="2" />
<circle cx="260" cy="160" r="120" fill="#2e7d32" fill-opacity="0.15" stroke="#2e7d32" stroke-width="2" />
<circle cx="180" cy="280" r="4" fill="#1565c0" />
<circle cx="340" cy="280" r="4" fill="#c62828" />
<circle cx="260" cy="160" r="4" fill="#2e7d32" />
<text x="130" y="300" fill="currentColor">F1 (0, 0)</text>
<text x="346" y="300" fill="currentColor">F2 (40, 0)</text>
<text x="268" y="152" fill="currentColor">F3 (20, 30)</text>
<circle cx="283" cy="255" r="6" fill="currentColor" />
<text x="292" y="249" fill="currentColor">Cluster site (25.7, 6.2)</text>
<text x="240" y="424" text-anchor="middle" fill="currentColor">Circle radius = A_j / tau_j (F1: 30 km, F2: 20 km, F3: 30 km)</text>
<text x="240" y="442" text-anchor="middle" fill="currentColor">Scale: 4 px per km. Overlap of all three circles = feasible cluster region</text>
</svg>

**Example**

```python
import numpy as np

P   = np.array([[0.0, 0.0], [40.0, 0.0], [20.0, 30.0]])  # least-cost sites (km)
tau = np.array([2.0, 2.5, 1.5])                           # $k per km per year
A   = np.array([60.0, 50.0, 45.0])                        # $k per year savings

def weiszfeld(P, w, iters=1000, tol=1e-10):
    x = (w[:, None] * P).sum(0) / w.sum()                 # centroid start
    for _ in range(iters):
        d = np.maximum(np.linalg.norm(P - x, axis=1), 1e-12)
        x_new = ((w / d)[:, None] * P).sum(0) / (w / d).sum()
        if np.linalg.norm(x_new - x) < tol:
            break
        x = x_new
    return x

x_c = weiszfeld(P, tau)                 # cluster site minimizing total penalty
d = np.linalg.norm(P - x_c, axis=1)
penalty = tau * d

print("Cluster site (km):", np.round(x_c, 2))
print("Distances (km):", np.round(d, 2))
print("Penalties ($k):", np.round(penalty, 2), "total", round(penalty.sum(), 2))
print("Critical radii (km):", A / tau)
print("Inside own critical isodapane:", d <= A / tau)
print("Net benefit ($k/yr):", round(A.sum() - penalty.sum(), 2))
print("Per-firm net ($k/yr):", np.round(A - penalty, 2))
```

**Output**

```text
Cluster site (km): [25.72  6.17]
Distances (km): [26.45 15.56 24.5 ]
Penalties ($k): [52.9  38.9  36.76] total 128.55
Critical radii (km): [30. 20. 30.]
Inside own critical isodapane: [ True  True  True]
Net benefit ($k/yr): 26.45
Per-firm net ($k/yr): [ 7.1  11.1  8.24]
```

**Interpretation.** The cluster site lies inside all three critical isodapanes, so every firm individually gains. Total savings are $155k/yr against $128.55k/yr of added transport penalty, leaving a net benefit of about $26.45k/yr. If $A_2$ fell from 50 to 30 (critical radius 12 km), the distance of 15.56 km would put the site outside $F_2$'s isodapane and $F_2$ would no longer join without compensation. Exact numeric output may vary slightly across library versions and floating-point behavior.

### Optimal Cluster Size: Balancing the Two Forces

Let $A(n)$ be the per-firm agglomeration benefit and $D(n)$ the per-firm deglomeration cost when $n$ firms occupy a cluster. The per-firm net benefit is:

$$u(n)=A(n)-D(n)$$

With power-law forms $A(n)=a\,n^{\varepsilon}$ and $D(n)=d\,n^{\delta}$, where $0<\varepsilon<\delta$, the first-order condition $u'(n)=0$ gives:

$$n^*=\left(\frac{a\,\varepsilon}{d\,\delta}\right)^{\frac{1}{\delta-\varepsilon}}$$

Three distinct cluster sizes matter:

1. **Per-firm peak size $n^*$:** maximizes $u(n)$ per firm.
2. **Free-entry equilibrium $n_{eq}$:** firms keep entering while $u(n)$ exceeds an outside option $u_{out}$. The stable root is the larger solution of $u(n)=u_{out}$. Each entrant ignores its effect on incumbents' congestion and rent, so $n_{eq}$ typically exceeds the planner's optimum in Henderson-type models.
3. **Planner (total surplus) size $n_p$:** maximizes $n\,[u(n)-u_{out}]$, with first-order condition $u(n)-u_{out}+n\,u'(n)=0$.

The smaller root of $u(n)=u_{out}$ is an unstable *critical mass* threshold. Below it, entry is unattractive and the cluster fails to take off.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 400" width="660" height="400" font-family="sans-serif" font-size="12">
<title>Per-Firm Benefit, Cost and Net Benefit vs. Cluster Size (svg_diagram)</title>
<text x="330" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Per-Firm Benefit, Cost and Net Benefit vs. Cluster Size (svg_diagram)</text>
<line x1="60" y1="340" x2="610" y2="340" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="340" x2="60" y2="45" stroke="currentColor" stroke-width="1.5" />
<polyline fill="none" stroke="#2e7d32" stroke-width="2.5" points="60,250 114,197.8 168,176.2 222,159.7 276,145.6 330,133.3 384,122.2 438,112 492,102.4 546,93.1 600,85" />
<polyline fill="none" stroke="#c62828" stroke-width="2.5" points="60,280 114,278.2 168,272.8 222,263.8 276,251.2 330,235 384,215.2 438,191.8 492,164.8 546,134.2 600,100" />
<polyline fill="none" stroke="#1565c0" stroke-width="3.5" points="60,310 114,259.6 168,243.4 222,235.9 276,234.4 330,238.3 384,247 438,260.2 492,277.6 546,298.9 600,325" />
<line x1="276" y1="340" x2="276" y2="234.4" stroke="currentColor" stroke-width="1.2" stroke-dasharray="5,4" />
<circle cx="276" cy="234.4" r="5" fill="#1565c0" />
<text x="276" y="358" text-anchor="middle" fill="currentColor">n*</text>
<text x="285" y="224" fill="currentColor">peak net benefit</text>
<text x="595" y="72" text-anchor="end" fill="#2e7d32">A(n): agglomeration benefit per firm</text>
<text x="455" y="212" fill="#c62828">D(n): deglomeration cost per firm</text>
<text x="330" y="290" fill="#1565c0">u(n) = A(n) - D(n): net benefit</text>
<text x="335" y="384" text-anchor="middle" fill="currentColor">Cluster size n (number of co-located firms)</text>
<text x="20" y="190" text-anchor="middle" fill="currentColor" transform="rotate(-90 20 190)">Per-firm value (relative units)</text>
<text x="600" y="55" text-anchor="end" fill="currentColor">Schematic, not to scale</text>
</svg>

**Example**

Illustrative parameters (not empirical estimates): $a=1000$, $\varepsilon=0.10$, $d=200$, $\delta=0.25$, $u_{out}=900$.

```python
from scipy.optimize import brentq

a, eps, d, delta, u_out = 1000.0, 0.10, 200.0, 0.25, 900.0
A = lambda n: a * n**eps
D = lambda n: d * n**delta
u = lambda n: A(n) - D(n)

n_star = (a*eps / (d*delta)) ** (1 / (delta - eps))        # per-firm peak
n_crit = brentq(lambda n: u(n) - u_out, 1.0, n_star)       # unstable critical mass
n_eq   = brentq(lambda n: u(n) - u_out, n_star, 1e7)       # stable free-entry size
foc    = lambda n: u(n) - u_out + (a*eps*n**eps - d*delta*n**delta)
n_plan = brentq(foc, n_star, n_eq)                         # total-surplus optimum

print(f"n*={n_star:.1f}  u(n*)={u(n_star):.1f}  A={A(n_star):.1f}  D={D(n_star):.1f}")
print(f"critical mass={n_crit:.2f}  planner={n_plan:.1f}  free-entry={n_eq:.1f}")
```

**Output**

```text
n*=101.6  u(n*)=952.4  A=1587.4  D=635.0
critical mass=9.16  planner=325.0  free-entry=663.6
```

| $n$ | $A(n)$ | $D(n)$ | $u(n)$ |
| --- | --- | --- | --- |
| 1 | 1000.0 | 200.0 | 800.0 |
| 10 | 1258.9 | 355.7 | 903.3 |
| 50 | 1478.8 | 531.8 | 946.9 |
| 100 | 1584.9 | 632.5 | 952.4 |
| 200 | 1698.6 | 752.1 | 946.5 |
| 500 | 1861.6 | 945.7 | 915.9 |
| 1000 | 1995.3 | 1124.7 | 870.6 |

**Interpretation.** Per-firm net benefit peaks near 102 firms. Under free entry the cluster grows to about 664 firms, where the marginal entrant just breaks even. Total surplus is maximized at about 325 firms. In this parameterization, unmanaged entry therefore overshoots the efficient size, which is the rationale for managed logistics parks, zoning, congestion pricing, and cluster governance. The exact gap depends on the functional forms and parameters chosen. [Inference] Real logistics clusters likely follow a similar inverted-U pattern, but the parameters are site- and industry-specific.

### Embedding the Forces in Center-of-Gravity and Network Design Models

**Generalized continuous objective.** Extend the Weber objective with location-dependent terms:

$$\min_x\; \sum_i w_i\lVert x-p_i\rVert\;+\;R(x)\;+\;L(x)\;+\;C(x)\;-\;A(x)$$

where $R$ is land rent, $L$ is a labor-cost index, $C$ is a congestion cost, and $A$ is an agglomeration credit. Common functional forms:

- **Agglomeration potential:** $A(x)=\alpha\sum_k m_k\,e^{-\lambda\lVert x-q_k\rVert}$, with existing cluster centers $q_k$, masses $m_k$, and decay rate $\lambda$. Empirical studies commonly report rapid attenuation of spillovers with distance, though the range varies by industry and study.
- **Bid-rent surface:** $R(x)=r_0\,e^{-\beta\lVert x-c\rVert}$, rent falling with distance from a center $c$.
- **Endogenous congestion:** the BPR-type travel-time function $t=t_0\left[1+0.15\,(v/c)^4\right]$, where $v/c$ is the volume-to-capacity ratio. This turns clustering density into higher transport cost through slower links.

**Convexity warning.** The transport term is convex, but subtracting $A(x)$ generally makes the objective nonconvex. Weiszfeld iteration alone is then unreliable, and grid search, multi-start local search, or metaheuristics are appropriate.

**Discrete network design.** For candidate sites $j$ grouped into zones $k$, let $y_j\in\{0,1\}$ indicate an open facility and $n_k=\sum_{j\in k}y_j$:

$$\min\;\sum_j f_j y_j+\sum_{i,j}c_{ij}x_{ij}+\sum_k\big[D_k(n_k)-A_k(n_k)\big]$$

If the net cluster cost $D_k-A_k$ is convex in $n_k$, a piecewise-linear approximation can be embedded in a MILP without extra binaries when minimizing. If it is nonconvex (for example, increasing returns near a critical mass), SOS2 or incremental binary formulations are needed.

**Example**

```python
import numpy as np

demand = np.array([[10, 80], [60, 90], [85, 30], [20, 20], [50, 55]], float)
w      = np.array([120, 90, 70, 60, 100], float)
rate   = 0.8                                           # $k per unit flow per km
hubs   = np.array([[40, 50], [75, 40]], float)         # existing clusters
mass   = np.array([1.0, 0.6])
alpha, lam = 3000.0, 0.08                              # agglomeration scale, decay/km
c0, r0, beta = np.array([50, 50]), 1200.0, 0.045       # bid-rent center, peak, decay

xs = np.linspace(0, 100, 201)                          # 0.5 km grid
X, Y = np.meshgrid(xs, xs)
G = np.stack([X, Y], -1)
dist = lambda p: np.linalg.norm(G - p, axis=-1)

T    = rate * sum(wi * dist(pi) for wi, pi in zip(w, demand))
Aggl = alpha * sum(m * np.exp(-lam * dist(h)) for m, h in zip(mass, hubs))
Rent = r0 * np.exp(-beta * dist(c0))

def best(Z):
    i = np.unravel_index(np.argmin(Z), Z.shape)
    return (float(xs[i[1]]), float(xs[i[0]])), round(float(Z[i]), 1)

print("Center of gravity:", np.round((w[:, None] * demand).sum(0) / w.sum(), 2))
print("Transport only:     ", best(T))
print("Transport + rent:   ", best(T + Rent))
print("Transport - aggl.:  ", best(T - Aggl))
print("Full objective:     ", best(T + Rent - Aggl))
```

**Output**

```text
Center of gravity: [42.61 60.23]
Transport only:      ((50.0, 55.0), 11770.5)
Transport + rent:    ((46.0, 60.5), 12632.0)
Transport - aggl.:   ((40.0, 50.0), 9577.8)
Full objective:      ((40.0, 50.0), 10342.9)
```

**Interpretation.**

- The centroid (42.61, 60.23) and the Weber optimum (50, 55) differ because they minimize different distance measures. In this instance the Weber optimum coincides with a demand node.
- Adding rent alone pushes the site away from the high-rent center (46, 60.5).
- Adding agglomeration credits pulls the site to the existing cluster at (40, 50).
- Evaluated under the full objective, the transport-only site (50, 55) costs 11,327.5, versus 10,342.9 at (40, 50), a reduction of about 8.7%. The ranking of sites depends on the parameters, which are illustrative.

### Beyond Weber: Competition, Linkages, and Core–Periphery Dynamics

**Hotelling-type competition.** With fixed prices and inelastic demand along a line, two sellers drift toward the center (minimum differentiation). When firms also compete on price with linear transport cost, d'Aspremont, Gabszewicz, and Thisse (1979) showed no pure-strategy price equilibrium exists when firms are close. Quadratic transport cost instead produces maximum differentiation. Price competition therefore acts as a deglomeration force. Consumer comparison shopping and information effects (for example, Wolinsky 1983) act as an agglomeration force that can offset it.

**New Economic Geography (Krugman 1991).** With increasing returns, transport costs, and mobile workers or firms, two sets of forces compete:

| Centripetal (agglomeration) | Centrifugal (dispersion) |
| --- | --- |
| Home-market effect (backward linkage): firms prefer large markets | Immobile factors and demand (land, rural workers) |
| Price-index effect (forward linkage): goods are cheaper where many varieties are produced locally | Market crowding: competition among local firms |
| Thick labor markets and spillovers | Rising land rent and commuting cost |

Core–periphery outcomes tend to emerge when transport costs fall below a critical level, while high transport costs sustain dispersed activity. Several model variants, particularly those with input–output linkages or congestion, can produce non-monotonic (bell-shaped) relationships in which very low transport costs revive dispersion. This behavior is variant-dependent.

**Path dependence.** Because forces are self-reinforcing, early advantages (a port, an historical hub) can lock in. Small shocks can tip activity between locations, and removing the original advantage may not dissolve the cluster (hysteresis). [Inference] This implies that sites chosen using only present-day transport cost can underestimate the long-run advantage of an established cluster.

### Measuring Agglomeration

| Measure | Definition | Use |
| --- | --- | --- |
| Location quotient | $LQ_{ir}=\dfrac{e_{ir}/e_r}{e_i/e}$ (industry $i$ share in region $r$ relative to national share) | Quick screen of regional specialization |
| Ellison–Glaeser index | $\gamma=\dfrac{G-\left(1-\sum_m x_m^2\right)H}{\left(1-\sum_m x_m^2\right)(1-H)}$ with $G=\sum_m(s_m-x_m)^2$ and $H=\sum_i z_i^2$ | Concentration net of the effect of large plants and overall employment distribution |
| Distance-based tests | Count of same-industry neighbors within a radius, compared against a random benchmark | Continuous-space concentration without arbitrary regional borders |
| Productivity regressions | Regress firm or worker productivity on local density or market access | Estimating agglomeration elasticities |

In the Ellison–Glaeser formula, $s_m$ is region $m$'s share of industry employment, $x_m$ its share of total employment, and $z_i$ plant $i$'s share of industry employment. Thresholds of roughly 0.02 and 0.05 are commonly cited to separate low, moderate, and high concentration.

### Logistics and Supply Chain Applications

**Facility siting.** Candidate sites should be scored on transport cost *and* on cluster-dependent terms: access to gateway infrastructure, carrier density, labor availability, rent, congestion, and regulatory exposure.

**Logistics sprawl.** The literature on logistics sprawl (for example, work by Dablanc and colleagues on Paris and by Cidell on U.S. metropolitan areas) documents warehouse and terminal relocation toward outer metropolitan areas as rent and congestion rise. This is deglomeration in action. A typical consequence is longer average distance from the facility to demand centers, so network distance and vehicle-kilometers can rise even as facility cost falls. Findings vary by region and period.

**Typical decision questions:**

| Question | Relevant force |
| --- | --- |
| Should a new DC sit inside an established logistics park? | Carrier density, shared infrastructure, and labor pool versus rent and gate congestion |
| When does a cluster's growth justify a satellite site? | $D(n)$ approaching $A(n)$ at the margin |
| How much extra transport cost is acceptable for a cheaper location? | Compare $\Delta(x)$ against rent and wage savings (critical isodapane logic) |
| Is a policy-created park viable? | Whether the cluster can reach critical mass before incentives expire |
| How resilient is a concentrated network? | Risk concentration as a deglomeration cost |

**Practical modeling steps:**

1. Compute the transport-only optimum (Weber or center-of-gravity) as a baseline.
2. Collect site-level rent, wage, and congestion data and build $R(x)$, $L(x)$, $C(x)$.
3. Estimate agglomeration credits from observed rate differences, backhaul availability, or service-frequency benefits.
4. Evaluate candidate sites under the full objective and compare against the baseline.
5. Run sensitivity analysis on decay rates, credit sizes, and rent gradients, since results can be sensitive to them.

### Pitfalls and Limitations

- **Sorting versus causation:** Productive firms may choose dense areas, so observed productivity gaps can overstate true agglomeration effects.
- **Parameter uncertainty:** Agglomeration credits and decay rates are hard to estimate, and optimal sites can shift materially with small parameter changes.
- **Static framing:** Weber-type isodapane analysis is a snapshot. It does not capture dynamic entry, exit, and lock-in.
- **Simplified penalties:** The linear-penalty and circular-isodapane assumptions are convenient but approximate.
- **Heterogeneity:** Firms in the same cluster may benefit unequally, and the intersection condition assumes each firm's $A_j$ is fixed regardless of cluster composition.
- **Nonconvexity:** Models with agglomeration credits can have multiple local optima, so a single solver run may miss the best site.
- **Behavior disclaimer:** Numerical results above depend on the illustrative parameters and may differ across solver and library versions.

**Key Points**

- Agglomeration forces (scale, localization, urbanization economies; Marshall's sharing, matching, learning) lower cost or raise revenue as neighbors increase. Deglomeration forces (rent, congestion, wage pressure, competition, regulation, risk) work against them.
- Weber's critical isodapane test says firms cluster if the cluster site lies inside every firm's critical isodapane, meaning savings exceed the extra transport cost of leaving the least-cost site.
- Cluster size reflects a balance. Per-firm net benefit peaks at $n^*$, free entry overshoots, and the planner's optimum lies between them under typical Henderson-type assumptions.
- In center-of-gravity and network design models, these forces enter as location-dependent surfaces ($R$, $L$, $C$, $A$) that shift the optimum away from the pure transport-cost site and make the problem nonconvex.
- Logistics applications include port-adjacent clusters, logistics parks, and the outward drift of warehouses as rent and congestion rise.

**Related Topics**

- Weber's Industrial Location Theory and the Material Index
- Isotims, Isodapanes, and the Locational Triangle
- Weiszfeld Algorithm and Convergence Properties
- Bid-Rent Theory and Land-Use Competition
- Hotelling Spatial Competition and Minimum Differentiation
- New Economic Geography and Core–Periphery Models
- Marshall–Arrow–Romer versus Jacobs Externalities
- Ellison–Glaeser Index and Spatial Concentration Metrics
- Logistics Clusters, Freight Villages, and Inland Ports
- Logistics Sprawl and Last-Mile Network Redesign
- Congestion Modeling with BPR Functions
- Capacitated and Nonconvex Facility Location (MILP and SOS2 Formulations)
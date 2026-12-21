## Planar Versus Network Versus Discrete Location Spaces


A facility location model must first answer a structural question: where can a facility be placed, and how is distance measured? The answer defines the **location space**. The three classical choices are the continuous plane (planar), a graph of nodes and links (network), and a finite candidate list (discrete). The choice determines which solution methods apply, how much data is needed, how realistic the result is, and how hard the problem is to solve.

**Key Points**

- **Planar (continuous) models** allow a facility anywhere in $\mathbb{R}^2$ and use a closed-form distance function (Euclidean, rectilinear, or $\ell_p$). They need little data and suit early screening, but their optima may fall on infeasible land.
- **Network models** restrict distance to shortest paths on a graph and allow facilities at nodes and at points along edges. They reflect real road, rail, or pipeline structure.
- **Discrete models** choose from a finite list of candidate sites with an arbitrary cost or time matrix. They handle fixed costs, capacities, and side constraints, and they are the dominant form in practical network design.
- **Hakimi's theorem** states that a p-median optimum on a network always exists at vertices, so the network median problem reduces to a discrete one. The network center problem has no such property.
- Planar models are often used to screen a region. Discrete or network models are then used to select and validate actual sites.
- Aggregation, discretization, and distance-measurement errors are the main accuracy risks in all three spaces.

### Location Space as a Modeling Decision

Let $a_i$ be the location of demand point $i$ with weight $h_i$ (volume, demand, or volume multiplied by transport rate), and let $d(\cdot,\cdot)$ be the distance function. A general location problem for $p$ facilities is:

$$\min_{X \subset \mathcal{X},\; |X|=p} \; \sum_{i \in I} h_i \, \min_{x \in X} d(a_i, x)$$

The three paradigms differ in the feasible set $\mathcal{X}$ and in how $d$ is defined.

| Paradigm | Feasible set $\mathcal{X}$ | Distance function $d$ |
| --- | --- | --- |
| Planar | $\mathbb{R}^2$ (possibly minus forbidden regions) | Analytic formula (Euclidean, rectilinear, $\ell_p$) |
| Network | All points of a graph $G=(V,E)$, including edge interiors | Shortest-path length on $G$ |
| Discrete | A finite set $J$ of candidate sites | Any matrix $d_{ij}$ (distance, time, or cost) |

The **Center-of-Gravity Model** is the best-known planar technique in logistics. It places a facility at the volume-and-rate-weighted centroid of the demand and supply points, which approximates a minimum transport-cost location without a candidate list.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Planar, Network, and Discrete Location Spaces (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Planar, Network, and Discrete Location Spaces (svg_diagram)</text>
<rect x="10" y="50" width="230" height="230" fill="none" stroke="currentColor" stroke-width="1.5" />
<g fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="4,3">
<line x1="130" y1="160" x2="50" y2="90" />
<line x1="130" y1="160" x2="70" y2="230" />
<line x1="130" y1="160" x2="150" y2="110" />
<line x1="130" y1="160" x2="205" y2="215" />
<line x1="130" y1="160" x2="200" y2="80" />
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="50" cy="90" r="6" />
<circle cx="70" cy="230" r="6" />
<circle cx="150" cy="110" r="6" />
<circle cx="205" cy="215" r="6" />
<circle cx="200" cy="80" r="6" />
</g>
<circle cx="130" cy="160" r="8" fill="currentColor" />
<text x="142" y="178" font-size="12" fill="currentColor">x*</text>
<text x="125" y="305" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Planar (continuous)</text>
<text x="125" y="323" text-anchor="middle" font-size="11" fill="currentColor">x* may be any point in the plane</text>
<rect x="260" y="50" width="230" height="230" fill="none" stroke="currentColor" stroke-width="1.5" />
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="300" y1="100" x2="440" y2="90" />
<line x1="440" y1="90" x2="460" y2="200" />
<line x1="460" y1="200" x2="370" y2="250" />
<line x1="370" y1="250" x2="290" y2="190" />
<line x1="290" y1="190" x2="300" y2="100" />
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="300" cy="100" r="7" />
<circle cx="440" cy="90" r="7" />
<circle cx="460" cy="200" r="7" />
<circle cx="370" cy="250" r="7" />
<circle cx="290" cy="190" r="7" />
</g>
<path d="M450,135 L458,145 L450,155 L442,145 Z" fill="currentColor" />
<text x="400" y="150" font-size="11" fill="currentColor">edge point</text>
<text x="375" y="305" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Network (graph)</text>
<text x="375" y="323" text-anchor="middle" font-size="11" fill="currentColor">nodes plus points along edges</text>
<rect x="510" y="50" width="230" height="230" fill="none" stroke="currentColor" stroke-width="1.5" />
<g fill="none" stroke="currentColor" stroke-width="1">
<line x1="550" y1="100" x2="590" y2="150" />
<line x1="560" y1="220" x2="590" y2="150" />
<line x1="620" y1="200" x2="590" y2="150" />
<line x1="640" y1="120" x2="680" y2="160" />
<line x1="690" y1="90" x2="680" y2="160" />
<line x1="720" y1="150" x2="680" y2="160" />
<line x1="700" y1="230" x2="680" y2="160" />
</g>
<g fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="1.5">
<circle cx="550" cy="100" r="4" />
<circle cx="560" cy="220" r="4" />
<circle cx="640" cy="120" r="4" />
<circle cx="700" cy="230" r="4" />
<circle cx="690" cy="90" r="4" />
<circle cx="620" cy="200" r="4" />
<circle cx="720" cy="150" r="4" />
</g>
<g fill="none" stroke="currentColor" stroke-width="1.5">
<rect x="654" y="194" width="12" height="12" />
<rect x="594" y="239" width="12" height="12" />
<rect x="524" y="194" width="12" height="12" />
</g>
<g fill="currentColor">
<rect x="584" y="144" width="12" height="12" />
<rect x="674" y="154" width="12" height="12" />
</g>
<text x="625" y="305" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Discrete (candidate list)</text>
<text x="625" y="323" text-anchor="middle" font-size="11" fill="currentColor">filled squares = selected, hollow = unused</text>
</svg>

### Planar (Continuous) Location Space

**Feasible set.** Any point $(x,y)$ in the plane. Optionally, forbidden regions (lakes, protected land, existing buildings) are removed, or a bounding region is imposed.

**Distance norms.** Most planar models use the $\ell_p$ family:

$$d_p(x,a) = \left(|x_1-a_1|^p + |x_2-a_2|^p\right)^{1/p}$$

| Norm | $p$ | Formula | Interpretation |
| --- | --- | --- | --- |
| Rectilinear (Manhattan) | 1 | $\lvert x_1-a_1\rvert + \lvert x_2-a_2\rvert$ | Grid-like street networks |
| Euclidean | 2 | $\sqrt{(x_1-a_1)^2+(x_2-a_2)^2}$ | Unconstrained movement (air, drones, pipelines in open terrain) |
| Chebyshev | $\infty$ | $\max(\lvert x_1-a_1\rvert,\lvert x_2-a_2\rvert)$ | Simultaneous movement on two axes, such as gantry or crane travel |

To approximate road distance from straight-line distance, a scaling factor is often applied, so $d_{road} \approx \kappa \, d_{Euclid}$. Values of $\kappa$ near 1.2 to 1.3 are commonly cited for road networks [Inference: the appropriate value varies by region and terrain and should be calibrated against routing data]. Fitted $\ell_p$ distances with scaling parameters (Love and Morris) are another approximation. A constant $\kappa$ rescales all distances by the same factor, so it does not change the optimal location in a single-facility Euclidean problem, but it matters when comparing against fixed costs or service-time limits.

**Single-facility Euclidean problem (Weber problem).** Minimize

$$F(x,y) = \sum_{i=1}^{n} w_i \sqrt{(x-a_i)^2 + (y-b_i)^2}$$

- $F$ is convex, and strictly convex unless all points are collinear, so a local optimum is global.
- The simple weighted centroid $\bar{x} = \sum w_i a_i / \sum w_i$ minimizes the sum of weighted **squared** distances, not the Weber objective. Using it for the Weber problem is a heuristic that is usually close but not exact.
- The **Weiszfeld iteration** converges to the optimum:

$$x^{(k+1)} = \frac{\sum_i w_i a_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}, \qquad d_i^{(k)} = \lVert x^{(k)} - a_i \rVert$$

- The update is undefined if an iterate coincides with a demand point. Modified versions (such as Vardi and Zhang's) handle this. A demand point $a_k$ is itself optimal when

$$w_k \ge \left\lVert \sum_{i \ne k} w_i \frac{a_k - a_i}{\lVert a_k - a_i \rVert} \right\rVert$$

This happens when one weight dominates the others.

- Convergence slows when the optimum lies close to a demand point.

**Rectilinear Weber problem.** The objective separates by coordinate:

$$\min_{x,y} \sum_i w_i\left(|x-a_i| + |y-b_i|\right)
= \min_x \sum_i w_i |x-a_i| + \min_y \sum_i w_i |y-b_i|$$

The optimal $x$ is a **weighted median** of the $a_i$ and the optimal $y$ is a weighted median of the $b_i$. The solution can be non-unique (an interval or rectangle of optima), and optimal coordinates always coincide with demand-point coordinates.

**Minimax (center) problem.** Minimizing the maximum distance to any demand point is equivalent to finding the center of the smallest circle enclosing the points in the Euclidean case. It is solvable in linear time in the number of points.

**Multi-facility planar problems.** For $p>1$ facilities, the planar p-median problem (multi-Weber) is NP-hard. The standard heuristic is Cooper's alternating location-allocation procedure:

1. Choose initial facility locations.
2. Allocate each demand point to its nearest facility.
3. Re-solve a single-facility Weber problem for each cluster.
4. Repeat steps 2 and 3 until assignments stop changing.

This converges to a local optimum, so multiple random starts are used.

**Large-area caveats.** Over regional or continental extents, planar coordinates introduce distortion. Treating latitude and longitude as Cartesian coordinates is wrong because the length of one degree of longitude shrinks with the cosine of latitude. Use projected coordinates or great-circle distances:

$$d = 2R \arcsin\sqrt{\sin^2\!\frac{\Delta\varphi}{2} + \cos\varphi_1\cos\varphi_2\sin^2\!\frac{\Delta\lambda}{2}}, \qquad R \approx 6371\ \text{km}$$

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Minimal data (coordinates and weights) | Optimum may fall on water, mountains, or unavailable land |
| Fast, often closed-form or simple iteration | Straight-line distance may misrepresent real routes |
| Gives a good starting region for a search | Cannot represent fixed costs, capacities, or site-specific rules directly |
| Convex in the single-facility case | Multi-facility versions are NP-hard and heuristic |

### Network Location Space

**Definition.** Let $G=(V,E)$ be a connected graph with nonnegative edge lengths $\ell_e$ (distance, time, or cost) and node weights $w_v$. The **point set** $P(G)$ includes every vertex and every point along every edge. Distance $d(x,y)$ is the length of the shortest path. For a point at distance $t$ from endpoint $u$ on an edge $(u,v)$ of length $L$:

$$d(i, x) = \min\left(d(i,u) + t,\; d(i,v) + L - t\right)$$

**Network problem types**

| Problem | Objective | Notes |
| --- | --- | --- |
| 1-median / p-median | Minimize $\sum_i w_i\, d(i,X)$ | Total weighted distance |
| 1-center / p-center | Minimize $\max_i w_i\, d(i,X)$ | Worst-case distance |
| Covering | Minimize facilities or maximize demand within radius $R$ | Used for service-time standards |

**Vertex versus absolute solutions.** A *vertex* solution places the facility only at nodes. An *absolute* solution allows any point of $P(G)$.

- **Hakimi's median theorem.** For nonnegative node weights and edge lengths, the absolute p-median has an optimal solution consisting only of vertices. This is why network median problems are almost always solved over nodes.
- **Absolute center.** The center problem does not have this property. The absolute center may lie in the interior of an edge and can have a strictly smaller radius than the best vertex center.

**Locating the absolute center on an edge.** On edge $(u,v)$, the eccentricity function is the upper envelope of piecewise linear functions. For two nodes $i$ and $j$ whose distances are $d(i,u)+t$ and $d(j,v)+L-t$, the balancing point is

$$t^* = \frac{d(j,v) - d(i,u) + L}{2}$$

**Special structure: trees.** When $G$ is a tree, the 1-median is at the weighted centroid node, meaning the node at which no incident branch carries more than half of the total weight (Goldman's result). The unweighted 1-center is the midpoint of the longest path (the diameter). Polynomial-time algorithms exist for p-median and p-center on trees, whereas the general-graph p-median and p-center problems are NP-hard.

**Practical network data**

- Nodes represent demand zones, intersections, ports, or terminals. Edges represent road, rail, or shipping links.
- Edge lengths may be distance, free-flow time, or percentile transit time.
- Directed arcs, turn restrictions, and time-of-day variation can be added, though results such as Hakimi's theorem assume symmetric distances in the classical form [Inference: asymmetric extensions often retain a node-based property for the median, but the conditions should be verified for the specific model].

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Distances reflect real connectivity | Requires a network dataset and an all-pairs shortest-path computation |
| Absolute center captures better worst-case siting | Optimal edge points are not always purchasable or buildable |
| Vertex-optimality of the median enables discrete solution methods | Edge interior locations are rarely realistic for warehouses, which need land and access |
| Naturally supports travel-time and covering criteria | Still ignores fixed cost and capacity unless embedded in a discrete model |

### Discrete Location Space

**Definition.** The feasible set is a finite candidate list $J$. Demand is represented by a finite set $I$. The distance matrix $d_{ij}$ can contain road distance, travel time, or total landed cost, and need not satisfy the triangle inequality or symmetry.

**Core formulations.** With $y_j \in \{0,1\}$ (site opened) and $x_{ij} \in [0,1]$ (share of demand $i$ served by $j$):

*Uncapacitated fixed-charge facility location (UFLP):*

$$\begin{aligned}
\min \quad & \sum_{j} f_j y_j + \sum_{i}\sum_{j} h_i c_{ij} x_{ij} \\
\text{s.t.} \quad & \sum_j x_{ij} = 1 \quad \forall i \\
& x_{ij} \le y_j \quad \forall i,j
\end{aligned}$$

*p-median:* remove the fixed cost term and add $\sum_j y_j = p$.

*Capacitated variant (CFLP):* add $\sum_i h_i x_{ij} \le K_j y_j$ for every $j$.

*Covering variants:* use the coverage set $N_i = \{j : d_{ij} \le R\}$ with $\sum_{j \in N_i} y_j \ge 1$ (set covering) or a covered-demand objective with a fixed number of facilities (maximal covering).

**Solution approaches**

- Exact: mixed-integer programming with strong linking constraints ($x_{ij} \le y_j$ rather than aggregated forms), branch and bound, Lagrangian relaxation.
- Heuristic: greedy add, drop, and vertex-substitution (Teitz and Bart) procedures, local search, and metaheuristics for large instances.
- Complexity: UFLP, CFLP, and p-median are NP-hard, but mid-sized instances are routinely solved by modern solvers. The strong-formulation LP relaxation is often tight in practice, though this is instance dependent.

**Strengths and limits**

| Strengths | Limits |
| --- | --- |
| Handles fixed costs, capacities, multi-echelon structure, and side constraints | Solution quality depends on the candidate list |
| Candidate sites are real, available, and zoned | Large candidate lists enlarge the model quickly |
| Accepts arbitrary cost matrices (time, tariff, border dwell) | Requires full data collection for every demand and candidate pair |
| Mature solver support | May miss an unlisted site that is better than all listed ones |

### Relationships and Transformations Between Spaces

- **Network to discrete.** By Hakimi's theorem, a node-restricted p-median is optimal over the whole network, so the candidate list can be the node set. For the center problem, candidate points can be extended with edge points (the *Hakimi* or *local-center* candidates computed from the balancing formula above).
- **Planar to discrete (discretization).** Overlay a grid or generate candidate sites near the planar optimum, then evaluate them with realistic distances. Finer grids reduce discretization error but increase model size. For rectilinear problems, restricting candidates to the grid formed by demand-point coordinates is sufficient.
- **Planar to network (embedding).** Replace Euclidean distance with shortest paths on a road graph. The planar result then serves as a seed region.
- **Aggregation.** Demand points are usually aggregated to zone centroids, which introduces measured-distance error in all three paradigms (studied by Hillsman and Rhoda and by Current and Schilling). Finer zones or demand-weighted centroids reduce it.
- **Decision pipeline.** A common practice is to use a planar model for screening, a network model for travel-time and coverage analysis, and a discrete model for the final selection.

### Comparison of the Three Spaces

| Dimension | Planar | Network | Discrete |
| --- | --- | --- | --- |
| Feasible locations | Any point in the plane | Nodes and edge points | Listed candidate sites |
| Distance source | Formula ($\ell_p$, great-circle) | Shortest path on graph | Arbitrary matrix |
| Fixed costs and capacities | Not natively included | Rarely included | Natively included |
| Data required | Coordinates and weights | Graph with edge lengths | Candidate list and cost or time matrix |
| Typical solution method | Closed form, Weiszfeld, Cooper's heuristic | Shortest paths, Hakimi vertex search, edge scanning | MILP, Lagrangian relaxation, heuristics |
| Complexity (multi-facility) | NP-hard | NP-hard on general graphs, polynomial on trees | NP-hard |
| Optimality scope | Global for single-facility convex case | Global over $P(G)$ | Global over the list only |
| Main risk | Infeasible or unrealistic site, distance error | Edge-interior sites not buildable | Candidate list omission |
| Typical logistics use | Regional screening, COG pre-analysis | Emergency response, rail/road corridor siting, coverage analysis | Distribution network design with real sites |

### Worked Example: Planar Location

**Example**

Five demand points (coordinates in km, weights as volume multiplied by transport rate):

| Point | $(x,y)$ | Weight |
| --- | --- | --- |
| P1 | (10, 80) | 40 |
| P2 | (30, 20) | 25 |
| P3 | (60, 70) | 20 |
| P4 | (85, 30) | 30 |
| P5 | (90, 90) | 35 |

```python
import math

# (x_km, y_km, weight) -- weight = annual volume x rate (arbitrary units)
pts = [(10, 80, 40), (30, 20, 25), (60, 70, 20), (85, 30, 30), (90, 90, 35)]
W = sum(w for _, _, w in pts)

def euclid_cost(x, y):
    return sum(w * math.hypot(x - a, y - b) for a, b, w in pts)

def manhattan_cost(x, y):
    return sum(w * (abs(x - a) + abs(y - b)) for a, b, w in pts)

# 1) Center of gravity (weighted centroid)
cx = sum(a * w for a, _, w in pts) / W
cy = sum(b * w for _, b, w in pts) / W
print(f"Center of gravity : ({cx:.2f}, {cy:.2f})  "
      f"Euclid cost = {euclid_cost(cx, cy):.1f}  Manhattan cost = {manhattan_cost(cx, cy):.1f}")

# 2) Weiszfeld iteration for the Euclidean Weber problem
x, y = cx, cy
for k in range(1, 1001):
    ds = [max(math.hypot(x - a, y - b), 1e-12) for a, b, _ in pts]
    den = sum(w / d for (_, _, w), d in zip(pts, ds))
    nx = sum(a * w / d for (a, _, w), d in zip(pts, ds)) / den
    ny = sum(b * w / d for (_, b, w), d in zip(pts, ds)) / den
    step = math.hypot(nx - x, ny - y)
    x, y = nx, ny
    if k in (1, 5, 20) or step < 1e-6:
        print(f"  iter {k:3d}: ({x:.3f}, {y:.3f})  Euclid cost = {euclid_cost(x, y):.2f}")
    if step < 1e-6:
        break
print(f"Weiszfeld optimum : ({x:.2f}, {y:.2f})  Euclid cost = {euclid_cost(x, y):.1f}")

# 3) Rectilinear Weber: weighted median in each coordinate independently
def weighted_median(pairs):
    pairs = sorted(pairs)
    half, acc = sum(w for _, w in pairs) / 2, 0
    for v, w in pairs:
        acc += w
        if acc >= half:
            return v

mx = weighted_median([(a, w) for a, _, w in pts])
my = weighted_median([(b, w) for _, b, w in pts])
print(f"Rectilinear median: ({mx}, {my})  Manhattan cost = {manhattan_cost(mx, my):.1f}  "
      f"Euclid cost = {euclid_cost(mx, my):.1f}")
```

**Output**



```
Center of gravity : (53.67, 61.00)  Euclid cost = 6257.8  Manhattan cost = 8586.7
  iter   1: (56.051, 63.468)  Euclid cost = 6212.29
  iter   5: (58.771, 67.132)  Euclid cost = 6179.07
  iter  20: (59.624, 69.011)  Euclid cost = 6174.33
  iter 253: (59.805, 69.473)  Euclid cost = 6174.15
Weiszfeld optimum : (59.80, 69.47)  Euclid cost = 6174.1
Rectilinear median: (60, 70)  Manhattan cost = 8100.0  Euclid cost = 6174.4
```

**Interpretation**

- The weighted centroid is a good starting point, but the Weiszfeld optimum lowers the Euclidean cost from 6257.8 to about 6174.1, a reduction of roughly 1.3%.
- The two metrics produce different optimal locations. Under rectilinear distance the best point is the weighted median (60, 70), which lowers the Manhattan cost from 8586.7 to 8100.0, about 5.7%. The centroid is a poor choice for rectilinear problems.
- The Weiszfeld optimum lies close to demand point P3 at (60, 70). This is why convergence took 253 iterations to reach a tolerance of $10^{-6}$ and why the rectilinear median happens to give a nearly identical Euclidean cost. This is data-dependent behavior, not a general rule.
- Exact iteration counts and trailing digits may vary slightly with floating-point behavior and the chosen tolerance.
- The result is a planar optimum only. It must be snapped to an actual site and re-evaluated with road distances.

### Worked Example: Network and Discrete Location

**Example**

A five-node ring network with edge lengths (travel time in hours) A–B = 6, B–C = 4, C–D = 7, D–E = 5, E–A = 8, and node demands A = 10, B = 20, C = 15, D = 25, E = 30.

```python
import itertools

nodes = ["A", "B", "C", "D", "E"]
edges = {("A", "B"): 6, ("B", "C"): 4, ("C", "D"): 7, ("D", "E"): 5, ("E", "A"): 8}
demand = {"A": 10, "B": 20, "C": 15, "D": 25, "E": 30}

# All-pairs shortest paths (Floyd-Warshall)
INF = float("inf")
d = {i: {j: 0 if i == j else INF for j in nodes} for i in nodes}
for (u, v), L in edges.items():
    d[u][v] = d[v][u] = L
for k in nodes:
    for i in nodes:
        for j in nodes:
            d[i][j] = min(d[i][j], d[i][k] + d[k][j])

print("Vertex 1-median / 1-center:")
for j in nodes:
    cost = sum(demand[i] * d[i][j] for i in nodes)
    ecc = max(d[i][j] for i in nodes)
    print(f"  {j}: weighted distance = {cost:4d}   max distance = {ecc}")

# Absolute (edge-interior) search: scan every point of every edge in 0.001 steps
best_center, best_median = (INF, None), (INF, None)
for (u, v), L in edges.items():
    for s in range(int(L * 1000) + 1):
        t = s / 1000
        dist = {i: min(d[i][u] + t, d[i][v] + L - t) for i in nodes}
        ecc = max(dist.values())
        cost = sum(demand[i] * dist[i] for i in nodes)
        if ecc < best_center[0] - 1e-9:
            best_center = (ecc, (u, v, t))
        if cost < best_median[0] - 1e-9:
            best_median = (cost, (u, v, t))
print(f"Absolute 1-center: radius {best_center[0]:.1f} on edge {best_center[1][0]}-{best_center[1][1]} "
      f"at {best_center[1][2]:.1f} from {best_center[1][0]}")
print(f"Absolute 1-median: cost {best_median[0]:.0f} on edge {best_median[1][0]}-{best_median[1][1]} "
      f"at {best_median[1][2]:.1f} from {best_median[1][0]}")

# Discrete p-median over the candidate set J = nodes (full enumeration)
for p in (1, 2):
    results = []
    for S in itertools.combinations(nodes, p):
        cost = sum(demand[i] * min(d[i][s] for s in S) for i in nodes)
        worst = max(min(d[i][s] for s in S) for i in nodes)
        results.append((cost, worst, "+".join(S)))
    results.sort()
    cost, worst, S = results[0]
    print(f"Discrete p={p} median: sites {S}  weighted distance = {cost}  max distance = {worst}")
```

**Output**



```
Vertex 1-median / 1-center:
  A: weighted distance =  835   max distance = 13
  B: weighted distance =  815   max distance = 14
  C: weighted distance =  715   max distance = 12
  D: weighted distance =  605   max distance = 13
  E: weighted distance =  665   max distance = 14
Absolute 1-center: radius 11.0 on edge C-D at 1.0 from C
Absolute 1-median: cost 605 on edge C-D at 7.0 from C
Discrete p=1 median: sites D  weighted distance = 605  max distance = 13
Discrete p=2 median: sites B+E  weighted distance = 245  max distance = 6
```

**Interpretation**

- **Hakimi's theorem in action.** The absolute 1-median found by scanning the entire network is at 7.0 from C on the 7-hour edge C–D, which is node D itself. Its cost (605) equals the best vertex median, so searching edge interiors gains nothing for the median objective.
- **The center problem differs.** The best vertex center is C with radius 12, but the absolute center is on edge C–D, 1 hour from C, with radius 11. Check with the balancing formula: node A reaches this point via C at $10 + 1 = 11$, and node E reaches it via D at $5 + 7 - 1 = 11$. The two farthest nodes are balanced at 11.
- **Discrete selection.** With a candidate set equal to the node set, $p=1$ reproduces the network median (D), and $p=2$ selects B and E with total weighted time 245 and a worst-case time of 6 hours.
- The edge scan is a brute-force illustration. Exact algorithms evaluate only breakpoints of the piecewise-linear envelope.

### Selecting the Appropriate Space

```mermaid
flowchart TD
    A["Define facility type and decision stage"] --> B{"Is a finite list of feasible sites available?"}
    B -- Yes --> C["Discrete model: UFLP, CFLP, p-median, covering"]
    B -- No --> D{"Is movement constrained to roads, rail, or links?"}
    D -- Yes --> E["Network model: nodes plus edge-interior points"]
    D -- No --> F{"Is screening-level or free-space analysis acceptable?"}
    F -- Yes --> G["Planar model: COG, Weber, rectilinear"]
    F -- No --> H["Collect network data or build a candidate list"]
    H --> B
    E --> I["Generate candidate sites from nodes, interchanges, and edge points"]
    I --> C
    G --> J["Snap result to real sites and re-evaluate on network distances"]
    J --> C
    C --> K["Validate with sensitivity analysis on demand, cost, and service time"]
```

| Situation | Preferred Space | Reason |
| --- | --- | --- |
| Early greenfield screening with only coordinates available | Planar | Fast, low data requirement |
| Air, drone, or pipeline movement in open terrain | Planar (Euclidean or great-circle) | Distance approximates straight-line movement |
| City street grid with orthogonal travel | Planar (rectilinear) | Distance matches grid geometry |
| Ambulance, fire, or emergency station siting | Network (center or covering) | Worst-case response time on real roads matters |
| Warehouse selection with fixed costs, capacities, and zoning | Discrete | Only real sites with costs can be selected |
| Multi-echelon distribution network design | Discrete | Side constraints and cost structure are central |
| Regional hub placement along a rail or road corridor | Network, then discrete | Corridor structure first, site feasibility second |

### Practical Considerations and Common Pitfalls

- **Treating the planar optimum as final.** The optimum may sit in a river, a residential zone, or a congested area. Treat it as a search region.
- **Applying the weighted centroid to non-squared-distance problems.** The centroid is optimal only for squared Euclidean cost. Use the Weiszfeld iteration for linear Euclidean distance and weighted medians for rectilinear distance.
- **Using latitude and longitude as Cartesian coordinates.** Project the coordinates or use great-circle distance.
- **Relying on a constant circuity factor everywhere.** Detour ratios differ near rivers, mountains, and borders, and a single $\kappa$ may bias service-time estimates. Calibrate against routing data.
- **Placing facilities on edge interiors without checking buildability.** Absolute centers describe a mathematical optimum, so they need conversion to the nearest feasible site.
- **Ignoring candidate list quality.** A discrete optimum is optimal only over the list. Test sensitivity by adding candidates suggested by planar or network analysis.
- **Aggregation error.** Collapsing many customers into one centroid can distort distances, especially near the facility. Use finer zoning or compare with disaggregated results.
- **Mixing metrics in one comparison.** Costs computed with Euclidean, Manhattan, and road distances are not comparable. Re-evaluate every candidate with a single, consistent metric before comparing.
- **Assuming solver behavior is fixed.** Iteration counts, tie-breaking among equal-cost optima, and runtime vary with solver version, parameters, and data.

**Conclusion**

Planar, network, and discrete location spaces are alternative abstractions of the same decision. Planar models are compact and convenient for screening, with closed forms and convex objectives in the single-facility case. Network models reflect real connectivity and expose structural results such as Hakimi's theorem and the possibility of an edge-interior absolute center. Discrete models are the practical workhorse because they accommodate fixed costs, capacities, and real candidate sites. In practice the three are used in sequence: planar or network analysis identifies promising regions and candidate sites, and a discrete optimization with realistic distances selects the final design.

**Related Topics**

- Weber problem, Weiszfeld algorithm, and its convergence refinements
- Center-of-Gravity Model with multiple supply and demand points
- Rectilinear and $\ell_p$ distance fitting for road networks
- Cooper's location-allocation heuristic and multi-Weber problems
- Hakimi's theorems and absolute versus vertex centers
- p-median, p-center, set covering, and maximal covering formulations
- Uncapacitated and capacitated fixed-charge facility location
- Candidate site generation and screening
- Demand aggregation and measurement error
- Routing engines and travel-time matrix construction
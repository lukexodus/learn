## Distance with Barriers and Forbidden Regions


### Overview

Standard distance measures assume that every straight or grid-aligned path between two points is traversable and that a facility can be placed anywhere. Real logistics geography violates both assumptions. Rivers, lakes, mountains, rail corridors, fenced industrial sites, protected areas, military zones, and restricted urban zones interfere with travel, with siting, or with both.

Refresher on the **Center-of-Gravity (CoG) model**: the facility is placed at the point $x$ that minimizes the weighted transport cost $\sum_i w_i\, d(x, p_i)$, where $w_i$ is the demand weight of point $p_i$. In the classical version (the continuous Weber problem), $d$ is a norm on an unobstructed plane. When $d$ is replaced by a barrier-aware shortest-path distance, or when $x$ must lie in a feasible subset of the plane, the problem changes in character: the objective can lose convexity, the optimum can move onto an obstacle boundary, and the distance itself requires a path computation.

**Key Points**

- A **barrier** restricts *travel*. A **forbidden region** restricts *facility placement*. A region can be one, the other, or both.
- Barrier distance is the length of the shortest path that stays in the free space. It is still a metric, but it is no longer a norm and it is not convex in the facility position.
- Three computational routes exist: **geometric** (visibility graphs, gate or bridge models), **network** (routing engines in which barriers are absent edges), and **raster** (cost surfaces).
- Ignoring barriers always **underestimates** distance, because the barrier distance is at least the unobstructed distance.

---

### Taxonomy

| Type | Restricts | Typical examples | Modeling device |
| --- | --- | --- | --- |
| Impassable barrier | Travel | Lake, fenced airport, restricted military area | Remove free space; shortest path around it |
| Barrier with gates | Travel | River with bridges, rail line with level crossings, border with crossing points | Route must pass through a gate point |
| Semi-permeable barrier | Travel (cost) | Congested zone, rough terrain, toll cordon | Weighted-region cost per unit length |
| Forbidden region (siting only) | Facility location | Flood plain, protected area, residential zoning | Feasible set $\mathcal{X} = \mathbb{R}^2 \setminus \operatorname{int}(\mathcal{F})$ |
| Combined | Both | Large lake: no building on it, no travel across it | Barrier distance plus restricted feasible set |
| Time-dependent barrier | Travel (time) | Bridge closures, low-emission zone hours, tidal causeways | Time-indexed graph or edge availability |

---

### Formal Definitions

Let $\mathcal{B} \subset \mathbb{R}^2$ be the union of obstacles, and $\mathcal{F}_{free} = \mathbb{R}^2 \setminus \operatorname{int}(\mathcal{B})$ the free space. The **barrier distance** between two points $a, b \in \mathcal{F}_{free}$ is:

$$d_{\mathcal{B}}(a,b) = \inf \left\{ \operatorname{len}(\gamma) \;:\; \gamma \text{ a path from } a \text{ to } b \text{ with } \gamma \subset \mathcal{F}_{free} \right\}$$

with $d_{\mathcal{B}}(a,b) = \infty$ if $a$ and $b$ lie in different connected components of the free space.

**Properties**

1. **Metric:** $d_{\mathcal{B}}$ is non-negative, symmetric, and satisfies the triangle inequality, because it is a shortest-path distance in a connected space.
2. **Lower bound:** $d_{\mathcal{B}}(a,b) \ge d_E(a,b)$, with equality exactly when the segment $\overline{ab}$ lies in the free space.
3. **Detour ratio:** $\rho(a,b) = d_{\mathcal{B}}(a,b)/d_E(a,b) \ge 1$, which plays the same role as a circuity factor but is determined by geometry rather than estimated.
4. **Not a norm:** it is not translation invariant, and as a function of one argument it is generally not convex.

**Forbidden-region location problem.** With $\mathcal{F}$ the forbidden set:

$$\min_{x \in \mathbb{R}^2 \setminus \operatorname{int}(\mathcal{F})} \; \sum_{i=1}^{n} w_i \, d(x, p_i)$$

Boundary points of $\mathcal{F}$ are normally allowed as sites. The feasible set is nonconvex whenever $\mathcal{F}$ is nonempty and bounded, so convex-optimization guarantees do not apply directly.

---

### Euclidean Shortest Paths Around Polygonal Obstacles

**Structural result.** For polygonal obstacles, a Euclidean shortest path is a polygonal chain whose interior vertices are vertices of the obstacles (specifically, convex corners of the obstacles as seen from the free space). Every shortest path therefore lives in the **visibility graph**.

**Visibility graph construction**

- Nodes: the source, the target, and all obstacle vertices.
- Edge $(u, v)$ exists if the open segment $\overline{uv}$ does not enter the interior of any obstacle (touching or running along a boundary is allowed).
- Edge weight: $\|u - v\|_2$.
- Shortest path: Dijkstra's algorithm on this graph.

**Complexity.** With $N$ total vertices, the graph can have $O(N^2)$ edges. Naive construction tests each pair against each obstacle edge, giving $O(N^3)$. Output-sensitive and plane-sweep algorithms are asymptotically faster (for example $O(N^2)$ or $O(N \log N + k)$ for $k$ edges). Continuous-Dijkstra methods achieve $O(N \log N)$ time for a single-source shortest-path map, though these are used mainly in theory and specialized software.

**Practical vertex reduction**

- Simplify obstacle outlines (for example Douglas–Peucker), but expand the simplified outline outward so it still covers the true obstacle. Otherwise computed paths may cut through real barriers.
- Replace each obstacle by its convex hull when travel into the concavities is irrelevant (this overestimates blocked area and therefore distance).

#### Circular Obstacle: Closed Form

Refresher on **tangent-arc-tangent paths**: when a straight segment is blocked by a disk, the shortest path leaves the source along a tangent to the circle, follows the circle's arc, and leaves along a second tangent to the target.

For a disk of center $c$ and radius $r$, points $a$ and $b$ outside it, define $d_a = \|a - c\|$, $d_b = \|b - c\|$, and $\theta$ as the angle at $c$ between $a - c$ and $b - c$ (with $0 \le \theta \le \pi$). The segment $\overline{ab}$ is blocked if and only if:

$$\theta > \arccos\!\left(\frac{r}{d_a}\right) + \arccos\!\left(\frac{r}{d_b}\right)$$

In that case:

$$d_{\mathcal{B}}(a,b) = \sqrt{d_a^2 - r^2} + \sqrt{d_b^2 - r^2} + r\left[\theta - \arccos\!\left(\frac{r}{d_a}\right) - \arccos\!\left(\frac{r}{d_b}\right)\right]$$

otherwise $d_{\mathcal{B}}(a,b) = \|a - b\|$. This is the classical single forbidden-circle case studied in early forbidden-region location research.

---

### Rectilinear Distance with Barriers

Refresher on **rectilinear (Manhattan) distance**: $d_R(a,b) = |x_a - x_b| + |y_a - y_b|$, the length of any monotone axis-parallel path between two points.

**Without a blocking barrier**, rectilinear distance is unchanged whenever a monotone path avoiding the barrier exists. A barrier increases distance only when it cuts off *all* monotone paths. Typical cases are a long wall or river between the two points.

**Gate (bridge) model.** For a barrier with crossing points $g_1, \dots, g_K$ (bridges, tunnels, level crossings), with $a$ and $b$ on opposite sides:

$$d_{\mathcal{B}}(a,b) = \min_{k=1,\dots,K} \left[ d(a, g_k) + d(g_k, b) \right]$$

where $d$ is the rectilinear distance on each side. This is a small enumeration, so it is cheap even for many origin-destination pairs.

**Grid and candidate structure.** For axis-parallel rectangular obstacles, shortest rectilinear paths can be found on the grid of horizontal and vertical lines through the source, the target, and the obstacle corners. The classical result for rectilinear location with barriers is that an optimal facility position can be found within a finite candidate set built from such lines through demand points and barrier extreme points (Larson and Sadiq).

---

### Weighted Regions and Semi-Permeable Barriers

When a region can be crossed at a higher cost per unit length (rough terrain, dense urban cores, congestion charge zones), the path cost is:

$$\operatorname{cost}(\gamma) = \int_\gamma c(s)\, ds$$

where $c(s)$ is the cost per unit length at position $s$. For two homogeneous regions with unit costs $c_1$ and $c_2$, an optimal path refracts at the boundary like light, following **Snell's law**:

$$c_1 \sin\theta_1 = c_2 \sin\theta_2$$

with $\theta_1$ and $\theta_2$ the angles from the boundary normal. Consequently, a path may deliberately skirt a high-cost region, or cross it at a steep angle to minimize the length inside it. The impassable barrier is the limit $c \to \infty$.

---

### Network View: Barriers as Missing Edges

On a road network, barriers are usually implicit: a river is a barrier because only the bridge edges cross it, and a restricted zone is a barrier because its edges are removed for the chosen vehicle class. Shortest-path matrices computed by routing engines then include barrier effects automatically.

| Barrier source | How it appears in a network model |
| --- | --- |
| River or railway | Only crossing edges (bridges, level crossings) connect the sides |
| Truck ban or weight limit | Edges removed through vehicle profile or access rules |
| Low-emission or congestion zone | Edges excluded, or penalized with a cost |
| Ferry | Edge with fixed duration and schedule-dependent waiting |
| Temporary closure | Edge removal in a scenario or time-indexed graph |
| Border | Crossing edges with added dwell time |

Many routing engines allow per-request exclusion of areas or road classes (for example avoid-polygon or exclude-polygon options). Parameter names and capabilities vary by engine and version, so consult the documentation of the engine in use.

**Key Points**

- Network distance is correct only if the network data contains the real crossings and restrictions. Missing bridges or wrong access tags are the most common source of barrier error.
- A restricted-zone exclusion polygon should be applied consistently to *all* origins, destinations, and candidate sites in one study.

---

### Raster Cost Surfaces

A **cost surface** (friction surface) divides the area into cells, each with a traversal cost, and treats forbidden cells as infinite cost. Shortest paths are computed with Dijkstra on the cell graph, or with continuous methods such as fast marching, which solves the eikonal equation $|\nabla T(x)| = c(x)$ for arrival cost $T$.

**Metrication error.** Restricting movement to a fixed set of neighbor directions overestimates distance for directions between the allowed ones. If $\Delta$ is the largest angular gap between neighbor directions, the worst-case multiplicative error is:

$$\frac{1}{\cos(\Delta/2)} - 1$$

| Neighborhood | Largest angular gap $\Delta$ | Worst-case overestimate |
| --- | --- | --- |
| 4-neighbors | 90° | about 41% |
| 8-neighbors | 45° | about 8.2% |
| 16-neighbors (with knight moves) | about 26.6° | about 2.8% |
| Any-angle methods (for example Theta*) | continuous | small, but cell-corner effects remain |

Cell size also matters: a barrier narrower than a cell can disappear, and a one-cell gap can create an artificial crossing. Choose a cell size well below the narrowest barrier or gate feature.

---

### Location Models with Barriers and Forbidden Regions

#### Nonconvexity and Candidate Sets

For a fixed demand point $p_i$, the plane partitions into **visibility cells**. Inside a cell, $d_{\mathcal{B}}(x, p_i)$ is the length of a path through a fixed chain of obstacle vertices, so it equals a constant plus a Euclidean distance to one vertex, which is convex in $x$ on that cell. Globally, the function is the pointwise minimum over such pieces, so the objective $\sum_i w_i\, d_{\mathcal{B}}(x, p_i)$ can have **several local minima**. Solution approaches in the barrier-location literature (Katz and Cooper; Larson and Sadiq; Batta, Ghose, and Palekar; Aneja and Parlar; Hamacher and Klamroth; Klamroth) share this logic:

1. Partition the plane into regions where the objective has a simple form.
2. Solve a convex subproblem in each region (or identify a finite candidate set).
3. Compare the region optima.

#### Forbidden Region Boundary Property

**Statement.** Let $f$ be convex, let $\mathcal{F}$ be a convex forbidden region, and let $x^*$ be an unconstrained minimizer of $f$. If $x^* \in \operatorname{int}(\mathcal{F})$, then some optimal feasible solution lies on $\operatorname{bd}(\mathcal{F})$.

**Proof sketch.** Let $y$ be any feasible point (outside the interior of $\mathcal{F}$). The segment from $y$ to $x^*$ enters $\operatorname{int}(\mathcal{F})$, so it crosses $\operatorname{bd}(\mathcal{F})$ at some point $z$. By convexity, $f(z) \le \max\{f(y), f(x^*)\} = f(y)$, since $f(x^*) \le f(y)$. So $z$ is feasible and at least as good as $y$. ∎

**Consequence.** The search reduces from a two-dimensional region to the **boundary curve** of the forbidden set, a one-dimensional problem. If $x^*$ lies outside $\mathcal{F}$, the constrained and unconstrained optima coincide.

When the objective uses squared Euclidean distance, $f(x) = \sum_i w_i \|x - p_i\|^2 = W\|x - g\|^2 + \text{const}$, with $W = \sum_i w_i$ and $g$ the weighted centroid. The constrained minimizer is then simply the feasible point nearest to $g$. For a circular forbidden region with center $c$ and radius $r$ containing $g$, this is:

$$x^{\dagger} = c + r \cdot \frac{g - c}{\|g - c\|}$$

(if $g = c$, every boundary point is equally good).

#### Practical Solution Strategies

| Situation | Strategy |
| --- | --- |
| Few demand points, polygonal obstacles | Visibility-graph distances plus exact region-by-region optimization |
| Many demand points | Multi-start local search: run Weiszfeld-type iterations on barrier distances from many starting points, then keep the best |
| Discrete candidate sites | Compute the barrier-aware distance matrix once, then solve a p-median or covering model |
| Forbidden region only | Solve unconstrained, test feasibility, project or search along the boundary if infeasible |
| Complex terrain | Raster cost surface, evaluate objective on a grid, refine locally |
| Road logistics | Restrict candidates to feasible parcels, use a routing engine for the matrix |

[Inference] Because the barrier objective is generally nonconvex, a single local search can stop at a poor local minimum. Multiple starts and a coarse global grid scan are standard safeguards, but they do not guarantee global optimality.

---

### Worked Example 1: Detour Around a Circular Lake

**Setup.** A circular lake has center $c = (0,0)$ and radius $r = 10$ km, and travel across it is impossible. A depot at $a = (-20, 0)$ serves a customer at $b = (20, 0)$.

**Step 1: Is the straight line blocked?** The straight segment passes through the center, so it is blocked. Here $d_a = d_b = 20$ and $\theta = \pi$.

$$\arccos\!\left(\frac{10}{20}\right) = \frac{\pi}{3} \approx 1.0472$$

The blocking test is $\pi > 2\pi/3$, which holds.

**Step 2: Tangent lengths.**

$$\sqrt{20^2 - 10^2} = \sqrt{300} \approx 17.3205 \text{ km (each)}$$

**Step 3: Arc length.**

$$\text{arc angle} = \pi - \frac{\pi}{3} - \frac{\pi}{3} = \frac{\pi}{3} \approx 1.0472 \qquad \text{arc length} = 10 \times 1.0472 = 10.472 \text{ km}$$

**Step 4: Total.**

$$d_{\mathcal{B}} = 2(17.3205) + 10.472 = 34.641 + 10.472 \approx 45.11 \text{ km}$$

**Output.** The unobstructed distance is 40 km, so the detour ratio is $\rho = 45.11/40 \approx 1.128$, a 12.8% increase.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif">
<title>Detour Around a Circular Barrier (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Detour Around a Circular Barrier (svg_diagram)</text>
<circle cx="320" cy="150" r="60" fill="#cfe2f3" stroke="#333" />
<text x="320" y="154" text-anchor="middle" font-size="13">Lake r = 10 km</text>
<line x1="200" y1="150" x2="440" y2="150" stroke="#cc0000" stroke-width="2" stroke-dasharray="6,5" />
<text x="320" y="196" text-anchor="middle" font-size="12" fill="#cc0000">Direct line blocked (40 km)</text>
<path d="M 200 150 L 290 98.04 A 60 60 0 0 1 350 98.04 L 440 150" fill="none" stroke="#2e7d32" stroke-width="3" />
<circle cx="200" cy="150" r="6" fill="#333" />
<circle cx="440" cy="150" r="6" fill="#333" />
<text x="200" y="175" text-anchor="middle" font-size="13">Depot a</text>
<text x="440" y="175" text-anchor="middle" font-size="13">Customer b</text>
<text x="320" y="62" text-anchor="middle" font-size="12" fill="#2e7d32">Tangent + arc + tangent = 45.11 km</text>
<text x="320" y="270" text-anchor="middle" font-size="13">Detour ratio = 45.11 / 40 = 1.128</text>
</svg>

---

### Worked Example 2: Rectilinear Distance with Two Bridges

**Setup.** A river runs along the line $x = 0$ and can be crossed only at two bridges, $g_1 = (0, 0)$ and $g_2 = (0, 12)$. Distances are rectilinear, in km. A warehouse at $a = (-6, 8)$ serves a store at $b = (5, 3)$.

**Step 1: Distance if the river were absent.**

$$d_R(a,b) = |{-6} - 5| + |8 - 3| = 11 + 5 = 16 \text{ km}$$

**Step 2: Via bridge $g_1 = (0,0)$.**

$$d(a,g_1) = 6 + 8 = 14 \qquad d(g_1,b) = 5 + 3 = 8 \qquad \text{total} = 22 \text{ km}$$

**Step 3: Via bridge $g_2 = (0,12)$.**

$$d(a,g_2) = 6 + 4 = 10 \qquad d(g_2,b) = 5 + 9 = 14 \qquad \text{total} = 24 \text{ km}$$

**Step 4: Barrier distance.**

$$d_{\mathcal{B}}(a,b) = \min(22, 24) = 22 \text{ km}$$

**Output.** The river adds 6 km (a 37.5% increase over 16 km). Neither bridge lies in the y-range $[3, 8]$ between the two points, which is why a monotone crossing is impossible. A bridge at $(0, 5)$ would have given $9 + 7 = 16$ km and no detour at all.

**Conclusion.** For a fixed bridge set, barrier distance reduces to a small minimum over gates, so adding or relocating a bridge can be evaluated directly as a change in distance between the two river banks.

---

### Worked Example 3: CoG Pushed Out of a Forbidden Lake

**Setup.** Three demand points have weights as follows (coordinates in km):

| Point | Coordinates | Weight $w_i$ |
| --- | --- | --- |
| $p_1$ | (0, 0) | 10 |
| $p_2$ | (40, 0) | 30 |
| $p_3$ | (20, 30) | 20 |

A circular lake with center $c = (26, 10)$ and radius $r = 5$ is forbidden for siting. Travel is unobstructed (siting restriction only), and the objective is the classical squared-distance CoG.

**Step 1: Unconstrained CoG.** With $W = 60$:

$$g_x = \frac{10(0) + 30(40) + 20(20)}{60} = \frac{1600}{60} \approx 26.667 \qquad g_y = \frac{10(0) + 30(0) + 20(30)}{60} = 10$$

**Step 2: Feasibility.** The distance from $g = (26.667, 10)$ to $c = (26, 10)$ is $0.667 < 5$, so $g$ lies inside the lake and is infeasible.

**Step 3: Projection onto the boundary.** The direction from $c$ to $g$ is $(1, 0)$, so:

$$x^{\dagger} = (26, 10) + 5(1, 0) = (31, 10)$$

**Step 4: Cost at the unconstrained CoG.**

| Point | $\|g - p_i\|^2$ | $\times w_i$ |
| --- | --- | --- |
| $p_1$ | $26.667^2 + 10^2 = 811.11$ | 8,111.1 |
| $p_2$ | $13.333^2 + 10^2 = 277.78$ | 8,333.3 |
| $p_3$ | $6.667^2 + 20^2 = 444.44$ | 8,888.9 |
| Total |  | 25,333.3 |

**Step 5: Cost at the constrained site.** Since $f(x) = W\|x - g\|^2 + f(g)$:

$$f(x^{\dagger}) = 25{,}333.3 + 60 \times (31 - 26.667)^2 = 25{,}333.3 + 60(18.778) = 25{,}333.3 + 1{,}126.7 = 26{,}460.0$$

**Output.** The forbidden region raises the objective by about $1{,}126.7$ weight-km², or 4.4%. Siting at the lake's eastern shore at (31, 10) is the best feasible compromise.

**Conclusion.** The cost of a forbidden region equals the weighted squared distance from the unconstrained optimum to the nearest feasible point, which gives a quick estimate of how much a siting restriction is worth.

---

### Code Example: Barrier Distance Matrix via Visibility Graph

```python
import itertools
import numpy as np
import networkx as nx
from shapely.geometry import Polygon, LineString

def build_visibility_graph(points, obstacles):
    """
    points: list of (x, y) tuples in free space (origins, destinations, candidate sites)
    obstacles: list of shapely Polygons (impassable)
    Returns (nodes, graph). Nodes = points followed by all obstacle vertices.
    """
    nodes = list(points)
    for poly in obstacles:
        nodes.extend(poly.exterior.coords[:-1])      # drop repeated closing vertex
        for ring in poly.interiors:
            nodes.extend(ring.coords[:-1])

    G = nx.Graph()
    G.add_nodes_from(range(len(nodes)))
    for i, j in itertools.combinations(range(len(nodes)), 2):
        seg = LineString([nodes[i], nodes[j]])
        # Blocked if the segment's interior meets any obstacle's interior.
        # Touching or running along a boundary is allowed.
        if not any(seg.relate_pattern(p, "T********") for p in obstacles):
            G.add_edge(i, j, weight=seg.length)
    return nodes, G

def barrier_distance_matrix(origins, dests, obstacles):
    points = list(origins) + list(dests)
    nodes, G = build_visibility_graph(points, obstacles)
    m, n = len(origins), len(dests)
    D = np.full((m, n), np.inf)
    for i in range(m):
        lengths = nx.single_source_dijkstra_path_length(G, i, weight="weight")
        for j in range(n):
            D[i, j] = lengths.get(m + j, np.inf)    # inf if disconnected
    return D

def project_to_circle(g, center, r):
    """Nearest feasible point to g outside an open disk (squared-distance CoG)."""
    g, c = np.asarray(g, float), np.asarray(center, float)
    v = g - c
    dist = np.linalg.norm(v)
    if dist >= r:
        return g                                    # already feasible
    if dist == 0:
        return c + np.array([r, 0.0])               # any boundary point is optimal
    return c + r * v / dist

# Example: a square lake between a depot and a customer
lake = Polygon([(-5, -5), (5, -5), (5, 5), (-5, 5)])
D = barrier_distance_matrix([(-10, 0)], [(10, 0)], [lake])
# D[0, 0] = 10 + 10*? -> around the square: 2*sqrt(5**2 + 5**2)... computed by Dijkstra
print(D)
```

Notes on the example:

- The pairwise segment test costs $O(m_{edges})$ per pair, so graph construction is roughly cubic in the number of vertices. For large problems, prune with a spatial index (for example an STRtree) and simplify obstacle outlines.
- Origins and destinations must lie in free space. Points inside an obstacle should be snapped to the nearest boundary or flagged as errors.
- Tolerance matters: the pattern test can misclassify near-touching segments because of floating-point error, so validate on a small hand-checked case.

---

### Decision Flow: Choosing a Barrier Model

```mermaid
flowchart TD
    A[Physical or legal obstruction present] --> B{What does it restrict?}
    B -->|Facility siting only| C[Restricted location: feasible set excludes region]
    B -->|Travel| D{Is travel confined to a road network?}
    B -->|Both| E[Barrier distance plus restricted feasible set]
    C --> C1{Unconstrained optimum inside region?}
    C1 -->|No| C2[Keep unconstrained solution]
    C1 -->|Yes| C3[Search on region boundary or project nearest feasible point]
    D -->|Yes| F[Routing engine with exclusions and correct access data]
    D -->|No, open terrain| G{Obstacle geometry}
    G -->|Few polygons| H[Visibility graph shortest paths]
    G -->|Complex or weighted terrain| I[Raster cost surface or fast marching]
    G -->|Axis-parallel walls with gates| J[Gate enumeration or rectilinear grid]
    E --> D
    F --> K[Validate: lower bound, connectivity, detour ratios]
    H --> K
    I --> K
    J --> K
```

---

### Data Preparation and Validation

**Sourcing barrier geometry**

- Hydrography layers (rivers, lakes, coastlines), rail and motorway corridors, protected-area and zoning layers, and national boundary data.
- Wide linear features such as rivers are polygons or buffered lines. A river drawn as a centerline needs a width, or it can be crossed at any point.

**Checks**

| Check | Rule | Typical failure cause |
| --- | --- | --- |
| Lower bound | $d_{\mathcal{B}}(a,b) \ge d_E(a,b)$ | Wrong CRS, swapped coordinates |
| Equality case | $d_{\mathcal{B}} = d_E$ when the segment is unobstructed | Obstacle polygon too large or misplaced |
| Connectivity | Unreachable pairs counted and explained | Islands, enclosed areas, missing gates |
| Detour ratio | Flag $\rho$ far above the local typical value | Missing bridge, snapping to wrong bank |
| Points in obstacles | No origin, destination, or site strictly inside an obstacle | Coordinates inside lake polygons |
| Symmetry | $d_{\mathcal{B}}(a,b) = d_{\mathcal{B}}(b,a)$ for geometric models | Implementation bug; legitimate asymmetry arises only in directed networks |
| Projection | Use a metric-preserving projected CRS for planar methods | Geographic coordinates mixed with Euclidean formulas |

---

### Common Pitfalls

- Using straight-line or circuity-factor distances across a lake, river, or mountain range, where the true detour is far above the typical factor.
- Treating a siting restriction as a travel barrier (or the reverse). A forbidden region for buildings may be crossed by trucks, and a lake blocks trucks but may also be unbuildable.
- Simplifying obstacle polygons inward, which lets computed paths cut through real obstacles.
- Using a raster cell size larger than the narrowest barrier, so a thin river vanishes or a one-cell gap becomes a false crossing.
- Placing a facility on the boundary of a forbidden region without checking that boundary sites are legally or physically usable.
- Assuming the boundary property holds for nonconvex forbidden regions or nonconvex objectives. The proof requires convexity, so verify before relying on it.
- Running a single local search on a nonconvex barrier objective and accepting the first result.
- Ignoring bridge capacity, hours, tolls, and closure schedules when modeling gates.
- Mixing barrier-aware and barrier-free distances within one comparison of candidate sites.

---

### Key Literature

- Katz and Cooper (1981): Euclidean distance with a forbidden circle.
- Larson and Sadiq (1983): Manhattan distance with barriers to travel.
- Batta, Ghose, and Palekar (1989): Manhattan metric with arbitrarily shaped barriers and convex forbidden regions.
- Aneja and Parlar (1994): Weber problem with forbidden regions and barriers.
- Butt and Cavalier (1996): efficient algorithm for forbidden-region location.
- Hamacher and Klamroth (2000), and Klamroth (2002 monograph): Weber problems with barriers and block norms.

[Unverified] Exact titles, journals, and years should be confirmed against the original publications before citing them formally.

---

**Conclusion**

Barriers and forbidden regions turn a clean geometric location problem into a path-planning and constrained-optimization problem. Barrier distance is a true metric bounded below by straight-line distance, and it can be computed with closed forms (circular obstacles, bridge gates), visibility graphs (polygonal obstacles), routing engines (road networks), or cost rasters (continuous terrain). Barriers make the Weber objective nonconvex, which calls for region decomposition, candidate sets, or multi-start search. Forbidden regions push optimal sites to the region boundary whenever the unconstrained optimum falls inside a convex forbidden region, and the resulting cost penalty can be estimated directly. A defensible study states which restriction applies to travel and which to siting, and validates distances against the straight-line lower bound.

**Related Topics**

- Weiszfeld-type algorithms adapted to barrier distances
- Visibility graph algorithms and obstacle simplification
- Weighted region problem and Snell's-law path refraction
- Fast marching and eikonal solvers for continuous cost surfaces
- Gate and bridge placement as a network design decision
- Restricted-location (forbidden-region) formulations and block norms
- Raster cost-distance analysis in GIS tools
- Exclusion polygons and access rules in routing engines
- Time-dependent barriers: closures, ferries, and low-emission zone hours
- Multi-start and global optimization for nonconvex facility location
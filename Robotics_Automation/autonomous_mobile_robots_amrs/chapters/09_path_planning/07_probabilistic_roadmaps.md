## Probabilistic Roadmaps


### Overview

A **Probabilistic Roadmap (PRM)** is a sampling-based motion-planning method, introduced by Kavraki, Švestka, Latombe, and Overmars (1996), that builds a **roadmap graph** $G = (V, E)$ embedded in the collision-free part of the **configuration space** (C-space: the space of all robot configurations $q$, such as $(x, y, \theta)$, in which the robot is reduced to a single point). Vertices are randomly sampled collision-free configurations; edges are collision-free local motions between nearby vertices. Once the roadmap exists, path queries reduce to connecting the start and goal to the graph and running a standard graph search such as Dijkstra or A*.

PRM never constructs the C-space obstacle region $\mathcal{C}_{obs}$ explicitly. It relies on a **collision-checking oracle** that tests single configurations and short motions.

**Key Points**

- **Multi-query planner:** the roadmap is built once (the *learning* or *construction* phase) and reused for many start-goal queries (the *query* phase). This amortizes construction cost and suits static environments.
- **Probabilistic completeness:** if a solution exists, the probability that the roadmap contains a connected solution approaches 1 as the number of samples increases. PRM cannot certify that no path exists.
- **Feasible, not optimal (basic PRM):** the returned path is optimal only within the roadmap. **PRM*** is asymptotically optimal when the connection radius (or neighbor count) scales appropriately.
- **Scales to high dimensions:** cost grows with sample count and collision-check cost, rather than exponentially with a grid resolution.
- **Weakness:** roadmap edges become invalid when obstacles change, and narrow passages are sampled poorly by uniform sampling.

### Problem Formulation

Given a C-space $\mathcal{C}$ with distance metric $d(\cdot,\cdot)$, free space $\mathcal{C}_{free} = \mathcal{C} \setminus \mathcal{C}_{obs}$, a start $q_{start} \in \mathcal{C}_{free}$, and a goal $q_{goal} \in \mathcal{C}_{free}$, find a continuous path $\tau : [0,1] \to \mathcal{C}_{free}$ with $\tau(0) = q_{start}$, $\tau(1) = q_{goal}$.

A roadmap is a graph whose vertices are configurations in $\mathcal{C}_{free}$ and whose edges $(q_i, q_j)$ each correspond to a **local path** $\lambda(q_i, q_j)$ (commonly a straight line in C-space) that lies entirely in $\mathcal{C}_{free}$. Edge weights are typically the metric distance or path cost.

**Distance metric on $SE(2)$.** Headings wrap around, so the metric must respect the circular topology:

$$d(q_1, q_2) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2 + w_\theta\,\Delta\theta^2}, \qquad \Delta\theta = \operatorname{atan2}\big(\sin(\theta_2-\theta_1),\ \cos(\theta_2-\theta_1)\big)$$

where $w_\theta$ converts radians to a length scale (often the robot's characteristic radius).

### The Two Phases

#### Phase 1: Roadmap Construction (Learning)



```
BuildRoadmap(n, k or r):
    V = {}, E = {}
    while |V| < n:
        q = SampleConfiguration()
        if CollisionFree(q):
            V.add(q)
    for each q in V:
        N_q = Neighbors(q, V, k or r)         # k-nearest or radius-r ball
        for each q' in N_q sorted by distance:
            if not SameConnectedComponent(q, q')   # optional: avoid redundant edges
               and CollisionFreePath(q, q'):
                E.add((q, q'))
    return G = (V, E)
```

The optional connected-component test is the original PRM heuristic: only connect vertices that are not already connected, which keeps the roadmap sparse (a forest) and cheaper to build, at the price of missing alternative routes (cycles). Adding some cycle edges improves path quality.

#### Phase 2: Query



```
Query(G, q_start, q_goal):
    Connect q_start to nearby vertices in G via CollisionFreePath
    Connect q_goal  to nearby vertices in G via CollisionFreePath
    if q_start and q_goal in the same connected component:
        return GraphSearch(G, q_start, q_goal)     # Dijkstra / A*
    else:
        return FAILURE  (or enlarge roadmap and retry)
```

```mermaid
flowchart TD
    A[Sample configuration q] --> B{CollisionFree q?}
    B -- No --> A
    B -- Yes --> C[Add q to roadmap vertices]
    C --> D{Enough samples n?}
    D -- No --> A
    D -- Yes --> E[For each vertex: find k nearest or radius-r neighbors]
    E --> F{Local path between pair collision-free?}
    F -- Yes --> G[Add edge with weight = path cost]
    F -- No --> H[Skip pair]
    G --> I[Roadmap complete]
    H --> I
    I --> J[Query: connect q_start and q_goal to roadmap]
    J --> K[Run Dijkstra or A* on roadmap]
    K --> L[Optional: shortcut and smooth path]
```

### Core Components

#### Sampling Strategies

| Strategy | Description | Effect |
| --- | --- | --- |
| Uniform random | Draw uniformly from the bounded C-space | Simple default; poor in narrow passages |
| Low-dispersion sequences (Halton, Sobol) | Deterministic, evenly spread points | More uniform coverage; reproducible |
| Gaussian sampling | Sample a point and a nearby second point; keep one if exactly one is free | Concentrates samples near obstacle boundaries |
| Bridge test | Keep a free sample whose two Gaussian-perturbed neighbors are both in collision | Concentrates samples inside narrow passages |
| Medial-axis / clearance-biased | Push samples toward maximum clearance | Roadmap far from obstacles; safer paths |
| Visibility-based (Visibility PRM) | Keep a sample only if it connects components or is not visible to existing "guards" | Compact roadmaps with fewer nodes |
| Learned / adaptive | Bias sampling using prior experience or scene features | Better narrow-passage coverage |

Sampling should be bounded to the region relevant to the task; sampling an unbounded or very large space wastes samples.

#### Neighbor Selection

- **k-nearest:** connect each vertex to its $k$ closest vertices. Density adapts automatically to sample distribution.
- **Radius (r-disk):** connect to all vertices within radius $r$. Simple to reason about; may produce many edges in dense regions.
- **Asymptotically optimal scaling (PRM*):** use a neighbor count or radius that grows or shrinks with $n$ so connectivity is maintained.

Nearest-neighbor queries use accelerated structures (k-d trees, ball trees, or approximate methods). For $SE(2)$, the structure must respect angle wrap-around, for instance by embedding $\theta$ as $(\cos\theta, \sin\theta)$ or using a metric-aware tree; a naive Euclidean k-d tree over raw $(x, y, \theta)$ misjudges distances near $\pm\pi$.

#### Local Planner

The local planner produces the path segment tested for collision between two configurations.

- **Straight line in C-space:** simplest; exact for holonomic systems (for example, omnidirectional AMRs and circular footprints).
- **Analytic curves for nonholonomic robots:** Dubins curves (forward-only, bounded curvature) or Reeds–Shepp curves (forward and reverse) yield exactly feasible edges for car-like robots, but edges are then **directed** and the roadmap graph asymmetric when reversing is not allowed.
- **Rotate-translate-rotate:** a common simplification for differential-drive robots; rotate to face the target, drive straight, rotate to the final heading.
- **Forward simulation of controls:** general but does not connect two specified states exactly.

#### Collision Checking

Collision checking typically dominates PRM construction time.

1. **Configuration check:** test the footprint at $q$ against an occupancy grid or inflated costmap, a signed distance field, an octree, or a mesh model.
2. **Edge check:** test the local path.
   - *Incremental sampling* along the edge with step $\delta$ smaller than the thinnest obstacle or clearance margin.
   - *Bisection:* test midpoint first, then quarter points, and so on; finds collisions faster in clutter.
   - *Clearance-based stepping:* with signed distance $d(q)$ and a bound $L$ on how fast any robot point moves per unit configuration change, a step of $d(q)/L$ is collision-safe.

Edge-check resolution is a frequent failure source: too coarse a step lets a thin obstacle pass between checks. [Inference: the required resolution depends on the thinnest obstacle relative to the footprint.]

### Reference Implementation (2D Holonomic)

```python
import heapq
import numpy as np
from scipy.spatial import cKDTree

class PRM:
    def __init__(self, bounds, obstacles, n_samples=500, k=10,
                 edge_res=0.05, seed=0):
        """
        bounds: ((xmin, ymin), (xmax, ymax))
        obstacles: list of (cx, cy, r) circles
        """
        self.lo, self.hi = np.asarray(bounds[0], float), np.asarray(bounds[1], float)
        self.obstacles = obstacles
        self.n_samples, self.k, self.edge_res = n_samples, k, edge_res
        self.rng = np.random.default_rng(seed)
        self.nodes = []                # list of np.array(2)
        self.adj = {}                  # i -> list of (j, weight)
        self.tree = None

    # ---- collision checking ------------------------------------------
    def point_free(self, p):
        return all((p[0]-cx)**2 + (p[1]-cy)**2 > r**2 for cx, cy, r in self.obstacles)

    def edge_free(self, a, b):
        d = np.linalg.norm(b - a)
        n = max(2, int(np.ceil(d / self.edge_res)) + 1)
        return all(self.point_free(a + t * (b - a)) for t in np.linspace(0.0, 1.0, n))

    # ---- construction phase ------------------------------------------
    def build(self):
        while len(self.nodes) < self.n_samples:
            p = self.rng.uniform(self.lo, self.hi)
            if self.point_free(p):
                self.nodes.append(p)
        pts = np.asarray(self.nodes)
        self.tree = cKDTree(pts)
        self.adj = {i: [] for i in range(len(self.nodes))}
        for i, p in enumerate(pts):
            k = min(self.k + 1, len(pts))
            _, idxs = self.tree.query(p, k=k)          # includes the point itself
            for j in np.atleast_1d(idxs)[1:]:
                j = int(j)
                if any(v == j for v, _ in self.adj[i]):
                    continue                            # already connected
                if self.edge_free(p, pts[j]):
                    w = float(np.linalg.norm(pts[j] - p))
                    self.adj[i].append((j, w))
                    self.adj[j].append((i, w))          # undirected edge

    # ---- query phase -------------------------------------------------
    def _attach(self, q, k=15):
        """Temporarily connect q to the roadmap; returns its new node id."""
        idx = len(self.nodes)
        self.nodes.append(np.asarray(q, float))
        self.adj[idx] = []
        pts = np.asarray(self.nodes[:idx])
        kk = min(k, len(pts))
        _, nbrs = self.tree.query(q, k=kk)
        for j in np.atleast_1d(nbrs):
            j = int(j)
            if self.edge_free(np.asarray(q, float), pts[j]):
                w = float(np.linalg.norm(pts[j] - q))
                self.adj[idx].append((j, w))
                self.adj[j].append((idx, w))
        return idx

    def _dijkstra(self, s, g):
        dist, parent = {s: 0.0}, {s: None}
        heap = [(0.0, s)]
        while heap:
            d, u = heapq.heappop(heap)
            if u == g:
                path = []
                while u is not None:
                    path.append(self.nodes[u]); u = parent[u]
                return np.array(path[::-1]), d
            if d > dist.get(u, np.inf):
                continue
            for v, w in self.adj[u]:
                nd = d + w
                if nd < dist.get(v, np.inf):
                    dist[v], parent[v] = nd, u
                    heapq.heappush(heap, (nd, v))
        return None, np.inf

    def query(self, start, goal):
        n_before = len(self.nodes)
        s = self._attach(start)
        g = self._attach(goal)
        result = self._dijkstra(s, g)
        # Remove temporary query nodes so the roadmap can be reused
        for idx in (g, s):
            for v, _ in self.adj[idx]:
                self.adj[v] = [(u, w) for u, w in self.adj[v] if u != idx]
            del self.adj[idx]
            self.nodes.pop()
        assert len(self.nodes) == n_before
        return result

obstacles = [(5.0, 5.0, 2.0), (2.5, 7.0, 1.0), (7.5, 2.5, 1.2)]
prm = PRM(bounds=((0, 0), (10, 10)), obstacles=obstacles, n_samples=500, k=10)
prm.build()
path, cost = prm.query((0.5, 0.5), (9.5, 9.5))
print("Path found:", path is not None, "| cost ≈", round(cost, 2))
path2, cost2 = prm.query((9.5, 0.5), (0.5, 9.5))       # reuse the same roadmap
print("Second query:", path2 is not None, "| cost ≈", round(cost2, 2))
```

**Output** (approximate; values depend on the seed and parameters)



```
Path found: True | cost ≈ 13.0
Second query: True | cost ≈ 13.0
```

The straight-line distance for each query is about $12.7$, so roadmap paths a few percent longer are typical. The second query reuses the roadmap without re-sampling, which is the point of the multi-query design. [Unverified: exact numbers; they depend on the random samples and parameters.] The implementation removes the temporary start and goal nodes after each query so the roadmap stays intact; removing them in reverse insertion order keeps node indices consistent.

### Asymptotically Optimal PRM (PRM*)

Basic PRM with a fixed connection radius or a fixed $k$ does not guarantee convergence to optimal paths. Karaman and Frazzoli showed that choosing the connection parameters to scale with the number of samples $n$ preserves connectivity while keeping the graph sparse enough to be tractable.

**Radius form:**

$$r(n) = \gamma_{PRM}\left(\frac{\log n}{n}\right)^{1/d}$$

where $d$ is the C-space dimension and $\gamma_{PRM}$ must exceed a threshold determined by the volume of $\mathcal{C}_{free}$ and the unit-ball volume in $\mathbb{R}^d$.

**Neighbor-count form:**

$$k(n) = k_{PRM}\,\log n, \qquad k_{PRM} > e\left(1 + \frac{1}{d}\right)$$

- With these scalings, the expected number of edges is $O(n \log n)$, and the path cost converges almost surely to the optimum as $n \to \infty$.
- Using $k_{PRM} = e(1 + 1/d)$ times a small constant factor (often $2e$ in practice) is a common conservative choice. [Inference: practical constants are tuned per problem rather than derived.]
- PRM* requires a local planner that connects two configurations *optimally*, which holds for straight lines in Euclidean holonomic space but is harder for nonholonomic systems.

### PRM Variants

| Variant | Modification | Benefit | Trade-off |
| --- | --- | --- | --- |
| **Basic PRM** | Fixed $k$ or $r$, uniform sampling | Simple, multi-query | No optimality; needs parameter tuning |
| **PRM*** | Neighbor radius/count scaled with $n$ | Asymptotic optimality | Denser graph, more collision checks |
| **Lazy PRM** | Defer edge collision checks; check only edges on candidate shortest paths, then prune invalid ones | Far fewer collision checks when checks are expensive | May iterate several times between search and validation |
| **Visibility PRM** | Keep samples that act as "guards" or "connectors" | Very compact roadmap | Fewer alternative routes; more complex bookkeeping |
| **Gaussian / Bridge PRM** | Biased samplers near obstacles or in passages | Better narrow-passage coverage | More samples rejected; extra tuning |
| **Medial-axis PRM** | Retract samples toward the medial axis | High-clearance paths | Retraction costs extra collision queries |
| **Dynamic PRM** | Detect invalid edges after obstacle changes, delete or re-validate them, add new samples where needed | Reuse in changing environments | Repair and reconnection logic |
| **sPRM / k-PRM*** | Simplified PRM variants used in theory | Analyzable optimality properties | Less common in practice |
| **PRM with kinodynamic edges** | Directed edges from steering functions for nonholonomic or dynamic systems | Executable edges | Needs good steering; asymmetric graph |

#### Lazy PRM Sketch



```
LazyPRM:
    Build graph with vertices from CollisionFree(q) and edges assumed valid
    loop:
        path = Dijkstra(G, q_start, q_goal)
        if path is None: add more samples and connections; continue
        invalid = False
        for edge in path:
            if not CollisionFreePath(edge):
                remove edge from G; invalid = True
        if not invalid: return path
```

Lazy evaluation shifts cost from construction to query time, which pays off when most roadmap edges are never used by any shortest path.

### Roadmaps for Nonholonomic and Multi-Constraint AMRs

For robots with turning constraints, plain undirected straight-line roadmaps produce paths the robot cannot follow.

- **Steering-based roadmap:** each edge is a Dubins or Reeds–Shepp curve between two $(x, y, \theta)$ vertices; roadmaps are **directed** if only forward motion is allowed.
- **State lattice roadmap:** precompute a lattice of states and motion primitives connecting them; the roadmap is the lattice graph, and queries use A*.
- **Two-stage approach:** plan a geometric roadmap path first, then convert to a feasible trajectory with a trajectory optimizer or a path-following controller with curvature limits. This works when constraints are mild relative to clearance.
- **Connectivity with heading:** in $SE(2)$ with heading limits, the roadmap must be dense enough in $\theta$ as well as $(x, y)$; sparse heading coverage yields disconnected components even in free space.

### Handling Dynamic Environments

A PRM roadmap is valid only for the obstacle configuration used to build it.

- **Static map, static roadmap:** ideal case; build once, query many times (for example, a fixed warehouse with fixed shelving).
- **Edge re-validation:** on a map change, re-check only edges intersecting the changed region, delete invalid edges, and re-run connection attempts for orphaned vertices.
- **Dynamic PRM / roadmap repair:** add samples in newly freed regions and remove vertices now in collision.
- **Layered approach:** a roadmap over permanent structure for the global route, with a local planner or replanner handling temporary obstacles.
- **Time-varying costs:** treat congestion or blocked aisles as edge costs that change at query time, so the graph search adapts without rebuilding geometry.

For fast-changing 2D environments, incremental grid planners such as D* Lite are often simpler than repairing a roadmap. [Inference: the better choice depends on how often and how much the environment changes.]

### Path Post-Processing

Roadmap paths follow the sampled graph and are typically jagged or longer than necessary.

1. **Shortcutting:** repeatedly pick two points on the path and replace the portion between them by a straight segment if it is collision-free.
2. **Smoothing:** spline fitting or gradient-based smoothing followed by curvature limiting.
3. **Time parameterization:** assign velocities and accelerations that respect actuator limits.
4. **Re-validation:** confirm the refined path against the current costmap before execution.

```python
def shortcut(path, prm, iters=300, seed=1):
    rng = np.random.default_rng(seed)
    pts = [np.asarray(p) for p in path]
    for _ in range(iters):
        if len(pts) < 3:
            break
        i, j = sorted(rng.choice(len(pts), size=2, replace=False))
        if j - i >= 2 and prm.edge_free(pts[i], pts[j]):
            pts = pts[:i + 1] + pts[j:]
    return np.array(pts)

def path_length(p): return float(np.sum(np.linalg.norm(np.diff(p, axis=0), axis=1)))

if path is not None:
    short = shortcut(path, prm)
    print("Length before/after shortcut:", round(path_length(path), 2), round(path_length(short), 2))
```

**Output** (approximate)



```
Length before/after shortcut: ≈ 13.0 → ≈ 12.9
```

The gain is small here because the roadmap is already dense; on sparse roadmaps the reduction is larger.

### Roadmap Quality and Parameter Selection

| Parameter | Effect | Guidance |
| --- | --- | --- |
| Number of samples $n$ | Coverage and connectivity | Increase until queries succeed reliably; cost grows with $n$ |
| Neighbors $k$ or radius $r$ | Edge density | Too small: disconnected; too large: expensive construction |
| Edge-check resolution | Safety and cost | Match to the thinnest obstacle and clearance margin |
| Sampling bias | Narrow-passage coverage | Mix uniform samples with obstacle-biased samples |
| Metric weights ($w_\theta$) | Neighbor choice in $SE(2)$ | Calibrate radians against meters |
| Clearance margin / inflation | Safety | Larger margins reduce collision risk but can disconnect narrow passages |

**Diagnostics**

- **Connectivity:** count connected components and check the size of the largest one; many small components suggest too few samples or too small $k$.
- **Query success rate:** run many random start-goal pairs in free space and measure the fraction connected.
- **Path-length ratio:** compare roadmap path length with a reference (for example, a fine-grid A* path).
- **Coverage:** estimate the fraction of free space within the connection radius of some vertex.

### SVG Illustration: Roadmap Construction and Query

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" font-family="sans-serif" font-size="12">
<text x="330" y="18" text-anchor="middle" font-weight="bold">PRM Roadmap and Query Path (svg_diagram)</text>
<rect x="20" y="35" width="620" height="245" fill="#fafafa" stroke="#444" />

<rect x="280" y="90" width="70" height="150" fill="#c0392b" fill-opacity="0.75" stroke="#7b241c" />
<text x="315" y="170" text-anchor="middle" fill="#fff">C-obstacle</text>
<rect x="470" y="60" width="50" height="80" fill="#c0392b" fill-opacity="0.75" stroke="#7b241c" />

<g stroke="#aab7b8" stroke-width="1.2">
<line x1="60" y1="170" x2="110" y2="130" />
<line x1="60" y1="170" x2="105" y2="220" />
<line x1="110" y1="130" x2="170" y2="100" />
<line x1="110" y1="130" x2="165" y2="170" />
<line x1="105" y1="220" x2="165" y2="170" />
<line x1="105" y1="220" x2="170" y2="250" />
<line x1="170" y1="100" x2="230" y2="70" />
<line x1="165" y1="170" x2="225" y2="180" />
<line x1="170" y1="250" x2="240" y2="255" />
<line x1="230" y1="70" x2="300" y2="60" />
<line x1="300" y1="60" x2="380" y2="65" />
<line x1="380" y1="65" x2="440" y2="110" />
<line x1="240" y1="255" x2="320" y2="262" />
<line x1="320" y1="262" x2="400" y2="250" />
<line x1="400" y1="250" x2="450" y2="200" />
<line x1="440" y1="110" x2="450" y2="160" />
<line x1="450" y1="160" x2="450" y2="200" />
<line x1="450" y1="160" x2="545" y2="170" />
<line x1="450" y1="200" x2="540" y2="215" />
<line x1="545" y1="170" x2="585" y2="170" />
<line x1="545" y1="170" x2="540" y2="215" />
<line x1="225" y1="180" x2="230" y2="70" />
</g>
<g fill="#7f8c8d">
<circle cx="110" cy="130" r="3" /><circle cx="105" cy="220" r="3" />
<circle cx="170" cy="100" r="3" /><circle cx="165" cy="170" r="3" />
<circle cx="170" cy="250" r="3" /><circle cx="230" cy="70" r="3" />
<circle cx="225" cy="180" r="3" /><circle cx="240" cy="255" r="3" />
<circle cx="300" cy="60" r="3" /><circle cx="380" cy="65" r="3" />
<circle cx="440" cy="110" r="3" /><circle cx="320" cy="262" r="3" />
<circle cx="400" cy="250" r="3" /><circle cx="450" cy="160" r="3" />
<circle cx="450" cy="200" r="3" /><circle cx="545" cy="170" r="3" />
<circle cx="540" cy="215" r="3" />
</g>


<polyline points="60,170 110,130 170,100 230,70 300,60 380,65 440,110 450,160 545,170 585,170" fill="none" stroke="`#1e8449`" stroke-width="3.5" />

<circle cx="60" cy="170" r="6" fill="#1e8449" />
<text x="60" y="190" text-anchor="middle" fill="#1e8449">Start</text>
<circle cx="585" cy="170" r="6" fill="#c0392b" />
<text x="585" y="190" text-anchor="middle" fill="#c0392b">Goal</text>
<text x="330" y="274" text-anchor="middle">Roadmap (gray) and shortest query path (green)</text>
</svg>

### Comparison with Other Planners

| Aspect | PRM | RRT-family | Grid / Lattice Search (A*, D* Lite) |
| --- | --- | --- | --- |
| Query type | Multi-query (reuse roadmap) | Single-query | Typically single-query; reuse via cost maps |
| Optimality | Asymptotic (PRM*) | Asymptotic (RRT*) | Optimal on the graph |
| High-DoF scaling | Good | Good | Poor (curse of dimensionality) |
| Dynamic environments | Needs repair or lazy checks | Tree repair or regrow | Incremental replanning (D* Lite) |
| Narrow passages | Difficult with uniform sampling | Difficult | Fine if resolution is adequate |
| Determinism | Randomized (seedable) | Randomized | Deterministic |
| Best AMR use | Static facilities, repeated routes, high-DoF | Fast feasible paths, kinodynamic | 2D global planning on costmaps |

### Practical Considerations for AMRs

- **Static-facility fit:** warehouses, factories, and hospitals with fixed layouts benefit most, since one roadmap serves many missions and many robots.
- **Roadmap as a shared resource:** a fleet can share one roadmap; edge costs can encode congestion, one-way lanes, and reservations for multi-robot coordination.
- **Costmap coupling:** treat lethal and inscribed cells as collisions; encode soft costs (proximity to obstacles, floor surface) in edge weights so shortest paths favor clearance.
- **Determinism and repeatability:** fix random seeds or precompute and store the roadmap so the same query always returns the same path, which matters for validation and safety cases.
- **Storage and loading:** persist vertices, edges, and weights; recompute or validate edges when the map version changes.
- **Frame and units:** keep metric weights, radii, and footprint dimensions in consistent units (meters, radians) and in the correct frame.
- **Termination policy:** define behavior when the start or goal cannot connect (retry with more samples, relax clearance, or escalate).
- Behavior varies with the random seed, nearest-neighbor implementation, and collision-check resolution, so evaluate over many queries and seeds rather than a single run.

### Common Pitfalls

- **Ignoring angle wrap-around** in the metric or neighbor search, missing valid connections or creating long rotations.
- **Edge-check step too coarse,** producing edges that clip thin obstacles.
- **Too few neighbors or samples,** leaving the roadmap disconnected so queries fail in free space.
- **Fixed radius reused as $n$ grows,** producing an overly dense graph and slow queries, or, conversely, a radius too small for optimality.
- **Forgetting to remove temporary query nodes,** which pollutes the roadmap across queries.
- **Assuming failure means infeasibility:** a failed query may simply mean the roadmap is too sparse.
- **Using undirected straight-line edges for a nonholonomic robot** and expecting the robot to follow them.
- **Stale roadmap after map changes,** leading to paths through newly blocked space.
- **Uniform sampling only,** starving narrow passages of samples.
- **Executing the raw path** without shortcutting, smoothing, and re-validation.

### Conclusion

Probabilistic roadmaps precompute a graph of collision-free samples and local paths so that many queries can be answered by graph search alone, which makes them a strong fit for static environments and high-dimensional configuration spaces. Basic PRM is probabilistically complete but not optimal; PRM* restores asymptotic optimality with connection parameters that scale with the sample count, and Lazy PRM, Visibility PRM, biased samplers, and Dynamic PRM address collision-check cost, roadmap size, narrow passages, and changing environments. For AMRs, effective use depends on a correct angular metric, a local planner matched to the robot's kinematics, sufficiently fine collision checking, edge weights that reflect costmap information, and post-processing into a smooth, validated trajectory.

### Related Topics

- PRM*, k-PRM*, and asymptotic optimality (Karaman and Frazzoli)
- Lazy PRM and lazy collision-checking strategies
- Visibility PRM and roadmap sparsification
- Narrow-passage sampling: Gaussian, bridge test, and learned samplers
- Dynamic PRM and roadmap repair for changing environments
- Rapidly-exploring Random Trees (RRT, RRT-Connect, RRT*)
- BIT*, FMT*, and batch-informed sampling planners
- Dubins and Reeds–Shepp steering for nonholonomic roadmaps
- State lattice planners and motion primitives
- Multi-robot planning on shared roadmaps (Conflict-Based Search, reservation tables)
- Path shortcutting, smoothing, and trajectory optimization
- Sampling-based planning libraries and navigation-framework integration (for example, OMPL)
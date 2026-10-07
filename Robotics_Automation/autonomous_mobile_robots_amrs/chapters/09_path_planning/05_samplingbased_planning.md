## Sampling-Based Planning


### Overview

**Sampling-based planning** solves motion-planning problems by drawing random (or quasi-random) samples from the **configuration space** (C-space, the space of all robot configurations $q$, such as $(x, y, \theta)$, in which the robot is treated as a point) and connecting collision-free samples into a graph or tree. Instead of explicitly constructing the obstacle region $\mathcal{C}_{obs}$, these planners rely on a **collision-checking oracle** that answers whether a single configuration, or a short motion between two configurations, is collision-free.

This makes them well suited to problems where explicit geometric construction or exhaustive grid discretization is impractical: high-DoF systems (mobile manipulators), 3D or higher-dimensional state spaces, complex footprints, and kinodynamic constraints.

**Key Points**

- **Configuration space** $\mathcal{C}$, free space $\mathcal{C}_{free}$, and obstacle region $\mathcal{C}_{obs}$ are as in classical planning; the planner never builds $\mathcal{C}_{obs}$ explicitly.
- **Primitive operations** (the whole framework is built from these):
  - `Sample()`: draw a configuration from $\mathcal{C}$.
  - `CollisionFree(q)`: test a configuration.
  - `CollisionFreePath(q_1, q_2)`: test a local motion.
  - `Nearest(q, S)`: find the closest stored sample under a metric.
  - `Near(q, S, r)`: find all stored samples within radius $r$.
  - `Steer(q_1, q_2)`: produce a motion moving from $q_1$ toward $q_2$.
- **Completeness notion:** sampling-based planners are generally **probabilistically complete**, not complete: if a solution exists, the probability of finding it tends to 1 as the number of samples tends to infinity. They cannot certify that no solution exists.
- **Optimality notion:** basic planners (PRM, RRT) return feasible but not optimal paths. **Asymptotically optimal** variants (PRM*, RRT*, and successors) converge to the optimal path cost as samples increase.

### Problem Formulation

Given a start $q_{start} \in \mathcal{C}_{free}$ and a goal region $\mathcal{Q}_{goal} \subset \mathcal{C}_{free}$, find a continuous path $\tau : [0, 1] \to \mathcal{C}_{free}$ with $\tau(0) = q_{start}$ and $\tau(1) \in \mathcal{Q}_{goal}$.

For the optimal variant, minimize a cost functional such as path length:

$$c(\tau) = \int_0^1 \left\| \frac{d\tau(s)}{ds} \right\| ds$$

**Distance metric on $SE(2)$.** Angles wrap around, so the metric must respect $S^1$ topology. A common weighted form:

$$d(q_1, q_2) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2 + w_\theta\, \Delta\theta^2}, \qquad \Delta\theta = \operatorname{atan2}\big(\sin(\theta_2 - \theta_1), \cos(\theta_2 - \theta_1)\big)$$

where $w_\theta$ converts radians to a length scale (often the robot's characteristic radius).

### Core Primitives

#### Sampling

- **Uniform sampling** over the bounded C-space is the default.
- **Goal biasing:** with probability $p_{goal}$ (commonly 0.05 to 0.1), sample the goal instead; speeds up convergence at the cost of some exploration.
- **Low-dispersion sequences** (Halton, Sobol) can replace pseudo-random samples to give more even coverage.
- **Informed / heuristic sampling:** after a first solution of cost $c_{best}$ is found, restrict samples to the subset that could improve it. In Euclidean space with straight-line cost, that subset is a prolate hyperspheroid (an ellipse in 2D) with foci at start and goal.

$$\mathcal{X}_{informed} = \{\, q \mid \|q - q_{start}\| + \|q - q_{goal}\| \le c_{best} \,\}$$

- **Non-uniform samplers** such as Gaussian sampling near obstacles, bridge-test sampling for narrow passages, and medial-axis-biased samplers improve coverage in difficult regions.

#### Collision Checking

Collision checking typically dominates runtime. Two levels are used:

1. **Configuration check:** is the robot footprint at $q$ free? On a costmap, evaluate footprint points or a footprint polygon against the inflated grid; for 3D, use signed distance fields, mesh-based checkers, or an octree.
2. **Local-path (edge) check:** is the motion between $q_1$ and $q_2$ free? Common methods:
   - **Incremental sampling** along the edge with step $\delta$ smaller than the minimum obstacle thickness or clearance margin.
   - **Bisection / binary subdivision** (check midpoint first, which finds collisions faster in cluttered scenes).
   - **Continuous collision checking** using swept volumes or clearance-based step sizes (with signed distance $d(q)$, a step of $d(q) / L$ is safe when $L$ bounds how fast any robot point moves per unit configuration change).

The edge-check resolution is a common source of missed collisions (a thin obstacle passes between samples). [Inference: the required resolution depends on the thinnest obstacle relative to the footprint and step size.]

#### Nearest-Neighbor Search

Naive search is $O(n)$ per query. Common accelerations: k-d trees (efficient in low dimensions), ball trees, and locality-sensitive hashing or approximate methods in higher dimensions. For $SE(2)$ or other non-Euclidean spaces, the data structure must respect angle wrap-around (for example, by embedding $\theta$ as $(\cos\theta, \sin\theta)$ or using a custom metric tree).

### Multi-Query Planning: Probabilistic Roadmap (PRM)

PRM builds a reusable **roadmap graph** $G = (V, E)$ in $\mathcal{C}_{free}$, then answers queries by connecting start and goal to the graph and running a graph search (such as A*).

**Phases**

1. **Learning (construction) phase:**
   - Sample $n$ configurations; keep those where `CollisionFree(q)` holds as vertices.
   - For each vertex, find neighbors (k nearest or all within radius $r$) and add an edge if `CollisionFreePath` succeeds.
2. **Query phase:**
   - Add $q_{start}$ and $q_{goal}$ to the roadmap and connect each to nearby vertices.
   - Run a graph search (Dijkstra, A*) on the roadmap.

**Properties**

- **Probabilistically complete.**
- Good for **static environments with many queries** (for example, a fixed warehouse layout with many start-goal pairs); the construction cost is amortized.
- Poor for environments that change often, since edges can be invalidated by obstacle changes.
- **Roadmap connectivity** depends on $n$ and the connection rule; parameters that are too small leave the roadmap disconnected.

**Asymptotically optimal PRM*.** Use a connection radius that shrinks slowly with $n$ so the graph stays sufficiently connected for optimality (Karaman and Frazzoli):

$$r(n) = \gamma_{PRM} \left( \frac{\log n}{n} \right)^{1/d}$$

where $d$ is the C-space dimension and $\gamma_{PRM}$ exceeds a threshold that depends on the volume of $\mathcal{C}_{free}$ and the unit ball; equivalently, connect each vertex to $k(n) = k_{PRM} \log n$ nearest neighbors with $k_{PRM} > e(1 + 1/d)$.

**Lazy PRM** defers edge collision checks until an edge is actually on a candidate path, then checks and prunes only those edges; this can significantly reduce collision-check counts when checks are expensive.

**Example: Basic PRM in 2D**

```python
import numpy as np
from scipy.spatial import cKDTree
import heapq

rng = np.random.default_rng(0)

def in_collision_point(p, obstacles):
    """obstacles: list of (cx, cy, r) circles."""
    return any((p[0]-cx)**2 + (p[1]-cy)**2 <= r**2 for cx, cy, r in obstacles)

def edge_free(p, q, obstacles, step=0.05):
    d = np.linalg.norm(q - p)
    n = max(2, int(np.ceil(d / step)))
    for t in np.linspace(0.0, 1.0, n):
        if in_collision_point(p + t * (q - p), obstacles):
            return False
    return True

def build_prm(n, bounds, obstacles, k=10):
    pts = []
    while len(pts) < n:
        p = rng.uniform(bounds[0], bounds[1], size=2)
        if not in_collision_point(p, obstacles):
            pts.append(p)
    pts = np.array(pts)
    tree = cKDTree(pts)
    adj = {i: [] for i in range(n)}
    for i, p in enumerate(pts):
        _, idxs = tree.query(p, k=k + 1)          # includes itself
        for j in idxs[1:]:
            if j not in [v for v, _ in adj[i]] and edge_free(p, pts[j], obstacles):
                w = np.linalg.norm(pts[j] - p)
                adj[i].append((j, w))
                adj[j].append((i, w))
    return pts, adj

def dijkstra(adj, s, g):
    dist = {s: 0.0}
    parent = {s: None}
    heap = [(0.0, s)]
    while heap:
        d, u = heapq.heappop(heap)
        if u == g:
            path = []
            while u is not None:
                path.append(u); u = parent[u]
            return path[::-1], d
        if d > dist.get(u, np.inf):
            continue
        for v, w in adj[u]:
            nd = d + w
            if nd < dist.get(v, np.inf):
                dist[v] = nd; parent[v] = u
                heapq.heappush(heap, (nd, v))
    return None, np.inf

bounds = (np.array([0.0, 0.0]), np.array([10.0, 10.0]))
obstacles = [(5.0, 5.0, 2.0), (2.5, 7.0, 1.0), (7.5, 2.5, 1.2)]

pts, adj = build_prm(400, bounds, obstacles, k=10)

start, goal = np.array([0.5, 0.5]), np.array([9.5, 9.5])
# Connect start/goal into the roadmap
tree = cKDTree(pts)
def connect(q):
    idx = len(adj)
    adj[idx] = []
    _, nbrs = tree.query(q, k=15)
    for j in nbrs:
        if edge_free(q, pts[j], obstacles):
            w = np.linalg.norm(pts[j] - q)
            adj[idx].append((j, w)); adj[j].append((idx, w))
    return idx

pts = np.vstack([pts, start, goal])
s_idx, g_idx = connect(start), connect(goal)   # indices align with appended rows
path, cost = dijkstra(adj, s_idx, g_idx)
print("Path found:", path is not None, "| cost ≈", round(cost, 2))
```

**Output** (approximate; depends on the random seed and sample count)



```
Path found: True | cost ≈ 13.5
```

The straight-line distance is about $12.7$, so a roadmap path a few percent longer is typical. [Unverified: exact numbers, since they depend on random samples and parameters.] In this snippet, `connect` assigns node indices as `len(adj)` at call time, and the appended `pts` rows must match those indices; production code should manage node IDs explicitly to avoid index drift.

### Single-Query Planning: Rapidly-Exploring Random Trees (RRT)

RRT grows a **tree** rooted at $q_{start}$, biasing growth toward unexplored space via the **Voronoi bias**: nodes with large Voronoi regions (frontier nodes) are more likely to be the nearest neighbor of a random sample, so they are extended more often.

**Algorithm**



```
T.init(q_start)
for i = 1 .. N:
    q_rand = Sample()                      # with prob p_goal, q_rand = q_goal
    q_near = Nearest(T, q_rand)
    q_new  = Steer(q_near, q_rand, step)   # move at most `step` toward q_rand
    if CollisionFreePath(q_near, q_new):
        T.add_vertex(q_new); T.add_edge(q_near, q_new)
        if q_new is within tolerance of goal: return Path(T, q_new)
return failure
```

**Properties**

- **Probabilistically complete.**
- **Not optimal:** the path is usually jagged and longer than necessary, so post-processing (shortcutting, smoothing) is standard.
- Single-query: a new tree is grown for each query, which suits changing environments.
- **Step size** trades off exploration speed against the chance that a step is rejected by collision.

**Example: RRT in 2D**

```python
import numpy as np

rng = np.random.default_rng(1)

def rrt(start, goal, bounds, obstacles, step=0.4, max_iter=5000, goal_bias=0.08, tol=0.4):
    nodes = [np.array(start, float)]
    parent = [-1]
    for _ in range(max_iter):
        q_rand = np.array(goal, float) if rng.random() < goal_bias \
                 else rng.uniform(bounds[0], bounds[1])
        d = np.linalg.norm(np.array(nodes) - q_rand, axis=1)
        i_near = int(np.argmin(d))
        direction = q_rand - nodes[i_near]
        dist = np.linalg.norm(direction)
        if dist < 1e-9:
            continue
        q_new = nodes[i_near] + direction / dist * min(step, dist)
        if in_collision_point(q_new, obstacles) or not edge_free(nodes[i_near], q_new, obstacles):
            continue
        nodes.append(q_new); parent.append(i_near)
        if np.linalg.norm(q_new - goal) < tol:
            path, i = [], len(nodes) - 1
            while i != -1:
                path.append(nodes[i]); i = parent[i]
            return np.array(path[::-1])
    return None

path = rrt((0.5, 0.5), (9.5, 9.5), bounds, obstacles)
print("Path found:", path is not None, "| nodes in path:", None if path is None else len(path))
```

**Output** (approximate)



```
Path found: True | nodes in path: ≈ 35
```

The returned path is feasible but typically meanders; length and node count vary from run to run.

#### RRT-Connect

RRT-Connect grows **two trees** (from start and goal) and repeatedly tries to **greedily connect** them: after extending one tree toward a sample, the other tree repeatedly extends toward the new node until it either reaches it or hits an obstacle. It is often much faster than basic RRT in practice, especially for holonomic systems where connecting two states is easy. It is probabilistically complete but not optimal.

### Asymptotically Optimal Planning: RRT*

RRT* modifies RRT with two additional steps, giving **asymptotic optimality** (path cost converges to the optimum as $n \to \infty$, almost surely):

1. **Choose best parent:** among nearby vertices within radius $r_n$ of $q_{new}$, connect $q_{new}$ to the neighbor giving the lowest cost-to-come, subject to collision-free connection.
2. **Rewire:** for each nearby vertex $q_{near}$, if routing through $q_{new}$ lowers its cost-to-come and the edge is collision-free, reassign its parent to $q_{new}$.

**Shrinking radius:**

$$r_n = \min\left\{ \gamma_{RRT^*} \left( \frac{\log n}{n} \right)^{1/d},\ \eta \right\}$$

where $\eta$ is the maximum steering step, $d$ is the C-space dimension, and $\gamma_{RRT^*}$ must exceed a threshold determined by the volume of $\mathcal{C}_{free}$ (Karaman and Frazzoli).



```
for i = 1 .. N:
    q_rand = Sample()
    q_near = Nearest(T, q_rand)
    q_new  = Steer(q_near, q_rand)
    if CollisionFreePath(q_near, q_new):
        Q_near = Near(T, q_new, r_n)
        q_min = q_near; c_min = cost(q_near) + c(q_near, q_new)
        for q in Q_near:                                  # choose best parent
            if CollisionFreePath(q, q_new) and cost(q) + c(q, q_new) < c_min:
                q_min, c_min = q, cost(q) + c(q, q_new)
        T.add(q_new, parent=q_min)
        for q in Q_near:                                  # rewire
            if CollisionFreePath(q_new, q) and c_min + c(q_new, q) < cost(q):
                T.reparent(q, new_parent=q_new)
```

**Trade-offs**

- Per-iteration cost is higher than RRT (neighbor queries and many collision checks).
- Convergence to the optimum is asymptotic and can be slow in high dimensions; the first solution is usually found no faster than by RRT.
- Requires a **steering function** that connects two states optimally (exact for holonomic Euclidean motion; harder for kinodynamic systems).

#### Extensions of RRT*

| Variant | Idea | Benefit |
| --- | --- | --- |
| Informed RRT* | After a first solution, sample only inside the informed ellipsoid | Much faster cost improvement |
| RRT*-Smart | Path optimization and biased sampling around beacon points on the found path | Faster convergence |
| BIT* (Batch Informed Trees) | Batches of samples processed with an A*-like ordered search over an implicit random geometric graph | Combines graph-search efficiency with sampling, anytime |
| FMT* (Fast Marching Tree) | Lazy dynamic-programming over a fixed sample set | Fewer collision checks; asymptotically optimal |
| AIT* / EIT* | Adaptive heuristics learned during search | Better performance on hard problems |
| Anytime RRT* | Return the best-so-far path while continuing to improve | Good for time-bounded planning |

### Kinodynamic and Nonholonomic Planning

Many AMRs cannot follow straight segments in C-space (a differential-drive or car-like robot has nonholonomic constraints). Standard `Steer` must be replaced.

- **Steering with analytic curves:** Dubins curves (forward-only, bounded curvature) and Reeds–Shepp curves (forward and reverse) give the shortest feasible connection between two $(x, y, \theta)$ poses for a car-like robot in obstacle-free space. Combined with sampling, this yields a **kinematic RRT/RRT*** for car-like robots.
- **Forward-propagation (kinodynamic RRT):** sample a control input and duration, integrate the dynamics from $q_{near}$, and keep the result. This is simple and general but yields non-optimal, jagged motion and never reaches states exactly.
- **Two-point boundary value problems (BVP):** kinodynamic RRT* variants require an exact steering function that solves a BVP (for example, optimal control for linear systems); this is available for special cases (linearized dynamics, double integrators) but is hard in general.
- **SST / SST* (Stable Sparse RRT):** achieves asymptotic near-optimality for kinodynamic systems without requiring a BVP solver, using sparse tree maintenance and a forward-propagation-only primitive.
- **Hybrid planning:** compute a geometric path with a sampling planner, then run trajectory optimization or a time-parameterizer that respects kinematic and dynamic limits.

### Handling Narrow Passages

Narrow corridors have small volume in C-space, so uniform sampling rarely places samples inside. Countermeasures:

- **Gaussian sampling:** sample a point, sample a second point nearby with a Gaussian offset, keep the free one if the other is in collision (samples concentrate near obstacles).
- **Bridge test:** keep a sample that is free but whose two Gaussian-perturbed neighbors are both in collision (samples concentrate in narrow passages).
- **Medial-axis or clearance-biased sampling:** move samples toward maximum clearance.
- **Adaptive/learned sampling:** learn a sampling distribution from prior planning experience or scene features (learned samplers, neural sampling heuristics).
- **Increasing samples or using deterministic sequences,** which helps but does not remove the underlying difficulty.

### Post-Processing

Sampling-based paths are typically jagged and need refinement:

- **Shortcutting:** repeatedly pick two random points on the path and replace the intermediate portion with a straight segment when it is collision-free.
- **Partial shortcut / dynamic-limit-aware shortcut:** shortcuts that respect velocity or curvature limits.
- **Smoothing:** spline fitting, gradient-based smoothing, or elastic-band-style optimization.
- **Trajectory optimization:** methods such as CHOMP, STOMP, or TrajOpt refine the path into a time-parameterized trajectory satisfying dynamics.
- **Re-validation:** every modified path must be re-checked against the costmap.

```python
def shortcut(path, obstacles, iters=200, rng=np.random.default_rng(2)):
    path = [np.array(p) for p in path]
    for _ in range(iters):
        if len(path) < 3:
            break
        i, j = sorted(rng.choice(len(path), size=2, replace=False))
        if j - i < 2:
            continue
        if edge_free(path[i], path[j], obstacles):
            path = path[:i + 1] + path[j:]
    return np.array(path)

if path is not None:
    smoothed = shortcut(path, obstacles)
    print("Waypoints before/after:", len(path), len(smoothed))
```

**Output** (approximate)



```
Waypoints before/after: ≈ 35 / ≈ 6
```

### Comparison of Methods

| Method | Query Type | Optimality | Best For | Weaknesses |
| --- | --- | --- | --- | --- |
| PRM | Multi-query | Feasible (PRM* asymptotically optimal) | Static maps, many queries | Edges invalidated by map changes; construction cost |
| Lazy PRM | Multi-query | Feasible | Expensive collision checks | May propose many invalid candidate paths |
| RRT | Single-query | Feasible only | Fast feasible paths, high-DoF, kinodynamic | Jagged, non-optimal paths |
| RRT-Connect | Single-query | Feasible only | Fast holonomic planning | Needs easy two-state connection |
| RRT* | Single-query | Asymptotically optimal | Quality paths with time budget | Slow convergence, needs steering BVP |
| Informed RRT* | Single-query | Asymptotically optimal | Speed up RRT* after first solution | Requires an admissible cost bound |
| BIT* / FMT* | Single-query | Asymptotically optimal | Efficient optimal planning | More complex implementation |
| SST / SST* | Single-query | Asymptotically near-optimal | Kinodynamic systems without BVP solver | Parameter tuning, slower convergence |

### Sampling-Based vs Grid/Graph Search

| Aspect | Grid / Lattice Search (A*, D* Lite, Hybrid A*) | Sampling-Based |
| --- | --- | --- |
| Scaling with DoF | Exponential in dimension (curse of dimensionality) | Roughly independent of explicit grid size; cost driven by collision checks |
| Completeness | Resolution complete | Probabilistically complete |
| Determinism | Deterministic | Randomized; results vary between runs |
| Path quality | Optimal on the graph | Feasible; optimal only asymptotically with (*) variants |
| Narrow passages | Handled if resolution is fine enough | Difficult without specialized samplers |
| Dynamic environments | Incremental replanning (D* Lite) | Rebuild tree or repair (for example, RRT^X, RRTx) |
| Typical AMR use | 2D global planning on costmaps; lattice planners for vehicles | High-DoF (mobile manipulators), 3D, complex footprints, kinodynamic problems |

For a typical ground AMR in 2D, grid or lattice search is often simpler and more predictable; sampling-based methods pay off as dimensionality or constraint complexity grows.

### Sampling-Based Planning Workflow

```mermaid
flowchart TD
    A[Define C-space, metric, start, goal region] --> B[Choose planner: PRM / RRT / RRT* / BIT*]
    B --> C[Sample configuration]
    C --> D{Configuration collision-free?}
    D -- No --> C
    D -- Yes --> E[Find nearest / near neighbors]
    E --> F[Steer or connect]
    F --> G{Edge collision-free?}
    G -- No --> C
    G -- Yes --> H[Add vertex and edge; rewire if RRT*]
    H --> I{Goal reached or time budget met?}
    I -- No --> C
    I -- Yes --> J[Extract path]
    J --> K[Shortcut, smooth, time-parameterize]
    K --> L[Validate against costmap and execute]
```

### SVG Illustration: RRT Tree Growth

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="18" text-anchor="middle" font-weight="bold">RRT Exploration Around an Obstacle (svg_diagram)</text>
<rect x="20" y="35" width="600" height="245" fill="#fafafa" stroke="#444" />

<rect x="290" y="80" width="60" height="150" fill="#c0392b" fill-opacity="0.75" stroke="#7b241c" />
<text x="320" y="160" text-anchor="middle" fill="#fff">C-obstacle</text>

<g stroke="#2874a6" stroke-width="1.5" fill="none">
<line x1="60" y1="160" x2="110" y2="140" />
<line x1="60" y1="160" x2="105" y2="185" />
<line x1="110" y1="140" x2="165" y2="115" />
<line x1="110" y1="140" x2="160" y2="150" />
<line x1="105" y1="185" x2="160" y2="205" />
<line x1="165" y1="115" x2="225" y2="95" />
<line x1="160" y1="205" x2="225" y2="235" />
<line x1="160" y1="150" x2="215" y2="165" />
<line x1="225" y1="95" x2="285" y2="62" />
<line x1="285" y1="62" x2="360" y2="58" />
<line x1="360" y1="58" x2="420" y2="90" />
<line x1="420" y1="90" x2="480" y2="115" />
<line x1="480" y1="115" x2="545" y2="150" />
<line x1="225" y1="235" x2="290" y2="252" />
<line x1="290" y1="252" x2="365" y2="255" />
<line x1="365" y1="255" x2="430" y2="225" />
</g>
<g fill="#2874a6">
<circle cx="110" cy="140" r="3" /><circle cx="105" cy="185" r="3" />
<circle cx="165" cy="115" r="3" /><circle cx="160" cy="150" r="3" />
<circle cx="160" cy="205" r="3" /><circle cx="225" cy="95" r="3" />
<circle cx="225" cy="235" r="3" /><circle cx="215" cy="165" r="3" />
<circle cx="285" cy="62" r="3" /><circle cx="360" cy="58" r="3" />
<circle cx="420" cy="90" r="3" /><circle cx="480" cy="115" r="3" />
<circle cx="290" cy="252" r="3" /><circle cx="365" cy="255" r="3" />
<circle cx="430" cy="225" r="3" />
</g>


<polyline points="60,160 110,140 165,115 225,95 285,62 360,58 420,90 480,115 545,150 580,160" fill="none" stroke="`#1e8449`" stroke-width="3.5" />

<circle cx="60" cy="160" r="6" fill="#1e8449" />
<text x="60" y="180" text-anchor="middle" fill="#1e8449">Start</text>
<circle cx="580" cy="160" r="6" fill="#c0392b" />
<text x="580" y="180" text-anchor="middle" fill="#c0392b">Goal</text>
<text x="320" y="272" text-anchor="middle">Tree (blue) and extracted path (green)</text>
</svg>

### Practical Considerations for AMRs

- **Cost of collision checks:** profile early; caching, hierarchical footprint approximations (circumscribed circle first, exact footprint only when ambiguous), and lazy evaluation are common savings.
- **Determinism and repeatability:** randomized planners can yield different paths on repeated runs, which can be undesirable for safety certification or fleet coordination; fixed random seeds, deterministic sequences, or path caching can mitigate this.
- **Real-time replanning:** basic RRT and PRM are not incremental; dynamic-environment variants (RRT^X, RRTx, or rolling-horizon replanning) exist, but grid-based incremental methods such as D* Lite are frequently simpler for 2D AMRs.
- **Costmap integration:** treat lethal and inscribed cells as collisions; use higher-cost cells as soft costs in RRT* cost functions so paths favor clearance.
- **Parameter tuning:** step size, goal bias, connection radius or $k$, and iteration budget strongly influence performance; defaults rarely transfer between environments.
- **Termination:** set both an iteration limit and a wall-clock limit; sampling-based planners have no failure certificate, so "no path found" means "not found within budget."
- **Frame and units:** ensure the metric weights $w_\theta$ and step sizes use consistent units (meters vs. radians).
- Behavior varies with the random seed, nearest-neighbor implementation, and collision-check resolution, so benchmark on representative maps rather than relying on single runs.

### Common Pitfalls

- **Ignoring angle wrap-around** in distance or interpolation, producing long rotations.
- **Edge-check resolution too coarse,** letting paths clip thin obstacles.
- **Uniform sampling in an unbounded or very large space,** wasting samples; bound the sampling region around the task.
- **Using RRT* without a proper steering function** for nonholonomic systems, breaking the optimality argument.
- **Fixed connection radius in PRM*/RRT*** instead of the shrinking radius, which harms either optimality or efficiency.
- **Not smoothing or re-validating** the raw path before execution.
- **Assuming failure means infeasible:** absence of a path after $N$ samples is not proof that none exists.
- **Rebuilding a PRM per query** when the environment is static, discarding the main advantage of the method.

### Conclusion

Sampling-based planning replaces explicit construction of the configuration-space obstacle region with random sampling and a collision-checking oracle, which lets planners scale to high-dimensional, kinodynamic, and complex-footprint problems that grid search cannot handle. PRM suits repeated queries in static maps, RRT and RRT-Connect deliver fast feasible paths, and RRT*, Informed RRT*, BIT*, and FMT* add asymptotic optimality at higher computational cost. Success on an AMR depends on efficient collision checking, an appropriate metric and steering function, careful handling of narrow passages, and post-processing into a smooth, dynamically feasible trajectory that is validated against the costmap.

### Related Topics

- Probabilistic completeness and asymptotic optimality proofs (Karaman and Frazzoli)
- Informed sampling and BIT* / FMT* / AIT* / EIT* planners
- Kinodynamic planning: SST, Dubins and Reeds–Shepp steering, forward-propagation planners
- Dynamic replanning with sampling: RRTx, RRT^X, and tree repair
- Collision-checking data structures: signed distance fields, octrees, bounding-volume hierarchies
- Nearest-neighbor search structures on non-Euclidean spaces ($SE(2)$, $SE(3)$)
- Narrow-passage samplers and learned sampling distributions
- Trajectory optimization: CHOMP, STOMP, TrajOpt, and time-optimal parameterization
- Path smoothing and shortcutting strategies
- Sampling-based planning libraries and integrations (for example, OMPL and navigation-framework plugins)
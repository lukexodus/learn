## Rapidly-Exploring Random Trees


### Overview

A **Rapidly-exploring Random Tree (RRT)** is a sampling-based motion-planning data structure and algorithm, introduced by Steven LaValle (1998), that incrementally builds a **tree** rooted at the start configuration by repeatedly sampling the **configuration space** (C-space, the space of all robot configurations $q$, such as $(x, y, \theta)$, in which the robot is reduced to a single point) and extending the tree toward each sample. The tree is designed to **rapidly explore** large, unexplored regions of the space, which makes it particularly effective for high-dimensional problems and for systems with differential (kinematic or dynamic) constraints.

RRT does not require an explicit representation of the C-space obstacle region $\mathcal{C}_{obs}$. It relies only on a **collision-checking oracle** that decides whether a configuration, or a short motion between two configurations, lies in $\mathcal{C}_{free}$.

**Key Points**

- **Single-query planner:** a new tree is grown for each start-goal query; nothing is reused between queries (unlike a probabilistic roadmap).
- **Voronoi bias:** the tree is preferentially extended from nodes whose Voronoi regions are large, i.e., frontier nodes bordering unexplored space. This is what drives rapid exploration.
- **Probabilistic completeness:** if a feasible path exists, the probability that RRT finds one converges to 1 as the number of iterations tends to infinity. RRT cannot prove that no path exists.
- **Not optimal:** basic RRT returns a feasible but generally jagged, suboptimal path. Optimal variants (RRT*, Informed RRT*, and others) address this.
- **Constraint-friendly:** the extension step can use forward simulation of a motion model, so nonholonomic and kinodynamic constraints can be respected naturally.
- **Anytime-friendly extensions** exist, but basic RRT terminates at the first solution.

### Problem Formulation

Given:

- A configuration space $\mathcal{C}$ with a distance metric $d(\cdot, \cdot)$,
- A free space $\mathcal{C}_{free} = \mathcal{C} \setminus \mathcal{C}_{obs}$,
- A start $q_{start} \in \mathcal{C}_{free}$ and a goal region $\mathcal{Q}_{goal} \subset \mathcal{C}_{free}$,

find a continuous path $\tau : [0, 1] \to \mathcal{C}_{free}$ with $\tau(0) = q_{start}$ and $\tau(1) \in \mathcal{Q}_{goal}$.

The tree $\mathcal{T} = (V, E)$ has vertices $V \subset \mathcal{C}_{free}$ and edges $E$ that represent collision-free local motions. Each vertex stores its parent, so a path is recovered by following parent pointers from a goal-reaching vertex back to the root.

**Distance metric on $SE(2)$.** Because headings wrap around, the metric must respect the circular topology of $\theta$:

$$d(q_1, q_2) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2 + w_\theta\, \Delta\theta^2}, \qquad \Delta\theta = \operatorname{atan2}\big(\sin(\theta_2 - \theta_1),\ \cos(\theta_2 - \theta_1)\big)$$

Here $w_\theta$ converts radians to a length scale, often chosen near the robot's characteristic radius. The choice of metric strongly affects tree growth, because nearest-neighbor selection determines where the tree extends.

### The Basic RRT Algorithm

The algorithm repeats five operations:

1. **Sample:** draw a random configuration $q_{rand}$ from $\mathcal{C}$.
2. **Nearest:** find the tree vertex $q_{near}$ closest to $q_{rand}$ under the metric.
3. **Steer:** move from $q_{near}$ toward $q_{rand}$ by at most a step size $\eta$, producing $q_{new}$.
4. **Collision check:** verify that the motion from $q_{near}$ to $q_{new}$ lies in $\mathcal{C}_{free}$.
5. **Add:** if collision-free, insert $q_{new}$ into the tree with parent $q_{near}$.



```
RRT(q_start, Q_goal, N, eta, p_goal):
    T.init(q_start)
    for i = 1 .. N:
        if rand() < p_goal:  q_rand = sample_from(Q_goal)     # goal bias
        else:                q_rand = Sample(C)
        q_near = Nearest(T, q_rand)
        q_new  = Steer(q_near, q_rand, eta)
        if CollisionFreePath(q_near, q_new):
            T.add_vertex(q_new)
            T.add_edge(q_near, q_new)
            if q_new in Q_goal (within tolerance):
                return ExtractPath(T, q_new)
    return FAILURE
```

**Steer function (Euclidean/holonomic case):**

$$q_{new} = q_{near} + \min\!\left(\eta,\ \|q_{rand} - q_{near}\|\right) \cdot \frac{q_{rand} - q_{near}}{\|q_{rand} - q_{near}\|}$$

Capping the step at $\eta$ keeps each extension short enough that a simple collision check remains reliable, and limits how far the tree can jump into unexplored space in one iteration.

```mermaid
flowchart TD
    A[Initialize tree with q_start] --> B[Sample q_rand, goal-biased with probability p_goal]
    B --> C[q_near = nearest tree vertex to q_rand]
    C --> D[q_new = Steer q_near toward q_rand, step eta]
    D --> E{Edge q_near to q_new collision-free?}
    E -- No --> B
    E -- Yes --> F[Add q_new to tree, parent = q_near]
    F --> G{q_new within goal tolerance?}
    G -- No --> H{Iteration budget left?}
    H -- Yes --> B
    H -- No --> I[Return failure]
    G -- Yes --> J[Extract path via parent pointers]
```

### Why RRT Explores Rapidly: The Voronoi Bias

For a set of tree vertices, the **Voronoi region** of a vertex is the set of points closer to it than to any other vertex. A uniformly random sample lands in a given vertex's Voronoi region with probability proportional to that region's volume. Since the tree extends from the *nearest* vertex to the sample, vertices with large Voronoi regions are extended more often.

- Frontier vertices, at the tree's outer boundary, have large (often unbounded) Voronoi regions, so they are chosen frequently, and the tree spreads quickly into unexplored space.
- Interior vertices, surrounded by other vertices, have small Voronoi regions and are rarely chosen.

This implicit bias means uniform sampling of the space yields *non-uniform* growth of the tree that favors exploration, without any explicit exploration heuristic. It is also why RRT performs better than a random walk or a purely random-tree extension from a randomly chosen existing vertex.

### Parameters and Design Choices

| Parameter | Role | Trade-off |
| --- | --- | --- |
| Step size $\eta$ | Maximum extension length | Large: fast coverage but more collision rejections and coarse paths; small: dense, reliable tree but slow |
| Goal bias $p_{goal}$ | Probability of sampling the goal | Typical 0.05 to 0.10; too high gives greedy behavior and can trap the tree behind obstacles |
| Goal tolerance | Distance at which the goal counts as reached | Too tight can prevent termination; too loose gives inaccurate endpoints |
| Iteration limit / time limit | Budget | No failure certificate; "no path" means "not found within budget" |
| Distance metric weights ($w_\theta$) | Relative importance of heading | Poorly scaled weights distort nearest-neighbor choice |
| Collision-check resolution | Spacing of intermediate checks | Coarse: misses thin obstacles; fine: slower |
| Sampling region | Bounds of $\mathcal{C}$ sampled | Bounding tightly around the task avoids wasted samples |

**Goal handling variants**

- **Goal bias:** occasionally set $q_{rand} = q_{goal}$.
- **Goal-connect:** after adding $q_{new}$, attempt a direct connection to the goal; if collision-free, finish.
- **Goal region check:** terminate when $q_{new}$ falls within a tolerance of the goal (needed when the goal is a region or when steering cannot reach the goal exactly).

### Reference Implementation (2D Holonomic)

```python
import numpy as np

class RRT:
    def __init__(self, start, goal, bounds, obstacles,
                 step=0.5, goal_bias=0.08, goal_tol=0.5,
                 max_iter=5000, edge_res=0.05, seed=0):
        """
        bounds: ((xmin, ymin), (xmax, ymax))
        obstacles: list of (cx, cy, r) circles
        """
        self.start = np.asarray(start, float)
        self.goal = np.asarray(goal, float)
        self.lo, self.hi = np.asarray(bounds[0], float), np.asarray(bounds[1], float)
        self.obstacles = obstacles
        self.step, self.goal_bias, self.goal_tol = step, goal_bias, goal_tol
        self.max_iter, self.edge_res = max_iter, edge_res
        self.rng = np.random.default_rng(seed)
        self.nodes = [self.start]
        self.parent = [-1]

    # ---- collision checking ----------------------------------------
    def point_free(self, p):
        return all((p[0] - cx) ** 2 + (p[1] - cy) ** 2 > r ** 2
                   for cx, cy, r in self.obstacles)

    def edge_free(self, a, b):
        d = np.linalg.norm(b - a)
        n = max(2, int(np.ceil(d / self.edge_res)) + 1)
        return all(self.point_free(a + t * (b - a)) for t in np.linspace(0.0, 1.0, n))

    # ---- primitives --------------------------------------------------
    def sample(self):
        if self.rng.random() < self.goal_bias:
            return self.goal
        return self.rng.uniform(self.lo, self.hi)

    def nearest(self, q):
        arr = np.asarray(self.nodes)
        return int(np.argmin(np.linalg.norm(arr - q, axis=1)))

    def steer(self, q_from, q_to):
        v = q_to - q_from
        d = np.linalg.norm(v)
        if d < 1e-12:
            return q_from.copy()
        return q_from + v / d * min(self.step, d)

    # ---- main loop ---------------------------------------------------
    def plan(self):
        for _ in range(self.max_iter):
            q_rand = self.sample()
            i_near = self.nearest(q_rand)
            q_near = self.nodes[i_near]
            q_new = self.steer(q_near, q_rand)
            if np.allclose(q_new, q_near):
                continue
            if not (self.point_free(q_new) and self.edge_free(q_near, q_new)):
                continue
            self.nodes.append(q_new)
            self.parent.append(i_near)
            if np.linalg.norm(q_new - self.goal) <= self.goal_tol:
                # Try to attach the exact goal for a clean endpoint
                if self.edge_free(q_new, self.goal):
                    self.nodes.append(self.goal.copy())
                    self.parent.append(len(self.nodes) - 2)
                return self.extract_path(len(self.nodes) - 1)
        return None

    def extract_path(self, idx):
        path = []
        while idx != -1:
            path.append(self.nodes[idx])
            idx = self.parent[idx]
        return np.array(path[::-1])

obstacles = [(5.0, 5.0, 2.0), (2.5, 7.0, 1.0), (7.5, 2.5, 1.2)]
planner = RRT(start=(0.5, 0.5), goal=(9.5, 9.5),
              bounds=((0.0, 0.0), (10.0, 10.0)), obstacles=obstacles)
path = planner.plan()
if path is not None:
    length = np.sum(np.linalg.norm(np.diff(path, axis=0), axis=1))
    print("Found path:", len(path), "waypoints, length ≈", round(length, 2),
          "| tree size:", len(planner.nodes))
else:
    print("No path within budget")
```

**Output** (approximate; results vary with seed and parameters)



```
Found path: ≈ 30 waypoints, length ≈ 14 to 17, tree size: ≈ several hundred
```

The straight-line start-to-goal distance is about $12.7$, so the RRT path is typically noticeably longer, and it varies from run to run. [Unverified: exact numbers; they depend on the random seed, step size, and obstacle layout.] The nearest-neighbor search is a linear scan for clarity; a k-d tree (or an incremental spatial index) is used in practice for large trees.

### Nearest-Neighbor Search

The `Nearest` query is executed once per iteration and can dominate runtime as the tree grows.

| Structure | Query cost | Notes |
| --- | --- | --- |
| Linear scan | $O(n)$ | Simple; fine for small trees |
| k-d tree | $O(\log n)$ average in low dimensions | Needs incremental insertion or periodic rebuilding; degrades in high dimensions |
| Ball tree / cover tree | $O(\log n)$ typical | Handles general metric spaces |
| Approximate methods (LSH, randomized k-d forests) | Sublinear | Trade exactness for speed; may affect Voronoi bias slightly |

For $SE(2)$ or $SE(3)$, the structure must respect angular wrap-around (for example, embed $\theta$ as $(\cos\theta, \sin\theta)$ or use a custom metric-aware tree); an ordinary Euclidean k-d tree over raw $(x, y, \theta)$ misjudges distances near the $\pm\pi$ boundary.

### Collision Checking

Collision checking is typically the dominant cost of an RRT iteration.

- **Configuration check:** evaluate the robot footprint at $q$ against a costmap, signed distance field, octree, or mesh model.
- **Edge check (local path):**
  - *Incremental sampling* along the edge with resolution smaller than the smallest obstacle feature or clearance margin.
  - *Bisection:* check the midpoint first, then quarter points, and so on; finds collisions in cluttered scenes with fewer checks.
  - *Clearance-based stepping:* with a signed distance $d(q)$ and a bound $L$ on how fast any robot point moves per unit of configuration change, a step of $d(q)/L$ is collision-safe.

**Example: Footprint check for a rectangular AMR at pose $(x, y, \theta)$**

```python
import numpy as np

def footprint_corners(q, length=0.8, width=0.5):
    x, y, th = q
    c, s = np.cos(th), np.sin(th)
    R = np.array([[c, -s], [s, c]])
    half = np.array([[ length/2,  width/2], [ length/2, -width/2],
                     [-length/2, -width/2], [-length/2,  width/2]])
    return (R @ half.T).T + np.array([x, y])

def pose_free(q, costmap, resolution, origin, thresh=253):
    pts = np.vstack([footprint_corners(q), [q[0], q[1]]])
    ij = np.floor((pts - origin) / resolution).astype(int)
    h, w = costmap.shape
    for col, row in ij:
        if not (0 <= row < h and 0 <= col < w) or costmap[row, col] >= thresh:
            return False
    return True
```

This checks only the corners and center, so a thin obstacle could slip between sample points. Production checkers also test points along footprint edges or use the full footprint polygon. [Inference: the needed density depends on obstacle thickness relative to the costmap resolution.]

### Extending RRT to Nonholonomic and Kinodynamic Systems

Straight-line steering assumes the robot can move directly between any two nearby configurations. Differential-drive and car-like AMRs cannot, so `Steer` is replaced.

**Forward-propagation (control-based) extension**

1. Select $q_{near}$ (nearest to the sample).
2. Sample a control input $u$ (for example, linear velocity $v$ and angular velocity $\omega$) and a duration $\Delta t$; or pick the best of $m$ sampled controls that brings the propagated state closest to $q_{rand}$.
3. Integrate the motion model:

$$q_{new} = q_{near} + \int_0^{\Delta t} f\big(q(t), u\big)\, dt$$

For a unicycle (differential-drive) model, $f = (v\cos\theta,\ v\sin\theta,\ \omega)$; for a kinematic bicycle model, $\dot\theta = (v/L)\tan\delta$ with wheelbase $L$ and steering angle $\delta$.

4. Collision-check the *entire simulated trajectory segment*, not just its endpoint.

```python
import numpy as np

def propagate_unicycle(q, v, w, dt, n_sub=10):
    """Integrate a unicycle model; returns the list of intermediate poses."""
    x, y, th = q
    traj = []
    h = dt / n_sub
    for _ in range(n_sub):
        x += v * np.cos(th) * h
        y += v * np.sin(th) * h
        th += w * h
        traj.append((x, y, (th + np.pi) % (2 * np.pi) - np.pi))
    return traj

def steer_control(q_near, q_rand, rng, dt=0.6, n_candidates=12,
                  v_range=(0.0, 1.0), w_range=(-1.0, 1.0), metric=None):
    """Pick the sampled control whose end state is closest to q_rand."""
    best, best_d = None, np.inf
    for _ in range(n_candidates):
        v = rng.uniform(*v_range)
        w = rng.uniform(*w_range)
        traj = propagate_unicycle(q_near, v, w, dt)
        d = metric(traj[-1], q_rand)
        if d < best_d:
            best, best_d = (traj, (v, w, dt)), d
    return best
```

This is simple and general, but the tree never hits a target state exactly, and the resulting motion tends to be irregular. Using **analytic connecting curves** where available gives cleaner motion:

- **Dubins curves:** shortest bounded-curvature path between two poses, forward motion only.
- **Reeds–Shepp curves:** shortest bounded-curvature path allowing reversing.

A kinematic RRT for a car-like robot can use these curves in `Steer`, so that each edge is exactly feasible.

**Trade-offs for kinodynamic RRT**

- The Voronoi bias is defined with respect to the chosen metric, which for constrained systems may poorly reflect true reachability, so growth can be inefficient if the metric ignores the dynamics.
- Exact goal reaching is difficult; a goal region and tolerance are usually required.
- Optimality is not addressed by plain RRT; kinodynamic optimal planners (for example, SST) are used when quality matters.

### RRT Variants

| Variant | Modification | Effect |
| --- | --- | --- |
| **RRT-Connect** | Grow two trees (from start and goal); repeatedly extend one toward the other greedily | Much faster on many holonomic problems; not optimal |
| **Bidirectional RRT** | Two trees with alternating extension, without the greedy connect | Reduced search depth |
| **Goal-biased RRT** | Sample the goal with probability $p_{goal}$ | Faster convergence, risk of greedy trapping |
| **RRT*** | Best-parent selection plus rewiring within a shrinking radius | Asymptotically optimal |
| **Informed RRT*** | After the first solution, sample only inside the informed ellipsoid | Faster cost improvement |
| **Anytime RRT*** | Continue improving after the first solution | Suited to time-bounded planning |
| **RRT^X / RRTx** | Tree repair for changing obstacles | Dynamic environments |
| **Lazy RRT** | Defer edge collision checks until the path is extracted | Reduces expensive checks |
| **Kinodynamic RRT** | Forward-propagate controls | Handles differential constraints |
| **SST / SST*** | Sparse tree with witness set; forward propagation only | Asymptotic near-optimality without a steering BVP solver |
| **Closed-loop RRT (CL-RRT)** | Extend the tree by simulating a controller tracking sampled references | Dynamically feasible, stable trajectories for vehicles |
| **Dynamic-domain RRT** | Adapt the sampling domain per node based on failed extensions | Better in cluttered spaces |

#### RRT-Connect Sketch



```
RRT_Connect(q_start, q_goal):
    Ta.init(q_start); Tb.init(q_goal)
    for i = 1 .. N:
        q_rand = Sample()
        if Extend(Ta, q_rand) != TRAPPED:
            if Connect(Tb, q_new_of_Ta) == REACHED:
                return Path(Ta, Tb)
        swap(Ta, Tb)
    return FAILURE
```

`Extend` takes one step of size $\eta$ toward the target. `Connect` calls `Extend` repeatedly toward the same target until it is reached or blocked. Swapping roles each iteration balances the two trees.

#### RRT* Sketch

RRT* adds two steps after computing $q_{new}$:

1. **Choose parent:** among vertices in $\mathcal{Q}_{near} = \{q : d(q, q_{new}) \le r_n\}$, connect $q_{new}$ to the one minimizing cost-to-come plus edge cost, subject to a collision-free edge.
2. **Rewire:** for each $q \in \mathcal{Q}_{near}$, if going through $q_{new}$ lowers the cost-to-come of $q$ and the edge is collision-free, make $q_{new}$ the new parent of $q$.

The shrinking connection radius, with $d$ the C-space dimension:

$$r_n = \min\left\{ \gamma \left(\frac{\log n}{n}\right)^{1/d},\ \eta \right\}$$

with $\gamma$ above a threshold that depends on the free-space volume (Karaman and Frazzoli). Asymptotic optimality means the path cost converges to the optimum as $n \to \infty$, but convergence can be slow in higher dimensions, and the method needs a steering function that connects two states optimally.

### Path Post-Processing

Raw RRT paths are usually jagged and too long. Standard refinement:

1. **Shortcutting:** pick two random points along the path; if the straight segment is collision-free, replace the intermediate portion. Repeat.
2. **Smoothing:** spline fitting (for example, B-splines or clothoids) or gradient-based smoothing, followed by curvature limiting.
3. **Time parameterization:** assign velocities and accelerations that respect actuator and comfort limits.
4. **Re-validation:** confirm the refined path against the latest costmap.

```python
def shortcut(path, planner, iters=300, seed=3):
    rng = np.random.default_rng(seed)
    pts = [np.asarray(p) for p in path]
    for _ in range(iters):
        if len(pts) < 3:
            break
        i, j = sorted(rng.choice(len(pts), size=2, replace=False))
        if j - i >= 2 and planner.edge_free(pts[i], pts[j]):
            pts = pts[:i + 1] + pts[j:]
    return np.array(pts)

if path is not None:
    short = shortcut(path, planner)
    def plen(p): return float(np.sum(np.linalg.norm(np.diff(p, axis=0), axis=1)))
    print("Length before/after shortcut:", round(plen(path), 2), round(plen(short), 2))
```

**Output** (approximate)



```
Length before/after shortcut: ≈ 15 → ≈ 13
```

### Narrow Passages and Difficult Geometry

Uniform sampling places few samples in narrow corridors because they occupy small volume in C-space.

- **Goal bias tuning:** moderate bias helps; very high bias traps trees behind concave obstacles.
- **Gaussian sampling near obstacles:** sample a point, sample a second point nearby, keep one if exactly one of them is in collision.
- **Bridge test:** keep a free sample whose two Gaussian-perturbed neighbors are both in collision; concentrates samples in narrow passages.
- **Adaptive step size:** shrink the step when extensions repeatedly fail; grow it in open regions.
- **Bidirectional or multi-tree growth** to reduce the depth of the required exploration.
- **Learned or heuristic sampling distributions** from prior plans or scene features.

### Complexity and Performance

- **Per iteration:** one sample, one nearest-neighbor query ($O(\log n)$ with a good index, $O(n)$ with a linear scan), one steering operation, and one edge collision check (which usually dominates).
- **Number of iterations to a solution** depends strongly on the geometry, the ratio of free-space volume, narrow-passage difficulty, step size, and goal bias. [Inference: there is no tight problem-independent bound useful in practice; convergence-rate results are probabilistic and asymptotic.]
- **Memory:** $O(n)$ vertices, each with a state and a parent pointer.
- RRT* adds a neighbor query and multiple collision checks per iteration, which makes iterations more expensive, in exchange for path quality.

### Choosing RRT vs Other Planners

| Situation | Suggested Approach |
| --- | --- |
| 2D holonomic AMR on a static costmap | Grid/graph search (A*) is usually simpler and deterministic |
| High-DoF system (mobile manipulator), or 3D | RRT-Connect or RRT*; sampling scales better than grids |
| Need a fast feasible path in a cluttered scene | RRT-Connect |
| Need path quality with a time budget | Informed RRT*, BIT*, or Anytime RRT* |
| Car-like robot with turning limits | Kinematic RRT with Reeds–Shepp steering, or Hybrid A* |
| Complex dynamics without a BVP solver | SST / SST*, or CL-RRT |
| Environment changes during execution | RRTx-style repair, or rolling-horizon replanning; for 2D, D* Lite is often simpler |
| Many queries on a static map | PRM (roadmap reuse) rather than RRT |

### SVG Illustration: RRT Growth and Voronoi Bias

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" font-family="sans-serif" font-size="12">
<text x="330" y="18" text-anchor="middle" font-weight="bold">RRT Extension Step and Voronoi Bias (svg_diagram)</text>

<rect x="20" y="35" width="300" height="245" fill="#fafafa" stroke="#444" />
<text x="170" y="55" text-anchor="middle">One extension step</text>
<g stroke="#2874a6" stroke-width="1.5">
<line x1="60" y1="200" x2="110" y2="170" />
<line x1="110" y1="170" x2="160" y2="180" />
<line x1="110" y1="170" x2="140" y2="125" />
</g>
<g fill="#2874a6">
<circle cx="60" cy="200" r="4" /><circle cx="110" cy="170" r="3" />
<circle cx="160" cy="180" r="3" /><circle cx="140" cy="125" r="3" />
</g>
<circle cx="270" cy="90" r="5" fill="#8e44ad" />
<text x="270" y="78" text-anchor="middle" fill="#8e44ad">q_rand</text>
<line x1="140" y1="125" x2="270" y2="90" stroke="#8e44ad" stroke-dasharray="5,3" />
<line x1="140" y1="125" x2="190" y2="112" stroke="#1e8449" stroke-width="3" />
<circle cx="190" cy="112" r="4" fill="#1e8449" />
<text x="200" y="132" fill="#1e8449">q_new</text>
<text x="122" y="118" text-anchor="end" fill="#2874a6">q_near</text>
<text x="170" y="262" text-anchor="middle">Extend at most step η toward q_rand</text>

<rect x="340" y="35" width="300" height="245" fill="#fafafa" stroke="#444" />
<text x="490" y="55" text-anchor="middle">Voronoi bias toward the frontier</text>

<g stroke="#b9770e" stroke-dasharray="4,3" fill="none">
<line x1="420" y1="70" x2="420" y2="270" />
<line x1="420" y1="165" x2="500" y2="165" />
<line x1="500" y1="70" x2="500" y2="270" />
</g>
<g stroke="#2874a6" stroke-width="1.5">
<line x1="380" y1="165" x2="440" y2="150" />
<line x1="440" y1="150" x2="470" y2="185" />
<line x1="440" y1="150" x2="475" y2="115" />
</g>
<g fill="#2874a6">
<circle cx="380" cy="165" r="4" /><circle cx="440" cy="150" r="3" />
<circle cx="470" cy="185" r="3" /><circle cx="475" cy="115" r="4" />
</g>
<text x="590" y="130" text-anchor="middle" fill="#b9770e">large frontier cell:</text>
<text x="590" y="146" text-anchor="middle" fill="#b9770e">chosen often</text>
<text x="400" y="255" text-anchor="middle" fill="#b9770e">small interior cell: rarely chosen</text>
</svg>

### Practical Considerations for AMRs

- **Determinism:** RRT is randomized, so repeated runs give different paths. Fixing seeds, caching paths, or preferring deterministic planners may be required for safety-critical or fleet-coordinated deployments.
- **Costmap integration:** treat lethal and inscribed cells as collisions. To account for soft costs such as proximity to obstacles, use RRT* with a cost functional that includes costmap values, or shortcut with a cost-aware check.
- **Replanning:** basic RRT does not reuse the tree after the map changes. Options are to regrow from scratch (often acceptable if planning is fast), validate and prune the existing tree, or use RRTx-style variants.
- **Execution:** the RRT path is a geometric or piecewise motion; a local controller or trajectory tracker (for example, a model-predictive or pure-pursuit controller) still executes it and handles disturbances.
- **Parameter sensitivity:** step size, goal bias, and collision resolution should be tuned on representative maps; defaults rarely transfer.
- **Termination policy:** set both an iteration limit and a wall-clock limit, and define the recovery behavior (retry with a different seed, relax constraints, or request help) for "no path found."
- **Units and frames:** keep metric weights, step sizes, and footprint dimensions in consistent units (meters and radians) and in the correct frame.
- Behavior may vary with the random-number generator, nearest-neighbor implementation, and collision-check settings, so evaluate over many runs rather than single trials.

### Common Pitfalls

- **Angle wrap-around ignored** in the metric or nearest-neighbor structure, causing long, unnecessary rotations.
- **Edge collision resolution too coarse,** allowing paths to clip thin obstacles.
- **Step size mismatched to the environment:** too large in clutter yields many rejections; too small gives slow exploration.
- **Goal bias too high,** trapping the tree behind concave obstacles.
- **Checking only $q_{new}$** and not the whole edge (or the entire propagated trajectory for kinodynamic extension).
- **Assuming failure means infeasibility:** RRT provides no certificate of non-existence.
- **Unbounded sampling region,** wasting samples far from the task.
- **Executing the raw path** without smoothing, curvature limiting, and re-validation.
- **Using straight-line steering for a nonholonomic robot** and then expecting the robot to follow it.
- **Linear-scan nearest neighbor on large trees,** which makes runtime grow quadratically overall.

### Conclusion

Rapidly-exploring random trees provide a simple, general framework for motion planning: sample the configuration space, extend the nearest tree vertex toward each sample, keep collision-free extensions, and let the Voronoi bias drive fast exploration. Basic RRT is probabilistically complete and effective for high-dimensional and differentially constrained problems, but it returns jagged, suboptimal paths and offers no infeasibility certificate. Variants such as RRT-Connect (speed), RRT* and Informed RRT* (optimality), kinodynamic RRT and SST (dynamics), and RRTx (changing environments) address its limitations. For AMRs, effective use depends on a correct angular metric, appropriate steering (analytic curves or forward propagation for nonholonomic vehicles), efficient and sufficiently fine collision checking, and post-processing into a smooth, validated trajectory.

### Related Topics

- RRT-Connect and bidirectional tree growth
- RRT*, Informed RRT*, and asymptotic optimality (Karaman and Frazzoli)
- BIT*, FMT*, AIT*, and EIT* batch and informed sampling planners
- Kinodynamic planning: SST/SST*, CL-RRT, and forward-propagation steering
- Dubins and Reeds–Shepp curves as steering functions
- Dynamic-environment variants: RRTx and tree repair strategies
- Probabilistic Roadmaps (PRM, PRM*, Lazy PRM) for multi-query planning
- Narrow-passage samplers: Gaussian sampling, bridge test, learned samplers
- Nearest-neighbor data structures on non-Euclidean configuration spaces
- Path shortcutting, smoothing, and trajectory optimization (CHOMP, STOMP, TrajOpt)
- Sampling-based planning libraries and navigation-framework integration (for example, OMPL)
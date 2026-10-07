## Multi-Goal and Coverage Path Planning


### Overview

Classical path planning finds a route from one start to one goal. Two extensions dominate real AMR (Autonomous Mobile Robot) deployments:

- **Multi-goal path planning** visits a *set* of goal locations (waypoints, pick stations, inspection points) in an order and route that minimizes total cost. It combines **point-to-point planning** with **combinatorial ordering**, and is closely related to the Traveling Salesman Problem (TSP) and vehicle routing.
- **Coverage path planning (CPP)** finds a path that passes a robot's *tool footprint* (a sweeping brush, a sensor swath, a UV lamp, a mower deck) over **every point of a region of interest**, ideally with minimal overlap, few turns, and short total length. Typical applications are floor cleaning, lawn mowing, agricultural field operations, inspection, and mapping.

Both problems are built on the same foundations: a **configuration space** (C-space: the space of all robot configurations $q$, such as $(x, y, \theta)$, in which the robot is reduced to a point), a graph or map representation, a point-to-point planner (A*, Dijkstra, RRT, and so on), and a cost model (distance, time, energy, turns).

**Key Points**

- **Multi-goal planning** = *which order* to visit goals + *how* to travel between them. The ordering problem is NP-hard in general (TSP).
- **Coverage planning** = generate a path such that the swept area of the tool covers the free region; it is related to the **Lawnmower problem** and to the NP-hard **covering salesman** and **watchman route** problems in general polygons.
- Both typically rely on a **cost matrix** of pairwise travel costs computed by a point-to-point planner, which respects obstacles.
- Practical systems use **heuristics and metaheuristics** because optimal solutions are intractable at scale.
- Both problems must be integrated with **replanning** when the map changes or robots fail, and with **multi-robot allocation** in fleets.

### Part I: Multi-Goal Path Planning

#### Problem Formulation

Given a start $s$, a set of goals $G = \{g_1, \dots, g_n\}$, and (optionally) a final depot $t$, find a visiting order $\pi$ (a permutation of $G$) and the connecting paths that minimize:

$$J(\pi) = c(s, g_{\pi(1)}) + \sum_{i=1}^{n-1} c\big(g_{\pi(i)}, g_{\pi(i+1)}\big) + c\big(g_{\pi(n)}, t\big)$$

where $c(a, b)$ is the **cost of the shortest collision-free path** from $a$ to $b$ in the environment (not the straight-line distance, unless the space is obstacle-free).

**Two-level structure**

1. **Lower level:** compute $c(a, b)$ for all needed pairs using a path planner (A*, Dijkstra, or a roadmap).
2. **Upper level:** solve the ordering problem (a TSP variant) over the resulting cost matrix.

**Variants**

| Variant | Description | Typical AMR use |
| --- | --- | --- |
| **TSP (closed tour)** | Visit all goals, return to start | Patrol, inspection rounds |
| **Open TSP / Hamiltonian path** | Visit all goals, no return | One-way delivery run |
| **TSP with fixed start and end** | Specified depot and end point | Mission with docking station |
| **Asymmetric TSP (ATSP)** | $c(a,b) \ne c(b,a)$ (one-way lanes, heading effects) | Warehouse with directed aisles, nonholonomic costs |
| **TSP with time windows (TSPTW)** | Each goal must be visited within an interval | Scheduled deliveries, machine tending |
| **Precedence-constrained (sequential ordering problem)** | Some goals must precede others | Pick-then-place tasks |
| **Prize-collecting / orienteering** | Not all goals can be visited; maximize collected reward under a budget | Battery-limited inspection |
| **Generalized TSP (GTSP)** | Choose one point from each of several clusters | Multiple alternative docking or viewing positions |
| **Vehicle Routing Problem (VRP)** | Several robots with capacities visit goals | Fleet delivery |
| **TSP with neighborhoods (TSPN)** | Goal is a region; visiting any point in it suffices | Sensing tasks with a range radius |
| **Dubins TSP** | Nonholonomic (bounded curvature) travel between goals | Car-like or fixed-wing vehicles |

#### Computing the Cost Matrix

For $n$ goals plus start/end, the pairwise matrix has $O(n^2)$ entries. Options:

- **Run Dijkstra from each goal** on the grid or roadmap: $n$ runs, each yielding costs to all other goals; $O\big(n\,(|V| + |E|)\log|V|\big)$ total.
- **Precompute an all-pairs table** on a static roadmap (for example, Floyd–Warshall $O(|V|^3)$ for small graphs, or repeated Dijkstra).
- **Use a Euclidean lower bound** first to prune candidate pairs when exact costs are expensive, then refine (a common speedup in large sparse sets).
- **Incorporate turning costs** by planning in $(x, y, \theta)$ or using Reeds–Shepp/Dubins lengths as the pairwise cost, which makes the matrix asymmetric.

```python
import heapq
import numpy as np

def grid_dijkstra_costs(grid, source, targets):
    """
    grid: 2D array, 0 = free, 1 = obstacle (8-connected).
    Returns dict target -> shortest path cost from source (inf if unreachable).
    """
    rows, cols = grid.shape
    s2 = np.sqrt(2.0)
    moves = [(-1,0,1.0),(1,0,1.0),(0,-1,1.0),(0,1,1.0),
             (-1,-1,s2),(-1,1,s2),(1,-1,s2),(1,1,s2)]
    dist = np.full(grid.shape, np.inf)
    dist[source] = 0.0
    heap = [(0.0, source)]
    remaining = set(targets)
    while heap and remaining:
        d, (r, c) = heapq.heappop(heap)
        if d > dist[r, c]:
            continue
        remaining.discard((r, c))
        for dr, dc, w in moves:
            nr, nc = r + dr, c + dc
            if not (0 <= nr < rows and 0 <= nc < cols) or grid[nr, nc]:
                continue
            if dr and dc and (grid[r + dr, c] or grid[r, c + dc]):
                continue                                   # no corner cutting
            nd = d + w
            if nd < dist[nr, nc]:
                dist[nr, nc] = nd
                heapq.heappush(heap, (nd, (nr, nc)))
    return {t: dist[t] for t in targets}

def cost_matrix(grid, points):
    n = len(points)
    C = np.zeros((n, n))
    for i, p in enumerate(points):
        d = grid_dijkstra_costs(grid, p, points)
        for j, q in enumerate(points):
            C[i, j] = d[q]
    return C
```

#### Solving the Ordering Problem

| Method | Type | Complexity / Quality | Notes |
| --- | --- | --- | --- |
| **Brute force** | Exact | $O(n!)$ | Only for $n \lesssim 10$ |
| **Held–Karp dynamic programming** | Exact | $O(n^2 2^n)$ time, $O(n 2^n)$ memory | Practical up to roughly $n \approx 20$ to $25$ |
| **Branch and bound / cutting planes (for example, Concorde-style)** | Exact | Exponential worst case; very effective in practice | Solves large instances with strong bounds |
| **Mixed-integer programming (MTZ or flow formulations)** | Exact | Solver-dependent | Flexible for side constraints (time windows, capacities) |
| **Nearest neighbor** | Heuristic | $O(n^2)$; often 20 to 25% above optimal on random instances | Fast baseline |
| **Greedy edge / Christofides** | Heuristic | Christofides gives 1.5-approximation for metric symmetric TSP | Requires triangle inequality |
| **2-opt / 3-opt / Or-opt** | Local search | Iteratively improves a tour | Standard refinement |
| **Lin–Kernighan / LKH** | Local search | Very high quality on large instances | State-of-the-art heuristic family |
| **Simulated annealing, genetic algorithms, ant colony optimization** | Metaheuristics | Flexible, anytime | Good with complex constraints |

**Metric assumption:** Christofides and several bounds require the **triangle inequality**, which shortest-path costs on undirected graphs satisfy. Costs with turn penalties or one-way lanes may not, so approximation guarantees may not apply. [Inference: whether guarantees hold depends on how the cost matrix is constructed.]

```python
import itertools
import numpy as np

def tour_cost(order, C, start=0, end=None, closed=True):
    idx = [start] + list(order) + ([start] if closed else ([end] if end is not None else []))
    return sum(C[idx[i], idx[i+1]] for i in range(len(idx) - 1))

def nearest_neighbor(C, start=0):
    n = len(C)
    unvisited = set(range(n)) - {start}
    order, cur = [], start
    while unvisited:
        nxt = min(unvisited, key=lambda j: C[cur, j])
        order.append(nxt); unvisited.remove(nxt); cur = nxt
    return order

def two_opt(order, C, start=0, closed=True):
    best = list(order)
    best_cost = tour_cost(best, C, start, closed=closed)
    improved = True
    while improved:
        improved = False
        for i in range(len(best) - 1):
            for j in range(i + 1, len(best)):
                cand = best[:i] + best[i:j+1][::-1] + best[j+1:]
                c = tour_cost(cand, C, start, closed=closed)
                if c < best_cost - 1e-9:
                    best, best_cost, improved = cand, c, True
        # loop restarts until no improving swap remains
    return best, best_cost

def held_karp(C, start=0):
    """Exact closed-tour TSP by dynamic programming (small n only)."""
    n = len(C)
    others = [i for i in range(n) if i != start]
    m = len(others)
    INF = float('inf')
    dp = {}
    for k, j in enumerate(others):
        dp[(1 << k, k)] = (C[start, j], None)
    for size in range(2, m + 1):
        for subset in itertools.combinations(range(m), size):
            mask = sum(1 << k for k in subset)
            for k in subset:
                prev_mask = mask & ~(1 << k)
                best = (INF, None)
                for p in subset:
                    if p == k: continue
                    cand = dp[(prev_mask, p)][0] + C[others[p], others[k]]
                    if cand < best[0]:
                        best = (cand, p)
                dp[(mask, k)] = best
    full = (1 << m) - 1
    best_cost, last = min((dp[(full, k)][0] + C[others[k], start], k) for k in range(m))
    order, mask, k = [], full, last
    while k is not None:
        order.append(others[k])
        prev = dp[(mask, k)][1]
        mask &= ~(1 << k)
        k = prev
    return order[::-1], best_cost
```

**Example: Comparing heuristics to the exact solution**

```python
rng = np.random.default_rng(0)
pts = rng.uniform(0, 10, size=(9, 2))
C = np.linalg.norm(pts[:, None, :] - pts[None, :, :], axis=2)      # obstacle-free Euclidean costs

nn_order = nearest_neighbor(C, start=0)
nn_cost = tour_cost(nn_order, C, 0)
opt2, opt2_cost = two_opt(nn_order, C, 0)
hk_order, hk_cost = held_karp(C, 0)

print("Nearest neighbor  :", round(nn_cost, 2))
print("NN + 2-opt        :", round(opt2_cost, 2))
print("Held-Karp (exact) :", round(hk_cost, 2))
```

**Output** (approximate; depends on the random points)



```
Nearest neighbor  : ≈ 34
NN + 2-opt        : ≈ 30
Held-Karp (exact) : ≈ 29
```

Typical behavior is that nearest neighbor is noticeably worse than optimal, 2-opt closes most of the gap, and the exact DP confirms the optimum for small $n$. [Unverified: exact values, which depend on the random draw.]

#### Making Multi-Goal Plans Executable

- **Path stitching:** concatenate the shortest paths between consecutive goals, then smooth and time-parameterize (see trajectory optimization) while preserving passage through each goal.
- **Goal tolerance:** define arrival regions (position and heading tolerance); pure point goals can be unnecessarily hard to hit and cause stopping and turning.
- **Heading at goals:** for nonholonomic robots, the approach heading affects the next leg cost; model with directed costs or plan in $(x, y, \theta)$ (GTSP with heading choices).
- **Dynamic goals:** new tasks arrive online; use insertion heuristics (insert a new goal at the cheapest position) and periodic re-optimization instead of solving from scratch.
- **Energy and battery constraints:** include charge state and charging-station visits as optional nodes (a resource-constrained routing problem).
- **Multi-robot allocation:** assign goals to robots via auction-based methods, Hungarian assignment (for one-to-one), clustering plus per-robot TSP, or full VRP solvers.
- **Time and congestion:** on shared roadmaps, edge costs may be time-varying; the same TSP structure holds but costs must be evaluated at predicted arrival times.

### Part II: Coverage Path Planning (CPP)

#### Problem Formulation

Given a region $\mathcal{R} \subset \mathbb{R}^2$ (possibly with obstacles/holes), a **tool footprint** of effective width $w$ (for example, the cleaning swath), find a path $\tau$ such that the swept area $\bigcup_{t} \text{footprint}(\tau(t))$ covers $\mathcal{R}$ (up to a tolerance), minimizing a cost that typically combines:

- **Path length** (time or energy).
- **Number of turns** (turns are slow, wear parts, and waste energy).
- **Overlap / redundancy** (repeated coverage of the same area).
- **Missed area** (holes in the coverage).
- **Traversal through non-coverage areas** (transit between disconnected subregions).

**Classification (Galceran and Carreras)**

| Category | Description |
| --- | --- |
| **Offline vs online** | Offline uses a known map; online (sensor-based) covers unknown space while mapping |
| **Exact cell decomposition** | Decompose free space into cells exactly matching obstacle geometry (trapezoidal, boustrophedon, Morse) |
| **Approximate cell decomposition** | Grid discretization (for example, robot-sized cells) with spanning-tree or wavefront methods |
| **Landmark/topological** | Reeb graph or roadmap-based decompositions |
| **Randomized / reactive** | Bounce, spiral, random-walk patterns for simple robots (typical low-cost vacuum robots) |

**Assumptions for basic methods:** the robot is holonomic or has small turning radius relative to swath width; the footprint is a disc or square/strip; localization is reliable.

#### Basic Motion Patterns

| Pattern | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Boustrophedon (back-and-forth / lawnmower)** | Parallel sweep lines connected by 180° turns | Simple, complete coverage of convex regions, low overlap | Many turns in short-side orientation; needs decomposition for obstacles |
| **Spiral (inward or outward)** | Concentric loops | Continuous motion, few turns in convex regions | Hard with obstacles; ends in the center with a long return |
| **Random / reactive** | Bounce off obstacles at random angles | No map needed | No completeness guarantee; high redundancy |
| **Wall-following plus infill** | Trace boundary, then fill interior | Good edge coverage | Extra complexity |
| **Hilbert / space-filling curves** | Fractal curves on grids | Locality-preserving | Many turns |

**Sweep direction optimization:** for a convex polygon, the number of turns is minimized by sweeping **parallel to the polygon's longest edge direction**, or, more precisely, along the direction that minimizes the polygon's **width** perpendicular to the sweep (the minimum-width direction). The number of sweep lines is approximately $\lceil W / w \rceil$, where $W$ is the polygon's extent perpendicular to the sweep direction, and each pair of adjacent lines needs one turn.

$$N_{lines} = \left\lceil \frac{W_\perp}{w\,(1 - \rho_{ov})} \right\rceil$$

where $\rho_{ov} \in [0, 1)$ is the desired fractional overlap between adjacent passes.

#### Exact Cell Decomposition Methods

**Trapezoidal decomposition:** sweep a vertical line across the region; at each obstacle vertex, split into trapezoidal cells. Each cell is convex and easily covered with sweeps; the number of cells is often larger than necessary.

**Boustrophedon Cellular Decomposition (Choset and Pignon):** split the free space only at **critical points** where the sweep line's connectivity changes (obstacle *in* and *out* events), producing fewer cells than trapezoidal decomposition. Each cell is covered by a simple back-and-forth pattern, and the **adjacency graph** of cells is used to determine the cell visiting order.

**Morse-based decomposition:** generalize using critical points of a Morse function (not just a line sweep), allowing non-polygonal and non-parallel decompositions such as concentric or radial sweeps, and handling more general obstacles. Reeb graphs encode the topology of the cells.

**Ordering cells:** the cell adjacency graph defines a **graph traversal problem** (a variant of the TSP/Chinese postman problem): find a route visiting every cell, with inter-cell transitions minimizing extra traveling. For tree-like adjacency graphs a depth-first traversal works; for general graphs solve a TSP over cells (a *multi-goal planning* problem, tying the two halves of this topic together).

```mermaid
flowchart TD
    A[Input: region map, obstacles, tool width w] --> B[Inflate obstacles by robot radius; identify free region]
    B --> C[Decompose into cells: trapezoidal / boustrophedon / Morse]
    C --> D[Build cell adjacency graph]
    D --> E[Order cells: TSP or graph traversal]
    E --> F[Choose sweep direction per cell to minimize turns]
    F --> G[Generate boustrophedon or spiral coverage inside each cell]
    G --> H[Connect cells with shortest collision-free transit paths]
    H --> I[Smooth path, respect turning radius, time-parameterize]
    I --> J[Execute and monitor coverage; replan on unexpected obstacles]
```

#### Example: Boustrophedon Coverage of a Rectangle with an Obstacle (Grid-Based)

```python
import numpy as np

def boustrophedon_grid(grid):
    """
    grid: 2D array, 0 = free, 1 = obstacle (cells sized to the tool width).
    Sweeps column by column (up then down), splitting each column into free runs.
    Returns an ordered list of cells (row, col) covering every free cell reachable
    in the sweep, with simple jumps when a run ends and the next begins.
    """
    rows, cols = grid.shape
    path = []
    direction = 1                                        # 1: top to bottom, -1: bottom to top
    for c in range(cols):
        r_range = range(rows) if direction == 1 else range(rows - 1, -1, -1)
        run = [r for r in r_range if grid[r, c] == 0]
        path.extend((r, c) for r in run)
        direction *= -1
    return path

grid = np.zeros((6, 8), int)
grid[2:4, 3:5] = 1                                       # an obstacle block in the middle
path = boustrophedon_grid(grid)

free_cells = int((grid == 0).sum())
print("Free cells:", free_cells, "| visited:", len(set(path)), "| path cells:", len(path))
```

**Output**



```
Free cells: 44 | visited: 44 | path cells: 44
```

Every free cell is visited exactly once, but consecutive cells may be non-adjacent where the obstacle splits a column into two runs. A complete implementation inserts **transit paths** (shortest collision-free connections, for example via A*) between run endpoints and treats each run as its own cell, as boustrophedon decomposition does.

#### Approximate Cell Decomposition: Grid Coverage

Discretize the region into cells of size equal to (or slightly less than) the tool width, then plan a cell-visiting path.

- **Wavefront coverage:** propagate a distance wave from the goal or start; the robot repeatedly moves to the unvisited neighboring cell with the highest (or lowest) wave value. Simple, but may leave isolated unvisited cells and requires long transit moves.
- **Spanning Tree Coverage (STC):** Gabriely and Rimon's method. Use cells of size $2D \times 2D$ (twice the tool diameter) as *mega-cells* each divided into four $D \times D$ sub-cells. Build a **spanning tree** over the mega-cell graph, then circumnavigate the tree along its perimeter: the robot follows the tree's boundary at sub-cell resolution, passing each sub-cell exactly once. STC yields a path that visits every sub-cell **exactly once** with no overlap under the ideal assumptions (a closed tour with length equal to the number of sub-cells), is complete for the grid, and can be run online with only local sensing. The choice of spanning tree shapes the turn count (e.g., trees that prefer long straight branches reduce turns).
- **Neural / biologically inspired coverage networks:** activity landscapes over the grid guide the robot; useful for dynamic environments but harder to analyze.

STC's optimal-length property holds for the discretized model; real-robot deviation from the grid, turning constraints, and localization error introduce overlap and misses. [Inference: the size of these effects depends on the robot and sensing quality.]

```python
import numpy as np
from collections import deque

def coverage_wavefront(grid, start):
    """
    Greedy wavefront-style coverage: repeatedly BFS to the nearest unvisited free
    cell and go there. A simple, general (non-optimal) coverage baseline.
    Returns the ordered cell path including transit cells.
    """
    rows, cols = grid.shape
    visited = np.zeros_like(grid, dtype=bool)
    visited[grid == 1] = True                          # obstacles count as "visited"
    cur = start
    visited[cur] = True
    path = [cur]
    moves = [(-1,0),(1,0),(0,-1),(0,1)]
    while not visited.all():
        # BFS to nearest unvisited free cell
        parent = {cur: None}
        q = deque([cur]); target = None
        while q:
            r, c = q.popleft()
            if not visited[r, c] and (r, c) != cur:
                target = (r, c); break
            for dr, dc in moves:
                nr, nc = r + dr, c + dc
                if 0 <= nr < rows and 0 <= nc < cols and grid[nr, nc] == 0 \
                        and (nr, nc) not in parent:
                    parent[(nr, nc)] = (r, c)
                    q.append((nr, nc))
        if target is None:
            break                                      # remaining cells unreachable
        seg = []
        node = target
        while node != cur:
            seg.append(node); node = parent[node]
        for cell in reversed(seg):
            path.append(cell); visited[cell] = True
        cur = target
    return path

grid = np.zeros((6, 8), int); grid[2:4, 3:5] = 1
p = coverage_wavefront(grid, (0, 0))
free = int((grid == 0).sum())
print("Free cells:", free, "| path length:", len(p), "| redundancy:", len(p) - free)
```

**Output** (approximate)



```
Free cells: 44 | path length: ≈ 50 | redundancy: ≈ 6
```

The greedy method covers all cells but re-traverses some (redundancy), whereas a good decomposition-based or spanning-tree plan minimizes it. [Unverified: exact redundancy, which depends on the tie-breaking order.]

#### Coverage with Kinematic Constraints

- **Turning radius:** the U-turn between adjacent sweep lines requires space; if the swath width $w$ is smaller than twice the minimum turning radius $R_{min}$, the robot cannot make a simple semicircular turn between adjacent lanes. Alternatives:
  - **Bulb (Ω) turns** or **fishtail turns** that skip lanes and interleave visiting order (visit lane $i$, then $i+2$, then $i+1$, ...).
  - **Headland (buffer) passes** around the region to provide turning space, common in agriculture.
- **Cost model:** for car-like robots, total cost includes straight lengths and turn lengths (Dubins/Reeds–Shepp arcs); optimal lane ordering becomes a **TSP over lanes** with turn costs (a Dubins-style sequencing problem).
- **Speed and energy:** turns reduce speed; minimize a time-based cost that includes deceleration and acceleration around turns.

The lane-sequencing problem is closely related to multi-goal planning, with lanes as goals and asymmetric turn costs.

#### Online and Sensor-Based Coverage

When the map is unknown or partially known, the robot builds the map while covering:

- **Sensor-based decomposition:** boustrophedon decomposition performed online with detected critical points; the robot maintains a list of unexplored cells and returns to them (backtracking) when a cell completes.
- **Frontier-based coverage:** move toward frontiers between covered and unknown space.
- **Online STC:** builds the spanning tree incrementally using local obstacle detection.
- **Incremental replanning:** use D* Lite-style repair for the transit segments while maintaining a coverage map (a grid marking covered, uncovered, and blocked cells).

**Coverage map bookkeeping.** Maintain a grid with states {unknown, free-uncovered, covered, obstacle}. Update covered cells using the actual (localized) tool footprint, not just the intended path, so that localization drift or slipping does not produce false coverage claims.

#### Coverage Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Coverage ratio | Covered free area / total free area | Completeness |
| Overlap ratio | Area covered more than once / covered area | Efficiency |
| Path length | Total distance including transit | Time and energy |
| Turn count / total turning angle | Number and sum of heading changes | Wear, time |
| Transit ratio | Non-coverage travel / total travel | Decomposition quality |
| Completion time | Includes speed changes around turns | Operational planning |
| Uniformity | Variance of coverage passes per cell | Quality for treatments (spraying, sanding) |

### Part III: Combining Multi-Goal and Coverage Planning

Several practical missions blend both problems:

- **Cleaning multiple rooms:** decompose each room, plan coverage inside, and solve a **TSP over rooms** (or over entry/exit points, a GTSP since each cell has multiple candidate entry and exit corners).
- **Inspection with viewpoints:** compute a set of sensing viewpoints (an **art gallery** / set-cover-like problem), then plan a tour through them (multi-goal), sometimes called the **view planning** or **inspection planning** problem.
- **Precision agriculture:** cover field blocks, visit sampling points, return to refill stations under capacity constraints (VRP plus coverage).
- **Multi-robot coverage:** partition the region among robots (Voronoi, graph partitioning, area-equalizing splits), plan coverage per robot, and optionally reassign on failure.

**Hierarchical pipeline**

1. **Decompose the mission** into coverage regions and goal points.
2. **Order regions/goals** by solving the routing problem over an abstract graph.
3. **Plan within regions** using coverage patterns.
4. **Plan transits** between regions using point-to-point planners.
5. **Smooth and validate** the complete path against the costmap and dynamic limits.

### SVG Illustration: Boustrophedon Coverage and Multi-Goal Tour

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<text x="340" y="18" text-anchor="middle" font-weight="bold">Coverage Sweep and Multi-Goal Tour (svg_diagram)</text>

<rect x="20" y="35" width="320" height="245" fill="#fafafa" stroke="#444" />
<text x="180" y="55" text-anchor="middle">Boustrophedon coverage (2 cells)</text>
<rect x="150" y="105" width="60" height="90" fill="#7b241c" fill-opacity="0.75" stroke="#7b241c" />
<text x="180" y="155" text-anchor="middle" fill="#fff">obstacle</text>

<polyline points="40,80 140,80 140,100 40,100 40,120 140,120 140,140 40,140 40,160 140,160 140,180 40,180 40,200 140,200 140,220 40,220 40,240 140,240" fill="none" stroke="#2874a6" stroke-width="2" />

<polyline points="220,80 320,80 320,100 220,100 220,120 320,120 320,140 220,140 320,140 320,160 220,160 220,180 320,180 320,200 220,200 220,220 320,220 320,240 220,240" fill="none" stroke="#1e8449" stroke-width="2" />
<circle cx="40" cy="80" r="5" fill="#1e8449" />
<text x="40" y="70" text-anchor="middle" fill="#1e8449">start</text>
<text x="180" y="266" text-anchor="middle">Sweeps per cell; transit connects cells</text>

<rect x="360" y="35" width="300" height="245" fill="#fafafa" stroke="#444" />
<text x="510" y="55" text-anchor="middle">Multi-goal tour (TSP order)</text>
<rect x="480" y="120" width="60" height="70" fill="#7b241c" fill-opacity="0.75" stroke="#7b241c" />
<circle cx="400" cy="230" r="7" fill="#1e8449" />
<text x="400" y="250" text-anchor="middle" fill="#1e8449">depot</text>
<g fill="#c0392b">
<circle cx="410" cy="100" r="6" /><circle cx="500" cy="80" r="6" />
<circle cx="610" cy="110" r="6" /><circle cx="600" cy="220" r="6" />
<circle cx="500" cy="235" r="6" />
</g>
<text x="418" y="90" fill="#c0392b">g1</text>
<text x="508" y="72" fill="#c0392b">g2</text>
<text x="618" y="103" fill="#c0392b">g3</text>
<text x="608" y="214" fill="#c0392b">g4</text>
<text x="508" y="252" fill="#c0392b">g5</text>
<polyline points="400,230 410,100 500,80 610,110 600,220 500,235 400,230" fill="none" stroke="#2874a6" stroke-width="3" />
<text x="510" y="270" text-anchor="middle">Order chosen to minimize total path cost</text>
</svg>

### Choosing an Approach

| Situation | Suggested Approach |
| --- | --- |
| Few goals ($n \lesssim 20$), obstacle-rich map | Cost matrix via Dijkstra/A*, exact Held–Karp or MIP solve |
| Many goals (hundreds to thousands) | Cost matrix on a roadmap plus LKH, 2-opt/Or-opt, or metaheuristics |
| Directed aisles, turn costs, or heading requirements | ATSP, directed costs, or GTSP over heading choices |
| Time windows, capacities, several robots | VRP / VRPTW solvers, auction-based allocation |
| Known static room, rectangle-like | Single boustrophedon pass with optimized sweep direction |
| Known map with obstacles | Boustrophedon or Morse decomposition plus cell ordering |
| Grid map, need simple complete coverage | Spanning Tree Coverage or wavefront-based coverage |
| Unknown environment | Online sensor-based decomposition, frontier-driven coverage |
| Car-like robot with large turning radius | Headland passes, skip-lane sequencing, Dubins-cost lane ordering |
| Low-cost robot without a map | Randomized/reactive patterns with wall following [Inference: no completeness guarantee] |
| Mission mixing rooms and stations | Hierarchical: TSP/GTSP over regions plus coverage inside each |

### Practical Considerations for AMRs

- **Tool width versus robot width:** the swath width $w$ can differ from the robot's body width; use $w$ for lane spacing and the inflated footprint for collision checks.
- **Overlap margin:** a small overlap (for example, 5 to 15% of the swath) tolerates localization error, at the cost of extra path. [Inference: the right margin depends on localization accuracy and required completeness.]
- **Edge and corner coverage:** the robot center cannot reach cells adjacent to walls beyond its own radius; plan an explicit perimeter pass or use a side brush/edge sensor model.
- **Localization drift:** long coverage runs accumulate error; use relocalization, loop closure, or periodic alignment against walls to keep lanes straight.
- **Coverage confirmation:** track a coverage map with the actual footprint and re-cover missed cells rather than trusting the plan.
- **Battery and capacity:** insert recharge/refill/dump trips (resource-constrained planning); split the region into sessions sized to the battery or tank.
- **Dynamic obstacles:** people and moved furniture invalidate cells; mark blocked cells and revisit later, and use local avoidance for transient obstacles.
- **Consistency with the navigation stack:** use the same costmap, inflation, and footprint model as the global planner so coverage lanes do not cross inflated regions.
- **Determinism and repeatability:** fixed decomposition and tie-breaking rules produce repeatable routes, which simplifies validation and operator expectations.
- **Solver time budgets:** for TSP-like problems, use anytime solvers with a time limit and warm starts; large instances need heuristics.
- Results depend on map resolution, footprint model, and solver settings, so validate coverage completeness and cost on representative maps rather than trusting a single run.

### Common Pitfalls

- **Using straight-line distances** for the TSP cost matrix in obstacle-rich maps, producing an order that is poor once real paths are planned.
- **Ignoring asymmetry** (one-way lanes, heading changes) and applying symmetric-TSP algorithms or guarantees.
- **Exact solvers on large instances,** exceeding the time budget, without a heuristic fallback.
- **Sweeping perpendicular to the long axis,** creating many unnecessary turns.
- **Lane spacing equal to the swath width with no overlap,** causing missed strips after slight drift.
- **Ignoring turning radius** when the lane spacing is smaller than twice $R_{min}$.
- **Declaring coverage complete from the planned path** rather than from the executed, localized footprint.
- **Forgetting transit costs** between disconnected cells, which can dominate total path length.
- **Over-decomposition** (many small cells), causing excessive transitions and turns.
- **Treating goals as exact points** without arrival tolerance or approach heading, causing unnecessary stops.
- **Not handling unreachable goals or cells,** which can cause infinite loops in greedy coverage or infinite costs in TSP solvers.

### Conclusion

Multi-goal path planning couples shortest-path computation with a combinatorial ordering problem (TSP and its constrained variants), while coverage path planning generates paths whose swept footprint spans a whole region with minimal overlap and turning. Both rely on decomposing the problem into a lower-level point-to-point planner and an upper-level structure: a cost matrix and tour for goals, or a cell decomposition and cell ordering for coverage. Exact methods (Held–Karp, branch and bound, exact cell decomposition with optimal sweep direction) are practical only at small scale, so real deployments combine heuristics (nearest neighbor, 2-opt, LKH, boustrophedon and spanning-tree coverage) with careful handling of kinematic constraints, localization error, energy limits, and dynamic obstacles. Missions that mix rooms, stations, and multiple robots are typically solved hierarchically, with routing across regions, coverage within regions, and continuous validation against the live costmap.

### Related Topics

- Traveling Salesman Problem variants: ATSP, TSPTW, GTSP, TSPN, Dubins TSP
- Vehicle Routing Problems (VRP, VRPTW, capacitated VRP) and fleet task allocation
- Lin–Kernighan–Helsgaun (LKH) and other large-scale TSP heuristics
- Boustrophedon cellular decomposition and Morse-based decompositions
- Spanning Tree Coverage and its multi-robot extensions
- Reeb graphs and topological coverage
- Sweep-direction optimization and turn-minimizing lane ordering
- Coverage with turning-radius constraints: fishtail, bulb, and headland strategies
- Frontier-based exploration and active mapping
- View planning and inspection path planning (art gallery and watchman route problems)
- Multi-robot coverage: region partitioning and dynamic reallocation
- Auction-based and market-based multi-robot task allocation
- Energy-aware and battery-constrained mission planning
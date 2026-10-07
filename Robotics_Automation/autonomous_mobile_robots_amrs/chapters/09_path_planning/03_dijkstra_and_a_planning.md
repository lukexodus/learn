## Dijkstra and A* Planning


### Overview

**Dijkstra's algorithm** and **A*** are the two workhorse graph-search algorithms for global path planning on Autonomous Mobile Robots (AMRs). Both operate on a graph $G = (V, E)$ with non-negative edge costs $c(u, v) \ge 0$, typically derived from a discretized **configuration space** (the space of all robot configurations, such as $(x, y, \theta)$, in which the robot is treated as a point) or from a **costmap** (a grid whose cells store traversal or obstacle-proximity cost). Both return a minimum-cost path from a start node to a goal node whenever one exists on the graph.

- **Dijkstra** expands nodes strictly by increasing cost-so-far $g(n)$. It uses no knowledge of where the goal is, so it grows a "cost wavefront" in all directions.
- **A*** expands nodes by $f(n) = g(n) + h(n)$, where $h(n)$ is a heuristic estimate of the remaining cost to the goal. It grows the wavefront preferentially toward the goal.

A* with $h(n) = 0$ is exactly Dijkstra's algorithm, so Dijkstra is the special case of A* with no heuristic guidance.

**Key Points**

- Both are **complete** on finite graphs and **optimal** with respect to the graph (not necessarily the continuous world) under the conditions below.
- Dijkstra requires non-negative edge costs. A* additionally requires an **admissible** heuristic for optimality, and a **consistent** heuristic to avoid reopening closed nodes.
- A* typically expands far fewer nodes than Dijkstra when the heuristic is informative; Dijkstra is preferable when the goal is unknown or when costs to *all* cells are needed.
- Optimality is relative to the graph resolution and connectivity; a grid-optimal path can be longer than the true continuous optimum and is limited to grid-aligned headings.

### Problem Formulation

Given a start node $v_s$ and goal set $V_g$, find a path $\pi = (v_0, v_1, \dots, v_n)$ with $v_0 = v_s$, $v_n \in V_g$, that minimizes:

$$J(\pi) = \sum_{i=0}^{n-1} c(v_i, v_{i+1})$$

Define the optimal cost-to-come $g^*(n)$ (true minimum cost from $v_s$ to $n$) and the optimal cost-to-go $h^*(n)$ (true minimum cost from $n$ to the goal). The optimal solution cost is $C^* = g^*(v_g)$.

**Bellman optimality condition** (the principle both algorithms exploit):

$$g^*(v) = \min_{u \in \text{pred}(v)} \big( g^*(u) + c(u, v) \big), \quad g^*(v_s) = 0$$

Any subpath of an optimal path is itself optimal, which is why storing a single best parent per node suffices.

### Dijkstra's Algorithm

#### Mechanism

Dijkstra maintains:

- $g(n)$: best known cost from the start to $n$ (initially $\infty$, except $g(v_s) = 0$).
- An **open list** (priority queue) keyed by $g(n)$.
- A **closed set** of nodes whose $g$ is final.
- A **parent** pointer per node for path reconstruction.

At each iteration it pops the open node with the smallest $g$, marks it closed, and **relaxes** each outgoing edge: if $g(u) + c(u, v) < g(v)$, update $g(v)$ and $\text{parent}(v) = u$.

**Why it is correct:** when a node is popped, no other unexplored route can reach it more cheaply, because all remaining open nodes have $g$ at least as large and edge costs are non-negative. So the popped $g$ equals $g^*$, and a closed node never needs reopening.

#### Complexity

| Priority queue | Time | Notes |
| --- | --- | --- |
| Binary heap | $O((|V| + |E|)\log|V|)$ | Standard choice; used with lazy deletion in practice |
| Fibonacci heap | $O(|E| + |V|\log|V|)$ | Better asymptotically, rarely faster in practice |
| Bucket / Dial's queue | $O(|E| + C_{max}\cdot|V|)$ (integer costs, max edge cost $C_{max}$) | Effective for small integer costs |

Space is $O(|V|)$.

#### Single-Source Property

Run to exhaustion (no early goal exit), Dijkstra yields $g^*(n)$ for **every reachable node**, i.e., a shortest-path tree. On a grid this is a **cost-to-go map** when run backward from the goal, which is useful as:

- A **heuristic table** for other planners (a holonomic-with-obstacles distance map).
- A **navigation function** where the robot simply descends the gradient to the goal.
- A **wavefront/potential field** that is free of local minima.

#### Reference Implementation

```python
import heapq
import math

def dijkstra(cost_grid, start, goal=None):
    """
    Dijkstra on an 8-connected grid.
    cost_grid: 2D list; float('inf') = obstacle, otherwise traversal
               cost multiplier for entering the cell (>= 1.0 recommended).
    goal: if given, stops early and returns the path; otherwise
          returns the full cost map (single-source shortest paths).
    """
    rows, cols = len(cost_grid), len(cost_grid[0])
    s2 = math.sqrt(2.0)
    moves = [(-1, 0, 1.0), (1, 0, 1.0), (0, -1, 1.0), (0, 1, 1.0),
             (-1, -1, s2), (-1, 1, s2), (1, -1, s2), (1, 1, s2)]
    INF = float('inf')

    g = {start: 0.0}
    parent = {start: None}
    open_heap = [(0.0, start)]
    closed = set()

    while open_heap:
        g_cur, cur = heapq.heappop(open_heap)
        if cur in closed:
            continue                       # stale entry (lazy deletion)
        closed.add(cur)

        if goal is not None and cur == goal:
            path = []
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1], g_cur

        r, c = cur
        for dr, dc, step in moves:
            nr, nc = r + dr, c + dc
            if not (0 <= nr < rows and 0 <= nc < cols):
                continue
            if cost_grid[nr][nc] == INF:
                continue
            if dr and dc and (cost_grid[r + dr][c] == INF or
                              cost_grid[r][c + dc] == INF):
                continue                   # forbid corner cutting
            nxt = (nr, nc)
            if nxt in closed:
                continue
            new_g = g_cur + step * cost_grid[nr][nc]
            if new_g < g.get(nxt, INF):
                g[nxt] = new_g
                parent[nxt] = cur
                heapq.heappush(open_heap, (new_g, nxt))

    return (None, INF) if goal is not None else g
```

Lazy deletion (pushing duplicates and skipping outdated entries) is used because Python's `heapq` has no decrease-key operation.

### A* Algorithm

#### Mechanism

A* keeps the same bookkeeping as Dijkstra but orders the open list by:

$$f(n) = g(n) + h(n)$$

- $g(n)$: exact cost of the best known path from start to $n$.
- $h(n)$: heuristic estimate of the cost from $n$ to the goal.
- $f(n)$: estimated total cost of the best path constrained to pass through $n$.

Intuitively, A* expands the node that *looks* most promising for the full route, rather than the one merely cheapest to reach.

#### Heuristic Properties

**Admissible:**

$$h(n) \le h^*(n) \quad \forall n$$

An admissible heuristic never overestimates the true remaining cost. With an admissible $h$, A* returns an optimal path (in tree-search form, and in graph search when nodes are reopened if a cheaper path is found later).

**Consistent (monotone):**

$$h(n) \le c(n, m) + h(m) \quad \forall \text{ edges } (n, m), \qquad h(v_g) = 0$$

This is a triangle inequality on the heuristic. Consequences of consistency:

- Consistency implies admissibility.
- $f$-values are non-decreasing along any path.
- The first time a node is expanded, its $g$-value is already optimal, so closed nodes never need reopening.
- A* then expands each node at most once, and expansions occur in non-decreasing order of $f$.

**Informedness / dominance:** if $h_2(n) \ge h_1(n)$ for all $n$ and both are admissible, $h_2$ dominates $h_1$, and A* using $h_2$ never expands more nodes than with $h_1$ (up to tie-breaking). A larger admissible heuristic is therefore better, as long as it stays admissible.

**Extreme cases:**

| Heuristic | Behavior |
| --- | --- |
| $h(n) = 0$ | A* becomes Dijkstra (optimal, but uninformed) |
| $h(n) = h^*(n)$ | A* expands only nodes on an optimal path (ideal, generally unattainable) |
| $h(n)$ overestimates | Faster but may return suboptimal paths |

#### Complexity

- **Worst case:** exponential in the depth of the solution in general graphs; in the worst case A* degrades to Dijkstra's $O((|V| + |E|)\log|V|)$ on a finite graph with a consistent heuristic.
- **Practical behavior:** the number of expanded nodes depends on heuristic quality, obstacle layout, and tie-breaking. On open grids with a good heuristic, expansions are typically a small fraction of Dijkstra's.
- **Memory** (open plus closed sets) is usually the limiting resource for large maps, rather than run time.

#### Reference Implementation

```python
import heapq
import math

def octile(a, b):
    dx, dy = abs(a[0] - b[0]), abs(a[1] - b[1])
    return (dx + dy) + (math.sqrt(2.0) - 2.0) * min(dx, dy)

def astar(cost_grid, start, goal, heuristic=octile, weight=1.0):
    """
    A* on an 8-connected grid.
    cost_grid: 2D list; float('inf') = obstacle, otherwise a cost
               multiplier >= 1.0 for entering the cell.
    weight: 1.0 = standard A*; >1.0 = Weighted A* (bounded suboptimal).
    Returns (path, cost, expanded_count).
    """
    rows, cols = len(cost_grid), len(cost_grid[0])
    s2 = math.sqrt(2.0)
    moves = [(-1, 0, 1.0), (1, 0, 1.0), (0, -1, 1.0), (0, 1, 1.0),
             (-1, -1, s2), (-1, 1, s2), (1, -1, s2), (1, 1, s2)]
    INF = float('inf')

    g = {start: 0.0}
    parent = {start: None}
    # Heap entries: (f, -g, node). Tie-break toward larger g (closer to goal).
    open_heap = [(weight * heuristic(start, goal), 0.0, start)]
    closed = set()
    expanded = 0

    while open_heap:
        f_cur, neg_g, cur = heapq.heappop(open_heap)
        if cur in closed:
            continue
        g_cur = g[cur]
        if cur == goal:
            path = []
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1], g_cur, expanded
        closed.add(cur)
        expanded += 1

        r, c = cur
        for dr, dc, step in moves:
            nr, nc = r + dr, c + dc
            if not (0 <= nr < rows and 0 <= nc < cols):
                continue
            if cost_grid[nr][nc] == INF:
                continue
            if dr and dc and (cost_grid[r + dr][c] == INF or
                              cost_grid[r][c + dc] == INF):
                continue
            nxt = (nr, nc)
            new_g = g_cur + step * cost_grid[nr][nc]
            if new_g < g.get(nxt, INF):
                g[nxt] = new_g
                parent[nxt] = cur
                f = new_g + weight * heuristic(nxt, goal)
                heapq.heappush(open_heap, (f, -new_g, nxt))
                closed.discard(nxt)      # reopen if a cheaper path was found

    return None, INF, expanded
```

The `closed.discard(nxt)` line makes the implementation robust to **inconsistent but admissible** heuristics by reopening nodes. With a consistent heuristic, that branch is never triggered for closed nodes.

**Example: Comparing expansions**

```python
INF = float('inf')
N = 40
grid = [[1.0] * N for _ in range(N)]
# Vertical wall with a gap
for r in range(5, 35):
    grid[r][20] = INF

start, goal = (20, 2), (20, 37)

path_a, cost_a, exp_a = astar(grid, start, goal)
path_d, cost_d, exp_d = astar(grid, start, goal,
                              heuristic=lambda a, b: 0.0)   # Dijkstra

print("A*      cost=%.3f expanded=%d" % (cost_a, exp_a))
print("Dijkstra cost=%.3f expanded=%d" % (cost_d, exp_d))
```

**Output** (approximate; exact counts depend on tie-breaking and neighbor ordering)



```
A*      cost≈37.7 expanded≈ several hundred
Dijkstra cost≈37.7 expanded≈ over a thousand
```

Both return the same optimal cost; A* expands a fraction of the nodes because the heuristic biases the search toward the goal. The wall forces both to route around it, so A* still expands a wider region near the wall than in an empty map. [Unverified: exact expansion counts, as they depend on grid layout, tie-breaking, and implementation.]

### Heuristics for AMR Planning

Let $\Delta x = |x_n - x_g|$ and $\Delta y = |y_n - y_g|$ in cell units.

| Motion model | Admissible heuristic | Formula |
| --- | --- | --- |
| 4-connected, unit cost | Manhattan | $\Delta x + \Delta y$ |
| 8-connected, diagonal $\sqrt{2}$ | Octile | $(\Delta x + \Delta y) + (\sqrt{2} - 2)\min(\Delta x, \Delta y)$ |
| 8-connected, diagonal cost 1 | Chebyshev | $\max(\Delta x, \Delta y)$ |
| Any-angle / continuous | Euclidean | $\sqrt{\Delta x^2 + \Delta y^2}$ |
| Nonholonomic, no obstacles | Reeds–Shepp / Dubins path length | Closed-form curve length |
| Holonomic, with obstacles | Precomputed Dijkstra distance map | Lookup table from goal |

**Pitfalls**

- **Manhattan on an 8-connected grid** overestimates diagonal shortcuts and is **inadmissible**, so optimality is lost.
- **Euclidean on an 8-connected grid** is admissible but less informed than octile, so it expands more nodes.
- **Scaling with costmap costs:** if traversal costs are multipliers $\ge 1$, geometric heuristics remain admissible. If costs can be below the heuristic's per-cell assumption (for example, a cost of 0.5 per cell with a heuristic assuming 1.0), admissibility breaks.
- **Combining heuristics:** the pointwise maximum of admissible heuristics is admissible and dominates each component. Hybrid A* uses $\max(h_{nonholonomic}, h_{holonomic\text{-}obstacles})$ for this reason.

### Handling Costmaps

A common AMR edge cost blends distance with obstacle proximity:

$$c(u, v) = \|u - v\| \cdot \big(1 + \lambda \cdot \hat{c}(v)\big)$$

where $\hat{c}(v) \in [0, 1]$ is the normalized inflated cost of the target cell and $\lambda \ge 0$ trades path length against clearance. Because $c(u, v) \ge \|u - v\|$, geometric heuristics stay admissible.

**Lethal and inscribed cells:** cells at or above the inscribed-obstacle threshold are treated as impassable (or given very high cost). Unknown cells are handled by a policy setting (block, allow at high cost, or allow freely); behavior varies by planner configuration.

### Grid-Path Artifacts and Fixes

Grid-based A* and Dijkstra paths are constrained to grid moves, producing jagged, 45°-quantized routes.

| Issue | Mitigation |
| --- | --- |
| Unnecessary zig-zags | Line-of-sight shortcutting (string pulling) on the found path |
| Non-smooth curvature | Spline or gradient-based smoothing, then trajectory optimization |
| Hugging obstacles | Increase inflation cost weight $\lambda$ or add a clearance term |
| Headings limited to multiples of 45° | Any-angle variants (Theta*, Lazy Theta*) or higher-connectivity neighborhoods |
| Executable by a nonholonomic robot? | Hybrid A* or state-lattice planning instead of plain grid A* |

Smoothing must be re-validated against the costmap; a shortcut that looks shorter can pass through cost the search had avoided.

### Variants and Extensions

| Variant | Modification | Trade-off |
| --- | --- | --- |
| Weighted A* | $f = g + w\cdot h$, $w > 1$ | Faster; cost $\le w \cdot C^*$ with admissible $h$ |
| Bidirectional Dijkstra/A* | Search from both ends | Fewer expansions; more complex termination criterion |
| ARA* / Anytime A* | Start with large $w$, reduce over time | Fast first solution, refined as time allows |
| Theta* | Parent may be a grandparent if line-of-sight is free | Shorter any-angle paths; extra collision checks |
| Jump Point Search | Skip symmetric grid paths (uniform-cost grids) | Large speedups; not for non-uniform costs |
| D* Lite / LPA* | Incremental replanning after cost changes | Efficient in dynamic environments |
| Hybrid A* | Continuous states in coarse grid cells, kinematic successors | Drivable paths; optimality only w.r.t. discretization |
| Space-time A* | Adds time to the node state | Multi-robot coordination; larger state space |

### Choosing Between Dijkstra and A*

```mermaid
flowchart TD
    A[Need a global path for an AMR] --> B{Single known goal?}
    B -- No: many goals or full cost map needed --> D[Dijkstra / wavefront cost map]
    B -- Yes --> C{Good admissible heuristic available?}
    C -- Yes --> E{Environment changes frequently?}
    C -- No --> D
    E -- No --> F[A* with octile or Euclidean h]
    E -- Yes --> G[D* Lite / incremental replanning]
    F --> H{Robot nonholonomic?}
    H -- Yes --> I[Hybrid A* or state lattice]
    H -- No --> J[Post-process: shortcut and smooth]
    I --> J
    D --> J
    G --> J
```

**Rules of thumb**

- Use **Dijkstra** when the goal is not fixed, when a full distance/cost map is needed (heuristic tables, navigation functions, reachability), or when no meaningful heuristic exists (for example, arbitrary non-metric edge costs).
- Use **A*** for point-to-point queries on metric maps where a geometric heuristic is available.
- Use **Weighted A*** or anytime variants when planning time is bounded and slight suboptimality is acceptable.
- Use **incremental** methods when the costmap updates during execution.

### SVG Illustration: Dijkstra vs A* Expansion

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="18" text-anchor="middle" font-weight="bold">Search Frontier Shape: Dijkstra vs A* (svg_diagram)</text>

<rect x="20" y="35" width="290" height="230" fill="#fafafa" stroke="#444" />
<text x="165" y="55" text-anchor="middle">Dijkstra (uniform cost wavefront)</text>
<circle cx="70" cy="160" r="95" fill="#5dade2" fill-opacity="0.25" stroke="#2874a6" stroke-dasharray="5,3" />
<circle cx="70" cy="160" r="60" fill="#5dade2" fill-opacity="0.25" stroke="#2874a6" stroke-dasharray="5,3" />
<circle cx="70" cy="160" r="28" fill="#5dade2" fill-opacity="0.35" stroke="#2874a6" stroke-dasharray="5,3" />
<circle cx="70" cy="160" r="5" fill="#1e8449" />
<text x="70" y="182" text-anchor="middle" fill="#1e8449">Start</text>
<circle cx="265" cy="160" r="5" fill="#c0392b" />
<text x="265" y="182" text-anchor="middle" fill="#c0392b">Goal</text>
<line x1="75" y1="160" x2="260" y2="160" stroke="#000" stroke-width="2" />
<text x="165" y="250" text-anchor="middle">Expands in all directions</text>

<rect x="330" y="35" width="290" height="230" fill="#fafafa" stroke="#444" />
<text x="475" y="55" text-anchor="middle">A* (goal-biased frontier)</text>
<ellipse cx="440" cy="160" rx="115" ry="34" fill="#f5b041" fill-opacity="0.3" stroke="#b9770e" stroke-dasharray="5,3" />
<ellipse cx="420" cy="160" rx="80" ry="22" fill="#f5b041" fill-opacity="0.35" stroke="#b9770e" stroke-dasharray="5,3" />
<circle cx="380" cy="160" r="5" fill="#1e8449" />
<text x="380" y="182" text-anchor="middle" fill="#1e8449">Start</text>
<circle cx="575" cy="160" r="5" fill="#c0392b" />
<text x="575" y="182" text-anchor="middle" fill="#c0392b">Goal</text>
<line x1="385" y1="160" x2="570" y2="160" stroke="#000" stroke-width="2" />
<text x="475" y="250" text-anchor="middle">Expands mostly toward the goal</text>
</svg>

### Common Pitfalls

- **Negative edge costs:** Dijkstra and A* are invalid with them; adjust cost design or use algorithms designed for negative weights.
- **Inadmissible heuristic without noticing:** using Manhattan distance on an 8-connected grid, or scaling $h$ above true costs, silently produces suboptimal paths.
- **Corner cutting:** allowing diagonal moves between two diagonally adjacent obstacles yields paths that clip obstacle corners; always check both orthogonal neighbors.
- **Goal cell inside inflation:** if the goal lies in inflated (but not lethal) space, planners need a tolerance or must pick the nearest reachable goal; otherwise search reports failure.
- **Stale closed set with inconsistent heuristics:** not reopening nodes can return suboptimal results.
- **Floating-point ties:** equal $f$ values with floating costs can be resolved inconsistently across platforms; integer-scaled costs (for example, 10 and 14) improve determinism.
- **Dense arrays for large lattices:** an $(x, y, \theta)$ lattice can reach tens of millions of nodes; use sparse hash storage and lazy node creation.
- **Treating grid optimality as global optimality:** the result is optimal only for the chosen resolution and connectivity.
- Behavior can vary with tie-breaking rules, neighbor ordering, and implementation details, so equal-cost alternative paths may differ between libraries.

### Conclusion

Dijkstra's algorithm and A* solve the same shortest-path problem on a discretized configuration space; A* adds a heuristic that focuses the search and reduces expansions, reducing to Dijkstra when the heuristic is zero. Correct AMR use depends on three design decisions: the graph (connectivity, resolution, and costmap-derived edge costs), the heuristic (admissible and preferably consistent, ideally strong such as octile or a precomputed distance map), and post-processing (shortcutting and smoothing, or a kinematically aware variant such as Hybrid A*) to turn a grid-optimal path into one the robot can execute. Dijkstra remains the right tool for full cost maps and goal-agnostic queries, while A* and its incremental and anytime variants dominate point-to-point planning in practice.

### Related Topics

- Heuristic design: octile, Euclidean, Reeds–Shepp, and precomputed distance-map heuristics
- Weighted A*, ARA*, and anytime planning
- D* Lite and LPA* for dynamic environments
- Hybrid A* and state lattice planners for nonholonomic robots
- Theta*, Lazy Theta*, and Jump Point Search
- Costmap layers, inflation, and cost scaling in navigation stacks
- Path smoothing: line-of-sight shortcutting, splines, and trajectory optimization
- Multi-robot planning: space-time A*, Cooperative A*, and Conflict-Based Search
- Sampling-based alternatives: PRM, RRT, and RRT*
- Planner plugin integration in navigation frameworks (for example, Nav2 global planners)
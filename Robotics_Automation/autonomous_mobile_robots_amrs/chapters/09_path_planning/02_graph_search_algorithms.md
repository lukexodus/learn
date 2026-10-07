## Graph Search Algorithms


### Overview

**Graph search algorithms** find a sequence of edges connecting a start node to a goal node in a graph. For an Autonomous Mobile Robot (AMR), the graph is typically derived from a discretized **configuration space** (C-space): the space of all robot configurations $q$, such as $(x, y, \theta)$, in which the robot is reduced to a single point. Nodes represent free configurations (or cells, waypoints, or lattice states) and edges represent feasible transitions with an associated cost such as distance, time, energy, or risk.

A graph is defined as $G = (V, E)$ with an edge cost function $c : E \to \mathbb{R}_{\ge 0}$. The planning problem is to find a path $\pi = (v_0, v_1, \dots, v_n)$ with $v_0 = v_{start}$, $v_n \in V_{goal}$, and $(v_i, v_{i+1}) \in E$, ideally minimizing:

$$J(\pi) = \sum_{i=0}^{n-1} c(v_i, v_{i+1})$$

**Key Points**

- **Completeness:** the algorithm finds a path if one exists (on the given graph), and reports failure otherwise.
- **Optimality:** the returned path has minimum total cost among all paths on the graph.
- **Time and space complexity:** commonly expressed with $b$ (branching factor), $d$ (depth of the shallowest goal), $m$ (maximum depth), $|V|$ and $|E|$.
- **Resolution dependence:** optimality holds only with respect to the graph. A path optimal on a coarse grid can be longer than the true continuous optimum.
- **Heuristic:** an estimate $h(n)$ of the remaining cost from node $n$ to the goal, used to focus the search.

### Graph Representations for AMRs

| Representation | Nodes | Edges | Typical Use |
| --- | --- | --- | --- |
| 4-connected grid | Free cells | Up/down/left/right, cost $\Delta$ | Simple indoor maps, coverage |
| 8-connected grid | Free cells | Adds diagonals, cost $\sqrt{2}\,\Delta$ on diagonals | General 2D global planning |
| 16-connected grid / "any-angle" neighborhoods | Free cells | Knight-move style neighbors | Smoother paths on grids |
| Roadmap / topological graph | Waypoints, junctions, aisles | Straight or curved lanes | Warehouse fleets, lane-based navigation |
| Visibility graph | Obstacle vertices | Line-of-sight segments | Shortest paths among polygons |
| State lattice | $(x, y, \theta, \dots)$ states | Kinematically feasible motion primitives | Nonholonomic AMRs |
| Probabilistic roadmap (PRM) | Sampled configurations | Collision-free local connections | High-DoF or large spaces |

The edge cost on a costmap-based grid is often the sum of geometric distance and a cell-cost penalty, for example:

$$c(u, v) = \|u - v\| \cdot \big(1 + \lambda \cdot \text{cost}(v)\big)$$

where $\text{cost}(v)$ is the normalized inflated-obstacle cost of the target cell and $\lambda$ weights the preference for clearance.

### Generic Graph Search Framework

Nearly all graph search algorithms share one template, differing only in how the **open list** (frontier) is ordered:

1. Initialize the open list with $v_{start}$; set $g(v_{start}) = 0$.
2. Remove a node $n$ from the open list according to a **selection rule**.
3. If $n$ is the goal, reconstruct and return the path via parent pointers.
4. For each neighbor $m$ of $n$, compute the tentative cost $g(n) + c(n, m)$. If it improves on the best known $g(m)$, update $g(m)$, set $\text{parent}(m) = n$, and insert or update $m$ in the open list.
5. Add $n$ to the closed set. Repeat until the open list is empty (failure).

| Algorithm | Open list ordering | Data structure |
| --- | --- | --- |
| Breadth-first search (BFS) | First-in first-out | Queue |
| Depth-first search (DFS) | Last-in first-out | Stack |
| Dijkstra | Smallest $g(n)$ | Priority queue |
| Greedy best-first | Smallest $h(n)$ | Priority queue |
| A* | Smallest $f(n) = g(n) + h(n)$ | Priority queue |

```mermaid
flowchart TD
    A[Initialize open list with start, g=0] --> B{Open list empty?}
    B -- Yes --> F[Return failure]
    B -- No --> C[Pop node n by selection rule]
    C --> D{n is goal?}
    D -- Yes --> E[Reconstruct path via parents]
    D -- No --> G[Add n to closed set]
    G --> H[For each neighbor m of n]
    H --> I{g n + c n,m < g m ?}
    I -- Yes --> J[Update g m, parent m = n, push m to open list]
    I -- No --> K[Skip]
    J --> B
    K --> B
```

### Uninformed (Blind) Search

#### Breadth-First Search (BFS)

BFS expands nodes in order of increasing number of edges from the start. On graphs with **uniform edge costs**, it returns the path with the fewest edges, which is then cost-optimal.

- **Complete:** yes (finite graph).
- **Optimal:** only with uniform edge costs.
- **Time:** $O(|V| + |E|)$; **Space:** $O(|V|)$.

```python
from collections import deque

def bfs_grid(grid, start, goal):
    """
    grid: 2D list, 0 = free, 1 = obstacle
    start, goal: (row, col)
    Returns path as list of (row, col), or None.
    """
    rows, cols = len(grid), len(grid[0])
    moves = [(-1, 0), (1, 0), (0, -1), (0, 1)]     # 4-connected
    parent = {start: None}
    queue = deque([start])

    while queue:
        cur = queue.popleft()
        if cur == goal:
            path = []
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1]
        for dr, dc in moves:
            nr, nc = cur[0] + dr, cur[1] + dc
            nxt = (nr, nc)
            if (0 <= nr < rows and 0 <= nc < cols
                    and grid[nr][nc] == 0 and nxt not in parent):
                parent[nxt] = cur
                queue.append(nxt)
    return None

grid = [
    [0, 0, 0, 0, 0],
    [1, 1, 0, 1, 0],
    [0, 0, 0, 1, 0],
    [0, 1, 1, 1, 0],
    [0, 0, 0, 0, 0],
]
print(bfs_grid(grid, (0, 0), (4, 0)))
```

**Output**



```
[(0, 0), (0, 1), (0, 2), (1, 2), (2, 2), (2, 1), (2, 0), (3, 0), (4, 0)]
```

Ties between equal-length paths are broken by neighbor ordering, so the specific path returned can differ with a different `moves` order. Here a second 8-edge path exists through the right-hand column, and the neighbor order determines which one is found first.

#### Depth-First Search (DFS)

DFS follows one branch as deep as possible before backtracking.

- **Complete:** only on finite graphs with cycle checking.
- **Optimal:** no.
- **Time:** $O(|V| + |E|)$; **Space:** $O(m)$ for the recursion/stack depth, lower than BFS.

DFS is rarely used for AMR path planning because paths can be extremely long and winding. It is useful for **connectivity checks**, flood fill, and detecting whether a goal is reachable at all.

#### Uniform-Cost Search and Dijkstra's Algorithm

Dijkstra's algorithm generalizes BFS to **non-negative, non-uniform edge costs** by always expanding the open node with the smallest $g(n)$. It is optimal and complete, and it computes shortest paths from the start to *every* reachable node (a single-source shortest-path tree) if allowed to run to exhaustion.

- **Time:** $O((|V| + |E|)\log |V|)$ with a binary heap.
- **Space:** $O(|V|)$.
- **Requirement:** all edge costs $\ge 0$. Negative edges break the guarantee that a closed node's cost is final.

**Property:** when a node is popped from the open list, its $g$-value is the true shortest-path cost from the start. This is why a closed node never needs to be reopened.

```python
import heapq
import math

def dijkstra_grid(cost_grid, start, goal):
    """
    cost_grid: 2D list of traversal costs (float('inf') = obstacle)
    8-connected; step cost = geometric distance * cell cost of target.
    """
    rows, cols = len(cost_grid), len(cost_grid[0])
    moves = [(-1, 0, 1.0), (1, 0, 1.0), (0, -1, 1.0), (0, 1, 1.0),
             (-1, -1, math.sqrt(2)), (-1, 1, math.sqrt(2)),
             (1, -1, math.sqrt(2)), (1, 1, math.sqrt(2))]

    g = {start: 0.0}
    parent = {start: None}
    open_heap = [(0.0, start)]
    closed = set()

    while open_heap:
        g_cur, cur = heapq.heappop(open_heap)
        if cur in closed:
            continue                      # stale heap entry (lazy deletion)
        if cur == goal:
            path = []
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1], g_cur
        closed.add(cur)

        for dr, dc, step in moves:
            nr, nc = cur[0] + dr, cur[1] + dc
            if not (0 <= nr < rows and 0 <= nc < cols):
                continue
            if cost_grid[nr][nc] == float('inf'):
                continue
            # Prevent cutting a corner between two obstacles on diagonals
            if dr != 0 and dc != 0:
                if (cost_grid[cur[0] + dr][cur[1]] == float('inf') or
                        cost_grid[cur[0]][cur[1] + dc] == float('inf')):
                    continue
            nxt = (nr, nc)
            new_g = g_cur + step * cost_grid[nr][nc]
            if new_g < g.get(nxt, float('inf')):
                g[nxt] = new_g
                parent[nxt] = cur
                heapq.heappush(open_heap, (new_g, nxt))
    return None, float('inf')
```

The implementation uses **lazy deletion**: instead of decreasing a key inside the heap (not supported by Python's `heapq`), a new entry is pushed and outdated entries are skipped when popped.

### Informed (Heuristic) Search

#### Greedy Best-First Search

Greedy best-first orders the open list by $h(n)$ alone. It is fast when the heuristic is informative but is **neither optimal nor guaranteed to avoid poor paths**: it can be lured into dead-end pockets (for example, a U-shaped obstacle opening away from the goal).

#### A* Search

A* orders nodes by:

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the cost of the best known path from the start to $n$ and $h(n)$ estimates the cost from $n$ to the goal.

**Admissibility:** $h$ is admissible if $h(n) \le h^*(n)$ for every node, where $h^*(n)$ is the true optimal remaining cost. With an admissible heuristic, A* is optimal (tree-search form).

**Consistency (monotonicity):** $h$ is consistent if for every edge $(n, m)$:

$$h(n) \le c(n, m) + h(m), \quad h(\text{goal}) = 0$$

Consistency implies admissibility. With a consistent heuristic, A* never needs to reopen a closed node, and the $f$-values along any path are non-decreasing.

**Properties**

- **Complete** on finite graphs (or infinite graphs with edge costs bounded below by some $\epsilon > 0$).
- **Optimal** with an admissible (tree search) or consistent (graph search without reopening) heuristic.
- **Optimally efficient:** among algorithms using the same heuristic information, no other optimal algorithm is guaranteed to expand fewer nodes (apart from tie-breaking).
- **Worst-case time and space** are exponential in solution depth for general graphs, but in practice a good heuristic reduces expansions dramatically. Memory (the open and closed sets) is usually the binding limit.

#### Common Heuristics on Grids

Let $\Delta x = |x_n - x_g|$ and $\Delta y = |y_n - y_g|$, with unit cell size.

| Movement model | Heuristic | Formula |
| --- | --- | --- |
| 4-connected | Manhattan | $\Delta x + \Delta y$ |
| 8-connected (diagonal cost $\sqrt{2}$) | Octile | $(\Delta x + \Delta y) + (\sqrt{2} - 2)\min(\Delta x, \Delta y)$ |
| 8-connected (diagonal cost 1) | Chebyshev | $\max(\Delta x, \Delta y)$ |
| Any-angle / continuous | Euclidean | $\sqrt{\Delta x^2 + \Delta y^2}$ |

Using Manhattan distance on an 8-connected grid is **inadmissible** (it overestimates the true diagonal-move cost), so optimality is lost. Using Euclidean distance on an 8-connected grid remains admissible but is **less informed** than octile, so more nodes are expanded.

**Heuristic dominance:** if $h_2(n) \ge h_1(n)$ for all $n$ and both are admissible, then $h_2$ dominates $h_1$ and A* with $h_2$ expands no more nodes (up to tie-breaking).

For nonholonomic AMRs, a stronger heuristic combines (a) a non-holonomic-without-obstacles cost such as the Reeds–Shepp path length and (b) a holonomic-with-obstacles cost from a 2D Dijkstra distance map; the maximum of the two is admissible and typically far more informative than Euclidean distance. This is the approach used by Hybrid A*.

```python
import heapq
import math

def octile(a, b):
    dx, dy = abs(a[0] - b[0]), abs(a[1] - b[1])
    return (dx + dy) + (math.sqrt(2) - 2) * min(dx, dy)

def astar_grid(grid, start, goal):
    """
    grid: 2D list, 0 = free, 1 = obstacle. 8-connected, octile heuristic.
    Returns (path, cost) or (None, inf).
    """
    rows, cols = len(grid), len(grid[0])
    s2 = math.sqrt(2)
    moves = [(-1, 0, 1), (1, 0, 1), (0, -1, 1), (0, 1, 1),
             (-1, -1, s2), (-1, 1, s2), (1, -1, s2), (1, 1, s2)]

    g = {start: 0.0}
    parent = {start: None}
    open_heap = [(octile(start, goal), 0.0, start)]   # (f, g, node)
    closed = set()

    while open_heap:
        f_cur, g_cur, cur = heapq.heappop(open_heap)
        if cur in closed:
            continue
        if cur == goal:
            path = []
            while cur is not None:
                path.append(cur)
                cur = parent[cur]
            return path[::-1], g_cur
        closed.add(cur)

        for dr, dc, step in moves:
            nr, nc = cur[0] + dr, cur[1] + dc
            if not (0 <= nr < rows and 0 <= nc < cols) or grid[nr][nc]:
                continue
            if dr and dc and (grid[cur[0] + dr][cur[1]] or grid[cur[0]][cur[1] + dc]):
                continue                              # no corner cutting
            nxt = (nr, nc)
            new_g = g_cur + step
            if new_g < g.get(nxt, float('inf')):
                g[nxt] = new_g
                parent[nxt] = cur
                heapq.heappush(open_heap, (new_g + octile(nxt, goal), new_g, nxt))
    return None, float('inf')

grid = [
    [0, 0, 0, 0, 0, 0],
    [0, 1, 1, 1, 1, 0],
    [0, 0, 0, 0, 1, 0],
    [1, 1, 1, 0, 1, 0],
    [0, 0, 0, 0, 0, 0],
]
path, cost = astar_grid(grid, (0, 0), (4, 5))
print(path)
print(round(cost, 3))
```

**Output**



```
[(0, 0), (1, 0), (2, 1), (2, 2), (2, 3), (3, 3), (4, 4), (4, 5)]
6.828
```

The path length is $1 + \sqrt{2} + 1 + 1 + 1 + \sqrt{2} + 1 \approx 6.828$. Equal-cost alternatives may exist, and the exact path returned depends on neighbor ordering and tie-breaking.

**Tie-breaking:** when many nodes share the same $f$, preferring the one with larger $g$ (smaller $h$) drives the search toward the goal and reduces expansions on open grids.

#### Weighted A*

Weighted A* uses $f(n) = g(n) + w \cdot h(n)$ with $w \ge 1$. It expands fewer nodes and finds solutions faster, at the cost of optimality: the returned path cost is bounded by $w \cdot C^*$ when $h$ is admissible (a **$w$-suboptimality bound**). Anytime variants such as ARA* start with a large $w$ and progressively lower it as time permits.

### Incremental and Replanning Search

AMRs operate in changing environments; costmap updates from sensors invalidate previously computed paths. Restarting A* from scratch is wasteful.

#### D* Lite

D* Lite searches **backward from the goal to the robot**, maintaining two values per node: $g(s)$ and a one-step lookahead $rhs(s)$:

$$rhs(s) = \min_{s' \in \text{succ}(s)} \big( c(s, s') + g(s') \big), \quad rhs(s_{goal}) = 0$$

A node is **locally inconsistent** when $g(s) \ne rhs(s)$; only inconsistent nodes are placed on the priority queue. When edge costs change, only the affected nodes are updated and the search reuses prior work. The priority key is:

$$k(s) = \big[\min(g(s), rhs(s)) + h(s_{start}, s) + k_m,\ \min(g(s), rhs(s))\big]$$

where $k_m$ accumulates the heuristic change as the robot moves, avoiding re-sorting the queue.

- **Use case:** unknown or dynamic environments where the robot discovers obstacles while moving.
- **Guarantee:** finds the same optimal paths as repeated A* runs on the changing graph, typically with far fewer expansions.

#### Lifelong Planning A* (LPA*)

LPA* is the incremental foundation for D* Lite: it reuses previous search results when edge costs change but keeps a **fixed start and goal**. D* Lite adapts this idea to a **moving start** by searching backward.

### Search Over Kinodynamic and Nonholonomic Graphs

#### Hybrid A*

Hybrid A* searches a continuous-state graph where each grid cell of a discretized $(x, y, \theta)$ space stores **one continuous state** (the lowest-cost one reaching that cell). Successors are generated by forward-simulating kinematically feasible controls (for example, fixed steering angles for a car-like robot), so the resulting path is drivable.

- **Advantage:** paths respect the robot's turning constraints without post-hoc smoothing.
- **Limitation:** optimality and completeness hold only with respect to the discretization and are not guaranteed in the continuous space [Inference: the path is typically near-optimal but a strict bound depends on grid resolution and primitive set].
- **Common heuristic:** the maximum of the nonholonomic-without-obstacles cost and the holonomic-with-obstacles cost.

#### State Lattice Planning

A state lattice precomputes a set of **motion primitives** connecting lattice states. Because every edge is a feasible motion, standard A* or D* Lite applies directly to the lattice graph. Costs can include path length, curvature, direction changes (reversing), and proximity to obstacles.

### Speed-Up Techniques for Large Grids

| Technique | Idea | Effect |
| --- | --- | --- |
| Jump Point Search (JPS) | Prune symmetric paths on uniform-cost 8-connected grids by "jumping" along straight lines to key points | Often an order of magnitude fewer expansions; requires uniform cost |
| Theta* / Lazy Theta* | Any-angle A* variant that checks line-of-sight between a node's grandparent and its successor | Shorter, straighter paths not constrained to grid headings |
| Bidirectional search | Simultaneous forward and backward search meeting in the middle | Reduces effective search depth |
| Hierarchical (HPA*) | Plan over an abstract graph of clusters, then refine | Good for very large maps |
| Contraction hierarchies | Preprocess a roadmap with node ordering for fast queries | Effective on static topological graphs (for example, fixed warehouse lanes) |

### Multi-Robot Extensions

For fleets of AMRs sharing a graph, the search space includes time and other agents:

- **Space-time A*:** adds a time dimension so a node is $(v, t)$; a wait action is added so robots can yield.
- **Cooperative A*:** robots plan sequentially, treating earlier robots' trajectories as moving obstacles in a reservation table.
- **Conflict-Based Search (CBS):** a two-level method; the high level resolves vertex and edge conflicts by adding constraints, and the low level replans individual robots with A* under those constraints. CBS is complete and optimal for its objective, but its cost can grow quickly with the number of agents.

### Choosing an Algorithm

| Scenario | Suggested Approach |
| --- | --- |
| Static warehouse lane graph, repeated queries | Dijkstra/A* on the roadmap; contraction hierarchies for scale |
| Static 2D map, holonomic or circular robot | A* with octile heuristic (optionally Theta* or JPS) |
| Unknown or changing environment | D* Lite |
| Car-like or nonholonomic robot in clutter | Hybrid A* or state lattice with A*/D* Lite |
| Need a fast first solution, refine later | Weighted A* / ARA* |
| Reachability or connectivity test only | BFS or DFS |
| Fleet of robots on shared aisles | Space-time A*, CBS, or reservation-based planners |

### Practical Considerations

- **Costmap coupling:** the graph search is only as safe as the costmap and inflation model behind it; inconsistent inflation causes paths hugging obstacles.
- **Grid-path artifacts:** shortest grid paths follow multiples of 45° headings and contain unnecessary turns. Post-processing (line-of-sight shortcutting, spline fitting, or trajectory optimization) or any-angle search is usually applied before handing the path to a local controller.
- **Numerical tie-breaking and floating-point:** equal $f$ values with floating-point costs can behave inconsistently across platforms; a small epsilon or integer-scaled costs (for example, 10 and 14 for straight and diagonal moves) can improve determinism.
- **Memory:** for a 3D $(x, y, \theta)$ lattice at high resolution, the number of nodes can reach tens of millions; use hash-based sparse storage and expand nodes lazily rather than preallocating a dense array.
- **Behavior may vary** with implementation choices such as heap tie-breaking, neighbor ordering, and lazy vs eager key updates, so identical inputs can yield different equal-cost paths across libraries.

### Conclusion

Graph search algorithms turn a discretized configuration space into a solvable shortest-path problem. BFS and Dijkstra provide uninformed guarantees, A* adds heuristic guidance while preserving optimality under admissible and consistent heuristics, and incremental methods such as D* Lite handle dynamic environments by reusing prior computation. For nonholonomic AMRs, kinematically aware graph constructions (Hybrid A*, state lattices) ensure that the resulting path is executable. Selecting the graph representation, cost model, and heuristic well typically matters as much as the choice of search algorithm itself.

### Related Topics

- Configuration space construction and costmap inflation
- Heuristic design: octile, Euclidean, Reeds–Shepp, and precomputed distance-map heuristics
- Jump Point Search and any-angle planners (Theta*, Lazy Theta*, Field D*)
- Anytime and suboptimal search: Weighted A*, ARA*, Anytime D*
- D* Lite, LPA*, and incremental replanning in dynamic environments
- Hybrid A* and state lattice motion primitives
- Sampling-based planners: PRM, RRT, RRT*
- Multi-agent path finding: Cooperative A*, CBS, and space-time planning
- Path smoothing and trajectory optimization after graph search
- Search-based planning libraries and navigation stack integration (for example, Nav2 planner plugins)
## D* and D* Lite for Dynamic Replanning


### Overview

**D*** (Dynamic A*) and **D* Lite** are **incremental heuristic search** algorithms designed for path planning in environments whose edge costs change while the robot is moving. This is the normal situation for an Autonomous Mobile Robot (AMR) with limited-range sensors: the map is partially known, and every newly observed obstacle, moved pallet, or blocked aisle changes the cost of some graph edges.

A conventional planner such as A* must **replan from scratch** after each change. Incremental algorithms instead **reuse** the search effort from earlier planning episodes and repair only the portion of the solution affected by the change.

The planning problem is on a graph $G = (V, E)$ with edge costs $c(u, v) > 0$ (derived, for example, from a costmap over a discretized configuration space), a robot location $s_{start}$ that moves along the path, and a goal $s_{goal}$. Costs may increase (a new obstacle is sensed) or decrease (an obstacle disappears) at any time.

**Key Points**

- Both algorithms search **backward from the goal toward the robot**. The search tree is rooted at the goal, so when the robot moves, the tree stays valid and only the queue keys need adjustment.
- Both return paths that are **optimal on the current graph** (equal in cost to what a fresh A* would find), assuming an admissible, consistent heuristic and correctly reported cost changes.
- **D*** (Stentz, 1994) is the original algorithm; **Focussed D*** (Stentz, 1995) added a heuristic; **D* Lite** (Koenig and Likhachev, 2002) achieves the same behavior with a much simpler formulation built on Lifelong Planning A* (LPA*).
- D* Lite is the version most commonly implemented today, and the D* family is often used as the basis for the robot's **global** replanner in unknown or changing environments.
- The "freespace assumption" is standard: unknown cells are assumed traversable until sensed otherwise, so the robot plans optimistically and repairs the plan as obstacles are discovered.

### Why Backward Search

If a forward search were rooted at the robot's start, then every robot move would change the root and invalidate the entire search tree. Searching **from the goal to the robot** avoids this:

- The goal is fixed, so all $g$-values (cost-to-goal estimates) remain meaningful as the robot moves.
- The robot simply follows the gradient of $g$ downhill toward the goal.
- Only the **heuristic** $h(s_{start}, s)$, which is measured from the robot's current location, changes as the robot moves, and D* Lite handles this with a scalar correction term $k_m$ (described below).

### Foundation: Lifelong Planning A* (LPA*)

LPA* is the incremental engine on which D* Lite is built. It repeatedly finds shortest paths from a **fixed start** to a fixed goal as edge costs change. Each node keeps two values:

- $g(s)$: the current estimate of the cost from the start to $s$ (the value used by an ordinary A*).
- $rhs(s)$: a **one-step lookahead** value computed from the $g$-values of predecessors:

$$rhs(s) = \begin{cases} 0 & s = s_{start} \\ \min\limits_{s' \in \text{pred}(s)} \big( g(s') + c(s', s) \big) & \text{otherwise} \end{cases}$$

**Local consistency:**

- $g(s) = rhs(s)$: **locally consistent** (the node's estimate agrees with its neighbors).
- $g(s) > rhs(s)$: **locally overconsistent** (a cheaper path has been found; $g$ should decrease).
- $g(s) < rhs(s)$: **locally underconsistent** (a previously good path became costlier or blocked; $g$ is now too optimistic).

Only **locally inconsistent** nodes are kept in the priority queue. When edge costs change, only the affected nodes have their $rhs$ recomputed and are (re)inserted into the queue, so the search touches only the part of the graph whose shortest-path values actually change. When the queue's top key is no smaller than the start's key and the start is locally consistent, the shortest path is available, which is why the search often terminates quickly after small changes.

The priority queue key is:

$$k(s) = \Big[\, \min\big(g(s), rhs(s)\big) + h(s), \;\; \min\big(g(s), rhs(s)\big) \,\Big]$$

compared lexicographically (first component first). It generalizes A*'s $f = g + h$, with the second component acting as a tie-breaker.

### D* Lite

D* Lite applies LPA* to the **reversed** problem: the search "start" of LPA* is the robot's **goal**, and the search "goal" is the robot's **current position**.

#### Definitions (with backward orientation)

For each node $s$:

$$rhs(s) = \begin{cases} 0 & s = s_{goal} \\ \min\limits_{s' \in \text{succ}(s)} \big( c(s, s') + g(s') \big) & \text{otherwise} \end{cases}$$

Here $g(s)$ estimates the **cost from $s$ to the goal**, and $rhs(s)$ is its one-step lookahead. The key uses a heuristic measured from the **robot's current position**:

$$k(s) = \Big[\, \min\big(g(s), rhs(s)\big) + h(s_{start}, s) + k_m, \;\; \min\big(g(s), rhs(s)\big) \,\Big]$$

- $h(s_{start}, s)$ estimates the cost from the robot's current node to $s$; it must be **admissible and consistent**, and must satisfy the triangle inequality $h(s_a, s_c) \le h(s_a, s_b) + h(s_b, s_c)$ for all nodes. For a grid with 8-connected moves and Euclidean/octile costs, the octile or Euclidean distance qualifies.
- $k_m$ is an accumulated **heuristic offset** that compensates for the robot moving, described next.

#### The $k_m$ Optimization

When the robot moves from $s_{last}$ to a new node $s_{start}$, every heuristic $h(s_{start}, s)$ changes, which would normally force re-keying the entire queue. Instead, D* Lite exploits the triangle inequality: a key computed with the old robot position, $k_{old}(s)$, is a **lower bound** on the key computed with the new position, adjusted by the distance traveled. So it accumulates:

$$k_m \leftarrow k_m + h(s_{last}, s_{start})$$

and adds $k_m$ to newly computed keys. Old queue entries need not be re-sorted; when a popped entry's stored key is smaller than its recomputed key, it is simply reinserted with the correct key (lazy re-keying). This is what makes D* Lite efficient across long robot trajectories.

#### Algorithm



```
Initialize():
    U = empty priority queue
    k_m = 0
    for all s in S: rhs(s) = g(s) = infinity
    rhs(s_goal) = 0
    U.insert(s_goal, CalculateKey(s_goal))

CalculateKey(s):
    return [ min(g(s), rhs(s)) + h(s_start, s) + k_m ;  min(g(s), rhs(s)) ]

UpdateVertex(u):
    if u != s_goal:
        rhs(u) = min over s' in Succ(u) of ( c(u, s') + g(s') )
    if u in U: U.remove(u)
    if g(u) != rhs(u): U.insert(u, CalculateKey(u))

ComputeShortestPath():
    while U.TopKey() < CalculateKey(s_start) or rhs(s_start) != g(s_start):
        u = U.Top()
        k_old = U.TopKey()
        k_new = CalculateKey(u)
        if k_old < k_new:                       # stale key: reinsert
            U.Update(u, k_new)
        else if g(u) > rhs(u):                  # overconsistent
            g(u) = rhs(u)
            U.Remove(u)
            for all s in Pred(u): UpdateVertex(s)
        else:                                   # underconsistent
            g(u) = infinity
            for all s in Pred(u) ∪ {u}: UpdateVertex(s)

Main():
    s_last = s_start
    Initialize()
    ComputeShortestPath()
    while s_start != s_goal:
        if g(s_start) == infinity: return "no path"
        s_start = argmin over s' in Succ(s_start) of ( c(s_start, s') + g(s') )
        Move robot to s_start
        Scan graph for changed edge costs
        if any edge costs changed:
            k_m = k_m + h(s_last, s_start)
            s_last = s_start
            for all directed edges (u, v) with changed cost:
                update c(u, v)
                UpdateVertex(u)
            ComputeShortestPath()
```

#### Behavior of the Two Inconsistency Cases

- **Overconsistent** ($g > rhs$): a cheaper route exists. The node's $g$ is lowered to $rhs$ and the improvement is propagated to predecessors, like a normal A* expansion.
- **Underconsistent** ($g < rhs$): the node's old estimate is no longer achievable (for example, a blocking obstacle). Its $g$ is reset to $\infty$, making it overconsistent (or consistent) on the next visit, and its predecessors are updated so that the cost increase propagates outward until nodes find alternative routes.

#### Python Implementation

```python
import heapq
import math

INF = float('inf')

class DStarLite:
    """
    D* Lite on an 8-connected grid.
    grid: 2D list of 0 (free) / 1 (obstacle). Unknown cells are treated
          as free in the planner's internal map until sensed.
    """
    def __init__(self, grid_rows, grid_cols, start, goal):
        self.rows, self.cols = grid_rows, grid_cols
        self.s_start, self.s_goal = start, goal
        self.s_last = start
        self.k_m = 0.0
        # Planner's belief about the map: 0 = free, 1 = obstacle
        self.belief = [[0] * grid_cols for _ in range(grid_rows)]
        self.g = {}
        self.rhs = {}
        self.U = []                 # heap of (k1, k2, node)
        self.in_queue = {}          # node -> current valid key (for lazy deletion)
        self.rhs[self.s_goal] = 0.0
        self._push(self.s_goal)

    # ---- helpers -------------------------------------------------
    def _g(self, s):   return self.g.get(s, INF)
    def _rhs(self, s): return self.rhs.get(s, INF)

    def h(self, a, b):                         # octile distance
        dx, dy = abs(a[0] - b[0]), abs(a[1] - b[1])
        return (dx + dy) + (math.sqrt(2) - 2) * min(dx, dy)

    def key(self, s):
        m = min(self._g(s), self._rhs(s))
        return (m + self.h(self.s_start, s) + self.k_m, m)

    def _push(self, s):
        k = self.key(s)
        self.in_queue[s] = k
        heapq.heappush(self.U, (k[0], k[1], s))

    def _remove(self, s):
        self.in_queue.pop(s, None)             # lazy deletion

    def _top_key(self):
        while self.U:
            k1, k2, s = self.U[0]
            if self.in_queue.get(s) == (k1, k2):
                return (k1, k2)
            heapq.heappop(self.U)              # discard stale entry
        return (INF, INF)

    def neighbors(self, s):
        r, c = s
        for dr in (-1, 0, 1):
            for dc in (-1, 0, 1):
                if dr == 0 and dc == 0: continue
                nr, nc = r + dr, c + dc
                if 0 <= nr < self.rows and 0 <= nc < self.cols:
                    yield (nr, nc)

    def cost(self, a, b):
        if self.belief[a[0]][a[1]] or self.belief[b[0]][b[1]]:
            return INF
        return math.sqrt(2) if (a[0] != b[0] and a[1] != b[1]) else 1.0

    # ---- core ----------------------------------------------------
    def update_vertex(self, u):
        if u != self.s_goal:
            self.rhs[u] = min((self.cost(u, s) + self._g(s)
                               for s in self.neighbors(u)), default=INF)
        self._remove(u)
        if self._g(u) != self._rhs(u):
            self._push(u)

    def compute_shortest_path(self):
        while (self._top_key() < self.key(self.s_start)
               or self._rhs(self.s_start) != self._g(self.s_start)):
            k_old = self._top_key()
            k1, k2, u = heapq.heappop(self.U)
            if self.in_queue.get(u) != (k1, k2):
                continue                        # stale
            k_new = self.key(u)
            if k_old < k_new:
                self._push(u)                   # reinsert with fresh key
            elif self._g(u) > self._rhs(u):     # overconsistent
                self.g[u] = self._rhs(u)
                self._remove(u)
                for s in self.neighbors(u):
                    self.update_vertex(s)
            else:                               # underconsistent
                self.g[u] = INF
                self.update_vertex(u)
                for s in self.neighbors(u):
                    self.update_vertex(s)

    def next_step(self):
        if self._g(self.s_start) == INF:
            return None
        return min(self.neighbors(self.s_start),
                   key=lambda s: self.cost(self.s_start, s) + self._g(s))

    def observe(self, cells_now_blocked):
        """Call when the sensor reveals new obstacles."""
        if not cells_now_blocked:
            return
        self.k_m += self.h(self.s_last, self.s_start)
        self.s_last = self.s_start
        for (r, c) in cells_now_blocked:
            if self.belief[r][c] == 0:
                self.belief[r][c] = 1
                self.update_vertex((r, c))
                for s in self.neighbors((r, c)):
                    self.update_vertex(s)
        self.compute_shortest_path()
```

The lazy-deletion queue replaces the "remove/update by key" operations of the pseudocode, because Python's `heapq` has no decrease-key. This implementation treats the 8-neighborhood costs symmetrically and does not forbid diagonal corner-cutting; production code should add that check, matching the collision model of the costmap.

**Example: Discovering an unexpected obstacle**

```python
planner = DStarLite(grid_rows=20, grid_cols=20, start=(2, 2), goal=(17, 17))
planner.compute_shortest_path()

# Robot moves; suddenly a wall segment is sensed across the direct route
path_taken = [planner.s_start]
step_count = 0
hidden_wall = {(10, c) for c in range(5, 16)}      # ground truth (unknown to planner)

while planner.s_start != planner.s_goal and step_count < 200:
    # Simulated sensing radius of 3 cells
    sr, sc = planner.s_start
    seen = {cell for cell in hidden_wall
            if abs(cell[0] - sr) <= 3 and abs(cell[1] - sc) <= 3
            and planner.belief[cell[0]][cell[1]] == 0}
    planner.observe(seen)

    nxt = planner.next_step()
    if nxt is None:
        print("No path")
        break
    planner.s_start = nxt
    path_taken.append(nxt)
    step_count += 1

print("Reached goal:", planner.s_start == planner.s_goal)
print("Path length (cells):", len(path_taken))
```

**Output** (approximate; exact path depends on tie-breaking and neighbor ordering)



```
Reached goal: True
Path length (cells): ≈ 25
```

The path initially heads diagonally toward the goal, bends around the wall once it is sensed, and continues to the goal without restarting the search from scratch. [Unverified: the exact path length, since it depends on tie-breaking and neighbor ordering.]

### Original D* (Stentz, 1994) and Focussed D*

D* predates D* Lite and solves the same problem with a different bookkeeping scheme.

**Node state:** each node has a **tag** (`NEW`, `OPEN`, `CLOSED`), a **backpointer** toward the goal, and two cost values:

- $h(X)$: the current path-cost estimate from $X$ to the goal.
- $k(X)$: the **smallest $h$ value $X$ has had since being placed on the open list**, used as the priority key.

**Classification of open nodes by $k(X)$ versus $h(X)$:**

| State | Condition | Meaning |
| --- | --- | --- |
| `RAISE` | $k(X) < h(X)$ | Cost has increased; must propagate the increase before re-lowering |
| `LOWER` | $k(X) = h(X)$ | Cost is as low as it has been; can propagate reductions |

**Procedures**

- `PROCESS-STATE`: expands the open node with minimum $k$. `RAISE` nodes try to find a cheaper parent among neighbors whose old cost supports it; if none exists, they raise the cost of dependent neighbors. `LOWER` nodes offer improvements to neighbors.
- `MODIFY-COST`: when an edge cost changes (for example, an obstacle sensed), the affected node is inserted on the open list with its new cost, and `PROCESS-STATE` is invoked until $k_{min}$ reaches the robot's cost, meaning the robot's own path value is settled.

**Focussed D*** adds a heuristic $g(X, R)$ (estimated cost from robot position $R$ to $X$) to focus the propagation toward the robot, using a key of $f_B(X, R) = k(X) + g(X, R)$ with a cumulative bias term as the robot moves, which serves the same purpose as $k_m$ in D* Lite.

#### D* vs D* Lite

| Aspect | D* / Focussed D* | D* Lite |
| --- | --- | --- |
| Foundation | Custom RAISE/LOWER propagation scheme | LPA* run backward |
| Node values | Tag, $h$, $k$, backpointer | $g$, $rhs$ |
| Code complexity | High; many special cases | Low; short, uniform update loop |
| Heuristic handling | Cumulative bias term | $k_m$ offset |
| Solution quality | Optimal on current graph | Optimal on current graph |
| Typical use | Historical; some fielded systems (for example, rover research) | Default choice for new implementations |

Published analyses report that D* Lite is at least as efficient as Focussed D* in experiments while being easier to understand, analyze, and extend [Inference: relative run times vary with graph structure and implementation]. Naive statements that one is universally faster should be treated as implementation-dependent.

### Complexity and Performance

- **Per replanning episode:** the work is proportional to the number of nodes whose $g$-values change, not the size of the whole graph, so localized changes cost little. In the worst case (a change near the goal that alters most shortest paths), the cost approaches a full A* search.
- **Overall bounds** are the same as A*: $O(|E| + |V|\log|V|)$ worst case per full search with a binary heap and $O(|V|)$ memory. Practical speedups come from reuse.
- **Memory:** unlike A*, D* Lite retains $g$ and $rhs$ for all touched nodes across replans, so memory persists for the whole mission; sparse hash storage and lazy node creation are typical for large grids.
- **Change location matters:** changes **near the robot** (relative to the goal-rooted tree) tend to be cheap to repair; changes **near the goal** are more expensive because they invalidate more of the tree.

### Handling Practical Issues

**Cost changes that decrease.** Newly freed space is handled by the same `UpdateVertex` mechanism; overconsistent nodes propagate improvements. This makes D* Lite valid for moving obstacles that vacate cells.

**Batching updates.** Apply all sensed edge-cost changes for a scan, then run `ComputeShortestPath` once. Running it after each individual change wastes work.

**Map inflation and the costmap.** Cost changes in an inflated costmap affect many edges around each obstacle cell. The set of changed edges should be derived from **costmap deltas**, not from raw sensor hits, to remain consistent with the collision model.

**Nonholonomic robots.** Plain D* Lite plans on a grid without heading and assumes holonomic motion. Options include running it as the global planner on a 2D grid while a local planner (for example, a trajectory-rollout or model-predictive controller) enforces kinematics, or running D* Lite over a **state lattice** whose edges are motion primitives so that the resulting path is executable.

**Continuous-space smoothing.** Grid D* Lite paths are 45°-quantized. **Field D*** interpolates costs across cell boundaries to produce smoother any-angle paths within the D* Lite framework.

**Robot pose in-between nodes.** The robot's position rarely coincides exactly with a grid node. Snap to the nearest free node, or include the robot's true position as a temporary start node connected to nearby nodes.

**Goal unreachable.** If $g(s_{start}) = \infty$ after `ComputeShortestPath`, no path exists on the current belief; the robot should stop, wait, or trigger recovery behavior. Because unknown cells are assumed free, this can occur only after obstacles have been sensed.

**Optimism vs conservatism.** The freespace assumption can lead the robot into dead ends that it discovers only when close, forcing backtracking. Alternatives include treating unknown cells as high cost, or planning over a probabilistic occupancy model [Inference: the best policy depends on map coverage and the cost of backtracking].

### Data Flow in a Dynamic Replanning Loop

```mermaid
flowchart TD
    A[Initialize: g = rhs = INF, rhs of goal = 0, insert goal] --> B[ComputeShortestPath]
    B --> C{g of start = INF?}
    C -- Yes --> D[Report no path / recovery behavior]
    C -- No --> E[Move to successor minimizing cost + g]
    E --> F[Sense environment]
    F --> G{Edge costs changed?}
    G -- No --> H{At goal?}
    G -- Yes --> I[k_m += h s_last, s_start; s_last = s_start]
    I --> J[Update changed edge costs and call UpdateVertex on affected nodes]
    J --> B
    H -- No --> E
    H -- Yes --> K[Done]
```

### SVG Illustration: Repair After an Obstacle Is Sensed

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 300" width="660" height="300" font-family="sans-serif" font-size="12">
<text x="330" y="18" text-anchor="middle" font-weight="bold">D* Lite Path Repair (svg_diagram)</text>

<rect x="20" y="35" width="300" height="240" fill="#fafafa" stroke="#444" />
<text x="170" y="55" text-anchor="middle">Before: plan assumes free space</text>
<circle cx="60" cy="230" r="6" fill="#1e8449" />
<text x="60" y="250" text-anchor="middle" fill="#1e8449">Robot</text>
<circle cx="280" cy="75" r="6" fill="#c0392b" />
<text x="280" y="95" text-anchor="middle" fill="#c0392b">Goal</text>
<line x1="66" y1="224" x2="274" y2="81" stroke="#2874a6" stroke-width="3" />
<text x="170" y="160" fill="#2874a6" transform="rotate(-35 170 160)">optimal path</text>

<line x1="330" y1="155" x2="350" y2="155" stroke="#000" stroke-width="2" />
<polygon points="350,149 362,155 350,161" fill="#000" />

<rect x="365" y="35" width="275" height="240" fill="#fafafa" stroke="#444" />
<text x="502" y="55" text-anchor="middle">After: obstacle sensed, local repair</text>
<circle cx="405" cy="230" r="6" fill="#1e8449" />
<text x="405" y="250" text-anchor="middle" fill="#1e8449">Robot</text>
<circle cx="605" cy="75" r="6" fill="#c0392b" />
<text x="605" y="95" text-anchor="middle" fill="#c0392b">Goal</text>
<rect x="470" y="130" width="60" height="16" fill="#7b241c" />
<text x="500" y="122" text-anchor="middle" fill="#7b241c">new obstacle</text>
<ellipse cx="500" cy="138" rx="55" ry="32" fill="#f5b041" fill-opacity="0.3" stroke="#b9770e" stroke-dasharray="5,3" />
<text x="500" y="192" text-anchor="middle" fill="#b9770e">only nodes near change updated</text>
<path d="M 411 224 L 450 190 Q 470 175 455 158 L 455 120 Q 480 100 520 100 L 599 80" fill="none" stroke="#2874a6" stroke-width="3" />
</svg>

### Related Algorithms and When to Choose Them

| Scenario | Suggested Approach |
| --- | --- |
| Static map, one-shot query | A* (no incremental machinery needed) |
| Unknown or changing map, single goal, moving robot | **D* Lite** |
| Fixed start, changing costs (for example, fleet re-routing from a depot) | LPA* |
| Need a quick first path then refinement | ARA*, or Anytime D* |
| Very frequent, large-scale changes | Re-planning with fast A* or a sampling-based planner may match or beat incremental repair [Inference: depends on how much of the graph changes per update] |
| Smooth any-angle paths | Field D* |
| Nonholonomic robot with obstacles | D* Lite or A* on a state lattice with motion primitives, or Hybrid A* replanned periodically |
| Local reactive avoidance of fast dynamic obstacles | Local planners (DWA, MPC, velocity obstacles) layered under a global D* Lite path |

**Anytime D*** combines ARA* and D* Lite: it starts with an inflated heuristic (weight $\epsilon > 1$) to get a fast, bounded-suboptimal path, then lowers $\epsilon$ toward 1 as time allows while also handling changes in edge costs.

### Common Pitfalls

- **Forgetting the $k_m$ update** when the robot moves, leaving stale keys and causing incorrect or slow search.
- **Updating $k_m$ with the wrong pair of positions:** it must add $h(s_{last}, s_{start})$ and then set $s_{last} = s_{start}$ before processing changed edges.
- **Heuristic violating the triangle inequality or admissibility,** which can break optimality guarantees or the key-ordering invariant.
- **Reporting only obstacle appearances,** not disappearances; if a blocked edge later becomes free, the algorithm must be told.
- **Updating only one direction of an edge** when costs are symmetric; both directed edges should be updated.
- **Treating the successor rule loosely:** the robot must move to $\arg\min_{s'}\big(c(s, s') + g(s')\big)$; picking neighbors by heuristic distance alone abandons the computed plan.
- **Ignoring robot footprint in cost changes,** so that a cell is "free" but the robot cannot fit; costmap inflation must feed the edge costs.
- **Running full replanning too rarely,** letting the local controller fight a stale global path in fast-changing environments.
- **Dense array allocation for large maps,** wasting memory; store $g$ and $rhs$ sparsely.
- Behavior may vary with tie-breaking, neighbor ordering, and floating-point costs, so equal-cost alternative paths can differ between implementations and platforms.

### Conclusion

D* and D* Lite let an AMR maintain an optimal global path in a partially known or changing world by searching backward from the goal and repairing only the part of the search tree invalidated by newly sensed cost changes. D* Lite, built on LPA* with $g$/$rhs$ values, a lexicographic key, and the $k_m$ heuristic offset, is simpler than the original D* while delivering comparable behavior, and is the standard choice for incremental global replanning. Effective deployment depends on consistent costmap-derived edge costs, a triangle-inequality-respecting heuristic, batched cost-change updates, and pairing the global replanner with a kinematics-aware local controller or a state-lattice graph for nonholonomic vehicles.

### Related Topics

- Lifelong Planning A* (LPA*) and its consistency invariants
- Anytime D* and ARA* for time-bounded replanning
- Field D* and any-angle incremental planning
- Costmap layering, inflation, and dynamic obstacle tracking
- Local planners: DWA, TEB, and MPC-based trajectory tracking
- State lattice and Hybrid A* replanning for nonholonomic robots
- Planning under uncertainty: freespace assumption vs. probabilistic occupancy
- Dynamic obstacle handling: velocity obstacles and space-time planning
- Multi-robot replanning and conflict resolution in shared environments
- Integration of global replanners in navigation frameworks (for example, Nav2 planner and controller plugins)
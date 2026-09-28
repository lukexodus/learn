## Path Planning Algorithms (RRT, A*, PRM)


### Overview

Path planning algorithms compute a collision-free sequence of configurations connecting a start state to a goal state within a robot's configuration space (C-space), accounting for obstacles, kinematic constraints, and often optimality criteria such as path length. Path planning is distinct from trajectory generation: it produces a geometric or topological path, while trajectory generation subsequently adds time-parameterization and dynamic feasibility. The three algorithm families addressed here — A*, Rapidly-exploring Random Trees (RRT), and Probabilistic Roadmaps (PRM) — represent the dominant paradigms: graph-search, single-query sampling, and multi-query sampling, respectively.

**Key Points**

- All three methods operate over an abstraction of the robot's configuration space, not necessarily the physical workspace directly.
- Algorithm choice depends on: dimensionality of C-space, whether the environment is static or changes between queries, whether completeness/optimality guarantees are required, and real-time constraints.
- Collision checking is typically the dominant computational cost in all three families; algorithmic differences are largely strategies for minimizing the number of collision checks needed to find a valid path.

### Configuration Space (C-space) Foundations

The configuration space is the set of all possible configurations $\mathbf{q}$ of a robot, with dimensionality equal to the robot's DOF. Obstacles in the physical workspace are mapped into corresponding **C-space obstacles** — regions of $\mathbf{q}$ that would cause the robot to collide. Path planning is then reduced to finding a continuous curve through C-space that avoids all C-obstacle regions, connecting $\mathbf{q}_{start}$ to $\mathbf{q}_{goal}$.

**Key Points**

- For simple robots (e.g., a point robot or a disc), C-space obstacles correspond closely to workspace obstacles, possibly grown ("Minkowski-summed") by the robot's radius.
- For articulated manipulators, C-space obstacles are complex, non-convex, high-dimensional regions with no simple closed form, which is precisely why sampling-based methods (RRT, PRM) that avoid explicitly representing C-obstacles are preferred over explicit geometric methods in higher dimensions.

### A* Search

A* is a graph-search algorithm operating on an explicit or implicitly-defined discretized graph (e.g., a grid, lattice, or visibility graph) representing the configuration space. It extends Dijkstra's algorithm by incorporating a heuristic to guide the search toward the goal, improving efficiency while preserving optimality guarantees under certain conditions.

**Algorithm**

A* maintains a priority queue of nodes ordered by:

$$f(n) = g(n) + h(n)$$

- $g(n)$: the actual cost of the path from start to node $n$ found so far.
- $h(n)$: a heuristic estimate of the cost from $n$ to the goal.
- $f(n)$: the estimated total cost of a path through $n$.

At each iteration, the node with the lowest $f(n)$ is expanded (its neighbors are examined and added/updated in the queue), until the goal node is expanded or the queue is exhausted.

```python
import heapq

def a_star(start, goal, neighbors_fn, cost_fn, heuristic_fn):
    open_set = [(heuristic_fn(start, goal), start)]
    g_score = {start: 0}
    came_from = {}

    while open_set:
        _, current = heapq.heappop(open_set)
        if current == goal:
            return reconstruct_path(came_from, current)

        for neighbor in neighbors_fn(current):
            tentative_g = g_score[current] + cost_fn(current, neighbor)
            if neighbor not in g_score or tentative_g < g_score[neighbor]:
                g_score[neighbor] = tentative_g
                f = tentative_g + heuristic_fn(neighbor, goal)
                heapq.heappush(open_set, (f, neighbor))
                came_from[neighbor] = current

    return None  # no path found

def reconstruct_path(came_from, current):
    path = [current]
    while current in came_from:
        current = came_from[current]
        path.append(current)
    return path[::-1]
```

**Key Points**

- **Admissibility**: if $h(n)$ never overestimates the true remaining cost (e.g., Euclidean distance for a grid with Euclidean edge costs), A* is guaranteed to find the optimal path.
- **Consistency** (monotonicity): a stronger condition ($h(n) \leq \text{cost}(n, n') + h(n')$ for all neighbors $n'$) guarantees that once a node is expanded, its $g$-value is final, allowing an efficient closed-list implementation.
- Common heuristics: Euclidean distance, Manhattan distance (for 4-connected grids), octile distance (for 8-connected grids), or problem-specific admissible estimates.
- **Complexity**: worst-case time and space complexity is exponential in path length for a poor heuristic, though a good heuristic dramatically reduces the effective branching factor explored in practice.
- A* requires an explicit or efficiently-enumerable discretization of C-space; it does not scale well to continuous, high-dimensional configuration spaces directly, which motivates sampling-based alternatives for manipulators with many DOF.

**Variants**

- **Weighted A*** — scales the heuristic ($f = g + \epsilon h$, $\epsilon > 1$) to search faster at the cost of a bounded suboptimality guarantee.
- **D*/D* Lite** — incremental replanning variants that efficiently repair a previous solution when the graph or costs change, avoiding a full re-search — commonly used in mobile robot navigation with partially known or dynamic environments.
- **Hybrid A*** — extends A* to continuous state with vehicle kinematic constraints (used extensively in autonomous vehicle path planning), expanding nodes using short kinematically-feasible motion primitives rather than fixed grid steps.

### Rapidly-Exploring Random Trees (RRT)

RRT is a sampling-based, single-query planning algorithm that incrementally builds a tree rooted at the start configuration, biased to rapidly explore unexplored regions of C-space, particularly effective in high-dimensional spaces where explicit discretization (as in A*) is impractical.

**Algorithm**

1. Initialize a tree $T$ containing only $\mathbf{q}_{start}$.
2. Repeat until goal is reached or iteration limit:

   a. Sample a random configuration $\mathbf{q}_{rand}$ (with some probability, sample $\mathbf{q}_{goal}$ directly — "goal biasing").

   b. Find the nearest node $\mathbf{q}_{near}$ in $T$ to $\mathbf{q}_{rand}$.

   c. Extend from $\mathbf{q}_{near}$ toward $\mathbf{q}_{rand}$ by a fixed step size $\delta$, producing $\mathbf{q}_{new}$.

   d. If the edge from $\mathbf{q}_{near}$ to $\mathbf{q}_{new}$ is collision-free, add $\mathbf{q}_{new}$ to $T$.
3. If $\mathbf{q}_{new}$ is within a threshold of $\mathbf{q}_{goal}$, connect and terminate.

```python
def rrt(q_start, q_goal, sample_fn, nearest_fn, steer_fn, collision_free_fn,
        goal_threshold, max_iters=5000, goal_bias=0.05):
    tree = {q_start: None}  # node -> parent

    for _ in range(max_iters):
        q_rand = q_goal if np.random.rand() < goal_bias else sample_fn()
        q_near = nearest_fn(tree, q_rand)
        q_new = steer_fn(q_near, q_rand)

        if collision_free_fn(q_near, q_new):
            tree[q_new] = q_near
            if distance(q_new, q_goal) < goal_threshold:
                tree[q_goal] = q_new
                return extract_path(tree, q_goal)

    return None
```

**Key Points**

- **Probabilistic completeness**: RRT is guaranteed to find a solution if one exists, given infinite samples/time, but provides no bound on how long that may take.
- **Not optimal**: the basic RRT algorithm produces a feasible but generally jagged, non-optimal path; post-processing (e.g., shortcutting/smoothing) is typically applied.
- The tree's rapid, space-filling exploration behavior arises from the Voronoi-bias effect of nearest-neighbor selection: nodes in sparsely-explored regions have larger Voronoi cells and are thus more likely to be selected as $\mathbf{q}_{near}$, naturally biasing growth toward unexplored space.
- Well suited to high-dimensional C-spaces (e.g., 7+ DOF manipulators) and non-holonomic or kinodynamic constraints, since the steering function can be replaced with a kinematically/dynamically feasible local planner.

**RRT*: Asymptotically Optimal Variant**

RRT* modifies the basic algorithm to converge toward the optimal path as the number of samples approaches infinity, while retaining probabilistic completeness:

1. After finding $\mathbf{q}_{new}$, instead of connecting only to $\mathbf{q}_{near}$, search a neighborhood of nearby nodes within radius $r$ and connect to whichever minimizes the total path cost to $\mathbf{q}_{new}$ ("choose parent" step).
2. **Rewire**: for each nearby node, check if routing it through $\mathbf{q}_{new}$ would reduce its cost; if so, rewire the tree accordingly.

$$r_n = \gamma \left( \frac{\log n}{n} \right)^{1/d}$$

where $n$ is the number of nodes, $d$ is the dimensionality of C-space, and $\gamma$ is a planning-problem-specific constant — the neighborhood radius shrinks as the tree grows denser, balancing exploration cost against optimality convergence.

**Key Points**

- [Unverified] The practical convergence rate of RRT* to the optimal solution is highly dependent on problem geometry, dimensionality, and the chosen constant $\gamma$; formal asymptotic guarantees do not translate to a fixed number of iterations for near-optimality in a specific application.
- **RRT-Connect**: a bidirectional variant growing two trees (from start and goal simultaneously) that alternately extend toward each other, often substantially faster in practice for single-query problems without requiring optimality.
- **Informed RRT***: after an initial solution is found, restricts sampling to an ellipsoidal subregion of C-space that could possibly improve the current best solution, accelerating convergence.

```mermaid
flowchart TD
    A[Start: Tree = start_node] --> B[Sample random config q_rand]
    B --> C[Find nearest tree node q_near]
    C --> D[Steer toward q_rand -> q_new]
    D --> E{Collision-free?}
    E -- No --> B
    E -- Yes --> F[Add q_new to tree]
    F --> G{RRT*: rewire<br/>nearby nodes?}
    G --> H{Within goal threshold?}
    H -- No --> B
    H -- Yes --> I[Path found]
```

### Probabilistic Roadmaps (PRM)

PRM is a sampling-based, **multi-query** planning algorithm: it invests upfront cost to build a reusable roadmap (graph) of the free configuration space, which can then be queried repeatedly for different start/goal pairs without rebuilding — advantageous when many planning queries occur in the same static environment.

**Algorithm (Learning Phase)**

1. Sample $N$ random collision-free configurations in C-space ("milestones").
2. For each milestone, attempt to connect it to its $k$ nearest neighbors (or all neighbors within radius $r$) using a local planner (typically straight-line interpolation with collision checking along the segment).
3. Add successful connections as edges, forming a roadmap graph $G$.

**Query Phase**

1. Connect $\mathbf{q}_{start}$ and $\mathbf{q}_{goal}$ to the existing roadmap (via the same local planner / nearest-neighbor connection strategy).
2. Run a graph search (typically Dijkstra's or A*) over the roadmap to find the shortest path between the connected start and goal nodes.

```python
def prm_build(sample_fn, collision_free_fn, local_planner_fn, n_samples=1000, k_neighbors=10):
    milestones = [sample_fn() for _ in range(n_samples) if collision_free_fn(sample_fn())]
    graph = {m: [] for m in milestones}

    for m in milestones:
        neighbors = k_nearest(milestones, m, k_neighbors)
        for n in neighbors:
            if local_planner_fn(m, n):  # collision-free straight-line check
                graph[m].append(n)
                graph[n].append(m)

    return graph

def prm_query(graph, q_start, q_goal, local_planner_fn, a_star_fn):
    connect_to_roadmap(graph, q_start, local_planner_fn)
    connect_to_roadmap(graph, q_goal, local_planner_fn)
    return a_star_fn(graph, q_start, q_goal)
```

**Key Points**

- **Probabilistically complete**: as $N \to \infty$, the roadmap's connectivity approaches the true connectivity of the free C-space, guaranteeing a solution will be found if one exists.
- Well suited to **static environments with multiple queries** (e.g., a factory cell where the robot repeatedly moves between many fixed task poses) since roadmap construction cost is amortized across queries.
- Poorly suited to environments with obstacles that change between queries, since the roadmap must be rebuilt or extensively repaired ("Lazy PRM" and related variants address this partially by deferring collision checking).
- **Narrow passage problem**: PRM (in its basic uniform-sampling form) struggles to sample enough milestones within narrow free-space corridors, since uniform random sampling has low probability of landing inside a thin passage — specialized sampling strategies (e.g., Gaussian sampling, bridge-test sampling) were developed specifically to address this weakness.

**Variants**

- **Lazy PRM** — defers collision checking on edges until they are actually needed by a query's shortest path, reducing upfront construction cost.
- **Visibility PRM** — selectively retains only milestones that add meaningful connectivity/visibility coverage, producing sparser, more efficient roadmaps than uniform sampling.

### Comparative Summary

| Property | A* | RRT / RRT* | PRM |
| --- | --- | --- | --- |
| Space representation | Explicit discretized graph | Implicit, sampled tree | Implicit, sampled graph |
| Query type | Single-query | Single-query | Multi-query (reusable) |
| Optimality | Optimal (with admissible $h$) | RRT: no; RRT*: asymptotically optimal | Optimal over the roadmap (not full C-space) |
| Completeness | Complete (on the discretized graph) | Probabilistically complete | Probabilistically complete |
| High-DOF scalability | Poor (curse of dimensionality) | Good | Good |
| Best suited for | Low-dim, grid-like spaces (mobile robot 2D/2.5D nav) | High-DOF manipulators, single complex query | High-DOF, repeated queries in static environment |

```mermaid
graph TD
    A[Path Planning Problem] --> B{Environment Static +<br/>Many Queries?}
    B -- Yes --> C[PRM]
    B -- No, Single Query --> D{Low-Dimensional +<br/>Need Optimal Path?}
    D -- Yes --> E[A* / Weighted A*]
    D -- No, High-DOF --> F{Need Asymptotic Optimality?}
    F -- Yes --> G[RRT*]
    F -- No, Speed Priority --> H[RRT-Connect]
```

### Post-Processing: Path Smoothing

Both RRT and PRM typically produce paths with unnecessary detours or jagged segments (since they are built from discrete sampled steps), so a smoothing/shortcutting post-processing step is standard practice:

- **Shortcutting**: repeatedly pick two random points along the path and check if a direct straight-line connection between them is collision-free; if so, replace the intervening path segment with the direct connection.
- **Spline fitting**: fit a smooth curve (e.g., cubic spline) through the waypoints for use as input to trajectory generation, subject to re-verifying collision-freeness of the smoothed curve.

**Key Points**

- Smoothing is a separate step from optimality: RRT* addresses asymptotic path-cost optimality during tree construction, while shortcutting is a cheap heuristic post-process typically applied regardless of which planner produced the raw path.
- [Inference] In practice, many real-time systems use a fast, non-optimal planner (e.g., RRT-Connect) followed by aggressive shortcutting, rather than waiting for a slower asymptotically-optimal planner like RRT* to converge, because the shortcutting step often recovers much of the path-quality gap at far lower computational cost — though the resulting path quality tradeoff is application-specific.

### Practical Applications

**Key Points**

- **Mobile robot 2D/2.5D navigation** (warehouse robots, AGVs): commonly uses A* or D* Lite over an occupancy grid, since the C-space is low-dimensional and optimal, replannable paths are valuable in semi-dynamic environments.
- **Manipulator arm motion planning** (6–7+ DOF): RRT-Connect or RRT* is standard, since explicit grid discretization of a 7-dimensional C-space is computationally infeasible.
- **Repeated bin-picking / pick-and-place cells**: PRM is well suited since the environment (fixtures, bins) is largely static and many planning queries occur between a fixed set of regions.
- **Autonomous vehicle path planning**: Hybrid A* is widely used to incorporate non-holonomic vehicle kinematic constraints directly into grid-based search.

**Next Steps / Related Topics**

- Configuration space representation and collision detection algorithms
- Trajectory generation and time-parameterization of planned paths
- Kinodynamic planning (incorporating dynamics directly into the search, e.g., kinodynamic RRT)
- D* Lite and incremental replanning for dynamic environments
- Sampling strategies for narrow passages (Gaussian sampling, bridge test, medial-axis sampling)
- Optimization-based motion planning (CHOMP, TrajOpt, STOMP)
- Non-holonomic path planning (Dubins paths, Reeds-Shepp curves) for wheeled mobile robots
## Global Path Planning for Mobile Robots


### Overview

Global path planning computes a feasible, typically optimal or near-optimal route from a start configuration to a goal configuration using a known (or partially known) map of the environment, before execution begins or on a slow re-planning cycle. It answers "what route should the robot take through the world" as distinct from local planning, which answers "how should the robot move right now given what it currently senses." Global planners operate over configuration space ($C$-space), and the choice of representation — grid, graph, sampling-based tree, or continuous field — drives the algorithm family used.

### Configuration Space and Problem Formulation

The robot's configuration $q \in C$ (e.g., $(x, y, \theta)$ for a ground robot) must avoid the obstacle region $C_{obs}$, planning within free space $C_{free} = C \setminus C_{obs}$. The general objective:

$$\min_{\pi} \int_{\pi} c(q) \, ds \quad \text{s.t. } \pi(0) = q_{start}, \ \pi(1) = q_{goal}, \ \pi(s) \in C_{free} \ \forall s$$

where $\pi$ is the path and $c(q)$ a cost density (uniform for shortest-path, terrain-weighted for cost-aware planning).

### Core Method Categories

#### 1. Graph Search on Grid Decompositions

The environment is discretized into a occupancy grid, and planning reduces to shortest-path search on the resulting graph.

**Dijkstra's Algorithm** explores uniformly outward from the start, guaranteeing optimality but expanding many unnecessary nodes.

**A*** adds a heuristic $h(n)$ estimating cost-to-goal, expanding nodes by $f(n) = g(n) + h(n)$ where $g(n)$ is the known cost-from-start. With an admissible (never-overestimating) heuristic, A* is guaranteed optimal while typically expanding far fewer nodes than Dijkstra. Common heuristics: Euclidean or octile distance for 2D grids.

**Weighted A*** scales the heuristic ($f = g + \epsilon h$, $\epsilon > 1$) trading optimality for speed — bounded suboptimality of factor $\epsilon$.

**D* / D* Lite** support incremental replanning: when the map changes (newly discovered obstacles), these algorithms repair the existing search tree rather than replanning from scratch, making them standard for planning under partial map knowledge (e.g., Mars rovers, indoor robots with evolving occupancy grids).

**Jump Point Search (JPS)** is an optimization over A* on uniform-cost grids that prunes symmetric paths, dramatically reducing node expansions without sacrificing optimality — effective specifically on grid maps with uniform edge costs.

#### 2. Sampling-Based Planning

For high-dimensional or continuous $C$-space where grid discretization is intractable (manipulators, complex ground vehicles), sampling-based methods build a roadmap or tree by randomly sampling configurations and connecting feasible ones.

**Probabilistic Roadmap (PRM)**: samples random configurations, retains those in $C_{free}$, and connects nearby samples with local planner checks, forming a roadmap queried after construction — well suited to multi-query scenarios (static map, many start/goal pairs).

**Rapidly-exploring Random Tree (RRT)**: incrementally grows a tree from the start by sampling random configurations and extending toward them, biasing exploration toward unexplored space. Single-query, probabilistically complete but not optimal.

**RRT***: augments RRT with a rewiring step — after adding a new node, nearby nodes are reconnected if a lower-cost path through the new node exists — giving asymptotic optimality (converges to the optimal path as samples $\to \infty$), at higher per-iteration cost than plain RRT.

**Informed RRT***: after an initial solution is found, restricts sampling to a prolate hyperspheroid subset of $C$-space (the set that could possibly improve on the current solution cost), substantially accelerating convergence to optimal or near-optimal paths.

**Bidirectional variants (RRT-Connect)**: grow trees simultaneously from both start and goal, connecting when they meet — often significantly faster for single-query planning in cluttered spaces, though RRT-Connect itself does not guarantee optimality.

#### 3. Potential-Field and Wavefront Methods

**Wavefront (Brushfire) Propagation**: performs a breadth-first-style flood fill from the goal across the free-space grid, assigning each cell a distance-to-goal value; the robot then follows the descending gradient. Related to Dijkstra but framed as a field rather than explicit graph search, and naturally supports gradient-following control.

**Navigation Functions**: analytically constructed potential fields guaranteed free of local minima for certain workspace topologies (e.g., star-shaped or sphere-world obstacles), addressing the local-minima weakness of naive artificial potential fields at the cost of requiring specific geometric assumptions about obstacle shapes.

#### 4. Optimization and Hybrid Approaches

**Hybrid A***: extends A* search to continuous state space with kinodynamic constraints, using motion primitives (arcs consistent with the vehicle's turning radius) as edges rather than grid-aligned moves — standard in car-like/Ackermann-steered autonomous vehicle planning (e.g., parking, tight maneuvering) since it produces paths that are directly drivable without post-processing smoothing.

**Lattice Planners (State Lattice)**: precompute a discrete set of dynamically feasible motion primitives connecting lattice states, then search the resulting graph with A*/Dijkstra — combining grid-search efficiency with kinodynamic feasibility, common in structured environments like autonomous driving on road networks.

**Mixed sampling + optimization pipelines**: a common production pattern is a sampling-based or grid planner producing a coarse feasible path, followed by trajectory optimization (see trajectory optimization methods) for smoothing and dynamic feasibility refinement.

### Comparative Table

| Method | C-Space Suitability | Optimality | Replanning Efficiency | Typical Use |
| --- | --- | --- | --- | --- |
| Dijkstra | Low-dim grid | Optimal | Poor (full resolve) | Small/simple maps |
| A* | Low-dim grid | Optimal (admissible h) | Poor (full resolve) | Grid-based 2D/3D navigation |
| D* Lite | Low-dim grid | Optimal | Excellent (incremental) | Partially known/dynamic maps |
| PRM | Multi-query, static | Asymptotically optimal (PRM*) | N/A (roadmap reused) | Manipulators, multi-query tasks |
| RRT | High-dim, single-query | Not optimal | Poor | Fast feasibility in complex spaces |
| RRT* | High-dim, single-query | Asymptotically optimal | Poor (typically replans) | High-DOF planning with quality needs |
| Hybrid A* | Continuous, kinodynamic | Near-optimal | Moderate | Car-like vehicles, parking |
| State Lattice | Structured, kinodynamic | Optimal over primitive set | Moderate | Autonomous driving on road graphs |

### Heuristic Design and Admissibility

An admissible heuristic never overestimates true cost-to-goal, which is required for A* optimality. Common choices and their properties:

- **Euclidean distance**: admissible for any grid connectivity, but loose (underestimates significantly) on 4-connected grids, leading to more expansions.
- **Octile/Chebyshev distance**: tighter for 8-connected grids with diagonal moves, reducing expansions versus Euclidean.
- **Consistent heuristics** (satisfying the triangle inequality $h(n) \leq c(n, n') + h(n')$) additionally guarantee A* never needs to re-expand a closed node, improving practical efficiency.

### Illustration: Global Planning Method Selection (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320">
\<style\>
.box { fill: #fbf3ee; stroke: #9c4221; stroke-width: 2; }
.txt { font-family: Arial, sans-serif; font-size: 13px; fill: #1a202c; }
.title { font-family: Arial, sans-serif; font-size: 14px; font-weight: bold; fill: #1a202c; }
.arrow { stroke: #9c4221; stroke-width: 2; marker-end: url(#ah3); fill: none; }
\</style\>
<text x="260" y="20" class="title">Global Planning Method Map (svg_diagram)</text>
<rect x="360" y="50" width="180" height="50" class="box" />
<text x="375" y="80" class="txt">C-space Dimensionality?</text>
<rect x="80" y="140" width="180" height="50" class="box" />
<text x="95" y="170" class="txt">Low-dim, grid-friendly</text>
<rect x="640" y="140" width="180" height="50" class="box" />
<text x="655" y="170" class="txt">High-dim / kinodynamic</text>
<rect x="20" y="230" width="150" height="50" class="box" />
<text x="35" y="260" class="txt">Map static?</text>
<rect x="220" y="230" width="150" height="50" class="box" />
<text x="235" y="260" class="txt">Map dynamic?</text>
<rect x="580" y="230" width="150" height="50" class="box" />
<text x="595" y="255" class="txt">Multi-query?</text>
<rect x="760" y="230" width="140" height="50" class="box" />
<text x="770" y="255" class="txt">Vehicle-like</text>
<text x="770" y="270" class="txt">constraints?</text>
<path d="M450 100 V120 H170 V140" class="arrow" />
<path d="M450 100 V120 H730 V140" class="arrow" />
<path d="M170 190 V210 H95 V230" class="arrow" />
<path d="M170 190 V210 H295 V230" class="arrow" />
<path d="M730 190 V210 H655 V230" class="arrow" />
<path d="M730 190 V210 H830 V230" class="arrow" />

<text x="20" y="300" class="txt">A* / Dijkstra</text>

<text x="220" y="300" class="txt">D* Lite</text>

<text x="580" y="300" class="txt">PRM</text>

<text x="760" y="300" class="txt">Hybrid A* / Lattice</text>

</svg>

### Mermaid Diagram: Global Planner Selection Flow

```mermaid
flowchart TD
    A[Environment & Robot Model] --> B{C-space low-dimensional and grid-representable?}
    B -->|Yes| C{Map changes during execution?}
    C -->|No, static| D[A* or Dijkstra]
    C -->|Yes, dynamic/partial| E[D* Lite incremental replanning]
    B -->|No, high-dim or kinodynamic| F{Multiple queries on same static map?}
    F -->|Yes| G[Probabilistic Roadmap - PRM]
    F -->|No, single query| H{Need asymptotic optimality?}
    H -->|Yes| I[RRT* / Informed RRT*]
    H -->|No, speed priority| J[RRT-Connect]
    B -->|Vehicle has turning-radius constraints| K[Hybrid A* or State Lattice]
```

### Practical Example: A* on an Occupancy Grid

**Scenario**: Indoor mobile robot navigating an 8-connected occupancy grid from $(2,2)$ to $(18,15)$ with several rectangular obstacles.

1. **Initialize**: open list = {start}, $g(start) = 0$, $h(start) = $ octile distance to goal.
2. **Expand** the node with lowest $f = g + h$ from the open list; mark it closed.
3. **For each of 8 neighbors**: skip if occupied or closed; compute tentative $g' = g(current) + \text{edge cost}$ (1 for orthogonal, $\sqrt{2}$ for diagonal); if $g'$ improves on a previously known value, update parent pointer and $f$-value, insert/update in open list.
4. **Terminate** when the goal node is expanded (guarantees optimal path given admissible, consistent heuristic); reconstruct path by following parent pointers from goal to start.
5. **Post-process**: apply path shortcutting/smoothing (e.g., line-of-sight pruning) since grid-constrained paths tend to be jagged (8-directional zig-zag) even when optimal on the graph.

For a robot with nontrivial turning radius, this grid path would typically be handed to Hybrid A* or a trajectory optimizer as a coarse initialization rather than tracked directly, since raw grid paths ignore kinodynamic feasibility.

### Common Pitfalls

- **Inadmissible heuristics**: an overestimating heuristic breaks A*'s optimality guarantee, silently producing suboptimal paths without any runtime error.
- **Grid resolution trade-offs**: fine grids improve path quality but increase memory and search time roughly quadratically (2D) or cubically (3D); coarse grids risk missing narrow passages.
- **Ignoring kinodynamic constraints**: grid/graph paths assume the robot can move along any graph edge; applying such paths directly to non-holonomic vehicles (cars, some legged robots) can yield infeasible or poorly tracked motion — this motivates Hybrid A*/lattice approaches or a post-hoc trajectory-optimization smoothing pass.
- **Stale replanning**: re-running full A*/Dijkstra on every minor map update is computationally wasteful in dynamic environments; D* Lite-style incremental methods are preferred when partial map updates are frequent. [Inference — the crossover point favoring incremental replanning depends on map size and update frequency]

### Related Topics

- Trajectory optimization methods for smoothing and dynamically feasible refinement of global paths
- Local planning and reactive obstacle avoidance for execution-time deviation handling
- Occupancy grid mapping and SLAM as the map source feeding global planners
- Motion primitives and state lattice construction for kinodynamic planning
- Multi-robot path planning and coordination
- Anytime and incremental planning algorithms (ARA*, Anytime D*)
## Search-Based Planning


### Overview

Search-based motion planning discretizes configuration space into a finite graph (typically a regular grid or lattice), then applies classical graph-search algorithms to find a path from start to goal — in contrast to sampling-based planning's use of random configurations connected into an irregular graph. This discretization enables the use of well-established, deterministic graph-search algorithms (Dijkstra's, A*, and their variants) that provide strong completeness and, for appropriately designed cost functions, optimality guarantees within the resolution of the discretization, at the cost of scaling poorly to high-dimensional configuration spaces due to the discretization's combinatorial cell count growth.

### Grid-Based Discretization

**Key Points**

- The most common search-based approach discretizes each C-space dimension into a fixed number of intervals, producing a regular multi-dimensional grid where each cell (or grid vertex) represents one candidate configuration, and adjacent cells are connected by graph edges (typically to immediate neighbors, e.g., 4-connected or 8-connected in 2D, or their higher-dimensional analogues)
- **Resolution completeness**: search-based planners are typically *resolution complete* — guaranteed to find a solution if one exists at the chosen grid resolution, a stronger guarantee than sampling-based planning's probabilistic completeness, but one that depends entirely on the discretization being fine enough to capture the true free-space connectivity (an overly coarse grid can miss a narrow passage that exists in the continuous space)
- **Combinatorial cell growth**: the total number of grid cells grows as (cells-per-dimension)$^{\text{dimension}}$ — for a 6-DOF manipulator with even a modest 100 divisions per joint, this yields $100^6 = 10^{12}$ cells, illustrating why grid-based search-based planning is generally reserved for lower-dimensional problems (2D/3D mobile robot navigation being the most common practical application) rather than high-DOF manipulator planning

### Dijkstra's Algorithm

**Key Points**

- Systematically explores the graph outward from the start node, always expanding the currently-cheapest-known unexplored node next (using a priority queue ordered by accumulated path cost), guaranteeing the first time the goal node is expanded, the path found is optimal (minimum cost) with respect to the given edge cost function
- **Key limitation for planning**: Dijkstra's explores uniformly in all directions from the start, without any notion of which direction is likely to lead toward the goal — for large search spaces, this can mean exploring a large fraction of the graph even when the goal is in an easily-identifiable general direction, motivating the heuristic-guided A* extension

### A* Algorithm

**Key Points**

- Extends Dijkstra's algorithm by incorporating a **heuristic function** $h(n)$ estimating the remaining cost from node $n$ to the goal, and prioritizing node expansion by the sum $f(n) = g(n) + h(n)$, where $g(n)$ is the accumulated cost from start to $n$ (as in Dijkstra's) and $h(n)$ is the heuristic estimate of remaining cost
- **Admissibility requirement**: A* guarantees finding the optimal path if the heuristic is **admissible** — it never overestimates the true remaining cost to the goal (e.g., straight-line Euclidean distance is a standard admissible heuristic for grid-based path planning with at-least-Euclidean-distance movement costs, since no path can be shorter than the straight line)
- **Practical effect**: a well-designed admissible heuristic dramatically reduces the number of nodes explored compared to Dijkstra's (by preferentially expanding nodes that appear to be making progress toward the goal), while retaining the identical optimality guarantee — making A* the standard default choice over plain Dijkstra's for most practical search-based planning applications where a reasonable heuristic is available

### Dijkstra vs. A* Exploration Pattern (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
\<style\>
.explored { fill: #d5e5f9; stroke: #2e5a8c; stroke-width: 0.5; }
.path { fill: #2e7d32; }
.start { fill: #2e7d32; }
.goal { fill: #c62828; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.grid { stroke: #ccc; stroke-width: 0.5; }
\</style\>

<text class="label" x="20" y="25">Dijkstra: uniform expansion in all directions</text>

<circle class="explored" cx="150" cy="150" r="90" />

<circle class="start" cx="150" cy="150" r="6" />

<circle class="goal" cx="250" cy="90" r="6" />

<text class="label" x="60" y="270">Explores ~all directions equally</text>

<text class="label" x="420" y="25">A*: heuristic-guided expansion toward goal</text>

<path class="explored" d="M 480,220 Q 550,200 620,150 Q 650,120 660,100 Q 640,180 590,220 Q 540,240 480,220 Z" />

<circle class="start" cx="480" cy="220" r="6" />

<circle class="goal" cx="660" cy="100" r="6" />

<text class="label" x="470" y="280">Explores mostly toward goal direction</text>

</svg>

### Search-Based Planning Flow

```mermaid
flowchart TD
    A[Discretize C-space into grid/lattice] --> B[Define edge costs and connectivity, e.g. 8-connected 2D grid]
    B --> C[Mark cells overlapping known obstacles as blocked]
    C --> D{Heuristic function available and admissible?}
    D -->|Yes| E[Use A*: prioritize by f = g + h]
    D -->|No, or want guaranteed uniform optimality| F[Use Dijkstra: prioritize by g only]
    E --> G[Expand nodes from priority queue until goal reached]
    F --> G
    G --> H[Trace back through parent pointers to construct path]
    H --> I[Path found at grid resolution]
    I --> J{Path smoothing/post-processing desired?}
    J -->|Yes| K[Apply shortcutting or curve-fitting smoothing]
    J -->|No| L[Execute discretized path directly]
```

### Search-Based Variants for Robotics-Specific Needs

**Key Points**

- **D* and D* Lite**: incremental replanning variants of A* designed for dynamic or partially-known environments — when new obstacle information is discovered during execution (e.g., from onboard sensors revealing a previously unknown obstacle), these algorithms efficiently repair/update the existing search rather than replanning entirely from scratch, providing significant computational savings for frequently-replanning mobile robot navigation
- **Hybrid A***: incorporates continuous vehicle-state components (position, orientation, and sometimes curvature) into the search node representation and uses vehicle-kinematically-feasible motion primitives (rather than simple grid-adjacent moves) for edge expansion, producing paths respecting non-holonomic constraints (e.g., minimum turning radius for car-like robots) directly within the search process rather than requiring post-hoc feasibility correction
- **Lattice-based planning**: precomputes a finite set of feasible, kinematically-valid motion primitives (short trajectory segments respecting the robot's dynamic constraints) connecting a discretized state lattice, then applies standard graph search (A*, etc.) over this precomputed lattice — a common practical approach for wheeled/legged robot navigation that needs both search-based planning's optimality guarantees and respect for the robot's specific kinodynamic constraints

### Search-Based vs. Sampling-Based Planning Comparison

| Aspect | Search-Based (Grid + A*/Dijkstra) | Sampling-Based (PRM/RRT) |
| --- | --- | --- |
| Completeness | Resolution complete | Probabilistically complete |
| Optimality guarantee | Optimal at chosen resolution (A* with admissible heuristic) | Not guaranteed (basic versions); asymptotic for RRT*/PRM* |
| Scalability with dimension | Poor (combinatorial cell growth) | Better (does not enumerate full space) |
| Typical application | 2D/3D mobile robot navigation, low-DOF planning | High-DOF manipulators, complex/high-dimensional C-spaces |
| Determinism | Fully deterministic given grid/heuristic | Stochastic (unless derandomized variants used) |

### Practical Considerations

- **Heuristic design tradeoffs**: while admissibility guarantees A* optimality, a heuristic that is "too weak" (far from the true remaining cost, even if technically admissible) provides little pruning benefit over plain Dijkstra's; a heuristic that overestimates (inadmissible) can speed up search further but sacrifices the optimality guarantee — this tradeoff between search speed and solution-quality guarantee is a central practical design decision, sometimes resolved via **weighted A*** (deliberately using an inflated, technically-inadmissible heuristic scaled by a factor $\epsilon > 1$ to trade bounded suboptimality for substantially faster search)
- **Grid resolution selection**: coarser grids search faster but risk missing narrow passages or producing jagged/unnatural-looking paths requiring smoothing; finer grids better capture true free-space connectivity and produce smoother native paths but at rapidly increasing computational and memory cost — this resolution choice is frequently application- and environment-specific, sometimes addressed via adaptive or multi-resolution grid representations
- **Memory requirements**: unlike sampling-based methods (which only store explicitly sampled/visited nodes), grid-based search-based planning conceptually requires reasoning about the full grid, though efficient implementations typically use sparse data structures (e.g., only instantiating grid cells as they are visited during search) to avoid pre-allocating memory for the full combinatorial grid size

### Example

For an indoor mobile robot navigating a known 2D occupancy grid map from a start to a goal location:

1. The map is discretized into an 8-connected grid, with cells marked occupied wherever a mapped obstacle (wall, furniture) overlaps that cell (accounting for robot footprint via configuration-space inflation, as discussed in configuration space representation)
2. A* search is applied using Euclidean distance to the goal as an admissible heuristic, efficiently biasing search expansion toward the goal direction rather than exploring uniformly outward as Dijkstra's would
3. Upon finding the goal, the path is traced back through parent pointers, yielding a grid-resolution path, which is subsequently smoothed (removing unnecessary zig-zag artifacts from the grid's discrete connectivity) before being converted into a velocity-trajectory for the mobile robot's motion controller to execute

### Conclusion

Search-based planning applies classical, well-understood graph-search algorithms (Dijkstra's, A*, and specialized variants like D* Lite and Hybrid A*) to a discretized configuration space, providing strong resolution-completeness and optimality guarantees that sampling-based methods generally lack, at the cost of combinatorial scaling that limits practical applicability to lower-dimensional C-spaces — making it the standard choice for 2D/3D mobile robot navigation while sampling-based methods remain preferred for higher-DOF manipulator planning.

### Related Topics

- Configuration space representation
- Sampling-based planning (RRT, PRM)
- D* Lite and incremental replanning for dynamic environments
- Hybrid A* and lattice-based planning for kinodynamic constraints
- Path smoothing and trajectory generation
- Occupancy grid mapping for mobile robot navigation
- Multi-resolution and hierarchical planning approaches
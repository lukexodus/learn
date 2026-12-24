## Sampling-Based Planning


### Overview

Sampling-based motion planning addresses the intractability of exhaustively searching or explicitly representing high-dimensional configuration space (as introduced in the configuration space representation topic) by instead randomly or quasi-randomly sampling candidate configurations and connecting them into a graph or tree structure, relying on efficient collision-checking queries rather than explicit free-space computation. This approach — exemplified by algorithms such as Probabilistic Roadmaps (PRM) and Rapidly-exploring Random Trees (RRT) — has become the dominant practical method for motion planning in manipulators and other multi-DOF robotic systems where C-space dimensionality makes grid-based or exhaustive search computationally infeasible.

### Core Sampling-Based Planning Principle

**Key Points**

- Rather than explicitly constructing C-space obstacles, sampling-based planners randomly (or quasi-randomly) generate candidate configurations, test each for collision using an implicit collision-checking function, and connect collision-free samples into a searchable structure (graph or tree) approximating the connectivity of free space
- **Key advantage**: since only individual sampled configurations (and the straight-line or simple local paths between them) require collision-checking, sampling-based planners avoid ever needing to represent or reason about the full-dimensional free-space region explicitly — a critical scalability property distinguishing them from grid-based search methods, which suffer combinatorial explosion in cell count as dimensionality increases
- **Probabilistic completeness**: most sampling-based planners are only *probabilistically complete* — given enough samples/time, they will find a solution if one exists with probability approaching 1, but cannot in general guarantee finding a solution within any finite time bound (in contrast to complete but often computationally intractable exhaustive methods), and typically cannot certify that no solution exists if none is found

### Probabilistic Roadmap (PRM)

**Key Points**

- **Construction phase**: samples a large number of random configurations across the entire C-space, retains only collision-free samples, then attempts to connect nearby collision-free samples with simple local paths (typically straight lines in C-space), retaining connections that are themselves entirely collision-free — building a **roadmap** graph representing the connectivity of free space
- **Query phase**: given a specific start and goal configuration, connects each to the nearest roadmap nodes (if not already collision-free connectable), then searches the roadmap graph (via standard graph search, e.g., Dijkstra's algorithm or A*) for a path between them
- **Key characteristic**: the roadmap is built once (potentially at significant upfront computational cost) and can then be reused for multiple queries within the same static environment — well-suited to applications where the environment is fixed and many different start/goal queries will be posed over time (e.g., repeated pick-and-place tasks in a fixed workcell)

### Rapidly-Exploring Random Tree (RRT)

**Key Points**

- Rather than building a general roadmap in advance, RRT grows a single tree rooted at the start configuration, incrementally extending toward randomly sampled points: at each iteration, a random configuration is sampled, the nearest existing tree node is found, and a new tree node is added by extending from that nearest node toward the sample (typically by a fixed step size)
- **Key property**: this nearest-neighbor-extension strategy causes the tree to preferentially grow toward large unexplored regions of free space (since random samples are more likely to fall in large open areas), giving RRT its characteristic rapid, space-filling exploration behavior — a property that has made it particularly effective for single-query planning problems (find *a* path for this specific start/goal pair, without needing a reusable roadmap)
- **Goal biasing**: a common practical enhancement samples the actual goal configuration with some small probability (rather than always sampling uniformly randomly) at each iteration, accelerating convergence toward the goal once the tree has explored a reasonable portion of free space
- **RRT-Connect**: a widely-used variant growing two trees simultaneously (one from start, one from goal) and repeatedly attempting to connect them, generally converging faster than single-tree RRT for many practical problems

### PRM vs. RRT: Roadmap vs. Tree Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340">
\<style\>
.node { fill: #4a6fa5; }
.edge { stroke: #4a6fa5; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.start { fill: #2e7d32; }
.goal { fill: #c62828; }
.obs { fill: #f8d7da; stroke: #c62828; stroke-width: 1; }
\</style\>

<text class="label" x="20" y="25">PRM: Roadmap (built once, queried many times)</text>

<rect class="obs" x="130" y="80" width="70" height="100" />

<circle class="node" cx="60" cy="60" r="4" />

<circle class="node" cx="90" cy="150" r="4" />

<circle class="node" cx="60" cy="230" r="4" />

<circle class="node" cx="240" cy="60" r="4" />

<circle class="node" cx="250" cy="150" r="4" />

<circle class="node" cx="230" cy="230" r="4" />

<circle class="node" cx="150" cy="30" r="4" />

<line class="edge" x1="60" y1="60" x2="150" y2="30" />

<line class="edge" x1="150" y1="30" x2="240" y2="60" />

<line class="edge" x1="60" y1="60" x2="90" y2="150" />

<line class="edge" x1="90" y1="150" x2="60" y2="230" />

<line class="edge" x1="240" y1="60" x2="250" y2="150" />

<line class="edge" x1="250" y1="150" x2="230" y2="230" />

<line class="edge" x1="60" y1="230" x2="230" y2="230" />

<circle class="start" cx="25" cy="140" r="6" />

<circle class="goal" cx="285" cy="140" r="6" />

<text class="label" x="420" y="25">RRT: Tree grown from single root</text>

<rect class="obs" x="530" y="80" width="70" height="100" transform="translate(420,0)" />

<circle class="start" cx="445" cy="150" r="6" />

<circle class="node" cx="480" cy="120" r="3" />

<circle class="node" cx="500" cy="90" r="3" />

<circle class="node" cx="480" cy="190" r="3" />

<circle class="node" cx="520" cy="220" r="3" />

<circle class="node" cx="560" cy="200" r="3" />

<circle class="node" cx="590" cy="160" r="3" />

<circle class="node" cx="620" cy="130" r="3" />

<circle class="goal" cx="655" cy="140" r="6" />

<line class="edge" x1="445" y1="150" x2="480" y2="120" />

<line class="edge" x1="480" y1="120" x2="500" y2="90" />

<line class="edge" x1="445" y1="150" x2="480" y2="190" />

<line class="edge" x1="480" y1="190" x2="520" y2="220" />

<line class="edge" x1="520" y1="220" x2="560" y2="200" />

<line class="edge" x1="560" y1="200" x2="590" y2="160" />

<line class="edge" x1="590" y1="160" x2="620" y2="130" />

<line class="edge" x1="620" y1="130" x2="655" y2="140" />

</svg>

### PRM and RRT Algorithm Flow

```mermaid
flowchart TD
    A[Sampling-based planning problem: start, goal, C-space, collision checker] --> B{Reusable roadmap needed, or single query?}
    B -->|Reusable: PRM| C[Sample N random configurations across C-space]
    C --> D[Discard samples in collision]
    D --> E[Attempt to connect nearby collision-free samples]
    E --> F[Retain edges with collision-free local path]
    F --> G[Roadmap graph constructed]
    G --> H[Connect start/goal to nearest roadmap nodes]
    H --> I[Graph search: Dijkstra/A* for path]
    B -->|Single query: RRT| J[Initialize tree at start configuration]
    J --> K[Sample random configuration, occasionally biased toward goal]
    K --> L[Find nearest existing tree node]
    L --> M[Extend toward sample by fixed step, check collision]
    M --> N{Collision-free extension?}
    N -->|Yes| O[Add new node to tree]
    N -->|No| K
    O --> P{Goal reached or connectable?}
    P -->|No| K
    P -->|Yes| Q[Path found: trace back through tree]
    I --> R[Path found in roadmap]
```

### Path Quality and Optimality

**Key Points**

- Basic PRM and RRT algorithms find *a* feasible collision-free path but provide no guarantee of path quality (e.g., shortest path, smoothest path) — found paths are often visibly jagged or unnecessarily circuitous, motivating a common post-processing step (**path smoothing/shortcutting**) that iteratively attempts to replace path segments with shorter, still-collision-free direct connections
- **Asymptotically optimal variants** (RRT*, PRM*): modified versions that, given enough samples/time, converge toward the optimal path with respect to a specified cost function (commonly path length), by additionally rewiring the tree/graph structure as new samples are added to improve previously-found connections — at the cost of additional computational overhead per iteration compared to the basic (non-optimizing) versions
- [Inference] The practical tradeoff between using a basic sampling planner (fast, but potentially poor-quality path, mitigated by post-hoc smoothing) versus an asymptotically optimal variant (better path quality with sufficient computation time, but slower per-iteration and requiring a cost-quality/time tradeoff decision) depends on the specific application's tolerance for suboptimal paths versus available planning time budget

### Practical Considerations

- **Collision-checking dominates computational cost**: in most practical implementations, the majority of computation time is spent on collision-checking queries (both for individual sampled configurations and for the local paths connecting them) rather than the sampling/graph-search logic itself — efficient collision detection (bounding volume hierarchies, simplified collision geometry, GPU-accelerated checking) is consequently a critical practical performance factor
- **Nearest-neighbor search efficiency**: both RRT's tree-extension step and PRM's roadmap-connection step require repeated nearest-neighbor queries in C-space, which for higher-dimensional spaces benefit from specialized data structures (e.g., k-d trees) rather than naive linear search, to maintain reasonable planning times as the roadmap/tree grows large
- **Handling kinodynamic constraints**: basic PRM/RRT as described assume the robot can move directly between any two nearby configurations (a "steering function" of straight-line interpolation); for systems with non-holonomic constraints or dynamic (velocity/acceleration) limits, kinodynamic variants replace the simple straight-line local planner with a dynamics-respecting steering function, generally at increased computational cost per extension attempt
- **Narrow passage problem**: sampling-based planners can struggle when the only feasible paths pass through narrow C-space "corridors" (regions of free space with very low volume relative to the surrounding space), since random sampling is unlikely to place samples precisely within such narrow regions; specialized sampling strategies (e.g., bridge sampling, biasing samples near obstacle boundaries) are sometimes employed specifically to address this known limitation

### Example

For a 6-DOF robotic arm planning a path from a home configuration to a target grasp configuration around a workpiece:

1. RRT-Connect is applied given the arm's 6-dimensional C-space, growing one tree from the home configuration and another from the target grasp configuration
2. At each iteration, a random 6-DOF configuration is sampled (with occasional goal-biased sampling toward each tree's respective target), the nearest node in each tree is found, and an extension attempt is made, checking the arm's full-body collision against the workpiece and any other environment obstacles along the local path
3. Once the two trees successfully connect (a collision-free local path links a node from each tree), the combined path from home to target grasp is extracted and typically passed through a shortcutting/smoothing post-process to remove unnecessary jaggedness before being executed as a joint-space trajectory on the physical arm

### Conclusion

Sampling-based planning provides a practical, scalable approach to motion planning in the high-dimensional configuration spaces typical of real manipulators and robotic systems, trading the completeness guarantees of exhaustive search for probabilistic completeness and dramatically improved practical scalability via implicit, collision-check-driven exploration. PRM's reusable roadmap suits repeated-query static environments while RRT's single-tree growth suits fast single-query planning, with asymptotically optimal variants (RRT*, PRM*) and post-hoc smoothing available to address the basic algorithms' lack of inherent path-quality guarantees.

### Related Topics

- Configuration space representation
- Path smoothing and trajectory generation from planned paths
- Collision detection algorithms and bounding volume hierarchies
- Kinodynamic motion planning for constrained/dynamic systems
- RRT* and PRM* asymptotically optimal planning variants
- Trajectory optimization as an alternative/complementary planning approach
- Multi-robot and high-dimensional motion planning challenges
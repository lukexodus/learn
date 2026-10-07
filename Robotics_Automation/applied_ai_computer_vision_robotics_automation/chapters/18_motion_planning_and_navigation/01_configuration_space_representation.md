## Configuration Space Representation


### Overview

Configuration space (C-space) is the fundamental representational abstraction underlying motion planning: rather than reasoning about a robot's motion directly in the physical world (workspace), planning algorithms operate in a space whose points each represent one complete configuration of the robot — a single point in C-space fully specifies the position of every part of the robot. This transformation converts the geometrically complex problem of moving an extended rigid body through cluttered 3D space into the more abstract, but computationally more tractable, problem of finding a path for a single point through a possibly high-dimensional space.

### Defining Configuration Space

**Key Points**

- A robot's **configuration** is a complete specification of the position of every point on the robot, fully determined by a minimal set of parameters — for a manipulator, the joint angles $q = [q_1, ..., q_n]$; for a mobile robot, position and orientation $(x, y, \theta)$; for a free-flying rigid body (e.g., a drone), full $SE(3)$ pose
- The **configuration space** $\mathcal{C}$ is the set of all possible configurations, with dimension equal to the robot's degrees of freedom — a 6-DOF manipulator has a 6-dimensional C-space, a planar mobile robot has a 3-dimensional C-space ($x, y, \theta$)
- **Key insight**: representing the robot as a single point in this space means a path in C-space directly and completely specifies robot motion, converting collision-checking (an extended body against extended obstacles) and path-finding (through cluttered workspace) into the geometrically simpler problem of finding a curve through free space avoiding forbidden regions

### C-Space Obstacles

**Key Points**

- A workspace obstacle (a physical object the robot must avoid) maps to a corresponding **C-space obstacle** — the set of all configurations at which the robot, in that configuration, collides with the workspace obstacle
- **Critical property**: C-space obstacles are generally **larger and more complexly shaped** than the corresponding workspace obstacle, since they must account for the robot's own geometry at every possible orientation/configuration — a workspace obstacle that is a simple rectangle can correspond to a highly non-convex, non-trivial C-space obstacle once the robot's shape and all its possible orientations are accounted for
- The **free space** $\mathcal{C}_{free} = \mathcal{C} \setminus \mathcal{C}_{obs}$ is the region of C-space where the robot is collision-free; motion planning is fundamentally the problem of finding a continuous path within $\mathcal{C}_{free}$ connecting a start configuration to a goal configuration

### Workspace-to-C-Space Obstacle Growing Example (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
\<style\>
.obs { fill: #f8d7da; stroke: #c62828; stroke-width: 1.5; }
.cobs { fill: #f8d7da; stroke: #c62828; stroke-width: 1.5; }
.robot { fill: #d5e5f9; stroke: #2e5a8c; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #444; }
\</style\>
<text class="label" x="20" y="25">Workspace</text>
<rect x="20" y="40" width="330" height="240" fill="none" stroke="#999" stroke-width="1" />
<rect class="obs" x="120" y="120" width="90" height="70" />
<text class="small" x="130" y="110">Obstacle</text>
<circle class="robot" cx="80" cy="230" r="18" />
<text class="small" x="55" y="260">Circular robot, radius r</text>

<text class="label" x="420" y="25">Configuration Space (svg_diagram)</text>

<rect x="420" y="40" width="330" height="240" fill="none" stroke="#999" stroke-width="1" />

<rect class="cobs" x="95" y="95" width="140" height="120" transform="translate(420,0)" />

<text class="small" x="440" y="90">C-space obstacle (grown by radius r)</text>

<circle cx="500" cy="270" r="3" fill="`#2e5a8c`" />

<text class="small" x="470" y="290">Robot is now a point</text>

</svg>

### C-Space Dimensionality Across Robot Types

**Key Points**

- **Point/circular mobile robot in 2D**: 2-dimensional C-space $(x,y)$, since orientation is irrelevant to a circularly-symmetric robot's collision footprint
- **Oriented mobile robot (rectangular footprint)**: 3-dimensional C-space $(x, y, \theta)$, since orientation now affects the collision footprint and must be explicitly tracked
- **$n$-DOF manipulator**: $n$-dimensional C-space, one dimension per joint, regardless of the robot's 3D physical embedding — a 7-DOF arm has a 7-dimensional C-space, illustrating that C-space dimensionality is tied to degrees of freedom, not physical/workspace dimensionality
- **Multi-robot or robot-with-attached-object systems**: C-space dimension is the sum of each component's individual DOF, since the combined system's configuration requires specifying every component's configuration simultaneously — this is a key reason multi-robot motion planning becomes rapidly more computationally demanding as the number of robots/DOF increases (the "curse of dimensionality" in planning)

### Explicit vs. Implicit C-Space Obstacle Representation

**Key Points**

- **Explicit construction**: for low-dimensional C-spaces (2-3 DOF), C-space obstacles can sometimes be computed explicitly in closed form (e.g., via Minkowski sum operations between robot and obstacle shapes for translating robots), enabling direct geometric planning algorithms operating on the explicit free-space representation
- **Implicit representation via collision checking**: for higher-dimensional C-spaces (typical manipulators, 6+ DOF), explicit C-space obstacle construction becomes computationally intractable; instead, planning algorithms treat C-space obstacles **implicitly**, querying a collision-detection function (given a specific configuration, is the robot in collision with any workspace obstacle?) as needed during the search/sampling process, rather than pre-computing the full obstacle region
- This implicit approach is the standard practical method underlying sampling-based motion planners (covered separately), which explore C-space by sampling candidate configurations and querying collision-checking on demand, entirely avoiding the need to construct C-space obstacles explicitly

### C-Space Construction and Usage Flow

```mermaid
flowchart TD
    A[Define robot DOF and geometry] --> B[Define C-space dimension = number of DOF]
    B --> C{Low-dimensional C-space, 2-3 DOF?}
    C -->|Yes| D[Explicit C-obstacle construction feasible, e.g. Minkowski sum]
    C -->|No: higher-dimensional| E[Use implicit representation via collision checking]
    D --> F[Direct geometric free-space representation]
    E --> G[Collision-check function: configuration to in-collision or free]
    F --> H[Apply planning algorithm operating on explicit free space]
    G --> I[Apply sampling-based planner querying collision function on demand]
    H --> J[Path found in C-space]
    I --> J
    J --> K[Map C-space path back to workspace robot motion]
```

### Topology Considerations

**Key Points**

- C-space is not always simply $\mathbb{R}^n$ (flat Euclidean space); revolute joints contribute a **circular** ($S^1$) topology per joint (since a revolute joint's angle wraps around, with $0°$ and $360°$ representing the identical configuration), and orientation representations for free-flying bodies involve $SO(3)$'s non-trivial topology
- **Practical implication**: planning algorithms and distance metrics operating in C-space must correctly account for this topology — treating a revolute joint's angle as an unbounded real number rather than respecting its circular wraparound can produce incorrect distance calculations or fail to recognize that a path "through" the $0°/360°$ boundary may be shorter than one avoiding it
- For manipulators with joint limits restricting the revolute joint's range well below a full $360°$, the circular topology consideration may become less practically significant (the joint never actually wraps around within its limited range), but for continuously-rotating joints or free-orientation representations, correct topological handling remains necessary for correct planning behavior

### Practical Considerations

- **Collision-checking as the computational bottleneck**: since implicit C-space representation relies on repeated collision-checking queries (often the dominant computational cost in sampling-based planning), efficient collision-detection algorithms and geometric representations (e.g., bounding volume hierarchies, simplified collision geometry versus full visual/CAD geometry) are a critical practical concern for planning performance, somewhat orthogonal to but tightly coupled with the C-space abstraction itself
- **Dimensionality and the curse of dimensionality**: while C-space representation is dimension-agnostic in principle, the practical difficulty of motion planning grows rapidly (often described as exponentially in the worst case) with C-space dimension, motivating the widespread use of sampling-based planning algorithms (which tend to degrade more gracefully with dimension than exhaustive grid-based search) for realistic multi-DOF manipulators and multi-robot systems
- **Time-varying/dynamic environments**: for environments with moving obstacles, C-space obstacles themselves become time-varying, generally requiring either a higher-dimensional space-time C-space representation (state plus time as an explicit coordinate) or replanning/reactive approaches rather than a single static free-space computation

### Example

For a 2-DOF planar arm (link lengths $L_1, L_2$, joint angles $\theta_1, \theta_2$) operating near a single rectangular obstacle:

1. The 2-dimensional C-space is parameterized by $(\theta_1, \theta_2)$, each ranging over $[0°, 360°)$ with circular topology
2. For each candidate $(\theta_1, \theta_2)$ pair, forward kinematics determines the resulting arm configuration in the workspace, and a geometric collision check determines whether this configuration intersects the rectangular obstacle
3. Sampling or gridding across the full $(\theta_1, \theta_2)$ space and applying this collision check at each sample produces (an approximation of) the C-space obstacle region — commonly visualized as an irregular, potentially non-convex "blob" in the 2D $(\theta_1, \theta_2)$ plane, illustrating how a simple rectangular workspace obstacle can produce a considerably more complex-shaped C-space obstacle once the arm's own geometry and joint coupling are accounted for

### Conclusion

Configuration space representation is the foundational abstraction that transforms motion planning from a problem of moving an extended, possibly complexly-shaped robot through a cluttered physical workspace into the problem of finding a path for a single point through a (possibly high-dimensional, non-Euclidean-topology) abstract space, avoiding forbidden C-space obstacle regions. While explicit C-space obstacle construction remains feasible only for low-dimensional cases, the implicit, collision-check-driven representation underlying most practical sampling-based motion planners scales to the high-dimensional configuration spaces typical of real manipulators and multi-robot systems.

### Related Topics

- Sampling-based motion planning (RRT, PRM)
- Collision detection algorithms and bounding volume hierarchies
- Workspace analysis and singularities
- Forward kinematics of manipulators
- Path smoothing and trajectory generation from planned paths
- Minkowski sum computation for explicit C-obstacle construction
- Multi-robot and high-dimensional motion planning challenges
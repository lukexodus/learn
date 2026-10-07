## Configuration Space Representation


### Overview

The **configuration space** (C-space) is the space of all possible configurations of a robot. A **configuration** $q$ is a minimal set of parameters that fully specifies the position of every point on the robot. Path planning in C-space converts the problem of moving an extended body through a cluttered workspace into the simpler problem of moving a **single point** through a transformed space.

For an Autonomous Mobile Robot (AMR), this transformation is the foundation of nearly all classical planners (grid search, roadmaps, sampling-based methods, potential fields).

**Key Points**

- **Workspace** $\mathcal{W}$: the physical environment the robot moves in (usually $\mathbb{R}^2$ for ground AMRs).
- **Configuration** $q$: a vector of parameters describing the robot pose (and possibly internal joint states).
- **Configuration space** $\mathcal{C}$: the set of all valid $q$.
- **Degrees of freedom (DoF)**: the dimension of $\mathcal{C}$ (the minimum number of independent parameters needed to specify $q$).
- **C-obstacle region** $\mathcal{C}_{obs}$: all configurations in which the robot intersects an obstacle.
- **Free space** $\mathcal{C}_{free} = \mathcal{C} \setminus \mathcal{C}_{obs}$: all collision-free configurations.

$$\mathcal{C}_{obs} = \{\, q \in \mathcal{C} \mid \mathcal{A}(q) \cap \mathcal{O} \neq \emptyset \,\}$$

where $\mathcal{A}(q)$ is the set of workspace points occupied by the robot at configuration $q$, and $\mathcal{O}$ is the union of all obstacles.

### Configuration Parameterizations for AMRs

| Robot Type | Configuration $q$ | DoF | Topology of $\mathcal{C}$ |
| --- | --- | --- | --- |
| Point robot (idealized) | $(x, y)$ | 2 | $\mathbb{R}^2$ |
| Circular holonomic robot | $(x, y)$ | 2 | $\mathbb{R}^2$ |
| Non-circular holonomic robot (omni/mecanum) | $(x, y, \theta)$ | 3 | $\mathbb{R}^2 \times S^1$ |
| Differential-drive robot | $(x, y, \theta)$ | 3 | $SE(2)$ |
| Car-like (Ackermann) robot | $(x, y, \theta)$ (steering angle optionally in state) | 3 (4 with steering) | $SE(2)$ (or $SE(2)\times S^1$) |
| Robot with trailer | $(x, y, \theta, \theta_t)$ | 4 | $SE(2) \times S^1$ |
| Mobile manipulator | $(x, y, \theta, q_1, \dots, q_n)$ | $3+n$ | $SE(2) \times T^n$ (for revolute joints) |
| 3D aerial vehicle (AMR variant) | $(x, y, z, \phi, \theta, \psi)$ | 6 | $SE(3)$ |

**Important distinction:** DoF of the *configuration space* differs from the number of *controllable inputs*. A differential-drive robot has 3 DoF in $\mathcal{C}$ but only 2 control inputs (left/right wheel speeds). This gap is the source of **nonholonomic constraints**, which restrict *how* the robot can move through $\mathcal{C}$ rather than *where* it can be.

### Topology of C-space

Angles are periodic, so $\mathcal{C}$ is generally **not** a Euclidean space.

- $\theta \in [0, 2\pi)$ with $0 \equiv 2\pi$ forms a circle $S^1$.
- A planar rigid body's $\mathcal{C}$ is $\mathbb{R}^2 \times S^1$, which is topologically a **solid torus**-like manifold (unbounded in $x, y$; wrapping in $\theta$).
- With bounded workspace, $(x, y) \in [x_{min}, x_{max}] \times [y_{min}, y_{max}]$, giving $[x_{min}, x_{max}] \times [y_{min}, y_{max}] \times S^1$.

**Practical consequence:** distance metrics and interpolation must respect wrap-around. The angular difference is:

$$\Delta\theta = \operatorname{atan2}\big(\sin(\theta_2 - \theta_1),\, \cos(\theta_2 - \theta_1)\big)$$

which returns a value in $(-\pi, \pi]$.

A common weighted C-space distance metric for $SE(2)$:

$$d(q_1, q_2) = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2 + w_\theta \,\Delta\theta^2}$$

where $w_\theta$ (units of length² per radian²) is a tuning weight, often related to the robot's characteristic radius.

### Computing C-Obstacles

#### Translation-Only Case: Minkowski Sum

For a robot that only translates (fixed orientation), each C-obstacle is the **Minkowski sum** of the obstacle with the *reflected* robot shape:

$$\mathcal{C}_{obs} = \mathcal{O} \oplus (-\mathcal{A}(0)) = \{\, o - a \mid o \in \mathcal{O},\ a \in \mathcal{A}(0) \,\}$$

where $\mathcal{A}(0)$ is the robot shape at the reference configuration, expressed relative to the reference point.

For a **circular robot of radius $r$**, the reflected shape is the same disc, so each obstacle is simply **inflated by $r$**. This is the basis of the "inflation layer" in costmap-based navigation stacks.

**Example: Polygon obstacle and convex polygon robot**

For convex polygons with $n$ and $m$ vertices, the Minkowski sum is a convex polygon with at most $n + m$ vertices and can be computed in $O(n + m)$ time by merging edges sorted by angle.

```python
import numpy as np

def minkowski_sum_convex(P, Q):
    """
    Minkowski sum of two convex polygons P, Q.
    Each is an (N, 2) array of vertices in counter-clockwise order.
    Returns the vertices of P (+) Q in CCW order.
    """
    def reorder(poly):
        # Start from the bottom-most (then left-most) vertex
        idx = np.lexsort((poly[:, 0], poly[:, 1]))[0]
        return np.roll(poly, -idx, axis=0)

    P, Q = reorder(P), reorder(Q)
    P = np.vstack([P, P[:2]])
    Q = np.vstack([Q, Q[:2]])

    result = []
    i = j = 0
    while i < len(P) - 2 or j < len(Q) - 2:
        result.append(P[i] + Q[j])
        cross = np.cross(P[i + 1] - P[i], Q[j + 1] - Q[j])
        if cross >= 0 and i < len(P) - 2:
            i += 1
        if cross <= 0 and j < len(Q) - 2:
            j += 1
    return np.array(result)

# Robot: square footprint 0.6 m x 0.6 m, centered at reference point
robot = np.array([[-0.3, -0.3], [0.3, -0.3], [0.3, 0.3], [-0.3, 0.3]])
# Obstacle: triangle
obstacle = np.array([[2.0, 1.0], [3.0, 1.0], [2.5, 2.0]])

# Reflect robot through the origin: -A
reflected_robot = -robot
# Reflection reverses orientation for some shapes; a centrally symmetric
# shape is unchanged. Reorder to CCW if needed.
c_obstacle = minkowski_sum_convex(obstacle, reflected_robot[::-1] if np.cross(
    reflected_robot[1] - reflected_robot[0],
    reflected_robot[2] - reflected_robot[1]) < 0 else reflected_robot)
print(c_obstacle)
```

**Output** (vertices of the C-obstacle; exact ordering and starting vertex may vary)

The result is a polygon larger than the original triangle, expanded by the square's half-extent on each side. A point robot located inside this polygon corresponds to the real robot colliding with the triangle.

#### Rotation-Aware Case: Slicing the 3D C-space

When orientation matters, $\mathcal{C} = \mathbb{R}^2 \times S^1$. The C-obstacle is a 3D volume. It can be constructed by computing the 2D Minkowski-sum **slice** at each fixed $\theta$:

$$\mathcal{C}_{obs}(\theta) = \mathcal{O} \oplus \big(-R(\theta)\,\mathcal{A}(0)\big)$$

Stacking these slices over $\theta \in [0, 2\pi)$ yields the full 3D C-obstacle. Each slice is a separate 2D problem, which makes this approach easy to parallelize.

### Representations of C-space

The continuous C-space is rarely handled analytically. Practical planners use one of these representations.

#### 1. Explicit Geometric Representation

The boundary of $\mathcal{C}_{obs}$ is stored as polygons (2D) or polyhedra/meshes (3D).

- **Pros:** exact, compact for simple environments, supports exact algorithms (visibility graph, trapezoidal decomposition).
- **Cons:** complex to build for non-convex shapes and for dimensions above 3; combinatorial complexity grows quickly with DoF.

#### 2. Discretized Grid Representation

$\mathcal{C}$ is sampled on a regular grid with resolution $\Delta$ per dimension. Each cell is labeled *free*, *occupied*, or *unknown*.

For a 3-DoF AMR with a bounded workspace of size $L_x \times L_y$ and angular resolution $\Delta\theta$:

$$N_{cells} = \frac{L_x}{\Delta_x} \cdot \frac{L_y}{\Delta_y} \cdot \frac{2\pi}{\Delta\theta}$$

**Example:** a $50\text{ m} \times 50\text{ m}$ map at $0.05\text{ m}$ resolution with $5°$ (72) heading bins gives $1000 \times 1000 \times 72 = 7.2 \times 10^7$ cells.

- **Pros:** simple, works with any obstacle shape, compatible with A*, Dijkstra, and wavefront methods.
- **Cons:** memory grows **exponentially** with DoF (the curse of dimensionality); resolution-limited completeness.

#### 3. Costmap (Inflated Occupancy Grid)

The most common AMR representation. A 2D occupancy grid is converted into a **cost field** by inflating obstacles based on the robot footprint.

- **Lethal cost:** cell center lies inside an obstacle.
- **Inscribed cost:** any robot pose centered here is guaranteed to collide (distance to nearest obstacle $\le$ inscribed radius).
- **Possibly-circumscribed cost:** collision depends on orientation (distance between inscribed and circumscribed radii).
- **Decaying cost:** exponentially decreasing penalty beyond the circumscribed radius to prefer paths with clearance.

A typical exponential decay function:

$$c(d) = (c_{lethal} - 1)\, e^{-\alpha\,(d - r_{inscribed})}$$

where $d$ is the distance to the nearest obstacle and $\alpha$ is the cost scaling factor.

This is a **2D projection of the 3D C-space**: the robot is treated as a disc (inscribed/circumscribed radii), so heading is ignored in the coarse check, and a more exact footprint check can be applied only where cost is ambiguous.

**Example: Building an inflated costmap**

```python
import numpy as np
from scipy.ndimage import distance_transform_edt

def build_costmap(occupancy, resolution, inscribed_radius,
                  inflation_radius, cost_scaling=3.0):
    """
    occupancy: 2D bool array, True = obstacle cell
    resolution: meters per cell
    Returns uint8 costmap in [0, 254] with 254 = lethal.
    """
    LETHAL, INSCRIBED = 254, 253

    # Distance (in meters) from each cell to the nearest obstacle
    dist = distance_transform_edt(~occupancy) * resolution

    cost = np.zeros_like(dist, dtype=np.uint8)
    cost[occupancy] = LETHAL

    free = ~occupancy
    inscribed_mask = free & (dist <= inscribed_radius)
    cost[inscribed_mask] = INSCRIBED

    decay_mask = free & (dist > inscribed_radius) & (dist <= inflation_radius)
    decayed = (INSCRIBED - 1) * np.exp(
        -cost_scaling * (dist[decay_mask] - inscribed_radius))
    cost[decay_mask] = decayed.astype(np.uint8)
    return cost

# 10 m x 10 m map at 0.05 m resolution
grid = np.zeros((200, 200), dtype=bool)
grid[80:120, 100:110] = True          # a wall segment

costmap = build_costmap(grid, resolution=0.05,
                        inscribed_radius=0.25, inflation_radius=0.8)
print(costmap.shape, costmap.max())
```

**Output**



```
(200, 200) 254
```

#### 4. Sampled (Implicit) Representation

$\mathcal{C}_{free}$ is never constructed explicitly. Instead, the planner uses a **collision-checking oracle** `is_collision_free(q)` and draws samples from $\mathcal{C}$. This is the basis of sampling-based planners (PRM, RRT, RRT*).

- **Pros:** scales to high-DoF problems; no explicit obstacle construction.
- **Cons:** only probabilistic completeness; quality depends on the sampler and collision checker speed.

**Example: Collision oracle for a rectangular robot at configuration $q = (x, y, \theta)$**

```python
import numpy as np

def robot_corners(q, length, width):
    x, y, th = q
    c, s = np.cos(th), np.sin(th)
    R = np.array([[c, -s], [s, c]])
    half = np.array([[ length/2,  width/2],
                     [ length/2, -width/2],
                     [-length/2, -width/2],
                     [-length/2,  width/2]])
    return (R @ half.T).T + np.array([x, y])

def is_collision_free(q, costmap, resolution, origin, length=0.8, width=0.5):
    """Check footprint corners and center against a costmap."""
    LETHAL_THRESHOLD = 253
    pts = np.vstack([robot_corners(q, length, width), [q[0], q[1]]])
    ij = np.floor((pts - origin) / resolution).astype(int)
    h, w = costmap.shape
    for col, row in ij:                 # x -> column, y -> row
        if not (0 <= row < h and 0 <= col < w):
            return False                # outside the map counts as collision
        if costmap[row, col] >= LETHAL_THRESHOLD:
            return False
    return True
```

This checks only corners and the center, so a thin obstacle could pass between sample points. Production checkers also sample along footprint edges or use the full footprint polygon [Inference: the required sampling density depends on obstacle thickness relative to costmap resolution].

#### 5. Lattice (State Lattice) Representation

$\mathcal{C}$ (often extended to include curvature or velocity) is discretized into a regular lattice, and edges are **motion primitives**: kinematically feasible trajectory segments connecting lattice nodes. This embeds nonholonomic constraints directly into the graph, so any path found by graph search is executable.

- **Pros:** respects kinematic constraints by construction; reusable primitive set.
- **Cons:** primitive generation is offline work; coarse lattice restricts reachable poses.

### Workspace-to-C-space Mapping

```mermaid
flowchart LR
    A[Workspace W<br/>Robot shape A, Obstacles O] --> B[Choose configuration parameters q]
    B --> C[Compute C-obstacles<br/>Minkowski sum / footprint check]
    C --> D{Representation}
    D --> E[Explicit polygons/meshes]
    D --> F[Discretized grid / costmap]
    D --> G[Sampled with collision oracle]
    D --> H[State lattice with primitives]
    E --> I[Search or sample in C_free]
    F --> I
    G --> I
    H --> I
    I --> J[Path in C-space]
    J --> K[Map back to workspace trajectory]
```

### SVG Illustration: Obstacle Inflation to C-Obstacle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="18" text-anchor="middle" font-weight="bold">Workspace vs. Configuration Space (svg_diagram)</text>

<rect x="20" y="35" width="270" height="240" fill="#fafafa" stroke="#444" />
<text x="155" y="55" text-anchor="middle">Workspace (robot has size)</text>
<rect x="140" y="110" width="70" height="70" fill="#c0392b" fill-opacity="0.8" stroke="#7b241c" />
<text x="175" y="150" text-anchor="middle" fill="#fff">Obstacle</text>
<circle cx="90" cy="215" r="24" fill="#2e86c1" fill-opacity="0.7" stroke="#1b4f72" />
<circle cx="90" cy="215" r="2.5" fill="#000" />
<text x="90" y="258" text-anchor="middle">Robot (radius r)</text>

<line x1="300" y1="155" x2="340" y2="155" stroke="#000" stroke-width="2" />
<polygon points="340,149 352,155 340,161" fill="#000" />
<text x="326" y="142" text-anchor="middle">Inflate by r</text>

<rect x="355" y="35" width="270" height="240" fill="#fafafa" stroke="#444" />
<text x="490" y="55" text-anchor="middle">C-space (robot is a point)</text>
<rect x="452" y="87" width="118" height="118" rx="24" fill="#e67e22" fill-opacity="0.35" stroke="#a04000" stroke-dasharray="5,3" />
<rect x="475" y="110" width="70" height="70" fill="#c0392b" fill-opacity="0.8" stroke="#7b241c" />
<text x="510" y="150" text-anchor="middle" fill="#fff">Obstacle</text>
<circle cx="425" cy="215" r="3.5" fill="#1b4f72" />
<text x="425" y="258" text-anchor="middle">Point robot</text>
<text x="511" y="222" text-anchor="middle" fill="#a04000">C-obstacle</text>
</svg>

### Path Planning in C-space

Once $\mathcal{C}_{free}$ is defined, path planning becomes:

> Find a continuous path $\tau : [0,1] \to \mathcal{C}_{free}$ such that $\tau(0) = q_{start}$ and $\tau(1) = q_{goal}$.

**Connected components:** if $q_{start}$ and $q_{goal}$ lie in different connected components of $\mathcal{C}_{free}$, no path exists. In a narrow-passage environment, inflating obstacles can disconnect components that are physically traversable if the robot footprint is modeled too conservatively.

**Example: A 3-DoF differential-drive query on a grid**

```python
import numpy as np

# Discretized C-space: (ix, iy, itheta)
res_xy = 0.05                      # m
n_theta = 72                       # 5-degree bins
theta_res = 2 * np.pi / n_theta

def to_cell(q, origin):
    x, y, th = q
    ix = int((x - origin[0]) / res_xy)
    iy = int((y - origin[1]) / res_xy)
    ith = int((th % (2 * np.pi)) / theta_res) % n_theta   # wrap-around
    return ix, iy, ith

origin = np.array([0.0, 0.0])
q_start = (1.0, 1.0, np.deg2rad(0))
q_goal  = (8.0, 6.5, np.deg2rad(90))

print(to_cell(q_start, origin))
print(to_cell(q_goal, origin))
```

**Output**



```
(20, 20, 0)
(160, 130, 18)
```

The modulo on $\theta$ enforces the $S^1$ topology so that headings of $-5°$ and $355°$ map to the same bin.

### Dimensionality and Practical Trade-offs

| Approach | Typical C-space Used | Cost | Notes |
| --- | --- | --- | --- |
| 2D grid + inflated costmap | $(x, y)$ with circular footprint | Low | Ignores heading; conservative for non-circular robots |
| 2D grid + footprint check | $(x, y)$ path, $\theta$ evaluated along path | Low–moderate | Common in local planners |
| 3D grid $(x, y, \theta)$ | Full $SE(2)$ | High | Used in Hybrid A*, lattice planners |
| Sampling in $SE(2)$ | Full $SE(2)$ | Moderate | Collision check per sample dominates cost |
| High-DoF (mobile manipulator) | $SE(2) \times T^n$ | Very high | Sampling-based methods are typically preferred |

**Conservative approximation of a non-circular robot:** replacing the robot with its **circumscribed circle** allows planning in 2D at the cost of rejecting valid poses (for example, a long thin robot passing through a corridor narrower than its diagonal). Using the **inscribed circle** instead would be optimistic and can produce colliding paths. Many stacks use both, with the inscribed radius for guaranteed collision and the circumscribed radius for possible collision.

### Handling Nonholonomic Constraints

A differential-drive or car-like robot cannot move instantaneously in an arbitrary direction in $\mathcal{C}$. The velocity constraint (no lateral slip) is:

$$\dot{x}\sin\theta - \dot{y}\cos\theta = 0$$

This is a **Pfaffian constraint** that cannot be integrated into a constraint on configuration alone, which is why it is called nonholonomic. Consequences for C-space planning:

- $\mathcal{C}_{free}$ describes *where* the robot may be, not *how it may get there*.
- A geometric path in $\mathcal{C}_{free}$ may be infeasible; it must be **steered** (for example with Reeds–Shepp or Dubins curves for car-like robots, or in-place rotation followed by straight-line motion for differential-drive robots).
- Small-time local controllability means that, for many nonholonomic robots, any configuration in the neighborhood of $q$ is still reachable, but possibly through maneuvers such as parallel parking.

### Common Pitfalls

- **Ignoring angular wrap-around** in distance metrics, causing planners to choose the long way around for rotations.
- **Using a point robot on a raw occupancy grid** without inflation, producing paths that clip obstacles.
- **Over-inflation** that closes narrow doorways and disconnects the free space.
- **Mismatched frames:** footprint defined relative to the base frame but the reference point (center of rotation) placed elsewhere; the Minkowski sum then uses the wrong reference point.
- **Treating unknown cells as free** in the costmap, which invalidates the C-space collision guarantee. Behavior depends on the planner's configured policy for unknown space.
- **Insufficient angular resolution** in a discretized $SE(2)$ grid, letting elongated footprints slip through gaps that exist at intermediate headings.

### Conclusion

Configuration space representation reduces the geometry of an extended robot to that of a single point moving in a higher-dimensional (and possibly non-Euclidean) manifold. The choice among explicit geometric, grid/costmap, sampled, and lattice representations is a trade-off between exactness, memory, and computation, largely governed by the robot's DoF, footprint shape, and kinematic constraints. For most ground AMRs, a 2D inflated costmap combined with footprint-aware checks in the $SE(2)$ neighborhood of the planned path is the practical default, while sampling-based and lattice methods are used when full $SE(2)$ reasoning or nonholonomic feasibility is required.

### Related Topics

- Minkowski sums and Minkowski differences for polygonal and polyhedral shapes
- Costmap layering and inflation parameter tuning (inscribed, circumscribed, cost scaling)
- Visibility graphs and cell decomposition in C-space
- Probabilistic roadmaps (PRM) and rapidly-exploring random trees (RRT, RRT*)
- Hybrid A* and state lattice planners for nonholonomic robots
- Dubins and Reeds–Shepp curves
- Collision checking algorithms (GJK, separating axis theorem, signed distance fields)
- $SE(2)$ and $SE(3)$ Lie group representations and distance metrics
- Kinodynamic planning and configuration-time space
- Planning for mobile manipulators in high-dimensional C-space
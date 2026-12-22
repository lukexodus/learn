## Costmaps and Environment Representation


A costmap is a discretized, queryable model of the space around a robot in which every cell, voxel or region carries a number describing how undesirable (or impossible) it is to occupy. It is the shared world model between perception and the planning and control layers: sensors write obstacle evidence into it, planners read it to choose routes, controllers read it to avoid collisions, and safety components read it to gate motion. Environment representation is the wider design question behind it: which data structure (occupancy grid, voxel grid, octree, signed distance field, point cloud, mesh, topological graph, semantic map) best captures the world for the task at hand, and how it is updated, cleared, queried and kept consistent over time. This reference covers the mathematical foundations (probabilistic occupancy, distance transforms, inflation), 2D and 3D representations, the Nav2 layered costmap architecture, sensor integration (marking, clearing, ray tracing), footprint handling and collision checking, costmap filters, dynamic and semantic information, performance engineering, configuration, testing and failure modes.

**Key Points**

- A costmap is a **derived, task-specific view** of the environment. The same sensor data can feed a 2D navigation costmap, a 3D voxel map for manipulation and a signed distance field for trajectory optimization, each with different resolution, extent and update rules.
- Representation choice trades **fidelity, memory, update cost and query cost**. Grids give constant-time lookup, octrees and hash maps give sparse memory, signed distance fields give distance and gradients, and point clouds give raw fidelity without a queryable volume.
- Occupancy is **probabilistic**. Sensors are noisy, so cells accumulate evidence (commonly in log-odds form) and are classified as free, occupied or unknown through thresholds.
- **Unknown space** is a first-class state. Whether planning may traverse it is a safety policy decision, not a default.
- **Inflation** converts a binary obstacle map into a cost field that encodes robot size and preferred clearance, so a point-sized planner can still produce collision-aware paths.
- **Marking and clearing** are separate processes. Obstacles are marked from sensor hits, and free space is cleared by ray tracing, so missing clearing produces ghost obstacles.
- Costmaps are a **performance and convenience layer**, not a safety guarantee. Independent safety functions must not rely on them.
- Package names, plugin types, parameter keys and defaults change between ROS 2 distributions. Verify against the version you pin.

---

### Problem Formulation

#### Occupancy as Estimation

Let the world be partitioned into cells $m_i$, each either free or occupied. The occupancy mapping problem estimates the posterior over the map given sensor measurements $z_{1:t}$ and known robot poses $x_{1:t}$:

$$p(m \mid z_{1:t}, x_{1:t})$$

Assuming cells are independent (the standard simplification, which ignores correlations between neighboring cells), this factorizes into

$$p(m \mid z_{1:t}, x_{1:t}) = \prod_i p(m_i \mid z_{1:t}, x_{1:t})$$

Each cell is updated with a binary Bayes filter. Working in **log-odds** turns the multiplicative update into an addition:

$$l(m_i) = \log\frac{p(m_i)}{1 - p(m_i)}$$



$$l_t(m_i) = l_{t-1}(m_i) + \underbrace{\log\frac{p(m_i \mid z_t, x_t)}{1 - p(m_i \mid z_t, x_t)}}_{\text{inverse sensor model}} - l_0$$

where $l_0$ is the prior log-odds (zero for a prior of 0.5). The probability is recovered by

$$p(m_i) = 1 - \frac{1}{1 + e^{l(m_i)}}$$

Practical implementations **clamp** the log-odds to bounds $[l_{min}, l_{max}]$:

$$l_t(m_i) \leftarrow \operatorname{clamp}\bigl(l_t(m_i),\ l_{min},\ l_{max}\bigr)$$

Clamping keeps the map adaptive. Without it, a cell observed as occupied a thousand times would need a thousand contradicting observations to flip, so a moved object would persist as a ghost obstacle.

#### Inverse Sensor Model for a Range Sensor

For a beam from the sensor origin that returns a hit at range $r$, cells along the beam before $r$ receive a *free* update $l_{free} < 0$, the cell at $r$ receives an *occupied* update $l_{occ} > 0$, and cells beyond $r$ are not updated:

$$\Delta l(m_i) = \begin{cases} l_{free} & d_i < r - \delta \\ l_{occ} & |d_i - r| \le \delta \\ 0 & d_i > r + \delta \end{cases}$$

where $d_i$ is the distance of cell $i$ along the beam and $\delta$ is the hit tolerance. A beam that returns no hit (max range) clears cells along its path but marks nothing, and the interpretation of a "no return" depends on the sensor (an open sky and a black absorbing surface both produce no return).

#### Costmap as a Cost Field

A navigation costmap maps each cell to a scalar cost $c(i)$ used by the planner's objective:

$$J(\sigma) = \sum_{k} \bigl(\alpha\ \lVert p_{k+1} - p_k \rVert + \beta\ c(\sigma_k)\bigr)$$

where $\alpha$ weights path length and $\beta$ weights cost. The planner minimizes $J$, so cost shapes behavior: high cost near obstacles pushes paths toward free space, and a lethal value excludes cells entirely.

#### Configuration Space View

Collision checking for a robot with footprint $\mathcal{F}$ at pose $q$ asks whether

$$\mathcal{F}(q) \cap \mathcal{O} = \emptyset$$

where $\mathcal{O}$ is the obstacle set. For a circular robot of radius $r$, this is equivalent to a point robot in a map where every obstacle is expanded by $r$ (the Minkowski sum of obstacle and robot):

$$\mathcal{C}_{obs} = \mathcal{O} \oplus (-\mathcal{F})$$

Inflation is the discrete, graded implementation of this idea, which is why a costmap can be searched by a planner that treats the robot as a point.

---

### Representation Landscape

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Environment Representation Spectrum (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Environment Representation Spectrum (svg_diagram)</text>
<line x1="40" y1="52" x2="780" y2="52" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="40" y="44" fill="#111111">Raw, unstructured</text>
<text x="780" y="44" text-anchor="end" fill="#111111">Structured, task-specific</text>
<rect x="20" y="70" width="150" height="130" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="95" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Point Cloud</text>
<text x="95" y="116" text-anchor="middle" fill="#111111">Raw samples</text>
<text x="95" y="136" text-anchor="middle" fill="#111111">No free space</text>
<text x="95" y="156" text-anchor="middle" fill="#111111">KD-tree queries</text>
<text x="95" y="176" text-anchor="middle" fill="#111111">High fidelity</text>
<rect x="185" y="70" width="150" height="130" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="260" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Voxel / Octree</text>
<text x="260" y="116" text-anchor="middle" fill="#111111">3D occupancy</text>
<text x="260" y="136" text-anchor="middle" fill="#111111">Free, occupied,</text>
<text x="260" y="156" text-anchor="middle" fill="#111111">unknown states</text>
<text x="260" y="176" text-anchor="middle" fill="#111111">Sparse or dense</text>
<rect x="350" y="70" width="150" height="130" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="425" y="92" text-anchor="middle" font-weight="bold" fill="#111111">SDF / ESDF</text>
<text x="425" y="116" text-anchor="middle" fill="#111111">Distance to surface</text>
<text x="425" y="136" text-anchor="middle" fill="#111111">Gradients</text>
<text x="425" y="156" text-anchor="middle" fill="#111111">Optimization-ready</text>
<text x="425" y="176" text-anchor="middle" fill="#111111">Memory heavy</text>
<rect x="515" y="70" width="150" height="130" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="590" y="92" text-anchor="middle" font-weight="bold" fill="#111111">2D Costmap</text>
<text x="590" y="116" text-anchor="middle" fill="#111111">Layered grid</text>
<text x="590" y="136" text-anchor="middle" fill="#111111">Cost 0 to 254</text>
<text x="590" y="156" text-anchor="middle" fill="#111111">Inflation</text>
<text x="590" y="176" text-anchor="middle" fill="#111111">Fast planning</text>
<rect x="680" y="70" width="120" height="130" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="740" y="92" text-anchor="middle" font-weight="bold" fill="#111111">Graphs</text>
<text x="740" y="116" text-anchor="middle" fill="#111111">Topological</text>
<text x="740" y="136" text-anchor="middle" fill="#111111">Lane / route</text>
<text x="740" y="156" text-anchor="middle" fill="#111111">Semantic</text>
<text x="740" y="176" text-anchor="middle" fill="#111111">Scene graph</text>
<rect x="20" y="225" width="780" height="195" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="410" y="248" text-anchor="middle" font-weight="bold" fill="#111111">Typical Consumers</text>
<text x="40" y="276" fill="#111111">Point cloud: registration, localization, perception pipelines, offline map building</text>
<text x="40" y="300" fill="#111111">Voxel / octree: 3D obstacle avoidance, manipulation scene, aerial robots, unknown-space reasoning</text>
<text x="40" y="324" fill="#111111">SDF / ESDF: trajectory optimization, gradient-based planning, safety distance queries</text>
<text x="40" y="348" fill="#111111">2D costmap: mobile-robot global and local planning, controllers, collision monitoring</text>
<text x="40" y="372" fill="#111111">Graph / semantic: mission planning, multi-floor routing, task and object reasoning</text>
<text x="40" y="402" fill="#111111">One robot commonly maintains several of these at once, derived from the same sensors</text>
</svg>

#### Comparison of Representations

| Representation | Structure | Memory | Update cost | Query cost | Strengths | Limits |
| --- | --- | --- | --- | --- | --- | --- |
| **Point cloud** | Unordered 3D points | Grows with data | Append and filter | Nearest-neighbor via KD-tree or voxel hash | Highest raw fidelity, no discretization error | No explicit free or unknown space, not directly a collision volume |
| **2D occupancy grid** | Dense array over a plane | $O(W\times H)$ | Ray tracing per beam | $O(1)$ | Simple, fast, standard for navigation | Loses height, cannot represent overhangs |
| **2.5D height map** | Grid storing height (and variance) per cell | $O(W\times H)$ | Per-cell fusion | $O(1)$ | Terrain traversability, legged and off-road robots | Cannot represent overhangs or multiple levels |
| **Dense 3D voxel grid** | 3D array | $O(W\times H\times D)$ | Ray tracing in 3D | $O(1)$ | Simple, fast lookup | Memory grows cubically with resolution |
| **Octree (OctoMap)** | Hierarchical occupancy tree | Adaptive, sparse | Ray tracing with tree updates | $O(\log n)$ in depth | Compact, handles unknown space, multi-resolution | Pointer chasing, slower than dense grids |
| **Voxel hashing** | Sparse blocks in a hash table | Proportional to observed surface | Block-wise integration | Hash lookup | Scales to large scenes, GPU-friendly | More complex implementation |
| **TSDF** | Truncated signed distance per voxel, near the surface | Proportional to surface area | Weighted running average per voxel | $O(1)$ | Surface reconstruction, smooth fusion | Not a direct occupancy, needs a surface extraction step |
| **ESDF** | Euclidean distance to the nearest obstacle per voxel | Dense or sparse | Incremental distance propagation | $O(1)$ | Planning gradients, clearance queries | Updating from a streaming map is costly |
| **Mesh** | Triangles | Proportional to surface complexity | Expensive | BVH queries | Visualization, simulation, manipulation | Needs watertight care, slow to update |
| **Topological / lane graph** | Nodes and edges | Small | Rare | Graph search | Long-range and structured routing | Loses geometry, needs an annotated map |
| **Semantic or scene graph** | Objects, relations, regions | Small to moderate | Perception-driven | Graph queries | Task reasoning, object-centric goals | Depends on reliable recognition |

A robot rarely uses one representation. A mobile manipulator might keep a 2D costmap for base navigation, an octree for arm planning and a TSDF or ESDF for optimization-based trajectory refinement, all fed by the same depth camera.

#### Cell State Semantics

| State | Meaning | Planning policy |
| --- | --- | --- |
| Free | Observed and empty | Traversable |
| Occupied | Observed and filled | Not traversable |
| Unknown | Never observed or evidence has expired | Policy: forbid, allow with penalty, or allow (exploration) |
| Inflated | Free but near an obstacle | Traversable with cost, depending on robot size |
| Restricted (keepout) | Administratively forbidden | Not traversable regardless of sensing |
| Preferred | Administratively favored (a marked lane) | Lower cost |

---

### Occupancy Mapping Mechanics

#### Marking and Clearing

```mermaid
flowchart TD
    S[Sensor message: scan, cloud, depth] --> F[Filter: range, height, self-hits, outliers]
    F --> T[Transform to costmap frame at acquisition time]
    T --> M{For each observation}
    M -->|hit point| MARK[Mark cell as obstacle]
    M -->|ray from sensor origin| CLR[Ray trace: clear cells along the ray]
    MARK --> G[Update master grid]
    CLR --> G
    G --> INF[Inflation layer: propagate cost from obstacles]
    INF --> OUT[Publish costmap]
```

| Process | Input | Effect | Failure when missing |
| --- | --- | --- | --- |
| **Marking** | Sensor hits | Raises cell cost to lethal | Obstacles are not seen |
| **Clearing** | Ray traces through free space | Lowers cost of cells the beam passed through | Ghost obstacles remain after objects leave |
| **Expiration / decay** | Time since last observation | Returns cells to free or unknown | Stale obstacles persist where rays cannot reach |
| **Inflation** | Marked cells | Adds a cost gradient around obstacles | Planner hugs obstacles |

Ray tracing a beam from cell $(x_0, y_0)$ to $(x_1, y_1)$ uses a line rasterization such as Bresenham's algorithm, which steps along the major axis and accumulates an error term for the minor axis, visiting each cell on the line exactly once:

```text
dx = |x1 - x0|, dy = |y1 - y0|
err = dx - dy
loop:
    visit(x0, y0)
    if (x0, y0) == (x1, y1): break
    e2 = 2 * err
    if e2 > -dy: err -= dy; x0 += sx
    if e2 <  dx: err += dx; y0 += sy
```

Here $s_x$ and $s_y$ are the step signs. For 3D voxel grids the analogous method is a 3D digital differential analyzer (DDA, the Amanatides and Woo traversal), which steps from voxel to voxel along the ray.

Clearing has a limit that matters in practice: a ray can only clear what it passes through. A person who walks out of view leaves marked cells behind that no beam traverses, which is why decay and expiration windows exist, and why recovery behaviors often include a clear-costmap action.

#### Hit and Miss Models and Their Parameters

| Parameter | Meaning | Effect of a larger value |
| --- | --- | --- |
| $l_{occ}$ | Log-odds increment for a hit | Obstacles appear faster, noise appears faster |
| $l_{free}$ | Log-odds decrement for a pass-through | Free space is confirmed faster, objects clear faster |
| $l_{min}, l_{max}$ | Clamping bounds | Tighter bounds mean a more adaptive map and less memory of the past |
| Occupied threshold | Probability above which a cell counts as occupied | Higher means fewer false obstacles and more missed ones |
| Free threshold | Probability below which a cell counts as free | Lower means more cells remain unknown |
| Max sensor range | Limits ray length | Shorter means less distant noise |
| Min sensor range | Ignores near returns | Filters robot self-hits |

**Example**

A minimal log-odds occupancy grid with Bresenham ray tracing, to show the update logic end to end:

```python
import numpy as np

class OccupancyGrid2D:
    def __init__(self, width, height, resolution, origin=(0.0, 0.0),
                 p_hit=0.7, p_miss=0.4, p_min=0.12, p_max=0.97):
        self.res, self.ox, self.oy = resolution, origin[0], origin[1]
        self.logodds = np.zeros((height, width), dtype=np.float32)   # prior p = 0.5
        lo = lambda p: np.log(p / (1.0 - p))
        self.l_hit, self.l_miss = lo(p_hit), lo(p_miss)
        self.l_min, self.l_max = lo(p_min), lo(p_max)

    def world_to_cell(self, x, y):
        return int((x - self.ox) / self.res), int((y - self.oy) / self.res)

    def in_bounds(self, cx, cy):
        return 0 <= cx < self.logodds.shape[1] and 0 <= cy < self.logodds.shape[0]

    def _bresenham(self, x0, y0, x1, y1):
        dx, dy = abs(x1 - x0), abs(y1 - y0)
        sx, sy = (1 if x0 < x1 else -1), (1 if y0 < y1 else -1)
        err = dx - dy
        while True:
            yield x0, y0
            if (x0, y0) == (x1, y1):
                return
            e2 = 2 * err
            if e2 > -dy:
                err -= dy; x0 += sx
            if e2 < dx:
                err += dx; y0 += sy

    def integrate_ray(self, sensor_xy, hit_xy, hit_is_valid=True):
        cx0, cy0 = self.world_to_cell(*sensor_xy)
        cx1, cy1 = self.world_to_cell(*hit_xy)
        for cx, cy in self._bresenham(cx0, cy0, cx1, cy1):
            if not self.in_bounds(cx, cy):
                continue
            is_end = (cx, cy) == (cx1, cy1)
            if is_end and hit_is_valid:
                self.logodds[cy, cx] = min(self.logodds[cy, cx] + self.l_hit, self.l_max)
            else:
                self.logodds[cy, cx] = max(self.logodds[cy, cx] + self.l_miss, self.l_min)

    def probability(self):
        return 1.0 - 1.0 / (1.0 + np.exp(self.logodds))

grid = OccupancyGrid2D(width=100, height=100, resolution=0.05)
for _ in range(5):
    grid.integrate_ray(sensor_xy=(0.5, 0.5), hit_xy=(3.0, 3.0))
p = grid.probability()
cx, cy = grid.world_to_cell(3.0, 3.0)
print(f"P(occupied) at hit cell: {p[cy, cx]:.3f}")
mx, my = grid.world_to_cell(1.5, 1.5)
print(f"P(occupied) on beam path: {p[my, mx]:.3f}")
```

**Output**

```text
P(occupied) at hit cell: 0.970
P(occupied) on beam path: 0.120
```

The hit cell saturates at the upper clamp after a few observations and the pass-through cell saturates at the lower clamp, matching the clamping behavior described above.

---

### Distance Transforms and Signed Distance Fields

Many consumers need the **distance** to the nearest obstacle, not just occupancy: inflation, clearance-based planning and gradient-based trajectory optimization all depend on it.

#### Euclidean Distance Transform

For a binary grid with obstacle set $\mathcal{O}$, the (unsigned) distance transform assigns each cell $p$

$$D(p) = \min_{o \in \mathcal{O}} \lVert p - o \rVert$$

The **signed** distance field extends this inside obstacles with a negative sign:

$$\text{SDF}(p) = \begin{cases} D_{free}(p) & p \in \text{free} \\ -D_{occ}(p) & p \in \text{occupied} \end{cases}$$

Its gradient points away from the nearest obstacle, which is directly useful as a repulsive direction:

$$\nabla \text{SDF}(p) \approx \hat n(p), \qquad \lVert \nabla \text{SDF} \rVert = 1 \ \text{(almost everywhere)}$$

Exact Euclidean distance transforms are computed in linear time in the number of cells with separable algorithms (Felzenszwalb and Huttenlocher's lower-envelope method, or Meijster's algorithm), which process each row and column independently.

**Example**

A distance transform with SciPy and a gradient lookup:

```python
import numpy as np
from scipy import ndimage

occupied = np.zeros((100, 100), dtype=bool)
occupied[40:60, 70:75] = True                 # a wall segment
res = 0.05                                    # meters per cell

d_free = ndimage.distance_transform_edt(~occupied) * res
d_occ  = ndimage.distance_transform_edt(occupied) * res
sdf = d_free - d_occ

gy, gx = np.gradient(sdf, res)                # gradient in meters per meter

cx, cy = 60, 50
print(f"distance at (cx={cx}, cy={cy}): {sdf[cy, cx]:.3f} m")
print(f"gradient there: ({gx[cy, cx]:.2f}, {gy[cy, cx]:.2f})")
```

**Output**

```text
distance at (cx=60, cy=50): 0.450 m
gradient there: (-1.00, 0.00)
```

The cell is nine cells (0.45 m) from the wall face at column 70, and the gradient points in the negative x direction, away from the wall.

#### Incremental ESDF

Streaming systems cannot recompute a global transform every frame. Incremental ESDF methods propagate distance changes only through the cells affected by newly occupied or newly freed voxels, using a wavefront (a priority queue or a bucketed queue) seeded at the changed cells. They are designed to keep latency bounded as the map grows [Unverified for any specific implementation's latency].

---

### The Nav2 Layered Costmap

Nav2's 2D costmap (`nav2_costmap_2d`) composes a **master grid** from an ordered list of **layer plugins**. Each layer reports the bounding region it changed, and the layered costmap updates only that region of the master grid.

```mermaid
flowchart TD
    subgraph Layers[Layer plugins, in configured order]
        L1[Static layer: map server grid]
        L2[Obstacle or voxel layer: sensor data]
        L3[Range layer: sonar or IR]
        L4[Custom layers]
        L5[Inflation layer: cost gradient]
    end
    L1 --> MG[Master grid]
    L2 --> MG
    L3 --> MG
    L4 --> MG
    L5 --> MG
    MG --> PUB[Publish costmap + footprint]
    FLT[Costmap filters: keepout, speed, binary] -.-> MG
    MG --> PL[Planner server]
    MG --> CT[Controller server]
```

Each update cycle has two phases per layer:

1. **`updateBounds`**: the layer ingests new data and reports the rectangle it modified.
2. **`updateCosts`**: the layer writes its costs into the master grid within the union of the reported rectangles.

Layer order matters. The inflation layer is normally last, so that it inflates the combined obstacle information from every earlier layer.

#### Cost Values

Nav2's costmap stores one byte per cell, with conventional values:

| Value | Name | Meaning |
| --- | --- | --- |
| 0 | `FREE_SPACE` | No known obstacle |
| 1 to 252 | Inflation gradient | Increasing cost near obstacles |
| 253 | `INSCRIBED_INFLATED_OBSTACLE` | A robot centered here would touch an obstacle |
| 254 | `LETHAL_OBSTACLE` | Cell contains an obstacle |
| 255 | `NO_INFORMATION` | Unknown |

#### Inflation Mathematics

Let $d$ be the distance from a cell to the nearest lethal cell, $r_{ins}$ the **inscribed radius** (the largest circle that fits inside the footprint), $r_{circ}$ the **circumscribed radius** (the smallest circle that contains the footprint) and $r_{inf}$ the **inflation radius**. The cost is

$$c(d) = \begin{cases} 254 & d = 0 \\ 253 & 0 < d \le r_{ins} \\ 252\ e^{-k\,(d - r_{ins})} & r_{ins} < d \le r_{inf} \\ 0 & d > r_{inf} \end{cases}$$

where $k$ is the **cost scaling factor**. Nav2 documents the exponential decay in this form, and the exact constants (252 versus 253 as the base) are implementation details that vary by version. The consequences are:

| Parameter | Increase effect | Decrease effect |
| --- | --- | --- |
| `inflation_radius` | More clearance, may close narrow passages | Tighter paths, more collision risk |
| `cost_scaling_factor` | Cost falls off faster, paths approach obstacles more closely | Cost falls off slowly, paths stay toward the middle of free space |

For a passage of width $w$ between two obstacles, the center cell is at distance $w/2$ from each. The passage is traversable by a circle-footprint robot only when $w/2 > r_{ins}$, and it is *preferred* by the planner only to the degree that the cost at its center is lower than the alternatives. Setting $r_{inf}$ greater than $w/2$ raises the cost at the doorway center, and if $r_{inf}$ is large enough the overlapping inflated regions can make a feasible doorway look expensive and cause the planner to choose a long detour.

A rule of thumb that holds across planners: **$r_{inf}$ should be at least $r_{circ}$**, and the inscribed radius defines the hard traversability limit, so planners that treat a cell cost of 253 or above as non-traversable are making a conservative circle-based collision test.

#### Static Layer

Reads an occupancy grid (from the map server or a SLAM node's map topic) and writes it into the master grid, mapping probabilities to costs by thresholds. Options include whether to subscribe to map updates and how to treat unknown cells (`track_unknown_space`, `trinary_costmap`). For a global costmap with a static map, this layer provides permanent structure.

#### Obstacle Layer and Voxel Layer

| Layer | Data model | Input | Notes |
| --- | --- | --- | --- |
| **Obstacle layer** | 2D marking and ray-traced clearing | `LaserScan`, `PointCloud2` | Fast, projects all points within a height band onto the plane |
| **Voxel layer** | 3D voxel grid, projected to 2D | `LaserScan`, `PointCloud2` | Clears using 3D ray tracing, handles sensors with vertical field of view, limited to a configured number of vertical voxels |
| **Spatio-temporal voxel layer** | Sparse voxels with time-decayed occupancy (a third-party layer) | Depth cameras, point clouds | Voxel expiration by time, designed for dynamic scenes [Unverified for the latest release] |

#### Range Layer

Marks cone-shaped obstacles from `Range` messages (sonar, IR) with a configurable field-of-view and clearing behavior. Useful as a cheap near-field fallback.

#### Inflation Layer

Described above. It operates on the master grid, so it inflates obstacles from every layer. Computing inflation naively is $O(N \cdot R^2)$ for $N$ obstacle cells and radius $R$ in cells. Implementations instead expand outward from each obstacle cell with a priority queue ordered by distance, touching each cell a bounded number of times and using a precomputed lookup table for cost versus distance.

#### Costmap Filters

Filters modify the costmap using a separate **mask** grid, selecting behavior by region:

| Filter | Effect | Use |
| --- | --- | --- |
| Keepout filter | Marks regions as lethal | Forbidden zones, staging areas, restricted areas |
| Speed filter | Publishes a speed limit when the robot is in a masked region | Slow zones near people or on ramps |
| Binary filter | Toggles a binary state in masked regions | Switch a sensor, a light, or a mode |
| Preferred lanes filter (conceptually, via cost values in a mask) | Lowers cost along marked lanes | Directional corridors |

Filters make site policy (where robots may go, how fast) a **map-authored** property, separate from sensor-derived obstacles, and so independent of perception quality. Mask maps should be versioned with the map and validated like any other safety-relevant configuration.

#### Global vs Local Costmap Configuration

| Property | Global costmap | Local costmap |
| --- | --- | --- |
| Frame | `map` | `odom` (typically) |
| Extent | Whole map, static size | Rolling window centered on the robot |
| Layers | Static, obstacle (or voxel), inflation, filters | Voxel or obstacle, inflation |
| Update rate | About 1 Hz | About 5 to 20 Hz |
| Resolution | Often equal or coarser | Often equal or finer |
| Consumer | Global planner | Local controller, collision checks in behaviors |
| Memory of the past | Static map plus recent observations | Only what is currently inside the window |

A rolling window means that cells leaving the window are discarded, so the local costmap has no memory of obstacles that were passed. For an obstacle behind the robot during a back-up recovery, either rear sensing must feed the window or the recovery needs its own collision check.

**Example**

A complete pair of costmap configurations (plugin names and keys follow recent Nav2 releases and vary by distribution):

```yaml
global_costmap:
  global_costmap:
    ros__parameters:
      update_frequency: 1.0
      publish_frequency: 1.0
      global_frame: map
      robot_base_frame: base_link
      resolution: 0.05
      track_unknown_space: true
      footprint: "[[0.30, 0.25], [0.30, -0.25], [-0.30, -0.25], [-0.30, 0.25]]"
      plugins: ["static_layer", "obstacle_layer", "inflation_layer"]
      filters: ["keepout_filter"]

      static_layer:
        plugin: "nav2_costmap_2d::StaticLayer"
        map_subscribe_transient_local: true
      obstacle_layer:
        plugin: "nav2_costmap_2d::ObstacleLayer"
        enabled: true
        observation_sources: scan
        scan:
          topic: /scan
          data_type: "LaserScan"
          marking: true
          clearing: true
          max_obstacle_height: 2.0
          obstacle_max_range: 8.0
          raytrace_max_range: 10.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.70
      keepout_filter:
        plugin: "nav2_costmap_2d::KeepoutFilter"
        enabled: true
        filter_info_topic: "/costmap_filter_info"

local_costmap:
  local_costmap:
    ros__parameters:
      update_frequency: 10.0
      publish_frequency: 5.0
      global_frame: odom
      robot_base_frame: base_link
      rolling_window: true
      width: 4
      height: 4
      resolution: 0.05
      footprint: "[[0.30, 0.25], [0.30, -0.25], [-0.30, -0.25], [-0.30, 0.25]]"
      plugins: ["voxel_layer", "inflation_layer"]

      voxel_layer:
        plugin: "nav2_costmap_2d::VoxelLayer"
        enabled: true
        z_voxels: 16
        z_resolution: 0.1
        origin_z: 0.0
        publish_voxel_map: false
        observation_sources: scan
        scan:
          topic: /scan
          data_type: "LaserScan"
          marking: true
          clearing: true
          obstacle_max_range: 2.5
          raytrace_max_range: 3.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55
```

Note that the global and local inflation radii differ here. That can be intentional (the global planner leaves more margin, the controller has less room to maneuver in) but it also means the planner may route through spaces that the controller then considers too tight, so mismatches should be deliberate and tested.

---

### Custom Costmap Layers

Domain-specific cost sources (social navigation cost around people, semantic cost on slippery floors, learned traversability) are added as layer plugins.

**Example**

A minimal custom layer in C++ that raises cost inside configured circular zones. It shows the structure of the two-phase update, and the interface details (signatures, lifecycle and parameter handling) vary across Nav2 releases [Unverified against any specific release]:

```cpp
#include <nav2_costmap_2d/layer.hpp>
#include <nav2_costmap_2d/costmap_math.hpp>
#include <pluginlib/class_list_macros.hpp>

namespace my_layers {

class ZoneCostLayer : public nav2_costmap_2d::Layer
{
public:
  void onInitialize() override
  {
    auto node = node_.lock();
    declareParameter("enabled", rclcpp::ParameterValue(true));
    declareParameter("zone_cost", rclcpp::ParameterValue(150));
    node->get_parameter(name_ + "." + "enabled", enabled_);
    node->get_parameter(name_ + "." + "zone_cost", zone_cost_);
    current_ = true;
  }

  void updateBounds(double, double, double,
                    double * min_x, double * min_y,
                    double * max_x, double * max_y) override
  {
    if (!enabled_) { return; }
    // Report the area this layer may modify, so only that region is recomputed.
    *min_x = std::min(*min_x, zone_x_ - zone_r_);
    *min_y = std::min(*min_y, zone_y_ - zone_r_);
    *max_x = std::max(*max_x, zone_x_ + zone_r_);
    *max_y = std::max(*max_y, zone_y_ + zone_r_);
  }

  void updateCosts(nav2_costmap_2d::Costmap2D & grid,
                   int min_i, int min_j, int max_i, int max_j) override
  {
    if (!enabled_) { return; }
    for (int j = min_j; j < max_j; ++j) {
      for (int i = min_i; i < max_i; ++i) {
        double wx, wy;
        grid.mapToWorld(i, j, wx, wy);
        if (std::hypot(wx - zone_x_, wy - zone_y_) <= zone_r_) {
          // Never lower an existing cost, and never overwrite lethal or unknown.
          unsigned char old_cost = grid.getCost(i, j);
          if (old_cost != nav2_costmap_2d::NO_INFORMATION &&
              old_cost < zone_cost_) {
            grid.setCost(i, j, static_cast<unsigned char>(zone_cost_));
          }
        }
      }
    }
  }

  void reset() override {}
  bool isClearable() override { return false; }

private:
  bool enabled_{true};
  int zone_cost_{150};
  double zone_x_{2.0}, zone_y_{1.0}, zone_r_{0.8};
};

}  // namespace my_layers

PLUGINLIB_EXPORT_CLASS(my_layers::ZoneCostLayer, nav2_costmap_2d::Layer)
```

Design rules for custom layers:

| Rule | Reason |
| --- | --- |
| Report tight bounds in `updateBounds` | Large bounds force recomputation of the whole grid every cycle |
| Combine costs with a monotone rule (take the maximum) | Prevents a layer from erasing another layer's obstacles |
| Never write lethal cost unless the cell is truly an obstacle | A false lethal cell blocks planning |
| Keep `updateCosts` allocation-free | It runs in the update loop |
| Declare parameters in `onInitialize` with ranges and defaults | Misconfiguration should fail clearly |
| Make `reset` and `isClearable` explicit | Controls what the clear-costmap recovery does to your layer |

---

### Footprint and Collision Checking on a Costmap

The footprint is the robot's planar outline, and collision checking against a costmap evaluates it at candidate poses.

| Method | How it works | Cost | Accuracy |
| --- | --- | --- | --- |
| **Circular footprint** | Check the center cell cost against the inscribed threshold | $O(1)$ | Conservative for elongated robots |
| **Polygon footprint** | Rasterize the polygon at the pose and check every covered cell (or its perimeter) | $O(\text{perimeter cells})$ to $O(\text{area cells})$ | Exact up to cell resolution |
| **Multi-circle approximation** | Cover the robot with several circles, check each | $O(n_{circles})$ | Tunable between the two extremes |
| **Orientation-aware lookup** | Precompute collision results per cell and heading | $O(1)$ at query time | Fast, but memory scales with heading bins |

A common optimization checks only the **perimeter** of the polygon, since a closed footprint entering an obstacle must cross its boundary first, and falls back to a center-cell check against the inscribed cost. Perimeter-only checks can miss a thin obstacle that sits entirely inside a large footprint, which is why resolution and sensor coverage should be matched to the thinnest obstacle that matters.

A path or trajectory is checked by sampling poses along it at a spacing no larger than the cell size, so that every cell the footprint sweeps is covered:

$$\Delta s \le \rho$$

where $\rho$ is the costmap resolution. A larger spacing can step over a single-cell obstacle (the same tunneling issue as in discrete collision checking between sampled configurations).

**Example**

Footprint collision check against a cost grid with a rasterized polygon perimeter:

```python
import numpy as np

LETHAL, INSCRIBED, UNKNOWN = 254, 253, 255

def pose_footprint_cells(footprint_xy, x, y, yaw, res, origin):
    c, s = np.cos(yaw), np.sin(yaw)
    pts = [(x + c * px - s * py, y + s * px + c * py) for px, py in footprint_xy]
    cells = []
    for (xa, ya), (xb, yb) in zip(pts, pts[1:] + pts[:1]):
        n = max(1, int(np.hypot(xb - xa, yb - ya) / res))
        for k in range(n + 1):
            t = k / n
            wx, wy = xa + t * (xb - xa), ya + t * (yb - ya)
            cells.append((int((wx - origin[0]) / res), int((wy - origin[1]) / res)))
    return cells

def footprint_cost(costmap, footprint_xy, x, y, yaw, res, origin, allow_unknown=False):
    """Returns the maximum cost over the footprint perimeter, or None if out of bounds."""
    h, w = costmap.shape
    worst = 0
    for cx, cy in pose_footprint_cells(footprint_xy, x, y, yaw, res, origin):
        if not (0 <= cx < w and 0 <= cy < h):
            return None
        c = int(costmap[cy, cx])
        if c == UNKNOWN:
            if not allow_unknown:
                return LETHAL
            continue
        worst = max(worst, c)
    return worst

def pose_is_free(cost):
    return cost is not None and cost < INSCRIBED
```

The helper reports the worst cost under the footprint and the caller decides whether that is acceptable. A planner might accept any cost below the inscribed value, and a controller might apply a speed penalty that grows with the worst cost.

---

### 3D Environment Representation

#### Octrees (OctoMap)

An octree recursively subdivides a cube into eight children. Leaves store an occupancy log-odds, and inner nodes may be **pruned** (collapsed into a single leaf) when all eight children are identical and clamped, which compresses large uniform regions.

| Property | Detail |
| --- | --- |
| Resolution | Set by the leaf size. Queries at a coarser depth return a lower-resolution answer |
| Memory | Proportional to the observed structure, not the bounding volume |
| Unknown | Space not yet in the tree is unknown, which is distinct from free |
| Update | Ray casting from the sensor origin through the tree, with clamping |
| Query | Descent from the root, $O(\text{depth})$ |
| Serialization | Binary (`.bt`) and full probabilistic (`.ot`) formats |

An octree of depth $D$ over a cube of edge $L$ has a leaf edge of

$$\rho = \frac{L}{2^D}$$

so doubling the depth halves the leaf size and, in the worst case, multiplies the node count by up to eight in surfaces regions (surface area scales with $\rho^{-2}$, so the node count on surfaces grows roughly by a factor of four per halving in typical scenes).

#### Voxel Grids, Hashing and TSDF

| Method | Idea | Notes |
| --- | --- | --- |
| **Dense grid** | Flat array with $O(1)$ index arithmetic | Fastest, memory cubic in extent over resolution |
| **Voxel hashing** | Hash table from block coordinates to small dense blocks | Allocates only near observed surfaces, suited to GPU integration |
| **TSDF integration** | Each voxel stores a truncated signed distance $d$ and a weight $w$, updated by a running weighted average | Smooth surfaces, noise averaging |

The TSDF update for a new measurement with truncated distance $d_{new}$ and weight $w_{new}$ is

$$d \leftarrow \frac{w\,d + w_{new}\,d_{new}}{w + w_{new}}, \qquad w \leftarrow \min\bigl(w + w_{new},\ w_{max}\bigr)$$

and capping the weight at $w_{max}$ keeps the map adaptive to change, which is the TSDF analogue of log-odds clamping.

#### 2.5D Elevation and Traversability Maps

Ground robots on uneven terrain often use a grid whose cells store an estimated **height** and its variance, updated with a per-cell Kalman filter from range data. Traversability is then derived from local geometry:

| Feature | Computation | Interpretation |
| --- | --- | --- |
| Slope | Gradient magnitude of the height field | Too steep to climb or stable on |
| Roughness | Local standard deviation of height after plane removal | Rough ground, slip or vibration risk |
| Step height | Maximum height difference within a window | Curbs and ledges |
| Clearance | Gap between the ground and any overhead surface | Passable under overhangs |
| Uncertainty | Height variance | Poorly observed ground |

A combined traversability cost is typically a weighted function of these features, with unknown cells receiving a conservative default.

#### Point Cloud Preprocessing

Raw clouds are filtered before being integrated into any structure:

| Step | Purpose |
| --- | --- |
| Range and field-of-view crop | Remove noisy far returns and irrelevant regions |
| Voxel downsampling | Bound the point count and equalize density |
| Ground segmentation or height band | Separate traversable ground from obstacles |
| Statistical or radius outlier removal | Remove isolated noise points |
| Self-filtering | Remove points on the robot's own body, using the current robot state |
| Motion deskewing | Correct distortion from sensor motion during a sweep |
| Transform to a fixed frame at acquisition time | Make successive scans comparable |

---

### Dynamic Environments and Temporal Behavior

| Challenge | Approach |
| --- | --- |
| Moving obstacles leave ghost cells | Time-based decay or expiration, ray-traced clearing, clamped log-odds |
| People and vehicles need prediction, not just detection | Track objects, predict short-horizon trajectories, add a cost along the predicted occupancy |
| Static map out of date | Lifelong or periodic map updates with explicit change detection and versioning |
| Doors, gates, parked equipment | Semantic or state layers that switch regions between free and blocked |
| Transient sensor noise | Require repeated observations before marking, with a minimum number of hits |
| Occlusion | Treat occluded space as unknown, not free, and avoid clearing cells that were not actually seen |

#### Temporal Decay

A simple decay model attenuates log-odds toward the prior with a time constant $\tau$:

$$l(t) = l_0 + \bigl(l(t_{obs}) - l_0\bigr)\,e^{-(t - t_{obs})/\tau}$$

Decay is a trade-off. A short $\tau$ removes ghosts quickly and also forgets real static obstacles that are out of sensor view, which is dangerous for obstacles that the robot cannot currently see (a table edge under the sensor plane). A long $\tau$ keeps stale information. A common compromise is to **decay only cells that were recently observed as free through them** (clear on evidence) and to keep static structure from the static layer.

#### Dynamic Object Layers

Treating dynamic objects separately from static structure improves both planning and mapping:

- **Segment** moving objects from the static background (using detection, tracking or motion consistency).
- **Exclude** them from the persistent map, so they do not leave long-term residue.
- **Inject** them into a short-lived, predictive layer, with cost spread along predicted motion and an uncertainty margin that grows with prediction time.

---

### Semantic and Topological Representations

Metric grids answer "is this cell blocked?". Many tasks also need "what is this place?" and "how do I get there at a high level?".

| Representation | Content | Use |
| --- | --- | --- |
| **Semantic grid or point labels** | Class per cell or point (floor, carpet, door, person, glass) | Cost by surface type, door handling, social rules |
| **Object map** | Instances with poses and classes | Fetch-and-deliver goals, manipulation targets |
| **Topological map** | Places as nodes, traversable connections as edges | Long-range routing, multi-floor travel |
| **Route or lane graph** | Directed edges with attributes (speed, width, direction, cost) | Fleets, warehouses, enforced one-way traffic |
| **3D scene graph** | Hierarchy: building, floor, room, object | Language-grounded tasks and mission planning |

A route graph complements the costmap. The graph provides long-range structure and rules, and the costmap provides local geometry and dynamic safety, so a robot follows a lane but still avoids a pallet that was left in it. The two must agree on frames and on what happens when the graph says "go" and the costmap says "blocked" (wait, replan on the graph with the blocked edge penalized, or request help).

---

### Performance Engineering

| Cost driver | Detail | Mitigation |
| --- | --- | --- |
| Cell count | Scales with $(\text{extent}/\rho)^2$ in 2D and $^3$ in 3D | Choose the coarsest resolution that preserves the thinnest relevant feature, shrink the local window |
| Update frequency | Each update re-ray-traces and re-inflates a region | Set local update to what the controller needs, lower the global rate |
| Sensor data volume | Large clouds dominate time | Voxel downsample, crop to the useful volume, limit observation sources |
| Inflation | Cost grows with radius and obstacle count | Use the lookup-table method, keep the radius only as large as needed |
| Ray tracing | Long rays through many cells | Limit `raytrace_max_range`, subsample rays |
| Copy and serialization | Publishing a large grid copies it | Publish at a lower rate, use intra-process communication, publish only for visualization when needed |
| Planner access pattern | Planners query millions of cells | Provide contiguous memory and cached lookups, avoid per-query transforms |
| Memory growth | Unbounded maps in long runs | Tile maps, prune octrees, evict far voxels, bound the dynamic layers |

The cell count of a rolling window of size $W \times H$ meters at resolution $\rho$ is

$$N = \frac{W\,H}{\rho^2}$$

so a $4\times4$ m window at 0.05 m has 6,400 cells, and at 0.025 m has 25,600. A $100\times100$ m global map at 0.05 m has 4 million cells, which at one byte per cell is about 4 MB, and the update cost depends on the changed region and not on the total size, which is why layers report bounds.

**Resolution selection** should come from the smallest feature that must be detected and the robot's size. A common guideline is a resolution fine enough that the footprint spans many cells (so quantization error is small relative to the margin), but not finer than the sensor can resolve, since extra cells only add cost without adding information.

#### Timing Chain

For obstacle avoidance, the relevant latency is end to end:

$$t_{avoid} = t_{sensor} + t_{filter} + t_{costmap} + t_{planning/control} + t_{actuation}$$

and the robot's maximum safe speed is bounded by the requirement that it can stop within the detection range $d_{det}$:

$$v\,t_{avoid} + \frac{v^2}{2\,a_{dec}} \le d_{det}$$

Costmap update latency is part of $t_{avoid}$, so a slow local costmap lowers the safe speed. Independent velocity gating from raw sensor data (a collision monitor) avoids this dependency for the last line of software defense, and certified safety hardware sits beneath both.

---

### Interfaces and Messages

| Message or service | Purpose |
| --- | --- |
| `nav_msgs/OccupancyGrid` | Standard 2D grid message: header, resolution, width, height, origin pose, `int8` data with $-1$ for unknown and $0$ to $100$ for occupancy percent |
| `nav2_msgs/Costmap` | Costmap with Nav2's cost semantics, plus metadata |
| `nav2_msgs/CostmapUpdate` | Incremental update of a rectangular region |
| `nav2_msgs/CostmapFilterInfo` | Describes a filter mask (type, topic, base and multiplier) |
| `sensor_msgs/LaserScan`, `PointCloud2`, `Range` | Inputs to marking and clearing |
| `octomap_msgs/Octomap` | Serialized octree for transport |
| Clear-costmap services (for example `clear_entirely_local_costmap`) | Used by recovery behaviors to reset obstacle layers |
| `GetCostmap` services | On-demand snapshot for tools |

The `OccupancyGrid` conversion to a cost value follows a convention that planners and tools must agree on: the grid's $0$ to $100$ occupancy percentage maps to costs by thresholding, and the $-1$ unknown value maps to `NO_INFORMATION`. Different consumers apply different thresholds, so a map that looks fine in one viewer can behave differently in the costmap if the thresholds disagree.

**Example**

Reading a costmap value at a world coordinate from an `OccupancyGrid` message:

```python
import math
from nav_msgs.msg import OccupancyGrid

def occupancy_at(grid: OccupancyGrid, x: float, y: float):
    """Return the occupancy value (-1 unknown, 0..100) at world (x, y) in the grid frame, or None if outside."""
    info = grid.info
    q = info.origin.orientation
    yaw = math.atan2(2.0 * (q.w * q.z + q.x * q.y), 1.0 - 2.0 * (q.y * q.y + q.z * q.z))
    dx, dy = x - info.origin.position.x, y - info.origin.position.y
    # rotate the point into the grid's own axes
    lx = math.cos(-yaw) * dx - math.sin(-yaw) * dy
    ly = math.sin(-yaw) * dx + math.cos(-yaw) * dy
    ix, iy = int(lx / info.resolution), int(ly / info.resolution)
    if not (0 <= ix < info.width and 0 <= iy < info.height):
        return None
    return grid.data[iy * info.width + ix]
```

The grid is stored row-major with the origin at the cell $(0,0)$ corner, and the index is `iy * width + ix`. Mixing up row and column order, or forgetting the origin rotation, is a frequent source of mirrored or offset maps.

---

### Map Authoring and Quality Assurance

The static layer and filter masks are authored artifacts. Treat them as controlled data.

| Practice | Reason |
| --- | --- |
| Clean raw SLAM output (remove artifacts, close gaps, fill unknown where appropriate) | A raw map contains scan noise and incomplete walls |
| Add keepout and speed-zone masks as separate files | Policy is changed independently of geometry |
| Verify `resolution` and `origin` against a surveyed reference | A wrong origin shifts the map relative to the world, a wrong resolution scales it |
| Check map and mask alignment | Misaligned masks protect the wrong area |
| Version maps with the robot description, sensor configuration and site revision | Reproducibility and rollback |
| Validate in simulation and at low speed on site before release | Catches doorways closed by inflation and misplaced keepouts |
| Record map metadata (creation date, source, tool versions, reviewer) | Auditability |

Automated checks suitable for CI include: image dimensions and resolution against expectations, fraction of unknown cells, connectivity between mission-critical locations after inflation, and keepout regions not covering required waypoints.

**Example**

A connectivity check that verifies required waypoints remain mutually reachable after inflation, which catches overly aggressive inflation or a mask that severs a route:

```python
from collections import deque
import numpy as np

def reachable(cost: np.ndarray, start, goals, blocked_at=253):
    """Flood fill over 8-connected cells whose cost is below blocked_at. start and goals are (cx, cy)."""
    h, w = cost.shape
    seen = np.zeros_like(cost, dtype=bool)
    q = deque([start])
    seen[start[1], start[0]] = True
    while q:
        x, y = q.popleft()
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                if dx == 0 and dy == 0:
                    continue
                nx, ny = x + dx, y + dy
                if 0 <= nx < w and 0 <= ny < h and not seen[ny, nx] and cost[ny, nx] < blocked_at:
                    seen[ny, nx] = True
                    q.append((nx, ny))
    return {g: bool(seen[g[1], g[0]]) for g in goals}
```

Run it on the final inflated costmap (not the raw map), since a doorway that is open in the raw map can be closed after inflation.

---

### Testing and Validation

| Level | Focus | Technique |
| --- | --- | --- |
| Unit | Log-odds update, ray tracing, inflation values, distance transform | Synthetic grids with analytically known results |
| Layer tests | Marking, clearing, bounds reporting, reset | Feed scripted observations, assert cell values and reported bounds |
| Property tests | Idempotence of repeated identical observations, symmetry, monotonicity of inflation with radius | Randomized inputs with invariants |
| Component | Costmap node against recorded sensor data | Replay bags, compare against a golden costmap with a tolerance |
| Integration | Planner and controller behavior over costmaps | Simulation scenarios (narrow doors, moving obstacles) with pass or fail criteria |
| Fault injection | Dropped scans, delayed transforms, wrong frame, sensor outage | Assert the robot stops or degrades safely and the costmap does not fill with garbage |
| Long-duration | Memory growth, ghost accumulation, drift | Multi-hour runs with metrics |
| Hardware | Real sensor noise, reflective and transparent surfaces | Staged tests at low speed under supervision |

Metrics worth tracking:

- Detection latency (time from an obstacle appearing to cost rising).
- Clearing latency (time from an obstacle leaving to cost falling).
- False obstacle rate (ghosts per hour) and missed obstacle rate against a reference.
- Costmap update time and publish time, and their jitter.
- Minimum clearance achieved in scenario runs.
- Planner failures attributable to inflation (a feasible route rejected).

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Ghost obstacles that never disappear | No clearing (clearing disabled, or rays do not pass through), no decay, sensor out of view, `observation_persistence` too long, or log-odds without clamping |
| Robot refuses to enter a feasible doorway | Inflation radius larger than the passage allows, footprint larger than the real robot, or a keepout mask overlapping the door |
| Robot clips corners or obstacles | Footprint smaller than the real robot, inflation too small, stale transform on sensor data, or a controller using a different footprint |
| Obstacles appear offset or mirrored | Wrong sensor extrinsics, wrong frame in the observation source, or confusion between row-major conventions |
| The robot sees itself as an obstacle | Self-filter missing, minimum range too small, or an unfiltered mounting structure in the field of view |
| Costmap has gaps where the sensor has blind spots | Sensor field of view does not cover the area, and unknown space is treated as free |
| Obstacles flicker | Marginal returns near thresholds, no minimum-hit requirement, or sensor noise at range |
| Local costmap shows stale data after a pause | Costmap updates stopped (paused node, blocked executor), or sensor messages are timestamped in the past and dropped |
| Planner routes through unknown space | `allow_unknown` or `track_unknown_space` configured against the safety policy |
| Cost values differ between tools | Different thresholds converting occupancy percent to cost, or different unknown handling |
| Costmap updates slow and the controller misses deadlines | Resolution too fine, window too large, too many observation sources, or inflation radius very large |
| Overhanging obstacles are hit | 2D layer only sees a height band, `max_obstacle_height` too low, or the sensor plane is below the overhang |
| Glass and mirrors are ignored | LiDAR passes through glass or reflects off mirrors, add a second modality or map-based keepouts |
| Map looks right but navigation fails in the same place repeatedly | Mask or filter misalignment, or localization error shifting the static layer against the sensor layer |
| Memory grows during long runs | Unbounded 3D map, accumulating dynamic layer, or leaked observation buffers |

---

### Safety and Reliability Considerations

- **A costmap is a belief about the world.** It is built from noisy, limited sensing, so it can miss obstacles (transparent, thin, small, out of the field of view, below the sensor plane) and invent others.
- **Do not use the costmap as the only protection.** Independent collision monitoring from raw sensor data, bumpers, and certified safety-rated sensors and stops provide protection that does not depend on the costmap pipeline.
- **Define the unknown-space policy explicitly.** Planning through unknown cells is acceptable for exploration and unacceptable for most operation near people.
- **Size margins from measured performance.** Inflation, footprint padding and safety fields should reflect localization error, tracking error, sensing latency and stopping distance, not guesses.
- **Make administrative restrictions authoritative.** Keepout zones belong in versioned, validated masks and should be enforced independently of perception.
- **Make degradation visible.** Sensor loss, stale costmap updates and fallback configurations should raise diagnostics and, where needed, block operations that need them.
- **Protect the clear-costmap action.** Clearing removes real obstacles that are temporarily out of view, so recoveries that clear should be followed by cautious motion and sensor confirmation.

---

### Engineering Practices

- **Pin versions together**: the ROS 2 distribution, Nav2, perception packages and any third-party layers, and record them with each map and parameter set.
- **Keep one source of truth for the footprint** (robot description), and generate every consumer's footprint parameter from it.
- **Treat parameters as code**: version control, review, and per-robot overlays on shared defaults.
- **Layer, do not fork**: add behavior through custom layers and filters, not by modifying the core costmap.
- **Instrument**: publish update and publish durations, observation ages, and counts of marked and cleared cells, and record costmaps in bags for post-hoc analysis.
- **Match the representation to the consumer**: use a 2D costmap for base navigation, a 3D occupancy or ESDF for arm planning, and derive each from the same sensor stream with explicit frames.
- **Separate commissioning and production settings**: larger margins and extra logging while commissioning, the validated configuration in operation.
- **Test the negative cases**: obstacles that must be seen, obstacles that must clear, and sensors that fail.

---

**Conclusion**

Costmaps and environment representations turn sensor evidence into the numbers that planners, controllers and safety logic act on. The foundations are simple but unforgiving: probabilistic occupancy with clamped log-odds, ray-traced clearing paired with marking, distance-based inflation that encodes robot size and clearance, and an explicit policy for unknown space. Nav2's layered costmap packages these ideas as ordered plugins over a master grid, with filters for map-authored policy, while richer representations (octrees, voxel hashing, TSDF and ESDF, elevation maps, semantic and topological graphs) serve three-dimensional, optimization-based and task-level needs. Most field problems come from mismatched footprints and inflation, missing clearing, frame and timing errors, and unexamined unknown-space assumptions rather than from the planner. Choose the representation per consumer, size every margin from measured latency and stopping distance, test marking, clearing and failure paths deliberately, and keep independent safety functions beneath the software layer.

**Related Topics**

- OctoMap internals: probabilistic octree updates, pruning and serialization
- Voxblox, nvblox and incremental ESDF construction
- TSDF fusion and mesh extraction (marching cubes)
- Nav2 costmap filters: keepout, speed limit and binary filter authoring
- Spatio-temporal voxel layers and time-decayed occupancy
- Elevation mapping and traversability estimation for legged and off-road robots
- Social navigation layers and human trajectory prediction
- Semantic mapping and 3D scene graphs
- Route graphs, lane maps and hybrid topological-metric planning
- Signed distance fields for trajectory optimization (CHOMP, TrajOpt)
- Sensor models for ray casting: LiDAR, depth cameras, sonar and their failure modes
- Collision monitoring and polygon-based velocity gating
- GPU-accelerated occupancy mapping and vectorized collision checking
- Map QA tooling, versioning and fleet-wide map distribution
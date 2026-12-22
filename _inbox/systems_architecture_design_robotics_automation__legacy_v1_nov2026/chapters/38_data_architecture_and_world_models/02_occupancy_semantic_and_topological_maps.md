## Occupancy, Semantic and Topological Maps


A robot's **map** is the persistent, queryable part of its world model: the spatial state that outlives any single sensor frame. Three representation families dominate robotics and automation systems:

- **Occupancy maps** record where space is free, occupied, or unknown. They are metric and geometric.
- **Semantic maps** record what things are: object classes, instances, room types, affordances, and relations.
- **Topological maps** record how places connect, as a graph of locations and traversable links.

Production systems rarely use one in isolation. They stack the three into a **layered map** where each layer serves different consumers: local planners, task planners, route planners, and fleet managers.

---

### Map Representations in a Robot World Model

**Key Points**

- A map is *state*. It is estimated from sensor data and a pose estimate, stored, versioned, and served to other subsystems.
- The three map families differ in **what they abstract away**. Occupancy keeps geometry and drops meaning. Semantics adds meaning to geometry. Topology drops geometry and keeps connectivity.
- Each family answers a different class of query:
  - Occupancy: "Is this cell blocked?"
  - Semantic: "Where is the nearest pallet?"
  - Topological: "Which sequence of places leads to the dock?"
- All layers must share a **common coordinate frame** (typically a `map` frame) and a consistent **map version**. Otherwise cross-layer references silently drift apart.

| Property | Occupancy Map | Semantic Map | Topological Map |
| --- | --- | --- | --- |
| Core data | Cell/voxel occupancy probability | Labels, instances, relations | Graph $G=(V,E,w)$ |
| Metric accuracy | High (resolution-bound) | Medium to high (inherits geometry) | Low or none (local metrics optional) |
| Memory growth | Area (2D) or volume (3D) | Number of objects/regions | Number of places |
| Primary consumers | Local planner, collision checking, localization | Task planner, HRI, language grounding | Global route planner, fleet manager |
| Typical update source | Range sensors (LiDAR, depth) | Camera/RGB-D + detector/segmenter | Derived from the other layers or pose graph |
| Main weakness | No meaning, no scalability to large 3D spaces at fine resolution | Perception errors, closed vocabulary | Loses geometric detail, brittle to environment change |

---

### Occupancy Maps

#### Definition and Probabilistic Formulation

An **occupancy grid** discretizes the environment into cells $m_i$. Each cell holds a belief $p(m_i \mid z_{1:t}, x_{1:t})$ that it is occupied, given sensor measurements $z_{1:t}$ and robot poses $x_{1:t}$. The standard assumption is that cells are **independent**, so the map posterior factorizes:

$$p(m \mid z_{1:t}, x_{1:t}) = \prod_i p(m_i \mid z_{1:t}, x_{1:t})$$

Each cell is updated with a **binary Bayes filter** in **log-odds** form, which turns repeated multiplication into addition and avoids numerical saturation near 0 and 1:

$$l(m_i \mid z_{1:t}, x_{1:t}) = l(m_i \mid z_{1:t-1}, x_{1:t-1}) + \log\frac{p(m_i \mid z_t, x_t)}{1 - p(m_i \mid z_t, x_t)} - l_0$$

where the prior log-odds are $l_0 = \log\frac{p(m_i)}{1-p(m_i)}$. With an uninformative prior $p(m_i)=0.5$, $l_0 = 0$. Probability is recovered from log-odds by:

$$p(m_i \mid \cdot) = 1 - \frac{1}{1 + e^{\,l}}$$

The term $\log\frac{p(m_i \mid z_t, x_t)}{1 - p(m_i \mid z_t, x_t)}$ is the **inverse sensor model**. In practice it takes two constants: $l_{hit}$ for the cell where a beam terminates and $l_{miss}$ for cells the beam traversed.

#### Inverse Sensor Model and Ray Casting

For each range measurement:

1. Transform the beam origin and endpoint into the map frame using the current pose estimate.
2. Convert both to cell indices.
3. Trace the cells between them with **Bresenham's line algorithm** (2D) or a voxel traversal such as Amanatides–Woo (3D).
4. Apply $l_{miss}$ to traversed cells and $l_{hit}$ to the endpoint cell (only if the beam returned a valid hit below max range).
5. **Clamp** log-odds to $[l_{min}, l_{max}]$ so the map stays adaptive. A cell that has been confidently occupied for a long time can still be revised after the obstacle moves.

OctoMap's commonly cited defaults are hit probability 0.7, miss probability 0.4, clamping thresholds 0.12 and 0.97, and an occupancy threshold of 0.5. Parameter names and defaults may vary by version and by package.

#### Resolution and Memory Budget

For a 2D grid of $W \times H$ meters at resolution $r$ meters per cell:

$$N_{cells} = \frac{W}{r}\cdot\frac{H}{r}$$

- A 100 m × 100 m floor at $r = 0.05$ m: $2000 \times 2000 = 4 \times 10^{6}$ cells, about 4 MB at 1 byte per cell.
- The same footprint in 3D, 10 m tall: $2000 \times 2000 \times 200 = 8 \times 10^{8}$ voxels, about 800 MB at 1 byte per voxel in a dense array.

The cubic growth of dense 3D storage is why hierarchical or sparse structures (octrees, hash-based voxel grids) are used in 3D. Halving $r$ quadruples 2D memory and octuples 3D memory.

#### Representation Variants

| Variant | Structure | Strengths | Limitations | Typical tools |
| --- | --- | --- | --- | --- |
| 2D occupancy grid | Dense array | Simple, fast, planner-friendly | No height information | slam_toolbox, Cartographer, Nav2 map_server |
| 2.5D elevation map | Height (and variance) per cell | Rough terrain, legged and mobile manipulators | Single surface per cell (no overhangs) | grid_map |
| 3D voxel grid | Dense or hashed voxels | Constant-time lookup | Memory grows cubically (dense) | Custom, voxel layers |
| OctoMap | Octree | Multi-resolution, compact for sparse space | Pointer-based, slower traversal | octomap |
| TSDF / ESDF | Signed-distance field per voxel | Smooth surfaces, direct distance queries for planners | Compute and memory cost | Voxblox, nvblox |
| Dynamic occupancy grid | Occupancy plus per-cell velocity/state | Tracks moving objects | More complex filtering | Research and automotive stacks |
| Continuous occupancy (GP, Hilbert maps) | Learned continuous function | Handles sparse data, no discretization | Higher compute | Research implementations |

#### Implementation Example: 2D Log-Odds Grid

**Example**

```python
import numpy as np


class OccupancyGrid2D:
    """Log-odds occupancy grid with Bresenham ray casting."""

    def __init__(self, width_m, height_m, resolution, origin=(0.0, 0.0),
                 p_hit=0.7, p_miss=0.4, p_clamp=(0.12, 0.97)):
        self.res = float(resolution)
        self.origin = np.asarray(origin, dtype=float)
        self.w = int(round(width_m / self.res))
        self.h = int(round(height_m / self.res))
        # l0 = 0  ->  p = 0.5  ->  "unknown"
        self.L = np.zeros((self.h, self.w), dtype=np.float32)
        logit = lambda p: float(np.log(p / (1.0 - p)))
        self.l_hit, self.l_miss = logit(p_hit), logit(p_miss)
        self.l_min, self.l_max = logit(p_clamp[0]), logit(p_clamp[1])

    def world_to_cell(self, x, y):
        return (int(np.floor((x - self.origin[0]) / self.res)),
                int(np.floor((y - self.origin[1]) / self.res)))

    def in_bounds(self, cx, cy):
        return 0 <= cx < self.w and 0 <= cy < self.h

    @staticmethod
    def bresenham(x0, y0, x1, y1):
        dx, dy = abs(x1 - x0), abs(y1 - y0)
        sx = 1 if x0 < x1 else -1
        sy = 1 if y0 < y1 else -1
        err = dx - dy
        while True:
            yield x0, y0
            if x0 == x1 and y0 == y1:
                return
            e2 = 2 * err
            if e2 > -dy:
                err -= dy
                x0 += sx
            if e2 < dx:
                err += dx
                y0 += sy

    def _update(self, cx, cy, delta):
        if self.in_bounds(cx, cy):
            self.L[cy, cx] = np.clip(self.L[cy, cx] + delta,
                                     self.l_min, self.l_max)

    def integrate_scan(self, pose, angles, ranges, max_range):
        """pose = (x, y, yaw) in the map frame; angles are sensor-relative."""
        x, y, yaw = pose
        c0 = self.world_to_cell(x, y)
        for a, r in zip(angles, ranges):
            is_hit = bool(np.isfinite(r) and r < max_range)
            r_eff = r if is_hit else max_range
            ex = x + r_eff * np.cos(yaw + a)
            ey = y + r_eff * np.sin(yaw + a)
            c1 = self.world_to_cell(ex, ey)
            cells = list(self.bresenham(c0[0], c0[1], c1[0], c1[1]))
            for cx, cy in cells[:-1]:
                self._update(cx, cy, self.l_miss)          # traversed = free evidence
            end_cx, end_cy = cells[-1]
            self._update(end_cx, end_cy,
                         self.l_hit if is_hit else self.l_miss)

    def probability(self):
        return 1.0 - 1.0 / (1.0 + np.exp(self.L))

    def to_ros_data(self, unknown_eps=1e-3):
        """Flatten to nav_msgs/OccupancyGrid.data semantics:
        -1 unknown, 0..100 occupancy probability, row-major (index = y*width + x)."""
        p = self.probability()
        known = np.abs(self.L) > unknown_eps
        return np.where(known, np.rint(p * 100.0), -1).astype(np.int8).flatten()


# Usage: a synthetic ring of walls 3 m from the robot
grid = OccupancyGrid2D(10.0, 10.0, 0.05, origin=(0.0, 0.0))
angles = np.linspace(-np.pi, np.pi, 360, endpoint=False)
ranges = np.full_like(angles, 3.0)
grid.integrate_scan((5.0, 5.0, 0.0), angles, ranges, max_range=8.0)
```

Single-cell convergence under repeated "hit" evidence, with clamping at $p = 0.97$:

```python
import numpy as np

l_hit, l_max = np.log(0.7 / 0.3), np.log(0.97 / 0.03)
l = 0.0
for k in range(1, 6):
    l = min(l + l_hit, l_max)
    print(k, round(float(1.0 / (1.0 + np.exp(-l))), 3))
```

**Output**

```text
1 0.7
2 0.845
3 0.927
4 0.967
5 0.971
```

The fifth update would push the log-odds past the clamp, so the probability saturates at about 0.971 instead of continuing toward 1.0.

#### Interfaces: ROS 2 OccupancyGrid and map_server

In ROS 2, a 2D grid is carried by `nav_msgs/msg/OccupancyGrid`:

- `info` (`MapMetaData`): `resolution` (m/cell), `width`, `height`, and `origin` (pose of cell (0,0) in the map frame).
- `data` (`int8[]`): row-major, with `-1` for unknown and `0`–`100` for occupancy probability.

The map is conventionally published on `/map` with **reliable** reliability and **transient-local** durability, so late-joining subscribers still receive the last map. A static map is described on disk by a YAML file plus an image:

```yaml
image: warehouse.pgm
mode: trinary
resolution: 0.05
origin: [-12.0, -8.5, 0.0]
negate: 0
occupied_thresh: 0.65
free_thresh: 0.25
```

Pixels whose occupancy probability exceeds `occupied_thresh` are treated as occupied, and pixels below `free_thresh` as free. Parameter names and available modes depend on the `nav2_map_server` version.

#### From Occupancy to Costmaps

Planners usually consume a **costmap** derived from the occupancy grid, not the raw grid. A costmap is composed of **layers**: static (from the prior map), obstacle (live sensor data), and inflation. The inflation layer assigns decaying cost around obstacles so paths keep a safety margin. In Nav2's inflation layer the cost at distance $d$ from an obstacle, beyond the robot's inscribed radius $r_{ins}$, follows:

$$cost(d) = (C_{ins} - 1)\, e^{-\kappa\,(d - r_{ins})}$$

where $C_{ins}=253$ is the inscribed-obstacle cost value and $\kappa$ is `cost_scaling_factor`. Larger $\kappa$ makes cost fall off faster, producing paths that hug obstacles more closely.

```yaml
local_costmap:
  local_costmap:
    ros__parameters:
      update_frequency: 5.0
      rolling_window: true
      width: 3
      height: 3
      resolution: 0.05
      plugins: ["voxel_layer", "inflation_layer"]
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55
```

#### Failure Modes

- **Pose drift.** Occupancy updates are only as good as the pose estimate. Drift smears walls and doubles them. Submap-based SLAM re-renders the grid after loop closures.
- **Dynamic obstacles.** People and vehicles leave "ghost" occupied trails unless clamping, decay, or dynamic-object filtering is applied.
- **Unknown vs. free.** Treating unknown cells as free is a common source of collisions. Planners should treat unknown space explicitly (conservatively or via exploration logic).
- **Specular and transparent surfaces.** Glass, mirrors, and black materials produce missing or false returns in LiDAR and depth sensors.
- **Cell independence assumption.** It is a simplification, and neighboring cells are in reality correlated. [Inference] Overconfident probabilities can result when many correlated measurements are treated as independent.

---

### Semantic Maps

#### Levels of Semantic Representation

A **semantic map** augments spatial structure with meaning. Representations differ in granularity:

1. **Dense semantic labeling.** Each cell or voxel stores a class distribution, such as a per-voxel "floor / wall / shelf / person" posterior. This is the most direct extension of an occupancy grid.
2. **Object-level maps.** A set of instances, each with class, pose, extent (bounding box or point cloud), confidence, and timestamps.
3. **Place and region semantics.** Labeled regions (room, corridor, loading dock, charging bay) typically stored as polygons or sets of topological nodes.
4. **Scene graphs.** A hierarchical graph whose nodes are layered entities (mesh/voxels → objects → places → rooms → buildings) and whose edges are relations such as `contains`, `adjacent_to`, `on_top_of`, or `connected_by`. Formally, a layered graph $\mathcal{G}=(\mathcal{V},\mathcal{E})$ with $\mathcal{V}=\bigcup_k \mathcal{V}_k$ across layers $k$ and edges both within a layer and between adjacent layers.

#### Fusion Pipeline

1. **Perception.** A detector or segmenter produces class probabilities per detection or per pixel from RGB or RGB-D frames.
2. **Geometric lifting.** Depth (or LiDAR projection) plus camera intrinsics and extrinsics map pixels to 3D points. The pose estimate transforms them into the map frame.
3. **Data association.** Each detection is matched to an existing instance by centroid distance, 3D IoU, or embedding similarity. Assignment is commonly solved with the Hungarian algorithm under a **gating** threshold.
4. **Fusion.** The matched instance's class posterior and geometry are updated. Unmatched detections spawn new instances.
5. **Persistence and storage.** Instances are written to a store with timestamps, observation counts, and map version.

#### Recursive Bayesian Label Fusion

For an instance with class variable $c \in \{1,\dots,K\}$ and detector outputs $z_t$ at time $t$, a naive-Bayes recursive update with conditionally independent observations is:

$$P(c \mid z_{1:t}) \;\propto\; P(z_t \mid c)\,P(c \mid z_{1:t-1})$$

In log space this becomes an additive update followed by normalization, which avoids underflow for many observations. Detector softmax outputs are typically used in place of true likelihoods $P(z_t \mid c)$. [Inference] Because softmax scores are often poorly calibrated and successive frames of the same object are strongly correlated, the fused posterior tends to become overconfident. Calibration (for example, temperature scaling) or discounting repeated observations can mitigate this.

#### Open-Vocabulary Semantic Maps

Closed-set maps are limited to the detector's training classes. A newer family of methods stores **vision-language embeddings** (for example CLIP-style features) per point, voxel, or object, so the map can be queried with free-form text such as "the blue toolbox near the door." Representative research directions include language-grounded map construction (VLMaps), object-centric open-vocabulary scene graphs (ConceptGraphs), and hierarchical open-vocabulary scene graphs. These systems evolve quickly, so verify current capabilities, licenses, and compute requirements against each project's repository before adopting one. Typical architectural costs are:

- Higher memory per element (feature vectors of hundreds of dimensions).
- GPU inference to build and query the map.
- Query-time similarity search, often accelerated with an approximate nearest-neighbor index.

#### Implementation Example: Object-Level Semantic Map

**Example**

```python
from dataclasses import dataclass
import numpy as np
from scipy.optimize import linear_sum_assignment

CLASSES = ["pallet", "forklift", "person", "shelf", "door"]


def _normalize(logp):
    return logp - np.logaddexp.reduce(logp)


@dataclass
class ObjectInstance:
    oid: int
    centroid: np.ndarray      # (3,) in the map frame
    log_probs: np.ndarray     # (K,) normalized log class posterior
    n_obs: int = 1
    last_seen: float = 0.0

    @property
    def probs(self):
        return np.exp(self.log_probs)

    @property
    def label(self):
        return CLASSES[int(np.argmax(self.log_probs))]


class SemanticObjectMap:
    def __init__(self, gate_m=0.75, eps=1e-6):
        self.objects = {}
        self.next_id = 0
        self.gate = gate_m
        self.eps = eps

    def _spawn(self, centroid, class_probs, t):
        lp = _normalize(np.log(np.asarray(class_probs, float) + self.eps))
        self.objects[self.next_id] = ObjectInstance(
            self.next_id, np.asarray(centroid, float), lp, 1, t)
        self.next_id += 1

    def integrate(self, detections, t):
        """detections: list of (centroid_xyz_in_map_frame, class_prob_vector)."""
        ids = list(self.objects.keys())
        matched = set()
        if ids and detections:
            cost = np.array([
                [np.linalg.norm(self.objects[i].centroid - np.asarray(d[0], float))
                 for d in detections] for i in ids])
            cost[cost > self.gate] = 1e6                 # gating
            rows, cols = linear_sum_assignment(cost)     # Hungarian assignment
            for r, c in zip(rows, cols):
                if cost[r, c] >= 1e6:
                    continue
                obj = self.objects[ids[r]]
                centroid, probs = detections[c]
                obj.log_probs = _normalize(
                    obj.log_probs + np.log(np.asarray(probs, float) + self.eps))
                obj.n_obs += 1
                alpha = 1.0 / obj.n_obs                  # running mean of position
                obj.centroid = (1 - alpha) * obj.centroid + alpha * np.asarray(centroid, float)
                obj.last_seen = t
                matched.add(c)
        for c, (centroid, probs) in enumerate(detections):
            if c not in matched:
                self._spawn(centroid, probs, t)


m = SemanticObjectMap()
m.integrate([([2.0, 1.0, 0.4], [0.6, 0.1, 0.1, 0.1, 0.1])], t=0.0)
m.integrate([([2.1, 1.05, 0.4], [0.7, 0.05, 0.05, 0.1, 0.1])], t=1.0)
obj = m.objects[0]
print(obj.label, np.round(obj.probs, 3), obj.n_obs)
```

**Output**

```text
pallet [0.933 0.011 0.011 0.022 0.022] 2
```

The two observations agree on "pallet", so the posterior sharpens from 0.6 to about 0.933. The instance centroid becomes approximately (2.05, 1.025, 0.4).

#### Using Semantics in Planning

Semantic labels can modulate **costmap layers**, speed limits, and behavior selection. The values below are design examples, not universal settings:

| Semantic class | Planning effect (example) |
| --- | --- |
| Person | Large inflation radius, reduced speed, prefer yielding behavior |
| Static pallet / rack | Lethal obstacle, normal inflation |
| Forklift / moving vehicle | Predictive keep-out zone, treat as dynamic |
| Glass wall / door pane | Mark lethal even if LiDAR returns are missing |
| Ramp / threshold | Traversable with speed cap and orientation constraint |
| Restricted zone (region label) | Forbidden or requires authorization |

#### Failure Modes

- **Perception error propagation.** Misclassified objects become persistent map entries until contradicted.
- **Association errors.** Two nearby identical objects can merge into one, or one object can split into two across viewpoints.
- **Semi-static objects.** Pallets, chairs, and parked carts move on timescales of hours to days, so they need explicit lifetimes (see Dynamics and Persistence).
- **Taxonomy drift.** Changing class definitions across model versions invalidates stored labels unless a versioned label schema and migration path exist.

---

### Topological Maps

#### Graph Formalism

A **topological map** is a weighted graph:

$$G = (V, E, w), \qquad w : E \rightarrow \mathbb{R}_{>0}$$

- **Nodes** $V$ represent distinctive places: junctions, doors, rooms, docking stations, aisle intersections, or visual keyframes.
- **Edges** $E$ represent traversability between places, annotated with cost $w$ (length, expected time, risk), direction, speed limits, width, and allowed vehicle types.
- Nodes may carry a **local metric anchor** (pose in the map frame) or a **local submap**. Such maps are called **hybrid topological-metric** maps.

#### Construction Methods

| Method | How it works | Notes |
| --- | --- | --- |
| Manual / authored graph | Engineers define nodes and edges (often via a GUI over a floor plan) | Dominant in industrial AGV/AMR fleets, fully controlled |
| Generalized Voronoi Diagram (GVD) / medial-axis skeleton | Skeletonize free space of an occupancy grid, take junctions and endpoints as nodes | Automatic, maximizes clearance, can produce spurious branches |
| Visibility graph | Connect obstacle vertices that are mutually visible | Shortest paths in polygonal environments, hugs obstacles |
| Probabilistic roadmap (PRM) | Sample free configurations and connect nearby pairs with collision-free edges | Generic, suitable beyond 2D |
| Appearance-based | Nodes are image/place descriptors, edges are observed transitions (as in FAB-MAP-style appearance SLAM) | No metric map required, relies on place recognition |
| Pose-graph derived | Keyframes from SLAM become nodes, odometry/loop closures become edges | Naturally consistent with the SLAM backend |
| Lane graph / HD map | Lanes as directed edges with connectivity and rules (Lanelet2, OpenDRIVE) | Used in autonomous driving |

#### Implementation Example: Skeleton-Based Topological Graph

**Example**

```python
import numpy as np
import networkx as nx
from scipy import ndimage as ndi
from skimage.morphology import skeletonize

OFFSETS = [(-1, -1), (-1, 0), (-1, 1), (0, -1), (0, 1), (1, -1), (1, 0), (1, 1)]


def skeleton_to_graph(skel, resolution, origin=(0.0, 0.0)):
    """Contract a pixel skeleton into a graph whose nodes are junctions/endpoints."""
    pix = set(zip(*[a.tolist() for a in np.nonzero(skel)]))

    def nbrs(p):
        return [(p[0] + dy, p[1] + dx) for dy, dx in OFFSETS
                if (p[0] + dy, p[1] + dx) in pix]

    key = {p for p in pix if len(nbrs(p)) != 2}      # endpoints (1) and junctions (>=3)
    G = nx.Graph()
    for p in key:
        G.add_node(p, pos=(origin[0] + (p[1] + 0.5) * resolution,
                           origin[1] + (p[0] + 0.5) * resolution))
    seen = set()
    for start in key:
        for first in nbrs(start):
            if (start, first) in seen:
                continue
            path, prev, cur = [start, first], start, first
            while cur not in key:                    # degree-2 pixels have exactly one forward neighbor
                nxt = [q for q in nbrs(cur) if q != prev]
                if not nxt:
                    break
                prev, cur = cur, nxt[0]
                path.append(cur)
            seen.add((start, first))
            if cur in key and cur != start:
                seen.add((cur, path[-2]))
                length = sum(np.hypot(a[0] - b[0], a[1] - b[1])
                             for a, b in zip(path[:-1], path[1:])) * resolution
                G.add_edge(start, cur, weight=length)
    return G


def extract_topological_graph(occ, resolution, origin=(0.0, 0.0),
                              free_thresh=25, min_clearance_m=0.4):
    """occ: 2D int8 array with ROS OccupancyGrid semantics (-1 unknown, 0..100)."""
    free = (occ >= 0) & (occ <= free_thresh)
    clearance = ndi.distance_transform_edt(free) * resolution
    skel = skeletonize(clearance >= min_clearance_m)  # centerline of safely traversable space
    return skeleton_to_graph(skel, resolution, origin)


def route(G, start_xy, goal_xy):
    pos = nx.get_node_attributes(G, "pos")
    dist = lambda a, b: float(np.hypot(pos[a][0] - pos[b][0], pos[a][1] - pos[b][1]))
    nearest = lambda p: min(G.nodes, key=lambda n: np.hypot(pos[n][0] - p[0], pos[n][1] - p[1]))
    s, g = nearest(start_xy), nearest(goal_xy)
    return nx.astar_path(G, s, g, heuristic=dist, weight="weight")
```

Known limitations of this sketch:

- 8-connected skeletons often produce **clusters** of adjacent junction pixels, so merge nodes within a small radius in a post-processing step.
- Parallel chains between the same two nodes overwrite each other in `nx.Graph`. Use `nx.MultiGraph` if you need them.
- Isolated loops with no junction or endpoint pixel are not captured.
- Short spurious branches should be pruned by a minimum-length rule.

#### Planning on Graphs

Global route planning on a topological map uses **Dijkstra's algorithm** or **A***, with evaluation function:

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the accumulated edge cost from the start and $h(n)$ is a heuristic estimate to the goal. A straight-line (Euclidean) heuristic is admissible when edge costs are at least the straight-line distance between their endpoints. Costs can also encode time, energy, traffic congestion, or risk, in which case the heuristic must be rescaled to remain admissible.

A common architecture is **hierarchical planning**: the topological planner selects a sequence of nodes, and a metric local planner on the occupancy/costmap layer drives between consecutive nodes while avoiding dynamic obstacles.

#### Place Recognition and Loop Closure

Appearance-based topological mapping depends on recognizing previously visited places. Typical approaches include bag-of-visual-words methods (DBoW2-style) and learned global descriptors (NetVLAD-style), followed by geometric verification. Recognized loops add edges (or constraints in a pose graph). Errors here are costly: a **false positive** loop closure can corrupt the graph's connectivity or the pose graph, so systems favor high precision over recall.

#### Fleet-Level Graph Standards

In industrial automation, topological graphs are often the contract between a **fleet manager** and vehicles:

- **VDA 5050** is a standard interface for AGV/AMR communication in which a master control sends *orders* composed of ordered **nodes** and **edges** to vehicles.
- **Open-RMF** uses **navigation graphs** (lanes and waypoints) for traffic scheduling and conflict avoidance across heterogeneous robots.

These graphs usually carry per-edge attributes (speed limit, direction, vehicle class) and enable reservation of shared resources such as narrow aisles and intersections. Specific schema fields depend on the standard's version.

#### Failure Modes

- **Environment change.** Moved racks or blocked aisles invalidate edges. Authored graphs need explicit blocking/unblocking and re-validation.
- **Granularity mismatch.** Too few nodes make local detours impossible. Too many make planning and fleet coordination expensive.
- **Metric blindness.** A pure topological map cannot answer "does this vehicle fit through that gap?" unless edges carry width and clearance annotations.
- **Perceptual aliasing.** Repetitive environments (identical aisles) cause false place matches.

---

### Integrating the Three: Layered Map Architecture

A robust design treats each representation as a **layer** of one logical map. Layers share the same frame and map version, are produced by different pipelines, and are linked by stable identifiers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Layered map architecture (svg_diagram)">
<title>Layered Map Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Layered Map Architecture (svg_diagram)</text>
<rect x="40" y="50" width="480" height="90" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="280" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Topological Layer: graph G = (V, E, w)</text>
<text x="280" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Nodes: places, doors, junctions. Edges: traversability, cost, limits</text>
<text x="280" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Queries: Dijkstra / A* routes</text>
<rect x="40" y="160" width="480" height="90" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="280" y="188" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Semantic Layer: objects, regions, relations</text>
<text x="280" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Instances with class posterior, room labels, affordances</text>
<text x="280" y="230" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Queries: find, contains, adjacent_to</text>
<rect x="40" y="270" width="480" height="90" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="280" y="298" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#0f172a">Metric Occupancy Layer: grid / voxel / costmap</text>
<text x="280" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Log-odds cells: free, occupied, unknown; inflation</text>
<text x="280" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1e293b">Queries: cell state, collision check, distance to obstacle</text>
<rect x="40" y="380" width="480" height="40" rx="8" fill="#e2e8f0" stroke="#475569" stroke-width="2" />
<text x="280" y="405" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Sensors, SLAM / localization, detection and segmentation</text>
<line x1="280" y1="380" x2="280" y2="362" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="270" x2="280" y2="252" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="280" y1="160" x2="280" y2="142" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="570" y="70" width="170" height="50" rx="8" fill="#f1f5f9" stroke="#334155" stroke-width="2" />
<text x="655" y="100" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Global Route Planner</text>
<rect x="570" y="180" width="170" height="50" rx="8" fill="#f1f5f9" stroke="#334155" stroke-width="2" />
<text x="655" y="210" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Task Planner</text>
<rect x="570" y="290" width="170" height="50" rx="8" fill="#f1f5f9" stroke="#334155" stroke-width="2" />
<text x="655" y="320" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Local Planner / Localization</text>
<line x1="520" y1="95" x2="568" y2="95" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="205" x2="568" y2="205" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="520" y1="315" x2="568" y2="315" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
</svg>

```mermaid
flowchart LR
    LIDAR["2D/3D LiDAR scans"] --> ISM["Inverse sensor model + ray casting"]
    POSE["Pose estimate from SLAM / localization"] --> ISM
    ISM --> OCC["Occupancy layer (log-odds)"]
    CAM["RGB-D / camera"] --> SEG["Detection and segmentation"]
    SEG --> ASSOC["Data association + Bayesian label fusion"]
    POSE --> ASSOC
    ASSOC --> SEM["Semantic layer (objects, regions)"]
    OCC --> SKEL["Free-space skeletonization / roadmap"]
    SKEL --> TOPO["Topological layer (graph)"]
    SEM -->|"region labels, landmarks"| TOPO
    OCC -->|"costmap"| LOCAL["Local planner / controller"]
    TOPO -->|"route"| GLOBAL["Global route planner"]
    SEM -->|"queries"| TASK["Task planner"]
```

#### Cross-Layer Linkage Schema

Layers reference each other by **stable IDs**, never by array index or pixel position alone:

```json
{
  "map_id": "warehouse_a",
  "map_version": 42,
  "frame_id": "map",
  "occupancy": {
    "uri": "maps/warehouse_a/v42/grid.pgm",
    "resolution": 0.05,
    "origin": [-12.0, -8.5, 0.0]
  },
  "topology": {
    "nodes": [
      {"id": "N17", "xy": [10.2, 3.4], "region_id": "R_dock_01", "type": "junction"},
      {"id": "N18", "xy": [16.5, 3.4], "region_id": "R_pack_02", "type": "station"}
    ],
    "edges": [
      {"id": "E17_18", "from": "N17", "to": "N18", "length_m": 6.3,
       "max_speed_mps": 1.2, "bidirectional": true}
    ]
  },
  "semantic": {
    "regions": [
      {"id": "R_dock_01", "label": "loading_dock", "polygon": [[8.0, 1.0], [12.0, 1.0], [12.0, 6.0], [8.0, 6.0]]},
      {"id": "R_pack_02", "label": "packing_station", "polygon": [[15.0, 1.0], [19.0, 1.0], [19.0, 6.0], [15.0, 6.0]]}
    ],
    "objects": [
      {"id": 311, "class": "pallet", "class_conf": 0.93, "centroid": [9.4, 2.7, 0.4],
       "region_id": "R_dock_01", "last_seen": "2026-10-06T08:15:00Z"}
    ]
  }
}
```

#### Worked Example: "Bring pallet 311 to the packing station"

1. **Task planner (semantic query).** Look up object 311, which lies in region `R_dock_01`. Look up the region labeled `packing_station`, which is `R_pack_02`.
2. **Route planner (topological query).** Map the robot's current position and each region to the nearest or containing graph node (`N17`, `N18`), then run A* over edge costs, excluding edges currently marked blocked.
3. **Local planner (occupancy/costmap).** Follow the route node to node, using the live costmap for collision avoidance. Semantic classes (for example "person") inflate cost dynamically.
4. **Feedback.** Observations during execution update the occupancy layer, the object instance (pose, confidence), and possibly edge status, all under a new map revision.

#### Storage and Serving

- **Occupancy:** image or tiled binary blobs in object storage, with the active region held in memory. A rolling window is common for local costmaps.
- **Semantic objects and regions:** a relational or spatial database (for example PostgreSQL with PostGIS) supports geometric and attribute queries. Embedding vectors (open-vocabulary maps) may need a vector index.
- **Topology:** an in-memory graph for planning, persisted as a relational table or graph database.
- **Serving:** expose each layer through a well-defined interface (topics for streaming state, services/actions for queries). A static `/map` should use transient-local durability so late subscribers get the latest version.
- **Versioning:** every layer revision carries `map_version`. A consumer holding a route computed on version 41 must detect and handle a version-42 map.

#### Consistency Rules

- Define one authoritative frame (`map`) and publish transforms through the robot's transform tree (TF2 in ROS 2).
- After a loop closure that shifts submaps, re-project semantic objects and topology node poses, or anchor them to keyframes/submaps instead of absolute coordinates.
- Validate referential integrity on every write (no node pointing to a deleted region, no object in a nonexistent region).

---

### Dynamics, Persistence and Map Lifecycle

Environments change at different timescales, so each layer needs its own **forgetting policy**:

| Timescale | Example | Handling |
| --- | --- | --- |
| Seconds | People, forklifts | Dynamic-object filtering, rolling-window costmap, clamped log-odds |
| Minutes to hours | Parked carts, temporary barriers | Occupancy decay, semantic lifetimes with re-observation |
| Days to weeks | Rearranged racks, pallet stacks | Semi-static object tracking, periodic re-survey |
| Months or longer | Layout renovations | Versioned map releases, graph re-authoring |

A simple occupancy decay toward the prior is:

$$l_t \leftarrow \lambda\, l_{t-1}, \qquad 0 < \lambda < 1$$

applied to cells outside the current sensor field of view. This gradually returns unobserved cells toward "unknown." [Inference] The right $\lambda$ depends on the environment's change rate and has to be tuned empirically.

For semantic objects, a common policy is to track `last_seen` and the count of recent *missed detections* in the sensor's view. Remove or down-weight an instance when it should have been visible but was repeatedly not detected.

---

### Evaluation Metrics

| Layer | Metric | What it measures |
| --- | --- | --- |
| Occupancy | Precision/recall or IoU of occupied cells vs. ground truth | Geometric correctness |
| Occupancy | Brier score or calibration curve of cell probabilities | Probability calibration |
| Occupancy (SLAM) | Absolute trajectory error of the pose estimate | Upstream pose quality driving map quality |
| Semantic | mIoU (dense labels), instance precision/recall (objects) | Labeling and instance correctness |
| Semantic | Expected calibration error | Confidence reliability |
| Semantic | Association accuracy / ID switches | Instance consistency over time |
| Topological | Path-length ratio vs. metric optimal path | Route efficiency |
| Topological | Connectivity agreement with ground-truth traversability | Graph correctness |
| Topological | Place-recognition precision-recall | Loop closure reliability |

---

### Design Trade-offs and Selection Guide

| Requirement | Recommended emphasis |
| --- | --- |
| Safe obstacle avoidance in cluttered, changing spaces | Occupancy/costmap layers with fast updates |
| Large facility with fleet traffic management | Authored topological graph (VDA 5050 / RMF-style) over a metric base map |
| Natural-language or object-centric tasking ("fetch the toolbox") | Semantic object map or scene graph, possibly open-vocabulary |
| Rough outdoor terrain, legged or tracked robots | 2.5D elevation maps or TSDF/ESDF-based maps |
| Limited compute and memory | 2D grid, sparse semantics, small graph |
| Long-term deployment with layout changes | Versioned layers with per-layer forgetting policies |

---

### Common Pitfalls

- **Treating the occupancy grid as ground truth.** It is a probabilistic estimate conditioned on pose and sensor models.
- **Mixing coordinate frames or resolutions.** Off-by-half-cell origin errors and swapped row/column conventions are frequent bugs. Define the cell-center convention once and test it.
- **Ignoring unknown space.** Planning through unknown cells without a policy is unsafe.
- **Over-trusting semantic confidence.** Uncalibrated detector scores yield overconfident fused beliefs.
- **Stale references.** A semantic object pointing to a region ID or a graph edge that no longer exists after a re-map.
- **Over-fine graphs.** Dense topological graphs lose the planning-speed advantage that motivates them.
- **No ownership of updates.** Without clear single-writer rules per layer, concurrent updates (SLAM, perception, operator edits) produce inconsistent maps. Behavior varies by system design, so define write ownership explicitly.

---

**Conclusion**

Occupancy, semantic, and topological maps are complementary abstractions of the same environment. Occupancy maps give robots safe, metric, probabilistic knowledge of free and blocked space. Semantic maps ground that space in objects, regions, and relations that tasks can refer to. Topological maps compress navigable space into a graph suited to long-range routing and fleet coordination. A well-designed world model keeps the three as separate, versioned layers in a shared frame. They are linked by stable identifiers, updated by pipelines with explicit ownership and forgetting policies, and served through narrow, query-oriented interfaces.

**Related Topics**

- Simultaneous Localization and Mapping (SLAM) back-ends: pose graphs, submaps, and loop closure
- Signed distance fields (TSDF/ESDF) and mesh-based dense mapping
- 3D scene graphs and open-vocabulary scene representations
- Dynamic and lifelong mapping: change detection, semi-static object modeling
- Costmap layering and plugin design in navigation stacks
- Map servers, tiling, and versioning for fleet-scale deployments
- Fleet traffic management: VDA 5050 and Open-RMF navigation graphs
- Place recognition and appearance-based topological SLAM
- Uncertainty calibration for perception-to-map pipelines
- Map evaluation benchmarks and ground-truth generation
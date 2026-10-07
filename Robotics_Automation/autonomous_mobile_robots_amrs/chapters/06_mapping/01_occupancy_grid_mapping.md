## Occupancy Grid Mapping

### Overview

Occupancy grid mapping is a widely used spatial representation technique in which the environment is discretized into a regular grid of cells, and each cell maintains a probabilistic estimate of whether it is occupied by an obstacle, free space, or unknown. For Autonomous Mobile Robots (AMRs), occupancy grids serve as a foundational map representation for both global path planning and local obstacle avoidance, offering a computationally straightforward, sensor-agnostic way to accumulate spatial information from range-finding sensors (LiDAR, sonar, depth cameras) over time into a single, queryable environment model.

### Core Representation

An occupancy grid divides the environment into a regular array of cells (typically 2D for ground-based AMR navigation, though 3D voxel grids are used for aerial or more complex terrain applications). Each cell $m_i$ stores a probability value $p(m_i)$ representing the estimated likelihood that the cell is occupied:

$$p(m_i) \in [0, 1]$$

**Key Points**

- A value near $1$ indicates high confidence the cell is occupied (an obstacle).
- A value near $0$ indicates high confidence the cell is free space (traversable).
- A value near $0.5$ indicates the cell's occupancy status is unknown or unobserved — the map has not yet accumulated sufficient sensor evidence to determine its state.
- Cell resolution (physical size, e.g., 5 cm or 10 cm per cell) trades off map fidelity against memory and computational cost: finer resolution captures more detail but requires substantially more storage and processing, particularly for large environments.

### The Binary Bayes Filter

The standard mathematical approach for updating occupancy probability as new sensor measurements arrive is the binary Bayes filter, applied independently to each grid cell. Rather than working directly with probabilities, it is computationally convenient to work with the log-odds representation:

$$l_i = \log\left(\frac{p(m_i)}{1 - p(m_i)}\right)$$

Given a new sensor measurement $z_k$, the log-odds of cell $m_i$ is updated additively:

$$l_i^{(k)} = l_i^{(k-1)} + \log\left(\frac{p(m_i \mid z_k)}{1 - p(m_i \mid z_k)}\right) - l_0$$

Where $l_0$ is the prior log-odds (typically corresponding to $p = 0.5$, representing no prior information), and $p(m_i \mid z_k)$ is the inverse sensor model — the probability that the cell is occupied given the specific sensor reading observed.

**Key Points**

- The log-odds form is preferred computationally because it converts probability updates into simple additions rather than multiplications, and naturally avoids numerical issues at the extremes ($p$ near 0 or 1) that can arise when working directly with probabilities.
- This update rule assumes each grid cell's occupancy is independent of every other cell — a simplifying assumption, since in reality neighboring cells are often correlated (a wall doesn't stop abruptly at a single cell boundary), but one that makes the mapping problem tractable at scale.
- Converting back from log-odds to probability when needed: $p(m_i) = 1 - \frac{1}{1 + e^{l_i}}$.

### Inverse Sensor Models

The inverse sensor model describes, for a given raw sensor measurement, how the occupancy probability of cells along and beyond the sensor's line of sight should be updated. This differs from a "forward" sensor model (which predicts what measurement a sensor *should* report given a known map) — the inverse model instead answers "given this measurement, what does it tell us about the map."

#### LiDAR/Range-Finder Inverse Sensor Model

For a single range-finder beam reporting a measured distance $d$ to the nearest obstacle along its ray:

```mermaid
flowchart LR
    A["Sensor Origin"] -->|"Ray path (free space)"| B["Cells along ray,<br/>before measured distance d:<br/>marked as FREE<br/>(probability decreased)"]
    B --> C["Cell at measured<br/>distance d:<br/>marked as OCCUPIED<br/>(probability increased)"]
    C --> D["Cells beyond d<br/>(occluded):<br/>UNKNOWN, not updated"]
```

**Key Points**

- All cells the ray passes through *before* reaching the measured obstacle distance are updated toward "free," since the sensor's ability to see through to distance $d$ implies no obstacle exists closer than that.
- The cell at (or near) the measured distance itself is updated toward "occupied."
- Cells *beyond* the measured distance are typically left unchanged (remaining at their prior/unknown state), since the sensor has no information about what lies behind the detected obstacle — the ray is occluded beyond that point.
- The strength of each update (how much the log-odds shifts per observation) is a tunable parameter, often calibrated based on the specific sensor's known reliability characteristics, as previously established under sensor noise characterization.

### Map Construction Pipeline

```mermaid
flowchart TD
    A["Robot Pose Estimate<br/>(from localization/odometry)"] --> D["Ray Casting:<br/>Project sensor rays<br/>into global map frame"]
    B["Range Sensor Data<br/>(LiDAR scan)"] --> D
    D --> E["Apply Inverse Sensor<br/>Model per ray"]
    E --> F["Update Log-Odds for<br/>each affected grid cell"]
    F --> G["Accumulated<br/>Occupancy Grid Map"]
    G -.used for.-> H["Path Planning &<br/>Obstacle Avoidance"]
```

Building an occupancy grid requires both accurate range sensor data *and* an accurate estimate of the robot's own pose at the time each measurement was taken, since each ray must be correctly projected from the sensor's position and orientation into the shared global map frame — an inaccurate pose estimate directly corrupts the resulting map, causing features like walls to appear blurred, duplicated, or misaligned ("ghosting").

### 2D vs. 3D Occupancy Grids

| Property | 2D Occupancy Grid | 3D Occupancy Grid (Voxel Grid) |
| --- | --- | --- |
| Cell unit | Grid cell (area) | Voxel (volume) |
| Memory scaling | Scales with area | Scales with volume — substantially higher for large environments |
| Common use | Ground-based AMR indoor/outdoor navigation on relatively flat terrain | Aerial robots, complex 3D terrain, multi-level structures |
| Common implementation | Simple 2D array or grid-based library | Octree-based structures (e.g., OctoMap) for memory efficiency |

For ground-based AMRs operating on flat or gently sloped terrain, a 2D occupancy grid (typically representing a horizontal slice at the robot's approximate height, or a projection of relevant obstacle heights) is usually sufficient and substantially more memory- and compute-efficient than a full 3D representation.

### OctoMap and Memory-Efficient 3D Representations

For applications genuinely requiring 3D spatial reasoning, storing a full dense 3D grid becomes memory-prohibitive for large environments, since memory scales with volume rather than area. OctoMap, a widely used 3D mapping framework, addresses this using an octree data structure: large uniform regions (entirely free space, or entirely unknown) are represented compactly as large tree nodes, while only regions with fine-grained detail (near obstacle boundaries) are subdivided into smaller nodes — providing substantial memory savings compared to a uniform dense voxel grid while retaining the same underlying probabilistic occupancy update principles described above.

### Occupancy Grids for Path Planning

Once constructed, an occupancy grid map directly supports path planning algorithms by providing a queryable representation of traversable versus obstructed space:

- **Costmaps**: many navigation stacks (e.g., ROS's `costmap_2d`) extend the basic occupied/free/unknown occupancy grid into a costmap, which adds inflation around detected obstacles (representing the robot's physical footprint and a safety margin) and may incorporate additional cost layers (e.g., preferred travel zones, keep-out areas).
- **Grid-based planners**: algorithms such as A* or Dijkstra's algorithm can operate directly on the occupancy grid's cell structure, treating each free cell as a graph node connected to its neighbors, with occupied cells excluded from the traversable graph.
- **Unknown space handling**: navigation systems must explicitly decide how to treat unknown (unobserved) cells — treating them as freely traversable risks driving into unmapped obstacles, while treating them as obstacles prevents the robot from exploring or planning through legitimately unmapped-but-open areas; this decision is a key design consideration especially for frontier-based exploration strategies.

### Relationship to SLAM

Occupancy grid mapping is typically one half of the broader Simultaneous Localization and Mapping (SLAM) problem: SLAM jointly estimates both the robot's trajectory (localization) and the map itself, since accurate mapping requires accurate pose estimates, and (in many SLAM formulations) accurate localization within a partially built map benefits from matching new sensor data against the accumulated map. Occupancy-grid-based SLAM approaches (as opposed to feature-based or landmark-based SLAM) directly build and refine the occupancy grid as part of the overall estimation process, commonly using particle filter-based approaches (such as grid-based FastSLAM variants) to jointly represent trajectory uncertainty and maintain a consistent map.

### Limitations

- **Independence assumption**: treating each cell as independently updated ignores real spatial correlation between neighboring cells, which is a simplifying approximation rather than a physically accurate model of how obstacles actually occupy space.
- **Static world assumption**: the basic occupancy grid formulation assumes a static environment; dynamic obstacles (moving people, other vehicles) violate this assumption and require either separate dynamic obstacle tracking layers or specialized dynamic occupancy grid extensions.
- **Resolution/memory tradeoff**: fine resolution needed for precise navigation in cluttered environments can become memory- and compute-prohibitive for very large mapped areas, particularly in naive dense grid implementations without techniques like octree compression.
- **Pose estimate dependency**: map quality is fundamentally limited by the accuracy of the robot pose estimate used when incorporating each sensor measurement — errors in localization directly propagate into map distortion, a coupling that is central to why mapping and localization are so often addressed jointly (SLAM) rather than treated as fully independent problems.
- [Inference] The specific resolution, update parameters, and dynamic-obstacle handling strategy appropriate for a given deployment generally depend on the specific environment scale, clutter, and dynamics involved, and are typically tuned for the specific application rather than fixed by a universal standard.

### Common Failure Modes

- **Map "ghosting" from pose error**: inaccurate localization during mapping causes the same physical wall or obstacle to be recorded at slightly different positions across different observations, producing blurred, duplicated, or smeared map features.
- **Overly aggressive log-odds update magnitude**: updating cell log-odds too strongly per observation makes the map overly sensitive to individual noisy or erroneous readings; too weak an update makes the map slow to reflect genuine environmental changes.
- **Dynamic obstacles corrupting a static map**: a moving object (e.g., a person walking through the sensor's field of view) can leave a persistent "phantom" obstacle trace in a naive occupancy grid that does not explicitly handle dynamic content, if the mapping system does not include a mechanism to decay or clear transient occupancy evidence over time.
- **Naive treatment of unknown space in planning**: a path planner that incorrectly treats unmapped/unknown cells as either fully free or fully obstructed (rather than explicitly reasoning about the distinction) can either drive into genuinely unmapped hazards or unnecessarily refuse to plan through legitimately open, simply unobserved space.

**Related Topics**

- SLAM (Simultaneous Localization and Mapping)
- Particle filter methods and grid-based FastSLAM
- Costmaps and path planning algorithms (A*, Dijkstra)
- OctoMap and octree-based 3D mapping
- LiDAR sensor principles and ray casting
- Frontier-based exploration strategies
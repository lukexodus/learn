## SLAM Fundamentals and Occupancy Grids


### Overview

SLAM (Simultaneous Localization and Mapping) solves the problem of building a map of an unknown environment while simultaneously tracking the robot's own pose within that map, without requiring a pre-existing map as AMCL does. This is a genuinely coupled problem — an accurate map requires knowing where the robot was when each observation was made, but accurately knowing the robot's pose generally requires having an accurate map to localize against — and the coupled, chicken-and-egg nature of this problem is what makes SLAM algorithmically distinct from (and more complex than) localization-only approaches like AMCL. This section covers the occupancy grid map representation, the general SLAM problem structure, and the front-end/back-end architecture common to modern SLAM systems such as `slam_toolbox`.

### The Occupancy Grid Representation

An occupancy grid discretizes 2D space into a regular grid of cells, each holding a probability that the corresponding physical location is occupied by an obstacle:

$$p(m_{xy} = \text{occupied} \mid z_{1:t}, x_{1:t}) \in [0, 1]$$

```mermaid
flowchart TD
    A["Raw Sensor Data<br/>(LaserScan/PointCloud2)"] --> B["Ray Casting per Cell:<br/>update occupancy probability<br/>along and at end of each beam"]
    B --> C["Occupancy Grid Map<br/>nav_msgs/msg/OccupancyGrid"]
    C -->|Free cell| D[Low probability of occupancy]
    C -->|Occupied cell| E[High probability of occupancy]
    C -->|Unobserved cell| F[Unknown - not yet observed]
```

Cells along a sensor beam's path (between the sensor and a detected obstacle) are updated toward "free," while the cell at the beam's endpoint (where the obstacle was actually detected) is updated toward "occupied" — this is the same underlying ray-casting principle used by Nav2's costmap obstacle layer, though a SLAM occupancy grid maintains genuine probabilistic occupancy values built up incrementally over the entire mapping session, rather than a costmap's simpler binary-per-cycle marking/clearing.

**Key Points**

- `nav_msgs/msg/OccupancyGrid` is the standard ROS2 message representing this data, with cell values typically ranging `0` (free) to `100` (occupied) and `-1` representing unknown/unobserved space — this is the format `map_server` loads and serves, and what AMCL and Nav2's static costmap layer both consume.
- Occupancy grid resolution (physical size per cell, commonly a few centimeters) trades map fidelity against memory footprint and processing cost, following the same fundamental fidelity-versus-performance tradeoff discussed for point cloud voxel downsampling — a coarser resolution loses the ability to represent small obstacles or narrow passages accurately, while a finer resolution increases the map's memory size and the computational cost of any algorithm operating over it.

### The Coupled SLAM Problem

Formally, SLAM seeks to jointly estimate both the full trajectory of robot poses and the map, given a sequence of sensor observations and odometry/control inputs:

$$p(x_{1:t}, m \mid z_{1:t}, u_{1:t})$$

**Key Points**

- The joint estimation is what distinguishes SLAM from AMCL: AMCL only ever solves $p(x_t \mid z_{1:t}, u_{1:t}, m)$ — pose given a *known, fixed* map $m$ — whereas SLAM must estimate the map $m$ itself simultaneously with the trajectory, a substantially harder inference problem since errors in either the estimated map or the estimated trajectory directly corrupt the other.
- `[Inference]` This joint-estimation difficulty is the fundamental reason SLAM systems generally accumulate some drift over long trajectories even with good sensors, and why loop closure (recognizing a previously-visited location) is such a critical capability — without a mechanism to correct accumulated error against a genuinely revisited location, small per-step errors compound over a long mapping session in a way that pose-only localization against an already-correct map does not suffer from.

### Front-End and Back-End Architecture

Modern SLAM systems, including `slam_toolbox` (Nav2's standard SLAM package), are commonly structured as a front-end handling incremental scan processing and a back-end performing global consistency optimization:

```mermaid
flowchart TD
    subgraph FrontEnd["Front-End"]
        A[Incoming LaserScan/PointCloud2] --> B["Scan Matching:<br/>estimate incremental motion<br/>via registration against recent scans/map"]
        B --> C["Local Map Update"]
    end
    subgraph BackEnd["Back-End"]
        D["Pose Graph:<br/>nodes = poses, edges = relative<br/>motion constraints between poses"]
        E["Loop Closure Detection:<br/>recognize revisited locations"]
        F["Graph Optimization:<br/>adjust all poses to minimize<br/>total constraint error"]
    end
    C --> D
    D --> E
    E -->|Loop detected: add constraint| D
    D --> F
    F -->|Corrected trajectory| G[Final Occupancy Grid<br/>rebuilt from corrected poses]
```

**Key Points**

- The front-end's scan matching is conceptually similar to the ICP registration technique covered under Point Cloud Library integration — estimating the rigid transform between consecutive observations — but applied incrementally at each new scan to build up a trajectory estimate, rather than a one-off alignment between two independent clouds.
- **Loop closure** is what allows a SLAM back-end to correct accumulated drift: when the system recognizes that the robot has returned to a previously-mapped location (via scan or feature matching against earlier data, not merely via the drifted pose estimate itself), it adds a new constraint directly linking the current pose to that earlier pose in the pose graph — this new constraint typically contradicts the accumulated drift, and graph optimization redistributes the resulting inconsistency across the whole trajectory, correcting the map's global consistency far beyond a purely incremental front-end's capability.
- Without genuine loop closure, a SLAM-built map can appear locally accurate (nearby structure is coherent) while being globally inconsistent (the same physical location, revisited after a long loop, appears in two different places on the map) — this specific failure mode is what motivates the back-end's separate loop-closure and optimization machinery rather than relying on front-end scan matching alone.

### Graph-Based SLAM (Pose Graph Optimization)

The pose-graph formulation represents the trajectory as a graph where nodes are robot poses at discrete times and edges represent relative motion constraints (from either odometry, scan matching, or loop closure), and solving SLAM becomes a nonlinear optimization problem minimizing the total error across all constraints simultaneously:

$$\min_{x_{1:t}} \sum_{(i,j) \in \text{edges}} \| f(x_i, x_j) - z_{ij} \|^2_{\Sigma_{ij}}$$

where $z_{ij}$ is the measured relative constraint between poses $i$ and $j$, and $\Sigma_{ij}$ weights that constraint by its uncertainty.

**Key Points**

- This graph-optimization approach is what allows a single, late-discovered loop closure constraint to retroactively improve the accuracy of the *entire* trajectory, not just the two poses directly involved in the closure — because all poses are jointly optimized against all constraints simultaneously, correcting one part of the graph propagates improvement throughout, distinct from a purely sequential, incremental correction approach that could not revise already-finalized earlier poses.

### `slam_toolbox` as the Standard ROS2 SLAM Package

`slam_toolbox` is the standard SLAM implementation used within the Nav2 ecosystem, providing both online (real-time, incremental mapping during robot operation) and offline (post-hoc, processing a recorded dataset) modes, and — notably — lifelong/continuous mapping capability allowing a previously-built map to be updated and extended rather than requiring a fresh mapping session each time:

```yaml
slam_toolbox:
  ros__parameters:
    mode: mapping  # or localization, for AMCL-like operation against a slam_toolbox-built map
    resolution: 0.05
```

**Key Points**

- `slam_toolbox`'s ability to save, reload, and continue extending a previously-built map (rather than only ever starting a fresh map from nothing) is a meaningfully different workflow than a from-scratch SLAM session, and is particularly valuable for incrementally expanding coverage of a large environment across multiple separate robot deployments rather than requiring one continuous, uninterrupted mapping run.
- `slam_toolbox` also supports a localization-only mode functioning similarly to AMCL — running the same underlying scan-matching machinery against an already-built, now-fixed map rather than continuing to update it — providing an alternative to AMCL's particle-filter approach for robots that already have a `slam_toolbox`-generated map available.

### SLAM Output Integration with Nav2

```mermaid
flowchart LR
    A[slam_toolbox<br/>online mapping] -->|broadcasts| B["map -> odom transform"]
    A --> C["/map topic<br/>OccupancyGrid, live-updating"]
    C --> D[Nav2 static costmap layer]
    B --> E[tf2 Buffer]
    E --> F[controller_server / costmaps]
```

**Key Points**

- During active SLAM mapping, `slam_toolbox` itself broadcasts the `map` → `odom` transform (playing the same architectural role AMCL plays once localization-only operation against a finished map begins) — a robot cannot run both `slam_toolbox` in mapping mode and AMCL simultaneously broadcasting that same transform, following the same one-broadcaster-per-frame principle discussed under transform broadcasting generally.
- Because the `/map` topic itself is actively changing during online SLAM (as opposed to the static, unchanging map served once mapping is complete and saved), Nav2's static costmap layer consuming a live-updating map behaves somewhat differently than it would against a finished, fixed map — this is an expected characteristic of mapping-while-navigating workflows rather than a costmap misconfiguration.

**Related Topics**

- AMCL Probabilistic Localization
- LIDAR and Point Cloud Fundamentals
- Point Cloud Library Integration
- Broadcasting and Listening to Transforms
- Costmaps and Costmap Layers
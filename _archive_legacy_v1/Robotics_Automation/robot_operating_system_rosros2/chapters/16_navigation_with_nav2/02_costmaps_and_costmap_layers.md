## Costmaps and Costmap Layers


### Overview

A costmap is Nav2's grid-based representation of the environment used by planners and controllers to reason about where the robot can safely travel. Rather than a single monolithic occupancy grid, Nav2's costmap is a **layered** structure — independent, pluggable layers each contribute their own view of the world (static map data, live obstacle detections, safety margins), which are combined into one final cost grid consumed by path planning and control. This layered plugin design, provided by `nav2_costmap_2d`, follows the same `nav2_core` extension pattern used throughout Nav2's planner and controller plugins.

### Cost Values and Grid Representation

Each cell in a costmap holds an 8-bit cost value on a fixed scale:

| Value | Meaning |
| --- | --- |
| `0` | Free space |
| `1–252` | Increasing cost (proximity to obstacles, inflated risk) |
| `253` | Inscribed inflated obstacle (robot center here guarantees some part of the robot footprint touches an obstacle) |
| `254` | Lethal obstacle (a cell physically occupied by an obstacle) |
| `255` | Unknown |

**Key Points**

- The distinction between `253` (inscribed) and `254` (lethal) matters specifically for footprint-aware planning: a circular or polygonal robot footprint larger than a single cell can have its *center* pass through a `253`-cost cell without any part of the physical robot footprint actually touching the `254` lethal obstacle cell, whereas the center must never occupy a `254` cell regardless of footprint size.
- `255` (unknown) cells require an explicit planning policy choice — treating unknown space as free (aggressive, enables exploration into unmapped areas) versus as lethal (conservative, restricts the robot to only previously observed free space) — configured per-layer rather than being a fixed universal behavior.

### Layer Architecture

```mermaid
flowchart TD
    subgraph Layers["Costmap Layers (bottom to top, in configured order)"]
        L1[Static Layer]
        L2[Obstacle Layer]
        L3[Voxel Layer]
        L4[Inflation Layer]
    end
    L1 --> Combine[Layer Combination:<br/>max-cost per cell across layers]
    L2 --> Combine
    L3 --> Combine
    L4 --> Combine
    Combine --> Final[Final Costmap]
    Final --> Planner[planner_server / controller_server]
```

Layers are combined by taking, per cell, the maximum cost contributed by any single layer at that location — a cell judged lethal by even one layer is treated as lethal in the final combined costmap regardless of what other layers report for that same cell.

**Key Points**

- Layer ordering in configuration determines update sequencing but not final priority for cost combination itself, since the max-cost combination rule is inherently order-independent for the final value — ordering does, however, matter for layers whose *update* logic depends on reading a previous layer's already-updated state within the same cycle.
- Because each layer is an independently pluggable component (via `nav2_core`), custom layers (e.g., a semantic layer marking certain regions as costly for non-obstacle reasons, or a social-navigation layer penalizing proximity to detected people) can be added without modifying the built-in layer implementations, following the same plugin extension pattern used for custom planners and controllers.

### Static Layer

The static layer incorporates a pre-built occupancy grid map (typically served by `map_server` from a SLAM-generated map) as a fixed baseline layer, representing permanent environmental structure (walls, fixed furniture) that does not change during operation.

```yaml
static_layer:
  plugin: "nav2_costmap_2d::StaticLayer"
  map_subscribe_transient_local: true
```

**Key Points**

- `map_subscribe_transient_local: true` matches the `map_server`'s typical transient-local QoS durability setting (conceptually parallel to the static-transform latching behavior discussed under transform broadcasting), ensuring the costmap correctly receives the map even if it starts up after the map was originally published.
- The static layer is typically included only in the `global_costmap`, since the `local_costmap`'s purpose — fast-reacting immediate-vicinity obstacle avoidance — generally does not need or benefit from the full static map layer, relying instead on live sensor-derived layers for its rolling window.

### Obstacle Layer

The obstacle layer marks cells as occupied based on live sensor data (`LaserScan` or `PointCloud2`), and critically also **clears** previously-marked cells once sensor data confirms they are now free — for example, when an object that was detected moves out of the sensor's field of view.

```yaml
obstacle_layer:
  plugin: "nav2_costmap_2d::ObstacleLayer"
  observation_sources: scan
  scan:
    topic: /scan
    max_obstacle_height: 2.0
    clearing: true
    marking: true
```

```mermaid
flowchart LR
    A["Raycast from sensor origin<br/>to each detected obstacle point"] --> B[Mark endpoint cell:<br/>obstacle present]
    A --> C[Clear cells along the ray<br/>between sensor and obstacle:<br/>confirmed free space]
```

**Key Points**

- The `clearing` and `marking` flags allow a given observation source to contribute to only one behavior if desired — a sensor with a narrow, unreliable field of view might be configured to mark obstacles but not clear them, avoiding erroneously clearing cells based on a sensor that cannot reliably confirm their absence.
- `max_obstacle_height` filters out sensor returns above a configured height (e.g., an overhanging structure a ground robot can safely pass beneath), preventing legitimate overhead clearance from being misinterpreted as a ground-level obstacle — this parameter should be set relative to the robot's actual physical height, not left at a generic default.
- Multiple `observation_sources` (e.g., a front-facing lidar and a separate depth camera) can be fused into the same obstacle layer, each independently configured for its own marking/clearing behavior and height range.

### Voxel Layer

The voxel layer extends the obstacle layer's 2D marking to a 3D voxel grid, tracking obstacle presence across a discretized height range rather than collapsing all obstacle detections onto a single 2D plane — this matters for robots with 3D lidar or RGBD sensors observing obstacles at varying heights (e.g., a table overhang versus a low curb).

```yaml
voxel_layer:
  plugin: "nav2_costmap_2d::VoxelLayer"
  z_resolution: 0.05
  z_voxels: 16
```

**Key Points**

- `[Inference]` A voxel layer is generally preferable to a plain 2D obstacle layer specifically for robots that must reason about height-varying obstacles (overhangs, stairs, multi-level clutter), since collapsing 3D sensor data onto a single 2D plane in that scenario risks either falsely marking safe overhead clearance as an obstacle or, conversely, missing a genuinely low obstacle depending on how the 2D projection height threshold is chosen.

### Inflation Layer

The inflation layer applies a cost gradient around lethal obstacle cells, propagating decreasing cost outward up to a configured radius — this is what allows the planner to prefer paths that keep a safety margin from obstacles rather than merely paths that avoid literal collision:

$$\text{cost}(d) = 253 \cdot e^{-\text{scale} \cdot (d - r_{robot})} \quad \text{for } r_{robot} \le d \le r_{inflation}$$

where $d$ is distance from the nearest lethal obstacle, $r_{robot}$ is the robot's inscribed radius, and `scale` (`cost_scaling_factor`) controls how quickly cost decays with distance.

```yaml
inflation_layer:
  plugin: "nav2_costmap_2d::InflationLayer"
  inflation_radius: 0.55
  cost_scaling_factor: 3.0
```

**Key Points**

- `inflation_radius` should generally be set to at least the robot's largest relevant dimension (radius for a circular footprint) plus a safety margin — an inflation radius smaller than the robot's own physical size can permit the planner to compute paths that are geometrically infeasible for the robot to actually traverse without collision.
- `cost_scaling_factor` controls the steepness of the cost gradient: a higher value causes cost to fall off more sharply near the obstacle (the robot can approach closer before cost becomes prohibitive), while a lower value creates a broader, more gradual buffer zone — this is a direct tunable tradeoff between path directness/aggressiveness and obstacle clearance margin.
- The inflation layer must generally run last in the layer stack (after all obstacle-marking layers have contributed their lethal cells), since it operates on the already-marked obstacle cells from preceding layers rather than independently detecting obstacles itself.

### Global vs. Local Costmap Configuration Differences

| Aspect | `global_costmap` | `local_costmap` |
| --- | --- | --- |
| Spatial extent | Typically the full known map | Small, robot-centered rolling window |
| Update rate | Lower (map changes slowly) | Higher (immediate reactivity to new obstacles) |
| Typical layers | Static, obstacle, inflation | Obstacle, voxel, inflation (often no static layer) |
| Primary consumer | `planner_server` | `controller_server` |

**Key Points**

- This configuration split directly reflects the differing roles established under the Nav2 architecture overview: the planner needs a broad, relatively stable view to compute a full route, while the controller needs a fast-updating immediate-vicinity view to react to newly-appearing obstacles as the robot moves — configuring both costmaps identically would poorly serve at least one of these two distinct requirements.

### Debugging Costmap Issues

| Symptom | Likely Cause |
| --- | --- |
| Planner refuses a route that should be clearly traversable | Inflation radius set too large relative to available space, or stale static map data |
| Robot collides with an obstacle the sensor should have detected | Obstacle layer's sensor topic misconfigured, or `max_obstacle_height` excluding the relevant obstacle's height |
| Costmap never clears an obstacle that has moved away | `clearing: false` on the relevant observation source, or sensor field of view never re-observing that cell |
| Local costmap shows obstacles offset from their real position | TF frame or timing issue between sensor data and costmap frame — apply the same transform-debugging approach covered for general TF issues |

**Related Topics**

- Nav2 Architecture Overview
- LIDAR and Point Cloud Fundamentals
- Broadcasting and Listening to Transforms
- Debugging Transform Tree Issues
- Path Planning Algorithms in Nav2
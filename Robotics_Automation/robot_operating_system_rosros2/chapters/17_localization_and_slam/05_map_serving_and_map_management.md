## Map Serving and Map Management

### Overview

Map serving and map management in ROS 2 centers on the `nav2_map_server` package, which handles loading, saving, and publishing occupancy grid maps for use by localization and navigation stacks. It provides both a static map-loading server and command-line tools for generating map files from live SLAM sessions.

### Key Points

- The `map_server` node loads a saved map from disk and publishes it as a `nav_msgs/OccupancyGrid` on the `/map` topic, typically as a latched/transient-local QoS topic.
- Maps are persisted as a pair of files: a raster image (`.pgm` or `.png`) encoding occupancy probabilities as pixel intensities, and a companion `.yaml` metadata file describing resolution, origin, and thresholds.
- `nav2_map_server` is a lifecycle-managed node (`nav2_util::LifecycleNode`), requiring explicit configure/activate transitions when not launched via the standard Nav2 bringup.
- Map saving from a live SLAM session is handled by `map_saver_cli`, separate from the server itself.

### Map File Format

**YAML metadata file** (`my_map.yaml`):

```yaml
image: my_map.pgm
mode: trinary
resolution: 0.050000
origin: [-10.000000, -10.000000, 0.000000]
negate: 0
occupied_thresh: 0.65
free_thresh: 0.196
```

| Field | Meaning |
| --- | --- |
| `image` | Path to the raster map file (relative to the YAML) |
| `resolution` | Meters per pixel |
| `origin` | `[x, y, theta]` of the bottom-left pixel in the map frame |
| `negate` | Whether to invert white/black occupancy interpretation |
| `occupied_thresh` | Pixel values above this (normalized 0-1) are occupied |
| `free_thresh` | Pixel values below this are free space |
| `mode` | `trinary` (free/occupied/unknown), `scale`, or `raw` |

**Raster image encoding** (trinary mode):

- White pixels (high value) → free space
- Black pixels (low value) → occupied
- Gray pixels → unknown

### Saving a Map

From a live SLAM session (e.g. `slam_toolbox` or Cartographer publishing `/map`):

```bash
ros2 run nav2_map_server map_saver_cli -f ~/maps/my_map
```

Common options:

```bash
ros2 run nav2_map_server map_saver_cli -f ~/maps/my_map \
  --occ 0.65 \
  --free 0.196 \
  --fmt png \
  --ros-args -p save_map_timeout:=5.0
```

| Flag | Purpose |
| --- | --- |
| `-f` | Output filename prefix |
| `--occ` | Occupied threshold |
| `--free` | Free threshold |
| `--fmt` | Image format (`pgm`, `png`, `bmp`) |
| `save_map_timeout` | Seconds to wait for a `/map` message before failing |

A service-based alternative exists via `map_saver_server`, which exposes a `/map_saver/save_map` service for programmatic saving without a CLI invocation.

### Serving a Static Map

Launch the map server with lifecycle management (standalone example):

```bash
ros2 run nav2_map_server map_server --ros-args -p yaml_filename:=/home/user/maps/my_map.yaml
```

Since `map_server` is a lifecycle node, it must be transitioned to `active` before it publishes:

```bash
ros2 lifecycle set /map_server configure
ros2 lifecycle set /map_server activate
```

In practice, this is almost always handled automatically by `nav2_lifecycle_manager` as part of Nav2 bringup:

```yaml
# nav2_bringup params
lifecycle_manager:
  ros__parameters:
    autostart: true
    node_names: ['map_server', 'amcl', 'controller_server', 'planner_server']
```

### System Architecture

```mermaid
flowchart TD
    A[SLAM Node e.g. slam_toolbox] -->|publishes /map during mapping| B[map_saver_cli]
    B -->|writes| C[my_map.yaml + my_map.pgm]
    C -->|loaded by| D[map_server node]
    D -->|publishes /map topic - latched| E[AMCL]
    D -->|publishes /map topic - latched| F[Nav2 Costmap Layers]
    G[Lifecycle Manager] -->|configure/activate| D
```

### Multi-Floor / Multi-Map Management

For robots operating across multiple discrete maps (e.g. different floors or buildings), common patterns include:

- **`map_server` per floor**: launching separate map server instances with distinct namespaces, switching active navigation targets between them.
- **Nav2 Waypoint/Map Switching**: dynamically calling `/map_server/load_map` (service type `nav2_msgs/srv/LoadMap`) at runtime to swap the active map without restarting the node:

```bash
ros2 service call /map_server/load_map nav2_msgs/srv/LoadMap "{map_url: '/home/user/maps/floor2.yaml'}"
```

This triggers `map_server` to reload, republish `/map`, and update its internal `OccupancyGrid` — commonly paired with resetting AMCL's pose estimate for the new map via `/reinitialize_global_localization` or an initial pose publish.

### Map Server Parameters

```yaml
map_server:
  ros__parameters:
    yaml_filename: "my_map.yaml"
    topic_name: "map"
    frame_id: "map"
```

### Costmap Interaction

The static map published by `map_server` is consumed by Nav2's costmap **static layer**, which inflates occupied cells and incorporates them into the global costmap used for path planning:

```yaml
global_costmap:
  global_costmap:
    ros__parameters:
      static_layer:
        plugin: "nav2_costmap_2d::StaticLayer"
        map_subscribe_transient_local: true
```

`map_subscribe_transient_local: true` is required to correctly receive the map server's latched publication, since the map is typically only published once (or upon reload) rather than continuously.

### Common Issues

- **Costmap never receives the map**: usually caused by QoS mismatch — the static layer must subscribe with `TRANSIENT_LOCAL` durability to match `map_server`'s latched publisher.
- **Origin/resolution mismatch after re-saving**: re-running `map_saver_cli` with different threshold flags than the original SLAM session can shift occupied/free boundaries; keep thresholds consistent across saves of the same environment.
- **Lifecycle node stuck in unconfigured state**: occurs when `map_server` is launched standalone without a lifecycle manager driving its transitions; verify `autostart: true` in the lifecycle manager config or manually call the transition services.
- **Stale map after `load_map` service call**: downstream nodes (e.g. AMCL) may retain a pose estimate referencing the old map; republish an initial pose after switching maps.

**Related Topics**

- `slam_toolbox` Usage for generating maps to serve
- AMCL parameters and initial pose management
- Nav2 costmap layers and static/obstacle/inflation layer configuration
- Multi-robot and multi-floor navigation architectures
- Lifecycle node management in ROS 2 (`nav2_lifecycle_manager`)
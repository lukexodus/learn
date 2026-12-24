## slam_toolbox Usage

### Overview

`slam_toolbox` is a ROS 2 package providing 2D SLAM (Simultaneous Localization and Mapping) capabilities, designed to replace older solutions like `gmapping` and `cartographer` for many use cases. It supports synchronous and asynchronous mapping, lifelong mapping, map serialization/deserialization, and pose-graph optimization using Google's Ceres Solver.

### Key Points

- Provides four primary modes: **online synchronous**, **online asynchronous**, **offline (mapping from bag)**, and **localization mode** (mapping against a fixed prior map).
- Built on a pose-graph SLAM backend with loop closure detection and optimization via Ceres.
- Supports serialization of the full pose graph (`.posegraph` / `.data` files) rather than just an occupancy grid, allowing maps to be reloaded and continued.
- Exposes an RViz plugin panel for interactive control (start/stop, save map, serialize map).
- Configured almost entirely through ROS 2 parameter YAML files loaded at node startup.

### Installation

```bash
sudo apt install ros-humble-slam-toolbox
```

Or build from source into a workspace:

```bash
cd ~/ros2_ws/src
git clone https://github.com/SteveMacenski/slam_toolbox.git -b humble
cd ~/ros2_ws
rosdep install --from-paths src --ignore-src -r -y
colcon build --packages-select slam_toolbox
```

### Modes of Operation

#### 1. Online Synchronous

Processes each scan in lockstep with incoming sensor data — no scans are dropped, but this can cause backlog under high load. Best for offline-like determinism during live operation.

```bash
ros2 launch slam_toolbox online_sync_launch.py
```

#### 2. Online Asynchronous

Processes scans as fast as possible, dropping scans if the processing queue falls behind. Preferred for real-time robots where consistent throughput matters more than processing every scan.

```bash
ros2 launch slam_toolbox online_async_launch.py
```

#### 3. Offline Mapping

Consumes a previously recorded bag file to build a map without real-time constraints.

```bash
ros2 launch slam_toolbox offline_launch.py
```

#### 4. Localization Mode

Loads a serialized pose graph and localizes the robot within it without further modifying the map (though it can still perform local loop closures against the prior map).

```bash
ros2 launch slam_toolbox localization_launch.py
```

### Core Parameters

Configuration is typically supplied via a YAML file, e.g. `mapper_params_online_async.yaml`:

```yaml
slam_toolbox:
  ros__parameters:
    # Plugin params
    solver_plugin: solver_plugins::CeresSolver
    ceres_linear_solver: SPARSE_NORMAL_CHOLESKY
    ceres_preconditioner: SCHUR_JACOBI
    ceres_trust_strategy: LEVENBERG_MARQUARDT
    ceres_dogleg_type: TRADITIONAL_DOGLEG
    ceres_loss_function: None

    # ROS Parameters
    odom_frame: odom
    map_frame: map
    base_frame: base_link
    scan_topic: /scan
    use_scan_matching: true
    use_scan_barycenter: true
    minimum_travel_distance: 0.5
    minimum_travel_heading: 0.5
    scan_buffer_size: 10
    scan_buffer_maximum_scan_distance: 10.0
    link_match_minimum_response_fine: 0.1
    link_scan_maximum_distance: 1.5
    loop_search_maximum_distance: 3.0
    do_loop_closing: true
    loop_match_minimum_chain_size: 10
    loop_match_maximum_variance_coarse: 3.0
    loop_match_minimum_response_coarse: 0.35
    loop_match_minimum_response_fine: 0.45

    # Correlation Parameters
    correlation_search_space_dimension: 0.5
    correlation_search_space_resolution: 0.01
    correlation_search_space_smear_deviation: 0.1

    resolution: 0.05
    max_laser_range: 20.0
    minimum_time_interval: 0.5
    transform_publish_period: 0.02
    transform_timeout: 0.2
    tf_buffer_duration: 30.0
    stack_size_to_use: 40000000
```

Notable tunables:

| Parameter | Purpose |
| --- | --- |
| `minimum_travel_distance` / `minimum_travel_heading` | Distance/rotation thresholds before a new scan is processed |
| `resolution` | Occupancy grid cell size in meters |
| `do_loop_closing` | Enables/disables loop closure search |
| `loop_search_maximum_distance` | Radius searched for potential loop closure candidates |
| `max_laser_range` | Caps usable range of incoming LaserScan data |

[Inference] Exact optimal values for correlation and loop-closure parameters are environment- and sensor-dependent, and typically require empirical tuning per robot platform.

### Required TF Tree

`slam_toolbox` expects a valid, continuously published transform chain:

```mermaid
flowchart LR
    map -->|slam_toolbox publishes| odom
    odom -->|robot driver/odometry publishes| base_link
    base_link -->|static/URDF| laser_frame
```

`slam_toolbox` owns and publishes the `map -> odom` transform; the `odom -> base_link` transform must already be published by the robot's odometry source (e.g. `robot_localization` or a diff-drive controller).

### Saving and Serializing Maps

Two distinct persistence mechanisms exist:

**Standard occupancy grid map** (for use with `nav2_map_server`):

```bash
ros2 run nav2_map_server map_saver_cli -f ~/maps/my_map
```

**Full pose-graph serialization** (preserves graph structure for continued mapping):

```bash
ros2 service call /slam_toolbox/serialize_map slam_toolbox/srv/SerializePoseGraph "{filename: '/home/user/maps/my_map_serial'}"
```

To resume mapping from a serialized graph:

```bash
ros2 service call /slam_toolbox/deserialize_map slam_toolbox/srv/DeserializePoseGraph "{filename: '/home/user/maps/my_map_serial', match_type: 2, initial_pose: {x: 0.0, y: 0.0, theta: 0.0}}"
```

### Key Services

| Service | Function |
| --- | --- |
| `/slam_toolbox/serialize_map` | Save full pose graph to disk |
| `/slam_toolbox/deserialize_map` | Load a pose graph, optionally continuing mapping |
| `/slam_toolbox/save_map` | Save occupancy grid image + YAML |
| `/slam_toolbox/clear_queue` | Flush the scan processing queue |
| `/slam_toolbox/manual_loop_closure` | Manually trigger loop closure between selected poses via RViz plugin |
| `/slam_toolbox/toggle_interactive_mode` | Enable manual pose-graph node dragging in RViz for loop closure correction |

### RViz Interactive Panel

The `SlamToolboxPlugin` panel (added via RViz's Panels menu) exposes buttons for:

- Start/Stop/Reset mapping
- Serialize/Deserialize map
- Interactive mode toggle, allowing manual dragging of graph nodes to correct drift before forcing a loop closure

### Example: Launching Async SLAM with Custom Params

```bash
ros2 launch slam_toolbox online_async_launch.py \
  slam_params_file:=/home/user/ros2_ws/src/my_robot/config/mapper_params_online_async.yaml \
  use_sim_time:=true
```

### Integration with Nav2

`slam_toolbox` commonly replaces the combination of a static map plus AMCL when live mapping is desired. In this configuration:

- `slam_toolbox` publishes `map -> odom` and the `/map` topic directly.
- AMCL is omitted from the Nav2 stack, since localization and mapping are handled simultaneously by `slam_toolbox`.
- Nav2's costmap layers subscribe to the live `/map` topic as usual.

### Common Issues

- **TF extrapolation errors**: usually caused by insufficient `transform_publish_period` or clock desynchronization; verify `use_sim_time` consistency across nodes when running in simulation.
- **Map drift without loop closure**: check that `do_loop_closing` is enabled and that `loop_search_maximum_distance` covers the robot's actual revisit geometry.
- **High CPU load in synchronous mode**: switch to online asynchronous mode or increase `minimum_travel_distance` to reduce scan processing frequency.

**Related Topics**

- Nav2 AMCL vs. slam_toolbox localization mode trade-offs
- Pose-graph optimization and Ceres Solver internals
- `robot_localization` sensor fusion for odometry input
- Map serialization formats and cross-session lifelong mapping
- Loop closure tuning and manual correction workflows in RViz
## Nav2 Navigation Stack Integration


### Overview

Nav2 (the ROS 2 Navigation Stack) is the standard open-source framework for autonomous mobile robot navigation in ROS 2. Given a goal pose, it perceives the environment, localizes the robot, plans a path, follows it while avoiding obstacles, and recovers from failure. Integration means connecting a specific robot (drive base, sensors, odometry, TF tree) and a specific application (mission logic, fleet manager, UI) to Nav2's servers through ROS 2's standard interfaces: topics, actions, services, parameters, and lifecycle transitions.

Nav2 is a set of cooperating **lifecycle nodes** (servers) orchestrated by a **behavior tree (BT)**, not a monolithic node. Each server hosts **plugins** (loaded with `pluginlib`) for algorithms such as planners, controllers, smoothers, and behaviors. Integration work therefore falls into five areas:

1. **Robot contract**: TF tree, odometry, sensors, and the velocity command interface.
2. **Configuration**: one YAML parameter file that wires servers, plugins, costmaps, and frames together.
3. **Launch**: bringing up localization (or SLAM) and navigation with the lifecycle manager.
4. **Application interface**: sending goals and monitoring results via action clients.
5. **Extension and operation**: custom BTs and plugins, testing, safety, and diagnostics.

**Key Points**

- Nav2 behavior varies by ROS 2 distribution (for example Humble, Jazzy, and newer releases). The ROS package index lists Humble builds at version 1.1.x, and the canonical documentation is at `docs.nav2.org`. Plugin names, parameter names, and API signatures cited below are version-dependent, so verify them against your distribution's documentation.
- Nav2 does not drive hardware. It publishes velocity commands, and your base controller must consume them.
- Nav2 depends on a correct TF tree and timestamps. Most failed integrations trace back to frames, time sources, or QoS mismatches.

---

### Prerequisite Concepts

**TF2 and REP-105.** TF2 is ROS 2's transform library, which maintains a time-buffered tree of coordinate frames. REP-105 is the convention that mobile robots use the frame chain `map → odom → base_link`.

- `map → odom` is published by the localizer (AMCL or SLAM). It may jump but is globally consistent.
- `odom → base_link` is published by odometry (wheel encoders, optionally fused with an IMU through an EKF). It is smooth and continuous but drifts.
- `base_link → sensor frames` is static and typically published by `robot_state_publisher` from a URDF.

**Lifecycle (managed) nodes.** These nodes have explicit states: Unconfigured, Inactive, Active, and Finalized. Transitions (`configure`, `activate`, `deactivate`, `cleanup`, `shutdown`) let a supervisor start a system in a deterministic order. Nav2's `lifecycle_manager` drives its servers through these transitions.

**ROS 2 actions.** Actions are long-running, cancellable goals with feedback and a result. All of Nav2's high-level commands are actions.

**Behavior trees.** A BT is a tree of control-flow nodes (Sequence, Fallback, Recovery, and so on) and leaf nodes (actions and conditions) that is ticked at a fixed rate. Nav2's `bt_navigator` loads a BT written in XML, built on the BehaviorTree.CPP library, to coordinate the planner, controller, and recovery behaviors.

**pluginlib.** pluginlib is a C++ mechanism for loading classes by string name at runtime from shared libraries registered through an XML description file. Nav2 uses it for every algorithm slot.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 290" width="640" height="290" role="img" aria-label="Required TF tree">
<title>Required TF Tree (svg_diagram)</title>
<rect width="640" height="290" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Required TF Tree (svg_diagram)</text>
<rect x="20" y="110" width="100" height="40" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="70" y="135" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">map</text>
<rect x="190" y="110" width="100" height="40" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="240" y="135" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">odom</text>
<rect x="360" y="110" width="100" height="40" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="410" y="135" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">base_link</text>
<rect x="530" y="50" width="100" height="40" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="580" y="75" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">lidar_link</text>
<rect x="530" y="110" width="100" height="40" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="580" y="135" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">imu_link</text>
<rect x="530" y="170" width="100" height="40" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="580" y="195" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">camera_link</text>
<line x1="120" y1="130" x2="190" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="290" y1="130" x2="360" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="460" y1="125" x2="530" y2="75" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="460" y1="130" x2="530" y2="130" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="460" y1="135" x2="530" y2="185" stroke="#333333" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="155" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444444">AMCL / SLAM</text>
<text x="325" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444444">odometry / EKF</text>
<text x="320" y="246" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">map to odom: global, may jump | odom to base_link: smooth, drifts</text>
<text x="320" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">base_link to sensors: static, from URDF via robot_state_publisher</text>
</svg>

---

### Architecture

#### Servers and Responsibilities

| Component | Package / Executable | Role |
| --- | --- | --- |
| `bt_navigator` | `nav2_bt_navigator` | Hosts navigator plugins (`NavigateToPose`, `NavigateThroughPoses`) and ticks the BT |
| `planner_server` | `nav2_planner` | Computes a global path using a planner plugin (NavFn, Smac 2D/Hybrid/Lattice, Theta*) on the global costmap |
| `smoother_server` | `nav2_smoother` | Refines a planned path (for example simple or Savitzky-Golay smoothing) |
| `controller_server` | `nav2_controller` | Follows the path with a controller plugin (DWB, Regulated Pure Pursuit, MPPI, and others) on the local costmap, and runs goal and progress checkers |
| `behavior_server` | `nav2_behaviors` | Recovery and primitive behaviors (`Spin`, `BackUp`, `DriveOnHeading`, `Wait`, `AssistedTeleop`) |
| `waypoint_follower` | `nav2_waypoint_follower` | Executes ordered waypoints with optional task executors at each stop |
| `velocity_smoother` | `nav2_velocity_smoother` | Rate-limits acceleration and velocity |
| `collision_monitor` | `nav2_collision_monitor` | Independent last-line safety layer that stops, slows, or limits commands based on sensor data |
| `map_server` | `nav2_map_server` | Serves the static occupancy map |
| `amcl` | `nav2_amcl` | Adaptive Monte Carlo localization against the static map |
| `lifecycle_manager` | `nav2_lifecycle_manager` | Configures and activates the servers in order, and monitors them |
| Costmaps | `nav2_costmap_2d` | Layered occupancy and cost grids (global and local), hosted inside the planner and controller servers |

Newer Nav2 releases add further components, such as a docking server and a route server. Check your distribution's documentation for availability.

```mermaid
flowchart LR
    subgraph Inputs
        SENS["Sensors: LiDAR / depth / IMU"]
        ODOM["Odometry: wheel encoders / EKF"]
        MAP["map_server: /map"]
    end

    subgraph Localization
        AMCL["amcl or SLAM"]
    end

    subgraph Navigation
        BTN["bt_navigator: BT executor"]
        PLN["planner_server"]
        SMO["smoother_server"]
        CTL["controller_server"]
        BEH["behavior_server"]
        WPF["waypoint_follower"]
        GCM["global_costmap"]
        LCM["local_costmap"]
    end

    subgraph Output
        VSM["velocity_smoother"]
        CMON["collision_monitor"]
        BASE["Base driver: consumes cmd_vel"]
    end

    APP["Application: action client"] --> BTN
    APP --> WPF
    WPF --> BTN
    MAP --> AMCL
    SENS --> AMCL
    ODOM --> AMCL
    AMCL -->|"TF: map to odom"| BTN
    SENS --> GCM
    SENS --> LCM
    MAP --> GCM
    BTN --> PLN
    PLN --> GCM
    PLN --> SMO
    BTN --> CTL
    CTL --> LCM
    BTN --> BEH
    CTL -->|"cmd_vel_nav"| VSM
    VSM -->|"cmd_vel_smoothed"| CMON
    CMON -->|"cmd_vel"| BASE
    SENS --> CMON
```

#### Execution Flow of a Navigation Goal

```mermaid
sequenceDiagram
    participant C as Application client
    participant BT as bt_navigator
    participant P as planner_server
    participant K as controller_server
    participant V as velocity_smoother
    participant M as collision_monitor
    participant B as Base driver

    C->>BT: NavigateToPose goal
    loop BT tick loop
        BT->>P: ComputePathToPose
        P-->>BT: Path
        BT->>K: FollowPath
        K->>V: cmd_vel_nav
        V->>M: cmd_vel_smoothed
        M->>B: cmd_vel
        K-->>BT: feedback
        BT-->>C: feedback: distance_remaining
    end
    K-->>BT: goal checker satisfied
    BT-->>C: result: SUCCEEDED
```

**Key Points**

- The planner and controller are separate servers with separate costmaps. The global costmap is typically in the `map` frame and sized to the whole map. The local costmap is typically a rolling window in the `odom` frame.
- The default command chain is typically `controller → velocity_smoother → collision_monitor → robot`, achieved by topic remapping in the bringup launch files. A custom launch must replicate the remappings.
- Recent releases transition velocity command messages from `geometry_msgs/Twist` to `geometry_msgs/TwistStamped`. Nav2 provides Twist publisher and subscriber utility classes to assist that migration. Check whether your distribution defaults to stamped commands and what the toggle parameter is called (for example `enable_stamped_cmd_vel` [Unverified]).

---

### Integration Prerequisites

#### Installation

```bash
# Binary install (replace <distro> with your ROS 2 distribution, e.g. humble, jazzy)
sudo apt update
sudo apt install ros-<distro>-navigation2 ros-<distro>-nav2-bringup

# Optional: reference robot packages and simulators for testing
sudo apt install ros-<distro>-turtlebot3-gazebo ros-<distro>-slam-toolbox
```

Pin versions of both your ROS 2 distribution and Nav2 in your workspace manifest (for example a `.repos` file), and resolve dependencies with `rosdep`. Nav2 parameter and plugin names change between releases, so an unpinned dependency can break a working configuration.

#### Robot Contract Checklist

| Requirement | Detail |
| --- | --- |
| TF chain | `map → odom → base_link → sensors` with a single publisher per edge |
| Odometry | `nav_msgs/Odometry` on a known topic (commonly `/odom`), consistent with the `odom → base_link` TF |
| Range sensor | `sensor_msgs/LaserScan` or `PointCloud2` with correct frame IDs and timestamps |
| Velocity command | The base driver subscribes to `cmd_vel` (`Twist` or `TwistStamped` per distribution) in `base_link` axes: `linear.x` forward, `angular.z` counter-clockwise |
| Time | Real robot: system time. Simulation: `use_sim_time: true` on all nodes, with `/clock` published |
| QoS | Sensor topics are usually `BEST_EFFORT` (`SensorDataQoS`). The map topic uses `TRANSIENT_LOCAL` durability. Mismatched QoS silently drops data |
| Footprint | `robot_radius` or an explicit `footprint` polygon, consistent with the real robot |

**Example: verifying the contract before launching Nav2**

```bash
# Inspect the TF tree and confirm single parents and no cycles
ros2 run tf2_tools view_frames

# Check a specific transform and its latency
ros2 run tf2_ros tf2_echo odom base_link

# Confirm sensor and odometry rates and QoS
ros2 topic hz /scan
ros2 topic info /scan --verbose
ros2 topic echo /odom --once

# Confirm the base driver responds to a manual command
ros2 topic pub --once /cmd_vel geometry_msgs/msg/Twist \
  "{linear: {x: 0.1}, angular: {z: 0.0}}"
```

---

### Configuration

All servers read parameters from a single YAML file. The following is a representative baseline for a differential-drive robot with a 2D LiDAR. **It is a starting point, and values must be tuned for your robot and environment.** Plugin class names and some parameter names differ across distributions (for example the AMCL `robot_model_type` value and the use of `/` versus `::` in some plugin names).

```yaml
amcl:
  ros__parameters:
    use_sim_time: false
    base_frame_id: "base_link"
    global_frame_id: "map"
    odom_frame_id: "odom"
    scan_topic: scan
    robot_model_type: "nav2_amcl::DifferentialMotionModel"  # older releases: "differential"
    laser_model_type: "likelihood_field"
    min_particles: 500
    max_particles: 2000
    max_beams: 60
    alpha1: 0.2
    alpha2: 0.2
    alpha3: 0.2
    alpha4: 0.2
    alpha5: 0.2
    update_min_d: 0.25
    update_min_a: 0.2
    transform_tolerance: 1.0
    tf_broadcast: true
    set_initial_pose: false

bt_navigator:
  ros__parameters:
    use_sim_time: false
    global_frame: map
    robot_base_frame: base_link
    odom_topic: /odom
    bt_loop_duration: 10
    default_server_timeout: 20
    # default_nav_to_pose_bt_xml: "/abs/path/to/custom_nav_to_pose.xml"  # empty = built-in tree
    navigators: ["navigate_to_pose", "navigate_through_poses"]
    navigate_to_pose:
      plugin: "nav2_bt_navigator::NavigateToPoseNavigator"
    navigate_through_poses:
      plugin: "nav2_bt_navigator::NavigateThroughPosesNavigator"

controller_server:
  ros__parameters:
    use_sim_time: false
    controller_frequency: 20.0
    min_x_velocity_threshold: 0.001
    min_y_velocity_threshold: 0.5
    min_theta_velocity_threshold: 0.001
    failure_tolerance: 0.3
    progress_checker_plugins: ["progress_checker"]
    goal_checker_plugins: ["general_goal_checker"]
    controller_plugins: ["FollowPath"]
    progress_checker:
      plugin: "nav2_controller::SimpleProgressChecker"
      required_movement_radius: 0.5
      movement_time_allowance: 10.0
    general_goal_checker:
      plugin: "nav2_controller::SimpleGoalChecker"
      stateful: true
      xy_goal_tolerance: 0.25
      yaw_goal_tolerance: 0.25
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.5
      lookahead_dist: 0.6
      min_lookahead_dist: 0.3
      max_lookahead_dist: 0.9
      lookahead_time: 1.5
      transform_tolerance: 0.1
      use_velocity_scaled_lookahead_dist: false
      use_regulated_linear_velocity_scaling: true
      regulated_linear_scaling_min_radius: 0.9
      regulated_linear_scaling_min_speed: 0.25
      use_rotate_to_heading: true
      rotate_to_heading_min_angle: 0.785
      rotate_to_heading_angular_vel: 1.8
      max_angular_accel: 3.2
      allow_reversing: false

local_costmap:
  local_costmap:
    ros__parameters:
      use_sim_time: false
      update_frequency: 5.0
      publish_frequency: 2.0
      global_frame: odom
      robot_base_frame: base_link
      rolling_window: true
      width: 3
      height: 3
      resolution: 0.05
      robot_radius: 0.22
      plugins: ["voxel_layer", "inflation_layer"]
      voxel_layer:
        plugin: "nav2_costmap_2d::VoxelLayer"
        enabled: true
        publish_voxel_map: false
        origin_z: 0.0
        z_resolution: 0.05
        z_voxels: 16
        max_obstacle_height: 2.0
        mark_threshold: 0
        observation_sources: scan
        scan:
          topic: /scan
          data_type: "LaserScan"
          marking: true
          clearing: true
          max_obstacle_height: 2.0
          obstacle_max_range: 2.5
          raytrace_max_range: 3.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55
      always_send_full_costmap: true

global_costmap:
  global_costmap:
    ros__parameters:
      use_sim_time: false
      update_frequency: 1.0
      publish_frequency: 1.0
      global_frame: map
      robot_base_frame: base_link
      resolution: 0.05
      robot_radius: 0.22
      track_unknown_space: true
      plugins: ["static_layer", "obstacle_layer", "inflation_layer"]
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
          obstacle_max_range: 2.5
          raytrace_max_range: 3.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55
      always_send_full_costmap: true

map_server:
  ros__parameters:
    yaml_filename: "map.yaml"

planner_server:
  ros__parameters:
    expected_planner_frequency: 20.0
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_navfn_planner::NavfnPlanner"  # older releases may use "nav2_navfn_planner/NavfnPlanner"
      tolerance: 0.5
      use_astar: false
      allow_unknown: true

smoother_server:
  ros__parameters:
    smoother_plugins: ["simple_smoother"]
    simple_smoother:
      plugin: "nav2_smoother::SimpleSmoother"
      tolerance: 1.0e-10
      max_its: 1000
      do_refinement: true

behavior_server:
  ros__parameters:
    local_costmap_topic: local_costmap/costmap_raw
    global_costmap_topic: global_costmap/costmap_raw
    local_footprint_topic: local_costmap/published_footprint
    global_footprint_topic: global_costmap/published_footprint
    cycle_frequency: 10.0
    behavior_plugins: ["spin", "backup", "drive_on_heading", "wait"]
    spin:
      plugin: "nav2_behaviors::Spin"
    backup:
      plugin: "nav2_behaviors::BackUp"
    drive_on_heading:
      plugin: "nav2_behaviors::DriveOnHeading"
    wait:
      plugin: "nav2_behaviors::Wait"
    local_frame: odom
    global_frame: map
    robot_base_frame: base_link
    transform_tolerance: 0.1
    simulate_ahead_time: 2.0
    max_rotational_vel: 1.0
    min_rotational_vel: 0.4
    rotational_acc_lim: 3.2

waypoint_follower:
  ros__parameters:
    loop_rate: 20
    stop_on_failure: false
    waypoint_task_executor_plugin: "wait_at_waypoint"
    wait_at_waypoint:
      plugin: "nav2_waypoint_follower::WaitAtWaypoint"
      enabled: true
      waypoint_pause_duration: 200

velocity_smoother:
  ros__parameters:
    smoothing_frequency: 20.0
    scale_velocities: false
    feedback: "OPEN_LOOP"
    max_velocity: [0.5, 0.0, 2.0]
    min_velocity: [-0.5, 0.0, -2.0]
    max_accel: [2.5, 0.0, 3.2]
    max_decel: [-2.5, 0.0, -3.2]
    odom_topic: "odom"
    odom_duration: 0.1
    deadband_velocity: [0.0, 0.0, 0.0]
    velocity_timeout: 1.0

collision_monitor:
  ros__parameters:
    base_frame_id: "base_link"
    odom_frame_id: "odom"
    cmd_vel_in_topic: "cmd_vel_smoothed"
    cmd_vel_out_topic: "cmd_vel"
    transform_tolerance: 0.2
    source_timeout: 1.0
    stop_pub_timeout: 2.0
    polygons: ["FootprintApproach"]
    FootprintApproach:
      type: "polygon"
      action_type: "approach"
      footprint_topic: "/local_costmap/published_footprint"
      time_before_collision: 1.2
      simulation_time_step: 0.1
      min_points: 6
      enabled: true
    observation_sources: ["scan"]
    scan:
      type: "scan"
      topic: "scan"
      enabled: true

lifecycle_manager_navigation:
  ros__parameters:
    autostart: true
    node_names: ["controller_server", "smoother_server", "planner_server",
                 "behavior_server", "bt_navigator", "waypoint_follower",
                 "velocity_smoother", "collision_monitor"]
    bond_timeout: 4.0
```

#### Key Concepts in the Configuration

**Costmap cell values.** A costmap cell is an 8-bit value: `0` is free, `253` is inscribed (the robot's center is within its inscribed radius of an obstacle, so a collision is certain), `254` is lethal (the cell is occupied), and `255` is unknown. The inflation layer assigns decaying costs around obstacles:

$$c(d) = (253 - 1)\, e^{-k\,(d - r_{ins})}$$

where $d$ is the distance from the obstacle, $r_{ins}$ is the robot's inscribed radius, and $k$ is `cost_scaling_factor`. A larger $k$ makes the cost fall off faster, which lets the robot pass closer to obstacles. `inflation_radius` should comfortably exceed $r_{ins}$ so the gradient is meaningful to planners.

**Pure pursuit steering.** Regulated Pure Pursuit selects a lookahead point on the path at distance $L$ and commands a circular arc to it with curvature

$$\kappa = \frac{2y}{L^{2}}$$

where $y$ is the lateral offset of the lookahead point in the robot frame. The "regulated" variants reduce linear velocity in tight curves (`regulated_linear_scaling_min_radius`) and near obstacles.

**Particle filter weighting.** AMCL maintains particles $x_t^{[i]}$, each weighted by the likelihood of the current scan $z_t$ given the particle pose and the map $m$:

$$w_t^{[i]} \propto p\!\left(z_t \mid x_t^{[i]}, m\right)$$

Particles are resampled according to these weights, and the pose estimate is derived from the resulting distribution. The `alpha1` to `alpha5` parameters set motion-model noise, and a poorly matched model is a common source of localization drift.

**Key Points**

- Each server's parameters sit under its node name (`controller_server`, and so on). Costmaps use a doubled key (`local_costmap: local_costmap:`) because the costmap node lives inside the controller server's namespace.
- Every node that uses time needs a consistent `use_sim_time`. A mismatch causes extrapolation errors in TF lookups.
- Put per-robot differences (footprint, velocity limits, sensor topics) into overlay YAML files, and keep the shared baseline versioned once.

---

### Launch Integration

Nav2 ships `nav2_bringup` with launch files for the common compositions. The top-level `bringup_launch.py` accepts arguments for the map, parameter file, simulation time, autostart, and composition. The localization and navigation launch files can also be used separately. A custom robot package typically wraps the bringup launch file with its own parameters and map.

```python
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, IncludeLaunchDescription
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration


def generate_launch_description():
    pkg_dir = get_package_share_directory('my_robot_nav')
    bringup_dir = get_package_share_directory('nav2_bringup')

    use_sim_time = LaunchConfiguration('use_sim_time')
    map_yaml = LaunchConfiguration('map')
    params_file = LaunchConfiguration('params_file')

    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='false'),
        DeclareLaunchArgument(
            'map', default_value=os.path.join(pkg_dir, 'maps', 'warehouse.yaml')),
        DeclareLaunchArgument(
            'params_file', default_value=os.path.join(pkg_dir, 'config', 'nav2_params.yaml')),

        IncludeLaunchDescription(
            PythonLaunchDescriptionSource(
                os.path.join(bringup_dir, 'launch', 'bringup_launch.py')),
            launch_arguments={
                'map': map_yaml,
                'use_sim_time': use_sim_time,
                'params_file': params_file,
                'autostart': 'true',
                'use_composition': 'True',
                'use_respawn': 'False',
            }.items(),
        ),
    ])
```

**Example: running the reference demos**

```bash
# Full simulated demo (TurtleBot 3 in Gazebo with Nav2 and RViz)
export TURTLEBOT3_MODEL=waffle
ros2 launch nav2_bringup tb3_simulation_launch.py headless:=False

# Physics-free "loopback" simulator that stands in for hardware and physics engines
ros2 launch nav2_bringup tb3_loopback_simulation.launch.py

# Your own robot with a saved map
ros2 launch my_robot_nav nav.launch.py map:=/path/to/map.yaml use_sim_time:=false
```

#### Mapping and Localization Modes

- **Localization on a static map.** `map_server` plus `amcl` provide `map → odom`. Set the initial pose through RViz "2D Pose Estimate", the `/initialpose` topic, or `set_initial_pose` in the AMCL parameters.
- **SLAM.** Launch `slam_toolbox` (or another SLAM node) in place of `map_server` and `amcl`. SLAM publishes `/map` and `map → odom`. The `nav2_bringup` launch files expose a `slam` argument for this.
- **Saving a map.**

```bash
ros2 run nav2_map_server map_saver_cli -f ~/maps/warehouse
```

#### Composition and Namespacing

- `use_composition:=True` loads servers as components into one container process. Intra-process communication can reduce serialization overhead [Inference]. Benchmark on target hardware.
- Multi-robot deployments use namespaces (`use_namespace`, `namespace`), with TF topics remapped to relative names (`tf`, `tf_static`) so that each robot has an isolated tree. Reference multi-robot launch files exist in `nav2_bringup`.

---

### Lifecycle Management

`lifecycle_manager` configures and activates the managed nodes in the order given in `node_names`, and deactivates them in reverse order. It maintains a **bond** (a heartbeat connection) with each node. If a bond breaks, for example because a server crashed, the manager can bring the whole stack down to a safe state rather than leave it half-alive.

```bash
# Inspect lifecycle state
ros2 lifecycle get /planner_server
ros2 lifecycle list /controller_server

# Manually drive transitions (for debugging only)
ros2 lifecycle set /controller_server configure
ros2 lifecycle set /controller_server activate

# Ask the lifecycle manager to pause or resume navigation
ros2 service call /lifecycle_manager_navigation/manage_nodes \
  nav2_msgs/srv/ManageLifecycleNodes "{command: 1}"   # 0 STARTUP, 1 PAUSE, 2 RESUME, 3 RESET, 4 SHUTDOWN
```

The meaning of the command codes is defined in `nav2_msgs/srv/ManageLifecycleNodes`. Confirm them against your installed version.

**Key Points**

- Navigation servers reject goals until the manager has activated them. A client should wait for activation before sending goals (see `waitUntilNav2Active` below).
- If a server fails during `configure` (commonly a missing plugin or invalid parameter), the manager aborts startup. Read that node's log first.

---

### Application Interfaces

#### Primary Actions, Topics, and Services

| Interface | Type | Purpose |
| --- | --- | --- |
| `navigate_to_pose` | Action `nav2_msgs/NavigateToPose` | Navigate to a single goal pose |
| `navigate_through_poses` | Action `nav2_msgs/NavigateThroughPoses` | Navigate through ordered poses without stopping at each |
| `follow_waypoints` | Action `nav2_msgs/FollowWaypoints` | Visit waypoints with optional task execution at each |
| `compute_path_to_pose` | Action `nav2_msgs/ComputePathToPose` | Request a plan from the planner server without moving |
| `follow_path` | Action `nav2_msgs/FollowPath` | Command the controller to track a given path |
| `spin`, `backup`, `drive_on_heading`, `wait` | Behavior actions | Invoke primitive behaviors directly |
| `/goal_pose` | Topic `PoseStamped` | Fire-and-forget goal (RViz "Nav2 Goal" tool) |
| `/initialpose` | Topic `PoseWithCovarianceStamped` | Seed AMCL |
| `/plan` | Topic `nav_msgs/Path` | Latest global plan (visualization) |
| `<costmap>/clear_entirely_<costmap>` | Service `nav2_msgs/ClearEntireCostmap` | Clear a costmap, used by recovery steps |

Use the action interfaces for application code, because they give cancellation, feedback, and a result code. Topic-based goals provide none of these.

**Example: sending a goal from the command line**

```bash
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
  "{pose: {header: {frame_id: map}, pose: {position: {x: 2.0, y: 1.0, z: 0.0}, \
  orientation: {z: 0.707, w: 0.707}}}}" --feedback
```

#### Python: Nav2 Simple Commander

`nav2_simple_commander` wraps the action clients in a synchronous `BasicNavigator` class. It is well suited to scripts, tests, and prototype mission logic.

```python
import math
import rclpy
from geometry_msgs.msg import PoseStamped
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult


def make_pose(nav: BasicNavigator, x: float, y: float, yaw: float) -> PoseStamped:
    pose = PoseStamped()
    pose.header.frame_id = 'map'
    pose.header.stamp = nav.get_clock().now().to_msg()
    pose.pose.position.x = x
    pose.pose.position.y = y
    pose.pose.orientation.z = math.sin(yaw / 2.0)
    pose.pose.orientation.w = math.cos(yaw / 2.0)
    return pose


def main():
    rclpy.init()
    nav = BasicNavigator()

    nav.setInitialPose(make_pose(nav, 0.0, 0.0, 0.0))
    nav.waitUntilNav2Active()          # blocks until localizer and navigator are active

    nav.goToPose(make_pose(nav, 2.0, 1.0, math.pi / 2))

    while not nav.isTaskComplete():
        feedback = nav.getFeedback()
        if feedback is not None:
            print(f'Distance remaining: {feedback.distance_remaining:.2f} m')

    result = nav.getResult()
    if result == TaskResult.SUCCEEDED:
        print('Goal reached')
    elif result == TaskResult.CANCELED:
        print('Goal canceled')
    else:
        print('Goal failed')

    rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Output**

```text
Distance remaining: 2.24 m
Distance remaining: 1.61 m
Distance remaining: 0.72 m
Goal reached
```

Other methods include `goThroughPoses`, `followWaypoints`, `getPath`, `clearAllCostmaps`, `cancelTask`, and `lifecycleShutdown`. Method names and optional arguments differ slightly between distributions.

#### C++: Action Client Node

Production applications that already live in C++ can call the action directly.

```cpp
#include <chrono>
#include <cmath>
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "rclcpp_action/rclcpp_action.hpp"
#include "nav2_msgs/action/navigate_to_pose.hpp"

using NavigateToPose = nav2_msgs::action::NavigateToPose;
using GoalHandle = rclcpp_action::ClientGoalHandle<NavigateToPose>;

class NavClient : public rclcpp::Node
{
public:
  NavClient() : Node("nav_client")
  {
    client_ = rclcpp_action::create_client<NavigateToPose>(this, "navigate_to_pose");
  }

  void send_goal(double x, double y, double yaw)
  {
    if (!client_->wait_for_action_server(std::chrono::seconds(10))) {
      RCLCPP_ERROR(get_logger(), "navigate_to_pose action server not available");
      return;
    }

    NavigateToPose::Goal goal;
    goal.pose.header.frame_id = "map";
    goal.pose.header.stamp = now();
    goal.pose.pose.position.x = x;
    goal.pose.pose.position.y = y;
    goal.pose.pose.orientation.z = std::sin(yaw / 2.0);
    goal.pose.pose.orientation.w = std::cos(yaw / 2.0);

    rclcpp_action::Client<NavigateToPose>::SendGoalOptions options;
    options.feedback_callback =
      [this](GoalHandle::SharedPtr, const std::shared_ptr<const NavigateToPose::Feedback> fb) {
        RCLCPP_INFO(get_logger(), "Distance remaining: %.2f m", fb->distance_remaining);
      };
    options.result_callback =
      [this](const GoalHandle::WrappedResult & result) {
        switch (result.code) {
          case rclcpp_action::ResultCode::SUCCEEDED:
            RCLCPP_INFO(get_logger(), "Goal reached");
            break;
          case rclcpp_action::ResultCode::ABORTED:
            RCLCPP_ERROR(get_logger(), "Goal aborted");
            break;
          case rclcpp_action::ResultCode::CANCELED:
            RCLCPP_WARN(get_logger(), "Goal canceled");
            break;
          default:
            break;
        }
      };

    client_->async_send_goal(goal, options);
  }

private:
  rclcpp_action::Client<NavigateToPose>::SharedPtr client_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<NavClient>();
  node->send_goal(2.0, 1.0, 1.57);
  rclcpp::spin(node);
  rclcpp::shutdown();
  return 0;
}
```

**Key Points**

- Always stamp goals with the correct `frame_id` (normally `map`) and a valid orientation quaternion. An all-zero quaternion is invalid and a common cause of rejected goals.
- Treat `ABORTED` as a normal outcome that your application must handle, for example by retrying, choosing an alternate goal, or escalating to an operator.
- Keep mission logic (what to do) separate from navigation (how to get there). Mission code should use only the action interfaces above, which makes it testable against a loopback simulator.

---

### Behavior Tree Customization

The BT decides how planning, following, and recovery interleave. The default tree replans periodically, follows the path, and on failure clears costmaps and runs recovery behaviors in a round-robin. To change behavior, point `bt_navigator` at your own XML tree (for example through `default_nav_to_pose_bt_xml`, or by passing a tree path in the goal where your distribution supports it).

The following is a simplified tree in BehaviorTree.CPP v4 syntax (newer releases). Older releases that use v3 use a different XML dialect, so start from the XML file shipped with your installed version.

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <RecoveryNode number_of_retries="1" name="ComputePathToPose">
            <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
            <ClearEntireCostmap name="ClearGlobalCostmap-Context"
                                service_name="global_costmap/clear_entirely_global_costmap"/>
          </RecoveryNode>
        </RateController>
        <RecoveryNode number_of_retries="1" name="FollowPath">
          <FollowPath path="{path}" controller_id="FollowPath"/>
          <ClearEntireCostmap name="ClearLocalCostmap-Context"
                              service_name="local_costmap/clear_entirely_local_costmap"/>
        </RecoveryNode>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearingActions">
            <ClearEntireCostmap name="ClearLocalCostmap-Subtree"
                                service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap name="ClearGlobalCostmap-Subtree"
                                service_name="global_costmap/clear_entirely_global_costmap"/>
          </Sequence>
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

**Control-flow nodes in this tree**

- `PipelineSequence` ticks its children in order and keeps re-ticking the earlier ones, so replanning continues while the follower runs.
- `RateController` limits how often its child ticks, here replanning at 1 Hz.
- `RecoveryNode` runs its first child and, on failure, runs its second child (the recovery) and retries up to `number_of_retries` times.
- `RoundRobin` cycles through recovery actions across successive recovery attempts.

Nav2 also supports custom BT nodes, written as C++ plugins and listed in the BT navigator's plugin configuration, and Groot can be used to inspect and edit trees visually (compatibility depends on the Groot version and BT library version).

---

### Writing Custom Plugins

Any algorithm slot (global planner, controller, smoother, goal checker, costmap layer, behavior, BT node) can be replaced with your own plugin. A global planner implements the `nav2_core::GlobalPlanner` interface.

```cpp
// include/my_planner/straight_line.hpp
#pragma once
#include <memory>
#include <string>
#include <functional>

#include "nav2_core/global_planner.hpp"
#include "nav2_costmap_2d/costmap_2d_ros.hpp"
#include "nav_msgs/msg/path.hpp"
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "tf2_ros/buffer.h"

namespace my_planner
{
class StraightLine : public nav2_core::GlobalPlanner
{
public:
  void configure(
    const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent, std::string name,
    std::shared_ptr<tf2_ros::Buffer> tf,
    std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros) override;
  void cleanup() override {}
  void activate() override {}
  void deactivate() override {}

  // Newer releases add a cancel_checker argument; older releases omit it.
  nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal,
    std::function<bool()> cancel_checker) override;

private:
  rclcpp::Clock::SharedPtr clock_;
  rclcpp::Logger logger_{rclcpp::get_logger("StraightLine")};
  std::string name_, global_frame_;
  double interpolation_resolution_{0.1};
};
}  // namespace my_planner
```

```cpp
// src/straight_line.cpp
#include <algorithm>
#include <cmath>
#include "my_planner/straight_line.hpp"
#include "nav2_util/node_utils.hpp"
#include "pluginlib/class_list_macros.hpp"

namespace my_planner
{
void StraightLine::configure(
  const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent, std::string name,
  std::shared_ptr<tf2_ros::Buffer>, std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros)
{
  auto node = parent.lock();
  clock_ = node->get_clock();
  logger_ = node->get_logger();
  name_ = name;
  global_frame_ = costmap_ros->getGlobalFrameID();

  nav2_util::declare_parameter_if_not_declared(
    node, name_ + ".interpolation_resolution", rclcpp::ParameterValue(0.1));
  node->get_parameter(name_ + ".interpolation_resolution", interpolation_resolution_);
}

nav_msgs::msg::Path StraightLine::createPlan(
  const geometry_msgs::msg::PoseStamped & start,
  const geometry_msgs::msg::PoseStamped & goal,
  std::function<bool()>)
{
  nav_msgs::msg::Path path;
  path.header.stamp = clock_->now();
  path.header.frame_id = global_frame_;

  if (start.header.frame_id != global_frame_ || goal.header.frame_id != global_frame_) {
    RCLCPP_ERROR(logger_, "Start and goal must be in the %s frame", global_frame_.c_str());
    return path;
  }

  const double dx = goal.pose.position.x - start.pose.position.x;
  const double dy = goal.pose.position.y - start.pose.position.y;
  const int n = std::max(1, static_cast<int>(std::hypot(dx, dy) / interpolation_resolution_));

  for (int i = 0; i <= n; ++i) {
    geometry_msgs::msg::PoseStamped p;
    p.header = path.header;
    p.pose.position.x = start.pose.position.x + dx * i / n;
    p.pose.position.y = start.pose.position.y + dy * i / n;
    p.pose.orientation = goal.pose.orientation;
    path.poses.push_back(p);
  }
  return path;
}
}  // namespace my_planner

PLUGINLIB_EXPORT_CLASS(my_planner::StraightLine, nav2_core::GlobalPlanner)
```

```xml
<!-- my_planner_plugin.xml -->
<library path="my_planner_plugin">
  <class name="my_planner::StraightLine" type="my_planner::StraightLine"
         base_class_type="nav2_core::GlobalPlanner">
    <description>Straight-line global planner (illustrative)</description>
  </class>
</library>
```

```cmake
# CMakeLists.txt (excerpt)
find_package(ament_cmake REQUIRED)
find_package(nav2_core REQUIRED)
find_package(nav2_costmap_2d REQUIRED)
find_package(nav2_util REQUIRED)
find_package(pluginlib REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)

add_library(my_planner_plugin SHARED src/straight_line.cpp)
target_include_directories(my_planner_plugin PUBLIC include)
ament_target_dependencies(my_planner_plugin nav2_core nav2_costmap_2d nav2_util pluginlib rclcpp_lifecycle)

pluginlib_export_plugin_description_file(nav2_core my_planner_plugin.xml)
install(TARGETS my_planner_plugin LIBRARY DESTINATION lib)
install(DIRECTORY include/ DESTINATION include)
ament_package()
```

Select the plugin through parameters:

```yaml
planner_server:
  ros__parameters:
    planner_plugins: ["Custom"]
    Custom:
      plugin: "my_planner::StraightLine"
      interpolation_resolution: 0.05
```

**Key Points**

- The value of `plugin` must match the `name` attribute of the `<class>` element in the plugin XML.
- Plugin interface signatures (`configure`, `createPlan`, and so on) change between distributions, so compile against the headers of the exact distribution you deploy.
- Declare plugin parameters with `declare_parameter_if_not_declared` so the plugin runs correctly under different parameter files.

---

### Safety and Constraint Features

- **Collision monitor.** It runs independently of the planner and controller, and it checks the final velocity command against sensor data. Its actions include `stop`, `slowdown`, `limit`, and `approach`. Treat it as a software safety layer and not a replacement for a certified hardware safety system.
- **Costmap filters.** These use a mask map to add keepout zones (`KeepoutFilter`), speed-restricted zones (`SpeedFilter`), or binary flags (`BinaryFilter`), which lets a site operator constrain robots without retraining anything.
- **Velocity smoothing and limits.** These bound acceleration for mechanical safety and ride quality. Their limits should match the base driver's own limits.
- **Watchdogs.** The base driver should stop the robot if `cmd_vel` stops arriving, independent of Nav2.

---

### Testing and Debugging

#### Test Strategy

| Level | Technique |
| --- | --- |
| Unit | Test custom plugins (planner, layer, controller) in isolation with `ament_cmake_gtest` and mock costmaps |
| Integration | Launch Nav2 against the loopback simulator or a physics simulator with `launch_testing`, send goals through an action client, and assert results and timing |
| Regression | Replay recorded bags (`ros2 bag`) with fixed maps and goals, and compare success rate and path length across parameter changes |
| System | Run on the hardware with staged complexity: open space, then static obstacles, then dynamic obstacles |

Run simulation-based tests in CI with `use_sim_time:=true`, and pin the container image to the target distribution so results are reproducible.

#### Diagnostic Commands

```bash
ros2 node list | grep -E "planner|controller|bt_navigator|amcl"
ros2 lifecycle get /bt_navigator
ros2 param get /controller_server controller_frequency
ros2 topic echo /amcl_pose --once
ros2 topic hz /local_costmap/costmap
ros2 action list -t
ros2 run tf2_ros tf2_echo map base_link
```

In RViz, display the global and local costmaps, the `/plan` path, the AMCL particle cloud, the laser scan, and the robot footprint. Misaligned scan and map is the quickest visual test of a localization or TF problem.

#### Common Failures

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Servers stay Inactive, stack never starts | Plugin not found, invalid parameter, a missing dependency during `configure` | Read the failing node's log. Check plugin names against the installed version |
| Goal rejected immediately | Navigation not active yet, goal frame wrong, zero quaternion | `ros2 lifecycle get`, check `frame_id` and orientation |
| "Timed out waiting for transform" or extrapolation errors | Missing `map → odom` (AMCL not initialized), `use_sim_time` mismatch, slow or late TF | `tf2_echo`, set the initial pose, align `use_sim_time` on every node |
| Robot starts, then drifts or oscillates in pose | Poor odometry, wrong AMCL motion-model noise, sensor frame misaligned | Compare scan to map in RViz. Check odometry calibration and the URDF sensor pose |
| "Failed to create a plan" | Goal in an occupied or unknown cell, start off the costmap, `allow_unknown` false, inflation too large for a narrow passage | Inspect the global costmap. Raise `tolerance` or reduce `inflation_radius` |
| Robot does not move despite a valid plan | `cmd_vel` remap mismatch, base driver not subscribed, stamped versus unstamped message mismatch, collision monitor stopping it | `ros2 topic echo` along the chain `cmd_vel_nav → cmd_vel_smoothed → cmd_vel` |
| Stops often or moves slowly | Obstacles marked from sensor noise, self-detection in the scan, an overly large footprint, inflation too high | View the local costmap for phantom obstacles. Filter the robot body out of sensor data |
| Costmap not clearing or "sensor origin out of bounds" warnings | Sensor frame wrong or outside the costmap window, raytrace range too short | Check frame IDs, `raytrace_max_range`, and costmap size |
| Sensor data ignored | QoS mismatch (reliable subscriber to a best-effort publisher, or the reverse) | `ros2 topic info -v` and set the matching QoS profile |

---

### Operational Practices

- **Configuration management.** Keep a base parameter file plus per-robot overlays, validate them in CI by launching the stack headless and checking that all lifecycle nodes reach Active.
- **Version discipline.** Pin the ROS 2 distribution and Nav2 version, and review release notes and migration guides before upgrading, since parameter and API changes are common between releases.
- **Observability.** Log goal outcomes (result code, duration, recovery counts), monitor the lifecycle state and bond health, and record bags of key topics (`/tf`, `/scan`, `/odom`, `/plan`, costmaps, `/cmd_vel`) for post-incident analysis.
- **Layered architecture.** Keep application and fleet logic above the action interface. Treat the Nav2 stack as a replaceable navigation service so that BTs, planners, and controllers can be tuned or swapped without touching mission code.
- **Tuning order.** Establish reliable odometry and TF first, then localization, then costmaps, then planner and controller parameters, then BT recovery behavior. Tuning controller parameters on top of unreliable localization wastes effort.

**Conclusion**

Nav2 integration is mostly a contract-checking exercise. The robot must provide a correct TF tree, odometry, sensor data, and a velocity-command consumer, and Nav2 supplies localization, costmaps, planning, control, and recovery through lifecycle-managed servers coordinated by a behavior tree. A reliable deployment pairs a version-pinned parameter set with a launch file wrapping `nav2_bringup`, an action-based application interface, and an independent safety layer. Most delays come from frames, time sources, QoS settings, and version-specific parameter or plugin names, so verify those against your distribution's documentation before tuning algorithms.

**Next Steps**

- Bring up the loopback or TurtleBot simulation, send goals through `BasicNavigator`, and watch the lifecycle states and the TF tree.
- Port your robot's URDF, odometry, and sensor drivers, and validate them with the contract checklist before enabling navigation.
- Tune costmap inflation and controller parameters against recorded runs, then add the collision monitor and costmap filters.
- Replace the default BT with a customized tree and write one custom plugin.

**Related Topics**

- TF2 and REP-105 Frame Conventions
- `robot_localization` Sensor Fusion (EKF/UKF)
- SLAM Toolbox and Map Management
- BehaviorTree.CPP and Groot
- Smac Planners (Hybrid-A*, State Lattice) and MPPI Controller Tuning
- Costmap 2D Layers and Filters (Keepout, Speed)
- Nav2 Docking and Route Server
- Multi-Robot Navigation and Namespacing
- ros2_control and Base Controller Integration
- Gazebo / Isaac Sim Integration for Navigation Testing
- ROS 2 QoS Profiles and DDS Tuning
- Fleet Management (Open-RMF)
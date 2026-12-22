## Navigation Stack Architecture


### Overview

**Nav2** (the ROS 2 Navigation Stack, package family `nav2_*`) is the standard open-source framework for autonomous mobile-robot navigation in ROS 2. Given a goal pose (or a list of poses, a route, or a dock), it produces safe velocity commands that drive the robot there. It senses the environment, plans paths, follows them, recovers from failure, and keeps the robot from hitting things.

Nav2 is a **composition of independent, lifecycle-managed servers** coordinated by a **Behavior Tree (BT)**, with algorithms supplied as **runtime-loadable plugins**.

Three terms recur throughout:

- A **lifecycle managed node** is a ROS 2 node with a standard state machine (`Unconfigured`, `Inactive`, `Active`, `Finalized`). External callers drive it through transitions (`configure`, `activate`, `deactivate`, `cleanup`, `shutdown`), and each transition runs a user callback.
- A **ROS 2 action** is an asynchronous, cancellable request/response interface with periodic feedback, used for long-running tasks such as "drive to this pose".
- A **Behavior Tree** is a hierarchical, tick-driven control structure whose leaves are actions and conditions and whose interior nodes (sequences, fallbacks, decorators) define control flow.

**Key Points**

- Nav2 is not a single node. It is a set of **task servers** (planner, controller, smoother, behaviors, waypoint follower, route, docking), a **BT navigator** that orchestrates them, **costmaps** that model the environment, and a **velocity post-processing pipeline** (smoother and collision monitor).
- Servers communicate through **actions and services**, so each is replaceable and independently testable. Algorithms are **plugins** selected by name in YAML.
- A **lifecycle manager** brings all servers up and down in a deterministic order and monitors their liveness with a **bond** heartbeat.
- Localization is an **external input** to Nav2. It provides the `map → odom` transform, and Nav2 does not mandate a specific localizer.
- Nav2 is software navigation, not a functional-safety system. Safety-relevant robots need independent hardware safety (safety lidar, certified stop circuits, drive-level watchdogs).
- The API and plugin signatures change between ROS 2 distributions. Code samples below target the Jazzy-to-Kilted generation, and a release-evolution section lists differences to verify.

### Architectural Principles

| Principle | Realization in Nav2 | Consequence |
| --- | --- | --- |
| Separation of concerns | Planning, control, smoothing, recovery, and orchestration live in separate servers | Replace the planner without touching the controller |
| Orchestration separate from computation | A BT decides *what to do next*. Servers decide *how* | Navigation logic is edited as XML, not recompiled |
| Plugin-based algorithms | `pluginlib` loads planners, controllers, smoothers, behaviors, costmap layers, goal checkers, and BT nodes by name | New algorithms ship as libraries and are enabled in YAML |
| Lifecycle management | Every server is a lifecycle node | Ordered bringup, safe teardown, recoverable faults |
| Action-based task interfaces | Long-running work uses actions with feedback and cancellation | Clients can preempt, monitor, and time out |
| Layered environment model | Costmaps are stacks of layers (static, obstacle, inflation, filters) | Behavior is composed from layers |
| Defense in depth for velocity | Controller output passes through a smoother, then a collision monitor | A late safety net exists even if the controller misjudges |
| Frame discipline | A strict `map → odom → base_link` TF tree | Local control is smooth, global pose is drift-corrected |

### System Context and Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 620" font-family="sans-serif" font-size="13" role="img">
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Nav2 Layered Architecture (svg_diagram)</text>
<rect x="20" y="38" width="780" height="46" rx="10" fill="#4c8bf5" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="410" y="66" text-anchor="middle" fill="currentColor">Clients: fleet manager, mission logic, UI, nav2_simple_commander (actions and services)</text>
<line x1="410" y1="84" x2="410" y2="104" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<rect x="20" y="104" width="780" height="46" rx="10" fill="#f5a623" fill-opacity="0.16" stroke="currentColor" stroke-width="1.5" />
<text x="410" y="132" text-anchor="middle" fill="currentColor">bt_navigator: NavigateToPose and NavigateThroughPoses actions + Behavior Tree executor</text>
<line x1="410" y1="150" x2="410" y2="170" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<rect x="20" y="170" width="780" height="130" rx="12" fill="#30a46c" fill-opacity="0.10" stroke="currentColor" stroke-width="1.5" />
<text x="410" y="190" text-anchor="middle" font-weight="bold" fill="currentColor">Task servers (lifecycle nodes, action servers, plugin hosts)</text>
<rect x="32" y="206" width="118" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="91" y="232" text-anchor="middle" fill="currentColor">planner_server</text>
<text x="91" y="252" text-anchor="middle" font-size="11" fill="currentColor">global path</text>
<text x="91" y="268" text-anchor="middle" font-size="11" fill="currentColor">+ global costmap</text>
<rect x="157" y="206" width="118" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="216" y="232" text-anchor="middle" fill="currentColor">smoother_server</text>
<text x="216" y="252" text-anchor="middle" font-size="11" fill="currentColor">path smoothing</text>
<rect x="282" y="206" width="118" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="341" y="232" text-anchor="middle" fill="currentColor">controller_server</text>
<text x="341" y="252" text-anchor="middle" font-size="11" fill="currentColor">path following</text>
<text x="341" y="268" text-anchor="middle" font-size="11" fill="currentColor">+ local costmap</text>
<rect x="407" y="206" width="118" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="466" y="232" text-anchor="middle" fill="currentColor">behavior_server</text>
<text x="466" y="252" text-anchor="middle" font-size="11" fill="currentColor">spin, backup,</text>
<text x="466" y="268" text-anchor="middle" font-size="11" fill="currentColor">wait, assisted</text>
<rect x="532" y="206" width="118" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="591" y="232" text-anchor="middle" fill="currentColor">waypoint_follower</text>
<text x="591" y="252" text-anchor="middle" font-size="11" fill="currentColor">multi-goal tasks</text>
<rect x="657" y="206" width="131" height="80" rx="8" fill="none" stroke="currentColor" />
<text x="722" y="232" text-anchor="middle" fill="currentColor">route / docking /</text>
<text x="722" y="250" text-anchor="middle" fill="currentColor">following servers</text>
<text x="722" y="268" text-anchor="middle" font-size="11" fill="currentColor">(optional)</text>
<line x1="410" y1="300" x2="410" y2="322" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<rect x="20" y="322" width="380" height="76" rx="10" fill="#8e8e93" fill-opacity="0.18" stroke="currentColor" stroke-width="1.5" />
<text x="210" y="350" text-anchor="middle" fill="currentColor">Environment model: Costmap2D layers</text>
<text x="210" y="372" text-anchor="middle" font-size="11" fill="currentColor">static, obstacle or voxel, inflation, filters</text>
<rect x="420" y="322" width="380" height="76" rx="10" fill="#8e8e93" fill-opacity="0.18" stroke="currentColor" stroke-width="1.5" />
<text x="610" y="350" text-anchor="middle" fill="currentColor">Localization and TF: map_server, AMCL or SLAM, EKF</text>
<text x="610" y="372" text-anchor="middle" font-size="11" fill="currentColor">map to odom to base_link</text>
<line x1="341" y1="286" x2="341" y2="420" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#navarr)" />
<text x="347" y="412" font-size="11" fill="currentColor">cmd_vel_nav</text>
<rect x="20" y="420" width="190" height="46" rx="10" fill="#e5484d" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="115" y="448" text-anchor="middle" fill="currentColor">controller output</text>
<rect x="240" y="420" width="170" height="46" rx="10" fill="#e5484d" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="325" y="448" text-anchor="middle" fill="currentColor">velocity_smoother</text>
<rect x="440" y="420" width="170" height="46" rx="10" fill="#e5484d" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="525" y="448" text-anchor="middle" fill="currentColor">collision_monitor</text>
<rect x="640" y="420" width="160" height="46" rx="10" fill="#e5484d" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="720" y="448" text-anchor="middle" fill="currentColor">cmd_vel to base</text>
<line x1="210" y1="443" x2="240" y2="443" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<line x1="410" y1="443" x2="440" y2="443" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<line x1="610" y1="443" x2="640" y2="443" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<line x1="720" y1="466" x2="720" y2="490" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<line x1="610" y1="490" x2="610" y2="398" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<line x1="210" y1="490" x2="210" y2="398" stroke="currentColor" stroke-width="1.5" marker-end="url(#navarr)" />
<rect x="20" y="490" width="780" height="46" rx="10" fill="#4c8bf5" fill-opacity="0.10" stroke="currentColor" stroke-width="1.5" />
<text x="410" y="518" text-anchor="middle" fill="currentColor">Robot: base driver, wheel odometry, lidar, depth camera, IMU, GPS</text>
<rect x="20" y="556" width="780" height="40" rx="10" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="410" y="581" text-anchor="middle" fill="currentColor">lifecycle_manager: ordered configure and activate, bond heartbeat, respawn handling</text>
</svg>

**Reading the diagram.** Requests flow downward and sensor data flows upward. The BT navigator is the only component that clients talk to for navigation, and the task servers are its collaborators. The velocity pipeline is a one-way chain between the controller and the robot base.

### Coordinate Frames and TF

**TF2** is ROS 2's transform library. It maintains a time-buffered tree of coordinate frames and answers queries such as "where is `base_link` in the `map` frame at time $t$?". Nav2 depends on a specific tree:

| Frame | Role | Typical Publisher |
| --- | --- | --- |
| `map` | Global, drift-corrected, world-fixed frame. Poses can jump when localization corrects. | Localizer (indirectly, through `map → odom`) |
| `odom` | Continuous, smooth, locally accurate frame that drifts over long distances | Odometry source (wheel odometry, EKF, visual or lidar odometry) |
| `base_link` | Robot body frame (often `base_footprint` for planar robots) | Odometry source |
| Sensor frames (`laser`, `camera_link`, `imu_link`) | Sensor mounting poses | `robot_state_publisher` from the URDF |

The localizer does not publish `map → base_link` directly. It computes the correction so that the tree stays a tree (each frame has one parent):

$$T^{map}_{odom} = T^{map}_{base}\,\left(T^{odom}_{base}\right)^{-1}$$

where $T^{map}_{base}$ is the localizer's estimate of the robot in the map and $T^{odom}_{base}$ is the odometry estimate. This lets the **local costmap and controller work in `odom`** (smooth, no jumps), while the **global costmap and planner work in `map`** (globally consistent).

**Operational rules**

- Every consumer uses a `transform_tolerance` to accept slightly stale transforms. Too small causes spurious "extrapolation into the future" errors, and too large hides localization latency.
- All nodes in a simulation must share `use_sim_time`, or TF lookups fail on timestamp mismatches.
- Multi-robot systems namespace the stack and remap `/tf` and `/tf_static` per robot, so each robot has its own tree.

### Package and Server Inventory

| Component | Package | Hosts | Responsibility |
| --- | --- | --- | --- |
| BT Navigator | `nav2_bt_navigator` | `NavigateToPose`, `NavigateThroughPoses` action servers, BT engine | Receives goals, runs the BT, returns result and feedback |
| Planner Server | `nav2_planner` | `ComputePathToPose`, `ComputePathThroughPoses` actions, **global costmap** | Computes a collision-free global path |
| Smoother Server | `nav2_smoother` | `SmoothPath` action | Improves path smoothness and clearance |
| Controller Server | `nav2_controller` | `FollowPath` action, **local costmap**, goal and progress checkers | Produces velocity commands tracking the path |
| Behavior Server | `nav2_behaviors` | `Spin`, `BackUp`, `DriveOnHeading`, `Wait`, `AssistedTeleop` actions | Recovery and utility maneuvers |
| Waypoint Follower | `nav2_waypoint_follower` | `FollowWaypoints` (and GPS variant) | Sequential multi-goal execution with task executors |
| Velocity Smoother | `nav2_velocity_smoother` | Subscription and publisher | Applies velocity and acceleration limits to commands |
| Collision Monitor | `nav2_collision_monitor` | Polygon and sensor-based checks | Last-line stop, slow-down, limit, or approach behavior |
| Docking Server | `opennav_docking` (Nav2 project) | `DockRobot`, `UndockRobot` | Precise docking at charging or static infrastructure |
| Route Server | `nav2_route` | `ComputeRoute`, `ComputeAndTrackRoute` | Graph-based routing over a pre-defined route network |
| Costmap 2D | `nav2_costmap_2d` | Layered grid map (library and node) | Environment representation for planning and control |
| Map Server | `nav2_map_server` | `map_server`, `map_saver`, costmap-filter info servers | Loads and serves maps and filter masks |
| AMCL | `nav2_amcl` | Particle filter localizer | Publishes `map → odom` |
| Lifecycle Manager | `nav2_lifecycle_manager` | `manage_nodes` service | Orchestrates lifecycle transitions and monitors liveness |
| Core interfaces | `nav2_core` | Abstract plugin base classes | Contract for planners, controllers, smoothers, behaviors, goal checkers |
| Messages | `nav2_msgs` | Actions, services, messages | Shared interface definitions |
| Bringup | `nav2_bringup` | Launch files and example parameters | Reference deployment |
| Simple Commander | `nav2_simple_commander` | Python API (`BasicNavigator`) | Scripted navigation tasks |

The Nav2 project also maintains a **Following Server** and a **Vector Object Server** (polygon and shape data feeding costmaps and filters) in recent releases. Availability is distribution-dependent.

### Interfaces

#### External Interfaces

| Interface | Type | Direction | Purpose |
| --- | --- | --- | --- |
| `navigate_to_pose` | Action `nav2_msgs/action/NavigateToPose` | Client → BT Navigator | Drive to one pose, optionally selecting a BT |
| `navigate_through_poses` | Action `nav2_msgs/action/NavigateThroughPoses` | Client → BT Navigator | Drive through an ordered list of poses |
| `follow_waypoints` | Action `nav2_msgs/action/FollowWaypoints` | Client → Waypoint Follower | Visit waypoints and run a task at each |
| `dock_robot` / `undock_robot` | Actions | Client → Docking Server | Docking maneuvers |
| `compute_route` | Action | Client → Route Server | Graph route computation |
| `/initialpose` | Topic `PoseWithCovarianceStamped` | Client → AMCL | Initialize or reset localization |
| `/goal_pose` | Topic `PoseStamped` | RViz → BT Navigator | Convenience goal input |
| `/cmd_vel` | Topic `Twist` or `TwistStamped` | Collision Monitor → robot base | Final velocity command |
| `/odom` | Topic `nav_msgs/Odometry` | Base → Nav2 | Velocity feedback |
| `/scan`, point clouds, ranges | Sensor topics | Sensors → costmaps and collision monitor | Obstacle observations |
| `/map` | Topic `OccupancyGrid`, latched (`transient_local`) | Map Server → consumers | Static map |
| `/tf`, `/tf_static` | TF | Many | Frame tree |

The command message type is a **version-dependent** point. Recent releases offer, and then default to, stamped velocity (`TwistStamped`) across the stack, while older releases use `Twist`. Check the parameters for the release in use.

#### Internal Interfaces (Server to Server)

| Caller | Callee | Interface |
| --- | --- | --- |
| BT Navigator | Planner Server | `ComputePathToPose` action |
| BT Navigator | Smoother Server | `SmoothPath` action |
| BT Navigator | Controller Server | `FollowPath` action |
| BT Navigator | Behavior Server | `Spin`, `BackUp`, `Wait`, and similar actions |
| BT Navigator | Costmaps | `clear_entirely_*` and `clear_except_*` services |
| Controller Server | Velocity Smoother | `cmd_vel_nav` topic |
| Velocity Smoother | Collision Monitor | `cmd_vel_smoothed` topic |
| Waypoint Follower | BT Navigator | `NavigateToPose` action (one goal per waypoint) |

#### Feedback and Results

`NavigateToPose` feedback reports the current pose, elapsed navigation time, estimated time remaining, number of recovery behaviors executed, and distance remaining. Results carry an error code and message in recent releases. Each server uses its own error code range, so clients can distinguish "no valid path" from "controller failed" from "transform error". Exact code values and fields vary by release.

### Navigation Request Lifecycle

```mermaid
sequenceDiagram
    participant C as Client
    participant BT as bt_navigator (BT engine)
    participant PL as planner_server
    participant SM as smoother_server
    participant CT as controller_server
    participant VS as velocity_smoother
    participant CM as collision_monitor
    participant R as Robot base
    C->>BT: NavigateToPose goal
    BT->>BT: load BT, init blackboard (goal)
    loop BT ticks
        BT->>PL: ComputePathToPose (rate-limited, replanning)
        PL-->>BT: path
        BT->>SM: SmoothPath
        SM-->>BT: smoothed path
        BT->>CT: FollowPath (once, then monitored)
        loop control loop at controller_frequency
            CT->>CT: local costmap update, compute cmd
            CT->>VS: cmd_vel_nav
            VS->>CM: cmd_vel_smoothed
            CM->>R: cmd_vel
        end
        CT-->>BT: FollowPath result
    end
    BT-->>C: feedback stream and final result
```

**Narrative**

1. The client sends a goal. The BT navigator loads the configured tree, places the goal on the **blackboard** (the BT's shared key-value store), and starts ticking.
2. Each tick evaluates nodes. A rate-limited branch periodically calls the planner to produce a fresh global path, which means the path adapts to new obstacles.
3. The optional smoothing step refines the path.
4. The controller server is asked to follow it. It runs its own loop at `controller_frequency` and returns when the goal checker is satisfied, it fails, or it is preempted.
5. If any action fails, BT fallback and recovery branches run (clear costmaps, spin, wait, back up) and then retry.
6. The BT navigator streams feedback and returns a final result to the client.

### Lifecycle Management and Bringup

#### Why Lifecycle

A navigation stack has strict dependencies. Costmaps need TF, the planner needs the map, the BT needs every server's action interface, and the controller must not run before localization is valid. Lifecycle nodes allow **configure everything first, then activate in dependency order**, and **deactivate and clean up in reverse order**. Resources such as large grids, sensor subscriptions, and plugins are created in `on_configure`, and processing starts only in `on_activate`.

#### Lifecycle Manager

`nav2_lifecycle_manager` receives an ordered list of node names and drives each through `configure` then `activate`. Typical deployments run **two** managers:

| Manager | Nodes (in order) | Purpose |
| --- | --- | --- |
| `lifecycle_manager_localization` | `map_server`, `amcl` | Provides map and `map → odom` |
| `lifecycle_manager_navigation` | `controller_server`, `smoother_server`, `planner_server`, `behavior_server`, `bt_navigator`, `waypoint_follower`, `velocity_smoother`, `collision_monitor`, `docking_server` | The navigation stack itself |

**Example**

```yaml
lifecycle_manager_navigation:
  ros__parameters:
    autostart: true
    node_names:
      - controller_server
      - smoother_server
      - planner_server
      - behavior_server
      - bt_navigator
      - waypoint_follower
      - velocity_smoother
      - collision_monitor
      - docking_server
    bond_timeout: 4.0
    attempt_respawn_reconnection: true
    bond_respawn_max_duration: 10.0
```

**Bond heartbeat.** The lifecycle manager forms a **bond** (a heartbeat connection from the `bondcpp` library) with each managed node. If a node stops responding for `bond_timeout`, the manager either brings the whole stack down (default, fail-safe) or attempts to reconnect when a respawn is configured. A node crash therefore cannot silently leave a half-working stack.

**Management service.** The manager exposes `manage_nodes` (`nav2_msgs/srv/ManageLifecycleNodes`) with commands such as startup, pause, resume, reset, and shutdown, useful for operator tools and fleet software.

```mermaid
flowchart TD
    A[Launch: robot_state_publisher, base driver, sensors] --> B[Localization manager]
    B --> B1[map_server configure and activate]
    B1 --> B2[amcl configure and activate]
    B2 --> C[Initial pose set: map to odom available]
    C --> D[Navigation manager: configure all nodes in order]
    D --> D1[Costmaps and plugins created in on_configure]
    D1 --> E[Activate: controller, smoother, planner, behaviors]
    E --> F[Activate bt_navigator: action servers open]
    F --> G[Activate velocity_smoother and collision_monitor]
    G --> H[Stack ready: accept goals]
    D -->|configure FAILURE| X[Abort bringup, report failing node]
    E -->|bond lost later| Y[Manager deactivates stack or respawns]
```

#### Composition

By default, each server runs in its own process. With `use_composition`, the servers are loaded as components into one container process. This reduces memory, discovery overhead, and DDS participants, and enables **intra-process communication** so large messages (costmaps, point clouds, velocity commands) are passed without serialization. Recent releases extend support for zero-copy communication in composed bringups.

| Mode | Advantage | Risk |
| --- | --- | --- |
| Separate processes | Fault isolation: one crash does not take down all servers | More DDS participants, serialization costs |
| Composed container | Lower latency and memory, shared executor | A crash or a blocking plugin affects every server in the process |

#### Reference Launch

```bash
ros2 launch nav2_bringup bringup_launch.py \
  map:=/maps/warehouse.yaml \
  params_file:=/config/nav2_params.yaml \
  use_sim_time:=false \
  autostart:=true \
  use_composition:=True
```

`bringup_launch.py` includes a localization launch (map server, AMCL) and a navigation launch (the task servers). Replace either with your own launch file when using a different localizer, but keep the same node names and lifecycle ordering.

### Behavior Tree Navigator

#### Behavior Tree Concepts

A BT is ticked at a fixed rate. Each node returns `SUCCESS`, `FAILURE`, or `RUNNING`.

| Node Category | Role | Nav2 Examples |
| --- | --- | --- |
| Action | Calls a server or performs work | `ComputePathToPose`, `FollowPath`, `Spin`, `BackUp`, `Wait`, `ClearEntireCostmap` |
| Condition | Tests state and returns success or failure | `GoalReached`, `IsStuck`, `GoalUpdated`, `IsBatteryLow` |
| Control | Defines how children are evaluated | `PipelineSequence`, `RecoveryNode`, `RoundRobin`, `ReactiveFallback`, `Sequence`, `Fallback` |
| Decorator | Modifies a single child | `RateController`, `DistanceController`, `SpeedController`, `GoalUpdater`, `Repeat`, `Inverter` |

The Nav2-specific control nodes matter most:

- **`PipelineSequence`** ticks the first children repeatedly while the last child runs. This lets replanning continue while path following is `RUNNING`.
- **`RecoveryNode`** runs its first child. If that fails, it runs the second child (the recovery) and retries, up to `number_of_retries`.
- **`RoundRobin`** cycles through its children on successive failures, so each recovery gets its turn.
- **`ReactiveFallback`** re-evaluates earlier children each tick, so a new goal (`GoalUpdated`) interrupts recovery immediately.

Nav2 uses the **BehaviorTree.CPP** library (version 4 in recent releases), and BT nodes are plugins loaded by the navigator.

#### Navigators

The BT navigator hosts **navigator plugins**, each exposing one action and associating it with a default BT file. The built-in ones are `NavigateToPose` and `NavigateThroughPoses`. Custom navigator plugins (for example, a custom mission action) can be added without modifying the navigator node.

#### Default Navigation Tree (Simplified)

```mermaid
flowchart TD
    ROOT[RecoveryNode: NavigateRecovery retries 6] --> NAV[PipelineSequence: NavigateWithReplanning]
    ROOT --> REC[ReactiveFallback: RecoveryFallback]
    NAV --> RATE[RateController 1 Hz]
    NAV --> FP[RecoveryNode: FollowPath retries 1]
    RATE --> CP[ComputePathToPose, with planner recovery]
    FP --> FOLLOW[FollowPath]
    FP --> FPR[Clear local costmap]
    REC --> GU[GoalUpdated condition]
    REC --> RR[RoundRobin: RecoveryActions]
    RR --> CLR[Clear local and global costmaps]
    RR --> SPIN[Spin]
    RR --> WAIT[Wait]
    RR --> BACK[BackUp]
```

**Example**

The following is a simplified tree in BehaviorTree.CPP v4 format. The shipped default trees add selectors, error-code-aware recovery nodes, and more ports, and the attribute names can differ across releases.

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <RecoveryNode number_of_retries="1" name="ComputePathToPose">
            <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </RecoveryNode>
        </RateController>
        <RecoveryNode number_of_retries="1" name="FollowPath">
          <FollowPath path="{path}" controller_id="FollowPath" goal_checker_id="general_goal_checker"/>
          <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
        </RecoveryNode>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearingActions">
            <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </Sequence>
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5.0"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

**Why this structure works**

- Replanning at 1 Hz means path updates are cheap relative to the 20 Hz controller, while still reacting to changes.
- Recoveries escalate, from clearing stale costmap data to rotating, waiting, and backing up. `RoundRobin` ensures each is tried in turn.
- The overall retry limit bounds how long the stack tries before reporting failure to the client.

#### Blackboard

The BT blackboard carries shared variables. Common ones include the goal, the current path, selected planner and controller identifiers, goal checker identifier, and error codes. The navigator pre-populates entries such as the goal and the robot's TF frame names. Keeping variable names consistent matters because ports bind by name.

#### Custom BT Node

A condition node that succeeds only when the path is longer than a threshold:

```cpp
#include <cmath>
#include <string>

#include "behaviortree_cpp/bt_factory.h"
#include "behaviortree_cpp/condition_node.h"
#include "nav_msgs/msg/path.hpp"

namespace my_bt
{

class IsPathLongCondition : public BT::ConditionNode
{
public:
  IsPathLongCondition(const std::string & name, const BT::NodeConfiguration & config)
  : BT::ConditionNode(name, config) {}

  static BT::PortsList providedPorts()
  {
    return {
      BT::InputPort<nav_msgs::msg::Path>("path", "Path to measure"),
      BT::InputPort<double>("min_length", 5.0, "Length threshold in meters")};
  }

  BT::NodeStatus tick() override
  {
    nav_msgs::msg::Path path;
    double min_length{5.0};
    if (!getInput("path", path) || !getInput("min_length", min_length)) {
      return BT::NodeStatus::FAILURE;
    }
    double length = 0.0;
    for (std::size_t i = 1; i < path.poses.size(); ++i) {
      const auto & a = path.poses[i - 1].pose.position;
      const auto & b = path.poses[i].pose.position;
      length += std::hypot(b.x - a.x, b.y - a.y);
    }
    return length >= min_length ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }
};

}  // namespace my_bt

BT_REGISTER_NODES(factory)
{
  factory.registerNodeType<my_bt::IsPathLongCondition>("IsPathLong");
}
```

Build it as a shared library and add its name to the BT navigator's custom plugin library list (the parameter name and whether built-in libraries must also be listed vary by release). Then use `<IsPathLong path="{path}" min_length="8.0"/>` in the XML. Tick methods must be non-blocking and short, because they run on the navigator's loop.

### Planner Server

The planner server hosts the **global costmap** and one or more **global planner plugins**, selected per request by `planner_id`. It computes a path from start to goal on demand. Planning is triggered by the BT, not by a periodic timer inside the server.

| Planner Plugin | Algorithm | Robot Model | Typical Use |
| --- | --- | --- | --- |
| `NavfnPlanner` | Dijkstra or A* on a potential field | Circular, holonomic-style paths | Simple, fast baseline |
| `SmacPlanner2D` | A* on a 2D grid with cost awareness | Circular | Robust grid planning with smoothing |
| `SmacPlannerHybrid` | Hybrid-A* (continuous heading, motion-primitive search) | Ackermann, differential with curvature limits | Car-like and large robots |
| `SmacPlannerLattice` | State lattice with precomputed primitives | Arbitrary kinematics (differential, omni, Ackermann, legged) | Non-trivial kinematic constraints |
| `ThetaStarPlanner` | Any-angle search (Theta*) | Circular | Straighter paths |

**Cost-aware search (simplified).** Grid planners expand nodes by minimizing $f(n) = g(n) + h(n)$, where $g$ is the accumulated cost and $h$ is an admissible heuristic. The traveled cost typically combines distance with the costmap value of the cell entered:

$$g(n') = g(n) + d(n,n')\,\bigl(1 + \alpha\,c(n')\bigr)$$

where $d$ is step length, $c$ is the cell cost normalized to $[0,1]$, and $\alpha$ is a tunable penalty weight (named differently in each planner, for example a travel-cost multiplier). [Inference] This is the general form and each planner adds its own terms (turning, reversing, and change-of-direction penalties).

**Key Points**

- The planner works on the **global costmap**, which is usually larger and slower than the local one.
- A planner failure returns an error code to the BT, which can decide to clear the costmap, retry, or give up.
- Hybrid and lattice planners are chosen when the robot cannot turn in place or has a footprint where kinematic feasibility matters.
- `expected_planner_frequency` is a monitoring threshold. The server warns when requests arrive faster than planning can complete, and it does not itself schedule planning.

#### Planner Plugin Interface and Skeleton

Planners implement `nav2_core::GlobalPlanner`. The skeleton below follows the Jazzy-to-Kilted-era signature, and Lyrical migrates to the `nav2_ros_common` node types, so check the interface header for your release.

```cpp
// straight_line_planner.hpp
#pragma once

#include <memory>
#include <string>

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

  nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal,
    std::function<bool()> cancel_checker) override;

private:
  nav2_costmap_2d::Costmap2D * costmap_{nullptr};
  std::string global_frame_;
  double step_{0.1};
};

}  // namespace my_planner
```

```cpp
// straight_line_planner.cpp
#include "my_planner/straight_line_planner.hpp"

#include <cmath>

#include "nav2_core/planner_exceptions.hpp"
#include "nav2_util/node_utils.hpp"
#include "pluginlib/class_list_macros.hpp"

namespace my_planner
{

void StraightLine::configure(
  const rclcpp_lifecycle::LifecycleNode::WeakPtr & parent, std::string name,
  std::shared_ptr<tf2_ros::Buffer>, std::shared_ptr<nav2_costmap_2d::Costmap2DROS> costmap_ros)
{
  auto node = parent.lock();
  costmap_ = costmap_ros->getCostmap();
  global_frame_ = costmap_ros->getGlobalFrameID();
  nav2_util::declare_parameter_if_not_declared(
    node, name + ".interpolation_resolution", rclcpp::ParameterValue(0.1));
  node->get_parameter(name + ".interpolation_resolution", step_);
}

nav_msgs::msg::Path StraightLine::createPlan(
  const geometry_msgs::msg::PoseStamped & start,
  const geometry_msgs::msg::PoseStamped & goal,
  std::function<bool()> cancel_checker)
{
  nav_msgs::msg::Path path;
  path.header.frame_id = global_frame_;
  path.header.stamp = start.header.stamp;

  const double dx = goal.pose.position.x - start.pose.position.x;
  const double dy = goal.pose.position.y - start.pose.position.y;
  const double dist = std::hypot(dx, dy);
  const int n = std::max(1, static_cast<int>(dist / step_));

  for (int i = 0; i <= n; ++i) {
    if (cancel_checker()) {
      throw nav2_core::PlannerCancelled("Planning cancelled");
    }
    geometry_msgs::msg::PoseStamped p;
    p.header = path.header;
    p.pose.position.x = start.pose.position.x + dx * i / n;
    p.pose.position.y = start.pose.position.y + dy * i / n;
    p.pose.orientation = goal.pose.orientation;

    unsigned int mx, my;
    if (!costmap_->worldToMap(p.pose.position.x, p.pose.position.y, mx, my) ||
      costmap_->getCost(mx, my) >= nav2_costmap_2d::INSCRIBED_INFLATED_OBSTACLE)
    {
      throw nav2_core::NoValidPathCouldBeFound("Straight line is blocked");
    }
    path.poses.push_back(p);
  }
  return path;
}

}  // namespace my_planner

PLUGINLIB_EXPORT_CLASS(my_planner::StraightLine, nav2_core::GlobalPlanner)
```

```xml
<!-- global_planner_plugin.xml -->
<library path="my_planner">
  <class type="my_planner::StraightLine" base_class_type="nav2_core::GlobalPlanner">
    <description>Straight-line planner with costmap validation.</description>
  </class>
</library>
```

```cmake
pluginlib_export_plugin_description_file(nav2_core global_planner_plugin.xml)
```

Enable it in YAML by adding a name to `planner_plugins` and providing its `plugin` string (`my_planner::StraightLine`).

### Smoother Server

The smoother server exposes `SmoothPath` and hosts **smoother plugins**. It reduces jaggedness from grid-based search and can push the path away from obstacles.

| Smoother | Method | Notes |
| --- | --- | --- |
| `SimpleSmoother` | Iterative gradient-based smoothing and data fidelity | Fast, no costmap clearance awareness |
| `CostmapSmoother` | Smoothing with costmap-aware clearance | Better clearance in tight spaces |
| `SavitzkyGolaySmoother` | Polynomial local fit filter | Very cheap, light smoothing |

Smoothing is optional, and a path smoother is often part of the BT between planning and following. Some planners (Smac) embed their own smoother.

### Controller Server

The controller server hosts the **local costmap**, **controller plugins**, a **progress checker**, and one or more **goal checkers**. It executes the `FollowPath` action by running a control loop at `controller_frequency`:

1. Update the local costmap and robot pose.
2. Ask the controller plugin for a velocity command given the path, pose, and current velocity.
3. Publish `cmd_vel_nav`.
4. Check progress and goal conditions.

#### Controller Plugins

| Controller | Method | Strengths | Considerations |
| --- | --- | --- | --- |
| `DWB` (Dynamic Window approach family) | Samples velocities, scores trajectories with configurable critics | Highly configurable, holonomic and differential | Many parameters to tune |
| `RegulatedPurePursuit` (RPP) | Geometric lookahead tracking with speed regulation (curvature, proximity) | Smooth, predictable, easy to tune, differential and Ackermann-like | Weak for strongly omnidirectional motion |
| `MPPI` | Sampling-based model predictive control (Model Predictive Path Integral) | Dynamic obstacle handling, pluggable critics and motion models, omnidirectional and Ackermann support | Higher CPU load, more tuning knobs |
| `GracefulController` | Smooth control law converging to a pose | Natural final approach | Final-pose behavior specific |
| `VectorPursuit` | Pursuit with screw-motion vector | Good for Ackermann-style tracking | Release-dependent availability |
| `RotationShimController` | Wrapper that rotates in place toward the path before handing off | Prevents awkward starts | Adds a rotation phase |
| Third-party (for example TEB) | Timed Elastic Band | Time-optimal local trajectories | Maintained outside Nav2, verify the version |

**Pure pursuit geometry.** For a lookahead point at lateral offset $y_L$ (in the robot frame) and lookahead distance $L$, the arc curvature is

$$\kappa = \frac{2\,y_L}{L^2}$$

and a differential-drive command follows from $\omega = v\,\kappa$. The regulated variant reduces $v$ when $\kappa$ is large (sharp turns), near obstacles (proximity scaling), and near the goal (approach scaling), and RPP's lookahead distance can scale with speed.

**MPPI weighting (simplified).** MPPI samples $K$ perturbed control sequences, rolls each out through a motion model, scores them with critics into costs $S_k$, and updates the nominal control sequence as a softmin-weighted average:

$$w_k = \frac{\exp\!\left(-\tfrac{1}{\lambda}\,(S_k - S_{min})\right)}{\sum_{j=1}^{K}\exp\!\left(-\tfrac{1}{\lambda}\,(S_j - S_{min})\right)}, \qquad u \leftarrow u + \sum_{k=1}^{K} w_k\,\delta u_k$$

where $\lambda$ is a temperature, $S_{min}=\min_j S_j$ (subtracted for numerical stability), and $\delta u_k$ is the $k$-th sampled perturbation. The first control of the updated sequence is applied, and the sequence shifts forward for the next cycle.

#### Progress and Goal Checkers

| Checker | Purpose |
| --- | --- |
| Progress checker (for example `SimpleProgressChecker`) | Fails the task if the robot has not moved `required_movement_radius` within `movement_time_allowance`, which catches being stuck |
| Goal checker (for example `SimpleGoalChecker`) | Declares success when position and yaw are within `xy_goal_tolerance` and `yaw_goal_tolerance`. `stateful: true` latches position success while the yaw converges |
| `StoppedGoalChecker` | Also requires velocity below thresholds |
| Pose-based progress checker | Tracks both translation and rotation for in-place maneuvers |

Recent releases add an **adaptive goal checker** with coarse and fine criteria. Which checker is in use is selected by `goal_checker_id` in the BT or by default parameters.

#### Controller Plugin Interface

Controllers implement `nav2_core::Controller`:

| Method | Responsibility |
| --- | --- |
| `configure(parent, name, tf, costmap_ros)` | Read parameters, allocate resources |
| `activate()` / `deactivate()` / `cleanup()` | Lifecycle hooks |
| `setPlan(path)` | Receive the global path to follow |
| `computeVelocityCommands(pose, velocity, goal_checker)` | Return the velocity command for this cycle |
| `setSpeedLimit(limit, percentage)` | Apply a dynamic speed limit (from speed filters or the BT) |

`computeVelocityCommands` is called every control cycle. It must be fast, allocation-light, and must not block. Exceeding the period reduces the effective control rate.

### Behavior Server

The behavior server hosts action-based **behavior plugins** that robots use for recovery and local maneuvers.

| Behavior | Action | Use |
| --- | --- | --- |
| `Spin` | `Spin` | Rotate to clear sensor blind spots or re-localize |
| `BackUp` | `BackUp` | Reverse a set distance, with collision checking |
| `DriveOnHeading` | `DriveOnHeading` | Drive straight a set distance |
| `Wait` | `Wait` | Pause, allowing dynamic obstacles to clear |
| `AssistedTeleop` | `AssistedTeleop` | Operator-driven motion with collision prevention |

Behaviors publish velocity commands directly, and they collision-check against the local costmap (recent releases consume it through costmap topics rather than owning one). They are plugins, so custom behaviors such as "dock-approach wiggle" or "lift-lower" can be added.

### Costmap 2D

A **costmap** is a 2D grid where each cell stores a cost from "free" to "lethal". Planners and controllers query it to evaluate feasibility and risk. Nav2 uses two instances with different roles.

| Costmap | Frame | Hosted By | Size | Update Rate | Role |
| --- | --- | --- | --- | --- | --- |
| Global | `map` | `planner_server` | Whole map (optionally rolling) | Low (about 1 to 5 Hz) | Long-range planning |
| Local | `odom` | `controller_server` | Rolling window around robot (a few meters) | Higher (about 5 to 20 Hz) | Reactive obstacle avoidance |

#### Cell Values

| Value | Name | Meaning |
| --- | --- | --- |
| 0 | `FREE_SPACE` | Traversable |
| 1 to 252 | Inflated cost gradient | Increasing risk close to obstacles |
| 253 | `INSCRIBED_INFLATED_OBSTACLE` | Robot center here means certain collision (inscribed radius reached) |
| 254 | `LETHAL_OBSTACLE` | Obstacle |
| 255 | `NO_INFORMATION` | Unknown |

#### Layers

Layers are plugins applied in order. Each updates bounds and writes into a master grid.

| Layer | Plugin | Function |
| --- | --- | --- |
| Static | `nav2_costmap_2d::StaticLayer` | Imports the map from `/map` |
| Obstacle | `nav2_costmap_2d::ObstacleLayer` | Marks and clears obstacles from 2D sensors (laser scan, point cloud) |
| Voxel | `nav2_costmap_2d::VoxelLayer` | Like the obstacle layer but with 3D voxel grid and height filtering |
| Range | `nav2_costmap_2d::RangeSensorLayer` | Sonar and IR range sensors |
| Inflation | `nav2_costmap_2d::InflationLayer` | Expands obstacles into a decaying cost gradient |
| Plugin container | Recent releases | Groups layers so different inflation or obstacle treatment applies per object class |
| Filters | Keepout, speed, binary | Mask-driven constraints (no-go zones, speed zones, switching behavior) |

**Inflation formula.** For a cell at distance $d$ from the nearest lethal obstacle, with inscribed radius $r_{ins}$ (the radius of the robot's inscribed circle), cost scaling factor $\beta$, and inflation radius $r_{inf}$:

$$c(d) = \begin{cases} 254 & d = 0 \\ 253 & 0 < d \le r_{ins} \\ 252\,e^{-\beta\,(d - r_{ins})} & r_{ins} < d \le r_{inf} \\ 0 & d > r_{inf} \end{cases}$$

A **larger $\beta$** makes the cost decay faster (robot is willing to hug obstacles). A **smaller $\beta$** spreads risk further (robot prefers the middle of corridors). `inflation_radius` should exceed $r_{ins}$ by enough margin for the cost gradient to matter, but not so large that narrow doorways become impassable.

#### Costmap Filters

A **costmap filter** is driven by a mask map and an info publisher (`costmap_filter_info_server`):

- **Keepout filter** marks forbidden areas that planners and controllers avoid.
- **Speed filter** limits the robot's speed in designated zones (percentage or absolute), delivered to the controller through speed-limit messages.
- **Binary filter** toggles a state (for example, a lamp or a mode) when the robot enters a zone.

Masks are loaded from images or served by dedicated map servers, and they integrate with the lifecycle manager as additional managed nodes.

### Velocity Post-Processing Pipeline

The controller's output is not sent straight to the base. In a typical deployment:

```mermaid
flowchart LR
    CT[controller_server] -->|cmd_vel_nav| VS[velocity_smoother]
    VS -->|cmd_vel_smoothed| CM[collision_monitor]
    S1[Laser scan] --> CM
    S2[Point cloud] --> CM
    S3[Range sensors] --> CM
    CM -->|cmd_vel| BASE[Robot base driver]
    ODOM[odom] --> VS
```

#### Velocity Smoother

It enforces **maximum velocity and acceleration or deceleration limits** and a deadband, producing smooth commands even when the controller emits abrupt changes. It operates in open-loop (assuming the previous command was achieved) or closed-loop (using measured odometry) mode, and it also has a timeout so stale commands decay to zero.

#### Collision Monitor

The **collision monitor** is an independent safety layer. It reads velocity commands and raw sensor data and decides whether to modify the command, with no dependency on the costmaps or the planner.

| Polygon Action | Behavior |
| --- | --- |
| `stop` | Zero velocity if obstacle points fall inside the polygon |
| `slowdown` | Scale velocity by a ratio inside the polygon |
| `limit` | Cap linear and angular velocity inside the polygon |
| `approach` | Predict collision time along the commanded motion. Reduce velocity so the robot would stop at least `time_before_collision` before contact |

Polygons may be static, footprint-based, or **velocity-scheduled** (different shapes for different speed ranges, similar to a safety lidar's protective and warning fields). Observation sources are lasers, point clouds, ranges, or polygon sources.

**Stopping distance check.** For speed $v$, total sensing-to-actuation latency $t_{lat}$, and achievable deceleration $a_{dec}$:

$$d_{stop} = v\,t_{lat} + \frac{v^2}{2\,a_{dec}}$$

The stop or approach field must reach at least $d_{stop}$ plus margin at the maximum permitted speed. For example, with $v = 1.0\ \text{m/s}$, $t_{lat} = 0.15\ \text{s}$, and $a_{dec} = 1.0\ \text{m/s}^2$:

$$d_{stop} = 1.0 \times 0.15 + \frac{1.0^2}{2 \times 1.0} = 0.65\ \text{m}$$

If the field cannot cover this distance, reduce the speed limit or increase the field size. A software collision monitor does not replace a certified safety lidar for personnel protection.

### Localization

Nav2 requires the `map → odom` transform and a pose estimate, but it does not implement all localization options.

| Option | Source | Notes |
| --- | --- | --- |
| AMCL (`nav2_amcl`) | 2D lidar plus a pre-built occupancy map | Adaptive Monte Carlo (particle filter) localization. Needs an initial pose estimate and works best in structured environments |
| SLAM Toolbox | 2D lidar, building or loading a map | Provides mapping or localization-only modes and publishes `map → odom` |
| `robot_localization` EKF/UKF | IMU, wheel odometry, visual odometry | Typically publishes `odom → base_link`, or fused global pose with GPS |
| GPS with `navsat` transform | GNSS plus EKF | Outdoor navigation, used with GPS waypoint following |
| Vendor or external localizers | Visual SLAM, fiducials, UWB, 3D lidar localization | Must publish a compatible TF tree |

**Operational notes**

- Set an initial pose (`/initialpose` or the commander API) before sending goals when using AMCL.
- Verify the TF chain with `ros2 run tf2_tools view_frames` after startup.
- Localization failure modes (kidnapping, symmetric corridors, dynamic scenes) can't be fixed by tuning Nav2's planner and controller, so detect them (covariance, pose jumps, scan-to-map match score) and surface them to the mission layer.

### Higher-Level Servers

#### Waypoint Follower

The waypoint follower accepts a list of poses and drives to each in turn using the BT navigator's `NavigateToPose`. A **task executor** plugin runs at each waypoint (for example `WaitAtWaypoint`, `PhotoAtWaypoint`, `InputAtWaypoint`). A `stop_on_failure` option decides whether to abort the sequence or continue after a failed waypoint. A GPS-aware variant converts latitude and longitude targets into map poses.

#### Route Server

The route server plans over a **pre-defined graph** of nodes and edges (for example lanes in a warehouse), rather than over free space. It supports edge-level metadata (speed limits, one-way, operations), tracks the robot's progress along the route, and can hand the dense path to the controller. It is first available in the Kilted generation.

#### Docking Server

The docking server performs precise approach to a dock using a detector and controller. It supports charging docks and, in recent releases, static infrastructure such as conveyors or shelves, and it can verify success with a charging-state or pose check. Dock types are plugins, and dock locations are provided by database or by request.

#### Following Server

The following server tracks and follows a dynamic target (such as a person or a vehicle), producing navigation goals continuously.

### Plugin Architecture

Nav2 uses **pluginlib**, ROS's class-loader framework. A plugin library registers concrete classes against a base class, and a host node instantiates them by string name.

| Extension Point | Base Class | Selected By | Host |
| --- | --- | --- | --- |
| Global planner | `nav2_core::GlobalPlanner` | `planner_plugins` list, `planner_id` | Planner server |
| Controller | `nav2_core::Controller` | `controller_plugins` list, `controller_id` | Controller server |
| Smoother | `nav2_core::Smoother` | `smoother_plugins` list, `smoother_id` | Smoother server |
| Behavior | `nav2_core::Behavior` | `behavior_plugins` list | Behavior server |
| Goal checker | `nav2_core::GoalChecker` | `goal_checker_plugins` list | Controller server |
| Progress checker | `nav2_core::ProgressChecker` | `progress_checker_plugins` list | Controller server |
| Costmap layer | `nav2_costmap_2d::Layer` | `plugins` list per costmap | Costmap |
| BT node | BehaviorTree.CPP node types | BT XML, plugin library list | BT navigator |
| Navigator | `nav2_core::BehaviorTreeNavigator` | `navigators` list | BT navigator |
| Waypoint task executor | `nav2_core::WaypointTaskExecutor` | Parameter | Waypoint follower |
| Docks, charge and detection | Docking server base classes | Parameter | Docking server |

**Selection pattern.** Parameters list instance names, and each instance has a `plugin` parameter naming the class. Instance names then qualify the plugin's own parameters:

```yaml
controller_server:
  ros__parameters:
    controller_plugins: ["FollowPath", "Precise"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
    Precise:
      plugin: "nav2_graceful_controller::GracefulController"
```

The BT can choose between instances at runtime (`controller_id="Precise"` near a dock), so the same server can offer a fast cruise controller and a precise final-approach controller. The class-name separator (`::` versus `/`) changed over time, so verify it against the release's documentation.

### Parameter Reference Configuration

A condensed, representative configuration for a differential-drive robot. Parameter names and defaults vary by release, so treat it as a starting skeleton.

```yaml
amcl:
  ros__parameters:
    use_sim_time: false
    base_frame_id: base_footprint
    global_frame_id: map
    odom_frame_id: odom
    scan_topic: scan
    min_particles: 500
    max_particles: 2000
    update_min_d: 0.25
    update_min_a: 0.2
    tf_broadcast: true

bt_navigator:
  ros__parameters:
    global_frame: map
    robot_base_frame: base_link
    odom_topic: /odom
    bt_loop_duration: 10          # ms
    default_server_timeout: 20    # ms
    # default_nav_to_pose_bt_xml: /config/navigate_to_pose.xml

controller_server:
  ros__parameters:
    controller_frequency: 20.0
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
      xy_goal_tolerance: 0.25
      yaw_goal_tolerance: 0.25
      stateful: true
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.5
      lookahead_dist: 0.6
      min_lookahead_dist: 0.3
      max_lookahead_dist: 0.9
      use_velocity_scaled_lookahead_dist: true
      transform_tolerance: 0.1

planner_server:
  ros__parameters:
    expected_planner_frequency: 20.0
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_navfn_planner::NavfnPlanner"
      tolerance: 0.5
      use_astar: false
      allow_unknown: true

local_costmap:
  local_costmap:
    ros__parameters:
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
        observation_sources: scan
        scan:
          topic: /scan
          data_type: "LaserScan"
          marking: true
          clearing: true
          max_obstacle_height: 2.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55

global_costmap:
  global_costmap:
    ros__parameters:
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
        observation_sources: scan
        scan:
          topic: /scan
          data_type: "LaserScan"
          marking: true
          clearing: true
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55

behavior_server:
  ros__parameters:
    behavior_plugins: ["spin", "backup", "wait"]
    spin:
      plugin: "nav2_behaviors::Spin"
    backup:
      plugin: "nav2_behaviors::BackUp"
    wait:
      plugin: "nav2_behaviors::Wait"

velocity_smoother:
  ros__parameters:
    smoothing_frequency: 20.0
    feedback: "OPEN_LOOP"
    max_velocity: [0.5, 0.0, 1.0]
    min_velocity: [-0.5, 0.0, -1.0]
    max_accel: [2.5, 0.0, 3.2]
    max_decel: [-2.5, 0.0, -3.2]
    velocity_timeout: 1.0

collision_monitor:
  ros__parameters:
    base_frame_id: base_footprint
    odom_frame_id: odom
    cmd_vel_in_topic: cmd_vel_smoothed
    cmd_vel_out_topic: cmd_vel
    transform_tolerance: 0.2
    source_timeout: 1.0
    polygons: ["FootprintApproach"]
    FootprintApproach:
      type: "polygon"
      points: "[[0.3, 0.3], [0.3, -0.3], [-0.3, -0.3], [-0.3, 0.3]]"
      action_type: "approach"
      time_before_collision: 2.0
      simulation_time_step: 0.1
      min_points: 6
    observation_sources: ["scan"]
    scan:
      type: "scan"
      topic: "/scan"
```

The two velocity topics require remapping in the launch file so that `controller_server` publishes `cmd_vel_nav`, `velocity_smoother` consumes `cmd_vel_nav` and publishes `cmd_vel_smoothed`, and `collision_monitor` publishes the final `cmd_vel`.

### Operating the Stack

#### Command Line

```bash
ros2 lifecycle nodes
ros2 lifecycle get /controller_server
ros2 action list
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
  "{pose: {header: {frame_id: map}, pose: {position: {x: 2.0, y: 0.5}, orientation: {w: 1.0}}}}" \
  --feedback
ros2 topic pub --once /initialpose geometry_msgs/msg/PoseWithCovarianceStamped \
  "{header: {frame_id: map}, pose: {pose: {orientation: {w: 1.0}}}}"
ros2 service call /global_costmap/clear_entirely_global_costmap nav2_msgs/srv/ClearEntireCostmap "{}"
ros2 run tf2_tools view_frames
```

#### Python Commander

```python
import rclpy
from geometry_msgs.msg import PoseStamped
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult


def make_pose(nav, x, y, w=1.0):
    pose = PoseStamped()
    pose.header.frame_id = 'map'
    pose.header.stamp = nav.get_clock().now().to_msg()
    pose.pose.position.x = x
    pose.pose.position.y = y
    pose.pose.orientation.w = w
    return pose


def main():
    rclpy.init()
    nav = BasicNavigator()
    nav.setInitialPose(make_pose(nav, 0.0, 0.0))
    nav.waitUntilNav2Active()                 # waits for lifecycle nodes to be active

    nav.goToPose(make_pose(nav, 3.0, 1.5))
    while not nav.isTaskComplete():
        feedback = nav.getFeedback()
        if feedback and feedback.navigation_time.sec > 120:
            nav.cancelTask()                  # mission-level timeout
            break

    result = nav.getResult()
    if result == TaskResult.SUCCEEDED:
        print('Goal reached')
    elif result == TaskResult.CANCELED:
        print('Goal canceled')
    else:
        print('Goal failed')
    nav.lifecycleShutdown()
    rclpy.shutdown()
```

The commander also offers `followWaypoints`, `goThroughPoses`, `spin`, `backup`, `getPath`, `smoothPath`, and costmap accessors, which makes it the usual integration point for application logic. Its function set varies by release.

### Release Evolution

Nav2 evolves with each ROS 2 distribution, and architecture-relevant changes include:

- **Jazzy.** The Jazzy release added an auto-docking server, moved the behavior-tree engine to BehaviorTree.CPP version 4, offered an option to use stamped velocity messages across the stack, introduced velocity-scheduled collision-monitor polygons, and added an option for a soft real-time control pipeline. [openrobotics](https://discourse.openrobotics.org/t/nav2-jazzy-release/38321)
- **Kilted.** Kilted was the first release containing the Route Server, extended docking to static infrastructure rather than only charging docks, and added a plugin container layer for composing more complex costmap layer combinations. The migration guide lists the Route Server, Following Server, and Vector Object Server as the additions for this generation. [openrobotics](https://discourse.openrobotics.org/t/nav2-kilted-release/44079)[nav2](https://docs.nav2.org/rolling/configuration_and_development/migration_guides/)
- **Lyrical.** The Lyrical announcement describes a new common package, `nav2_ros_common`, that abstracts ROS APIs for easier plugin and server development, along with a pause and resume capability through a BT node, extended MPPI features, an adaptive goal checker, and support for intra-process communication in composed bringups. The migration guide explains that factories such as service clients, service servers, publishers, subscribers, and action servers and clients are replaced by Nav2 wrapper types, and that standard Nav2 QoS profiles were added. Custom plugins and task servers that follow the older rclcpp-based patterns need migration to benefit. [openrobotics](https://discourse.openrobotics.org/t/nav2-lyrical-release-key-features/57666)[nav2](https://docs.nav2.org/rolling/configuration_and_development/migration_guides/kilted/Kilted/)

**Practical guidance.** Pin the Nav2 and ROS 2 distribution, read the migration guide before upgrading, and keep plugin code isolated behind a thin adapter so signature changes touch few files.

### Timing and Performance

#### Loops and Rates

| Loop | Typical Rate | Defined By | Failure if Missed |
| --- | --- | --- | --- |
| Controller | 20 to 30 Hz | `controller_frequency` | Jerky motion, delayed reaction |
| Local costmap update | 5 to 20 Hz | `update_frequency` | Stale obstacles in control |
| Global costmap update | 1 to 5 Hz | `update_frequency` | Planning on old data |
| Replanning | About 1 Hz | `RateController` in BT | Slow adaptation to blockages |
| BT tick | 100 Hz (10 ms) | `bt_loop_duration` | Slow reaction to action results |
| Velocity smoother | 20 Hz or higher | `smoothing_frequency` | Latency added before the base |
| Collision monitor | Sensor-driven | Sensor rate and timer | Late stops |
| Localization | Scan-driven | AMCL update thresholds | Pose lag |

#### Reaction Latency Budget

The time from an obstacle appearing to the base reacting is approximately

$$t_{react} \approx t_{sensor} + t_{costmap} + t_{ctrl} + t_{smooth} + t_{cm} + t_{base}$$

where the terms are sensor and driver latency, costmap update (up to one period $1/f_{costmap}$), controller computation plus up to one control period $1/f_{c}$, smoother delay, collision monitor processing, and base driver latency. For a controller at 20 Hz and a local costmap at 5 Hz, the worst-case contribution of rate quantization alone is

$$\frac{1}{f_{costmap}} + \frac{1}{f_c} = 0.2 + 0.05 = 0.25\ \text{s}$$

so the controller can react to an obstacle one quarter second late before any computation. This is why the collision monitor reads raw sensors directly and publishes at sensor rate, so it can act faster than the costmap path.

**Control loop feasibility.** The controller's worst-case compute time $C_{ctrl}$, including costmap access, must satisfy $C_{ctrl} \ll T_c = 1/f_c$. Sampling controllers such as MPPI and DWB scale roughly with samples times horizon steps, and benchmarking on the target CPU under full load is the only reliable way to choose their settings.

#### Tuning Levers

| Goal | Levers |
| --- | --- |
| Lower CPU use | Smaller local costmap window, coarser resolution, lower update frequency, fewer sensor sources, composition with intra-process comms |
| Smoother motion | Velocity smoother limits, regulated pure pursuit scaling, smoother plugin, controller frequency |
| Better narrow-space behavior | Smaller inflation radius, higher cost scaling factor, tighter footprint, hybrid or lattice planner |
| Fewer stuck events | Progress checker thresholds, recovery order, costmap clearing, obstacle layer clearing rays |
| Safer high speed | Larger collision monitor fields, velocity-scheduled polygons, speed filters, lower maximum velocity |

### Fault Handling and Recovery

| Failure | Detection | Typical Response |
| --- | --- | --- |
| No valid path | Planner exception, BT failure | Clear global costmap, retry, then report failure |
| Controller failure or collision predicted | Controller exception, `failure_tolerance` exceeded | Clear local costmap, recovery maneuvers |
| Robot not progressing | Progress checker | Escalating recoveries (spin, wait, backup) |
| Goal changed mid-mission | `GoalUpdated` condition | Immediate replanning |
| Stale TF or sensor data | Transform lookup errors, observation timeouts | Costmap and collision monitor reject or stop, so alert the operator |
| Localization loss | Covariance growth, pose jumps | Stop, spin to re-localize, request an initial pose, or escalate |
| Server crash | Bond heartbeat lost | Lifecycle manager brings the stack down or respawns |
| Action server stalled | BT timeout (`default_server_timeout`) | BT failure and recovery |
| Velocity command stale | Smoother timeout | Output decays to zero |

**Principle.** Make recovery a BT concern. Fault policy such as how many retries, in what order, and when to ask for help is edited as XML, while the servers only report success or failure with an error code.

**Safety scope.** Nav2's collision monitor and recovery logic reduce collision likelihood but do not constitute functional safety. Robots operating near people require independent safety-rated sensing, safety-rated stop paths, and a safety process appropriate to the application and regulation.

### Observability and Debugging

| Tool or Signal | Purpose |
| --- | --- |
| RViz2 with the Nav2 panel | Goal setting, costmap and path visualization, lifecycle control |
| `ros2 lifecycle get <node>` | Verify each server is `active` |
| `/plan`, `/local_plan`, `/received_global_plan` | Compare planned and followed paths |
| `/global_costmap/costmap`, `/local_costmap/costmap` | Inspect obstacle and inflation layers |
| `/cmd_vel_nav`, `/cmd_vel_smoothed`, `/cmd_vel` | Locate which pipeline stage changes or zeroes the command |
| Collision monitor state topics | See which polygon triggered |
| Action feedback | Distance remaining, recoveries count, elapsed time |
| BT logging and monitoring (ZeroMQ publisher compatible with Groot, version-dependent) | Live tree visualization and tick history |
| `tf2_tools view_frames`, `tf2_echo` | Frame tree and latency checks |
| `ros2_tracing`, `top`, `perf` | Callback timing, CPU hotspots |
| Rosbag recording of sensors, TF, odom, cmd_vel, feedback | Post-mortem replay |

**Debugging workflow.** Start from the failing layer and work outward: check TF and localization, then the costmaps, then the planner output, then the controller output, then the velocity pipeline, then the base driver. Most "Nav2 is broken" reports are TF, time, or sensor configuration problems.

### Testing and Simulation

| Level | Approach |
| --- | --- |
| Plugin unit tests | Instantiate planners, controllers, and BT nodes against synthetic costmaps and blackboards |
| BT tests | Run trees with stub action servers that return scripted results, including failures |
| Server integration | Launch a single server with mocked dependencies and call its actions |
| Full stack in simulation | Gazebo or other simulators with a robot model (for example the TurtleBot examples shipped with `nav2_bringup`) |
| Scenario regression | Scripted missions through the commander API, asserting success, time, and recovery counts |
| Hardware in the loop | Real robot in a controlled area, recorded bags, and measured latencies |
| Fault injection | Kill a server to test the bond, drop sensors, offset the initial pose, block corridors |

Use the same parameter files and plugin names in simulation and hardware, changing only the clock, the robot description, and the base interface. Do not tune controller gains and velocity limits only in simulation, because simulated bases lack actuator lag, slip, and sensor noise.

### Deployment

| Concern | Recommendation |
| --- | --- |
| Namespacing | Namespace each robot's stack, remap TF, and keep action and topic names consistent in clients |
| Process model | Use composition for resource-limited computers, and separate processes where fault isolation matters |
| Supervision | Run under `systemd` or a container orchestrator with restart, and let the lifecycle manager own node-level recovery |
| Configuration management | Version parameter YAML, BT XML, maps, and filter masks together, and validate them in CI |
| Map management | Treat maps as deployable artifacts with versioning, checksums, and rollback |
| Time | Synchronize clocks (NTP or PTP) across computers, especially when sensors or drivers run on different hosts |
| Middleware | Choose and pin the RMW implementation, and configure QoS for large topics (costmaps, point clouds) and latched maps |
| Resource limits | Reserve CPU cores for controller and perception, and set memory limits for point cloud pipelines |
| Security | Enable ROS 2 security (SROS2) where networks are shared, and restrict action access to authorized clients |
| Fleet integration | Wrap Nav2 actions in a robot-level service layer that handles mission queues, retries, and telemetry |
| Upgrades | Pin distributions, read migration guides, and run scenario regression before and after |

### Customization Patterns

| Need | Mechanism |
| --- | --- |
| New path planning algorithm | `GlobalPlanner` plugin |
| New tracking or avoidance algorithm | `Controller` plugin |
| New sensor type or map layer | `Layer` plugin for costmaps |
| New recovery maneuver | `Behavior` plugin |
| New decision logic | BT XML plus custom BT nodes |
| New action entry point | Navigator plugin with its own BT |
| Task at each waypoint | Waypoint task executor plugin |
| Different localizer | Publish `map → odom`, remove AMCL from the lifecycle list |
| Dynamic speed zones | Speed costmap filter or `setSpeedLimit` calls from the BT |
| Different robot kinematics | Choose lattice or hybrid planner and a controller supporting that model |

**Guideline.** Prefer configuration, then BT changes, then plugins, then forks. A fork of a server node becomes a maintenance burden at each upgrade.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| `use_sim_time` mismatch | TF extrapolation errors, no motion | Set consistently on all nodes |
| Missing or wrong initial pose | Robot "teleports", costmap misaligned | Set the initial pose, check particle cloud |
| Footprint or `robot_radius` too large | Cannot pass doorways, no valid path | Measure correctly, tune inflation separately |
| Inflation radius too small or large | Collisions or over-conservative paths | Tune with `cost_scaling_factor` |
| Local costmap too small | Reactive failures at speed | Size the window to at least stopping distance plus margin |
| Remapping mistakes in the velocity chain | Robot never moves, or a stage is bypassed | Trace each `cmd_vel_*` topic with `ros2 topic echo` |
| `Twist` versus `TwistStamped` mismatch | No motion, no errors | Match the base driver's expected type |
| Starting goals before nodes are active | Action rejected | Wait for lifecycle readiness (`waitUntilNav2Active`) |
| Overloaded CPU | Missed control cycles, warnings | Lower costmap rates, reduce sampling, compose nodes |
| Costmap not clearing | Phantom obstacles | Enable clearing on observation sources, check raycast ranges |
| Long BT tick or blocking custom node | Slow navigator, missed feedback | Keep ticks non-blocking |
| Controller tuned for a different robot | Oscillation or overshoot | Retune velocity limits, lookahead, and critics for the platform |
| Plugin signature mismatch after upgrade | Compile or load errors | Follow migration guides, pin distributions |
| Relying on Nav2 for personnel safety | Hazard during sensor or process failure | Add certified safety hardware |
| One bond timeout too tight | Unnecessary stack shutdowns under load | Set `bond_timeout` from measured worst-case latency |

### Design Checklist

1. Establish a correct TF tree (`map → odom → base_link`, sensor frames) and a verified localization source before configuring navigation.
2. Choose the planner and controller by robot kinematics, footprint, speed, and environment, and avoid defaulting without a reason.
3. Size the local costmap to cover the stopping distance and sensor field of view, and tune inflation for the real footprint.
4. Keep every velocity stage explicit: controller output, smoother, collision monitor, base, and remap topics deliberately.
5. Configure the lifecycle manager lists in dependency order, with a bond timeout based on measured behavior.
6. Put retry and recovery policy in the BT, with escalating recoveries and bounded retries.
7. Use costmap filters for keepout and speed zones instead of hard-coding them in the planner or controller.
8. Test failures deliberately: blocked paths, lost localization, sensor dropout, server crash.
9. Measure controller, costmap, and BT timing on the target hardware under full load.
10. Version parameters, BTs, and maps together, and pin the ROS 2 and Nav2 distribution.
11. Add independent hardware safety for any robot operating near people.
12. Expose a stable application interface (actions or a thin service layer) so clients do not depend on Nav2 internals.

**Conclusion**

The Nav2 architecture is a set of replaceable lifecycle-managed servers, a Behavior Tree that sequences them, layered costmaps that model the world, plugins that supply algorithms, and a post-processing pipeline that smooths and guards the final velocity. Navigation behavior comes from composing these parts through configuration, so planners, controllers, recoveries, and sensor layers are chosen or replaced without rewriting the stack. Production reliability depends on a correct TF and localization foundation, tuning against measured latency and the real footprint, explicit recovery policy in the BT, lifecycle supervision, and independent hardware safety. Because plugin interfaces and server features evolve across distributions, the durable skill is understanding this structure and verifying specifics against the release in use.

**Related Topics**

- Lifecycle managed nodes and the lifecycle manager bond mechanism
- Behavior Trees with BehaviorTree.CPP: custom nodes, subtrees, and Groot monitoring
- Costmap 2D internals: layers, filters, and the plugin container layer
- Smac planners, state lattice primitive generation, and hybrid-A* tuning
- MPPI controller: critics, motion models, and batch tuning
- Regulated Pure Pursuit, Graceful Controller, and Rotation Shim configuration
- Collision Monitor polygons, velocity-scheduled fields, and safety-lidar integration
- Docking Server, charging dock plugins, and static-infrastructure docking
- Route Server graphs and warehouse-lane navigation
- Localization: AMCL tuning, SLAM Toolbox localization mode, `robot_localization` EKF, GPS fusion
- Real-time design in ROS 2 and ros2_control integration for the velocity-to-motor path
- Multi-robot navigation, namespacing, and fleet management integration
- `nav2_simple_commander` and mission-layer design
- Simulation workflows with Gazebo and scenario regression testing
- Migration management across Nav2 releases and `nav2_ros_common` adoption
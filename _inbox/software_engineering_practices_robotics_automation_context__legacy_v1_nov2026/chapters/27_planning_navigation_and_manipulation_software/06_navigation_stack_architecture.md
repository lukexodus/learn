## Navigation Stack Architecture


A navigation stack is the software that lets a mobile robot move from where it is to where it is asked to go, safely and repeatably. It decomposes the problem into layers: state estimation and mapping (where am I, what is around me), global planning (which route), local control (what velocity command now), recovery and supervision (what to do when things go wrong), and mission orchestration (what to do next). Each layer runs at a different rate, consumes different data and fails in different ways. This reference covers the architectural layers, the Nav2 reference implementation for ROS 2, coordinate frames, localization, costmaps, planners, controllers, behavior trees, lifecycle and configuration, timing and safety budgets, alternative architectures, testing and failure modes.

**Key Points**

- Navigation is a **layered, multi-rate system**. A slow global layer produces a route, a fast local layer tracks it while reacting to obstacles, and a supervisory layer handles goals, recovery and mission logic.
- **Nav2** (the ROS 2 Navigation Stack) implements this as a set of cooperating **servers**, each exposing an **action** interface, orchestrated by a **behavior tree** navigator and managed by a **lifecycle manager**.
- Nav2 loads algorithms (planners, controllers, smoothers, costmap layers, behaviors) through `pluginlib`, ROS's mechanism for instantiating C++ classes by name from a plugin description, so algorithms are chosen by configuration and not by recompiling.
- Correct **coordinate frames** (`map`, `odom`, `base_link`) are a precondition for everything else. Most navigation failures that look like planning problems are transform, localization or timing problems.
- **Costmaps** are the shared world model for planning and control. Their layers, resolution, inflation and update rates dominate behavior.
- Safety does not come from the planner. Independent, low-latency velocity gating (collision monitoring, speed limits, emergency stops) is an architectural layer of its own, and it does not replace certified safety hardware.
- Package names, action names, message types and parameter keys change between ROS 2 distributions. Verify against the distribution you pin.

---

### Problem Formulation

A mobile robot with pose $x = (p_x, p_y, \theta) \in SE(2)$ (or $SE(3)$ for legged and aerial platforms) is given a goal pose $x_g$ and must produce a velocity command stream $u(t)$ that reaches the goal while avoiding obstacles and respecting kinematic and dynamic limits. For a differential-drive robot, the kinematic model is

$$\dot p_x = v\cos\theta, \qquad \dot p_y = v\sin\theta, \qquad \dot\theta = \omega$$

with command $u = (v, \omega)$ bounded by

$$\lvert v \rvert \le v_{max}, \quad \lvert \omega \rvert \le \omega_{max}, \quad \lvert \dot v \rvert \le a_{max}, \quad \lvert \dot \omega \rvert \le \alpha_{max}$$

The true pose is never observed directly. The stack maintains a belief over the pose, and the **Bayes filter** recursion for that belief is

$$bel(x_t) = \eta\ p(z_t \mid x_t, m) \int p(x_t \mid u_t, x_{t-1})\ bel(x_{t-1})\ dx_{t-1}$$

where $z_t$ is the sensor measurement, $m$ is the map, $u_t$ is the motion input and $\eta$ is a normalizer. Navigation then splits into two coupled sub-problems:

- **Global planning** finds a collision-free path $\sigma_g:[0,1]\to SE(2)$ minimizing a cost over the known map:

$$\sigma_g^* = \arg\min_{\sigma}\ \int_0^1 \bigl(1 + c_{map}(\sigma(s))\bigr)\,\lVert \dot\sigma(s) \rVert\, ds$$

where $c_{map}$ is the costmap cost at each point on the path.

- **Local control** chooses, at each control cycle, a command that follows $\sigma_g$ while reacting to the latest sensor data:

$$u^*_t = \arg\min_{u \in \mathcal{U}_{feasible}}\ J_{path}(u) + J_{goal}(u) + J_{obstacle}(u) + J_{smooth}(u)$$

where $\mathcal{U}_{feasible}$ is the set of commands reachable within one cycle under the acceleration limits.

The rates differ by orders of magnitude, which is the main reason the stack is layered:

| Layer | Typical rate | Typical latency tolerance |
| --- | --- | --- |
| Wheel odometry and IMU fusion | 50 to 200 Hz | A few milliseconds |
| Local controller | 10 to 50 Hz | Tens of milliseconds |
| Local costmap update | 5 to 20 Hz | Tens to hundreds of milliseconds |
| Localization correction (scan matching or particle filter) | 5 to 30 Hz | Hundreds of milliseconds |
| Global planner | Event-driven or around 1 Hz re-planning | Seconds |
| Mission and behavior logic | Event-driven | Seconds or more |

These values are common defaults and depend on the platform, sensors and configuration.

---

### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 520" width="820" height="520" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Navigation Stack Layers (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Navigation Stack Layers (svg_diagram)</text>
<rect x="20" y="40" width="780" height="62" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="410" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Mission Layer</text>
<text x="410" y="84" text-anchor="middle" fill="#111111">Fleet manager | Task scheduler | Waypoint follower | Docking and route logic</text>
<rect x="20" y="114" width="780" height="62" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="410" y="136" text-anchor="middle" font-weight="bold" fill="#111111">Orchestration Layer</text>
<text x="410" y="158" text-anchor="middle" fill="#111111">Behavior tree navigator | Goal handling | Recovery policy | Lifecycle manager</text>
<rect x="20" y="188" width="250" height="100" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="145" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Global Planning</text>
<text x="145" y="234" text-anchor="middle" fill="#111111">Planner server</text>
<text x="145" y="254" text-anchor="middle" fill="#111111">Smoother server</text>
<text x="145" y="274" text-anchor="middle" fill="#111111">Global costmap</text>
<rect x="285" y="188" width="250" height="100" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="410" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Local Control</text>
<text x="410" y="234" text-anchor="middle" fill="#111111">Controller server</text>
<text x="410" y="254" text-anchor="middle" fill="#111111">Goal and progress checkers</text>
<text x="410" y="274" text-anchor="middle" fill="#111111">Local costmap</text>
<rect x="550" y="188" width="250" height="100" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="675" y="212" text-anchor="middle" font-weight="bold" fill="#111111">Recovery Behaviors</text>
<text x="675" y="234" text-anchor="middle" fill="#111111">Spin | Back up | Wait</text>
<text x="675" y="254" text-anchor="middle" fill="#111111">Drive on heading</text>
<text x="675" y="274" text-anchor="middle" fill="#111111">Assisted teleoperation</text>
<rect x="20" y="300" width="780" height="62" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="410" y="322" text-anchor="middle" font-weight="bold" fill="#111111">State Estimation and Mapping</text>
<text x="410" y="344" text-anchor="middle" fill="#111111">Map server | Localization (AMCL or SLAM) | Odometry fusion (EKF) | Transform tree</text>
<rect x="20" y="374" width="780" height="62" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="410" y="396" text-anchor="middle" font-weight="bold" fill="#111111">Velocity Conditioning and Safety</text>
<text x="410" y="418" text-anchor="middle" fill="#111111">Velocity smoother | Collision monitor | Speed limits | Emergency stop (hardware)</text>
<rect x="20" y="448" width="780" height="62" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="410" y="470" text-anchor="middle" font-weight="bold" fill="#111111">Platform</text>
<text x="410" y="492" text-anchor="middle" fill="#111111">Base controller | Motors and encoders | LiDAR, depth cameras, IMU, bumpers</text>
</svg>

#### Responsibilities by Layer

| Layer | Responsibility | Primary inputs | Primary outputs |
| --- | --- | --- | --- |
| Mission | Decide where to go and when | Task requests, schedules | Goals, waypoint lists |
| Orchestration | Sequence planning, control and recovery for one goal | Goal, server results | Action requests to servers, goal outcome |
| Global planning | Compute a route on the known map | Start, goal, global costmap | Path |
| Local control | Track the path, avoid dynamic obstacles | Path, local costmap, odometry | Velocity command |
| Recovery | Resolve stuck or blocked situations | Failure signals | Corrective motions, costmap resets |
| State estimation | Maintain the pose and the frame tree | Odometry, IMU, scans, map | Transforms, pose estimate |
| Velocity conditioning | Enforce limits and gate unsafe commands | Raw velocity commands, sensors | Safe velocity commands |
| Platform | Execute velocity commands, report sensors | Velocity commands | Odometry, sensor data |

#### Architectural Principles

| Principle | Implementation in a navigation stack |
| --- | --- |
| **Separation by time scale** | Slow planning and fast control run as separate components with different rates |
| **Server per capability** | Each capability (plan, control, smooth, recover) is a standalone process or node with an action interface |
| **Late binding of algorithms** | Planner, controller and layer implementations are plugins selected by name |
| **Explicit orchestration** | Task logic lives in a behavior tree, not hard-coded in the servers |
| **Shared world model, separate views** | A global costmap for planning, a rolling-window local costmap for control |
| **Managed lifecycle** | Components are brought up, activated and shut down in a controlled order |
| **Defense in depth** | Safety gating sits downstream of the controller and does not trust it |

---

### Nav2 Component Architecture

Nav2 is the navigation framework for ROS 2. Its components and their principal interfaces are summarized below. Names reflect recent distributions and vary by release.

| Component | Node / package | Interface exposed | Role |
| --- | --- | --- | --- |
| BT Navigator | `bt_navigator` | `NavigateToPose`, `NavigateThroughPoses` actions | Executes a behavior tree that coordinates the other servers for one navigation goal |
| Planner server | `planner_server` | `ComputePathToPose`, `ComputePathThroughPoses` actions | Hosts global planner plugins and the global costmap |
| Smoother server | `smoother_server` | `SmoothPath` action | Hosts path smoother plugins |
| Controller server | `controller_server` | `FollowPath` action | Hosts controller plugins, goal and progress checkers, and the local costmap |
| Behavior server | `behavior_server` | `Spin`, `BackUp`, `DriveOnHeading`, `Wait`, `AssistedTeleop` actions | Hosts recovery and utility behaviors |
| Waypoint follower | `waypoint_follower` | `FollowWaypoints` action | Sequentially navigates to a list of poses with optional task hooks at each stop |
| Velocity smoother | `velocity_smoother` | Topic in and out | Limits acceleration and jerk of velocity commands |
| Collision monitor | `collision_monitor` | Topic in and out | Gates velocity commands against sensor data inside configurable polygons |
| Map server | `map_server` | Map topic and service | Serves a static occupancy grid |
| Localization | `amcl` or a SLAM package | Pose estimate, `map` to `odom` transform | Estimates the robot pose against a map |
| Lifecycle manager | `lifecycle_manager` | Service | Starts, activates, pauses and shuts down managed servers in order |
| Docking server | `docking_server` | Dock and undock actions | Precise approach to a charging dock or station (available in newer distributions) |
| Route server | `route_server` | Route actions | Planning on a sparse graph of routes (available in recent distributions) [Unverified for any specific release] |

#### Data Flow

```mermaid
flowchart LR
    G[Goal request] --> BT[BT Navigator]
    BT -->|ComputePathToPose| PL[Planner Server]
    PL -->|path| BT
    BT -->|SmoothPath| SM[Smoother Server]
    SM -->|smoothed path| BT
    BT -->|FollowPath| CT[Controller Server]
    GC[Global Costmap] --> PL
    LC[Local Costmap] --> CT
    CT -->|cmd_vel raw| VS[Velocity Smoother]
    VS -->|cmd_vel smoothed| CM[Collision Monitor]
    CM -->|cmd_vel safe| BASE[Base Controller]
    BASE -->|wheel odometry| EKF[Odometry Fusion]
    EKF -->|odom to base_link| TF[(Transform Tree)]
    LOC[Localization] -->|map to odom| TF
    SENS[LiDAR / Depth / Bumpers] --> GC
    SENS --> LC
    SENS --> LOC
    SENS --> CM
    BT -->|on failure| BH[Behavior Server]
    BH -->|recovery motion| BASE
```

Two points about this flow matter architecturally:

- The controller does not publish directly to the base. Its output passes through velocity conditioning stages, and the final stage is independent of the controller's own obstacle logic.
- The behavior server may also command the base directly (for a spin or back-up), so velocity gating must apply to **every** source of motion, and arbitration between sources must be explicit.

#### Goal Execution Sequence

```mermaid
sequenceDiagram
    participant C as Client
    participant BT as BT Navigator
    participant PL as Planner Server
    participant CT as Controller Server
    participant BH as Behavior Server
    participant R as Robot

    C->>BT: NavigateToPose(goal)
    BT->>PL: ComputePathToPose(start, goal)
    PL-->>BT: path
    BT->>CT: FollowPath(path)
    loop every control cycle
        CT->>R: velocity command
        R-->>CT: odometry, pose
        CT-->>BT: feedback (distance remaining)
    end
    alt path blocked or progress lost
        CT-->>BT: failure
        BT->>BH: recovery (clear costmap, spin, back up, wait)
        BH-->>BT: recovery result
        BT->>PL: ComputePathToPose (re-plan)
    else goal reached
        CT-->>BT: success
        BT-->>C: result (success)
    end
```

---

### Coordinate Frames and the Transform Tree

Navigation depends on a consistent transform tree. The widely used ROS convention (REP-105) defines four frames:

| Frame | Meaning | Properties |
| --- | --- | --- |
| `map` | World-fixed global frame | Globally consistent, pose estimates can jump when corrected |
| `odom` | World-fixed local frame | Continuous and smooth, drifts without bound over time |
| `base_link` | Rigidly attached to the robot body | Moves with the robot |
| Sensor frames (`laser`, `camera_link`, `imu_link`) | Rigidly attached to sensors | Fixed offsets from `base_link`, usually from the robot description |

The tree is `map` to `odom` to `base_link` to sensor frames, and each frame has exactly one parent. The transforms have different producers:

- `odom` to `base_link` is published by odometry, usually a fusion of wheel odometry, IMU and possibly visual or LiDAR odometry. It is continuous, so a local controller can rely on it without sudden jumps.
- `map` to `odom` is published by the localization component. It absorbs the accumulated odometry drift, so the product $T_{map \to odom}\,T_{odom \to base}$ is the best global pose estimate:

$$T_{map \to base}(t) = T_{map \to odom}(t)\ \cdot\ T_{odom \to base}(t)$$

A localization correction changes only $T_{map \to odom}$, so the robot appears to jump in `map` but moves smoothly in `odom`. This split is why local planning and control run in `odom` while global planning runs in `map`.

#### Transform Requirements

| Requirement | Reason |
| --- | --- |
| Transforms published at a rate and latency consistent with the control rate | A controller using a stale transform commands motion from an outdated pose |
| Timestamps from a single, synchronized clock (or simulation time everywhere) | Mixed clocks cause extrapolation errors and rejected messages |
| Static transforms from a single source of truth (the robot description) | Duplicate or conflicting static transforms produce a corrupt tree |
| Exactly one publisher per transform | Two publishers of `odom` to `base_link` create flicker |
| Correct sensor extrinsics | Errors here appear as ghost obstacles and localization drift |
| Transform tolerance configured explicitly | Defines how old a transform may be before data is dropped |

**Example**

Querying the robot's pose in the map frame with `tf2` in Python:

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from tf2_ros import Buffer, TransformListener, TransformException


class PoseProbe(Node):
    def __init__(self):
        super().__init__("pose_probe")
        self.buf = Buffer()
        self.listener = TransformListener(self.buf, self)
        self.timer = self.create_timer(0.5, self.tick)

    def tick(self):
        try:
            tf = self.buf.lookup_transform(
                "map", "base_link", rclpy.time.Time(),
                timeout=Duration(seconds=0.1))
        except TransformException as e:
            self.get_logger().warn(f"transform unavailable: {e}")
            return
        t = tf.transform.translation
        self.get_logger().info(f"base_link in map: x={t.x:.2f} y={t.y:.2f}")


def main():
    rclpy.init()
    rclpy.spin(PoseProbe())


if __name__ == "__main__":
    main()
```

**Output**

```text
[INFO] [pose_probe]: base_link in map: x=1.24 y=0.51
[INFO] [pose_probe]: base_link in map: x=1.31 y=0.52
```

The values depend on the robot and the map. Repeated `transform unavailable` warnings usually indicate a missing localization node, a clock mismatch or a disconnected tree.

---

### State Estimation and Localization

#### Odometry Fusion

Wheel odometry integrates encoder increments and drifts, particularly in rotation and on slippery surfaces. An **extended Kalman filter** (EKF) fuses wheel odometry, IMU angular rates and optionally other sources. The predict and update steps are

$$\hat x_{k|k-1} = f(\hat x_{k-1|k-1}, u_k), \qquad P_{k|k-1} = F_k P_{k-1|k-1} F_k^\top + Q_k$$



$$K_k = P_{k|k-1} H_k^\top \bigl(H_k P_{k|k-1} H_k^\top + R_k\bigr)^{-1}$$



$$\hat x_{k|k} = \hat x_{k|k-1} + K_k\bigl(z_k - h(\hat x_{k|k-1})\bigr), \qquad P_{k|k} = (I - K_k H_k)\,P_{k|k-1}$$

Here $F_k$ and $H_k$ are Jacobians of the motion and measurement models, and $Q_k$ and $R_k$ are process and measurement noise covariances. In ROS, the `robot_localization` package is a common implementation, configured per sensor with a mask of which state variables each sensor provides.

#### Map-Based Localization

| Approach | Method | Strengths | Limits |
| --- | --- | --- | --- |
| **AMCL** | Particle filter over a known 2D occupancy map | Robust global localization and kidnapped-robot recovery, mature | Needs a map, degrades in featureless or highly dynamic spaces |
| **Scan matching** (ICP, correlative) | Align scans to a map or previous scans | Accurate in structured spaces | Local method, needs a good initial guess |
| **Graph SLAM** (for example SLAM Toolbox) | Pose graph with loop closure | Builds the map and localizes, handles large spaces | More compute, tuning of loop closure |
| **Visual or visual-inertial localization** | Features or direct methods | Works with cameras only | Lighting and texture dependence |
| **3D LiDAR localization** | Match against a 3D point cloud map | Handles multi-level and unstructured spaces | Higher compute and map size |
| **Fiducial or beacon-based** | AprilTags, UWB, reflectors | Precise, no map drift | Infrastructure cost |

AMCL represents the belief with $N$ weighted particles $\{x^{[i]}, w^{[i]}\}$. The weight update uses the measurement model and the weights are normalized:

$$w_t^{[i]} \propto w_{t-1}^{[i]}\ p\bigl(z_t \mid x_t^{[i]}, m\bigr)$$

Resampling is triggered when the **effective sample size** drops below a threshold:

$$N_{eff} = \frac{1}{\sum_{i=1}^{N} \bigl(w^{[i]}\bigr)^2}$$

Adaptive variants adjust $N$ with KLD sampling, which bounds the approximation error between the particle set and the true posterior.

#### Localization Health

A navigation stack should treat localization quality as an observable signal and not an assumption:

- Monitor pose covariance, particle spread or scan-match score.
- Detect large discontinuities in $T_{map \to odom}$.
- Compare wheel odometry against the localization estimate to detect slip or kidnapping.
- Define a policy for low confidence: slow down, stop, request relocalization, or alert an operator.

---

### Costmaps

A **costmap** is a grid in which each cell stores a cost between free space and a lethal obstacle. In Nav2's 2D costmap, the 8-bit cell values have conventional meanings:

| Value | Meaning |
| --- | --- |
| 0 | Free space |
| 1 to 252 | Increasing cost, from low-cost inflation to high-cost near-obstacle |
| 253 | Inscribed obstacle: a robot center in this cell would touch an obstacle |
| 254 | Lethal obstacle |
| 255 | Unknown |

#### Layered Costmap

The costmap is built from **layers**, each a plugin that updates a region of the master grid. Layers are combined in configured order.

| Layer | Source | Purpose |
| --- | --- | --- |
| Static layer | Map server's occupancy grid | Known permanent structure |
| Obstacle layer | 2D scans, point clouds | Marks and clears obstacles by ray tracing |
| Voxel layer | 3D sensing | Marks obstacles in a 3D voxel grid, projects into 2D |
| Range layer | Sonar, IR range sensors | Cone-shaped obstacle detection |
| Inflation layer | Cells marked as obstacles | Creates a cost gradient so paths keep clearance |
| Costmap filters | Mask maps | Keepout zones, speed-limit zones, binary triggers |
| Custom layers | Application-defined | Social navigation, semantic cost, learned cost |

The **inflation** layer assigns a cost decaying with distance $d$ from the nearest obstacle. In Nav2's formulation, for $d$ beyond the inscribed radius $r_{ins}$:

$$c(d) = \bigl(c_{inscribed} - 1\bigr)\ e^{-k\,(d - r_{ins})}$$

where $k$ is the cost scaling factor and $c_{inscribed} = 253$. Larger $k$ makes the cost fall off faster, so paths hug obstacles more closely. Smaller $k$ pushes paths toward the centers of corridors. The inflation radius should be at least the circumscribed radius of the robot and is often set larger to give clearance margin.

#### Global and Local Costmaps

| Property | Global costmap | Local costmap |
| --- | --- | --- |
| Frame | `map` | `odom` (typically) |
| Extent | Whole map | Rolling window centered on the robot |
| Layers | Static, obstacle, inflation, filters | Obstacle or voxel, inflation |
| Update rate | Low (about 1 Hz) | Higher (5 to 20 Hz) |
| Used by | Global planner | Local controller |
| Purpose | Route over the known world | React to nearby and dynamic obstacles |

#### Footprint

The robot footprint, either a circle (radius) or a polygon, defines collision. A circle is cheaper to check and is conservative for elongated robots. A polygon is more accurate for non-circular bases but requires more computation and, in some planners, additional orientation-aware search.

**Example**

A costmap configuration fragment (keys and plugin names vary by distribution):

```yaml
local_costmap:
  local_costmap:
    ros__parameters:
      update_frequency: 5.0
      publish_frequency: 2.0
      global_frame: odom
      robot_base_frame: base_link
      rolling_window: true
      width: 4
      height: 4
      resolution: 0.05
      footprint: "[[0.3, 0.25], [0.3, -0.25], [-0.3, -0.25], [-0.3, 0.25]]"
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
          obstacle_max_range: 2.5
          raytrace_max_range: 3.0
      inflation_layer:
        plugin: "nav2_costmap_2d::InflationLayer"
        cost_scaling_factor: 3.0
        inflation_radius: 0.55
```

#### Costmap Pitfalls

- **Resolution versus compute**: halving the cell size quadruples the cell count in 2D, and update time grows accordingly.
- **Narrow passages**: inflation can close a doorway that the robot could actually pass, so the inflation radius and footprint must be consistent with the narrowest required passage.
- **Unknown space policy**: whether planning is allowed through unknown cells (`allow_unknown`) is a safety decision.
- **Stale obstacles**: marking without reliable clearing leaves ghost obstacles. Clearing relies on ray tracing, which needs sensor data that sees through the cleared region.
- **Sensor self-hits**: the robot's own body in scans appears as an obstacle unless filtered or excluded by range.

---

### Global Planning

The planner server computes a path from the current pose to the goal on the global costmap. Nav2 loads planners as plugins, and several can be configured and selected per request.

| Planner family | Examples in Nav2 | Character |
| --- | --- | --- |
| Grid search | NavFn (Dijkstra or A*), Smac 2D | Fast, holonomic or circular robots, 8-connected grids |
| Kinematically feasible search | Smac Hybrid-A*, Smac State Lattice | Respects turning radius, suited to car-like and large robots |
| Any-angle search | Theta* | Straighter paths with fewer grid artifacts |
| Graph or route planners | Route server | Planning over a sparse graph of lanes or corridors |

The A* evaluation function that most grid and hybrid planners build on is

$$f(n) = g(n) + h(n)$$

where $g(n)$ is the cost from the start to node $n$ and $h(n)$ is a heuristic estimate of the remaining cost. An admissible heuristic, one that never overestimates, preserves optimality on the discretized graph. Hybrid-A* searches over continuous states $(x, y, \theta)$ by expanding motion primitives and associates one state with each grid cell for pruning, so its solutions are feasible but not optimal in the continuous sense.

**Smoothing** often follows planning. Grid paths contain staircase artifacts, and a smoother plugin (for example a constrained smoother, a Savitzky-Golay filter or a simple gradient-based smoother) reduces curvature and jerk, subject to staying out of collision.

**Example**

Planner server configuration with two named planners (plugin type strings vary by distribution):

```yaml
planner_server:
  ros__parameters:
    expected_planner_frequency: 20.0
    planner_plugins: ["GridBased", "Hybrid"]

    GridBased:
      plugin: "nav2_smac_planner/SmacPlanner2D"
      tolerance: 0.25
      allow_unknown: false
      max_iterations: 1000000

    Hybrid:
      plugin: "nav2_smac_planner/SmacPlannerHybrid"
      minimum_turning_radius: 0.40
      motion_model_for_search: "DUBIN"
      allow_unknown: false
```

A client or behavior tree selects a planner by its identifier (`GridBased` or `Hybrid`) in the request.

#### Global Planning Concerns

| Concern | Detail |
| --- | --- |
| Re-planning policy | Re-plan periodically (for example about 1 Hz), when the path becomes blocked, or when the goal changes. Re-planning too aggressively causes path flapping between homotopy classes |
| Goal tolerance | An unreachable exact goal pose should resolve to the nearest feasible point within tolerance, not a hard failure |
| Start inside inflation | The robot may already be in an inflated cell, so the planner must still produce a path |
| Path orientation | Position-only paths lose heading, which matters for non-holonomic robots and docking |
| Computation budget | A maximum planning time prevents the planner from blocking the navigator |

---

### Local Control

The controller server runs at a fixed rate, receives the current path, reads the local costmap and odometry, and outputs a velocity command. It also reports progress and goal arrival through pluggable checkers.

| Controller family | Examples | Principle |
| --- | --- | --- |
| Sampling of the dynamic window | DWB (DWA derivative) | Sample feasible $(v,\omega)$ pairs, simulate short trajectories, score with critics |
| Geometric path tracking | Regulated Pure Pursuit | Steer toward a lookahead point on the path, with regulation near obstacles and curvature |
| Sampling-based MPC | MPPI | Sample many perturbed control sequences, weight by cost, average |
| Model-predictive (optimization-based) | Various third-party | Solve a constrained optimization over a horizon |
| Path-following with kinematic constraints | Graceful controller, Rotation Shim | Specific behaviors such as smooth final approach and rotate-in-place preprocessing |

#### Dynamic Window Approach

The **dynamic window** is the set of velocities reachable within one cycle $\Delta t$ given current velocity $(v_c, \omega_c)$ and acceleration limits:

$$V_d = \{(v,\omega) : v \in [v_c - \dot v_b \Delta t,\ v_c + \dot v_a \Delta t],\ \omega \in [\omega_c - \dot \omega_b \Delta t,\ \omega_c + \dot \omega_a \Delta t]\}$$

where $\dot v_a, \dot v_b$ are the maximum acceleration and deceleration. Admissible velocities also allow stopping before an obstacle at distance $d(v,\omega)$ along the simulated arc:

$$v \le \sqrt{2\ d(v,\omega)\ \dot v_b}$$

Each candidate is scored by a weighted objective, in the original formulation

$$G(v,\omega) = \alpha\ \text{heading}(v,\omega) + \beta\ \text{dist}(v,\omega) + \gamma\ \text{vel}(v,\omega)$$

and DWB generalizes this into a list of configurable **critics** (path alignment, goal distance, obstacle cost and others) whose scores are summed.

#### Pure Pursuit

For a lookahead point at distance $L$ from the robot, with lateral offset $y_L$ expressed in the robot frame, the commanded path curvature is

$$\kappa = \frac{2\,y_L}{L^2}$$

and the angular velocity is $\omega = \kappa\, v$. The lookahead distance trades off stability and smoothness (larger $L$) against corner-cutting error (smaller $L$). Regulated variants scale $v$ down near obstacles and on high curvature.

#### MPPI

Model Predictive Path Integral control samples $K$ perturbed control sequences $u + \delta u_k$ over a horizon, simulates each with the motion model, evaluates the cost $S_k$ and updates the nominal sequence by an exponentially weighted average:

$$u \leftarrow u + \frac{\sum_{k=1}^{K} e^{-S_k/\lambda}\,\delta u_k}{\sum_{k=1}^{K} e^{-S_k/\lambda}}$$

The temperature $\lambda$ controls how sharply low-cost samples dominate. MPPI handles non-convex costs and can be accelerated by vectorized or GPU evaluation, and its behavior depends on sample count, horizon, noise and critic weights [Unverified for any particular platform's performance].

#### Controller Selection

| Situation | Reasonable choice |
| --- | --- |
| Differential drive, general indoor navigation | Regulated Pure Pursuit, or MPPI when richer dynamic avoidance is needed |
| Car-like or Ackermann robot | MPPI with an Ackermann motion model, or a pure-pursuit variant, with a Hybrid-A* planner |
| Omnidirectional robot | DWB, or MPPI with an omnidirectional motion model |
| Narrow corridors, smooth tracking | Regulated Pure Pursuit with a good smoother |
| Cluttered, dynamic scenes | MPPI or DWB with obstacle critics tuned for the environment |
| Precise final approach (docking) | Dedicated docking server or graceful controller |

Selection should be validated on representative scenes. Published comparisons depend heavily on tuning and platform.

**Example**

Controller server configuration (keys and critic names vary by distribution):

```yaml
controller_server:
  ros__parameters:
    controller_frequency: 20.0
    min_x_velocity_threshold: 0.001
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
      xy_goal_tolerance: 0.25
      yaw_goal_tolerance: 0.25
      stateful: true

    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      desired_linear_vel: 0.5
      lookahead_dist: 0.6
      min_lookahead_dist: 0.3
      max_lookahead_dist: 0.9
      use_collision_detection: true
      max_allowed_time_to_collision_up_to_carrot: 1.0
```

#### Progress and Goal Checking

| Checker | Question answered | Typical failure signal |
| --- | --- | --- |
| Progress checker | Is the robot actually moving toward the goal? | Moved less than a radius within a time allowance, triggers recovery |
| Goal checker | Is the robot close enough to the goal pose? | Position and yaw within tolerance, optionally requires being stopped |

A **stateful** goal checker latches the position tolerance once reached, which avoids oscillation when the robot rotates to the final heading and drifts slightly outside the position tolerance.

---

### Behavior-Tree Orchestration and Recovery

Nav2's `bt_navigator` executes a **behavior tree** (BT), a hierarchical structure of nodes that return `SUCCESS`, `FAILURE` or `RUNNING`. Control nodes (sequence, fallback, parallel) define flow, and leaf nodes are actions (call a server), conditions (check state) and decorators (rate limit, retry, timeout). The implementation uses the BehaviorTree.CPP library, and tree files are XML.

| Node type | Function | Example |
| --- | --- | --- |
| Sequence | Run children in order, fail on first failure | Compute path, then follow it |
| Fallback | Try children in order, succeed on first success | Try navigation, otherwise try recovery |
| ReactiveSequence / PipelineSequence | Re-tick earlier children while later ones run | Keep re-planning while following |
| RecoveryNode | Run a main child, run a recovery child on failure, retry up to a limit | Follow path with recovery on failure |
| RateController | Tick a child at a fixed frequency | Re-plan at 1 Hz |
| Action node | Wraps an action client | `ComputePathToPose`, `FollowPath`, `Spin` |
| Condition node | Checks a predicate | Goal reached, goal updated, is stuck |

**Example**

A simplified navigate-to-pose tree illustrating the structure of the default pattern: periodic re-planning, path following and escalating recoveries. It is a template, and node names, attributes and the BT format version differ between releases [Unverified against any specific release].

```xml
<root BTCPP_format="4" main_tree_to_execute="NavigateToPose">
  <BehaviorTree ID="NavigateToPose">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">

      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <RecoveryNode number_of_retries="1" name="ComputePathRecovery">
            <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </RecoveryNode>
        </RateController>

        <RecoveryNode number_of_retries="1" name="FollowPathRecovery">
          <FollowPath path="{path}" controller_id="FollowPath"/>
          <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
        </RecoveryNode>
      </PipelineSequence>

      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearAndWait">
            <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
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

The tree reads as: keep planning at a fixed rate and following the latest path. If either fails, clear the relevant costmap and retry once. If the whole pipeline still fails, run the next recovery action in a round-robin, abort the recovery if the goal is updated, and retry the whole navigation up to the retry limit.

#### Recovery Design

| Recovery | Resolves | Risk |
| --- | --- | --- |
| Clear costmap | Stale or ghost obstacles | May erase real obstacles that are not currently observed |
| Wait | Transient dynamic obstacles (a person crossing) | Delays the mission |
| Spin | Poor sensor coverage, localization recovery | Needs free space around the robot, unsafe in tight spaces |
| Back up | Dead-end or tight spot | Needs rear sensing, otherwise it drives blind |
| Drive on heading | Escaping a local minimum in a known direction | Open-loop distance, depends on odometry |
| Assisted teleoperation | Human takeover | Requires an operator and a safe handover |
| Re-localize | Lost or inconsistent pose | May not converge without a good initial guess |
| Escalate to operator | Persistent failure | Requires monitoring infrastructure |

Recovery behaviors that move the robot must be safe on their own, which means they need obstacle awareness. A back-up recovery with no rear sensing is a collision source, and recoveries should be gated by the same velocity-safety layer as normal driving.

#### Why a Behavior Tree

| Property | Benefit |
| --- | --- |
| Explicit, declarative policy | Navigation logic can be changed without recompiling servers |
| Modularity | Subtrees are reusable and testable |
| Reactivity | Conditions are re-evaluated, so a goal update interrupts a running subtree |
| Readability | The recovery policy is visible as a tree and not buried in code |
| Cost | Tree design requires discipline, and unbounded retries or ambiguous return codes can hide failures |

---

### Velocity Conditioning and Safety

Between the controller and the motors sits a chain of components that make velocity commands feasible and safe.

| Stage | Function |
| --- | --- |
| **Velocity smoother** | Enforces acceleration and jerk limits, interpolates commands to the base's control rate |
| **Speed limit filter** | Reduces maximum speed in marked zones through a costmap filter |
| **Collision monitor** | Checks sensor data inside polygons around the robot and modifies the command (stop, slow, limit, approach) |
| **Command arbitration** | Selects among sources (autonomy, teleoperation, safety override) by priority |
| **Watchdog** | Stops the robot when commands stop arriving |
| **Hardware safety** | Emergency stop, safety-rated LiDAR fields, bumpers (outside the software stack) |

The collision monitor works at the sensor level and does not depend on the costmap, so it can react faster than the local controller and can catch obstacles the costmap missed. Its polygons are typically speed-dependent.

#### Stopping Distance Budget

The distance the robot needs to stop after an obstacle becomes visible depends on the reaction chain:

$$t_{react} = t_{sensor} + t_{processing} + t_{control} + t_{actuation}$$



$$d_{stop} = v\ t_{react} + \frac{v^2}{2\,a_{dec}}$$

where $v$ is the speed, $t_{react}$ the end-to-end latency, and $a_{dec}$ the achievable deceleration. The sensor detection range and the collision monitor's polygon must exceed $d_{stop}$ with margin. This relation is the basis for choosing maximum speed, costmap range and safety field size, and it is why raising the speed limit without re-checking the sensing range and latency is unsafe.

#### Safety Boundaries

The navigation stack's collision avoidance is a **performance** feature. It lowers collision probability in typical conditions, but it depends on sensing, models and software timing. It does not substitute for safety-rated functions such as certified emergency stops, safety-rated speed and separation monitoring or safety PLC logic, and it cannot guarantee safe behavior around people or in unmodelled situations. Systems operating near people should layer certified safety hardware under the software stack and validate against the applicable standards for the platform and environment.

---

### Lifecycle, Bringup and Configuration

Nav2 servers are **ROS 2 lifecycle (managed) nodes**. A managed node has states that separate resource acquisition from active operation:

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
```

The **lifecycle manager** takes an ordered list of node names and transitions them together: configure and activate on startup, deactivate and cleanup on shutdown. Order matters, because localization and the map must be active before navigation servers that depend on them.

**Example**

Lifecycle manager configuration, separating localization from navigation so each group can be restarted independently:

```yaml
lifecycle_manager_localization:
  ros__parameters:
    autostart: true
    node_names: ["map_server", "amcl"]
    bond_timeout: 4.0

lifecycle_manager_navigation:
  ros__parameters:
    autostart: true
    node_names:
      - "controller_server"
      - "smoother_server"
      - "planner_server"
      - "behavior_server"
      - "bt_navigator"
      - "waypoint_follower"
      - "velocity_smoother"
      - "collision_monitor"
    bond_timeout: 4.0
```

The `bond_timeout` and the bond mechanism let the manager detect that a managed node has died and bring the group down in a controlled way, so a half-alive stack does not keep driving.

#### Bringup Order and Readiness

1. Robot description and static transforms.
2. Platform driver, odometry and sensor drivers.
3. Odometry fusion (publishes `odom` to `base_link`).
4. Map server and localization (publishes `map` to `odom`), plus an initial pose.
5. Costmaps and navigation servers.
6. Velocity conditioning and safety nodes.
7. Mission or application layer.

The stack should expose a **readiness** signal, and Nav2 provides tools for waiting until the system is active. Sending a goal before localization has converged is a common cause of first-goal failure.

#### Parameter Organization

| Practice | Reason |
| --- | --- |
| One parameter file per robot, with a shared base | Separates platform-specific values from common defaults |
| Version parameter files with the robot description | Footprint, limits and sensor extrinsics must match |
| Derive limits from measurement | Velocity, acceleration and tolerances should come from measured platform performance |
| Keep global and local costmap settings consistent where they overlap | Footprint and inflation mismatches cause planner and controller to disagree |
| Record the effective configuration at startup | Needed for reproducing field issues |
| Use named plugin instances | Allows several controllers or planners to coexist and be selected per task |

---

### Using the Navigation API

Applications interact with the stack through actions. The `nav2_simple_commander` Python package wraps them with a simple client. The calls below show the typical flow, and method names and signatures vary by distribution.

**Example**

```python
import rclpy
from geometry_msgs.msg import PoseStamped
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult
from tf_transformations import quaternion_from_euler


def make_pose(nav, x, y, yaw):
    pose = PoseStamped()
    pose.header.frame_id = "map"
    pose.header.stamp = nav.get_clock().now().to_msg()
    pose.pose.position.x = x
    pose.pose.position.y = y
    q = quaternion_from_euler(0.0, 0.0, yaw)
    pose.pose.orientation.x, pose.pose.orientation.y = q[0], q[1]
    pose.pose.orientation.z, pose.pose.orientation.w = q[2], q[3]
    return pose


def main():
    rclpy.init()
    nav = BasicNavigator()

    nav.setInitialPose(make_pose(nav, 0.0, 0.0, 0.0))
    nav.waitUntilNav2Active()                      # blocks until servers are active

    nav.goToPose(make_pose(nav, 2.0, 1.0, 1.57))
    while not nav.isTaskComplete():
        fb = nav.getFeedback()
        if fb is not None:
            nav.get_logger().info(f"distance remaining: {fb.distance_remaining:.2f} m")

    result = nav.getResult()
    if result == TaskResult.SUCCEEDED:
        nav.get_logger().info("goal reached")
    elif result == TaskResult.CANCELED:
        nav.get_logger().warn("goal canceled")
    else:
        nav.get_logger().error("navigation failed")

    nav.lifecycleShutdown()
    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

```text
[INFO] [basic_navigator]: distance remaining: 2.23 m
[INFO] [basic_navigator]: distance remaining: 1.41 m
[INFO] [basic_navigator]: distance remaining: 0.38 m
[INFO] [basic_navigator]: goal reached
```

The values depend on the map, the robot and the configuration.

For multi-stop missions, `followWaypoints` (or a custom task executor) runs a list of poses, and the waypoint follower can invoke a plugin at each stop for task logic such as waiting, photographing or picking up a payload.

#### API Design Guidance for Applications

- Treat `goToPose` as asynchronous. Poll or subscribe for feedback, and always handle `CANCELED` and `FAILED`.
- Bound every mission step with a timeout and a retry policy at the application level, independent of the stack's internal retries.
- Make goals idempotent where possible, so a retry after a transient failure is harmless.
- Do not stream goals faster than the stack can plan, because goal preemption is processed but each goal costs planning time.

---

### Alternative and Related Architectures

| Architecture | Characteristics | Typical context |
| --- | --- | --- |
| **Nav2** (ROS 2) | Servers plus BT orchestration, plugin algorithms, lifecycle managed | General mobile robots on ROS 2 |
| **`move_base` / ROS 1 navigation stack** | Monolithic node with global and local planner plugins and a fixed recovery list | Legacy ROS 1 systems |
| **`move_base_flex` (MBF)** | Action-based generalization of `move_base` with separate planner, controller and recovery servers | ROS 1 systems needing flexible orchestration |
| **Hierarchical sense-plan-act** | Explicit layers: perception, world model, deliberation, execution | Classical robotics, general pattern |
| **Behavior-based (subsumption)** | Concurrent reactive behaviors with arbitration | Reactive robots, simple tasks |
| **Three-layer architectures** | Reactive (control), sequencing (executive), deliberative (planning) | Long-lived autonomous systems |
| **Automotive autonomy stacks** (for example Autoware) | Perception, localization, planning (mission, behavior, motion), control, with HD maps | On-road vehicles |
| **End-to-end learned navigation** | A neural policy maps sensing to commands | Research, often combined with a classical safety layer |
| **Fleet-level navigation** | Central or distributed traffic management over lane graphs | Warehouses with many robots |

The common pattern across these is a deliberate hierarchy: long-horizon decisions are made rarely and over a coarse model, short-horizon decisions are made often and over a fine, current model, and a safety layer sits underneath both.

#### Beyond 2D Ground Navigation

| Domain | Differences |
| --- | --- |
| Legged robots | Footstep or terrain-aware planning, 3D traversability maps, whole-body stability constraints |
| Outdoor and off-road | Terrain traversability estimation, slope and slip modeling, GPS-based localization |
| Aerial vehicles | Full 3D planning, dynamics-aware trajectory generation, strict latency |
| Multi-floor buildings | Floor-aware maps, elevator integration, map switching |
| Human-populated spaces | Social cost layers, intent prediction, right-of-way conventions |
| Multi-robot | Reservation, priority and deadlock handling, shared maps |

---

### Performance and Timing Considerations

| Concern | Detail | Mitigation |
| --- | --- | --- |
| Control loop jitter | Missed controller deadlines produce jerky motion and stale commands | Dedicated CPU resources, appropriate executor and scheduling, avoid blocking in callbacks |
| Costmap update cost | Large or high-resolution grids and many sensors dominate CPU | Reduce resolution, limit the rolling window, filter and subsample sensor data |
| Planning latency | Large maps and complex constraints slow the planner | Bound planning time, use a coarser global resolution, precompute where possible |
| Middleware overhead | Large messages (point clouds, grids) cost serialization and copy time | Use intra-process communication where available, compact encodings, appropriate QoS |
| Transform lookup cost and latency | Many lookups per cycle add overhead and risk of extrapolation errors | Cache transforms, configure the transform tolerance, ensure synchronized clocks |
| Sensor timing | Late or batched scans give outdated obstacle data | Time-stamp at acquisition, monitor sensor rate and latency |
| Simulation time | Mixing real and simulated clocks breaks transforms and timers | Set simulated time consistently on every node |

A quick sanity check for the control chain is to verify that the end-to-end latency from a sensor event to a changed motor command is much smaller than the time the robot needs to travel the smallest safety margin at maximum speed.

---

### Testing and Validation

| Test level | Focus | Technique |
| --- | --- | --- |
| Unit tests | Plugin algorithms, costmap layers, critics | Synthetic grids and scripted inputs |
| Component tests | One server against a mocked environment | Action-client tests with fake costmaps and fake odometry |
| Integration tests | Full stack in simulation | Gazebo or other simulators, scripted missions with pass or fail assertions |
| Regression scenarios | Known hard cases (narrow door, dynamic obstacle, localization loss) | Recorded scenarios replayed in CI |
| Fault injection | Dropped sensor data, delayed transforms, killed nodes, wrong initial pose | Verify safe stop and recovery behavior |
| Metrics | Quantify behavior | Success rate, time to goal, path length, minimum clearance, recovery count, jerk |
| Hardware validation | Real platform behavior | Staged tests at low speed with safety supervision, then increased speed |

#### Metrics Worth Recording

- Goal success rate and failure causes.
- Time to goal versus a reference.
- Path efficiency: executed path length divided by the shortest feasible path length.
- Minimum clearance to obstacles over each run.
- Number of recovery behaviors triggered per hundred meters.
- Localization confidence statistics.
- Control loop timing: period, jitter and overruns.
- Commanded versus achieved velocity (a platform tracking quality indicator).

Simulation results transfer imperfectly. Simulated sensors are cleaner, and simulated friction and actuator delay differ from the physical platform, so parameters tuned only in simulation need re-validation on hardware.

---

### Tuning Order

Tuning in a sensible order avoids chasing symptoms:

1. **Platform fundamentals**: odometry calibration, sensor extrinsics, transform tree, clock synchronization.
2. **Localization**: stable pose in a representative environment, with a sensible initial-pose procedure.
3. **Costmap**: footprint, sensor sources, marking and clearing, inflation radius and scaling, resolution.
4. **Global planner**: planner choice, goal tolerance, re-planning rate, unknown-space policy.
5. **Controller**: velocity and acceleration limits from measured performance, lookahead or critic weights, goal and progress checkers.
6. **Recovery behaviors**: order, retry counts, safety of each recovery.
7. **Velocity conditioning and safety**: smoother limits, collision monitor polygons sized from the stopping-distance budget.
8. **Mission layer**: timeouts, retries, operator escalation.

---

### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Robot does not move after a goal is sent | Servers not active (lifecycle), missing `map` to `odom` transform, wrong goal frame, or the velocity command is not reaching the base |
| "Transform timeout" or extrapolation errors | Clock mismatch (simulated versus real time), missing publisher, or too-tight transform tolerance |
| Path plans through walls or obstacles | Map and localization misaligned, or the global costmap lacks the obstacle layer |
| Robot oscillates near the goal | Tolerances too tight for the controller's accuracy, non-stateful goal checker, or low-speed deadband in the base controller |
| Robot hugs obstacles or clips corners | Inflation radius too small or scaling factor too high, footprint smaller than the real robot, or a lookahead that is too short |
| Robot refuses to enter a feasible doorway | Inflated cells close the passage, so inflation radius, footprint or planner tolerance is too conservative |
| Path flips between alternatives | Re-planning too frequent without path-hysteresis, or near-equal costs on two routes |
| Robot stops for ghost obstacles | Missing clearing, sensor self-hits, or stale data in the voxel or obstacle layer |
| Localization drifts or jumps | Poor odometry, featureless environment, map mismatch, wrong sensor extrinsics, or too few particles |
| Recoveries trigger constantly | Progress checker too strict, controller limits mismatch the platform, or costmaps too conservative |
| Controller is jerky | Control loop jitter, velocity smoother limits too tight, noisy odometry, or a lookahead that is too short |
| Robot collides despite costmaps | Obstacle outside sensor field of view, latency exceeding the stopping budget, or a collision monitor missing or mis-sized |
| Works in simulation, fails on hardware | Unmodelled latency, friction, sensor noise, or parameters that were never re-tuned |
| Whole stack shuts down unexpectedly | A managed node died and the lifecycle manager brought the group down, so inspect bond timeouts and node logs |

---

### Engineering Practices

- **Pin versions together**: the ROS 2 distribution, Nav2, localization, BehaviorTree.CPP and the simulator must be compatible, and parameter names change between releases.
- **Treat the BT as code**: version it, review it, and test it in simulation for each recovery path.
- **Keep algorithms behind plugin interfaces**, and add custom layers, planners or controllers as plugins instead of modifying the servers.
- **Instrument everything**: record transforms, costmaps (or their parameters), commands, odometry and tree status, and make bags part of every field test.
- **Define a degraded-mode policy**: what the robot does at low localization confidence, sensor loss or repeated recovery failure should be explicit and tested.
- **Separate commissioning from production configuration**: low speed, enlarged margins and extra logging for commissioning, the validated configuration for production.
- **Validate safety independently**: the stopping-distance budget, sensor coverage and hardware safety functions should be verified against the real platform, not inferred from the navigation parameters.

---

**Conclusion**

A navigation stack is a layered system in which each layer solves one problem at one time scale: state estimation provides a consistent pose and transform tree, costmaps provide a shared world model, global planning provides a route, local control provides feasible commands, behavior trees sequence the work and handle failure, and velocity conditioning provides a last line of software defense. Nav2 realizes this with action-based servers, plugin algorithms, a behavior-tree navigator and a lifecycle manager, so each concern can be configured, replaced and tested independently. Most field problems trace back to the foundations (frames, clocks, localization, footprint and latency budgets) more than to the choice of planner or controller. Building the stack in that order, measuring rather than guessing the platform's limits, and keeping certified safety functions beneath the software layer produces a navigation system that is maintainable and predictable as robots, environments and software versions change.

**Related Topics**

- Nav2 behavior tree authoring and custom BT node development
- Costmap layer and costmap filter development (keepout zones, speed zones, semantic layers)
- AMCL internals: motion models, likelihood-field sensor model, KLD sampling
- SLAM Toolbox and graph-based SLAM: loop closure, map merging, lifelong mapping
- `robot_localization` EKF and UKF configuration and sensor fusion
- Hybrid-A*, state lattice planning and kinematically feasible path search
- MPPI controller tuning, critics and motion models
- Docking, undocking and precise final-approach control
- Collision monitor polygon design and speed-and-separation monitoring
- Multi-robot navigation: traffic management, reservation and deadlock avoidance
- Social navigation and navigation among people
- 3D navigation: traversability mapping for legged and off-road robots
- GPS and outdoor navigation, geofencing and map switching
- Navigation benchmarking, scenario-based simulation testing and metrics
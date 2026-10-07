## Navigation Stack Simulation and Testing


### Overview

Nav2 (the ROS 2 Navigation Stack) is a modular framework for autonomous mobile robot navigation, encompassing localization, global and local path planning, obstacle avoidance, and recovery behaviors. Simulating and testing Nav2 in Gazebo before physical deployment allows developers to validate planner and controller behavior against known ground-truth maps and poses, exercise edge cases (dynamic obstacles, sensor noise, localization failure) safely and repeatably, and run large-scale automated regression tests that would be impractical on physical hardware.

### Key Points

- **Behavior Tree-based orchestration**: Nav2's core logic (`bt_navigator`) is driven by an XML-defined Behavior Tree that sequences planning, control, recovery, and condition-checking nodes, making navigation behavior inspectable and modifiable without code changes.
- **Lifecycle-managed node graph**: Nav2 servers (planner, controller, behavior, smoother, waypoint follower) are ROS 2 managed lifecycle nodes, coordinated at startup/shutdown by the `lifecycle_manager`.
- **Simulation provides ground-truth validation**: because the simulator knows the robot's true pose and map, localization accuracy (AMCL or SLAM-based) can be directly compared against ground truth — a comparison generally unavailable on physical hardware without external motion-capture instrumentation.
- **Costmap layers depend on simulated sensor fidelity**: obstacle detection quality in the local/global costmaps is only as good as the simulated LiDAR/depth camera's noise model and the map/world's geometric accuracy relative to the simulated sensor's actual physical analog.
- **Sim time synchronization is mandatory**: all Nav2 nodes must run with `use_sim_time: true` and the `/clock` topic bridged from Gazebo, or planning/control timing and TF lookups will desynchronize from the simulated world state.

### Nav2 Architecture in a Simulation Context

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Nav2 Simulation Architecture (svg_diagram)</text>
<rect x="40" y="60" width="200" height="90" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="140" y="85" font-size="12" text-anchor="middle" font-weight="bold">Gazebo Simulation</text>
<text x="140" y="105" font-size="10" text-anchor="middle">Simulated LiDAR, odom,</text>
<text x="140" y="120" font-size="10" text-anchor="middle">ground-truth pose,</text>
<text x="140" y="135" font-size="10" text-anchor="middle">/clock (sim time)</text>
<rect x="320" y="60" width="200" height="90" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="420" y="85" font-size="12" text-anchor="middle" font-weight="bold">AMCL / Localization</text>
<text x="420" y="105" font-size="10" text-anchor="middle">Particle filter against</text>
<text x="420" y="120" font-size="10" text-anchor="middle">static map + /scan</text>
<text x="420" y="135" font-size="10" text-anchor="middle">→ map→odom TF</text>
<rect x="600" y="60" width="220" height="90" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="710" y="85" font-size="12" text-anchor="middle" font-weight="bold">Map Server</text>
<text x="710" y="105" font-size="10" text-anchor="middle">Static occupancy grid</text>
<text x="710" y="120" font-size="10" text-anchor="middle">or SLAM-generated map</text>
<rect x="140" y="190" width="240" height="80" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="260" y="215" font-size="12" text-anchor="middle" font-weight="bold">Global Costmap + Planner</text>
<text x="260" y="235" font-size="10" text-anchor="middle">NavFn / Smac Planner /</text>
<text x="260" y="250" font-size="10" text-anchor="middle">Theta* global path</text>
<rect x="420" y="190" width="240" height="80" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="540" y="215" font-size="12" text-anchor="middle" font-weight="bold">Local Costmap + Controller</text>
<text x="540" y="235" font-size="10" text-anchor="middle">DWB / MPPI / RPP</text>
<text x="540" y="250" font-size="10" text-anchor="middle">local trajectory + /cmd_vel</text>
<rect x="280" y="310" width="240" height="80" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="400" y="335" font-size="12" text-anchor="middle" font-weight="bold">BT Navigator</text>
<text x="400" y="355" font-size="10" text-anchor="middle">Behavior Tree orchestration:</text>
<text x="400" y="370" font-size="10" text-anchor="middle">plan → follow → recover → retry</text>
<rect x="280" y="420" width="240" height="50" rx="6" fill="#e2e8f0" stroke="#4a5568" />
<text x="400" y="450" font-size="12" text-anchor="middle" font-weight="bold">Recovery Behaviors Server</text>
<line x1="240" y1="105" x2="320" y2="105" stroke="#333" stroke-width="1.5" />
<line x1="520" y1="105" x2="600" y2="105" stroke="#333" stroke-width="1.5" />
<line x1="420" y1="150" x2="260" y2="190" stroke="#333" stroke-width="1.2" />
<line x1="420" y1="150" x2="540" y2="190" stroke="#333" stroke-width="1.2" />
<line x1="260" y1="270" x2="400" y2="310" stroke="#333" stroke-width="1.2" />
<line x1="540" y1="270" x2="400" y2="310" stroke="#333" stroke-width="1.2" />
<line x1="400" y1="390" x2="400" y2="420" stroke="#333" stroke-width="1.2" />
<line x1="140" y1="150" x2="540" y2="270" stroke="#666" stroke-width="1" stroke-dasharray="4,3" />
<text x="150" y="175" font-size="9" fill="#666">/cmd_vel → gz_ros2_control</text>
</svg>

### Core Server Components

| Server | Role | Key Plugins |
| --- | --- | --- |
| `planner_server` | Global path planning from robot pose to goal | NavFn, Smac Planner (Hybrid-A*, Lattice), Theta* |
| `controller_server` | Local trajectory tracking and obstacle avoidance | DWB, Regulated Pure Pursuit (RPP), MPPI |
| `behavior_server` | Recovery behaviors (spin, back up, wait, drive-on-heading) | Configurable recovery plugins |
| `smoother_server` | Post-processing global path smoothing | Simple Smoother, Constrained Smoother |
| `bt_navigator` | Orchestrates the above via a Behavior Tree | XML-defined BT with condition/action nodes |
| `waypoint_follower` | Sequential multi-goal navigation | Task executors at each waypoint |
| `amcl` | Probabilistic localization against a static map | Particle filter (adaptive Monte Carlo localization) |

### Launch Configuration for Simulation

```python
from launch import LaunchDescription
from launch.actions import IncludeLaunchDescription, DeclareLaunchArgument
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node

def generate_launch_description():
    use_sim_time = LaunchConfiguration('use_sim_time', default='true')

    nav2_bringup = IncludeLaunchDescription(
        PythonLaunchDescriptionSource(
            '/opt/ros/jazzy/share/nav2_bringup/launch/bringup_launch.py'),
        launch_arguments={
            'map': '/path/to/warehouse_map.yaml',
            'use_sim_time': use_sim_time,
            'params_file': '/path/to/nav2_params.yaml',
            'autostart': 'true',
        }.items(),
    )

    return LaunchDescription([
        DeclareLaunchArgument('use_sim_time', default_value='true'),
        nav2_bringup,
    ])
```

### Nav2 Parameters Excerpt (Simulation-Tuned)

```yaml
controller_server:
  ros__parameters:
    use_sim_time: true
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_mppi_controller::MPPIController"
      time_steps: 56
      model_dt: 0.05
      batch_size: 2000

planner_server:
  ros__parameters:
    use_sim_time: true
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_navfn_planner::NavfnPlanner"

amcl:
  ros__parameters:
    use_sim_time: true
    laser_model_type: "likelihood_field"
    max_particles: 2000
    min_particles: 500
```

### Automated Testing Workflow

```mermaid
flowchart TD
    A[Define test scenario: map, start pose, goal pose, obstacles] --> B[Spawn robot in Gazebo world]
    B --> C[Launch Nav2 stack with use_sim_time=true]
    C --> D[Send navigation goal via NavigateToPose action]
    D --> E[Monitor: path published, /cmd_vel commands, TF tree]
    E --> F{Goal reached within timeout?}
    F -- No --> G[Log failure: timeout, planner failure, or collision]
    F -- Yes --> H[Compute metrics: time-to-goal, path length,<br/>min obstacle clearance, localization error]
    H --> I{Metrics within acceptance thresholds?}
    I -- No --> J[Flag regression, tune parameters]
    I -- Yes --> K[Record pass, proceed to next scenario]
    G --> L[Investigate failure mode]
    J --> C
    K --> M{More scenarios?}
    L --> M
    M -- Yes --> A
    M -- No --> N[Aggregate test report]
```

### Sending a Navigation Goal Programmatically

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from nav2_msgs.action import NavigateToPose
from geometry_msgs.msg import PoseStamped

class NavTestClient(Node):
    def __init__(self):
        super().__init__('nav_test_client')
        self._client = ActionClient(self, NavigateToPose, 'navigate_to_pose')

    def send_goal(self, x, y, yaw_quat):
        goal_msg = NavigateToPose.Goal()
        goal_msg.pose = PoseStamped()
        goal_msg.pose.header.frame_id = 'map'
        goal_msg.pose.pose.position.x = x
        goal_msg.pose.pose.position.y = y
        goal_msg.pose.pose.orientation = yaw_quat

        self._client.wait_for_server()
        future = self._client.send_goal_async(
            goal_msg, feedback_callback=self.feedback_cb)
        return future

    def feedback_cb(self, feedback_msg):
        feedback = feedback_msg.feedback
        self.get_logger().info(
            f'Distance remaining: {feedback.distance_remaining:.2f}')
```

### Testing Categories and Techniques

| Test Category | Simulation Technique | Metric |
| --- | --- | --- |
| Localization accuracy | Compare AMCL pose estimate against Gazebo ground-truth pose | Position/orientation RMSE |
| Global planning correctness | Vary map complexity (narrow corridors, dead ends) | Path validity, planning time |
| Local obstacle avoidance | Spawn dynamic obstacles (moving actors) mid-navigation | Minimum clearance distance, collision count |
| Recovery behavior | Force localization loss or trap robot in a dead end | Successful recovery rate, recovery time |
| Multi-robot coordination | Multiple namespaced robot instances in shared world | Inter-robot collision avoidance success |
| Stress/regression testing | Batch-run many randomized start/goal pairs | Success rate across scenario set, time-to-goal distribution |
| Sensor degradation robustness | Inject simulated LiDAR noise/dropout | Graceful degradation vs. hard failure |

### Ground-Truth Pose Comparison for Localization Validation

Gazebo can publish an entity's true pose (e.g., via the `P3D`/pose-publishing plugin or by reading directly from the ECS), bridged to a ROS 2 topic distinct from AMCL's estimated pose, enabling direct error computation:

$$e_{pos} = \sqrt{(x_{gt} - x_{amcl})^2 + (y_{gt} - y_{amcl})^2}$$



$$e_{yaw} = |\text{wrap}(\theta_{gt} - \theta_{amcl})|$$

where $\text{wrap}(\cdot)$ normalizes the angular difference to $[-\pi, \pi]$. Logging this error over a navigation run's duration produces a localization accuracy profile that would otherwise require external motion-capture infrastructure to obtain on physical hardware.

### Multi-Robot Simulation Testing

For fleet/multi-robot navigation testing, each robot instance runs its own namespaced Nav2 stack (`/robot1/...`, `/robot2/...`) against a shared or per-robot TF tree, with careful attention to:

- Namespace-scoped topic and TF frame prefixes to avoid collision between robots' `map`→`odom`→`base_link` trees
- Shared or independent costmaps depending on whether inter-robot avoidance is handled by Nav2 itself or a higher-level fleet coordinator
- Synchronized `/clock` across all robot namespaces, since all instances must share the same simulation time base

### Design Considerations

- **Simulated sensor noise realism directly bounds localization test validity**: [Inference] if the simulated LiDAR's noise model is unrealistically clean compared to the target physical sensor, AMCL parameters tuned in simulation (e.g., particle count, sensor model weights) may require re-tuning on real hardware.
- **Costmap inflation and robot footprint accuracy**: the simulated robot's collision geometry must match its real footprint for local costmap inflation and obstacle avoidance testing to be representative; a simplified simulated collision mesh can produce falsely optimistic clearance results.
- **Behavior Tree customization should be tested for edge cases**: custom BT XML modifications (e.g., added recovery subtrees) should be exercised against deliberately adversarial scenarios (localization loss, planner failure, controller timeout) in simulation before trusting them on hardware.
- **Reproducibility depends on fixed random seeds**: for regression testing, dynamic obstacle actor trajectories and any randomized initial pose noise should use fixed seeds to ensure scenario runs are comparable across code changes.
- **Behavior may vary between simulated and real robot dynamics**: [Unverified] planner/controller parameters (e.g., MPPI cost weights, DWB velocity limits) tuned against a simulated robot's dynamics model may require adjustment for a physical robot's actual acceleration limits, wheel slip, and control latency, which are only approximated by the simulator's physics engine.

### Related Topics

- AMCL and SLAM-based localization tuning
- Behavior Tree customization for custom recovery logic
- Costmap layer configuration (inflation, obstacle, voxel layers)
- Multi-robot fleet simulation and namespace management
- MPPI and Regulated Pure Pursuit controller tuning
- Automated CI-based navigation regression testing frameworks
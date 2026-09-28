## Robot Fleet Simulation Project


### Overview

A robot fleet simulation project integrates multi-robot spawning, namespace isolation, coordinated task allocation, and fleet-level monitoring within a single simulated environment, serving as a capstone that combines multi-robot ROS 2 architecture with the simulation, navigation, and monitoring concepts covered elsewhere. Unlike a single-robot capstone, the primary engineering challenge here is coordination and scale: correctly isolating per-robot ROS 2 graphs, managing shared resources (map, task queue), and validating that the system behaves correctly as the fleet size grows.

### Multi-Robot Simulation Architecture

```mermaid
flowchart TD
    A[Simulation Environment<br/>Gazebo/Isaac Sim] --> B[Robot 1 Namespace]
    A --> C[Robot 2 Namespace]
    A --> D[Robot N Namespace]
    B --> E[Robot 1 Nav2 Stack]
    C --> F[Robot 2 Nav2 Stack]
    D --> G[Robot N Nav2 Stack]
    E --> H[Fleet Coordinator]
    F --> H
    G --> H
    H --> I[Task Allocation]
    H --> J[Fleet Monitoring Dashboard]
```

Each simulated robot runs its own complete navigation stack (localization, planning, control) within an isolated ROS 2 namespace, while a fleet coordinator layer sits above individual robot stacks, handling task assignment and fleet-wide state awareness — architecturally similar in role to the fleet monitoring and remote operations concepts, but running entirely in simulation for development and testing purposes.

### Namespace Isolation

Each robot in the simulated fleet requires its own ROS 2 namespace so that topics, services, and TF frames don't collide across robots:

```python
from launch import LaunchDescription
from launch_ros.actions import Node, PushRosNamespace
from launch.actions import GroupAction

def generate_launch_description():
    robots = ['robot1', 'robot2', 'robot3']
    actions = []

    for robot_name in robots:
        group = GroupAction([
            PushRosNamespace(robot_name),
            Node(
                package='nav2_bringup',
                executable='bringup_launch.py',
                parameters=[{'use_namespace': True}]
            )
        ])
        actions.append(group)

    return LaunchDescription(actions)
```

- **Topic namespacing**: Each robot's topics become `/robot1/cmd_vel`, `/robot2/cmd_vel`, and so on, preventing a command intended for one robot from being received by another.
- **TF namespacing**: Transform frames must similarly be namespaced (`robot1/base_link`, `robot2/base_link`) or use `tf2`'s multi-robot-aware conventions, since unnamespaced TF trees from multiple robots publishing to the same `/tf` topic will conflict.
- **Parameter isolation**: Each robot's Nav2 stack parameters (costmap configuration, controller tuning) are typically loaded per-namespace, allowing heterogeneous fleets (robots with different physical capabilities) if the project requires it, though a homogeneous fleet with shared parameter files is simpler for an initial capstone scope.

### Spawning Multiple Robots in Simulation

```mermaid
flowchart LR
    A[Fleet Launch File] --> B[Spawn Robot 1 at Pose A]
    A --> C[Spawn Robot 2 at Pose B]
    A --> D[Spawn Robot N at Pose N]
    B --> E[Gazebo/Isaac Sim World]
    C --> E
    D --> E
```

```bash
ros2 launch my_fleet_sim spawn_robot.launch.py \
    robot_name:=robot1 x_pose:=0.0 y_pose:=0.0

ros2 launch my_fleet_sim spawn_robot.launch.py \
    robot_name:=robot2 x_pose:=2.0 y_pose:=0.0
```

Simulation platforms (Gazebo, or Isaac Sim for higher-fidelity digital-twin-style fleet simulation) support spawning multiple robot instances of the same or different URDF/SDF models into a shared world, each requiring a distinct initial pose to avoid spawn collisions, and each wired to its own namespaced ROS 2 launch configuration as shown above.

### Shared Map, Per-Robot Localization

A common fleet architecture pattern uses a single shared map (built once, or via SLAM by one robot and shared to others) with each robot running independent localization against that shared map:

```yaml
# Per-robot AMCL configuration, referencing the shared map
robot1:
  amcl:
    ros__parameters:
      global_frame_id: "map"
      odom_frame_id: "robot1/odom"
      base_frame_id: "robot1/base_link"
```

The distinction between the shared, fleet-wide `map` frame and each robot's individually-namespaced `odom`/`base_link` frames is a key architectural point: all robots localize into the same global map frame (enabling fleet-wide coordination and collision avoidance between robots), while each maintains its own independent local odometry chain.

### Fleet Coordination and Task Allocation

```mermaid
flowchart TD
    A[Task Queue] --> B[Fleet Coordinator]
    B --> C{Assignment Strategy}
    C -->|Nearest available robot| D[Assign to Robot 1]
    C -->|Load balancing| E[Assign to Robot 2]
    D --> F[Robot 1 Nav2 Goal]
    E --> G[Robot 2 Nav2 Goal]
    F --> H[Task Complete: Report to Coordinator]
    G --> H
    H --> A
```

- **Centralized task allocation**: A single coordinator node maintains a task queue and assigns tasks to available robots based on a strategy (nearest robot, load balancing, capability matching), sending Nav2 action goals to the selected robot's namespaced `navigate_to_pose` action server.
- **Decentralized/market-based allocation**: Alternative architectures have robots bid on or claim tasks independently based on local information (their own distance/availability), reducing single-point-of-failure risk from a centralized coordinator at the cost of more complex per-robot decision logic.
- **Inter-robot collision avoidance**: Since each robot's local costmap typically only reflects its own sensor view, fleet-level collision avoidance may require either sharing robot poses across the fleet as dynamic obstacles in each robot's costmap, or a higher-level coordinator that enforces spatial deconfliction (e.g., reserving path segments) to prevent robots planning through the same space simultaneously.

### Fleet Monitoring and Visualization

Extending single-robot monitoring concepts to fleet scale, a capstone project typically implements some form of aggregated visibility:

```mermaid
flowchart LR
    A[Robot 1 State] --> D[Fleet State Aggregator]
    B[Robot 2 State] --> D
    C[Robot N State] --> D
    D --> E[Fleet Dashboard:<br/>Positions, Task Status, Health]
```

- **RViz multi-robot visualization**: RViz can display multiple namespaced robot models and their sensor data simultaneously, useful for direct visual monitoring during development and demonstration, though it does not scale well as a primary interface much beyond a handful of robots.
- **Custom fleet dashboard**: For larger simulated fleets, a lightweight web-based or `rqt`-based dashboard aggregating per-robot status (position, current task, battery simulation state) provides more scalable fleet-level visibility than RViz alone, following the general dashboard/telemetry aggregation pattern covered under fleet monitoring.

### Scaling Considerations

- **Simulation performance**: Each simulated robot's sensors (particularly LiDAR and cameras) and navigation stack consume simulation compute resources; fleet size in simulation is often constrained by host machine performance well before any ROS 2 architectural limit is reached, making simulation performance profiling a relevant capstone consideration.
- **DDS discovery overhead at scale**: A large number of simulated robots, each running a full ROS 2 node graph, increases DDS discovery traffic; for larger capstone fleet sizes, this is a practical opportunity to apply `ROS_DISCOVERY_SERVER` (centralized discovery) rather than default peer-to-peer discovery, directly connecting to the general latency/throughput and discovery-scaling concepts covered elsewhere.
- **Namespace and launch file scalability**: Manually enumerating robots in a launch file (as shown above) becomes unwieldy past a handful of robots; a capstone targeting larger fleet sizes typically generates launch configuration programmatically (e.g., from a robot count parameter or a fleet configuration file) rather than hand-writing each robot's launch entry.

### Testing and Validation Approach

- **Single-robot baseline**: Validating that one robot's navigation stack works correctly in the simulated environment before scaling to multiple robots isolates fleet-coordination bugs from single-robot navigation bugs.
- **Incremental fleet scaling**: Testing with 2 robots, then progressively more, rather than jumping directly to the target fleet size, surfaces coordination and collision-avoidance issues at a scale where they're easier to diagnose.
- **Task allocation stress testing**: Validating the coordinator's behavior under edge cases (more tasks than robots, a robot becoming unavailable mid-task, simultaneous task completion) rather than only the straightforward case of tasks arriving slower than the fleet can process them.

### Common Pitfalls

- Incomplete namespace isolation (a forgotten unnamespaced topic or TF frame), causing robots to silently interfere with each other in ways that are difficult to diagnose since each robot appears to work correctly when tested alone.
- Assuming each robot's independent costmap is sufficient for inter-robot collision avoidance without either sharing robot positions across the fleet or implementing coordinator-level spatial deconfliction, resulting in robots planning through each other's paths.
- Underestimating simulation compute requirements as fleet size grows, leading to degraded simulation fidelity (dropped sensor frames, slowed physics) that masks or introduces navigation bugs unrelated to the actual fleet coordination logic being tested.
- Hand-coding launch configuration for a fixed small number of robots, making the project difficult to scale or reconfigure without significant launch-file rework.
- No defined behavior for coordinator failure or robot unavailability mid-task, leaving the fleet in an undefined state if a single point of coordination fails — a fleet-scale analog of the single-robot mission-layer failure-handling gap.

**Related Topics**

- Fleet Monitoring and Remote Operations
- Designing an Autonomous Mobile Robot
- ROS_DISCOVERY_SERVER and Multi-Host Discovery
- Docker Containerization for ROS2
- Simulation-Based Validation with Gazebo
- Digital Twins and Synthetic Data
- Latency and Throughput Optimization
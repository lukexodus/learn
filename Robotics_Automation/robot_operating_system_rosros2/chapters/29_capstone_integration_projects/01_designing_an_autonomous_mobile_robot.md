## Designing an Autonomous Mobile Robot


### Overview

Designing an autonomous mobile robot (AMR) as a capstone integration project means composing the individual ROS 2 subsystems — hardware abstraction, localization, mapping, navigation, perception, and system-level architecture — into a coherent, working robot rather than treating each as an isolated topic. This item walks through the end-to-end design process: requirements definition, hardware/software architecture, subsystem integration, and validation, synthesizing concepts from perception, navigation, control, and deployment into a single reference design.

### Requirements Definition

Before architecture decisions, a clear specification of the robot's operating context drives most downstream choices:

- **Environment**: Indoor/outdoor, structured/unstructured, static/dynamic obstacles, terrain characteristics.
- **Task**: Point-to-point navigation, patrol/coverage, delivery, inspection — each implies different planning and perception requirements.
- **Autonomy level**: Fully autonomous, supervised (human-in-the-loop for exceptions), or teleoperated with autonomous assist.
- **Performance targets**: Maximum velocity, positioning accuracy, obstacle detection range, mission duration/battery life.
- **Safety requirements**: Required stopping distance, collision avoidance guarantees, emergency stop mechanisms.

These requirements shape hardware selection (sensor suite, compute platform, actuator specifications) and the corresponding ROS 2 software architecture more than any single subsystem choice made in isolation.

### System Architecture Overview

```mermaid
flowchart TD
    A[Sensors: LiDAR, Camera, IMU, Wheel Encoders] --> B[Sensor Drivers]
    B --> C[State Estimation / Localization]
    B --> D[Perception: Obstacle Detection]
    C --> E[SLAM / Map Server]
    E --> F[Nav2 Navigation Stack]
    D --> F
    F --> G[Controller / cmd_vel]
    G --> H[ros2_control Hardware Interface]
    H --> I[Motor Actuators]
    J[Mission/Task Layer<br/>Behavior Tree or FSM] --> F
    K[Fleet/Remote Monitoring] -.-> J
```

This architecture composes several capstone-relevant subsystems: sensor drivers publishing raw data, a localization/SLAM layer producing pose estimates and maps, Nav2 as the core navigation stack consuming both localization and perception output, `ros2_control` as the hardware abstraction boundary to physical actuators, and a mission/task layer coordinating overall behavior — commonly implemented as a behavior tree given the general applicability of BTs beyond navigation covered elsewhere.

### Hardware Platform Selection

| Component | Considerations |
| --- | --- |
| Compute platform | CPU-only SBC vs. GPU-equipped (Jetson) depending on perception/ML needs; see edge hardware deployment concerns |
| Primary sensor suite | 2D/3D LiDAR for SLAM/navigation; depth or RGB cameras for perception; IMU for state estimation |
| Localization sensors | Wheel encoders (odometry), IMU, optionally GPS (outdoor) or fiducial markers (structured indoor) |
| Actuation | Differential drive, omnidirectional, or Ackermann steering, each with different kinematic/control implications |
| Power/battery | Sized against mission duration requirements and compute/sensor/actuator power draw |

The compute platform choice directly affects which perception and ML integration approaches are feasible: a CPU-only SBC constrains real-time deep-learning-based perception, while a GPU-equipped platform (Jetson-class) opens up the ML integration and digital twin/synthetic-data-trained perception pipelines discussed elsewhere, at increased cost, power draw, and thermal management complexity.

### Localization and Mapping Subsystem

- **SLAM for map building**: During initial deployment or in dynamic environments without a pre-built map, a SLAM package (e.g., `slam_toolbox`) builds an occupancy grid map from LiDAR and odometry data in real time.
- **AMCL/localization against a known map**: Once a map exists, localization packages (e.g., `nav2_amcl`) estimate the robot's pose within that fixed map using particle-filter-based matching against incoming LiDAR scans.
- **Sensor fusion for odometry**: Combining wheel encoder odometry with IMU data (commonly via an extended Kalman filter, e.g., `robot_localization`) produces a more robust pose estimate than either source alone, particularly important given wheel odometry's susceptibility to slip-induced drift.

```mermaid
flowchart LR
    A[Wheel Encoders] --> C[robot_localization EKF]
    B[IMU] --> C
    C --> D[Fused Odometry: /odom]
    D --> E[AMCL / SLAM]
    F[LiDAR Scan] --> E
    E --> G[Global Pose Estimate: /map to /odom transform]
```

### Navigation Stack Integration (Nav2)

The Nav2 stack ties localization, mapping, and perception together into path planning and execution, using the plugin architecture covered under Nav2 extensibility for any application-specific customization needed (custom costmap layers for domain-specific obstacles, custom recovery behaviors for the target environment):

```yaml
bt_navigator:
  ros__parameters:
    default_nav_to_pose_bt_xml: "navigate_to_pose_w_replanning.xml"

controller_server:
  ros__parameters:
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"

planner_server:
  ros__parameters:
    planner_plugins: ["GridBased"]
    GridBased:
      plugin: "nav2_navfn_planner/NavfnPlanner"
```

Standard Nav2 planner/controller plugins are usually a reasonable starting point for a capstone AMR design; custom plugins (per the Nav2 extensibility patterns) become relevant when the standard behaviors don't adequately handle domain-specific requirements (e.g., a custom costmap layer representing a task-specific hazard type not captured by standard obstacle/inflation layers).

### Perception Integration

Depending on task requirements, perception may range from simple obstacle detection (already substantially handled by Nav2's costmap layers from LiDAR data) to more sophisticated object recognition or semantic understanding requiring ML integration:

- For basic obstacle avoidance, LiDAR-based costmap layers are usually sufficient and require no ML component.
- For task-specific object detection (identifying delivery targets, inspection anomalies, dynamic obstacles requiring classification), an ML inference node following the general ML integration pattern (camera input, model inference, published detections) feeds results into either the costmap (as a custom layer) or directly into the mission/task layer for decision-making.

### Mission and Task Coordination Layer

Above the navigation stack, a mission-level coordination layer sequences the robot's overall task logic — commonly implemented as a behavior tree extending beyond Nav2's navigation-specific tree into broader mission logic (as covered under behavior trees beyond navigation):

```mermaid
flowchart TD
    A[Mission Root] --> B[Sequence: Delivery Task]
    B --> C[Navigate to Pickup Location]
    B --> D[Wait for Load Confirmation]
    B --> E[Navigate to Delivery Location]
    B --> F[Signal Delivery Complete]
    A --> G[Fallback: Handle Navigation Failure]
    G --> H[Retry Navigation]
    G --> I[Report Failure to Operator]
```

### System Integration and Testing Strategy

```mermaid
flowchart LR
    A[Unit Test Individual Nodes] --> B[Integration Test Subsystems<br/>launch_testing]
    B --> C[Simulation Testing<br/>Gazebo/Isaac Sim]
    C --> D[Hardware-in-the-Loop Testing]
    D --> E[Field Testing in Controlled Environment]
    E --> F[Full Deployment Validation]
```

A capstone-scale integration project benefits from the same staged validation approach used in production robotics development: individual node unit tests, `launch_testing`-based integration tests bringing up subsystem combinations, full-stack simulation testing before any physical deployment, and staged field testing in progressively less controlled environments — directly applying the CI/CD and testing principles covered under deployment and operations topics, scaled appropriately to project size.

### Deployment Considerations

- **Containerization**: Packaging the full software stack as described under Docker containerization simplifies both development consistency and eventual deployment to the target compute platform.
- **Startup/process management**: A capstone AMR intended for demonstration or extended operation benefits from the same systemd/process-supervision patterns covered under edge hardware deployment, rather than requiring manual `ros2 launch` invocation for every run.
- **Monitoring**: Even a single-robot capstone project benefits from basic health/diagnostic monitoring (`diagnostic_updater`-based battery/system health reporting) to aid debugging during development and demonstration.

### Common Pitfalls

- Under-specifying requirements before beginning implementation, leading to late-stage architecture rework when, for example, a perception requirement discovered mid-project demands GPU compute not accounted for in the original hardware selection.
- Treating each subsystem (localization, navigation, perception) as an independent module validated only in isolation, without adequate integration testing of the subsystems working together under realistic conditions.
- Skipping simulation-based validation and moving directly to physical hardware testing, incurring avoidable hardware risk and slower iteration cycles for bugs that simulation could have caught more cheaply.
- Underestimating sensor fusion and localization tuning effort — a common source of capstone project delays, since navigation stack performance is highly sensitive to the quality of the underlying pose estimate it depends on.
- Neglecting mission-layer failure handling (what happens when navigation fails, when a task step times out), resulting in a system that works in the happy-path demonstration but breaks ungracefully under any deviation.

**Related Topics**

- Nav2 Costmap Architecture and Configuration
- `robot_localization` and Sensor Fusion
- Extending Nav2 With Custom Plugins
- Behavior Trees Beyond Navigation
- Integrating Machine Learning With ROS2
- Docker Containerization for ROS2
- CI/CD Pipelines for Robotics Software
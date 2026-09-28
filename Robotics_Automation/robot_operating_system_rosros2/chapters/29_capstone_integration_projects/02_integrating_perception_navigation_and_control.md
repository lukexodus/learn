## Integrating Perception, Navigation, and Control


### Overview

Perception, navigation, and control are typically developed and understood as separate subsystems, but a working autonomous robot depends on how well they are integrated: how perception output is formatted and timed for navigation consumption, how navigation's planned trajectories are handed to low-level control, and how failures or uncertainty in one layer propagate to (or are absorbed by) the others. This item focuses specifically on the integration boundaries and data contracts between these three subsystems, rather than treating each in isolation.

### The Three-Layer Pipeline

```mermaid
flowchart LR
    A[Perception Layer] -->|Detections, Costmap Updates, Semantic Info| B[Navigation Layer]
    B -->|Velocity/Trajectory Commands| C[Control Layer]
    C -->|Actuator Commands| D[Hardware]
    D -->|Sensor Feedback| A
    C -.->|State Feedback| B
```

- **Perception**: Converts raw sensor data into actionable information — obstacle locations, object classifications, free space, semantic labels — that downstream layers can consume without needing to interpret raw sensor streams themselves.
- **Navigation**: Consumes perception output (directly or via a costmap) plus localization to plan and execute paths/trajectories toward a goal, producing velocity or trajectory commands.
- **Control**: Executes navigation's commands at the actuator level, translating velocity/trajectory targets into motor commands while respecting the robot's physical dynamics and constraints (via `ros2_control` and the specific controller plugin in use).

### Perception-to-Navigation Integration

The primary integration point between perception and navigation in a standard Nav2-based system is the costmap: perception output is translated into costmap layer updates rather than navigation directly consuming raw detections.

```mermaid
flowchart TD
    A[LiDAR Scan] --> B[Obstacle Layer<br/>Direct Costmap Update]
    C[Camera + ML Detection Node] --> D[Custom Costmap Layer<br/>Semantic Obstacle Marking]
    B --> E[Master Costmap]
    D --> E
    E --> F[Global/Local Planner]
```

- **Direct sensor-to-costmap paths**: Standard Nav2 obstacle and inflation layers consume LiDAR/point cloud data directly, requiring no custom perception node for basic geometric obstacle avoidance.
- **ML-perception-to-costmap paths**: When perception involves classification or semantic understanding (distinguishing a person from a static obstacle, identifying a hazard type requiring different clearance), a custom costmap layer (following the Nav2 plugin extensibility pattern) translates ML inference output into costmap contributions, rather than the planner consuming raw detection messages directly.
- **Timing and staleness handling**: Perception updates arrive asynchronously relative to the navigation stack's planning cycle; costmap layers must handle stale or missing perception data gracefully (e.g., decaying obstacle confidence over time, or falling back to conservative behavior) rather than assuming perfectly synchronized updates.

### Coordinate Frame and Timing Alignment

A frequent source of subtle integration bugs is the transform (`tf2`) and timestamp alignment between perception, navigation, and control:

- Perception output must be correctly transformed into the navigation stack's reference frame (`map` or `odom`) before use — perception messages should carry accurate frame IDs and timestamps so `tf2` can perform the necessary transform at the time the data is actually used, not just at the time it was produced.
- Latency between sensor capture and perception output availability (covered generally under latency optimization) directly affects how "fresh" the obstacle information navigation is planning against; for fast-moving robots or dynamic obstacles, this latency budget is a first-class integration design parameter, not an afterthought.
- Control loop timing must be consistent with the rate at which navigation produces velocity commands — a control loop running significantly faster than navigation's command rate should implement appropriate interpolation or hold-last-command behavior rather than assuming a new command every control cycle.

```mermaid
flowchart LR
    A[Sensor Capture t=0] --> B[Perception Processing]
    B -->|t=0+latency| C[Costmap Update]
    C --> D[Planning Cycle]
    D -->|Velocity Command| E[Control Loop]
    E -->|Higher Rate| F[Actuator Command]
```

### Navigation-to-Control Integration

Nav2's controller server produces velocity commands (`geometry_msgs/msg/Twist` or `TwistStamped`) published to `cmd_vel`, which the robot's low-level control stack (typically `ros2_control`-based) consumes and translates to actuator commands:

```yaml
controller_server:
  ros__parameters:
    controller_plugins: ["FollowPath"]
    FollowPath:
      plugin: "nav2_regulated_pure_pursuit_controller::RegulatedPurePursuitController"
      max_linear_accel: 2.5
      max_angular_accel: 3.2
```

- **Kinematic and dynamic constraint alignment**: The navigation controller's configured velocity/acceleration limits must match the robot's actual physical capabilities (as reflected in `ros2_control` hardware interface configuration); a mismatch here produces commands the control layer cannot faithfully execute, leading to tracking error not attributable to either layer's internal logic being wrong in isolation.
- **Command smoothing and rate limiting**: Some integration architectures insert a velocity smoother node between navigation's raw output and the control layer, bounding jerk/acceleration beyond what the navigation controller itself enforces — a common pattern for robots with actuators sensitive to abrupt command changes.
- **Feedback path for replanning**: Control-layer state (actual achieved velocity, detected wheel slip or stall) feeding back into navigation's state estimate closes the loop, allowing navigation to detect and replan around execution failures rather than assuming commanded velocity was always achieved.

### Failure Propagation and Handling Across Layers

```mermaid
flowchart TD
    A[Perception Failure:<br/>Sensor dropout, misdetection] --> B{Navigation Layer Response}
    B -->|Costmap goes stale| C[Conservative Fallback:<br/>Stop or Slow]
    B -->|Detected via diagnostics| D[Trigger Recovery Behavior]
    E[Navigation Failure:<br/>Planning failure, stuck] --> F{Mission/Task Layer Response}
    F --> G[Retry, Alternate Route, or Abort]
    H[Control Failure:<br/>Actuator fault, tracking error] --> I{Navigation Layer Response}
    I --> J[Halt and Report, or Replan]
```

A well-integrated system defines explicit behavior for failures at each layer boundary rather than assuming each layer always succeeds:

- **Perception failure** (sensor dropout, occlusion, misdetection): Navigation should treat stale or missing perception input conservatively (e.g., inflating uncertainty, slowing down, or halting) rather than either freezing entirely or proceeding as if the environment were fully known.
- **Navigation failure** (no valid plan found, repeated planning failures): The mission/task layer (commonly a behavior tree, per the broader behavior tree applicability beyond pure navigation) should catch this and trigger an appropriate recovery behavior or mission-level fallback rather than leaving the robot in an undefined state.
- **Control failure** (actuator fault, persistent tracking error beyond tolerance): Should be surfaced back to navigation (and ideally to a diagnostics/monitoring layer) to trigger a safe stop or replanning, rather than the control layer silently continuing to attempt an unachievable command.

### Testing the Integration Boundaries

Because failures often occur at the interfaces between layers rather than within any single layer's internal logic, integration-focused testing is particularly valuable:

- **`launch_testing`-based integration tests**: Bringing up perception, navigation, and control nodes together (in simulation) and asserting on end-to-end behavior (does a detected obstacle actually cause the robot to deviate its path, does a control fault actually halt navigation) rather than only unit-testing each node independently.
- **Fault injection testing**: Deliberately degrading or delaying perception output, or injecting simulated actuator faults, to validate that the defined failure-handling behavior at each boundary actually triggers as designed, rather than only ever testing the happy path.
- **Timing/latency validation under realistic load**: Measuring actual end-to-end latency (sensor to actuator command) under the combined computational load of all three subsystems running simultaneously, since per-subsystem latency benchmarks in isolation may not reflect contention when all layers compete for the same compute resources.

### Common Pitfalls

- Assuming perception, navigation, and control each work correctly in isolation guarantees correct end-to-end system behavior, without explicit integration testing of the data handoffs and timing between them.
- Mismatched kinematic/dynamic limits between the navigation controller's configuration and the actual robot capabilities exposed through `ros2_control`, producing commands the physical robot cannot track accurately.
- No defined behavior for perception staleness or dropout, leading to navigation either freezing indefinitely or, worse, planning against outdated obstacle information as if it were current.
- Underestimating combined resource contention when perception (potentially GPU/CPU-intensive ML inference), navigation planning, and control loops all run concurrently on the same compute platform, causing latency or timing issues that don't appear when each subsystem is benchmarked separately.
- Treating `cmd_vel` publication as a reliable, guaranteed-delivered command channel without considering what the control layer should do if commands stop arriving (a timeout/failsafe behavior, similar in spirit to the setpoint timeout concerns in aerial robotics integration).

**Related Topics**

- Extending Nav2 With Custom Plugins
- `ros2_control` and Hardware Abstraction
- Integrating Machine Learning With ROS2
- Latency and Throughput Optimization
- Behavior Trees Beyond Navigation
- Designing an Autonomous Mobile Robot
- `launch_testing` and Integration Testing Patterns
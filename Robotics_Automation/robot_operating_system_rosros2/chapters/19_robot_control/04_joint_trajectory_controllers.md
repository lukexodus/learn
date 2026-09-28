## Joint Trajectory Controllers

### Overview

The `joint_trajectory_controller` is the standard `ros2_control` controller for executing time-parameterized, multi-joint trajectories — the primary mechanism by which planned motion (e.g. from MoveIt 2) is converted into actual actuator commands. It accepts a full trajectory specification (positions, velocities, accelerations at timestamped waypoints) and interpolates between them at the control loop's update rate.

### Key Points

- Accepts trajectories via both a `FollowJointTrajectory` action interface (used by MoveIt execution) and a direct topic subscription (`~/joint_trajectory`) for simpler open-loop use.
- Interpolates between waypoints using configurable interpolation methods, most commonly cubic spline interpolation using position, velocity, and (optionally) acceleration at each waypoint.
- Supports multiple command interface types (`position`, `velocity`, `effort`, or combinations), determined by the underlying hardware's exposed command interfaces.
- Enforces configurable tolerances during execution and at goal completion, aborting the action goal if tracking error exceeds specified thresholds.

### Interfaces

```mermaid
flowchart TD
    A[MoveIt Execution Manager] -->|FollowJointTrajectory action| B[joint_trajectory_controller]
    C[Manual/Script Client] -->|~/joint_trajectory topic| B
    B -->|interpolated per-cycle setpoints| D[Command Interfaces: position/velocity/effort]
    E[State Interfaces] -->|current position/velocity| B
    B -->|~/state topic| F[Trajectory execution monitoring]
```

### Action Interface

The primary integration point with MoveIt 2's Trajectory Execution Manager is the `control_msgs/action/FollowJointTrajectory` action:

```python
from control_msgs.action import FollowJointTrajectory
from trajectory_msgs.msg import JointTrajectoryPoint

goal = FollowJointTrajectory.Goal()
goal.trajectory.joint_names = ["joint1", "joint2", "joint3"]

point = JointTrajectoryPoint()
point.positions = [0.5, -0.3, 0.8]
point.velocities = [0.0, 0.0, 0.0]
point.time_from_start.sec = 2

goal.trajectory.points.append(point)

action_client.send_goal_async(goal)
```

The action provides feedback during execution and a result indicating success, tolerance violation, or other failure conditions — allowing calling code (or MoveIt's execution monitor) to detect and react to execution problems in real time.

### Direct Topic Interface

For simpler use cases bypassing the action's feedback/monitoring overhead, trajectories can be published directly:

```python
from trajectory_msgs.msg import JointTrajectory, JointTrajectoryPoint

msg = JointTrajectory()
msg.joint_names = ["joint1", "joint2", "joint3"]

point = JointTrajectoryPoint()
point.positions = [0.0, 0.5, -0.5]
point.time_from_start.sec = 3

msg.points.append(point)
publisher.publish(msg)
```

### Configuration Parameters

```yaml
arm_controller:
  ros__parameters:
    joints:
      - joint1
      - joint2
      - joint3
    command_interfaces:
      - position
    state_interfaces:
      - position
      - velocity
    interpolation_method: splines
    allow_partial_joints_goal: false
    open_loop_control: false

    constraints:
      stopped_velocity_tolerance: 0.01
      goal_time: 0.5
      joint1:
        trajectory: 0.05
        goal: 0.02
      joint2:
        trajectory: 0.05
        goal: 0.02

    gains:
      joint1: {p: 100.0, i: 0.01, d: 10.0}
```

| Parameter | Purpose |
| --- | --- |
| `command_interfaces` | Which interface type(s) the controller writes (position/velocity/effort) |
| `interpolation_method` | `splines` (cubic, using velocity continuity) or `none` (linear/step interpolation) |
| `open_loop_control` | If true, ignores measured state feedback and blindly follows the commanded trajectory (useful for hardware without reliable position feedback) |
| `allow_partial_joints_goal` | Whether a goal specifying only a subset of the controller's joints is accepted |
| `constraints.trajectory` | Per-joint maximum allowed tracking error *during* trajectory execution before aborting |
| `constraints.goal` | Per-joint maximum allowed error *at trajectory completion* to consider the goal successfully reached |
| `constraints.goal_time` | Maximum allowed time overrun past the trajectory's final `time_from_start` before goal failure |
| `gains` | PID gains, used only when the underlying command interface requires closed-loop computation (e.g. effort-controlled joints tracking a position trajectory) |

### Interpolation Behavior

```mermaid
flowchart LR
    A[Waypoint 1: pos, vel, t=0] --> C[Cubic Spline Segment]
    B[Waypoint 2: pos, vel, t=2s] --> C
    C --> D[Per-cycle interpolated setpoint at update_rate]
```

With `interpolation_method: splines`, the controller fits cubic (or higher-order, if acceleration is specified) splines between consecutive waypoints, ensuring smooth velocity continuity through the trajectory rather than instantaneous velocity jumps at waypoint boundaries. If only positions are specified without velocities, the controller typically assumes zero velocity at each waypoint, which can produce a "stop-start" motion profile.

### Command Interface Modes

The controller adapts its internal computation based on which command interfaces are exposed by the hardware:

| Command Interface | Controller Behavior |
| --- | --- |
| `position` | Directly writes interpolated position setpoints; assumes hardware or a lower-level loop handles position tracking |
| `velocity` | Writes interpolated velocity setpoints derived from the trajectory's velocity profile |
| `effort` | Computes torque commands via internal PID (using `gains` parameters) to track the interpolated position/velocity trajectory in closed loop |

Effort-interface mode is the most computationally involved, since the controller itself must perform closed-loop tracking rather than relying on hardware-level control.

### Goal Tolerance Enforcement

During execution, if actual joint position deviates from the interpolated trajectory setpoint by more than the configured `trajectory` tolerance for that joint, the action goal is aborted immediately rather than continuing to drift. At trajectory completion, the tighter `goal` tolerance determines whether the final position is considered acceptably close to succeed the action.

```mermaid
flowchart TD
    A[Executing Trajectory] --> B{Tracking error > constraints.trajectory?}
    B -->|Yes| C[Abort goal - PATH_TOLERANCE_VIOLATED]
    B -->|No| D{Trajectory time complete?}
    D -->|Yes| E{Final error > constraints.goal?}
    E -->|Yes| F[Abort goal - GOAL_TOLERANCE_VIOLATED]
    E -->|No| G[Succeed goal]
    D -->|No| A
```

### Integration with MoveIt 2

MoveIt's `moveit_simple_controller_manager` (or the newer `moveit_ros_control_interface`) is configured to recognize `joint_trajectory_controller` instances via `moveit_controllers.yaml`, mapping planning group joints to the corresponding controller's action namespace:

```yaml
controller_names:
  - arm_controller

arm_controller:
  action_ns: follow_joint_trajectory
  type: FollowJointTrajectory
  default: true
  joints:
    - joint1
    - joint2
    - joint3
```

When MoveIt's Trajectory Execution Manager dispatches a planned trajectory, it sends it as a `FollowJointTrajectory` goal to this controller, then monitors the resulting feedback/result to determine execution success — surfacing tolerance violations back through MoveIt's own execution status reporting.

### Common Issues

- **Goal aborted with `PATH_TOLERANCE_VIOLATED`**: actual tracking lags the commanded trajectory beyond the configured `trajectory` tolerance — check for insufficient actuator torque/speed, overly aggressive trajectory time parameterization, or overly tight tolerance values.
- **Jerky motion between waypoints**: waypoints specified with positions only (no velocities) force zero-velocity interpolation boundaries; supplying velocity values at intermediate waypoints (as produced by proper time parameterization) yields smoother motion.
- **Goal succeeds immediately with no motion**: `allow_partial_joints_goal` misconfiguration or a trajectory containing only the current position as its sole waypoint.
- **Effort-mode tracking is unstable/oscillating**: PID `gains` require tuning specific to the joint's dynamics; default or copied gains from a different joint/robot rarely transfer directly.

**Related Topics**

- Controller Manager and Controller Types for lifecycle and interface claiming context
- MoveIt 2 Architecture and Trajectory Execution Manager integration
- Motion Planning Pipelines and time parameterization producing velocity-annotated waypoints
- Hardware Interfaces and Components defining available command interface types
- PID tuning for effort-interface trajectory tracking
## Trajectory Execution Interfaces


A trajectory execution interface is the boundary between planning software that produces a time-parameterized motion and the control software and hardware that realize it. It defines how a trajectory is represented, transmitted, validated, sampled, tracked, monitored, interrupted and reported back. In ROS 2 systems this boundary is built mostly from `trajectory_msgs`, the `control_msgs/FollowJointTrajectory` action, the `ros2_control` framework and MoveIt's trajectory execution manager. In industrial cells it also includes vendor protocols such as UR's external control interface, KUKA RSI and ABB EGM. This reference covers trajectory representation, message and action contracts, controller internals, MoveIt execution, streaming versus buffered execution, vendor driver patterns, timing, safety monitoring, failure handling and engineering practice.

**Key Points**

- A planner outputs a **path** (geometry). Time parameterization turns it into a **trajectory**, and the execution interface carries that trajectory to a controller that interpolates between waypoints at the control rate.
- Two broad execution models exist: **buffered** (download a whole trajectory, the controller samples it) and **streaming** (send small setpoints continuously at a fixed rate). They differ in latency, reactivity and failure behavior.
- The standard ROS interface for buffered execution is the `FollowJointTrajectory` action. It provides goal acceptance, feedback, result codes, cancellation and tolerances.
- Interpolation quality depends on which fields the waypoints carry. Positions alone give linear segments, positions plus velocities give cubic segments, and positions plus velocities plus accelerations give quintic segments.
- Execution is never "fire and forget". Validate before sending, monitor during execution, and verify the goal state afterwards.
- Names, parameters and defaults vary between ROS 2 distributions and vendor firmware, so verify against the versions you pin.

---

### Problem Formulation

A planned **path** is a map $\sigma:[0,1]\to\mathcal{C}$ from a path parameter to joint space. A **trajectory** adds a timing law $s(t)$, giving

$$q(t) = \sigma\bigl(s(t)\bigr), \qquad t \in [0, T]$$

subject to kinematic limits for every joint $j$:

$$\lvert \dot q_j(t) \rvert \le v_j^{max}, \qquad \lvert \ddot q_j(t) \rvert \le a_j^{max}, \qquad \lvert \dddot q_j(t) \rvert \le j_j^{max}$$

The execution interface receives a finite set of **waypoints** $\{(t_k, q_k, \dot q_k, \ddot q_k)\}_{k=0}^{N}$, not the continuous function. The controller reconstructs $q(t)$ between waypoints by interpolation and drives the actuators so that the measured state $q_{act}(t)$ follows the desired state $q_{des}(t)$. The tracking error is

$$e_j(t) = q_{des,j}(t) - q_{act,j}(t)$$

An execution is judged successful when, within a time budget, the final error and the residual velocity are inside tolerances:

$$\lvert e_j(T + t_{grace}) \rvert \le \epsilon_j^{goal}, \qquad \lvert \dot q_{act,j} \rvert \le \epsilon^{stop}$$

During execution, a path tolerance bounds the error at every instant:

$$\lvert e_j(t) \rvert \le \epsilon_j^{path} \quad \forall\, t \in [0, T]$$

The end-to-end latency from a command being produced to the actuator responding is the sum of its stages:

$$L = L_{serialize} + L_{transport} + L_{controller} + L_{bus} + L_{drive}$$

Streaming interfaces must keep $L$ small and bounded, and buffered interfaces mostly need $L$ to be predictable at the start of motion.

---

### Interface Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Trajectory Execution Stack (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Trajectory Execution Stack (svg_diagram)</text>
<rect x="20" y="45" width="140" height="80" rx="8" fill="#e8f0fe" stroke="#3b6fd4" />
<text x="90" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Planner</text>
<text x="90" y="92" text-anchor="middle" fill="#111111">Path + timing</text>
<text x="90" y="110" text-anchor="middle" fill="#111111">RobotTrajectory</text>
<rect x="190" y="45" width="150" height="80" rx="8" fill="#e6f4ea" stroke="#2e8b57" />
<text x="265" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Execution Manager</text>
<text x="265" y="92" text-anchor="middle" fill="#111111">Validate, select</text>
<text x="265" y="110" text-anchor="middle" fill="#111111">controller, monitor</text>
<rect x="370" y="45" width="150" height="80" rx="8" fill="#fff4e0" stroke="#d98a00" />
<text x="445" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Controller</text>
<text x="445" y="92" text-anchor="middle" fill="#111111">Interpolate, track,</text>
<text x="445" y="110" text-anchor="middle" fill="#111111">tolerance checks</text>
<rect x="550" y="45" width="120" height="80" rx="8" fill="#f3e8fd" stroke="#8a4fd0" />
<text x="610" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Hardware</text>
<text x="610" y="92" text-anchor="middle" fill="#111111">Interface</text>
<text x="610" y="110" text-anchor="middle" fill="#111111">read / write</text>
<rect x="700" y="45" width="100" height="80" rx="8" fill="#fde8e8" stroke="#c94a4a" />
<text x="750" y="72" text-anchor="middle" font-weight="bold" fill="#111111">Drives</text>
<text x="750" y="92" text-anchor="middle" fill="#111111">Joints,</text>
<text x="750" y="110" text-anchor="middle" fill="#111111">sensors</text>
<line x1="160" y1="85" x2="188" y2="85" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="340" y1="85" x2="368" y2="85" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="520" y1="85" x2="548" y2="85" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="670" y1="85" x2="698" y2="85" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />

<text x="174" y="150" text-anchor="middle" fill="`#111111`">ExecuteTrajectory</text>

<text x="174" y="166" text-anchor="middle" fill="`#111111`">action</text>

<text x="354" y="150" text-anchor="middle" fill="`#111111`">FollowJointTrajectory</text>

<text x="354" y="166" text-anchor="middle" fill="`#111111`">action or topic</text>

<text x="534" y="150" text-anchor="middle" fill="`#111111`">Command and</text>

<text x="534" y="166" text-anchor="middle" fill="`#111111`">state interfaces</text>

<text x="684" y="150" text-anchor="middle" fill="`#111111`">Bus / protocol</text>

<rect x="20" y="200" width="780" height="180" rx="8" fill="#eeeeee" stroke="#777777" />
<text x="410" y="224" text-anchor="middle" font-weight="bold" fill="#111111">Interface Contracts at Each Boundary</text>
<text x="40" y="250" fill="#111111">Planner to manager: trajectory, start state, allowed tolerances</text>
<text x="40" y="274" fill="#111111">Manager to controller: goal, path and goal tolerances, preempt and cancel semantics</text>
<text x="40" y="298" fill="#111111">Controller to hardware: per-cycle position, velocity or effort command; measured state</text>
<text x="40" y="322" fill="#111111">Hardware to drive: fieldbus (EtherCAT, CAN) or vendor protocol (UDP, TCP, RTDE)</text>
<text x="40" y="346" fill="#111111">Feedback path: joint state, tracking error, result code, execution status</text>
<text x="40" y="370" fill="#111111">Every boundary needs timeouts, error codes and a defined behavior on disconnect</text>
</svg>

---

### Trajectory Representations

#### ROS Message Types

| Message / Action | Package | Role |
| --- | --- | --- |
| `JointTrajectory` | `trajectory_msgs` | Joint names plus an ordered list of points |
| `JointTrajectoryPoint` | `trajectory_msgs` | `positions`, `velocities`, `accelerations`, `effort`, `time_from_start` |
| `MultiDOFJointTrajectory` | `trajectory_msgs` | Transforms and twists for floating or planar joints (mobile base, virtual joints) |
| `RobotTrajectory` | `moveit_msgs` | Wraps a joint trajectory and a multi-DOF trajectory |
| `FollowJointTrajectory` | `control_msgs` | Action interface for executing a trajectory with tolerances and feedback |
| `ExecuteTrajectory` | `moveit_msgs` | MoveIt action that executes a `RobotTrajectory` through its execution manager |
| `JointTolerance` | `control_msgs` | Per-joint position, velocity and acceleration tolerance |

Key semantics of `JointTrajectory`:

- `joint_names` fixes the order of every array in each point. A point's arrays, if present, must have the same length as `joint_names`.
- `header.stamp` of zero conventionally means "start now". A non-zero stamp schedules the start time in the controller's clock, so clock disagreement between hosts shifts the motion.
- `time_from_start` is relative to the trajectory start and must be strictly increasing across points.
- Empty `velocities` and `accelerations` arrays mean "not specified", and the controller's interpolation order depends on that.

#### Interpolation Between Waypoints

For a segment of duration $T = t_{k+1} - t_k$ with $h = q_{k+1} - q_k$, the controller evaluates a polynomial in local time $\tau \in [0,T]$.

**Linear** (positions only):

$$q(\tau) = q_k + \frac{h}{T}\,\tau$$

Velocity is discontinuous at every waypoint.

**Cubic Hermite** (positions and velocities):

$$q(\tau) = a_0 + a_1\tau + a_2\tau^2 + a_3\tau^3$$



$$a_0 = q_k,\quad a_1 = v_k,\quad a_2 = \frac{3h - (2v_k + v_{k+1})T}{T^2},\quad a_3 = \frac{-2h + (v_k + v_{k+1})T}{T^3}$$

Position and velocity are continuous, and acceleration is not.

**Quintic** (positions, velocities and accelerations):

$$q(\tau) = \sum_{i=0}^{5} a_i \tau^i$$



$$a_0 = q_k,\quad a_1 = v_k,\quad a_2 = \tfrac{1}{2}\alpha_k$$



$$a_3 = \frac{20h - (8v_{k+1} + 12v_k)T - (3\alpha_k - \alpha_{k+1})T^2}{2T^3}$$



$$a_4 = \frac{-30h + (14v_{k+1} + 16v_k)T + (3\alpha_k - 2\alpha_{k+1})T^2}{2T^4}$$



$$a_5 = \frac{12h - 6(v_{k+1} + v_k)T - (\alpha_k - \alpha_{k+1})T^2}{2T^5}$$

Here $\alpha_k$ denotes the acceleration at waypoint $k$. Position, velocity and acceleration are continuous, which keeps jerk finite and reduces excitation of structural resonances.

The consequence for interface design is that **what the planner includes in each point decides what the controller can reproduce**. A path with positions only and sparse waypoints will be tracked with velocity kinks. A time-parameterization stage that emits velocities and accelerations (for example, a time-optimal or jerk-limited method) gives the controller enough information for smooth interpolation. Which interpolation order a given controller selects automatically, and how it behaves with partially specified points, is controller- and version-specific.

**Example**

A self-contained sampler that implements the quintic formulas, useful for unit-testing a controller or a trajectory validator:

```python
import numpy as np

def quintic_coeffs(q0, q1, v0, v1, a0, a1, T):
    h = q1 - q0
    c0 = q0
    c1 = v0
    c2 = 0.5 * a0
    c3 = (20*h - (8*v1 + 12*v0)*T - (3*a0 - a1)*T**2) / (2*T**3)
    c4 = (-30*h + (14*v1 + 16*v0)*T + (3*a0 - 2*a1)*T**2) / (2*T**4)
    c5 = (12*h - 6*(v1 + v0)*T - (a0 - a1)*T**2) / (2*T**5)
    return np.array([c0, c1, c2, c3, c4, c5])

def sample(coeffs, tau):
    p = np.polynomial.polynomial.polyval(tau, coeffs)
    v = np.polynomial.polynomial.polyval(tau, np.polynomial.polynomial.polyder(coeffs))
    a = np.polynomial.polynomial.polyval(tau, np.polynomial.polynomial.polyder(coeffs, 2))
    return p, v, a

c = quintic_coeffs(q0=0.0, q1=1.0, v0=0.0, v1=0.0, a0=0.0, a1=0.0, T=2.0)
for tau in (0.0, 1.0, 2.0):
    p, v, a = sample(c, tau)
    print(f"tau={tau:.1f}  q={p:.4f}  dq={v:.4f}  ddq={a:.4f}")
```

**Output**

```text
tau=0.0  q=0.0000  dq=0.0000  ddq=0.0000
tau=1.0  q=0.5000  dq=0.9375  ddq=0.0000
tau=2.0  q=1.0000  dq=0.0000  ddq=0.0000
```

The midpoint velocity of 0.9375 equals $1.875\,h/T$, the known peak of a rest-to-rest minimum-jerk profile.

---

### The `FollowJointTrajectory` Action

The ROS 2 action `control_msgs/action/FollowJointTrajectory` is the de facto contract between a trajectory producer and a joint trajectory controller.

| Field group | Contents |
| --- | --- |
| Goal | `trajectory` (`JointTrajectory`), `path_tolerance`, `goal_tolerance` (lists of `JointTolerance`), `goal_time_tolerance` (`Duration`) |
| Feedback | `joint_names`, `desired`, `actual`, `error` (each a `JointTrajectoryPoint`) |
| Result | `error_code` (int32), `error_string` |

Result error codes defined by the interface:

| Code | Constant | Meaning |
| --- | --- | --- |
| 0 | `SUCCESSFUL` | Trajectory executed and goal tolerances met |
| -1 | `INVALID_GOAL` | Goal rejected as malformed |
| -2 | `INVALID_JOINTS` | Joint names do not match the controller |
| -3 | `OLD_HEADER_TIMESTAMP` | Start time is already in the past by too much |
| -4 | `PATH_TOLERANCE_VIOLATED` | Error exceeded the path tolerance during motion |
| -5 | `GOAL_TOLERANCE_VIOLATED` | Final error or velocity outside the goal tolerance |

Action semantics worth encoding in any client:

- **Acceptance** is separate from **completion**. A goal can be accepted and later aborted.
- **Cancellation** is requested by the client and acknowledged by the server. After cancellation, a controller typically holds the current position or stops by its own rule, so a client should not assume a particular stopping distance.
- **Preemption by a new goal** is usually implemented by replacing the active trajectory, with the controller splicing from its current desired state. Whether the new trajectory must start from that state is controller-dependent.
- **Tolerance semantics**: a tolerance value of 0 conventionally means "use the controller default", and a negative value means "do not check" [Inference, based on typical controller conventions; confirm with your controller's documentation].

**Example**

A `rclpy` client that sends a trajectory, streams feedback and checks the result code:

```python
import rclpy
from rclpy.action import ActionClient
from rclpy.node import Node
from builtin_interfaces.msg import Duration
from control_msgs.action import FollowJointTrajectory
from control_msgs.msg import JointTolerance
from trajectory_msgs.msg import JointTrajectory, JointTrajectoryPoint


def to_duration(seconds: float) -> Duration:
    sec = int(seconds)
    return Duration(sec=sec, nanosec=int((seconds - sec) * 1e9))


class TrajectoryClient(Node):
    def __init__(self, action_name: str):
        super().__init__("trajectory_client")
        self._client = ActionClient(self, FollowJointTrajectory, action_name)

    def execute(self, joint_names, waypoints, times, goal_tol=0.01):
        if not self._client.wait_for_server(timeout_sec=5.0):
            raise RuntimeError("action server unavailable")

        traj = JointTrajectory()
        traj.joint_names = list(joint_names)
        for q, t in zip(waypoints, times):
            pt = JointTrajectoryPoint()
            pt.positions = list(q)
            pt.velocities = [0.0] * len(q)          # explicit zeros: rest at each point
            pt.time_from_start = to_duration(t)
            traj.points.append(pt)

        goal = FollowJointTrajectory.Goal()
        goal.trajectory = traj
        goal.goal_tolerance = [
            JointTolerance(name=n, position=goal_tol, velocity=0.05)
            for n in joint_names
        ]
        goal.goal_time_tolerance = to_duration(1.0)

        send_future = self._client.send_goal_async(goal, feedback_callback=self._on_feedback)
        rclpy.spin_until_future_complete(self, send_future)
        handle = send_future.result()
        if not handle.accepted:
            raise RuntimeError("goal rejected")

        result_future = handle.get_result_async()
        rclpy.spin_until_future_complete(self, result_future)
        result = result_future.result().result
        if result.error_code != FollowJointTrajectory.Result.SUCCESSFUL:
            raise RuntimeError(f"execution failed: {result.error_code} {result.error_string}")

    def _on_feedback(self, msg):
        err = msg.feedback.error.positions
        self.get_logger().info(f"max abs error: {max(abs(e) for e in err):.4f}")


def main():
    rclpy.init()
    node = TrajectoryClient("/joint_trajectory_controller/follow_joint_trajectory")
    try:
        node.execute(
            joint_names=["joint1", "joint2", "joint3"],
            waypoints=[[0.0, 0.0, 0.0], [0.5, -0.3, 0.2], [0.0, 0.0, 0.0]],
            times=[2.0, 4.0, 6.0],
        )
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Output**

```text
[INFO] [trajectory_client]: max abs error: 0.0012
[INFO] [trajectory_client]: max abs error: 0.0031
...
```

The numbers depend on controller gains and the robot or simulator in use.

For quick manual testing, the same controller also accepts trajectories on a topic. This path has no feedback or result, so it is better suited to experiments than to applications:

```bash
ros2 topic pub --once /joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory \
  "{joint_names: [joint1, joint2, joint3], points: [{positions: [0.2, 0.1, 0.0], time_from_start: {sec: 3}}]}"
```

---

### ROS 2 Control Execution Path

`ros2_control` is the ROS 2 framework that separates controllers from hardware. Its `controller_manager` runs a periodic **update loop**, and controllers and hardware exchange data through named **command interfaces** and **state interfaces** (for example `joint1/position`, `joint1/velocity`).

```mermaid
sequenceDiagram
    participant C as Client (MoveIt / app)
    participant A as Action Server (controller)
    participant CM as controller_manager loop
    participant JTC as JointTrajectoryController
    participant HW as Hardware Interface
    participant D as Drives

    C->>A: send_goal(FollowJointTrajectory)
    A->>JTC: validate joints, start time, tolerances
    JTC-->>C: goal accepted
    loop every control cycle
        CM->>HW: read() joint states
        HW->>D: fetch measured state
        CM->>JTC: update(time, period)
        JTC->>JTC: sample trajectory, compute command, check tolerances
        CM->>HW: write() commands
        HW->>D: send setpoints
        JTC-->>C: feedback (desired, actual, error)
    end
    JTC-->>C: result (error_code)
```

#### Controller Manager Cycle

Each cycle follows the order **read, update, write**. The cycle runs on a real-time-capable thread when the system is configured for it, and the update rate is a configuration value of the controller manager.

| Phase | Work performed |
| --- | --- |
| `read()` | Hardware interface fills state interfaces from the device |
| `update()` | Each active controller reads state interfaces, computes commands, writes command interfaces |
| `write()` | Hardware interface sends command interfaces to the device |

#### `JointTrajectoryController` Configuration

**Example**

```yaml
controller_manager:
  ros__parameters:
    update_rate: 500   # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    joint_trajectory_controller:
      type: joint_trajectory_controller/JointTrajectoryController

joint_trajectory_controller:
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
    state_publish_rate: 50.0
    action_monitor_rate: 20.0
    allow_partial_joints_goal: false
    constraints:
      stopped_velocity_tolerance: 0.01
      goal_time: 0.5
      joint1:
        trajectory: 0.10    # path tolerance (rad)
        goal: 0.02          # goal tolerance (rad)
      joint2:
        trajectory: 0.10
        goal: 0.02
      joint3:
        trajectory: 0.10
        goal: 0.02
```

Parameter names and availability differ between distributions. For instance, options for open-loop control, handling of non-zero end velocity, and the way interpolation is selected have changed over time. Copy the structure from the documentation and the default configuration of the distribution you target.

| Parameter group | Effect |
| --- | --- |
| `command_interfaces` | What the controller writes: `position`, `velocity`, `acceleration` or `effort`. Must be offered by the hardware interface |
| `state_interfaces` | What the controller reads for tracking error and feedback |
| `constraints.<joint>.trajectory` | Path tolerance for that joint |
| `constraints.<joint>.goal` | Goal tolerance for that joint |
| `constraints.goal_time` | Extra time allowed after the nominal end for the goal tolerance to be met |
| `constraints.stopped_velocity_tolerance` | Maximum residual velocity to count as stopped |
| `allow_partial_joints_goal` | Whether a goal that names only a subset of the controller's joints is accepted |

A goal's own tolerances, when supplied, override the controller's configured constraints [Inference; confirm with your controller version].

#### Hardware Interface Skeleton

A hardware interface binds the controller's interfaces to a real or simulated device. The class below shows the structure only. Method signatures, the way the hardware description is passed to `on_init`, and lifecycle details differ across distributions [Unverified against any specific release].

```cpp
#include <hardware_interface/system_interface.hpp>
#include <hardware_interface/types/hardware_interface_type_values.hpp>
#include <rclcpp_lifecycle/state.hpp>

class MyArmHardware : public hardware_interface::SystemInterface
{
public:
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override;

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;

  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override;
  hardware_interface::return_type write(const rclcpp::Time &, const rclcpp::Duration &) override;

private:
  std::vector<double> pos_state_, vel_state_, pos_cmd_;
  // device handle (socket, fieldbus master, vendor SDK) lives here
};
```

Design rules for `read` and `write`:

- Do not allocate memory, take blocking locks or perform blocking I/O with unbounded latency inside the cycle.
- On a communication error, return an error from `read` or `write` so the framework can deactivate the component, and avoid silently re-sending stale commands.
- On `on_activate`, initialize the command interface to the **measured** state, so the first command after activation does not cause a jump.
- Apply device-side limits as a final guard, independent of the controller's limits.

---

### MoveIt Trajectory Execution

MoveIt separates planning from execution. A planned `RobotTrajectory` is handed to the **trajectory execution manager**, which selects controllers, sends the trajectory, and monitors completion.

| Component | Role |
| --- | --- |
| `MoveGroupInterface::execute` / `asyncExecute` | Client API that triggers execution of a plan |
| `ExecuteTrajectory` action (`move_group`) | Server-side entry point for execution |
| `TrajectoryExecutionManager` | Splits trajectories across controllers, validates, sends, monitors |
| Controller manager plugin | Adapter to the robot's controllers (`MoveItSimpleControllerManager`, or a `ros2_control`-aware manager) |
| Controller handle | Per-controller object (for example a `FollowJointTrajectory` client) |

**Example**

Controller mapping in `moveit_controllers.yaml`:

```yaml
moveit_controller_manager: moveit_simple_controller_manager/MoveItSimpleControllerManager

moveit_simple_controller_manager:
  controller_names:
    - arm_controller

  arm_controller:
    type: FollowJointTrajectory
    action_ns: follow_joint_trajectory
    default: true
    joints:
      - joint1
      - joint2
      - joint3
```

Execution monitoring parameters (names used by recent MoveIt 2 releases, subject to change):

| Parameter | Meaning |
| --- | --- |
| `trajectory_execution.allowed_execution_duration_scaling` | Multiplier on the expected duration before execution is considered timed out |
| `trajectory_execution.allowed_goal_duration_margin` | Extra seconds added to the timeout |
| `trajectory_execution.allowed_start_tolerance` | Maximum deviation between the trajectory's first point and the current state before execution is refused |
| `trajectory_execution.execution_duration_monitoring` | Enables or disables the duration check |

The timeout rule is

$$T_{allowed} = s_{dur}\,T_{expected} + m_{goal}$$

with $s_{dur}$ the duration scaling and $m_{goal}$ the goal margin. Typical defaults are a scaling slightly above 1 and a margin of a fraction of a second, though defaults depend on the release.

The **start tolerance** check matters in practice. If the robot has drifted from the state the planner assumed (a late command, an external push, a stale joint state), executing the trajectory would produce a step at the beginning. Refusing to execute and re-planning from the current state is the safe response.

**Example**

Execution from the C++ client API:

```cpp
moveit::planning_interface::MoveGroupInterface group(node, "arm");
moveit::planning_interface::MoveGroupInterface::Plan plan;

if (group.plan(plan) == moveit::core::MoveItErrorCode::SUCCESS) {
  auto code = group.execute(plan);            // blocks until completion
  if (code != moveit::core::MoveItErrorCode::SUCCESS) {
    RCLCPP_ERROR(node->get_logger(), "Execution failed: %d", code.val);
  }
}

// Non-blocking variant: start, then stop on demand
group.asyncExecute(plan);
// ... later, from another thread or callback:
group.stop();
```

`MoveIt Task Constructor` executes the stage solutions it produces through the same execution path, so controller configuration and tolerances affect multi-stage tasks as well.

---

### Buffered vs Streaming Execution

| Aspect | Buffered trajectory (action) | Streaming setpoints |
| --- | --- | --- |
| Typical interface | `FollowJointTrajectory` | `forward_command_controller`, servo output, vendor streaming protocol |
| Data sent | Entire future motion, sparse waypoints | One setpoint (or a short window) per cycle |
| Reactivity | Low until preempted | High, can change every cycle |
| Latency sensitivity | Low (only start and stop) | High, cycle jitter shows up as motion roughness |
| Feedback | Built in (goal result, tolerances) | Application must implement monitoring |
| Failure on link loss | Controller continues the buffered motion, then holds | Setpoints stop, robot must stop by watchdog |
| Typical use | Pick and place, point-to-point moves, planned paths | Teleoperation, visual servoing, jogging, force-guided motion |

#### Streaming Interfaces

- **Forward command controllers** pass a received command directly to a hardware command interface. They apply no interpolation or limiting, so the producer must supply smooth, bounded setpoints.
- **MoveIt Servo** converts a twist or joint jog command into a short stream of joint commands. It applies velocity scaling, singularity handling and collision-aware slowdown, and publishes either a `JointTrajectory` with one or a few points or a plain array of positions or velocities, depending on configuration.
- A **JointTrajectoryController** also accepts a topic interface (`~/joint_trajectory`). Publishing short trajectories at a steady rate is a common bridge between servoing and a position-controlled arm.

A streaming producer needs three safeguards:

1. **Rate discipline:** a fixed period with a jitter budget, using a timer on a real-time-friendly thread where possible.
2. **Staleness detection:** the consumer stops or holds when no new command arrives within a timeout.
3. **Limiting at the consumer:** velocity, acceleration and position clamps enforced independent of the producer.

For a controller that treats a command as valid for one period, the worst-case position error caused by a skipped update is bounded by

$$\Delta q_{max} \approx v_{max}\,\Delta t_{late}$$

where $\Delta t_{late}$ is the lateness. Sizing the staleness timeout from this relation links the allowable jitter to the tolerable error.

#### Speed Scaling

Some systems adjust execution speed at runtime (a safety controller reducing speed near a person, an operator override). A scaling-aware controller advances its internal trajectory time by a scaled step instead of real time:

$$\tau_{k+1} = \tau_k + s_k\,\Delta t, \qquad s_k \in [0,1]$$

At $s_k = 0$ the trajectory pauses and resumes from the same point, and the planned path is followed exactly at lower speed. This is different from stopping and re-planning. Universal Robots' ROS 2 driver provides a scaled variant of the joint trajectory controller for this purpose. The scaling signal is supplied by the robot controller.

---

### Industrial and Vendor Interfaces

Vendor controllers rarely accept ROS messages directly. An adapter driver translates between the ROS execution interface and the vendor protocol. The adapters differ in whether they download a trajectory or stream setpoints.

| System | Typical mechanism | Pattern |
| --- | --- | --- |
| Universal Robots | External control program on the robot connects back to the driver over a socket interface, plus RTDE for state and I/O | Driver forwards setpoints or trajectory points, supports speed scaling |
| KUKA (RSI) | Real-time sensor interface exchanging XML messages over UDP at the controller's interpolation cycle (4 ms or 12 ms, depending on configuration) | Cyclic streaming, each reply must arrive within the cycle |
| ABB (EGM) | Externally Guided Motion over UDP using protocol buffers | Cyclic streaming of position or velocity references |
| Franka (FCI) | `libfranka` real-time control loop at 1 kHz | Streaming at a fixed rate with hard timing |
| Yaskawa / Motoman (ROS-Industrial) | Trajectory download to the controller, with the controller executing it | Buffered |
| Generic fieldbus drives | EtherCAT or CAN with CiA 402 drive profiles | Cyclic position, velocity or torque setpoints |

Details such as cycle times, message formats and licensing options depend on the controller model and firmware version, so confirm them in the vendor documentation [Unverified for any specific controller].

#### CiA 402 Operating Modes

Drives that implement the CiA 402 profile expose modes that map directly onto trajectory execution strategies:

| Mode | Meaning | Execution fit |
| --- | --- | --- |
| CSP (Cyclic Synchronous Position) | Master sends a target position every cycle, the drive runs the position loop | Streaming interpolated positions from a controller |
| CSV (Cyclic Synchronous Velocity) | Master sends target velocity every cycle | Velocity streaming and servoing |
| CST (Cyclic Synchronous Torque) | Master sends target torque every cycle | Impedance, force control, and gravity compensation from the host |
| PP / PV | Profile position or velocity with drive-side profile generation | Point-to-point moves with drive-side trajectory generation |

With CSP, the host controller owns interpolation and the drive owns only the inner loops. With profile modes, the drive owns the motion profile, which reduces host-side timing demands and gives up host control over the path.

#### Program-Download vs Real-Time Streaming

```mermaid
flowchart LR
    T[Planned trajectory] --> D{Execution strategy}
    D -->|Download| P[Convert to vendor program or buffer]
    P --> R[Robot controller interpolates and executes]
    R --> S1[Status and completion events]
    D -->|Stream| X[Host interpolator at fixed rate]
    X --> U[Cyclic protocol: UDP, EtherCAT, RTDE]
    U --> R2[Robot controller applies setpoint each cycle]
    R2 --> S2[Measured state each cycle]
    S1 --> M[Execution monitor]
    S2 --> M
```

Download-style execution moves the real-time burden to the vendor controller and makes link loss harmless once motion has started. Streaming execution gives the host full authority over the motion and requires strict timing on the host and the link.

---

### Timing, Clocks and Real-Time Considerations

| Concern | Detail | Mitigation |
| --- | --- | --- |
| Clock source | A `header.stamp` is interpreted in the controller's clock, and simulation uses a simulated clock | Use stamp zero for "start now", or ensure a single time source for all nodes |
| Clock offset between hosts | A scheduled start can be late or early | Time synchronization (for example PTP) when stamps are used |
| Control-loop jitter | Variation in cycle time perturbs sampled trajectories and derived velocities | Real-time scheduling, CPU isolation, memory locking, a real-time kernel [Unverified benefit per platform] |
| Middleware latency | DDS discovery, QoS and transport settings change delivery delay | Reliable QoS for goals, best-effort with small depth for streaming, locality-aware transports |
| Large trajectory messages | Serialization time grows with point count and joint count | Downsample waypoints, rely on the controller's interpolation |
| Non-real-time producers | A planner thread must never run inside the control cycle | Hand data to the controller through a lock-free or real-time-safe buffer |
| Dropped or reordered messages | A streaming command can arrive late or twice | Sequence numbers, timestamps, and staleness checks |

Within the control cycle:

- Use pre-allocated buffers and real-time-safe publishers or buffers for data exchanged with non-real-time threads.
- Avoid exceptions, dynamic allocation, logging with allocation, and unbounded loops.
- Measure cycle time and overruns continuously, and expose them as diagnostics.

---

### Validation, Monitoring and Safety

#### Pre-Execution Validation

A trajectory should be checked before it reaches a controller, even if the planner produced it. The checks are cheap compared to the cost of a bad motion.

**Example**

```python
from dataclasses import dataclass
from typing import Sequence
import math

@dataclass
class Limits:
    pos_min: Sequence[float]
    pos_max: Sequence[float]
    vel_max: Sequence[float]
    acc_max: Sequence[float]

def validate_trajectory(joint_names, points, limits, current_q, start_tol=0.05):
    """points: list of dicts with keys t, q, v (optional), a (optional). Returns a list of problems."""
    problems = []
    n = len(joint_names)

    if not points:
        return ["empty trajectory"]

    # 1. Time must be strictly increasing and finite
    for i in range(1, len(points)):
        if not points[i]["t"] > points[i - 1]["t"]:
            problems.append(f"non-increasing time at point {i}")

    for i, p in enumerate(points):
        if len(p["q"]) != n:
            problems.append(f"point {i}: wrong joint count")
            continue
        if any(not math.isfinite(x) for x in p["q"]):
            problems.append(f"point {i}: non-finite position")
            continue

        # 2. Position limits
        for j in range(n):
            if not (limits.pos_min[j] <= p["q"][j] <= limits.pos_max[j]):
                problems.append(f"point {i}, joint {j}: position outside limits")

    # 3. Start state must match the current robot state
    for j in range(n):
        if abs(points[0]["q"][j] - current_q[j]) > start_tol:
            problems.append(f"joint {j}: start deviates from current state")

    # 4. Average velocity between waypoints must be within limits
    for i in range(1, len(points)):
        dt = points[i]["t"] - points[i - 1]["t"]
        if dt <= 0:
            continue
        for j in range(n):
            v = abs(points[i]["q"][j] - points[i - 1]["q"][j]) / dt
            if v > limits.vel_max[j]:
                problems.append(f"segment {i}, joint {j}: average velocity {v:.3f} exceeds limit")

    return problems
```

Segment-average velocity is a necessary check, not a sufficient one. A spline between two waypoints can overshoot the average, so peak velocity within a segment should be checked on the sampled interpolation, using the same interpolation order the controller will use.

Further checks that belong in a production validator:

- Joint names match the controller exactly, with no duplicates.
- The final point is within the goal tolerances of the intended goal.
- Velocity and acceleration continuity at the start and end (rest-to-rest unless a blend is intended).
- A collision re-check against the **current** planning scene, since the scene may have changed after planning.
- Trajectory freshness: the planning state and scene versions are still current.

#### Runtime Monitoring

| Monitor | Signal | Action on violation |
| --- | --- | --- |
| Path tolerance | $\lvert e_j(t) \rvert > \epsilon_j^{path}$ | Abort and hold, report `PATH_TOLERANCE_VIOLATED` |
| Duration watchdog | Elapsed time exceeds $T_{allowed}$ | Cancel, stop, report timeout |
| Heartbeat | No state update from hardware | Stop commanding, enter a safe state |
| Joint limits | Command or state outside limits | Clamp or abort per policy |
| Velocity and effort limits | Drive-side or controller-side thresholds | Reduce speed, stop |
| External stop | Emergency stop, protective stop from the robot controller | Terminate execution, report the cause |

A **goal check after execution** closes the loop. Success is "the controller reported success and the measured final state is within tolerance of the intended goal", verified independently from the controller's own result.

#### Execution State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Validating: trajectory received
    Validating --> Rejected: validation failed
    Validating --> Queued: validation passed
    Queued --> Executing: controller accepts goal
    Queued --> Rejected: controller rejects goal
    Executing --> Succeeded: goal tolerance met
    Executing --> Aborted: path tolerance violated or fault
    Executing --> TimedOut: duration watchdog
    Executing --> Canceled: client cancel
    Executing --> Preempted: new goal replaces trajectory
    Succeeded --> Idle
    Aborted --> Idle
    TimedOut --> Idle
    Canceled --> Idle
    Preempted --> Executing
    Rejected --> Idle
```

#### Safety Context

Software execution monitoring does not replace safety-rated functions. Protective stops, safety-rated monitored stop, speed and separation monitoring, and force limiting belong in certified safety hardware or a safety controller, and the execution interface should treat their signals as authoritative. Tolerances and watchdogs reduce risk but cannot guarantee safe behavior on physical hardware, for example if the measured state is wrong, the model is inaccurate or a person enters an unmodelled region.

---

### Mobile Base and Non-Arm Execution

Execution interfaces for mobile robots follow the same split between a path producer and a tracking controller, but the interface differs:

| Interface | Role |
| --- | --- |
| `nav2_msgs/action/FollowPath` | Nav2 action in which a controller server tracks a path and publishes velocity commands |
| `cmd_vel` (`geometry_msgs/Twist`) | Streaming velocity command to a base controller |
| `MultiDOFJointTrajectory` | Time-parameterized base poses when the base is treated as a virtual joint |
| Mobile manipulation | Whole-body execution split across an arm trajectory controller and a base controller, coordinated by an execution manager |

For a mobile base, the controller server computes velocity from the path, the current pose, and the local costmap each cycle. This makes it a streaming design by nature, with obstacle reaction inside the controller, unlike a buffered joint trajectory.

When one task needs multiple controllers (arm plus gripper, arm plus base), the execution manager should check that the controllers' joint sets do not overlap, define the start-time alignment (all controllers start with stamp zero is not synchronized, and a shared future stamp plus synchronized clocks is), and define what happens to the other controllers if one fails.

---

### Engineering Practices

#### Isolate the Execution Backend

A thin interface keeps application logic independent of a particular controller or vendor protocol, and makes simulation and hardware interchangeable.

**Example**

```python
from dataclasses import dataclass, field
from enum import Enum
from typing import Callable, Protocol, Sequence

class ExecStatus(Enum):
    SUCCEEDED = "succeeded"
    ABORTED = "aborted"
    CANCELED = "canceled"
    TIMED_OUT = "timed_out"
    REJECTED = "rejected"

@dataclass(frozen=True)
class TrajectoryPoint:
    t: float
    q: Sequence[float]
    v: Sequence[float] = ()
    a: Sequence[float] = ()

@dataclass(frozen=True)
class ExecResult:
    status: ExecStatus
    detail: str = ""
    final_error: Sequence[float] = field(default_factory=tuple)

class TrajectoryExecutor(Protocol):
    def execute(self, joint_names: Sequence[str], points: Sequence[TrajectoryPoint],
                on_feedback: Callable[[Sequence[float]], None] | None = None) -> ExecResult: ...
    def cancel(self) -> None: ...
    def current_state(self) -> Sequence[float]: ...

class Ros2ControlExecutor:      # wraps a FollowJointTrajectory action client
    ...

class UrDriverExecutor:         # wraps the vendor driver's controller and speed scaling
    ...

class SimulatedExecutor:        # deterministic, in-process, used in CI
    ...
```

#### Testing Strategy

- **Simulation first:** run the same interface against a simulated hardware interface (a mock or simulation plugin) in CI. Include fault injection: delayed state, dropped commands, joint position jumps, and a controller that never reports a result.
- **Golden trajectories:** record a trajectory, the controller's feedback, and the measured states, then replay them to detect regressions in tracking error and timing.
- **Tolerance tests:** execute trajectories that deliberately violate path and goal tolerances and assert the correct error codes.
- **Cancellation and preemption tests:** cancel at the start, mid-motion and during deceleration, and verify the stop behavior and the reported status.
- **Timing tests:** measure control-loop period and jitter under load, with the planner and perception running.
- **Hardware-in-the-loop:** repeat the critical tests at reduced speed and with safety supervision before enabling full speed.

#### Observability

Log and expose, at minimum: the trajectory identifier, the start timestamp, the commanded and measured state, tracking error per joint, controller cycle time and overruns, and the final result code with a human-readable reason. A bag recording of command and state topics at the control rate is the primary debugging artifact for execution problems.

#### Common Failure Modes

| Symptom | Likely cause |
| --- | --- |
| Goal rejected with invalid joints | Joint name mismatch, wrong ordering assumption, or a partial joint goal while partial goals are disabled |
| Goal rejected for an old timestamp | Non-zero header stamp earlier than the controller's current time, or clocks out of sync |
| Robot jerks at the start | First waypoint differs from the current state, or the command interface was not initialized to the measured state on activation |
| Path tolerance aborts mid-motion | Tolerance too tight, trajectory exceeds the robot's real dynamic capability, or tracking gains too low |
| Goal tolerance violation at the end | Residual velocity or steady-state error, `goal_time` too short, friction or backlash |
| Motion is slower than planned | Speed scaling active, or velocity and acceleration scaling applied twice (planner and controller) |
| Rough or noisy motion in streaming mode | Setpoint jitter, missed cycles, or derivatives computed from noisy timestamps |
| Execution times out although the robot arrived | Duration scaling or margin too small relative to the actual duration, or a goal tolerance never satisfied |
| Controller does not respond | Controller not active, wrong action namespace, QoS or discovery mismatch |
| Mismatch between MoveIt controller names and loaded controllers | `moveit_controllers.yaml` out of sync with the controller manager configuration |
| Robot continues briefly after a cancel | Controller stops by its own deceleration rule, or the drive keeps a buffered setpoint |
| Gripper or second controller out of sync | Different start stamps, or no coordination across controllers |

#### Operational Guidance

- Pin the ROS 2 distribution, `ros2_control`, MoveIt and driver versions together, since parameter names and behaviors change between them.
- Version the controller configuration files together with the robot description.
- Treat tolerances as part of the interface contract. Derive them from measured tracking performance, not guesses.
- Expose a single "stop and hold" path that all producers use, and test it regularly.
- Separate commissioning mode (low speed, supervised) from production mode in configuration, not in code branches.

---

**Conclusion**

Trajectory execution interfaces carry a planned motion across the boundary between non-real-time planning software and real-time control, and they decide how failures, deviations and interruptions are handled. The `FollowJointTrajectory` action, the `ros2_control` update loop, MoveIt's execution manager and the vendor drivers each solve part of that problem, and each rests on the same ideas: a well-formed time-parameterized trajectory, an interpolation scheme that matches the data supplied, explicit tolerances, and monitoring on both sides of the interface. Buffered execution suits planned motions, streaming execution suits reactive tasks, and both need validation before motion and verification after it. Wrapping the execution backend behind a small interface, testing it in simulation with injected faults, and keeping software monitoring subordinate to certified safety functions keeps the system maintainable and predictable as controllers, robots and software versions change.

**Related Topics**

- Time parameterization algorithms: TOTG, iterative parabolic and spline methods, jerk-limited profiles (Ruckig)
- `ros2_control` architecture: resource manager, controller chaining, lifecycle management
- `JointTrajectoryController` internals: segment sampling, trajectory splicing, open-loop and closed-loop modes
- Real-time Linux for control loops: PREEMPT_RT, CPU isolation, memory locking, latency measurement
- MoveIt Servo and reactive control: twist commands, singularity avoidance, collision-aware slowdown
- MoveIt Hybrid Planning and local replanning during execution
- Impedance, admittance and force control interfaces (effort command interfaces, compliance controllers)
- Fieldbus and drive profiles: EtherCAT, CANopen, CiA 402 operating modes
- Vendor streaming interfaces: KUKA RSI, ABB EGM, Franka FCI, UR external control
- Speed scaling and safety-rated monitoring integration with execution
- Nav2 controller plugins and path tracking (Pure Pursuit, DWB, MPPI)
- Behavior trees and task orchestration around execution actions
- Fault injection, hardware-in-the-loop testing and execution diagnostics
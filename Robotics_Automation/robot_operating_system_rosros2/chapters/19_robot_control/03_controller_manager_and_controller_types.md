## Controller Manager and Controller Types

### Overview

The Controller Manager is the runtime core of `ros2_control`, responsible for driving the real-time control loop, managing controller lifecycles, and resolving interface claims across all loaded controllers. Controllers themselves are pluginlib-loaded algorithms falling into distinct functional categories, each translating a specific type of command or performing a specific type of state publication.

### Key Points

- The **Controller Manager** (`controller_manager::ControllerManager`) runs the main `update()` loop, invoking `read()` on hardware components, then `update()` on all active controllers, then `write()` on hardware components, in a fixed-rate cycle.
- Controllers are loaded, configured, activated, deactivated, and unloaded dynamically at runtime via ROS 2 services — no restart of the control node is required to swap active controllers.
- **Broadcasters** are a special controller subtype that only read state interfaces (publishing them to ROS topics) without claiming any command interfaces.
- Controller **chaining** allows one controller's output to feed as another's input, enabling layered control architectures (e.g. an admittance controller feeding a position controller).

### Controller Manager Update Loop

```mermaid
flowchart TD
    A[Timer Tick @ update_rate] --> B[Resource Manager: read hardware state interfaces]
    B --> C[For each Active Controller: call update]
    C --> D[Controllers write to claimed command interfaces]
    D --> E[Resource Manager: write hardware command interfaces]
    E --> A
```

This cycle repeats at the configured `update_rate` (Hz), forming the deterministic real-time loop that all active controllers and hardware components participate in.

### Controller Manager Services and CLI

```bash
# List all loaded controllers and their state
ros2 control list_controllers

# List available controller interfaces
ros2 control list_hardware_interfaces

# Load a controller (transitions to Unconfigured)
ros2 control load_controller my_controller

# Configure a loaded controller (transitions to Inactive)
ros2 control set_controller_state my_controller inactive

# Activate/deactivate, switching claimed interfaces atomically
ros2 control switch_controllers --activate my_controller --deactivate other_controller

# Unload entirely
ros2 control unload_controller my_controller
```

The `switch_controllers` operation is atomic with respect to interface claims — deactivating one controller and activating another that claims the same interface happens as a single transaction, avoiding a window where the interface is unclaimed or double-claimed.

### Controller Categories

#### Command-Following Controllers

Consume a trajectory or setpoint command and produce per-cycle actuator commands:

| Controller | Input | Output Behavior |
| --- | --- | --- |
| `joint_trajectory_controller` | `FollowJointTrajectory` action / trajectory topic | Interpolates and tracks a full time-parameterized multi-joint trajectory |
| `forward_position_controller` | `Float64MultiArray` topic | Directly forwards position setpoints, no interpolation |
| `forward_velocity_controller` | `Float64MultiArray` topic | Directly forwards velocity setpoints |
| `forward_effort_controller` | `Float64MultiArray` topic | Directly forwards effort/torque setpoints |

#### Mobile Base Controllers

| Controller | Function |
| --- | --- |
| `diff_drive_controller` | Converts `geometry_msgs/Twist` into differential-drive wheel velocity commands; publishes odometry and TF |
| `ackermann_steering_controller` | Converts `Twist`/Ackermann commands into steering + drive commands for car-like bases |
| `tricycle_controller` | Similar abstraction for tricycle-drive kinematics |

#### Broadcasters

Read-only controllers that publish hardware state to ROS topics without claiming command interfaces:

| Broadcaster | Publishes |
| --- | --- |
| `joint_state_broadcaster` | `/joint_states` (sensor_msgs/JointState) |
| `imu_sensor_broadcaster` | `/imu/data` from an IMU hardware component |
| `force_torque_sensor_broadcaster` | Wrench readings from an F/T sensor component |
| `range_sensor_broadcaster` | Range/distance sensor readings |

#### Feedback/Closed-Loop Controllers

| Controller | Function |
| --- | --- |
| `pid_controller` | Generic single or multi-DOF PID loop over arbitrary state/command interface pairs |
| `admittance_controller` | Force-compliant motion modulation, typically chained ahead of a position controller |
| `gripper_action_controller` | Exposes `GripperCommand` action interface for simple parallel-jaw grippers |

### Controller Configuration Example

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    arm_controller:
      type: joint_trajectory_controller/JointTrajectoryController

    diff_drive_base_controller:
      type: diff_drive_controller/DiffDriveController

arm_controller:
  ros__parameters:
    joints:
      - shoulder_joint
      - elbow_joint
      - wrist_joint
    command_interfaces:
      - position
    state_interfaces:
      - position
      - velocity
    constraints:
      goal_time: 0.5
      shoulder_joint:
        trajectory: 0.05
        goal: 0.02

diff_drive_base_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.4
    wheel_radius: 0.1
    publish_rate: 50.0
```

### Controller Lifecycle Transitions

Each controller independently follows the managed lifecycle state machine, allowing fine-grained runtime control:

```mermaid
stateDiagram-v2
    [*] --> Unconfigured: load
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> [*]: unload
```

Only **Active** controllers execute their `update()` method and hold interface claims; **Inactive** controllers remain resident in memory (configured, ready) but are excluded from the real-time loop, enabling fast switching without reconfiguration overhead.

### Chained Controllers

Newer `ros2_control` versions support **controller chaining**, where a controller exposes its outputs as *reference interfaces* consumable by another controller as if they were hardware command interfaces — enabling layered architectures such as:

```mermaid
flowchart LR
    A[admittance_controller] -->|reference interfaces: modified position setpoint| B[position_controller]
    B -->|command interfaces| C[Hardware]
    D[F/T Sensor] -->|state interfaces| A
```

This allows composing behaviors (e.g. force-compliant admittance control layered atop a standard joint position controller) without embedding both algorithms in a single monolithic controller implementation.

### Writing a Custom Controller

Controllers implement `controller_interface::ControllerInterface`:

```cpp
#include "controller_interface/controller_interface.hpp"

class MyController : public controller_interface::ControllerInterface
{
public:
  controller_interface::InterfaceConfiguration command_interface_configuration() const override
  {
    return {controller_interface::interface_configuration_type::INDIVIDUAL,
            {"joint1/position"}};
  }

  controller_interface::InterfaceConfiguration state_interface_configuration() const override
  {
    return {controller_interface::interface_configuration_type::INDIVIDUAL,
            {"joint1/position", "joint1/velocity"}};
  }

  controller_interface::return_type update(
    const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    double current_position = state_interfaces_[0].get_value();
    command_interfaces_[0].set_value(compute_command(current_position));
    return controller_interface::return_type::OK;
  }
};
```

`command_interface_configuration()` and `state_interface_configuration()` declare which interfaces the controller requires, allowing the Resource Manager to validate and claim them appropriately during activation.

### Common Issues

- **`switch_controllers` fails silently**: check `list_controllers` output for the actual current state; a controller in an unexpected state (e.g. still Unconfigured) cannot be directly activated without first configuring it.
- **Trajectory execution stutters or is rejected**: `joint_trajectory_controller` tolerance parameters (`goal_time`, per-joint `trajectory`/`goal` tolerances) may be too tight relative to actual tracking performance — inspect the `constraints` block.
- **Broadcaster shows no data**: verify the underlying hardware component actually exports the corresponding state interfaces (e.g. `imu_sensor_broadcaster` requires an IMU-exporting hardware component matching its expected interface names).
- **Chained controller reference interfaces not resolving**: chaining requires explicit configuration linking the producing controller's reference interfaces to the consuming controller's expected inputs; a naming mismatch prevents the chain from forming.

**Related Topics**

- ros2_control Framework Overview and the Resource Manager's role in interface claiming
- Hardware Interfaces and Components underlying controller state/command access
- `joint_trajectory_controller` tolerance tuning and MoveIt execution integration
- Admittance and force control architectures using controller chaining
- Real-time scheduling considerations for the Controller Manager update loop
## ros2_control Framework Overview


### Overview

`ros2_control` is the standard real-time control framework for ROS 2, providing a hardware-abstraction layer that separates control algorithms (controllers) from physical or simulated hardware interfaces. It defines a common architecture allowing the same controller code to run against real actuators, simulated robots, or different hardware vendors without modification.

### Key Points

- Centers on a single **Controller Manager** process that orchestrates the real-time control loop, loading and coordinating both hardware interfaces and controllers as plugins.
- **Hardware components** abstract physical devices behind a common interface, exposing **state interfaces** (readable values like position, velocity, effort) and **command interfaces** (writable setpoints).
- **Controllers** are pluginlib-loaded algorithms that read state interfaces and write command interfaces at a fixed control rate, unaware of the underlying hardware specifics.
- The framework is designed around **real-time safety**: the core update loop avoids dynamic memory allocation and blocking calls once activated.

### High-Level Architecture

```mermaid
flowchart TD
    A[Controller Manager] -->|reads/writes at fixed rate| B[Resource Manager]
    B --> C[Hardware Component: System/Actuator/Sensor]
    C -->|State Interfaces| B
    B -->|Command Interfaces| C
    A -->|update loop| D[Loaded Controllers]
    D -->|e.g. joint_trajectory_controller| E[ros2_control_node]
    F[User Application] -->|ROS 2 topics/actions| D
```

### Core Components

#### Controller Manager

The central real-time orchestrator, responsible for:

- Loading/unloading controller plugins at runtime via services
- Managing controller lifecycle states (unconfigured, inactive, active, finalized)
- Driving the main `update()` loop that reads hardware state, runs active controllers, and writes commands
- Resolving interface claims — ensuring only one active controller claims a given command interface at a time

```bash
ros2 control list_controllers
ros2 control load_controller joint_trajectory_controller
ros2 control switch_controllers --activate joint_trajectory_controller --deactivate forward_position_controller
```

#### Resource Manager

Manages the set of loaded hardware components and exposes their state/command interfaces to the Controller Manager, handling interface claiming and conflict resolution when controllers are switched.

#### Hardware Components

Three categories of hardware abstraction, each implemented as a pluginlib plugin inheriting from a corresponding base class:

| Type | Base Class | Purpose |
| --- | --- | --- |
| **System** | `hardware_interface::SystemInterface` | Complex multi-joint hardware with combined actuators and sensors (most common — e.g. a full robot arm) |
| **Actuator** | `hardware_interface::ActuatorInterface` | Single joint/actuator abstraction |
| **Sensor** | `hardware_interface::SensorInterface` | Read-only sensing hardware (e.g. force-torque sensor) with no command interfaces |

Each implements a common lifecycle interface:

```cpp
class MyRobotSystem : public hardware_interface::SystemInterface
{
public:
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  std::vector<StateInterface> export_state_interfaces() override;
  std::vector<CommandInterface> export_command_interfaces() override;
  return_type read(const rclcpp::Time & time, const rclcpp::Duration & period) override;
  return_type write(const rclcpp::Time & time, const rclcpp::Duration & period) override;
};
```

`read()` pulls current sensor/encoder values from hardware into state interfaces; `write()` pushes controller-computed commands out to actuators.

### State and Command Interfaces

Interfaces are identified by `<joint_name>/<interface_type>` strings:

| Interface Type | Example |
| --- | --- |
| `position` | `joint1/position` |
| `velocity` | `joint1/velocity` |
| `effort` | `joint1/effort` |

Defined declaratively in the robot's URDF via `ros2_control` XML tags:

```xml
<ros2_control name="MyRobotSystem" type="system">
  <hardware>
    <plugin>my_robot_hardware/MyRobotSystem</plugin>
  </hardware>
  <joint name="joint1">
    <command_interface name="position"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

### Controllers

Controllers are the algorithmic layer, also pluginlib-based, that translate high-level commands into per-joint interface writes. Common built-in controllers:

| Controller | Function |
| --- | --- |
| `joint_trajectory_controller` | Executes time-parameterized multi-joint trajectories (used by MoveIt execution) |
| `forward_position_controller` | Directly forwards position commands with no interpolation |
| `forward_velocity_controller` | Direct velocity command passthrough |
| `diff_drive_controller` | Converts `Twist` commands to differential-drive wheel velocities, publishes odometry |
| `joint_state_broadcaster` | Publishes current joint states to `/joint_states` (a "broadcaster," not a command-issuing controller) |
| `pid_controller` | Generic PID-based control loop over arbitrary interfaces |

**Broadcasters** are a special controller category that only read state interfaces (no command interfaces claimed), used purely for publishing sensor/state data to ROS topics.

### Controller Lifecycle

Every controller and hardware component follows the standard ROS 2 **managed lifecycle** state machine:

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> [*]: shutdown
    Inactive --> [*]: shutdown
    Active --> [*]: shutdown
```

Only **Active** controllers participate in the real-time update loop and claim command interfaces; **Inactive** controllers remain loaded but dormant, allowing fast switching without full reload.

### Configuration

Controllers are configured via YAML, specifying which controller manager plugin to instantiate and its parameters:

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100  # Hz
    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster
    arm_controller:
      type: joint_trajectory_controller/JointTrajectoryController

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
```

### Launch Integration

Typical launch sequence: start the `ros2_control_node` (which loads the URDF-described hardware and hosts the Controller Manager), then spawn controllers:

```python
control_node = Node(
    package="controller_manager",
    executable="ros2_control_node",
    parameters=[robot_description, controller_config],
)

spawner = Node(
    package="controller_manager",
    executable="spawner",
    arguments=["joint_trajectory_controller"],
)
```

The `spawner` executable calls the Controller Manager's load/configure/activate services in sequence, commonly chained in launch files so controllers activate automatically at startup.

### Real-Time Considerations

- The `update()` cycle (`read` → controller `update` → `write`) is designed to execute deterministically at a fixed rate (commonly 100Hz–1kHz depending on hardware).
- Real-time-safe coding practices are expected within hardware component and controller implementations: no dynamic allocation, no blocking I/O, no unbounded loops within `read()`/`write()`/`update()`.
- On real-time kernels (e.g. `PREEMPT_RT`), the Controller Manager can be configured with real-time scheduling priority to minimize jitter.

[Inference] Achieving genuinely deterministic timing in practice depends heavily on the underlying OS scheduling configuration and hardware driver behavior, not solely on `ros2_control`'s software architecture; production deployments requiring hard real-time guarantees typically pair it with a `PREEMPT_RT`-patched kernel.

### Simulation Integration

`ros2_control` hardware components can target simulators instead of physical hardware via dedicated plugins (e.g. `gz_ros2_control` for Gazebo, `ign_ros2_control` in older naming), allowing identical controller configurations to run unmodified against simulated or real robots.

### Common Issues

- **Controller fails to activate — "resource conflict"**: another active controller already claims the requested command interface; deactivate the conflicting controller first via `switch_controllers`.
- **`/joint_states` not publishing**: `joint_state_broadcaster` not loaded/activated — it must be explicitly spawned like any other controller.
- **Jittery motion on real hardware**: indicates the control loop is missing its real-time deadline; check `update_rate` feasibility and OS scheduling configuration.
- **Hardware component fails `on_init`**: usually a URDF/`ros2_control` tag mismatch — verify joint names and interface declarations match exactly what the hardware plugin expects.

**Related Topics**

- Hardware Interfaces and writing custom `SystemInterface` plugins
- `joint_trajectory_controller` configuration and MoveIt execution integration
- Controller lifecycle management and runtime controller switching
- Gazebo/Ignition simulation integration via `gz_ros2_control`
- Real-time Linux (`PREEMPT_RT`) configuration for deterministic control loops
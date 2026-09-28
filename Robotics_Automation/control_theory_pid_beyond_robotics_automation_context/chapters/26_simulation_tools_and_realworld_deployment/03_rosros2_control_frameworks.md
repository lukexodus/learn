## ROS/ROS2 Control Frameworks


### Overview

`ros_control` (ROS 1) and its successor `ros2_control` (ROS 2) are hardware abstraction and controller-management frameworks that standardize how control loops interface with robot actuators and sensors. Rather than each robot driver reimplementing PID loops, trajectory execution, and safety interlocks, these frameworks provide a common controller-plugin architecture, a real-time-safe control loop manager, and a hardware abstraction layer (HAL) that decouples controller logic from specific motor drivers or communication buses (CAN, EtherCAT, serial).

### Architectural Layers

**Key Points**

- **Hardware Interface**: Abstracts physical actuators/sensors, exposing joint state (position, velocity, effort) and command interfaces (position, velocity, effort commands) through a uniform API regardless of underlying bus protocol.
- **Controller Manager**: Loads, activates, deactivates, and switches between controller plugins at runtime; runs the real-time control loop (`update()` calls) at a fixed rate, typically driven by a dedicated real-time thread.
- **Controllers**: Pluginlib-based classes implementing specific control behaviors — joint trajectory controllers, PID position/velocity controllers, diff-drive controllers, force/torque controllers.
- **Resource Manager (ros2_control specific)**: Tracks claimed hardware interfaces to prevent conflicting simultaneous claims by multiple controllers on the same joint.

```mermaid
flowchart TB
    subgraph HW["Hardware Layer"]
        A[Hardware Interface Plugin]
        B[Physical Actuator / Simulated Joint]
    end
    subgraph CM["Controller Manager"]
        C[Resource Manager]
        D[Real-Time Control Loop]
    end
    subgraph CTRL["Controllers"]
        E[Joint Trajectory Controller]
        F[Diff Drive Controller]
        G[Custom PID Controller]
    end
    B <--> A
    A <--> C
    C --> D
    D --> E
    D --> F
    D --> G
```

### ros_control (ROS 1) vs ros2_control (ROS 2)

| Aspect | ros_control (ROS 1) | ros2_control (ROS 2) |
| --- | --- | --- |
| Middleware | ROS 1 (TCPROS/UDPROS) | DDS-based (ROS 2 middleware) |
| Real-time support | Limited; relies on external RT patches | Designed with real-time determinism in mind, compatible with `rclcpp` real-time-safe executors |
| Lifecycle management | Basic controller start/stop | Managed lifecycle nodes (`configure`, `activate`, `deactivate`, `cleanup`) aligned with ROS 2 lifecycle standard |
| Hardware interface API | `hardware_interface::RobotHW` | `hardware_interface::SystemInterface` / `ActuatorInterface` / `SensorInterface` |
| Configuration | XML/YAML via `controller_manager` | YAML-based, integrated with `xacro`/URDF `<ros2_control>` tags |

[Inference: Real-time behavior in `ros2_control` depends heavily on the underlying RTOS/kernel configuration (e.g., PREEMPT_RT patched Linux); the framework provides the architectural hooks but does not itself guarantee hard real-time timing without appropriate OS-level configuration.]

### Defining a ros2_control Hardware Interface (URDF Snippet)

```xml
<ros2_control name="MyRobotSystem" type="system">
  <hardware>
    <plugin>my_robot_hardware/MyRobotHardwareInterface</plugin>
    <param name="serial_port">/dev/ttyUSB0</param>
  </hardware>
  <joint name="joint1">
    <command_interface name="position"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="joint2">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

### Controller Configuration (YAML)

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100  # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    joint_trajectory_controller:
      type: joint_trajectory_controller/JointTrajectoryController

joint_trajectory_controller:
  ros__parameters:
    joints:
      - joint1
      - joint2
    command_interfaces:
      - position
    state_interfaces:
      - position
      - velocity
```

### Implementing a Custom Hardware Interface (C++ Skeleton)

```cpp
#include "hardware_interface/system_interface.hpp"

class MyRobotHardwareInterface : public hardware_interface::SystemInterface
{
public:
  hardware_interface::CallbackReturn on_init(
      const hardware_interface::HardwareInfo & info) override
  {
    // Parse URDF params, allocate joint state/command buffers
    return hardware_interface::CallbackReturn::SUCCESS;
  }

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override
  {
    // Register position/velocity state interfaces per joint
  }

  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override
  {
    // Register command interfaces per joint
  }

  hardware_interface::return_type read(
      const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    // Poll physical sensors, update internal state buffers
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(
      const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    // Send command buffer values to physical actuators
    return hardware_interface::return_type::OK;
  }
};
```

The `read()`/`write()` pair executes once per control-loop cycle: `read()` pulls current sensor/joint feedback into the framework's state buffers, and `write()` pushes the controller's computed commands out to hardware, with the controller's `update()` logic running between the two.

### Common Controller Plugins

- **`joint_state_broadcaster`**: Publishes current joint states to `/joint_states` without commanding anything (broadcaster, not a control-loop controller).
- **`joint_trajectory_controller`**: Executes time-parameterized multi-joint trajectories, commonly used with MoveIt for arm manipulation.
- **`diff_drive_controller`**: Converts `cmd_vel` (linear/angular velocity) into individual wheel velocity commands for differential-drive mobile robots.
- **`forward_command_controller`**: Passes raw commands directly to hardware interfaces, useful for testing or simple direct control.
- **`pid_controller` (ros2_controllers package)**: Generic single/multi-axis PID wrapper usable for custom control loops without writing a new plugin.

### Simulation Integration

`ros2_control` supports simulated hardware interfaces (e.g., `gazebo_ros2_control` or `ign_ros2_control`) that implement the same `SystemInterface` API as physical hardware, allowing identical controller configurations to run against simulated or real joints without code changes.

```xml
<ros2_control name="GazeboSystem" type="system">
  <hardware>
    <plugin>gazebo_ros2_control/GazeboSystem</plugin>
  </hardware>
  ...
</ros2_control>
```

### Controller Switching at Runtime

```bash
ros2 control load_controller joint_trajectory_controller --set-state active
ros2 control switch_controllers --activate joint_trajectory_controller --deactivate forward_position_controller
ros2 control list_controllers
```

Runtime controller switching allows a single robot to transition between control modes (e.g., trajectory tracking versus direct velocity teleoperation) without restarting the hardware interface, provided the requested controllers do not claim conflicting command interfaces simultaneously.

### Real-Time Considerations

- The `update()` loop is designed to be executed in a real-time-safe manner: dynamic memory allocation, blocking I/O, and locks with unbounded wait times inside controller `update()` implementations are discouraged, since they can introduce nondeterministic latency (jitter) into the control loop.
- Production real-time deployments typically pair `ros2_control` with a PREEMPT_RT-patched Linux kernel and CPU isolation/affinity tuning; behavior without these OS-level measures may still function but with non-deterministic timing. [Unverified: jitter magnitude is highly platform-dependent.]

### Common Pitfalls

- Declaring conflicting command interfaces (e.g., both position and velocity) for the same joint across two simultaneously active controllers, which the Resource Manager will reject at activation time.
- Mismatched `update_rate` between the controller manager and the physical hardware's native control loop rate, causing aliasing or command staleness.
- Forgetting to spawn `joint_state_broadcaster` alongside a command controller, leaving downstream consumers (e.g., RViz, MoveIt) without joint state feedback.

**Next Steps**

- MoveIt 2 integration with `joint_trajectory_controller` for motion planning execution
- Writing custom `ros2_controllers` plugins (e.g., custom impedance or admittance controllers)
- Real-time kernel configuration (PREEMPT_RT) for deterministic control-loop timing
- EtherCAT-based hardware interfaces (e.g., SOEM-based drivers) for industrial actuator integration
- Controller chaining and cascaded control architectures in `ros2_control`
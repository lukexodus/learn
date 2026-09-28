## Hardware Interfaces and Components

### Overview

Hardware Interfaces and Components form the abstraction layer within `ros2_control` that connects real or simulated physical devices to the generic controller framework. A **Hardware Component** is a pluginlib-loaded class implementing a standardized lifecycle and interface-exposure contract, allowing controllers to read sensor data and write actuator commands without any knowledge of the underlying hardware protocol (CAN, EtherCAT, serial, simulation, etc.).

### Key Points

- Three hardware component base classes exist — **System**, **Actuator**, and **Sensor** — differing in scope and whether they expose command interfaces.
- Each component implements a fixed lifecycle (`on_init`, `on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, `on_shutdown`) following the ROS 2 managed node lifecycle pattern.
- Components expose their capabilities as **State Interfaces** (read-only) and **Command Interfaces** (write-only), each identified by a `<joint_name>/<interface_type>` string.
- The `read()` and `write()` methods form the real-time hot path, invoked once per control cycle by the Controller Manager.

### Hardware Component Types

| Type | Base Class | Command Interfaces? | Typical Use |
| --- | --- | --- | --- |
| **System** | `hardware_interface::SystemInterface` | Yes | Multi-joint robots combining actuation and sensing (most common choice for a full arm or mobile base) |
| **Actuator** | `hardware_interface::ActuatorInterface` | Yes | Single-joint/single-actuator abstraction, useful for modular joint-by-joint hardware |
| **Sensor** | `hardware_interface::SensorInterface` | No (state only) | Read-only devices — IMUs, force-torque sensors, encoders without actuation |

### Component Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Unconfigured: on_init
    Unconfigured --> Inactive: on_configure
    Inactive --> Active: on_activate
    Active --> Inactive: on_deactivate
    Inactive --> Unconfigured: on_cleanup
    Unconfigured --> [*]: on_shutdown
    Inactive --> [*]: on_shutdown
    Active --> [*]: on_shutdown
    Unconfigured --> Finalized: on_error
    Inactive --> Finalized: on_error
    Active --> Finalized: on_error
```

| Callback | Responsibility |
| --- | --- |
| `on_init()` | Parse hardware info from URDF, allocate resources, validate configuration |
| `on_configure()` | Establish communication with hardware (open device handles, connect drivers) |
| `on_activate()` | Enable actuators, begin accepting commands |
| `read()` | Poll hardware state into internal state interface storage (called every cycle while active) |
| `write()` | Push internal command interface values out to hardware (called every cycle while active) |
| `on_deactivate()` | Disable actuators safely |
| `on_cleanup()` | Release communication resources |

### Implementing a System Hardware Component

```cpp
#include "hardware_interface/system_interface.hpp"

namespace my_robot_hardware
{
class MyRobotSystem : public hardware_interface::SystemInterface
{
public:
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override
  {
    if (SystemInterface::on_init(info) != CallbackReturn::SUCCESS) {
      return CallbackReturn::ERROR;
    }
    hw_positions_.resize(info.joints.size(), 0.0);
    hw_commands_.resize(info.joints.size(), 0.0);
    return CallbackReturn::SUCCESS;
  }

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override
  {
    std::vector<hardware_interface::StateInterface> state_interfaces;
    for (size_t i = 0; i < info_.joints.size(); ++i) {
      state_interfaces.emplace_back(
        info_.joints[i].name, hardware_interface::HW_IF_POSITION, &hw_positions_[i]);
    }
    return state_interfaces;
  }

  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override
  {
    std::vector<hardware_interface::CommandInterface> command_interfaces;
    for (size_t i = 0; i < info_.joints.size(); ++i) {
      command_interfaces.emplace_back(
        info_.joints[i].name, hardware_interface::HW_IF_POSITION, &hw_commands_[i]);
    }
    return command_interfaces;
  }

  hardware_interface::return_type read(
    const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    // Poll actual encoder values from hardware bus into hw_positions_
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(
    const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    // Push hw_commands_ values out to actuator hardware bus
    return hardware_interface::return_type::OK;
  }

private:
  std::vector<double> hw_positions_;
  std::vector<double> hw_commands_;
};
}  // namespace my_robot_hardware

#include "pluginlib/class_list_macros.hpp"
PLUGINLIB_EXPORT_CLASS(my_robot_hardware::MyRobotSystem, hardware_interface::SystemInterface)
```

The plugin is registered via a `plugins.xml` descriptor and declared as a dependency in `package.xml`, following the standard pluginlib export pattern.

### URDF Declaration

Hardware components and their interfaces are declared declaratively inside the robot description using `<ros2_control>` tags:

```xml
<ros2_control name="MyRobotSystem" type="system">
  <hardware>
    <plugin>my_robot_hardware/MyRobotSystem</plugin>
    <param name="serial_port">/dev/ttyUSB0</param>
    <param name="baud_rate">115200</param>
  </hardware>

  <joint name="joint1">
    <command_interface name="position">
      <param name="min">-3.14</param>
      <param name="max">3.14</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>

  <joint name="joint2">
    <command_interface name="position"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

Hardware-specific parameters (serial ports, CAN IDs, baud rates) are passed through `<param>` tags within the `<hardware>` block and retrieved in `on_init()` via `info.hardware_parameters`.

### Sensor-Only Components

A pure sensor component exposes only state interfaces, with no command interfaces or `write()` responsibility:

```cpp
class ForceTorqueSensor : public hardware_interface::SensorInterface
{
public:
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override
  {
    std::vector<hardware_interface::StateInterface> interfaces;
    interfaces.emplace_back("ft_sensor", "force.x", &force_[0]);
    interfaces.emplace_back("ft_sensor", "force.y", &force_[1]);
    interfaces.emplace_back("ft_sensor", "force.z", &force_[2]);
    return interfaces;
  }

  hardware_interface::return_type read(
    const rclcpp::Time & time, const rclcpp::Duration & period) override
  {
    // Poll sensor bus into force_
    return hardware_interface::return_type::OK;
  }

private:
  std::array<double, 3> force_;
};
```

### Interface Types and Naming Convention

Standard interface names are defined as constants (`hardware_interface::HW_IF_POSITION`, `HW_IF_VELOCITY`, `HW_IF_EFFORT`, `HW_IF_ACCELERATION`), though custom interface names (e.g. `"temperature"`, `"force.x"`) are permitted for non-standard sensor data or actuation modes.

| Constant | String Value |
| --- | --- |
| `HW_IF_POSITION` | `"position"` |
| `HW_IF_VELOCITY` | `"velocity"` |
| `HW_IF_EFFORT` | `"effort"` |
| `HW_IF_ACCELERATION` | `"acceleration"` |

### Interface Claiming and Conflict Resolution

The **Resource Manager** tracks which controller currently claims each command interface. Only one active controller may claim a given command interface at a time; attempting to activate a second controller requesting the same interface fails until the first is deactivated. State interfaces, being read-only, may be read by multiple controllers/broadcasters simultaneously without conflict.

```mermaid
flowchart LR
    A[Resource Manager] -->|exclusive claim| B[joint1/position command interface]
    C[position_controller - Active] -.->|claims| B
    D[velocity_controller - Inactive] -.->|would conflict if activated| B
    A -->|shared read| E[joint1/position state interface]
    F[joint_state_broadcaster] -->|reads| E
    C -->|reads| E
```

### Simulation Hardware Components

Simulators provide drop-in hardware component plugins implementing the same `SystemInterface` contract, allowing identical controller/URDF configuration to target simulation instead of physical hardware:

| Simulator | Plugin Package |
| --- | --- |
| Gazebo (modern, `gz-sim`) | `gz_ros2_control` |
| Gazebo Classic | `gazebo_ros2_control` |

Switching between simulated and real hardware typically requires only changing the `<plugin>` tag value in the URDF's `<hardware>` block, with joint/interface declarations remaining unchanged.

### Common Issues

- **`on_init` failure with parameter errors**: mismatch between expected `hardware_parameters` keys in code and what's declared in the URDF `<param>` tags — verify exact key names.
- **Interface export mismatch**: state/command interfaces exported in code (`export_state_interfaces()`/`export_command_interfaces()`) must exactly match joint names and interface types declared in the URDF, or the Resource Manager will fail to resolve them at startup.
- **Controller activation fails due to "interface not found"**: often caused by a typo in URDF interface names or a hardware component that failed silently during `on_configure`/`on_activate`.
- **Real hardware communication timeout in `read()`/`write()`**: blocking I/O calls inside the real-time loop are a common root cause; ensure hardware communication uses non-blocking or bounded-latency mechanisms.

**Related Topics**

- ros2_control Framework Overview and the Controller Manager's orchestration role
- Controller lifecycle management and interface claiming during controller switching
- Gazebo/Ignition simulation integration via `gz_ros2_control`
- Writing custom controllers against exported hardware interfaces
- Real-time considerations for `read()`/`write()` implementation on `PREEMPT_RT` systems
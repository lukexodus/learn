## ros2_control Framework for Controller Simulation


### Overview

`ros2_control` is a real-time control framework for ROS 2 that provides a standardized abstraction layer between hardware (or simulated hardware) and controllers, allowing the same controller code (position controllers, trajectory controllers, differential-drive controllers) to run unmodified against physical robot hardware or a simulated equivalent. This hardware abstraction is what allows a controller stack developed and tuned in Gazebo simulation to be deployed to a physical robot with only a configuration change — swapping the `hardware_interface` plugin from a simulated implementation to a physical driver — rather than a code rewrite.

### Key Points

- **Hardware abstraction via plugins**: A `hardware_interface` plugin exposes a standardized set of command and state interfaces (position, velocity, effort) regardless of whether the underlying implementation talks to real motor drivers or a physics simulator.
- **Controller/hardware decoupling**: Controllers (e.g., `joint_trajectory_controller`, `diff_drive_controller`) are written against the abstract hardware interface, not against simulator- or vendor-specific APIs, enabling controller reuse across robots and between simulation and hardware.
- **Real-time control loop**: The Controller Manager runs a fixed-rate update loop that reads hardware states, executes active controllers, and writes hardware commands, designed to support real-time-safe execution when paired with a real-time kernel.
- **Gazebo integration via `gz_ros2_control`**: A dedicated hardware interface plugin bridges `ros2_control`'s command/state interfaces directly to Gazebo's ECS-based joint state and force/velocity/position actuation, replacing the need for a physical driver during simulation.
- **Lifecycle-managed controllers**: Controllers are ROS 2 managed nodes with defined lifecycle states (unconfigured, inactive, active), allowing runtime loading, switching, and chaining of controllers without restarting the control stack.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">ros2_control Architecture (svg_diagram)</text>
<rect x="330" y="55" width="240" height="90" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="80" font-size="13" text-anchor="middle" font-weight="bold">Controller Manager</text>
<text x="450" y="98" font-size="10" text-anchor="middle">Fixed-rate update loop:</text>
<text x="450" y="112" font-size="10" text-anchor="middle">read() → update() → write()</text>
<text x="450" y="128" font-size="10" text-anchor="middle">Loads/switches controllers</text>
<rect x="60" y="180" width="200" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="160" y="205" font-size="12" text-anchor="middle" font-weight="bold">Joint Trajectory</text>
<text x="160" y="220" font-size="12" text-anchor="middle" font-weight="bold">Controller</text>
<text x="160" y="238" font-size="10" text-anchor="middle">(action server)</text>
<rect x="280" y="180" width="200" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="380" y="205" font-size="12" text-anchor="middle" font-weight="bold">Diff Drive Controller</text>
<text x="380" y="223" font-size="10" text-anchor="middle">subscribes /cmd_vel</text>
<text x="380" y="238" font-size="10" text-anchor="middle">publishes /odom</text>
<rect x="500" y="180" width="200" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="600" y="205" font-size="12" text-anchor="middle" font-weight="bold">Joint State Broadcaster</text>
<text x="600" y="223" font-size="10" text-anchor="middle">publishes /joint_states</text>
<rect x="330" y="290" width="240" height="80" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="450" y="315" font-size="12" text-anchor="middle" font-weight="bold">ResourceManager</text>
<text x="450" y="333" font-size="10" text-anchor="middle">Command/State interface</text>
<text x="450" y="347" font-size="10" text-anchor="middle">registry (position, velocity,</text>
<text x="450" y="361" font-size="10" text-anchor="middle">effort per joint)</text>
<rect x="140" y="400" width="260" height="60" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="270" y="425" font-size="12" text-anchor="middle" font-weight="bold">gz_ros2_control Plugin</text>
<text x="270" y="443" font-size="10" text-anchor="middle">Simulated hardware interface (Gazebo)</text>
<rect x="500" y="400" width="260" height="60" rx="6" fill="#dbe9f7" stroke="#2b6cb0" />
<text x="630" y="425" font-size="12" text-anchor="middle" font-weight="bold">Physical Hardware Interface</text>
<text x="630" y="443" font-size="10" text-anchor="middle">CAN/EtherCAT/serial driver</text>
<line x1="450" y1="145" x2="160" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="145" x2="380" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="450" y1="145" x2="600" y2="180" stroke="#333" stroke-width="1.5" />
<line x1="160" y1="250" x2="400" y2="290" stroke="#333" stroke-width="1.2" />
<line x1="380" y1="250" x2="440" y2="290" stroke="#333" stroke-width="1.2" />
<line x1="600" y1="250" x2="500" y2="290" stroke="#333" stroke-width="1.2" />
<line x1="400" y1="370" x2="270" y2="400" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="500" y1="370" x2="630" y2="400" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="330" y="390" font-size="9" fill="#666">swappable</text>
</svg>

### Core Concepts

**Hardware Interface**: An abstract plugin (implementing `SystemInterface`, `ActuatorInterface`, or `SensorInterface`) that exposes named `CommandInterface` and `StateInterface` handles per joint (e.g., `joint1/position`, `joint1/velocity`). This is the boundary that isolates controllers from hardware-specific details.

```cpp
// Simplified hardware interface skeleton
class MyRobotHardware : public hardware_interface::SystemInterface
{
public:
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override
  {
    std::vector<hardware_interface::StateInterface> state_interfaces;
    for (size_t i = 0; i < joint_names_.size(); i++) {
      state_interfaces.emplace_back(
        joint_names_[i], hardware_interface::HW_IF_POSITION, &joint_position_[i]);
      state_interfaces.emplace_back(
        joint_names_[i], hardware_interface::HW_IF_VELOCITY, &joint_velocity_[i]);
    }
    return state_interfaces;
  }

  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override
  {
    std::vector<hardware_interface::CommandInterface> command_interfaces;
    for (size_t i = 0; i < joint_names_.size(); i++) {
      command_interfaces.emplace_back(
        joint_names_[i], hardware_interface::HW_IF_VELOCITY, &joint_velocity_command_[i]);
    }
    return command_interfaces;
  }

  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // Populate joint_position_/joint_velocity_ from real (or simulated) sensors
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // Send joint_velocity_command_ to real actuators (or simulator)
    return hardware_interface::return_type::OK;
  }
};
```

**Controller**: Operates on named command/state interfaces without knowledge of whether they are backed by simulation or hardware. Standard controllers shipped with `ros2_controllers` include `joint_trajectory_controller`, `diff_drive_controller`, `forward_command_controller`, `joint_state_broadcaster`, and `imu_sensor_broadcaster`.

**Controller Manager**: The orchestrating node that owns the `ResourceManager` (tracking all hardware interfaces) and runs the real-time update loop, plus exposes services for runtime controller loading/activation.

### URDF Integration

Hardware interfaces and their available command/state interfaces are declared directly in the robot's URDF via the `<ros2_control>` tag:

```xml
<ros2_control name="MobileRobotSystem" type="system">
  <hardware>
    <plugin>gz_ros2_control/GazeboSimSystem</plugin>
  </hardware>
  <joint name="left_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
  <joint name="right_wheel_joint">
    <command_interface name="velocity"/>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

Switching from simulation to physical hardware requires changing only the `<plugin>` tag value (e.g., to a vendor-specific hardware driver plugin) — the joint definitions, command/state interfaces, and all controller configuration remain unchanged.

### Controller Configuration (YAML)

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100  # Hz

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController

diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.4
    wheel_radius: 0.1
    cmd_vel_timeout: 0.5
    publish_rate: 50.0
```

### Launching with Gazebo Simulation

```python
# launch file excerpt
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='controller_manager',
            executable='spawner',
            arguments=['joint_state_broadcaster'],
        ),
        Node(
            package='controller_manager',
            executable='spawner',
            arguments=['diff_drive_controller'],
        ),
        # gz_ros2_control plugin is loaded via the URDF <plugin> tag
        # when the robot model is spawned into the running Gazebo world
    ])
```

```bash
# Runtime controller introspection and management
ros2 control list_hardware_interfaces
ros2 control list_controllers
ros2 control switch_controllers --activate diff_drive_controller --deactivate forward_command_controller
```

### Control Loop Execution Order

```mermaid
flowchart TD
    A[Controller Manager update loop tick] --> B[ResourceManager.read]
    B --> C[Hardware Interface reads state:<br/>simulated joint state from Gazebo ECS,<br/>or real encoder/sensor values]
    C --> D[Active controllers' update called]
    D --> E[Controllers compute new command values<br/>via command interfaces]
    E --> F[ResourceManager.write]
    F --> G[Hardware Interface writes command:<br/>applies joint force/velocity in Gazebo,<br/>or sends to real actuator driver]
    G --> H{Next control cycle}
    H --> A
```

### Simulation vs. Physical Hardware Parity

| Aspect | Simulated (gz_ros2_control) | Physical Hardware |
| --- | --- | --- |
| State source | Gazebo ECS joint state components | Encoder/sensor readings via fieldbus (CAN, EtherCAT) |
| Command sink | Gazebo joint force/velocity/position actuation | Motor driver commands via fieldbus |
| Timing | Tied to simulation step rate, can run faster/slower than real time | Bound by real hardware control loop and communication latency |
| Fault behavior | Deterministic, reproducible via simulator | Subject to real electrical/mechanical noise, wear |
| Safety limits | Enforced only if explicitly modeled | Enforced by physical hardware limits and safety controllers |

### Design Considerations

- **Interface naming consistency is critical**: controller configuration references joint and interface names that must exactly match those declared in the URDF's `<ros2_control>` block; a mismatch between simulated and physical URDF joint naming is a common source of "works in sim, fails on hardware" bugs.
- **Update rate mismatch between simulation and real-time control**: [Inference] if the Gazebo physics step rate and the `ros2_control` update rate are not carefully aligned, simulated controller behavior (e.g., PID response, trajectory tracking smoothness) may not directly predict real-hardware behavior, since achievable real hardware control rates depend on actual computation and communication latency not present in simulation.
- **Controller chaining**: newer `ros2_control` versions support chained controllers (the output of one controller feeding the input of another, e.g., a trajectory controller feeding an admittance controller), which should be validated in simulation for interface compatibility before hardware deployment.
- **Real-time behavior may vary**: [Unverified] true real-time determinism depends on the underlying OS/kernel configuration (e.g., PREEMPT_RT), and simulation alone cannot validate real-time scheduling guarantees that only manifest under an actual real-time kernel and hardware timing constraints.

### Next Steps

- Writing custom `hardware_interface::SystemInterface` plugins
- Controller chaining and cascade control architectures
- MoveIt 2 integration with `ros2_control` for manipulation
- Real-time kernel configuration (PREEMPT_RT) for physical deployment
- `gz_ros2_control` plugin configuration and joint interface mapping
- Nav2 integration with `diff_drive_controller`/`ackermann` controllers
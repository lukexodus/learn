## ros2_control Architecture


### Overview

**ros2_control** is the ROS 2 framework for real-time-capable robot control. It sits between high-level ROS 2 software (planners, teleoperation, navigation stacks) and low-level hardware (motor drivers, fieldbuses, sensors, simulators). Its central design decision is to separate **what a robot should do** (controllers) from **how the robot's hardware is accessed** (hardware components). The two meet only through named, typed **interfaces**.

This separation gives several benefits:

- The same controller (for example, a joint trajectory controller) runs unchanged on a mock robot, in a simulator, and on real hardware.
- A new robot needs only a hardware component plug-in plus a URDF description, not a new controller.
- Control logic is held to a deterministic, real-time-friendly execution model, while ROS communication stays in non-real-time threads.

**Key Points**

- **Controller Manager (CM):** the node that owns the control loop, loads and switches controllers, and exposes management services.
- **Resource Manager (RM):** loads hardware components from the URDF, tracks their lifecycle, and loans out interfaces.
- **Hardware components:** plug-ins of type *System*, *Actuator*, or *Sensor* that implement `read()` and `write()` against real or simulated devices.
- **Controllers:** plug-ins that implement `update()`. They claim **command interfaces** (write access, exclusive) and **state interfaces** (read access, shareable).
- **Broadcasters:** state-only controllers that publish hardware state to ROS topics (for example `JointStateBroadcaster`).
- **Chainable controllers:** controllers that expose *reference interfaces*, so one controller can feed another in a cascade.
- Everything is configured by URDF (`<ros2_control>` tag) plus a YAML parameter file.
- Details of C++ APIs, parameter names, and plugin names change between ROS 2 distributions. Check the migration notes and documentation for the distribution you target.

---

### Prerequisite Concepts

- **URDF:** the XML robot description format. ros2_control reads an extra `<ros2_control>` block inside it to learn which hardware plug-in to load and which interfaces exist.
- **Lifecycle node (managed node):** a ROS 2 node with the states *Unconfigured*, *Inactive*, *Active*, and *Finalized*, and transitions (`configure`, `activate`, `deactivate`, `cleanup`, `shutdown`). Controllers and hardware components follow this model.
- **pluginlib:** the ROS C++ mechanism for loading classes at runtime from shared libraries, described by a plugin XML file. Controllers and hardware components are both loaded this way.
- **Real-time (RT) code:** code with bounded execution time per cycle. It avoids heap allocation, unbounded locks, blocking I/O, and logging in the hot path.
- **Control loop:** a periodic *read state → compute commands → write commands* cycle running at a fixed rate.

---

### Architectural Layers

(svg_diagram) Layered view of ros2_control:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 530" width="760" height="530" role="img" aria-label="ros2_control Layered Architecture (svg_diagram)">
<title>ros2_control Layered Architecture (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#212121">ros2_control Layered Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="62" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="380" y="68" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">ROS 2 application layer</text>
<text x="380" y="90" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0d47a1">MoveIt 2 / Nav2 / teleoperation / custom nodes (topics, actions, services)</text>
<line x1="380" y1="106" x2="380" y2="134" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<text x="392" y="125" font-family="sans-serif" font-size="11" fill="#37474f">ROS 2 interfaces</text>
<rect x="40" y="136" width="680" height="176" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="380" y="158" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#4a148c">Controller Manager (ros2_control_node) - runs the control loop</text>
<rect x="56" y="172" width="300" height="124" rx="6" fill="#ffffff" stroke="#8e24aa" stroke-width="1.5" />
<text x="206" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4a148c">Controllers (update)</text>
<text x="206" y="218" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">JointTrajectoryController</text>
<text x="206" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">DiffDriveController</text>
<text x="206" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Chainable / custom controllers</text>
<text x="206" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">claim command + state interfaces</text>
<rect x="368" y="172" width="150" height="124" rx="6" fill="#ffffff" stroke="#8e24aa" stroke-width="1.5" />
<text x="443" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4a148c">Broadcasters</text>
<text x="443" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">JointStateBroadcaster</text>
<text x="443" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">IMU / F-T sensor</text>
<text x="443" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">state-only</text>
<rect x="530" y="172" width="174" height="124" rx="6" fill="#ffffff" stroke="#8e24aa" stroke-width="1.5" />
<text x="617" y="194" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#4a148c">Resource Manager</text>
<text x="617" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">loads hardware plug-ins</text>
<text x="617" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">hardware lifecycle</text>
<text x="617" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">loans interfaces</text>
<line x1="250" y1="312" x2="250" y2="350" stroke="#c62828" stroke-width="2" marker-end="url(#ah)" />
<text x="262" y="336" font-family="sans-serif" font-size="11" fill="#c62828">command interfaces (write)</text>
<line x1="520" y1="350" x2="520" y2="312" stroke="#2e7d32" stroke-width="2" marker-end="url(#ah)" />
<text x="532" y="336" font-family="sans-serif" font-size="11" fill="#2e7d32">state interfaces (read)</text>
<rect x="40" y="352" width="680" height="84" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="380" y="374" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#bf360c">Hardware components (read / write)</text>
<rect x="60" y="384" width="190" height="42" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="155" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">System (multi-joint robot)</text>
<rect x="285" y="384" width="190" height="42" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="380" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Actuator (single motor)</text>
<rect x="510" y="384" width="190" height="42" rx="5" fill="#ffffff" stroke="#ef6c00" />
<text x="605" y="410" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#333333">Sensor (read-only)</text>
<line x1="380" y1="436" x2="380" y2="464" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<rect x="40" y="466" width="680" height="50" rx="8" fill="#eceff1" stroke="#455a64" stroke-width="2" />
<text x="380" y="488" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#263238">Physical hardware / simulator</text>
<text x="380" y="506" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#455a64">EtherCAT, CAN, serial, vendor SDKs, Gazebo, mock components</text>
</svg>

---

### Core Components

#### Controller Manager

The Controller Manager is a node (executable `ros2_control_node` in the `controller_manager` package) that:

1. Loads the **Resource Manager** with the robot description.
2. Loads, configures, activates, deactivates, and unloads **controllers** (via pluginlib).
3. Runs the **real-time control loop** at `update_rate` Hz, in a dedicated thread, separate from the executor thread that serves ROS services and parameters.
4. Orders controller execution, taking chaining dependencies into account.
5. Exposes management **services** (summarized in the table below) and, through the `ros2 control` CLI, a developer interface to them.

| Service (under the CM namespace) | Purpose |
| --- | --- |
| `list_controllers` | Report loaded controllers, types, states, and claimed interfaces |
| `list_controller_types` | Report controller plug-in types available |
| `load_controller` / `unload_controller` | Instantiate or remove a controller |
| `configure_controller` | Run the controller's `configure` transition |
| `switch_controller` | Atomically activate and deactivate sets of controllers |
| `list_hardware_components` | Report loaded hardware components and lifecycle states |
| `list_hardware_interfaces` | Report all command and state interfaces, availability, and claim status |
| `set_hardware_component_state` | Change a hardware component's lifecycle state |
| `reload_controller_libraries` | Reload plug-in libraries (development aid) |

Notable CM parameters (some are version-dependent, so verify them in the documentation for your distribution):

| Parameter | Meaning |
| --- | --- |
| `update_rate` | Control loop frequency in Hz |
| `<controller_name>.type` | pluginlib type string for each named controller |
| `thread_priority` | Real-time scheduling priority of the control thread (SCHED_FIFO) |
| `use_sim_time` | Standard ROS time-source switch, used with simulators |

#### Resource Manager

The Resource Manager is a library object owned by the Controller Manager. It:

- Parses the `<ros2_control>` tags in the robot description and instantiates the matching hardware plug-ins.
- Drives each hardware component through its lifecycle.
- Stores all **state interfaces** and **command interfaces** in registries keyed by fully qualified names such as `joint1/position`.
- Hands controllers **loaned interfaces** (`LoanedStateInterface`, `LoanedCommandInterface`), which are RAII-style handles that return the claim automatically when released.
- Enforces **exclusive command access**: an individual command interface can be claimed by only one controller at a time. State interfaces can be shared by any number of controllers.
- Marks interfaces as *available* only while their owning hardware component is in a state that allows access (typically *Active* for commands). It also tracks which interfaces are currently *claimed*.

#### Hardware Components

Hardware components are plug-ins that represent the "driver side" of the system. Each implements a lifecycle and two real-time methods:

- `read(time, period)` copies data from the device into **state interface** storage.
- `write(time, period)` copies data from **command interface** storage to the device.

| Type | Base class | Typical use |
| --- | --- | --- |
| **System** | `hardware_interface::SystemInterface` | Complex multi-DOF devices: robot arms, mobile bases, anything with a combined bus and multiple joints |
| **Actuator** | `hardware_interface::ActuatorInterface` | One degree of freedom, such as a single servo, with or without a transmission |
| **Sensor** | `hardware_interface::SensorInterface` | Read-only devices: IMU, force/torque sensor, encoder |

Components can also declare **GPIO** entries (digital or analog I/O) for tools and peripherals, and **transmissions** (through the `transmission_interface` package) when actuator space differs from joint space (gear ratio, differential, four-bar linkage).

#### Controllers

Controllers derive from `controller_interface::ControllerInterface`, which is also a lifecycle node. A controller:

- Declares, via `command_interface_configuration()` and `state_interface_configuration()`, which interfaces it needs.
- Implements `update(time, period)`, called once per control cycle while the controller is active.
- Typically reads parameters during `configure`, creates ROS subscriptions, publishers, or action servers there, and uses real-time-safe data exchange (such as `realtime_tools::RealtimeBuffer`) between those non-RT callbacks and `update()`.

Controllers are shipped mostly in the **ros2_controllers** repository. Examples (the set varies by distribution): `joint_state_broadcaster`, `forward_command_controller`, `joint_trajectory_controller`, `diff_drive_controller`, `gripper_action_controller`, `imu_sensor_broadcaster`, `force_torque_sensor_broadcaster`, `pid_controller`, and `admittance_controller`.

#### Interfaces

An interface is a named scalar channel (conventionally a `double`; newer releases generalize the value type) identified by `<prefix>/<interface_name>`. The prefix is a joint, sensor, or GPIO name. Standard interface names are defined as constants such as `HW_IF_POSITION`, `HW_IF_VELOCITY`, `HW_IF_ACCELERATION`, and `HW_IF_EFFORT`, and custom names are allowed.

| Interface kind | Direction | Sharing rule |
| --- | --- | --- |
| State interface | Hardware → controllers | Many readers allowed |
| Command interface | Controllers → hardware | One exclusive claimant at a time |
| Reference interface | Outer controller → chained inner controller | Exported by chainable controllers (see Chained Controllers) |

---

### URDF Description

Hardware is described in the robot description with a `<ros2_control>` block. The following xacro fragment configures a 2-joint system and can switch between mock and real hardware.

```xml
<?xml version="1.0"?>
<robot xmlns:xacro="http://www.ros.org/wiki/xacro" name="two_dof_arm">
  <xacro:arg name="use_mock_hardware" default="true"/>

  <!-- links and joints (joint1, joint2) omitted for brevity -->

  <ros2_control name="TwoDofArmSystem" type="system">
    <hardware>
      <xacro:if value="$(arg use_mock_hardware)">
        <!-- Humble used fake_components/GenericSystem; later releases use mock_components -->
        <plugin>mock_components/GenericSystem</plugin>
      </xacro:if>
      <xacro:unless value="$(arg use_mock_hardware)">
        <plugin>my_robot_hw/MyRobotSystem</plugin>
        <param name="serial_port">/dev/ttyUSB0</param>
        <param name="baud_rate">115200</param>
      </xacro:unless>
    </hardware>

    <joint name="joint1">
      <command_interface name="position">
        <param name="min">-1.57</param>
        <param name="max">1.57</param>
      </command_interface>
      <state_interface name="position">
        <param name="initial_value">0.0</param>
      </state_interface>
      <state_interface name="velocity"/>
    </joint>

    <joint name="joint2">
      <command_interface name="position">
        <param name="min">-1.57</param>
        <param name="max">1.57</param>
      </command_interface>
      <state_interface name="position">
        <param name="initial_value">0.0</param>
      </state_interface>
      <state_interface name="velocity"/>
    </joint>
  </ros2_control>
</robot>
```

A sensor and a GPIO block live inside the same `<ros2_control>` tag (for a System) or in their own tag with `type="sensor"`:

```xml
<sensor name="wrist_ft">
  <state_interface name="force.x"/>
  <state_interface name="force.y"/>
  <state_interface name="force.z"/>
  <state_interface name="torque.x"/>
  <state_interface name="torque.y"/>
  <state_interface name="torque.z"/>
</sensor>

<gpio name="tool_io">
  <command_interface name="digital_out"/>
  <state_interface name="digital_in"/>
</gpio>
```

**Key Points**

- The `<plugin>` string must match the `name` in the hardware plug-in's pluginlib XML.
- `<param>` entries inside `<hardware>` arrive in the plug-in as `info.hardware_parameters` (string key-value pairs). Entries inside interfaces are available in the per-interface descriptions.
- The `min` and `max` params document limits. Whether they are enforced depends on the component or controller, and it is version-dependent.
- Mock hardware plug-ins (`mock_components/GenericSystem`) echo commands back as state, which makes them good for CI and early development.

---

### The Control Loop

Each cycle of the Controller Manager's real-time thread performs three phases in a fixed order:

1. **read:** every active hardware component refreshes its state interfaces.
2. **update:** every active controller runs `update()` in dependency order.
3. **write:** every active hardware component sends its command interfaces to the device.

```mermaid
sequenceDiagram
    participant CM as Controller Manager
    participant RM as Resource Manager
    participant HW as Hardware Component
    participant C as Active Controllers
    loop every 1 / update_rate seconds
        CM->>RM: read(time, period)
        RM->>HW: read(time, period)
        HW-->>RM: state interfaces refreshed
        CM->>C: update(time, period) in dependency order
        C-->>CM: return_type OK
        CM->>RM: write(time, period)
        RM->>HW: write(time, period)
    end
```

Timing relationships, with $f$ the configured `update_rate`:

$$T_s = \frac{1}{f}$$

For the loop to hold its rate, the total work per cycle must fit in one period:

$$t_{\text{read}} + \sum_{i=1}^{N} t_{\text{update},i} + t_{\text{write}} \le T_s$$

The `period` argument handed to `read`, `update`, and `write` is the measured time since the previous cycle, $\Delta t_k = t_k - t_{k-1}$. Jitter is $j_k = \Delta t_k - T_s$. Controllers that integrate or differentiate should use `period`, not the nominal $T_s$. A discrete PID, for example, is commonly written as:

$$u_k = K_p e_k + K_i \sum_{j=0}^{k} e_j \,\Delta t_j + K_d \frac{e_k - e_{k-1}}{\Delta t_k}$$

where $e_k$ is the error at cycle $k$ and $u_k$ is the value written to a command interface.

If `update()` returns `return_type::ERROR`, the Controller Manager treats the controller as failed and can deactivate it. Hardware `read()` or `write()` errors can likewise move a component toward an error state. Exact fault handling is version-dependent.

---

### Lifecycle Model

Controllers and hardware components both use the managed-node state machine. A controller's `update()` is called only in **Active**. A hardware component's interfaces are generally *available* for commanding only when it is **Active**.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Unconfigured --> Finalized: shutdown
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
```

| Transition | Typical hardware component work | Typical controller work |
| --- | --- | --- |
| `on_init` | Parse `HardwareInfo`, allocate buffers, validate interface definitions | Declare parameters |
| `on_configure` | Open connections, calibrate, read initial state | Read parameters, create subscriptions and publishers |
| `on_activate` | Enable torque or servo, initialize commands to current state | Reset internal state, set safe command values |
| `on_deactivate` | Disable motion, hold or brake | Zero commands, stop publishing |
| `on_cleanup` | Close device connections | Release resources |
| `on_error` | Recover or fail safe | n/a |

**Safe-start pattern:** during `on_activate`, a hardware component should set its command values equal to the measured state. Otherwise, uninitialized commands (for example NaN or zero) can be written to the device on the first cycle and cause a jump.

---

### Configuration and Launch

#### Controller Parameters (YAML)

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
      goal_time: 0.0
```

The top-level key `controller_manager` configures the CM, and each controller reads parameters under a key equal to its **instance name** (here `arm_controller`). The `type` entry is what tells the CM which plug-in to instantiate for that name.

#### Launch File

```python
from launch import LaunchDescription
from launch.substitutions import Command, FindExecutable, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    robot_description = ParameterValue(
        Command([
            FindExecutable(name="xacro"), " ",
            PathJoinSubstitution(
                [FindPackageShare("my_robot_description"), "urdf", "two_dof_arm.urdf.xacro"]
            ),
            " use_mock_hardware:=true",
        ]),
        value_type=str,
    )
    controllers_yaml = PathJoinSubstitution(
        [FindPackageShare("my_robot_bringup"), "config", "controllers.yaml"]
    )

    robot_state_publisher = Node(
        package="robot_state_publisher",
        executable="robot_state_publisher",
        parameters=[{"robot_description": robot_description}],
        output="screen",
    )

    # The CM reads the URDF from the robot_description topic (transient-local QoS)
    # published by robot_state_publisher. Older and newer releases differ in whether
    # a parameter is also accepted, so check your distribution's demos.
    control_node = Node(
        package="controller_manager",
        executable="ros2_control_node",
        parameters=[controllers_yaml],
        remappings=[("~/robot_description", "/robot_description")],
        output="screen",
    )

    spawn_jsb = Node(
        package="controller_manager",
        executable="spawner",
        arguments=["joint_state_broadcaster", "--controller-manager", "/controller_manager"],
    )
    spawn_arm = Node(
        package="controller_manager",
        executable="spawner",
        arguments=["arm_controller", "--controller-manager", "/controller_manager"],
    )

    return LaunchDescription([robot_state_publisher, control_node, spawn_jsb, spawn_arm])
```

The `spawner` executable waits for the CM, loads the named controller, configures it, and activates it. Useful flags include `--param-file`, `--controller-manager-timeout`, and `--unload-on-kill`. A flag to load a controller without activating it exists, and its name differs between releases (`--inactive` in newer ones, `--stopped` in older ones).

---

### Runtime Inspection and Management

```bash
# Hardware and interface inventory
ros2 control list_hardware_components
ros2 control list_hardware_interfaces

# Controllers
ros2 control list_controllers
ros2 control load_controller --set-state active arm_controller
ros2 control set_controller_state arm_controller inactive
ros2 control switch_controllers --deactivate arm_controller --activate other_controller --strict
ros2 control unload_controller arm_controller

# Hardware lifecycle
ros2 control set_hardware_component_state TwoDofArmSystem inactive

# Optional GUI
ros2 run rqt_controller_manager rqt_controller_manager
```

**Output** (illustrative, since column layouts and extra fields vary by version):

```text
$ ros2 control list_hardware_interfaces
command interfaces
	joint1/position [available] [claimed]
	joint2/position [available] [claimed]
state interfaces
	joint1/position
	joint1/velocity
	joint2/position
	joint2/velocity

$ ros2 control list_controllers
joint_state_broadcaster  joint_state_broadcaster/JointStateBroadcaster                active
arm_controller           joint_trajectory_controller/JointTrajectoryController        active
```

Reading the `[claimed]` flag is the quickest way to diagnose "interface already claimed" conflicts.

---

### Controller Switching and Interface Claims

When a controller is activated, the Controller Manager:

1. Retrieves the controller's required command and state interface names.
2. Verifies that each exists and is *available* in the Resource Manager.
3. Verifies that no *other active controller* already holds the command interfaces.
4. Gives hardware components a chance to veto or prepare a **command mode switch** (`prepare_command_mode_switch` / `perform_command_mode_switch`), for example switching a drive from position mode to velocity mode.
5. Loans the interfaces and activates the controller.

`switch_controller` takes lists of controllers to activate and deactivate, together with a *strictness* setting (strict or best-effort). In strict mode, any problem fails the whole request. In best-effort mode, the CM performs the valid parts. Activation and deactivation in a single request are applied together, so you can hand over control of the same joints from controller A to controller B without a gap.

| Situation | Result |
| --- | --- |
| Two controllers request `joint1/position` as a command | Second activation fails (exclusive claim) |
| Two controllers request `joint1/position` as a state | Both succeed |
| Controller names an interface that does not exist | Activation fails |
| Hardware component is not Active | Its command interfaces are unavailable |

---

### Chained Controllers

A **chainable controller** (`controller_interface::ChainableControllerInterface`) exports **reference interfaces** (and, in some versions, additional state interfaces). A second controller can then claim those reference interfaces *as its command interfaces*. This forms cascades such as outer position loop → inner velocity loop → hardware.

```mermaid
flowchart LR
    T["Topic or action command"] --> A["Outer controller (position loop)"]
    A -->|"reference interfaces"| B["Inner controller (velocity loop, chained mode)"]
    B -->|"command interfaces"| H["Hardware component"]
    H -->|"state interfaces"| A
    H -->|"state interfaces"| B
```

Behavior of chaining (version-dependent in detail):

- Reference interface names are prefixed with the exporting controller's instance name, for example `inner_ctrl/velocity`.
- When a downstream controller is activated and claims such an interface, the upstream (inner) controller is switched into **chained mode**. It then takes its reference from the interface instead of from its own ROS subscriptions.
- The CM computes an execution order so that the outer controller's `update()` runs *before* the inner controller's (references are produced before they are consumed).
- Chained-mode switching and ordering errors are common failure points. If the order seems wrong, inspect the chain with `ros2 control list_controllers` (and the chain-viewing command, where your distribution provides one).

Conceptual configuration (illustrative only; parameter names depend on the specific controllers used):

```yaml
outer_ctrl:
  ros__parameters:
    # command interfaces here are the inner controller's reference interfaces
    command_interfaces: ["inner_ctrl/velocity"]

inner_ctrl:
  ros__parameters:
    joints: ["joint1"]
    command_interfaces: ["velocity"]   # real hardware command interface
    state_interfaces: ["velocity"]
```

---

### Writing a Custom Hardware Component

The following `SystemInterface` shows the structure of a hardware plug-in. The "device" is a toy first-order model so the example is self-contained. Replace it with real device I/O in `read()` and `write()`.

> **API note:** the code uses the interface-export style found in Humble-era and compatible releases. Newer distributions change parts of this API (for example automatic export of interfaces from the URDF, a different `on_init` parameter type, and a generalized interface value type). Consult the migration notes for the distribution you target. [Unverified: exact release in which each change landed.]

**Header (`include/my_robot_hw/my_robot_system.hpp`):**

```cpp
#pragma once

#include <string>
#include <vector>

#include "hardware_interface/handle.hpp"
#include "hardware_interface/hardware_info.hpp"
#include "hardware_interface/system_interface.hpp"
#include "hardware_interface/types/hardware_interface_return_values.hpp"
#include "rclcpp/duration.hpp"
#include "rclcpp/time.hpp"
#include "rclcpp_lifecycle/state.hpp"

namespace my_robot_hw
{
class MyRobotSystem : public hardware_interface::SystemInterface
{
public:
  hardware_interface::CallbackReturn on_init(
    const hardware_interface::HardwareInfo & info) override;

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;

  hardware_interface::CallbackReturn on_activate(
    const rclcpp_lifecycle::State & previous_state) override;
  hardware_interface::CallbackReturn on_deactivate(
    const rclcpp_lifecycle::State & previous_state) override;

  hardware_interface::return_type read(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;
  hardware_interface::return_type write(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

private:
  std::string serial_port_;
  std::vector<double> hw_positions_;
  std::vector<double> hw_velocities_;
  std::vector<double> hw_commands_;
};
}  // namespace my_robot_hw
```

**Source (`src/my_robot_system.cpp`):**

```cpp
#include "my_robot_hw/my_robot_system.hpp"

#include <cmath>
#include <limits>

#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "pluginlib/class_list_macros.hpp"
#include "rclcpp/logger.hpp"
#include "rclcpp/logging.hpp"

namespace my_robot_hw
{
namespace
{
rclcpp::Logger logger() {return rclcpp::get_logger("MyRobotSystem");}
}  // namespace

hardware_interface::CallbackReturn MyRobotSystem::on_init(
  const hardware_interface::HardwareInfo & info)
{
  if (
    hardware_interface::SystemInterface::on_init(info) !=
    hardware_interface::CallbackReturn::SUCCESS)
  {
    return hardware_interface::CallbackReturn::ERROR;
  }

  const auto it = info_.hardware_parameters.find("serial_port");
  if (it == info_.hardware_parameters.end()) {
    RCLCPP_FATAL(logger(), "Missing required hardware parameter 'serial_port'");
    return hardware_interface::CallbackReturn::ERROR;
  }
  serial_port_ = it->second;

  const auto n = info_.joints.size();
  hw_positions_.assign(n, std::numeric_limits<double>::quiet_NaN());
  hw_velocities_.assign(n, std::numeric_limits<double>::quiet_NaN());
  hw_commands_.assign(n, std::numeric_limits<double>::quiet_NaN());

  // Validate that the URDF matches what this driver supports.
  for (const auto & joint : info_.joints) {
    if (
      joint.command_interfaces.size() != 1 ||
      joint.command_interfaces[0].name != hardware_interface::HW_IF_POSITION)
    {
      RCLCPP_FATAL(logger(), "Joint '%s' must have exactly one 'position' command interface",
        joint.name.c_str());
      return hardware_interface::CallbackReturn::ERROR;
    }
  }
  return hardware_interface::CallbackReturn::SUCCESS;
}

std::vector<hardware_interface::StateInterface> MyRobotSystem::export_state_interfaces()
{
  std::vector<hardware_interface::StateInterface> interfaces;
  for (size_t i = 0; i < info_.joints.size(); ++i) {
    interfaces.emplace_back(
      info_.joints[i].name, hardware_interface::HW_IF_POSITION, &hw_positions_[i]);
    interfaces.emplace_back(
      info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &hw_velocities_[i]);
  }
  return interfaces;
}

std::vector<hardware_interface::CommandInterface> MyRobotSystem::export_command_interfaces()
{
  std::vector<hardware_interface::CommandInterface> interfaces;
  for (size_t i = 0; i < info_.joints.size(); ++i) {
    interfaces.emplace_back(
      info_.joints[i].name, hardware_interface::HW_IF_POSITION, &hw_commands_[i]);
  }
  return interfaces;
}

hardware_interface::CallbackReturn MyRobotSystem::on_activate(const rclcpp_lifecycle::State &)
{
  // TODO: open serial_port_, enable drives, read the true initial pose.
  for (size_t i = 0; i < hw_positions_.size(); ++i) {
    if (std::isnan(hw_positions_[i])) {hw_positions_[i] = 0.0;}
    hw_velocities_[i] = 0.0;
    hw_commands_[i] = hw_positions_[i];  // safe start: command == state
  }
  RCLCPP_INFO(logger(), "Activated on %s", serial_port_.c_str());
  return hardware_interface::CallbackReturn::SUCCESS;
}

hardware_interface::CallbackReturn MyRobotSystem::on_deactivate(const rclcpp_lifecycle::State &)
{
  // TODO: disable drives and close the device.
  return hardware_interface::CallbackReturn::SUCCESS;
}

hardware_interface::return_type MyRobotSystem::read(
  const rclcpp::Time &, const rclcpp::Duration & period)
{
  const double dt = period.seconds();
  constexpr double alpha = 0.2;  // toy first-order lag standing in for a real device
  for (size_t i = 0; i < hw_positions_.size(); ++i) {
    const double new_pos = hw_positions_[i] + alpha * (hw_commands_[i] - hw_positions_[i]);
    hw_velocities_[i] = dt > 0.0 ? (new_pos - hw_positions_[i]) / dt : 0.0;
    hw_positions_[i] = new_pos;
  }
  return hardware_interface::return_type::OK;
}

hardware_interface::return_type MyRobotSystem::write(
  const rclcpp::Time &, const rclcpp::Duration &)
{
  // TODO: send hw_commands_ to the device (non-blocking, bounded time).
  return hardware_interface::return_type::OK;
}
}  // namespace my_robot_hw

PLUGINLIB_EXPORT_CLASS(my_robot_hw::MyRobotSystem, hardware_interface::SystemInterface)
```

**Plugin description (`my_robot_hw.xml`):**

```xml
<library path="my_robot_hw">
  <class name="my_robot_hw/MyRobotSystem"
         type="my_robot_hw::MyRobotSystem"
         base_class_type="hardware_interface::SystemInterface">
    <description>Example System hardware component.</description>
  </class>
</library>
```

**`CMakeLists.txt` essentials:**

```cmake
cmake_minimum_required(VERSION 3.16)
project(my_robot_hw)

find_package(ament_cmake REQUIRED)
find_package(hardware_interface REQUIRED)
find_package(pluginlib REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)

add_library(my_robot_hw SHARED src/my_robot_system.cpp)
target_include_directories(my_robot_hw PUBLIC
  "$<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>"
  "$<INSTALL_INTERFACE:include/${PROJECT_NAME}>")
ament_target_dependencies(my_robot_hw PUBLIC
  hardware_interface pluginlib rclcpp rclcpp_lifecycle)

pluginlib_export_plugin_description_file(hardware_interface my_robot_hw.xml)

install(DIRECTORY include/ DESTINATION include/${PROJECT_NAME})
install(TARGETS my_robot_hw
  ARCHIVE DESTINATION lib LIBRARY DESTINATION lib RUNTIME DESTINATION bin)

ament_package()
```

`package.xml` needs `<depend>` entries for `hardware_interface`, `pluginlib`, `rclcpp`, and `rclcpp_lifecycle`, plus `ament_cmake` as the build tool.

---

### Writing a Custom Controller

The following controller subscribes to a `Float64MultiArray` topic and forwards each value, clamped to $[-v_{max}, v_{max}]$, to velocity command interfaces. It demonstrates the standard pattern: parameters in `on_init`, wiring in `on_configure`, a real-time buffer between the subscription callback and `update()`, and interface loans accessed in `update()`.

**Header (`include/my_controllers/clamped_forward_controller.hpp`):**

```cpp
#pragma once

#include <memory>
#include <string>
#include <vector>

#include "controller_interface/controller_interface.hpp"
#include "rclcpp/subscription.hpp"
#include "realtime_tools/realtime_buffer.h"  // newer releases use the .hpp header
#include "std_msgs/msg/float64_multi_array.hpp"

namespace my_controllers
{
class ClampedForwardController : public controller_interface::ControllerInterface
{
public:
  using Msg = std_msgs::msg::Float64MultiArray;

  controller_interface::CallbackReturn on_init() override;
  controller_interface::InterfaceConfiguration command_interface_configuration() const override;
  controller_interface::InterfaceConfiguration state_interface_configuration() const override;

  controller_interface::CallbackReturn on_configure(
    const rclcpp_lifecycle::State & previous_state) override;
  controller_interface::CallbackReturn on_activate(
    const rclcpp_lifecycle::State & previous_state) override;
  controller_interface::CallbackReturn on_deactivate(
    const rclcpp_lifecycle::State & previous_state) override;

  controller_interface::return_type update(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

private:
  std::vector<std::string> joint_names_;
  double max_abs_{1.0};
  realtime_tools::RealtimeBuffer<std::shared_ptr<Msg>> rt_command_;
  rclcpp::Subscription<Msg>::SharedPtr command_sub_;
};
}  // namespace my_controllers
```

**Source (`src/clamped_forward_controller.cpp`):**

```cpp
#include "my_controllers/clamped_forward_controller.hpp"

#include <algorithm>
#include <exception>

#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "pluginlib/class_list_macros.hpp"

namespace my_controllers
{
controller_interface::CallbackReturn ClampedForwardController::on_init()
{
  try {
    get_node()->declare_parameter<std::vector<std::string>>(
      "joints", std::vector<std::string>{});
    get_node()->declare_parameter<double>("max_abs", 1.0);
  } catch (const std::exception & e) {
    RCLCPP_ERROR(get_node()->get_logger(), "Exception in on_init: %s", e.what());
    return CallbackReturn::ERROR;
  }
  return CallbackReturn::SUCCESS;
}

controller_interface::InterfaceConfiguration
ClampedForwardController::command_interface_configuration() const
{
  controller_interface::InterfaceConfiguration config;
  config.type = controller_interface::interface_configuration_type::INDIVIDUAL;
  for (const auto & joint : joint_names_) {
    config.names.push_back(joint + "/" + hardware_interface::HW_IF_VELOCITY);
  }
  return config;
}

controller_interface::InterfaceConfiguration
ClampedForwardController::state_interface_configuration() const
{
  return {controller_interface::interface_configuration_type::NONE};
}

controller_interface::CallbackReturn ClampedForwardController::on_configure(
  const rclcpp_lifecycle::State &)
{
  joint_names_ = get_node()->get_parameter("joints").as_string_array();
  max_abs_ = get_node()->get_parameter("max_abs").as_double();

  if (joint_names_.empty()) {
    RCLCPP_ERROR(get_node()->get_logger(), "Parameter 'joints' must not be empty");
    return CallbackReturn::ERROR;
  }

  // Non-RT thread: store the newest message; RT thread: read it in update().
  command_sub_ = get_node()->create_subscription<Msg>(
    "~/commands", rclcpp::SystemDefaultsQoS(),
    [this](const std::shared_ptr<Msg> msg) {rt_command_.writeFromNonRT(msg);});

  return CallbackReturn::SUCCESS;
}

controller_interface::CallbackReturn ClampedForwardController::on_activate(
  const rclcpp_lifecycle::State &)
{
  rt_command_.writeFromNonRT(std::shared_ptr<Msg>());  // discard stale commands
  for (auto & command : command_interfaces_) {
    command.set_value(0.0);                             // safe start
  }
  return CallbackReturn::SUCCESS;
}

controller_interface::CallbackReturn ClampedForwardController::on_deactivate(
  const rclcpp_lifecycle::State &)
{
  for (auto & command : command_interfaces_) {
    command.set_value(0.0);
  }
  // Releasing loaned interfaces is done in the controller on some releases and
  // automatically by the base class on others. Check your distribution.
  return CallbackReturn::SUCCESS;
}

controller_interface::return_type ClampedForwardController::update(
  const rclcpp::Time &, const rclcpp::Duration &)
{
  const auto cmd = *rt_command_.readFromRT();  // copies a shared_ptr, no allocation
  if (!cmd || cmd->data.size() != command_interfaces_.size()) {
    return controller_interface::return_type::OK;  // nothing valid yet: hold last value
  }
  for (size_t i = 0; i < command_interfaces_.size(); ++i) {
    command_interfaces_[i].set_value(std::clamp(cmd->data[i], -max_abs_, max_abs_));
  }
  return controller_interface::return_type::OK;
}
}  // namespace my_controllers

PLUGINLIB_EXPORT_CLASS(
  my_controllers::ClampedForwardController, controller_interface::ControllerInterface)
```

**Plugin description (`controller_plugins.xml`) and CMake export:**

```xml
<library path="my_controllers">
  <class name="my_controllers/ClampedForwardController"
         type="my_controllers::ClampedForwardController"
         base_class_type="controller_interface::ControllerInterface">
    <description>Forwards clamped velocity commands.</description>
  </class>
</library>
```

```cmake
pluginlib_export_plugin_description_file(controller_interface controller_plugins.xml)
```

**Using it:**

```yaml
controller_manager:
  ros__parameters:
    update_rate: 200
    wheel_vel_controller:
      type: my_controllers/ClampedForwardController

wheel_vel_controller:
  ros__parameters:
    joints: [left_wheel_joint, right_wheel_joint]
    max_abs: 5.0
```

```bash
ros2 run controller_manager spawner wheel_vel_controller
ros2 topic pub --once /wheel_vel_controller/commands std_msgs/msg/Float64MultiArray "{data: [2.0, 9.0]}"
# right wheel is clamped to 5.0
```

Controller parameter handling is increasingly done with the `generate_parameter_library` tool (declarative YAML schema with validation), which is what many controllers in ros2_controllers use. It is optional.

---

### Real-Time Design

| Practice | Rationale |
| --- | --- |
| Keep `read`, `update`, and `write` free of heap allocation, unbounded locks, blocking I/O, and logging | Prevents unbounded latency and priority inversion |
| Preallocate all buffers in `on_configure` / `on_init` | Moves allocation off the hot path |
| Exchange data with ROS callbacks through `realtime_tools::RealtimeBuffer`, `RealtimePublisher`, or similar lock-free structures | Keeps RT and non-RT threads decoupled |
| Never block in `read()` or `write()` waiting for a device | A missed deadline degrades every controller; use timeouts or asynchronous patterns |
| Use `period` rather than a hard-coded sample time | Compensates for jitter |
| Run on a PREEMPT_RT kernel, grant RT permissions, and set `thread_priority` | Required for hard timing guarantees |

Granting RT scheduling rights to the user running the control node is typically done with a limits configuration such as the following (group name and values are site-specific):

```text
# /etc/security/limits.d/ros-rt.conf
@realtime soft rtprio 99
@realtime soft memlock unlimited
@realtime hard rtprio 99
@realtime hard memlock unlimited
```

[Inference: whether control-loop jitter is acceptable depends on kernel configuration, hardware, CPU isolation, and the load of the specific system. Measure it for your deployment rather than assuming a figure.]

---

### Simulation and Hardware Portability

The same controller YAML works across targets. Only the `<hardware><plugin>` entry changes.

| Target | Typical plug-in or approach |
| --- | --- |
| Unit and CI testing | `mock_components/GenericSystem` (named `fake_components/GenericSystem` in older releases) |
| Gazebo simulation | A simulator-specific ros2_control plug-in (`gazebo_ros2_control`, `ign_ros2_control`, or `gz_ros2_control` depending on simulator generation). It embeds a Controller Manager inside the simulator process |
| Real robot | A vendor or custom hardware plug-in, for example one like `MyRobotSystem` above |

In simulation, the `use_sim_time` parameter must be consistent across the Controller Manager, controllers, and other nodes so that the `time` and `period` passed to `update()` are meaningful.

---

### Package and Repository Map

| Repository / Package | Contents |
| --- | --- |
| `ros2_control` repo: `hardware_interface` | Hardware component base classes, interfaces, Resource Manager |
| `ros2_control` repo: `controller_interface` | `ControllerInterface`, `ChainableControllerInterface`, interface configuration types |
| `ros2_control` repo: `controller_manager` | `ros2_control_node`, `spawner`, services, scripts |
| `ros2_control` repo: `transmission_interface` | Transmission loaders and types (simple, differential, four-bar) |
| `ros2_control` repo: `joint_limits` | Joint limit structures and limiter helpers |
| `ros2_control` repo: `ros2controlcli` | The `ros2 control` command-line verbs |
| `ros2_control` repo: `rqt_controller_manager` | GUI for controller and hardware management |
| `ros2_controllers` repo | Reference controllers and broadcasters |
| `realtime_tools` repo | Real-time-safe buffers, publishers, and thread helpers |
| `control_toolbox` repo | PID, filters, and other building blocks |
| `ros2_control_demos` repo | Working example robots and launch files (a good starting reference) |

Repository layouts evolve, so confirm current package locations in the project documentation.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Controller fails to activate with an unavailable-interface error | Interface name mismatch (joint name, interface name) or hardware component not Active | Compare `ros2 control list_hardware_interfaces` output with the controller's configured names |
| Controller fails to activate with a claim conflict | Another active controller already holds the command interface | Deactivate that controller first, or switch both in one `switch_controller` request |
| `ros2_control_node` waits or errors about the robot description | URDF topic or parameter missing or not remapped; transient-local QoS mismatch | Check that `robot_state_publisher` is running and the remapping to `robot_description` is correct |
| Plug-in not found | Missing `pluginlib_export_plugin_description_file`, wrong `base_class_type`, or workspace not sourced | Verify plugin XML, rebuild, and re-source the workspace |
| Robot jumps at activation | Command interfaces uninitialized or not equal to current state | Initialize commands to state in `on_activate` |
| Large timing jitter or missed cycles | Blocking I/O or logging in the loop, no RT kernel or priority, `update_rate` too high | Move I/O out of the RT path, tune priority and affinity, lower rate |
| Joint states missing in RViz or TF | `joint_state_broadcaster` not spawned | Spawn it, and confirm `robot_state_publisher` sees `/joint_states` |
| Spawner times out | CM not running or namespaced differently | Pass the correct `--controller-manager` path |
| Multi-robot setups collide | Shared names and namespaces | Run each CM in its own namespace and point spawners at it |

---

### Testing Strategy

- **Hardware component unit tests:** instantiate the component through the Resource Manager with a test URDF and exercise the lifecycle plus `read`/`write`. The `ros2_control_test_assets` package provides ready-made test robot descriptions.
- **Controller unit tests:** load the controller with test interfaces, call `configure`, `activate`, and `update`, and assert the command values. The ros2_controllers repository demonstrates this pattern.
- **Integration tests:** use `launch_testing` to start the Controller Manager with mock hardware, spawn controllers, publish a command, and assert on `/joint_states`.
- **Hardware-in-the-loop:** keep this as a separate, optional pipeline so the main CI stays hermetic.

---

**Conclusion**

ros2_control makes robot control modular by splitting responsibilities along clear lines. Hardware plug-ins expose named state and command interfaces, controllers consume and produce those interfaces, the Resource Manager arbitrates ownership, and the Controller Manager runs the real-time read → update → write loop and exposes management services. Because the contract between controllers and hardware is only a set of interface names, the same controller configuration moves between mock hardware, simulation, and real robots. Chainable controllers extend the model to cascaded control, and the lifecycle model provides safe start-up and shutdown. Practical mastery comes from understanding interface naming and claiming, writing real-time-safe `update`, `read`, and `write` code, and checking API details against the distribution you deploy on.

**Related Topics**

- `ros2_controllers` catalog: `joint_trajectory_controller`, `diff_drive_controller`, `admittance_controller`, `pid_controller`
- Controller chaining in depth and chain visualization tooling
- `realtime_tools` (RealtimeBuffer, RealtimePublisher) and PREEMPT_RT kernel setup
- `generate_parameter_library` for typed, validated controller parameters
- `transmission_interface` and `joint_limits` (gear ratios, kinematic couplings, limit enforcement)
- Asynchronous hardware components and per-controller update rates (version-dependent)
- Simulator integration: Gazebo ros2_control plug-ins and `mock_components` options
- MoveIt 2 and Nav2 integration with ros2_control controllers
- Industrial fieldbus drivers (EtherCAT, CAN/CANopen) as ros2_control hardware components
- Diagnostics and safety patterns for hardware components (watchdogs, error recovery, `on_error`)

**Next Steps**

1. Clone the `ros2_control_demos` repository for your ROS 2 distribution, run its simplest example, and inspect interfaces and controllers with the `ros2 control` CLI.
2. Write a mock-hardware URDF for a robot of your own and spawn `joint_state_broadcaster` plus a trajectory or forward-command controller.
3. Implement a minimal `SystemInterface` plug-in for a real or simulated device, using the safe-start pattern.
4. Implement the custom controller above, add a `launch_testing` integration test, and measure loop timing at your target `update_rate`.
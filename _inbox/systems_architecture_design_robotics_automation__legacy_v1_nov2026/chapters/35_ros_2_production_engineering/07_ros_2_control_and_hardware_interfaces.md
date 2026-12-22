## ROS 2 Control and Hardware Interfaces


### Overview

**ros2_control** is the framework that connects ROS 2 software to physical (or simulated) actuators and sensors with a standardized, real-time-oriented architecture. It separates *what to command* (controllers) from *how to talk to the device* (hardware components) through a shared registry of typed **interfaces**.

The framework has three layers:

1. **Hardware components** are plugins that wrap a driver for a motor controller, fieldbus, sensor, or simulator. They expose **state interfaces** (measured values) and **command interfaces** (setpoints).
2. **Resource Manager** loads hardware components from the robot description, owns every interface, tracks which command interfaces are claimed, and drives each component's lifecycle.
3. **Controller Manager** (the `ros2_control_node` executable) loads controller plugins, runs the periodic `read → update → write` loop, and exposes services for loading, configuring, activating, and switching controllers.

A **lifecycle managed node** is a ROS 2 node with a standardized state machine (`Unconfigured`, `Inactive`, `Active`, `Finalized`) whose transitions run user-defined callbacks (`on_configure`, `on_activate`, `on_deactivate`, `on_cleanup`, `on_shutdown`, `on_error`). Both controllers and hardware components follow this model, so resource acquisition, power-up, and teardown are explicit and externally controllable.

**Key Points**

- Controllers and hardware components are **C++ plugins loaded into one process** (`ros2_control_node`) via `pluginlib`. They exchange data through raw in-process pointers, not through ROS topics, so the control path avoids serialization and middleware latency.
- Hardware abstraction is declared in the robot description (URDF/xacro) inside `<ros2_control>` tags, which lets the same controller configuration run against real hardware, a mock, or a simulator by swapping one plugin name.
- The control loop runs at a fixed `update_rate`. Everything inside `read()`, `update()`, and `write()` must be bounded and non-blocking.
- ROS topics, actions, and services (for example `cmd_vel` or `FollowJointTrajectory`) are handled at the **edge** of each controller and are bridged into the real-time loop through real-time-safe buffers.
- The framework's API has changed across ROS 2 distributions (Humble, Iron, Jazzy, Kilted, and newer). Code samples below target the Humble-to-Jazzy generation of the API, and a compatibility table lists known differences. Always verify against the release you deploy.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 570" font-family="sans-serif" font-size="13" role="img">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">ros2_control Architecture (svg_diagram)</text>
<rect x="20" y="42" width="760" height="48" rx="10" fill="#4c8bf5" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="400" y="72" text-anchor="middle" fill="currentColor">Clients: MoveIt, Nav2, teleoperation, UIs (ROS topics, actions, services)</text>
<line x1="400" y1="90" x2="400" y2="125" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<rect x="20" y="125" width="760" height="270" rx="12" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="400" y="147" text-anchor="middle" font-weight="bold" fill="currentColor">ros2_control_node process (Controller Manager, periodic read / update / write loop)</text>
<rect x="40" y="162" width="320" height="215" rx="10" fill="#30a46c" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="200" y="183" text-anchor="middle" font-weight="bold" fill="currentColor">Controllers (plugins)</text>
<rect x="60" y="195" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="200" y="217" text-anchor="middle" fill="currentColor">JointTrajectoryController</text>
<rect x="60" y="238" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="200" y="260" text-anchor="middle" fill="currentColor">DiffDriveController / forward controllers</text>
<rect x="60" y="281" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="200" y="303" text-anchor="middle" fill="currentColor">Broadcasters (joint state, IMU, F/T)</text>
<rect x="60" y="324" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="200" y="346" text-anchor="middle" fill="currentColor">Custom and chained controllers</text>
<rect x="440" y="162" width="320" height="215" rx="10" fill="#f5a623" fill-opacity="0.14" stroke="currentColor" stroke-width="1.5" />
<text x="600" y="183" text-anchor="middle" font-weight="bold" fill="currentColor">Resource Manager</text>
<rect x="460" y="195" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="600" y="217" text-anchor="middle" fill="currentColor">State interfaces (shared, read-only)</text>
<rect x="460" y="238" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="600" y="260" text-anchor="middle" fill="currentColor">Command interfaces (exclusive claim)</text>
<rect x="460" y="281" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="600" y="303" text-anchor="middle" fill="currentColor">Component lifecycle and availability</text>
<rect x="460" y="324" width="280" height="34" rx="7" fill="none" stroke="currentColor" />
<text x="600" y="346" text-anchor="middle" fill="currentColor">Parsed from robot_description</text>
<line x1="360" y1="250" x2="440" y2="250" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<line x1="440" y1="275" x2="360" y2="275" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<text x="400" y="242" text-anchor="middle" font-size="11" fill="currentColor">loan</text>
<line x1="600" y1="395" x2="600" y2="425" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<line x1="640" y1="425" x2="640" y2="395" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<rect x="20" y="425" width="760" height="50" rx="10" fill="#8e8e93" fill-opacity="0.18" stroke="currentColor" stroke-width="1.5" />
<text x="400" y="456" text-anchor="middle" fill="currentColor">Hardware components (plugins): System | Actuator | Sensor (read() and write())</text>
<line x1="600" y1="475" x2="600" y2="505" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<line x1="640" y1="505" x2="640" y2="475" stroke="currentColor" stroke-width="1.5" marker-end="url(#rcarr)" />
<rect x="20" y="505" width="760" height="48" rx="10" fill="#e5484d" fill-opacity="0.12" stroke="currentColor" stroke-width="1.5" />
<text x="400" y="535" text-anchor="middle" fill="currentColor">Drivers and devices: CAN, EtherCAT, serial, USB, GPIO, simulators</text>
</svg>

#### Component Responsibilities

| Component | Executable or Package | Responsibility |
| --- | --- | --- |
| Controller Manager | `controller_manager` (`ros2_control_node`) | Runs the control loop, loads and manages controllers, exposes services and the CLI back end |
| Resource Manager | `hardware_interface` | Loads components, owns interfaces, tracks claims, manages component lifecycle |
| Hardware components | `hardware_interface` plugins (custom or vendor) | Talk to the device: `read()` fills state, `write()` sends commands |
| Controllers | `controller_interface` plugins, `ros2_controllers` | Compute commands from references and state; publish diagnostics and feedback |
| Transmission interface | `transmission_interface` | Convert between actuator space and joint space (gear ratios, differentials) |
| Mock and simulation systems | `mock_components`, `gz_ros2_control` | Stand-ins for real hardware in tests and simulation |
| Spawner and CLI | `controller_manager` (`spawner`), `ros2controlcli` | Load, configure, activate, and inspect controllers and hardware |

#### Why a Shared Interface Registry

| Design Choice | Benefit | Consequence |
| --- | --- | --- |
| Controllers never talk to drivers directly | Controllers are portable across robots and simulators | Every device must be modeled as named interfaces |
| Command interfaces are **claimed exclusively** | Two controllers cannot command the same joint at once | Switching controllers requires a coordinated deactivate and activate |
| State interfaces are **shared** | Many readers (controllers, broadcasters) access one measurement | Readers must not modify state |
| Interfaces are plain in-process values | No serialization, minimal latency | A plugin crash takes down the whole controller manager process |
| Hardware described in URDF | One source of truth for kinematics and hardware wiring | Description errors surface at startup, so validate in `on_init` |

### Interface Model

Every value exchanged between a controller and hardware is an **interface**, identified by `<prefix>/<interface_name>`, where the prefix is a joint, sensor, or GPIO name.

| Kind | Direction | Sharing | Example Names |
| --- | --- | --- | --- |
| State interface | Hardware → controllers | Many readers | `joint1/position`, `joint1/velocity`, `imu/orientation.x` |
| Command interface | Controllers → hardware | One claimant at a time | `joint1/velocity`, `joint1/effort`, `gripper/position` |
| Reference interface | Following controller → preceding controller (chaining) | Claimed like command interfaces | `pid_left/velocity` (naming is controller-specific) |

Standard interface name constants in `hardware_interface` include `HW_IF_POSITION`, `HW_IF_VELOCITY`, `HW_IF_ACCELERATION`, and `HW_IF_EFFORT`. Sensor names such as `orientation.x`, `angular_velocity.z`, `linear_acceleration.x`, `force.x`, and `torque.z` are used by the semantic sensor components and broadcasters. Custom names (for example `temperature` or `digital_out1`) are allowed for non-standard data.

**Loaning.** Controllers request interfaces in `command_interface_configuration()` and `state_interface_configuration()`. The controller manager **loans** them as `LoanedCommandInterface` and `LoanedStateInterface` objects. The loan ends when the controller deactivates, which releases the exclusive claim.

**Availability.** An interface can be *available* or *unavailable*, and *claimed* or *free*. Command interfaces of a hardware component that is not `Active` are typically reported unavailable, so controllers that need them cannot activate. Inspect with:

```bash
ros2 control list_hardware_interfaces
```

**Data type.** Interfaces historically carry `double` values. Recent releases generalize handles (for example, boolean values for GPIO interfaces) and change the access API. See the compatibility table.

### Hardware Components

#### Component Types

| Type | Base Class | Exports | Typical Use |
| --- | --- | --- | --- |
| Actuator | `hardware_interface::ActuatorInterface` | State and command interfaces for **one** joint | A single smart servo or drive |
| Sensor | `hardware_interface::SensorInterface` | **State interfaces only** | IMU, force-torque sensor, encoder, range finder |
| System | `hardware_interface::SystemInterface` | State and command interfaces for **many** joints, sensors, and GPIOs | A multi-joint arm, a mobile base with a shared bus, a gripper plus tool IO |

A **GPIO** is a generic input or output point that can appear inside any of these component types (and in the URDF as a `<gpio>` entry), used for digital or analog IO, tool changers, brakes, and similar signals.

Choose **System** when the hardware has a shared communication bus or when joints must be read and written together (a single frame carrying all joint data). Choose **Actuator** or **Sensor** when each device is independently addressable and you want to reuse the same plugin for each instance.

#### Lifecycle and Behavior per State

| State | Communication | `read()` Called | `write()` Called | Command Interfaces |
| --- | --- | --- | --- | --- |
| `Unconfigured` | Not established | No | No | Not available |
| `Inactive` | Established, device configured, power stage off | Yes | No | Typically not usable for controllers |
| `Active` | Established, actuators energized | Yes | Yes | Available and claimable |
| `Finalized` | Closed | No | No | Gone |

> Exact availability rules and which calls occur in each state may vary by release. Verify the semantics in the documentation for the distribution in use.

The usual resource mapping:

| Callback | Responsibility |
| --- | --- |
| `on_init` | Parse and validate `HardwareInfo` (joints, interfaces, parameters). No device access. |
| `on_configure` | Open ports, discover devices, read initial state, allocate buffers. Return `FAILURE` for a retryable problem. |
| `on_activate` | Zero the commands, release brakes, enable motor power, start any command stream. |
| `on_deactivate` | Command zero or a safe state, disable power, engage brakes. |
| `on_cleanup` | Close ports and free buffers. |
| `on_shutdown` | Release everything from any state (must be idempotent). |
| `on_error` | Reset to a safe state; return `SUCCESS` to land in `Unconfigured`, otherwise `Finalized`. |

#### Read and Write Contract

```cpp
hardware_interface::return_type read(const rclcpp::Time & time, const rclcpp::Duration & period);
hardware_interface::return_type write(const rclcpp::Time & time, const rclcpp::Duration & period);
```

| Return Value | Meaning |
| --- | --- |
| `return_type::OK` | The cycle succeeded |
| `return_type::ERROR` | A fault occurred. The component goes through its error handling, and controllers that depend on it are deactivated. |

Newer releases add further return values (for example, a value that requests deactivation instead of an error). [Unverified] The exact release in which each addition landed. Consult the release notes.

Contract rules:

- `read()` must refresh **every** exported state interface, and `write()` must send the current command interface values.
- Both are called from the real-time loop. They must return within a small, bounded time, so use timeouts on every device call and never wait indefinitely.
- Tolerate transient glitches (a single missed frame) by holding the last state, and escalate to `ERROR` only after a defined number of consecutive failures.
- Validate commands before sending: reject non-finite values and clamp to device limits.

#### Command Mode Switching

Some hardware supports several control modes (position, velocity, effort) and can only run one per joint at a time. A System or Actuator implements two hooks:

- `prepare_command_mode_switch(start_interfaces, stop_interfaces)` validates a requested switch. Return `ERROR` to reject it.
- `perform_command_mode_switch(start_interfaces, stop_interfaces)` applies the mode change on the device.

The controller manager calls them when a controller that claims a different interface type is activated or deactivated. Use them to avoid, for example, running a position controller on a joint that is configured in torque mode.

#### Asynchronous Hardware Components

Slow or non-deterministic devices (a USB bus with variable latency, a network API) can stall the main control loop. Recent releases let a component run its `read()` and `write()` in a **separate thread** at its own rate, decoupled from the controller manager loop. Configuration lives on the `<ros2_control>` tag in the description (attributes for asynchronous execution, read and write rate, and thread priority).

| Aspect | Synchronous | Asynchronous |
| --- | --- | --- |
| Timing | Executes inside the controller loop | Executes in its own thread |
| Latency impact | Slow I/O delays every controller | Controllers see the most recently completed read |
| Data age | Fresh at each cycle | Up to one component period stale |
| Complexity | Low | Requires care with thread safety and priorities |

Attribute names and availability are version-dependent. Verify them in the documentation for the release in use.

#### API Compatibility Across Distributions

| Aspect | Humble to Jazzy-era | Newer releases |
| --- | --- | --- |
| `on_init` argument | `const hardware_interface::HardwareInfo &` | A params struct that carries `HardwareInfo` and additional context |
| Exporting interfaces | Override `export_state_interfaces()` and `export_command_interfaces()` returning vectors of handles built from pointers to member variables | Interfaces can be exported automatically from the URDF, with accessors such as `get_state`, `set_state`, `get_command`, `set_command`, and with `on_export_*` hooks for customization |
| Controller value access | `get_value()` and `set_value(value)` on loaned interfaces | `get_optional()` and a `set_value` that reports success |
| Robot description to the controller manager | Parameter on `ros2_control_node` | Subscription to the `robot_description` topic (parameter support varies) |
| `DiffDriveController` input | `geometry_msgs/Twist` | `geometry_msgs/TwistStamped` |
| Mock hardware plugin | `mock_components/GenericSystem` (earlier: `fake_components`) | `mock_components/GenericSystem` |
| Gazebo integration | `ign_ros2_control` (Ignition), `gazebo_ros2_control` (Classic) | `gz_ros2_control` (Gazebo Sim) |
| Real-time helper headers | `realtime_tools/*.h` | `realtime_tools/*.hpp` (the `.h` headers deprecated) |

> [Unverified] The exact release in which each change landed. Treat this table as a map of what to check, and consult the release notes and migration guides for your distribution.

### Describing Hardware in the Robot Description

Hardware is declared in URDF (typically xacro) inside `<ros2_control>`. The robot state publisher, the controller manager, and the resource manager all read from this single description.

**Example**

```xml
<ros2_control name="DiffBot" type="system">
  <hardware>
    <plugin>diffbot_hardware/DiffBotSystem</plugin>
    <param name="serial_port">/dev/ttyACM0</param>
    <param name="baud_rate">115200</param>
    <param name="encoder_cpr">1440</param>
    <param name="max_wheel_speed">20.0</param>
  </hardware>

  <joint name="left_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-20.0</param>
      <param name="max">20.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>

  <joint name="right_wheel_joint">
    <command_interface name="velocity">
      <param name="min">-20.0</param>
      <param name="max">20.0</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>

  <sensor name="imu">
    <state_interface name="orientation.x"/>
    <state_interface name="orientation.y"/>
    <state_interface name="orientation.z"/>
    <state_interface name="orientation.w"/>
  </sensor>

  <gpio name="tool_io">
    <command_interface name="digital_out1"/>
    <state_interface name="digital_in1"/>
  </gpio>
</ros2_control>
```

| Element | Purpose |
| --- | --- |
| `<ros2_control name type>` | One hardware component. `type` is `system`, `actuator`, or `sensor`. A URDF can contain several. |
| `<hardware><plugin>` | Plugin class name registered with `pluginlib` |
| `<hardware><param>` | Free-form string parameters delivered to the component in `info_.hardware_parameters` |
| `<joint>` | A joint the component controls or measures. The name must match a joint in the kinematic tree. |
| `<command_interface>` / `<state_interface>` | Interfaces exported for that joint. Optional `<param>` children (for example `min`, `max`, `initial_value`) arrive in the joint's interface info. |
| `<sensor>` | A sensor with state interfaces only |
| `<gpio>` | A general-purpose IO group |

Multiple robots or tools can be described by using an xacro `prefix` argument on every joint and component name, which keeps interface names unique.

**Swapping real hardware for a mock.** Select the plugin with an xacro argument, and keep the joint and interface declarations identical:

```xml
<xacro:if value="$(arg use_mock_hardware)">
  <plugin>mock_components/GenericSystem</plugin>
</xacro:if>
<xacro:unless value="$(arg use_mock_hardware)">
  <plugin>diffbot_hardware/DiffBotSystem</plugin>
  <param name="serial_port">/dev/ttyACM0</param>
</xacro:unless>
```

The mock system echoes commands back as state (and can integrate velocity commands into position, or simulate simple dynamics, depending on its parameters). This lets the complete controller and launch stack be tested without a robot.

**Joint limits.** Limits declared in the description are visible to components through `HardwareInfo`, and the `joint_limits` package provides reusable limiters. Enforcement is performed by the component or by controllers that implement it, so do not assume a limit declared in the URDF is applied automatically.

### Controller Manager

#### Control Loop

At each cycle of period $T = 1/f_{cm}$, where $f_{cm}$ is `update_rate`, the controller manager performs:

1. `read()` on every hardware component that is `Inactive` or `Active`.
2. `update()` on every `Active` controller, in dependency order.
3. `write()` on every `Active` hardware component.

```mermaid
sequenceDiagram
    participant CM as Controller Manager loop
    participant RM as Resource Manager
    participant HW as Hardware components
    participant BC as Broadcasters
    participant CT as Controllers (chain order)
    loop every period T = 1 / update_rate
        CM->>RM: read(time, period)
        RM->>HW: read() on each component
        HW-->>RM: state interfaces refreshed
        CM->>BC: update()
        CM->>CT: update() (preceding then following)
        CT-->>RM: command interface values set
        CM->>RM: write(time, period)
        RM->>HW: write() on each active component
    end
```

A necessary timing condition for each cycle is

$$t_{read} + \sum_{i=1}^{n} t_{update,i} + t_{write} \le T$$

where $n$ is the number of active controllers. A loop that violates this inequality overruns, which makes the effective rate fall below the configured rate and degrades control quality. Measure each term on the target hardware under load.

Controllers may declare their own `update_rate`. For a stable schedule, choose controller rates that are integer divisors of the controller manager rate, so that each controller runs every $\lceil f_{cm}/f_c \rceil$ cycles at a regular cadence.

#### Controller Lifecycle

| State | `update()` Called | Interfaces |
| --- | --- | --- |
| `Unconfigured` | No | None loaned |
| `Inactive` | No | State and command interface names resolved; command interfaces not claimed |
| `Active` | Yes | Command interfaces claimed exclusively; state interfaces loaned |

Loading a controller creates it, configuring resolves parameters and prepares resources, and activating claims interfaces and begins calling `update()`. A controller whose required interfaces are unavailable or already claimed fails to activate.

#### Controller Manager Configuration

**Example**

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100            # Hz
    # thread_priority: 50       # real-time priority of the control thread (recent releases)

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController
```

Further controller manager parameters (hardware initial states, fallback controllers, introspection options, CPU affinity) exist in recent releases, and names vary by version.

**Hardware initial state.** By default the controller manager configures and activates every hardware component at startup. A parameter (`hardware_components_initial_state`) lets selected components start `unconfigured` or `inactive` so an operator can bring them up deliberately.

#### Services and CLI

The controller manager node (default `/controller_manager`) offers services such as `~/list_controllers`, `~/load_controller`, `~/configure_controller`, `~/switch_controller`, `~/unload_controller`, `~/list_hardware_interfaces`, `~/list_hardware_components`, and `~/set_hardware_component_state`.

| Command | Purpose |
| --- | --- |
| `ros2 control list_controllers` | Show loaded controllers and their states |
| `ros2 control list_hardware_interfaces` | Show command and state interfaces with availability and claim status |
| `ros2 control list_hardware_components` | Show components, plugins, states, and their interfaces |
| `ros2 control load_controller <name>` | Load a controller defined in the controller manager parameters |
| `ros2 control set_controller_state <name> <state>` | Move a controller to `inactive` or `active` and so on |
| `ros2 control switch_controllers --activate A --deactivate B` | Atomically swap controllers |
| `ros2 control set_hardware_component_state <name> <state>` | Move a component through its lifecycle |
| `ros2 control view_controller_chains` | Render the controller chain graph (availability depends on the release) |

#### Spawner

```bash
ros2 run controller_manager spawner joint_state_broadcaster \
    --controller-manager /controller_manager
ros2 run controller_manager spawner diff_drive_controller \
    --param-file /path/to/controllers.yaml --inactive
```

The spawner waits for the controller manager, loads and configures the controller, activates it (unless `--inactive`), and can unload it on exit (`--unload-on-kill`). Option names and defaults may vary by release.

#### Safe Controller Switching

Switching is requested as a single call listing controllers to deactivate and activate:

```bash
ros2 control switch_controllers \
  --deactivate position_controller \
  --activate velocity_controller \
  --strict
```

| Strictness | Behavior |
| --- | --- |
| `STRICT` | The whole request fails if any part cannot be satisfied |
| `BEST_EFFORT` | Satisfiable parts are applied |

The controller manager first deactivates the outgoing controllers (releasing their command interfaces), then asks the hardware to prepare and perform any command mode switch, then activates the incoming controllers. A timeout bounds the wait.

### Standard Controllers (ros2_controllers)

| Controller | Plugin Type | Purpose | Interfaces Used |
| --- | --- | --- | --- |
| Joint state broadcaster | `joint_state_broadcaster/JointStateBroadcaster` | Publishes `joint_states` from state interfaces | Reads all or selected joint states |
| Joint trajectory controller | `joint_trajectory_controller/JointTrajectoryController` | Executes trajectories (topic and `FollowJointTrajectory` action), with interpolation and tolerances | Position, velocity, or effort commands, plus state feedback |
| Forward command controllers | `forward_command_controller/ForwardCommandController`, `JointGroupPositionController` and similar | Passes a command array straight through to interfaces | Any single command interface type |
| Differential drive | `diff_drive_controller/DiffDriveController` | Converts body velocity commands to wheel velocities, publishes odometry | Wheel velocity commands, wheel position and velocity state |
| IMU broadcaster | `imu_sensor_broadcaster/IMUSensorBroadcaster` | Publishes `sensor_msgs/Imu` | IMU state interfaces |
| Force-torque broadcaster | `force_torque_sensor_broadcaster/ForceTorqueSensorBroadcaster` | Publishes wrench data | Force and torque state interfaces |
| Gripper action controller | `gripper_controllers/...` | Gripper open and close through an action | Gripper joint interfaces |
| Steering and drive families | Ackermann, tricycle, bicycle, and similar | Car-like and steered vehicle kinematics | Wheel and steering interfaces |
| Admittance and PID controllers | `admittance_controller/...`, `pid_controller/PidController` | Compliance control and generic PID (often used in chains) | Depends on configuration |

> The set of controllers and their parameters evolves between releases. Check the `ros2_controllers` documentation for the installed version.

#### Joint State Broadcaster

```yaml
joint_state_broadcaster:
  ros__parameters:
    # By default, publishes all joints and all their state interfaces
    # to /joint_states and /dynamic_joint_states
    use_local_topics: false
```

#### Joint Trajectory Controller

```yaml
joint_trajectory_controller:
  ros__parameters:
    joints: [joint1, joint2, joint3]
    command_interfaces: [position]
    state_interfaces: [position, velocity]
    state_publish_rate: 50.0
    action_monitor_rate: 20.0
    allow_partial_joints_goal: false
    constraints:
      stopped_velocity_tolerance: 0.01
      goal_time: 0.0
      joint1: {trajectory: 0.05, goal: 0.01}
      joint2: {trajectory: 0.05, goal: 0.01}
      joint3: {trajectory: 0.05, goal: 0.01}
```

The controller exposes the topic `~/joint_trajectory` and the action `~/follow_joint_trajectory`, which is the interface MoveIt uses to execute planned trajectories. The trajectory is sampled inside `update()` (interpolating between waypoints, typically with splines), and goal and path tolerances are checked against measured state.

#### Differential Drive Controller

**Example**

```yaml
diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.40       # m
    wheel_radius: 0.05           # m
    odom_frame_id: odom
    base_frame_id: base_link
    publish_rate: 50.0
    cmd_vel_timeout: 0.5         # s; commands older than this are treated as stale
    open_loop: false             # use measured wheel state for odometry
    enable_odom_tf: true
    linear.x.max_velocity: 1.0
    angular.z.max_velocity: 2.0
```

The command topic is `~/cmd_vel` (stamped messages in recent releases, unstamped in older ones).

**Kinematics.** With wheel radius $r$, wheel separation $w$, and left and right wheel angular velocities $\omega_L$ and $\omega_R$ (rad/s), the body velocities are

$$v = \frac{r}{2}\left(\omega_R + \omega_L\right), \qquad \omega = \frac{r}{w}\left(\omega_R - \omega_L\right)$$

and the inverse (used to turn a `cmd_vel` of $v$ and $\omega$ into wheel commands) is

$$\omega_L = \frac{v - \omega\,w/2}{r}, \qquad \omega_R = \frac{v + \omega\,w/2}{r}$$

**Odometry.** With a cycle of length $\Delta t$, a midpoint integration step is

$$x_{k+1} = x_k + v\,\Delta t\,\cos\!\left(\theta_k + \tfrac{\omega\,\Delta t}{2}\right)$$



$$y_{k+1} = y_k + v\,\Delta t\,\sin\!\left(\theta_k + \tfrac{\omega\,\Delta t}{2}\right)$$



$$\theta_{k+1} = \theta_k + \omega\,\Delta t$$

Wheel slip and encoder quantization accumulate error, so odometry is typically fused with other sensors upstream.

### Custom Controllers

A custom controller derives from `controller_interface::ControllerInterface`, declares which interfaces it needs, and implements `update()`.

**Example**

The example is a proportional position controller. It reads one joint's `position` state, commands its `velocity`, and accepts a target from a topic through a real-time buffer:

$$u = \mathrm{sat}\!\left(k_p\,(q^{*} - q),\; -v_{max},\; v_{max}\right)$$

```cpp
// joint_p_controller.hpp
#pragma once

#include <algorithm>
#include <memory>
#include <string>

#include "controller_interface/controller_interface.hpp"
#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "rclcpp/rclcpp.hpp"
#include "realtime_tools/realtime_buffer.hpp"
#include "std_msgs/msg/float64.hpp"

namespace my_controllers
{

class JointPController : public controller_interface::ControllerInterface
{
public:
  controller_interface::CallbackReturn on_init() override
  {
    try {
      auto_declare<std::string>("joint", "");
      auto_declare<double>("kp", 1.0);
      auto_declare<double>("max_velocity", 1.0);
    } catch (const std::exception & e) {
      fprintf(stderr, "Parameter declaration failed: %s\n", e.what());
      return controller_interface::CallbackReturn::ERROR;
    }
    return controller_interface::CallbackReturn::SUCCESS;
  }

  controller_interface::InterfaceConfiguration command_interface_configuration() const override
  {
    return {
      controller_interface::interface_configuration_type::INDIVIDUAL,
      {joint_ + "/" + hardware_interface::HW_IF_VELOCITY}};
  }

  controller_interface::InterfaceConfiguration state_interface_configuration() const override
  {
    return {
      controller_interface::interface_configuration_type::INDIVIDUAL,
      {joint_ + "/" + hardware_interface::HW_IF_POSITION}};
  }

  controller_interface::CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    joint_ = get_node()->get_parameter("joint").as_string();
    kp_ = get_node()->get_parameter("kp").as_double();
    vmax_ = get_node()->get_parameter("max_velocity").as_double();
    if (joint_.empty() || kp_ < 0.0 || vmax_ <= 0.0) {
      RCLCPP_ERROR(get_node()->get_logger(), "Invalid parameters");
      return controller_interface::CallbackReturn::ERROR;
    }
    target_sub_ = get_node()->create_subscription<std_msgs::msg::Float64>(
      "~/target", rclcpp::SystemDefaultsQoS(),
      [this](std_msgs::msg::Float64::ConstSharedPtr msg) {
        target_buffer_.writeFromNonRT(msg->data);   // non-RT thread writes
      });
    return controller_interface::CallbackReturn::SUCCESS;
  }

  controller_interface::CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    // Hold the current position until a target arrives.
    target_buffer_.writeFromNonRT(state_interfaces_[0].get_value());
    return controller_interface::CallbackReturn::SUCCESS;
  }

  controller_interface::CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    (void)command_interfaces_[0].set_value(0.0);   // leave the joint stopped
    return controller_interface::CallbackReturn::SUCCESS;
  }

  controller_interface::return_type update(
    const rclcpp::Time &, const rclcpp::Duration &) override
  {
    const double target = *target_buffer_.readFromRT();   // RT thread reads
    const double position = state_interfaces_[0].get_value();
    const double u = std::clamp(kp_ * (target - position), -vmax_, vmax_);
    (void)command_interfaces_[0].set_value(u);
    return controller_interface::return_type::OK;
  }

private:
  std::string joint_;
  double kp_{1.0};
  double vmax_{1.0};
  realtime_tools::RealtimeBuffer<double> target_buffer_;
  rclcpp::Subscription<std_msgs::msg::Float64>::SharedPtr target_sub_;
};

}  // namespace my_controllers
```

```cpp
// joint_p_controller.cpp
#include "my_controllers/joint_p_controller.hpp"
#include "pluginlib/class_list_macros.hpp"

PLUGINLIB_EXPORT_CLASS(my_controllers::JointPController, controller_interface::ControllerInterface)
```

```xml
<!-- my_controllers_plugin.xml -->
<library path="my_controllers">
  <class name="my_controllers/JointPController"
         type="my_controllers::JointPController"
         base_class_type="controller_interface::ControllerInterface">
    <description>Proportional position controller commanding velocity.</description>
  </class>
</library>
```

```cmake
add_library(my_controllers SHARED src/joint_p_controller.cpp)
target_include_directories(my_controllers PUBLIC include)
ament_target_dependencies(my_controllers
  controller_interface hardware_interface pluginlib rclcpp realtime_tools std_msgs)
pluginlib_export_plugin_description_file(controller_interface my_controllers_plugin.xml)
install(TARGETS my_controllers DESTINATION lib)
install(DIRECTORY include/ DESTINATION include)
```

Register the controller in the controller manager YAML and configure its parameters:

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100
    joint_p_controller:
      type: my_controllers/JointPController

joint_p_controller:
  ros__parameters:
    joint: left_wheel_joint
    kp: 2.0
    max_velocity: 5.0
```

**Key Points**

- Interface names are resolved in the configuration callbacks, and the loaned interface vectors (`command_interfaces_`, `state_interfaces_`) follow the **order of the configuration lists**. Do not assume an order that differs from the one declared.
- The subscription callback runs on a non-real-time thread and writes into a `RealtimeBuffer`. `update()` only reads from it, so the loop never waits on the executor.
- Parameter handling by hand is fine for small controllers. For larger ones, the `generate_parameter_library` tool is widely used to generate typed, validated, dynamically reconfigurable parameter structs.
- Value access calls (`get_value()` and `set_value()`) are the Humble-to-Jazzy API. Newer releases use optional-returning getters and a `set_value` that reports success, so adapt accordingly.
- Hardware components and controllers are C++ only. Python cannot implement either plugin type.

### Chained Controllers

Controllers can be composed into **chains**, so one controller's output feeds another controller's input through interfaces rather than topics. A **chainable controller** (`controller_interface::ChainableControllerInterface`) exports **reference interfaces** (named `<controller_name>/<interface>`) that a preceding controller claims as its command interfaces.

```mermaid
flowchart LR
    T[cmd_vel topic] --> DD[Preceding controller: diff_drive_controller]
    DD -->|claims reference interfaces| PID[Following controller: PID in chained mode]
    PID -->|claims command interface velocity| HW[Hardware component]
    HW -->|state interfaces| PID
    HW -->|state interfaces| DD
```

| Behavior | Detail |
| --- | --- |
| Chained mode | When another controller claims its reference interfaces, the following controller switches to **chained mode** and stops reading its own topic subscriptions |
| Execution order | The controller manager sorts controllers so the preceding controller updates before the following one, which keeps each cycle's data coherent |
| Activation | A following controller must be at least configured so its reference interfaces exist before the preceding controller activates |
| Benefit | Cascade control (position loop feeding velocity loop feeding current loop), reuse of generic loops, no topic latency between stages |
| Cost | More complex dependency management and startup ordering |

The chainable hooks (`on_export_reference_interfaces`, `on_set_chained_mode`, `update_reference_from_subscribers`, `update_and_write_commands`) have changed signatures across releases. Verify them against the version in use.

### Transmissions

A **transmission** maps between **actuator space** (motor shaft quantities) and **joint space** (the quantities the kinematic model uses). The `transmission_interface` package provides reusable implementations (simple reducer, differential, four-bar linkage) for use inside a hardware component.

For an ideal simple transmission with reduction ratio $N$ and joint offset $q_{off}$:

$$q_{j} = \frac{q_{a}}{N} + q_{off}, \qquad \dot{q}_{j} = \frac{\dot{q}_{a}}{N}, \qquad \tau_{a} = \frac{\tau_{j}}{N}$$

where $q_a$ and $q_j$ are actuator and joint positions, and $\tau_a$ and $\tau_j$ are actuator and joint torques. Real gearboxes add efficiency losses and backlash, which the ideal formula omits.

**Where to apply it.** Compute the conversion in the hardware component's `read()` (actuator to joint) and `write()` (joint to actuator), so controllers always work in joint space. The component can read gear ratios from `HardwareInfo` parameters, which keeps them in the description rather than in code.

### Complete Example: Differential Drive Base

The example assembles a custom hardware plugin for a two-wheel base with a serial motor controller, a description with a mock fallback, controller parameters, and a launch file.

#### Package Layout

```text
diffbot_hardware/
├── CMakeLists.txt
├── package.xml
├── diffbot_hardware.xml                  # pluginlib description
├── include/diffbot_hardware/
│   ├── diffbot_system.hpp
│   └── wheel_driver.hpp
└── src/
    ├── diffbot_system.cpp
    └── wheel_driver.cpp                  # device-specific, not shown
diffbot_bringup/
├── config/diffbot_controllers.yaml
├── launch/diffbot.launch.py
└── urdf/diffbot.ros2_control.xacro       # the <ros2_control> block shown earlier
```

#### Driver Interface

`WheelDriver` abstracts the serial protocol. Its implementation is device-specific, and every call must have a bounded timeout.

```cpp
// wheel_driver.hpp
#pragma once

#include <array>
#include <chrono>
#include <cstdint>
#include <string>

namespace diffbot_hardware
{

class WheelDriver
{
public:
  bool open(const std::string & port, int baud);
  void close();
  bool enable(bool on);
  bool read_ticks(std::array<int64_t, 2> & ticks, std::chrono::microseconds timeout);
  bool write_velocity(const std::array<double, 2> & rad_per_s);
};

}  // namespace diffbot_hardware
```

#### Hardware Component

```cpp
// diffbot_system.hpp
#pragma once

#include <array>
#include <string>
#include <vector>

#include "diffbot_hardware/wheel_driver.hpp"
#include "hardware_interface/handle.hpp"
#include "hardware_interface/hardware_info.hpp"
#include "hardware_interface/system_interface.hpp"
#include "hardware_interface/types/hardware_interface_return_values.hpp"
#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_lifecycle/state.hpp"

namespace diffbot_hardware
{

class DiffBotSystem : public hardware_interface::SystemInterface
{
public:
  using CallbackReturn = hardware_interface::CallbackReturn;

  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override;
  std::vector<hardware_interface::StateInterface> export_state_interfaces() override;
  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override;

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_shutdown(const rclcpp_lifecycle::State &) override;
  CallbackReturn on_error(const rclcpp_lifecycle::State &) override;

  hardware_interface::return_type read(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;
  hardware_interface::return_type write(
    const rclcpp::Time & time, const rclcpp::Duration & period) override;

private:
  static constexpr std::size_t kNumWheels = 2;
  static constexpr int kMaxConsecutiveErrors = 5;
  static constexpr double kTwoPi = 6.283185307179586;

  WheelDriver driver_;
  std::string port_;
  int baud_{115200};
  double cpr_{1440.0};
  double max_speed_{20.0};

  std::array<double, kNumWheels> pos_{};
  std::array<double, kNumWheels> vel_{};
  std::array<double, kNumWheels> cmd_{};
  std::array<int64_t, kNumWheels> tick_offset_{};
  int read_errors_{0};
  int write_errors_{0};
};

}  // namespace diffbot_hardware
```

```cpp
// diffbot_system.cpp
#include "diffbot_hardware/diffbot_system.hpp"

#include <algorithm>
#include <chrono>
#include <cmath>

#include "pluginlib/class_list_macros.hpp"

namespace diffbot_hardware
{
namespace
{
const rclcpp::Logger kLogger = rclcpp::get_logger("DiffBotSystem");
constexpr std::chrono::microseconds kIoTimeout{300};
}  // namespace

CallbackReturn DiffBotSystem::on_init(const hardware_interface::HardwareInfo & info)
{
  if (hardware_interface::SystemInterface::on_init(info) != CallbackReturn::SUCCESS) {
    return CallbackReturn::ERROR;
  }
  try {
    port_ = info_.hardware_parameters.at("serial_port");
    baud_ = std::stoi(info_.hardware_parameters.at("baud_rate"));
    cpr_ = std::stod(info_.hardware_parameters.at("encoder_cpr"));
    max_speed_ = std::stod(info_.hardware_parameters.at("max_wheel_speed"));
  } catch (const std::exception & e) {
    RCLCPP_ERROR(kLogger, "Missing or invalid hardware parameter: %s", e.what());
    return CallbackReturn::ERROR;
  }
  if (cpr_ <= 0.0 || max_speed_ <= 0.0 || info_.joints.size() != kNumWheels) {
    RCLCPP_ERROR(kLogger, "Expected %zu joints and positive cpr and speed", kNumWheels);
    return CallbackReturn::ERROR;
  }
  for (const auto & joint : info_.joints) {
    if (joint.command_interfaces.size() != 1 ||
      joint.command_interfaces[0].name != hardware_interface::HW_IF_VELOCITY)
    {
      RCLCPP_ERROR(kLogger, "Joint '%s' needs exactly one velocity command interface",
        joint.name.c_str());
      return CallbackReturn::ERROR;
    }
    if (joint.state_interfaces.size() != 2) {
      RCLCPP_ERROR(kLogger, "Joint '%s' needs position and velocity state interfaces",
        joint.name.c_str());
      return CallbackReturn::ERROR;
    }
  }
  pos_.fill(0.0);
  vel_.fill(0.0);
  cmd_.fill(0.0);
  return CallbackReturn::SUCCESS;
}

std::vector<hardware_interface::StateInterface> DiffBotSystem::export_state_interfaces()
{
  std::vector<hardware_interface::StateInterface> interfaces;
  for (std::size_t i = 0; i < info_.joints.size(); ++i) {
    interfaces.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_POSITION, &pos_[i]);
    interfaces.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &vel_[i]);
  }
  return interfaces;
}

std::vector<hardware_interface::CommandInterface> DiffBotSystem::export_command_interfaces()
{
  std::vector<hardware_interface::CommandInterface> interfaces;
  for (std::size_t i = 0; i < info_.joints.size(); ++i) {
    interfaces.emplace_back(info_.joints[i].name, hardware_interface::HW_IF_VELOCITY, &cmd_[i]);
  }
  return interfaces;
}

CallbackReturn DiffBotSystem::on_configure(const rclcpp_lifecycle::State &)
{
  if (!driver_.open(port_, baud_)) {
    RCLCPP_ERROR(kLogger, "Cannot open %s", port_.c_str());
    return CallbackReturn::FAILURE;               // back to Unconfigured; retryable
  }
  std::array<int64_t, kNumWheels> ticks{};
  if (!driver_.read_ticks(ticks, std::chrono::milliseconds(50))) {
    RCLCPP_ERROR(kLogger, "No encoder data from controller");
    driver_.close();
    return CallbackReturn::FAILURE;
  }
  tick_offset_ = ticks;                           // position starts at zero
  pos_.fill(0.0);
  vel_.fill(0.0);
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_activate(const rclcpp_lifecycle::State &)
{
  cmd_.fill(0.0);                                 // never start with a stale command
  read_errors_ = 0;
  write_errors_ = 0;
  if (!driver_.enable(true)) {
    RCLCPP_ERROR(kLogger, "Failed to enable motor power");
    return CallbackReturn::ERROR;
  }
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_deactivate(const rclcpp_lifecycle::State &)
{
  cmd_.fill(0.0);
  driver_.write_velocity({0.0, 0.0});
  driver_.enable(false);                          // power stage off
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_cleanup(const rclcpp_lifecycle::State &)
{
  driver_.close();
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_shutdown(const rclcpp_lifecycle::State &)
{
  driver_.write_velocity({0.0, 0.0});
  driver_.enable(false);
  driver_.close();                                // must be safe from any state
  return CallbackReturn::SUCCESS;
}

CallbackReturn DiffBotSystem::on_error(const rclcpp_lifecycle::State &)
{
  driver_.enable(false);
  driver_.close();
  return CallbackReturn::SUCCESS;                 // recovered: go to Unconfigured
}

hardware_interface::return_type DiffBotSystem::read(
  const rclcpp::Time &, const rclcpp::Duration & period)
{
  std::array<int64_t, kNumWheels> ticks{};
  if (!driver_.read_ticks(ticks, kIoTimeout)) {
    if (++read_errors_ >= kMaxConsecutiveErrors) {
      return hardware_interface::return_type::ERROR;
    }
    return hardware_interface::return_type::OK;   // tolerate a short glitch, keep last state
  }
  read_errors_ = 0;

  const double dt = period.seconds();
  for (std::size_t i = 0; i < kNumWheels; ++i) {
    const double new_pos = static_cast<double>(ticks[i] - tick_offset_[i]) * kTwoPi / cpr_;
    vel_[i] = dt > 0.0 ? (new_pos - pos_[i]) / dt : 0.0;
    pos_[i] = new_pos;
  }
  return hardware_interface::return_type::OK;
}

hardware_interface::return_type DiffBotSystem::write(
  const rclcpp::Time &, const rclcpp::Duration &)
{
  std::array<double, kNumWheels> out{};
  for (std::size_t i = 0; i < kNumWheels; ++i) {
    const double c = std::isfinite(cmd_[i]) ? cmd_[i] : 0.0;   // reject NaN and inf
    out[i] = std::clamp(c, -max_speed_, max_speed_);
  }
  if (!driver_.write_velocity(out)) {
    if (++write_errors_ >= kMaxConsecutiveErrors) {
      return hardware_interface::return_type::ERROR;
    }
    return hardware_interface::return_type::OK;
  }
  write_errors_ = 0;
  return hardware_interface::return_type::OK;
}

}  // namespace diffbot_hardware

PLUGINLIB_EXPORT_CLASS(diffbot_hardware::DiffBotSystem, hardware_interface::SystemInterface)
```

```xml
<!-- diffbot_hardware.xml -->
<library path="diffbot_hardware">
  <class name="diffbot_hardware/DiffBotSystem"
         type="diffbot_hardware::DiffBotSystem"
         base_class_type="hardware_interface::SystemInterface">
    <description>Two-wheel differential drive base on a serial motor controller.</description>
  </class>
</library>
```

```cmake
cmake_minimum_required(VERSION 3.16)
project(diffbot_hardware)

find_package(ament_cmake REQUIRED)
find_package(hardware_interface REQUIRED)
find_package(pluginlib REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)

add_library(diffbot_hardware SHARED src/diffbot_system.cpp src/wheel_driver.cpp)
target_compile_features(diffbot_hardware PUBLIC cxx_std_17)
target_include_directories(diffbot_hardware PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:include>)
ament_target_dependencies(diffbot_hardware PUBLIC
  hardware_interface pluginlib rclcpp rclcpp_lifecycle)

pluginlib_export_plugin_description_file(hardware_interface diffbot_hardware.xml)

install(TARGETS diffbot_hardware DESTINATION lib)
install(DIRECTORY include/ DESTINATION include)
ament_package()
```

#### Controller Parameters

```yaml
# diffbot_controllers.yaml
controller_manager:
  ros__parameters:
    update_rate: 100

    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster

    diff_drive_controller:
      type: diff_drive_controller/DiffDriveController

diff_drive_controller:
  ros__parameters:
    left_wheel_names: ["left_wheel_joint"]
    right_wheel_names: ["right_wheel_joint"]
    wheel_separation: 0.40
    wheel_radius: 0.05
    odom_frame_id: odom
    base_frame_id: base_link
    publish_rate: 50.0
    cmd_vel_timeout: 0.5
    open_loop: false
    enable_odom_tf: true
    linear.x.max_velocity: 1.0
    angular.z.max_velocity: 2.0
```

#### Launch File

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, RegisterEventHandler
from launch.event_handlers import OnProcessExit
from launch.substitutions import (
    Command, FindExecutable, LaunchConfiguration, PathJoinSubstitution)
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    use_mock = LaunchConfiguration('use_mock_hardware')

    robot_description = ParameterValue(
        Command([
            FindExecutable(name='xacro'), ' ',
            PathJoinSubstitution(
                [FindPackageShare('diffbot_bringup'), 'urdf', 'diffbot.urdf.xacro']),
            ' use_mock_hardware:=', use_mock,
        ]),
        value_type=str,
    )
    controllers = PathJoinSubstitution(
        [FindPackageShare('diffbot_bringup'), 'config', 'diffbot_controllers.yaml'])

    rsp = Node(
        package='robot_state_publisher', executable='robot_state_publisher',
        parameters=[{'robot_description': robot_description}], output='both')

    # Recent releases read the description from a topic. Older releases need
    # the 'robot_description' parameter passed to this node instead.
    cm = Node(
        package='controller_manager', executable='ros2_control_node',
        parameters=[controllers],
        remappings=[('~/robot_description', '/robot_description')],
        output='both')

    jsb = Node(
        package='controller_manager', executable='spawner',
        arguments=['joint_state_broadcaster', '--controller-manager', '/controller_manager'])
    diff = Node(
        package='controller_manager', executable='spawner',
        arguments=['diff_drive_controller', '--controller-manager', '/controller_manager'])

    # Start the drive controller only after the broadcaster has been spawned.
    after_jsb = RegisterEventHandler(
        OnProcessExit(target_action=jsb, on_exit=[diff]))

    return LaunchDescription([
        DeclareLaunchArgument('use_mock_hardware', default_value='true'),
        rsp, cm, jsb, after_jsb,
    ])
```

#### Bring-Up and Verification

```bash
ros2 launch diffbot_bringup diffbot.launch.py use_mock_hardware:=false
ros2 control list_hardware_components
ros2 control list_hardware_interfaces
ros2 control list_controllers
ros2 topic echo /joint_states --once
ros2 topic pub -r 10 /diff_drive_controller/cmd_vel geometry_msgs/msg/TwistStamped \
  "{header: auto, twist: {linear: {x: 0.2}, angular: {z: 0.0}}}"
```

**Output** (representative; layout varies by distribution)

```text
Hardware Component 1
	name: DiffBot
	type: system
	plugin name: diffbot_hardware/DiffBotSystem
	state: id=3 label=active
	command interfaces
		left_wheel_joint/velocity [available] [claimed]
		right_wheel_joint/velocity [available] [claimed]
	state interfaces
		left_wheel_joint/position
		left_wheel_joint/velocity
		right_wheel_joint/position
		right_wheel_joint/velocity

joint_state_broadcaster  joint_state_broadcaster/JointStateBroadcaster  active
diff_drive_controller    diff_drive_controller/DiffDriveController      active
```

The command above sends a stamped message with an automatically filled timestamp. On older releases that take an unstamped `Twist`, publish that message type instead.

#### Startup Sequence

```mermaid
flowchart TD
    A[robot_state_publisher publishes robot_description] --> B[controller_manager receives the description]
    B --> C[ResourceManager parses ros2_control tags]
    C --> D[Load hardware plugins via pluginlib]
    D --> E[on_init validates joints, interfaces, parameters]
    E --> F[on_configure opens the bus and reads baseline]
    F --> G[on_activate zeroes commands and enables power]
    G --> H[Spawners load, configure, activate controllers]
    H --> I[Controllers claim command interfaces]
    I --> J[Periodic read, update, write loop runs]
    E -->|ERROR| X[Component not usable; startup reports the failure]
    F -->|FAILURE| Y[Component stays Unconfigured; retry possible]
```

**Key Points**

- Everything that can fail or block (opening the port, reading the baseline, enabling power) happens in lifecycle callbacks, never in `read()` or `write()`.
- Power is enabled in `on_activate` and disabled in `on_deactivate`, so deactivating the component is a deliberate software stop.
- `read()` tolerates a few consecutive glitches but returns `ERROR` once a threshold is crossed, so a persistent communication fault is escalated to the framework.
- The example logs only on configuration paths. Logging inside the loop is a source of latency, so keep it off the per-cycle path.

### Real-Time Behavior

A **real-time** system is one whose correctness depends on producing results within a deadline. The ros2_control loop is designed for it, but the guarantee depends on the platform and on your plugin code.

| Topic | Guidance |
| --- | --- |
| Thread | The controller manager runs the loop in a dedicated thread. Recent releases expose a parameter for its real-time priority, and it needs memory-lock and scheduling privileges (for example `rtprio` and `memlock` limits) to take effect. |
| Platform | A `PREEMPT_RT` kernel, isolated cores, and a performance CPU governor reduce wake-up jitter. [Inference] The size of the improvement depends on the hardware and load, so measure it. |
| Allocation | No `new`, container growth, or string building inside `read()`, `write()`, or `update()`. Allocate in `on_configure`. |
| Blocking | No unbounded waits on I/O, mutexes, or condition variables. Use device timeouts and `try_lock`. |
| Logging | Avoid logging macros on the per-cycle path. Count events and report them from a non-real-time thread. |
| ROS communication | Subscriptions, publishers, and parameters live outside the loop. Use `realtime_tools::RealtimeBuffer` for incoming data and a real-time publisher wrapper for outgoing data. |
| Threading in hardware | If a device needs slow or blocking I/O, use an asynchronous component or a worker thread with a lock-free hand-off. |

**Timing budget example.** For a loop at $f_{cm} = 1\ \text{kHz}$ (so $T = 1000\ \mu s$), a budget could be

| Item | Budget ($\mu s$) |
| --- | --- |
| `read()` of all components | 150 |
| All controller `update()` calls | 200 |
| `write()` of all components | 150 |
| Reserve for wake-up latency and interference | 200 |
| Committed total | 700 |

giving a utilization of $700/1000 = 0.70$. [Inference] Whether this utilization leaves enough margin depends on the worst-case measured latency on the target. Validate with tracing under load and track maximum, not average, loop time.

**Overrun handling.** Watch the controller manager's periodicity and execution-time statistics (recent releases publish them through introspection or diagnostics, and names vary). Treat sustained overruns as a fault, because a loop that runs slower than planned changes the dynamics seen by every controller.

### Fault Handling and Safety Patterns

| Mechanism | Purpose |
| --- | --- |
| Command validation in `write()` | Reject non-finite values, clamp to device limits |
| Consecutive-error thresholds in `read()` and `write()` | Convert persistent communication faults into `ERROR` |
| Command timeout in controllers | Stop motion if references go stale (for example `cmd_vel_timeout`) |
| Deactivation of dependent controllers | When a component faults, controllers using its interfaces are deactivated |
| Fallback controllers | Recent releases let a controller declare fallback controllers that activate when it fails. Verify the parameter names for your release. |
| Safe-state callbacks | `on_deactivate`, `on_shutdown`, and `on_error` command zero and cut power |
| Dedicated stop or hold controller | A pre-loaded controller that holds position or applies brakes, activated on fault |
| Hardware-side timeouts | Drives that stop on missing commands, independent of the PC |

**Safety scope.** ros2_control provides software structure for orderly bring-up, switching, and fault reporting. It is not a functional-safety system. A crash or hang of the `ros2_control_node` process runs no callbacks at all. Safety-relevant robots need independent hardware watchdogs, drive-level command timeouts, safety-rated stop circuits, and a safety process appropriate to the application domain.

**Fault isolation tradeoff.** Because every plugin shares one process, a bug in a custom controller or hardware plugin can crash the whole controller manager. Mitigate with code review, unit tests, process supervision with fast restart, and, where isolation is important, hardware-side safe states that engage when the PC stops communicating.

### Simulation and Testing

| Level | Approach | What It Verifies |
| --- | --- | --- |
| Hardware logic | Test the component against a fake driver (inject read failures and bad commands) | Error escalation, command clamping, lifecycle callbacks |
| Description | Load the xacro and check the `<ros2_control>` block with the resource manager in a unit test | Interface names, parameters, plugin resolution |
| Controller logic | Drive the controller with a mock hardware component and recorded or synthetic inputs | `update()` math, limits, startup and shutdown behavior |
| Whole stack on a mock | Launch with `mock_components/GenericSystem` and run CLI and topic checks | Launch ordering, parameter files, controller activation |
| Physics simulation | Use the `gz_ros2_control` system plugin with the same controller configuration | Controller behavior against simulated dynamics |
| Hardware in the loop | Run on the target computer and device with tracing enabled | Real timing, driver faults, thermal and bus effects |

**Smoke test script.** A launch-time integration test can assert that all expected controllers are `active`:

```bash
#!/usr/bin/env bash
set -euo pipefail
ros2 control list_controllers | grep -q "diff_drive_controller.*active"
ros2 control list_hardware_components | grep -q "label=active"
timeout 5 ros2 topic echo /joint_states --once > /dev/null
```

For richer assertions, use `launch_testing` to start the stack, then call the controller manager services and verify controller state, interface availability, and message flow.

**Simulation parity.** Use the **same** controller YAML and joint and interface names for simulation and hardware. Switch only the hardware plugin through an xacro argument. Do not tune controller gains only against a simulator, because simulated actuators lack latency, quantization, friction, and bus delay.

### Production Deployment

| Concern | Recommendation |
| --- | --- |
| Launching | One launch file starts `robot_state_publisher`, `ros2_control_node`, and spawners with explicit ordering. Expose `use_mock_hardware` and namespace arguments. |
| Process supervision | Run under `systemd` or an equivalent supervisor with restart-on-failure, real-time limits (`LimitRTPRIO`, `LimitMEMLOCK`), and CPU affinity |
| Configuration | Keep controller parameters in versioned YAML and the hardware description in versioned xacro. Validate in CI. |
| Startup state | Decide whether hardware starts `active` or waits `inactive` for an operator, using the controller manager's initial-state configuration |
| Diagnostics | Aggregate controller states, hardware component states, loop statistics, and component-specific health (temperatures, error counters) into a system health topic |
| Multiple devices | Use one `<ros2_control>` block per independently addressable device or bus, with prefixes to keep interface names unique |
| Distribution pinning | Pin the ROS 2 distribution and `ros2_control` version. Review migration notes before upgrading, because plugin APIs change. |
| Third-party drivers | Many vendors and communities publish ros2_control hardware plugins (for example for Dynamixel servos, EtherCAT drives, and several industrial arms). Evaluate their maintenance status and API version before adopting. |
| Planner integration | MoveIt executes through the joint trajectory controller's `FollowJointTrajectory` action. Match joint names and tolerances between the two. |
| Namespacing | Launch the controller manager in a robot namespace for multi-robot setups, and keep spawner `--controller-manager` arguments consistent with it |

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Joint name mismatch between URDF kinematics, `<ros2_control>`, and controller YAML | Controller fails to configure or interfaces missing | Use xacro variables and prefixes everywhere, and check with `list_hardware_interfaces` |
| Assuming the loaned interface order matches your expectation | Commands applied to the wrong joint | Index by the order in `*_interface_configuration()`, or look up by name |
| Blocking I/O in `read()` or `write()` | Control loop overruns, jittery motion | Bounded device timeouts, asynchronous component, or a worker thread with a lock-free hand-off |
| Opening hardware in `on_init` | Cannot retry on failure, startup order problems | Move device access to `on_configure` |
| Forgetting to zero commands in `on_activate` | Motion jump at activation | Reset command buffers and optionally initialize them from measured state |
| Not disabling power in `on_deactivate` and `on_shutdown` | Actuators stay energized after a stop | Always implement a safe-state path |
| Two controllers claiming the same command interface | Second activation rejected | Use `switch_controllers` to hand over atomically |
| Spawning controllers before the controller manager has the description | Spawner timeouts | Sequence in launch, and use spawner timeouts |
| Using a mismatched message type for `cmd_vel` | Robot does not move, no errors | Check whether the release expects `Twist` or `TwistStamped` and publish a valid timestamp |
| Logging at the loop rate | Latency spikes | Log on state changes and use counters |
| Large gains tuned in simulation | Oscillation on real hardware | Retune on hardware with conservative limits |
| Treating URDF limits as automatically enforced | Commands exceed physical limits | Enforce limits in the component or controller |
| Ignoring release-specific API changes | Compile errors or deprecation warnings after upgrades | Maintain a compatibility layer and follow migration guides |
| Relying on `ros2_control` for functional safety | Unsafe behavior on process failure | Add independent hardware safety and watchdogs |

### Design Checklist

1. Model every actuator, sensor, and IO as named state and command interfaces in a `<ros2_control>` block, with prefixes for uniqueness.
2. Choose the component type deliberately: System for shared buses and coupled joints, Actuator or Sensor for independently addressable devices.
3. Validate the entire `HardwareInfo` in `on_init`, and fail early with clear messages.
4. Open devices in `on_configure`, enable power in `on_activate`, and cut power in `on_deactivate`, `on_shutdown`, and `on_error`. Make release code idempotent.
5. Keep `read()` and `write()` bounded, allocation-free, and non-blocking, with device timeouts and an error threshold.
6. Clamp and sanity-check every outgoing command, and honor joint limits.
7. Keep ROS communication at the edge of controllers, with real-time buffers between the callbacks and `update()`.
8. Use chained controllers for cascaded loops rather than topic hops inside the control path.
9. Provide a mock hardware path and use the same controller configuration for mock, simulation, and hardware.
10. Define command timeouts, fallback or stop controllers, and hardware-side watchdogs.
11. Measure loop timing on target hardware under load, and track the maximum and tail percentiles.
12. Pin the distribution and review migration notes before upgrading `ros2_control`.

**Conclusion**

ros2_control turns robot hardware into a consistent set of typed, claimable interfaces, and turns control algorithms into lifecycle-managed plugins that run in a deterministic loop. The resource manager and the controller manager supply the orchestration (bring-up, switching, error reporting), while hardware components and controllers supply the device-specific and algorithm-specific logic. A production-quality system keeps device access in lifecycle callbacks, keeps the cyclic path bounded, validates every command, shares one description across mock, simulated, and real hardware, and pairs the software structure with independent hardware safety. Because the plugin API evolves between releases, the lasting skill is understanding the architecture and verifying specifics against the version in use.

**Related Topics**

- Lifecycle managed nodes and the lifecycle state machine
- Real-time design in ROS 2 (PREEMPT_RT, scheduling, lock-free data exchange)
- `realtime_tools` buffers, publishers, and thread-safe boxes
- Chainable controllers, cascade control, and PID controller configuration
- `generate_parameter_library` for typed controller parameters
- `joint_limits` and soft-limit enforcement
- `transmission_interface` and differential or linkage mechanisms
- Asynchronous hardware components and multi-rate control
- Simulation integration with `gz_ros2_control` and mock components
- EtherCAT, CAN, and serial hardware plugins
- MoveIt trajectory execution through `FollowJointTrajectory`
- Admittance, impedance, and force control
- Diagnostics aggregation and health monitoring for controllers and hardware
- Functional safety architectures and independent watchdogs
- Release migration guides and API compatibility management
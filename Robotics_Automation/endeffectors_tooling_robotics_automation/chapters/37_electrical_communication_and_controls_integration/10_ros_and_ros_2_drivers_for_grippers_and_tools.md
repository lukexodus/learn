## ROS and ROS 2 Drivers for Grippers and Tools


### Overview

A **ROS driver** for a gripper or tool is the software layer that makes a physical end-effector look like a standard ROS graph participant. It translates between the device's native interface (digital I/O, a fieldbus register map, a serial command set, a vendor socket protocol) and ROS interfaces: topics, services, actions, parameters, and, in ROS 2, `ros2_control` hardware interfaces. A well-built driver lets the same motion-planning, behavior-tree, or application code command many gripper models without knowing their wire protocols.

**ROS 2** (the second-generation Robot Operating System) uses DDS-based middleware, lifecycle-managed nodes, and `ros2_control` for hardware abstraction. **ROS 1** used a master-based graph, `actionlib`, and `ros_control`. ROS 1 Noetic reached end of life in May 2025, so new gripper work should target ROS 2, and ROS 1 knowledge is mainly useful for migrating existing drivers.

**Key Points**

- A gripper driver has two jobs: **protocol translation** (device side) and **interface conformance** (ROS side). Keep them in separate classes so each can be tested alone.
- Two main architectures exist. In the **`ros2_control` path**, the driver is a hardware interface plugin, and a generic gripper controller exposes the action. In the **standalone node path**, the driver itself is a node with an action server. Choose by control-loop and timing needs.
- The standard gripper interface is the `control_msgs/action/GripperCommand` action, whose goal carries a target position and a maximum effort. Its result reports position, effort, `stalled`, and `reached_goal`.
- A closing gripper that stalls on a part is a *normal successful grasp*, not an error. The driver and the caller must agree on how stall maps to success.
- Units and conventions (gap versus per-finger joint position, meters versus millimeters, Newtons versus percent) are the most common source of integration bugs. Fix them in the URDF and driver documentation.
- Blocking I/O does not belong in the `ros2_control` real-time loop. Run device communication in a separate thread and exchange data through real-time-safe buffers.
- ROS 2 itself is not a safety-rated system. Force limits, E-stops, and loss-of-power behavior belong in hardware and safety controllers, with ROS-side limits as an additional layer.
- Package names, controller names, message fields, and API signatures change between ROS 2 distributions. This text flags version-dependent items, and the documentation of the installed distribution governs.

### Driver Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>ROS 2 Gripper Driver Architecture Paths (svg_diagram)</title>
<rect width="780" height="470" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#0f172a">ROS 2 Gripper Driver Architecture Paths (svg_diagram)</text>
<rect x="190" y="46" width="400" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="390" y="68" text-anchor="middle" font-weight="bold" fill="#0f172a">Application layer</text>
<text x="390" y="86" text-anchor="middle" font-size="11" fill="#0f172a">MoveIt 2 · Behavior tree · Python / C++ client</text>
<path d="M290,98 V130" stroke="#334155" fill="none" marker-end="url(#r1)" />
<path d="M490,98 V130" stroke="#334155" fill="none" marker-end="url(#r1)" />
<text x="296" y="118" font-size="11" fill="#334155">GripperCommand action</text>
<text x="496" y="118" font-size="11" fill="#334155">GripperCommand / custom action</text>
<text x="170" y="142" text-anchor="middle" font-weight="bold" fill="#0f172a">Path A: ros2_control</text>
<text x="610" y="142" text-anchor="middle" font-weight="bold" fill="#0f172a">Path B: standalone driver node</text>
<rect x="40" y="152" width="260" height="52" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="170" y="174" text-anchor="middle" font-weight="bold" fill="#0f172a">Gripper controller</text>
<text x="170" y="192" text-anchor="middle" font-size="11" fill="#0f172a">Action server · stall detection</text>
<rect x="40" y="224" width="260" height="52" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="170" y="246" text-anchor="middle" font-weight="bold" fill="#0f172a">controller_manager</text>
<text x="170" y="264" text-anchor="middle" font-size="11" fill="#0f172a">Fixed-rate read · update · write loop</text>
<rect x="40" y="296" width="260" height="52" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="170" y="318" text-anchor="middle" font-weight="bold" fill="#0f172a">Hardware interface plugin</text>
<text x="170" y="336" text-anchor="middle" font-size="11" fill="#0f172a">Command / state interfaces · lifecycle</text>
<rect x="480" y="152" width="260" height="52" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="610" y="174" text-anchor="middle" font-weight="bold" fill="#0f172a">Action server node</text>
<text x="610" y="192" text-anchor="middle" font-size="11" fill="#0f172a">Goal validation · feedback · cancel</text>
<rect x="480" y="224" width="260" height="52" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="610" y="246" text-anchor="middle" font-weight="bold" fill="#0f172a">Driver logic</text>
<text x="610" y="264" text-anchor="middle" font-size="11" fill="#0f172a">State cache · timeouts · joint_states</text>
<rect x="480" y="296" width="260" height="52" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="610" y="318" text-anchor="middle" font-weight="bold" fill="#0f172a">Transport client</text>
<text x="610" y="336" text-anchor="middle" font-size="11" fill="#0f172a">Modbus · serial · socket · I/O</text>
<path d="M170,204 V224 M170,276 V296 M610,204 V224 M610,276 V296" stroke="#334155" fill="none" marker-start="url(#r1)" marker-end="url(#r1)" />
<path d="M170,348 V366 H390 V380 M610,348 V366 H390" stroke="#334155" fill="none" marker-end="url(#r1)" />
<rect x="190" y="380" width="400" height="38" rx="6" fill="#f1f5f9" stroke="#334155" />
<text x="390" y="403" text-anchor="middle" fill="#0f172a">Vendor protocol and wiring (shared)</text>
<rect x="290" y="430" width="200" height="30" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="390" y="450" text-anchor="middle" font-weight="bold" fill="#0f172a">Gripper hardware</text>
<path d="M390,418 V430" stroke="#334155" fill="none" marker-end="url(#r1)" />
</svg>

| Aspect | Path A: `ros2_control` hardware interface | Path B: standalone driver node |
| --- | --- | --- |
| Fit | Grippers treated as joints, with position (and sometimes effort) command and state | Grippers with rich command sets, force control, or non-joint tools |
| Timing | Fixed-rate loop shared with the arm's controllers | Event-driven callbacks, with timing set by the node |
| Standard controllers | Reuses the generic gripper and trajectory controllers | Must implement action semantics itself |
| Integration with planners | Same stack as the arm (controller switching, joint state broadcast) | Needs its own `joint_states` and wiring to the planner |
| Complexity | Higher (plugin build, lifecycle, real-time rules) | Lower (plain node, any language) |
| Typical use | Servo-driven grippers, simulation parity, arm-integrated tools | Vendor SDK wrappers, pneumatic I/O grippers, process tools, microcontroller bridges |

Both paths can coexist. A common pattern uses `ros2_control` for the arm and a standalone node for the end-effector, bridged through the shared action interface.

### ROS 1 and ROS 2 Concepts Compared

| Concept | ROS 1 | ROS 2 |
| --- | --- | --- |
| Graph discovery | Central master | Distributed discovery over DDS |
| Actions | `actionlib` | Native `rclcpp_action` / `rclpy.action` |
| Hardware abstraction | `ros_control` (`hardware_interface::RobotHW`) | `ros2_control` (`SystemInterface`, `ActuatorInterface`, `SensorInterface`) |
| Gripper controller | `gripper_action_controller` in `ros_controllers` | `GripperActionController` in `ros2_controllers` (names version-dependent) |
| Runtime reconfiguration | `dynamic_reconfigure` | Node parameters with callbacks |
| Launch | `roslaunch` XML | Python, XML, or YAML launch files |
| Plugin loading | `pluginlib` | `pluginlib` (same pattern) |
| Microcontroller bridge | `rosserial` | micro-ROS |
| Process composition | Nodelets | Composable nodes and components |
| Node state management | None built in | Managed (lifecycle) nodes |

Porting a ROS 1 driver is rarely a direct translation. The protocol layer (device communication) usually carries over unchanged, while the ROS-facing layer is rewritten.

### Standard Interfaces for Gripper Drivers

#### The GripperCommand Action

The `control_msgs/action/GripperCommand` action is the most widely supported gripper interface across drivers and planners. Its structure:

| Part | Field | Meaning |
| --- | --- | --- |
| Goal | `command.position` | Target position. Documented as a gripper gap in meters, though controllers commonly apply it as the actuated joint's position |
| Goal | `command.max_effort` | Maximum effort (Newtons for linear joints, N·m for rotary) |
| Feedback and Result | `position` | Current position |
| Feedback and Result | `effort` | Current effort |
| Feedback and Result | `stalled` | Fingers stopped before reaching the target |
| Feedback and Result | `reached_goal` | Target position reached within tolerance |

Because the documented meaning (gap) and the common implementation (joint position) can differ for a two-finger gripper, define the convention explicitly in the driver documentation. For a symmetric parallel gripper with jaw opening $w$, maximum opening $w_{max}$, and per-finger travel $q$ measured from fully open:

$$w = w_{max} - 2q$$

If instead the single actuated joint represents the opening itself, $q = w$ and no conversion is needed. Both are valid, but mixing them gives grippers that open when told to close.

Newer distributions of `control_msgs` and `ros2_controllers` also include a parallel-gripper-oriented action and controller [Unverified: confirm names, message fields, and availability for your distribution].

#### Result Semantics

| Situation | `reached_goal` | `stalled` | Suggested action status | Meaning to the caller |
| --- | --- | --- | --- | --- |
| Moved to target, no contact | true | false | Succeeded | Open, or closed on nothing (miss) if a part was expected |
| Closed and stopped on an object | false | true | Succeeded (if stalling is allowed) | Probable grasp. Verify width |
| Stopped on an obstruction when opening | false | true | Succeeded or aborted by policy | Check for collision or jam |
| Device fault | false | any | Aborted | Raise an alarm |
| Timeout without terminal state | false | false | Aborted | Query status before retrying |
| Client cancel | false | any | Canceled | Motion stopped |

A "grasp succeeded" decision belongs to the application and combines the action result with a width check. With measured gap $w_{meas}$ and the expected part width window:

$$w_{min} \le w_{meas} \le w_{max,part}$$

#### Other Interface Types

| Interface | Message or service type (typical) | Use |
| --- | --- | --- |
| Joint state | `sensor_msgs/msg/JointState` on `/joint_states` | Finger position, velocity, effort for visualization and planning |
| Boolean tool command | `std_srvs/srv/SetBool` | Open/close or on/off for simple tools |
| One-shot action | `std_srvs/srv/Trigger` | Home, calibrate, reset fault |
| Digital state | `std_msgs/msg/Bool` or a custom message | Part present, vacuum OK |
| Diagnostics | `diagnostic_msgs/msg/DiagnosticArray` | Connection state, temperature, fault codes |
| Parameters | Node parameters | Limits, timeouts, IP address, serial port |
| Custom action | `.action` file in an interface package | Tools with process parameters (screwdriving, dispensing) |
| Vendor actions | Vendor interface package | Features beyond the standard (for example, vendor-specific grasp with force and width limits) |

### URDF and Description for Grippers

The gripper's kinematic model must match its driver conventions so that `robot_state_publisher`, MoveIt 2, and collision checking agree with the hardware.

**Example**

A symmetric two-finger gripper where one prismatic joint is actuated and the other finger mirrors it:

```xml
<joint name="finger_joint" type="prismatic">
  <parent link="gripper_base"/>
  <child link="left_finger"/>
  <axis xyz="0 1 0"/>
  <limit lower="0.0" upper="0.0425" effort="60.0" velocity="0.15"/>
</joint>

<joint name="right_finger_joint" type="prismatic">
  <parent link="gripper_base"/>
  <child link="right_finger"/>
  <axis xyz="0 -1 0"/>
  <limit lower="0.0" upper="0.0425" effort="60.0" velocity="0.15"/>
  <mimic joint="finger_joint" multiplier="1.0" offset="0.0"/>
</joint>

<link name="tcp"/>
<joint name="tcp_joint" type="fixed">
  <parent link="gripper_base"/>
  <child link="tcp"/>
  <origin xyz="0 0 0.15" rpy="0 0 0"/>
</joint>
```

Description rules:

- Provide a **tool center point (TCP) frame** (here `tcp`) at the fingertip contact center. Grasp and pose goals reference it rather than the flange.
- Set joint limits to match the actual hardware stroke and rated effort. Planners and controllers read these limits.
- Use `mimic` joints for coupled fingers so that only one joint needs a driver interface. `robot_state_publisher` can then compute the mimicked finger pose from the single published joint state. Support for mimic joints inside `ros2_control` itself varies by version [Unverified].
- Include collision geometry that is simple (boxes, cylinders) for fast planning, and a separate detailed visual mesh.
- Represent each tool as a macro (xacro) with parameters for mounting pose, so tools can be reused across robots.

### The ros2_control Path

#### Concepts

`ros2_control` separates **what hardware offers** (command and state interfaces) from **how it is controlled** (controllers). A **hardware interface plugin** implements device communication and exports interfaces such as `position` (command) and `position` and `velocity` (state). A **controller** reads and writes those interfaces at a fixed rate under the **controller manager**.

Lifecycle states of a hardware component follow the standard managed-node pattern:

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: on_configure opens connection
    Inactive --> Active: on_activate enables outputs
    Active --> Inactive: on_deactivate stops motion
    Inactive --> Unconfigured: on_cleanup closes connection
    Active --> Error: communication or device fault
    Inactive --> Error: configure fault
    Error --> Unconfigured: on_error handled and reset
```

#### Hardware Description Block

```xml
<ros2_control name="my_gripper" type="system">
  <hardware>
    <plugin>my_gripper_hw/MyGripperSystem</plugin>
    <param name="ip_address">192.168.1.50</param>
    <param name="port">502</param>
    <param name="max_force_n">60.0</param>
    <param name="comm_timeout_ms">200</param>
  </hardware>
  <joint name="finger_joint">
    <command_interface name="position">
      <param name="min">0.0</param>
      <param name="max">0.0425</param>
    </command_interface>
    <state_interface name="position"/>
    <state_interface name="velocity"/>
  </joint>
</ros2_control>
```

For a simulation or offline test, replace the plugin with a mock component (commonly `mock_components/GenericSystem`, formerly `fake_components`) and keep the rest of the description unchanged. The naming and the available mock options are version-dependent.

#### Hardware Interface Skeleton (C++)

The skeleton follows the general shape of a `SystemInterface` implementation. Method signatures changed between distributions (for example the `on_init` parameter type and the preferred way to declare interfaces), so adapt it to the installed version [Unverified for the latest distributions].

```cpp
#include <atomic>
#include <memory>
#include <thread>
#include "hardware_interface/system_interface.hpp"
#include "hardware_interface/types/hardware_interface_type_values.hpp"
#include "pluginlib/class_list_macros.hpp"
#include "rclcpp_lifecycle/state.hpp"
#include "realtime_tools/realtime_buffer.h"

namespace my_gripper_hw
{
struct Command { double target; double max_force; };
struct State   { double position; double velocity; bool object; bool fault; };

class MyGripperSystem : public hardware_interface::SystemInterface
{
public:
  CallbackReturn on_init(const hardware_interface::HardwareInfo & info) override
  {
    if (SystemInterface::on_init(info) != CallbackReturn::SUCCESS) return CallbackReturn::ERROR;
    if (info_.joints.size() != 1) return CallbackReturn::ERROR;             // one actuated joint
    ip_   = info_.hardware_parameters.at("ip_address");
    port_ = std::stoi(info_.hardware_parameters.at("port"));
    max_force_ = std::stod(info_.hardware_parameters.at("max_force_n"));
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    // Open the connection. Fail here, not in read() or write().
    // transport_ = std::make_unique<Transport>(ip_, port_);
    // if (!transport_->connect()) return CallbackReturn::ERROR;
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    running_ = true;
    io_thread_ = std::thread([this]() { io_loop(); });                      // non-real-time I/O
    cmd_ = state_pos_;                                                       // avoid a jump on activate
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    running_ = false;
    if (io_thread_.joinable()) io_thread_.join();
    return CallbackReturn::SUCCESS;
  }

  std::vector<hardware_interface::StateInterface> export_state_interfaces() override
  {
    std::vector<hardware_interface::StateInterface> s;
    s.emplace_back(info_.joints[0].name, hardware_interface::HW_IF_POSITION, &state_pos_);
    s.emplace_back(info_.joints[0].name, hardware_interface::HW_IF_VELOCITY, &state_vel_);
    return s;
  }

  std::vector<hardware_interface::CommandInterface> export_command_interfaces() override
  {
    std::vector<hardware_interface::CommandInterface> c;
    c.emplace_back(info_.joints[0].name, hardware_interface::HW_IF_POSITION, &cmd_);
    return c;
  }

  hardware_interface::return_type read(const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // Copy the most recent cached device state. Never block on the network here.
    const State * s = state_buf_.readFromRT();
    if (s) { state_pos_ = s->position; state_vel_ = s->velocity; }
    return hardware_interface::return_type::OK;
  }

  hardware_interface::return_type write(const rclcpp::Time &, const rclcpp::Duration &) override
  {
    // Clamp and hand the command to the I/O thread through a real-time-safe buffer.
    cmd_buf_.writeFromNonRT(Command{cmd_, max_force_});
    return hardware_interface::return_type::OK;
  }

private:
  void io_loop()
  {
    while (running_) {
      // 1. Read device status, convert units, publish into state_buf_.
      // 2. Send the latest command from cmd_buf_ if it changed.
      // 3. Sleep to the device's maximum useful poll rate.
    }
  }

  std::string ip_; int port_{0}; double max_force_{0.0};
  double cmd_{0.0}, state_pos_{0.0}, state_vel_{0.0};
  std::atomic<bool> running_{false};
  std::thread io_thread_;
  realtime_tools::RealtimeBuffer<Command> cmd_buf_;
  realtime_tools::RealtimeBuffer<State> state_buf_;
};
}  // namespace my_gripper_hw

PLUGINLIB_EXPORT_CLASS(my_gripper_hw::MyGripperSystem, hardware_interface::SystemInterface)
```

The plugin description file that registers the class with `pluginlib`:

```xml
<library path="my_gripper_hw">
  <class name="my_gripper_hw/MyGripperSystem"
         type="my_gripper_hw::MyGripperSystem"
         base_class_type="hardware_interface::SystemInterface">
    <description>Position-controlled parallel gripper</description>
  </class>
</library>
```

Real-time guidance for `read()` and `write()`:

- Do not allocate memory, lock contended mutexes, perform network or serial I/O, or log at high rate inside the control loop.
- Use a separate thread for device communication and a real-time-safe buffer to exchange data.
- Budget the loop. With update rate $f$, the period is $T = 1/f$, and the combined time of `read()`, all controllers, and `write()` must stay well below $T$. At $f=100$ Hz, $T=10$ ms.
- A gripper's useful state rate is often far below the arm's rate. Holding the last cached state between device updates is normal, but stale data should be detectable (add a timestamp and a staleness fault).

#### Controller Configuration

The generic gripper action controller turns a `GripperCommand` goal into a position or effort command on the joint and implements stall detection from joint velocity.

```yaml
controller_manager:
  ros__parameters:
    update_rate: 100
    joint_state_broadcaster:
      type: joint_state_broadcaster/JointStateBroadcaster
    gripper_controller:
      type: position_controllers/GripperActionController

gripper_controller:
  ros__parameters:
    joint: finger_joint
    goal_tolerance: 0.002
    max_effort: 40.0
    allow_stalling: true
    stall_velocity_threshold: 0.001
    stall_timeout: 0.5
```

Parameter names and defaults are version-dependent, so check the installed controller's documentation.

| Parameter (typical) | Effect |
| --- | --- |
| `joint` | Joint driven by the controller |
| `goal_tolerance` | Position error that counts as reached |
| `allow_stalling` | Whether stopping short of the goal is a success (needed for grasping) |
| `stall_velocity_threshold` | Velocity below which the joint counts as stopped |
| `stall_timeout` | How long the joint must stay below the threshold to count as stalled |
| `max_effort` | Default effort when the goal does not specify one |

A notable limitation: the position-based variant commonly does not forward the goal's `max_effort` to the hardware, because it only writes a position command [Unverified: behavior depends on the controller version]. If force must be set per grasp, either use an effort command interface and an effort-based controller, add a second command interface for force limit, or use a standalone driver that accepts force as a parameter.

#### Launch Example

```python
import os
import xacro
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    pkg = get_package_share_directory('my_gripper_description')
    urdf = xacro.process_file(os.path.join(pkg, 'urdf', 'gripper.urdf.xacro')).toxml()
    controllers = os.path.join(pkg, 'config', 'controllers.yaml')

    rsp = Node(package='robot_state_publisher', executable='robot_state_publisher',
               parameters=[{'robot_description': urdf}], output='screen')

    # Older distributions pass the description as a parameter to the controller manager.
    # Newer ones read it from the robot_description topic. Verify for your distribution.
    cm = Node(package='controller_manager', executable='ros2_control_node',
              parameters=[controllers, {'robot_description': urdf}], output='screen')

    jsb = Node(package='controller_manager', executable='spawner',
               arguments=['joint_state_broadcaster', '--controller-manager', '/controller_manager'])
    grip = Node(package='controller_manager', executable='spawner',
                arguments=['gripper_controller', '--controller-manager', '/controller_manager'])

    return LaunchDescription([rsp, cm, jsb, grip])
```

### The Standalone Driver Node Path

A standalone driver is a node that owns the device connection, publishes state, and serves the `GripperCommand` action directly. The design below is device-agnostic. Replace `MockTransport` with a real transport (Modbus, serial, or socket) to adapt it.

**Example**

```python
#!/usr/bin/env python3
import threading
import time

import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.callback_groups import ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node

from control_msgs.action import GripperCommand
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue
from sensor_msgs.msg import JointState


class MockTransport:
    """Stand-in for a real transport. Models a jaw with an optional part."""
    def __init__(self, max_gap=0.085, part_gap=0.040):
        self._lock = threading.Lock()
        self._gap = max_gap
        self._target = max_gap
        self._speed = 0.05           # m/s
        self._part_gap = part_gap    # 0.0 = no part present
        self._stopped = False
        self._last = time.monotonic()

    def connect(self):
        return True

    def send_target(self, gap_m, speed_mps, force_n):
        with self._lock:
            self._target, self._stopped = gap_m, False
            if speed_mps > 0.0:
                self._speed = speed_mps

    def stop(self):
        with self._lock:
            self._stopped = True

    def read_state(self):
        with self._lock:
            now = time.monotonic()
            dt, self._last = now - self._last, now
            vel = 0.0
            effective = self._target
            if self._part_gap > 0.0 and self._target < self._part_gap:
                effective = self._part_gap          # fingers cannot pass the part
            if not self._stopped:
                err = effective - self._gap
                step = min(abs(err), self._speed * dt)
                if step > 0.0:
                    self._gap += step if err > 0 else -step
                    vel = (step / dt) * (1.0 if err > 0 else -1.0) if dt > 0 else 0.0
            blocked = (self._part_gap > 0.0 and self._target < self._part_gap
                       and abs(self._gap - self._part_gap) < 1e-4)
            return {"gap": self._gap, "vel": vel, "effort": 0.0,
                    "object": blocked, "fault": 0}


class ParallelGripperDriver(Node):
    def __init__(self):
        super().__init__('parallel_gripper_driver')
        self.declare_parameter('joint_name', 'finger_joint')
        self.declare_parameter('max_gap', 0.085)
        self.declare_parameter('gap_to_joint', 0.5)        # per-finger travel = 0.5 * gap
        self.declare_parameter('effort_limit', 60.0)       # N, hard ceiling
        self.declare_parameter('default_effort', 20.0)     # N, used if goal gives none
        self.declare_parameter('speed', 0.05)              # m/s
        self.declare_parameter('goal_tolerance', 0.002)    # m
        self.declare_parameter('guard_time', 0.15)         # s, ignore stale status
        self.declare_parameter('stall_time', 0.30)         # s
        self.declare_parameter('stall_vel', 0.001)         # m/s
        self.declare_parameter('allow_stalling', True)
        self.declare_parameter('timeout_margin', 0.5)      # s

        self._p = lambda n: self.get_parameter(n).value
        self._tp = MockTransport(max_gap=self._p('max_gap'))
        if not self._tp.connect():
            raise RuntimeError('Gripper connection failed')

        self._state_lock = threading.Lock()
        self._state = self._tp.read_state()
        self._last_update = time.monotonic()

        cb = ReentrantCallbackGroup()
        self._js_pub = self.create_publisher(JointState, 'joint_states', 10)
        self._diag_pub = self.create_publisher(DiagnosticArray, '/diagnostics', 10)
        self.create_timer(0.02, self._poll, callback_group=cb)       # 50 Hz state poll
        self.create_timer(1.0, self._publish_diag, callback_group=cb)
        self._server = ActionServer(
            self, GripperCommand, 'gripper_cmd',
            execute_callback=self._execute,
            goal_callback=self._on_goal,
            cancel_callback=lambda gh: CancelResponse.ACCEPT,
            callback_group=cb)

    # ---- unit conversion helpers (single place for conventions) ----
    def _gap_to_joint(self, gap):
        return gap * self._p('gap_to_joint')

    # ---- state cache ----
    def _poll(self):
        st = self._tp.read_state()
        with self._state_lock:
            self._state, self._last_update = st, time.monotonic()
        js = JointState()
        js.header.stamp = self.get_clock().now().to_msg()
        js.name = [self._p('joint_name')]
        js.position = [self._gap_to_joint(st['gap'])]
        js.velocity = [st['vel'] * self._p('gap_to_joint')]
        js.effort = [st['effort']]
        self._js_pub.publish(js)

    def _get_state(self):
        with self._state_lock:
            return dict(self._state), time.monotonic() - self._last_update

    def _publish_diag(self):
        st, age = self._get_state()
        s = DiagnosticStatus(name='gripper', hardware_id='parallel_gripper')
        s.level = DiagnosticStatus.ERROR if st['fault'] else (
            DiagnosticStatus.WARN if age > 0.5 else DiagnosticStatus.OK)
        s.message = 'fault' if st['fault'] else ('stale state' if age > 0.5 else 'ok')
        s.values = [KeyValue(key='gap_m', value=f"{st['gap']:.4f}"),
                    KeyValue(key='state_age_s', value=f'{age:.3f}'),
                    KeyValue(key='object', value=str(st['object']))]
        msg = DiagnosticArray()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.status = [s]
        self._diag_pub.publish(msg)

    # ---- action handling ----
    def _on_goal(self, goal_request):
        st, age = self._get_state()
        if st['fault'] or age > 1.0:
            self.get_logger().warn('Rejecting goal: fault or stale state')
            return GoalResponse.REJECT
        return GoalResponse.ACCEPT

    def _make_result(self, st, reached, stalled):
        r = GripperCommand.Result()
        r.position, r.effort = st['gap'], st['effort']
        r.reached_goal, r.stalled = reached, stalled
        return r

    def _execute(self, goal_handle):
        cmd = goal_handle.request.command
        target = min(max(cmd.position, 0.0), self._p('max_gap'))
        effort = cmd.max_effort if cmd.max_effort > 0.0 else self._p('default_effort')
        effort = min(effort, self._p('effort_limit'))              # enforce hard ceiling

        st, _ = self._get_state()
        stroke = abs(target - st['gap'])
        timeout = 2.0 * stroke / max(self._p('speed'), 1e-3) + self._p('timeout_margin')

        self._tp.send_target(target, self._p('speed'), effort)
        t0, stall_since = time.monotonic(), None

        while rclpy.ok():
            if goal_handle.is_cancel_requested:
                self._tp.stop()
                st, _ = self._get_state()
                goal_handle.canceled()
                return self._make_result(st, False, False)

            st, _ = self._get_state()
            elapsed = time.monotonic() - t0
            reached = abs(st['gap'] - target) <= self._p('goal_tolerance')
            stalled = False

            if elapsed >= self._p('guard_time'):                    # ignore stale pre-command status
                if st['object'] or abs(st['vel']) < self._p('stall_vel'):
                    stall_since = stall_since or time.monotonic()
                    stalled = (time.monotonic() - stall_since) >= self._p('stall_time') \
                              or st['object']
                else:
                    stall_since = None

            fb = GripperCommand.Feedback()
            fb.position, fb.effort = st['gap'], st['effort']
            fb.reached_goal, fb.stalled = reached, stalled
            goal_handle.publish_feedback(fb)

            if st['fault']:
                self._tp.stop()
                goal_handle.abort()
                return self._make_result(st, False, False)
            if reached and elapsed >= self._p('guard_time'):
                goal_handle.succeed()
                return self._make_result(st, True, False)
            if stalled and not reached:
                if self._p('allow_stalling'):
                    goal_handle.succeed()
                else:
                    goal_handle.abort()
                return self._make_result(st, False, True)
            if elapsed > timeout:
                self._tp.stop()
                self.get_logger().error('Gripper move timed out')
                goal_handle.abort()
                return self._make_result(st, False, False)
            time.sleep(0.01)

        goal_handle.abort()
        return self._make_result(st, False, False)


def main():
    rclpy.init()
    node = ParallelGripperDriver()
    executor = MultiThreadedExecutor(num_threads=4)
    executor.add_node(node)
    try:
        executor.spin()
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

Design notes for this driver:

- **Single conversion point.** `_gap_to_joint` is the only place where gap and joint conventions meet.
- **Guard time.** The first status after a command can still show the previous "stopped" state. The guard time prevents a false immediate stall or false "reached" result.
- **Hard force ceiling.** The driver clamps requested effort to `effort_limit` regardless of what the client sends.
- **Concurrency.** A reentrant callback group and a multithreaded executor allow the state poll timer to run while the action's execute callback loops. Without this, a blocking execute callback can starve the timers.
- **Timeout derived from stroke.** The timeout follows the same estimate as $T_{timeout} = k\,\frac{\Delta s}{v} + T_{margin}$ with $k=2$.
- **Defined failure paths.** Fault, stale state, cancel, and timeout each end the goal explicitly.

For production, use a persistent transport with reconnect logic, convert the node to a **lifecycle node** so that configure and activate stages open and close the connection cleanly, and add a watchdog that publishes a fault when no device update has arrived within a limit.

### Grasp Sequence Through the Action Interface

```mermaid
sequenceDiagram
    autonumber
    participant App as Application or MoveIt Task
    participant Act as Gripper Action Server
    participant Drv as Driver Logic
    participant HW as Gripper Hardware
    App->>Act: send_goal position 0.0 and max_effort 30
    Act->>Drv: validate and clamp goal
    Drv->>HW: write target and force
    loop until terminal state
        HW-->>Drv: position velocity object flag
        Drv-->>Act: update cached state
        Act-->>App: feedback position stalled reached_goal
    end
    HW-->>Drv: object detected and velocity near zero
    Drv-->>Act: stalled true and reached_goal false
    Act-->>App: result succeeded with stalled true
    App->>App: check width window and attach object
    App->>App: lift and verify grip persists
```

### Command-Line Operation and Debugging

```bash
# Start the driver and inspect the interface
ros2 run my_gripper_driver parallel_gripper_driver
ros2 action list -t
ros2 action info /gripper_cmd

# Send a close command with feedback
ros2 action send_goal /gripper_cmd control_msgs/action/GripperCommand \
  "{command: {position: 0.0, max_effort: 30.0}}" --feedback

# Observe state
ros2 topic echo /joint_states
ros2 topic hz /joint_states
ros2 topic echo /diagnostics

# ros2_control inspection
ros2 control list_controllers
ros2 control list_hardware_components
ros2 control list_hardware_interfaces
```

**Output**

An illustrative result for a grasp on a 40 mm part (values depend on the device, driver, and distribution):



```
Waiting for an action server to become available...
Sending goal:
     command:
  position: 0.0
  max_effort: 30.0

Goal accepted with ID: 3b1f...
Feedback:
    position: 0.0521
    effort: 0.0
    stalled: false
    reached_goal: false

Feedback:
    position: 0.0400
    effort: 0.0
    stalled: true
    reached_goal: false

Result:
    position: 0.0400
    effort: 0.0
    stalled: true
    reached_goal: false

Goal finished with status: SUCCEEDED
```

A `SUCCEEDED` status with `stalled: true` and `reached_goal: false` is the expected signature of a successful grasp on an object. The application then validates the 40 mm width against the part's expected window.

### Driving Non-Gripper Tools

Not every tool is a position-controlled joint. The mapping from tool type to ROS interface follows what the tool does and what feedback it provides.

| Tool type | Recommended ROS interface | Feedback | Notes |
| --- | --- | --- | --- |
| Pneumatic gripper | `SetBool` service or a custom command topic plus state topic | Open/closed sensors as `Bool` or a state message | Use the state sensors, not the command, to confirm position |
| Vacuum gripper | `SetBool` service, plus a pressure topic | Vacuum level (`std_msgs/Float32` or custom), `part_present` | Filter pressure to avoid nuisance dropouts, and require a stable window before claiming a grasp |
| Electric servo gripper | `GripperCommand` action | Joint state | The standard path |
| Screwdriver | Custom action with a program number and a result | Torque, angle, OK/NOK in the result | Result must carry the process outcome, not only "completed" |
| Spindle or deburring tool | `ros2_control` velocity command interface, or a custom action | Speed reached, load | Enable and speed limits belong in the driver |
| Dispensing or glue tool | Custom action or service, often triggered along a path | Flow OK, pressure | Path-synchronous triggering usually needs the robot controller, not ROS messaging |
| Tool changer | Service (`Trigger` or custom) plus tool ID topic | Locked, unlocked, tool ID | Coordinate with the planner's active tool description |
| Force/torque sensor on a tool | Sensor interface publishing `geometry_msgs/msg/WrenchStamped` | Wrench | Frame, bias, and gravity compensation must be configured |

**Example**

A generic custom action for process tools, defined in an interface package (`ToolCommand.action`):



```
# Goal
string command_name              # for example "run_program", "start", "stop"
float64[] parameters             # numeric parameters (program number, speed, ...)
float64 timeout_s
---
# Result
bool success
int32 error_code
string message
float64[] measured               # torque, angle, flow, ...
---
# Feedback
string phase                     # "starting", "running", "finishing"
float64[] measured
```

Keep process results explicit. For a screwdriving tool, a "completed" action that does not report OK/NOK is incomplete, because the planner cannot distinguish a good fastening from a failed one.

#### Tool Changing in ROS 2

- **Controller management.** The controller manager exposes services (and the `ros2 control` CLI) for loading, configuring, activating, and switching controllers, and for setting the lifecycle state of hardware components. A tool change can deactivate the old tool's controller and hardware component, and activate the new ones. Confirm the exact commands and behavior for your distribution.
- **Description handling.** Modifying the robot description at runtime is awkward. Common approaches are to include all tools in the description as fixed or conditionally used links, to restart the relevant nodes with a different description, or to use planning-scene attachments for the active tool. Pick one and document it.
- **TCP frame.** Publish the active TCP frame consistently. The planner's end-effector link, the controller's reference frame, and the robot controller's tool data should agree.
- **Payload.** If the robot controller needs payload data for the active tool and part, send it through the vendor driver's payload interface at each change.
- **Tool ID.** Publish the tool ID read by the PLC or changer, and let the application reject mismatches with the expected tool before enabling motion.

### MoveIt 2 Integration

MoveIt 2 consumes gripper drivers through a controller manager plugin and a planning-scene description.

**SRDF essentials** (conceptual):

- A planning group for the gripper joints (for example `gripper`).
- Named group states (`open`, `closed`).
- An end-effector entry that associates the gripper group with the parent arm link.
- Disabled collision pairs for adjacent links that never collide.

**Controller configuration** for the `GripperCommand` action:

```yaml
moveit_simple_controller_manager:
  controller_names:
    - arm_controller
    - gripper_controller
  gripper_controller:
    type: GripperCommand
    joints:
      - finger_joint
    action_ns: gripper_cmd
    default: true
```

The `action_ns` value must match the action name served by the driver or controller (relative to the controller's namespace). Key names and the controller manager plugin can differ by MoveIt version.

Grasp-related practices:

- Allow collisions between the fingers and the target object *only during the approach and grasp phases*, then **attach the object** to the TCP link in the planning scene after a confirmed grasp, so that carry motions plan with the object included.
- Detach after a confirmed release.
- Plan the pre-grasp approach to avoid fingertip collisions, with a final linear approach along the TCP axis.
- Treat the open/close actions as a **retryable** step with a bounded retry count, since a transient miss is common.
- Use a width check on the action result to confirm the correct part before lifting.

### Timing, Quality of Service, and Network Design

#### Latency Budget

The time from an application call to physical response is the sum of its segments:

$$t_{total} = t_{app} + t_{DDS} + t_{ctrl} + t_{drv} + t_{dev}$$

Here $t_{app}$ is client scheduling, $t_{DDS}$ is middleware transport and discovery overhead, $t_{ctrl}$ is the controller or action-server handling time, $t_{drv}$ is driver processing and the device protocol transfer, and $t_{dev}$ is the gripper's own response time. Measure these on the target system. [Inference: gripper device response is often the largest term, so optimizing middleware first rarely pays off.]

For a `ros2_control` path with update rate $f$, a command can wait up to one control period before being applied:

$$t_{ctrl,max} \approx \frac{1}{f}$$

#### Quality of Service

| Data | Typical QoS choice | Reason |
| --- | --- | --- |
| `joint_states` | Default or sensor-data (best effort) for high-rate data | Latest value matters more than reliability |
| Actions | Reliable (the default for action internals) | Goals and results must not be lost |
| Diagnostics | Reliable, modest depth | Low rate, loss is undesirable |
| Tool state flags that gate safety-related logic in the application | Reliable, transient local where late joiners need the last value | A newly started node needs the current state |

Network and deployment points:

- Set `ROS_DOMAIN_ID` to isolate cells from each other.
- Select one RMW (middleware) implementation across the system. Mixing implementations can cause subtle interoperability issues, and performance differs between them.
- Avoid heavy topics (images, point clouds) on the same network segment as gripper control unless the network is engineered for it.
- For wireless links, treat dropouts as normal and make the driver fail into a defined state.
- Prefer wired Ethernet or a direct connection to the gripper's control hardware.
- For microcontroller-based grippers, micro-ROS can expose a node over a serial or UDP link to an agent, but test jitter and reconnect behavior before relying on it.

### Safety, Security, and Failure Behavior

- **ROS is not a safety system.** Safety functions (E-stop, guard monitoring, safe force limits, safe lock monitoring on a tool changer) must be implemented in safety-rated hardware or controllers evaluated against standards such as ISO 10218-1/-2, ISO/TS 15066 for collaborative operation, and ISO 13849-1. Check current editions and applicability.
- **Enforce limits in the driver.** Clamp force, speed, and position at the driver even if the client requests more. Take limits from parameters that only an administrator can change.
- **Define loss behavior.** Decide what the gripper does if the driver crashes, the network drops, or power fails (hold, release, or stay at last command). This is a hazard-analysis decision implemented first in hardware (spring-return, self-locking, check valves) and only secondarily in software.
- **Watchdog and stale data.** The driver should stop motion or flag a fault if the device stops answering. Clients should treat old joint state as unreliable.
- **Command ownership.** Only one component should command a given gripper. Two controllers writing to the same interface produce erratic behavior. `ros2_control` enforces exclusive interface claims for controllers, but a standalone node and a controller can still collide.
- **Collaborative operation.** Finger geometry, pinch points, and gripping force are part of the risk assessment. A free-form force parameter exposed to every client can undermine that assessment.
- **Security.** DDS traffic is unencrypted by default. SROS2 provides authentication, access control, and encryption for ROS 2 when configured. Restrict network exposure of the device's own interface (for example Modbus TCP has no built-in authentication). Treat driver packages as executable code on the robot computer and control their distribution.
- **Logging.** Record commands, results, and faults with timestamps (rosbag for topics and actions, plus driver logs), because intermittent gripper faults are hard to reproduce.

### Testing and Simulation

| Level | What to check | Tools |
| --- | --- | --- |
| Protocol unit tests | Frame encoding and decoding, unit conversion, clamping | `pytest`, `gtest` with recorded device responses |
| Driver with mock transport | Action semantics (success, stall, cancel, timeout, fault), reconnect | Mock transport and `launch_testing` |
| `ros2_control` with mock hardware | Controller and URDF wiring | Mock hardware component, controller manager CLI |
| Physics simulation | Grasp behavior, contact, collision geometry | Gazebo with `gz_ros2_control` (name and setup version-dependent), or another simulator |
| Hardware-in-the-loop | Real timing, force, and result codes | Test fixtures with known parts and a calibrated width gauge |
| Fault injection | Unplug the cable, remove air or power, block the fingers, send out-of-range goals | Manual test plan |
| Soak test | Many cycles, with logs of command-to-result time and fault counts | Automated cycle node |
| Upgrade regression | Behavior after a distribution, driver, or gripper firmware update | Saved test scenarios |

Simulation caveats: physics engines approximate friction and contact, so a grasp that works in simulation may slip on hardware. Treat simulation as a check of logic and interfaces, not of grip force margins.

### Ecosystem Examples

The table lists common integration patterns for orientation. Package names, maintenance status, and supported distributions change over time, so verify each before adoption.

| Gripper or tool family | Typical ROS 2 integration pattern | Notes |
| --- | --- | --- |
| Robotiq 2-finger grippers | Community or vendor drivers exposing `GripperCommand`, often over Modbus RTU through a serial adapter or the robot's tool connector [Unverified: confirm current repositories] | Raw 0 to 255 position values need calibrated mapping to meters |
| Franka Hand | Vendor-provided gripper action servers with grasp, move, homing, and stop actions in addition to the standard interface [Unverified: confirm current action definitions] | Grasp action carries width, speed, force, and epsilon tolerances |
| Universal Robots tool connector | UR ROS 2 driver with tool communication forwarding for serial grippers, plus URCap-based gripper drivers [Unverified: confirm feature support by driver version] | Only one component may own the tool serial port |
| Dynamixel-based grippers | `ros2_control` hardware plugin for Dynamixel servos, with position or current-limited control | Current limit stands in for force |
| OnRobot, Schunk, Festo, and similar | Vendor or community drivers, often socket or fieldbus based | Check for standard `GripperCommand` support |
| Pneumatic I/O grippers | Standalone node with `SetBool` plus state topic, or a PLC bridge | State sensors confirm open and closed |
| Vacuum tools | Standalone node publishing vacuum level and part-present flag | Debounce and release verification |

### Design Rules for Gripper Drivers

1. **Separate protocol from ROS.** A transport class with no ROS imports is testable with plain unit tests.
2. **Expose capabilities, not assumptions.** Publish what the device supports (force control, speed control, feedback) as parameters or a service so clients can adapt.
3. **Normalize units in one place.** Convert at the boundary and document the conventions.
4. **Time-limit every wait.** A missing acknowledgment ends in an aborted goal with a clear message.
5. **Report structured outcomes.** Distinguish reached, stalled on an object, fault, cancel, and timeout.
6. **Guard against stale status.** Wait for a moving indication or a guard time before accepting "in position".
7. **Make cancel real.** Cancel must stop the device, not only end the goal.
8. **Use lifecycle management.** Open connections in configure, enable outputs in activate, and release everything in deactivate and cleanup.
9. **Publish diagnostics.** Connection state, fault code, temperature, firmware, and cycle count simplify maintenance.
10. **Keep parameters declarative.** IP address, serial port, limits, and timeouts live in parameters, not in code.
11. **Provide a simulation mode.** A mock transport or mock hardware component allows offline development.
12. **Version the interface.** Document message conventions and changes, and keep launch files and parameter files in the same package.

### Common Pitfalls

1. **Treating stall as failure.** A closing gripper that stops on a part reports a stall. Rejecting it makes every grasp "fail".
2. **Treating "no error" as "grasp succeeded."** A gripper that closes fully on nothing reports a valid position. Check the width window and the object flag.
3. **Gap versus joint position confusion.** A two-finger gripper commanded in the wrong convention opens by half or double the intended amount.
4. **Assuming `max_effort` reaches the hardware.** Position-based generic controllers may ignore it. Verify with a force measurement.
5. **Blocking inside `read()` or `write()`.** Network or serial waits in the control loop cause missed deadlines and controller faults.
6. **Executor starvation.** A long-running action callback on a single-threaded executor blocks state polling. Use a multithreaded executor and a reentrant callback group.
7. **Stale status after a command.** The first reading may reflect the previous state, producing false "reached" or false stalls.
8. **Two owners of one device.** A driver and another tool (a vendor URCap, a PLC, a teach pendant) command the same gripper.
9. **No reconnect logic.** A brief cable disturbance permanently kills the driver.
10. **Ignoring distribution differences.** Controller names, hardware interface signatures, launch parameters, and mock hardware names change between ROS 2 releases.
11. **Using simulation friction values as truth.** Simulated grip success does not guarantee real grip.
12. **Unbounded force or speed through the interface.** Any client can then exceed limits set by the risk assessment.
13. **Missing diagnostics.** Intermittent gripper faults cannot be traced without logs of commands, results, and device status.
14. **Forgetting to update the planning scene.** After a grasp, an unattached object lets the planner drive it through obstacles.

### Commissioning Checklist

1. Verify wiring, power, and communication settings (IP, serial parameters, device ID) with the vendor's tool before involving ROS.
2. Run the driver in simulation or mock mode, and confirm all actions, topics, and parameters appear as documented.
3. Connect the real device with limits set low, and check the conventions: command a small opening change and confirm direction, units, and the reported position.
4. Calibrate the position range (fully open and fully closed) and record it in parameters.
5. Verify force against a measurement (a load cell or calibrated test piece) at several effort values.
6. Exercise each result path: free motion, grasp on a test part, wrong-size part, cancel mid-motion, timeout (block the fingers), and device fault.
7. Verify loss behavior: stop the driver, unplug the cable, remove power or air, and confirm the gripper's actual state matches the risk assessment.
8. Integrate with the planner and run the full pick-and-place cycle at low speed, then at production speed, logging command-to-result time.
9. Run a soak test and review the timing and fault statistics.
10. Archive the exact driver version, distribution, parameter files, and firmware versions.

**Conclusion**

A ROS or ROS 2 gripper driver succeeds when it hides protocol details behind standard interfaces and still reports the physical truth: whether the fingers moved, stalled on a part, or failed. The `ros2_control` path suits joint-like grippers that share a control loop with the arm, while a standalone node suits rich or non-joint tools, and both can expose the same `GripperCommand` action to planners. Reliable results come from consistent unit conventions, bounded waits, structured outcomes, a real-time-safe data path, clamped limits, and defined behavior on faults. Safety-rated protection remains in hardware and safety controllers, with ROS-side checks as an extra layer.

**Related Topics**

- `ros2_control` hardware interface development and controller chaining
- Writing lifecycle (managed) nodes for device drivers
- MoveIt 2 grasp planning, MoveIt Task Constructor, and planning-scene attachment
- Behavior trees for pick-and-place with gripper retry logic
- Modbus RTU and TCP register-map design for electric grippers
- IO-Link and fieldbus bridges between PLCs and ROS 2
- URCap-style plugins and vendor tool-communication drivers
- micro-ROS for microcontroller-based end-effectors
- Force/torque sensing and wrench handling for tools
- SROS2 security configuration for robot cells
- Gazebo and physics-based grasp simulation with `ros2_control`
- Diagnostics aggregation and predictive maintenance for end-effectors
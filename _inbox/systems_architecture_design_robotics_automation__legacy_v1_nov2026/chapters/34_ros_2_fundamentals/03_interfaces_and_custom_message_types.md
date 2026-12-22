## Interfaces and Custom Message Types


### Overview

In ROS 2, an **interface** is the typed contract that nodes use to exchange data. ROS 2 defines three interface kinds:

- **Message (`.msg`)**: a one-way, typed data structure sent over a **topic** (publish/subscribe, many-to-many, asynchronous).
- **Service (`.srv`)**: a request/response pair used for short synchronous-style calls (one response per request).
- **Action (`.action`)**: a goal/result/feedback triple used for long-running, preemptible tasks.

Interfaces are language-neutral definitions. At build time, ROS 2 generates C, C++, and Python code (plus type support for the middleware) from them. Both the publisher and subscriber of a topic must agree on the interface definition, so well-designed interfaces are a core architectural decision in any robotic system.

**Key Points**

- Interface definitions are source files, not code. Code generation is handled by the `rosidl` toolchain.
- Custom interfaces should live in a **dedicated `ament_cmake` package**, separate from node implementations.
- Message, service, and action types are addressed as `<package>/<kind>/<Name>`, for example `my_robot_interfaces/msg/RobotStatus`.
- Reuse standard interfaces (`geometry_msgs`, `sensor_msgs`, `nav_msgs`, `std_srvs`, ...) before inventing new ones.

### Code Generation Pipeline

`.msg`, `.srv`, and `.action` files are first converted to **IDL** (OMG Interface Definition Language) by `rosidl_adapter`. Language generators then produce typed code, and type-support packages connect that code to the **RMW** (ROS Middleware Interface, the abstraction over DDS or other transports).

```mermaid
flowchart LR
    A[".msg / .srv / .action files"] --> B["rosidl_adapter"]
    B --> C[".idl files"]
    C --> D["rosidl_generator_c"]
    C --> E["rosidl_generator_cpp"]
    C --> F["rosidl_generator_py"]
    D --> G["rosidl_typesupport_* (introspection + RMW-specific)"]
    E --> G
    F --> G
    G --> H["RMW implementation (e.g., Fast DDS, Cyclone DDS)"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="13">
<title>Interface Package Dependency Layout (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-weight="bold">Interface Package Dependency Layout (svg_diagram)</text>
<rect x="220" y="50" width="200" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="320" y="73" text-anchor="middle">my_robot_interfaces</text>
<text x="320" y="90" text-anchor="middle" font-size="11">(ament_cmake: msg / srv / action)</text>
<rect x="30" y="190" width="160" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="110" y="212" text-anchor="middle">my_robot_driver</text>
<text x="110" y="228" text-anchor="middle" font-size="11">(C++ node)</text>
<rect x="240" y="190" width="160" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="320" y="212" text-anchor="middle">my_robot_planner</text>
<text x="320" y="228" text-anchor="middle" font-size="11">(Python node)</text>
<rect x="450" y="190" width="160" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="530" y="212" text-anchor="middle">my_robot_ui</text>
<text x="530" y="228" text-anchor="middle" font-size="11">(Python node)</text>
<line x1="110" y1="190" x2="270" y2="100" stroke="#374151" stroke-width="1.5" />
<line x1="320" y1="190" x2="320" y2="100" stroke="#374151" stroke-width="1.5" />
<line x1="530" y1="190" x2="370" y2="100" stroke="#374151" stroke-width="1.5" />
<text x="320" y="275" text-anchor="middle" font-size="11">Each node package depends on the interface package; nodes never depend on each other for types.</text>
</svg>

### Message Definition Syntax (`.msg`)

A `.msg` file contains **fields** (a type followed by a name) and **constants**, one per line. `#` starts a comment.

#### Built-in Field Types

| Type | Notes |
| --- | --- |
| `bool` | Boolean |
| `byte` | Raw octet (8 bits) |
| `char` | Unsigned 8-bit value (kept for legacy reasons; prefer `uint8` or `string`) |
| `float32`, `float64` | IEEE 754 floating point |
| `int8`, `uint8`, `int16`, `uint16`, `int32`, `uint32`, `int64`, `uint64` | Fixed-width integers |
| `string` | UTF-8 string (unbounded) |
| `wstring` | Wide string (UTF-16) |

ROS 2 `.msg` files do **not** support `time` or `duration` as primitive types. Use the nested types `builtin_interfaces/Time` and `builtin_interfaces/Duration` instead.

#### Arrays and Bounds

| Declaration | Meaning |
| --- | --- |
| `int32[3] v` | Fixed-size array of exactly 3 elements |
| `int32[] v` | Unbounded sequence |
| `int32[<=5] v` | Bounded sequence of at most 5 elements |
| `string<=10 s` | String of at most 10 characters |
| `string<=10[<=5] names` | Bounded sequence of bounded strings |

#### Nested Types, Constants, and Defaults



```
# Nested type from another package
geometry_msgs/Pose pose

# Nested type from the SAME package: omit the package prefix
JointCommand last_command

# Constants: TYPE NAME=VALUE (name must be UPPERCASE)
uint8 MODE_IDLE=0
uint8 MODE_AUTO=2

# Default values: TYPE name DEFAULT (separated by whitespace, no '=')
uint8 mode 0
float32 max_speed 0.5
string frame_id "base_link"
int32[] gains [1, 2, 3]
```

#### Naming Rules

- **Interface file names** use `CamelCase` and start with an uppercase letter (`RobotStatus.msg`). Only alphanumeric characters are allowed.
- **Field names** use `lowercase_with_underscores`, must start with a lowercase letter, and must not contain consecutive underscores or end with an underscore.
- **Constant names** use `UPPERCASE_WITH_UNDERSCORES`.
- **Package names** use lowercase letters, digits, and underscores.

### Service Definition Syntax (`.srv`)

A `.srv` file has a **request** and a **response** section separated by `---`. Either section may be empty, but the separator is required.



```
# SetMode.srv
uint8 mode          # request
---
bool success        # response
string message
```

The generated types are `SetMode` (the service type), `SetMode.Request`, and `SetMode.Response` in Python (`SetMode::Request` and `SetMode::Response` in C++).

### Action Definition Syntax (`.action`)

An action file has three sections separated by `---`: **goal**, **result**, and **feedback**.



```
# PickPlace.action

# Goal
geometry_msgs/PoseStamped pick_pose
geometry_msgs/PoseStamped place_pose
float32 max_speed 0.5
---
# Result
bool success
string message
builtin_interfaces/Duration elapsed
---
# Feedback
uint8 PHASE_APPROACH=0
uint8 PHASE_GRASP=1
uint8 PHASE_TRANSPORT=2
uint8 PHASE_RELEASE=3
uint8 phase
float32 progress    # 0.0 to 1.0
```

Internally, an action is composed of several generated interfaces: three services (`SendGoal`, `GetResult`, `CancelGoal`) and two topics (`feedback` and `status`). Goals are identified by a UUID (`unique_identifier_msgs/UUID`) assigned by the client.

### Choosing the Right Interface Kind

| Need | Interface | Rationale |
| --- | --- | --- |
| Continuous sensor or state data | Message (topic) | Decoupled, many subscribers, no blocking |
| Quick query or configuration change | Service | One request, one reply, short duration |
| Long task with progress and cancellation | Action | Feedback stream, preemption, final result |
| One-time configuration of a node | Parameter | Built into the node, not a custom interface |

**Guideline:** a service call that may take more than a few hundred milliseconds, or may need cancelling, usually should be an action. [Inference: the exact threshold depends on the application.]

### Creating a Custom Interface Package

Interfaces are generated by CMake macros. A pure `ament_python` package **cannot** define interfaces, so use an `ament_cmake` package (it may be interface-only, with no source code).

#### Package Layout



```
my_robot_interfaces/
├── CMakeLists.txt
├── package.xml
├── msg/
│   ├── RobotStatus.msg
│   └── JointCommand.msg
├── srv/
│   └── SetMode.srv
└── action/
    └── PickPlace.action
```

#### Interface Files



```
# msg/RobotStatus.msg
std_msgs/Header header

uint8 MODE_IDLE=0
uint8 MODE_MANUAL=1
uint8 MODE_AUTO=2
uint8 MODE_FAULT=3

uint8 mode 0
float32 battery_voltage        # volts
float32 battery_percentage     # 0.0 to 100.0
bool emergency_stop
geometry_msgs/Pose pose        # in the frame given by header.frame_id
string[<=8] active_faults
```



```
# msg/JointCommand.msg
# joint_names, positions, velocities, and efforts are index-aligned.
# velocities and efforts may be empty if unused.
std_msgs/Header header
string[] joint_names
float64[] positions            # rad or m
float64[] velocities           # rad/s or m/s
float64[] efforts              # N*m or N
```

The `srv/SetMode.srv` and `action/PickPlace.action` files are as shown in the syntax sections.

#### `package.xml`

```xml
<?xml version="1.0"?>
<package format="3">
  <name>my_robot_interfaces</name>
  <version>0.1.0</version>
  <description>Custom interfaces for my robot</description>
  <maintainer email="dev@example.com">Developer</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>
  <buildtool_depend>rosidl_default_generators</buildtool_depend>

  <depend>builtin_interfaces</depend>
  <depend>std_msgs</depend>
  <depend>geometry_msgs</depend>
  <depend>action_msgs</depend>

  <exec_depend>rosidl_default_runtime</exec_depend>
  <member_of_group>rosidl_interface_packages</member_of_group>

  <test_depend>ament_lint_auto</test_depend>
  <test_depend>ament_lint_common</test_depend>

  <export>
    <build_type>ament_cmake</build_type>
  </export>
</package>
```

#### `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_robot_interfaces)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(builtin_interfaces REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(action_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/RobotStatus.msg"
  "msg/JointCommand.msg"
  "srv/SetMode.srv"
  "action/PickPlace.action"
  DEPENDENCIES builtin_interfaces std_msgs geometry_msgs
)

ament_export_dependencies(rosidl_default_runtime)
ament_package()
```

**Key Points**

- Every interface file must be listed explicitly in `rosidl_generate_interfaces`. Globbing is possible but discouraged because CMake will not re-run when files are added.
- Every external package that provides a nested type must appear in `DEPENDENCIES` (and in `package.xml`).
- `rosidl_default_runtime` is required at runtime so that the generated libraries can be found.

#### Build and Verify

```bash
cd ~/ros2_ws
colcon build --packages-select my_robot_interfaces
source install/setup.bash

ros2 interface packages | grep my_robot_interfaces
ros2 interface package my_robot_interfaces
ros2 interface show my_robot_interfaces/msg/RobotStatus
ros2 interface proto my_robot_interfaces/msg/RobotStatus
ros2 interface show my_robot_interfaces/action/PickPlace
```

**Output** (abbreviated, for `ros2 interface package`):



```
my_robot_interfaces/msg/RobotStatus
my_robot_interfaces/msg/JointCommand
my_robot_interfaces/srv/SetMode
my_robot_interfaces/action/PickPlace
```

### Using Custom Interfaces in Python (`rclpy`)

Nodes should live in a separate package that lists `my_robot_interfaces` in its `package.xml` as a `<depend>` or `<exec_depend>`.

#### Publisher

```python
import rclpy
from rclpy.node import Node
from my_robot_interfaces.msg import RobotStatus


class StatusPublisher(Node):
    def __init__(self):
        super().__init__("status_publisher")
        self.pub = self.create_publisher(RobotStatus, "robot_status", 10)
        self.timer = self.create_timer(0.1, self.tick)

    def tick(self):
        msg = RobotStatus()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = "base_link"
        msg.mode = RobotStatus.MODE_AUTO
        msg.battery_voltage = 24.1
        msg.battery_percentage = 87.5
        msg.emergency_stop = False
        msg.active_faults = ["encoder_warn"]  # bounded to 8 entries
        self.pub.publish(msg)


def main():
    rclpy.init()
    node = StatusPublisher()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Constants are class attributes (`RobotStatus.MODE_AUTO`). Assigning a sequence longer than its declared bound (for example, nine entries to `string[<=8]`) is rejected by the generated Python setter.

#### Service Server and Client

```python
from my_robot_interfaces.msg import RobotStatus
from my_robot_interfaces.srv import SetMode


class ModeService(Node):
    def __init__(self):
        super().__init__("mode_service")
        self.srv = self.create_service(SetMode, "set_mode", self.handle)

    def handle(self, request, response):
        if request.mode > RobotStatus.MODE_FAULT:
            response.success = False
            response.message = f"Invalid mode {request.mode}"
        else:
            response.success = True
            response.message = "Mode accepted"
        return response
```

```python
class ModeClient(Node):
    def __init__(self):
        super().__init__("mode_client")
        self.cli = self.create_client(SetMode, "set_mode")

    def call(self, mode: int):
        if not self.cli.wait_for_service(timeout_sec=2.0):
            raise RuntimeError("set_mode service unavailable")
        req = SetMode.Request()
        req.mode = mode
        future = self.cli.call_async(req)
        rclpy.spin_until_future_complete(self, future)
        return future.result()
```

#### Action Server

```python
import time
from rclpy.action import ActionServer
from my_robot_interfaces.action import PickPlace


class PickPlaceServer(Node):
    def __init__(self):
        super().__init__("pick_place_server")
        self._server = ActionServer(self, PickPlace, "pick_place", self.execute)

    def execute(self, goal_handle):
        start = time.monotonic()
        feedback = PickPlace.Feedback()
        phases = [
            PickPlace.Feedback.PHASE_APPROACH,
            PickPlace.Feedback.PHASE_GRASP,
            PickPlace.Feedback.PHASE_TRANSPORT,
            PickPlace.Feedback.PHASE_RELEASE,
        ]
        for i, phase in enumerate(phases):
            feedback.phase = phase
            feedback.progress = i / len(phases)
            goal_handle.publish_feedback(feedback)
            time.sleep(0.5)  # placeholder for real motion

        goal_handle.succeed()
        result = PickPlace.Result()
        result.success = True
        result.message = "Done"
        elapsed = time.monotonic() - start
        result.elapsed.sec = int(elapsed)
        result.elapsed.nanosec = int((elapsed % 1) * 1e9)
        return result
```

In production code, check `goal_handle.is_cancel_requested` inside the loop and call `goal_handle.canceled()` when appropriate. This example omits cancellation handling for brevity.

### Using Custom Interfaces in C++ (`rclcpp`)

#### Node Package Configuration

```cmake
find_package(rclcpp REQUIRED)
find_package(my_robot_interfaces REQUIRED)

add_executable(status_publisher src/status_publisher.cpp)
ament_target_dependencies(status_publisher rclcpp my_robot_interfaces)
install(TARGETS status_publisher DESTINATION lib/${PROJECT_NAME})
```

Add `<depend>rclcpp</depend>` and `<depend>my_robot_interfaces</depend>` to the node package's `package.xml`.

#### Publisher

Generated headers use `snake_case` file names, and types live in the `<package>::msg` namespace.

```cpp
#include <chrono>
#include <rclcpp/rclcpp.hpp>
#include "my_robot_interfaces/msg/robot_status.hpp"

using my_robot_interfaces::msg::RobotStatus;
using namespace std::chrono_literals;

class StatusPublisher : public rclcpp::Node {
public:
  StatusPublisher() : Node("status_publisher") {
    pub_ = create_publisher<RobotStatus>("robot_status", 10);
    timer_ = create_wall_timer(100ms, [this]() {
      RobotStatus msg;
      msg.header.stamp = now();
      msg.header.frame_id = "base_link";
      msg.mode = RobotStatus::MODE_AUTO;
      msg.battery_voltage = 24.1F;
      msg.battery_percentage = 87.5F;
      msg.emergency_stop = false;
      pub_->publish(msg);
    });
  }

private:
  rclcpp::Publisher<RobotStatus>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<StatusPublisher>());
  rclcpp::shutdown();
  return 0;
}
```

#### Using an Interface in the Same Package That Defines It

If a package both defines interfaces and uses them in its own C++ code, `ament_target_dependencies` is not sufficient. Link the generated type-support target explicitly:

```cmake
rosidl_get_typesupport_target(cpp_typesupport_target
  ${PROJECT_NAME} "rosidl_typesupport_cpp")
target_link_libraries(my_node "${cpp_typesupport_target}")
```

This is the main reason to prefer a separate interface package.

### Generated Type Mapping

| `.msg` type | Python | C++ |
| --- | --- | --- |
| `bool` | `bool` | `bool` |
| `int32`, `uint8`, ... | `int` | `int32_t`, `uint8_t`, ... |
| `float32`, `float64` | `float` | `float`, `double` |
| `string` | `str` | `std::string` |
| `T[N]` (fixed) | `list`/`numpy.ndarray` | `std::array<T, N>` |
| `T[]`, `T[<=N]` | `list`/`array.array`/`numpy.ndarray` | `std::vector<T>` |
| nested `pkg/Type` | generated class | `pkg::msg::Type` |

The exact Python container for numeric sequences depends on the element type and the `rosidl_generator_py` version.

### Equivalent IDL Definition

ROS 2 can consume `.idl` files directly, which is useful when sharing definitions with non-ROS DDS systems. The following is an IDL form of a reduced `JointCommand`:



```
// my_robot_interfaces/msg/JointCommand.idl
#include "std_msgs/msg/Header.idl"

module my_robot_interfaces {
  module msg {
    struct JointCommand {
      std_msgs::msg::Header header;
      sequence<string> joint_names;
      sequence<double> positions;
      sequence<double> velocities;
      sequence<double> efforts;
    };
  };
};
```

List it in `rosidl_generate_interfaces` exactly as a `.msg` file. IDL support covers a subset of the full OMG IDL specification, so behavior may vary for advanced IDL features.

### Command-Line Interaction

```bash
# Publish a single message
ros2 topic pub --once /robot_status my_robot_interfaces/msg/RobotStatus \
  "{mode: 2, battery_percentage: 87.5, emergency_stop: false}"

# Observe messages
ros2 topic echo /robot_status

# Call a service
ros2 service call /set_mode my_robot_interfaces/srv/SetMode "{mode: 2}"

# Send an action goal with feedback
ros2 action send_goal /pick_place my_robot_interfaces/action/PickPlace \
  "{pick_pose: {header: {frame_id: base_link}, pose: {position: {x: 0.4, y: 0.1, z: 0.2}, orientation: {w: 1.0}}}, \
    place_pose: {header: {frame_id: base_link}, pose: {position: {x: 0.1, y: 0.4, z: 0.2}, orientation: {w: 1.0}}}}" \
  --feedback
```

### Design Guidelines

#### Reuse Before Inventing

- Prefer `sensor_msgs`, `geometry_msgs`, `nav_msgs`, `diagnostic_msgs`, `std_srvs`, and similar common packages. Tools such as RViz, rosbag, and Nav2 understand them natively.
- Avoid using `std_msgs` primitives (`std_msgs/Float32`, `std_msgs/String`) for domain data. A named, structured message documents intent and is easier to extend.

#### Structure and Semantics

- Include `std_msgs/Header` (timestamp and `frame_id`) in any message representing a measurement or a spatial quantity.
- Use SI units and follow REP 103 conventions (meters, radians, seconds, kilograms). State the unit in a field comment.
- Define enumerations as constants alongside the field that uses them (for example `MODE_*` with `uint8 mode`). `.msg` has no enum type.
- Keep parallel arrays index-aligned and document the invariant, or use an array of a nested message type when elements are logically records.
- Keep each message focused. Split rarely-used bulk data into a separate topic.

#### Size and Rate

The steady-state bandwidth of a topic grows with publish frequency and serialized message size:

$$B = f \cdot s$$

where $f$ is the publish rate in Hz and $s$ is the serialized message size in bytes. For example, a 200-byte message published at $f = 100$ Hz yields $B = 20000$ bytes/s, or about 20 kB/s per subscriber on a unicast transport. Messages are serialized with CDR (Common Data Representation), which adds alignment padding, so $s$ can exceed the naive sum of field sizes. For large payloads such as images and point clouds, use the existing `sensor_msgs` types and consider compressed transports.

#### Bounded and Fixed-Size Types

- Fixed-size arrays and bounded sequences allow the middleware and generated code to make stronger assumptions about maximum size.
- Zero-copy or loaned-message transports generally require **fixed-size (plain) types** that contain no unbounded strings or sequences. Support depends on the RMW implementation and its configuration, so verify against your chosen middleware.

#### Evolution and Compatibility

- ROS 2 messages have no built-in field-level versioning or optional fields. Adding, removing, or reordering a field changes the wire format.
- Newer distributions introduce **type hashes** (REP 2011) that let endpoints detect mismatched definitions. [Unverified: exact availability and enforcement depend on the distribution and RMW; check the release documentation for your distro.]
- Recommended practice: treat published interfaces as stable. For breaking changes, introduce a new interface (for example `RobotStatusV2`) and migrate consumers, rather than editing in place.
- Rebuild and redeploy **all** packages that depend on a changed interface, so that every node uses the same generated code.

### Testing Interfaces

Serialization round-trip tests catch bounds and field mistakes early.

```python
import pytest
from rclpy.serialization import serialize_message, deserialize_message
from my_robot_interfaces.msg import RobotStatus


def test_round_trip():
    original = RobotStatus()
    original.mode = RobotStatus.MODE_AUTO
    original.battery_percentage = 55.0
    original.active_faults = ["a", "b"]

    data = serialize_message(original)
    restored = deserialize_message(data, RobotStatus)

    assert restored.mode == RobotStatus.MODE_AUTO
    assert restored.battery_percentage == pytest.approx(55.0)
    assert list(restored.active_faults) == ["a", "b"]


def test_bounds_enforced():
    msg = RobotStatus()
    with pytest.raises(AssertionError):
        msg.active_faults = [str(i) for i in range(9)]
```

### Common Pitfalls

- **Interfaces in an `ament_python` package:** unsupported. Create a separate `ament_cmake` package.
- **Invalid file or field names:** a lowercase file name (`robot_status.msg`) or a field with uppercase letters fails at generation time.
- **Missing `DEPENDENCIES`:** nested types from other packages must be listed in `rosidl_generate_interfaces` and `package.xml`.
- **Stale generated code:** after changing a definition, rebuild the interface package and every dependent package, then re-source `install/setup.bash`. `--symlink-install` does not regenerate code.
- **Using `time` or `duration` primitives:** use `builtin_interfaces/Time` and `builtin_interfaces/Duration`.
- **Circular dependencies:** two interface packages must not depend on each other. Extract shared types into a third package.
- **Same-package C++ usage:** requires `rosidl_get_typesupport_target`, as shown earlier.
- **Mismatched definitions across machines:** nodes built against different versions of an interface may fail to communicate or may misinterpret data. Behavior varies by distribution and RMW.

**Conclusion**

Interfaces are the public API of a ROS 2 system. A dedicated `ament_cmake` interface package, clear naming, SI units, headers on measurements, and a conservative approach to changes keep a multi-package robot architecture decoupled, testable, and maintainable. Choose messages for streaming data, services for brief queries, and actions for long-running, cancellable work.

**Related Topics**

- Quality of Service (QoS) profiles and their interaction with message design
- Parameters and parameter interfaces (`rcl_interfaces`)
- Composition and intra-process communication (zero-copy with fixed-size types)
- Type description and type hashing (REP 2011)
- Writing custom RMW-independent bridges (for example `rosbridge`, `ros1_bridge`)
- rosbag2 recording and replay of custom messages
- `ros2 interface` and introspection tooling
- Multi-package workspace architecture and dependency management with `colcon`
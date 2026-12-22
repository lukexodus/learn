## Custom Interfaces and Message Design


### Overview

ROS 2 communication is strongly typed. Every topic, service, and action carries a type defined in an **interface definition file**. The `rosidl` toolchain (ROS Interface Definition Language) converts these files into language-specific code (C, C++, Python) plus type-support code used by the middleware.

| Interface Kind | File Extension | Sections | Used By |
| --- | --- | --- | --- |
| Message | `.msg` | 1 (fields) | Topics, nested inside other interfaces |
| Service | `.srv` | 2 (request `---` response) | Service servers and clients |
| Action | `.action` | 3 (goal `---` result `---` feedback) | Action servers and clients |

Designing interfaces well matters because they are the public API of a robotic system: changing them breaks every publisher, subscriber, recorded bag file, and downstream package that depends on them.

### Interface Generation Pipeline

```mermaid
flowchart LR
    A[".msg / .srv / .action files"] --> B["rosidl_adapter<br/>(converts to .idl)"]
    B --> C[".idl intermediate files"]
    C --> D["rosidl_generator_c"]
    C --> E["rosidl_generator_cpp"]
    C --> F["rosidl_generator_py"]
    C --> G["rosidl_typesupport_*<br/>(introspection, DDS-specific)"]
    D --> H["Language bindings + type support<br/>in install/ space"]
    E --> H
    F --> H
    G --> H
```

The `.msg`, `.srv`, and `.action` formats are converted to OMG IDL (`.idl`) files internally. Interfaces may also be authored directly in `.idl`, although `.msg`/`.srv`/`.action` are the conventional choice.

### Message Definitions (`.msg`)

#### Field Syntax

Each line declares one field as `<type> <name> [= default]`, or one constant as `<type> <NAME> = <value>`.



```
# robot_interfaces/msg/ArmStatus.msg

# Constants (UPPER_CASE names)
uint8 MODE_IDLE = 0
uint8 MODE_MOVING = 1
uint8 MODE_FAULT = 2

# Fields (lower_snake_case names)
std_msgs/Header header
string arm_id
uint8 mode 0
float64[6] joint_positions
float64[6] joint_velocities
float64[<=6] joint_efforts
bool gripper_closed false
string[] active_warnings
geometry_msgs/Pose tool_pose
```

#### Built-in Primitive Types

| ROS Type | C++ Type | Python Type |
| --- | --- | --- |
| `bool` | `bool` | `bool` |
| `byte` | `uint8_t` | `bytes` (length-1) |
| `char` | `uint8_t` | `int` |
| `float32` | `float` | `float` |
| `float64` | `double` | `float` |
| `int8`, `uint8` | `int8_t`, `uint8_t` | `int` |
| `int16`, `uint16` | `int16_t`, `uint16_t` | `int` |
| `int32`, `uint32` | `int32_t`, `uint32_t` | `int` |
| `int64`, `uint64` | `int64_t`, `uint64_t` | `int` |
| `string` | `std::string` | `str` |
| `wstring` | `std::u16string` | `str` |

`char` and `byte` are legacy-flavored types; prefer `uint8` (or `int8`) for numeric data to avoid ambiguity.

#### Array and Sequence Types

| Syntax | Meaning | C++ Mapping (typical) |
| --- | --- | --- |
| `float64[6] x` | Fixed-size array, exactly 6 elements | `std::array<double, 6>` |
| `float64[] x` | Unbounded dynamic array | `std::vector<double>` |
| `float64[<=10] x` | Bounded dynamic array, max 10 elements | `std::vector<double>` (bound enforced by type support where applicable) |
| `string<=32 s` | Bounded string, max 32 characters | `std::string` |
| `string<=32[] names` | Unbounded array of bounded strings | `std::vector<std::string>` |

Bounded types are valuable for real-time and embedded contexts (for example, micro-ROS), because they allow static memory allocation. Enforcement of bounds varies by language binding and middleware.

#### Default Values



```
int32 retries 3
string frame_id "base_link"
float64[3] offset [0.0, 0.0, 0.0]
```

Defaults apply when the message is default-constructed. Defaults cannot be used on nested message fields.

#### Constants



```
int32 X = 123
string FOO = "foo"
```

Constants are accessed as static members (for example, `robot_interfaces::msg::ArmStatus::MODE_IDLE` in C++, `ArmStatus.MODE_IDLE` in Python).

#### Nested Types and Namespacing

Nested types are referenced as `<package>/<TypeName>`, or without the package prefix only for types in the same package.



```
std_msgs/Header header
geometry_msgs/Point position
robot_interfaces/JointLimit[] limits
JointLimit limit_override    # same-package shorthand
```

Only `std_msgs/Header` is treated as a special case in ROS 1 style (bare `Header`); in ROS 2, always use the full `std_msgs/Header` form.

#### Naming Rules

| Element | Rule |
| --- | --- |
| Message/service/action type name | `UpperCamelCase`, alphanumeric, starts with a letter |
| Field name | `lower_snake_case`, alphanumeric and underscores, no consecutive or trailing underscores |
| Constant name | `UPPER_SNAKE_CASE` |
| Package name | lowercase, digits, underscores; starts with a letter |
| Reserved words | Avoid names that collide with C++ or Python keywords; the generators reject or mangle some |

### Service Definitions (`.srv`)



```
# robot_interfaces/srv/SetArmMode.srv

# Request
string arm_id
uint8 mode
---
# Response
bool success
string message
uint8 previous_mode
```

Generated types include `SetArmMode::Request`, `SetArmMode::Response`, and the combined service type. A request or response section may be empty but the `---` separator is required.

**Design guidance for services:**

- Include `bool success` and `string message` in the response so callers can distinguish failure cases without exceptions.
- Keep requests small and self-contained; do not rely on hidden server state from previous calls.
- Avoid using a service for work that takes seconds or longer; use an action.

### Action Definitions (`.action`)



```
# robot_interfaces/action/MoveArm.action

# Goal
geometry_msgs/PoseStamped target_pose
float32 max_velocity_scale 1.0
float32 timeout_sec 30.0
---
# Result
uint8 OUTCOME_SUCCESS = 0
uint8 OUTCOME_COLLISION = 1
uint8 OUTCOME_TIMEOUT = 2
uint8 OUTCOME_UNREACHABLE = 3

uint8 outcome
float32 final_position_error
---
# Feedback
float32 progress_fraction
geometry_msgs/Pose current_pose
float32 estimated_time_remaining_sec
```

Each action generates goal, result, and feedback message types plus the internal `SendGoal`, `GetResult`, and `FeedbackMessage` wrappers (which include a `unique_identifier_msgs/UUID`).

### Creating an Interface Package

#### Directory Layout



```
robot_interfaces/
├── CMakeLists.txt
├── package.xml
├── msg/
│   ├── ArmStatus.msg
│   └── JointLimit.msg
├── srv/
│   └── SetArmMode.srv
└── action/
    └── MoveArm.action
```

Interface generation requires an `ament_cmake` package. Pure `ament_python` packages cannot generate interfaces; place interfaces in a dedicated `ament_cmake` package and depend on it from Python packages.

#### `package.xml`

```xml
<?xml version="1.0"?>
<package format="3">
  <name>robot_interfaces</name>
  <version>0.1.0</version>
  <description>Custom messages, services, and actions for the robot arm</description>
  <maintainer email="dev@example.com">Robotics Team</maintainer>
  <license>Apache-2.0</license>

  <buildtool_depend>ament_cmake</buildtool_depend>
  <buildtool_depend>rosidl_default_generators</buildtool_depend>

  <depend>std_msgs</depend>
  <depend>geometry_msgs</depend>
  <depend>builtin_interfaces</depend>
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

Key requirements:

- `rosidl_default_generators` as a build tool dependency.
- `rosidl_default_runtime` as an exec dependency.
- Membership in the `rosidl_interface_packages` group.
- Any package whose types are referenced by your `.msg` files (here `std_msgs`, `geometry_msgs`) must be listed as dependencies. Actions also need `action_msgs`.

#### `CMakeLists.txt`

```cmake
cmake_minimum_required(VERSION 3.8)
project(robot_interfaces)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(builtin_interfaces REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/JointLimit.msg"
  "msg/ArmStatus.msg"
  "srv/SetArmMode.srv"
  "action/MoveArm.action"
  DEPENDENCIES std_msgs geometry_msgs builtin_interfaces
)

ament_export_dependencies(rosidl_default_runtime)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()

ament_package()
```

List every interface file explicitly. Globbing is possible with `file(GLOB ...)` but is discouraged because CMake will not re-run when files are added.

#### Build and Verify

```bash
cd ~/ros2_ws
colcon build --packages-select robot_interfaces
source install/local_setup.bash

ros2 interface list | grep robot_interfaces
ros2 interface show robot_interfaces/msg/ArmStatus
ros2 interface proto robot_interfaces/srv/SetArmMode
ros2 interface package robot_interfaces
```

### Using Custom Interfaces

#### C++ Consumer

`package.xml`: add `<depend>robot_interfaces</depend>`.

`CMakeLists.txt`:

```cmake
find_package(rclcpp REQUIRED)
find_package(robot_interfaces REQUIRED)

add_executable(status_pub src/status_pub.cpp)
target_link_libraries(status_pub
  rclcpp::rclcpp
  ${robot_interfaces_TARGETS})   # or use ament_target_dependencies on older distributions
```

[Unverified] The exact CMake target-linking idiom (`${robot_interfaces_TARGETS}`, `robot_interfaces::robot_interfaces__rosidl_typesupport_cpp`, or `ament_target_dependencies`) depends on the ROS 2 distribution; consult the documentation for yours.

```cpp
#include "rclcpp/rclcpp.hpp"
#include "robot_interfaces/msg/arm_status.hpp"

using ArmStatus = robot_interfaces::msg::ArmStatus;

class StatusPub : public rclcpp::Node
{
public:
  StatusPub() : Node("status_pub")
  {
    pub_ = create_publisher<ArmStatus>("arm_status", 10);
    timer_ = create_wall_timer(std::chrono::milliseconds(100), [this]() {
      ArmStatus msg;
      msg.header.stamp = now();
      msg.header.frame_id = "base_link";
      msg.arm_id = "arm_left";
      msg.mode = ArmStatus::MODE_IDLE;
      msg.joint_positions = {0.0, 0.1, 0.2, 0.3, 0.4, 0.5};
      pub_->publish(msg);
    });
  }
private:
  rclcpp::Publisher<ArmStatus>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};
```

Header naming: the generated header path converts `UpperCamelCase` type names to `lower_snake_case` (`ArmStatus` becomes `arm_status.hpp`).

#### Python Consumer

`package.xml`: add `<depend>robot_interfaces</depend>` (or `<exec_depend>`).

```python
import rclpy
from rclpy.node import Node
from robot_interfaces.msg import ArmStatus
from robot_interfaces.srv import SetArmMode


class StatusNode(Node):
    def __init__(self):
        super().__init__('status_node')
        self.pub = self.create_publisher(ArmStatus, 'arm_status', 10)
        self.srv = self.create_service(SetArmMode, 'set_arm_mode', self.on_set_mode)
        self.mode = ArmStatus.MODE_IDLE
        self.create_timer(0.1, self.tick)

    def tick(self):
        msg = ArmStatus()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.header.frame_id = 'base_link'
        msg.arm_id = 'arm_left'
        msg.mode = self.mode
        msg.joint_positions = [0.0, 0.1, 0.2, 0.3, 0.4, 0.5]
        self.pub.publish(msg)

    def on_set_mode(self, request, response):
        response.previous_mode = self.mode
        if request.mode > ArmStatus.MODE_FAULT:
            response.success = False
            response.message = f'invalid mode {request.mode}'
            return response
        self.mode = request.mode
        response.success = True
        response.message = 'ok'
        return response
```

Python note: fixed-size array fields (for example, `float64[6]`) must be assigned sequences of the correct length, otherwise an `AssertionError` is raised by the generated setter.

### Message Design Principles

#### Core Guidelines

**Key Points**

- **Model data, not behavior.** Messages carry state and commands; they should not encode implementation details of a particular node.
- **Reuse standard types first.** Prefer `geometry_msgs`, `sensor_msgs`, `nav_msgs`, `diagnostic_msgs`, and `builtin_interfaces` types before inventing new ones. Standard types interoperate with RViz, `tf2`, Nav2, MoveIt 2, rosbag tooling, and third-party nodes.
- **Keep messages small and focused.** One message should represent one concept. Avoid catch-all "god messages".
- **Use SI units and ROS conventions (REP 103).** Meters, radians, seconds, kilograms; right-handed coordinate frames. Document the unit in a comment next to each field.
- **Always include timing and frame information for sensor-like data.** Use `std_msgs/Header` (timestamp and `frame_id`).
- **Prefer explicit over implicit.** Use enums (constants) and named fields instead of magic numbers or packed strings.
- **Design for evolution.** Interfaces are hard to change once deployed (see Versioning below).

#### Choosing Between Topic, Service, and Action Interfaces

| Need | Interface |
| --- | --- |
| Continuous stream or state broadcast | Message on a topic |
| Short query or command with acknowledgment | Service |
| Long-running, cancellable task with progress | Action |
| Runtime tuning of a node | Parameter (not a custom interface) |

#### Header Usage



```
std_msgs/Header header
# header.stamp      : time of measurement/validity (not publish time, when they differ)
# header.frame_id   : coordinate frame the data is expressed in
```

Include a header when consumers need time alignment, filtering, or frame transformation. Omit it for pure configuration or event messages that have no temporal or spatial meaning.

#### Enumerations via Constants

ROS interface files have no native `enum`. The idiomatic pattern is constants grouped with a field of the matching integer type:



```
uint8 STATE_UNKNOWN = 0
uint8 STATE_READY = 1
uint8 STATE_BUSY = 2
uint8 STATE_ERROR = 3
uint8 state 0
```

Always reserve `0` for an "unknown" or "unset" value so that a default-constructed message is distinguishable from a valid state.

#### Representing Optional Fields

`.msg` has no optional type. Common patterns:

| Pattern | Example | Trade-off |
| --- | --- | --- |
| Sentinel value | `float64 temperature NaN` is not expressible as a default in all cases; document `NaN` meaning "not measured" | Consumers must check; `NaN` semantics apply only to floating-point |
| Companion flag | `bool has_temperature` + `float64 temperature` | Explicit, slightly verbose |
| Bounded array of 0 or 1 | `float64[<=1] temperature` | Expresses optionality structurally, less ergonomic |
| Separate message types | `ArmStatus` and `ArmStatusWithTemperature` | Clear but multiplies types |

Choose one pattern per project and apply it consistently.

#### Arrays: Fixed, Bounded, or Unbounded

| Choice | Use When |
| --- | --- |
| Fixed `T[N]` | Size is part of the contract (for example, 6-DOF arm, 3D vector) |
| Bounded `T[<=N]` | Variable length with a known maximum; needed for static-allocation and embedded targets |
| Unbounded `T[]` | Genuinely variable length (for example, point clouds, detections) |

For large numeric payloads (images, point clouds), use packed byte arrays (`uint8[] data`) with descriptive metadata fields rather than arrays of nested messages; per-element overhead of nested messages can be large.

#### Parallel Arrays vs Array of Structs



```
# Parallel arrays: compact, but lengths must match (easy to get wrong)
string[] names
float64[] positions

# Array of structs: self-describing, enforces per-item integrity
robot_interfaces/JointState[] joints
```

Parallel arrays (as used by `sensor_msgs/JointState`) are compact and efficient to serialize. Arrays of structs are safer for new designs when the per-item structure is non-trivial. Validate equal lengths on the receiving side whenever parallel arrays are used.

#### Strings as Data

Avoid encoding structured data in `string` fields (for example, JSON blobs or comma-separated lists) in core interfaces. These bypass type checking, increase message size, and hinder introspection. They are acceptable for free-form diagnostics or human-readable fields.

### Service and Action Design

#### Service Response Pattern



```
# Request
uint8 mode
---
# Response
bool success
string message
```

For richer error reporting, return an enumerated error code plus a message:



```
uint8 ERR_NONE = 0
uint8 ERR_INVALID_ARGUMENT = 1
uint8 ERR_BUSY = 2
uint8 ERR_HARDWARE = 3

uint8 error_code
string message
```

#### Action Result Pattern

Include an outcome code, final metrics, and (optionally) a textual message in the result. Avoid encoding success or failure only in the goal's final status; the result message should carry domain-specific details.

#### Feedback Rate

Feedback is published as a topic. Publish at a bounded rate (for example, 1 to 10 Hz) rather than every internal iteration, to avoid flooding the network.

### Interface Versioning and Compatibility

#### Why Changes Are Breaking

Type compatibility in ROS 2 depends on the **type name and type hash/description**. Adding, removing, reordering, or retyping fields changes the serialized layout. Mismatched publishers and subscribers may fail to communicate or may mis-deserialize data, depending on the RMW and distribution. [Unverified] The degree of enforcement (for example, through type hashes introduced in newer distributions) varies by distribution and RMW implementation.

#### Change Classification

| Change | Compatibility |
| --- | --- |
| Add a new `.msg` file | Safe (no existing consumers) |
| Add a constant | Generally safe at source level; does not change wire format |
| Add a field | Breaking on the wire |
| Remove a field | Breaking on the wire and in source |
| Rename a field | Breaking in source; wire-compatible by position in some serializations but avoid relying on it |
| Change a field type or array bound | Breaking |
| Change a default value | Source-level behavioral change only |
| Reorder fields | Breaking on the wire |

#### Strategies

```mermaid
flowchart TD
    A["Need to change an interface"] --> B{"Is the interface<br/>already deployed or recorded?"}
    B -- No --> C["Edit in place"]
    B -- Yes --> D["Create a new type<br/>e.g. ArmStatusV2"]
    D --> E["Publish old and new in parallel<br/>during a deprecation window"]
    E --> F["Migrate consumers"]
    F --> G["Remove old type in a<br/>major release"]
    D --> H["Optional: write a converter node<br/>or rosbag2 converter rules"]
```

- **Add a new type** (for example, `ArmStatusV2`) rather than mutating a deployed one, and run a bridge node that republishes old to new.
- **Use semantic versioning on the interface package**, bumping the major version for wire-breaking changes.
- **Pin the interface package version** in `.repos` files and CI so every component is built against the same definitions.
- **Migrate recorded data with `rosbag2` message definition conversion** (`ros2 bag convert` with rename and field-mapping rules) when bag compatibility matters. Verify tool capability on your distribution.

### Serialization, Size, and Performance

| Concern | Guidance |
| --- | --- |
| Serialization | Messages are serialized to CDR (Common Data Representation) for DDS-based RMWs; fixed-size primitive arrays serialize efficiently |
| Large payloads | Use compact encodings (`uint8[]`), consider compressed transports (for example, `image_transport`, `compressed_image_transport`), or shared memory in a single host |
| Zero-copy | Loaned messages require fixed-size (plain-old-data) message types and RMW support; types with unbounded strings or sequences generally cannot be loaned |
| Deep nesting | Every nested message adds (de)serialization overhead; flatten hot-path messages when profiling shows it matters |
| Allocation | Bounded strings and arrays enable static allocation; avoid unbounded sequences on real-time paths |

[Inference] For high-rate real-time loops, measure the serialization and copy cost of your message types with a representative payload before finalizing a design; results depend on RMW, QoS, and hardware.

### Alternative Definition: `.idl` Files

Interfaces can be authored directly in OMG IDL, which enables features not expressible in `.msg` (such as more explicit type annotations).



```
// robot_interfaces/msg/ArmStatus.idl
#include "std_msgs/msg/Header.idl"

module robot_interfaces {
  module msg {
    module ArmStatus_Constants {
      const uint8 MODE_IDLE = 0;
    };
    @verbatim (language="comment", text="Arm status report")
    struct ArmStatus {
      std_msgs::msg::Header header;
      uint8 mode;
      double joint_positions[6];
    };
  };
};
```

List `.idl` files in `rosidl_generate_interfaces` like any other interface file. Tooling support (introspection, display) is more complete for `.msg` and `.srv` formats.

### Annotating Interfaces

Documentation comments are the primary way to communicate semantics. Comments preceding a field (or on the same line) are captured by the generators into the generated code's documentation for supported languages.



```
# Commanded end-effector velocity, expressed in `header.frame_id`.
# Units: linear m/s, angular rad/s.
geometry_msgs/Twist velocity

# Time at which the command expires. Zero means "no expiry".
builtin_interfaces/Duration timeout
```

### Testing Interfaces

#### Introspection and Round-Trip Test (Python)

```python
from rclpy.serialization import serialize_message, deserialize_message
from robot_interfaces.msg import ArmStatus


def test_round_trip():
    msg = ArmStatus()
    msg.arm_id = 'arm_left'
    msg.mode = ArmStatus.MODE_MOVING
    msg.joint_positions = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6]

    data = serialize_message(msg)
    out = deserialize_message(data, ArmStatus)

    assert out.arm_id == 'arm_left'
    assert out.mode == ArmStatus.MODE_MOVING
    assert list(out.joint_positions) == [0.1, 0.2, 0.3, 0.4, 0.5, 0.6]


def test_defaults():
    msg = ArmStatus()
    assert msg.mode == 0
    assert msg.gripper_closed is False
    assert len(msg.joint_positions) == 6
```

#### Command-Line Checks

```bash
ros2 interface show robot_interfaces/msg/ArmStatus
ros2 topic pub --once /arm_status robot_interfaces/msg/ArmStatus \
  "{arm_id: 'arm_left', mode: 1, joint_positions: [0,0,0,0,0,0]}"
ros2 service call /set_arm_mode robot_interfaces/srv/SetArmMode "{arm_id: 'arm_left', mode: 1}"
ros2 action send_goal /move_arm robot_interfaces/action/MoveArm \
  "{target_pose: {header: {frame_id: 'base_link'}, pose: {position: {x: 0.4, y: 0.0, z: 0.3}}}}" --feedback
```

#### Compatibility Checks in CI

- Build the interfaces package on every commit.
- Run a script that diffs `ros2 interface show` output against a committed baseline to flag accidental wire-format changes.
- Build all dependent packages in the same workspace to catch source-level breakage.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| `ModuleNotFoundError` or missing header for custom type | Workspace not sourced, or dependency missing in `package.xml` or `CMakeLists.txt` | Source the install space; declare `<depend>` and `find_package` |
| CMake error: unknown dependency in `rosidl_generate_interfaces` | Nested type's package missing from `DEPENDENCIES` | Add the package to `DEPENDENCIES` and `find_package` |
| Generated type not found after adding a file | File not listed in `rosidl_generate_interfaces` | List it explicitly and rebuild |
| Interfaces in an `ament_python` package | `ament_python` cannot run `rosidl` | Move them to an `ament_cmake` package |
| Field name rejected | Uppercase letters, leading underscore, or consecutive underscores | Use `lower_snake_case` |
| Python `AssertionError` on array assignment | Wrong length for a fixed-size array or wrong element type | Assign correct length and type |
| Subscriber silently receives nothing after interface edit | Stale build; publisher and subscriber built against different definitions | Clean rebuild of the interface package and all dependents |
| Circular dependency | Interface package depends on an implementation package | Keep interface packages leaf-level, depending only on other interface packages |
| Recorded bags unreadable after change | Interface modified in place | Version interfaces; use bag conversion tools |

### Project Organization



```
my_robot/
├── my_robot_interfaces/      # .msg/.srv/.action only (ament_cmake)
├── my_robot_control/         # depends on my_robot_interfaces
├── my_robot_description/
├── my_robot_bringup/
└── my_robot_tests/
```

Isolating interfaces in a dependency-light package keeps downstream build times short, simplifies versioning, and lets external tools (dashboards, bridges, simulators) depend on the definitions without pulling in implementation code.

### Best Practices

**Key Points**

- Reuse standard messages when semantics match; create custom ones only for genuinely domain-specific data.
- Keep interface packages separate, minimal, and free of logic.
- Document units, frames, ranges, and special values in comments.
- Reserve `0` for unknown or unset enumerations.
- Include `std_msgs/Header` when time or frame matters.
- Use fixed or bounded types where predictable memory matters.
- Treat a published interface as a public API: version it, never mutate silently.
- Include status fields (`success`, `message`, `error_code`) in service responses and outcome codes in action results.
- Test serialization round trips and run builds of all dependents in CI.

### Conclusion

Custom interfaces define the contract between every component in a ROS 2 system. A well-designed interface package reuses standard types, expresses semantics through clear field names, units, and constants, separates messages, services, and actions according to interaction style, and follows an explicit versioning policy. Combined with correct `rosidl` build configuration and automated tests, this approach yields stable, interoperable, and maintainable robotics software.

### Related Topics

- Standard interface packages (`std_msgs`, `geometry_msgs`, `sensor_msgs`, `nav_msgs`, `diagnostic_msgs`) and REP 103/105 conventions
- Type hashes, type description, and type introspection in recent ROS 2 distributions
- `rosidl` typesupport internals and dynamic message types (`rosidl_typesupport_introspection`)
- `ros2 bag` message conversion and schema evolution
- Loaned messages and zero-copy transport
- micro-ROS and bounded-type constraints for microcontrollers
- Message filters and time synchronization (`message_filters`)
- Interface design for Nav2, MoveIt 2, and `ros2_control` ecosystems
- Protocol bridges (`rosbridge`, Zenoh bridge, DDS-to-ROS gateways) and type mapping
- Semantic versioning and release automation for interface packages
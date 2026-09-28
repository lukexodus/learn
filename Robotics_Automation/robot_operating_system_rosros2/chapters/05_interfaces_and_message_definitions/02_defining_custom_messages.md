## Defining Custom Messages

### Overview

Custom messages let a package define application-specific data structures when standard message packages (`std_msgs`, `geometry_msgs`, `sensor_msgs`, covered in prior material) don't capture the needed semantics — a detected object with a label and confidence, a robot-specific status report, a domain-specific command structure. This section covers `.msg` file syntax, package structuring conventions for interface-defining packages, the `rosidl` code-generation pipeline, and constants and default values within message definitions.

### `.msg` File Syntax

A `.msg` file is a plain-text field list, one field per line, with no explicit type/field separator beyond whitespace.

**Example — a custom detection message**

```plaintext
# Detection.msg
string label
float32 confidence
geometry_msgs/Point position
geometry_msgs/Point[] bounding_box_corners
```

**Key Points**

- Field order in the `.msg` file is preserved in the generated struct/class and in the message's serialized wire format — this matters for wire-level compatibility across versions but is otherwise transparent when accessed via generated field names in application code.
- Nested types (`geometry_msgs/Point` above) are referenced by `package_name/TypeName`; this requires the defining package to declare a `package.xml` dependency on that message's package (`geometry_msgs`, in this example) and the CMake/setup configuration to reflect it, or `rosidl` code generation fails to resolve the reference.

### Primitive Types Available

| ROS2 Type | Notes |
| --- | --- |
| `bool` |  |
| `byte`, `char` | `byte` for arbitrary binary data; `char` for a single character |
| `int8`, `uint8`, `int16`, `uint16`, `int32`, `uint32`, `int64`, `uint64` | Fixed-width integers |
| `float32`, `float64` |  |
| `string` | Variable-length UTF-8 |
| `wstring` | Wide string (less commonly used) |

**Key Points**

- There is no native `double`/`int` keyword as in C++ — `.msg` syntax uses these fixed-width, language-agnostic type names precisely because `rosidl` must generate consistent bindings across C++, Python, and any other supported client library, none of which necessarily share C++'s native type-width assumptions.

### Arrays

**Example — array field variants**

```plaintext
int32[] unbounded_array          # any length
int32[10] fixed_length_array     # exactly 10 elements
int32[<=10] bounded_array        # up to 10 elements
```

**Key Points**

- Fixed-length arrays (`[10]`) are appropriate when a field's size is a genuine invariant of the data (e.g., a 3x3 rotation matrix's 9 elements), while bounded (`[<=N]`) and unbounded (`[]`) arrays suit naturally variable-length data (a list of detected objects, a variable-resolution scan).
- [Unverified] Enforcement of fixed-length and bounded-array size constraints at the API level (whether an oversized array is rejected at message construction, at publish time, or not strictly enforced in all client library implementations) can vary by language binding and ROS2 distribution version, so size constraints should not be treated as a substitute for explicit validation logic in code that populates these fields, particularly for safety-relevant data.

### Constants

`.msg` files support named constants, useful for enumerated status codes or flags without requiring a separate lookup elsewhere.

**Example — a status message using constants**

```plaintext
# RobotStatus.msg
uint8 STATUS_IDLE = 0
uint8 STATUS_MOVING = 1
uint8 STATUS_ERROR = 2

uint8 status
string error_message
```

**Example — using the generated constant in C++**

```cpp
auto msg = my_msgs::msg::RobotStatus();
msg.status = my_msgs::msg::RobotStatus::STATUS_MOVING;
```

**Example — Python usage**

```python
msg = RobotStatus()
msg.status = RobotStatus.STATUS_MOVING
```

**Key Points**

- Constants are compiled directly into the generated message class/struct as static members, making them accessible without any separate import or lookup table — this is the standard convention for representing a fixed, small set of named states or flags within a message, rather than relying on magic numbers scattered through consumer code or a separately-maintained enum.

### Default Values

**Example — fields with default values**

```plaintext
float32 confidence 0.0
string label ""
bool detected false
```

**Key Points**

- [Inference] Default value support in `.msg` files is a relatively newer addition to the interface definition syntax compared to the long-standing basic field-list format, and its exact behavior (whether the default applies only at construction, and how it interacts across all supported client library languages) is worth confirming against the current documentation for the target ROS2 distribution rather than assumed uniformly identical to older tutorials that predate this feature.

### Package Structure for Interface-Only Packages

A package that defines custom `.msg`/`.srv`/`.action` files is conventionally kept separate from packages containing node logic that uses those interfaces — an **interfaces package** pattern.

**Example — directory layout**

```plaintext
my_msgs/
├── package.xml
├── CMakeLists.txt
├── msg/
│   ├── Detection.msg
│   └── RobotStatus.msg
└── srv/
    └── ClassifyImage.srv
```

**Example — `CMakeLists.txt` for an interfaces-only package**

```cmake
cmake_minimum_required(VERSION 3.8)
project(my_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(std_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/Detection.msg"
  "msg/RobotStatus.msg"
  "srv/ClassifyImage.srv"
  DEPENDENCIES geometry_msgs std_msgs
)

ament_package()
```

**Example — `package.xml` dependencies for an interfaces package**

```xml
<depend>geometry_msgs</depend>
<depend>std_msgs</depend>

<build_depend>rosidl_default_generators</build_depend>
<exec_depend>rosidl_default_runtime</exec_depend>
<member_of_group>rosidl_interface_packages</member_of_group>
```

**Key Points**

- Separating interfaces from logic (rather than defining `.msg` files in the same package as the nodes that use them) is the strongly recommended convention, since it allows other packages to depend solely on the interface definitions — a lighter dependency — without pulling in the logic package's own (potentially heavier, more frequently changing) dependencies; it also sidesteps build-ordering complications that can arise from a single package both generating and consuming interfaces in the same CMake configure pass.
- The `<member_of_group>rosidl_interface_packages</member_of_group>` tag in `package.xml` is what allows build tooling and dependency-resolution logic to recognize this package specifically as an interface-defining package, distinct from ordinary library/executable packages.

### The `rosidl` Code Generation Pipeline

```mermaid
flowchart TD
    A[".msg / .srv / .action files"] --> B[rosidl_generate_interfaces CMake call]
    B --> C[rosidl_adapter: parse IDL-like syntax]
    C --> D[rosidl_generator_c: C structs]
    C --> E[rosidl_generator_cpp: C++ classes]
    C --> F[rosidl_generator_py: Python classes]
    D --> G[Typesupport: DDS-specific serialization bindings]
    E --> G
    F --> G
    G --> H["Consumable by rclcpp / rclpy nodes"]
```

**Key Points**

- Code generation produces bindings for **both** C++ and Python (and the underlying C representation both build upon) from the **same** `.msg` source file — a node written in Python and a node written in C++ both consume generated classes derived from one authoritative interface definition, which is precisely what allows cross-language interoperability without either language's node needing to know or care what language the other endpoint is implemented in.
- Generated files live under the package's `build/`/`install/` directories, not the source tree — consistent with the `.gitignore` guidance from prior version-control material — and must not be hand-edited, since any manual edit is overwritten on the next `colcon build`.

### Using a Custom Message in a Consuming Package

**Example — depending on the interfaces package (`package.xml` of the consuming package)**

```xml
<depend>my_msgs</depend>
```

**Example — CMake dependency for the consuming node**

```cmake
find_package(my_msgs REQUIRED)
ament_target_dependencies(my_node my_msgs)
```

**Example — using the generated type in C++**

```cpp
#include "my_msgs/msg/detection.hpp"

auto msg = my_msgs::msg::Detection();
msg.label = "cone";
msg.confidence = 0.92;
```

**Key Points**

- The generated C++ header path and class name follow a consistent transformation from the `.msg` filename: `Detection.msg` becomes `my_msgs/msg/detection.hpp` (snake_case header path) and `my_msgs::msg::Detection` (namespaced, PascalCase class) — this convention is uniform across all message packages and is how the correct include path can be inferred without inspecting generated output directly.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| `rosidl_generate_interfaces` fails to resolve a nested type reference | Missing `find_package` and/or `DEPENDENCIES` entry for the referenced package (e.g., `geometry_msgs`) | Add both the CMake `find_package` call and the corresponding `DEPENDENCIES` argument |
| Consuming node can't find generated headers | Interfaces package not rebuilt, or consuming package missing the `find_package`/`ament_target_dependencies` entries | Rebuild the interfaces package first; verify consuming package's CMake and `package.xml` reference it |
| Build fails when interfaces and consuming logic are combined in one package | Same-package interface generation and consumption in one CMake configure pass | Split into a dedicated interfaces-only package, depended on by the logic package |
| Field values appear reset to zero/empty unexpectedly | Assuming a default value behaves differently than the client library's actual implementation for that ROS2 distribution | Verify default-value semantics against current documentation; explicitly set fields rather than relying on assumed defaults where correctness matters |
| Editing generated code to "quickly fix" a message class | Misunderstanding that generated files are regenerated on every build | Edit the `.msg` source file instead; never hand-edit generated output |

**Next Steps**

- **Writing Custom `.srv` Service Interfaces**
- **Writing Custom `.action` Interfaces**
- **Standard Message Packages Overview (`std_msgs`, `geometry_msgs`, `sensor_msgs`)**
- **Message Versioning and Backward Compatibility Strategies**
- **`rosidl` Typesupport and DDS Serialization Internals**
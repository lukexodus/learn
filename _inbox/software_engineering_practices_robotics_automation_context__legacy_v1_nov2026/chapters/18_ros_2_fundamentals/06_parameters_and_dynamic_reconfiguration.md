## Parameters and Dynamic Reconfiguration


### Overview

In ROS 2, **parameters** are typed, named configuration values owned by an individual node. Unlike ROS 1's global parameter server, there is no central store: each node hosts its own parameters and exposes them through a standard set of services and a shared event topic. A node's parameters exist only as long as the node does.

**Dynamic reconfiguration** in ROS 2 is not a separate package (as `dynamic_reconfigure` was in ROS 1). It is built into the parameter system: any parameter can be changed at runtime through the parameter services, and the owning node can validate, accept, reject, and react to changes through callbacks.

| Concept | Description |
| --- | --- |
| Parameter | Named, typed value owned by one node |
| Declaration | Registering a parameter (name, default, type, descriptor) with the node |
| Descriptor | Metadata: type, description, read-only flag, numeric ranges, dynamic typing |
| Override | A value supplied at startup (YAML file, command line, launch) that replaces the default |
| Parameter callback | Node-side hook that validates or reacts to changes |
| Parameter events | Messages published on `/parameter_events` whenever parameters change |

### Architecture

Each node automatically provides these service endpoints (under the node's fully qualified name) and the event topic:

| Interface | Type | Purpose |
| --- | --- | --- |
| `<node>/get_parameters` | `rcl_interfaces/srv/GetParameters` | Read values |
| `<node>/set_parameters` | `rcl_interfaces/srv/SetParameters` | Set values (non-atomic across the list) |
| `<node>/set_parameters_atomic` | `rcl_interfaces/srv/SetParametersAtomic` | Set a group all-or-nothing |
| `<node>/list_parameters` | `rcl_interfaces/srv/ListParameters` | Enumerate names, optionally by prefix |
| `<node>/describe_parameters` | `rcl_interfaces/srv/DescribeParameters` | Read descriptors |
| `<node>/get_parameter_types` | `rcl_interfaces/srv/GetParameterTypes` | Read types |
| `/parameter_events` | `rcl_interfaces/msg/ParameterEvent` | Global topic announcing changes |

```mermaid
flowchart LR
    CLI["ros2 param set / GUI / another node"] -->|set_parameters| SRV["Node parameter services"]
    SRV --> CB["on_set_parameters callback<br/>(validate / reject)"]
    CB -- accepted --> STORE["Node parameter store"]
    CB -- rejected --> ERR["SetParametersResult<br/>successful=false + reason"]
    STORE --> EVT["/parameter_events topic"]
    EVT --> OBS["Other nodes / tools observing changes"]
    STORE --> POST["post-set callback<br/>(apply to runtime state)"]
```

Note: Availability of the post-set and on-set callback variants differs by client library and distribution (see Callbacks below).

### Parameter Types

| ROS Type | Python | C++ |
| --- | --- | --- |
| `PARAMETER_BOOL` | `bool` | `bool` |
| `PARAMETER_INTEGER` | `int` (64-bit) | `int64_t` |
| `PARAMETER_DOUBLE` | `float` | `double` |
| `PARAMETER_STRING` | `str` | `std::string` |
| `PARAMETER_BYTE_ARRAY` | `bytes` / list | `std::vector<uint8_t>` |
| `PARAMETER_BOOL_ARRAY` | `list[bool]` | `std::vector<bool>` |
| `PARAMETER_INTEGER_ARRAY` | `list[int]` | `std::vector<int64_t>` |
| `PARAMETER_DOUBLE_ARRAY` | `list[float]` | `std::vector<double>` |
| `PARAMETER_STRING_ARRAY` | `list[str]` | `std::vector<std::string>` |
| `PARAMETER_NOT_SET` | `None` | unset |

Parameters are **statically typed by default**: once declared with a type, later sets with a different type are rejected. Dynamic typing must be explicitly enabled in the descriptor.

### Declaring and Reading Parameters

Parameters must be **declared** before use, unless the node is created with `allow_undeclared_parameters` enabled (not recommended for production code, since it bypasses type and descriptor checks).

#### Python

```python
import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import ParameterDescriptor, FloatingPointRange, IntegerRange


class Controller(Node):
    def __init__(self):
        super().__init__('controller')

        self.declare_parameter(
            'kp', 1.0,
            ParameterDescriptor(
                description='Proportional gain',
                floating_point_range=[FloatingPointRange(
                    from_value=0.0, to_value=100.0, step=0.0)],
            ))

        self.declare_parameter(
            'max_iterations', 50,
            ParameterDescriptor(
                description='Solver iteration limit',
                integer_range=[IntegerRange(from_value=1, to_value=1000, step=1)],
            ))

        self.declare_parameter(
            'frame_id', 'base_link',
            ParameterDescriptor(description='TF frame', read_only=True))

        self.declare_parameter('joint_names', ['j1', 'j2', 'j3'])

        self.kp = self.get_parameter('kp').value
        self.frame_id = self.get_parameter('frame_id').get_parameter_value().string_value
```

#### C++

```cpp
#include "rclcpp/rclcpp.hpp"

class Controller : public rclcpp::Node
{
public:
  Controller() : Node("controller")
  {
    rcl_interfaces::msg::ParameterDescriptor kp_desc;
    kp_desc.description = "Proportional gain";
    rcl_interfaces::msg::FloatingPointRange kp_range;
    kp_range.from_value = 0.0;
    kp_range.to_value = 100.0;
    kp_range.step = 0.0;
    kp_desc.floating_point_range.push_back(kp_range);

    kp_ = declare_parameter<double>("kp", 1.0, kp_desc);

    rcl_interfaces::msg::ParameterDescriptor ro_desc;
    ro_desc.read_only = true;
    frame_id_ = declare_parameter<std::string>("frame_id", "base_link", ro_desc);

    joint_names_ = declare_parameter<std::vector<std::string>>(
      "joint_names", {"j1", "j2", "j3"});
  }

private:
  double kp_;
  std::string frame_id_;
  std::vector<std::string> joint_names_;
};
```

#### Declaration Variants

| Goal | Python | C++ |
| --- | --- | --- |
| Declare with default | `declare_parameter('x', 1.0)` | `declare_parameter<double>("x", 1.0)` |
| Declare with type only (no default, value must be supplied) | `declare_parameter('x', Parameter.Type.DOUBLE)` | `declare_parameter("x", rclcpp::PARAMETER_DOUBLE)` |
| Declare several at once | `declare_parameters('ns', [('a', 1), ('b', 2)])` | `declare_parameters<int>("ns", {{"a", 1}, {"b", 2}})` |
| Read | `get_parameter('x').value` | `get_parameter("x").as_double()` |
| Read with fallback | `get_parameter_or('x', default)` (availability varies by version) | `get_parameter_or("x", out, default)` |

Declaring a parameter with only a type and no default means the parameter **must** be provided by an override, otherwise reading it raises an error. This is a clean way to express mandatory configuration.

### Descriptors and Constraints

`rcl_interfaces/msg/ParameterDescriptor` fields:

| Field | Meaning |
| --- | --- |
| `name`, `type` | Identity and declared type |
| `description` | Human-readable documentation |
| `additional_constraints` | Free-text constraint notes (informational, not enforced) |
| `read_only` | If true, the value cannot be changed after declaration |
| `dynamic_typing` | If true, the parameter may change type at runtime |
| `floating_point_range` | Enforced range for doubles (`from_value`, `to_value`, `step`) |
| `integer_range` | Enforced range for integers |

Range constraints are enforced by the node's parameter machinery before user callbacks run. A set that violates the range is rejected with a reason string. A `step` of `0` means "any value within the range"; a nonzero step constrains values to `from_value + n*step`. [Unverified] Floating-point step comparison has tolerance behavior that may vary by distribution.

### Setting Values at Startup (Overrides)

Precedence, from lowest to highest, for a given parameter:

1. Default supplied in `declare_parameter`
2. Parameters file(s) given via `--params-file` (later files override earlier ones)
3. Individual `-p name:=value` arguments on the command line
4. Values set at runtime through the parameter services

#### YAML Parameter File

```yaml
# config/controller.yaml
/**:                        # wildcard: applies to any node in any namespace
  ros__parameters:
    use_sim_time: false

controller:                 # node name (relative)
  ros__parameters:
    kp: 2.5
    max_iterations: 200
    joint_names: ["shoulder", "elbow", "wrist"]
    gains:                   # nested parameters become dotted names
      ki: 0.1
      kd: 0.05             # declared as "gains.ki", "gains.kd"

/robot1/controller:         # fully qualified node name
  ros__parameters:
    kp: 4.0
```

Rules:

- The top-level key is the node name (`controller`), a fully qualified name (`/robot1/controller`), or a wildcard (`/**`, `/robot1/*`).
- The mandatory `ros__parameters` key precedes the parameters.
- Nested maps are flattened with `.` separators, so the node must declare `gains.ki` and `gains.kd`.
- YAML types must match declared types. An integer literal like `2` for a `double` parameter is rejected in some versions; write `2.0`. [Unverified] Implicit int-to-double coercion behavior can vary by distribution.
- Parameters in the file that the node never declares are ignored unless the node was created with `automatically_declare_parameters_from_overrides` enabled.

#### Command Line

```bash
ros2 run my_pkg controller --ros-args \
  --params-file config/controller.yaml \
  -p kp:=3.0 \
  -p joint_names:="['a','b']" \
  -r __node:=controller_left
```

### Runtime Access: CLI

```bash
ros2 param list                      # all nodes' parameters
ros2 param list /controller
ros2 param get /controller kp
ros2 param set /controller kp 3.5
ros2 param describe /controller kp   # shows type, description, range
ros2 param dump /controller          # prints YAML
ros2 param dump /controller --output-dir ./dumps
ros2 param load /controller config/controller.yaml
ros2 param delete /controller some_param   # only for undeclared params
```

`ros2 param set` with a value outside a declared range, a wrong type, or on a read-only parameter returns a failure with a reason string.

### Dynamic Reconfiguration: Callbacks

There are three complementary mechanisms for reacting to parameter changes inside the node.

| Mechanism | When it runs | Can reject | Typical use |
| --- | --- | --- | --- |
| Pre-set callback (Humble and later; `add_pre_set_parameters_callback` / `PreSetParametersCallbackHandle`) | Before validation; may modify the list | No (it alters the set) | Normalization, coupled parameters |
| On-set callback (`add_on_set_parameters_callback`) | After pre-set, before commit | Yes | Validation |
| Post-set callback (`add_post_set_parameters_callback`) | After commit | No | Applying new values to runtime state |
| Parameter event subscription | After commit, observed via topic | No | Observing other nodes' parameters |

[Unverified] Pre-set and post-set callback APIs were added in later distributions than the on-set callback; check the documentation of your target distribution before depending on them.

#### Validation with the On-Set Callback (Python)

```python
from rcl_interfaces.msg import SetParametersResult
from rclpy.parameter import Parameter


class Controller(Node):
    def __init__(self):
        super().__init__('controller')
        self.declare_parameter('kp', 1.0)
        self.declare_parameter('mode', 'position')
        self.kp = self.get_parameter('kp').value
        self.mode = self.get_parameter('mode').value
        self.add_on_set_parameters_callback(self.on_params)

    def on_params(self, params: list[Parameter]) -> SetParametersResult:
        for p in params:
            if p.name == 'kp' and p.value < 0.0:
                return SetParametersResult(
                    successful=False, reason='kp must be non-negative')
            if p.name == 'mode' and p.value not in ('position', 'velocity', 'effort'):
                return SetParametersResult(
                    successful=False, reason=f'unsupported mode {p.value!r}')

        # Commit to runtime state only after every parameter in the batch passed
        for p in params:
            if p.name == 'kp':
                self.kp = p.value
            elif p.name == 'mode':
                self.mode = p.value
        return SetParametersResult(successful=True)
```

Guidance: validate the **entire batch** first, then apply. A single `set_parameters` call can contain several parameters, and the on-set callback receives them together. Applying state while still validating can leave the node half-updated if a later parameter in the batch fails.

#### Validation with the On-Set Callback (C++)

```cpp
#include "rcl_interfaces/msg/set_parameters_result.hpp"

class Controller : public rclcpp::Node
{
public:
  Controller() : Node("controller")
  {
    kp_ = declare_parameter<double>("kp", 1.0);
    mode_ = declare_parameter<std::string>("mode", "position");

    handle_ = add_on_set_parameters_callback(
      [this](const std::vector<rclcpp::Parameter> & params) {
        rcl_interfaces::msg::SetParametersResult result;
        result.successful = true;

        double new_kp = kp_;
        std::string new_mode = mode_;

        for (const auto & p : params) {
          if (p.get_name() == "kp") {
            if (p.as_double() < 0.0) {
              result.successful = false;
              result.reason = "kp must be non-negative";
              return result;
            }
            new_kp = p.as_double();
          } else if (p.get_name() == "mode") {
            const auto & v = p.as_string();
            if (v != "position" && v != "velocity" && v != "effort") {
              result.successful = false;
              result.reason = "unsupported mode: " + v;
              return result;
            }
            new_mode = v;
          }
        }
        kp_ = new_kp;
        mode_ = new_mode;
        return result;
      });
  }

private:
  double kp_;
  std::string mode_;
  rclcpp::node_interfaces::OnSetParametersCallbackHandle::SharedPtr handle_;
};
```

The returned handle must be kept alive. If the handle is destroyed, the callback is unregistered.

#### Thread Safety

Parameter callbacks run on the executor thread that processes the parameter service. With a `MultiThreadedExecutor`, they may run concurrently with timers and subscriptions that read the same variables. Protect shared state with a mutex or use atomics for simple values.

```cpp
std::mutex mtx_;
// In callback:
{ std::lock_guard<std::mutex> lk(mtx_); kp_ = new_kp; }
// In control loop:
double kp;
{ std::lock_guard<std::mutex> lk(mtx_); kp = kp_; }
```

Do not perform long-running or blocking work inside a parameter callback, since it delays the service response to the caller.

### Observing Parameter Changes

#### Parameter Event Handler (C++)

```cpp
auto param_sub = std::make_shared<rclcpp::ParameterEventHandler>(this);

// Watch one of our own parameters
auto cb_handle = param_sub->add_parameter_callback(
  "kp",
  [this](const rclcpp::Parameter & p) {
    RCLCPP_INFO(get_logger(), "kp changed to %f", p.as_double());
  });

// Watch another node's parameter
auto remote_handle = param_sub->add_parameter_callback(
  "max_speed", [this](const rclcpp::Parameter & p) {
    RCLCPP_INFO(get_logger(), "remote max_speed = %f", p.as_double());
  }, "/planner");
```

#### Python Equivalent

Subscribe to `/parameter_events` directly:

```python
from rcl_interfaces.msg import ParameterEvent

self.create_subscription(ParameterEvent, '/parameter_events', self.on_event, 10)

def on_event(self, event: ParameterEvent):
    if event.node != '/planner':
        return
    for p in list(event.changed_parameters) + list(event.new_parameters):
        self.get_logger().info(f'{p.name} -> {p.value}')
```

[Unverified] Newer `rclpy` releases may provide a higher-level parameter event handler; consult the documentation for your distribution.

### Accessing Another Node's Parameters

#### Python: `AsyncParametersClient`

```python
from rclpy.parameter import Parameter
from rclpy.parameter_client import AsyncParametersClient  # availability varies by distribution
```

Where a high-level client is not available, call the parameter services directly:

```python
from rcl_interfaces.srv import SetParameters
from rcl_interfaces.msg import Parameter as ParamMsg, ParameterValue, ParameterType

client = self.create_client(SetParameters, '/planner/set_parameters')
client.wait_for_service()

req = SetParameters.Request()
p = ParamMsg()
p.name = 'max_speed'
p.value = ParameterValue(type=ParameterType.PARAMETER_DOUBLE, double_value=1.5)
req.parameters = [p]

future = client.call_async(req)
future.add_done_callback(lambda f: self.get_logger().info(
    f'ok={f.result().results[0].successful} reason={f.result().results[0].reason}'))
```

#### C++: `rclcpp::AsyncParametersClient` and `SyncParametersClient`

```cpp
auto client = std::make_shared<rclcpp::AsyncParametersClient>(this, "/planner");
while (!client->wait_for_service(std::chrono::seconds(1))) {
  if (!rclcpp::ok()) return;
}

auto fut = client->set_parameters(
  {rclcpp::Parameter("max_speed", 1.5)},
  [this](std::shared_future<std::vector<rcl_interfaces::msg::SetParametersResult>> f) {
    for (auto & r : f.get()) {
      RCLCPP_INFO(get_logger(), "set ok=%d reason=%s", r.successful, r.reason.c_str());
    }
  });
```

`SyncParametersClient` blocks and must not be called from a callback on the same single-threaded executor, because it can deadlock waiting for a response that the same thread must process.

### Dynamic Typing

```python
from rcl_interfaces.msg import ParameterDescriptor

desc = ParameterDescriptor(dynamic_typing=True)
self.declare_parameter('threshold', 0.5, desc)
# Later, a client may set threshold to an integer or string without rejection
```

Use dynamic typing sparingly. It weakens the contract between configuration and code, so the node must handle every type it accepts.

### Read-Only Parameters and Constants

```python
self.declare_parameter('serial_port', '/dev/ttyUSB0',
                       ParameterDescriptor(read_only=True))
```

Use read-only parameters for values that are consumed once at startup (hardware addresses, frame names, topic names). A set attempt returns a failure. Overrides at startup still apply, since they occur during declaration.

### Launch Integration

```python
# launch/controller.launch.py
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration
from launch_ros.actions import Node


def generate_launch_description():
    pkg = get_package_share_directory('my_pkg')
    params_file = LaunchConfiguration('params_file')

    return LaunchDescription([
        DeclareLaunchArgument(
            'params_file',
            default_value=os.path.join(pkg, 'config', 'controller.yaml')),
        DeclareLaunchArgument('kp', default_value='1.0'),

        Node(
            package='my_pkg',
            executable='controller',
            name='controller',
            parameters=[
                params_file,                              # file first
                {'kp': LaunchConfiguration('kp'),         # then inline overrides
                 'use_sim_time': False},
            ],
            output='screen',
        ),
    ])
```

In the `parameters=[...]` list, later entries override earlier ones. Launch substitutions yield strings that the launch system converts to the declared type; conversion behavior for edge cases (for example, `'1'` for a `double`) may vary.

#### Installing Config Files

```cmake
install(DIRECTORY config launch DESTINATION share/${PROJECT_NAME})
```

For `ament_python`, add the files to `data_files` in `setup.py`.

#### Substituting Values in YAML

`RewrittenYaml` (from `nav2_common` and equivalents) is a widely used pattern to substitute namespaces and other values into parameter YAML at launch. It is not part of core `launch_ros`.

### Parameters and Time

```yaml
/**:
  ros__parameters:
    use_sim_time: true
```

`use_sim_time` is a standard parameter declared automatically on every node. When `true`, the node's clock follows the `/clock` topic rather than the system clock. Set it consistently across all nodes in a simulation, or timestamps and timers will disagree.

### Parameter Services Behavior Details

| Behavior | Detail |
| --- | --- |
| Atomicity | `set_parameters` processes each parameter independently and returns one result per parameter; `set_parameters_atomic` applies all or none |
| Callback granularity | The on-set callback receives the full batch for one call; in the non-atomic path, implementations may invoke it per parameter. [Unverified] This has varied across distributions |
| Undeclared parameters | Rejected unless `allow_undeclared_parameters` is enabled |
| Deleting | Only undeclared (dynamically created) parameters can be deleted |
| Persistence | Runtime changes are lost when the node exits; use `ros2 param dump` to capture state |
| Latency | Changes take effect after the service call completes; observers see them via `/parameter_events` shortly after |

### Patterns for Dynamic Reconfiguration

```mermaid
sequenceDiagram
    participant U as Operator / Tuning GUI
    participant N as Controller Node
    participant V as Validation Callback
    participant R as Runtime State
    participant E as /parameter_events
    U->>N: set_parameters(kp=3.5)
    N->>V: on_set(kp=3.5)
    alt valid
        V-->>N: successful=true
        N->>R: apply kp=3.5
        N->>E: publish ParameterEvent
        N-->>U: result successful
    else invalid
        V-->>N: successful=false, reason
        N-->>U: result failed + reason
    end
```

**Pattern: Validate, then Apply**

Validate all values in the batch; only then mutate runtime state. Keep the apply step cheap and non-blocking.

**Pattern: Derived State Rebuild**

When a parameter affects a precomputed structure (for example, a filter's coefficients), rebuild the structure inside a lock in the callback, or set a "dirty" flag and rebuild at the start of the next control cycle.

**Pattern: Coupled Parameters**

If parameters must be consistent together (for example, `min_speed < max_speed`), validate the combined result in the callback using new values from the batch and current values for untouched parameters. Clients that change both should use `set_parameters_atomic`.

```python
def on_params(self, params):
    new = {p.name: p.value for p in params}
    lo = new.get('min_speed', self.get_parameter('min_speed').value)
    hi = new.get('max_speed', self.get_parameter('max_speed').value)
    if lo >= hi:
        return SetParametersResult(successful=False, reason='min_speed must be < max_speed')
    return SetParametersResult(successful=True)
```

**Pattern: Runtime Activation Gate**

Expose a `bool enabled` parameter to toggle behavior. For anything with lifecycle semantics (resources that must be acquired and released), prefer lifecycle node transitions over a boolean parameter.

**Pattern: Reparameterization at Scale**

For fleets, keep a base YAML plus per-robot override files, passed in order to `--params-file` or launch `parameters=[...]`, instead of editing a single file.

### Tooling

| Tool | Use |
| --- | --- |
| `ros2 param` CLI | List, get, set, describe, dump, load |
| `rqt_reconfigure` | GUI with sliders and fields generated from descriptors (ranges become sliders) |
| `rqt_graph` | Inspect parameter event subscriptions indirectly |
| `ros2 topic echo /parameter_events` | Watch change events |
| `ros2 doctor` | General environment checks |

```bash
ros2 run rqt_reconfigure rqt_reconfigure
ros2 topic echo /parameter_events
```

### Testing Parameter Behavior

```python
import rclpy
from rclpy.parameter import Parameter
from my_pkg.controller import Controller


def test_rejects_negative_kp():
    rclpy.init()
    node = Controller()
    result = node.set_parameters([Parameter('kp', Parameter.Type.DOUBLE, -1.0)])
    assert not result[0].successful
    assert 'non-negative' in result[0].reason
    node.destroy_node()
    rclpy.shutdown()


def test_override_from_args():
    rclpy.init(args=['--ros-args', '-p', 'kp:=7.0'])
    node = Controller()
    assert node.get_parameter('kp').value == 7.0
    node.destroy_node()
    rclpy.shutdown()


def test_read_only_frame_id():
    rclpy.init()
    node = Controller()
    result = node.set_parameters([Parameter('frame_id', Parameter.Type.STRING, 'odom')])
    assert not result[0].successful
    node.destroy_node()
    rclpy.shutdown()
```

Also write tests that load the project's real YAML files against the node to catch type mismatches and undeclared names before deployment.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| `ParameterNotDeclaredException` | Parameter read or set before `declare_parameter` | Declare in the constructor |
| Override in YAML has no effect | Node name mismatch, missing `ros__parameters`, wrong namespace, or parameter never declared | Check `ros2 param list`, verify keys and fully qualified name |
| `InvalidParameterTypeException` | Type differs from declaration (for example, `int` given for a `double`) | Match types, or use `2.0` in YAML |
| Set succeeds but behavior does not change | Value cached in a member variable not updated by a callback | Update runtime state in the callback, or read the parameter at use time |
| Callback never fires | Callback handle destroyed, or registered after the set happened | Store the handle; register in the constructor |
| Deadlock calling parameter client | Synchronous client used from a callback on a single-threaded executor | Use async client or a separate callback group |
| Nested YAML not applied | Node declared `gains` instead of `gains.ki` | Declare dotted names |
| Launch overrides ignored | Wrong ordering in `parameters=[...]` | Place overrides after the file |
| Different values across nodes | Per-node parameters are independent | Use wildcard `/**` sections or a shared file for common values |
| Stale values after restart | Runtime changes are not persisted | Dump and commit desired values to YAML |

### Best Practices

**Key Points**

- Declare every parameter with a default or explicit type, a description, and range constraints where meaningful.
- Use read-only for startup-only configuration, and dynamic parameters only for values that are safe to change while running.
- Validate in the on-set callback; apply to runtime state only after the whole batch passes.
- Keep callbacks short and thread-safe.
- Store default values in YAML files installed with the package, and use launch arguments to select them.
- Use `/**` wildcard sections for shared values such as `use_sim_time`.
- Group related parameters with dotted prefixes (`gains.kp`) and document them.
- Avoid using parameters for high-rate data; use topics instead.
- Avoid using parameters for large blobs (maps, meshes); pass file paths or use topics with transient local durability.
- Use `set_parameters_atomic` (or a single coupled validation) when parameters must change together.
- Test both the validation logic and the shipped YAML files.

### Conclusion

ROS 2 replaces a global parameter server and a separate `dynamic_reconfigure` package with a per-node, typed, service-backed parameter system. Declaration with descriptors gives type and range safety; overrides through YAML, command line, and launch give flexible startup configuration; and validation, pre-set, and post-set callbacks plus the `/parameter_events` topic provide dynamic reconfiguration at runtime. Correct callback structure, thread safety, and disciplined YAML organization are the main factors in making runtime tuning reliable.

### Related Topics

- Launch system: substitutions, `RewrittenYaml`, and composable node parameters
- Lifecycle nodes and parameter-driven configuration in the `configure` transition
- `ros2_control` and controller parameter management
- Nav2 parameter structure and runtime reconfiguration of costmaps and planners
- Parameter libraries for code generation (for example, `generate_parameter_library`) and typed parameter structs
- `rqt_reconfigure` and building custom tuning UIs
- Parameter events and configuration auditing in CI and fleet management
- Clock and time handling with `use_sim_time`
- Composition and per-component parameter namespaces
- Secure configuration distribution and SROS 2 access control for parameter services
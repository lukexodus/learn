## Parameters and Dynamic Reconfiguration


### Overview

A **parameter** in ROS 2 is a named, typed configuration value that belongs to a single **node**. Parameters hold settings such as controller gains, velocity limits, frame names, and hardware port names. They are meant for configuration that changes rarely, not for streaming data.

Unlike ROS 1, which had one global parameter server, ROS 2 has **no central parameter server**. Each node hosts its own parameters and exposes them through a standard set of services. The services use the types in the `rcl_interfaces` package (the built-in interface definitions for parameters, logging, and lifecycle-related queries). When a parameter changes, the node publishes a notification on the shared `/parameter_events` topic.

**Dynamic reconfiguration** is changing parameters while the node is running and having the node react immediately, without a restart. In ROS 2 this is built into the parameter system rather than provided by a separate package (ROS 1's `dynamic_reconfigure`). It rests on four mechanisms:

- **Declared parameters** with descriptors (type, description, ranges, read-only flag).
- **On-set callbacks** that validate (and optionally apply) a change before it is committed.
- **Parameter services** that let any client read or write a node's parameters.
- **Parameter events** that let any node observe changes made elsewhere.

**Key Points**

- Parameters are scoped to a node's fully qualified name (for example `/robot1/velocity_controller`).
- By default, a parameter must be **declared** before it can be read or set, and its **type is fixed** at declaration.
- Validation belongs in on-set callbacks and descriptors, so invalid values are rejected before they reach the control logic.
- Parameters are for low-rate configuration. Use topics for continuous data and actions for long-running tasks.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" font-family="sans-serif" font-size="12">
<title>Parameter System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" font-size="14">Parameter System Architecture (svg_diagram)</text>
<rect x="20" y="70" width="150" height="90" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="95" y="95" text-anchor="middle" font-weight="bold">Client</text>
<text x="95" y="115" text-anchor="middle" font-size="11">ros2 param set</text>
<text x="95" y="131" text-anchor="middle" font-size="11">rqt_reconfigure</text>
<text x="95" y="147" text-anchor="middle" font-size="11">other node</text>
<rect x="230" y="50" width="280" height="270" rx="10" fill="#dbeafe" stroke="#1d4ed8" />
<text x="370" y="72" text-anchor="middle" font-weight="bold">Node: /velocity_controller</text>
<rect x="250" y="90" width="240" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="370" y="109" text-anchor="middle">Parameter services</text>
<text x="370" y="125" text-anchor="middle" font-size="10">get / set / set_atomically / list / describe</text>
<rect x="250" y="150" width="240" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="370" y="169" text-anchor="middle">On-set callbacks + descriptors</text>
<text x="370" y="185" text-anchor="middle" font-size="10">type, range, read-only, custom validation</text>
<rect x="250" y="210" width="240" height="44" rx="6" fill="#ffffff" stroke="#1d4ed8" />
<text x="370" y="229" text-anchor="middle">Parameter store</text>
<text x="370" y="245" text-anchor="middle" font-size="10">committed values</text>
<rect x="250" y="268" width="240" height="40" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="370" y="292" text-anchor="middle">Application logic (control loop)</text>
<rect x="560" y="90" width="140" height="60" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="630" y="115" text-anchor="middle" font-weight="bold">/parameter_events</text>
<text x="630" y="132" text-anchor="middle" font-size="10">ParameterEvent topic</text>
<rect x="560" y="210" width="140" height="60" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="630" y="235" text-anchor="middle" font-weight="bold">Observer nodes</text>
<text x="630" y="252" text-anchor="middle" font-size="10">ParameterEventHandler</text>
<line x1="170" y1="110" x2="248" y2="110" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="370" y1="134" x2="370" y2="148" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="370" y1="194" x2="370" y2="208" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="370" y1="254" x2="370" y2="266" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="492" y1="232" x2="560" y2="125" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="630" y1="150" x2="630" y2="208" stroke="#374151" stroke-width="1.5" marker-end="url(#arr)" />
<text x="360" y="350" text-anchor="middle" font-size="11">A set request is validated, committed, then announced on /parameter_events.</text>
</svg>

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Node parameter service
    participant V as On-set callbacks
    participant P as Parameter store
    participant E as parameter_events topic
    participant O as Observer nodes
    C->>S: SetParameters request
    S->>S: Check declared, type, read-only, range
    S->>V: Invoke callbacks with candidate values
    alt rejected
        V-->>S: successful=false and reason
        S-->>C: Result with failure reason
    else accepted
        V-->>S: successful=true
        S->>P: Commit new values
        S->>E: Publish ParameterEvent
        S-->>C: Result successful
        E-->>O: ParameterEvent delivered
    end
```

#### Standard Parameter Services

Every node that has parameter services enabled (the default) exposes these services under its own name:

| Service | Purpose |
| --- | --- |
| `/<node>/get_parameters` | Read values by name |
| `/<node>/set_parameters` | Set one or more parameters (each handled independently) |
| `/<node>/set_parameters_atomically` | Set several parameters as one all-or-nothing change |
| `/<node>/list_parameters` | List names, optionally filtered by prefix and depth |
| `/<node>/describe_parameters` | Read descriptors (type, description, constraints) |
| `/<node>/get_parameter_types` | Read the declared types |

#### Parameter Events

Every node publishes `rcl_interfaces/msg/ParameterEvent` messages on the shared `/parameter_events` topic. An event contains a timestamp, the fully qualified node name, and three lists: `new_parameters`, `changed_parameters`, and `deleted_parameters`. Because all nodes share this topic, observers filter by the `node` field.

### Parameter Types

Parameter values use `rcl_interfaces/msg/ParameterType`:

| Type | Constant | Python | C++ |
| --- | --- | --- | --- |
| Not set | `PARAMETER_NOT_SET` (0) | `None` | `rclcpp::PARAMETER_NOT_SET` |
| Boolean | `PARAMETER_BOOL` (1) | `bool` | `bool` |
| Integer | `PARAMETER_INTEGER` (2) | `int` (64-bit) | `int64_t` |
| Double | `PARAMETER_DOUBLE` (3) | `float` | `double` |
| String | `PARAMETER_STRING` (4) | `str` | `std::string` |
| Byte array | `PARAMETER_BYTE_ARRAY` (5) | `bytes`/list | `std::vector<uint8_t>` |
| Bool array | `PARAMETER_BOOL_ARRAY` (6) | list of `bool` | `std::vector<bool>` |
| Integer array | `PARAMETER_INTEGER_ARRAY` (7) | list of `int` | `std::vector<int64_t>` |
| Double array | `PARAMETER_DOUBLE_ARRAY` (8) | list of `float` | `std::vector<double>` |
| String array | `PARAMETER_STRING_ARRAY` (9) | list of `str` | `std::vector<std::string>` |

There are no nested or map-typed values. Hierarchy is expressed with **dotted names** such as `pid.kp`, which YAML files express as nested maps.

### Declaring Parameters and Descriptors

#### Declaration Rules

- A node must `declare` a parameter before reading or setting it. This lets the node enforce a schema.
- The type is inferred from the default value and **stays fixed** unless the descriptor sets `dynamic_typing=True`.
- Overrides from a YAML file, the command line, or a launch file are applied at declaration time and take precedence over the code default.
- Declaring a parameter with no default value requires an explicit type (in Python, `Parameter.Type`). Details vary by distribution.

#### ParameterDescriptor Fields

| Field | Meaning |
| --- | --- |
| `name`, `type` | Filled in by the node |
| `description` | Human-readable text shown by `ros2 param describe` and GUI tools |
| `additional_constraints` | Free-text constraint description (informational only; not enforced) |
| `read_only` | If true, the value cannot change after declaration |
| `dynamic_typing` | If true, the parameter may change type at runtime |
| `integer_range` | At most one `IntegerRange` (`from_value`, `to_value`, `step`), enforced by the node |
| `floating_point_range` | At most one `FloatingPointRange` (`from_value`, `to_value`, `step`), enforced by the node |

A `step` of `0` means no step constraint. For integer ranges, valid values are `from_value + n * step`. Floating-point step enforcement may vary by distribution.

#### Node Options That Relax Strictness

| Option | Effect |
| --- | --- |
| `allow_undeclared_parameters` | Parameters can be set and read without declaring them |
| `automatically_declare_parameters_from_overrides` | Any parameter supplied by file, CLI, or launch is declared automatically |

These options are useful when parameter names are only known at runtime (for example, one gain per joint). They weaken schema validation, so avoid them for fixed configuration.

### Validation and Live Updates with Callbacks

An **on-set callback** receives the list of parameters being changed and returns a `SetParametersResult` with `successful` and `reason`. Key behaviors:

- The callback runs **before** the new value is committed. Returning `successful=False` rejects the whole request and the old values remain.
- It is called once per set request, with all parameters from that request.
- Descriptor checks (type, read-only, range) are applied by the node in addition to your callback.
- Declaring a parameter goes through the same validation path, so a callback registered *before* declarations may be invoked during declaration. Register callbacks after declaring, or make them tolerant of missing parameters. Behavior may vary by distribution.
- Callbacks run on an executor thread, so state shared with timers or subscriptions must be protected.

Newer distributions add separate **pre-set**, **on-set**, and **post-set** callback stages (`add_pre_set_parameters_callback`, `add_on_set_parameters_callback`, `add_post_set_parameters_callback`). [Unverified: availability depends on the distribution and client library (`rclcpp` vs `rclpy`); confirm in the API documentation for your distro.] The post-set stage runs only after the change is committed, so it is the cleaner place to apply state changes.

### Complete Example

The example is a velocity controller node with PID gains, velocity limits, a mode string, and one read-only parameter.

**Example** (Python, `rclpy`)

```python
import threading

import rclpy
from rclpy.node import Node
from rcl_interfaces.msg import (
    FloatingPointRange,
    ParameterDescriptor,
    SetParametersResult,
)


class VelocityController(Node):
    PARAM_NAMES = (
        "control_mode", "max_velocity", "min_velocity",
        "pid.kp", "pid.ki", "pid.kd",
    )

    def __init__(self):
        super().__init__("velocity_controller")
        self._lock = threading.Lock()

        # Read-only: structural configuration fixed for the node's lifetime.
        self.declare_parameter(
            "can_interface", "can0",
            ParameterDescriptor(description="CAN interface name", read_only=True),
        )

        self.declare_parameter(
            "control_mode", "velocity",
            ParameterDescriptor(
                description="Active control mode",
                additional_constraints="One of: velocity, position",
            ),
        )

        vel_range = FloatingPointRange(from_value=-10.0, to_value=10.0, step=0.0)
        self.declare_parameter(
            "max_velocity", 1.5,
            ParameterDescriptor(description="Upper velocity limit (m/s)",
                                floating_point_range=[vel_range]),
        )
        self.declare_parameter(
            "min_velocity", -1.5,
            ParameterDescriptor(description="Lower velocity limit (m/s)",
                                floating_point_range=[vel_range]),
        )

        gain_range = FloatingPointRange(from_value=0.0, to_value=100.0, step=0.0)
        for name, default in (("pid.kp", 2.0), ("pid.ki", 0.1), ("pid.kd", 0.05)):
            self.declare_parameter(
                name, default,
                ParameterDescriptor(description=f"PID gain {name}",
                                    floating_point_range=[gain_range]),
            )

        # Cache values for the control loop; register callback AFTER declarations.
        self._cache = {n: self.get_parameter(n).value for n in self.PARAM_NAMES}
        self._integral = 0.0
        self._prev_error = 0.0
        self._dt = 0.01

        self.add_on_set_parameters_callback(self._on_set)
        self.create_timer(self._dt, self._control_step)

    def _on_set(self, params):
        candidate = {p.name: p.value for p in params}
        with self._lock:
            merged = {**self._cache, **candidate}

        # Cross-parameter validation uses current values for anything not in this request.
        if merged["control_mode"] not in ("velocity", "position"):
            return SetParametersResult(
                successful=False,
                reason="control_mode must be 'velocity' or 'position'")
        if merged["min_velocity"] >= merged["max_velocity"]:
            return SetParametersResult(
                successful=False,
                reason="min_velocity must be less than max_velocity")

        with self._lock:
            self._cache = merged
        self.get_logger().info(f"Updated: {sorted(candidate)}")
        return SetParametersResult(successful=True)

    def _control_step(self):
        with self._lock:
            kp, ki, kd = (self._cache[k] for k in ("pid.kp", "pid.ki", "pid.kd"))
            v_min, v_max = self._cache["min_velocity"], self._cache["max_velocity"]

        error = 0.0  # replace with (setpoint - measurement)
        self._integral += ki * error * self._dt          # gain applied per step
        derivative = (error - self._prev_error) / self._dt
        self._prev_error = error
        u = kp * error + self._integral + kd * derivative
        u = max(v_min, min(v_max, u))
        # publish or apply u here


def main():
    rclpy.init()
    node = VelocityController()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == "__main__":
    main()
```

**Key Points**

- The callback is registered after all declarations so it is not invoked during declaration.
- The control loop reads a **cached copy** of the parameters under a lock instead of calling `get_parameter` on every tick.
- Cross-parameter rules (`min_velocity < max_velocity`) are checked against the **merged** view of current and candidate values, because a request may change only one of the two.
- If another registered callback rejects the same request after this one succeeds, the cache has already been updated. Where available, apply state changes in a post-set callback to avoid this.

### The PID Example and Runtime Gain Changes

The controller above implements the standard PID law:

$$u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

When $K_i$ is retuned at runtime, the implementation of the integral term matters. There are two options:

- **Accumulate raw error** ($S_k = S_{k-1} + e_k\,\Delta t$) and output $K_i S_k$. Changing $K_i$ instantly rescales the whole accumulated contribution, which can cause a step in the output.
- **Accumulate the gain-scaled term** ($I_k = I_{k-1} + K_i\,e_k\,\Delta t$), as in the example. Changing $K_i$ affects only future contributions, so the output stays continuous at the moment of the change.

This is a design consideration for any dynamically tunable controller: decide what state each parameter touches and how it behaves when changed mid-run.

**Example** (C++, `rclcpp`)

```cpp
#include <memory>
#include <mutex>
#include <string>
#include <vector>

#include <rclcpp/rclcpp.hpp>
#include <rcl_interfaces/msg/floating_point_range.hpp>
#include <rcl_interfaces/msg/parameter_descriptor.hpp>
#include <rcl_interfaces/msg/set_parameters_result.hpp>

class VelocityController : public rclcpp::Node {
public:
  VelocityController() : Node("velocity_controller") {
    rcl_interfaces::msg::FloatingPointRange gain_range;
    gain_range.from_value = 0.0;
    gain_range.to_value = 100.0;
    gain_range.step = 0.0;

    rcl_interfaces::msg::ParameterDescriptor kp_desc;
    kp_desc.description = "Proportional gain";
    kp_desc.floating_point_range.push_back(gain_range);

    kp_ = declare_parameter<double>("pid.kp", 2.0, kp_desc);
    max_velocity_ = declare_parameter<double>("max_velocity", 1.5);

    // The returned handle must be kept alive; dropping it unregisters the callback.
    on_set_handle_ = add_on_set_parameters_callback(
      [this](const std::vector<rclcpp::Parameter> & params) {
        rcl_interfaces::msg::SetParametersResult result;
        result.successful = true;

        for (const auto & p : params) {
          if (p.get_name() == "max_velocity" &&
              p.get_type() == rclcpp::ParameterType::PARAMETER_DOUBLE &&
              p.as_double() <= 0.0) {
            result.successful = false;
            result.reason = "max_velocity must be > 0";
            return result;
          }
        }

        std::lock_guard<std::mutex> lock(mutex_);
        for (const auto & p : params) {
          if (p.get_name() == "pid.kp") {
            kp_ = p.as_double();
          } else if (p.get_name() == "max_velocity") {
            max_velocity_ = p.as_double();
          }
        }
        return result;
      });

    // Observe a parameter hosted by another node.
    event_handler_ = std::make_shared<rclcpp::ParameterEventHandler>(this);
    limit_handle_ = event_handler_->add_parameter_callback(
      "max_velocity",
      [this](const rclcpp::Parameter & p) {
        RCLCPP_INFO(get_logger(), "safety_monitor %s is now %f",
                    p.get_name().c_str(), p.as_double());
      },
      "/safety_monitor");
  }

private:
  std::mutex mutex_;
  double kp_{};
  double max_velocity_{};
  rclcpp::node_interfaces::OnSetParametersCallbackHandle::SharedPtr on_set_handle_;
  std::shared_ptr<rclcpp::ParameterEventHandler> event_handler_;
  rclcpp::ParameterCallbackHandle::SharedPtr limit_handle_;
};

int main(int argc, char ** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<VelocityController>());
  rclcpp::shutdown();
  return 0;
}
```

In `CMakeLists.txt`, add `rclcpp` and `rcl_interfaces` to `ament_target_dependencies`.

### Parameter Files (YAML)

```yaml
# config/velocity_controller.yaml
velocity_controller:
  ros__parameters:
    can_interface: can0
    control_mode: velocity
    max_velocity: 1.5
    min_velocity: -1.5
    pid:
      kp: 2.0
      ki: 0.1
      kd: 0.05

# Wildcard: applies to every node in every namespace
/**:
  ros__parameters:
    use_sim_time: false
```

**Rules**

- The top-level key is the node name, or its fully qualified name for namespaced nodes (`/robot1/velocity_controller`). `/**` matches any node.
- Parameters sit under the `ros__parameters` key (note the double underscore).
- Nested maps become dotted names (`pid.kp`).
- Type follows the YAML literal. Write `2.0`, not `2`, for a double parameter. A bare `2` is an integer and is rejected by a double-typed parameter.
- When the same parameter is supplied more than once (several files, `-p` flags, launch entries), later sources generally override earlier ones. Verify the order for your launch setup.

### Command-Line Interface

```bash
# Run with overrides
ros2 run my_robot_control velocity_controller --ros-args \
  --params-file config/velocity_controller.yaml \
  -p max_velocity:=2.0

# Inspect a running node
ros2 param list /velocity_controller
ros2 param get /velocity_controller max_velocity
ros2 param describe /velocity_controller pid.kp

# Change at runtime (dynamic reconfiguration)
ros2 param set /velocity_controller max_velocity 2.0
ros2 param set /velocity_controller max_velocity -1.0   # rejected by validation

# Save and restore
ros2 param dump /velocity_controller --output-dir ./config
ros2 param load /velocity_controller config/velocity_controller.yaml

# Delete a parameter (only possible for undeclared or deletable parameters)
ros2 param delete /velocity_controller some_param

# Watch change notifications
ros2 topic echo /parameter_events

# Interactive GUI
ros2 run rqt_reconfigure rqt_reconfigure
```

**Output** (illustrative; exact formatting varies by distribution)



```
$ ros2 param get /velocity_controller max_velocity
Double value is: 1.5

$ ros2 param set /velocity_controller max_velocity 2.0
Set parameter successful

$ ros2 param set /velocity_controller max_velocity 50.0
Setting parameter failed: Parameter {max_velocity} doesn't comply with floating point range.

$ ros2 param describe /velocity_controller pid.kp
Parameter name: pid.kp
  Type: double
  Description: PID gain pid.kp
  Constraints:
    Min value: 0.0
    Max value: 100.0
    Step: 0.0
```

`ros2 param set` parses its value argument as YAML. A string that looks like a number or boolean must be quoted, for example `ros2 param set /node name "'123'"`.

### Launch Integration

```python
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument
from launch.substitutions import LaunchConfiguration, PathJoinSubstitution
from launch_ros.actions import Node
from launch_ros.parameter_descriptions import ParameterValue
from launch_ros.substitutions import FindPackageShare


def generate_launch_description():
    params_file = PathJoinSubstitution(
        [FindPackageShare("my_robot_control"), "config", "velocity_controller.yaml"]
    )

    return LaunchDescription([
        DeclareLaunchArgument("max_velocity", default_value="1.5"),
        Node(
            package="my_robot_control",
            executable="velocity_controller",
            name="velocity_controller",
            namespace="robot1",
            output="screen",
            parameters=[
                params_file,   # base configuration
                {"max_velocity": ParameterValue(
                    LaunchConfiguration("max_velocity"), value_type=float)},
            ],
        ),
    ])
```

- Entries in `parameters` can be YAML paths or dictionaries and are applied in order, so later entries override earlier ones.
- Wrap substitutions in `ParameterValue(..., value_type=...)` to control the resulting type explicitly. Without it, the string is interpreted by YAML rules, which can produce an unintended type.
- With `namespace="robot1"`, the YAML file must use the key `/robot1/velocity_controller` (or `/**`) to match the node.

### Observing and Changing Other Nodes' Parameters

#### Reading Change Notifications

**Example** (Python, subscribing to `/parameter_events`)

```python
from rcl_interfaces.msg import ParameterEvent


class ParamWatcher(Node):
    def __init__(self):
        super().__init__("param_watcher")
        self.create_subscription(ParameterEvent, "/parameter_events", self._on_event, 10)

    def _on_event(self, event: ParameterEvent):
        if event.node != "/velocity_controller":
            return
        for p in event.changed_parameters:
            self.get_logger().info(f"{p.name} changed (type {p.value.type})")
```

In C++, prefer `rclcpp::ParameterEventHandler` (shown earlier), which filters by node and parameter name for you.

#### Setting Another Node's Parameters Programmatically

**Example** (Python, via the standard service)

```python
import rclpy
from rclpy.node import Node
from rclpy.parameter import Parameter
from rcl_interfaces.srv import SetParameters


class Tuner(Node):
    def __init__(self):
        super().__init__("tuner")
        self.cli = self.create_client(SetParameters, "/velocity_controller/set_parameters")

    def set_max_velocity(self, value: float):
        if not self.cli.wait_for_service(timeout_sec=2.0):
            raise RuntimeError("parameter service unavailable")
        req = SetParameters.Request()
        req.parameters = [Parameter("max_velocity", Parameter.Type.DOUBLE, value).to_parameter_msg()]
        future = self.cli.call_async(req)
        rclpy.spin_until_future_complete(self, future)
        result = future.result().results[0]
        if not result.successful:
            self.get_logger().warning(f"Rejected: {result.reason}")
        return result.successful
```

In C++, `rclcpp::AsyncParametersClient` and `rclcpp::SyncParametersClient` wrap the same services. Newer `rclpy` releases also provide a parameter client helper. [Unverified: availability varies by distribution.]

### Atomic Updates

`set_parameters` applies each parameter independently. If one is rejected, the others in the same request may still succeed. When a group of parameters must change together (for example a new `min_velocity` and `max_velocity` pair), use `set_parameters_atomically`, which commits all or none:

```python
results = node.set_parameters_atomically([
    Parameter("min_velocity", Parameter.Type.DOUBLE, 0.5),
    Parameter("max_velocity", Parameter.Type.DOUBLE, 3.0),
])
```

Pairing atomic requests with cross-parameter validation in the callback prevents transient invalid states, such as a temporary `min_velocity > max_velocity` while changing the pair in two steps.

### Design Patterns for Dynamic Reconfiguration

#### What Should Be Dynamic

| Parameter category | Recommended handling |
| --- | --- |
| Tuning values (gains, thresholds, limits) | Dynamic, validated, with ranges |
| Structural configuration (device paths, frame IDs, topic names) | `read_only=True`, or set at launch only |
| Mode selections | Dynamic only if the node can switch safely mid-run |
| Large or fast-changing data | Not parameters; use topics |

#### Thread Safety and Real-Time Behavior

- Callbacks may run concurrently with timers and subscriptions, depending on executor and callback-group configuration. Protect shared state with a mutex or atomics, or use a mutually exclusive callback group.
- Do not call `get_parameter` inside a hard real-time loop. Copy values into a plain struct in the callback and read that struct in the loop, ideally through a lock-free hand-off (for example `realtime_tools::RealtimeBuffer` in `ros2_control`-style controllers).
- Keep callback bodies short. Slow validation blocks the node's parameter service.

#### Lifecycle Interaction

In lifecycle nodes, declare parameters in the constructor or `on_configure`, validate hardware-affecting values during `on_configure`, and restrict which parameters may change while the node is `active`. A read-only descriptor, or a callback that rejects changes in certain states, enforces this.

#### Update Frequency

Each successful `set` publishes an event that every node subscribed to `/parameter_events` receives. Parameter changes should be occasional operator or supervisor actions. If a value changes continuously (for example a target velocity at 50 Hz), use a topic.

#### Code Generation for Parameters

Third-party tools such as `generate_parameter_library` (PickNik Robotics) generate declaration, validation, and update code from a YAML schema, reducing boilerplate for nodes with many parameters. [Unverified: feature set and supported distributions evolve; check the project documentation.]

### Comparison with ROS 1

| Aspect | ROS 1 | ROS 2 |
| --- | --- | --- |
| Storage | Central parameter server on the master | Per-node, hosted by each node |
| Runtime tuning | Separate `dynamic_reconfigure` package with `.cfg` files | Built in: descriptors, ranges, on-set callbacks |
| Typing | Loosely typed | Declared and enforced types |
| Lifetime | Persists while the master runs | Exists only while the node runs |
| Change notification | Per-package mechanisms | Standard `/parameter_events` topic |

Because parameters disappear with the node, persistent configuration must be stored in files (via `ros2 param dump`, launch files, or a configuration management system).

### Testing Parameter Behavior

```python
import pytest
import rclpy
from rclpy.parameter import Parameter

from my_robot_control.velocity_controller import VelocityController


@pytest.fixture(scope="module", autouse=True)
def rclpy_context():
    rclpy.init()
    yield
    rclpy.shutdown()


def test_rejects_out_of_range_gain():
    node = VelocityController()
    result = node.set_parameters([Parameter("pid.kp", Parameter.Type.DOUBLE, 500.0)])[0]
    assert not result.successful
    node.destroy_node()


def test_rejects_inverted_limits():
    node = VelocityController()
    result = node.set_parameters([Parameter("min_velocity", Parameter.Type.DOUBLE, 5.0)])[0]
    assert not result.successful   # 5.0 >= current max_velocity (1.5)
    node.destroy_node()


def test_accepts_valid_change():
    node = VelocityController()
    result = node.set_parameters([Parameter("max_velocity", Parameter.Type.DOUBLE, 2.0)])[0]
    assert result.successful
    assert node.get_parameter("max_velocity").value == pytest.approx(2.0)
    node.destroy_node()
```

For multi-node behavior (event propagation, remote clients), use `launch_testing` to start the nodes and assert on service results or events.

### Common Pitfalls

- **Type mismatch:** setting `1` on a double parameter (or `2` in YAML) fails. Use `1.0`. Alternatively, declare the parameter with `dynamic_typing=True` if mixed types are genuinely intended.
- **Undeclared parameters:** setting or reading an undeclared parameter fails unless `allow_undeclared_parameters` is enabled.
- **YAML node-name mismatch:** a file keyed by `velocity_controller` does not apply to a node running in a namespace unless the key is fully qualified or uses `/**`. Mismatches fail silently, leaving the code defaults in effect.
- **Missing `ros__parameters`:** parameters placed directly under the node name are ignored.
- **Callback handle dropped (C++):** the handle returned by `add_on_set_parameters_callback` must be stored. If it goes out of scope, the callback is unregistered.
- **Callback ordering and state:** applying state inside a callback before the change is finally accepted can leave state inconsistent if another callback rejects the request.
- **Callback invoked during declaration:** a callback registered before declarations may be called while other parameters are not yet declared. Behavior may vary by distribution.
- **Validation only on the changed subset:** a callback sees only the parameters in the current request. Cross-parameter rules need the merged view of current and candidate values.
- **Read-only expectations:** read-only parameters can be set through overrides at startup, not afterward.
- **Namespaced parameter services:** when a node runs under a namespace, the service names include that namespace (`/robot1/velocity_controller/set_parameters`).
- **Security:** by default any participant on the ROS graph can set any node's parameters. Use SROS 2 access control to restrict this in deployed systems.
- **Overusing parameters:** large arrays or frequently changing values belong on topics.

**Conclusion**

ROS 2 parameters provide a typed, per-node configuration mechanism that doubles as a dynamic reconfiguration system. Declared parameters with descriptors give schema and range enforcement, on-set callbacks give custom and cross-parameter validation, services give uniform remote access, and `/parameter_events` gives observability. A robust design declares every parameter with a description and constraints, marks structural values read-only, validates before applying, shields real-time loops from callback threads, and keeps configuration in YAML and launch files so that runtime changes are explicit, validated, and reproducible.

**Related Topics**

- Launch system: substitutions, event handlers, and composable configuration
- Lifecycle (managed) nodes and state-dependent parameter handling
- Callback groups, executors, and thread-safe parameter access
- `ros2_control` controller parameter handling and real-time buffers
- Type description and parameter-related services in newer distributions
- SROS 2 security and access control for parameter services
- Parameter libraries and code generation for large configurations
- Quality of Service profiles for `/parameter_events` and parameter services
- Configuration management strategies for multi-robot fleets (namespaces, wildcards, layered YAML files)
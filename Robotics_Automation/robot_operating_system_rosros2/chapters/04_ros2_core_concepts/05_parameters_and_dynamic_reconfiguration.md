## Parameters and Dynamic Reconfiguration

### Overview

Parameters are ROS2's mechanism for configuring node behavior without hardcoding values into source code — thresholds, topic names, algorithm coefficients, hardware addresses — while also supporting runtime reconfiguration without a node restart. Every ROS2 node exposes a standard set of parameter-related services automatically, making parameters introspectable and settable through uniform CLI and programmatic tooling regardless of the node's implementation language. This section covers parameter declaration, YAML-based configuration files, runtime get/set operations, and dynamic reconfiguration via parameter callbacks.

### Declaring Parameters

A parameter must be explicitly declared before it can be read, a deliberate design choice that surfaces typos and undeclared-name errors immediately rather than silently resolving to an unintended default.

**Example — C++ declaration and access**

```cpp
class ConfigurableNode : public rclcpp::Node
{
public:
  ConfigurableNode() : Node("configurable_node")
  {
    this->declare_parameter("update_rate_hz", 10.0);
    this->declare_parameter("frame_id", std::string("base_link"));

    double rate = this->get_parameter("update_rate_hz").as_double();
    std::string frame = this->get_parameter("frame_id").as_string();
  }
};
```

**Example — Python declaration and access**

```python
class ConfigurableNode(Node):
    def __init__(self):
        super().__init__('configurable_node')
        self.declare_parameter('update_rate_hz', 10.0)
        self.declare_parameter('frame_id', 'base_link')

        rate = self.get_parameter('update_rate_hz').get_parameter_value().double_value
        frame = self.get_parameter('frame_id').get_parameter_value().string_value
```

**Key Points**

- The value passed to `declare_parameter` serves as both the type declaration (ROS2 parameters are dynamically typed at the API level, but each declared parameter has a fixed type for its lifetime) and the default value used if no override is supplied at launch time.
- Attempting to `get_parameter` a name that was never declared raises an exception (`ParameterNotDeclaredException` in `rclpy`) rather than returning a null or default value — this is intentional, preventing a misspelled parameter name from silently falling back to an unexpected value.

### Parameter Descriptors and Constraints

Parameters can carry a descriptor specifying additional metadata — a human-readable description, numeric ranges, or read-only status — enforced automatically by the parameter service infrastructure.

**Example — declaring a parameter with a range constraint (C++)**

```cpp
rcl_interfaces::msg::ParameterDescriptor descriptor;
descriptor.description = "Control loop update rate in Hz";
descriptor.floating_point_range.resize(1);
descriptor.floating_point_range[0].from_value = 1.0;
descriptor.floating_point_range[0].to_value = 100.0;
descriptor.floating_point_range[0].step = 0.0;

this->declare_parameter("update_rate_hz", 10.0, descriptor);
```

**Key Points**

- Range constraints are enforced by the node's parameter-set validation logic at the point a client attempts to change the value (via `ros2 param set` or a programmatic `set_parameters` call) — an out-of-range value is rejected with a failure result, not silently clamped.
- `read_only = true` on a descriptor prevents any runtime modification after initial declaration — appropriate for values that are only meaningful at startup (e.g., a fixed hardware bus address) where a runtime change would be nonsensical or unsafe without a full node restart.

### YAML Parameter Files

Parameter values are commonly supplied at launch time via YAML files, decoupling configuration from code and allowing the same node executable to run with different behavior across deployments.

**Example — a parameter YAML file**

```yaml
configurable_node:
  ros__parameters:
    update_rate_hz: 20.0
    frame_id: "camera_link"
    detection:
      confidence_threshold: 0.75
      max_detections: 50
```

**Example — loading it from a launch file**

```python
from launch import LaunchDescription
from launch_ros.actions import Node
from ament_index_python.packages import get_package_share_directory
import os

def generate_launch_description():
    config = os.path.join(
        get_package_share_directory('my_robot_pkg'),
        'config',
        'params.yaml'
    )
    return LaunchDescription([
        Node(
            package='my_robot_pkg',
            executable='configurable_node',
            parameters=[config]
        )
    ])
```

**Key Points**

- The top-level key in the YAML file (`configurable_node` above) must match the node's actual runtime name for the parameters to apply; a mismatch (e.g., due to remapping the node's name at launch without updating the YAML) results in the parameters being silently ignored, with the node instead using its declared defaults — a common source of "my config file isn't being applied" confusion.
- Nested YAML keys (`detection.confidence_threshold`) become dotted parameter names (`detection.confidence_threshold`) in the flat parameter namespace `declare_parameter` expects — ROS2 parameters are not truly hierarchical objects but use dot-separated naming as a convention for logical grouping.

### Runtime Parameter Introspection and Modification

**Example — CLI parameter commands**

```bash
ros2 param list                                  # all parameters on all nodes
ros2 param list /configurable_node                # parameters on one node
ros2 param get /configurable_node update_rate_hz  # current value
ros2 param set /configurable_node update_rate_hz 15.0  # change at runtime
ros2 param dump /configurable_node                # export current values as YAML
```

**Key Points**

- `ros2 param set` performing a successful change does not, by itself, cause the node's *behavior* to change unless the node's code actively re-reads the parameter or has registered a callback to react to the change — declaring a parameter and later reading its value once at startup means a later `ros2 param set` silently updates the stored value without affecting already-running logic that captured the old value into a local variable.
- `ros2 param dump` is commonly used to capture a node's current runtime configuration (potentially adjusted via multiple `set` calls during tuning) back into a YAML file for persistence, closing the loop between interactive tuning and reproducible configuration.

### Dynamic Reconfiguration via Parameter Callbacks

To make a node actually react to a parameter change at runtime (rather than only using the value once at startup), a parameter change callback must be registered.

**Example — C++ parameter callback**

```cpp
class ConfigurableNode : public rclcpp::Node
{
public:
  ConfigurableNode() : Node("configurable_node")
  {
    this->declare_parameter("update_rate_hz", 10.0);
    param_callback_handle_ = this->add_on_set_parameters_callback(
      std::bind(&ConfigurableNode::on_parameter_change, this, std::placeholders::_1));
  }

private:
  rcl_interfaces::msg::SetParametersResult on_parameter_change(
    const std::vector<rclcpp::Parameter> & parameters)
  {
    rcl_interfaces::msg::SetParametersResult result;
    result.successful = true;
    for (const auto & param : parameters) {
      if (param.get_name() == "update_rate_hz") {
        double new_rate = param.as_double();
        // reconfigure timer, validate, etc.
      }
    }
    return result;
  }

  OnSetParametersCallbackHandle::SharedPtr param_callback_handle_;
};
```

**Example — Python equivalent**

```python
from rcl_interfaces.msg import SetParametersResult

class ConfigurableNode(Node):
    def __init__(self):
        super().__init__('configurable_node')
        self.declare_parameter('update_rate_hz', 10.0)
        self.add_on_set_parameters_callback(self.on_parameter_change)

    def on_parameter_change(self, params):
        for param in params:
            if param.name == 'update_rate_hz':
                new_rate = param.value
                # reconfigure timer, validate, etc.
        return SetParametersResult(successful=True)
```

**Key Points**

- This callback fires *before* the parameter's stored value is actually updated, and the callback's returned `successful` field determines whether the change is accepted or rejected — returning `successful=False` (optionally with a `reason` string) causes the parameter server to reject the change and the stored value remains unchanged, which is how programmatic validation beyond simple range constraints is implemented.
- This is the mechanism underlying "dynamic reconfiguration" in ROS2 (a design that replaced ROS1's separate `dynamic_reconfigure` package): rather than a distinct subsystem, dynamic reconfiguration in ROS2 is simply the standard parameter service combined with a node choosing to register a reactive callback — any parameter can be made dynamically reconfigurable this way, or left static by simply not registering a callback for it.

### Parameter Change Flow

```mermaid
sequenceDiagram
    participant CLI as ros2 param set
    participant Node
    participant Callback as on_set_parameters_callback

    CLI->>Node: SetParameters request (update_rate_hz=15.0)
    Node->>Callback: invoke with proposed new value
    Callback->>Callback: validate (e.g., range check)
    alt validation passes
        Callback-->>Node: SetParametersResult(successful=true)
        Node->>Node: store new value, apply reconfiguration
        Node-->>CLI: success response
    else validation fails
        Callback-->>Node: SetParametersResult(successful=false, reason=...)
        Node-->>CLI: failure response, value unchanged
    end
```

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| YAML parameter file values don't apply to the node | Top-level YAML key doesn't match the node's actual runtime name (mismatch after remapping) | Ensure the YAML's node-name key matches the name used at launch, including any remaps |
| `ros2 param set` reports success but behavior doesn't change | No `on_set_parameters_callback` registered; value only read once at startup | Register a parameter callback to react to changes, or explicitly re-read the parameter where needed |
| `ParameterNotDeclaredException` at runtime | `get_parameter` called before the corresponding `declare_parameter` | Always declare before first access, typically in the constructor |
| Parameter accepted despite being outside intended valid range | No range constraint or validation callback configured | Add a `ParameterDescriptor` with range constraints, or validate explicitly in a set-parameters callback |
| Read-only parameter unexpectedly rejects a legitimate startup override | `read_only=true` descriptor prevents any override, including from launch YAML, after initial declaration | Reconsider whether the parameter truly needs to be read-only, or supply the intended value via the initial `declare_parameter` default instead |

**Related Topics**

- **Launch Files: Structuring Multi-Node Bring-Up with Parameters and Remapping**
- **Lifecycle Nodes and Configuration-Time-Only Parameters**
- **`rqt_reconfigure`: GUI-Based Runtime Parameter Tuning**
- **Composable Nodes and Shared Parameter Namespaces**
- **Parameter Events (`/parameter_events`) for Cross-Node Configuration Monitoring**
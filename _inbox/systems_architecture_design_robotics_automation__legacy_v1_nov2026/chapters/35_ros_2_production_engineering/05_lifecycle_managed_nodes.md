## Lifecycle Managed Nodes

### Overview

A **lifecycle managed node** (also called a *managed node*) is a ROS 2 node that exposes a standardized, externally controllable state machine. A plain ROS 2 node begins processing as soon as it is constructed and spinning. A lifecycle node separates three concerns:

1. **Instantiation**: the process exists and its interfaces for introspection and control are reachable.
2. **Configuration**: parameters are read, memory is allocated, and hardware handles and communication endpoints are prepared.
3. **Activation**: the node processes data and (if it is an actuator) is allowed to act on the world.

The mechanism is implemented by `rclcpp_lifecycle::LifecycleNode` (C++) and `rclpy.lifecycle.Node` (Python). It is based on the ROS 2 managed-node design, whose state machine and transition semantics are defined in the `rcl_lifecycle` layer and exposed through the `lifecycle_msgs` interface package.

**Key Points**

- Lifecycle nodes give a **deterministic startup, shutdown, and recovery protocol** for multi-node robotic systems.
- State changes are triggered **externally** (CLI, launch system, orchestrator, or the node itself) through standard services.
- Every transition runs a **user-defined callback** that returns `SUCCESS`, `FAILURE`, or `ERROR`. The return code determines the next state.
- Only some entities (notably lifecycle publishers) are gated automatically. Subscriptions, timers, services, and actions require explicit design.

### Motivation in Production Systems

Unmanaged nodes cause recurring problems in deployed robots:

| Problem | Consequence | Lifecycle Mitigation |
| --- | --- | --- |
| Nodes start in arbitrary order | Publishers emit before consumers are ready; sensors stream before calibration is loaded | Orchestrated configure, then activate, in dependency order |
| Hardware opened in the constructor | Failure leaves a half-constructed object | Hardware opened in `on_configure`, with a defined failure path |
| No standard "pause" | Stopping a subsystem means killing the process | `deactivate` halts processing while keeping resources |
| Reconfiguration requires restart | Long restart times, lost state | `deactivate`, `cleanup`, `configure`, `activate` cycle |
| Inconsistent error semantics | Each team invents its own health states | A single standard error-handling path |
| Opaque system status | Operators cannot tell what is running | Uniform `get_state` and `transition_event` introspection |

### State Machine

#### Primary States

Primary states are the **stable** states in which a node may rest.

| State | ID | Meaning |
| --- | --- | --- |
| `Unconfigured` | 1 | Node is instantiated but holds no operational resources. This is the entry state, and also the state after `cleanup` or a successful error recovery. |
| `Inactive` | 2 | Node is configured and holds its resources, but does not process data or act. |
| `Active` | 3 | Node is fully operational. |
| `Finalized` | 4 | Terminal state. The node must not be reused and should be destroyed. |

`PRIMARY_STATE_UNKNOWN` has ID 0 and is not a state a healthy node rests in.

#### Transition States

Transition states are **temporary** states in which a callback is executing.

| Transition State | ID | Running Callback |
| --- | --- | --- |
| `Configuring` | 10 | `on_configure` |
| `CleaningUp` | 11 | `on_cleanup` |
| `ShuttingDown` | 12 | `on_shutdown` |
| `Activating` | 13 | `on_activate` |
| `Deactivating` | 14 | `on_deactivate` |
| `ErrorProcessing` | 15 | `on_error` |

#### State Machine Diagrams

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" font-family="sans-serif" font-size="13" role="img">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">ROS 2 Lifecycle State Machine (svg_diagram)</text>
<rect x="300" y="50" width="150" height="50" rx="10" fill="#e5484d" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="80" text-anchor="middle" fill="currentColor">ErrorProcessing</text>
<rect x="40" y="190" width="150" height="60" rx="10" fill="#4c8bf5" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<text x="115" y="226" text-anchor="middle" fill="currentColor">Unconfigured</text>
<rect x="300" y="190" width="150" height="60" rx="10" fill="#f5a623" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="226" text-anchor="middle" fill="currentColor">Inactive</text>
<rect x="560" y="190" width="150" height="60" rx="10" fill="#30a46c" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<text x="635" y="226" text-anchor="middle" fill="currentColor">Active</text>
<rect x="300" y="380" width="150" height="50" rx="10" fill="#8e8e93" fill-opacity="0.2" stroke="currentColor" stroke-width="1.5" />
<text x="375" y="410" text-anchor="middle" fill="currentColor">Finalized</text>
<circle cx="14" cy="220" r="6" fill="currentColor" />
<line x1="20" y1="220" x2="40" y2="220" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="8" y="205" fill="currentColor" font-size="11">create</text>
<line x1="190" y1="208" x2="300" y2="208" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="245" y="200" text-anchor="middle" fill="currentColor">configure</text>
<line x1="300" y1="234" x2="190" y2="234" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="245" y="251" text-anchor="middle" fill="currentColor">cleanup</text>
<line x1="450" y1="208" x2="560" y2="208" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="505" y="200" text-anchor="middle" fill="currentColor">activate</text>
<line x1="560" y1="234" x2="450" y2="234" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="505" y="251" text-anchor="middle" fill="currentColor">deactivate</text>
<path d="M115,250 L115,405 L300,405" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="121" y="330" fill="currentColor">shutdown</text>
<line x1="375" y1="250" x2="375" y2="380" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="381" y="320" fill="currentColor">shutdown</text>
<path d="M635,250 L635,405 L450,405" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="641" y="330" fill="currentColor">shutdown</text>
<path d="M115,190 L115,75 L300,75" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="121" y="140" fill="currentColor">ERROR</text>
<line x1="375" y1="190" x2="375" y2="100" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="381" y="150" fill="currentColor">ERROR</text>
<path d="M635,190 L635,75 L450,75" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arr)" />
<text x="641" y="140" fill="currentColor">ERROR</text>
<text x="380" y="455" text-anchor="middle" fill="currentColor" font-size="12">ErrorProcessing: on_error SUCCESS → Unconfigured; FAILURE or ERROR → Finalized</text>
</svg>

```mermaid
stateDiagram-v2
    [*] --> Unconfigured : create
    Unconfigured --> Configuring : configure
    Configuring --> Inactive : SUCCESS
    Configuring --> Unconfigured : FAILURE
    Configuring --> ErrorProcessing : ERROR
    Inactive --> CleaningUp : cleanup
    CleaningUp --> Unconfigured : SUCCESS
    CleaningUp --> Inactive : FAILURE
    CleaningUp --> ErrorProcessing : ERROR
    Inactive --> Activating : activate
    Activating --> Active : SUCCESS
    Activating --> Inactive : FAILURE
    Activating --> ErrorProcessing : ERROR
    Active --> Deactivating : deactivate
    Deactivating --> Inactive : SUCCESS
    Deactivating --> Active : FAILURE
    Deactivating --> ErrorProcessing : ERROR
    Unconfigured --> ShuttingDown : shutdown
    Inactive --> ShuttingDown : shutdown
    Active --> ShuttingDown : shutdown
    ShuttingDown --> Finalized : SUCCESS
    ShuttingDown --> ErrorProcessing : FAILURE or ERROR
    ErrorProcessing --> Unconfigured : SUCCESS
    ErrorProcessing --> Finalized : FAILURE or ERROR
    Finalized --> [*] : destroy
```

#### Transitions and Callback Outcomes

| Transition | ID | Start State | Callback | SUCCESS → | FAILURE → | ERROR → |
| --- | --- | --- | --- | --- | --- | --- |
| `configure` | 1 | Unconfigured | `on_configure` | Inactive | Unconfigured | ErrorProcessing |
| `cleanup` | 2 | Inactive | `on_cleanup` | Unconfigured | Inactive | ErrorProcessing |
| `activate` | 3 | Inactive | `on_activate` | Active | Inactive | ErrorProcessing |
| `deactivate` | 4 | Active | `on_deactivate` | Inactive | Active | ErrorProcessing |
| `unconfigured_shutdown` | 5 | Unconfigured | `on_shutdown` | Finalized | ErrorProcessing | ErrorProcessing |
| `inactive_shutdown` | 6 | Inactive | `on_shutdown` | Finalized | ErrorProcessing | ErrorProcessing |
| `active_shutdown` | 7 | Active | `on_shutdown` | Finalized | ErrorProcessing | ErrorProcessing |
| (error handling) | n/a | ErrorProcessing | `on_error` | Unconfigured | Finalized | Finalized |

`TRANSITION_CREATE` (0) and `TRANSITION_DESTROY` (8) also exist in `lifecycle_msgs/msg/Transition`. They mark entry and exit of the machine rather than requestable runtime transitions. Additional IDs for callback-result transitions (for example, "on configure success") exist for introspection of the transition graph.

**Return code semantics**

- `SUCCESS`: the transition completed. Move to the goal state.
- `FAILURE`: the transition was *cleanly refused* (for example, a device was not found). The node returns to its previous primary state, so the requester may retry.
- `ERROR`: an unrecoverable fault occurred in the callback. The node enters `ErrorProcessing`, where `on_error` must decide whether recovery is possible.

> Behavior of the `shutdown` failure path and exception handling inside callbacks is implemented in `rcl_lifecycle` and `rclcpp_lifecycle` and may vary across ROS 2 distributions. Verify against the distribution you deploy.

### Design Intent versus Implementation

The managed-node design states that an `Inactive` node should not process data, publish, or respond to service requests. The C++ and Python client libraries enforce this for only a subset of entities.

| Entity | Automatically gated by lifecycle? | Practical Handling |
| --- | --- | --- |
| Lifecycle publisher | **Yes**. Messages are dropped (with a warning) unless the publisher is activated. | Create via `create_publisher` on a lifecycle node and call `on_activate()` and `on_deactivate()` (or call the base-class implementations). |
| Subscription | **No** | Gate the callback with a state flag, or create the subscription in `on_activate` and destroy it in `on_deactivate`. |
| Timer | **No** | Create or reset in `on_activate`, cancel or destroy in `on_deactivate`. |
| Service server | **No** | Check the state in the handler and return an error response when not `Active`. |
| Action server | **No** | Reject goals in `handle_goal` when not `Active`. |
| Parameters | Not gated | Declare in the constructor, read in `on_configure`. |
| Lifecycle services (`~/change_state`, and so on) | Always available | Provided automatically by the node. |

**Key Points**

- Treat lifecycle as a **contract you implement** in callbacks, not as automatic enforcement.
- A subscription that keeps receiving messages while `Inactive` is the most common source of "zombie processing" bugs.

### Introspection Interfaces

Each lifecycle node, named `<namespace>/<node_name>`, exposes the following:

| Interface | Type | Purpose |
| --- | --- | --- |
| `~/change_state` | `lifecycle_msgs/srv/ChangeState` | Request a transition by ID or label. Response contains `success`. |
| `~/get_state` | `lifecycle_msgs/srv/GetState` | Return the current state. |
| `~/get_available_states` | `lifecycle_msgs/srv/GetAvailableStates` | List all states of the machine. |
| `~/get_available_transitions` | `lifecycle_msgs/srv/GetAvailableTransitions` | List transitions valid from the current state. |
| `~/get_transition_graph` | `lifecycle_msgs/srv/GetAvailableTransitions` | List all transitions in the machine. |
| `~/transition_event` | `lifecycle_msgs/msg/TransitionEvent` (topic) | Published on every transition, containing timestamp, transition, start state, and goal state. |

#### Command Line Interface

**Example**

```bash
ros2 lifecycle nodes
ros2 lifecycle get /sensor_driver
ros2 lifecycle list /sensor_driver
ros2 lifecycle set /sensor_driver configure
ros2 lifecycle set /sensor_driver activate
ros2 topic echo /sensor_driver/transition_event
```

**Output** (representative; formatting may vary by distribution)

```text
/sensor_driver

unconfigured [1]

- configure [1]
	Start: unconfigured
	Goal: configuring
- shutdown [5]
	Start: unconfigured
	Goal: shuttingdown

Transitioning successful
Transitioning successful
```

### Implementing a Lifecycle Node in C++

A lifecycle node derives from `rclcpp_lifecycle::LifecycleNode` and overrides the transition callbacks. The example models a sensor driver that opens a device, publishes only while active, and releases the device on cleanup.

**Example**

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "lifecycle_msgs/msg/state.hpp"
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "rclcpp_lifecycle/lifecycle_publisher.hpp"
#include "std_msgs/msg/string.hpp"

using namespace std::chrono_literals;
using CallbackReturn =
  rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

class SensorDriverNode : public rclcpp_lifecycle::LifecycleNode
{
public:
  explicit SensorDriverNode(const rclcpp::NodeOptions & options = rclcpp::NodeOptions())
  : rclcpp_lifecycle::LifecycleNode("sensor_driver", options)
  {
    // Declare parameters in the constructor so they are visible while Unconfigured.
    declare_parameter<std::string>("device_path", "/dev/ttyUSB0");
    declare_parameter<double>("publish_rate_hz", 20.0);
  }

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    device_path_ = get_parameter("device_path").as_string();
    rate_hz_ = get_parameter("publish_rate_hz").as_double();

    if (rate_hz_ <= 0.0) {
      RCLCPP_ERROR(get_logger(), "publish_rate_hz must be > 0 (got %.3f)", rate_hz_);
      return CallbackReturn::FAILURE;  // Back to Unconfigured; caller may retry.
    }
    if (!open_device(device_path_)) {
      RCLCPP_ERROR(get_logger(), "Cannot open %s", device_path_.c_str());
      return CallbackReturn::FAILURE;
    }

    // Allocate communication endpoints here, not on the hot path.
    pub_ = create_publisher<std_msgs::msg::String>("raw_data", rclcpp::SensorDataQoS());
    RCLCPP_INFO(get_logger(), "Configured");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State & state) override
  {
    // Base-class implementation activates managed entities; calling the
    // publisher's on_activate() explicitly is idempotent and distro-independent.
    LifecycleNode::on_activate(state);
    pub_->on_activate();

    timer_ = create_wall_timer(
      std::chrono::duration<double>(1.0 / rate_hz_),
      [this]() {
        std_msgs::msg::String msg;
        msg.data = read_sample();
        pub_->publish(msg);
      });
    RCLCPP_INFO(get_logger(), "Activated");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State & state) override
  {
    timer_.reset();            // Stop periodic work first.
    pub_->on_deactivate();     // Then gate the publisher.
    LifecycleNode::on_deactivate(state);
    RCLCPP_INFO(get_logger(), "Deactivated");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    timer_.reset();
    pub_.reset();
    close_device();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_shutdown(const rclcpp_lifecycle::State & state) override
  {
    // Shutdown may arrive from any primary state: release whatever is held.
    RCLCPP_INFO(get_logger(), "Shutting down from state '%s'", state.label().c_str());
    timer_.reset();
    pub_.reset();
    close_device();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_error(const rclcpp_lifecycle::State &) override
  {
    RCLCPP_ERROR(get_logger(), "Error state entered; releasing resources");
    timer_.reset();
    pub_.reset();
    close_device();
    return CallbackReturn::SUCCESS;  // Recovered: go to Unconfigured.
  }

private:
  bool open_device(const std::string &) {return true;}   // Placeholder for driver code.
  void close_device() {}                                  // Must be safe to call repeatedly.
  std::string read_sample() {return "sample";}

  std::string device_path_;
  double rate_hz_{20.0};
  rclcpp_lifecycle::LifecyclePublisher<std_msgs::msg::String>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  rclcpp::executors::SingleThreadedExecutor exec;
  auto node = std::make_shared<SensorDriverNode>();
  // LifecycleNode exposes a base interface for executor registration.
  exec.add_node(node->get_node_base_interface());
  exec.spin();
  rclcpp::shutdown();
  return 0;
}
```

**Key Points**

- `close_device()` and equivalent release functions must be **idempotent**, because shutdown can occur from any state.
- Callbacks may alternatively be registered with `register_on_configure(...)`, `register_on_activate(...)`, and the corresponding methods, which suits composition over inheritance.
- Throwing from a callback is not a design pattern. Recent implementations catch exceptions and map them to `ERROR`, but this behavior may vary by distribution. Return explicit codes.

### Implementing a Lifecycle Node in Python

`rclpy.lifecycle.Node` follows the same model. Availability and some API details (for example, publisher destruction helpers) are distribution-dependent; verify against your installed `rclpy`.

**Example**

```python
import rclpy
from rclpy.lifecycle import Node, State, TransitionCallbackReturn
from std_msgs.msg import String


class SensorDriver(Node):
    def __init__(self):
        super().__init__('sensor_driver')
        self.declare_parameter('publish_rate_hz', 20.0)
        self._pub = None
        self._timer = None

    def on_configure(self, state: State) -> TransitionCallbackReturn:
        rate = self.get_parameter('publish_rate_hz').value
        if rate <= 0.0:
            self.get_logger().error('publish_rate_hz must be > 0')
            return TransitionCallbackReturn.FAILURE
        self._period = 1.0 / rate
        self._pub = self.create_lifecycle_publisher(String, 'raw_data', 10)
        return TransitionCallbackReturn.SUCCESS

    def on_activate(self, state: State) -> TransitionCallbackReturn:
        self._timer = self.create_timer(self._period, self._tick)
        return super().on_activate(state)  # Activates managed publishers.

    def on_deactivate(self, state: State) -> TransitionCallbackReturn:
        if self._timer is not None:
            self.destroy_timer(self._timer)
            self._timer = None
        return super().on_deactivate(state)

    def on_cleanup(self, state: State) -> TransitionCallbackReturn:
        if self._pub is not None:
            self.destroy_lifecycle_publisher(self._pub)
            self._pub = None
        return TransitionCallbackReturn.SUCCESS

    def on_shutdown(self, state: State) -> TransitionCallbackReturn:
        return self.on_cleanup(state)

    def _tick(self):
        self._pub.publish(String(data='sample'))


def main():
    rclpy.init()
    node = SensorDriver()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.try_shutdown()
```

### Composition and Executors

**Component Composition.** A *component* is a node built as a shared library and loaded into a container process at runtime. Lifecycle nodes can be registered as components, which gives the process-level efficiency of composition together with the control of the lifecycle:

```cpp
#include "rclcpp_components/register_node_macro.hpp"
RCLCPP_COMPONENTS_REGISTER_NODE(SensorDriverNode)
```

The component container loads the node as it would any component. Lifecycle control then goes through the node's own services, which are reachable by name as usual.

**Executor Registration.** Always register a lifecycle node using `get_node_base_interface()`, because `LifecycleNode` does not derive from `rclcpp::Node`.

**Blocking Callbacks.** Transition callbacks execute on an executor thread servicing the `change_state` request. With a single-threaded executor, a slow `on_configure` (for example, a 5-second hardware handshake) blocks every other callback on that executor. Mitigations:

- Use a `MultiThreadedExecutor` and a dedicated callback group where appropriate.
- Keep callbacks bounded and use timeouts on every blocking driver call.
- Set generous client-side timeouts when requesting transitions.

### Driving Transitions

#### Programmatic Service Client (C++)

An orchestrator that is **not** itself running in the target node's executor can call `change_state` directly.

**Example**

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "lifecycle_msgs/msg/transition.hpp"
#include "lifecycle_msgs/srv/change_state.hpp"
#include "rclcpp/rclcpp.hpp"

bool change_state(
  const rclcpp::Node::SharedPtr & node,
  const std::string & target_node,
  uint8_t transition_id,
  std::chrono::seconds timeout = std::chrono::seconds(10))
{
  auto client = node->create_client<lifecycle_msgs::srv::ChangeState>(
    target_node + "/change_state");
  if (!client->wait_for_service(timeout)) {
    return false;
  }
  auto request = std::make_shared<lifecycle_msgs::srv::ChangeState::Request>();
  request->transition.id = transition_id;

  auto future = client->async_send_request(request);
  if (rclcpp::spin_until_future_complete(node, future, timeout) !=
    rclcpp::FutureReturnCode::SUCCESS)
  {
    return false;
  }
  return future.get()->success;
}

// Usage:
//   change_state(node, "/sensor_driver",
//     lifecycle_msgs::msg::Transition::TRANSITION_CONFIGURE);
//   change_state(node, "/sensor_driver",
//     lifecycle_msgs::msg::Transition::TRANSITION_ACTIVATE);
```

> `spin_until_future_complete` must not be called from inside a callback of an executor that is already spinning the same node. Use it only in a standalone orchestrator or a dedicated thread.

#### Self-Driving (Simple Deployments)

For small standalone deployments, a node may drive its own transitions in `main`:

```cpp
node->configure();
node->activate();
```

These convenience methods return the resulting `rclcpp_lifecycle::State`. They are also the basis of unit tests.

#### Launch System Integration

`launch_ros` provides a `LifecycleNode` action plus `ChangeState` events and `OnStateTransition` event handlers, so bringup can be declarative.

**Example**

```python
import lifecycle_msgs.msg
from launch import LaunchDescription
from launch.actions import EmitEvent, LogInfo, RegisterEventHandler
from launch.events import matches_action
from launch_ros.actions import LifecycleNode
from launch_ros.event_handlers import OnStateTransition
from launch_ros.events.lifecycle import ChangeState


def generate_launch_description():
    driver = LifecycleNode(
        package='my_robot_drivers',
        executable='sensor_driver',
        name='sensor_driver',
        namespace='',
        output='screen',
    )

    configure = EmitEvent(event=ChangeState(
        lifecycle_node_matcher=matches_action(driver),
        transition_id=lifecycle_msgs.msg.Transition.TRANSITION_CONFIGURE,
    ))

    # When the node reaches 'inactive', automatically activate it.
    activate_on_inactive = RegisterEventHandler(OnStateTransition(
        target_lifecycle_node=driver,
        goal_state='inactive',
        entities=[
            LogInfo(msg='sensor_driver configured; activating'),
            EmitEvent(event=ChangeState(
                lifecycle_node_matcher=matches_action(driver),
                transition_id=lifecycle_msgs.msg.Transition.TRANSITION_ACTIVATE,
            )),
        ],
    ))

    return LaunchDescription([driver, activate_on_inactive, configure])
```

If `configure` fails, the node remains `Unconfigured` and the `inactive` handler never fires. This gives a natural place to add a failure handler (for example, triggering shutdown of the whole launch).

#### Lifecycle Manager Pattern (Nav2)

For systems with many lifecycle nodes, a dedicated **lifecycle manager** node centralizes bringup, monitoring, and teardown. The Nav2 stack's `nav2_lifecycle_manager` is a widely used reference implementation. It accepts a list of node names, drives them through configure and activate in the listed order, and exposes a `manage_nodes` service (`nav2_msgs/srv/ManageLifecycleNodes`) with commands such as startup, pause, resume, reset, and shutdown. It also uses a *bond* (a heartbeat connection from the `bondcpp` library) to detect crashed nodes.

**Example**

```yaml
lifecycle_manager_navigation:
  ros__parameters:
    autostart: true
    node_names:
      - map_server
      - amcl
      - planner_server
      - controller_server
      - bt_navigator
    bond_timeout: 4.0
    attempt_respawn_reconnection: true
```

> Parameter names above reflect the Nav2 documentation at the time of writing. Verify against the Nav2 release you deploy.

### Orchestration Strategy

#### Dependency-Ordered Bringup

Model the system as a directed acyclic graph where an edge $u \to v$ means "$v$ consumes outputs of $u$." Then:

- **Configure and activate** in topological order (producers before consumers).
- **Deactivate and shut down** in *reverse* topological order (consumers before producers), so no consumer is left reading from a dead producer.

```mermaid
sequenceDiagram
    participant O as Orchestrator
    participant S as Sensor Driver
    participant L as Localization
    participant P as Planner
    participant C as Controller
    O->>S: configure
    S-->>O: success (Inactive)
    O->>L: configure
    L-->>O: success (Inactive)
    O->>P: configure
    P-->>O: success (Inactive)
    O->>C: configure
    C-->>O: success (Inactive)
    O->>S: activate
    O->>L: activate
    O->>P: activate
    O->>C: activate
    Note over O,C: Shutdown proceeds in reverse order:<br/>C, P, L, S
```

Activating all producers first and the actuating controller last is a deliberate pattern. Nothing commands hardware until every upstream data source is verified.

#### Bringup Time Model

If nodes are processed strictly one at a time, total bringup time is

$$T_{seq} = \sum_{i=1}^{N}\left(t^{cfg}_i + t^{act}_i\right)$$

where $t^{cfg}_i$ and $t^{act}_i$ are the configure and activate durations of node $i$. If nodes at the same dependency level $\mathcal{L}_l$ (for $l = 1, \dots, L$) can be brought up concurrently, then

$$T_{par} = \sum_{l=1}^{L}\max_{i \in \mathcal{L}_l}\left(t^{cfg}_i + t^{act}_i\right)$$

Parallelizing within levels reduces startup latency to the sum of the slowest node per level, at the cost of an orchestrator that tracks per-node results and handles partial failure.

#### Partial Failure and Rollback

When node $k$ fails to configure or activate:

1. Stop advancing the sequence.
2. Deactivate and clean up the nodes already brought up, in reverse order.
3. Report the failing node and the return code, then either retry with backoff or enter a degraded mode.

### Resource Allocation by State

| Resource | Acquire In | Release In | Rationale |
| --- | --- | --- | --- |
| Parameters (declaration) | Constructor | Never | Visible and settable before configuration |
| Parameter values (read and validate) | `on_configure` | n/a | Validation failures map cleanly to `FAILURE` |
| Memory pools, buffers, model weights | `on_configure` | `on_cleanup` | Avoid allocation while `Active` |
| Hardware handles (serial, CAN, USB, camera) | `on_configure` | `on_cleanup` | Failure returns to `Unconfigured` |
| Publishers | `on_configure` | `on_cleanup` | Stable endpoints for discovery |
| Publisher gating | `on_activate` | `on_deactivate` | Prevents output when not operational |
| Periodic timers | `on_activate` | `on_deactivate` | Stops processing without destroying resources |
| Actuator enable and motor power | `on_activate` | `on_deactivate` | Safe default is *no motion* |
| Subscriptions | `on_configure` (with state gate) or `on_activate` | `on_cleanup` or `on_deactivate` | Prevents zombie processing |

### Error Handling and Recovery

**`on_error` contract.** `on_error` runs when any callback returns `ERROR`. It should:

1. Log the failure context.
2. Release or reset every resource that may be partially acquired.
3. Return `SUCCESS` if the node can be reused (it goes to `Unconfigured`), or `FAILURE` or `ERROR` if it cannot (it goes to `Finalized`).

**Recovery flow.** An external supervisor observing `Unconfigured` after a transition event can re-run `configure`. A node that reached `Finalized` must be restarted at the process level (by the launch system, a process supervisor, or the orchestrator).

**Choosing `FAILURE` versus `ERROR`:**

| Situation | Return |
| --- | --- |
| Invalid parameter, device temporarily absent, precondition not met | `FAILURE` (retry is meaningful) |
| Driver fault, corrupted internal state, resource leak suspected | `ERROR` (force full reset through `on_error`) |

**Safety scope.** The lifecycle mechanism is a software orchestration protocol. It does not replace a functional-safety design. If a process crashes or hangs, no callback runs. Use an independent watchdog, bond-style heartbeat monitoring, hardware-level safe states (brake-on-loss, e-stop chains), and command timeouts at the actuator interface.

### Hardware Integration with ros2_control

The `ros2_control` framework uses the same lifecycle concepts in two places:

- **Controllers** are lifecycle nodes managed by the `controller_manager`. The `spawner` tool configures and activates them, and controller switching deactivates and activates controllers atomically.
- **Hardware components** (system, sensor, actuator) implement lifecycle callbacks such as `on_configure`, `on_activate`, `on_deactivate`, and `on_cleanup`, mirroring the same four primary states.

The usual pattern is that communication with the device is established in `on_configure`, and torque or power enabling happens in `on_activate`. The deactivation callback must put the hardware in a safe state. Exact semantics for which interfaces are read or written in each state are implementation- and version-dependent, so verify them in the documentation for your release.

### Real-Time and Determinism Considerations

- Perform allocation, file I/O, model loading, and device negotiation in `on_configure`, so that `Active` operation is bounded.
- Keep `on_activate` short and bounded. It should flip enablement, not perform heavy initialization.
- Transition callbacks execute in a non-real-time executor context unless you explicitly design otherwise. For hard real-time loops, run the control loop in a dedicated thread (for example, a SCHED_FIFO thread started in `on_activate` and joined in `on_deactivate`) and use lock-free exchange with ROS callbacks. [Inference] This pattern is common in practice, but the right threading and priority model depends on the platform and kernel configuration.
- Join all worker threads in `on_deactivate`, not in the destructor.

### Testing

**Unit-test the state machine** directly by invoking transitions on the node object.

**Example**

```cpp
#include <gtest/gtest.h>
#include "lifecycle_msgs/msg/state.hpp"
#include "rclcpp/rclcpp.hpp"
// #include "sensor_driver_node.hpp"

using lifecycle_msgs::msg::State;

class LifecycleTest : public ::testing::Test
{
protected:
  static void SetUpTestSuite() {rclcpp::init(0, nullptr);}
  static void TearDownTestSuite() {rclcpp::shutdown();}
};

TEST_F(LifecycleTest, HappyPath)
{
  auto node = std::make_shared<SensorDriverNode>();
  EXPECT_EQ(node->get_current_state().id(), State::PRIMARY_STATE_UNCONFIGURED);
  EXPECT_EQ(node->configure().id(), State::PRIMARY_STATE_INACTIVE);
  EXPECT_EQ(node->activate().id(), State::PRIMARY_STATE_ACTIVE);
  EXPECT_EQ(node->deactivate().id(), State::PRIMARY_STATE_INACTIVE);
  EXPECT_EQ(node->cleanup().id(), State::PRIMARY_STATE_UNCONFIGURED);
  EXPECT_EQ(node->shutdown().id(), State::PRIMARY_STATE_FINALIZED);
}

TEST_F(LifecycleTest, ConfigureFailureStaysUnconfigured)
{
  rclcpp::NodeOptions opts;
  opts.parameter_overrides({rclcpp::Parameter("publish_rate_hz", -1.0)});
  auto node = std::make_shared<SensorDriverNode>(opts);
  EXPECT_EQ(node->configure().id(), State::PRIMARY_STATE_UNCONFIGURED);
}
```

In Python, use `node.trigger_configure()`, `trigger_activate()`, `trigger_deactivate()`, `trigger_cleanup()`, and `trigger_shutdown()`, and compare against `TransitionCallbackReturn` values.

**Recommended test matrix**

- Every valid transition path, including repeated `configure`, `cleanup`, `configure` cycles to expose resource leaks.
- Every `FAILURE` path, verifying the node returns to the correct previous state.
- Every `ERROR` path, verifying `on_error` releases resources.
- Shutdown from each of the three primary states.
- Inactive behavior: confirm no output messages, no actuation, and that gated subscriptions and timers are idle.
- Integration test with `launch_testing`: launch the node, drive transitions through services, and assert observed `transition_event` messages.

### Observability and Monitoring

- Subscribe to every node's `~/transition_event` to build a **system state dashboard** and to log time-stamped transition history.
- Poll `~/get_state` for liveness-style checks. A node that does not answer the service is crashed, hung, or blocked in a callback.
- Log at the start and end of every callback with the node name, transition, and result. This makes post-mortem analysis straightforward.
- Define an aggregate health rule, for example "system ready" is true if and only if all required nodes report `Active`. Publish it as a diagnostic or status topic for upper layers.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Forgetting to activate the lifecycle publisher | No messages, and warnings that the managed entity is not activated | Call `pub->on_activate()` (or the base-class `on_activate`) |
| Ungated subscriptions | Node processes data while `Inactive` | Gate with a state flag or create and destroy per state |
| Timers created in the constructor | Work starts before configuration | Create in `on_activate` |
| Non-idempotent cleanup | Crash or double-free on shutdown from unexpected states | Make release code safe to call repeatedly |
| Blocking `on_configure` on a single-threaded executor | Node unresponsive during bringup | Bound waits, use a multi-threaded executor, or use a dedicated callback group |
| Requesting a transition during a transitional state | `change_state` returns `success = false` | Wait for a primary state; retry with backoff |
| Registering with `add_node(node)` instead of `get_node_base_interface()` | Compile error or node not spun | Use the base interface accessor |
| Using `FAILURE` for unrecoverable faults | Orchestrator retries forever against a broken resource | Return `ERROR` and reset through `on_error` |
| Assuming lifecycle protects against crashes | Actuators keep last command after process death | Add watchdogs and hardware-side timeouts |
| Reconfiguring parameters while `Active` without a policy | Inconsistent runtime behavior | Reject changes in a parameter callback, or require a deactivate, cleanup, configure cycle |

### Best Practices Checklist

1. Declare parameters in the constructor, validate and read them in `on_configure`.
2. Acquire expensive and failure-prone resources in `on_configure`, and release them in `on_cleanup`.
3. Make `on_activate` and `on_deactivate` fast, symmetric, and idempotent.
4. Gate every data path (publishers, subscriptions, timers, services, actions) explicitly.
5. Implement `on_shutdown` for all three primary states, and implement `on_error` for every node that holds hardware.
6. Activate actuators last and deactivate them first.
7. Use a single orchestrator (launch handlers or a lifecycle manager) with timeouts, retries, and rollback.
8. Monitor `transition_event` and `get_state`, and combine them with an independent watchdog for safety-relevant systems.
9. Test every transition path and failure branch in CI, including repeated reconfiguration cycles.

**Conclusion**

Lifecycle managed nodes turn node startup, operation, and teardown into an explicit, observable, and controllable protocol. In production robotics this gives deterministic bringup ordering, safe handling of hardware resources, clean recovery from faults, and uniform introspection across a heterogeneous software stack. The state machine is fixed and well-defined, but enforcement is partial. The quality of a lifecycle design depends on how rigorously each node gates its subscriptions, timers, services, and actuation, and on how the orchestrator handles failure.

**Related Topics**

- Nav2 `lifecycle_manager` internals and the bond heartbeat mechanism
- `ros2_control` controller and hardware component lifecycles
- Component composition and component container design
- Executors, callback groups, and threading models
- Launch system event handlers and conditional bringup
- Parameter callbacks and dynamic reconfiguration policies
- Watchdogs, heartbeat monitoring, and functional-safety integration
- Diagnostics aggregation and system health supervision
- Real-time control loop design with ROS 2
- `launch_testing` for lifecycle integration tests
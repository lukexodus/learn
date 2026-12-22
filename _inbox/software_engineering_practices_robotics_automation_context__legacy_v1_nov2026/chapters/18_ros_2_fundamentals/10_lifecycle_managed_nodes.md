## Lifecycle (Managed) Nodes


### Overview

A **lifecycle node** (also called a **managed node**) is a ROS 2 node that implements a standardized state machine governing when it allocates resources, when it is configured, and when it actively processes and publishes data. The design originates from the ROS 2 managed-nodes design article and is implemented in `rclcpp_lifecycle` (C++) and `rclpy.lifecycle` (Python, available in recent distributions; [Unverified] availability and API completeness vary by distribution). The interface types live in `lifecycle_msgs`.

The purpose is deterministic system bring-up and shutdown: a supervisor (a launch file, a dedicated manager node, or an operator) can start all nodes in an inert state, verify that each is configured correctly, and then activate them together.

| Concept | Description |
| --- | --- |
| Primary state | A stable state: `Unconfigured`, `Inactive`, `Active`, `Finalized` |
| Transition state | A temporary state while a callback runs: `Configuring`, `CleaningUp`, `Activating`, `Deactivating`, `ShuttingDown`, `ErrorProcessing` |
| Transition | A named request to move between primary states: `configure`, `cleanup`, `activate`, `deactivate`, `shutdown` |
| Transition callback | User code invoked on entering a transition; returns `SUCCESS`, `FAILURE`, or `ERROR` |
| Lifecycle publisher | A publisher that only sends messages while the node is `Active` |
| Manager | The entity (launch, script, orchestrator) that requests transitions |

### State Machine

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Configuring: configure
    Configuring --> Inactive: SUCCESS
    Configuring --> Unconfigured: FAILURE
    Configuring --> ErrorProcessing: ERROR
    Inactive --> CleaningUp: cleanup
    CleaningUp --> Unconfigured: SUCCESS
    CleaningUp --> Inactive: FAILURE
    CleaningUp --> ErrorProcessing: ERROR
    Inactive --> Activating: activate
    Activating --> Active: SUCCESS
    Activating --> Inactive: FAILURE
    Activating --> ErrorProcessing: ERROR
    Active --> Deactivating: deactivate
    Deactivating --> Inactive: SUCCESS
    Deactivating --> Active: FAILURE
    Deactivating --> ErrorProcessing: ERROR
    Unconfigured --> ShuttingDown: shutdown
    Inactive --> ShuttingDown: shutdown
    Active --> ShuttingDown: shutdown
    ShuttingDown --> Finalized: SUCCESS
    ShuttingDown --> ErrorProcessing: FAILURE or ERROR
    ErrorProcessing --> Unconfigured: SUCCESS
    ErrorProcessing --> Finalized: FAILURE or ERROR
    Finalized --> [*]
```

#### Primary States

| State | Meaning | Typical Node Behavior |
| --- | --- | --- |
| `Unconfigured` | Initial state after construction, and state after a successful `cleanup` or error recovery | Node exists and is discoverable; no application resources allocated; no data processed |
| `Inactive` | Configured but not processing | Resources allocated (parameters read, buffers, publishers, subscriptions created); lifecycle publishers drop messages; may accept configuration changes |
| `Active` | Fully operational | Processes input, publishes output, runs control loops |
| `Finalized` | Terminal state | Node is about to be destroyed; no further transitions are possible |

#### Transition Callback Return Codes

| Return | Meaning | Effect |
| --- | --- | --- |
| `SUCCESS` | Transition completed | Node moves to the target primary state |
| `FAILURE` | Transition could not be completed, but the node is healthy | Node returns to the state it started from (except for `shutdown`, where failure leads to error processing) |
| `ERROR` | An unrecoverable error occurred | Node enters `ErrorProcessing`, where the `on_error` callback decides whether to recover to `Unconfigured` or finalize |

#### Responsibility Split per Transition

| Callback | Intended Work | Should Not |
| --- | --- | --- |
| Constructor | Minimal: store options, declare parameters | Open hardware, allocate large buffers |
| `on_configure` | Read parameters, create publishers/subscriptions/timers, open files, allocate memory, connect to hardware in a safe (non-moving) mode | Start output or motion |
| `on_activate` | Enable outputs, start timers or control loops, energize actuators | Perform long blocking initialization |
| `on_deactivate` | Stop outputs and control loops, bring hardware to a safe state | Release resources needed by a later re-activation |
| `on_cleanup` | Release everything created in `on_configure`, return to a pristine state | Leave dangling resources |
| `on_shutdown` | Release resources from any state; must be safe in `Unconfigured`, `Inactive`, and `Active` | Assume a particular prior state |
| `on_error` | Attempt recovery; return `SUCCESS` to go to `Unconfigured`, otherwise `FAILURE` or `ERROR` to finalize | Throw exceptions |

### Lifecycle Services and Topics

Each lifecycle node exposes management endpoints under its fully qualified name:

| Endpoint | Type | Purpose |
| --- | --- | --- |
| `<node>/change_state` | `lifecycle_msgs/srv/ChangeState` | Request a transition by ID or label |
| `<node>/get_state` | `lifecycle_msgs/srv/GetState` | Read the current primary state |
| `<node>/get_available_states` | `lifecycle_msgs/srv/GetAvailableStates` | List all states |
| `<node>/get_available_transitions` | `lifecycle_msgs/srv/GetAvailableTransitions` | List transitions valid from the current state |
| `<node>/get_transition_graph` | `lifecycle_msgs/srv/GetAvailableTransitions` | List all transitions |
| `<node>/transition_event` | `lifecycle_msgs/msg/TransitionEvent` | Topic published on every state change |

```mermaid
sequenceDiagram
    participant M as Manager (launch / script / orchestrator)
    participant N as Lifecycle Node
    participant T as transition_event topic
    M->>N: change_state(configure)
    N->>N: on_configure() -> SUCCESS
    N-->>M: success = true
    N->>T: Unconfigured -> Inactive
    M->>N: get_state()
    N-->>M: Inactive
    M->>N: change_state(activate)
    N->>N: on_activate() -> SUCCESS
    N-->>M: success = true
    N->>T: Inactive -> Active
```

### Implementing a Lifecycle Node (C++)

#### Class Definition

```cpp
#include <chrono>
#include <memory>
#include <string>

#include "lifecycle_msgs/msg/state.hpp"
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_lifecycle/lifecycle_node.hpp"
#include "rclcpp_lifecycle/lifecycle_publisher.hpp"
#include "std_msgs/msg/string.hpp"

using CallbackReturn =
  rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

class SensorDriver : public rclcpp_lifecycle::LifecycleNode
{
public:
  explicit SensorDriver(const rclcpp::NodeOptions & options = rclcpp::NodeOptions())
  : rclcpp_lifecycle::LifecycleNode("sensor_driver", options)
  {
    declare_parameter<std::string>("port", "/dev/ttyUSB0");
    declare_parameter<double>("rate_hz", 10.0);
  }

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    port_ = get_parameter("port").as_string();
    rate_hz_ = get_parameter("rate_hz").as_double();

    if (rate_hz_ <= 0.0) {
      RCLCPP_ERROR(get_logger(), "rate_hz must be positive");
      return CallbackReturn::FAILURE;           // stay Unconfigured
    }

    pub_ = create_publisher<std_msgs::msg::String>("reading", 10);
    timer_ = create_wall_timer(
      std::chrono::duration<double>(1.0 / rate_hz_),
      [this]() { on_timer(); });
    timer_->cancel();                            // created, but not running yet

    // Open device in a safe mode here; do not start streaming
    RCLCPP_INFO(get_logger(), "configured on %s", port_.c_str());
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State & state) override
  {
    // Activates lifecycle publishers owned by this node (base class behavior)
    LifecycleNode::on_activate(state);
    timer_->reset();
    RCLCPP_INFO(get_logger(), "activated");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State & state) override
  {
    timer_->cancel();
    LifecycleNode::on_deactivate(state);
    RCLCPP_INFO(get_logger(), "deactivated");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    timer_.reset();
    pub_.reset();
    RCLCPP_INFO(get_logger(), "cleaned up");
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_shutdown(const rclcpp_lifecycle::State & state) override
  {
    timer_.reset();
    pub_.reset();
    RCLCPP_INFO(get_logger(), "shutting down from state %s", state.label().c_str());
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_error(const rclcpp_lifecycle::State &) override
  {
    timer_.reset();
    pub_.reset();
    return CallbackReturn::SUCCESS;              // recover to Unconfigured
  }

private:
  void on_timer()
  {
    auto msg = std::make_unique<std_msgs::msg::String>();
    msg->data = "reading from " + port_;
    pub_->publish(std::move(msg));               // dropped while not Active
  }

  std::string port_;
  double rate_hz_{10.0};
  rclcpp_lifecycle::LifecyclePublisher<std_msgs::msg::String>::SharedPtr pub_;
  rclcpp::TimerBase::SharedPtr timer_;
};

int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto node = std::make_shared<SensorDriver>();
  rclcpp::spin(node->get_node_base_interface());
  rclcpp::shutdown();
  return 0;
}
```

Key implementation facts:

- `create_publisher` on a `LifecycleNode` returns a `LifecyclePublisher`. Calls to `publish()` are silently dropped (with a log message in some versions) unless the publisher is activated.
- The base-class `on_activate` and `on_deactivate` activate and deactivate the node's managed entities (lifecycle publishers). Call them when overriding. [Unverified] In some distributions the base class activates publishers automatically via transition hooks; calling the base implementation remains the documented safe pattern.
- Subscriptions, timers, and services are **not** gated by the lifecycle state. The node must gate them explicitly (for example, by ignoring callbacks while not active, or by cancelling timers).
- Spin with `node->get_node_base_interface()` because `LifecycleNode` is not an `rclcpp::Node`.

#### Build Configuration

```cmake
find_package(ament_cmake REQUIRED)
find_package(rclcpp REQUIRED)
find_package(rclcpp_lifecycle REQUIRED)
find_package(lifecycle_msgs REQUIRED)
find_package(std_msgs REQUIRED)

add_executable(sensor_driver src/sensor_driver.cpp)
ament_target_dependencies(sensor_driver
  rclcpp rclcpp_lifecycle lifecycle_msgs std_msgs)

install(TARGETS sensor_driver DESTINATION lib/${PROJECT_NAME})
```

```xml
<depend>rclcpp</depend>
<depend>rclcpp_lifecycle</depend>
<depend>lifecycle_msgs</depend>
<depend>std_msgs</depend>
```

[Unverified] Newer distributions favor `target_link_libraries` with imported targets over `ament_target_dependencies`.

### Implementing a Lifecycle Node (Python)

```python
import rclpy
from rclpy.lifecycle import Node, State, TransitionCallbackReturn
from std_msgs.msg import String


class SensorDriver(Node):
    def __init__(self):
        super().__init__('sensor_driver')
        self.declare_parameter('rate_hz', 10.0)
        self._pub = None
        self._timer = None

    def on_configure(self, state: State) -> TransitionCallbackReturn:
        rate = self.get_parameter('rate_hz').value
        if rate <= 0.0:
            self.get_logger().error('rate_hz must be positive')
            return TransitionCallbackReturn.FAILURE
        self._pub = self.create_lifecycle_publisher(String, 'reading', 10)
        self._timer = self.create_timer(1.0 / rate, self._on_timer)
        self._timer.cancel()
        self.get_logger().info('configured')
        return TransitionCallbackReturn.SUCCESS

    def on_activate(self, state: State) -> TransitionCallbackReturn:
        self._timer.reset()
        self.get_logger().info('activated')
        return super().on_activate(state)

    def on_deactivate(self, state: State) -> TransitionCallbackReturn:
        self._timer.cancel()
        self.get_logger().info('deactivated')
        return super().on_deactivate(state)

    def on_cleanup(self, state: State) -> TransitionCallbackReturn:
        self.destroy_timer(self._timer)
        self.destroy_publisher(self._pub)
        self._timer = self._pub = None
        return TransitionCallbackReturn.SUCCESS

    def on_shutdown(self, state: State) -> TransitionCallbackReturn:
        if self._timer:
            self.destroy_timer(self._timer)
        if self._pub:
            self.destroy_publisher(self._pub)
        return TransitionCallbackReturn.SUCCESS

    def _on_timer(self):
        self._pub.publish(String(data='reading'))


def main():
    rclpy.init()
    node = SensorDriver()
    rclpy.spin(node)
    rclpy.shutdown()
```

[Unverified] The `rclpy.lifecycle` module was added in later distributions than `rclcpp_lifecycle`; older distributions may lack it. Verify availability for your target distribution, and consult its documentation for exact method names.

### Controlling Lifecycle Nodes

#### Command Line

```bash
ros2 lifecycle nodes                        # list lifecycle-capable nodes
ros2 lifecycle list /sensor_driver          # transitions available now
ros2 lifecycle get /sensor_driver           # current state
ros2 lifecycle set /sensor_driver configure
ros2 lifecycle set /sensor_driver activate
ros2 lifecycle set /sensor_driver deactivate
ros2 lifecycle set /sensor_driver cleanup
ros2 lifecycle set /sensor_driver shutdown
ros2 topic echo /sensor_driver/transition_event
```

`ros2 lifecycle set` also accepts transition IDs (for example, `1` for configure). Requesting a transition not valid from the current state returns a failure.

#### Transition Identifiers

| Transition | ID |
| --- | --- |
| `configure` | 1 |
| `cleanup` | 2 |
| `activate` | 3 |
| `deactivate` | 4 |
| `unconfigured_shutdown` | 5 |
| `inactive_shutdown` | 6 |
| `active_shutdown` | 7 |

Use labels in scripts for readability; the IDs are defined in `lifecycle_msgs/msg/Transition`.

#### Programmatic Client (Python)

```python
import rclpy
from rclpy.node import Node
from lifecycle_msgs.srv import ChangeState, GetState
from lifecycle_msgs.msg import Transition


class LifecycleClient(Node):
    def __init__(self, target: str):
        super().__init__('lifecycle_client')
        self._change = self.create_client(ChangeState, f'{target}/change_state')
        self._get = self.create_client(GetState, f'{target}/get_state')

    def transition(self, transition_id: int) -> bool:
        if not self._change.wait_for_service(timeout_sec=5.0):
            return False
        req = ChangeState.Request()
        req.transition = Transition(id=transition_id)
        future = self._change.call_async(req)
        rclpy.spin_until_future_complete(self, future, timeout_sec=10.0)
        return future.result() is not None and future.result().success

    def state_label(self) -> str:
        self._get.wait_for_service(timeout_sec=5.0)
        future = self._get.call_async(GetState.Request())
        rclpy.spin_until_future_complete(self, future, timeout_sec=5.0)
        return future.result().current_state.label


def main():
    rclpy.init()
    client = LifecycleClient('/sensor_driver')
    assert client.transition(Transition.TRANSITION_CONFIGURE)
    assert client.transition(Transition.TRANSITION_ACTIVATE)
    print(client.state_label())        # "active"
    rclpy.shutdown()
```

#### Driving Transitions from Launch

```python
import launch
from launch import LaunchDescription
from launch.actions import EmitEvent, RegisterEventHandler, LogInfo
from launch.events import matches_action
from launch_ros.actions import LifecycleNode
from launch_ros.event_handlers import OnStateTransition
from launch_ros.events.lifecycle import ChangeState
from lifecycle_msgs.msg import Transition


def generate_launch_description():
    driver = LifecycleNode(
        package='my_pkg', executable='sensor_driver',
        name='sensor_driver', namespace='', output='screen')

    configure = EmitEvent(event=ChangeState(
        lifecycle_node_matcher=matches_action(driver),
        transition_id=Transition.TRANSITION_CONFIGURE))

    activate_after_configure = RegisterEventHandler(OnStateTransition(
        target_lifecycle_node=driver,
        start_state='configuring',
        goal_state='inactive',
        entities=[
            LogInfo(msg='driver configured; activating'),
            EmitEvent(event=ChangeState(
                lifecycle_node_matcher=matches_action(driver),
                transition_id=Transition.TRANSITION_ACTIVATE)),
        ]))

    return LaunchDescription([driver, activate_after_configure, configure])
```

Important points:

- Use `LifecycleNode` from `launch_ros.actions`, not `Node`, so launch can track lifecycle events.
- The `namespace` argument is required on `LifecycleNode` in some versions (pass `''` for the root namespace).
- The `configure` event should be emitted only after the process has started and the node's services are up. [Inference] Emitting it immediately in the `LaunchDescription` generally works because launch queues the event until the target action is ready, but race-related failures are a known symptom when lifecycle services are not yet available; confirm on your distribution.

### Orchestrating Multiple Nodes

```mermaid
flowchart TD
    A["Start all lifecycle nodes<br/>(all Unconfigured)"] --> B["Configure drivers"]
    B --> C{"All drivers<br/>Inactive?"}
    C -- No --> X["Abort: cleanup + shutdown,<br/>report failing node"]
    C -- Yes --> D["Configure perception and planning"]
    D --> E{"All Inactive?"}
    E -- No --> X
    E -- Yes --> F["Activate in dependency order:<br/>drivers, then perception, then planning, then control"]
    F --> G["System Active"]
    G --> H["On fault or stop: deactivate in reverse order"]
    H --> I["cleanup, then shutdown"]
```

**Ordering principles:**

- **Configure** in any order that satisfies resource dependencies; nothing should produce output yet.
- **Activate** from data sources toward consumers (sensors, then estimators, then planners, then controllers) so consumers never run on missing inputs.
- **Deactivate** in reverse order: stop actuators and controllers first.

#### Nav2 as a Real-World Example

Navigation2 uses lifecycle nodes for its servers (planner, controller, behavior, map server, AMCL, and others) and a `nav2_lifecycle_manager` node that configures and activates them in sequence, then monitors them via a bond connection and can bring the whole group down or restart it on failure. [Unverified] Exact manager parameters (for example, `autostart`, `node_names`, `bond_timeout`) vary by Nav2 release; consult the Nav2 documentation for your distribution.

```yaml
lifecycle_manager:
  ros__parameters:
    autostart: true
    node_names: ["map_server", "amcl", "planner_server", "controller_server"]
```

A minimal custom manager follows the same pattern: hold a list of node names, call `change_state` for each in order, verify the resulting state with `get_state`, and trigger a reverse-order teardown on any failure.

### Error Handling and Recovery

#### Error Flow

```mermaid
flowchart LR
    A["Any transition callback<br/>returns ERROR or throws"] --> B["ErrorProcessing state"]
    B --> C["on_error() called"]
    C -- "returns SUCCESS" --> D["Unconfigured<br/>(resources must be released)"]
    C -- "returns FAILURE or ERROR" --> E["Finalized"]
```

**Guidance:**

- Distinguish **`FAILURE`** (the request is rejected, node is still healthy, and stays in or returns to its previous state) from **`ERROR`** (something broke; go through `on_error`).
- Uncaught exceptions inside transition callbacks are treated as errors in the C++ implementation (which catches them and reports `ERROR`). [Unverified] Exception handling semantics differ in the Python implementation; catch exceptions explicitly and return a code.
- `on_error` should release all resources, because success sends the node to `Unconfigured` as if `cleanup` had run.
- Runtime faults while `Active` (for example, a disconnected sensor) are not automatically lifecycle errors. The node must detect them and either trigger its own transition (see below) or report through diagnostics so the manager can react.

#### Node-Initiated Transitions

A lifecycle node can request a transition on itself:

```cpp
// From within node code, e.g. upon detecting a hardware fault
this->deactivate();          // or configure(), activate(), cleanup(), shutdown()
```

The convenience methods `trigger_transition` and named methods (`configure()`, `activate()`, and so on) are available on `LifecycleNode`. Use them sparingly and avoid calling them from inside a transition callback.

### Parameters and Lifecycle

| Pattern | Explanation |
| --- | --- |
| Declare in constructor | Parameters exist from the start, so they can be set while `Unconfigured` or `Inactive` |
| Read in `on_configure` | The configuration snapshot is taken at a deterministic point |
| Reject or defer changes while `Active` | Use an on-set-parameters callback to refuse changes that require reconfiguration, or apply only safe runtime-tunable parameters |
| Re-read on re-configure | A `cleanup` followed by `configure` picks up new parameter values without restarting the process |

```cpp
add_on_set_parameters_callback(
  [this](const std::vector<rclcpp::Parameter> & params) {
    rcl_interfaces::msg::SetParametersResult r;
    r.successful = true;
    for (const auto & p : params) {
      if (p.get_name() == "port" &&
          get_current_state().id() == lifecycle_msgs::msg::State::PRIMARY_STATE_ACTIVE) {
        r.successful = false;
        r.reason = "port can only change while not active";
      }
    }
    return r;
  });
```

### Lifecycle and Composition

Lifecycle nodes can be composed into component containers. Registering a lifecycle component uses the same `RCLCPP_COMPONENTS_REGISTER_NODE` macro, and the node's lifecycle services are available under its name.

```cpp
#include "rclcpp_components/register_node_macro.hpp"
RCLCPP_COMPONENTS_REGISTER_NODE(SensorDriver)
```

```python
from launch_ros.actions import LoadComposableNodes, ComposableNodeContainer
from launch_ros.descriptions import ComposableNode
```

[Unverified] Container-level support for lifecycle components (for example, in launching or automatic lifecycle management) depends on the distribution. The Nav2 project provides a dedicated lifecycle-managed composition path; consult its documentation.

### Lifecycle vs Other Mechanisms

| Need | Lifecycle Node | Parameter Flag | Ordinary Node Startup |
| --- | --- | --- | --- |
| Deterministic bring-up ordering | Yes | Manual | No |
| Separate "configured" from "running" | Yes | Partial | No |
| Safe hardware handling (energize only on activate) | Yes | Manual | No |
| Re-configure without process restart | Yes (`cleanup` then `configure`) | Partial | No (restart) |
| Gate publishers automatically | Yes (lifecycle publishers) | No | No |
| Simplicity | Lower | High | Highest |
| External supervisor visibility | Yes (`get_state`, `transition_event`) | Via parameters | No |

Choose lifecycle nodes for hardware drivers, safety-relevant components, and any node whose startup order or failure handling matters. For simple, stateless data processors, an ordinary node is usually sufficient.

### Testing Lifecycle Nodes

#### Unit Test for Transitions (C++, GoogleTest)

```cpp
#include <gtest/gtest.h>
#include "lifecycle_msgs/msg/state.hpp"
#include "lifecycle_msgs/msg/transition.hpp"
#include "rclcpp/rclcpp.hpp"

class LifecycleTest : public ::testing::Test
{
protected:
  static void SetUpTestSuite() { rclcpp::init(0, nullptr); }
  static void TearDownTestSuite() { rclcpp::shutdown(); }
};

TEST_F(LifecycleTest, FullCycle)
{
  auto node = std::make_shared<SensorDriver>();
  using lifecycle_msgs::msg::State;

  EXPECT_EQ(node->get_current_state().id(), State::PRIMARY_STATE_UNCONFIGURED);
  EXPECT_EQ(node->configure().id(), State::PRIMARY_STATE_INACTIVE);
  EXPECT_EQ(node->activate().id(), State::PRIMARY_STATE_ACTIVE);
  EXPECT_EQ(node->deactivate().id(), State::PRIMARY_STATE_INACTIVE);
  EXPECT_EQ(node->cleanup().id(), State::PRIMARY_STATE_UNCONFIGURED);
  EXPECT_EQ(node->shutdown().id(), State::PRIMARY_STATE_FINALIZED);
}

TEST_F(LifecycleTest, InvalidParameterFailsConfigure)
{
  auto node = std::make_shared<SensorDriver>();
  node->set_parameter(rclcpp::Parameter("rate_hz", -1.0));
  EXPECT_EQ(node->configure().id(), lifecycle_msgs::msg::State::PRIMARY_STATE_UNCONFIGURED);
}
```

#### What to Test

| Case | Expected |
| --- | --- |
| Nominal cycle: configure, activate, deactivate, cleanup, shutdown | Each transition ends in the expected primary state |
| Re-activation after deactivate | Node resumes without re-configuring |
| Repeated configure/cleanup cycles | No leaked resources, no duplicate publishers |
| `FAILURE` in `on_configure` | Node stays `Unconfigured` |
| `ERROR` in `on_activate` | Node goes through `on_error` |
| Publishing while `Inactive` | No messages observed by subscribers |
| Shutdown from each primary state | Reaches `Finalized` cleanly |
| Invalid transition request | Service returns `success = false` |

#### Integration Test with `launch_testing`

Start the node through launch, drive transitions with `ros2 lifecycle set` or a service client, and assert on `transition_event` messages and on whether data arrives on the output topic only after activation.

### Common Pitfalls

| Pitfall | Cause | Remedy |
| --- | --- | --- |
| No data published after node start | Node is `Unconfigured` or `Inactive`; lifecycle publisher is gated | Configure and activate the node |
| Publisher drop warning ("lifecycle publisher is currently inactive") | `publish()` called while not active | Gate timers and callbacks on state, or only publish after activation |
| Subscription callbacks still run while `Inactive` | Subscriptions are not lifecycle-gated | Check state in the callback, or destroy and create subscriptions in activate/deactivate |
| `ros2 lifecycle nodes` shows nothing | Node was created with `rclcpp::Node` instead of `LifecycleNode`, or services are not yet available | Verify the base class and wait for discovery |
| Launch cannot transition the node | `Node` action used instead of `LifecycleNode`, or matcher does not match the action | Use `LifecycleNode` and `matches_action(node)` |
| Resources leak across cleanup/configure cycles | `on_cleanup` does not release everything created in `on_configure` | Mirror allocations with releases; test repeated cycles |
| Node stuck in `ErrorProcessing` or `Finalized` | `on_error` returns failure or throws | Make `on_error` robust and return `SUCCESS` when recovery is possible |
| Transition callback blocks for long | Heavy work (hardware handshake, model load) in callback | Bound the time, use timeouts, return `FAILURE` on timeout; manager should allow long service timeouts |
| Deadlock calling transitions synchronously | Manager calls `change_state` from the same single-threaded executor that must serve it | Use a separate node or executor thread, or async calls |
| Activate fails because inputs are missing | Consumers activated before producers | Order activation from sources to sinks |
| Node self-transitions inside a callback fail | Calling `deactivate()` or similar from within a transition callback | Trigger from a timer or other callback after the transition completes |

### Best Practices

**Key Points**

- Keep the constructor minimal; allocate in `on_configure`, energize in `on_activate`.
- Make every transition callback **idempotent and symmetric**: `on_cleanup` undoes `on_configure`, `on_deactivate` undoes `on_activate`.
- Always call the base-class `on_activate` and `on_deactivate` when overriding so managed entities are activated and deactivated.
- Return `FAILURE` for recoverable problems (bad parameter, device absent) and `ERROR` only for unexpected faults.
- Make `on_shutdown` safe from every state, and put hardware into a safe state there.
- Gate non-lifecycle entities (subscriptions, timers, services) yourself; they are not gated automatically.
- Use an explicit manager (launch event handlers or a dedicated lifecycle manager node) and define a documented activation order and a reverse deactivation order.
- Keep transition callbacks fast and bounded; set generous service timeouts on the manager for slow devices.
- Expose state through diagnostics and monitor `transition_event` for unexpected transitions.
- Test repeated configure/cleanup cycles to catch leaks, and test every shutdown path.
- Avoid encoding lifecycle semantics in ad hoc boolean parameters when a real lifecycle node fits the need.

### Conclusion

Lifecycle nodes add a standard, externally controllable state machine to ROS 2 nodes, separating resource allocation (`configure`) from active operation (`activate`) and providing well-defined teardown and error-recovery paths. Lifecycle publishers, transition callbacks, the `lifecycle_msgs` services, and launch integration give a supervisor everything needed to bring a system up deterministically, detect failures, and shut it down safely. The pattern is most valuable for hardware drivers, safety-relevant components, and multi-node stacks such as Nav2, where ordering and recoverability matter.

### Related Topics

- Nav2 lifecycle manager and bond-based monitoring
- Launch system event handlers: `OnStateTransition`, `ChangeState`, `EmitEvent`
- `ros2_control` controller manager and its own controller lifecycle states
- Component composition with lifecycle components
- Parameters and dynamic reconfiguration during configure and activate
- Diagnostics (`diagnostic_updater`) and watchdog patterns using QoS liveliness
- Executors, callback groups, and real-time considerations in transition callbacks
- Safety-critical bring-up and shutdown sequencing
- Behavior trees and system-level orchestration
- `rclpy.lifecycle` API details and distribution differences
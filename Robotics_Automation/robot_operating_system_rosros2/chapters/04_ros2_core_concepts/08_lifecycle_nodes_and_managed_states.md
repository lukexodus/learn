## Lifecycle Nodes and Managed States

### Overview

A Lifecycle Node (`LifecycleNode`) is a formalized state machine wrapping the standard ROS2 node, designed for components whose initialization, activation, and shutdown must happen in a controlled, observable, and often externally-coordinated order — hardware drivers, safety-critical control loops, and any component where "running" should be a deliberate, verifiable state rather than an implicit consequence of the process simply existing. This section covers the managed state machine's states and transitions, the transition callbacks a node implements, publisher/subscriber activation semantics specific to lifecycle nodes, and external management via the lifecycle service interface.

### The Managed State Machine

Lifecycle nodes follow a state machine standardized as part of ROS2's design (originating from the `ros2/design` lifecycle document), with four **primary states** and several **transition states** representing the process of moving between them.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured: on_create
    Unconfigured --> Configuring: configure()
    Configuring --> Inactive: on_configure success
    Configuring --> Unconfigured: on_configure failure
    Inactive --> Activating: activate()
    Activating --> Active: on_activate success
    Activating --> Inactive: on_activate failure
    Active --> Deactivating: deactivate()
    Deactivating --> Inactive: on_deactivate
    Inactive --> CleaningUp: cleanup()
    CleaningUp --> Unconfigured: on_cleanup
    Unconfigured --> ShuttingDown: shutdown()
    Inactive --> ShuttingDown: shutdown()
    Active --> ShuttingDown: shutdown()
    ShuttingDown --> Finalized: on_shutdown
    Finalized --> [*]
```

**Key Points**

- **Unconfigured**: the node exists (its constructor has run) but has not yet allocated resources or established hardware connections — the minimal, "just instantiated" state.
- **Inactive**: resources are configured (connections opened, memory allocated, parameters validated) but the node is not yet actively processing — publishers exist but are not yet "activated" (see below), so no data flows outward yet.
- **Active**: the node is fully operational — publishers are activated, timers fire, and the node performs its intended function.
- **Finalized**: a terminal state — the node has released all resources and cannot transition back to any other state; this is the end of the node's lifecycle, distinct from merely being Unconfigured again.
- Each primary-state transition passes through a corresponding transitional state (`Configuring`, `Activating`, `Deactivating`, `CleaningUp`, `ShuttingDown`) during which the node's corresponding `on_*` callback executes; the transition only completes (moving to the target primary state) if that callback returns success.

### Implementing Transition Callbacks

**Example — a lifecycle node with configure/activate/deactivate/cleanup callbacks (C++)**

```cpp
#include "rclcpp_lifecycle/lifecycle_node.hpp"

using CallbackReturn = rclcpp_lifecycle::node_interfaces::LifecycleNodeInterface::CallbackReturn;

class MotorControllerNode : public rclcpp_lifecycle::LifecycleNode
{
public:
  MotorControllerNode() : rclcpp_lifecycle::LifecycleNode("motor_controller") {}

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    RCLCPP_INFO(get_logger(), "Configuring: opening serial connection");
    if (!open_serial_connection()) {
      return CallbackReturn::FAILURE;
    }
    publisher_ = this->create_publisher<sensor_msgs::msg::JointState>("joint_states", 10);
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    RCLCPP_INFO(get_logger(), "Activating: enabling motor commands");
    publisher_->on_activate();  // lifecycle publishers require explicit activation
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    RCLCPP_INFO(get_logger(), "Deactivating: disabling motor commands");
    publisher_->on_deactivate();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_cleanup(const rclcpp_lifecycle::State &) override
  {
    close_serial_connection();
    publisher_.reset();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_shutdown(const rclcpp_lifecycle::State &) override
  {
    close_serial_connection();
    return CallbackReturn::SUCCESS;
  }

private:
  std::shared_ptr<rclcpp_lifecycle::LifecyclePublisher<sensor_msgs::msg::JointState>> publisher_;
  bool open_serial_connection() { /* ... */ return true; }
  void close_serial_connection() { /* ... */ }
};
```

**Key Points**

- Returning `CallbackReturn::FAILURE` from a transition callback causes the state machine to return to the state it was transitioning *from* (e.g., a failed `on_configure` returns to `Unconfigured`, not to some broken intermediate state), giving the managing entity a clean, well-defined outcome to react to (retry, alert an operator, etc.) rather than leaving the node in an ambiguous condition.
- `CallbackReturn::ERROR` is a distinct return value from `FAILURE`, signaling an unexpected/unhandled error condition rather than an anticipated failure case; [Unverified] the precise default handling difference between `FAILURE` and `ERROR` (which state each leads to, and whether `on_error` is invoked) is worth confirming against the specific `rclcpp_lifecycle` version in use, since this has been an area of incremental refinement.

### Lifecycle Publishers

**Key Points**

- A `LifecyclePublisher` (created via a lifecycle node's `create_publisher`) does not actually publish messages while the node is outside the `Active` state, even if `publish()` is called — messages are silently discarded rather than sent, unless `on_activate()` has been called on the publisher itself.
- This is a deliberate safety property: a motor controller node in `Configuring` or `Inactive` state might have code paths that call `publish()` prematurely (e.g., during initialization testing), and the Lifecycle Publisher's activation gating prevents such calls from producing real outward effects before the node is officially `Active`.
- Calling `publisher_->on_activate()` / `publisher_->on_deactivate()` explicitly within the corresponding `on_activate`/`on_deactivate` node callbacks (as shown above) is the standard pattern — the node's own state transition and its publishers' activation state are related but not automatically synchronized without this explicit call.

### External Lifecycle Management

Lifecycle nodes expose their state machine through standard services, allowing an external manager (a launch file, a supervisory node, or manual CLI commands) to drive transitions.

**Example — CLI-based lifecycle management**

```bash
ros2 lifecycle list /motor_controller           # available transitions from current state
ros2 lifecycle get /motor_controller             # current state
ros2 lifecycle set /motor_controller configure   # trigger a transition
ros2 lifecycle set /motor_controller activate
```

**Example — programmatic management from a supervisory node (C++)**

```cpp
auto client = node->create_client<lifecycle_msgs::srv::ChangeState>(
  "/motor_controller/change_state");

auto request = std::make_shared<lifecycle_msgs::srv::ChangeState::Request>();
request->transition.id = lifecycle_msgs::msg::Transition::TRANSITION_CONFIGURE;

auto future = client->async_send_request(request);
```

**Key Points**

- The `lifecycle_msgs/srv/ChangeState` and `lifecycle_msgs/srv/GetState` services are automatically exposed by every lifecycle node under a predictable naming convention (`<node_name>/change_state`, `<node_name>/get_state`), making any lifecycle node's state externally observable and controllable using the same uniform interface regardless of what the node itself does.
- A dedicated **lifecycle manager** node — coordinating the configure/activate sequence across multiple lifecycle nodes in a defined order (e.g., ensuring a sensor driver is `Active` before a perception node that depends on its data attempts to activate) — is a common architectural pattern in larger systems, exemplified by Nav2's own lifecycle manager, which sequences activation of its constituent servers (planner, controller, recovery) according to configured dependencies.

### `on_error` and Error Recovery

**Key Points**

- An optional `on_error` callback can be implemented to handle the `ErrorProcessing` transition state, which is entered if any other transition callback returns `CallbackReturn::ERROR` — this gives the node a chance to attempt cleanup or recovery logic specific to unexpected failures, distinct from the "expected failure, return to prior state" handling of `CallbackReturn::FAILURE`.
- If `on_error` is not overridden, [Inference] a default implementation typically transitions the node toward `Finalized` (a safe, terminal, fully-cleaned-up state), following the general principle that an unhandled unexpected error should not leave a robotics component in an ambiguous, possibly-unsafe intermediate state.

### When Lifecycle Nodes Are (and Aren't) Appropriate

**Key Points**

- Lifecycle nodes add meaningful boilerplate and coordination complexity relative to a standard node; [Inference] they are most clearly justified for components where the *order* and *observability* of bring-up/teardown genuinely matters operationally — hardware drivers requiring careful connection sequencing, safety-critical actuators that must not activate before dependencies are verified ready, or any node a supervisory system needs to explicitly coordinate as part of a larger startup sequence.
- A simple, stateless utility node (a coordinate-frame broadcaster with no hardware dependencies, for instance) gains little from the lifecycle pattern and is more commonly implemented as a standard node, reserving Lifecycle Nodes for cases where the added structure reflects a genuine operational need rather than being applied reflexively to every node in a system.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Lifecycle publisher's `publish()` calls appear to do nothing | Node/publisher not yet in `Active` state — `on_activate()` never called on the publisher | Verify the node has transitioned to `Active` and that `publisher_->on_activate()` was called in `on_activate()` |
| Node stuck unable to reach `Active` | `on_configure` or `on_activate` callback returning `FAILURE` due to an unmet precondition (hardware not connected, invalid parameter) | Check callback return values and logs; ensure prerequisite resources are available before triggering the transition |
| Downstream node processes garbage/stale data right after startup | Downstream node activated before its upstream dependency reached `Active`, with no coordinated sequencing | Introduce a lifecycle manager to explicitly sequence activation order across dependent nodes |
| `ros2 lifecycle set` command hangs or times out | Transition callback blocking indefinitely (e.g., a hardware connection attempt with no timeout) | Ensure transition callbacks have bounded, reasonable execution time; add timeouts to blocking I/O within them |
| Unexpected behavior after an error, node left in an ambiguous state | No `on_error` implemented, or its default/implemented behavior not accounted for by the external state-management logic | Implement `on_error` explicitly if the default `Finalized`-bound behavior isn't appropriate, and reflect this in supervisory logic |

**Next Steps**

- **Nav2's Lifecycle Manager: Coordinated Multi-Node Bring-Up**
- **Design Patterns in Robotics Software: The State Pattern Revisited**
- **Executors and Callback Groups: Lifecycle Node Threading Considerations**
- **Bond-Based Liveliness Monitoring for Managed Nodes**
- **Writing a Custom Lifecycle Manager for Application-Specific Sequencing**
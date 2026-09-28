## Design Patterns in Robotics Software


### Overview

Robotics software recurringly faces the same structural problems — managing state transitions in unreliable hardware, decoupling sensor producers from consumers, coordinating asynchronous long-running tasks, and composing behaviors hierarchically. Classic software design patterns map onto these problems in recognizable ways within ROS2, and several patterns are directly embedded into ROS2's own APIs (the publish/subscribe pattern *is* the Observer pattern; Lifecycle Nodes *are* the State pattern). This section covers the patterns most relevant to robotics architecture: Observer (pub/sub), State (lifecycle management), Strategy (interchangeable algorithms), Command (action/task queuing), and Behavior Trees (hierarchical task composition).

### Observer Pattern — ROS2's Publish/Subscribe Model

The Observer pattern defines a one-to-many dependency where multiple observers are notified automatically when a subject's state changes, without the subject needing direct knowledge of its observers.

**Key Points**

- ROS2's topic-based publish/subscribe communication *is* a distributed, decoupled implementation of the Observer pattern: a publisher (subject) has no knowledge of how many subscribers (observers) exist or what they do with published data, and subscribers register interest without the publisher's involvement.
- This decoupling is architecturally valuable in robotics because sensor producers (a camera driver node) and consumers (a perception node, a logging node, a visualization tool) can be added or removed independently without modifying the publisher, since the publisher's only contract is the message type and topic name.

**Example — the pattern made explicit outside ROS2 (illustrative)**

```python
class Subject:
    def __init__(self):
        self._observers = []

    def attach(self, observer):
        self._observers.append(observer)

    def notify(self, data):
        for observer in self._observers:
            observer.update(data)
```

ROS2's DDS middleware performs the equivalent of `attach`/`notify` transparently via topic discovery and message delivery, so application code never implements this bookkeeping manually — it is the reason pub/sub is often described as "Observer as infrastructure" rather than "Observer as a coding pattern" in ROS2 contexts.

### State Pattern — Lifecycle Nodes

The State pattern encapsulates state-dependent behavior in distinct state objects, with an object's behavior changing as its internal state changes, avoiding sprawling conditional logic.

**Key Points**

- ROS2's Lifecycle Node (`rclcpp_lifecycle` / `rclpy` lifecycle support) formalizes this pattern with a managed state machine: `Unconfigured → Inactive → Active → Finalized`, with `configuring`, `activating`, `deactivating`, `cleaningup`, and `shuttingdown` transitions between them.
- This matters in robotics specifically because hardware bring-up is inherently stateful and order-dependent: a motor controller node should not begin publishing joint states before its serial connection is configured, and should stop actuating (transition to Inactive) cleanly on an e-stop signal rather than being killed mid-operation.

**Example — a lifecycle node's transition callbacks**

```cpp
class MotorControllerNode : public rclcpp_lifecycle::LifecycleNode
{
public:
  MotorControllerNode() : rclcpp_lifecycle::LifecycleNode("motor_controller") {}

  CallbackReturn on_configure(const rclcpp_lifecycle::State &) override
  {
    // Open serial connection, validate hardware presence
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_activate(const rclcpp_lifecycle::State &) override
  {
    // Begin publishing, enable actuator commands
    publisher_->on_activate();
    return CallbackReturn::SUCCESS;
  }

  CallbackReturn on_deactivate(const rclcpp_lifecycle::State &) override
  {
    // Stop actuator commands safely
    publisher_->on_deactivate();
    return CallbackReturn::SUCCESS;
  }
};
```

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure
    Inactive --> Active: activate
    Active --> Inactive: deactivate
    Inactive --> Unconfigured: cleanup
    Inactive --> Finalized: shutdown
    Active --> Finalized: shutdown
    Unconfigured --> Finalized: shutdown
    Finalized --> [*]
```

### Strategy Pattern — Interchangeable Algorithms

The Strategy pattern defines a family of interchangeable algorithms behind a common interface, letting the algorithm used vary independently of the code that uses it.

**Key Points**

- Navigation2's pluginlib-based architecture is a direct application of this pattern: the same navigation server can load different **planner plugins** (e.g., NavFn, Smac Planner) or **controller plugins** (e.g., DWB, Regulated Pure Pursuit) interchangeably, since each conforms to a common abstract interface (`nav2_core::GlobalPlanner`, `nav2_core::Controller`) that the server calls polymorphically without knowing the concrete implementation.
- This is what allows a robot's navigation stack to be reconfigured for a different environment (e.g., swapping a global planner for one better suited to narrow corridors) via YAML parameter configuration alone, without recompiling or modifying the navigation server's own code.

**Example — the abstract interface a strategy conforms to (conceptual)**

```cpp
class GlobalPlanner
{
public:
  virtual nav_msgs::msg::Path createPlan(
    const geometry_msgs::msg::PoseStamped & start,
    const geometry_msgs::msg::PoseStamped & goal) = 0;
  virtual ~GlobalPlanner() = default;
};

class NavFnPlanner : public GlobalPlanner
{
public:
  nav_msgs::msg::Path createPlan(...) override { /* NavFn-specific algorithm */ }
};

class SmacPlanner : public GlobalPlanner
{
public:
  nav_msgs::msg::Path createPlan(...) override { /* Smac-specific algorithm */ }
};
```

### Command Pattern — Actions as Encapsulated Requests

The Command pattern encapsulates a request as an object, allowing it to be queued, logged, cancelled, or executed asynchronously, decoupling the invoker from the receiver.

**Key Points**

- ROS2 Actions are a structural embodiment of this pattern for long-running, cancellable, progress-reporting tasks: a goal request is encapsulated as a message (analogous to a Command object), can be accepted or rejected, executes asynchronously, reports incremental feedback, and can be explicitly cancelled — none of which a simple service call (request/response only) supports.
- This distinguishes Actions from Services architecturally: a Service is appropriate for a quick, atomic request-response (e.g., "convert these coordinates"), while an Action suits any operation with meaningful duration and an interruptible in-progress state (e.g., "navigate to this pose," "execute this arm trajectory").

**Example — action goal/feedback/result structure (conceptual `.action` file)**

```plaintext
# Goal
geometry_msgs/PoseStamped target_pose
---
# Result
bool success
---
# Feedback
float32 percent_complete
```

### Behavior Trees — Hierarchical Task Composition

Behavior Trees generalize and largely supersede Finite State Machines for robot task orchestration, structuring behavior as a tree of composable nodes (Sequence, Selector/Fallback, Decorator, Action, Condition) evaluated top-down on each "tick."

**Key Points**

- Navigation2 uses BehaviorTree.CPP as its core task-orchestration engine (the `bt_navigator` component), replacing what earlier ROS1-era navigation stacks implemented as more rigid state machines.
- The primary architectural advantage over a hand-rolled state machine is compositional reuse: a "recovery" subtree (e.g., "clear costmap, then rotate in place, then retry") can be defined once and referenced from multiple parent behaviors, whereas an equivalent state machine typically requires duplicating transition logic across every state that might need the same recovery.
- [Inference] Behavior Trees also scale better than state machines as complexity grows, since a state machine's transition count grows combinatorially with its state count (each state potentially transitioning to many others), while a behavior tree's structure remains a shallow, readable hierarchy even as more behaviors are added as siblings or children.

**Example — a simplified recovery behavior tree (conceptual)**

```mermaid
flowchart TD
    A[Selector: NavigateWithRecovery] --> B[Sequence: NavigateToGoal]
    A --> C[Sequence: RecoveryActions]
    B --> D[ComputePathToPose]
    B --> E[FollowPath]
    C --> F[ClearCostmap]
    C --> G[Spin in place]
    C --> H[Wait]
```

A Selector node tries its children in order until one succeeds; if `NavigateToGoal` fails (e.g., the robot gets stuck), control falls through to `RecoveryActions`, and after recovery, control typically loops back to retry navigation.

### Singleton Pattern — Caution in ROS2 Contexts

The Singleton pattern restricts a class to a single instance, globally accessible.

**Key Points**

- [Inference] Singletons are used more cautiously in ROS2 architectures than in general software design, since ROS2's own execution model already provides a natural single-instance-per-resource guarantee through node ownership and topic naming — introducing an additional application-level singleton on top can create hidden global state that complicates testing (a test cannot easily instantiate two independent instances of a component under test) and multi-robot deployment (a hardcoded singleton may implicitly assume only one robot's worth of state exists in the process).
- Where genuinely global, cross-cutting state is needed (e.g., a shared parameter cache), ROS2's own Parameter Server-like mechanism or a dedicated node exposing services/topics is generally preferred over an in-process singleton, since it makes the shared state visible and introspectable via standard ROS2 tools (`ros2 param`, `ros2 topic echo`) rather than hidden inside application code.

### Pattern Applicability Summary

| Pattern | ROS2 Manifestation | Best Suited For |
| --- | --- | --- |
| Observer | Topics (publish/subscribe) | Decoupled, many-consumer data distribution |
| State | Lifecycle Nodes | Stateful hardware bring-up/teardown, safety-critical mode transitions |
| Strategy | `pluginlib`-loaded planners/controllers | Swappable algorithms selected via configuration, not recompilation |
| Command | Actions | Long-running, cancellable, progress-reporting tasks |
| Composite/Tree | Behavior Trees (BehaviorTree.CPP) | Hierarchical, reusable task orchestration and recovery logic |
| Singleton | Generally avoided; replaced by dedicated nodes/parameters | Rarely the right default in multi-robot or testable architectures |

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Using a Service for a task that can take minutes and needs cancellation | Command-pattern need (cancellable, long-running) misfit to Service's request/response model | Refactor as an Action, which natively supports goals, feedback, and cancellation |
| Hardware node crashes or misbehaves when commands arrive before it's ready | No explicit state machine gating command acceptance | Adopt a Lifecycle Node so commands are only processed once `Active` |
| State machine for task logic becomes an unmaintainable tangle of transitions | Combinatorial growth of ad-hoc FSM transitions as behaviors are added | Refactor into a Behavior Tree, extracting reusable subtrees (e.g., recovery behaviors) |
| Swapping an algorithm requires recompiling and redeploying | Algorithm hardcoded rather than accessed through an abstract interface | Refactor to a Strategy-pattern interface loaded via `pluginlib`, selected by parameter |
| Hidden coupling between unrelated nodes via shared global state | Application-level singleton used for cross-cutting state | Expose the state via a dedicated node's topics/services/parameters instead |

**Next Steps**

- **BehaviorTree.CPP: Node Types, Blackboards, and XML Definition**
- **`pluginlib` Deep Dive: Writing and Registering Custom Plugins**
- **Lifecycle Node Managed Transitions and Bond-Based Supervision**
- **Actions vs Services vs Topics: Architectural Decision Criteria**
- **Nav2 Behavior Tree Customization for Application-Specific Recovery**
## Behavior Trees Beyond Navigation


### Overview

Behavior trees (BTs) are a hierarchical, modular decision-making formalism widely known in ROS 2 through Nav2's use of `BehaviorTree.CPP` to orchestrate navigation logic. Their utility extends well beyond navigation: BTs are equally applicable to task-level mission planning, manipulation sequencing, multi-robot coordination, and general autonomy logic wherever a system needs to compose reactive, modular, and interruptible behaviors. This item covers applying behavior trees outside the navigation context, using the same underlying `BehaviorTree.CPP` library and concepts Nav2 builds on, but for arbitrary robotic task logic.

### Why Behavior Trees Generalize Well

- **Modularity**: Individual behaviors (nodes) are self-contained and reusable across different trees and different robots, in contrast to monolithic state machines where transitions are often hardcoded to specific application logic.
- **Reactivity**: BTs re-evaluate conditions on every tick, naturally supporting reactive behavior (e.g., aborting a task if a precondition becomes false) without the explicit transition-wiring state machines require.
- **Composability**: Complex behavior emerges from composing simple control-flow nodes (sequences, fallbacks, decorators) around leaf action/condition nodes, making large behaviors easier to reason about incrementally than a flat state machine's transition table.
- **Interruptibility**: BTs support pausing, halting, and resuming subtrees more naturally than typical state machine implementations, which is valuable for tasks requiring safety interrupts or dynamic replanning.

### Core Behavior Tree Concepts (Recap)

```mermaid
flowchart TD
    A[Root] --> B[Sequence]
    B --> C[Condition: Object Detected?]
    B --> D[Action: Approach Object]
    B --> E[Action: Grasp Object]
    A -.fallback if sequence fails.-> F[Fallback]
    F --> G[Action: Search for Object]
    F --> H[Action: Report Failure]
```

- **Sequence**: Executes children in order; fails/stops if any child fails, succeeds only if all children succeed.
- **Fallback (Selector)**: Executes children in order; succeeds as soon as one child succeeds, otherwise tries the next.
- **Decorator**: Modifies a single child's behavior (e.g., `Inverter`, `RetryUntilSuccessful`, `Timeout`).
- **Action node**: A leaf node performing actual work, returning `SUCCESS`, `FAILURE`, or `RUNNING` (for asynchronous, multi-tick operations).
- **Condition node**: A leaf node checking a state predicate without side effects, typically returning `SUCCESS` or `FAILURE` immediately.

These primitives are library-level concepts from `BehaviorTree.CPP` itself, not Nav2-specific — Nav2 is simply one consumer of the library, using it for navigation-flavored action/condition nodes.

### Applying BTs to Manipulation Task Sequencing

A pick-and-place task, structurally unrelated to navigation, maps naturally onto the same BT primitives:

```xml
<root main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <Action ID="MoveToPreGrasp" target="{grasp_pose}"/>
      <Action ID="OpenGripper"/>
      <Action ID="ApproachObject"/>
      <Condition ID="ObjectInGripperRange"/>
      <Action ID="CloseGripper"/>
      <Condition ID="GraspSuccessful"/>
      <Action ID="MoveToPlacePose" target="{place_pose}"/>
      <Action ID="OpenGripper"/>
    </Sequence>
  </BehaviorTree>
</root>
```

Custom action nodes wrap MoveIt 2 motion planning calls, gripper control services, or perception checks, following the same `BT::ActionNodeBase`/`BT::ConditionNode` subclassing pattern used for custom Nav2 BT nodes:

```cpp
class CloseGripper : public BT::StatefulActionNode
{
public:
  CloseGripper(const std::string & name, const BT::NodeConfiguration & config)
  : BT::StatefulActionNode(name, config) {}

  static BT::PortsList providedPorts() { return {}; }

  BT::NodeStatus onStart() override
  {
    gripper_client_->sendGoal(close_gripper_goal_);
    return BT::NodeStatus::RUNNING;
  }

  BT::NodeStatus onRunning() override
  {
    if (gripper_client_->isDone()) {
      return gripper_client_->getResult()->success
        ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
    }
    return BT::NodeStatus::RUNNING;
  }

  void onHalted() override { gripper_client_->cancelGoal(); }

private:
  std::shared_ptr<GripperActionClient> gripper_client_;
};
```

`StatefulActionNode` is the appropriate base for actions wrapping asynchronous operations (action clients, long-running service calls), correctly modeling the `RUNNING` state across multiple ticks rather than blocking within a single `tick()` call.

### Applying BTs to Mission-Level Task Planning

Beyond individual manipulation or navigation actions, BTs can orchestrate entire mission logic — sequencing multiple sub-behaviors, handling failure recovery, and coordinating between subsystems:

```mermaid
flowchart TD
    A[Mission Root] --> B[Fallback: Overall Mission]
    B --> C[Sequence: Normal Mission Flow]
    C --> D[Navigate to Station A]
    C --> E[Perform Inspection Task]
    C --> F[Navigate to Station B]
    C --> G[Perform Delivery Task]
    B --> H[Fallback: Failure Recovery]
    H --> I[Retry Current Subtask]
    H --> J[Return to Base]
    H --> K[Alert Operator]
```

At this level, individual subtrees (e.g., a "Navigate to Station" subtree, itself composed of Nav2-style action/condition nodes) are composed into a larger mission structure, with fallback branches handling failure recovery at the mission level rather than only within individual navigation or manipulation actions.

### Multi-Robot Coordination with Behavior Trees

BTs can also express coordination logic across multiple robots, using blackboard variables or external communication (ROS 2 topics/services/actions) as the mechanism connecting tree instances running on different robots or in a central coordinator:

- **Shared blackboard patterns**: A central coordination node's BT ticks subtrees representing per-robot task assignment, using a shared blackboard to track which robot is assigned which task.
- **Distributed BT instances**: Each robot runs its own BT instance for local task execution, receiving high-level goals (via ROS 2 actions or topics) from a central mission-level BT or planner, decoupling local reactive behavior from global mission coordination.

[Inference: multi-robot BT coordination patterns are less standardized across the ROS 2 ecosystem than single-robot BT usage (e.g., Nav2's conventions); teams often build bespoke coordination layers on top of `BehaviorTree.CPP` rather than following one dominant established pattern.]

### Groot2 for Visual Design and Monitoring

Groot2 (the BT visual editor/monitor tool associated with `BehaviorTree.CPP`) is equally applicable outside navigation — any BT built with the library can be visually designed and, more importantly, monitored live during execution, showing which nodes are currently `RUNNING`, `SUCCESS`, or `FAILURE` in real time. This is particularly valuable for debugging complex, multi-stage mission or manipulation trees where console log output alone makes it difficult to trace which branch of the tree is currently active.

### Blackboard Usage for Data Flow

The BT blackboard — a shared key-value data store accessible across nodes in a tree — is the standard mechanism for passing data between nodes (a detected object's pose from a perception node to a subsequent grasp-planning node, for example) without requiring nodes to communicate through additional out-of-band ROS 2 topics:

```xml
<Sequence>
  <Action ID="DetectObject" detected_pose="{object_pose}"/>
  <Action ID="PlanGrasp" object_pose="{object_pose}" grasp_pose="{grasp_pose}"/>
  <Action ID="MoveToPreGrasp" target="{grasp_pose}"/>
</Sequence>
```

Ports declared with `{}` syntax read from or write to the blackboard, forming the primary data-flow mechanism through an otherwise control-flow-oriented tree structure.

### Design Patterns for Non-Navigation BTs

- **Retry decorators for unreliable actions**: Wrapping perception or grasp actions with `RetryUntilSuccessful` decorators handles transient failures (a missed grasp attempt, a temporarily occluded object) without requiring explicit retry logic inside each action node.
- **Timeout decorators for bounded operations**: Wrapping actions with `Timeout` decorators ensures a hung or unexpectedly slow subsystem call doesn't stall the entire tree indefinitely.
- **Parallel nodes for concurrent monitoring**: A `Parallel` control node can run a safety-monitoring condition alongside a primary task action, aborting the primary action if the monitored condition fails — a common pattern for concurrent safety checking during manipulation or mobile tasks alike.

### Common Pitfalls

- Treating BT action nodes as always synchronous (blocking within `tick()`), which stalls the entire tree's tick cycle; long-running operations should use `StatefulActionNode` or equivalent async patterns to correctly represent `RUNNING` state across ticks.
- Overusing the blackboard as a global variable store rather than a scoped data-flow mechanism between related nodes, making trees harder to reason about and reuse across different mission contexts.
- Designing overly deep or overly flat tree structures without decomposing into well-named, reusable subtrees, reducing readability and making Groot2-based visual debugging less effective.
- Assuming Nav2-specific BT plugin conventions (its specific node library, its particular blackboard variable naming) generalize automatically to other domains, rather than designing an appropriately scoped node library for the new application's actual needs.
- Neglecting failure-path design (fallback branches, recovery behaviors) at the mission level, resulting in trees that handle the happy path well but fail ungracefully when individual subtasks fail.

**Related Topics**

- Extending Nav2 With Custom Plugins
- `BehaviorTree.CPP` Library Fundamentals
- Extending MoveIt 2 With Custom Planners
- Groot2 Visual Editor and Monitoring
- Multi-Robot Task Coordination Architectures
- State Machines versus Behavior Trees
- ROS2 Actions and rclcpp_action/rclpy.action
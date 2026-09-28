## Behavior Trees for Navigation Logic

### Overview

Behavior trees are the orchestration mechanism Nav2 uses to sequence, condition, and retry the independent servers covered under the Nav2 architecture overview — the `bt_navigator` executes a behavior tree that determines *when* to call `ComputePathToPose`, `FollowPath`, recovery behaviors, and other actions, without itself implementing any navigation algorithm. This section covers behavior tree structure, the standard node types used in navigation trees, and how to read and author custom trees for non-default navigation logic.

### Behavior Trees vs. State Machines

A behavior tree is a hierarchical program-flow control structure, similar to a state machine but hierarchical in nature rather than flat — control flow is expressed as a tree of composable nodes rather than an explicit graph of named states and transitions.

```mermaid
flowchart TD
    Root[Root] --> Seq[Sequence Node]
    Seq --> A[Action: ComputePathToPose]
    Seq --> B[Action: FollowPath]
    Seq --> C[Recovery Fallback]
    C --> D[Action: Spin]
    C --> E[Action: Wait]
```

**Key Points**

- `[Inference]` The hierarchical composition of behavior trees generally makes complex conditional and retry logic easier to express and reason about than an equivalent flat state machine, since sub-trees can be composed, reused, and nested without the state-explosion problem that can arise when a state machine must enumerate every combination of conditions as distinct named states.
- Because tree structure is data (XML), not compiled code, modifying a robot's overall navigation strategy is a configuration change rather than a software rebuild — this is the same architectural benefit noted under the Nav2 architecture overview, and is the primary reason Nav2 chose this approach over a hardcoded control-flow implementation.

### Core Node Types

| Node Type | Behavior |
| --- | --- |
| **Action** | A leaf node performing actual work — typically a ROS2 action call into a server (e.g., `ComputePathToPose`, `FollowPath`, `Spin`) — returning `SUCCESS`, `FAILURE`, or `RUNNING` |
| **Condition** | A leaf node checking a boolean fact (e.g., "is the goal updated?", "is the path valid?") without side effects, returning `SUCCESS` or `FAILURE` |
| **Sequence** | Executes children in order; fails immediately if any child fails; succeeds only if all children succeed |
| **Fallback (Selector)** | Executes children in order; succeeds immediately if any child succeeds; fails only if all children fail |
| **Decorator** | Wraps a single child, modifying its behavior (e.g., `RateController` limits how often the child executes; `Inverter` flips SUCCESS/FAILURE) |

```mermaid
flowchart TD
    subgraph Sequence["Sequence: all must succeed"]
        S1[Child A] --> S2[Child B] --> S3[Child C]
    end
    subgraph Fallback["Fallback: first success wins"]
        F1[Child A] -.fails.-> F2[Child B] -.succeeds.-> Done1[SUCCESS]
    end
```

**Key Points**

- A `Sequence` node models "do all of these steps, abandoning the whole sequence if any one fails" (e.g., compute a path, then follow it — if either step fails, the sequence as a whole fails), while a `Fallback` models "try these alternatives in order until one works" (e.g., try following the planned path; if that fails, try a recovery behavior instead) — recognizing which composition a given piece of tree XML represents is the first step to reading any Nav2 behavior tree correctly.
- Distinguishing `Action` from `Condition` matters for understanding side effects: a `Condition` node is expected to be safely re-evaluated repeatedly with no state change (checking a fact), while an `Action` node performs real work (calling a server, potentially taking significant time) and should not be assumed cheap to re-invoke.

### Representative Nav2 Behavior Tree

```xml
<root main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
        </RateController>
        <FollowPath path="{path}" controller_id="FollowPath"/>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin>
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5"/>
          <BackUp backup_dist="0.15" backup_speed="0.025"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

**Key Points**

- `RateController hz="1.0"` wrapping `ComputePathToPose` implements periodic global replanning — the global plan is recomputed once per second rather than only once at the start of navigation, allowing the robot to adapt its route if the `global_costmap` changes significantly during execution, following exactly the periodic-replanning pattern noted under the Nav2 architecture overview.
- `RecoveryNode number_of_retries="6"` bounds how many times the entire navigate-and-recover cycle will retry before the whole tree reports failure back to whatever invoked it — an unbounded or excessively high retry count risks a robot cycling through recovery attempts indefinitely in a genuinely unrecoverable situation, so this value represents a deliberate tradeoff between persistence and appropriately surfacing failure to a higher-level system or operator.
- `RoundRobin` cycling through `Spin`, `Wait`, and `BackUp` avoids repeatedly attempting the exact same recovery action if it already failed on a previous cycle — a robot stuck against an obstacle that a `Spin` doesn't resolve automatically escalates to trying a different recovery strategy on the next retry rather than repeating the same ineffective action.

### `PipelineSequence` vs. `Sequence`

Standard Nav2 trees commonly use `PipelineSequence` rather than a plain `Sequence` for the plan-then-follow pattern specifically because a plain `Sequence` would block on `ComputePathToPose` completing fully before `FollowPath` could ever begin, and would restart `FollowPath` from scratch on each replanning tick; `PipelineSequence` instead allows later children to continue running (`FollowPath` continuing to execute) while earlier children (the periodic replanning `ComputePathToPose`) re-trigger on their own schedule, ticking downstream children with fresh input rather than fully restarting them.

**Key Points**

- This distinction is a common source of confusion when authoring custom trees — using a plain `Sequence` where `PipelineSequence` is needed for a periodic-replanning pattern produces a tree that either fails to follow the path smoothly or fails to replan at all, depending on the specific misconfiguration, rather than an obviously broken tree.

### Blackboard: Passing Data Between Nodes

Behavior tree nodes communicate via a shared **blackboard** — a key-value data store referenced with `{curly_brace}` syntax in the XML — allowing, for example, the `path` computed by `ComputePathToPose` to be passed directly to `FollowPath` without either node needing direct knowledge of the other's implementation:

```xml
<ComputePathToPose goal="{goal}" path="{path}"/>
<FollowPath path="{path}"/>
```

**Key Points**

- The blackboard is the mechanism that keeps individual BT nodes decoupled and independently reusable — a node reads and writes named blackboard entries rather than being wired directly to specific other nodes, which is what allows the same `ComputePathToPose` node type to be reused across many different tree structures without modification.

### Authoring Custom Behavior Trees

Custom trees are appropriate when a robot's task genuinely requires different navigation logic than the default point-to-point pattern — for example, a tree implementing object-following behavior, a tree with a different recovery escalation order for a specific deployment environment, or a tree incorporating custom condition nodes checking application-specific state (e.g., "is the elevator door open?").

```mermaid
flowchart TD
    A[Identify: does default tree's<br/>logic genuinely not fit the task?] --> B{Yes}
    A --> C{No - use default tree}
    B --> D[Identify which nodes need<br/>custom Action/Condition implementations]
    D --> E[Implement custom BT nodes<br/>as C++ plugins via nav2_behavior_tree]
    E --> F[Compose new tree XML<br/>using standard + custom nodes]
    F --> G[Load via bt_navigator's<br/>default_nav_to_pose_bt_xml parameter]
```

**Key Points**

- Custom Action and Condition node types are implemented as C++ plugins following `nav2_behavior_tree`'s node interface, then registered so BehaviorTree.CPP's XML parser can reference them by name — this mirrors the same `nav2_core` plugin extension pattern used for custom planners and controllers, keeping the extension mechanism consistent across Nav2's different pluggable subsystems.
- A robot may load and switch between multiple different behavior trees for different task types (e.g., standard navigation versus an object-following task) rather than being restricted to a single fixed tree for all navigation behavior, since which tree file to execute is itself a runtime-configurable parameter to `bt_navigator`.

### Debugging Behavior Tree Execution

**Key Points**

- Nav2 exposes BT execution state (which node is currently ticking, and each node's status) via `/bt_navigator/bt_status` type feedback and can be visualized live with `Groot2`, the BehaviorTree.CPP companion visualization tool — this is the primary tool for diagnosing why a tree is taking an unexpected path through its logic, since it shows the actual runtime tick sequence rather than requiring the developer to trace it purely from reading the static XML.
- A common debugging starting point is distinguishing whether a navigation failure originates in the tree's logic (wrong node composition, e.g., a `Sequence` where a `Fallback` was intended) versus in one of the underlying servers the tree calls (planner or controller failing for its own algorithmic reasons) — checking the specific action server's own logs and status, not just the tree's overall reported failure, isolates which layer actually needs attention.

**Related Topics**

- Nav2 Architecture Overview
- Global and Local Planners
- Costmaps and Costmap Layers
- Recovery Behaviors and Behavior Trees
- Debugging Transform Tree Issues
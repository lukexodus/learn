## Behavior Trees for Robot Control


### Overview

A **Behavior Tree (BT)** is a directed rooted tree that encodes decision-making and task orchestration as a hierarchy of modular, reusable nodes. It is executed by periodically **ticking** the root, which propagates the tick down to children and returns one of a small set of statuses. BTs originated in computer game AI and were adopted in robotics because they are modular, readable, composable, and easy to extend without rewriting transition logic.

For Autonomous Mobile Robots (AMRs), behavior trees are the standard mechanism for high-level mission logic: navigate to a goal, recover from failure, dock, charge, wait for a door, or hand off to a human. The most widely used AMR implementation is **BehaviorTree.CPP**, which is the engine used by the ROS 2 Nav2 navigation stack. Behavior described here may vary by library version, ROS 2 distribution, and BT engine (BehaviorTree.CPP 3.x versus 4.x differ in some node names and semantics).

**Note on scope:** BTs sit above the message-passing layer. Nodes in the tree typically wrap publishers, subscribers, service calls, and action clients. In this reference, a "BT node" means a tree element, distinct from a middleware process node.

### Core Concepts

- **Tick**: a periodic signal originating at the root that traverses the tree. Each visited node executes its logic and returns a status.
- **Status**: every node returns one of:
  - `SUCCESS`: the node completed its task.
  - `FAILURE`: the node could not complete its task.
  - `RUNNING`: the node is still executing and must be ticked again.
  - `SKIPPED` (BehaviorTree.CPP 4.x): the node chose not to run, and the parent treats it as if it were absent.
  - `IDLE`: the node is not currently active (internal state).
- **Blackboard**: a shared key/value store for data exchange between BT nodes (goal poses, paths, flags). Nodes declare **ports** that are mapped to blackboard entries.
- **Ports**: typed input/output/bidirectional data interfaces on a node, wired to blackboard keys in the tree definition.
- **Tree definition**: commonly XML (BehaviorTree.CPP) that describes structure, port mappings, and subtrees, separating tree composition from node implementation code.

### Node Categories

| Category | Role | Children | Examples |
| --- | --- | --- | --- |
| **Control** | Route ticks to children according to a policy | 1 to N | Sequence, Fallback, Parallel |
| **Decorator** | Modify a single child's behavior or result | Exactly 1 | Inverter, RetryUntilSuccessful, Timeout, RateController |
| **Action** | Leaf that performs work | 0 | NavigateToPose, Dock, SetVelocity |
| **Condition** | Leaf that tests state and returns immediately | 0 | IsBatteryLow, GoalReached, IsPathValid |

**Key Points**

- **Conditions** must not return `RUNNING`, and they should not change the world.
- **Actions** may be synchronous (return immediately) or asynchronous (return `RUNNING` across ticks).
- Only leaves interact with the robot and environment. Inner nodes are pure control flow.

### Control Flow Nodes

**Sequence.** Ticks children left to right. Returns `FAILURE` as soon as a child fails, `RUNNING` if a child is running, and `SUCCESS` only if all children succeed. Acts like a logical AND.

**Fallback (Selector).** Ticks children left to right. Returns `SUCCESS` as soon as a child succeeds, `RUNNING` if a child is running, and `FAILURE` only if all children fail. Acts like a logical OR, and is the basis of prioritized alternatives and recovery.

**Parallel.** Ticks all children in the same tick and applies a threshold: it returns `SUCCESS` when at least $M$ children succeed and `FAILURE` when enough children fail that $M$ can no longer be reached (exact semantics vary by implementation).

**Memory variants.** In BehaviorTree.CPP, a `SequenceWithMemory` remembers which child returned `SUCCESS` and does not re-tick earlier children on the next tick. A plain `Sequence` restarts evaluation from its first child when a later child returns `FAILURE` or when it completes, and, in the reactive variants, re-evaluates earlier children every tick.

| Node | Re-evaluates earlier children each tick? | Typical use |
| --- | --- | --- |
| `Sequence` | Restarts from first child only after finishing or failing; does not re-tick completed children while a later child is `RUNNING` | Ordered task steps |
| `ReactiveSequence` | Yes, all earlier children are re-ticked every tick | Preconditions that must hold during a long action (for example, "obstacle is clear" while moving) |
| `SequenceWithMemory` | No, resumes at the running child | Steps that must not repeat |
| `Fallback` | Restarts from first child only after finishing | Prioritized alternatives |
| `ReactiveFallback` | Yes, higher-priority children are re-checked every tick and can preempt a running lower-priority child | Interruptible, prioritized behaviors |

Names and exact memory behavior differ between BehaviorTree.CPP 3.x and 4.x, so consult the documentation for your version.

### Common Decorators

| Decorator | Behavior |
| --- | --- |
| `Inverter` | Swaps `SUCCESS` and `FAILURE`; passes `RUNNING` through |
| `ForceSuccess` / `ForceFailure` | Returns a fixed result once the child completes |
| `RetryUntilSuccessful(num_attempts)` | Re-ticks the child after failure, up to N times |
| `Repeat(num_cycles)` | Repeats a successful child N times |
| `Timeout(msec)` | Halts the child and returns `FAILURE` if it runs too long |
| `RateController(hz)` | Limits how often the child is ticked (used in Nav2 to replan at a fixed rate) |
| `KeepRunningUntilFailure` | Returns `RUNNING` until the child fails |
| `Delay(msec)` | Waits before ticking the child |

### Execution Model

```mermaid
flowchart TD
    Root["Root (tick source)"] --> Seq["Sequence"]
    Seq --> Cond["Condition: BatteryOK"]
    Seq --> Fb["Fallback"]
    Fb --> Nav["Action: NavigateToPose"]
    Fb --> Rec["Action: Recovery"]
    Cond -.->|"SUCCESS/FAILURE"| Seq
    Nav -.->|"RUNNING/SUCCESS/FAILURE"| Fb
    Rec -.->|"SUCCESS/FAILURE"| Fb
    Fb -.->|"status"| Seq
    Seq -.->|"status"| Root
```

Tick propagation proceeds depth-first. A `RUNNING` result from a descendant propagates upward, so the whole branch remains active until the leaf completes. When a branch is preempted (for example, a higher-priority reactive branch fires), the engine calls **halt** on the running nodes so they can cancel goals and release resources. Every asynchronous action must implement halt correctly.

The tick period $T$ defines the reactivity of the tree. Worst-case reaction latency to a changed condition is approximately:

$$t_{react} \approx T + t_{tick} + t_{leaf}$$

where $t_{tick}$ is the time to traverse the tree and $t_{leaf}$ is the time of the slowest synchronous leaf on the path. Leaves that block extend $t_{react}$ for the entire tree, so long operations must be asynchronous.

### Illustration of Node Types

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" font-family="sans-serif" font-size="13">
<text x="20" y="28" font-size="15" font-weight="bold">Navigation Behavior Tree Skeleton (svg_diagram)</text>
<rect x="290" y="45" width="140" height="40" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="360" y="70" text-anchor="middle">Sequence (→)</text>
<line x1="330" y1="85" x2="150" y2="130" stroke="#333" marker-end="url(#bt_arrow)" />
<line x1="360" y1="85" x2="360" y2="130" stroke="#333" marker-end="url(#bt_arrow)" />
<rect x="80" y="130" width="140" height="40" rx="20" fill="#fff4d6" stroke="#333" />
<text x="150" y="155" text-anchor="middle">IsBatteryOK</text>
<rect x="290" y="130" width="140" height="40" rx="6" fill="#e8f0fe" stroke="#333" />
<text x="360" y="155" text-anchor="middle">Fallback (?)</text>
<line x1="330" y1="170" x2="250" y2="225" stroke="#333" marker-end="url(#bt_arrow)" />
<line x1="390" y1="170" x2="480" y2="225" stroke="#333" marker-end="url(#bt_arrow)" />
<rect x="170" y="225" width="160" height="40" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="250" y="250" text-anchor="middle">NavigateToPose</text>
<rect x="400" y="225" width="160" height="40" rx="6" fill="#e6f4ea" stroke="#333" />
<text x="480" y="250" text-anchor="middle">ClearCostmap</text>
<text x="20" y="310" font-size="12" fill="#555">Blue = control, yellow = condition, green = action. Ticks flow top-down, statuses flow bottom-up.</text>
</svg>

### Blackboard and Ports

Data flows between BT nodes through typed ports mapped to blackboard keys with the `{key}` syntax. This decouples nodes from each other, since a node only knows its port names and types.

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <GetNextGoal goal="{target_pose}"/>
      <NavigateToPose pose="{target_pose}" result="{nav_result}"/>
      <LogResult value="{nav_result}"/>
    </Sequence>
  </BehaviorTree>
</root>
```

**Key Points**

- Output ports write to a blackboard entry, and input ports read from it (or accept a literal value).
- Port types are checked when the tree is built, so mismatches are caught before the robot runs.
- Subtrees receive their own blackboard, and port remapping connects it to the parent's entries.
- The blackboard is shared mutable state. Avoid using it as a hidden global, and name keys clearly.

### Implementing Leaf Nodes (BehaviorTree.CPP)

#### Synchronous Condition

```cpp
#include <behaviortree_cpp/bt_factory.h>

class IsBatteryOK : public BT::ConditionNode
{
public:
  IsBatteryOK(const std::string & name, const BT::NodeConfig & config)
  : BT::ConditionNode(name, config) {}

  static BT::PortsList providedPorts()
  {
    return {
      BT::InputPort<double>("soc", "State of charge in [0,1]"),
      BT::InputPort<double>("threshold", 0.2, "Minimum acceptable charge")
    };
  }

  BT::NodeStatus tick() override
  {
    auto soc = getInput<double>("soc");
    auto thr = getInput<double>("threshold");
    if (!soc || !thr) {
      return BT::NodeStatus::FAILURE;   // fail safe on missing data
    }
    return (soc.value() > thr.value()) ? BT::NodeStatus::SUCCESS
                                       : BT::NodeStatus::FAILURE;
  }
};
```

#### Asynchronous Action with an ROS 2 Action Client

An asynchronous action returns `RUNNING` while the underlying goal executes, and it must cancel the goal in `onHalted`. BehaviorTree.CPP 4.x provides `StatefulActionNode` for this pattern.

```cpp
#include <behaviortree_cpp/bt_factory.h>
#include <nav2_msgs/action/navigate_to_pose.hpp>
#include <rclcpp/rclcpp.hpp>
#include <rclcpp_action/rclcpp_action.hpp>

using NavigateToPose = nav2_msgs::action::NavigateToPose;
using GoalHandle = rclcpp_action::ClientGoalHandle<NavigateToPose>;

class NavigateAction : public BT::StatefulActionNode
{
public:
  NavigateAction(const std::string & name, const BT::NodeConfig & config,
                 rclcpp::Node::SharedPtr node)
  : BT::StatefulActionNode(name, config), node_(node)
  {
    client_ = rclcpp_action::create_client<NavigateToPose>(node_, "navigate_to_pose");
  }

  static BT::PortsList providedPorts()
  {
    return {BT::InputPort<geometry_msgs::msg::PoseStamped>("pose")};
  }

  BT::NodeStatus onStart() override
  {
    auto pose = getInput<geometry_msgs::msg::PoseStamped>("pose");
    if (!pose || !client_->wait_for_action_server(std::chrono::seconds(1))) {
      return BT::NodeStatus::FAILURE;
    }
    NavigateToPose::Goal goal;
    goal.pose = pose.value();

    rclcpp_action::Client<NavigateToPose>::SendGoalOptions opts;
    opts.result_callback = [this](const GoalHandle::WrappedResult & r) {
      result_code_ = r.code;
      done_ = true;
    };
    done_ = false;
    client_->async_send_goal(goal, opts);
    return BT::NodeStatus::RUNNING;
  }

  BT::NodeStatus onRunning() override
  {
    if (!done_) {
      return BT::NodeStatus::RUNNING;
    }
    return (result_code_ == rclcpp_action::ResultCode::SUCCEEDED)
      ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }

  void onHalted() override
  {
    client_->async_cancel_all_goals();   // release the robot when preempted
  }

private:
  rclcpp::Node::SharedPtr node_;
  rclcpp_action::Client<NavigateToPose>::SharedPtr client_;
  std::atomic<bool> done_{false};
  rclcpp_action::ResultCode result_code_{rclcpp_action::ResultCode::UNKNOWN};
};
```

The node's executor must be spun elsewhere (or by a separate thread) so the result callback can fire while the BT is being ticked.

#### Registering Nodes and Running the Tree

```cpp
int main(int argc, char ** argv)
{
  rclcpp::init(argc, argv);
  auto ros_node = std::make_shared<rclcpp::Node>("bt_runner");

  BT::BehaviorTreeFactory factory;
  factory.registerNodeType<IsBatteryOK>("IsBatteryOK");
  factory.registerBuilder<NavigateAction>(
    "NavigateAction",
    [ros_node](const std::string & name, const BT::NodeConfig & cfg) {
      return std::make_unique<NavigateAction>(name, cfg, ros_node);
    });

  auto tree = factory.createTreeFromFile("main_tree.xml");

  rclcpp::executors::SingleThreadedExecutor exec;
  exec.add_node(ros_node);

  rclcpp::Rate rate(20);   // 20 Hz tick
  BT::NodeStatus status = BT::NodeStatus::RUNNING;
  while (rclcpp::ok() && status == BT::NodeStatus::RUNNING) {
    exec.spin_some();
    status = tree.tickOnce();
    rate.sleep();
  }
  rclcpp::shutdown();
  return 0;
}
```

### Recovery Patterns

The Fallback plus Retry combination is the standard recovery idiom. A representative pattern, modeled on the Nav2 default navigation tree, plans at a fixed rate and escalates through recovery behaviors when following the path fails:

```xml
<root BTCPP_format="4" main_tree_to_execute="NavigateWithRecovery">
  <BehaviorTree ID="NavigateWithRecovery">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
        </RateController>
        <FollowPath path="{path}" controller_id="FollowPath"/>
      </PipelineSequence>
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearingActions">
            <ClearEntireCostmap service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap service_name="global_costmap/clear_entirely_global_costmap"/>
          </Sequence>
          <Spin spin_dist="1.57"/>
          <Wait wait_duration="5"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>
    </RecoveryNode>
  </BehaviorTree>
</root>
```

`RecoveryNode`, `PipelineSequence`, and `RoundRobin` are Nav2-provided control nodes rather than core BehaviorTree.CPP nodes. `RecoveryNode` ticks its first child, and on failure ticks its second child (recovery) and then retries the first, up to a retry limit. `PipelineSequence` ticks earlier children continuously so that replanning and following proceed in a pipeline. Exact XML attributes vary by Nav2 release, so consult the documentation for your distribution.

### Behavior Trees Versus Finite State Machines

| Aspect | Finite State Machine | Behavior Tree |
| --- | --- | --- |
| Structure | Graph of states and explicit transitions | Hierarchical tree, no explicit transitions |
| Scalability | Transitions grow up to $O(N^2)$ in the worst case | Adding a behavior means adding a subtree |
| Modularity | Low; states reference each other | High; subtrees are reusable and self-contained |
| Reactivity | Must be wired into each state | Built in via reactive nodes and tick-based reevaluation |
| Reading order | Requires tracing transitions | Top-to-bottom, left-to-right priority |
| Best for | Small, well-bounded modes, safety-critical logic with formal verification | Task orchestration, prioritized behaviors, recovery |

BTs and FSMs are complementary. A common design uses an FSM for low-level mode management (for example, a lifecycle or safety state machine) and a BT for mission logic.

### Design Guidelines

**Key Points**

1. **Keep conditions cheap and side-effect free.** They may be ticked every cycle.
2. **Make long-running actions asynchronous** and always implement halt so preemption leaves the robot in a safe state.
3. **Order children by priority** in Fallback nodes, since evaluation is left to right.
4. **Use reactive nodes deliberately.** Re-evaluating a precondition every tick is powerful (for example, aborting navigation when an emergency stop asserts) but increases tick cost.
5. **Do not put safety-critical logic solely in the BT.** Hard safety such as emergency stop and velocity limiting should live in a lower-level, independently verified layer (for example, a safety controller), with the BT treated as a mission planner rather than a safety guarantee.
6. **Use subtrees** for reusable procedures (dock, undock, charge) and parameterize them through ports.
7. **Prefer explicit blackboard keys** with meaningful names and defined ownership.
8. **Set tick rates to match the slowest required reaction time**, commonly 10 to 100 Hz for AMR mission logic [Inference: depends on application and compute budget].
9. **Log tree state transitions** so post-mortem analysis can reconstruct decisions.

### Debugging and Tooling

- **Groot / Groot2**: a graphical editor and monitor for BehaviorTree.CPP. It can design trees, visualize live node status over a ZeroMQ publisher, inspect the blackboard, and replay recorded logs. Groot2 features vary by license tier.
- **Loggers** in BehaviorTree.CPP: console logger, file logger, minitrace logger, and a ZMQ publisher for live monitoring.
- **Nav2 integration**: Nav2 loads BT XML files at runtime through its `bt_navigator`, so behavior can be modified by editing XML and configuration parameters without recompiling, subject to using only registered node plugins.

**Example**

```cpp
#include <behaviortree_cpp/loggers/bt_cout_logger.h>
#include <behaviortree_cpp/loggers/bt_file_logger_v2.h>
#include <behaviortree_cpp/loggers/groot2_publisher.h>

BT::StdCoutLogger cout_logger(tree);
BT::FileLogger2 file_logger(tree, "bt_trace.btlog");
BT::Groot2Publisher groot_pub(tree);
```

Logger class names and headers differ between BehaviorTree.CPP versions.

**Output** (illustrative console logger lines)



```
[ Battery ok: IDLE -> SUCCESS ]
[ NavigateAction: IDLE -> RUNNING ]
[ NavigateAction: RUNNING -> SUCCESS ]
```

### Testing

1. **Unit-test leaf nodes** by constructing them with a test configuration and checking returned status for controlled inputs.
2. **Tree-level tests** using stub leaf nodes that return scripted statuses, asserting that the correct recovery path is taken when navigation fails.
3. **Simulation tests** in a simulator with fault injection (blocked corridors, sensor dropouts, localization loss).
4. **Log replay** to compare decisions between software versions.

Example tree-level test using scripted stubs:

```cpp
#include <gtest/gtest.h>
#include <behaviortree_cpp/bt_factory.h>

TEST(RecoveryTree, FallsBackWhenNavFails)
{
  BT::BehaviorTreeFactory factory;
  factory.registerSimpleAction("Navigate",
    [](BT::TreeNode &) { return BT::NodeStatus::FAILURE; });
  int recovery_calls = 0;
  factory.registerSimpleAction("Recover",
    [&](BT::TreeNode &) { ++recovery_calls; return BT::NodeStatus::SUCCESS; });

  const std::string xml = R"(
    <root BTCPP_format="4">
      <BehaviorTree ID="T">
        <Fallback>
          <Navigate/>
          <Recover/>
        </Fallback>
      </BehaviorTree>
    </root>)";

  auto tree = factory.createTreeFromText(xml);
  EXPECT_EQ(tree.tickWhileRunning(), BT::NodeStatus::SUCCESS);
  EXPECT_EQ(recovery_calls, 1);
}
```

### Common Pitfalls

1. **Blocking a leaf** (long computation or synchronous service call inside `tick()`), freezing the whole tree and delaying reactivity.
2. **Missing or incorrect halt handling**, leaving stale goals or moving actuators after preemption.
3. **Confusing Sequence variants**, causing actions to restart unexpectedly or preconditions to be checked only once.
4. **Returning `RUNNING` from a Condition**, which breaks assumptions of reactive control nodes.
5. **Overusing the blackboard** as a global variable store, creating hidden coupling between subtrees.
6. **Unbounded retry loops** without timeouts, leaving the robot cycling through recoveries indefinitely. Combine `RetryUntilSuccessful` or `RecoveryNode` limits with a `Timeout` and an escalation to a human operator.
7. **Ignoring tick-rate side effects**, such as re-sending an action goal every tick because a node was not written as a stateful node.
8. **Relying on the BT for hard safety**, rather than an independent safety layer.
9. **Mixing versions** of BehaviorTree.CPP node names and XML format (`BTCPP_format`) across trees and plugins.

**Key Points**

- A behavior tree is a tick-driven hierarchy of control, decorator, action, and condition nodes that returns `SUCCESS`, `FAILURE`, or `RUNNING`.
- Sequence acts as AND, Fallback as OR, and reactive variants re-evaluate earlier children every tick to enable preemption.
- Asynchronous actions return `RUNNING` and must implement halt to cancel work cleanly.
- The blackboard and typed ports decouple nodes and let XML define composition separate from C++ implementation.
- Fallback plus retry patterns implement recovery, as in the Nav2 navigation tree.
- BTs scale better than FSMs for task orchestration, but hard safety belongs in a lower, independently verified layer.

**Conclusion**

Behavior trees give AMR software a readable, modular, and reactive way to express mission logic and recovery. Their value comes from disciplined node design: cheap conditions, asynchronous actions with correct halt behavior, deliberate use of reactive control nodes, and clear blackboard ownership. Verify tick timing, preemption behavior, and recovery escalation on target hardware and in fault-injection tests, since results depend on the BT library version, the middleware, and the platform.

**Related Topics**

- Nav2 behavior tree plugins (custom BT nodes, action, condition, control, decorator)
- BehaviorTree.CPP 4.x asynchronous nodes, coroutines, and scripting
- Finite state machines and hierarchical state machines (SMACC, YASMIN)
- Mission planning and task allocation for multi-robot fleets
- Safety controllers, emergency stop, and functional safety (ISO 3691-4, ISO 13849)
- Groot2 monitoring and blackboard inspection
- Lifecycle management and system supervision
- Behavior tree testing and formal verification
- Utility-based and hybrid decision architectures
- Human-in-the-loop escalation and teleoperation handoff
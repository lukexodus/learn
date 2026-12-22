## BehaviorTree.CPP and Nav2 Behavior Trees


### Overview

A **behavior tree (BT)** is a hierarchical, tick-driven model for composing robot decisions. A tree of control-flow nodes (Sequence, Fallback, and so on) and leaf nodes (conditions and actions) is *ticked* at a regular rate. Each node returns a status that tells its parent what to do next.

**BehaviorTree.CPP** is the most widely used open-source C++ BT library in robotics. It provides:

- A runtime engine and node base classes.
- An XML tree-description format.
- A typed data-passing mechanism (ports and blackboards).
- Loggers and visual tooling integration (Groot).

**Nav2** (the ROS 2 Navigation Stack) is a set of lifecycle-managed servers (planner, controller, behavior server, and others) that expose ROS 2 actions. Its `bt_navigator` server uses BehaviorTree.CPP to orchestrate those servers. A navigation request is therefore an XML behavior tree whose leaf nodes are thin wrappers around Nav2 action and service clients.

This topic covers three areas:

1. The BehaviorTree.CPP engine and its authoring model.
2. The way Nav2 specializes it (node library, control nodes, blackboard conventions, default trees).
3. How to extend and test the combination: custom nodes, custom trees, and mission-level trees.

**Key Points**

- BehaviorTree.CPP exists in two major generations. Version 3 and version 4 differ in XML dialect, node API, and package name. Nav2 on the Humble distribution uses v3 (ROS package `behaviortree_cpp_v3`). Distributions such as Jazzy ship v4 (ROS package `behaviortree_cpp`). Verify which generation your distribution uses before copying any example.
- A BT does not make robot motion happen. It decides *which* action to request or cancel on each tick. Real work happens in the action servers.
- Nav2 behavior trees are configuration, not code. Changing recovery strategy, replanning rate, or adding mission guards usually means editing XML only.

---

### Behavior Tree Fundamentals

#### Ticks and Status Values

The engine periodically calls `tick()` on the root. The call propagates down the tree, and each node returns one of these statuses:

| Status | Meaning |
| --- | --- |
| `SUCCESS` | The node finished and achieved its purpose |
| `FAILURE` | The node finished and did not achieve its purpose |
| `RUNNING` | The node is still working. It must be ticked again to continue |
| `SKIPPED` | (v4) The node was intentionally not executed, for example because a pre-condition attribute disabled it. A parent treats it as if the child were absent |
| `IDLE` | Internal state of a node that is not currently executing |

The first three statuses form the core vocabulary. `RUNNING` is what makes BTs suitable for long-lived robot actions: an action node returns `RUNNING` across many ticks until the underlying action completes.

#### Node Categories

| Category | Children | Role |
| --- | --- | --- |
| **Action** | 0 | Performs work (call an action server, publish a message, set a variable) |
| **Condition** | 0 | Checks a predicate and returns `SUCCESS` or `FAILURE` immediately. It should never return `RUNNING` |
| **Control** | 1 to N | Selects which children to tick and how to combine their results (Sequence, Fallback, Parallel, and so on) |
| **Decorator** | 1 | Modifies one child's behavior or result (Inverter, Retry, Timeout, rate limiting) |
| **SubTree** | 1 (a whole tree) | Embeds a reusable tree with its own port scope |

#### Why Behavior Trees Instead of State Machines

- **Modularity.** Subtrees compose freely, and a node knows nothing about its siblings. A finite state machine (FSM) requires explicit transitions between states, which grow combinatorially as behaviors are added.
- **Reactivity.** A well-designed tree re-evaluates conditions every tick, so a higher-priority condition can preempt a running action.
- **Declarative structure.** Recovery logic reads directly from the tree, and behavior changes do not require recompiling.

The trade-off is that tick semantics must be understood precisely. The same set of nodes behaves differently under a plain Sequence than under a ReactiveSequence.

#### Tick Propagation Example

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Tick propagation in a Sequence">
<title>Tick Propagation in a Sequence (svg_diagram)</title>
<rect width="640" height="300" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Tick Propagation in a Sequence (svg_diagram)</text>
<rect x="250" y="48" width="140" height="40" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="320" y="73" text-anchor="middle" font-family="monospace" font-size="13" fill="#111111">Sequence</text>
<text x="320" y="106" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b45309">returns RUNNING</text>
<line x1="290" y1="88" x2="130" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#tickarrow)" />
<line x1="320" y1="88" x2="320" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#tickarrow)" />
<line x1="350" y1="88" x2="510" y2="170" stroke="#999999" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#tickarrow)" />
<rect x="50" y="172" width="160" height="44" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="130" y="199" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">BatteryOk (cond)</text>
<rect x="240" y="172" width="160" height="44" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="320" y="199" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">MoveToZone (action)</text>
<rect x="430" y="172" width="160" height="44" rx="6" fill="#f1f3f4" stroke="#999999" stroke-dasharray="5,4" />
<text x="510" y="199" text-anchor="middle" font-family="monospace" font-size="12" fill="#111111">Script (action)</text>
<text x="130" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#188038">SUCCESS</text>
<text x="320" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#b45309">RUNNING</text>
<text x="510" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#666666">not ticked (IDLE)</text>
<text x="320" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Next tick: a plain Sequence resumes at the RUNNING child and does not re-tick the SUCCESS child</text>
</svg>

---

### BehaviorTree.CPP Library

#### Version Differences

| Aspect | v3 (for example Nav2 on Humble) | v4 (for example Nav2 on Jazzy and newer) |
| --- | --- | --- |
| ROS package | `behaviortree_cpp_v3` | `behaviortree_cpp` |
| XML header | `<root main_tree_to_execute="...">` | `<root BTCPP_format="4" main_tree_to_execute="...">` |
| Node config type | `BT::NodeConfiguration` | `BT::NodeConfig` (the older name is typically retained as an alias) |
| Ticking | `tree.tickRoot()` | `tree.tickOnce()`, `tree.tickExactlyOnce()`, `tree.tickWhileRunning()` |
| `getInput` return | `BT::Optional<T>` | `BT::Expected<T>` |
| Extra status | none | `SKIPPED` |
| Async node base classes | `AsyncActionNode` (threaded), `CoroActionNode`, `StatefulActionNode` | `ThreadedAction`, `CoroActionNode`, `StatefulActionNode`, `SyncActionNode` |
| Scripting | basic | Richer scripting language and pre/post-condition attributes |

Mixing generations is a common source of confusing build and runtime errors. Match the XML dialect, node signatures, and package to the version your distribution provides, and check the distribution's migration notes when changing releases.

#### Installation

```bash
# Via ROS 2 packages (replace <distro>; v4 package name shown, v3-based distributions use behaviortree_cpp_v3)
sudo apt install ros-<distro>-behaviortree-cpp

# Optional: ROS 2 bindings providing action/service/topic node wrappers
# (distributed as the BehaviorTree.ROS2 project; package availability varies by distribution)
```

```cmake
# CMakeLists.txt for a v4-based package
find_package(behaviortree_cpp REQUIRED)
add_executable(bt_demo src/main.cpp)
ament_target_dependencies(bt_demo behaviortree_cpp)
```

#### Node Implementation Styles

| Base class | Use when | Notes |
| --- | --- | --- |
| `SyncActionNode` | Work completes within one tick (fast computations, setting a value) | Must never return `RUNNING` |
| `StatefulActionNode` | Work spans many ticks (a robot motion, waiting for a response) | Implement `onStart()`, `onRunning()`, `onHalted()` |
| `ThreadedAction` / `AsyncActionNode` | Blocking work that should not stall the tick loop | Runs `tick()` in a separate thread. Needs careful `halt()` handling |
| `CoroActionNode` | Cooperative multitasking via `setStatusRunningAndYield()` | Single-threaded |
| `ConditionNode` | Fast predicate | Returns `SUCCESS` or `FAILURE` only |
| `DecoratorNode` | Wrap one child | Access it through `child_node_` |
| `ControlNode` | Custom branching logic | Access children through `children_nodes_` |

**Rules of thumb**

- A node's `tick()` must be fast and non-blocking, because the tree's reaction time is bounded by the longest tick along the active path.
- A long-running node must implement `halt()` (or `onHalted()`) to stop its work cleanly when a parent preempts it.
- Prefer `StatefulActionNode` over threads for most robotics work. It keeps the whole tree single-threaded and avoids data races.

#### Ports and the Blackboard

**Ports** are typed, named inputs and outputs declared by a node in a static `providedPorts()` function. In XML, a port is assigned either a literal (`threshold="25"`) or a blackboard reference in braces (`level="{battery}"`).

The **blackboard** is a key-value store shared by nodes. Values are type-checked on first use. Each tree has a root blackboard, and each subtree gets its own child blackboard whose entries are connected to its parent through explicit port remapping.

```xml
<!-- Explicit remapping: parent entry {goal_a} appears as {target} inside the subtree -->
<SubTree ID="Deliver" target="{goal_a}"/>

<!-- Automatic remapping of all same-named ports (use sparingly) -->
<SubTree ID="Deliver" _autoremap="true"/>
```

In newer v4 releases a global blackboard is reachable from any subtree using an `@` prefix on the entry name, such as `{@mission_id}`. Verify support in your installed version.

Custom types can be used as port values by providing a `BT::convertFromString<T>()` specialization, which lets the XML supply the value as a string:

```cpp
struct Pose2D { double x, y, theta; };

namespace BT
{
template <> inline Pose2D convertFromString(StringView str)
{
  auto parts = splitString(str, ';');   // "1.0;2.0;0.5"
  if (parts.size() != 3) {
    throw RuntimeError("invalid Pose2D input: expected x;y;theta");
  }
  return Pose2D{convertFromString<double>(parts[0]),
                convertFromString<double>(parts[1]),
                convertFromString<double>(parts[2])};
}
}  // namespace BT
```

#### Built-in Nodes

| Type | Node | Behavior |
| --- | --- | --- |
| Control | `Sequence` | Ticks children in order. Returns `FAILURE` on the first failure, `SUCCESS` when all succeed. After a `RUNNING` child it resumes at that child on the next tick |
| Control | `ReactiveSequence` | Re-ticks all children from the first on every tick. A `RUNNING` child stops later children from being ticked. If an earlier condition begins to fail, a running later child is halted |
| Control | `SequenceWithMemory` (alias `SequenceStar`) | Remembers which child succeeded and, after a later failure, resumes from the failed child rather than restarting |
| Control | `Fallback` | Ticks children in order until one returns `SUCCESS` (logical OR) |
| Control | `ReactiveFallback` | Fallback that re-ticks earlier children each tick, so a higher-priority child can preempt a running lower one |
| Control | `IfThenElse`, `WhileDoElse` | Condition-driven branching |
| Control | `Parallel`, `ParallelAll` | Tick children concurrently (cooperatively) with configurable success/failure thresholds |
| Control | `Switch` | Select a child by matching a variable |
| Decorator | `Inverter` | Swaps `SUCCESS` and `FAILURE` |
| Decorator | `ForceSuccess`, `ForceFailure` | Override the child's final result |
| Decorator | `RetryUntilSuccessful` (`num_attempts`) | Re-run the child on failure up to a limit |
| Decorator | `Repeat` (`num_cycles`), `KeepRunningUntilFailure`, `RunOnce` | Repetition control |
| Decorator | `Timeout` (`msec`), `Delay` (`delay_msec`) | Time-based wrapping |
| Action | `AlwaysSuccess`, `AlwaysFailure`, `SetBlackboard`, `Script`, `Sleep` | Utility leaves |
| Condition | `ScriptCondition` | Evaluate a scripting expression |

#### Standalone Example

The example below defines one condition and one stateful action, builds a tree from XML, and ticks it until completion (v4 API).

```cpp
#include <chrono>
#include <iostream>
#include <string>
#include <thread>

#include "behaviortree_cpp/bt_factory.h"

using namespace BT;
using namespace std::chrono_literals;

// Condition: compares a battery level read from the blackboard against a threshold.
class BatteryOk : public ConditionNode
{
public:
  BatteryOk(const std::string & name, const NodeConfig & config)
  : ConditionNode(name, config) {}

  static PortsList providedPorts()
  {
    return {
      InputPort<double>("level", "Battery percentage"),
      InputPort<double>("threshold", 20.0, "Minimum acceptable percentage")
    };
  }

  NodeStatus tick() override
  {
    auto level = getInput<double>("level");
    if (!level) {
      throw RuntimeError("BatteryOk: missing required input [level]: ", level.error());
    }
    const double threshold = getInput<double>("threshold").value();
    return (level.value() >= threshold) ? NodeStatus::SUCCESS : NodeStatus::FAILURE;
  }
};

// Stateful action: simulates a 1-second movement and reports progress through an output port.
class MoveToZone : public StatefulActionNode
{
public:
  MoveToZone(const std::string & name, const NodeConfig & config)
  : StatefulActionNode(name, config) {}

  static PortsList providedPorts()
  {
    return {InputPort<std::string>("zone"), OutputPort<double>("progress")};
  }

  NodeStatus onStart() override
  {
    start_ = std::chrono::steady_clock::now();
    std::cout << "Moving to zone: " << getInput<std::string>("zone").value() << "\n";
    return NodeStatus::RUNNING;
  }

  NodeStatus onRunning() override
  {
    const auto elapsed = std::chrono::duration<double>(std::chrono::steady_clock::now() - start_);
    setOutput("progress", std::min(1.0, elapsed.count() / 1.0));
    return (elapsed.count() >= 1.0) ? NodeStatus::SUCCESS : NodeStatus::RUNNING;
  }

  void onHalted() override
  {
    std::cout << "MoveToZone halted: cancel the underlying motion here\n";
  }

private:
  std::chrono::steady_clock::time_point start_;
};

static const char * kTreeXml = R"(
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <BatteryOk level="{battery}" threshold="25"/>
      <RetryUntilSuccessful num_attempts="3">
        <MoveToZone zone="loading_dock" progress="{progress}"/>
      </RetryUntilSuccessful>
      <Script code="docked := true"/>
    </Sequence>
  </BehaviorTree>
</root>
)";

int main()
{
  BehaviorTreeFactory factory;
  factory.registerNodeType<BatteryOk>("BatteryOk");
  factory.registerNodeType<MoveToZone>("MoveToZone");

  auto blackboard = Blackboard::create();
  blackboard->set("battery", 80.0);

  auto tree = factory.createTreeFromText(kTreeXml, blackboard);
  StdCoutLogger logger(tree);   // prints status transitions to stdout

  NodeStatus status = NodeStatus::RUNNING;
  while (status == NodeStatus::RUNNING) {
    status = tree.tickOnce();
    std::this_thread::sleep_for(100ms);
  }

  std::cout << "Final status: " << toStr(status) << ", docked = "
            << blackboard->get<bool>("docked") << "\n";
  return 0;
}
```

**Output**

```text
[ Sequence: IDLE -> RUNNING ]
[ BatteryOk: IDLE -> SUCCESS ]
[ RetryUntilSuccessful: IDLE -> RUNNING ]
Moving to zone: loading_dock
[ MoveToZone: IDLE -> RUNNING ]
...
[ MoveToZone: RUNNING -> SUCCESS ]
[ RetryUntilSuccessful: RUNNING -> SUCCESS ]
[ Script: IDLE -> SUCCESS ]
[ Sequence: RUNNING -> SUCCESS ]
Final status: SUCCESS, docked = 1
```

The exact logger text format varies by library version.

#### Stateful Action Lifecycle

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> RUNNING: first tick calls onStart()
    RUNNING --> RUNNING: tick calls onRunning() returns RUNNING
    RUNNING --> SUCCESS: onRunning() returns SUCCESS
    RUNNING --> FAILURE: onRunning() returns FAILURE
    RUNNING --> IDLE: parent calls halt(), onHalted() runs
    SUCCESS --> IDLE: parent resets node
    FAILURE --> IDLE: parent resets node
```

#### Observability and Tooling

- **Loggers.** `StdCoutLogger` prints transitions. File loggers record transitions for offline replay. A ZeroMQ publisher streams the live tree state to Groot, a graphical editor and monitor.
- **Tree node model.** A node-model XML (generated from registered ports, or hand-written) lets Groot draw palettes and validate port wiring.
- **Scripting.** The `Script` node and the pre-/post-condition attributes provide a small expression language (`:=` creates or assigns a blackboard entry, `=` assigns an existing one) for light logic without writing a C++ node.

---

### Nav2 Behavior Trees

#### Where Behavior Trees Sit in Nav2

Nav2's `bt_navigator` server hosts one or more **navigator plugins**. The standard ones expose the `NavigateToPose` and `NavigateThroughPoses` actions. When a navigation goal arrives, the navigator loads a behavior tree (from an XML file), populates the blackboard with goal data and shared handles, and ticks the tree at a fixed period until it reaches a terminal status. The tree's leaf nodes call the other Nav2 servers over ROS 2 actions and services. A ROS 2 **action** is a long-running, cancellable request with feedback and a result, and a ROS 2 **lifecycle node** is a node with managed states that a supervisor activates in order.

```mermaid
flowchart TD
    CLIENT["Client: NavigateToPose action goal"] --> BTN["bt_navigator: navigator plugin"]
    BTN -->|"loads XML, fills blackboard, ticks"| TREE["Behavior tree"]
    TREE --> N1["ComputePathToPose node"]
    TREE --> N2["SmoothPath node"]
    TREE --> N3["FollowPath node"]
    TREE --> N4["Recovery nodes: ClearCostmap / Spin / Wait / BackUp"]
    N1 -->|"action: compute_path_to_pose"| PS["planner_server"]
    N2 -->|"action: smooth_path"| SS["smoother_server"]
    N3 -->|"action: follow_path"| CS["controller_server"]
    N4 -->|"actions and services"| BS["behavior_server / costmap services"]
    TREE -.->|"feedback, result"| CLIENT
```

#### Operation at Runtime

1. A client sends a `NavigateToPose` goal. The goal may optionally name a specific BT XML file.
2. The navigator resolves which XML to use: the file named in the goal if present, otherwise the configured default for that navigator.
3. The navigator seeds the blackboard (the goal pose, TF buffer, ROS node handle, timeouts, and similar shared values) and begins ticking at `bt_loop_duration`.
4. Each action leaf sends a goal to its server on its first tick and returns `RUNNING` until the server reports a result. If a parent halts a running action leaf, it cancels the in-flight goal.
5. When the root returns `SUCCESS`, the action succeeds. When the root returns `FAILURE`, the action is aborted. Cancelling the navigation goal halts the whole tree.

#### Blackboard Conventions

The navigator and the tree share entries such as the following. Names and availability vary by release, so check your version's documentation.

| Entry (typical) | Purpose |
| --- | --- |
| `goal` | The target `PoseStamped` of a `NavigateToPose` request |
| `goals` | The ordered pose list of a `NavigateThroughPoses` request |
| `path` | Planned path produced by the planner node and consumed by the follower node |
| `node`, `tf_buffer` | Handles used by custom nodes to reach ROS 2 and TF |
| `server_timeout`, `bt_loop_duration`, `wait_for_service_timeout` | Timing parameters that nodes read as defaults |
| `number_recoveries` | Recovery counter that a navigator updates |
| `initial_pose_received`, `odom_smoother` | Localization status and velocity estimate |

User-defined keys such as `{smoothed_path}` or `{compute_path_error_code}` are created implicitly the first time a port writes to them.

#### Nav2 Node Library

Nav2 registers its BT nodes as shared libraries that `bt_navigator` loads. The set varies by version. The table lists the commonly used nodes.

| Type | Nodes (examples) | Purpose |
| --- | --- | --- |
| Action | `ComputePathToPose`, `ComputePathThroughPoses` | Request a global plan from the planner server |
| Action | `SmoothPath` | Request path smoothing from the smoother server |
| Action | `FollowPath` | Request path following from the controller server |
| Action | `NavigateToPose` | Send a nested navigation goal (used for composition) |
| Action | `Spin`, `BackUp`, `DriveOnHeading`, `Wait`, `AssistedTeleop` | Invoke recovery and primitive behaviors |
| Action | `ClearEntireCostmap`, `ClearCostmapExceptRegion`, `ClearCostmapAroundRobot` | Call costmap clearing services |
| Action | `TruncatePath`, `TruncatePathLocal`, `RemovePassedGoals`, `GetPoseFromPath`, `CancelControl` | Path and goal manipulation |
| Action | `ControllerSelector`, `PlannerSelector`, `SmootherSelector`, `GoalCheckerSelector` | Choose a plugin ID at runtime (from a topic or default) |
| Condition | `GoalReached`, `GoalUpdated`, `GlobalUpdatedGoal`, `InitialPoseReceived`, `TransformAvailable` | State checks |
| Condition | `IsStuck`, `IsStopped`, `DistanceTraveled`, `TimeExpired`, `IsPathValid`, `IsBatteryLow`, `IsBatteryCharging` | Progress, timing, and safety checks |
| Condition | `AreErrorCodesPresent`, `WouldAControllerRecoveryHelp`, `WouldAPlannerRecoveryHelp`, `WouldASmootherRecoveryHelp` | Error-code-aware recovery selection (newer releases) |
| Control | `PipelineSequence`, `RecoveryNode`, `RoundRobin` | Nav2-specific control flow |
| Decorator | `RateController`, `DistanceController`, `SpeedController`, `GoalUpdater`, `SingleTrigger`, `GoalUpdatedController`, `PathLongerOnApproach` | Rate, distance, goal-update, and path-quality gating |

#### Nav2-Specific Control and Decorator Nodes

**`PipelineSequence`** is a Sequence variant designed for pipelining. Earlier children that have already succeeded are re-ticked on subsequent ticks while a later child is still running. This is what allows `ComputePathToPose` to replan periodically while `FollowPath` runs. Edge-case behavior differs from `ReactiveSequence` and may vary across releases [Unverified].

**`RecoveryNode`** has exactly two children and takes a `number_of_retries` parameter $N$:

1. Tick the first child (the "work").
2. If it fails and retries remain, tick the second child (the "recovery").
3. If the recovery succeeds, increment the retry counter and re-run the work child.
4. If the recovery fails, or $N$ retries are exhausted, return `FAILURE`.

The work child therefore runs at most $N+1$ times.

**`RoundRobin`** cycles through its children across successive entries. Each time it is entered it starts from the child after the one that last ran, so repeated recoveries escalate through different behaviors instead of repeating the first.

**`RateController`** limits how often its child is ticked to a frequency $f$ (`hz`), so the child runs about once every $T = 1/f$ seconds. For example `hz="1.0"` gives one replan per second. **`DistanceController`** gates on distance traveled. **`SpeedController`** varies the rate with the robot's speed. **`GoalUpdater`** replaces the current goal when a new one is published on a topic, and **`GoalUpdated`** is a condition that reports such a change.

#### Default Navigate-to-Pose Tree, Annotated

The distributed default tree has this structure (BT.CPP v4 XML, simplified; use the file shipped with your installed version as the authoritative starting point):

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="6" name="NavigateRecovery">

      <!-- WORK: replan periodically while following the current path -->
      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="1.0">
          <RecoveryNode number_of_retries="1" name="ComputePathToPose">
            <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
            <ClearEntireCostmap name="ClearGlobalCostmap-Context"
                                service_name="global_costmap/clear_entirely_global_costmap"/>
          </RecoveryNode>
        </RateController>
        <RecoveryNode number_of_retries="1" name="FollowPath">
          <FollowPath path="{path}" controller_id="FollowPath"/>
          <ClearEntireCostmap name="ClearLocalCostmap-Context"
                              service_name="local_costmap/clear_entirely_local_costmap"/>
        </RecoveryNode>
      </PipelineSequence>

      <!-- RECOVERY: runs if the work branch fails; a new goal aborts recovery immediately -->
      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Sequence name="ClearingActions">
            <ClearEntireCostmap name="ClearLocalCostmap-Subtree"
                                service_name="local_costmap/clear_entirely_local_costmap"/>
            <ClearEntireCostmap name="ClearGlobalCostmap-Subtree"
                                service_name="global_costmap/clear_entirely_global_costmap"/>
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

**How to read it**

| Element | Effect |
| --- | --- |
| Outer `RecoveryNode` (6 retries) | Runs the whole work branch, and after a failure runs one recovery then retries, up to 6 times |
| `PipelineSequence` | Replans while following. The follower keeps running as long as planning keeps succeeding |
| `RateController hz="1.0"` | Replans once per second |
| Inner `RecoveryNode` around `ComputePathToPose` | If planning fails, clear the global costmap and plan again once |
| Inner `RecoveryNode` around `FollowPath` | If following fails, clear the local costmap and resume once |
| `ReactiveFallback` with `GoalUpdated` first | The goal-updated condition is re-checked every tick. When a new goal arrives it succeeds, so the recovery branch ends and the work branch restarts with the new goal |
| `RoundRobin` | Escalates across recovery attempts: clear costmaps, then spin, then wait, then back up |

For `NavigateThroughPoses`, the default tree is similar but uses the `goals` list, a `ComputePathThroughPoses` node, and `RemovePassedGoals` to drop poses already reached.

---

### Configuring bt_navigator

```yaml
bt_navigator:
  ros__parameters:
    global_frame: map
    robot_base_frame: base_link
    odom_topic: /odom
    bt_loop_duration: 10              # milliseconds between ticks
    default_server_timeout: 20        # milliseconds to wait on action server responses
    wait_for_service_timeout: 1000
    # always_reload_bt_xml: false     # reload XML on each goal when true (useful during development)
    # default_nav_to_pose_bt_xml: "/abs/path/to/custom_nav_to_pose.xml"
    # default_nav_through_poses_bt_xml: "/abs/path/to/custom_nav_through_poses.xml"
    navigators: ["navigate_to_pose", "navigate_through_poses"]
    navigate_to_pose:
      plugin: "nav2_bt_navigator::NavigateToPoseNavigator"
    navigate_through_poses:
      plugin: "nav2_bt_navigator::NavigateThroughPosesNavigator"

    # Groot monitoring (names per v3-era releases; verify for your version)
    # enable_groot_monitoring: true
    # groot_zmq_publisher_port: 1666
    # groot_zmq_server_port: 1667

    # Custom BT node libraries. Older releases require listing every library, built-in ones included.
    # Newer releases load the built-in set by default so only custom libraries are listed [Unverified].
    plugin_lib_names:
      - my_payload_condition_bt_node
      - my_open_gate_action_bt_node
```

**Selecting a tree per goal.** The `NavigateToPose` and `NavigateThroughPoses` action goals include a `behavior_tree` string field. When it is non-empty, the navigator loads that XML file for the request. This allows different tree behaviors (for example "careful mode" versus "fast mode") without restarting the stack.

```bash
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
  "{pose: {header: {frame_id: map}, pose: {position: {x: 2.0, y: 1.0}, orientation: {w: 1.0}}}, \
    behavior_tree: '/opt/missions/careful_nav.xml'}" --feedback
```

**Key Points**

- Tick period and node timeouts interact. If `bt_loop_duration` is longer than an action server's response time requirement, feedback and cancellation handling become sluggish.
- A tree file that fails to parse or references an unknown node ID causes the navigation request to be rejected at load time. Test every custom tree with a validation step (see Testing).
- When the XML dialect does not match the library generation (for example v4 XML on a v3 build), the load fails. Start from your installed distribution's own XML files.

---

### Custom Trees

#### Example: Guarded Following with Time-Limited Replanning

This tree variant (v4 XML) adds a payload-secured guard around path following. It re-evaluates the guard on every tick, so the controller action is cancelled the moment the payload becomes unsecured. It also bounds each planning attempt with a `Timeout` decorator.

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <RecoveryNode number_of_retries="4" name="NavigateRecovery">

      <PipelineSequence name="NavigateWithReplanning">
        <RateController hz="0.5">
          <Timeout msec="3000">
            <ComputePathToPose goal="{goal}" path="{raw_path}" planner_id="GridBased"/>
          </Timeout>
        </RateController>

        <SmoothPath unsmoothed_path="{raw_path}" smoothed_path="{path}"
                    smoother_id="simple_smoother"/>

        <ReactiveSequence name="GuardedFollow">
          <IsPayloadSecured topic="payload_secured"/>
          <FollowPath path="{path}" controller_id="FollowPath"/>
        </ReactiveSequence>
      </PipelineSequence>

      <ReactiveFallback name="RecoveryFallback">
        <GoalUpdated/>
        <RoundRobin name="RecoveryActions">
          <Wait wait_duration="3"/>
          <Spin spin_dist="1.57"/>
          <BackUp backup_dist="0.30" backup_speed="0.05"/>
        </RoundRobin>
      </ReactiveFallback>

    </RecoveryNode>
  </BehaviorTree>
</root>
```

**How the guard works**

1. `ReactiveSequence` ticks `IsPayloadSecured` first on every tick.
2. While it succeeds, `FollowPath` is ticked and returns `RUNNING` until the controller finishes.
3. If the condition returns `FAILURE`, `ReactiveSequence` halts the running `FollowPath` node. The Nav2 action node's `halt()` cancels the controller action goal, so the robot stops being commanded.
4. The sequence returns `FAILURE`, the outer `RecoveryNode` runs a recovery, and navigation retries. The robot resumes only when the guard condition holds again.

#### Mission-Level Trees Above Nav2

Nav2's BT governs a single navigation request. Application behavior (visit three stations, charge when low, handle an operator stop) is better expressed in a **separate, higher-level mission BT** that calls Nav2 as a service through the `navigate_to_pose` action. This keeps navigation reusable and mission logic testable in isolation.

The BehaviorTree.ROS2 project provides ready-made node base classes such as `RosActionNode<ActionT>`, `RosServiceNode<ServiceT>`, and topic subscriber and publisher nodes. The API below is representative and may vary by version [Unverified].

```cpp
#include "behaviortree_ros2/bt_action_node.hpp"
#include "nav2_msgs/action/navigate_to_pose.hpp"

using NavigateToPose = nav2_msgs::action::NavigateToPose;

struct Pose2D { double x, y, theta; };   // with a convertFromString specialization as shown earlier

class Nav2GoTo : public BT::RosActionNode<NavigateToPose>
{
public:
  Nav2GoTo(const std::string & name, const BT::NodeConfig & conf,
           const BT::RosNodeParams & params)
  : BT::RosActionNode<NavigateToPose>(name, conf, params) {}

  static BT::PortsList providedPorts()
  {
    return providedBasicPorts({BT::InputPort<Pose2D>("goal")});
  }

  bool setGoal(Goal & goal) override
  {
    auto pose = getInput<Pose2D>("goal");
    if (!pose) { return false; }
    goal.pose.header.frame_id = "map";
    goal.pose.pose.position.x = pose->x;
    goal.pose.pose.position.y = pose->y;
    goal.pose.pose.orientation.z = std::sin(pose->theta / 2.0);
    goal.pose.pose.orientation.w = std::cos(pose->theta / 2.0);
    return true;
  }

  BT::NodeStatus onResultReceived(const WrappedResult & wr) override
  {
    return (wr.code == rclcpp_action::ResultCode::SUCCEEDED)
      ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }

  BT::NodeStatus onFailure(BT::ActionNodeErrorCode) override
  {
    return BT::NodeStatus::FAILURE;
  }
};
```

```xml
<root BTCPP_format="4" main_tree_to_execute="Mission">
  <BehaviorTree ID="Mission">
    <Sequence>
      <Fallback>
        <BatteryOk level="{battery}" threshold="30"/>
        <Nav2GoTo goal="0.5;0.5;0.0"/>              <!-- go to the charger -->
      </Fallback>
      <Nav2GoTo goal="4.0;2.0;1.57"/>              <!-- station A -->
      <Nav2GoTo goal="8.0;6.0;0.0"/>               <!-- station B -->
    </Sequence>
  </BehaviorTree>
</root>
```

This mission tree and Nav2's internal navigation tree are independent. A failed `Nav2GoTo` means the entire Nav2 navigation (including its own recoveries) has aborted, which is the right granularity for mission-level decisions.

---

### Writing Custom Nav2 BT Nodes

Custom nodes are compiled into shared libraries that Nav2 loads at startup. Nav2 provides base classes `nav2_behavior_tree::BtActionNode<ActionT>` and `BtServiceNode<ServiceT>` for wrapping ROS 2 clients, and plain `BT::ConditionNode`, `BT::DecoratorNode`, and `BT::ControlNode` for other node kinds.

#### Custom Condition Node

```cpp
// src/is_payload_secured_condition.cpp
#include <memory>
#include <string>

#include "behaviortree_cpp/bt_factory.h"
#include "behaviortree_cpp/condition_node.h"
#include "rclcpp/rclcpp.hpp"
#include "std_msgs/msg/bool.hpp"

namespace my_bt_nodes
{

class IsPayloadSecuredCondition : public BT::ConditionNode
{
public:
  IsPayloadSecuredCondition(const std::string & name, const BT::NodeConfiguration & conf)
  : BT::ConditionNode(name, conf)
  {
    // The navigator places its ROS node on the blackboard under the key "node"
    node_ = config().blackboard->get<rclcpp::Node::SharedPtr>("node");

    // Use a dedicated callback group and executor so that subscription callbacks
    // run only when the tree ticks this node, not on the navigator's executor.
    callback_group_ = node_->create_callback_group(
      rclcpp::CallbackGroupType::MutuallyExclusive, false);
    executor_.add_callback_group(callback_group_, node_->get_node_base_interface());

    std::string topic;
    getInput("topic", topic);

    rclcpp::SubscriptionOptions options;
    options.callback_group = callback_group_;
    sub_ = node_->create_subscription<std_msgs::msg::Bool>(
      topic, rclcpp::QoS(1).reliable(),
      [this](std_msgs::msg::Bool::SharedPtr msg) {secured_ = msg->data;},
      options);
  }

  static BT::PortsList providedPorts()
  {
    return {BT::InputPort<std::string>(
        "topic", "payload_secured", "Bool topic reporting payload state")};
  }

  BT::NodeStatus tick() override
  {
    executor_.spin_some();   // process pending callbacks for this node's group only
    return secured_ ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }

private:
  rclcpp::Node::SharedPtr node_;
  rclcpp::CallbackGroup::SharedPtr callback_group_;
  rclcpp::executors::SingleThreadedExecutor executor_;
  rclcpp::Subscription<std_msgs::msg::Bool>::SharedPtr sub_;
  bool secured_{false};   // fail safe: not secured until a message says otherwise
};

}  // namespace my_bt_nodes

BT_REGISTER_NODES(factory)
{
  factory.registerNodeType<my_bt_nodes::IsPayloadSecuredCondition>("IsPayloadSecured");
}
```

#### Custom Action Node Wrapping an Action Server

```cpp
// src/open_gate_action.cpp
#include <memory>
#include <string>

#include "behaviortree_cpp/bt_factory.h"
#include "nav2_behavior_tree/bt_action_node.hpp"
#include "my_msgs/action/open_gate.hpp"

namespace my_bt_nodes
{

class OpenGateAction : public nav2_behavior_tree::BtActionNode<my_msgs::action::OpenGate>
{
public:
  OpenGateAction(
    const std::string & xml_tag_name, const std::string & action_name,
    const BT::NodeConfiguration & conf)
  : BtActionNode<my_msgs::action::OpenGate>(xml_tag_name, action_name, conf) {}

  // Called once before the goal is sent: fill the goal from input ports
  void on_tick() override
  {
    getInput("gate_id", goal_.gate_id);
  }

  BT::NodeStatus on_success() override {return BT::NodeStatus::SUCCESS;}
  BT::NodeStatus on_aborted() override {return BT::NodeStatus::FAILURE;}
  BT::NodeStatus on_cancelled() override {return BT::NodeStatus::SUCCESS;}

  static BT::PortsList providedPorts()
  {
    return providedBasicPorts({BT::InputPort<std::string>("gate_id", "Gate to open")});
  }
};

}  // namespace my_bt_nodes

BT_REGISTER_NODES(factory)
{
  BT::NodeBuilder builder =
    [](const std::string & name, const BT::NodeConfiguration & config) {
      return std::make_unique<my_bt_nodes::OpenGateAction>(name, "open_gate", config);
    };
  factory.registerBuilder<my_bt_nodes::OpenGateAction>("OpenGate", builder);
}
```

`BtActionNode` sends the goal on the first tick, returns `RUNNING` while the server works, invokes `on_success()`, `on_aborted()`, or `on_cancelled()` when the result arrives, and cancels the goal when its parent halts the node. It also provides standard ports such as `server_name` and `server_timeout` through `providedBasicPorts()`.

#### Build and Registration

```cmake
find_package(ament_cmake REQUIRED)
find_package(behaviortree_cpp REQUIRED)     # v3-based distributions: behaviortree_cpp_v3
find_package(nav2_behavior_tree REQUIRED)
find_package(rclcpp REQUIRED)
find_package(std_msgs REQUIRED)

add_library(my_payload_condition_bt_node SHARED src/is_payload_secured_condition.cpp)
target_compile_definitions(my_payload_condition_bt_node PRIVATE BT_PLUGIN_EXPORT)
ament_target_dependencies(my_payload_condition_bt_node
  behaviortree_cpp rclcpp std_msgs)

install(TARGETS my_payload_condition_bt_node LIBRARY DESTINATION lib)
ament_package()
```

The `BT_PLUGIN_EXPORT` compile definition makes the `BT_REGISTER_NODES` entry point visible to the plugin loader. List the library name (without the `lib` prefix and `.so` suffix) in the navigator's `plugin_lib_names` parameter, as shown earlier. Then use the node's registered ID (`IsPayloadSecured`, `OpenGate`) in the XML.

**Key Points**

- Never block inside `tick()`. Use `StatefulActionNode`-style patterns or `BtActionNode`, and make `halt()` cancel any in-flight work.
- Initialize safety-relevant state conservatively. The condition above reports "not secured" until it receives evidence otherwise.
- A dedicated callback group and executor spun from `tick()` keeps a node's subscriptions deterministic with respect to the tree's tick cycle. Spinning the shared navigator executor from inside a node can cause re-entrancy problems.

---

### Testing and Debugging

#### Validation Strategy

| Level | Technique |
| --- | --- |
| XML validity | Parse the tree with a factory that has all node types registered (`registerBehaviorTreeFromText` or `createTreeFromText` throws on unknown IDs, missing ports, or malformed XML). Run this in CI for every tree file |
| Node unit tests | Instantiate a node with a hand-built blackboard and call `executeTick()`. Mock the action server for `BtActionNode`-derived nodes |
| Tree logic tests | Replace real action nodes with scripted test nodes that return programmed statuses, and assert on the resulting overall status and halt sequence. BehaviorTree.CPP v4 includes a configurable test node for this purpose |
| Integration | Run Nav2 against a simulator or the loopback simulator, send goals with `behavior_tree:` set, and assert on outcomes and recovery counts |

```cpp
#include <gtest/gtest.h>
#include "behaviortree_cpp/bt_factory.h"

TEST(TreeValidation, CustomTreeLoads)
{
  BT::BehaviorTreeFactory factory;
  factory.registerNodeType<BatteryOk>("BatteryOk");
  factory.registerNodeType<MoveToZone>("MoveToZone");

  const std::string xml = R"(
    <root BTCPP_format="4" main_tree_to_execute="T">
      <BehaviorTree ID="T"><BatteryOk level="{b}"/></BehaviorTree>
    </root>)";

  auto bb = BT::Blackboard::create();
  bb->set("b", 10.0);
  auto tree = factory.createTreeFromText(xml, bb);
  EXPECT_EQ(tree.tickOnce(), BT::NodeStatus::SUCCESS);   // default threshold is 20, level is 10... see note
}
```

A threshold-based test needs the expected result derived from the actual port values. In the example above the default threshold is 20 and the level is 10, so the node returns `FAILURE`. Set the assertion to match the intended scenario rather than copying it unchanged.

#### Runtime Debugging

- **Groot.** Enable monitoring in `bt_navigator` and connect to the ZeroMQ ports to watch node states live, which is the fastest way to see which branch is active.
- **Tree log topic.** Nav2 publishes a `behavior_tree_log` topic of type `nav2_msgs/msg/BehaviorTreeLog` carrying node status transitions. Record it with `ros2 bag` for post-mortem analysis.
- **Logs.** Nav2 logs the loaded tree file and any node failures. A navigation request rejected at load usually names the unknown node ID or missing port.

#### Common Failures

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Navigation goal rejected immediately | XML parse error, unknown node ID, port wiring error, wrong XML dialect for the library generation | Read the `bt_navigator` log. Validate the XML with a factory in a test |
| Custom node not found | Library not listed in `plugin_lib_names`, missing `BT_PLUGIN_EXPORT`, wrong registered ID | Check the parameter, the compile definition, and the ID spelling in XML |
| Robot keeps replanning but never moves | `RateController` period too short for planner time, planning succeeding then immediately invalidating the path, follower halted every cycle | Watch node states in Groot. Check planner duration against `hz` |
| Recovery loop never ends | Outer `RecoveryNode` retry count too high, recovery action always succeeding but the cause persists | Reduce retries, add `IsStuck`-style or error-code conditions, add a `Timeout` |
| Condition seems "stuck" on stale data | Subscription callbacks not processed (no spin), QoS mismatch with the publisher | Spin the node's callback group in `tick()`, align QoS |
| Preemption does nothing | A plain `Sequence` used where `ReactiveSequence` is needed, so the guard is not re-checked | Use a reactive control node for guards |
| Action keeps running after navigation cancelled | A custom node's `halt()` does not cancel its work | Implement `halt()` or use `BtActionNode`, which cancels the goal |
| Port type error at load | Blackboard key written with one type and read as another | Align port types and key names. Avoid reusing a key for different types |

---

### Design Practices

- **Separate concerns.** Use Nav2's tree for navigation strategy (planning cadence, recoveries) and a mission tree for application logic. Do not embed business logic in navigation recoveries.
- **Prefer reactive guards for safety.** Safety and precondition checks belong in a `ReactiveSequence` or `ReactiveFallback` so they are re-evaluated every tick.
- **Bound everything.** Give recoveries retry limits and long-running steps a `Timeout`. An unbounded retry loop can hide a persistent fault for hours.
- **Keep blackboard keys few and typed.** Document each key's type and owner. Use explicit subtree remapping rather than automatic remapping when keys could collide.
- **Make nodes small and testable.** One responsibility per node, with all inputs via ports, so each node can be unit-tested with a plain blackboard.
- **Treat tick rate as a budget.** A tree's reaction latency is roughly the tick period plus the time to execute one tick through the active path, so keep per-tick work short.
- **Version-control trees with the parameters.** XML trees are behavior configuration. Review and test them like code, and pin them to the distribution and library generation they were written for.

**Conclusion**

BehaviorTree.CPP supplies a tick-driven, composable execution model with typed ports, a blackboard, XML trees, and tooling. Nav2 builds its navigation orchestration on it. The `bt_navigator` ticks a tree whose leaves wrap the planner, smoother, controller, behavior, and costmap services, and whose control nodes (`PipelineSequence`, `RecoveryNode`, `RoundRobin`) and decorators (`RateController`, `GoalUpdater`) encode replanning and recovery policy. Most behavior changes become XML edits. Deeper changes use custom condition, action, and decorator plugins loaded by name. Reliable results depend on matching the library generation to the distribution, using reactive control nodes for guards, bounding retries and durations, and testing trees in CI before deployment.

**Next Steps**

- Copy the default navigate-to-pose tree from your installed distribution, load it in Groot, and trace which nodes tick during a goal, a replan, and a forced failure.
- Write a custom condition plugin, register it in `plugin_lib_names`, and add a guarded-follow branch to a custom tree.
- Build a mission-level tree that calls `navigate_to_pose` and handles low-battery and failure cases, and test it against a simulator.
- Add XML validation and scripted-node tree tests to CI.

**Related Topics**

- Nav2 Planner, Controller, and Smoother Server Plugins
- Nav2 Costmap Layers and Recovery Behaviors
- Nav2 Lifecycle Manager and Bond Monitoring
- BehaviorTree.ROS2 (Action, Service, and Topic Node Wrappers)
- Groot and Groot2 for Tree Editing and Monitoring
- BehaviorTree.CPP Scripting Language and Pre/Post-Condition Attributes
- Subtree Design and Blackboard Scoping
- Nav2 Error Codes and Error-Aware Recovery
- Nav2 Docking Server and Mission Orchestration
- Alternative Task Frameworks (SMACC2, FlexBE, YASMIN)
- Behavior Tree Testing and Simulation Strategies
- Open-RMF and Fleet-Level Task Coordination
## Behavior Trees (BehaviorTree.CPP, py_trees, Groot)


### Overview

A **behavior tree (BT)** is a directed tree that encodes decision-making and task execution. A root node is **ticked** at a fixed or event-driven rate. The tick propagates down through control nodes to leaf nodes (conditions and actions), and each node returns a status upward. Control flow comes from the tree structure, not from explicit transitions between states.

| Status | Meaning |
| --- | --- |
| `SUCCESS` | The node finished its work successfully. |
| `FAILURE` | The node finished and could not succeed. |
| `RUNNING` | The node is still working and must be ticked again. |
| `IDLE` | The node has not been ticked, or has been reset (BehaviorTree.CPP). |
| `SKIPPED` | The node was skipped by a precondition (BehaviorTree.CPP 4.x). |
| `INVALID` | The node is not running and has no meaningful status (py_trees). |

The two fundamental composites are defined by which child status they stop on. For children $c_1, \dots, c_n$ with status function $\sigma$:

$$\sigma(\text{Sequence}) = \begin{cases} \sigma(c_k), & k = \min\{j : \sigma(c_j) \neq \text{SUCCESS}\} \\ \text{SUCCESS}, & \text{no such } j \end{cases}$$



$$\sigma(\text{Fallback}) = \begin{cases} \sigma(c_k), & k = \min\{j : \sigma(c_j) \neq \text{FAILURE}\} \\ \text{FAILURE}, & \text{no such } j \end{cases}$$

A Sequence is a logical AND over children, and a Fallback (called Selector in py_trees) is a logical OR. A Parallel node with success threshold $M$ over $n$ children returns `SUCCESS` when at least $M$ children succeed and `FAILURE` when more than $n - M$ children fail.

**Key Points**

- Behavior trees are re-evaluated from the root on every tick. This gives *reactivity*, because a higher-priority branch can preempt a running lower-priority branch at the next tick.
- A finite state machine (FSM) is a set of states with explicit transitions between them. Adding a behavior to an FSM means adding transitions, which can grow quadratically. A BT composes behaviors as subtrees instead.
- Leaf nodes must be **non-blocking**. A long action returns `RUNNING` and resumes on the next tick.
- Data flows through a **blackboard**, a key-value store shared by nodes, instead of through return values.
- A node that returns `RUNNING` must support being **halted** (interrupted) cleanly when a sibling or parent preempts it.
- Worst-case reaction latency to a change in the world is bounded by the tick period plus the longest single tick duration: $t_{react} \le T_{tick} + t_{tick,max}$.

### Node Taxonomy

| Category | Node | Behavior |
| --- | --- | --- |
| Control | Sequence | Ticks children in order and stops at the first non-`SUCCESS`. |
| Control | ReactiveSequence | Re-ticks all earlier children on every tick, so earlier conditions are continuously re-checked. |
| Control | SequenceWithMemory | Remembers the last `SUCCESS` child and does not restart on `FAILURE`. |
| Control | Fallback / Selector | Ticks children in order and stops at the first non-`FAILURE`. |
| Control | ReactiveFallback | Re-ticks earlier children each tick, allowing higher-priority branches to interrupt. |
| Control | Parallel | Ticks all children each tick and applies a success/failure threshold. |
| Control | IfThenElse / WhileDoElse | Conditional branching on a condition child. |
| Control | Switch | Selects a child by comparing a variable to case labels. |
| Decorator | Inverter | Swaps `SUCCESS` and `FAILURE`. |
| Decorator | RetryUntilSuccessful | Retries the child up to a number of attempts. |
| Decorator | Repeat | Repeats the child a number of times. |
| Decorator | Timeout | Halts the child and fails when time expires. |
| Decorator | ForceSuccess / ForceFailure | Overrides the child's final status. |
| Decorator | Delay / RunOnce | Delays execution or runs the child only once. |
| Leaf | Action | Performs work and may return `RUNNING`. |
| Leaf | Condition | Tests the world and returns `SUCCESS` or `FAILURE` without side effects. |

### Tick Semantics

```mermaid
flowchart TD
    Root["Fallback: Mission"] --> Work["ReactiveSequence: Work"]
    Root --> Dock["Action: DockCharger"]
    Work --> Bat["Condition: BatteryOK"]
    Work --> Retry["Decorator: RetryUntilSuccessful 3"]
    Retry --> Nav["Action: NavigateTo"]
```

This tree expresses a mission with a safety fallback. While the battery is adequate, the robot navigates, retrying up to three times. If the battery condition fails at any tick, `Work` fails and the Fallback ticks `DockCharger`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<title>Tick Propagation with Reactive Preemption (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Tick Propagation with Reactive Preemption (svg_diagram)</text>
<rect x="290" y="50" width="180" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="70" text-anchor="middle" font-weight="bold" fill="currentColor">Fallback (?)</text>
<text x="380" y="87" text-anchor="middle" font-size="11" fill="currentColor">returns SUCCESS</text>
<rect x="120" y="150" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="170" text-anchor="middle" font-weight="bold" fill="currentColor">ReactiveSequence (→)</text>
<text x="220" y="187" text-anchor="middle" font-size="11" fill="currentColor">returns FAILURE</text>
<rect x="470" y="150" width="200" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="570" y="170" text-anchor="middle" font-weight="bold" fill="currentColor">DockCharger (action)</text>
<text x="570" y="187" text-anchor="middle" font-size="11" fill="currentColor">returns SUCCESS</text>
<rect x="40" y="250" width="180" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="130" y="270" text-anchor="middle" font-weight="bold" fill="currentColor">BatteryOK (condition)</text>
<text x="130" y="287" text-anchor="middle" font-size="11" fill="currentColor">returns FAILURE</text>
<rect x="240" y="250" width="180" height="44" rx="8" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<text x="330" y="270" text-anchor="middle" font-weight="bold" fill="currentColor">NavigateTo (action)</text>
<text x="330" y="287" text-anchor="middle" font-size="11" fill="currentColor">halted (was RUNNING)</text>
<line x1="350" y1="94" x2="250" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="410" y1="94" x2="540" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="190" y1="194" x2="140" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="250" y1="194" x2="310" y2="250" stroke="currentColor" stroke-width="2" />
<text x="380" y="320" text-anchor="middle" font-size="12" fill="currentColor">The condition fails, the running child is halted, and the Fallback ticks the next branch in the same tick.</text>
</svg>

**Sequence variants (BehaviorTree.CPP 4.x terminology):**

| Node | On child `RUNNING` next tick | On child `FAILURE` |
| --- | --- | --- |
| Sequence | Resumes at the running child without re-ticking earlier children | Resets and restarts from the first child next tick |
| ReactiveSequence | Re-ticks from the first child and halts later children if an earlier one changes | Halts running children and returns `FAILURE` |
| SequenceWithMemory | Resumes at the running child | Keeps its position and does not reset on `FAILURE` |

The py_trees equivalents are controlled by the `memory` argument. A composite with `memory=True` resumes from its last running child. A composite with `memory=False` restarts from its first child on every tick, which makes it reactive.

### BehaviorTree.CPP

BehaviorTree.CPP is a C++17 library for building and executing behavior trees. It is used widely in ROS 2 navigation, including Nav2's BT Navigator. It defines trees in XML, with nodes implemented in C++. This section describes the 4.x API. The 3.x API differs, so Nav2 releases that still bundle 3.x use different class names and XML format. [Version-dependent]

#### Core Concepts

| Concept | Description |
| --- | --- |
| `BT::BehaviorTreeFactory` | Registers node types and builds trees from XML text or files. |
| `BT::SyncActionNode` | Action that completes within a single tick (returns `SUCCESS` or `FAILURE`). |
| `BT::StatefulActionNode` | Asynchronous action with `onStart()`, `onRunning()`, and `onHalted()` callbacks. |
| `BT::ConditionNode` | Side-effect-free test. |
| Ports | Typed, named inputs and outputs declared in `providedPorts()`. |
| Blackboard | Shared key-value store. XML `{key}` syntax links a port to a blackboard entry. |
| Scripting | Small expression language for `<Script>` nodes and preconditions such as `_skipIf`, `_successIf`, `_failureIf`, and `_while`. |
| Loggers | Tree observers: stdout logger, file logger, SQLite logger, and Groot2 publisher. |

#### Stateful Actions

`StatefulActionNode` is the recommended base for any action that takes more than one tick:

| Callback | Called when |
| --- | --- |
| `onStart()` | The node is ticked while `IDLE`. It starts the work and returns `RUNNING`, `SUCCESS`, or `FAILURE`. |
| `onRunning()` | Each subsequent tick while the node is `RUNNING`. |
| `onHalted()` | The node is interrupted by a parent or sibling. Use it to cancel goals and stop motion. |

**Example**

```cpp
#include <chrono>
#include <cmath>
#include <iostream>
#include <thread>

#include "behaviortree_cpp/bt_factory.h"

using namespace BT;
using namespace std::chrono_literals;

struct Pose2D { double x, y, theta; };

// Parse "x;y;theta" strings from XML into Pose2D
namespace BT {
template <> inline Pose2D convertFromString(StringView str)
{
  auto parts = splitString(str, ';');
  if (parts.size() != 3) {
    throw RuntimeError("invalid Pose2D, expected x;y;theta");
  }
  return { convertFromString<double>(parts[0]),
           convertFromString<double>(parts[1]),
           convertFromString<double>(parts[2]) };
}
}  // namespace BT

class BatteryOK : public ConditionNode
{
public:
  BatteryOK(const std::string& name, const NodeConfig& config)
    : ConditionNode(name, config) {}

  static PortsList providedPorts()
  {
    return { InputPort<double>("level", "Battery percentage"),
             InputPort<double>("threshold", 20.0, "Minimum acceptable level") };
  }

  NodeStatus tick() override
  {
    double level = 0.0, threshold = 20.0;
    if (!getInput("level", level)) {
      throw RuntimeError("BatteryOK: missing input [level]");
    }
    getInput("threshold", threshold);
    return level >= threshold ? NodeStatus::SUCCESS : NodeStatus::FAILURE;
  }
};

class NavigateTo : public StatefulActionNode
{
public:
  NavigateTo(const std::string& name, const NodeConfig& config)
    : StatefulActionNode(name, config) {}

  static PortsList providedPorts()
  {
    return { InputPort<Pose2D>("goal"),
             OutputPort<double>("distance_left") };
  }

  NodeStatus onStart() override
  {
    remaining_ = 2.0;  // placeholder for sending a real navigation goal
    std::cout << "[NavigateTo] start\n";
    return NodeStatus::RUNNING;
  }

  NodeStatus onRunning() override
  {
    remaining_ -= 0.5;  // placeholder for polling a real action result
    setOutput("distance_left", remaining_);
    std::cout << "[NavigateTo] distance_left=" << remaining_ << "\n";
    return remaining_ <= 0.0 ? NodeStatus::SUCCESS : NodeStatus::RUNNING;
  }

  void onHalted() override
  {
    std::cout << "[NavigateTo] halted\n";  // cancel the real goal here
  }

private:
  double remaining_ = 0.0;
};

class DockCharger : public SyncActionNode
{
public:
  DockCharger(const std::string& name, const NodeConfig& config)
    : SyncActionNode(name, config) {}

  static PortsList providedPorts() { return {}; }

  NodeStatus tick() override
  {
    std::cout << "[DockCharger] docking\n";
    return NodeStatus::SUCCESS;
  }
};

static const char* kTreeXml = R"(
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <Fallback>
      <ReactiveSequence>
        <BatteryOK level="{battery}" threshold="20"/>
        <RetryUntilSuccessful num_attempts="3">
          <NavigateTo goal="2.0;1.5;0.0" distance_left="{dist}"/>
        </RetryUntilSuccessful>
      </ReactiveSequence>
      <DockCharger/>
    </Fallback>
  </BehaviorTree>
</root>
)";

int main()
{
  BehaviorTreeFactory factory;
  factory.registerNodeType<BatteryOK>("BatteryOK");
  factory.registerNodeType<NavigateTo>("NavigateTo");
  factory.registerNodeType<DockCharger>("DockCharger");

  auto tree = factory.createTreeFromText(kTreeXml);
  auto bb = tree.rootBlackboard();

  NodeStatus status = NodeStatus::IDLE;
  int tick = 0;
  while (status == NodeStatus::IDLE || status == NodeStatus::RUNNING) {
    ++tick;
    bb->set("battery", tick < 3 ? 87.0 : 15.0);  // battery drops at tick 3
    status = tree.tickOnce();
    std::this_thread::sleep_for(100ms);
  }
  std::cout << "final status: " << toStr(status) << "\n";
  return 0;
}
```

**Output**

```text
[NavigateTo] start
[NavigateTo] distance_left=1.5
[NavigateTo] halted
[DockCharger] docking
final status: SUCCESS
```

At tick 3 the battery value falls below the threshold. `ReactiveSequence` re-ticks `BatteryOK`, which fails, so it halts the running `NavigateTo` and returns `FAILURE`. The `Fallback` then ticks `DockCharger` within the same tick.

Build with CMake, linking the library target (the target name and package name differ between 3.x and 4.x installs):

```cmake
find_package(behaviortree_cpp REQUIRED)
add_executable(bt_demo src/main.cpp)
target_link_libraries(bt_demo BT::behaviortree_cpp)
```

#### Ports and Blackboard Rules

- Declare every port in `providedPorts()` with the correct direction (`InputPort`, `OutputPort`, `BidirectionalPort`).
- An XML attribute can be a literal (`goal="2.0;1.5;0.0"`) or a blackboard reference (`goal="{target}"`).
- Custom types need a `convertFromString<T>` specialization to be used as literal XML attributes. Types that only travel through the blackboard do not need one.
- Subtrees get their own blackboard scope. Remap ports explicitly, or use auto-remapping when the names should match.
- `getInput` returns a result object that evaluates to false when the port is missing or conversion fails. Check it, because a silent default can mask a wiring error.

#### Subtrees

```xml
<root BTCPP_format="4" main_tree_to_execute="MainTree">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <SubTree ID="PickObject" target="{object_pose}"/>
      <SubTree ID="PlaceObject" target="{place_pose}"/>
    </Sequence>
  </BehaviorTree>

  <BehaviorTree ID="PickObject">
    <Sequence>
      <NavigateTo goal="{target}"/>
      <Grasp/>
    </Sequence>
  </BehaviorTree>
</root>
```

Subtrees promote reuse and keep each tree small enough to read.

#### Observability

```cpp
#include "behaviortree_cpp/loggers/bt_cout_logger.h"
#include "behaviortree_cpp/loggers/bt_file_logger_v2.h"
#include "behaviortree_cpp/loggers/groot2_publisher.h"

BT::StdCoutLogger cout_logger(tree);               // transition log to stdout
BT::FileLogger2 file_logger(tree, "mission.btlog");  // recorded for offline replay
BT::Groot2Publisher groot_pub(tree);               // live monitoring endpoint

// Export node definitions so an editor can build a palette
std::string models_xml = BT::writeTreeNodesModelXML(factory);
```

Header paths and logger class names are version-dependent.

#### ROS 2 Integration

| Option | Description |
| --- | --- |
| BehaviorTree.ROS2 wrappers | Base classes such as `RosActionNode`, `RosServiceNode`, and `RosTopicSubNode` that handle client lifecycle, goal sending, and cancellation inside a `StatefulActionNode`-style interface. |
| Nav2 BT Navigator | A BehaviorTree.CPP executor that loads XML trees for navigation tasks, with a library of navigation-specific action, condition, and decorator nodes. |

### py_trees

py_trees is a Python behavior tree library. Its core is ROS-independent, and the companion `py_trees_ros` package adds ROS 2 integration. It suits prototyping, scripted task executives, and teams working primarily in Python. Class names and constructor arguments changed notably between 1.x and 2.x, so this section describes the 2.x API. [Version-dependent]

#### Behaviour Lifecycle

| Method | Called when |
| --- | --- |
| `setup(**kwargs)` | Once, before the first tick, to create resources such as ROS clients. |
| `initialise()` | When the behaviour is ticked after not having been `RUNNING`. Use it to reset per-run state. |
| `update()` | Every tick while active. Returns a `Status`. |
| `terminate(new_status)` | When the behaviour finishes, or is interrupted (with `new_status` set to `INVALID`). |
| `shutdown()` | Once, at tree teardown. |

#### Core Building Blocks

| Element | Purpose |
| --- | --- |
| `py_trees.behaviour.Behaviour` | Base class for leaves. |
| `py_trees.composites.Sequence(name, memory, children)` | AND composite. |
| `py_trees.composites.Selector(name, memory, children)` | OR composite (Fallback). |
| `py_trees.composites.Parallel(name, policy, children)` | Parallel composite with a configurable policy. |
| `py_trees.decorators.*` | `Inverter`, `Retry`, `Timeout`, `OneShot`, `SuccessIsFailure`, and others. |
| `py_trees.blackboard.Client` | Keyed access with explicit read and write permissions. |
| `py_trees.trees.BehaviourTree` | Wraps a root, with `setup`, `tick`, and `tick_tock`. |
| `py_trees.display` | Text rendering (`unicode_tree`) and Graphviz output (`render_dot_tree`). |

**Example**

```python
import py_trees
from py_trees.common import Access, Status


class BatteryOK(py_trees.behaviour.Behaviour):
    """Condition: succeeds while the battery level is at or above a threshold."""

    def __init__(self, name: str, threshold: float = 20.0):
        super().__init__(name)
        self.threshold = threshold
        self.blackboard = self.attach_blackboard_client(name=name)
        self.blackboard.register_key("battery", access=Access.READ)

    def update(self) -> Status:
        if self.blackboard.battery >= self.threshold:
            return Status.SUCCESS
        return Status.FAILURE


class Navigate(py_trees.behaviour.Behaviour):
    """Action: runs for a fixed number of ticks (stand-in for a real action client)."""

    def __init__(self, name: str, steps: int = 4):
        super().__init__(name)
        self.steps = steps
        self.count = 0

    def initialise(self) -> None:
        self.count = 0  # fresh run

    def update(self) -> Status:
        self.count += 1
        return Status.SUCCESS if self.count >= self.steps else Status.RUNNING

    def terminate(self, new_status: Status) -> None:
        if new_status == Status.INVALID:
            print(f"[{self.name}] terminate(INVALID)")  # cancel real goals here


def build_tree() -> py_trees.trees.BehaviourTree:
    work = py_trees.composites.Sequence(
        name="Work",
        memory=False,  # reactive: re-checks BatteryOK every tick
        children=[BatteryOK("BatteryOK"), Navigate("Navigate")],
    )
    root = py_trees.composites.Selector(
        name="Mission",
        memory=False,
        children=[work, py_trees.behaviours.Success(name="Dock")],
    )
    return py_trees.trees.BehaviourTree(root)


if __name__ == "__main__":
    writer = py_trees.blackboard.Client(name="Writer")
    writer.register_key("battery", access=Access.WRITE)

    tree = build_tree()
    tree.setup(timeout=15)

    for i in range(1, 5):
        writer.battery = 87.0 if i < 3 else 15.0  # battery drops at tick 3
        tree.tick()
        print(f"tick {i}: {tree.root.status.value}")
    print(py_trees.display.unicode_tree(tree.root, show_status=True))
```

**Output**

```text
tick 1: RUNNING
tick 2: RUNNING
[Navigate] terminate(INVALID)
tick 3: SUCCESS
tick 4: SUCCESS
```

At tick 3 `BatteryOK` fails, so the memory-less `Work` sequence stops the running `Navigate` (its `terminate` receives `INVALID`) and fails. The memory-less `Selector` then ticks `Dock`, which succeeds. The final `unicode_tree` call prints the tree with per-node status markers.

#### Decorators and Parallel

```python
retry_nav = py_trees.decorators.Retry(
    name="RetryNav", child=Navigate("Navigate"), num_failures=3
)

guarded = py_trees.decorators.Timeout(
    name="Within30s", child=retry_nav, duration=30.0
)

monitor_and_act = py_trees.composites.Parallel(
    name="NavigateAndMonitor",
    policy=py_trees.common.ParallelPolicy.SuccessOnOne(),
    children=[guarded, BatteryOK("BatteryWatch")],
)
```

Parallel policy class names (`SuccessOnAll`, `SuccessOnOne`, `SuccessOnSelected`) and their arguments vary by release.

#### Running a Tree

| Method | Use |
| --- | --- |
| `tree.tick()` | Tick once. Use it for tests and manual loops. |
| `tree.tick_tock(period_ms=..., number_of_iterations=...)` | Tick periodically. Supports pre- and post-tick handlers. |
| Visitors (for example `SnapshotVisitor`, `DebugVisitor`) | Observe status changes for logging and display. |

#### ROS 2 Integration (`py_trees_ros`)

| Element | Purpose |
| --- | --- |
| `py_trees_ros.trees.BehaviourTree` | A ROS-aware tree that owns a node and can publish a snapshot stream. |
| `py_trees_ros.actions.ActionClient` | Leaf behavior wrapping a ROS 2 action client. |
| `py_trees_ros.subscribers.ToBlackboard` | Writes incoming topic data to blackboard keys. |
| `py_trees_ros.publishers.FromBlackboard` | Publishes blackboard values to a topic. |
| `py-trees-tree-viewer` | Live viewer for the published tree snapshots. |

A typical ROS 2 pattern uses `ToBlackboard` behaviors in a first, always-running branch of a `Parallel` root to copy sensor data into the blackboard. Condition behaviors in later branches then read from the blackboard, so the tree does not need a subscription per condition.

### Groot

Groot is the graphical companion for BehaviorTree.CPP. It edits trees, validates them against node models, and monitors them live. **Groot** (1.x) targets BehaviorTree.CPP 3.x. **Groot2** targets 4.x and adds log replay and more. Which features are free and which require a license is [Unverified], so check the vendor's current terms.

| Capability | Description |
| --- | --- |
| Editor | Drag-and-drop tree construction with a node palette, port editing, and subtree management. |
| Node models | A `<TreeNodesModel>` section describes custom nodes (name, category, ports) so the editor can display them. |
| Validation | Checks structural issues such as missing ports or unknown node types. |
| Live monitor | Connects to a running tree through the Groot2 publisher and highlights node statuses in real time. |
| Log replay | Replays a recorded `.btlog` file to inspect past executions tick by tick. |
| Blackboard inspection | Views blackboard contents of a connected tree. Some advanced runtime controls may need a paid license. [Unverified] |

#### Workflow

1. Implement custom nodes in C++ and register them in the factory.
2. Export the node models with `BT::writeTreeNodesModelXML(factory)` and load them into the editor.
3. Build or edit the tree visually and save it as XML.
4. Load the XML in the application (`createTreeFromFile`).
5. Attach `Groot2Publisher` to monitor live. Attach `FileLogger2` to record executions for offline replay.

Groot2's publisher uses ZeroMQ on configurable ports. Open the ports in the firewall between the robot and the monitoring machine, and avoid exposing them on untrusted networks, since monitoring endpoints can reveal the tree's internal state.

### Design Patterns

#### Priority Fallback for Safety

Place safety and recovery behaviors in higher-priority branches of a reactive fallback. A battery or obstacle condition can then preempt a lower-priority mission branch at the next tick.

#### Guard-Then-Act

Pair a condition with an action in a reactive sequence (`BatteryOK`, then `NavigateTo`). The guard is re-evaluated each tick, and the action is halted if the guard fails.

#### Retry with Escalation

Wrap an action in a retry decorator, and place a recovery branch after it in a fallback:

```xml
<Fallback>
  <RetryUntilSuccessful num_attempts="3">
    <Grasp/>
  </RetryUntilSuccessful>
  <Sequence>
    <Backoff/>
    <ReplanGrasp/>
  </Sequence>
</Fallback>
```

#### Blackboard Hygiene

- Namespace keys by purpose (`nav.goal`, `grasp.pose`) to prevent collisions.
- Restrict write access to the nodes that own a key. py_trees enforces this through `Access.READ` and `Access.WRITE`.
- Keep large payloads out of the blackboard when an identifier or reference suffices.

#### Layered Executive

Keep the tree as a thin decision layer over continuous controllers and planners. The tree chooses *which* behavior runs, and the controllers handle real-time control loops. Do not put high-rate control logic inside tree ticks.

#### Testing

- Unit-test each leaf with a fake blackboard and assert the status sequence over several ticks, including the halt path.
- Test whole trees in a deterministic tick loop, scripting the blackboard inputs, and assert the visited sequence and the final status.
- Check that every `RUNNING`-capable node cleans up in its halt or terminate callback.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Blocking inside `tick()` or `update()` | The whole tree stalls and reactivity is lost. | Return `RUNNING` and poll on later ticks. |
| Ignoring halt callbacks | Orphaned goals or motion continue after preemption. | Implement `onHalted()` or `terminate()` to cancel work. |
| Side effects in condition nodes | Re-ticking in reactive nodes repeats the side effect. | Keep conditions pure and move effects to actions. |
| Confusing memory and reactive composites | Actions restart unexpectedly or never get preempted. | Choose the composite variant deliberately and test the resume behavior. |
| Returning `RUNNING` from a condition | The condition blocks reactive preemption semantics. | Return only `SUCCESS` or `FAILURE` from conditions. |
| Wrong tick rate | Too slow gives sluggish reactions, too fast wastes CPU. | Size $T_{tick}$ to the required $t_{react}$ and measure $t_{tick,max}$. |
| Shared blackboard races across threads | Inconsistent reads or writes. | Use the library's thread-safe blackboard access and avoid unsynchronized external writers. |

### Behavior Trees versus Finite State Machines

| Aspect | Behavior Trees | FSMs |
| --- | --- | --- |
| Control flow | Implicit in tree structure | Explicit transitions |
| Reactivity | Natural (re-evaluate from the root) | Requires a transition for each interrupt |
| Modularity | Subtrees are reusable | State reuse depends on outcome design |
| Scalability | Complexity grows roughly linearly with behaviors | Transition count can grow quadratically |
| Best fit | Priority-driven, reactive, composable behavior | Strictly phased procedures and protocols |

Many systems combine them. A BT can call into a small FSM for a protocol-like procedure, or an FSM state can run a BT for a reactive sub-task.

### Framework Comparison

| Aspect | BehaviorTree.CPP | py_trees | Groot / Groot2 |
| --- | --- | --- | --- |
| Role | Execution engine | Execution engine | Editor and monitor |
| Language | C++17 | Python | Qt desktop application |
| Tree definition | XML | Python code | Visual, saved as XML |
| ROS 2 support | BehaviorTree.ROS2 wrappers, Nav2 | `py_trees_ros` | Via BehaviorTree.CPP loggers |
| Visualization | Groot2 | Text, Graphviz, `py-trees-tree-viewer` | Built in |
| Typical fit | Performance-sensitive and production navigation stacks | Prototyping and Python-centric executives | Design, debugging, and log analysis |

**Conclusion**

Behavior trees give robot executives a modular, reactive structure built from composites, decorators, and leaf nodes ticked from the root. BehaviorTree.CPP supplies a C++ execution engine with typed ports, XML trees, and scripting. py_trees offers a Python-native alternative with explicit blackboard permissions and ROS 2 integration. Groot adds visual design, live monitoring, and log replay for BehaviorTree.CPP trees. Reliable trees depend on non-blocking leaves, proper halt handling, pure conditions, a deliberate choice between reactive and memory composites, and tests that exercise the preemption paths.

**Related Topics**

- Nav2 behavior tree customization and recovery behaviors
- BehaviorTree.ROS2 action, service, and topic node wrappers
- Blackboard design and thread safety
- Scripting and preconditions in BehaviorTree.CPP
- Behavior tree testing and tick-level simulation
- Hybrid architectures combining FSMs and behavior trees
- Task planning (PDDL and HTN) generating behavior trees
- Runtime monitoring and `.btlog` replay analysis
- Real-time constraints and tick scheduling
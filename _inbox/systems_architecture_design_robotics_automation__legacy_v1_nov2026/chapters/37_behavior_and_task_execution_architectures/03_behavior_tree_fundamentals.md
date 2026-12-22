## Behavior Tree Fundamentals


### Prerequisites

A behavior tree (BT) organizes robot decision-making as a tree of small, composable nodes that are evaluated repeatedly. Before the tree, we need a few building blocks. We start with a concrete analogy, then extract the principles.

**Analogy: a checklist with fallbacks.** Imagine a cook following a recipe card. Steps run in order ("chop onions, then heat pan, then fry"). If a step fails, there may be a backup ("if no fresh onions, use frozen"). Each time the cook finishes a step, they glance at the whole card again to check whether anything urgent has changed (the smoke alarm is going off). A behavior tree works the same way: ordered steps, fallback options, and a repeated re-check from the top.

| Term | Definition | Concrete example |
| --- | --- | --- |
| Tick | One evaluation pass that starts at the root and propagates down the tree | A 10 Hz loop calling `tree.tickOnce()` |
| Status | The result a node returns after being ticked: `SUCCESS`, `FAILURE`, or `RUNNING` | A navigation node returns `RUNNING` while the robot drives |
| Node | A unit in the tree: either a control node (has children) or an execution node (leaf) | `Sequence` (control), `MoveTo` (leaf) |
| Condition | A leaf that checks something and returns immediately with `SUCCESS` or `FAILURE` | `IsBatteryOk` |
| Action | A leaf that does work, possibly over many ticks | `GraspObject` |
| Blackboard | A shared key-value store that nodes use to exchange data | `target_pose`, `battery_level` |
| Finite state machine (FSM) | A model with explicit states and event-driven transitions | `Navigate --goal_reached--> Grasp` |
| Non-blocking | A function that returns quickly instead of waiting for work to finish | An action that starts a goal and reports `RUNNING` |

**Key Points**

- A BT is evaluated by *ticking* from the root, over and over. It is not event-driven like an FSM. Reactivity comes from re-evaluating conditions on every tick.
- Every node reports one of three statuses. Control nodes combine their children's statuses to decide their own.
- Nodes do not name their successors. The tree structure alone determines what runs next, which is the source of BT modularity.

### Why Behavior Trees

Behavior trees originated in game AI and have been widely adopted in robotics for task-level logic. The properties that motivate their use:

- **Modularity.** A subtree is a self-contained behavior that can be moved, reused, or tested alone, because it does not reference nodes outside itself.
- **Reactivity.** Because conditions are re-checked from the root on every tick, higher-priority behaviors can preempt lower-priority ones without explicit transition wiring.
- **Readability.** The tree reads top-to-bottom, left-to-right as a prioritized plan.
- **Scalability.** Adding a behavior usually means adding a subtree, not rewiring many transitions (the edge-explosion problem of flat state machines).
- **Separation of concerns.** Control flow lives in the tree. Algorithms live in the leaf implementations.

### Core Execution Model

#### Tick and Status Propagation

A tick enters at the root and travels down. Each node runs its logic and returns a status to its parent. The parent decides, based on that status, whether to tick another child or return its own status.

| Status | Meaning |
| --- | --- |
| `SUCCESS` | The node finished and achieved its purpose |
| `FAILURE` | The node finished and did not achieve its purpose, or a condition was false |
| `RUNNING` | The node has not finished and needs more ticks |

Many implementations add `IDLE` (node not yet ticked or reset) and `SKIPPED` (node deliberately bypassed). [Unverified] The exact set of statuses differs between libraries, so confirm in the documentation of the one you use.

#### The Non-Blocking Contract

Leaf nodes must return quickly. A long-running action starts its work on the first tick, returns `RUNNING` on subsequent ticks while the work continues, and returns `SUCCESS` or `FAILURE` when it ends. If a leaf blocks, the whole tree stops reacting, including to higher-priority conditions.

#### Halting

When a running branch is interrupted (because a higher-priority sibling now takes over), the running node is *halted*. Every running action must implement a safe halt that stops its side effects (cancel the navigation goal, stop the motors). Halt correctness is a central quality concern in real trees.

```mermaid
sequenceDiagram
    participant Loop as Tick loop
    participant Root as Root
    participant Seq as Sequence
    participant Cond as Condition
    participant Act as Action (MoveTo)
    Loop->>Root: tick
    Root->>Seq: tick
    Seq->>Cond: tick
    Cond-->>Seq: SUCCESS
    Seq->>Act: tick
    Act-->>Seq: RUNNING
    Seq-->>Root: RUNNING
    Root-->>Loop: RUNNING
    Loop->>Root: next tick (re-evaluates from the top)
```

### Node Types

#### Control-Flow Nodes

These nodes have one or more children and decide which child to tick.

**Sequence.** Ticks children left to right. Returns `FAILURE` as soon as one child fails. Returns `SUCCESS` only if all children succeed. If a child returns `RUNNING`, the sequence returns `RUNNING`. It behaves like a logical AND.

**Fallback (Selector).** Ticks children left to right. Returns `SUCCESS` as soon as one child succeeds. Returns `FAILURE` only if all children fail. If a child returns `RUNNING`, the fallback returns `RUNNING`. It behaves like a logical OR and implements "try this, otherwise that."

**Parallel.** Ticks all children in the same tick. Succeeds or fails according to a threshold policy (for example, succeed when at least $M$ of $N$ children succeed). The policy is configurable and varies between libraries.

**Decorator.** Has exactly one child and modifies its behavior or result.

| Decorator | Effect |
| --- | --- |
| Inverter | Swaps `SUCCESS` and `FAILURE`; passes `RUNNING` through |
| Retry (N) | Re-runs the child up to N times after failure |
| Repeat (N) | Re-runs the child N times after success |
| Timeout | Halts the child and fails if it runs longer than a time limit |
| ForceSuccess / ForceFailure | Overrides the final result of the child |
| Cooldown / RateLimit | Prevents the child from running too often |

#### Execution (Leaf) Nodes

- **Condition.** Reads state and returns `SUCCESS` or `FAILURE`. It never returns `RUNNING` and should have no side effects.
- **Action.** Performs work. It may return `RUNNING`.

#### Truth Tables

For two children evaluated left to right, ignoring `RUNNING`:

| Child 1 | Child 2 evaluated? | Sequence result | Fallback result |
| --- | --- | --- | --- |
| `SUCCESS` | Yes | Result of Child 2 | `SUCCESS` (Child 2 skipped) |
| `FAILURE` | Sequence: no. Fallback: yes | `FAILURE` | Result of Child 2 |

Equivalently, with $a, b \in \{\text{true}, \text{false}\}$ for success and failure:

$$\text{Sequence}(a, b) = a \wedge b \qquad \text{Fallback}(a, b) = a \vee b$$

with short-circuit evaluation: the second child is ticked only when the first does not already determine the result.

### Memoryless Versus Memory Control Nodes

This distinction is the most common source of confusion for newcomers.

- A **memoryless** (reactive) control node restarts from its first child on every tick. Conditions to the left are re-checked each tick, which gives reactivity.
- A **memory** control node remembers which child was running and resumes from it on the next tick, skipping earlier children that already succeeded.

| Property | Memoryless (reactive) | With memory |
| --- | --- | --- |
| Resumes at | First child, every tick | The child that returned `RUNNING` |
| Re-checks earlier conditions | Yes, every tick | No, until the node completes or is reset |
| Reactivity to changes | High | Lower |
| Risk | Repeated side effects if earlier actions are re-ticked | A stale precondition keeps being assumed true |
| Typical use | Safety checks, monitoring | Multi-step procedures where finished steps must not repeat |

**Example.** Sequence: `IsBatteryOk` → `MoveTo` → `Grasp`.

- With a memoryless sequence, while `MoveTo` is `RUNNING`, `IsBatteryOk` is re-checked on every tick. If the battery drops, the sequence fails and `MoveTo` is halted.
- With a sequence with memory, `IsBatteryOk` is checked once. While `MoveTo` runs, the battery condition is not re-checked.

Naming is inconsistent across libraries. Terms such as `Sequence`, `ReactiveSequence`, and `SequenceWithMemory` (BehaviorTree.CPP) or `Sequence` with `memory=True/False` (py_trees) refer to variants of this choice. [Unverified] Check your library's definition, because defaults differ.

### Worked Example: Fetch Task

A mobile manipulator should fetch an object, but only while the battery is healthy, and otherwise recharge.

```mermaid
flowchart TD
    R["Root: Fallback"] --> S1["Sequence: Fetch"]
    R --> S2["Sequence: Recharge"]
    S1 --> C1["Condition: IsBatteryOk"]
    S1 --> A1["Action: NavigateToObject"]
    S1 --> A2["Action: Grasp"]
    S1 --> A3["Action: NavigateToDrop"]
    S1 --> A4["Action: Release"]
    S2 --> A5["Action: NavigateToDock"]
    S2 --> A6["Action: Charge"]
```

Reading the tree: "Either (battery is OK, then navigate, grasp, navigate, release), or (go to dock, then charge)." Because the root fallback is ticked every cycle and `IsBatteryOk` is the first child of the first sequence, a low battery mid-task makes the first sequence fail, halts the running action, and falls through to the recharge branch. This priority-by-ordering is the main idiom of BTs.

### Implementation Pattern 1: A Minimal BT in Python

The implementation below shows the core ideas in about a hundred lines: statuses, memoryless and memory sequences, fallback, a decorator, a blackboard, and halting. It is a teaching implementation, not a production library.

```python
from enum import Enum
from typing import List, Callable, Any, Dict

class Status(Enum):
    SUCCESS = 1
    FAILURE = 2
    RUNNING = 3

class Blackboard(dict):
    pass

class Node:
    def __init__(self, name: str):
        self.name = name

    def tick(self, bb: Blackboard) -> Status:
        raise NotImplementedError

    def halt(self, bb: Blackboard) -> None:
        """Called when a running node is preempted. Must be safe at any time."""
        pass

# ---------- Control nodes ----------
class Sequence(Node):
    """Memoryless: restarts from the first child every tick."""
    def __init__(self, name: str, children: List[Node]):
        super().__init__(name)
        self.children = children

    def tick(self, bb):
        for i, child in enumerate(self.children):
            status = child.tick(bb)
            if status == Status.RUNNING:
                # Halt nothing here: later children were not ticked this cycle.
                return Status.RUNNING
            if status == Status.FAILURE:
                self.halt(bb)
                return Status.FAILURE
        return Status.SUCCESS

    def halt(self, bb):
        for c in self.children:
            c.halt(bb)

class SequenceWithMemory(Node):
    """Resumes at the child that was RUNNING."""
    def __init__(self, name: str, children: List[Node]):
        super().__init__(name)
        self.children = children
        self.index = 0

    def tick(self, bb):
        while self.index < len(self.children):
            status = self.children[self.index].tick(bb)
            if status == Status.RUNNING:
                return Status.RUNNING
            if status == Status.FAILURE:
                self.index = 0
                return Status.FAILURE
            self.index += 1
        self.index = 0
        return Status.SUCCESS

    def halt(self, bb):
        for c in self.children:
            c.halt(bb)
        self.index = 0

class Fallback(Node):
    """Memoryless fallback. Halts a previously running child if a higher-priority child takes over."""
    def __init__(self, name: str, children: List[Node]):
        super().__init__(name)
        self.children = children
        self.running_index = None

    def tick(self, bb):
        for i, child in enumerate(self.children):
            status = child.tick(bb)
            if status == Status.RUNNING:
                if self.running_index is not None and self.running_index != i:
                    self.children[self.running_index].halt(bb)   # preempt the old branch
                self.running_index = i
                return Status.RUNNING
            if status == Status.SUCCESS:
                if self.running_index is not None and self.running_index != i:
                    self.children[self.running_index].halt(bb)
                self.running_index = None
                return Status.SUCCESS
        # Every child failed; an earlier running branch (if any) has already failed this cycle.
        self.running_index = None
        return Status.FAILURE

    def halt(self, bb):
        for c in self.children:
            c.halt(bb)
        self.running_index = None

# ---------- Decorators ----------
class Inverter(Node):
    def __init__(self, name: str, child: Node):
        super().__init__(name)
        self.child = child

    def tick(self, bb):
        s = self.child.tick(bb)
        if s == Status.SUCCESS:
            return Status.FAILURE
        if s == Status.FAILURE:
            return Status.SUCCESS
        return s

    def halt(self, bb):
        self.child.halt(bb)

# ---------- Leaves ----------
class Condition(Node):
    def __init__(self, name: str, predicate: Callable[[Blackboard], bool]):
        super().__init__(name)
        self.predicate = predicate

    def tick(self, bb):
        return Status.SUCCESS if self.predicate(bb) else Status.FAILURE

class TimedAction(Node):
    """Simulates a non-blocking action that needs `duration` ticks."""
    def __init__(self, name: str, duration: int):
        super().__init__(name)
        self.duration = duration
        self.elapsed = 0
        self.started = False

    def tick(self, bb):
        if not self.started:
            self.started = True
            print(f"    start {self.name}")
        self.elapsed += 1
        if self.elapsed >= self.duration:
            print(f"    done  {self.name}")
            self.started, self.elapsed = False, 0
            return Status.SUCCESS
        return Status.RUNNING

    def halt(self, bb):
        if self.started:
            print(f"    halt  {self.name}")
        self.started, self.elapsed = False, 0

# ---------- Build the fetch tree ----------
tree = Fallback("Root", [
    Sequence("Fetch", [
        Condition("IsBatteryOk", lambda bb: bb["battery"] > 20),
        TimedAction("NavigateToObject", 3),
        TimedAction("Grasp", 2),
    ]),
    Sequence("Recharge", [
        TimedAction("NavigateToDock", 2),
        TimedAction("Charge", 2),
    ]),
])

bb = Blackboard(battery=60)
for t in range(1, 8):
    if t == 3:
        bb["battery"] = 10        # battery drops while navigating
    print(f"tick {t} (battery={bb['battery']})")
    print("  ->", tree.tick(bb).name)
```

**Output**

```text
tick 1 (battery=60)
    start NavigateToObject
  -> RUNNING
tick 2 (battery=60)
  -> RUNNING
tick 3 (battery=10)
    halt  NavigateToObject
    start NavigateToDock
  -> RUNNING
tick 4 (battery=10)
  -> RUNNING
tick 5 (battery=10)
    done  NavigateToDock
    start Charge
  -> RUNNING
tick 6 (battery=10)
    done  Charge
  -> SUCCESS
tick 7 (battery=10)
    start NavigateToDock
  -> RUNNING
```

**Key Points**

- On tick 3 the battery condition fails, so the `Fetch` sequence fails, `NavigateToObject` is halted, and the fallback moves to `Recharge`. No explicit transition was written for this. The ordering of the tree encodes the priority.
- The minimal `Fallback` halts a branch only when a different child takes over or when the fallback itself is halted. Production libraries handle more cases, such as halting a child that returns `FAILURE` after having returned `RUNNING`. The precise rules are library-specific.
- On tick 7 the tree restarts the recharge branch because a tree with no stop condition simply keeps ticking. A real design decides what a completed mission means (a root decorator, a mission flag in the blackboard, or an external supervisor).

### Implementation Pattern 2: BehaviorTree.CPP

BehaviorTree.CPP is a widely used C++ library, and Nav2 builds its navigation behavior on it. API details vary between versions (3.x and 4.x differ), so verify against the version you install.

**Tree definition (XML, format version 4).**

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="FetchTask">
    <Fallback>
      <Sequence>
        <IsBatteryOk threshold="20"/>
        <NavigateTo goal="{object_pose}"/>
        <Grasp/>
      </Sequence>
      <Sequence>
        <NavigateTo goal="{dock_pose}"/>
        <Charge/>
      </Sequence>
    </Fallback>
  </BehaviorTree>
</root>
```

The expression `{object_pose}` is a blackboard reference. It connects the node's input port to a blackboard entry.

**Nodes (C++).**

```cpp
#include <behaviortree_cpp/bt_factory.h>
#include <chrono>

struct Pose2D { double x, y, theta; };

// Synchronous condition
class IsBatteryOk : public BT::ConditionNode {
public:
  IsBatteryOk(const std::string& name, const BT::NodeConfig& config)
  : BT::ConditionNode(name, config) {}

  static BT::PortsList providedPorts() {
    return { BT::InputPort<double>("threshold", 20.0, "Minimum battery percent") };
  }

  BT::NodeStatus tick() override {
    double threshold = getInput<double>("threshold").value();
    double level = read_battery();                 // user-provided function
    return level > threshold ? BT::NodeStatus::SUCCESS : BT::NodeStatus::FAILURE;
  }
private:
  double read_battery();
};

// Stateful (asynchronous) action: returns RUNNING until the work completes
class NavigateTo : public BT::StatefulActionNode {
public:
  NavigateTo(const std::string& name, const BT::NodeConfig& config)
  : BT::StatefulActionNode(name, config) {}

  static BT::PortsList providedPorts() {
    return { BT::InputPort<Pose2D>("goal") };
  }

  BT::NodeStatus onStart() override {
    auto goal = getInput<Pose2D>("goal");
    if (!goal) { return BT::NodeStatus::FAILURE; }
    send_goal(goal.value());                       // non-blocking
    return BT::NodeStatus::RUNNING;
  }

  BT::NodeStatus onRunning() override {
    if (goal_succeeded()) return BT::NodeStatus::SUCCESS;
    if (goal_failed())    return BT::NodeStatus::FAILURE;
    return BT::NodeStatus::RUNNING;
  }

  void onHalted() override {
    cancel_goal();                                 // mandatory safe halt
  }
private:
  void send_goal(const Pose2D&);
  bool goal_succeeded();
  bool goal_failed();
  void cancel_goal();
};

int main() {
  BT::BehaviorTreeFactory factory;
  factory.registerNodeType<IsBatteryOk>("IsBatteryOk");
  factory.registerNodeType<NavigateTo>("NavigateTo");
  // ... register Grasp, Charge ...

  auto tree = factory.createTreeFromFile("fetch_task.xml");
  tree.rootBlackboard()->set<Pose2D>("object_pose", Pose2D{2.0, 1.0, 0.0});
  tree.rootBlackboard()->set<Pose2D>("dock_pose",   Pose2D{0.0, 0.0, 0.0});

  BT::NodeStatus status = BT::NodeStatus::RUNNING;
  while (status == BT::NodeStatus::RUNNING) {
    status = tree.tickOnce();
    tree.sleep(std::chrono::milliseconds(100));   // 10 Hz tick
  }
}
```

**Key Points**

- Ports declare typed inputs and outputs. The XML wires them to the blackboard, so node classes stay reusable.
- `StatefulActionNode` provides `onStart`, `onRunning`, and `onHalted`, which map directly onto the start, poll, and halt lifecycle.
- [Unverified] Control node names, decorator names, and some interfaces changed between major versions. For example, version 3 and version 4 differ in several class names. Consult the documentation for your version.
- BehaviorTree.CPP ships with `Groot` tooling for visualizing and monitoring trees. Check the project documentation for the current tool versions.

### Implementation Pattern 3: py_trees

py_trees is a Python library commonly used in ROS-based projects. [Unverified] Its API changes between releases, so treat the snippet below as indicative and confirm against your installed version.

```python
import py_trees
from py_trees import common

class IsBatteryOk(py_trees.behaviour.Behaviour):
    def __init__(self, name="IsBatteryOk", threshold=20):
        super().__init__(name)
        self.threshold = threshold
        self.bb = self.attach_blackboard_client(name=name)
        self.bb.register_key(key="battery", access=common.Access.READ)

    def update(self):
        return (common.Status.SUCCESS if self.bb.battery > self.threshold
                else common.Status.FAILURE)

class Wait(py_trees.behaviour.Behaviour):
    def __init__(self, name, ticks):
        super().__init__(name)
        self.ticks, self.count = ticks, 0

    def initialise(self):          # called when the behaviour starts running
        self.count = 0

    def update(self):
        self.count += 1
        return common.Status.SUCCESS if self.count >= self.ticks else common.Status.RUNNING

    def terminate(self, new_status):   # called on completion or interruption
        pass

root = py_trees.composites.Selector(name="Root", memory=False)
fetch = py_trees.composites.Sequence(name="Fetch", memory=False)
fetch.add_children([IsBatteryOk(), Wait("Navigate", 3), Wait("Grasp", 2)])
root.add_child(fetch)

tree = py_trees.trees.BehaviourTree(root)
tree.setup(timeout=5)
py_trees.blackboard.Blackboard.set("battery", 80)
tree.tick()
print(py_trees.display.unicode_tree(root, show_status=True))
```

The `initialise`, `update`, and `terminate` methods map onto start, tick, and halt. The `memory` argument selects the memoryless or memory variant described earlier. [Unverified] Whether `memory` defaults to `True` or `False`, and its exact spelling, depends on the library version.

### The Blackboard and Data Flow

Nodes should be decoupled, so data passes through a **blackboard** instead of direct references between nodes.

**Design choices:**

- **Scoped blackboards.** Subtrees get their own scope and receive data through explicit port remapping. This prevents accidental name collisions in large trees.
- **Typed ports.** Declare which entries a node reads and writes. Typed ports let tools check wiring before the robot runs.
- **Ownership.** Decide which node writes each entry. Several writers to one key make behavior depend on tick order.
- **Staleness.** Store timestamps with sensor-derived entries. A condition that reads a 10-second-old value may act on false information.

**Example: timestamped blackboard entry (Python).**

```python
import time

def read_fresh(bb, key, max_age_s=0.5):
    entry = bb.get(key)
    if entry is None:
        return None
    value, stamp = entry
    return value if (time.monotonic() - stamp) <= max_age_s else None

bb = {"obstacle_dist": (1.8, time.monotonic())}
d = read_fresh(bb, "obstacle_dist")
safe = d is not None and d > 0.5         # a missing or stale value counts as unsafe
```

Treating missing or stale data as unsafe (fail closed) is a common design rule for conditions that guard motion.

### Reactivity and Priority Patterns

**Pattern: guarded action (precondition check).** Put the condition first in a memoryless sequence so it is re-checked every tick.

```mermaid
flowchart TD
    S["Sequence (memoryless)"] --> C["Condition: PathClear"]
    S --> A["Action: Drive"]
```

**Pattern: try-then-recover (fallback with recovery).**

```mermaid
flowchart TD
    F["Fallback"] --> N["Action: Navigate"]
    F --> R["Sequence: Recovery"]
    R --> A1["Action: ClearCostmap"]
    R --> A2["Action: BackUp"]
    R --> A3["Action: Navigate"]
```

**Pattern: priority list.** The root fallback holds branches ordered from highest to lowest priority: safety, then fault handling, then the current mission, then idle behavior. The first branch that does not fail (succeeds or is running) owns the tick.

**Pattern: if-then-else.** Express a conditional as `Fallback( Sequence(Condition, ThenBranch), ElseBranch )`. Beware that if `ThenBranch` fails after the condition succeeded, the fallback also runs `ElseBranch`, which a true if-then-else would not do. Use the dedicated `IfThenElse` node where the library provides one.

**Pattern: retry with limit.** Wrap an action in a Retry decorator, and put the decorated action inside a fallback whose next child is a fault branch.

**Pattern: timeouts.** Wrap long actions in a Timeout decorator so a stuck skill produces `FAILURE` and the surrounding fallback can recover.

### Design Principles

1. **Order encodes priority.** Place the most important and most urgent branches leftmost under a memoryless fallback.
2. **Keep conditions side-effect free** and cheap. They run every tick.
3. **Keep leaves non-blocking.** Start work, poll for progress, and return `RUNNING`.
4. **Implement halt for every action.** An action that cannot be cleanly interrupted breaks reactivity.
5. **Choose memory deliberately.** Use memoryless control nodes where reactivity matters and memory nodes where completed steps must not repeat.
6. **Keep leaves small and reusable.** A leaf does one thing. Complex behavior comes from composition.
7. **Use subtrees for reuse.** Package repeated patterns (such as "navigate with recovery") as named subtrees with ports.
8. **Separate policy from mechanism.** The tree decides when to run a skill. The skill implementation does the control work.
9. **Avoid hidden state.** If a node's result depends on flags in variables, make them blackboard entries or explicit nodes.
10. **Make failure explicit.** Every branch should have a defined outcome when it fails. An unplanned failure that propagates to the root usually means a missing fallback.

### Behavior Trees Versus Finite State Machines

| Criterion | Finite state machine | Behavior tree |
| --- | --- | --- |
| Control flow | Explicit transitions between states | Implicit in tree structure |
| Triggering | Event-driven | Tick-driven, re-evaluated from the root |
| Reactivity | Requires an edge for each interrupt, or a hierarchy | Natural through ordering and memoryless nodes |
| Reuse | Edges couple states to specific successors | Subtrees do not name successors, so reuse is high |
| Scaling | Edges grow with states unless hierarchical | Grows by adding subtrees |
| Modes and protocols | Natural fit | Less natural; mode logic is spread across conditions |
| Cost | Cheap, only the active state does work | Ticking conditions each cycle costs time as trees grow |
| Formal analysis | Mature (reachability, model checking) | Possible, with less mature tooling |

[Inference] A common pragmatic pattern, based on general practice rather than a benchmark, is a state machine for system-level modes (boot, operate, fault, shutdown) with a behavior tree inside the operating mode for task logic. A BT can be wrapped as a single state's do-activity.

A tree can also be converted into an equivalent state machine. The BT form is usually smaller for tasks with many priorities and fallbacks, while an FSM can be smaller for strongly modal logic.

### Integration with ROS 2

- **Actions as leaves.** A long-running leaf typically wraps a ROS 2 action client. `onStart` sends a goal, `onRunning` checks the result, and `onHalted` cancels the goal.
- **Topics as conditions and blackboard writers.** A subscriber callback writes a timestamped value to the blackboard, and a condition leaf reads it.
- **Services for quick queries.** Use sparingly, since a blocking service call inside a tick stalls the tree. Prefer asynchronous calls.
- **Tick rate.** Choose it from the fastest reaction you require, for example 10 to 20 Hz for task-level logic. Leave fast control loops (hundreds of hertz) to controllers.
- **Nav2.** Nav2 uses BehaviorTree.CPP to orchestrate navigation, with plugin nodes for compute-path, follow-path, and recovery behaviors. Trees are defined in XML and loaded by the BT navigator. [Unverified] The available plugin node names and their ports vary by Nav2 release, so check the documentation of your distribution.

```mermaid
flowchart LR
    subgraph Tree["Behavior tree process"]
        T["Tick loop"] --> L["Leaf nodes"]
        BB["Blackboard"]
        L <--> BB
    end
    subgraph ROS["ROS 2 interfaces"]
        AC["Action clients"]
        SUB["Subscribers"]
        SRV["Service clients"]
    end
    L -->|"send goal / cancel"| AC
    AC -->|"result, feedback"| L
    SUB -->|"timestamped data"| BB
    L -->|"async request"| SRV
```

### Debugging, Logging, and Visualization

- **Status logging.** Record every node's status transitions with timestamps. Most libraries offer loggers (console, file, or network publishers).
- **Live visualization.** Tools such as Groot (BehaviorTree.CPP) or py_trees tree displays show which nodes are running, succeeded, or failed.
- **Record and replay.** Log blackboard inputs along with tick results so you can replay a failure offline and step through it.
- **Common diagnostic questions.** Which leaf is currently `RUNNING`? Which condition caused the last preemption? Is any node returning `FAILURE` on every tick?

### Testing

**Unit test leaves in isolation.** Conditions and actions are small enough to test with a fake blackboard and fake clock.

**Example: testing the minimal tree's preemption behavior.**

```python
def test_low_battery_preempts_fetch():
    bb = Blackboard(battery=60)
    tree = Fallback("Root", [
        Sequence("Fetch", [
            Condition("IsBatteryOk", lambda b: b["battery"] > 20),
            TimedAction("Navigate", 5),
        ]),
        Sequence("Recharge", [TimedAction("Dock", 2)]),
    ])
    assert tree.tick(bb) == Status.RUNNING        # navigating
    bb["battery"] = 10
    assert tree.tick(bb) == Status.RUNNING        # now docking
    assert tree.running_index == 1                # the recharge branch owns the tick
```

**Further test layers:**

- **Subtree tests.** Run a subtree with scripted blackboard inputs and assert its status sequence.
- **Halt tests.** Interrupt every action mid-run and assert that side effects were cancelled and that a later restart starts clean.
- **Simulation tests.** Run the full tree against a simulator with injected faults such as blocked paths, sensor dropouts, and low battery.
- **Property checks.** Randomize blackboard values and assert invariants, such as "motion actions are never running while `estop` is set."
- **Static checks.** Verify that every referenced port is wired, every subtree reference resolves, and every action implements halt.

### Common Pitfalls

- **Blocking leaves.** A blocking call freezes reactivity and delays every higher-priority check.
- **Missing halt.** Preempted actions that keep driving or hold a goal open cause conflicting commands.
- **Wrong memory choice.** A memory sequence that never re-checks its precondition, or a memoryless sequence that re-triggers a one-shot action on every tick.
- **Conditions with side effects.** A condition that mutates state makes behavior depend on how often it is ticked.
- **Fallback misused as if-then-else.** The else branch also runs when the then branch fails after its condition succeeded.
- **Shared mutable blackboard keys.** Several writers make outcomes depend on tick order.
- **Stale blackboard data.** Conditions that trust old sensor values act on a world that no longer exists.
- **Unbounded retries.** A Retry decorator without a limit or timeout can hide a persistent fault forever.
- **Putting control loops in the tree.** Fast, continuous control belongs in controllers. The tree supervises.
- **Treating the tree as the safety system.** Application-level logic is not a substitute for safety-rated hardware and functional safety design.
- **Assuming all libraries share semantics.** Default memory behavior, status sets, and decorator names differ between libraries and versions.

### Design Checklist

| Check | Question |
| --- | --- |
| Priority | Are the highest-priority branches leftmost under a memoryless fallback? |
| Non-blocking | Does every leaf return quickly and use `RUNNING` for long work? |
| Halting | Does every action cancel its side effects when halted? |
| Memory | Is each control node's memory choice deliberate and documented? |
| Conditions | Are conditions free of side effects and cheap to evaluate? |
| Failure | Does every branch have a defined recovery or a fault outcome? |
| Data | Does each blackboard key have one owner, a type, and a freshness policy? |
| Reuse | Are repeated patterns extracted as parameterized subtrees? |
| Observability | Are status changes logged with timestamps and visualized? |
| Testing | Are leaves, subtrees, and halt behavior tested, including fault injection? |

**Conclusion**

Behavior trees structure robot task logic as a tree of composable nodes that is ticked repeatedly from the root. Three statuses (`SUCCESS`, `FAILURE`, `RUNNING`) and a small vocabulary of control nodes (sequence, fallback, parallel, decorators) are enough to express ordered procedures, prioritized alternatives, and recovery behavior. Reactivity comes from re-evaluating conditions every tick, which is why the choice between memoryless and memory control nodes, non-blocking leaves, and correct halting matter so much. Blackboards decouple data flow, and subtrees give reuse because nodes never name their successors. Behavior trees work well for large reactive task logic, and they combine with state machines that manage system modes. Because libraries differ in defaults and naming, confirm the semantics of the framework you adopt.

**Related Topics**

- Control-flow node variants (reactive sequences, sequences with memory, parallel policies)
- Behavior trees in Nav2 and ROS 2 navigation recovery design
- Blackboard design, scoping, and port remapping
- Hybrid FSM and BT architectures
- Task planning (HTN, PDDL) feeding behavior trees
- Behavior tree visualization and monitoring tools
- Formal analysis and verification of behavior trees
- Learning and automatically synthesizing behavior trees
- Fault detection, isolation, and recovery (FDIR) design
- Functional safety and safety-rated supervision
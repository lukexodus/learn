## Blackboards and Shared World State


### Overview

A **blackboard** is a shared, structured memory through which independent software components exchange data without calling each other directly. In robotics and automation it is the common substrate beneath behavior trees, mission executives, task planners, and perception pipelines. A **shared world state** is the subset of that memory representing the system's current knowledge of itself and its environment: object poses, robot status, task progress, resource availability, and so on.

The pattern decouples **control flow** (which behavior runs next) from **data flow** (what information behaviors consume and produce). This decoupling is why blackboards are the default data-sharing mechanism in behavior-tree frameworks such as BehaviorTree.CPP, py_trees, and the Nav2 BT Navigator.

**Key Points**

- A blackboard is a shared data space plus a set of independent contributors (knowledge sources) plus a control policy.
- A world state is a *semantic* use of a blackboard: entries carry meaning, uncertainty, timestamps, and ownership.
- The blackboard trades explicit interfaces for loose coupling, so schema discipline, ownership rules, and staleness handling become your responsibility.
- Not every datum belongs on the blackboard: high-rate streams, safety-critical interlocks, and large payloads usually need other channels.

### Historical Background and Core Pattern

The blackboard architecture originates in the **Hearsay-II** speech-understanding system (Carnegie Mellon University, 1970s). Independent *knowledge sources* (acoustic, lexical, syntactic) opportunistically read hypotheses from, and posted refined hypotheses to, a shared *blackboard*. A scheduler decided which knowledge source to activate next.

The classic pattern has three parts:

| Component | Role | Robotics Example |
| --- | --- | --- |
| **Blackboard** | Shared, structured data store holding the current problem state | Key-value store of poses, flags, goals |
| **Knowledge Sources (KS)** | Independent modules that read the blackboard and post contributions | Perception, localization, planners, mission logic |
| **Control Component** | Decides which KS runs and when (the arbiter or scheduler) | Behavior-tree executor, state machine, event loop |

Related coordination models include **tuple spaces** (Linda, Gelernter 1985), which add associative matching and blocking reads, and **perceptual anchoring** (Coradeschi and Saffiotti), which links symbolic world-state entries to sensor-derived percepts.

### Terminology

| Term | Definition |
| --- | --- |
| **Blackboard** | General-purpose shared memory (often typed key-value) accessible to many components |
| **World model** | A structured, usually estimated, representation of the environment and the robot's place in it |
| **Belief state** | World state expressed with uncertainty (distributions, confidences) |
| **Knowledge source** | A module that reads and writes the shared state |
| **Port / remapping** | In behavior trees, a named node interface mapped onto a blackboard key |
| **Scope** | The visibility of a key (global, subtree-local, per-robot, per-team) |
| **Staleness / age** | Time elapsed since an entry was last updated or observed |
| **Single-writer principle** | Each key has exactly one component allowed to write it |

### Architecture

(svg_diagram) The following SVG shows the canonical structure.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-label="Blackboard Architecture (svg_diagram)">
<title>Blackboard Architecture (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Blackboard Architecture (svg_diagram)</text>
<rect x="260" y="50" width="240" height="290" rx="10" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="380" y="74" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Blackboard (shared world state)</text>
<rect x="275" y="90" width="210" height="40" rx="5" fill="#ffffff" stroke="#f9a825" />
<text x="380" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Percepts (poses, detections)</text>
<rect x="275" y="138" width="210" height="40" rx="5" fill="#ffffff" stroke="#f9a825" />
<text x="380" y="163" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Beliefs / world model</text>
<rect x="275" y="186" width="210" height="40" rx="5" fill="#ffffff" stroke="#f9a825" />
<text x="380" y="211" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Goals and task parameters</text>
<rect x="275" y="234" width="210" height="40" rx="5" fill="#ffffff" stroke="#f9a825" />
<text x="380" y="259" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Plans and commands</text>
<rect x="275" y="282" width="210" height="40" rx="5" fill="#ffffff" stroke="#f9a825" />
<text x="380" y="307" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Status and resources</text>
<rect x="20" y="80" width="170" height="50" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="105" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Perception KS</text>
<rect x="20" y="150" width="170" height="50" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="105" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Localization / Estimator KS</text>
<rect x="20" y="220" width="170" height="50" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="105" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Operator / Mission Input KS</text>
<rect x="570" y="80" width="170" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="655" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Task Planner KS</text>
<rect x="570" y="150" width="170" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="655" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Motion Planner KS</text>
<rect x="570" y="220" width="170" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="655" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Behavior Tree Executor</text>
<rect x="570" y="290" width="170" height="50" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="655" y="320" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Health / Monitor KS</text>
<line x1="190" y1="105" x2="260" y2="105" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="190" y1="175" x2="260" y2="175" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="190" y1="245" x2="260" y2="245" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="500" y1="105" x2="570" y2="105" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="500" y1="175" x2="570" y2="175" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="500" y1="245" x2="570" y2="245" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="500" y1="315" x2="570" y2="315" stroke="#37474f" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="260" y="370" width="240" height="50" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="380" y="400" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Control Component / Arbiter</text>
<line x1="380" y1="370" x2="380" y2="340" stroke="#37474f" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
</svg>

**Layered view.** In practice the blackboard rarely stands alone. A robust architecture separates *authoritative state estimation* from the *mission-facing blackboard*:

```mermaid
flowchart TD
    S[Sensors] --> P[Perception Pipeline]
    P --> E[State Estimators and Trackers]
    E --> WM[(Authoritative World Model)]
    WM -->|filtered, stamped views| BB[(Mission Blackboard)]
    OP[Operator / Fleet Manager] -->|goals, parameters| BB
    BB <--> BT[Behavior Tree / Task Executor]
    BT -->|action goals| AC[Action Servers: Navigation, Manipulation]
    AC -->|feedback, results| BB
    AC --> ACT[Actuators]
    SAFE[Independent Safety Controller] -.->|status only| BB
    SAFE -.->|hardwired / certified stop path| ACT
```

### Data Model Design

#### Representation options

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Typed key-value** | `string -> typed value` (BehaviorTree.CPP, py_trees) | Simple, fast, flexible | No relational queries; schema is implicit |
| **Object-centric** | Entities with IDs, attributes, relations | Natural for manipulation and fleets | Needs identity management and anchoring |
| **Fact base / predicates** | Logical facts such as `at(robot, kitchen)` | Direct feed for symbolic planners (PDDL) | Weak at continuous/uncertain data |
| **Spatial/scene graph** | Hierarchical frames and geometry (TF tree, planning scene) | Efficient geometric queries | Poor for non-spatial data |
| **Knowledge base** | Ontology plus reasoning (e.g., KnowRob) | Rich semantics, inference | Heavy, latency, steep modeling cost |

#### Recommended entry metadata

For a world state (as opposed to a plain parameter store), every entry should carry more than a value:

| Field | Purpose |
| --- | --- |
| `value` | The typed payload |
| `stamp` | Time of *observation* (not just time of write) |
| `frame_id` / units | Coordinate frame and physical units, preventing silent mismatches |
| `source` | Writer identity (provenance and single-writer enforcement) |
| `confidence` / covariance | Uncertainty |
| `ttl` or `max_age` | Freshness requirement |
| `version` | Monotonic counter for change detection and compare-and-set |

#### Key naming and namespacing

Use hierarchical, human-readable keys with ownership implied by the prefix:

```plaintext
/robot/battery/level            (owner: power manager)
/world/objects/cup_01/pose      (owner: object tracker)
/mission/current_goal           (owner: mission planner)
/task/pick/status               (owner: pick action node)
```

**Key Points**

- Prefer typed access over `std::any`/`Any` casts scattered across the code base.
- Encode units and frames in the type or key (e.g., `battery_percent`, `pose_map_frame`).
- Distinguish **inputs** (written by the environment/perception), **commands** (written by deciders), and **status** (written by executors).

### Staleness, Confidence, and Belief

World-state entries describe a changing environment, so each entry has an age:

$$a(k) = t_{now} - t_{stamp}(k)$$

An entry is *valid* for decision-making if its age is within a per-key tolerance $\tau_k$:

$$\text{valid}(k) = \begin{cases} 1 & a(k) \le \tau_k \\ 0 & \text{otherwise} \end{cases}$$

**Confidence decay.** For objects that cannot be observed continuously, a common modeling choice is exponential decay of existence confidence:

$$c(t) = c_0 \, e^{-\lambda \, a}, \qquad t_{1/2} = \frac{\ln 2}{\lambda}$$

The decay rate $\lambda$ is a tuning parameter. Static objects get small $\lambda$ and dynamic objects (people, vehicles) get large $\lambda$.

**Belief updates.** When the shared state holds estimates, writers should fuse new evidence rather than overwrite it:

$$p(x \mid z_{1:t}) \propto p(z_t \mid x)\, p(x \mid z_{1:t-1})$$

For two independent Gaussian estimates $(\mu_1, \Sigma_1)$ and $(\mu_2, \Sigma_2)$, information-form fusion gives:

$$\Sigma_f^{-1} = \Sigma_1^{-1} + \Sigma_2^{-1}, \qquad \Sigma_f^{-1}\mu_f = \Sigma_1^{-1}\mu_1 + \Sigma_2^{-1}\mu_2$$

Independence is often violated in practice (shared process noise, repeated measurements of the same cue). Consider covariance intersection when correlations are unknown.

**End-to-end age model.** A simple worst-case bound on the age of data at decision time:

$$A_{max} = L_{sense} + L_{proc} + L_{transport} + T_{tick}$$

Here $L_{sense}$, $L_{proc}$, and $L_{transport}$ are sensing, processing, and transport latencies, and $T_{tick}$ is the executor's tick period (the longest wait before a written value is observed by a polling reader). This is a simplified model. Real systems add queueing and clock-sync effects.

**Entry freshness lifecycle:**

```mermaid
stateDiagram-v2
    [*] --> Unset
    Unset --> Fresh: first write
    Fresh --> Fresh: rewrite within TTL
    Fresh --> Stale: age exceeds soft TTL
    Stale --> Fresh: new observation
    Stale --> Expired: age exceeds hard TTL
    Expired --> Fresh: new observation
    Expired --> [*]: evicted
```

Behaviors should treat `Stale` as "use with caution or re-observe" and `Expired` as "do not use".

### Concurrency and Consistency

A blackboard is shared mutable state, so it carries the standard hazards.

| Hazard | Description | Mitigation |
| --- | --- | --- |
| **Data race** | Concurrent read/write without synchronization | Mutex or reader-writer lock, atomics, or immutable messages |
| **Lost update** | Two read-modify-write sequences interleave | Atomic `update()` or compare-and-set on `version` |
| **Torn read** | Reader sees half-written composite (e.g., pose position from tick N, orientation from N+1) | Write composites as one entry, or use snapshots |
| **Inconsistent view** | Different nodes in the same tick see different values for one key | Tick-start snapshot or double buffering |
| **Priority inversion** | Low-priority writer holds a lock needed by a real-time reader | Priority-inheritance mutexes, short critical sections |
| **Stale read** | Reader acts on outdated data | Per-key TTL and timestamp checks |

#### Consistency strategies

1. **Tick-start snapshot.** The executor copies the relevant keys at the start of each tick, so every node in that tick sees a self-consistent state. This gives deterministic, replayable behavior at the cost of one extra copy.
2. **Single writer per key.** Eliminates write-write conflicts by design. The blackboard can enforce it by recording `source` and rejecting foreign writes.
3. **Copy-on-write / immutable values.** Store `shared_ptr<const T>`. Writers swap the pointer, and readers keep a stable view without holding a lock.
4. **Event-driven notification.** Components subscribe to key changes instead of polling, which reduces latency and wasted CPU.
5. **Compare-and-set.** Optimistic concurrency for keys with multiple writers.

**Note:** Behavior-tree libraries typically protect individual blackboard accesses with internal mutexes, but a sequence such as "read, modify, write" is not atomic unless the library provides a locked accessor. The exact guarantees vary by library and version, so consult the documentation of the version in use.

### Scoping, Namespacing, and Ownership

| Scope | Typical Lifetime | Example |
| --- | --- | --- |
| **Global / tree-wide** | Whole mission | Battery level, robot pose |
| **Subtree-local** | One subtree execution | Grasp candidate list inside a `Grasp` subtree |
| **Per-robot** | Robot session | Robot-specific calibration |
| **Team / fleet** | Shared across robots | Assigned tasks, shared object map |

Subtree-local scopes prevent key collisions and encapsulate internals. In BehaviorTree.CPP v4, each `SubTree` gets its own blackboard, and parent keys are exposed through explicit **port remapping**:

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="MainTree">
    <Sequence>
      <SubTree ID="Grasp" target="{object_pose}" held="{gripper_holding}"/>
    </Sequence>
  </BehaviorTree>

  <BehaviorTree ID="Grasp">
    <Sequence>
      <MoveTo goal="{target}"/>
      <CloseGripper holding="{held}"/>
    </Sequence>
  </BehaviorTree>
</root>
```

Here the `Grasp` subtree sees `target` and `held` as local names that alias the parent's `object_pose` and `gripper_holding`. An `_autoremap` attribute exists for automatically mapping same-named keys, but explicit remapping is generally clearer and safer. Verify attribute names against your library version.

### Blackboards in Behavior Trees (BehaviorTree.CPP)

BehaviorTree.CPP (v4 API) treats the blackboard as a typed key-value store. Nodes declare **ports**, and XML attributes of the form `{key}` bind those ports to blackboard entries.

#### Core API summary

| Operation | Typical Call |
| --- | --- |
| Create blackboard | `auto bb = BT::Blackboard::create();` |
| Write from outside the tree | `bb->set("battery_level", 80);` |
| Read from outside the tree | `bb->get<int>("battery_level");` |
| Declare node ports | `static BT::PortsList providedPorts()` |
| Read inside a node | `getInput<T>("port")` (returns an expected-like result) |
| Write inside a node | `setOutput("port", value)` |
| Create tree with a shared blackboard | `factory.createTree("MainTree", bb)` |
| Run | `tree.tickWhileRunning()` or repeated `tree.tickOnce()` |
| Access the tree's root blackboard | `tree.rootBlackboard()` |

#### Inline XML data operations

```xml
<Script code="retries := 0"/>
<ScriptCondition code="battery_level > 20"/>
```

Script `:=` creates or assigns an entry, while `=` assigns to an existing one. Node attributes such as `_skipIf`, `_failureIf`, `_successIf`, and `_while` provide script-based preconditions. Syntax and availability depend on the library version.

### Worked Example

A mobile manipulator performs a pick-and-place mission. Perception writes an object pose, the navigation node consumes it, the gripper node reports its holding state, and the mission checks battery before starting.

**Blackboard schema for the example**

| Key | Type | Writer | Readers | Notes |
| --- | --- | --- | --- | --- |
| `battery_level` | `int` (%) | Power monitor (here: `main`) | Mission precondition | Refresh periodically |
| `object_pose` | `Pose2D` | `DetectObject` | `MoveTo` | Should carry a stamp in production |
| `gripper_holding` | `bool` | `CloseGripper` | Later conditions | Status flag |
| `place_goal` | `Pose2D` | Mission setup | `MoveTo` | Task parameter |

**Example**

```cpp
#include <behaviortree_cpp/bt_factory.h>
#include <cstdio>
#include <iostream>
#include <string>

struct Pose2D { double x{0}, y{0}, theta{0}; };

// Allow "x;y;theta" strings in XML or SetBlackboard to be parsed into Pose2D.
namespace BT {
template <> inline Pose2D convertFromString(StringView str) {
  auto parts = splitString(str, ';');
  if (parts.size() != 3) throw RuntimeError("invalid Pose2D input");
  return Pose2D{convertFromString<double>(parts[0]),
                convertFromString<double>(parts[1]),
                convertFromString<double>(parts[2])};
}
}  // namespace BT

class DetectObject : public BT::SyncActionNode {
public:
  DetectObject(const std::string& name, const BT::NodeConfig& config)
      : BT::SyncActionNode(name, config) {}

  static BT::PortsList providedPorts() {
    return {BT::InputPort<std::string>("object_name"),
            BT::OutputPort<Pose2D>("pose")};
  }

  BT::NodeStatus tick() override {
    auto name = getInput<std::string>("object_name");
    if (!name) throw BT::RuntimeError("missing input [object_name]: ", name.error());
    Pose2D p{1.5, 0.5, 1.57};  // simulated perception result
    std::printf("[DetectObject] %s at (%.2f, %.2f, %.2f) -> wrote pose\n",
                name.value().c_str(), p.x, p.y, p.theta);
    setOutput("pose", p);
    return BT::NodeStatus::SUCCESS;
  }
};

class MoveTo : public BT::SyncActionNode {
public:
  MoveTo(const std::string& name, const BT::NodeConfig& config)
      : BT::SyncActionNode(name, config) {}

  static BT::PortsList providedPorts() { return {BT::InputPort<Pose2D>("goal")}; }

  BT::NodeStatus tick() override {
    auto goal = getInput<Pose2D>("goal");
    if (!goal) throw BT::RuntimeError("missing input [goal]: ", goal.error());
    std::printf("[MoveTo] navigating to (%.2f, %.2f, %.2f)\n",
                goal->x, goal->y, goal->theta);
    return BT::NodeStatus::SUCCESS;
  }
};

class CloseGripper : public BT::SyncActionNode {
public:
  CloseGripper(const std::string& name, const BT::NodeConfig& config)
      : BT::SyncActionNode(name, config) {}

  static BT::PortsList providedPorts() { return {BT::OutputPort<bool>("holding")}; }

  BT::NodeStatus tick() override {
    setOutput("holding", true);
    std::printf("[CloseGripper] holding = true\n");
    return BT::NodeStatus::SUCCESS;
  }
};

static const char* xml_text = R"(
<root BTCPP_format="4" main_tree_to_execute="PickAndPlace">
  <BehaviorTree ID="PickAndPlace">
    <Sequence>
      <ScriptCondition code="battery_level > 20"/>
      <DetectObject object_name="cup" pose="{object_pose}"/>
      <MoveTo goal="{object_pose}"/>
      <CloseGripper holding="{gripper_holding}"/>
      <MoveTo goal="{place_goal}"/>
    </Sequence>
  </BehaviorTree>
</root>
)";

int main() {
  BT::BehaviorTreeFactory factory;
  factory.registerNodeType<DetectObject>("DetectObject");
  factory.registerNodeType<MoveTo>("MoveTo");
  factory.registerNodeType<CloseGripper>("CloseGripper");

  auto bb = BT::Blackboard::create();
  bb->set("battery_level", 80);
  bb->set("place_goal", Pose2D{2.0, 1.0, 0.0});

  factory.registerBehaviorTreeFromText(xml_text);
  auto tree = factory.createTree("PickAndPlace", bb);

  auto status = tree.tickWhileRunning();
  std::cout << "Tree finished with status: " << BT::toStr(status) << "\n";
  std::cout << "holding = " << std::boolalpha << bb->get<bool>("gripper_holding") << "\n";
  return 0;
}
```

**Output** (illustrative; formatting may differ)

```plaintext
[DetectObject] cup at (1.50, 0.50, 1.57) -> wrote pose
[MoveTo] navigating to (1.50, 0.50, 1.57)
[CloseGripper] holding = true
[MoveTo] navigating to (2.00, 1.00, 0.00)
Tree finished with status: SUCCESS
holding = true
```

**Interaction sequence for one tick:**

```mermaid
sequenceDiagram
    participant P as Perception Node
    participant BB as Blackboard
    participant EX as BT Executor
    participant D as DetectObject
    participant M as MoveTo
    P->>BB: set battery_level and sensor data
    EX->>BB: snapshot or read at tick start
    EX->>D: tick
    D->>BB: setOutput object_pose
    D-->>EX: SUCCESS
    EX->>M: tick
    M->>BB: getInput goal
    BB-->>M: Pose2D
    M-->>EX: SUCCESS
    EX->>BB: later nodes read gripper_holding
```

**Key Points**

- Nodes never reference each other. `DetectObject` and `MoveTo` are coupled only through the key `object_pose`.
- Changing the data source (e.g., swapping a simulated detector for a real one) requires no change to `MoveTo`.
- String-to-type conversion (`convertFromString`) lets XML supply typed values. Exact conversion rules and type-checking strictness may vary by library version.

### Python Behavior Trees (py_trees)

py_trees exposes the blackboard through **clients** that must register keys with an explicit access mode, which supports ownership auditing.

**Example**

```python
import py_trees
from py_trees.common import Access, Status


class DetectObject(py_trees.behaviour.Behaviour):
    def __init__(self, name="DetectObject"):
        super().__init__(name)
        self.bb = self.attach_blackboard_client(name=name)
        self.bb.register_key(key="/world/object_pose", access=Access.WRITE)

    def update(self):
        self.bb.set("/world/object_pose", (1.5, 0.5, 1.57))
        return Status.SUCCESS


class MoveTo(py_trees.behaviour.Behaviour):
    def __init__(self, name="MoveTo"):
        super().__init__(name)
        self.bb = self.attach_blackboard_client(name=name)
        self.bb.register_key(key="/world/object_pose", access=Access.READ)

    def update(self):
        pose = self.bb.get("/world/object_pose")
        self.logger.info(f"navigating to {pose}")
        return Status.SUCCESS


root = py_trees.composites.Sequence(name="PickAndPlace", memory=True)
root.add_children([DetectObject(), MoveTo()])

tree = py_trees.trees.BehaviourTree(root)
tree.setup(timeout=5.0)
tree.tick()
print(py_trees.display.unicode_blackboard())
```

Registering `READ` versus `WRITE` access makes it possible to detect unintended writers. `py_trees.display.unicode_blackboard()` prints a snapshot of the current contents, which is useful for debugging. API details vary across py_trees versions.

### ROS 2 Integration

ROS 2 offers several mechanisms that together play the role of shared world state:

| Mechanism | World-State Role | Notes |
| --- | --- | --- |
| **Topics** with `transient_local` durability | Latched "last known value" | Late-joining subscribers receive the last sample, which may be stale, so always check stamps |
| **TF2** (`/tf`, `/tf_static`) | Spatial world state (frame tree) | Time-buffered; supports lookups at past timestamps |
| **Parameters** | Slowly changing configuration | Not intended for high-rate or large data |
| **Services / Actions** | Request-response and long-running commands | Used to *mutate* state through an owner |
| **MoveIt planning scene** | Collision-world representation for manipulation | Maintained by a scene monitor node |
| **Nav2 costmaps** | Occupancy and inflation layers | Layered, plugin-based |
| **BT Navigator blackboard (Nav2)** | Shared data between BT plugins and the navigator | Key names and contents vary by Nav2 version |

#### Pattern: authoritative world-model node

A dedicated node is the single writer. It filters, checks freshness, and republishes with latched QoS.

**Example**

```python
from typing import Optional

import rclpy
from geometry_msgs.msg import PoseStamped
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile, ReliabilityPolicy
from rclpy.time import Time


class WorldModelNode(Node):
    """Single authoritative writer for the 'cup' pose estimate."""

    def __init__(self):
        super().__init__("world_model")
        self.declare_parameter("max_age_s", 0.5)
        self._latest: Optional[PoseStamped] = None

        self.create_subscription(PoseStamped, "/detections/cup", self._on_detection, 10)

        latched = QoSProfile(
            depth=1,
            reliability=ReliabilityPolicy.RELIABLE,
            durability=DurabilityPolicy.TRANSIENT_LOCAL,
        )
        self._pub = self.create_publisher(PoseStamped, "/world/cup_pose", latched)
        self.create_timer(0.1, self._publish_if_fresh)

    def _on_detection(self, msg: PoseStamped):
        self._latest = msg

    def _publish_if_fresh(self):
        if self._latest is None:
            return
        age = (self.get_clock().now() - Time.from_msg(self._latest.header.stamp)).nanoseconds * 1e-9
        if age <= self.get_parameter("max_age_s").value:
            self._pub.publish(self._latest)
        else:
            self.get_logger().warn(f"cup pose stale ({age:.2f}s), not republishing")


def main():
    rclpy.init()
    rclpy.spin(WorldModelNode())


if __name__ == "__main__":
    main()
```

Consumers (including a BT node that copies the topic into the blackboard) must subscribe with a compatible QoS (`RELIABLE` and `TRANSIENT_LOCAL`) and compare `header.stamp` against the current time before trusting the value.

**Bridging topics to a behavior-tree blackboard.** A common approach is a ROS node that owns the `BT::Blackboard`. Subscription callbacks write into it (under a mutex or using the blackboard's thread-safe `set`), and the BT tick loop reads from it. Do not call blocking ROS operations inside `tick()` unless the node is designed as an asynchronous (stateful) action.

### Custom Thread-Safe World State (C++)

When a framework blackboard is insufficient (no staleness tracking, no ownership checks, no versioning), a small purpose-built store is straightforward.

**Example**

```cpp
#include <any>
#include <chrono>
#include <cstdint>
#include <optional>
#include <shared_mutex>
#include <string>
#include <typeindex>
#include <unordered_map>

class WorldState {
public:
  using Clock = std::chrono::steady_clock;

  struct Entry {
    std::any value;
    std::type_index type{typeid(void)};
    Clock::time_point stamp{};
    std::string source;
    std::uint64_t version{0};
  };

  // Single-writer enforcement: a key is bound to the first source that writes it.
  template <typename T>
  bool set(const std::string& key, T value, const std::string& source) {
    std::unique_lock lock(mutex_);
    auto& e = entries_[key];
    if (e.version != 0 && e.source != source) return false;  // foreign writer rejected
    e.value = std::move(value);
    e.type = typeid(T);
    e.stamp = Clock::now();
    e.source = source;
    ++e.version;
    return true;
  }

  // Returns nullopt if missing, wrongly typed, or older than max_age.
  template <typename T>
  std::optional<T> get(const std::string& key,
                       std::chrono::milliseconds max_age =
                           std::chrono::milliseconds::max()) const {
    std::shared_lock lock(mutex_);
    auto it = entries_.find(key);
    if (it == entries_.end() || it->second.type != typeid(T)) return std::nullopt;
    if (max_age != std::chrono::milliseconds::max() &&
        Clock::now() - it->second.stamp > max_age) return std::nullopt;
    return std::any_cast<T>(it->second.value);
  }

  // Atomic read-modify-write.
  template <typename T, typename F>
  bool update(const std::string& key, F&& fn) {
    std::unique_lock lock(mutex_);
    auto it = entries_.find(key);
    if (it == entries_.end() || it->second.type != typeid(T)) return false;
    T v = std::any_cast<T>(it->second.value);
    fn(v);
    it->second.value = std::move(v);
    it->second.stamp = Clock::now();
    ++it->second.version;
    return true;
  }

  // Optimistic concurrency for multi-writer keys.
  template <typename T>
  bool compareAndSet(const std::string& key, std::uint64_t expected_version, T value) {
    std::unique_lock lock(mutex_);
    auto it = entries_.find(key);
    if (it == entries_.end() || it->second.version != expected_version) return false;
    it->second.value = std::move(value);
    it->second.type = typeid(T);
    it->second.stamp = Clock::now();
    ++it->second.version;
    return true;
  }

  // Consistent copy for tick-start snapshots (requires copyable stored types).
  std::unordered_map<std::string, Entry> snapshot() const {
    std::shared_lock lock(mutex_);
    return entries_;
  }

private:
  mutable std::shared_mutex mutex_;
  std::unordered_map<std::string, Entry> entries_;
};
```

**Design notes**

- `std::shared_mutex` allows many concurrent readers and one writer. It is not real-time safe by itself, and hard real-time loops should use a lock-free or priority-inheriting design.
- `std::any` copies on read. For large payloads (point clouds, images), store `std::shared_ptr<const T>` so a read copies a pointer, not the payload.
- `steady_clock` is used for ages. For cross-machine comparison you need a synchronized time source (see the distributed section).

### Distributed and Multi-Robot Shared State

When several robots or processes share a world state, a single in-memory map no longer suffices.

#### Topologies

| Topology | Description | Trade-offs |
| --- | --- | --- |
| **Centralized server** | One authoritative store (database, fleet manager) | Simple consistency, single point of failure, network dependency |
| **Replicated blackboards** | Each robot keeps a local copy and exchanges deltas | Resilient to disconnects, needs conflict resolution |
| **Federated/partitioned** | Each robot owns its own keys and publishes read-only views | No write conflicts, limited cross-robot writes |

```mermaid
flowchart LR
    subgraph R1[Robot 1]
        BT1[Behavior Tree] <--> BB1[(Local Blackboard)]
    end
    subgraph R2[Robot 2]
        BT2[Behavior Tree] <--> BB2[(Local Blackboard)]
    end
    subgraph FM[Fleet Manager]
        BT3[Task Allocator] <--> BB3[(Global State Store)]
    end
    BB1 <-->|state deltas| BUS((Pub/Sub Middleware))
    BB2 <-->|state deltas| BUS
    BB3 <-->|state deltas| BUS
```

#### Conflict resolution with last-writer-wins registers

A simple, widely used conflict-free replicated data type (CRDT) is the **LWW-register**. Each replicated entry is ordered by a tuple of timestamp and replica identifier:

$$(t_a, r_a) \succ (t_b, r_b) \iff t_a > t_b \;\lor\; (t_a = t_b \land r_a > r_b)$$

The merge operation is commutative, associative, and idempotent, so replicas converge regardless of message order or duplication.

**Example**

```python
from dataclasses import dataclass
from typing import Any, Optional


@dataclass(frozen=True)
class LwwEntry:
    value: Any
    stamp: float      # ideally a hybrid logical clock value
    replica: str      # deterministic tie-breaker


def merge(a: Optional[LwwEntry], b: LwwEntry) -> LwwEntry:
    if a is None:
        return b
    return b if (b.stamp, b.replica) > (a.stamp, a.replica) else a
```

**Caveats**

- LWW with unsynchronized wall clocks can discard legitimate newer updates when clock skew exceeds update intervals. Hybrid logical clocks or synchronized time (e.g., PTP/NTP) reduce this risk.
- Data that must not conflict (task assignment, resource locks, exclusive zones) needs stronger coordination such as leader election, consensus, or auction protocols, not LWW.
- Bandwidth for replication scales roughly as $B = \sum_i f_i \, s_i$ (update frequency times serialized size per key), so replicate **deltas of low-rate, semantically meaningful keys** rather than raw sensor data.

### Comparison with Alternative Coordination Mechanisms

| Mechanism | Coupling | Delivery Semantics | Best For | Limitations |
| --- | --- | --- | --- | --- |
| **Blackboard** | Loose, via keys | Latest-value, pull | Mission/task data, decision inputs | Hidden dependencies, no built-in history |
| **Pub/Sub topics** | Loose, via topics | Streaming, push | High-rate sensor and state streams | Consumer must cache latest value |
| **Services / actions** | Tight, request-response | Reliable call with result | Commands with feedback | Blocking or callback complexity |
| **Parameter server** | Loose | Latest-value | Configuration | Not for high-rate data |
| **Database** | Loose | Persistent, queryable | Logs, maps, long-term knowledge | Latency, heavier infrastructure |
| **Tuple space (Linda)** | Loose, associative | Blocking match and take | Coordination of heterogeneous agents | Rare in mainstream robotics stacks |
| **Message queue / event bus** | Loose | Ordered events | Discrete events and commands | State must be reconstructed from events |

**Guideline:** use topics for *streams*, the blackboard for *latest decision-relevant values*, services/actions for *commands*, and databases for *history*.

### Design Patterns and Anti-Patterns

#### Recommended patterns

1. **Single writer, many readers.** One owner per key, enforced at runtime where possible.
2. **Command/state separation.** Keep `desired_*` (commands) distinct from `actual_*` (measured state).
3. **Schema registry.** Declare all keys, types, units, owners, and TTLs in one place and validate at startup.
4. **Derived-state layer.** Compute predicates (`battery_low`, `object_reachable`) in a dedicated component so that behavior-tree conditions stay trivial.
5. **Snapshot-per-tick.** Gives deterministic behavior and simplifies replay.
6. **Observer notifications.** Let components subscribe to key changes instead of polling.
7. **Namespaced scoping.** Use subtree-local blackboards and explicit remapping to avoid key collisions.

#### Anti-patterns

| Anti-Pattern | Problem | Remedy |
| --- | --- | --- |
| **God blackboard** | Hundreds of undocumented global keys; any node can touch anything | Namespacing, ownership, schema registry |
| **Stringly-typed keys** | Typos produce silent missing data | Constants or generated key definitions; startup validation |
| **Missing units/frames** | Meters vs. millimeters, `map` vs. `odom` confusion | Strong types, frame IDs, unit-bearing names |
| **Unchecked staleness** | Acting on minutes-old data | TTL checks on read, expiry in the store |
| **Streaming data on the blackboard** | Copies, lock contention, GC or allocation pressure | Keep streams on topics or shared memory, store only handles or summaries |
| **Blackboard as hidden global control** | Nodes communicate control intent through flags, creating invisible state machines | Express control flow in the tree structure, not in side-channel flags |
| **Safety logic only in the blackboard** | A software fault or stale flag defeats the interlock | Independent safety controller |
| **Unbounded growth** | Keys for transient objects never evicted | TTL and garbage-collection policy |

### Testing, Logging, and Debugging

**Unit testing.** Inject a pre-populated blackboard into the tree or node under test, tick it, and assert on output keys. Because nodes interact only through ports, they can be tested in isolation.

**Invariant checking.** Validate at runtime that:

- every key is written only by its declared owner,
- types match the registered schema,
- values are within physical limits (e.g., `0 <= battery_percent <= 100`),
- required keys are present before mission start.

**Event logging and replay.** Log every write as a tuple `(wall_time, key, value_summary, source, version)`. With deterministic tick-start snapshots, replaying the logged inputs through the same tree should reproduce the decision sequence. Real systems may still diverge because of nondeterministic nodes, threading, or external I/O.

**Runtime inspection.** Tooling such as Groot2 for BehaviorTree.CPP can visualize trees and inspect blackboard values. Available features may depend on version and edition. For py_trees, `py_trees.display.unicode_blackboard()` and the blackboard watcher tools serve a similar purpose.

**Debug checklist**

1. Is the key present, and spelled exactly as the writer spelled it?
2. Does the declared port type match the stored type?
3. Is the entry stale or expired?
4. Is another component overwriting the key (check `source` or access logs)?
5. Is the reader in a different scope (subtree remapping)?
6. Is the executor ticking fast enough relative to the data rate?

### Performance Considerations

- **Lookup cost:** hashed key lookups are $O(1)$ on average, but string hashing and any `std::any` or type-erasure overhead are paid on every access. [Inference] For typical behavior-tree tick rates (tens to hundreds of Hz) this is negligible compared with perception or planning. Benchmark if running thousands of accesses per tick.
- **Key handles:** where profiling shows hotspots, resolve keys once to integer handles or direct entry pointers.
- **Large payloads:** store `shared_ptr<const T>` or references into shared memory and avoid per-tick deep copies.
- **Lock contention:** many fast writers on a single mutex can stall readers. Mitigate with sharding by namespace, reader-writer locks, or lock-free double buffering.
- **Real-time loops:** avoid heap allocation and blocking locks inside hard real-time control cycles. Keep the blackboard in the supervisory (non-hard-real-time) layer and exchange data with the real-time layer through lock-free buffers.
- **Tick period vs. data rate:** if a sensor updates at 30 Hz and the tree ticks at 10 Hz, intermediate samples are dropped by design. If every sample matters, use a queue, not a latest-value blackboard.

### Safety and Security

**Safety**

- Treat the blackboard as **non-safety-rated** unless the whole software stack is developed and certified for that purpose. Safety functions (emergency stop, speed and separation monitoring, safe torque off) belong in an independent, certified safety controller that does not depend on blackboard values being fresh or correct. Applicable standards depend on the robot type and jurisdiction (for example, ISO 10218 for industrial robots and ISO 13849 for safety-related control systems).
- The blackboard may *display* safety status (read-only) to the mission layer so that behaviors can respond gracefully.
- Validate all externally supplied values (operator input, network messages) on write: type, range, rate, and authorization.

**Security**

- In distributed deployments, authenticate and encrypt state exchange (for ROS 2, SROS2 with DDS Security).
- Apply least privilege: components receive write access only to the keys they own.
- Log and rate-limit remote writes to defend against both faults and malicious flooding.

### Common Pitfalls

1. **Reading before the first write.** Always handle missing keys explicitly (`getInput` failure, `std::optional`, `KeyError`).
2. **Type mismatch across scopes.** A key written as `int` and read as `double` will fail or silently convert depending on the framework.
3. **Subtree remapping typos.** The remapped name must exist in the parent scope, or the child sees an unset entry.
4. **Assuming the blackboard persists.** Most blackboards are in-memory only, so a process restart loses state. Persist what must survive (mission progress, calibration) separately.
5. **Time-base confusion.** Mixing simulated time, ROS time, steady clock, and wall clock in stamps produces nonsensical ages.
6. **Over-fusion.** Writing raw observations directly into a "belief" key bypasses filtering. Insert an estimator between sensors and the shared state.
7. **Unbounded history.** Appending to a list on the blackboard each tick causes memory growth. Use bounded buffers.

### Checklist for Designing a Shared World State

1. Enumerate the decisions the system must make, then list the data each one needs.
2. Define keys, types, units, frames, owners, TTLs, and scope for each datum.
3. Choose the transport per datum (blackboard, topic, service, database).
4. Decide the consistency model (live reads vs. tick snapshots; single-writer vs. compare-and-set).
5. Define staleness policy and fallback behavior when data is missing or expired.
6. Add logging, schema validation, and runtime ownership checks.
7. For multi-robot use, define replication topology, conflict resolution, and time synchronization.
8. Keep safety functions independent of the shared state.

**Conclusion**

Blackboards and shared world state provide the data backbone that lets behavior and task-execution layers remain modular. Components communicate through well-defined entries rather than direct calls, which makes reactive, reconfigurable robot software easier to build. That flexibility comes with obligations: explicit schemas, single-writer ownership, timestamps and staleness handling, careful concurrency, and a clear boundary between the blackboard and the channels better suited for streams, commands, and safety interlocks. Applied with that discipline, the pattern scales from a single behavior tree to replicated multi-robot systems. Behavior details described here for specific libraries (BehaviorTree.CPP, py_trees, ROS 2, Nav2) may vary by version, so verify them against the release you use.

**Related Topics**

- Behavior Trees: node types, tick semantics, reactive vs. memory composites
- Port remapping and subtree design in BehaviorTree.CPP and Groot2
- Finite state machines and hierarchical state machines (SMACH, FlexBE)
- Task planning and PDDL state generation from world state
- Perceptual anchoring and object tracking for symbolic world models
- State estimation and sensor fusion (Kalman filters, covariance intersection)
- ROS 2 QoS, TF2, and lifecycle nodes
- Knowledge representation for robots (KnowRob, ontologies, semantic maps)
- Multi-robot coordination: task allocation, auctions, consensus, and CRDTs
- Hybrid logical clocks and time synchronization (PTP/NTP)
- Real-time design: lock-free buffers, priority inheritance, and executors
- Functional safety architecture for robots (ISO 10218, ISO 13849)
- Deterministic replay, logging, and observability for robotic systems
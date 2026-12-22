## Component Based Architecture


### Overview

**Component-Based Architecture (CBA)** structures a system as a set of independently developed, replaceable, and composable **components**, each encapsulating a cohesive set of functionality behind explicitly defined interfaces. Instead of one monolithic code base in which everything may call everything, a component-based system is assembled by connecting components through their declared **provided** and **required** interfaces.

A widely used definition (Szyperski) describes a software component as a unit of composition with contractually specified interfaces and explicit context dependencies only, which can be deployed independently and is subject to composition by third parties. In practice, the term covers a spectrum: in-process libraries with strict interface boundaries, plugins loaded at runtime, processes exchanging messages, and container-based services.

In robotics and automation, component-based design is the dominant paradigm. Robot software integrates perception, planning, control, and hardware drivers that are developed by different teams or vendors, evolve at different rates, and often run on different processors. Frameworks such as ROS 2 (nodes and lifecycle nodes), OROCOS RTT, OpenRTM-aid, and the Robot Operating System's composable nodes, as well as industrial standards such as IEC 61499 (function blocks) and OPC UA information models, express variations of the same idea.

**Key Points**

- A component encapsulates behavior and state behind provided and required interfaces; its internals are hidden.
- Components are composed through connectors (calls, message channels, data ports), and composition is defined separately from component implementation.
- Benefits include reuse, replaceability, parallel development, and independent testing; costs include interface design effort, versioning overhead, and integration complexity.
- Component lifecycle management (create, configure, activate, deactivate, cleanup) is essential in robotics for safe startup, shutdown, and fault recovery.
- Interface contracts must cover data types, timing, threading, and error semantics, not only function signatures.
- Component granularity and deployment placement (same process versus separate processes or machines) strongly affect latency, isolation, and fault containment.

---

### Part 1: Core Concepts

#### 1.1 Anatomy of a Component

| Element | Description | Robotics Example |
| --- | --- | --- |
| **Provided interface** | Services the component offers to others | `TrajectoryFollower` provides `execute(trajectory)` |
| **Required interface** | Services the component needs from others | `TrajectoryFollower` requires `JointStateSource` and `MotorCommandSink` |
| **Port** | A named interaction point bound to an interface or data flow | Input port `joint_states`, output port `joint_commands` |
| **Property / configuration** | Externally settable parameters | Control gains, rate, frame names |
| **State** | Internal data hidden from other components | Integrator term, last command |
| **Lifecycle** | Managed states and transitions | Unconfigured, Inactive, Active, Finalized |
| **Metadata / manifest** | Declares identity, version, dependencies, resources | Package manifest, component descriptor |

#### 1.2 Structure Diagram

```mermaid
flowchart LR
    subgraph Component["Component: TrajectoryFollower"]
        direction TB
        PI["Provided Interface: execute(trajectory)"]
        LOGIC["Internal Logic and State (hidden)"]
        RI1["Required Interface: JointStateSource"]
        RI2["Required Interface: MotorCommandSink"]
        PI --> LOGIC
        LOGIC --> RI1
        LOGIC --> RI2
    end
    CLIENT["Client Component"] --> PI
    RI1 --> SRC["Joint State Component"]
    RI2 --> SNK["Motor Driver Component"]
```

#### 1.3 Connectors

A **connector** is an explicit representation of an interaction mechanism between components. Making connectors first-class allows the interaction style to change without altering component logic.

| Connector Type | Semantics | Typical Use |
| --- | --- | --- |
| **Direct call / method invocation** | Synchronous, in-process | Composable nodes in one process |
| **Publish/subscribe channel** | Asynchronous, many-to-many, decoupled in time | Sensor streams, state broadcasts |
| **Request/response (service)** | Synchronous or asynchronous call with a reply | Configuration queries, one-shot computations |
| **Action / long-running goal** | Goal, feedback, result, cancellation | Navigation goals, arm motions |
| **Shared data port (blackboard)** | Read/write to a shared data store | Behavior tree blackboards, world model |
| **Buffered / lock-free queue** | Bounded, thread-safe handoff | Real-time to non-real-time boundary |

#### 1.4 Component Models in Practice

| Model / Framework | Core Abstraction | Notable Characteristics |
| --- | --- | --- |
| **ROS 2 nodes** | Node with publishers, subscribers, services, actions, parameters | Middleware-based (DDS or alternatives); node composition allows multiple nodes in one process |
| **ROS 2 lifecycle nodes** | Node with managed state machine | Explicit configure/activate/deactivate transitions |
| **OROCOS RTT** | Task contexts with ports, properties, operations | Designed for real-time control |
| **IEC 61499** | Function blocks with event and data ports | Event-driven distributed automation |
| **OPC UA** | Information model with objects, methods, variables | Standardized industrial interoperability |
| **OSGi, plugin systems** | Bundles with declared dependencies | Dynamic loading and versioning |

Details of each framework evolve; confirm behavior against current documentation for the version in use.

---

### Part 2: Principles of Good Component Design

#### 2.1 Cohesion and Coupling

- **High cohesion**: everything in a component serves one well-defined purpose (for example, "estimate robot pose").
- **Low coupling**: components depend on interfaces, not on each other's internals, and on as few other components as possible.

#### 2.2 Design Principles

| Principle | Application to Components |
| --- | --- |
| **Encapsulation** | Hide state and algorithms; expose only the interface |
| **Interface segregation** | Prefer several small interfaces over one large one |
| **Dependency inversion** | Depend on abstract interfaces, injecting concrete implementations |
| **Substitutability** | Any component implementing an interface can replace another without breaking clients |
| **Explicit dependencies** | Declare required interfaces; avoid hidden global state or singletons |
| **Single responsibility** | One reason to change per component |
| **Common closure / common reuse** | Group things that change together; avoid forcing clients to depend on unused parts |

#### 2.3 Choosing Granularity

| Too Coarse | Too Fine |
| --- | --- |
| Large components become mini-monoliths | Excess message traffic and serialization |
| Hard to reuse or replace parts | Complex wiring and configuration |
| Failure affects a big portion of functionality | Debugging distributed interactions becomes harder |
| Teams block each other | Overhead of lifecycle and supervision per component |

Heuristics: align components with change boundaries, team ownership, rate/timing domains (for example, a 1 kHz control loop versus a 1 Hz mission planner), safety partitions, and hardware placement.

#### 2.4 Interface Contracts

A complete interface contract specifies more than signatures.

| Contract Aspect | Question Answered |
| --- | --- |
| **Syntactic** | What are the operations, message types, and fields? |
| **Semantic** | What does each operation mean? What are pre- and postconditions? |
| **Timing** | What rate, latency, deadline, and jitter apply? |
| **Threading** | Which threads call it? Is it reentrant or thread-safe? |
| **Error handling** | What failures can occur and how are they reported? |
| **Resource use** | Are memory allocation, blocking, or I/O allowed? |
| **Quality of service** | Reliability, ordering, history depth, durability |
| **Versioning** | How do changes remain compatible? |

**Example: A documented interface contract**

```text
Interface: JointStateSource (v1.2)
- Operation: latest() -> JointState
- Semantic: returns the most recent measured joint positions and velocities.
- Precondition: component is in the Active lifecycle state.
- Postcondition: timestamp <= now; positions in radians, velocities in rad/s.
- Timing: updated at >= 500 Hz; latest() completes in <= 20 microseconds.
- Threading: thread-safe; callable from real-time threads.
- Errors: returns StaleData flag if no update within 5 ms.
- Allocation: performs no dynamic memory allocation.
```

---

### Part 3: Component Lifecycle Management

Robots must start hardware in a defined order, verify readiness, and shut down safely. A managed lifecycle makes these transitions explicit and observable.

#### 3.1 A Generic Lifecycle State Machine

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive : configure
    Inactive --> Active : activate
    Active --> Inactive : deactivate
    Inactive --> Unconfigured : cleanup
    Unconfigured --> Finalized : shutdown
    Inactive --> Finalized : shutdown
    Active --> Finalized : shutdown
    Active --> ErrorProcessing : failure
    ErrorProcessing --> Unconfigured : recovered
    ErrorProcessing --> Finalized : unrecoverable
```

This mirrors the general structure of the ROS 2 managed (lifecycle) node model, which defines primary states such as Unconfigured, Inactive, Active, and Finalized, with transition states between them. Consult the current ROS 2 design documentation for exact state and transition names.

| State | Meaning | Typical Actions |
| --- | --- | --- |
| Unconfigured | Instantiated, not yet configured | Nothing active; parameters may be set |
| Inactive | Configured, resources allocated, not processing | Load calibration, open device handles, validate parameters |
| Active | Fully operational | Process data, publish outputs, accept commands |
| Finalized | Terminal state | Release all resources |
| Error handling | Fault occurred | Attempt safe recovery or move to Finalized |

#### 3.2 Orchestrating Startup

A supervisor (lifecycle manager) drives components through their transitions in dependency order and reverses the order at shutdown.

```mermaid
sequenceDiagram
    participant M as Lifecycle Manager
    participant D as Motor Driver
    participant S as State Estimator
    participant C as Controller
    M->>D: configure
    D-->>M: success
    M->>S: configure
    S-->>M: success
    M->>C: configure
    C-->>M: success
    M->>D: activate
    M->>S: activate
    M->>C: activate
    Note over M,C: Shutdown reverses order: C, S, then D
```

#### 3.3 Python Lifecycle Example

This framework-independent example implements a simple lifecycle-managed component base class and a manager that activates components in dependency order.

**Example**

```python
from enum import Enum, auto
from typing import Dict, List


class State(Enum):
    UNCONFIGURED = auto()
    INACTIVE = auto()
    ACTIVE = auto()
    FINALIZED = auto()
    ERROR = auto()


class Component:
    def __init__(self, name: str, depends_on: List[str] = None):
        self.name = name
        self.depends_on = depends_on or []
        self.state = State.UNCONFIGURED

    # Hooks to override
    def on_configure(self) -> bool: return True
    def on_activate(self) -> bool: return True
    def on_deactivate(self) -> bool: return True
    def on_cleanup(self) -> bool: return True

    def configure(self):
        self._transition(State.UNCONFIGURED, State.INACTIVE, self.on_configure)

    def activate(self):
        self._transition(State.INACTIVE, State.ACTIVE, self.on_activate)

    def deactivate(self):
        self._transition(State.ACTIVE, State.INACTIVE, self.on_deactivate)

    def cleanup(self):
        self._transition(State.INACTIVE, State.UNCONFIGURED, self.on_cleanup)

    def _transition(self, expected: State, target: State, hook):
        if self.state != expected:
            raise RuntimeError(
                f"{self.name}: cannot go to {target.name} from {self.state.name}"
            )
        try:
            ok = hook()
        except Exception:
            ok = False
        self.state = target if ok else State.ERROR
        print(f"{self.name}: -> {self.state.name}")


class Manager:
    def __init__(self, components: Dict[str, Component]):
        self.components = components

    def _order(self) -> List[str]:
        order, seen = [], set()

        def visit(n):
            if n in seen:
                return
            seen.add(n)
            for d in self.components[n].depends_on:
                visit(d)
            order.append(n)

        for n in self.components:
            visit(n)
        return order

    def start(self):
        order = self._order()
        for n in order:
            self.components[n].configure()
        for n in order:
            self.components[n].activate()

    def stop(self):
        for n in reversed(self._order()):
            self.components[n].deactivate()
        for n in reversed(self._order()):
            self.components[n].cleanup()


mgr = Manager({
    "driver": Component("driver"),
    "estimator": Component("estimator", ["driver"]),
    "controller": Component("controller", ["estimator"]),
})
mgr.start()
mgr.stop()
```

**Output**

```text
driver: -> INACTIVE
estimator: -> INACTIVE
controller: -> INACTIVE
driver: -> ACTIVE
estimator: -> ACTIVE
controller: -> ACTIVE
controller: -> INACTIVE
estimator: -> INACTIVE
driver: -> INACTIVE
controller: -> UNCONFIGURED
estimator: -> UNCONFIGURED
driver: -> UNCONFIGURED
```

A production manager would also handle failed transitions (rolling back already-activated components), timeouts, and health monitoring.

---

### Part 4: Implementing Components

#### 4.1 Interface-Based Components in Python

**Example**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass


@dataclass(frozen=True)
class Pose:
    x: float
    y: float
    theta: float


# Provided interface of the localization component
class PoseProvider(ABC):
    @abstractmethod
    def current_pose(self) -> Pose: ...


# Required interface of the navigation component
class VelocitySink(ABC):
    @abstractmethod
    def set_velocity(self, linear: float, angular: float) -> None: ...


class Navigator:
    """Depends on interfaces only; concrete components are injected."""

    def __init__(self, pose_provider: PoseProvider, velocity_sink: VelocitySink):
        self._pose = pose_provider
        self._vel = velocity_sink

    def step_toward(self, goal_x: float, gain: float = 0.5) -> None:
        pose = self._pose.current_pose()
        error = goal_x - pose.x
        self._vel.set_velocity(gain * error, 0.0)


class FakePose(PoseProvider):
    def current_pose(self) -> Pose:
        return Pose(1.0, 0.0, 0.0)


class RecordingVelocity(VelocitySink):
    def __init__(self):
        self.commands = []

    def set_velocity(self, linear, angular):
        self.commands.append((linear, angular))


sink = RecordingVelocity()
Navigator(FakePose(), sink).step_toward(goal_x=3.0)
print(sink.commands)
```

**Output**

```text
[(1.0, 0.0)]
```

Because `Navigator` depends only on interfaces, it can be tested without a real localization system or robot base.

#### 4.2 A ROS 2 Component Sketch

The following is a simplified ROS 2 (rclpy) node that exposes a provided data interface (a topic) and a required data interface (a subscription), with a configurable parameter. It illustrates the component idea in a framework; exact APIs vary by ROS 2 distribution.

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64


class SpeedLimiter(Node):
    """Component: clamps requested speed to a configurable limit."""

    def __init__(self):
        super().__init__("speed_limiter")
        self.declare_parameter("max_speed", 1.0)          # property
        self._pub = self.create_publisher(Float64, "speed_limited", 10)   # provided
        self.create_subscription(Float64, "speed_request", self._on_req, 10)  # required

    def _on_req(self, msg: Float64):
        limit = self.get_parameter("max_speed").value
        out = Float64()
        out.data = max(-limit, min(limit, msg.data))
        self._pub.publish(out)


def main():
    rclpy.init()
    node = SpeedLimiter()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()
```

#### 4.3 Composition in a Single Process (C++ Concept)

ROS 2 composition allows multiple components to be loaded into one process to reduce serialization and copying, with the possibility of intra-process communication. Whether zero-copy behavior is achieved depends on message types, QoS settings, and the middleware configuration, so it should be verified by measurement.

```cpp
#include "rclcpp/rclcpp.hpp"
#include "rclcpp_components/register_node_macro.hpp"
#include "std_msgs/msg/float64.hpp"

namespace robot {

class SpeedLimiter : public rclcpp::Node {
public:
  explicit SpeedLimiter(const rclcpp::NodeOptions & options)
  : Node("speed_limiter", options) {
    declare_parameter("max_speed", 1.0);
    pub_ = create_publisher<std_msgs::msg::Float64>("speed_limited", 10);
    sub_ = create_subscription<std_msgs::msg::Float64>(
      "speed_request", 10,
      [this](std_msgs::msg::Float64::UniquePtr msg) {
        const double limit = get_parameter("max_speed").as_double();
        msg->data = std::max(-limit, std::min(limit, msg->data));
        pub_->publish(std::move(msg));
      });
  }

private:
  rclcpp::Publisher<std_msgs::msg::Float64>::SharedPtr pub_;
  rclcpp::Subscription<std_msgs::msg::Float64>::SharedPtr sub_;
};

}  // namespace robot

RCLCPP_COMPONENTS_REGISTER_NODE(robot::SpeedLimiter)
```

Registering a node as a component lets a container process load it at runtime through configuration rather than by editing code.

---

### Part 5: Composition and Assembly

#### 5.1 Static vs. Dynamic Composition

| Aspect | Static Composition | Dynamic Composition |
| --- | --- | --- |
| When wiring occurs | Build or startup configuration | Runtime, possibly changing while running |
| Predictability | High; easier to analyze and certify | Lower; harder to verify all combinations |
| Flexibility | Lower | Higher (hot swap, plugins, runtime discovery) |
| Typical use | Safety-related and real-time control | Non-critical features, tooling, extensions |

Safety-critical robot software generally favors static, analyzable composition, while higher-level functions may use dynamic composition.

#### 5.2 Declarative Assembly

Defining the component graph in configuration (rather than code) separates assembly from implementation and allows variants per robot.

**Example: A declarative assembly file**

```yaml
system: pick_and_place_cell
components:
  - name: motor_driver
    type: EthercatMotorDriver
    config: { interface: eth0, cycle_hz: 1000 }
  - name: state_estimator
    type: JointStateEstimator
    requires: { raw_state: motor_driver.joint_state }
  - name: controller
    type: TrajectoryFollower
    requires:
      state: state_estimator.joint_state
      commands: motor_driver.command
    config: { kp: 120.0, kd: 4.5 }
  - name: planner
    type: MotionPlanner
    placement: edge_computer
    requires: { follower: controller.execute }
```

#### 5.3 Assembly Validation

A wiring tool can verify that every required interface is satisfied by a compatible provided interface before launching.

**Example**

```python
def validate_assembly(components):
    """components: {name: {"provides": set, "requires": set}}"""
    available = set()
    for name, spec in components.items():
        for p in spec["provides"]:
            available.add(f"{name}.{p}")

    errors = []
    for name, spec in components.items():
        for req in spec["requires"]:
            if req not in available:
                errors.append(f"{name} requires missing {req}")
    return errors


asm = {
    "motor_driver": {"provides": {"joint_state", "command"}, "requires": set()},
    "controller": {"provides": {"execute"},
                   "requires": {"motor_driver.joint_state",
                                "motor_driver.command",
                                "state_estimator.joint_state"}},
}
for e in validate_assembly(asm):
    print("ERROR:", e)
```

**Output**

```text
ERROR: controller requires missing state_estimator.joint_state
```

---

### Part 6: Communication and Data Flow Patterns

#### 6.1 Choosing an Interaction Style

| Need | Suitable Connector |
| --- | --- |
| Continuous sensor or state data | Publish/subscribe with sensor-appropriate QoS |
| Occasional query or command with reply | Service (request/response) |
| Long-running task with progress and cancel | Action |
| Tight coupling in a real-time loop | Direct call or shared memory within one process |
| Cross-timing-domain handoff | Bounded lock-free queue |
| Shared world model | Blackboard with defined ownership and access rules |

#### 6.2 Data Flow Example

```mermaid
flowchart LR
    CAM["Camera Driver"] -->|image| DET["Object Detector"]
    LID["LiDAR Driver"] -->|scan| LOC["Localizer"]
    DET -->|objects| WM["World Model"]
    LOC -->|pose| WM
    WM -->|scene| PLAN["Motion Planner"]
    PLAN -->|trajectory| CTRL["Controller"]
    CTRL -->|commands| MOT["Motor Driver"]
    MOT -->|joint state| CTRL
```

#### 6.3 Quality of Service Considerations

| Concern | Example Setting | Rationale |
| --- | --- | --- |
| Reliability | Best-effort for high-rate sensor streams; reliable for commands | Dropping an old frame is acceptable; dropping a command is not |
| History depth | Small for streams; larger for events | Bound memory and latency |
| Deadline / lifespan | Set for time-critical data | Detect stale data |
| Durability | Transient-local for configuration or maps | Late joiners receive last value |

Defaults and semantics depend on the middleware and version, so contracts should state QoS explicitly.

---

### Part 7: Deployment, Isolation, and Fault Containment

#### 7.1 Placement Options

| Placement | Latency | Isolation | Notes |
| --- | --- | --- | --- |
| Same thread | Lowest | None | Function calls; risk of blocking the caller |
| Same process, different threads | Very low | Low | Shared memory; a crash affects all |
| Different processes, same machine | Low | Medium | Memory protection; serialization or shared memory needed |
| Different machines | Higher and variable | High | Network reliability and clock synchronization matter |
| Separate safety hardware | Depends on channel | Highest | Independent certified safety function |

[Inference: the relative latency ordering above is typical, but real numbers vary with hardware, operating system, middleware, and message size, and should be benchmarked.]

#### 7.2 Deployment View

```mermaid
flowchart LR
    subgraph Edge["Edge Computer (general-purpose OS)"]
        PER["Perception Components"]
        PLN["Planning Components"]
    end
    subgraph RT["Real-Time Controller (RTOS)"]
        CTL["Control Components"]
    end
    subgraph SAFE["Safety Controller"]
        SF["Safety Function"]
    end
    PER --> PLN
    PLN -->|setpoints| CTL
    SF -->|independent stop path| DRV["Drives"]
    CTL --> DRV
```

#### 7.3 Supervision and Recovery

- **Heartbeats and watchdogs**: components publish liveness signals; a supervisor detects silence.
- **Restart policies**: restart a failed non-critical component; escalate to a safe state when a critical one fails.
- **Graceful degradation**: continue with reduced capability (for example, lower speed without a camera) where hazard analysis allows.
- **Fault containment**: run untrusted or experimental components in separate processes or partitions so their failure does not corrupt critical components.

**Example: A minimal supervisor**

```python
import time


class Supervisor:
    def __init__(self, timeout_s: float):
        self.timeout_s = timeout_s
        self.last_seen = {}

    def heartbeat(self, name: str):
        self.last_seen[name] = time.monotonic()

    def failed(self):
        now = time.monotonic()
        return [n for n, t in self.last_seen.items()
                if now - t > self.timeout_s]


sup = Supervisor(timeout_s=0.5)
sup.heartbeat("localizer")
time.sleep(0.6)
print(sup.failed())
```

**Output**

```text
['localizer']
```

---

### Part 8: Versioning, Compatibility, and Evolution

#### 8.1 Interface Versioning

| Change Type | Compatibility | Guidance |
| --- | --- | --- |
| Add an optional field or new operation | Usually backward compatible | Provide defaults; keep old behavior |
| Remove or rename a field | Breaking | Deprecate first, remove in a major version |
| Change units or semantics | Breaking (and dangerous) | Treat as a new interface version |
| Change timing guarantees | Potentially breaking | Document and test as part of the contract |

Semantic Versioning (major.minor.patch) is commonly applied to component and interface versions, with the major number signaling breaking changes.

#### 8.2 Compatibility Strategies

- **Adapters** translating between old and new interface versions.
- **Parallel interfaces** (v1 and v2 provided simultaneously) during migration.
- **Schema evolution** rules for message definitions.
- **Contract tests** run by both provider and consumer teams in continuous integration.

---

### Part 9: Testing Component-Based Systems

| Test Level | Focus | Technique |
| --- | --- | --- |
| **Unit** | Internal logic of one component | Direct calls, fakes for required interfaces |
| **Component/contract** | Provided interface conforms to its contract | Shared contract test suite |
| **Integration** | Two or more components together | Launch subset of graph with simulated peers |
| **System** | Full assembly | Simulation, then hardware-in-the-loop |
| **Fault injection** | Failure handling | Kill components, drop messages, delay data |
| **Timing/performance** | Deadlines, jitter, throughput | Tracing, benchmarks on target hardware |

**Example: A provided-interface contract test**

```python
def pose_provider_contract(make_provider):
    provider = make_provider()
    pose = provider.current_pose()
    assert isinstance(pose.x, float)
    assert isinstance(pose.theta, float)
    # Repeated calls must not raise and must return a Pose
    assert provider.current_pose() is not None
```

Every implementation of `PoseProvider`, whether simulated or real, should pass this shared suite, which helps ensure substitutability.

---

### Part 10: Component-Based vs. Related Architectural Styles

| Style | Relationship to CBA |
| --- | --- |
| **Layered architecture** | Organizes by abstraction level; components often reside within layers |
| **Hexagonal architecture** | Isolates a core using ports and adapters; adapters are components |
| **Microservices** | Independently deployable network services; a distributed, process-isolated form of components |
| **Publish-subscribe / event-driven** | A connector style commonly used between components |
| **Plugin architecture** | Components loaded dynamically into a host through a defined extension interface |
| **Object-oriented design** | Finer-grained; components typically group multiple classes |
| **Pipe-and-filter** | Components arranged as data transformation stages |

---

### Part 11: Common Pitfalls and Antipatterns

- **Hidden coupling**: components sharing global variables, files, or undocumented topics, defeating replaceability.
- **Chatty interfaces**: excessive fine-grained calls or messages between components, causing latency and fragility.
- **God component**: one component accumulating unrelated responsibilities.
- **Nano-components**: splitting functionality so finely that management overhead outweighs benefits.
- **Undocumented timing assumptions**: interfaces that work only at a particular rate or thread context.
- **Missing lifecycle**: components that start work in constructors, making ordered startup and clean shutdown impossible.
- **Unbounded queues**: memory growth and growing latency when consumers fall behind.
- **Ignoring versioning**: silent message or unit changes that break consumers at runtime.
- **Real-time violations**: allocating memory, blocking on locks, or performing I/O inside real-time component callbacks.
- **Distributed monolith**: components split across processes but so tightly coupled that they must always be deployed and changed together.
- **No ownership of shared data**: multiple components writing to a shared world model without arbitration rules.

---

### Part 12: Design Checklist

- [ ] Each component has a single clear responsibility and a documented purpose.
- [ ] Provided and required interfaces are explicit and versioned.
- [ ] Contracts specify semantics, timing, threading, errors, and resource use.
- [ ] Components have a managed lifecycle with defined configure, activate, and shutdown behavior.
- [ ] Startup and shutdown order is defined and automated.
- [ ] Composition is declared in configuration and validated before launch.
- [ ] Real-time and non-real-time components are separated with bounded handoffs.
- [ ] Failure of each component has a documented consequence and recovery policy.
- [ ] Each component can be tested in isolation using fakes or simulators.
- [ ] Contract tests exist for every shared interface.
- [ ] Deployment placement is justified against latency, isolation, and safety needs.
- [ ] Safety-related components are isolated and independently verified.

---

### Conclusion

Component-based architecture decomposes a system into cohesive, encapsulated units that interact only through explicit provided and required interfaces, joined by well-defined connectors. This gives robotics and automation teams the ability to reuse perception, planning, and control modules, swap hardware and algorithms, develop in parallel, and test parts of the system in isolation using simulated peers. The approach succeeds when interface contracts capture more than signatures (timing, threading, error behavior, and resource usage), when lifecycle management provides safe and ordered startup, shutdown, and recovery, and when granularity and deployment placement are chosen with latency, fault containment, and safety in mind. Its main risks are hidden coupling, poorly chosen boundaries, and uncontrolled interface evolution, all of which are mitigated by declarative assembly, validation, contract testing, and disciplined versioning.

**Related Topics**

- Interface definition languages and message schema evolution (ROS 2 IDL, Protocol Buffers)
- ROS 2 lifecycle nodes, composition, and executors
- OROCOS RTT and real-time component frameworks
- IEC 61499 function blocks and IEC 61131-3 for industrial automation
- Plugin architectures and dynamic loading (pluginlib, shared libraries)
- Microservices and containerized deployment of robot software
- Publish-subscribe and event-driven architectures
- Dependency injection and inversion of control containers
- Contract testing and consumer-driven contracts
- Safety partitioning and mixed-criticality system design
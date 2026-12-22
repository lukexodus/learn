## Component Based Architecture


### Overview

**Component Based Architecture (CBA)** structures a system as a set of independent, replaceable, self-describing units called **components**. Each component encapsulates a cohesive piece of functionality behind well-defined interfaces, declares what it needs from its environment, and can be composed with other components without knowledge of their internals. In robotics and automation, CBA is the dominant organizing principle for control software: a perception module, a motion planner, a PLC-style logic block, and a hardware driver are each components wired together into a working machine.

Core motivations in Robotics & Automation:

- **Hardware heterogeneity:** swap a LiDAR driver or gripper controller without touching planning logic.
- **Reuse across platforms:** the same localization component runs on a warehouse AMR and a research rover.
- **Parallel team development:** mechanical, perception, and controls teams work against agreed interfaces.
- **Testability:** components can be exercised in isolation with simulated or mocked peers.
- **Certifiability:** safety-critical components can be isolated, verified, and audited separately from non-critical ones.

**Key Points**

- A component is defined by its **contract** (provided and required interfaces), not by its implementation.
- Components are **units of composition, deployment, and replacement**.
- Coupling occurs only through explicit **ports/interfaces**; no hidden shared state.
- A **container or framework** typically manages lifecycle, wiring, and communication.

---

### Foundational Concepts

#### Component Definition

A widely cited definition (Szyperski): a software component is a unit of composition with contractually specified interfaces and explicit context dependencies only, which can be deployed independently and is subject to composition by third parties.

Properties of a well-formed component:

| Property | Meaning | Robotics Example |
| --- | --- | --- |
| Encapsulation | Internal state and logic hidden | A SLAM component hides its map data structures |
| Explicit interfaces | Provided and required services declared | `/scan` input, `/pose` output |
| Substitutability | Any conforming implementation can replace another | Swap AMCL for a different localizer |
| Independent deployability | Can be built, versioned, and shipped separately | A container image per node |
| Composability | Wired with others via connectors | Launch file connects nodes |
| Statelessness or managed state | State is explicit and lifecycle-controlled | Lifecycle nodes with configure/activate |

#### Interfaces and Ports

- **Provided interface:** services the component offers to others (e.g., `MoveTo(pose)`).
- **Required interface:** services the component depends on (e.g., `GetTransform(frameA, frameB)`).
- **Port:** a named, typed connection point that binds to an interface. Ports may be *data ports* (streams), *service ports* (request/reply), or *action ports* (long-running goals with feedback).

#### Connectors

A **connector** mediates interaction between component ports and is a first-class architectural element. Common connector types:

- **Publish/subscribe topic** (asynchronous, many-to-many)
- **Remote procedure call / service** (synchronous request-reply)
- **Action / goal-feedback-result** (asynchronous, cancellable)
- **Shared memory / zero-copy channel** (high-bandwidth, same host)
- **Event bus / message queue** (decoupled events)
- **Fieldbus mapping** (e.g., EtherCAT PDO mapping to component I/O)

#### Component Model vs. Component Framework

- **Component model:** defines the rules (what a component is, how interfaces are declared, lifecycle semantics).
- **Component framework/container:** runtime that enforces the model (loading, lifecycle, communication, scheduling).

---

### Architectural Structure

The following diagram shows a typical robotic CBA with provided/required interfaces and a runtime container.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Component Based Robot Architecture (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Component Based Robot Architecture (svg_diagram)</text>
<rect x="20" y="40" width="720" height="360" fill="#f7f9fc" stroke="#345" stroke-width="2" rx="10" />
<text x="34" y="60" font-weight="bold">Component Container / Runtime (lifecycle, scheduling, messaging)</text>
<rect x="50" y="90" width="150" height="70" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="125" y="120" text-anchor="middle" font-weight="bold">LiDAR Driver</text>
<text x="125" y="140" text-anchor="middle">provides: scan</text>
<rect x="270" y="90" width="150" height="70" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="345" y="120" text-anchor="middle" font-weight="bold">Localization</text>
<text x="345" y="140" text-anchor="middle">req: scan | prov: pose</text>
<rect x="490" y="90" width="150" height="70" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="565" y="120" text-anchor="middle" font-weight="bold">Path Planner</text>
<text x="565" y="140" text-anchor="middle">req: pose | prov: path</text>
<rect x="270" y="230" width="150" height="70" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="345" y="260" text-anchor="middle" font-weight="bold">Motion Controller</text>
<text x="345" y="280" text-anchor="middle">req: path | prov: cmd_vel</text>
<rect x="490" y="230" width="150" height="70" fill="#fee2e2" stroke="#991b1b" rx="6" />
<text x="565" y="260" text-anchor="middle" font-weight="bold">Safety Monitor</text>
<text x="565" y="280" text-anchor="middle">req: scan, cmd_vel</text>
<rect x="50" y="230" width="150" height="70" fill="#fef9c3" stroke="#854d0e" rx="6" />
<text x="125" y="260" text-anchor="middle" font-weight="bold">Motor Driver</text>
<text x="125" y="280" text-anchor="middle">req: cmd_vel (gated)</text>
<line x1="200" y1="125" x2="270" y2="125" stroke="#333" stroke-width="2" />
<line x1="420" y1="125" x2="490" y2="125" stroke="#333" stroke-width="2" />
<line x1="565" y1="160" x2="565" y2="195" stroke="#333" stroke-width="2" />
<line x1="565" y1="195" x2="345" y2="195" stroke="#333" stroke-width="2" />
<line x1="345" y1="195" x2="345" y2="230" stroke="#333" stroke-width="2" />
<line x1="270" y1="265" x2="200" y2="265" stroke="#333" stroke-width="2" />
<line x1="420" y1="265" x2="490" y2="265" stroke="#991b1b" stroke-width="2" stroke-dasharray="5,4" />
<text x="380" y="385" text-anchor="middle" font-size="11">Solid lines: connectors (topics/services). Dashed: safety supervision path.</text>
</svg>

---

### Component Lifecycle

Robotic component frameworks typically standardize a **lifecycle state machine** so that the system can be brought up, reconfigured, and shut down deterministically.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive: configure()
    Inactive --> Active: activate()
    Active --> Inactive: deactivate()
    Inactive --> Unconfigured: cleanup()
    Active --> ErrorProcessing: fault
    Inactive --> ErrorProcessing: fault
    ErrorProcessing --> Unconfigured: recover()
    ErrorProcessing --> Finalized: fatal
    Unconfigured --> Finalized: shutdown()
    Inactive --> Finalized: shutdown()
    Active --> Finalized: shutdown()
    Finalized --> [*]
```

State semantics (modeled on the ROS 2 managed-node lifecycle):

| State | Meaning | Typical Actions |
| --- | --- | --- |
| Unconfigured | Instantiated, no resources | None |
| Inactive | Configured, not processing | Allocate buffers, open device handles, load parameters |
| Active | Fully operational | Process data, publish outputs, drive actuators |
| ErrorProcessing | Fault handling | Release hardware, log, attempt recovery |
| Finalized | Terminal | Destroy the component |

**Key Points**

- Splitting **configure** from **activate** lets a supervisor verify that every component is ready before any actuator moves.
- Hardware-facing components should only command actuators in the Active state.
- Deterministic shutdown ordering (actuators first, then sensors) is a lifecycle-manager responsibility.

---

### Component Interaction Styles

| Style | Semantics | Use Case | Trade-offs |
| --- | --- | --- | --- |
| Publish/Subscribe | Async, many-to-many, typed streams | Sensor data, state broadcast | Loose coupling; no delivery guarantees unless QoS configured |
| Request/Reply (service) | Sync or async call with response | Parameter query, map save | Simple; blocking risk if used in control loops |
| Action | Goal, periodic feedback, result, cancel | Navigate to pose, pick object | Handles long-running tasks; more protocol overhead |
| Shared memory | Zero-copy same-host | Camera frames, point clouds | Very fast; tight lifetime management |
| Blackboard | Shared key-value store | Behavior tree data | Easy sharing; hidden coupling risk |
| Event bus | Discrete events | Fault notifications, mode changes | Decoupled; ordering and replay concerns |

---

### Concrete Frameworks and Component Models

#### ROS 2 Nodes and Composition

In ROS 2, a **node** is the basic component. **Composable nodes** are built as shared libraries and loaded into a single process by a **component container**, reducing serialization overhead through intra-process communication.

```cpp
// scan_filter_component.cpp
#include <rclcpp/rclcpp.hpp>
#include <rclcpp_components/register_node_macro.hpp>
#include <sensor_msgs/msg/laser_scan.hpp>

namespace robot_components
{

class ScanFilter : public rclcpp::Node
{
public:
  explicit ScanFilter(const rclcpp::NodeOptions & options)
  : Node("scan_filter", options)
  {
    max_range_ = declare_parameter<double>("max_range", 10.0);

    pub_ = create_publisher<sensor_msgs::msg::LaserScan>(
      "scan_filtered", rclcpp::SensorDataQoS());

    sub_ = create_subscription<sensor_msgs::msg::LaserScan>(
      "scan", rclcpp::SensorDataQoS(),
      [this](sensor_msgs::msg::LaserScan::UniquePtr msg) {
        for (auto & r : msg->ranges) {
          if (r > max_range_) {
            r = std::numeric_limits<float>::infinity();
          }
        }
        pub_->publish(std::move(msg));
      });
  }

private:
  double max_range_;
  rclcpp::Publisher<sensor_msgs::msg::LaserScan>::SharedPtr pub_;
  rclcpp::Subscription<sensor_msgs::msg::LaserScan>::SharedPtr sub_;
};

}  // namespace robot_components

RCLCPP_COMPONENTS_REGISTER_NODE(robot_components::ScanFilter)
```

Composing components into one container via a Python launch file:

```python
from launch import LaunchDescription
from launch_ros.actions import ComposableNodeContainer
from launch_ros.descriptions import ComposableNode

def generate_launch_description():
    container = ComposableNodeContainer(
        name="perception_container",
        namespace="",
        package="rclcpp_components",
        executable="component_container_mt",
        composable_node_descriptions=[
            ComposableNode(
                package="robot_components",
                plugin="robot_components::ScanFilter",
                name="scan_filter",
                parameters=[{"max_range": 8.0}],
                extra_arguments=[{"use_intra_process_comms": True}],
            ),
        ],
        output="screen",
    )
    return LaunchDescription([container])
```

**Output** (conceptual, behavior may vary by distribution and version)

```plaintext
[component_container_mt-1] [INFO] Load Library: libscan_filter_component.so
[component_container_mt-1] [INFO] Found class: rclcpp_components::NodeFactoryTemplate<robot_components::ScanFilter>
[component_container_mt-1] [INFO] Instantiate class: rclcpp_components::NodeFactoryTemplate<robot_components::ScanFilter>
```

#### Other Component Models in Robotics and Automation

| Framework / Standard | Component Notion | Notes |
| --- | --- | --- |
| ROS 2 | Node, composable node, lifecycle node | Graph-based, DDS-backed middleware |
| OROCOS RTT | Task context with ports, properties, operations | Real-time oriented, hard real-time capable |
| SmartSoft | Component with communication patterns and services | Model-driven, strict separation of roles |
| RTC (OMG Robot Technology Component) / OpenRTM-aist | RT-Component with data/service ports | Standardized by OMG |
| IEC 61131-3 | Function Block, Program, Function | PLC programming standard |
| IEC 61499 | Event-driven function blocks | Distributed automation, event and data pins |
| AUTOSAR Adaptive / Classic | Software Component (SWC) with ports and runnables | Automotive, includes RTE as container |
| OPC UA | Information-model objects and methods | Interoperability layer across vendors |
| Docker / Kubernetes | Container as deployable component | Used for edge and fleet orchestration |

---

### Design Guidelines

#### Component Granularity

- **Too coarse:** monoliths in disguise; poor reuse, hard to test.
- **Too fine:** communication overhead and integration complexity explode.
- Heuristics:
  - One component per **cohesive responsibility** (e.g., "estimate pose from scans").
  - Align components with **rates of change** and **ownership boundaries**.
  - Separate **hardware-facing** from **algorithmic** logic (hardware abstraction).
  - Isolate **safety-critical** functions into their own components.

#### Cohesion and Coupling Metrics

$$\text{Instability } I = \frac{C_e}{C_a + C_e}$$

where $C_e$ is efferent coupling (outgoing dependencies) and $C_a$ is afferent coupling (incoming dependencies). A value near 0 indicates a stable component (many dependents, few dependencies), which should hold abstractions; a value near 1 indicates a volatile component that depends on many others.

The **Stable Dependencies Principle** states that dependencies should point toward components with lower instability.

#### Interface Design Rules

1. Define interfaces in a **separate package** from implementations (interface/impl split).
2. Use **typed, versioned messages**; avoid untyped blobs.
3. Prefer **narrow interfaces** (interface segregation).
4. Make **units, frames, and timestamps** explicit in every message.
5. Specify **QoS or timing contracts** (rate, latency bound, reliability).
6. Avoid leaking implementation types through interfaces.

#### Hardware Abstraction Pattern

```mermaid
flowchart LR
    subgraph Algorithmic Components
        P[Planner]
        C[Controller]
    end
    subgraph Abstraction Layer
        HAL[Actuator Interface: cmd_vel]
    end
    subgraph Vendor-Specific Drivers
        D1[Diff-Drive Driver]
        D2[Ackermann Driver]
        D3[Simulation Driver]
    end
    P --> C --> HAL
    HAL --> D1
    HAL --> D2
    HAL --> D3
```

The controller depends only on the `cmd_vel` interface; the driver is selected at deployment or launch time.

---

### Practical Example: Interface-Driven Component in Python

The following example shows a framework-agnostic component with explicit provided/required interfaces and dependency injection.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Optional

@dataclass(frozen=True)
class Pose2D:
    x: float
    y: float
    theta: float
    stamp: float  # seconds

@dataclass(frozen=True)
class Twist2D:
    linear: float
    angular: float

# ---- Interfaces (contracts) ----
class PoseProvider(ABC):
    @abstractmethod
    def get_pose(self) -> Optional[Pose2D]: ...

class VelocitySink(ABC):
    @abstractmethod
    def send(self, cmd: Twist2D) -> None: ...

class GoalFollower(ABC):
    """Provided interface of the controller component."""
    @abstractmethod
    def set_goal(self, x: float, y: float) -> None: ...
    @abstractmethod
    def step(self) -> None: ...

# ---- Component implementation ----
import math

class ProportionalController(GoalFollower):
    def __init__(self, pose_source: PoseProvider, sink: VelocitySink,
                 k_lin: float = 0.5, k_ang: float = 1.5, max_lin: float = 0.6):
        self._pose_source = pose_source      # required interface
        self._sink = sink                    # required interface
        self._k_lin, self._k_ang, self._max_lin = k_lin, k_ang, max_lin
        self._goal: Optional[tuple[float, float]] = None

    def set_goal(self, x: float, y: float) -> None:
        self._goal = (x, y)

    def step(self) -> None:
        pose = self._pose_source.get_pose()
        if pose is None or self._goal is None:
            self._sink.send(Twist2D(0.0, 0.0))   # fail-safe: stop
            return
        dx, dy = self._goal[0] - pose.x, self._goal[1] - pose.y
        dist = math.hypot(dx, dy)
        heading_err = math.atan2(math.sin(math.atan2(dy, dx) - pose.theta),
                                 math.cos(math.atan2(dy, dx) - pose.theta))
        lin = min(self._k_lin * dist, self._max_lin)
        ang = self._k_ang * heading_err
        self._sink.send(Twist2D(lin, ang))

# ---- Test doubles enable isolated verification ----
class FakePose(PoseProvider):
    def __init__(self, pose): self.pose = pose
    def get_pose(self): return self.pose

class RecordingSink(VelocitySink):
    def __init__(self): self.sent = []
    def send(self, cmd): self.sent.append(cmd)

def test_stops_without_pose():
    sink = RecordingSink()
    ctrl = ProportionalController(FakePose(None), sink)
    ctrl.set_goal(1.0, 1.0)
    ctrl.step()
    assert sink.sent[-1] == Twist2D(0.0, 0.0)
```

**Key Points**

- The controller never imports a concrete localization or driver class.
- Fail-safe behavior (zero velocity when inputs are missing) is part of the component contract.
- Test doubles replace real peers, enabling unit tests without hardware.

---

### Communication Timing and Real-Time Considerations

Component boundaries introduce latency. For a pipeline of $n$ components connected by message-passing connectors, end-to-end latency is approximately:

$$L_{e2e} = \sum_{i=1}^{n} \left( t_{proc,i} + t_{comm,i} + t_{queue,i} \right)$$

where $t_{proc,i}$ is processing time, $t_{comm,i}$ is transport and serialization time, and $t_{queue,i}$ is queueing delay. Control loops with tight deadlines (e.g., joint-level torque control at kHz rates) generally require components to be co-located in one real-time process or connected through deterministic channels, while high-level planning tolerates network hops. Actual figures depend on middleware, transport, and hardware and should be measured.

Practical strategies:

- **Co-locate** hot-path components in one process (ROS 2 composition, intra-process communication).
- Use **shared memory or zero-copy** transports for large payloads.
- Assign **priorities and CPU affinity**; separate real-time and non-real-time components.
- Use **bounded queues** and explicit **drop or overwrite policies** to prevent unbounded latency.
- Validate message **timestamps** and reject stale data.

---

### Deployment and Composition Patterns

| Pattern | Description | Robotics Use |
| --- | --- | --- |
| Static composition | Wiring fixed at build/launch time | Fixed-function industrial cell |
| Dynamic composition | Components loaded/unloaded at runtime | Swapping perception pipelines per task |
| Hierarchical composition | Composite component exposes sub-assembly as one | "Navigation" bundles localization, planning, control |
| Containerized deployment | Each component in a container | Fleet updates, edge orchestration |
| Model-driven composition | Architecture described in a model, code generated | SmartSoft, AADL-based toolchains |

#### Composite Components

A **composite component** encapsulates an internal assembly and exposes only selected ports (delegation ports). This supports recursive decomposition and hides internal topology.

```mermaid
flowchart TB
    subgraph Navigation [Navigation Composite]
        direction LR
        L[Localization] --> PL[Planner] --> CT[Controller]
    end
    IN((scan, map)) --> Navigation
    Navigation --> OUT((cmd_vel))
    GOAL((goal)) --> Navigation
```

---

### Quality Attributes

| Attribute | How CBA Supports It | Risk / Mitigation |
| --- | --- | --- |
| Modifiability | Replace components behind stable interfaces | Interface churn breaks consumers; version interfaces |
| Reusability | Components packaged with contracts | Hidden assumptions (frames, units); document explicitly |
| Testability | Isolation with mocks, simulation, record/replay | Integration bugs escape unit tests; add system-level tests |
| Scalability | Distribute components across hosts | Network variability; monitor and set QoS |
| Fault isolation | Process/container boundaries contain failures | Cascading failures via shared dependencies; add watchdogs |
| Safety | Segregate safety-critical components | Interference from non-safety components; enforce freedom-from-interference |
| Performance | Composition and zero-copy reduce overhead | Over-decomposition adds latency |
| Observability | Per-component logging and metrics | Requires consistent tracing conventions |

---

### Safety and Fault Tolerance

- **Watchdogs and heartbeats:** a supervisor monitors component liveness and triggers safe-state transitions.
- **Safety monitor pattern:** an independent component observes inputs and outputs and can inhibit actuator commands (see the dashed path in the architecture diagram).
- **Freedom from interference:** safety-critical components are separated (process, memory, and scheduling isolation) from non-critical components, consistent with the intent of functional safety standards such as ISO 13849 and IEC 61508 [Inference: exact certification requirements depend on the applicable standard, integrity level, and assessor].
- **Graceful degradation:** define fallback behaviors when optional components fail (e.g., fall back from vision-based to odometry-only localization at reduced speed).
- **Redundancy:** duplicate critical sensors or components with voting or arbitration components.

```python
import time

class Watchdog:
    def __init__(self, timeout_s: float):
        self.timeout_s = timeout_s
        self._last = {}

    def heartbeat(self, name: str) -> None:
        self._last[name] = time.monotonic()

    def stale(self) -> list[str]:
        now = time.monotonic()
        return [n for n, t in self._last.items() if now - t > self.timeout_s]

# Supervisor loop (conceptual)
# if wd.stale(): command safe stop and transition components to Inactive
```

---

### Comparison with Related Architectural Styles

| Style | Relationship to CBA |
| --- | --- |
| Layered architecture | Components can be organized into layers; layering constrains allowed dependencies |
| Microservices | A distributed, independently deployed specialization of components with network-only communication |
| Service-Oriented Architecture | Components exposing coarse-grained, discoverable services |
| Publish/Subscribe (event-driven) | A connector style commonly used between components |
| Pipe-and-Filter | Components with uniform stream ports arranged linearly |
| Plugin architecture | Components loaded into a host through a fixed extension interface |
| Hexagonal (ports and adapters) | Internal structure of a component: core logic isolated from adapters |
| Monolith | All functionality in one deployable unit; lower overhead but weaker replaceability |

---

### Common Pitfalls and Anti-Patterns

1. **Hidden coupling via shared globals or parameter servers:** violates the "explicit dependencies only" rule.
2. **God component:** one component accumulating unrelated responsibilities.
3. **Chatty interfaces:** excessive fine-grained calls between components causing latency and fragility.
4. **Leaky abstractions:** interfaces exposing vendor-specific types.
5. **Missing lifecycle management:** components that start actuating before dependencies are ready.
6. **Unversioned interfaces:** silent breakage when message definitions change.
7. **Ignoring timing contracts:** assuming zero-latency delivery between components.
8. **Circular dependencies:** components depending on each other, preventing independent replacement.
9. **Synchronous calls in control loops:** blocking on a service call inside a real-time cycle.

---

### Design Process

```mermaid
flowchart TD
    A[Identify capabilities and use cases] --> B[Decompose into candidate components]
    B --> C[Define provided and required interfaces]
    C --> D[Select connector types and QoS or timing contracts]
    D --> E[Assign components to processes, hosts, and safety domains]
    E --> F[Implement against interfaces with test doubles]
    F --> G[Integrate in simulation]
    G --> H[Hardware-in-the-loop verification]
    H --> I[Deploy and monitor]
    I -->|Feedback| B
```

**Example** decomposition of a pick-and-place cell:

| Component | Provides | Requires |
| --- | --- | --- |
| Camera Driver | `image` stream | None |
| Object Detector | `detections` | `image` |
| Grasp Planner | `grasp_pose` service | `detections`, `scene_model` |
| Motion Planner | `trajectory` action | `grasp_pose`, `robot_state` |
| Arm Controller | `robot_state` | `trajectory` |
| Gripper Driver | `gripper_cmd` service | None |
| Task Sequencer | `pick_place` action | Planner, controller, gripper interfaces |
| Safety Monitor | `estop` event | `robot_state`, light-curtain input |

---

### Testing Strategy

- **Unit tests:** each component against mocked required interfaces.
- **Contract tests:** verify that an implementation honors the interface (message fields, units, rates, error semantics).
- **Integration tests:** launch subsets of components and assert on message flows.
- **Simulation tests:** full system in a physics simulator with deterministic seeds where possible.
- **Record and replay:** replay recorded sensor logs into components to reproduce field issues.
- **Hardware-in-the-loop:** real controllers with simulated plant.
- **Fault injection:** kill components, delay or drop messages, and verify safe-state behavior.

---

### Versioning and Evolution

- Use **semantic versioning** for component packages and interface definitions.
- Maintain **backward-compatible message evolution** (add optional fields; avoid changing meanings or units).
- Keep **deprecation windows** and adapter components to bridge old and new interfaces.
- Pin **dependency versions** in deployment manifests for reproducible builds.

---

### Conclusion

Component Based Architecture gives robotic and automation systems a disciplined way to manage complexity: behavior is partitioned into cohesive, replaceable units that interact only through explicit, typed, and timing-aware contracts. Its benefits (reuse, testability, fault isolation, hardware independence) depend on sound granularity, careful interface design, lifecycle management, and explicit treatment of latency and safety. Frameworks such as ROS 2, OROCOS, IEC 61499, and AUTOSAR each realize the same underlying ideas with domain-specific trade-offs.

**Related Topics**

- Layered and Hexagonal Architecture (ports and adapters)
- Publish/Subscribe and Event-Driven Architecture
- Microservices and Service-Oriented Architecture for fleets
- ROS 2 Lifecycle Nodes and Composition
- Real-Time Scheduling and Deterministic Middleware (DDS QoS)
- Model-Driven Engineering for Robotics (SmartSoft, AADL)
- Functional Safety Architecture (ISO 13849, IEC 61508)
- Behavior Trees and Task-Level Coordination
- Hardware Abstraction Layers and Driver Design
- Containerized Deployment and Edge Orchestration
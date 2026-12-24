## Layered and Hexagonal Architectures


### Overview

Two of the most widely used structural approaches for organizing software are **layered architecture** and **hexagonal architecture** (also called **Ports and Adapters**, introduced by Alistair Cockburn). Both address the same core problem: how to keep the essential logic of a system independent from volatile details such as user interfaces, databases, middleware, and hardware. They differ in how they express that separation.

- **Layered architecture** partitions software into horizontal layers with a defined dependency direction (typically each layer uses the one below it).
- **Hexagonal architecture** places the application core at the center and surrounds it with **ports** (interfaces owned by the core) and **adapters** (implementations that connect external technologies to those ports). Dependencies point inward toward the core.

In robotics and automation, these concerns are acute. Robot software must survive changes in sensors, motor drives, fieldbuses, middleware (for example ROS 2 versus a proprietary framework), and simulators, while the control and planning logic, which is expensive to certify and test, should remain stable. Hexagonal and layered structures make it possible to test that logic without physical hardware and to swap hardware or transport technologies with contained changes.

**Key Points**

- Layering controls the direction of dependencies and separates concerns by level of abstraction.
- Hexagonal architecture inverts dependencies so the core defines the interfaces and infrastructure implements them (Dependency Inversion Principle).
- Both improve testability, modifiability, and portability; both add indirection that can affect performance and complexity.
- Related styles include Onion Architecture (Jeffrey Palermo) and Clean Architecture (Robert C. Martin); they share the inward-dependency principle with hexagonal architecture.
- Real-time control paths need special care because abstraction layers can introduce latency and non-determinism.

---

### Part 1: Layered Architecture

#### 1.1 Definition

A **layered architecture** organizes modules into an ordered set of layers. Each layer offers a cohesive set of services to the layer above and consumes services from the layer below. The governing rule is the **allowed-to-use relation**: which layers may depend on which.

#### 1.2 Strict vs. Relaxed Layering

| Style | Rule | Trade-off |
| --- | --- | --- |
| **Strict (closed) layering** | A layer may only use the layer immediately below | Maximum isolation; may force pass-through code |
| **Relaxed (open) layering** | A layer may use any lower layer | Fewer pass-throughs; weaker isolation and more coupling |
| **Sidecar / cross-cutting** | Logging, configuration, and diagnostics accessible from all layers | Convenient, but must be controlled to avoid hidden coupling |

#### 1.3 A Reference Layering for Robotics

```mermaid
flowchart TD
    A["Application / Mission Layer (tasks, mission logic, operator interfaces)"]
    B["Behavior / Planning Layer (task planning, motion planning, behavior trees)"]
    C["Control Layer (controllers, kinematics, trajectory execution)"]
    D["Hardware Abstraction Layer (device interfaces, unit conversion)"]
    E["Drivers / Hardware (fieldbus, sensor SDKs, firmware)"]
    A --> B
    B --> C
    C --> D
    D --> E
```

This resembles the classic robotics layering of deliberative, sequencing, and reactive/skill levels (often described in three-layer robot architectures), extended with a hardware abstraction layer.

| Layer | Responsibility | Example Modules |
| --- | --- | --- |
| Application / Mission | Job orchestration, user-visible workflows | Order handler, mission manager, operator UI backend |
| Behavior / Planning | Decisions about what to do and how | Task planner, motion planner, behavior tree engine |
| Control | Closed-loop execution | Joint controller, impedance controller, trajectory follower |
| Hardware Abstraction | Uniform device interfaces | `Gripper` interface, `JointDriver` interface, unit conversions |
| Drivers | Vendor and protocol specifics | EtherCAT master, camera SDK wrapper, CAN driver |

#### 1.4 Benefits

- **Separation of concerns**: each layer has one level of abstraction.
- **Replaceability**: a layer can be reimplemented if its interface is stable.
- **Comprehensibility**: developers can reason about one layer at a time.
- **Team organization**: teams can own layers or vertical slices with clear boundaries.

#### 1.5 Liabilities

- **Performance overhead**: data crossing multiple layers may be copied or transformed. [Inference: the cost is typically small for planning-level code but can matter on high-rate control paths.]
- **Pass-through layers**: layers that merely forward calls add complexity without value.
- **Leaky abstractions**: lower-level concepts (timing, error codes) can leak upward and force higher layers to know about them.
- **Database-centric drift**: in enterprise-style stacks, the lowest layer becomes a persistence layer that everything implicitly depends on, which couples business logic to storage. This is one motivation for hexagonal architecture.

#### 1.6 Layer Enforcement Example

Layering rules are only useful when enforced. The following Python sketch checks a dependency map against an allowed-to-use table.

**Example**

```python
LAYER_ORDER = ["application", "planning", "control", "hal", "drivers"]

# Strict layering: each layer may only depend on the one directly below.
ALLOWED = {
    LAYER_ORDER[i]: {LAYER_ORDER[i + 1]}
    for i in range(len(LAYER_ORDER) - 1)
}
ALLOWED["drivers"] = set()


def check(dependencies):
    violations = []
    for module, deps in dependencies.items():
        for dep in deps:
            src_layer, dst_layer = module.split(".")[0], dep.split(".")[0]
            if src_layer == dst_layer:
                continue
            if dst_layer not in ALLOWED.get(src_layer, set()):
                violations.append((module, dep))
    return violations


deps = {
    "application.mission": ["planning.task_planner"],
    "planning.task_planner": ["control.trajectory"],
    "control.trajectory": ["hal.joint_iface"],
    "application.ui": ["drivers.camera_sdk"],  # skips layers: violation
}

for src, dst in check(deps):
    print(f"VIOLATION: {src} -> {dst}")
```

**Output**

```text
VIOLATION: application.ui -> drivers.camera_sdk
```

In practice, dependency checks are performed with build-system visibility rules, import linters, or architecture testing tools rather than ad hoc scripts.

---

### Part 2: Hexagonal Architecture (Ports and Adapters)

#### 2.1 Motivation

Cockburn identified that systems tend to entangle business logic with user interface code and infrastructure code, making automated testing hard and technology changes expensive. The hexagonal pattern treats all external actors, whether a human, another system, a database, or a robot arm, symmetrically: each connects to the core through a port, and each port has one or more adapters.

The hexagon shape has no special meaning beyond providing space to draw several ports; the number of sides is not significant.

#### 2.2 Core Concepts

| Concept | Definition | Robotics Example |
| --- | --- | --- |
| **Application core** (domain + application services) | The logic that defines what the system does; free of technology dependencies | Motion planning, task sequencing, safety-relevant decision logic |
| **Port** | An interface defined by the core that describes an interaction | `JointStatePort`, `TrajectoryExecutionPort`, `ImageSourcePort` |
| **Driving (primary/inbound) port** | Invoked by external actors to make the core do something | `MissionCommandPort` (start, pause, abort) |
| **Driven (secondary/outbound) port** | Called by the core to reach external resources | `MotorCommandPort`, `EventStorePort`, `ClockPort` |
| **Adapter** | Implementation that translates between a port and a specific technology | ROS 2 adapter, simulator adapter, EtherCAT adapter, REST adapter |
| **Driving adapter** | Calls a driving port | Web UI controller, CLI, ROS 2 action server, test harness |
| **Driven adapter** | Implements a driven port | Vendor driver wrapper, database repository, mock hardware |

#### 2.3 Structure

```mermaid
flowchart LR
    subgraph Driving["Driving (Inbound) Adapters"]
        UI["Operator UI (REST)"]
        ROSACT["ROS 2 Action Server"]
        TEST["Test Harness"]
    end
    subgraph Core["Application Core"]
        IP["Inbound Port: MissionCommandPort"]
        LOGIC["Domain + Application Services"]
        OP1["Outbound Port: MotorCommandPort"]
        OP2["Outbound Port: SensorReadPort"]
        OP3["Outbound Port: EventStorePort"]
    end
    subgraph Driven["Driven (Outbound) Adapters"]
        ECAT["EtherCAT Driver Adapter"]
        SIM["Simulator Adapter"]
        CAMA["Camera SDK Adapter"]
        DB["SQLite Adapter"]
    end
    UI --> IP
    ROSACT --> IP
    TEST --> IP
    IP --> LOGIC
    LOGIC --> OP1
    LOGIC --> OP2
    LOGIC --> OP3
    OP1 -.implemented by.-> ECAT
    OP1 -.implemented by.-> SIM
    OP2 -.implemented by.-> CAMA
    OP3 -.implemented by.-> DB
```

#### 2.4 The Dependency Rule

Source code dependencies point **inward**. The core knows only its own ports. Adapters depend on the core (they implement or call its port interfaces); the core never depends on adapters. This is the Dependency Inversion Principle applied at the architectural level.

$$\text{Adapter} \longrightarrow \text{Port (owned by Core)} \longleftarrow \text{Core logic}$$

Control flow may still travel outward (the core invokes a motor command), but the compile-time dependency points to an interface the core owns.

#### 2.5 Package Structure

```text
robot_cell/
├── core/                       # no framework or vendor imports
│   ├── domain/                 # entities, value objects, domain rules
│   │   ├── trajectory.py
│   │   └── safety_rules.py
│   ├── ports/
│   │   ├── inbound/
│   │   │   └── mission_command.py
│   │   └── outbound/
│   │       ├── motor_command.py
│   │       └── sensor_read.py
│   └── services/
│       └── mission_service.py  # implements inbound ports, uses outbound ports
├── adapters/
│   ├── inbound/
│   │   ├── rest_api.py
│   │   └── ros2_action_server.py
│   └── outbound/
│       ├── ethercat_motor.py
│       ├── sim_motor.py
│       └── camera_sensor.py
└── bootstrap/
    └── composition_root.py     # wires adapters to ports
```

#### 2.6 Complete Python Example

The example below implements a simplified motion command flow. The core defines ports; adapters supply a simulated device and a "hardware-like" device; a test harness acts as a driving adapter.

**Example**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import List


# ---------- Core: domain ----------
@dataclass(frozen=True)
class JointTarget:
    joint_id: str
    position_rad: float


class SafetyViolation(Exception):
    pass


JOINT_LIMITS_RAD = {"j1": (-3.14, 3.14), "j2": (-1.57, 1.57)}


def validate_targets(targets: List[JointTarget]) -> None:
    for t in targets:
        lo, hi = JOINT_LIMITS_RAD[t.joint_id]
        if not (lo <= t.position_rad <= hi):
            raise SafetyViolation(
                f"{t.joint_id}={t.position_rad} outside [{lo}, {hi}]"
            )


# ---------- Core: ports ----------
class MotorCommandPort(ABC):          # driven (outbound) port
    @abstractmethod
    def send_positions(self, targets: List[JointTarget]) -> None: ...


class EventLogPort(ABC):              # driven (outbound) port
    @abstractmethod
    def record(self, message: str) -> None: ...


class MoveCommandPort(ABC):           # driving (inbound) port
    @abstractmethod
    def move_to(self, targets: List[JointTarget]) -> str: ...


# ---------- Core: application service ----------
class MotionService(MoveCommandPort):
    def __init__(self, motors: MotorCommandPort, log: EventLogPort):
        self._motors = motors
        self._log = log

    def move_to(self, targets: List[JointTarget]) -> str:
        try:
            validate_targets(targets)
        except SafetyViolation as exc:
            self._log.record(f"REJECTED: {exc}")
            return "rejected"
        self._motors.send_positions(targets)
        self._log.record(f"ACCEPTED: {len(targets)} targets")
        return "accepted"


# ---------- Adapters (driven) ----------
class SimulatedMotorAdapter(MotorCommandPort):
    def __init__(self):
        self.sent: List[List[JointTarget]] = []

    def send_positions(self, targets):
        self.sent.append(list(targets))


class InMemoryLogAdapter(EventLogPort):
    def __init__(self):
        self.lines: List[str] = []

    def record(self, message):
        self.lines.append(message)


# ---------- Composition root + driving adapter (test harness) ----------
def main():
    motors = SimulatedMotorAdapter()
    log = InMemoryLogAdapter()
    service: MoveCommandPort = MotionService(motors, log)

    print(service.move_to([JointTarget("j1", 0.5), JointTarget("j2", 0.3)]))
    print(service.move_to([JointTarget("j2", 2.0)]))
    print(log.lines)


if __name__ == "__main__":
    main()
```

**Output**

```text
accepted
rejected
['ACCEPTED: 2 targets', 'REJECTED: j2=2.0 outside [-1.57, 1.57]']
```

Replacing `SimulatedMotorAdapter` with a class that wraps a vendor SDK requires no change to `MotionService` or the domain rules.

#### 2.7 A ROS 2 Driving Adapter Sketch

The adapter translates middleware messages into calls on the inbound port. This is a simplified illustration; message types and QoS choices depend on the application.

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState


class Ros2MoveAdapter(Node):
    """Driving adapter: converts ROS 2 messages into MoveCommandPort calls."""

    def __init__(self, move_port):
        super().__init__("move_adapter")
        self._move_port = move_port
        self.create_subscription(JointState, "/joint_targets", self._on_msg, 10)

    def _on_msg(self, msg: JointState):
        targets = [
            JointTarget(name, pos)
            for name, pos in zip(msg.name, msg.position)
        ]
        result = self._move_port.move_to(targets)
        self.get_logger().info(f"move_to -> {result}")
```

The core has no import of `rclpy`; only the adapter does. If the team migrates middleware, only adapters change.

#### 2.8 Testing Benefits

Hexagonal structure supports layered test strategies.

| Test Level | What Is Under Test | Adapters Used |
| --- | --- | --- |
| Unit | Domain rules and services | Fake/in-memory adapters |
| Contract | Adapter conformance to a port | Real adapter against a shared port test suite |
| Integration | Core plus real infrastructure | Real database, simulator |
| Hardware-in-the-loop | Core plus real device adapters | Real drivers, real or emulated hardware |
| End-to-end | Whole system through inbound adapters | All real adapters |

**Example: A reusable contract test**

```python
def motor_port_contract(make_adapter):
    adapter = make_adapter()
    adapter.send_positions([JointTarget("j1", 0.1)])  # must not raise
```

Any adapter implementing `MotorCommandPort`, simulated or real, can be run through the same contract to help ensure interchangeability.

---

### Part 3: Comparing Layered and Hexagonal Architectures

| Aspect | Layered | Hexagonal |
| --- | --- | --- |
| Organizing metaphor | Stack of levels | Core surrounded by ports and adapters |
| Dependency direction | Top to bottom (each layer uses lower layers) | Inward toward the core |
| Who owns the interface | Often the lower layer | The core owns its ports |
| Treatment of external actors | UI on top, database at the bottom (asymmetric) | All external actors symmetric (driving vs. driven) |
| Typical weakness | Business logic can become coupled to persistence or drivers | More interfaces and mapping code; possible over-engineering |
| Testing without infrastructure | Requires mocking lower layers | Natural via substitute adapters |
| Best fit | Clear abstraction hierarchies; simpler systems | Systems with many volatile integrations |

#### 3.1 Combining Them

The two are not mutually exclusive. A common approach places a layered structure inside the core (domain layer, application layer) and applies ports and adapters at the boundary:

```mermaid
flowchart TD
    subgraph Adapters["Adapters (outermost)"]
        IN["Inbound: REST, ROS 2, CLI"]
        OUT["Outbound: drivers, DB, simulators"]
    end
    subgraph AppLayer["Application Layer (use cases, orchestration)"]
        UC["Use Case Services"]
    end
    subgraph DomainLayer["Domain Layer (entities, rules)"]
        DM["Domain Model"]
    end
    IN --> UC
    UC --> DM
    UC -->|via ports| OUT
```

#### 3.2 Related Styles

| Style | Key Idea | Relationship |
| --- | --- | --- |
| **Onion Architecture** | Concentric rings with domain at the center; dependencies point inward | Very close to hexagonal; emphasizes layered rings |
| **Clean Architecture** | Entities, use cases, interface adapters, frameworks; strict dependency rule | Generalizes the same inward-dependency principle |
| **Three-layer robot architecture** | Deliberative, sequencing, reactive levels | A domain-specific layering by time scale and abstraction |

---

### Part 4: Applying the Patterns in Robotics and Automation

#### 4.1 Where Hardware Abstraction Fits

A **Hardware Abstraction Layer (HAL)** in a layered design corresponds to a set of driven ports plus their adapters in a hexagonal design. Both aim for the same outcome: control and planning logic that does not know which vendor's motor drive or camera is attached.

Examples in the ecosystem include ROS 2 `ros2_control` hardware interfaces, which define standardized interfaces that hardware-specific plugins implement. This follows the same conceptual shape as ports and adapters, though details of the framework's design should be confirmed against its current documentation.

#### 4.2 Simulation as an Adapter

A simulator can be treated as another driven adapter. Because the core depends only on ports, the same control and planning code runs against a physics simulator, a recorded data replayer, or real hardware.

```mermaid
flowchart LR
    CORE["Control and Planning Core"]
    P["Ports: JointState, MotorCommand, CameraFrame"]
    REAL["Real Hardware Adapter"]
    SIM["Simulator Adapter"]
    REPLAY["Log Replay Adapter"]
    CORE --> P
    P -.-> REAL
    P -.-> SIM
    P -.-> REPLAY
```

#### 4.3 Real-Time Considerations

Abstraction is not free on the control path. Guidelines:

- **Keep the hot path simple**: for a high-rate control loop, prefer compile-time polymorphism (C++ templates, static dispatch) or a small number of direct calls over deep virtual-call chains or dynamic allocation. [Inference: the actual overhead of virtual dispatch is usually small compared to I/O, but should be measured on the target platform.]
- **Avoid blocking or allocation in ports used from real-time threads**: port implementations must respect the real-time contract (bounded execution, no unbounded locks).
- **Use lock-free or bounded queues** at boundaries between real-time and non-real-time contexts.
- **Separate timing domains**: place the hard real-time servo loop behind a narrow, well-defined port, and let non-real-time planning logic sit on the other side.

**Example: C++ port with static dispatch**

```cpp
#include <array>
#include <cstddef>

struct JointCommand {
    std::array<double, 6> position_rad;
};

// Port expressed as a concept-like contract via templates (no virtual calls).
template <typename MotorAdapter>
class ServoLoop {
public:
    explicit ServoLoop(MotorAdapter& motors) : motors_(motors) {}

    void step(const JointCommand& cmd) noexcept {
        motors_.write(cmd);   // resolved at compile time
    }

private:
    MotorAdapter& motors_;
};

struct EthercatMotors {
    void write(const JointCommand& cmd) noexcept { /* write to process image */ }
};

struct SimMotors {
    void write(const JointCommand& cmd) noexcept { /* update simulator state */ }
};
```

Both `EthercatMotors` and `SimMotors` satisfy the implicit port contract, keeping substitution benefits without runtime indirection. Templates trade flexibility (runtime selection) for performance; the appropriate choice depends on requirements.

#### 4.4 Safety Boundaries

Safety functions are often implemented on separate certified hardware or in isolated partitions. In a hexagonal design, the safety-related decision logic can live in a dedicated core with minimal, audited ports, and the hardware safety channel is treated as an independent adapter that the application core cannot bypass. Safety certification requirements, such as those in ISO 13849 or IEC 61508, impose process and independence rules that architecture alone does not satisfy.

#### 4.5 Mapping to Middleware

| Concern | Layered Placement | Hexagonal Placement |
| --- | --- | --- |
| ROS 2 topics/services/actions | Communication layer | Inbound/outbound adapters |
| Message serialization | Communication layer | Inside adapters (mapping to domain types) |
| Parameter server / configuration | Cross-cutting | Configuration adapter feeding the core |
| Logging and diagnostics | Cross-cutting | Outbound port (`EventLogPort`, `DiagnosticsPort`) |
| Persistence of missions and events | Data access layer | Outbound port with a database adapter |

---

### Part 5: Design Guidance

#### 5.1 Designing Ports

- Name ports for **intent**, not technology (`MotorCommandPort`, not `EthercatPort`).
- Express ports using **domain types**, not middleware message types, so the core does not depend on framework generated code.
- Keep ports **narrow** (interface segregation): a small port is easier to mock, verify, and replace.
- Document timing and threading expectations (rate, blocking behavior, thread-safety) as part of the port contract.
- Define error semantics at the port (exceptions, result types, error codes) so adapters translate technology-specific failures.

#### 5.2 Designing Adapters

- Keep adapters **thin**: translation and I/O only, no business rules.
- Handle **mapping** (units, frames, message conversion) inside adapters.
- Put retry, reconnect, and timeout policy in adapters or a dedicated resilience layer, and surface failure through the port's error semantics.
- Provide a **fake or simulated adapter** for every driven port from the start.

#### 5.3 Wiring: The Composition Root

A single place (the composition root) creates concrete adapters and injects them into the core. This centralizes configuration and enables switching between real and simulated environments.

**Example**

```python
def build_system(mode: str):
    if mode == "sim":
        motors = SimulatedMotorAdapter()
    elif mode == "hardware":
        motors = EthercatMotorAdapter(interface="eth0")  # hypothetical adapter
    else:
        raise ValueError(f"Unknown mode: {mode}")
    log = InMemoryLogAdapter()
    return MotionService(motors, log)
```

#### 5.4 Deciding When to Use Which

| Situation | Recommendation |
| --- | --- |
| Small, single-purpose tool with stable dependencies | Simple layering may suffice |
| Multiple hardware vendors or simulator support required | Hexagonal or HAL-based layering |
| High-rate control loop with tight jitter limits | Narrow port at the boundary; static dispatch inside |
| Long-lived product with middleware migration risk | Hexagonal with adapters isolating the middleware |
| Team organized by technical specialty | Layers help align ownership; combine with clear ports |

---

### Part 6: Common Pitfalls and Antipatterns

- **Anemic layers**: layers that only delegate, adding files without adding meaning.
- **Layer skipping**: upper layers directly calling drivers, defeating the isolation the layering was meant to provide.
- **Framework leakage**: middleware types (ROS messages, ORM entities) appearing inside the core.
- **Fat adapters**: business decisions implemented inside adapters, making them hard to test and replace.
- **Port explosion**: creating a port for every function instead of cohesive, purposeful interfaces.
- **One implementation forever**: introducing ports where there will only ever be one implementation and no test benefit, adding needless indirection. [Inference: judgment is required, as ports also serve testing.]
- **Ignoring runtime cost**: applying deep abstraction to a microsecond-scale control path without measuring.
- **Shared mutable state across boundaries**: passing mutable objects through ports leads to hidden coupling and thread-safety bugs.
- **Circular dependencies between layers or between core and adapters**: violates the dependency rule and defeats substitution.
- **Cross-cutting concerns without a strategy**: logging, configuration, and error handling implemented ad hoc in every layer.

---

### Part 7: Verification and Governance

#### 7.1 Architecture Conformance Checks

- Use build-system visibility (for example, CMake target dependencies, Bazel visibility, package boundaries) to prevent forbidden dependencies.
- Use import-linting or architecture-test libraries in CI to fail builds that violate dependency rules.
- Verify that the core builds and its tests run **without** framework or hardware dependencies installed.

**Example: A minimal core-isolation test**

```python
import ast
import pathlib

FORBIDDEN_IMPORTS = {"rclpy", "sqlite3", "serial"}


def find_forbidden_imports(core_dir: pathlib.Path):
    hits = []
    for path in core_dir.rglob("*.py"):
        tree = ast.parse(path.read_text())
        for node in ast.walk(tree):
            names = []
            if isinstance(node, ast.Import):
                names = [a.name.split(".")[0] for a in node.names]
            elif isinstance(node, ast.ImportFrom) and node.module:
                names = [node.module.split(".")[0]]
            for n in names:
                if n in FORBIDDEN_IMPORTS:
                    hits.append((str(path), n))
    return hits


assert not find_forbidden_imports(pathlib.Path("robot_cell/core")), \
    "Core must not import infrastructure packages"
```

#### 7.2 Review Checklist

- [ ] The core has no imports of middleware, drivers, or persistence libraries.
- [ ] Every driven port has at least one production adapter and one test adapter.
- [ ] Adapters contain no business rules.
- [ ] Ports use domain types and document timing and threading expectations.
- [ ] Dependency direction is checked automatically in CI.
- [ ] Hot-path abstractions have been measured on target hardware.
- [ ] Safety-relevant logic and its independence from non-safety code are documented.
- [ ] A composition root is the only place where concrete adapters are chosen.

---

### Conclusion

Layered architecture and hexagonal architecture both protect the valuable, long-lived logic of a system from the volatility of its surroundings. Layering does so by ordering modules by abstraction level and constraining dependency direction. Hexagonal architecture goes further by making the core the owner of its interfaces and treating every external actor, whether user interface, middleware, database, simulator, or motor drive, as a replaceable adapter. In robotics and automation, the combination is especially effective: layered structure inside the core, ports at the boundary, simulator and hardware as interchangeable adapters, and a narrow, carefully engineered port around the real-time control loop. The resulting systems are easier to test without hardware, easier to migrate across middleware and vendors, and easier to reason about, at the cost of additional indirection that should be applied where the volatility and testing benefits justify it.

**Related Topics**

- Dependency Inversion Principle and Dependency Injection
- Onion Architecture and Clean Architecture
- Domain-Driven Design (bounded contexts, aggregates, anti-corruption layers)
- Hardware Abstraction Layers and `ros2_control` hardware interfaces
- Three-layer robot control architectures (deliberative, sequencing, reactive)
- Component-based and plugin architectures in robotics middleware
- Architecture conformance testing and fitness functions
- Real-time design patterns (lock-free queues, static dispatch, bounded execution)
- Simulation-in-the-loop and hardware-in-the-loop test strategies
- Event-driven and publish-subscribe architectural styles
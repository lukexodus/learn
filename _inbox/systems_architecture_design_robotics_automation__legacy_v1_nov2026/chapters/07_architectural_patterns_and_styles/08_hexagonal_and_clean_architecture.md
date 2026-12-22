## Hexagonal and Clean Architecture


### Overview

Hexagonal Architecture (also called Ports and Adapters, introduced by Alistair Cockburn) and Clean Architecture (popularized by Robert C. Martin) are closely related architectural styles that share one central goal: **isolate the core domain logic from delivery mechanisms, hardware, frameworks, and infrastructure**, so the core can be developed, tested, and evolved independently of them. Related styles with the same fundamental idea include Onion Architecture (Jeffrey Palermo) and the Boundary-Control-Entity approach.

In robotics and automation, this isolation addresses recurring pain points:

- Business and control logic tightly coupled to a specific middleware (ROS 1, ROS 2, DDS, OPC UA, MQTT).
- Algorithms that can only be tested on physical hardware or inside a full simulator.
- Vendor lock-in to a specific motor driver, PLC, camera SDK, or robot arm API.
- Difficulty migrating between simulation, hardware-in-the-loop, and production deployments.
- Safety-relevant logic scattered across drivers, callbacks, and UI code.

The style is expressed by one rule, the **Dependency Rule**: source-code dependencies point only inward, toward higher-level policy. The core knows nothing about the outside world; the outside world knows about (and adapts to) the core.

**Key Points**

- The core (domain and application logic) defines **ports**: interfaces describing what it needs from and offers to the outside world.
- **Adapters** implement ports for specific technologies (ROS 2 topics, serial drivers, simulators, REST APIs, databases).
- **Driving (primary/inbound) adapters** call into the core (a ROS action server, a CLI, a web UI). **Driven (secondary/outbound) adapters** are called by the core (a motor driver, a map store, a logger).
- Dependencies point inward; control flow may go in both directions, reconciled by **dependency inversion**.
- Clean Architecture adds explicit concentric layers: Entities, Use Cases, Interface Adapters, Frameworks and Drivers.
- Both styles make the core testable with fakes and simulated adapters, without hardware or middleware.
- Costs include more indirection, more interfaces, and mapping code at boundaries; the trade-off is justified for long-lived, multi-platform, safety-relevant, or hardware-variable systems.

---

### Motivating Problem

A typical prototype robot node mixes concerns:

```python
# Anti-pattern: domain logic entangled with middleware and hardware
class PickNode(Node):
    def __init__(self):
        super().__init__("pick_node")
        self.sub = self.create_subscription(PointCloud2, "/cam/points", self.on_cloud, 10)
        self.arm = SerialArm("/dev/ttyUSB0")           # vendor driver
    def on_cloud(self, msg):
        pts = pc2.read_points(msg)                       # ROS message types
        target = self.find_target(pts)                   # domain logic
        if target.z > 0.4:                               # safety rule buried here
            return
        self.arm.send(f"MOVE {target.x} {target.y} {target.z}")  # vendor protocol
```

Problems: the target-selection and safety rule cannot be unit-tested without ROS and hardware, the vendor protocol is hard-coded, and swapping the camera, arm, or middleware means rewriting the logic.

---

### Hexagonal Architecture (Ports and Adapters)

#### Structure

The application is drawn as a hexagon (the shape is symbolic, meaning "many sides, many ports", not a geometric requirement). Inside: domain and application logic. On the boundary: ports. Outside: adapters connecting ports to technologies.

| Element | Description | Robotics Example |
| --- | --- | --- |
| Core (application hexagon) | Domain model and use-case logic with no technology dependencies | Grasp selection, task sequencing, safety supervision rules |
| Inbound (driving) port | Interface exposing the core's capabilities | `PickCommandPort.pick(object_id)` |
| Outbound (driven) port | Interface the core requires from its environment | `ArmControlPort`, `PerceptionPort`, `WorldModelRepository`, `ClockPort` |
| Inbound adapter | Translates external stimuli into port calls | ROS 2 action server, REST endpoint, GUI button, behavior tree node |
| Outbound adapter | Implements an outbound port for a technology | Vendor SDK wrapper, ROS 2 publisher, simulator bridge, SQLite store |
| Test/fake adapter | In-memory implementation for tests | Scripted perception fake, recording arm fake |

#### Ports: Naming and Granularity

- Name ports by **intent in domain language**, not technology: `ArmControlPort.move_to(pose)`, not `Ros2JointTrajectoryPublisher`.
- Keep ports **narrow** (interface segregation): a perception port returns candidate objects, not raw point-cloud handles.
- Express port data using **domain types** (poses, object descriptions, limits), not middleware messages.
- Ports belong to the **core's side** of the boundary: the core defines what it needs; adapters conform.

#### Illustration: Ports and Adapters

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" role="img" aria-label="Hexagonal architecture with ports and adapters (svg_diagram)">
<title>Hexagonal Architecture: Ports and Adapters (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="24" font-family="sans-serif" font-size="14" text-anchor="middle" font-weight="bold">Hexagonal Architecture: Ports and Adapters (svg_diagram)</text>
<g font-family="sans-serif" font-size="11" text-anchor="middle">
<polygon points="250,90 450,90 520,190 450,290 250,290 180,190" fill="#dbe9f6" stroke="#1f77b4" stroke-width="2.5" />
<text x="350" y="175" font-weight="bold" font-size="13">Application Core</text>
<text x="350" y="195">Domain model + use cases</text>
<text x="350" y="212">(no framework / hardware imports)</text>



```
<rect x="20" y="120" width="120" height="34" rx="5" fill="#fdf1d6" stroke="#b58900" />
<text x="80" y="141">ROS 2 Action Server</text>
<rect x="20" y="215" width="120" height="34" rx="5" fill="#fdf1d6" stroke="#b58900" />
<text x="80" y="236">REST / GUI</text>
<line x1="140" y1="137" x2="195" y2="170" stroke="#b58900" stroke-width="2" />
<line x1="140" y1="232" x2="195" y2="210" stroke="#b58900" stroke-width="2" />
<text x="80" y="105" fill="#b58900">Driving adapters</text>

<rect x="560" y="110" width="120" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="620" y="131">Vendor Arm Driver</text>
<rect x="560" y="165" width="120" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="620" y="186">Camera SDK</text>
<rect x="560" y="220" width="120" height="34" rx="5" fill="#f9dcdc" stroke="#d62728" />
<text x="620" y="241">Simulator Bridge</text>
<line x1="505" y1="165" x2="560" y2="127" stroke="#d62728" stroke-width="2" />
<line x1="520" y1="190" x2="560" y2="182" stroke="#d62728" stroke-width="2" />
<line x1="505" y1="215" x2="560" y2="237" stroke="#d62728" stroke-width="2" />
<text x="620" y="95" fill="#d62728">Driven adapters</text>

<text x="350" y="335" fill="#333">Dependencies point inward: adapters depend on ports owned by the core (schematic)</text>
```

</g>
</svg>

---

### Clean Architecture

#### Concentric Layers

| Layer (inner to outer) | Contents | Robotics Example | May Depend On |
| --- | --- | --- | --- |
| Entities (enterprise rules) | Core domain objects and invariants | `Pose`, `JointLimits`, `Workspace`, `SafetyZone`, `GraspCandidate` | Nothing |
| Use Cases (application rules) | Application-specific orchestration | `PlanAndExecutePick`, `SafeStopOnHumanIntrusion`, `CalibrateCamera` | Entities |
| Interface Adapters | Converters, presenters, gateways, controllers | Message mappers (ROS msg ↔ domain), controller that turns actions into use-case calls | Use Cases, Entities |
| Frameworks and Drivers | Middleware, drivers, databases, UI, OS | ROS 2 nodes, DDS, serial ports, PLC libraries, web framework | Anything inward |

#### The Dependency Rule

Nothing in an inner layer may name anything declared in an outer layer: no class, function, variable, or data format. Data crossing a boundary is passed as simple structures or domain types in the form most convenient for the **inner** layer, never as outer-layer types such as a framework message or ORM record.

#### Inversion at the Boundary

When a use case must call something outside (for example, command the arm), control flow goes outward while the source dependency must point inward. This is resolved by **Dependency Inversion**: the use case depends on an interface (output port) it owns; an outer-layer class implements it.

```mermaid
flowchart LR
    subgraph Outer[Frameworks and Drivers]
        ROS[ROS 2 Node]
        DRV[Vendor Arm Driver]
    end
    subgraph Adapters[Interface Adapters]
        CTRL[Controller / Mapper]
        GW[ArmGateway Implementation]
    end
    subgraph UC[Use Cases]
        INP[Input Port<br/>PickCommand]
        INT[PlanAndExecutePick<br/>Interactor]
        OUT[Output Port<br/>ArmControl]
    end
    subgraph ENT[Entities]
        E[Pose, Limits,<br/>Safety Rules]
    end
    ROS --> CTRL
    CTRL --> INP
    INP --> INT
    INT --> E
    INT --> OUT
    GW -. implements .-> OUT
    GW --> DRV
```

#### Hexagonal vs. Clean vs. Onion

| Aspect | Hexagonal | Clean | Onion |
| --- | --- | --- | --- |
| Emphasis | Symmetry of ports and adapters; inside vs. outside | Concentric layers with a strict dependency rule | Domain model at center; layers of services around it |
| Layer detail | Two zones (core, adapters); layering inside the core is free | Four named layers (commonly) | Domain model, domain services, application services, infrastructure |
| Inbound/outbound | Explicit driving/driven distinction | Input/output ports around use cases | Implicit |
| Shared principle | Dependencies point inward; core is technology-independent | Same | Same |

In practice the three are largely compatible; teams often combine them: hexagonal port/adapter vocabulary with Clean's layer names.

---

### Mapping to Robotics Systems

| Concern | Placement | Notes |
| --- | --- | --- |
| Kinematics, planning algorithms, state machines | Core (entities/use cases) | Pure functions or classes with no I/O |
| Safety rules (speed limits, keep-out zones) | Core (entities) | Testable independent of hardware; the *enforcing* hardware safety layer remains separate and independent |
| Sensor acquisition | Outbound adapter behind `PerceptionPort` | Hides camera model, driver, and transport |
| Actuation | Outbound adapter behind `ArmControlPort` / `BaseControlPort` | Hides vendor protocol, fieldbus, or ROS controllers |
| Time | Outbound port (`ClockPort`) | Enables deterministic replay and simulation time |
| Persistence of maps and logs | Outbound adapter behind repository ports | Files, databases, cloud stores |
| ROS 2 topics, services, actions, parameters | Adapters (inbound and outbound) | Middleware is a plugin, not the architecture |
| Operator UI, fleet manager | Inbound adapters | REST/gRPC/WebSocket |
| Real-time control loop | Often a dedicated real-time component | May need a separate core with allocation-free, bounded-time code; see cautions below |

#### Layered Package Layout (Example)



```
robot_pick/
├── domain/                 # Entities: no external imports
│   ├── pose.py
│   ├── limits.py
│   └── safety_rules.py
├── application/            # Use cases + ports (interfaces)
│   ├── ports/
│   │   ├── inbound.py      # PickCommandPort
│   │   └── outbound.py     # ArmControlPort, PerceptionPort, ClockPort
│   └── use_cases/
│       └── plan_and_execute_pick.py
├── adapters/
│   ├── inbound/
│   │   ├── ros2_action_server.py
│   │   └── rest_api.py
│   └── outbound/
│       ├── vendor_arm_driver.py
│       ├── ros2_camera_adapter.py
│       └── sim_arm_adapter.py
├── bootstrap/              # Composition root: wiring
│   └── main.py
└── tests/
    ├── unit/               # Domain + use cases with fakes
    ├── contract/           # Port contract tests against each adapter
    └── integration/
```

The **composition root** (`bootstrap`) is the only place that knows about concrete classes and wires adapters into the core.

---

### Implementation Examples

#### Example: Domain, Ports, and Use Case (Python)

```python
# domain/pose.py
from dataclasses import dataclass

@dataclass(frozen=True)
class Position:
    x: float
    y: float
    z: float

# domain/safety_rules.py
from .pose import Position

class Workspace:
    def __init__(self, x_range, y_range, z_max):
        self.x_range, self.y_range, self.z_max = x_range, y_range, z_max

    def contains(self, p: Position) -> bool:
        return (self.x_range[0] <= p.x <= self.x_range[1]
                and self.y_range[0] <= p.y <= self.y_range[1]
                and 0.0 <= p.z <= self.z_max)
```

```python
# application/ports/outbound.py
from abc import ABC, abstractmethod
from typing import List
from domain.pose import Position

class PerceptionPort(ABC):
    @abstractmethod
    def detect_objects(self) -> List[Position]: ...

class ArmControlPort(ABC):
    @abstractmethod
    def move_to(self, target: Position) -> bool: ...
    @abstractmethod
    def stop(self) -> None: ...

# application/ports/inbound.py
class PickCommandPort(ABC):
    @abstractmethod
    def pick_nearest(self) -> str: ...
```

```python
# application/use_cases/plan_and_execute_pick.py
from application.ports.inbound import PickCommandPort
from application.ports.outbound import PerceptionPort, ArmControlPort
from domain.safety_rules import Workspace

class PlanAndExecutePick(PickCommandPort):
    def __init__(self, perception: PerceptionPort, arm: ArmControlPort, workspace: Workspace):
        self._perception = perception
        self._arm = arm
        self._workspace = workspace

    def pick_nearest(self) -> str:
        candidates = [p for p in self._perception.detect_objects()
                      if self._workspace.contains(p)]
        if not candidates:
            return "NO_REACHABLE_OBJECT"
        target = min(candidates, key=lambda p: p.x**2 + p.y**2 + p.z**2)
        return "SUCCESS" if self._arm.move_to(target) else "MOTION_FAILED"
```

#### Example: Fake Adapters and Unit Test (No Hardware, No ROS)

```python
# tests/unit/test_pick.py
from domain.pose import Position
from domain.safety_rules import Workspace
from application.ports.outbound import PerceptionPort, ArmControlPort
from application.use_cases.plan_and_execute_pick import PlanAndExecutePick

class FakePerception(PerceptionPort):
    def __init__(self, items): self.items = items
    def detect_objects(self): return self.items

class RecordingArm(ArmControlPort):
    def __init__(self): self.commands = []
    def move_to(self, target): self.commands.append(target); return True
    def stop(self): self.commands.append("STOP")

def test_ignores_objects_outside_workspace():
    ws = Workspace((0.0, 1.0), (-0.5, 0.5), 0.4)
    arm = RecordingArm()
    perception = FakePerception([Position(0.5, 0.0, 0.9),   # too high
                                 Position(0.6, 0.1, 0.1)])  # valid
    uc = PlanAndExecutePick(perception, arm, ws)

    assert uc.pick_nearest() == "SUCCESS"
    assert arm.commands == [Position(0.6, 0.1, 0.1)]

def test_no_motion_when_nothing_reachable():
    ws = Workspace((0.0, 1.0), (-0.5, 0.5), 0.4)
    arm = RecordingArm()
    uc = PlanAndExecutePick(FakePerception([Position(2.0, 0.0, 0.1)]), arm, ws)
    assert uc.pick_nearest() == "NO_REACHABLE_OBJECT"
    assert arm.commands == []
```

**Output** (running `pytest`):



```
tests/unit/test_pick.py ..                                   [100%]
2 passed
```

The safety-relevant workspace rule is verified in milliseconds, with no simulator, no middleware, and no robot.

#### Example: Driven Adapter for a Vendor Arm and a Simulator

```python
# adapters/outbound/vendor_arm_driver.py
import serial
from application.ports.outbound import ArmControlPort
from domain.pose import Position

class VendorArmAdapter(ArmControlPort):
    def __init__(self, port: str):
        self._ser = serial.Serial(port, 115200, timeout=1.0)

    def move_to(self, target: Position) -> bool:
        cmd = f"MOVE {target.x:.4f} {target.y:.4f} {target.z:.4f}\n"   # vendor protocol
        self._ser.write(cmd.encode())
        return self._ser.readline().strip() == b"OK"

    def stop(self) -> None:
        self._ser.write(b"STOP\n")

# adapters/outbound/sim_arm_adapter.py
class SimArmAdapter(ArmControlPort):
    def __init__(self, sim): self._sim = sim
    def move_to(self, target): return self._sim.teleport_end_effector(target.x, target.y, target.z)
    def stop(self): self._sim.halt()
```

Both satisfy the same port; the core is unaware which is active.

#### Example: Driving Adapter (ROS 2 Action Server) and Composition Root

```python
# adapters/inbound/ros2_action_server.py
import rclpy
from rclpy.node import Node
from rclpy.action import ActionServer
from robot_interfaces.action import Pick       # middleware type stays in the adapter
from application.ports.inbound import PickCommandPort

class PickActionAdapter(Node):
    def __init__(self, pick_port: PickCommandPort):
        super().__init__("pick_action_adapter")
        self._pick = pick_port
        self._server = ActionServer(self, Pick, "pick_nearest", self._execute)

    def _execute(self, goal_handle):
        result = Pick.Result()
        result.status = self._pick.pick_nearest()       # translate to/from domain
        goal_handle.succeed()
        return result

# bootstrap/main.py  (composition root)
import os, rclpy
from domain.safety_rules import Workspace
from application.use_cases.plan_and_execute_pick import PlanAndExecutePick
from adapters.inbound.ros2_action_server import PickActionAdapter
from adapters.outbound.vendor_arm_driver import VendorArmAdapter
from adapters.outbound.sim_arm_adapter import SimArmAdapter
from adapters.outbound.ros2_camera_adapter import Ros2CameraAdapter

def main():
    rclpy.init()
    ws = Workspace((0.0, 1.0), (-0.5, 0.5), 0.4)
    arm = SimArmAdapter(make_sim()) if os.getenv("USE_SIM") else VendorArmAdapter("/dev/ttyUSB0")
    perception = Ros2CameraAdapter()
    use_case = PlanAndExecutePick(perception, arm, ws)
    rclpy.spin(PickActionAdapter(use_case))
```

Switching between simulation and hardware changes only the composition root, not the core. (`make_sim` is a placeholder for the simulator factory.)

#### Example: Port Contract Test

A contract test runs the same assertions against every adapter that implements a port, catching adapter drift:

```python
import pytest
from domain.pose import Position

@pytest.fixture(params=["sim", "recording_fake"])   # add "hardware" for HIL runs
def arm(request):
    return build_arm_adapter(request.param)          # project-specific factory

def test_move_to_returns_bool_and_stop_is_safe(arm):
    assert isinstance(arm.move_to(Position(0.5, 0.0, 0.2)), bool)
    arm.stop()                                       # must not raise, idempotent
    arm.stop()
```

---

### Data Mapping at Boundaries

Adapters translate between external representations and domain types. Keep mapping explicit and testable.

| Direction | Mapping | Pitfall |
| --- | --- | --- |
| Inbound | ROS message / JSON / protobuf → domain object | Leaking message types into the core |
| Outbound | Domain object → vendor command / message | Unit or frame mismatches (mm vs. m, degrees vs. radians) |
| Time | Middleware timestamps → domain time | Mixing wall time and simulation time |
| Errors | Driver exceptions / error codes → domain error types | Vendor-specific exceptions crossing the boundary |
| Frames | Sensor frame → domain frame using transform lookup | Hidden dependency on a TF tree inside the core |

Unit and frame conversion belongs in adapters, so the core works in a single, documented convention (for example, SI units and a fixed world frame).

---

### Robotics-Specific Considerations

1. **Real-time constraints.** Virtual dispatch, dynamic allocation, and garbage collection can jeopardize deterministic timing. For hard real-time loops, use compile-time polymorphism (C++ templates, static dispatch) or keep the control core allocation-free; ports may be function pointers or template parameters rather than virtual interfaces. Measure jitter on the target platform.
2. **Safety architecture.** The pattern isolates safety *logic* for testing but does not replace independent safety mechanisms. Safety-rated hardware (safety PLCs, safe torque off, certified controllers) should operate independently of the application core, and certification requirements (e.g., IEC 61508, ISO 13849) may constrain what can be abstracted.
3. **Streaming data.** High-bandwidth sensor streams (point clouds, images) may make copy-at-the-boundary expensive. Use zero-copy views, shared memory, or pass handles that the domain treats as opaque, while keeping middleware types out of the core.
4. **Asynchrony.** Robotics is callback- and event-driven. Ports may expose asynchronous APIs (futures, callbacks, event streams) rather than blocking calls; decide on a concurrency model in the port contract (threading, executor, async I/O).
5. **Long-running actions.** Ports for motion and tasks often need start, feedback, cancel, and result semantics (analogous to ROS actions) without referencing ROS types.
6. **Configuration and parameters.** Inject configuration through constructors from the composition root; avoid the core reading global parameter servers or environment variables.
7. **Behavior trees and state machines.** Nodes or states that call hardware should call ports; the tree or state machine can live in the core with adapters providing leaf implementations.
8. **Simulation fidelity.** A simulator adapter validates logic but is not evidence of hardware behavior; keep hardware-in-the-loop and field tests in the verification plan.
9. **Component frameworks.** ROS 2 component/lifecycle nodes, OPC UA information models, and AUTOSAR-style components can serve as adapter layers; keep their generated types at the edge.
10. **Machine-learning components.** Model inference is typically an outbound adapter behind a perception port; model versioning and preprocessing conventions are part of the adapter contract.

---

### Architecture in a Robotics Software Stack

```mermaid
flowchart TD
    subgraph Inbound[Inbound Adapters]
        A1[ROS 2 Action / Service]
        A2[Fleet Manager API]
        A3[Operator UI]
    end
    subgraph Core[Application Core]
        UC[Use Cases:<br/>Pick, Navigate, Safe Stop]
        DM[Domain Model:<br/>Poses, Limits, Safety Rules]
        PT[Ports]
    end
    subgraph Outbound[Outbound Adapters]
        B1[Arm Driver / ros2_control]
        B2[Sensor Drivers]
        B3[Map / Log Storage]
        B4[Simulator Bridge]
    end
    A1 --> UC
    A2 --> UC
    A3 --> UC
    UC --> DM
    UC --> PT
    PT --> B1
    PT --> B2
    PT --> B3
    PT --> B4
    SAFE[Independent Safety Layer<br/>safety PLC / STO] -. supervises .-> B1
```

---

### Testing Strategy

| Level | Target | Technique |
| --- | --- | --- |
| Unit | Entities and use cases | Fakes for outbound ports; deterministic clock |
| Contract | Each adapter against its port | Shared parametrized tests |
| Component | Adapter + real library/middleware | ROS 2 launch tests, mock serial |
| Integration | Core + real adapters in simulation | Simulator, scripted scenarios |
| Hardware-in-the-loop | Real controller or sensor with simulated environment | Timing and interface validation |
| System / field | Complete robot in operational context | Acceptance and validation campaigns |

Because the core depends only on ports, most behavioral testing (including fault injection such as sensor dropout, motion failure, and timeouts) can occur at the unit level at high speed.

---

### Trade-offs and When to Apply

| Favors the pattern | Argues against (or for lighter application) |
| --- | --- |
| Long-lived product with multiple hardware variants | Throwaway prototype or one-off experiment |
| Need to run in simulation, HIL, and production | Tiny node with a single, stable dependency |
| Safety-relevant logic requiring thorough automated testing | Extremely tight real-time loops where indirection costs dominate |
| Multiple delivery channels (ROS, REST, UI, CLI) | Team unfamiliar with the style and short on time |
| Middleware migration expected (ROS 1 to ROS 2, DDS vendors) | Very small codebase where boundaries add more code than value |
| Multi-team development requiring stable interfaces | Data-flow-centric pipelines better expressed as dataflow graphs |

A pragmatic approach: apply the style fully to the *domain-heavy* parts (task logic, safety rules, planning orchestration) and use thinner boundaries for hot paths and simple glue.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Leaking middleware types (ROS messages) into the core | Core becomes untestable without ROS | Map at the adapter; use domain types |
| Ports shaped like the technology (`publish_topic`) | Adapter details bleed into the core | Design ports in domain language |
| Anemic ports with one giant interface | Hard to fake, tight coupling | Split by role (interface segregation) |
| Over-abstracting everything | Boilerplate, slower development | Abstract only volatile or external dependencies |
| Business logic in adapters | Duplication across adapters, missed tests | Keep adapters thin: translate and delegate |
| Framework-driven design ("the framework is the architecture") | Lock-in | Treat frameworks as plugins at the outer layer |
| Hidden globals or singletons (global clock, parameter server) | Non-deterministic tests | Inject dependencies through constructors |
| Circular dependencies between layers | Violates the dependency rule | Enforce with import-lint tools or architecture tests |
| Ignoring latency and copies at boundaries | Missed deadlines, high CPU | Profile; use zero-copy or static dispatch on hot paths |
| Assuming architecture provides safety certification | False assurance | Maintain independent safety mechanisms and formal safety processes |
| Unversioned port contracts | Adapter and core drift apart | Version interfaces; run contract tests in CI |

**Enforcing the Dependency Rule automatically** (Python example using an architecture test):

```python
import ast, pathlib

FORBIDDEN_IN_CORE = {"rclpy", "serial", "geometry_msgs", "sensor_msgs", "flask"}

def test_core_has_no_outer_imports():
    for layer in ("domain", "application"):
        for path in pathlib.Path(layer).rglob("*.py"):
            tree = ast.parse(path.read_text())
            for node in ast.walk(tree):
                names = []
                if isinstance(node, ast.Import):
                    names = [a.name.split(".")[0] for a in node.names]
                elif isinstance(node, ast.ImportFrom) and node.module:
                    names = [node.module.split(".")[0]]
                assert not (set(names) & FORBIDDEN_IN_CORE), f"{path} imports {names}"
```

Equivalent checks exist for C++ (include-what-you-use rules, CMake target dependency constraints) and Java (ArchUnit-style tests).

---

### Migration Path for an Existing Node

1. **Characterize:** write tests (or record scenarios) capturing current behavior.
2. **Extract domain logic** into plain classes and functions with no middleware or driver imports.
3. **Define outbound ports** for each external dependency the extracted logic uses.
4. **Wrap existing code** (driver calls, publishers) into outbound adapters implementing those ports.
5. **Introduce an inbound adapter** (the original callback or action server) that translates and delegates to a use case.
6. **Create the composition root** and move construction and configuration there.
7. **Add fakes and unit tests**, then contract tests for adapters.
8. **Add architecture tests** to prevent regression of the dependency rule.

---

**Conclusion**

Hexagonal and Clean Architecture organize software around a technology-independent core protected by ports, with adapters translating between that core and middleware, hardware, storage, and user interfaces. The unifying rule is that source dependencies point inward, with dependency inversion resolving outward control flow. In robotics and automation, this yields cores that are testable without hardware, portable across simulation and production, resilient to middleware and vendor changes, and clearer about where safety rules live. The cost is added indirection and mapping code, so the style should be applied where domain logic, longevity, and variability justify it, with careful attention to real-time performance, streaming data costs, and the fact that architecture-level isolation does not replace independent safety mechanisms or certification processes. Performance and behavior at boundaries may vary by language, runtime, and middleware, so measure on the target platform.

**Next Steps**

- Dependency injection and composition root patterns in C++ and Python
- Layered and component-based architectures for robot software
- Domain-driven design (bounded contexts, aggregates) for automation systems
- Behavior trees and state machines as core orchestration models
- ros2_control and hardware abstraction layers as outbound adapters
- Contract testing and simulation-based verification strategies
- Real-time-safe design: static polymorphism, lock-free interfaces, and memory pools
- Architecture fitness functions and automated dependency enforcement
- Event-driven and publish-subscribe architectural styles
- Safety architecture patterns: monitor-actuator, redundancy, and safety kernels
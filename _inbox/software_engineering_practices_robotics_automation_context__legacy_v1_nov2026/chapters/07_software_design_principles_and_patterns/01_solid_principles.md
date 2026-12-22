## SOLID Principles


### Overview and Scope

**SOLID** is a mnemonic for five object-oriented design principles popularized by Robert C. Martin and named by Michael Feathers. They guide how to structure classes, modules, and interfaces so that software stays easy to change, test, and extend as requirements evolve.

| Letter | Principle | One-line statement |
| --- | --- | --- |
| S | Single Responsibility Principle (SRP) | A module should have one, and only one, reason to change |
| O | Open/Closed Principle (OCP) | Software entities should be open for extension but closed for modification |
| L | Liskov Substitution Principle (LSP) | Subtypes must be substitutable for their base types without breaking correctness |
| I | Interface Segregation Principle (ISP) | Clients should not be forced to depend on methods they do not use |
| D | Dependency Inversion Principle (DIP) | High-level policy should depend on abstractions, not on low-level details |

In robotics and automation software, SOLID matters because systems combine volatile elements (sensors, vendors, kinematics, fleet protocols, safety rules) with stable ones (mission logic, planning algorithms). Isolating volatility behind stable abstractions lets a team swap a LiDAR driver, add a gripper type, or move from simulation to hardware without rewriting mission logic.

**Key Points**

- SOLID principles are heuristics, not laws. They trade upfront abstraction cost for lower long-term change cost, and over-application produces needless indirection.
- They are about **managing dependencies and reasons for change**. Most violations show up as a change in one place forcing edits in many others.
- Although phrased for OOP, they apply to functions, modules, packages, ROS 2 nodes, and services.
- In real-time and safety-critical code, abstraction has costs (virtual dispatch, heap allocation, indirection). Apply the principles at boundaries where flexibility pays off, and measure the hot paths.

### Terminology

| Term | Meaning |
| --- | --- |
| Responsibility | A reason to change, tied to one stakeholder or axis of change |
| Cohesion | How strongly the elements of a module belong together |
| Coupling | Degree to which one module depends on another |
| Abstraction | An interface or contract hiding implementation details |
| Polymorphism | Using different implementations through a common interface |
| Contract | The preconditions, postconditions, and invariants a type promises |
| Precondition | What must hold before an operation is called |
| Postcondition | What an operation guarantees after it returns |
| Invariant | A condition that always holds for an object's valid states |
| Dependency injection (DI) | Supplying a component's dependencies from outside instead of constructing them internally |
| Composition root | The single place where the object graph is assembled |
| Fat interface | An interface with many unrelated methods |
| Code smell | A surface symptom that suggests a deeper design problem |

### Running Example Domain

Examples use a small robotics domain: a mobile robot with sensors, motion commands, mission logic, and telemetry. Code is Python for brevity, with a C++ example where language features matter. Type hints and `typing.Protocol` express interfaces.

### S: Single Responsibility Principle

**Statement.** A module should have only one reason to change. "Reason to change" is best read as **one stakeholder or one axis of change**, not "does only one tiny thing." A class that both computes a trajectory and writes logs answers to two different groups (motion engineers and operations/observability staff), so it changes for two unrelated reasons.

**Symptoms of violation**

- Class names containing "And", "Manager", "Handler", or "Util" that accumulate unrelated methods.
- A change to report formatting requires retesting motion code.
- Unit tests need many mocks that have nothing to do with the behavior under test.
- Merge conflicts between teams in the same file.

**Example: Violation**

```python
import json
import math

class NavigationController:
    def __init__(self, robot_ip: str):
        self.robot_ip = robot_ip

    def compute_velocity(self, pose, goal):
        dx, dy = goal[0] - pose[0], goal[1] - pose[1]
        distance = math.hypot(dx, dy)
        return min(0.5, distance)  # planning logic

    def send_command(self, v):
        import socket
        s = socket.create_connection((self.robot_ip, 9000))
        s.sendall(json.dumps({"v": v}).encode())  # transport logic
        s.close()

    def log_step(self, pose, v):
        with open("/var/log/nav.log", "a") as f:  # persistence/logging logic
            f.write(f"{pose} {v}\n")

    def step(self, pose, goal):
        v = self.compute_velocity(pose, goal)
        self.send_command(v)
        self.log_step(pose, v)
```

This class changes when the control law changes, when the wire protocol changes, and when the logging format changes: three reasons.

**Example: Refactored**

```python
import math
from typing import Protocol

class VelocityPlanner:
    """Reason to change: control law."""
    def __init__(self, max_speed: float = 0.5):
        self.max_speed = max_speed

    def compute(self, pose, goal) -> float:
        distance = math.hypot(goal[0] - pose[0], goal[1] - pose[1])
        return min(self.max_speed, distance)

class CommandSink(Protocol):
    def send_velocity(self, v: float) -> None: ...

class TcpCommandSink:
    """Reason to change: robot wire protocol."""
    def __init__(self, ip: str, port: int = 9000):
        self.ip, self.port = ip, port

    def send_velocity(self, v: float) -> None:
        import json, socket
        with socket.create_connection((self.ip, self.port)) as s:
            s.sendall(json.dumps({"v": v}).encode())

class StepLogger(Protocol):
    def record(self, pose, v: float) -> None: ...

class FileStepLogger:
    """Reason to change: logging format and destination."""
    def __init__(self, path: str):
        self.path = path

    def record(self, pose, v: float) -> None:
        with open(self.path, "a") as f:
            f.write(f"{pose} {v}\n")

class NavigationController:
    """Reason to change: how the steps are orchestrated."""
    def __init__(self, planner: VelocityPlanner,
                 sink: CommandSink, logger: StepLogger):
        self.planner, self.sink, self.logger = planner, sink, logger

    def step(self, pose, goal) -> None:
        v = self.planner.compute(pose, goal)
        self.sink.send_velocity(v)
        self.logger.record(pose, v)
```

**Key Points**

- Splitting by **stakeholder or axis of change** is the goal. Splitting into dozens of one-method classes for its own sake is a common overcorrection.
- Orchestrating classes (like `NavigationController`) are legitimate: their single responsibility is coordination.
- A ROS 2 analogue: separate the node's communication wiring (publishers, subscribers, timers) from the algorithm class so the algorithm is unit-testable without a running middleware.

### O: Open/Closed Principle

**Statement.** Software entities should be open for extension but closed for modification. New behavior should be added by writing new code (a new subclass, plugin, or strategy), not by editing tested existing code. The mechanism is usually **abstraction plus polymorphism**.

**Symptoms of violation**

- Long `if/elif` or `switch` chains on a type tag that grow with every new variant.
- Adding a new sensor, gripper, or robot model requires editing many files.
- Regression risk each time a variant is added.

**Example: Violation**

```python
def read_distance(sensor_type: str, raw):
    if sensor_type == "lidar":
        return min(raw["ranges"])
    elif sensor_type == "ultrasonic":
        return raw["echo_us"] * 0.000343 / 2
    elif sensor_type == "tof":
        return raw["mm"] / 1000.0
    else:
        raise ValueError(sensor_type)  # every new sensor edits this function
```

**Example: Refactored with a Strategy and Registry**

```python
from typing import Protocol, Callable

class DistanceSensor(Protocol):
    def distance_m(self, raw: dict) -> float: ...

class LidarSensor:
    def distance_m(self, raw: dict) -> float:
        return min(raw["ranges"])

class UltrasonicSensor:
    SPEED_OF_SOUND = 343.0  # m/s, assumes ~20 C air
    def distance_m(self, raw: dict) -> float:
        return raw["echo_us"] * 1e-6 * self.SPEED_OF_SOUND / 2

class ToFSensor:
    def distance_m(self, raw: dict) -> float:
        return raw["mm"] / 1000.0

_REGISTRY: dict[str, Callable[[], DistanceSensor]] = {}

def register_sensor(name: str):
    def deco(factory):
        _REGISTRY[name] = factory
        return factory
    return deco

register_sensor("lidar")(LidarSensor)
register_sensor("ultrasonic")(UltrasonicSensor)
register_sensor("tof")(ToFSensor)

def make_sensor(name: str) -> DistanceSensor:
    try:
        return _REGISTRY[name]()
    except KeyError:
        raise ValueError(f"Unknown sensor '{name}'") from None

# Adding a radar sensor = a new class plus one register call. No existing code changes.
```

**Design mechanisms for OCP**

| Mechanism | Description | Robotics example |
| --- | --- | --- |
| Strategy pattern | Swap algorithms behind one interface | Local planners (DWB, TEB, MPPI) |
| Plugin / registry | Discover implementations at runtime | ROS 2 pluginlib for planners and controllers |
| Decorator | Wrap to add behavior | Adding rate limiting or logging around a command sink |
| Template method | Fixed skeleton with overridable steps | A mission lifecycle with `on_start`/`on_stop` hooks |
| Observer / events | Add subscribers without changing the publisher | Extra telemetry consumers on a state topic |
| Configuration-driven composition | Choose implementations by config | Selecting the driver in a launch file |

**Key Points**

- "Closed" is relative to a *kind of change you anticipated*. You cannot be closed against every change, so choose abstractions where change is **probable** (a sensor list that has grown before), not everywhere.
- Prefer to introduce the abstraction when the **second or third variant appears** (the "rule of three"), because guessing the axis of variation early often yields the wrong abstraction.
- Data-driven configuration can satisfy OCP without class hierarchies. A dictionary of parameters may be cheaper than polymorphism.

### L: Liskov Substitution Principle

**Statement.** If `S` is a subtype of `T`, objects of type `T` may be replaced with objects of type `S` without altering the correctness of the program. Barbara Liskov's formulation is behavioral: subtypes must honor the **contract** of the base type, not merely its method signatures.

**Contract rules (Design by Contract)**

- **Preconditions cannot be strengthened** in a subtype (it must accept at least what the base accepts).
- **Postconditions cannot be weakened** (it must guarantee at least what the base guarantees).
- **Invariants must be preserved.**
- **Exceptions:** a subtype should not throw new, unexpected exception types that callers of the base cannot anticipate.
- **History constraint:** a subtype should not allow state changes the base type forbids.

Type-system analogues: parameter types are **contravariant** (a subtype may accept wider inputs) and return types are **covariant** (a subtype may return narrower outputs). Whether a language enforces this varies.

**Symptoms of violation**

- Subclass methods that raise `NotImplementedError`, do nothing, or return a sentinel unexpectedly.
- Client code using `isinstance` checks to special-case a subtype.
- Overrides that require callers to know which concrete class they hold.

**Example: Violation**

```python
class Drive:
    def move(self, linear: float, angular: float) -> None:
        """Accepts any linear in [-1, 1] and any angular in [-1, 1]."""
        ...

class DifferentialDrive(Drive):
    def move(self, linear, angular):
        ...  # honors both

class LinearRail(Drive):
    def move(self, linear, angular):
        if angular != 0:
            raise ValueError("Rail cannot rotate")  # strengthened precondition
        ...
```

A caller holding a `Drive` reference and passing `angular=0.3` breaks when given a `LinearRail`. The subtype narrowed what it accepts.

**Example: Refactored (segregate the capabilities)**

```python
from typing import Protocol

class LinearMotion(Protocol):
    def move_linear(self, speed: float) -> None: ...

class AngularMotion(Protocol):
    def rotate(self, rate: float) -> None: ...

class DifferentialDrive:
    def move_linear(self, speed: float) -> None: ...
    def rotate(self, rate: float) -> None: ...

class LinearRail:
    def move_linear(self, speed: float) -> None: ...   # only what it can honor

def drive_to_end(axis: LinearMotion):
    axis.move_linear(0.2)   # works for both types

def spin_in_place(base: AngularMotion):
    base.rotate(0.5)        # only accepts things that can actually rotate
```

**Example: Contract Preserved with Covariant Return (C++)**

```cpp
#include <memory>
#include <optional>

struct Pose { double x, y, theta; };

class Localizer {
public:
    virtual ~Localizer() = default;
    // Contract: returns a pose estimate or nullopt if not converged.
    // Never throws for "not converged".
    virtual std::optional<Pose> estimate() = 0;
};

class AmclLocalizer : public Localizer {
public:
    std::optional<Pose> estimate() override {
        // Honors the same contract: nullopt if not converged
        return std::nullopt;
    }
};

// Violation would be: an override that throws std::runtime_error when
// not converged, breaking callers that only check for nullopt.
```

**Common LSP traps**

| Trap | Why it breaks substitutability |
| --- | --- |
| Square-Rectangle style mutators | Setting one dimension silently changes another, breaking base invariants |
| Read-only subtype of a mutable base | Setter calls fail or are ignored |
| Stub implementations (`pass`) | Callers assume the operation had an effect |
| Stricter input validation | Callers valid for the base fail for the subtype |
| Different units or coordinate frames | Same signature, different meaning (meters versus millimeters) |
| Blocking versus non-blocking overrides | Timing contract changed, which can break real-time callers |

**Key Points**

- LSP is about **behavior**, so a compiler cannot fully verify it. Contract tests, meaning one shared test suite run against every implementation of an interface, are the practical enforcement tool.
- In robotics, hardware abstraction layers are exactly where LSP matters: a `Gripper` interface implemented by a vacuum gripper and a two-finger gripper must agree on semantics such as what `close()` means and how `is_holding()` is reported.
- Timing and units belong to the contract. Document them.

**Example: Reusable Contract Test**

```python
import pytest

class RangeSensorContract:
    """Run against every RangeSensor implementation."""
    def make_sensor(self):
        raise NotImplementedError

    def test_distance_is_non_negative(self):
        s = self.make_sensor()
        assert s.read_m() >= 0.0

    def test_distance_is_in_meters(self):
        s = self.make_sensor()
        assert s.read_m() < 1000.0   # catches accidental millimeter values

class TestLidarContract(RangeSensorContract):
    def make_sensor(self):
        return FakeLidar()

class TestUltrasonicContract(RangeSensorContract):
    def make_sensor(self):
        return FakeUltrasonic()
```

### I: Interface Segregation Principle

**Statement.** No client should be forced to depend on methods it does not use. Prefer several small, role-specific interfaces over one general-purpose "fat" interface. ISP reduces coupling: a client changes only when methods it actually calls change.

**Symptoms of violation**

- Implementations with many empty or exception-throwing methods.
- Test doubles that must stub a dozen methods when the test uses one.
- Recompiling or redeploying unrelated clients when an unrelated method changes.

**Example: Violation**

```python
from abc import ABC, abstractmethod

class Robot(ABC):
    @abstractmethod
    def drive(self, v: float, w: float): ...
    @abstractmethod
    def move_arm(self, joints: list[float]): ...
    @abstractmethod
    def grip(self, force: float): ...
    @abstractmethod
    def dock_and_charge(self): ...
    @abstractmethod
    def read_lidar(self) -> list[float]: ...

class SimpleAMR(Robot):
    def drive(self, v, w): ...
    def move_arm(self, joints): raise NotImplementedError   # no arm
    def grip(self, force): raise NotImplementedError        # no gripper
    def dock_and_charge(self): ...
    def read_lidar(self): ...
```

**Example: Refactored into Role Interfaces**

```python
from typing import Protocol

class Drivable(Protocol):
    def drive(self, v: float, w: float) -> None: ...

class ArmControl(Protocol):
    def move_arm(self, joints: list[float]) -> None: ...

class Grasping(Protocol):
    def grip(self, force: float) -> None: ...

class Chargeable(Protocol):
    def dock_and_charge(self) -> None: ...

class RangeScanner(Protocol):
    def read_lidar(self) -> list[float]: ...

class SimpleAMR:
    def drive(self, v, w) -> None: ...
    def dock_and_charge(self) -> None: ...
    def read_lidar(self) -> list[float]: ...

class MobileManipulator(SimpleAMR):
    def move_arm(self, joints) -> None: ...
    def grip(self, force) -> None: ...

# Clients declare only the roles they need
def patrol(base: Drivable, scanner: RangeScanner): ...
def pick(arm: ArmControl, gripper: Grasping): ...
def end_of_shift(base: Chargeable): ...
```

**Key Points**

- Design interfaces from the **client's point of view** ("role interfaces"), not from the implementer's list of capabilities.
- `typing.Protocol` gives structural typing in Python, so a class satisfies an interface without inheriting from it. In C++, small abstract classes or concepts (C++20) play the same role. In ROS 2, a narrow message or service definition is the interface, and one giant message carrying unrelated fields is the fat-interface analogue.
- Too many tiny interfaces make code harder to navigate. Group methods that **change together and are used together**.
- ISP and SRP reinforce each other: a fat interface usually signals a class with multiple responsibilities.

### D: Dependency Inversion Principle

**Statement.** Two rules:

1. High-level modules should not depend on low-level modules. Both should depend on abstractions.
2. Abstractions should not depend on details. Details should depend on abstractions.

"Inversion" refers to the **direction of the source-code dependency** relative to the flow of control. The high-level policy (mission logic) *owns* the abstraction (the interface it needs), and low-level details (drivers) implement it, so the dependency arrow points toward the policy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="sans-serif" font-size="13">
<title>Dependency Inversion (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Dependency Inversion (svg_diagram)</text>
<rect x="20" y="44" width="350" height="270" fill="#fdeeee" stroke="#c94a4a" rx="8" />
<text x="195" y="68" text-anchor="middle" font-weight="bold">Before: Policy Depends on Detail</text>
<rect x="85" y="90" width="220" height="50" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="195" y="120" text-anchor="middle">MissionLogic (high level)</text>
<rect x="85" y="220" width="220" height="50" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="195" y="250" text-anchor="middle">VendorXMotorDriver (detail)</text>
<line x1="195" y1="140" x2="195" y2="220" stroke="#c94a4a" stroke-width="2" />
<polygon points="195,220 189,208 201,208" fill="#c94a4a" />
<text x="205" y="184" font-size="12">source dependency</text>
<rect x="410" y="44" width="350" height="270" fill="#eefaf0" stroke="#2e9a4d" rx="8" />
<text x="585" y="68" text-anchor="middle" font-weight="bold">After: Both Depend on Abstraction</text>
<rect x="475" y="86" width="220" height="44" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="585" y="113" text-anchor="middle">MissionLogic (high level)</text>
<rect x="475" y="154" width="220" height="44" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="585" y="181" text-anchor="middle">MotorPort (interface, owned by policy)</text>
<rect x="475" y="240" width="220" height="50" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="585" y="270" text-anchor="middle">VendorXMotorDriver (detail)</text>
<line x1="585" y1="130" x2="585" y2="154" stroke="#2e9a4d" stroke-width="2" />
<polygon points="585,154 579,142 591,142" fill="#2e9a4d" />
<line x1="585" y1="240" x2="585" y2="198" stroke="#2e9a4d" stroke-width="2" stroke-dasharray="5,3" />
<polygon points="585,198 579,210 591,210" fill="#2e9a4d" />
<text x="600" y="224" font-size="12">implements</text>
</svg>

**Example: Violation**

```python
class VendorXMotorDriver:
    def set_rpm(self, rpm: int): ...

class MissionLogic:
    def __init__(self):
        self.motor = VendorXMotorDriver()   # hard-wired concrete dependency

    def run(self):
        self.motor.set_rpm(120)
```

Testing `MissionLogic` requires the vendor driver (and often real hardware), and switching vendors edits the mission code.

**Example: Refactored with Constructor Injection**

```python
from typing import Protocol

class MotorPort(Protocol):
    """Abstraction owned by the high-level policy, expressed in domain terms."""
    def set_speed(self, meters_per_second: float) -> None: ...

class MissionLogic:
    def __init__(self, motor: MotorPort):
        self.motor = motor

    def run(self):
        self.motor.set_speed(0.4)

class VendorXMotorAdapter:
    """Detail: adapts vendor API and units to the port."""
    WHEEL_RADIUS_M = 0.1

    def __init__(self, driver):
        self.driver = driver

    def set_speed(self, meters_per_second: float) -> None:
        rpm = int(meters_per_second / (2 * 3.14159265 * self.WHEEL_RADIUS_M) * 60)
        self.driver.set_rpm(rpm)

class FakeMotor:
    def __init__(self):
        self.commands = []
    def set_speed(self, meters_per_second: float) -> None:
        self.commands.append(meters_per_second)

# Composition root (the only place that knows the concrete types)
def build_for_hardware() -> MissionLogic:
    return MissionLogic(VendorXMotorAdapter(VendorXMotorDriver()))

# Unit test
def test_mission_commands_speed():
    fake = FakeMotor()
    MissionLogic(fake).run()
    assert fake.commands == [0.4]
```

**Example: DIP in C++ with a Port and Dependency Injection**

```cpp
#include <memory>
#include <utility>

class MotorPort {
public:
    virtual ~MotorPort() = default;
    virtual void set_speed(double meters_per_second) = 0;
};

class MissionLogic {
public:
    explicit MissionLogic(std::unique_ptr<MotorPort> motor)
        : motor_(std::move(motor)) {}
    void run() { motor_->set_speed(0.4); }
private:
    std::unique_ptr<MotorPort> motor_;
};

class SimMotor : public MotorPort {
public:
    void set_speed(double) override { /* update simulator */ }
};

// main(): auto mission = MissionLogic(std::make_unique<SimMotor>());
```

Where virtual dispatch cost matters (tight control loops), a **compile-time** alternative is templates or C++20 concepts: `template <MotorLike M> class MissionLogic { M motor_; ... };`. This keeps the inversion of dependencies without runtime indirection.

**Related but distinct concepts**

| Concept | Meaning |
| --- | --- |
| Dependency Inversion (DIP) | A design principle about the direction of source dependencies |
| Dependency Injection (DI) | A technique that supplies dependencies from outside, one way to achieve DIP |
| Inversion of Control (IoC) | A framework calls your code instead of you calling the framework, a broader idea |
| Service locator | Looking up dependencies from a global registry. It hides dependencies and is usually less testable than constructor injection |
| Ports and Adapters / Hexagonal / Clean Architecture | Architectural styles built on DIP: domain core defines ports, infrastructure supplies adapters |

**Key Points**

- The abstraction should express the **needs of the high-level module** in its own vocabulary (`set_speed` in m/s), not mirror the low-level API (`set_rpm`). Otherwise the detail's shape leaks upward.
- Pass dependencies in via constructors or function parameters, and assemble the object graph in one **composition root**.
- Every abstraction has a cost. Do not invert dependencies on stable, standard-library-level things (for example, a string or list class).
- Frameworks such as ROS 2 can themselves be a "detail". Keeping algorithm cores free of `rclpy`/`rclcpp` imports makes them reusable and testable off-robot.

### Principles Working Together

The five principles are complementary. A single architecture usually applies several at once.

```mermaid
classDiagram
    class MissionLogic {
        +run()
    }
    class MotorPort {
        \<\<interface\>\>
        +set_speed(mps)
    }
    class RangeScanner {
        \<\<interface\>\>
        +read_lidar()
    }
    class VendorXMotorAdapter {
        +set_speed(mps)
    }
    class SimMotor {
        +set_speed(mps)
    }
    class LidarDriver {
        +read_lidar()
    }
    class StepLogger {
        \<\<interface\>\>
        +record(pose, v)
    }
    class FileStepLogger {
        +record(pose, v)
    }
    MissionLogic --> MotorPort : depends on (DIP)
    MissionLogic --> RangeScanner : narrow role (ISP)
    MissionLogic --> StepLogger : separate concern (SRP)
    VendorXMotorAdapter ..|> MotorPort : substitutable (LSP)
    SimMotor ..|> MotorPort : substitutable (LSP)
    LidarDriver ..|> RangeScanner
    FileStepLogger ..|> StepLogger
```

| Principle | Contribution in the diagram |
| --- | --- |
| SRP | Logging, motor access, and scanning are separate components |
| OCP | A new motor type is a new class implementing `MotorPort`, with no edits to `MissionLogic` |
| LSP | `SimMotor` and `VendorXMotorAdapter` honor the same contract, so they are interchangeable |
| ISP | `MissionLogic` depends on small role interfaces, not a monolithic robot class |
| DIP | `MissionLogic` depends on ports it owns, and adapters depend on those ports |

**Example: Full Composition**

```python
class TelemetryMission:
    def __init__(self, motor: MotorPort, scanner: RangeScanner, logger: StepLogger):
        self.motor, self.scanner, self.logger = motor, scanner, logger

    def step(self, pose):
        ranges = self.scanner.read_lidar()
        v = 0.0 if min(ranges) < 0.5 else 0.4
        self.motor.set_speed(v)
        self.logger.record(pose, v)

# Simulation wiring and hardware wiring differ only in the composition root
sim_mission = TelemetryMission(FakeMotor(), FakeScanner([2.0, 3.0]), InMemoryLogger())
```

### Applying SOLID Beyond Classes

| Scope | SRP | OCP | LSP | ISP | DIP |
| --- | --- | --- | --- | --- | --- |
| Function | Does one job at one level of abstraction | Accepts a callback or strategy | Honors documented contract for any valid callable | Takes only the data it needs, not a whole object | Receives collaborators as parameters |
| Module / package | Cohesive purpose, single team owner | Plugin points | Interchangeable implementations | Narrow public API | Depends on interfaces package, not concrete packages |
| ROS 2 node | One capability per node | Swap behavior via parameters and plugins | Any node publishing a topic honors its message semantics and rate | Narrow topics and services | Depend on message and interface packages, not on other nodes' internals |
| Microservice | One business capability | Versioned, additive API changes | Backward-compatible behavior across versions | Consumer-driven contracts | Depend on API contracts, not shared databases |

The package-level cousins of SOLID (the Common Closure Principle, Stable Dependencies Principle, and Stable Abstractions Principle) extend these ideas to component design.

### Testing and Tooling Support

- **Unit tests with fakes.** DIP and ISP make fakes trivial to write, which speeds tests and allows hardware-free CI.
- **Contract tests** enforce LSP across implementations.
- **Static analysis and type checking** (mypy or pyright with `Protocol`; C++ concepts; clang-tidy) catch structural violations.
- **Dependency analysis.** Tools that produce import or include graphs (for example `import-linter` in Python, or include-what-you-use in C++) can enforce that high-level packages never import low-level ones.
- **Code review cues.** Look for growing `if/elif` type switches (OCP), overridden methods that raise `NotImplementedError` (LSP, ISP), and constructors that instantiate concrete collaborators (DIP).

**Example: Enforcing a Dependency Rule with import-linter**

```ini
# .importlinter
[importlinter]
root_package = robotapp

[importlinter:contract:layers]
name = Domain must not depend on infrastructure
type = layers
layers =
    robotapp.infrastructure
    robotapp.application
    robotapp.domain
```

In the `layers` contract, higher-listed layers may import lower-listed ones, so this ordering lets infrastructure import the domain but forbids the domain from importing infrastructure. Verify the contract semantics against the installed version's documentation.

### Trade-offs, Criticism, and Real-Time Considerations

- **Cost of indirection.** More interfaces mean more files, more navigation, and (for virtual dispatch) small runtime costs. In hard real-time loops, prefer static polymorphism (templates, concepts), avoid heap allocation in the loop, and measure.
- **Premature abstraction.** Inventing extension points for changes that never come adds complexity with no payoff. A common guideline is to tolerate duplication once or twice, then abstract.
- **Ambiguity.** "Responsibility" and "reason to change" are subjective, so teams should agree on what constitutes a responsibility in their codebase.
- **OOP-centric phrasing.** Functional and data-oriented styles pursue the same goals differently: higher-order functions instead of strategy classes, plain data with pure functions, and entity-component-system architectures in some robotics and game code. [Inference] These styles can satisfy the intent of OCP and DIP with less ceremony.
- **Safety-critical constraints.** Coding standards for safety-critical systems (for example MISRA C++ or AUTOSAR C++14 guidelines) may restrict dynamic dispatch, dynamic allocation, or inheritance depth. Reconcile SOLID with the standards that apply to the deployment.
- **Not sufficient alone.** SOLID says little about concurrency, performance, error handling, or distributed-system concerns.

### Refactoring Workflow

1. **Find the pain.** Locate code that changes often, breaks often, or is hard to test.
2. **Identify the axis of change.** Ask "who or what causes this to change?"
3. **Characterize current behavior** with tests before altering structure.
4. **Extract the abstraction** in the client's vocabulary (a port or role interface).
5. **Move details behind adapters** and inject them through constructors.
6. **Add contract tests** for the interface so all implementations stay substitutable.
7. **Centralize wiring** in a composition root.
8. **Stop when the pain is gone.** Do not abstract further without a concrete driver.

### Common Pitfalls

1. **Interface for every class.** Single-implementation interfaces created "just in case" add noise with no benefit.
2. **Interpreting SRP as "one method per class."** Responsibility means one reason to change, not one function.
3. **Leaky abstractions.** An interface named for the vendor API (`set_rpm`) keeps the detail's shape in the policy layer.
4. **Inheritance for reuse.** Subclassing to borrow code without an is-a relationship invites LSP violations, so prefer composition.
5. **`NotImplementedError` in overrides.** A reliable signal of LSP or ISP violations.
6. **Type-checking clients.** `isinstance` chains in callers mean the abstraction is missing or wrong.
7. **Service locator as DI.** It hides dependencies and creates global state.
8. **Ignoring units, frames, and timing.** Contracts in robotics must state units, coordinate frames, and rate or latency expectations.
9. **Abstracting the stable.** Inverting dependencies on things that never change is wasted effort.
10. **God composition root.** Wiring code that also contains business logic re-creates the coupling it was meant to remove.

**Conclusion**

SOLID gives a vocabulary for reasoning about change: SRP separates reasons to change, OCP lets behavior grow without editing proven code, LSP keeps implementations honestly interchangeable, ISP keeps clients from depending on what they do not use, and DIP points source dependencies toward stable abstractions that the high-level policy owns. In robotics and automation, these principles pay off most at the boundaries where volatility concentrates: hardware drivers, vendor protocols, middleware, and simulation versus real deployment. Applied with judgment (abstracting where change is likely, measuring cost in real-time paths, and verifying contracts with shared tests), they yield systems that are easier to test, extend, and maintain.

**Related Topics**

- Design by Contract: preconditions, postconditions, and invariants
- Hexagonal (Ports and Adapters) and Clean Architecture
- Dependency injection patterns and composition roots
- Creational and behavioral design patterns (Strategy, Factory, Adapter, Decorator, Observer)
- Package cohesion and coupling principles (REP, CCP, CRP, ADP, SDP, SAP)
- Composition over inheritance and data-oriented design
- Contract testing and test doubles
- ROS 2 pluginlib, ros2_control hardware interfaces, and component design
- Static polymorphism in C++ (templates, concepts, CRTP)
- Refactoring techniques and code smells
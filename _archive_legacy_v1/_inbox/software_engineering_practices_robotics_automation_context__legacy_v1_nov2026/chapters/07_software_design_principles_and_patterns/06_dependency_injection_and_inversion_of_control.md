## Dependency Injection and Inversion of Control


### Overview

**Inversion of Control (IoC)** is a design principle in which a component surrenders control over some aspect of its execution (creating collaborators, deciding when it is invoked, managing its lifecycle) to an external entity such as a framework, container, or caller. It is often summarized as the "Hollywood Principle": *don't call us, we'll call you*.

**Dependency Injection (DI)** is a specific technique for implementing IoC in which an object receives the collaborators it depends on from the outside instead of constructing or locating them itself.

**Dependency Inversion Principle (DIP)** is the "D" in SOLID: high-level modules should not depend on low-level modules; both should depend on abstractions, and abstractions should not depend on details. DIP is a *design rule about dependency direction*; DI is a *mechanism* that helps satisfy it; IoC is the *broader principle* that encompasses DI.

In robotics and automation software, DI is essential because the same control logic must run against real hardware, simulators, and test doubles, and because drivers, planners, and safety monitors are frequently swapped between deployments.

**Key Points**

- IoC is the general principle; DI, Service Locator, Template Method, and event-driven callbacks are all forms of IoC.
- DI separates *object construction* from *object use*.
- DIP dictates *what* depends on *what*; DI dictates *how* the dependency gets supplied.
- The main payoff is testability, substitutability (real hardware vs. simulator), and reduced coupling.
- Examples use Python 3.10+ with type hints. Behavior of specific container libraries varies by library and version.

### Concept Relationships

```mermaid
flowchart TD
    IOC[Inversion of Control: general principle]
    IOC --> DI[Dependency Injection]
    IOC --> SL[Service Locator]
    IOC --> TM[Template Method]
    IOC --> EV[Event / Callback Frameworks]
    DIP[Dependency Inversion Principle: SOLID] -.->|satisfied by| DI
    DI --> CI[Constructor Injection]
    DI --> SI[Setter / Property Injection]
    DI --> MI[Method / Parameter Injection]
    DI --> CON[DI Container]
```

### The Problem: Hard-Coded Dependencies

Without DI, a class creates its own collaborators, binding it permanently to concrete implementations.

```python
class SerialLidarDriver:
    def __init__(self, port: str = "/dev/ttyUSB0"):
        self.port = port

    def read_scan(self) -> list[float]:
        raise RuntimeError("Requires physical hardware")

class ObstacleAvoider:
    def __init__(self) -> None:
        # Tight coupling: hard-coded concrete dependency
        self.lidar = SerialLidarDriver()

    def should_stop(self, threshold: float = 0.5) -> bool:
        return min(self.lidar.read_scan()) < threshold
```

**Problems with this design**

- `ObstacleAvoider` cannot be tested without a physical lidar.
- Swapping to a simulated or different-vendor lidar requires editing the class (violating the Open/Closed Principle).
- The class knows *how* to build its dependency, which violates the Single Responsibility Principle.
- Configuration (port, baud rate) leaks into unrelated classes.

### Applying Dependency Inversion

Introduce an abstraction that the high-level policy owns, and make the low-level detail implement it.

```python
from abc import ABC, abstractmethod

class RangeSensor(ABC):
    """Abstraction owned by the high-level module."""
    @abstractmethod
    def read_scan(self) -> list[float]: ...

class SerialLidarDriver(RangeSensor):
    def __init__(self, port: str):
        self.port = port

    def read_scan(self) -> list[float]:
        raise RuntimeError("Requires physical hardware")

class SimulatedLidar(RangeSensor):
    def __init__(self, scan: list[float]):
        self._scan = scan

    def read_scan(self) -> list[float]:
        return self._scan
```

```mermaid
classDiagram
    class ObstacleAvoider {
        -sensor: RangeSensor
        +should_stop() bool
    }
    class RangeSensor {
        \<\<interface\>\>
        +read_scan() list
    }
    class SerialLidarDriver
    class SimulatedLidar
    ObstacleAvoider --> RangeSensor
    RangeSensor <|.. SerialLidarDriver
    RangeSensor <|.. SimulatedLidar
```

Before inversion, the dependency arrow points from `ObstacleAvoider` to `SerialLidarDriver`. After inversion, both point toward `RangeSensor`, so the arrow from the low-level driver is *inverted* relative to the flow of control.

### Forms of Dependency Injection

#### Constructor Injection

Dependencies are supplied when the object is created. This is generally the preferred form because the object is fully initialized and its required collaborators are explicit.

```python
class ObstacleAvoider:
    def __init__(self, sensor: RangeSensor, threshold: float = 0.5) -> None:
        self._sensor = sensor
        self._threshold = threshold

    def should_stop(self) -> bool:
        return min(self._sensor.read_scan()) < self._threshold

avoider = ObstacleAvoider(SimulatedLidar([2.0, 1.2, 0.3]))
print(avoider.should_stop())
```

**Output**

```plaintext
True
```

**Advantages:** immutability is possible, required dependencies are enforced at construction, and the class signature documents its needs.

**Drawback:** long parameter lists signal a class with too many responsibilities (a design smell, not a DI flaw).

#### Setter (Property) Injection

Dependencies are assigned after construction. Suitable for *optional* collaborators or when circular construction must be broken.

```python
class Logger(ABC):
    @abstractmethod
    def log(self, msg: str) -> None: ...

class ConsoleLogger(Logger):
    def log(self, msg: str) -> None:
        print(f"[LOG] {msg}")

class NullLogger(Logger):
    def log(self, msg: str) -> None:
        pass

class MotionController:
    def __init__(self) -> None:
        self.logger: Logger = NullLogger()  # safe default (Null Object pattern)

    def move(self, target: float) -> None:
        self.logger.log(f"moving to {target}")

mc = MotionController()
mc.move(1.0)                 # silent
mc.logger = ConsoleLogger()
mc.move(2.0)
```

**Output**

```plaintext
[LOG] moving to 2.0
```

**Drawback:** the object can exist in a partially configured state, so provide safe defaults or validate before use.

#### Method (Parameter) Injection

The dependency is passed to the specific method that needs it. Appropriate when the collaborator varies per call.

```python
class TrajectoryExecutor:
    def execute(self, waypoints: list[float], logger: Logger) -> None:
        for w in waypoints:
            logger.log(f"waypoint {w}")

TrajectoryExecutor().execute([0.0, 0.5], ConsoleLogger())
```

#### Comparison of Injection Styles

| Style | Best For | Strength | Weakness |
| --- | --- | --- | --- |
| Constructor | Required dependencies | Fully initialized object, explicit contract | Long signatures if class is overloaded |
| Setter/Property | Optional dependencies, reconfiguration | Flexible, breaks construction cycles | Partially initialized state possible |
| Method/Parameter | Per-call variation | No stored state, highly explicit | Repeated at every call site |
| Interface injection | Framework-mandated wiring | Explicit injection contract | Verbose; uncommon in modern practice |

### Manual DI and the Composition Root

The **Composition Root** is the single place in an application (typically the entry point) where the object graph is assembled. All `new`/constructor calls for infrastructure occur here; the rest of the code only receives abstractions.

```python
from dataclasses import dataclass

class MotorDriver(ABC):
    @abstractmethod
    def set_velocity(self, v: float) -> None: ...

class CanMotorDriver(MotorDriver):
    def __init__(self, channel: str):
        self.channel = channel

    def set_velocity(self, v: float) -> None:
        print(f"CAN[{self.channel}] velocity={v}")

class FakeMotorDriver(MotorDriver):
    def __init__(self) -> None:
        self.commands: list[float] = []

    def set_velocity(self, v: float) -> None:
        self.commands.append(v)

class Robot:
    def __init__(self, sensor: RangeSensor, motor: MotorDriver, logger: Logger):
        self.sensor, self.motor, self.logger = sensor, motor, logger

    def step(self) -> None:
        if min(self.sensor.read_scan()) < 0.5:
            self.motor.set_velocity(0.0)
            self.logger.log("obstacle: stopped")
        else:
            self.motor.set_velocity(1.0)

def build_production_robot() -> Robot:          # Composition Root (production)
    return Robot(
        sensor=SerialLidarDriver(port="/dev/ttyUSB0"),
        motor=CanMotorDriver(channel="can0"),
        logger=ConsoleLogger(),
    )

def build_simulated_robot() -> Robot:           # Composition Root (simulation)
    return Robot(SimulatedLidar([0.2, 3.0]), FakeMotorDriver(), ConsoleLogger())

sim = build_simulated_robot()
sim.step()
print(sim.motor.commands)
```

**Output**

```plaintext
[LOG] obstacle: stopped
[0.0]
```

```mermaid
flowchart LR
    subgraph CR[Composition Root]
        B[build_robot]
    end
    B -->|creates| S[Sensor impl]
    B -->|creates| M[Motor impl]
    B -->|creates| L[Logger impl]
    B -->|injects into| R[Robot]
    R --> AS[RangeSensor abstraction]
    R --> AM[MotorDriver abstraction]
    R --> AL[Logger abstraction]
```

**Guideline:** [Inference] For small and medium systems, manual DI with a well-organized composition root is often sufficient and easier to debug than adding a container.

### DI Containers

A **DI container** (also *IoC container*) automates object-graph construction: you register bindings from abstractions to implementations, and the container resolves dependencies recursively, often managing lifetimes.

#### Core Responsibilities

- **Registration:** map an abstraction to a concrete type, factory, or instance.
- **Resolution:** build the full dependency graph for a requested type.
- **Lifetime management:** control how long instances live.
- **Disposal:** clean up resources at the end of a scope.

#### Common Lifetimes

| Lifetime | Behavior | Typical Robotics Use |
| --- | --- | --- |
| Transient | New instance per resolution | Stateless command objects |
| Singleton | One instance for the container's life | Hardware bus connection, configuration |
| Scoped | One instance per scope (request, mission, session) | Per-mission context, trajectory cache |

#### Minimal Container Implementation

The following educational implementation illustrates the mechanics; production systems normally use a maintained library.

```python
import inspect
from typing import Any, Callable, get_type_hints

class Container:
    def __init__(self) -> None:
        self._factories: dict[type, tuple[Callable[[], Any], bool]] = {}
        self._singletons: dict[type, Any] = {}

    def register(self, abstraction: type, implementation: Callable[[], Any] | type,
                 singleton: bool = False) -> None:
        factory = implementation if callable(implementation) else (lambda: implementation)
        self._factories[abstraction] = (factory, singleton)

    def resolve(self, target: type) -> Any:
        if target in self._singletons:
            return self._singletons[target]

        if target in self._factories:
            factory, singleton = self._factories[target]
            instance = self._build(factory)
            if singleton:
                self._singletons[target] = instance
            return instance

        return self._build(target)  # auto-wire unregistered concrete class

    def _build(self, factory: Callable[..., Any]) -> Any:
        # Auto-wiring: inspect constructor annotations and resolve each parameter
        if inspect.isclass(factory):
            hints = get_type_hints(factory.__init__)
            hints.pop("return", None)
            params = inspect.signature(factory.__init__).parameters
            kwargs = {
                name: self.resolve(hint)
                for name, hint in hints.items()
                if name in params and params[name].default is inspect.Parameter.empty
            }
            return factory(**kwargs)
        return factory()

container = Container()
container.register(RangeSensor, lambda: SimulatedLidar([0.2, 3.0]))
container.register(MotorDriver, FakeMotorDriver, singleton=True)
container.register(Logger, ConsoleLogger)

robot = container.resolve(Robot)   # auto-wired from constructor type hints
robot.step()
```

**Output**

```plaintext
[LOG] obstacle: stopped
```

[Unverified] This minimal container omits cycle detection, thread safety, scoped lifetimes, and error reporting; behavior with complex generics or forward references may differ.

#### Resolution Flow

```mermaid
sequenceDiagram
    participant App
    participant C as Container
    App->>C: resolve(Robot)
    C->>C: inspect Robot.__init__ hints
    C->>C: resolve(RangeSensor) -> SimulatedLidar
    C->>C: resolve(MotorDriver) -> FakeMotorDriver
    C->>C: resolve(Logger) -> ConsoleLogger
    C-->>App: Robot(sensor, motor, logger)
```

#### Notable Container Libraries by Ecosystem

| Language | Examples |
| --- | --- |
| Python | `dependency-injector`, `injector`, `punq` |
| Java | Spring Framework, Google Guice, Dagger |
| C# | Microsoft.Extensions.DependencyInjection, Autofac |
| C++ | Boost.DI, Fruit |
| TypeScript | InversifyJS, tsyringe |

Library APIs and defaults change across versions; consult current documentation before adoption.

### Service Locator vs. Dependency Injection

A **Service Locator** is a registry that objects query to obtain dependencies. It is also a form of IoC, but it is frequently considered an anti-pattern in application code.

```python
class ServiceLocator:
    _services: dict[type, Any] = {}

    @classmethod
    def register(cls, key: type, service: Any) -> None:
        cls._services[key] = service

    @classmethod
    def get(cls, key: type) -> Any:
        return cls._services[key]

class LocatorRobot:
    def step(self) -> None:
        sensor = ServiceLocator.get(RangeSensor)   # hidden dependency
        ...
```

| Aspect | Dependency Injection | Service Locator |
| --- | --- | --- |
| Dependencies visible in signature | Yes | No (hidden inside method bodies) |
| Failure timing | Typically at construction/wiring | At runtime, at the point of use |
| Testability | High; pass fakes directly | Requires resetting global registry state |
| Coupling | To abstractions only | To the locator itself |

[Inference] Service Locators can be pragmatic at framework boundaries or in legacy code where constructor access is impossible, but they hide the class contract.

### Testing Benefits

DI allows behavior to be verified without hardware by substituting test doubles.

```python
import unittest

class SpyLogger(Logger):
    def __init__(self) -> None:
        self.messages: list[str] = []

    def log(self, msg: str) -> None:
        self.messages.append(msg)

class TestRobot(unittest.TestCase):
    def test_stops_when_obstacle_close(self):
        motor, logger = FakeMotorDriver(), SpyLogger()
        robot = Robot(SimulatedLidar([0.1, 2.0]), motor, logger)
        robot.step()
        self.assertEqual(motor.commands, [0.0])
        self.assertIn("obstacle: stopped", logger.messages)

    def test_drives_when_clear(self):
        motor = FakeMotorDriver()
        robot = Robot(SimulatedLidar([2.0, 3.0]), motor, SpyLogger())
        robot.step()
        self.assertEqual(motor.commands, [1.0])

if __name__ == "__main__":
    unittest.main()
```

**Test Double Vocabulary**

| Double | Purpose |
| --- | --- |
| Dummy | Fills a parameter, never used |
| Stub | Returns canned answers |
| Fake | Lightweight working implementation (e.g., `FakeMotorDriver`) |
| Spy | Records interactions for later assertions |
| Mock | Pre-programmed with expectations that verify calls |

### Robotics and Automation Applications

- **Hardware abstraction layers (HAL):** Control logic depends on `MotorDriver`, `RangeSensor`, and `Gripper` interfaces; vendor drivers are injected per robot model.
- **Simulation-in-the-loop and hardware-in-the-loop:** The same application binary runs against a simulator or real devices by changing only the composition root.
- **Configuration-driven wiring:** A YAML or launch configuration selects implementations by name; a factory resolves the names to classes.
- **Middleware decoupling:** Publishers, subscribers, and clock sources are injected so nodes can be tested with a fake clock and in-memory transport. In ROS 2, for example, node behavior is commonly parameterized through parameters and launch files, which act as an IoC mechanism for assembly.
- **Safety monitors:** A `SafetyPolicy` abstraction is injected into controllers, allowing certified policies to be swapped or audited without altering motion logic.
- **Time abstraction:** Injecting a `Clock` interface makes control loops deterministic and testable.

```python
import time

class Clock(ABC):
    @abstractmethod
    def now(self) -> float: ...

class SystemClock(Clock):
    def now(self) -> float:
        return time.monotonic()

class FakeClock(Clock):
    def __init__(self, t: float = 0.0) -> None:
        self.t = t
    def now(self) -> float:
        return self.t
    def advance(self, dt: float) -> None:
        self.t += dt

class Watchdog:
    def __init__(self, clock: Clock, timeout: float):
        self._clock, self._timeout = clock, timeout
        self._last_heartbeat = clock.now()

    def heartbeat(self) -> None:
        self._last_heartbeat = self._clock.now()

    def expired(self) -> bool:
        return self._clock.now() - self._last_heartbeat > self._timeout

clock = FakeClock()
wd = Watchdog(clock, timeout=1.0)
clock.advance(1.5)
print(wd.expired())
```

**Output**

```plaintext
True
```

### Design Guidelines

- Depend on abstractions that express *what the client needs* (interface segregation), not on a mirror of the concrete class's full API.
- Prefer constructor injection for required collaborators; reserve setters for genuinely optional ones.
- Keep the composition root at the application edge; avoid passing the container into business classes (that reintroduces a Service Locator).
- Inject *behavior and services*, not primitive configuration scattered across classes; group related settings in a typed configuration object.
- Do not abstract everything: value objects, simple data structures, and stable standard-library types typically do not need injection.
- Match lifetimes carefully: a singleton must not capture a shorter-lived (scoped or transient) dependency.

### Common Pitfalls

- **Constructor over-injection:** Many parameters suggest the class violates the Single Responsibility Principle; refactor rather than hide the count behind a container.
- **Captive dependencies:** A long-lived object holding a short-lived one produces stale state or resource leaks.
- **Circular dependencies:** A depends on B and B depends on A; resolve by introducing a third abstraction, using events, or (as a last resort) setter injection.
- **Interface pollution:** Creating a one-to-one interface for every class without a real variation point adds indirection with little value.
- **Hidden global state:** Static registries and singletons make tests order-dependent.
- **Container magic:** Heavy reliance on auto-wiring and reflection can make failures appear late (at resolution time) and obscure the object graph. [Inference] Startup validation of the container (resolving all roots at boot) mitigates this.
- **Leaky abstractions:** An interface shaped around one vendor's API (for example, exposing serial-port details) defeats substitutability.

### Summary Table

| Concept | Category | One-Line Definition |
| --- | --- | --- |
| Inversion of Control | Principle | External code controls flow, creation, or lifecycle |
| Dependency Inversion Principle | SOLID principle | Depend on abstractions, not concretions |
| Dependency Injection | Technique | Supply collaborators from outside the consumer |
| Composition Root | Pattern | Single location where the object graph is assembled |
| DI Container | Tool | Automates registration, resolution, and lifetime management |
| Service Locator | Alternative IoC form | Consumers pull dependencies from a registry (often discouraged) |

**Conclusion**

Inversion of Control shifts responsibility for assembling and orchestrating components away from the components themselves; Dependency Injection is its most practical everyday form, and the Dependency Inversion Principle supplies the design rule that makes it meaningful. Together they let robotics and automation software run unchanged across real hardware, simulators, and test harnesses, keep safety-critical policies replaceable and auditable, and make control logic deterministic to test. Start with constructor injection and a hand-written composition root, introduce a container only when wiring complexity justifies it, and keep abstractions shaped by the needs of their clients.

**Related Topics**

- SOLID Principles (Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation)
- Hexagonal Architecture (Ports and Adapters) and Clean Architecture
- Factory, Abstract Factory, and Builder Patterns
- Null Object Pattern
- Test Doubles, Mocking Frameworks, and Test-Driven Development
- Hardware Abstraction Layers and Driver Interfaces
- Plugin Architectures and Entry-Point Discovery
- ROS 2 Parameters, Launch Files, and Component Composition
- Configuration Management and Feature Flags
- Object Lifetime and Resource Management (RAII, context managers)
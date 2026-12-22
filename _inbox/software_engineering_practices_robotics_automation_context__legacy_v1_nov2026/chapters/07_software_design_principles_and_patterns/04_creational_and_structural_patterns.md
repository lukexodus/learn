## Creational and Structural Patterns


### Overview and Scope

**Design patterns** are named, reusable solutions to recurring design problems within a given context. The catalog popularized by the "Gang of Four" (Gamma, Helm, Johnson, Vlissides, *Design Patterns*, 1994) groups 23 patterns into three families:

- **Creational patterns** abstract *how objects are created*, decoupling clients from concrete classes and from construction details.
- **Structural patterns** describe *how classes and objects are composed* into larger structures while keeping those structures flexible and efficient.
- **Behavioral patterns** describe how objects communicate and distribute responsibility (outside the scope of this item).

In robotics and automation software, creational patterns appear where hardware, vendors, simulators, and configurations vary (drivers, sensor pipelines, planners, fleet adapters). Structural patterns appear where incompatible interfaces, layered abstractions, and subsystem complexity must be managed (vendor SDK wrappers, hardware abstraction layers, remote proxies, behavior trees).

**Key Points**

- A pattern is a **template for a solution**, not a library. Its value is a shared vocabulary and a set of known trade-offs.
- Patterns compensate for language limitations. In dynamic or functional languages, some patterns reduce to first-class functions, closures, or modules.
- Every pattern adds indirection. Apply it when a real force (variation, volatility, complexity) justifies the cost, not preemptively.
- Structural patterns overlap in structure (many wrap an object). They differ in **intent**: Adapter changes an interface, Decorator adds behavior, Proxy controls access, Facade simplifies.

### Terminology

| Term | Meaning |
| --- | --- |
| Product | The object a creational pattern produces |
| Factory | An object or function whose job is to create other objects |
| Client | Code that uses the created objects or composed structures |
| Abstract product / interface | The contract that concrete products implement |
| Composition root | The single place where the object graph is assembled |
| Adaptee | The existing class with an incompatible interface (Adapter) |
| Target | The interface the client expects (Adapter) |
| Subject | The common interface shared by a proxy and the real object (Proxy) |
| Component / Leaf / Composite | Roles in a tree of uniformly treated objects (Composite) |
| Flyweight | A shared object holding intrinsic (shareable) state |
| Intrinsic vs. extrinsic state | Shared, context-independent state versus per-use state passed in by the client |
| Facade | A simplified interface over a subsystem |
| Wrapper | Informal term for an object that holds and forwards to another object |
| Family of products | Related objects designed to be used together |

### Pattern Landscape

```mermaid
flowchart TD
    GOF[GoF Design Patterns] --> CR[Creational]
    GOF --> ST[Structural]
    GOF --> BE[Behavioral]
    CR --> C1[Factory Method]
    CR --> C2[Abstract Factory]
    CR --> C3[Builder]
    CR --> C4[Prototype]
    CR --> C5[Singleton]
    ST --> S1[Adapter]
    ST --> S2[Bridge]
    ST --> S3[Composite]
    ST --> S4[Decorator]
    ST --> S5[Facade]
    ST --> S6[Flyweight]
    ST --> S7[Proxy]
```

| Family | Concern | Question it answers |
| --- | --- | --- |
| Creational | Object construction | "Who creates the object, and how do I avoid hard-wiring the concrete class?" |
| Structural | Object composition | "How do I combine objects and classes into larger, flexible structures?" |

---

## Part 1: Creational Patterns

### Factory Method

**Intent.** Define an interface for creating an object, but let subclasses or configuration decide which class to instantiate. The client depends on the abstract product, not on the concrete class.

**Use when**

- The exact type to instantiate is known only at runtime (configuration, discovered hardware).
- A framework needs to create objects whose concrete types are supplied by application code.
- You want to centralize construction logic and keep clients free of `if/elif` chains on type tags.

**Example: Simple Factory with Registry (Python)**

```python
from typing import Protocol, Callable

class RangeSensor(Protocol):
    def read_m(self) -> float: ...

class LidarSensor:
    def __init__(self, port: str): self.port = port
    def read_m(self) -> float: return 1.20

class UltrasonicSensor:
    def __init__(self, port: str): self.port = port
    def read_m(self) -> float: return 0.85

_REGISTRY: dict[str, Callable[..., RangeSensor]] = {}

def register(kind: str):
    def deco(cls):
        _REGISTRY[kind] = cls
        return cls
    return deco

register("lidar")(LidarSensor)
register("ultrasonic")(UltrasonicSensor)

def create_sensor(kind: str, **kwargs) -> RangeSensor:
    try:
        return _REGISTRY[kind](**kwargs)
    except KeyError:
        raise ValueError(f"Unknown sensor kind: {kind!r}") from None

sensor = create_sensor("lidar", port="/dev/ttyUSB0")
print(sensor.read_m())
```

**Output**



```
1.2
```

Adding a new sensor means adding a class and one `register` call, with no edits to client code (this satisfies the Open/Closed Principle).

**Example: Classic Factory Method with Subclass Hook (C++)**

```cpp
#include <memory>
#include <iostream>

class Planner {
public:
    virtual ~Planner() = default;
    virtual void plan() = 0;
};
class AStarPlanner : public Planner {
public:
    void plan() override { std::cout << "A* plan\n"; }
};
class RrtPlanner : public Planner {
public:
    void plan() override { std::cout << "RRT plan\n"; }
};

class NavigationServer {
public:
    virtual ~NavigationServer() = default;
    void navigate() {
        auto planner = make_planner();   // factory method
        planner->plan();
    }
protected:
    virtual std::unique_ptr<Planner> make_planner() = 0;
};

class GridNavigation : public NavigationServer {
protected:
    std::unique_ptr<Planner> make_planner() override {
        return std::make_unique<AStarPlanner>();
    }
};
class SamplingNavigation : public NavigationServer {
protected:
    std::unique_ptr<Planner> make_planner() override {
        return std::make_unique<RrtPlanner>();
    }
};
```

In ROS 2, **pluginlib** is a runtime factory: the navigation server asks the plugin loader for a planner by name, and the concrete class is chosen by a parameter.

### Abstract Factory

**Intent.** Provide an interface for creating **families of related objects** without specifying their concrete classes, so that a consistent set of products is always used together.

**Use when**

- Products must be used as a matched set (for example, a simulation family versus a hardware family).
- You want to swap the whole family in one place (test versus production wiring).

**Example: Hardware versus Simulation Families**

```python
from typing import Protocol

class Motor(Protocol):
    def set_speed(self, mps: float) -> None: ...
class Encoder(Protocol):
    def ticks(self) -> int: ...

class HardwareMotor:
    def set_speed(self, mps): print(f"[HW] motor {mps}")
class HardwareEncoder:
    def ticks(self): return 1024
class SimMotor:
    def __init__(self): self.commands = []
    def set_speed(self, mps): self.commands.append(mps)
class SimEncoder:
    def ticks(self): return 0

class DriveFactory(Protocol):
    def make_motor(self) -> Motor: ...
    def make_encoder(self) -> Encoder: ...

class HardwareFactory:
    def make_motor(self): return HardwareMotor()
    def make_encoder(self): return HardwareEncoder()

class SimulationFactory:
    def make_motor(self): return SimMotor()
    def make_encoder(self): return SimEncoder()

class DriveSubsystem:
    def __init__(self, factory: DriveFactory):
        self.motor = factory.make_motor()
        self.encoder = factory.make_encoder()

# Composition root selects the family
use_sim = True
drive = DriveSubsystem(SimulationFactory() if use_sim else HardwareFactory())
```

**Key Points**

- The family guarantee is the value: it is impossible to combine a `SimMotor` with a `HardwareEncoder` through this factory.
- Adding a new **product type** (for example `Imu`) requires changing the factory interface and every concrete factory, which is the pattern's main cost. Adding a new **family** is easy.

### Builder

**Intent.** Separate the construction of a complex object from its representation, so the same process can create different results and the client can build step by step.

**Use when**

- A constructor would need many optional parameters ("telescoping constructor").
- Construction has steps, validation, or required ordering.
- The final object should be immutable but is assembled incrementally.

**Example: Fluent Builder with Validation**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class NavConfig:
    max_speed_mps: float
    planner: str
    footprint_radius_m: float
    use_lidar: bool
    goal_tolerance_m: float

class NavConfigBuilder:
    def __init__(self):
        self._max_speed = 0.5
        self._planner = "astar"
        self._radius = None
        self._lidar = True
        self._tol = 0.1

    def max_speed(self, v: float):
        self._max_speed = v
        return self

    def planner(self, name: str):
        self._planner = name
        return self

    def footprint_radius(self, r: float):
        self._radius = r
        return self

    def lidar(self, enabled: bool):
        self._lidar = enabled
        return self

    def goal_tolerance(self, t: float):
        self._tol = t
        return self

    def build(self) -> NavConfig:
        if self._radius is None:
            raise ValueError("footprint_radius is required")
        if self._max_speed <= 0:
            raise ValueError("max_speed must be positive")
        return NavConfig(self._max_speed, self._planner, self._radius,
                         self._lidar, self._tol)

cfg = (NavConfigBuilder()
       .footprint_radius(0.35)
       .max_speed(0.8)
       .planner("rrt")
       .build())
```

Validation happens in one place (`build`), and the resulting `NavConfig` is immutable. In Python, keyword arguments with `dataclass` defaults often replace the need for a builder, while in C++ and Java the builder remains common. A related variant, the **director**, encapsulates common build sequences (for example a `build_warehouse_amr_config()` helper).

### Prototype

**Intent.** Create new objects by **copying an existing instance** (the prototype) instead of constructing from scratch.

**Use when**

- Construction is expensive (loading a map, calibration, parsing a model) and copies are cheaper.
- You need many objects that differ only slightly from a configured template.
- Concrete classes to instantiate are known only at runtime.

**Example: Cloning a Configured Template**

```python
import copy
from dataclasses import dataclass, field

@dataclass
class RobotProfile:
    name: str
    max_speed: float
    sensors: list[str] = field(default_factory=list)
    calibration: dict = field(default_factory=dict)

    def clone(self, **overrides) -> "RobotProfile":
        c = copy.deepcopy(self)      # deep copy: no shared mutable state
        for k, v in overrides.items():
            setattr(c, k, v)
        return c

template = RobotProfile("amr-base", 1.0, ["lidar", "imu"], {"lidar_offset": 0.02})
amr_7 = template.clone(name="amr-7")
amr_8 = template.clone(name="amr-8", max_speed=0.6)
```

**Key Points**

- Shallow versus deep copy matters. A shallow copy shares mutable members (lists, dicts), which causes aliasing bugs.
- Objects holding non-copyable resources (sockets, file handles, hardware connections) need a custom clone that re-acquires or excludes them.
- Cloning a full C++ object graph needs an explicit virtual `clone()` (returning `std::unique_ptr<Base>`).

### Singleton

**Intent.** Ensure a class has **exactly one instance** and provide a global access point to it.

**Use when (rarely)**

- A resource is truly unique per process (a hardware bus master, a process-wide logger) and multiple instances would be incorrect.

**Example: Thread-Safe Lazy Singleton (Python)**

```python
import threading

class CanBusMaster:
    _instance = None
    _lock = threading.Lock()

    def __new__(cls):
        if cls._instance is None:
            with cls._lock:
                if cls._instance is None:      # double-checked locking
                    cls._instance = super().__new__(cls)
                    cls._instance._open()
        return cls._instance

    def _open(self):
        self.connected = True                   # open the bus once

a = CanBusMaster()
b = CanBusMaster()
assert a is b
```

**Example: Meyers Singleton (C++11 and later)**

```cpp
class Logger {
public:
    static Logger& instance() {
        static Logger inst;      // thread-safe initialization since C++11
        return inst;
    }
    Logger(const Logger&) = delete;
    Logger& operator=(const Logger&) = delete;
    void log(const char* msg) { /* ... */ }
private:
    Logger() = default;
};
```

**Cautions.** Singletons are frequently criticized as **global state in disguise**: they hide dependencies, complicate testing (state leaks between tests), and hinder running multiple instances (for example several simulated robots in one process). Prefer creating one instance in the composition root and **injecting** it. Where a singleton is unavoidable, program against an interface so tests can substitute a fake. In C++, static initialization and destruction order across translation units can cause subtle bugs.

### Object Pool (Related Creational Idiom)

Not part of the original GoF 23, but common in real-time robotics: **preallocate and reuse** objects to avoid allocation in time-critical loops.

```python
from collections import deque

class MessagePool:
    def __init__(self, factory, size: int):
        self._free = deque(factory() for _ in range(size))

    def acquire(self):
        if not self._free:
            raise RuntimeError("pool exhausted")   # bounded, fail loudly
        return self._free.popleft()

    def release(self, obj) -> None:
        self._free.append(obj)
```

Pools bound memory and remove allocator jitter, at the cost of lifecycle management (objects must be reset before reuse, and leaks exhaust the pool). Middleware features such as loaned messages apply a similar idea.

### Creational Pattern Comparison

| Pattern | Creates | Variation axis | Typical cost |
| --- | --- | --- | --- |
| Factory Method | One product | Which concrete class | One creation hook or registry |
| Abstract Factory | Family of products | Which family | Factory interface changes when adding a product type |
| Builder | One complex product | Construction steps and options | Extra builder class |
| Prototype | Copies of an instance | Configured starting state | Copy semantics must be right |
| Singleton | One shared instance | (none) | Global state and testability |
| Object Pool | Reused instances | Lifetime | Reset and exhaustion handling |

**Alternatives that often replace creational patterns**

- **Dependency injection** with a composition root, so clients receive collaborators instead of creating them.
- **First-class functions**: a factory can be a plain callable (`Callable[[], Sensor]`).
- **Configuration-driven wiring** (launch files, YAML) that selects implementations by name.

---

## Part 2: Structural Patterns

### Adapter

**Intent.** Convert the interface of an existing class into the interface a client expects, so incompatible classes can work together.

**Use when**

- Integrating a vendor SDK or legacy component whose API you cannot change.
- Isolating a third-party dependency behind your own port (Dependency Inversion).

**Example: Object Adapter over a Vendor SDK**

```python
from typing import Protocol

class MotorPort(Protocol):
    """Target: what the application wants."""
    def set_speed(self, meters_per_second: float) -> None: ...
    def stop(self) -> None: ...

class VendorXDriver:
    """Adaptee: fixed third-party API in RPM and register writes."""
    def set_rpm(self, rpm: int) -> None: print(f"vendor rpm={rpm}")
    def write_register(self, addr: int, val: int) -> None: print(f"reg {addr}={val}")

class VendorXAdapter:
    WHEEL_RADIUS_M = 0.1
    STOP_REGISTER = 0x20

    def __init__(self, driver: VendorXDriver):
        self._driver = driver

    def set_speed(self, meters_per_second: float) -> None:
        rpm = meters_per_second / (2 * 3.141592653589793 * self.WHEEL_RADIUS_M) * 60
        self._driver.set_rpm(int(rpm))

    def stop(self) -> None:
        self._driver.write_register(self.STOP_REGISTER, 1)

motor: MotorPort = VendorXAdapter(VendorXDriver())
motor.set_speed(0.5)
```

**Object versus class adapter.** An **object adapter** holds the adaptee as a field (composition, preferred, shown above). A **class adapter** inherits from the adaptee (multiple inheritance in C++), which is more tightly coupled.

Adapters also translate **units, frames, and error types** (see the vendor exception translated into a domain exception), and they are the natural place for such conversions. The `ros2_control` hardware interface and ROS bridges (for example converting ROS messages to OPC UA variables) are adapters in practice.

### Bridge

**Intent.** Decouple an abstraction from its implementation so the two can **vary independently**, using composition instead of an inheritance hierarchy for each combination.

**Use when**

- Two independent dimensions of variation exist (what the operation means, and how it is carried out) and inheritance would yield a class per combination.

**Example: Command Abstraction over Interchangeable Transports**

```python
from typing import Protocol

class Transport(Protocol):
    """Implementor hierarchy."""
    def send(self, payload: bytes) -> None: ...

class CanTransport:
    def send(self, payload): print(f"CAN <- {payload!r}")
class SerialTransport:
    def send(self, payload): print(f"SERIAL <- {payload!r}")
class MqttTransport:
    def send(self, payload): print(f"MQTT <- {payload!r}")

class RobotCommand:
    """Abstraction hierarchy: holds an implementor via composition."""
    def __init__(self, transport: Transport):
        self._t = transport
    def execute(self): raise NotImplementedError

class MoveCommand(RobotCommand):
    def __init__(self, transport, v: float):
        super().__init__(transport)
        self._v = v
    def execute(self):
        self._t.send(f"MOVE {self._v}".encode())

class StopCommand(RobotCommand):
    def execute(self):
        self._t.send(b"STOP")

MoveCommand(CanTransport(), 0.4).execute()
StopCommand(MqttTransport()).execute()
```

Two command types and three transports need 2 + 3 classes instead of 2 x 3. Bridge and Adapter look alike, but Adapter is applied **after** the fact to reconcile existing interfaces, whereas Bridge is designed **up front** to keep two hierarchies independent.

### Composite

**Intent.** Compose objects into tree structures and let clients treat **individual objects and compositions uniformly**.

**Use when**

- The domain is naturally hierarchical (task trees, scene graphs, equipment hierarchies, behavior trees).
- Clients should not distinguish between a leaf and a group.

**Example: Behavior Tree Nodes**

```python
from abc import ABC, abstractmethod
from enum import Enum

class Status(Enum):
    SUCCESS = 1
    FAILURE = 2

class Node(ABC):
    @abstractmethod
    def tick(self) -> Status: ...

class Action(Node):                      # Leaf
    def __init__(self, name, ok=True):
        self.name, self.ok = name, ok
    def tick(self):
        print(f"run {self.name}")
        return Status.SUCCESS if self.ok else Status.FAILURE

class Sequence(Node):                    # Composite: all children must succeed
    def __init__(self, *children: Node):
        self.children = list(children)
    def tick(self):
        for c in self.children:
            if c.tick() is Status.FAILURE:
                return Status.FAILURE
        return Status.SUCCESS

class Fallback(Node):                    # Composite: first success wins
    def __init__(self, *children: Node):
        self.children = list(children)
    def tick(self):
        for c in self.children:
            if c.tick() is Status.SUCCESS:
                return Status.SUCCESS
        return Status.FAILURE

mission = Sequence(
    Action("navigate_to_shelf"),
    Fallback(Action("grasp_primary", ok=False), Action("grasp_backup")),
    Action("navigate_to_dock"),
)
mission.tick()
```

**Output**



```
run navigate_to_shelf
run grasp_primary
run grasp_backup
run navigate_to_dock
```

Composites appear in BehaviorTree.CPP, ROS TF trees, URDF link hierarchies, and the ISA-95 equipment hierarchy. A design decision is whether child-management methods (`add`, `remove`) live on the common interface (uniform, but leaves must reject them) or only on the composite (safer, but clients must distinguish).

### Decorator

**Intent.** Attach additional responsibilities to an object **dynamically** by wrapping it in an object with the same interface, as a flexible alternative to subclassing.

**Use when**

- Behavior (logging, rate limiting, retries, metrics, validation) should be added or combined at wiring time.
- Subclassing would need one class per combination of features.

**Example: Stackable Command Sink Decorators**

```python
import time
from typing import Protocol

class CommandSink(Protocol):
    def send(self, v: float) -> None: ...

class RealSink:
    def send(self, v: float) -> None: print(f"send {v}")

class ClampDecorator:
    def __init__(self, inner: CommandSink, limit: float):
        self._inner, self._limit = inner, limit
    def send(self, v: float) -> None:
        self._inner.send(max(-self._limit, min(self._limit, v)))

class RateLimitDecorator:
    def __init__(self, inner: CommandSink, min_interval_s: float):
        self._inner, self._dt = inner, min_interval_s
        self._last = 0.0
    def send(self, v: float) -> None:
        now = time.monotonic()
        if now - self._last >= self._dt:
            self._last = now
            self._inner.send(v)

class LoggingDecorator:
    def __init__(self, inner: CommandSink):
        self._inner = inner
    def send(self, v: float) -> None:
        print(f"[log] v={v}")
        self._inner.send(v)

sink = LoggingDecorator(ClampDecorator(RateLimitDecorator(RealSink(), 0.05), 0.5))
sink.send(2.0)
```

**Key Points**

- Order matters. Here the value is logged as received, then clamped, then rate-limited.
- Decorators preserve the interface, so clients cannot tell how many layers exist, but debugging stacks of wrappers can be harder. Keep decorators small and single-purpose.
- Python's `@decorator` syntax is a related but language-level feature (function wrapping), not the same as the structural pattern.

### Facade

**Intent.** Provide a **unified, simplified interface** to a set of interfaces in a subsystem, making the subsystem easier to use.

**Use when**

- A subsystem has many collaborators and clients need only a few common operations.
- You want to layer a system and define entry points per layer.

**Example: Pick Operation Facade**

```python
class ManipulationFacade:
    """One call hides IK, planning, collision checks, and gripper sequencing."""

    def __init__(self, ik, planner, collision, gripper):
        self._ik, self._planner = ik, planner
        self._collision, self._gripper = collision, gripper

    def pick(self, target_pose) -> bool:
        joints = self._ik.solve(target_pose)
        if joints is None:
            return False
        traj = self._planner.plan_to(joints)
        if traj is None or not self._collision.is_clear(traj):
            return False
        self._planner.execute(traj)
        self._gripper.close_on_object()
        return True
```

A facade does not forbid direct subsystem access, so advanced clients can still bypass it. It should add diagnostics or an escape hatch instead of hiding failure detail entirely. MoveIt's `MoveGroupInterface` is a facade over motion planning, and Nav2's `BasicNavigator` is a facade over navigation actions.

### Flyweight

**Intent.** Use **sharing** to support large numbers of fine-grained objects efficiently, by separating **intrinsic** (shared, immutable) state from **extrinsic** (per-use, supplied by the client) state.

**Use when**

- Many objects share most of their data (for example thousands of map cells or point-cloud markers sharing a style or mesh).
- Memory is the constraint, and identity of each object is not important.

**Example: Shared Marker Styles**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class MarkerStyle:
    """Intrinsic state: shared and immutable."""
    color: str
    shape: str
    size_m: float

class StyleFactory:
    _cache: dict[tuple, MarkerStyle] = {}

    @classmethod
    def get(cls, color: str, shape: str, size_m: float) -> MarkerStyle:
        key = (color, shape, size_m)
        if key not in cls._cache:
            cls._cache[key] = MarkerStyle(color, shape, size_m)
        return cls._cache[key]

class Marker:
    """Extrinsic state (position) is stored per marker, and the style is shared."""
    __slots__ = ("x", "y", "style")
    def __init__(self, x, y, style: MarkerStyle):
        self.x, self.y, self.style = x, y, style

markers = [Marker(i, i, StyleFactory.get("red", "sphere", 0.1)) for i in range(100_000)]
assert len({id(m.style) for m in markers}) == 1
```

Flyweight trades **CPU and complexity for memory**. Flyweights must be immutable, or sharing causes cross-talk. Interning strings, shared meshes and textures in simulators, and shared semantic-label tables are common instances.

### Proxy

**Intent.** Provide a **surrogate or placeholder** that controls access to another object, exposing the same interface.

**Common proxy kinds**

| Kind | Purpose | Robotics example |
| --- | --- | --- |
| Remote proxy | Represents an object in another address space | ROS 2 service or action client stub, gRPC stub |
| Virtual proxy | Delays expensive creation until needed | Lazy-loading a large map or model |
| Protection proxy | Enforces access control | Rejecting motion commands from unauthorized operators |
| Caching proxy | Stores results for repeated requests | Caching a static transform lookup |
| Smart reference | Adds bookkeeping on access | Reference counting, lease tracking |

**Example: Protection and Lazy-Loading Proxies**

```python
from typing import Protocol

class MapService(Protocol):
    def is_free(self, x: float, y: float) -> bool: ...

class RealMapService:
    def __init__(self, path: str):
        print(f"loading map {path} (expensive)")
        self._grid = {}                       # pretend to load a large map
    def is_free(self, x, y) -> bool:
        return self._grid.get((round(x), round(y)), True)

class LazyMapProxy:
    """Virtual proxy: constructs the real map on first use."""
    def __init__(self, path: str):
        self._path, self._real = path, None
    def is_free(self, x, y) -> bool:
        if self._real is None:
            self._real = RealMapService(self._path)
        return self._real.is_free(x, y)

class AuthorizedMotorProxy:
    """Protection proxy: checks a role before forwarding."""
    def __init__(self, inner, role: str):
        self._inner, self._role = inner, role
    def set_speed(self, v: float) -> None:
        if self._role != "operator":
            raise PermissionError("role not permitted to move the robot")
        self._inner.set_speed(v)
```

A remote proxy must also expose failure and latency honestly (timeouts, disconnects), because pretending a network call is a local call is a classic leaky abstraction.

### Structural Pattern Comparison

| Pattern | Primary intent | Interface relationship to wrapped object | Typical trigger |
| --- | --- | --- | --- |
| Adapter | Make an incompatible interface usable | **Different** (converted) | Vendor SDK or legacy component |
| Bridge | Let abstraction and implementation vary independently | Separate hierarchies | Two axes of variation |
| Composite | Treat part and whole uniformly | Same for leaf and composite | Tree-structured domain |
| Decorator | Add behavior dynamically | **Same** | Stackable cross-cutting features |
| Facade | Simplify a subsystem | **New, simpler** | Many collaborators, few common uses |
| Flyweight | Share fine-grained state | Same (with extrinsic state passed in) | Huge object counts |
| Proxy | Control access | **Same** | Remote, lazy, protected, or cached access |

```mermaid
flowchart LR
    C[Client] --> A[Adapter]
    A --> V[Vendor SDK]
    C --> D[Decorator chain]
    D --> D2[Clamp]
    D2 --> D3[RateLimit]
    D3 --> R[Real Sink]
    C --> F[Facade]
    F --> S1[IK]
    F --> S2[Planner]
    F --> S3[Collision]
    F --> S4[Gripper]
    C --> P[Proxy]
    P --> RS[Remote Service]
```

**Distinguishing look-alikes**

| Confusable pair | Distinction |
| --- | --- |
| Adapter vs. Decorator | Adapter changes the interface. Decorator keeps it and adds behavior |
| Decorator vs. Proxy | Decorator adds responsibilities the client chooses. Proxy controls access, and the client usually does not know it exists |
| Adapter vs. Facade | Adapter wraps one object to match a required interface. Facade defines a new simpler interface over many objects |
| Adapter vs. Bridge | Adapter reconciles existing components. Bridge is a design-time separation of two hierarchies |
| Composite vs. Decorator | Composite aggregates many children. Decorator wraps exactly one component |

### Patterns in Robotics Software Architectures

| Need | Pattern(s) | Example |
| --- | --- | --- |
| Choose a planner or controller by name at runtime | Factory Method (registry, pluginlib) | Nav2 planner and controller plugins |
| Swap simulation and hardware wholesale | Abstract Factory, dependency injection | `ros2_control` sim versus real hardware components |
| Build a complex launch or mission configuration | Builder | Configuration objects with validation |
| Clone calibrated device profiles across a fleet | Prototype | Template robot profiles |
| Wrap vendor drivers behind ports | Adapter | Motor, gripper, and fleet-vendor adapters |
| Separate command semantics from the wire protocol | Bridge | Command objects over CAN, serial, MQTT |
| Model task logic as trees | Composite | Behavior trees |
| Add limits, logging, retries to command paths | Decorator | Safety clamp and rate-limit chain |
| Offer a one-call high-level operation | Facade | MoveIt and Nav2 client wrappers |
| Save memory across many similar markers or cells | Flyweight | Shared visualization styles |
| Lazy, remote, or protected access to services | Proxy | Action clients, lazy map loaders, auth proxies |

### Testing Considerations

- **Adapters and Facades** are tested with fakes or mocks of the wrapped component, and adapters also need **contract tests** against the real vendor device or a recorded trace.
- **Decorators** are tested individually, then as a stack, with attention to ordering.
- **Factories** are tested for correct product selection, error handling for unknown kinds, and that products satisfy the shared interface contract.
- **Singletons** need reset hooks or, better, injection, so tests do not leak state.
- **Prototypes** need tests confirming deep-copy independence (mutating a clone must not change the original).
- **Composites** are tested with leaf-only, nested, and empty compositions.
- **Flyweights** are tested for immutability and identity sharing.
- **Proxies** are tested for forwarding fidelity, failure translation, and access-control decisions.

**Example: Testing Clone Independence**

```python
def test_clone_is_independent():
    original = RobotProfile("base", 1.0, ["lidar"], {"offset": 0.02})
    clone = original.clone()
    clone.sensors.append("camera")
    clone.calibration["offset"] = 0.5
    assert original.sensors == ["lidar"]
    assert original.calibration == {"offset": 0.02}
```

### Costs, Trade-offs, and Real-Time Considerations

| Concern | Detail | Mitigation |
| --- | --- | --- |
| Indirection cost | Wrappers add calls (virtual dispatch, forwarding) | Use static composition (templates, concepts) in tight loops, and measure |
| Allocation | Factories, builders, and prototypes allocate | Preallocate at startup, use pools, and avoid creation inside real-time loops |
| Wrapper stacks | Deep decorator or proxy chains obscure behavior | Keep layers few, name them clearly, and expose diagnostics |
| Over-engineering | Patterns applied without a real force | Introduce a pattern when the second or third variation appears |
| Global state | Singletons hide dependencies | Inject a single instance instead |
| Copy semantics | Prototypes can share mutable state | Use deep copies and immutable members |
| Leaky proxies | Remote calls presented as local | Surface timeouts and failures in the interface |
| Language fit | Some patterns are unnecessary in dynamic or functional languages | Use closures, modules, and first-class functions where clearer |

In hard real-time paths (for example a 1 kHz control loop), create objects and wire wrappers **before** the loop starts, and avoid runtime allocation and unbounded virtual dispatch chains inside it. Verify timing on the target hardware.

### Pattern Selection Guide

| Situation | Suggested Direction |
| --- | --- |
| Client hard-codes `if kind == ...` to construct objects | Factory Method or registry |
| Need matched sets of collaborators (sim versus hardware) | Abstract Factory or injected factory functions |
| Constructor with many optional parameters | Builder, or keyword arguments with defaults |
| Expensive-to-build template, many similar instances | Prototype |
| "Exactly one" resource | Create one instance at the composition root and inject it, and consider Singleton only if unavoidable |
| Third-party API does not match your interface | Adapter |
| Two independent axes of variation | Bridge |
| Hierarchical, uniformly handled structure | Composite |
| Add features without subclass explosion | Decorator |
| Complex subsystem with a few common workflows | Facade |
| Vast numbers of similar small objects | Flyweight |
| Lazy, remote, cached, or access-controlled object | Proxy |

### Common Pitfalls

1. **Pattern-first design.** Choosing a pattern before identifying the force it resolves adds indirection with no benefit.
2. **Singleton as a global variable.** It hides dependencies, and tests then depend on execution order.
3. **Abstract Factory rigidity.** Adding a new product type forces changes across every factory.
4. **Shallow-copy prototypes.** Shared mutable members lead to aliasing bugs.
5. **Builder without validation.** The main benefit of a builder is a single place to enforce required fields and invariants.
6. **Adapter that leaks the adaptee.** If vendor types, units, or exceptions surface through the adapter, its isolation value is lost.
7. **Decorator order surprises.** Clamp-then-log versus log-then-clamp produce different observable behavior, so document the order.
8. **Proxy hiding failure.** A remote proxy that pretends calls are instantaneous and reliable makes bugs hard to diagnose.
9. **Facade as a god class.** A facade that accumulates business logic becomes a monolith. Keep it a thin coordinator.
10. **Mutable flyweights.** Shared state that can change causes cross-talk between users of the shared object.
11. **Composite leaf misuse.** Uniform interfaces that let clients call `add_child` on a leaf produce runtime errors.
12. **Confusing similar structures.** Choose by **intent**, since Adapter, Decorator, and Proxy share a wrapping shape but solve different problems.
13. **Ignoring lifetimes and ownership.** In C++ especially, wrappers must state whether they own, share, or merely reference the wrapped object.

**Conclusion**

Creational patterns (Factory Method, Abstract Factory, Builder, Prototype, Singleton, plus the Object Pool idiom) keep client code independent of how objects are constructed, which is valuable wherever hardware, vendors, simulators, and configurations vary. Structural patterns (Adapter, Bridge, Composite, Decorator, Facade, Flyweight, Proxy) manage how objects fit together, enabling vendor isolation, independent variation, hierarchical structures, stackable behaviors, simplified subsystem entry points, memory sharing, and controlled access. Effective use means choosing a pattern for the specific force at hand, preferring composition and dependency injection, keeping wrappers thin and their intent clear, and confirming that indirection and allocation costs are acceptable in real-time paths.

**Related Topics**

- Behavioral patterns (Strategy, State, Observer, Command, Chain of Responsibility)
- SOLID principles, especially Open/Closed and Dependency Inversion
- Composition over inheritance and dependency injection
- Information hiding and abstraction
- Hexagonal (Ports and Adapters) architecture
- ROS 2 pluginlib, component composition, and `ros2_control` hardware interfaces
- Behavior trees for robot task composition
- Entity-Component-System architecture
- Object pools, arena allocation, and real-time memory management
- Refactoring to patterns and anti-patterns
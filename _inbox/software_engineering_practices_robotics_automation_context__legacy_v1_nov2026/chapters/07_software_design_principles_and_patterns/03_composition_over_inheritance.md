## Composition Over Inheritance


### Overview and Scope

**Composition over inheritance** (also called the *composite reuse principle*) is a design guideline stating that objects should achieve polymorphic behavior and code reuse by **containing instances of other objects that implement the desired behavior** (composition), instead of **deriving from a base class** (inheritance). The guideline is popularized by the "Gang of Four" book *Design Patterns* (1994), which advises: "favor object composition over class inheritance."

- **Inheritance** models an *is-a* relationship. A subclass inherits the interface **and** the implementation of its base class, and is bound to it at compile time (in most languages).
- **Composition** models a *has-a* or *uses-a* relationship. An object holds references to collaborators and **delegates** work to them. Collaborators can often be swapped at construction time or at runtime.

In robotics and automation software, behavior varies along many independent axes (locomotion type, sensor suite, planner, safety policy, communication transport, gripper). Inheritance hierarchies that try to encode all combinations grow explosively, whereas composition lets each axis vary independently.

**Key Points**

- Inheritance is not "bad." It is a strong form of coupling that should be reserved for genuine subtype relationships that honor the Liskov Substitution Principle.
- Composition favors **small, focused, replaceable parts** and keeps the public interface of each class independent of its implementation reuse strategy.
- The guideline is a **default preference**, not an absolute rule. Interface inheritance (implementing abstract interfaces) is compatible with, and often required by, composition-based designs.
- Trade-offs include more objects, more wiring code, and forwarding boilerplate. In hard real-time paths, indirection cost should be measured.

### Terminology

| Term | Meaning |
| --- | --- |
| Inheritance | A class acquires the members of a base class and can override behavior |
| Implementation inheritance | Inheriting to reuse code (the base's implementation) |
| Interface inheritance | Inheriting or implementing only a contract (abstract methods, protocols) |
| Composition | An object owns or holds other objects and delegates to them |
| Aggregation | A weaker has-a relationship where the part can exist independently of the whole |
| Delegation | Forwarding a request to a collaborator to fulfill it |
| Is-a | Subtype relationship (a `DifferentialDrive` is a `DriveBase`) |
| Has-a | Containment relationship (a `Robot` has a `Planner`) |
| Fragile base class problem | Base-class changes unexpectedly break subclasses |
| Class explosion | Combinatorial growth in subclasses to cover every feature combination |
| Strategy | A pattern where an interchangeable algorithm object is injected into a context |
| Mixin | A class providing reusable behavior meant to be combined via multiple inheritance |
| Trait | A composable unit of behavior (for example Rust traits, Scala traits, PHP traits) |
| Entity-Component-System (ECS) | An architecture where entities are bags of data components processed by systems |
| Dependency injection | Supplying collaborators from outside instead of constructing them internally |
| Liskov Substitution Principle (LSP) | Subtypes must be substitutable for their base types without breaking correctness |

### Why Inheritance Causes Problems

1. **Tight coupling to the base class.** A subclass depends on the base class's implementation details, not only its interface. Base-class changes ripple into all subclasses.
2. **Fragile base class problem.** A seemingly safe change in the base (for example, changing which method calls which) can break overriding subclasses.
3. **Class explosion.** Every new independent axis of variation multiplies the number of subclasses.
4. **Rigid, compile-time binding.** A subclass cannot change its "parent behavior" at runtime, so behavior chosen by inheritance cannot be swapped when conditions change.
5. **Broken encapsulation.** Subclasses can access protected state, exposing internals to a wider set of code.
6. **LSP violations.** Subclasses that reuse code but do not truly behave like the base type force callers to special-case them.
7. **The diamond problem.** Multiple inheritance of implementation creates ambiguity (handled differently across languages, for example C++ virtual inheritance or Python's C3 linearization).
8. **Testing difficulty.** Testing a subclass often requires constructing the whole base class chain, including its dependencies.

### Class Explosion Illustrated

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 430" width="780" height="430" font-family="sans-serif" font-size="13">
<title>Inheritance Explosion vs Composition (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Inheritance Explosion vs Composition (svg_diagram)</text>
<rect x="20" y="44" width="360" height="370" fill="#fdeeee" stroke="#c94a4a" rx="8" />
<text x="200" y="68" text-anchor="middle" font-weight="bold">Inheritance: one class per combination</text>
<rect x="140" y="82" width="120" height="34" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="200" y="104" text-anchor="middle">Robot</text>
<line x1="200" y1="116" x2="200" y2="136" stroke="#c94a4a" stroke-width="2" />
<line x1="60" y1="136" x2="340" y2="136" stroke="#c94a4a" stroke-width="2" />
<line x1="60" y1="136" x2="60" y2="152" stroke="#c94a4a" stroke-width="2" />
<line x1="200" y1="136" x2="200" y2="152" stroke="#c94a4a" stroke-width="2" />
<line x1="340" y1="136" x2="340" y2="152" stroke="#c94a4a" stroke-width="2" />
<rect x="30" y="152" width="60" height="34" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="60" y="174" text-anchor="middle" font-size="12">Wheeled</text>
<rect x="165" y="152" width="70" height="34" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="200" y="174" text-anchor="middle" font-size="12">Legged</text>
<rect x="305" y="152" width="70" height="34" fill="#fff" stroke="#c94a4a" rx="4" />
<text x="340" y="174" text-anchor="middle" font-size="12">Aerial</text>
<text x="200" y="214" text-anchor="middle" font-size="12">Add sensor axis (Lidar / Camera) and planner axis (A* / RRT):</text>
<rect x="30" y="228" width="160" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="110" y="246" text-anchor="middle" font-size="11">WheeledLidarAStar</text>
<rect x="200" y="228" width="170" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="285" y="246" text-anchor="middle" font-size="11">WheeledLidarRRT</text>
<rect x="30" y="262" width="160" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="110" y="280" text-anchor="middle" font-size="11">WheeledCameraAStar</text>
<rect x="200" y="262" width="170" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="285" y="280" text-anchor="middle" font-size="11">WheeledCameraRRT</text>
<rect x="30" y="296" width="160" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="110" y="314" text-anchor="middle" font-size="11">LeggedLidarAStar</text>
<rect x="200" y="296" width="170" height="26" fill="#fff" stroke="#c94a4a" rx="3" />
<text x="285" y="314" text-anchor="middle" font-size="11">LeggedCameraRRT ...</text>
<text x="200" y="352" text-anchor="middle" font-size="12">3 x 2 x 2 = 12 classes today</text>
<text x="200" y="372" text-anchor="middle" font-size="12">Each new option multiplies the count</text>
<text x="200" y="392" text-anchor="middle" font-size="12">(sizes grow as the product of the axes)</text>
<rect x="400" y="44" width="360" height="370" fill="#eefaf0" stroke="#2e9a4d" rx="8" />
<text x="580" y="68" text-anchor="middle" font-weight="bold">Composition: one part per option</text>
<rect x="500" y="84" width="160" height="40" fill="#fff" stroke="#2e9a4d" rx="4" />
<text x="580" y="109" text-anchor="middle">Robot (assembler)</text>
<line x1="530" y1="124" x2="450" y2="160" stroke="#2e9a4d" stroke-width="2" />
<line x1="565" y1="124" x2="545" y2="160" stroke="#2e9a4d" stroke-width="2" />
<line x1="595" y1="124" x2="625" y2="160" stroke="#2e9a4d" stroke-width="2" />
<line x1="630" y1="124" x2="710" y2="160" stroke="#2e9a4d" stroke-width="2" />
<rect x="410" y="160" width="80" height="34" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="450" y="182" text-anchor="middle" font-size="12">Locomotion</text>
<rect x="505" y="160" width="80" height="34" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="545" y="182" text-anchor="middle" font-size="12">Sensor</text>
<rect x="595" y="160" width="60" height="34" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="625" y="182" text-anchor="middle" font-size="12">Planner</text>
<rect x="665" y="160" width="85" height="34" fill="#eef4ff" stroke="#3b6fd4" rx="4" />
<text x="707" y="182" text-anchor="middle" font-size="12">Safety</text>
<text x="450" y="220" text-anchor="middle" font-size="11">Wheeled</text>
<text x="450" y="236" text-anchor="middle" font-size="11">Legged</text>
<text x="450" y="252" text-anchor="middle" font-size="11">Aerial</text>
<text x="545" y="220" text-anchor="middle" font-size="11">Lidar</text>
<text x="545" y="236" text-anchor="middle" font-size="11">Camera</text>
<text x="625" y="220" text-anchor="middle" font-size="11">A*</text>
<text x="625" y="236" text-anchor="middle" font-size="11">RRT</text>
<text x="707" y="220" text-anchor="middle" font-size="11">Speed limit</text>
<text x="707" y="236" text-anchor="middle" font-size="11">Zone geofence</text>
<text x="580" y="300" text-anchor="middle" font-size="12">3 + 2 + 2 + 2 = 9 parts (grows as the sum)</text>
<text x="580" y="322" text-anchor="middle" font-size="12">Any combination is assembled by wiring</text>
<text x="580" y="344" text-anchor="middle" font-size="12">Swap parts at construction or runtime</text>
<text x="580" y="380" text-anchor="middle" font-size="12">Each part is testable in isolation</text>
</svg>

With $k$ independent axes having $n_1, n_2, \ldots, n_k$ options, inheritance needs up to

$$\prod_{i=1}^{k} n_i$$

concrete classes to cover every combination, whereas composition needs only

$$\sum_{i=1}^{k} n_i$$

parts, which are then assembled. This is why the guideline matters most when variation is **multi-dimensional**.

### Example: Inheritance Version and Its Problems

```python
class Robot:
    def drive(self, v: float) -> None:
        print(f"generic drive at {v}")

    def sense(self) -> float:
        return 0.0

    def plan(self, goal):
        return [goal]

    def run(self, goal):
        path = self.plan(goal)
        for wp in path:
            self.drive(0.5)

class WheeledRobot(Robot):
    def drive(self, v):
        print(f"wheels at {v}")

class WheeledLidarRobot(WheeledRobot):
    def sense(self):
        return 1.2  # lidar

class WheeledLidarAStarRobot(WheeledLidarRobot):
    def plan(self, goal):
        return ["a*-path", goal]

# Now we need a legged robot with the same lidar and planner.
# There is no clean way to reuse LidarRobot and AStarRobot on a different locomotion base
# without duplicating code or resorting to multiple inheritance.
class LeggedLidarAStarRobot(Robot):   # duplicated lidar and A* code
    def drive(self, v):
        print(f"legs at {v}")
    def sense(self):
        return 1.2                     # copy of lidar logic
    def plan(self, goal):
        return ["a*-path", goal]       # copy of A* logic
```

**Problems visible here:** duplicated logic across branches, a fixed linear chain that mixes locomotion, sensing, and planning, and no way to change the planner at runtime.

### Example: Composition Version

```python
from typing import Protocol, Sequence

class Locomotion(Protocol):
    def drive(self, v: float) -> None: ...

class RangeSensor(Protocol):
    def read_m(self) -> float: ...

class Planner(Protocol):
    def plan(self, goal) -> Sequence: ...

class WheeledLocomotion:
    def drive(self, v: float) -> None:
        print(f"wheels at {v}")

class LeggedLocomotion:
    def drive(self, v: float) -> None:
        print(f"legs at {v}")

class LidarSensor:
    def read_m(self) -> float:
        return 1.2

class CameraDepthSensor:
    def read_m(self) -> float:
        return 1.5

class AStarPlanner:
    def plan(self, goal):
        return ["a*-path", goal]

class RrtPlanner:
    def plan(self, goal):
        return ["rrt-path", goal]

class Robot:
    """Assembler: owns collaborators and delegates. No knowledge of concrete types."""
    def __init__(self, locomotion: Locomotion, sensor: RangeSensor, planner: Planner):
        self._loco = locomotion
        self._sensor = sensor
        self._planner = planner

    def set_planner(self, planner: Planner) -> None:
        self._planner = planner       # runtime swap

    def run(self, goal) -> None:
        for _wp in self._planner.plan(goal):
            if self._sensor.read_m() < 0.3:
                self._loco.drive(0.0)
            else:
                self._loco.drive(0.5)

# Any combination is assembled at the composition root
r1 = Robot(WheeledLocomotion(), LidarSensor(), AStarPlanner())
r2 = Robot(LeggedLocomotion(), LidarSensor(), RrtPlanner())
r1.set_planner(RrtPlanner())          # change behavior without a new class
```

**Key Points**

- The three collaborator interfaces (`Locomotion`, `RangeSensor`, `Planner`) are **interface inheritance**, so composition and abstraction work together.
- Each part is testable in isolation with fakes, and `Robot` can be tested with mock collaborators.
- New combinations require **no new classes**, only new wiring.

### Delegation and Forwarding

Composition relies on **delegation**: the containing object forwards calls to its parts. Two flavors:

| Style | Description | Note |
| --- | --- | --- |
| Forwarding | The wrapper calls the part, and the part has no reference back to the wrapper | Simple, loosely coupled |
| True delegation | The part receives the original object (`self`) so it can call back into the wrapper | Preserves the "self" semantics of inheritance, and is more complex |

**Example: Decorator-Style Wrapping (adding behavior by composition)**

```python
import time

class SpeedLimitedLocomotion:
    """Adds a speed clamp around any Locomotion, without subclassing."""
    def __init__(self, inner: Locomotion, max_v: float):
        self._inner, self._max = inner, max_v

    def drive(self, v: float) -> None:
        self._inner.drive(max(-self._max, min(self._max, v)))

class LoggedLocomotion:
    """Adds logging around any Locomotion."""
    def __init__(self, inner: Locomotion):
        self._inner = inner

    def drive(self, v: float) -> None:
        t0 = time.monotonic()
        self._inner.drive(v)
        print(f"drive({v}) took {(time.monotonic() - t0) * 1000:.2f} ms")

# Stack behaviors in any order at wiring time
loco = LoggedLocomotion(SpeedLimitedLocomotion(WheeledLocomotion(), max_v=0.4))
```

Wrappers can be stacked in any order, and the caller only sees the `Locomotion` interface. Doing the same with inheritance would need a subclass for each combination of "logged", "limited", and "base".

**Example: Forwarding Boilerplate Reduction with `__getattr__`**

```python
class ForwardingSensor:
    """Forward unknown attributes to an inner sensor, override only what changes."""
    def __init__(self, inner):
        self._inner = inner

    def read_m(self) -> float:
        return round(self._inner.read_m(), 2)   # customized

    def __getattr__(self, name):
        return getattr(self._inner, name)       # everything else forwarded
```

Dynamic forwarding reduces boilerplate but weakens static type checking and IDE support, so use it sparingly and prefer explicit forwarding for public interfaces.

### Pattern Catalog Based on Composition

| Pattern | How it uses composition | Robotics example |
| --- | --- | --- |
| Strategy | Inject an interchangeable algorithm into a context | Swap local planners (DWB, TEB, MPPI) in a navigation controller |
| Decorator | Wrap an object to add behavior with the same interface | Add rate limiting, retry, or logging around a command sink |
| Composite | Treat a tree of objects and single objects uniformly | Behavior trees, where nodes contain child nodes |
| State | Delegate to a replaceable state object | Robot mode: idle, navigating, docking, fault |
| Adapter | Wrap a foreign interface to match an expected one | Wrap a vendor motor SDK behind `MotorPort` |
| Bridge | Separate an abstraction from its implementation hierarchy | Motion command abstraction with per-bus implementations |
| Proxy | Control access to another object | Remote actuator proxy with timeouts |
| Observer | Hold and notify a list of listeners | Telemetry subscribers on a state publisher |
| Facade | Compose subsystems behind a simple interface | `ArmFacade.pick(pose)` |
| Chain of Responsibility | Compose handlers in a chain | Layered command validation (limits, geofence, interlocks) |
| Entity-Component-System | Entities are compositions of data components | Simulation and game-style robot frameworks |

**Example: State Pattern (behavior chosen by replaceable component)**

```python
from typing import Protocol

class ModeBehavior(Protocol):
    def update(self, robot: "MobileRobot") -> None: ...

class IdleMode:
    def update(self, robot):
        robot.stop()

class NavigateMode:
    def update(self, robot):
        robot.follow_path()

class FaultMode:
    def update(self, robot):
        robot.stop()
        robot.report_fault()

class MobileRobot:
    def __init__(self):
        self._mode: ModeBehavior = IdleMode()

    def set_mode(self, mode: ModeBehavior) -> None:
        self._mode = mode           # runtime behavior change

    def tick(self):
        self._mode.update(self)

    def stop(self): ...
    def follow_path(self): ...
    def report_fault(self): ...
```

Achieving the same runtime behavior switch via inheritance would require changing an object's class at runtime, which most languages do not support.

### Behavior Composition in Robotics Frameworks

- **ROS 2 nodes** are composed into processes (component composition) and communicate through topics, services, and actions instead of inheriting from each other. A "node" is a unit of composition, and a system is an assembly of nodes.
- **ROS 2 pluginlib** lets a host (for example a navigation server) load interchangeable planner or controller plugins that implement a common interface. The host composes the plugin, so no subclass of the host is needed.
- **`ros2_control`** separates *hardware interfaces* (device access) from *controllers* (algorithms), and a controller manager composes them through configuration.
- **Behavior trees** (for example BehaviorTree.CPP) build robot behavior by composing reusable action and condition nodes, which is composition applied to task logic.
- **Entity-Component-System** architectures assemble entities from data components and process them with systems, avoiding deep class hierarchies.

### Language Support for Composition

| Language | Composition mechanisms |
| --- | --- |
| Python | Attributes holding collaborators, `Protocol`, `functools.partial`, decorators, `__getattr__` forwarding, dataclasses with fields for parts |
| C++ | Member objects, `std::unique_ptr<Interface>`, templates and concepts (static composition), policy-based design, `std::function` for callable strategies, private inheritance or `using` declarations in the rare cases forwarding is needed |
| Rust | Struct fields, traits with generics or `dyn Trait`, `Deref` (used carefully), no implementation inheritance at all |
| Go | Struct embedding (promotes fields and methods of the embedded type without inheritance semantics), interfaces satisfied implicitly |
| Java / C# | Fields holding interfaces, dependency injection containers, default interface methods, delegation via IDE-generated forwarders |
| Kotlin | `by` keyword for class delegation (`class A(b: B) : I by b`) |

**Example: C++ Policy-Based (Compile-Time) Composition**

```cpp
#include <iostream>

struct WheeledLocomotion {
    void drive(double v) { std::cout << "wheels " << v << "\n"; }
};
struct LeggedLocomotion {
    void drive(double v) { std::cout << "legs " << v << "\n"; }
};

struct AStarPlanner {
    int plan(double goal) { return static_cast<int>(goal); }
};
struct RrtPlanner {
    int plan(double goal) { return static_cast<int>(goal) + 1; }
};

template <typename Locomotion, typename Planner>
class Robot {
public:
    Robot(Locomotion l, Planner p) : loco_(l), planner_(p) {}
    void run(double goal) {
        int steps = planner_.plan(goal);
        for (int i = 0; i < steps; ++i) loco_.drive(0.5);
    }
private:
    Locomotion loco_;
    Planner planner_;
};

int main() {
    Robot<WheeledLocomotion, AStarPlanner> a{{}, {}};
    Robot<LeggedLocomotion, RrtPlanner> b{{}, {}};
    a.run(3.0);
    b.run(3.0);
}
```

This form keeps composition and has **no virtual dispatch**, so calls can be inlined, which suits tight real-time loops. The trade-off is that the combination is fixed at compile time and each instantiation generates its own code.

**Example: Go Struct Embedding**

```go
package main

import "fmt"

type Logger struct{}

func (Logger) Log(msg string) { fmt.Println("log:", msg) }

type Battery struct{ Level float64 }

func (b Battery) Percent() float64 { return b.Level * 100 }

// Robot is composed of Logger and Battery. Methods are promoted, but this is
// composition, not inheritance: there is no subtype relationship.
type Robot struct {
    Logger
    Battery
    Name string
}

func main() {
    r := Robot{Name: "amr-7", Battery: Battery{Level: 0.82}}
    r.Log("starting")
    fmt.Println(r.Percent())
}
```

### When Inheritance Is Appropriate

Composition is a default, not a prohibition. Inheritance is a good fit when:

1. **A true is-a relationship exists** and the subtype honors the base contract (LSP).
2. **You are implementing an interface or abstract contract** (interface inheritance), which is the mechanism that makes polymorphism possible in many languages.
3. **A framework requires it** (for example subclassing `rclcpp::Node`, `rclpy.node.Node`, or a lifecycle node base class to plug into the middleware).
4. **The Template Method pattern** fits: a stable algorithm skeleton in the base class with a small number of well-documented extension hooks.
5. **The hierarchy is shallow, stable, and controlled** by the same team, so the fragile base class risk is limited.
6. **Sealed or closed hierarchies** (for example sum types, `final` classes, Rust enums, Kotlin sealed classes) where the set of subtypes is known and fixed.
7. **The language idiom favors it**, such as exceptions in Python and Java, which are naturally hierarchical.

**Example: Legitimate Inheritance in ROS 2 (framework extension point)**

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class Talker(Node):
    """Inherits from Node because the framework defines Node as its extension point.
    Domain logic is delegated to a separate, testable collaborator."""

    def __init__(self, message_source):
        super().__init__("talker")
        self._source = message_source                  # composition
        self._pub = self.create_publisher(String, "chatter", 10)
        self.create_timer(1.0, self._on_timer)

    def _on_timer(self):
        msg = String()
        msg.data = self._source.next_message()         # delegation
        self._pub.publish(msg)
```

The node inherits only to integrate with the framework. Business logic lives in `message_source`, which can be unit-tested without ROS running.

### Decision Guide

```mermaid
flowchart TD
    A[Need to reuse or vary behavior] --> B{Is it a true is-a relationship<br/>that satisfies LSP?}
    B -- No --> C[Use composition and delegation]
    B -- Yes --> D{Does behavior vary along<br/>multiple independent axes?}
    D -- Yes --> C
    D -- No --> E{Must behavior change<br/>at runtime?}
    E -- Yes --> C
    E -- No --> F{Is the base class stable,<br/>documented for extension,<br/>and under your control?}
    F -- No --> C
    F -- Yes --> G[Inheritance is acceptable:<br/>keep hierarchy shallow,<br/>prefer abstract interfaces]
    C --> H[Define small interfaces,<br/>inject collaborators,<br/>wire at the composition root]
```

| Situation | Suggested Direction |
| --- | --- |
| Reusing code from a class that is not a true supertype | Compose the class as a field and delegate |
| Multiple independent feature axes | Compose one part per axis |
| Behavior must switch at runtime | Strategy or State objects |
| Extending a third-party class you do not control | Wrap it (adapter or decorator) instead of subclassing |
| Framework mandates a base class | Inherit minimally, and delegate logic to composed parts |
| Cross-cutting concern (logging, retries, metrics) | Decorator or middleware chain |
| Fixed, small, closed set of variants | Enum, sum type, or shallow hierarchy is fine |
| Tight real-time loop | Static composition (templates or concepts) or concrete types |

### Refactoring from Inheritance to Composition

1. **Identify the smell.** Look for subclasses that override methods to `raise NotImplementedError` or do nothing, deep hierarchies (more than about three levels), duplicated logic across branches, and `protected` state accessed everywhere.
2. **Find the axes of variation.** List what actually differs (locomotion, sensor, planner) and separate them.
3. **Extract an interface per axis**, expressed in the client's vocabulary.
4. **Move each variation into its own class** that implements the interface.
5. **Replace the base-class inheritance with a field**, and have the former subclass hold the collaborator.
6. **Delegate calls** to the collaborator, and remove the overriding logic.
7. **Inject collaborators** through the constructor, and centralize wiring in a composition root.
8. **Keep tests green at each step**, using characterization tests before you start.
9. **Delete the emptied subclasses.**

Fowler's refactoring catalog names related moves: *Replace Inheritance with Delegation*, *Extract Interface*, *Replace Conditional with Polymorphism*, and *Replace Subclass with Fields*.

**Example: Before and After (Replace Inheritance with Delegation)**

```python
# Before: Stack inherits from list only to reuse storage, exposing all list operations
class Stack(list):
    def push(self, x):
        self.append(x)
    def pop_top(self):
        return self.pop()

s = Stack()
s.push(1)
s.insert(0, 99)     # violates stack semantics: clients can do things a stack should forbid
```

```python
# After: Stack has a list, and exposes only stack operations
class Stack:
    def __init__(self):
        self._items: list = []

    def push(self, x) -> None:
        self._items.append(x)

    def pop(self):
        return self._items.pop()

    def __len__(self) -> int:
        return len(self._items)
```

The composed version hides the representation and enforces the invariant that only push and pop are available. This is also an application of information hiding.

### Testing Benefits

- **Isolation.** Each part is tested alone, with no base class chain to construct.
- **Fakes and mocks.** Collaborators are injected, so tests substitute in-memory fakes (for example a `FakeLocomotion` that records commands) without hardware.
- **Combinatorial coverage.** Test each part against its interface contract once, and test the assembler with mocks, so test count grows with the **sum** of options and not their product.
- **Contract tests.** Run one shared test suite against every implementation of an interface.

**Example: Testing an Assembler with a Fake**

```python
class FakeLocomotion:
    def __init__(self):
        self.commands = []
    def drive(self, v: float) -> None:
        self.commands.append(v)

class FixedSensor:
    def __init__(self, distance): self.distance = distance
    def read_m(self): return self.distance

class OneStepPlanner:
    def plan(self, goal): return [goal]

def test_robot_stops_when_obstacle_close():
    loco = FakeLocomotion()
    robot = Robot(loco, FixedSensor(0.1), OneStepPlanner())
    robot.run(goal="A")
    assert loco.commands == [0.0]

def test_robot_drives_when_clear():
    loco = FakeLocomotion()
    robot = Robot(loco, FixedSensor(2.0), OneStepPlanner())
    robot.run(goal="A")
    assert loco.commands == [0.5]
```

### Costs, Trade-offs, and Real-Time Considerations

| Cost | Detail | Mitigation |
| --- | --- | --- |
| More objects and wiring | A composition root assembles many parts | Use factories, builders, or configuration-driven construction (launch files) |
| Forwarding boilerplate | Wrapper classes repeat method signatures | Kotlin `by` delegation, IDE generation, small focused interfaces, templates |
| Indirection | Extra calls through interfaces | Static composition (templates), or keep virtual calls out of the innermost loop |
| Heap allocation | Owning collaborators via smart pointers | Allocate at startup, use member objects or pools in real-time code |
| Discoverability | Behavior is spread across parts and wiring | Document the assembly, provide diagnostics and a dependency diagram |
| Identity and self-reference | Delegates cannot easily call back into the wrapper | Pass the context explicitly, or use callbacks |
| Runtime configuration errors | Wrong wiring shows up at run time | Validate wiring at startup, use types and concepts to catch errors at compile time |
| Over-fragmentation | Too many tiny parts | Group parts that change together (cohesion) |

In hard real-time loops (for example a 1 kHz control cycle), virtual dispatch and allocation may matter, so prefer compile-time composition or concrete member objects there, and keep interface-based runtime composition at slower boundaries. Confirm with measurement on the target hardware.

### Relationship to Other Principles

| Principle | Connection |
| --- | --- |
| Liskov Substitution | Inheritance is safe only if LSP holds. Composition avoids the question because there is no substitutability claim on the containing class |
| Open/Closed | New behavior added by writing a new part and wiring it, with no edits to existing classes |
| Dependency Inversion | Composed collaborators are typed as abstractions owned by the consumer |
| Single Responsibility | Each part has one reason to change |
| Interface Segregation | Small role interfaces make parts easy to compose |
| Information Hiding | Composition keeps parts' internals private, while inheritance exposes protected members |
| Law of Demeter | Delegation exposes a narrow surface instead of chained access |
| Favor immutability | Composed value objects are easier to share and reason about |

### Common Pitfalls

1. **Deep hierarchies for reuse.** Inheriting only to reuse code creates fragile, tightly coupled trees.
2. **Composition without interfaces.** Holding concrete types as fields gives reuse but not substitutability, so depend on abstractions at the boundaries that vary.
3. **God assembler.** A composing class that also contains business logic re-creates a monolith. Keep wiring separate from behavior.
4. **Service locator instead of injection.** Fetching collaborators from a global registry hides dependencies. Prefer constructor injection.
5. **Forwarding everything.** A wrapper that forwards every method adds no value. Ask whether the wrapper hides or adapts something meaningful.
6. **Inheriting from concrete containers or utilities.** Subclassing `list`, `dict`, or `std::vector` exposes operations you do not want, so hold them as members.
7. **Ignoring framework constraints.** Some frameworks require inheritance for integration. Inherit at the boundary and compose inside.
8. **Circular references between parts.** Parts that hold references back to their owner can cause lifetime and ownership problems, so use explicit ownership rules or weak references.
9. **Ownership ambiguity.** Decide whether the container owns, shares, or merely references each part, and reflect it in the types (`unique_ptr`, `shared_ptr`, reference).
10. **Treating the guideline as dogma.** A small, stable, true is-a relationship is often clearest as inheritance. Choose based on the problem.
11. **Runtime swapping without state handling.** Replacing a strategy or state object mid-operation requires a defined transfer of state and a safe transition, particularly for controllers driving actuators.
12. **Losing type information.** Heavy use of dynamic forwarding or generic containers can hide errors that inheritance would catch statically.

**Conclusion**

Composition over inheritance steers designs toward small, replaceable parts assembled at a well-defined composition root, with reuse achieved through delegation and polymorphism achieved through interfaces. It avoids the fragile base class problem, prevents class explosion when behavior varies along several axes, allows behavior to change at runtime, and makes each part independently testable. Inheritance remains appropriate for genuine subtype relationships, framework extension points, template-method skeletons, and closed hierarchies, provided the subtype honors the base contract. In robotics and automation, the approach pays off in hardware abstraction, planner and controller plugins, behavior trees, and mode management, with the caveat that hot real-time paths may warrant compile-time composition to avoid runtime indirection.

**Related Topics**

- SOLID principles, especially Liskov Substitution and Dependency Inversion
- Strategy, State, Decorator, and Composite patterns
- Dependency injection and composition roots
- Information hiding and abstraction
- Entity-Component-System architecture
- Behavior trees for robot task composition
- ROS 2 pluginlib, component composition, and `ros2_control` architecture
- Policy-based design and static polymorphism in C++
- Refactoring techniques: Replace Inheritance with Delegation, Extract Interface
- Traits, mixins, and protocol-oriented programming
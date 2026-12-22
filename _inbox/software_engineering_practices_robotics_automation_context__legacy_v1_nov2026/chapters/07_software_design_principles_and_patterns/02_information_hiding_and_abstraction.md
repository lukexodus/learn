## Information Hiding and Abstraction


### Overview and Scope

**Information hiding** is the design principle, introduced by David Parnas in his 1972 paper on criteria for decomposing systems into modules, that each module should conceal a design decision that is likely to change behind a stable interface. **Abstraction** is the practice of presenting only the essential characteristics of a concept while suppressing irrelevant detail, so that clients reason about *what* something does instead of *how* it does it.

The two ideas are related but distinct:

- Information hiding is a **decomposition criterion**: it tells you where to draw module boundaries (around secrets that may change).
- Abstraction is a **modeling and interface technique**: it tells you what to expose (the essential behavior and contract).
- **Encapsulation** is a **language mechanism** (access control, modules, opaque types) that enforces the boundary.

In robotics and automation software, volatility is concentrated in hardware (motor drivers, sensors, grippers), vendor protocols, calibration data, middleware, and safety rules. Hiding these behind stable abstractions lets a team change a LiDAR model, a fieldbus, or a serialization format without rippling changes through mission logic.

**Key Points**

- A module's **secret** is a design decision (data structure, algorithm, protocol, unit convention, hardware detail) that clients should not need to know.
- A good interface is **narrow, stable, and expressed in the client's vocabulary**. A good implementation is free to change without notifying clients.
- Hiding is not secrecy for its own sake. It is a way to **bound the blast radius of change** and to reduce the cognitive load required to use a module.
- Abstractions in real-time and safety-critical code have costs (indirection, allocation, dispatch). Apply them at boundaries where volatility justifies the cost, and measure hot paths.

### Terminology

| Term | Meaning |
| --- | --- |
| Information hiding | Concealing a likely-to-change design decision inside a module |
| Abstraction | A simplified view that keeps essential properties and omits incidental detail |
| Encapsulation | Bundling data with operations and restricting direct access to internals |
| Interface | The set of operations, types, and guarantees a module exposes |
| Implementation | The hidden code and data that realize the interface |
| Secret | A design decision hidden inside a module |
| Contract | Preconditions, postconditions, and invariants the interface promises |
| Invariant | A condition that always holds for valid states of an object |
| Representation exposure | Leaking internal mutable state through the interface |
| Leaky abstraction | An abstraction whose hidden details surface in client-visible behavior |
| Opaque type / handle | A type whose structure is not visible to clients |
| Abstract data type (ADT) | A type defined by its operations, not by its representation |
| Facade | A simplified interface over a complex subsystem |
| Adapter | A wrapper translating one interface into another |
| ABI | Application Binary Interface: the binary-level contract of a compiled library |
| Coupling | Degree of dependence between modules |
| Cohesion | How strongly the contents of a module belong together |
| Law of Demeter | A unit should talk only to its immediate collaborators |

### Parnas's Criterion: Decompose by Secrets

Parnas contrasted two ways of splitting a system:

1. **Flowchart decomposition.** Modules correspond to processing steps (read, parse, transform, write). A change to a shared data format touches every module.
2. **Secret-based decomposition.** Each module hides one likely change (the data format, the storage layout, the sensor protocol). A change stays local.

**Procedure for identifying secrets**

1. List the design decisions that are difficult or likely to change (hardware, protocols, algorithms, representations, policies, units).
2. Assign each decision to exactly one module, which becomes its owner.
3. Define the interface so it reveals **only what clients need** and none of the decision itself.
4. Check by asking, "If this decision changes, how many modules must change?" The target answer is one.

**Common robotics secrets**

| Secret | Hidden inside | Interface exposes |
| --- | --- | --- |
| Motor driver protocol (CAN, EtherCAT, serial) | Actuator adapter | `set_velocity(mps)` |
| Sensor model and raw format | Sensor driver | `read_range_m()` |
| Coordinate frame conversions | Localization module | `pose_in(frame)` |
| Path search algorithm (A*, D*, RRT) | Planner | `plan(start, goal) -> Path` |
| Map storage (grid, octree, mesh) | Map service | `is_free(x, y)` |
| Serialization and wire format | Messaging layer | `publish(msg)` |
| Battery chemistry and estimation model | Power module | `state_of_charge()` |
| Retry and timeout policy | Communication client | `send(request)` |

### Levels of Abstraction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="sans-serif" font-size="13">
<title>Layered Abstraction in a Robot Stack (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Layered Abstraction in a Robot Stack (svg_diagram)</text>
<rect x="140" y="44" width="500" height="58" fill="#eef4ff" stroke="#3b6fd4" rx="6" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Mission Layer</text>
<text x="390" y="88" text-anchor="middle" font-size="12">"Deliver tote 42 to station B" (goals, tasks)</text>
<rect x="140" y="112" width="500" height="58" fill="#eefaf0" stroke="#2e9a4d" rx="6" />
<text x="390" y="136" text-anchor="middle" font-weight="bold">Navigation Layer</text>
<text x="390" y="156" text-anchor="middle" font-size="12">navigate_to(pose), plan(), follow_path()</text>
<rect x="140" y="180" width="500" height="58" fill="#fff6ea" stroke="#d98a1f" rx="6" />
<text x="390" y="204" text-anchor="middle" font-weight="bold">Motion Layer</text>
<text x="390" y="224" text-anchor="middle" font-size="12">set_velocity(v, w), stop(), state()</text>
<rect x="140" y="248" width="500" height="58" fill="#f8eefa" stroke="#9a3dbd" rx="6" />
<text x="390" y="272" text-anchor="middle" font-weight="bold">Hardware Abstraction Layer</text>
<text x="390" y="292" text-anchor="middle" font-size="12">Motor port, encoder port, range-sensor port</text>
<rect x="140" y="316" width="500" height="58" fill="#fdeeee" stroke="#c94a4a" rx="6" />
<text x="390" y="340" text-anchor="middle" font-weight="bold">Drivers and Hardware</text>
<text x="390" y="360" text-anchor="middle" font-size="12">CAN frames, register maps, vendor SDKs, physical devices</text>
<line x1="90" y1="60" x2="90" y2="360" stroke="#555" stroke-width="2" />
<polygon points="90,364 84,352 96,352" fill="#555" />
<text x="80" y="210" font-size="12" text-anchor="middle" transform="rotate(-90 80 210)">Detail increases</text>
<line x1="690" y1="360" x2="690" y2="60" stroke="#555" stroke-width="2" />
<polygon points="690,56 684,68 696,68" fill="#555" />
<text x="710" y="210" font-size="12" text-anchor="middle" transform="rotate(90 710 210)">Abstraction increases</text>
</svg>

Each layer speaks in its own vocabulary and hides the layer beneath. The mission layer never sees CAN frames, and the motion layer never sees vendor register maps.

**Types of abstraction**

| Type | Description | Example |
| --- | --- | --- |
| Procedural | Name a sequence of operations | `dock_and_charge()` |
| Data (ADT) | Define a type by operations, hide representation | `Pose2D` with `compose()` and `inverse()` |
| Control | Hide iteration or flow strategy | `retry(policy, action)` |
| Interface / protocol | Specify capabilities without implementation | `MotorPort` |
| Layered | Stack abstractions with one-way dependencies | Mission → navigation → motion → HAL |
| Parametric | Abstract over types or values | Templates and generics (`Filter<T>`) |

### Information Hiding in Code

**Example: Violation (representation exposure)**

```python
class WaypointRoute:
    def __init__(self):
        self.points = []          # public list: clients can mutate it freely

route = WaypointRoute()
route.points.append((1.0, 2.0))
route.points.insert(0, (0.0, 0.0))
route.points[1] = (9.0, 9.0)      # bypasses any rule the class might want
```

Any client can now depend on `points` being a Python list of tuples. Changing the storage (to a numpy array, a linked structure, or a spatial index) breaks every client, and the class cannot enforce invariants such as "no consecutive duplicates" or "maximum 500 waypoints."

**Example: Refactored (hide representation, enforce invariants)**

```python
from __future__ import annotations
from dataclasses import dataclass
from typing import Iterator

@dataclass(frozen=True)
class Waypoint:
    x_m: float
    y_m: float

class WaypointRoute:
    """A route of waypoints in meters, in the map frame.

    Invariants: no two consecutive waypoints are identical,
    and length never exceeds MAX_WAYPOINTS.
    """
    MAX_WAYPOINTS = 500

    def __init__(self):
        self._points: list[Waypoint] = []     # secret: representation

    def append(self, wp: Waypoint) -> None:
        if self._points and self._points[-1] == wp:
            return                              # invariant preserved silently
        if len(self._points) >= self.MAX_WAYPOINTS:
            raise ValueError("Route is full")
        self._points.append(wp)

    def __len__(self) -> int:
        return len(self._points)

    def __iter__(self) -> Iterator[Waypoint]:
        return iter(tuple(self._points))        # iterate a snapshot, not the internals

    def length_m(self) -> float:
        total = 0.0
        for a, b in zip(self._points, self._points[1:]):
            total += ((b.x_m - a.x_m) ** 2 + (b.y_m - a.y_m) ** 2) ** 0.5
        return total
```

The representation (`_points`) can later become a numpy array or a spatial structure with no client changes, and the invariants are enforced in one place.

**Key Points**

- Python's leading underscore is a **convention**, not enforcement. Stronger enforcement comes from modules with `__all__`, read-only properties, frozen dataclasses, or, in other languages, real access modifiers.
- Return **copies, immutable views, or iterators** of internal collections, never the mutable internals themselves (avoiding representation exposure).
- Document invariants and units in the interface, since they are part of the contract.

**Example: C++ with Access Control and the Pimpl Idiom**

The pointer-to-implementation (Pimpl) idiom hides private members from the header entirely, so changing internals does not force clients to recompile and helps maintain binary compatibility.

```cpp
// motor_controller.hpp  (public header: the interface)
#pragma once
#include <memory>

class MotorController {
public:
    explicit MotorController(int can_id);
    ~MotorController();                       // defined in the .cpp (needs complete Impl)
    MotorController(MotorController&&) noexcept;
    MotorController& operator=(MotorController&&) noexcept;

    // Contract: speed in meters per second, positive is forward.
    void set_speed(double meters_per_second);
    double speed() const;

private:
    struct Impl;                              // declaration only: details are hidden
    std::unique_ptr<Impl> impl_;
};
```

```cpp
// motor_controller.cpp  (implementation: the secret)
#include "motor_controller.hpp"
#include <cstdint>

struct MotorController::Impl {
    int can_id;
    double last_speed = 0.0;
    static constexpr double kWheelRadiusM = 0.1;

    void send_rpm(int rpm) { /* build and send a CAN frame */ }
};

MotorController::MotorController(int can_id) : impl_(new Impl{can_id}) {}
MotorController::~MotorController() = default;
MotorController::MotorController(MotorController&&) noexcept = default;
MotorController& MotorController::operator=(MotorController&&) noexcept = default;

void MotorController::set_speed(double mps) {
    impl_->last_speed = mps;
    const double rpm = mps / (2.0 * 3.14159265358979 * Impl::kWheelRadiusM) * 60.0;
    impl_->send_rpm(static_cast<int>(rpm));
}

double MotorController::speed() const { return impl_->last_speed; }
```

Pimpl costs one heap allocation and one pointer indirection per object, so evaluate it for hot paths and embedded targets with no heap.

### Abstraction Through Interfaces and Ports

Abstractions should be expressed in the **client's vocabulary and units**, not the vocabulary of the underlying device.

**Example: Leaky versus Well-Formed Abstraction**

```python
from typing import Protocol

# Leaky: mirrors the vendor API and exposes register-level details
class LeakyMotor(Protocol):
    def write_register(self, addr: int, value: int) -> None: ...
    def set_rpm(self, rpm: int) -> None: ...
    def get_status_word(self) -> int: ...      # caller must decode bits

# Well-formed: expresses what the client needs, in domain units
class MotorPort(Protocol):
    def set_speed(self, meters_per_second: float) -> None:
        """Positive is forward. Raises MotorFault if the drive is in fault."""
    def stop(self) -> None:
        """Bring the motor to rest. Never raises."""
    def is_healthy(self) -> bool: ...

class VendorXMotor:
    """Adapter that hides register maps, RPM math, and status-word decoding."""
    FAULT_BIT = 1 << 3
    WHEEL_RADIUS_M = 0.1

    def __init__(self, raw):
        self._raw = raw

    def set_speed(self, meters_per_second: float) -> None:
        if self._raw.get_status_word() & self.FAULT_BIT:
            raise MotorFault("drive in fault")
        rpm = meters_per_second / (2 * 3.14159265 * self.WHEEL_RADIUS_M) * 60
        self._raw.set_rpm(int(rpm))

    def stop(self) -> None:
        self._raw.set_rpm(0)

    def is_healthy(self) -> bool:
        return not (self._raw.get_status_word() & self.FAULT_BIT)

class MotorFault(Exception):
    pass
```

The good abstraction hides three secrets: the register map, the RPM conversion, and the status-word encoding. A different vendor requires only a new adapter.

### Designing Good Abstractions

**Principles**

1. **Hide one decision per module** (cohesion around a secret).
2. **Keep interfaces narrow.** Every exposed operation becomes a commitment. The interface should be much smaller than the implementation ("deep modules," in John Ousterhout's terminology: simple interface, significant functionality).
3. **Use the client's vocabulary and units.** Convert at the boundary and document units (meters, radians, seconds) and frames.
4. **State the contract.** Preconditions, postconditions, invariants, thread-safety, timing (blocking or non-blocking), and error behavior.
5. **Make illegal states unrepresentable** where practical: use enums, value types with validation, and constructors that reject invalid input.
6. **Prefer commands and queries over exposing state.** "Tell, don't ask": offer `route.advance()` rather than exposing an index for clients to manipulate.
7. **Return safe data.** Immutable value objects, copies, or read-only views.
8. **Design for the second implementation.** The best test of an abstraction is whether a simulator or a different vendor can implement it without contortions.
9. **Depend on abstractions, not concrete details** (the Dependency Inversion Principle), with the interface owned by the consumer.
10. **Keep abstraction levels consistent inside a module.** Do not mix high-level goals with byte-level manipulation in one function.

**Example: Making Illegal States Unrepresentable**

```python
from enum import Enum, auto
from dataclasses import dataclass

class GripperState(Enum):
    OPEN = auto()
    CLOSING = auto()
    HOLDING = auto()
    FAULT = auto()

@dataclass(frozen=True)
class GripForce:
    newtons: float
    def __post_init__(self):
        if not (0.0 <= self.newtons <= 80.0):
            raise ValueError("Grip force out of range [0, 80] N")

class Gripper:
    def __init__(self):
        self._state = GripperState.OPEN

    @property
    def state(self) -> GripperState:
        return self._state

    def close(self, force: GripForce) -> None:
        if self._state is not GripperState.OPEN:
            raise RuntimeError(f"Cannot close from {self._state.name}")
        self._state = GripperState.CLOSING
        # ... command hardware, then transition to HOLDING on confirmation
```

Invalid forces cannot be constructed, and the state machine is private, so clients cannot put the object into an inconsistent state.

### Information Hiding and Related Design Ideas

```mermaid
flowchart TD
    IH[Information Hiding<br/>hide likely-to-change decisions] --> ENC[Encapsulation<br/>language-level enforcement]
    IH --> ABS[Abstraction<br/>expose only essentials]
    ABS --> INT[Interfaces and Ports<br/>stable contracts]
    INT --> DIP[Dependency Inversion<br/>policy owns the abstraction]
    INT --> POLY[Polymorphism<br/>multiple implementations]
    ENC --> INV[Invariants<br/>enforced in one place]
    IH --> LOW[Low Coupling<br/>changes stay local]
    ABS --> HIGH[High Cohesion<br/>module built around one secret]
    LOW --> TEST[Testability<br/>fakes replace details]
    POLY --> TEST
    INV --> SAFE[Safer Evolution]
    TEST --> SAFE
    LOW --> SAFE
```

| Related concept | Relationship |
| --- | --- |
| SOLID principles | SRP (one reason to change) and DIP (depend on abstractions) operationalize information hiding |
| Law of Demeter | Prevents clients from reaching through an object to its internals |
| Facade | Hides a subsystem's complexity behind a simple interface |
| Adapter | Hides a foreign interface behind the one the client expects |
| Bridge | Separates an abstraction from its implementation so both vary independently |
| Proxy | Controls access to an object while keeping its interface |
| Repository / Gateway | Hides persistence or external-system details |
| Hexagonal architecture | Domain core owns ports and hides infrastructure behind adapters |
| Design by Contract | Makes the abstraction's promises explicit and checkable |
| Modularity and package design | Public API packages versus internal packages |

**Example: Facade Hiding a Complex Subsystem**

```python
class ArmFacade:
    """Simple pick operation. Hides IK, trajectory planning, collision checking, and gripper sequencing."""

    def __init__(self, ik, planner, collision_checker, gripper):
        self._ik, self._planner = ik, planner
        self._collision, self._gripper = collision_checker, gripper

    def pick(self, target_pose) -> bool:
        joints = self._ik.solve(target_pose)
        if joints is None:
            return False
        trajectory = self._planner.plan_to(joints)
        if trajectory is None or not self._collision.is_clear(trajectory):
            return False
        self._planner.execute(trajectory)
        self._gripper.close_on_object()
        return True
```

A client calls `pick(pose)` and does not depend on the four collaborators, the order of steps, or how failure is diagnosed. The cost is reduced visibility: if a client needs finer control, the facade needs a well-designed escape hatch instead of leaking internals.

### Leaky Abstractions

Joel Spolsky's "Law of Leaky Abstractions" states that all non-trivial abstractions leak to some degree: hidden details eventually influence observable behavior, typically through **performance, failure modes, timing, or resource limits**.

| Leak | Robotics example | Mitigation |
| --- | --- | --- |
| Latency | A `read_range()` call that blocks on a slow bus stalls a control loop | Document timing in the contract, offer async or cached variants |
| Failure modes | Network-backed "local" storage throws timeouts | Expose failure types in the interface (`Result` types or documented exceptions) |
| Units and frames | Two sensors return millimeters and meters through the same signature | Encode units in types or names, and convert at the boundary |
| Resource limits | A "list all points" call materializes a large point cloud | Provide streaming or paged access |
| Ordering and threading | Callbacks arriving on a driver thread | Specify thread-safety and callback context |
| Leaky exceptions | A vendor SDK exception type surfaces in mission code | Translate to domain exceptions in the adapter |
| ABI or version drift | A library update changes struct layout | Opaque handles, stable C interface, versioned API |

**Example: Translating Errors at the Boundary**

```python
class SensorUnavailable(Exception):
    """Domain-level failure: the sensor cannot currently provide data."""

class RangeSensorAdapter:
    def __init__(self, vendor_client):
        self._client = vendor_client

    def read_range_m(self) -> float:
        try:
            return self._client.get_distance_mm() / 1000.0
        except (TimeoutError, ConnectionError, self._client.VendorError) as exc:
            raise SensorUnavailable("range sensor not responding") from exc
```

Callers handle one domain exception, and the vendor's exception hierarchy remains a hidden secret.

**Key Points**

- Do not aim for perfect abstraction. Aim for abstractions whose leaks are **documented, bounded, and rare**.
- Timing and failure semantics are the most important leaks in robotics, so make them explicit in the contract.

### Abstraction Costs and Real-Time Considerations

| Cost | Where it appears | Mitigation |
| --- | --- | --- |
| Virtual dispatch | Runtime polymorphism in tight loops | Static polymorphism with templates or C++20 concepts, or devirtualization by the compiler |
| Heap allocation | Pimpl objects, dynamically created adapters, smart pointers | Allocate at startup, use pools, `std::pmr` allocators |
| Extra copies | Value-type interfaces returning large data | Views (`std::span`, `string_view`), move semantics, loaned messages |
| Indirection depth | Many thin layers | Collapse layers that add no hiding value |
| Cognitive overhead | Many tiny abstractions | Introduce abstractions when a real second use or real volatility appears |
| Serialization at boundaries | Message-passing between nodes | Keep hot paths inside one process or component |

**Example: Static Polymorphism to Keep the Abstraction Without Virtual Dispatch (C++20)**

```cpp
#include <concepts>

template <typename M>
concept MotorLike = requires(M m, double v) {
    { m.set_speed(v) } -> std::same_as<void>;
    { m.speed() } -> std::convertible_to<double>;
};

template <MotorLike Motor>
class SpeedLimiter {
public:
    explicit SpeedLimiter(Motor& motor, double max_mps)
        : motor_(motor), max_(max_mps) {}

    void command(double mps) {
        const double clamped = mps > max_ ? max_ : (mps < -max_ ? -max_ : mps);
        motor_.set_speed(clamped);      // resolved at compile time, inlinable
    }

private:
    Motor& motor_;
    double max_;
};
```

The client depends only on the *concept* (an abstract requirement), while the compiler can inline the call, which suits tight control loops. The trade-off is that the choice of implementation is fixed at compile time and template errors are harder to read.

### Testing and Verification of Abstractions

- **Test through the interface.** Tests that reach into private state (white-box) break when the secret changes, which defeats the purpose of hiding it.
- **Contract tests.** Run one shared test suite against every implementation of an interface (real driver adapter, simulator, fake).
- **Fakes and test doubles.** Hidden details make it easy to substitute in-memory fakes and run hardware-free CI.
- **Property-based tests** for invariants (for example, "route length is never negative, and no consecutive duplicates exist after any sequence of appends").
- **API surface review.** Track the public API (for example with `__all__`, symbol visibility flags, or ABI checkers such as `abidiff`) and review additions, since every public symbol is a permanent commitment.
- **Dependency rules.** Enforce that clients import only public interfaces, using tools such as `import-linter` (Python) or include-what-you-use and visibility controls in build systems (C++).

**Example: Property-Based Test of an Invariant (Hypothesis)**

```python
from hypothesis import given, strategies as st

waypoints = st.builds(
    Waypoint,
    x_m=st.floats(-100, 100, allow_nan=False),
    y_m=st.floats(-100, 100, allow_nan=False),
)

@given(st.lists(waypoints, max_size=200))
def test_no_consecutive_duplicates(points):
    route = WaypointRoute()
    for p in points:
        route.append(p)
    items = list(route)
    assert all(a != b for a, b in zip(items, items[1:]))
    assert len(items) <= WaypointRoute.MAX_WAYPOINTS
```

### Evolving Interfaces Safely

Hidden implementations can change freely, but **published interfaces are commitments**.

| Practice | Description |
| --- | --- |
| Additive change | Add optional parameters or new methods without altering existing behavior |
| Deprecation cycle | Announce, warn, then remove over defined releases |
| Semantic versioning | Major version signals breaking interface changes |
| Stable C ABI or opaque handles | For plugin and cross-compiler boundaries |
| Versioned messages and schemas | Include version fields, tolerate unknown fields (for example Protocol Buffers field-numbering rules) |
| Consumer-driven contract tests | Consumers publish expectations that providers verify |
| Small public surface | Fewer exposed symbols means fewer promises to keep |

**Example: Stable Opaque-Handle C Interface (Hides C++ Internals Across a Library Boundary)**

```c
/* robot_hal.h : stable C ABI */
#ifdef __cplusplus
extern "C" {
#endif

typedef struct rh_motor rh_motor;             /* opaque: layout is a secret */

typedef enum { RH_OK = 0, RH_ERR_FAULT = 1, RH_ERR_ARG = 2 } rh_status;

rh_motor*  rh_motor_open(int can_id);
rh_status  rh_motor_set_speed(rh_motor* m, double meters_per_second);
void       rh_motor_close(rh_motor* m);

#ifdef __cplusplus
}
#endif
```

Clients hold only an opaque pointer, so the library's internal structs, C++ classes, and even its language can change without breaking binary compatibility.

### Applying the Principles Across Scopes

| Scope | What to hide | What to expose |
| --- | --- | --- |
| Function | Local algorithm steps and temporaries | Named operation with clear inputs and outputs |
| Class | Representation and invariants | Cohesive operations |
| Module / package | Internal helpers, data layouts | Small public API |
| ROS 2 node | Algorithm internals and private state | Topics, services, actions, and parameters as the contract |
| Component / plugin | Implementation class and its dependencies | Plugin base class or interface |
| Service | Datastore, internal topology | Versioned API |
| Hardware layer | Registers, bus protocols, vendor SDKs | Domain-level ports |

In ROS 2, a node's **published interface** (topics, services, actions, parameters, and their QoS and message semantics) is its abstraction boundary. Other nodes should not depend on internal details such as private topics, undocumented parameters, or timing side effects.

### Decision Guide

| Situation | Suggested Direction |
| --- | --- |
| A detail is likely to change (hardware model, vendor, protocol) | Hide it behind a port with an adapter |
| A detail is stable and universal (a standard library container) | Do not wrap it needlessly |
| Only one implementation exists and no change is foreseen | Prefer a plain class, and introduce an interface when a second use appears |
| Clients keep asking for internals | Reconsider whether the abstraction matches their real needs, and add a purpose-built operation |
| Tight real-time loop | Use static polymorphism or concrete types inside the loop, and keep abstraction at the loop's boundary |
| Public library with many consumers | Minimize the public surface, use opaque types, and version deliberately |
| Debuggability suffers from hiding | Add diagnostics and introspection hooks to the interface (health, metrics, state dumps) |

### Common Pitfalls

1. **Getter/setter for every field.** Exposing all fields through accessors reveals the representation just as a public field does. Design behavior-oriented operations.
2. **Returning internal mutable collections.** Clients then depend on and modify hidden state.
3. **Leaky naming.** An interface named after the vendor API (`set_rpm`, `read_register`) keeps the detail's shape in client code.
4. **Over-abstraction.** Interfaces created "just in case" add indirection with no volatility to justify them.
5. **Abstraction without a contract.** An interface with no documented units, timing, threading, or error semantics leaks all of them.
6. **Wrapping without hiding.** A thin pass-through layer that mirrors the underlying API adds cost and no isolation.
7. **Mixed abstraction levels.** A function that combines mission decisions and byte packing is hard to change and hard to test.
8. **Chained access (`a.b().c().d()`).** Violates the Law of Demeter and couples callers to internal structure.
9. **Testing private internals.** Couples tests to secrets and makes refactoring expensive.
10. **Global mutable state.** It is a hidden dependency that defeats hiding and testing.
11. **Ignoring performance of abstractions in real-time paths.** Heap allocation and virtual dispatch in tight loops can violate timing budgets, so measure.
12. **Hiding too much.** Diagnostics, health state, and failure detail must remain observable, or operators cannot debug a deployed robot.
13. **Treating access modifiers as the whole solution.** Encapsulation syntax does not help if the interface itself is poorly chosen.

**Conclusion**

Information hiding gives the rule for where to draw boundaries (around design decisions likely to change), and abstraction gives the rule for what to expose (the essential behavior, in the client's vocabulary, with an explicit contract). Together with encapsulation mechanisms, they localize change, protect invariants, simplify testing, and let robotics software swap hardware, vendors, algorithms, and middleware without rewriting mission logic. Effective use means choosing secrets deliberately, keeping interfaces narrow and documented (including units, timing, and failure semantics), translating details at adapter boundaries, checking real-time cost in hot paths, and evolving public interfaces with care because hidden implementations may change freely while published interfaces are commitments.

**Related Topics**

- Modularity, cohesion, and coupling metrics
- SOLID principles, especially Single Responsibility and Dependency Inversion
- Design by Contract: preconditions, postconditions, and invariants
- Adapter, Facade, Bridge, and Proxy patterns
- Hexagonal (Ports and Adapters) and Clean Architecture
- Law of Demeter and "Tell, Don't Ask"
- API design, semantic versioning, and ABI stability
- Hardware abstraction layers and `ros2_control` hardware interfaces
- Static polymorphism, C++ concepts, and zero-cost abstractions
- Contract testing and property-based testing
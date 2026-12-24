## Modularity, Coupling, and Cohesion


### Overview

**Modularity** is the practice of decomposing a system into distinct parts (modules) that can be understood, developed, tested, and changed with limited knowledge of the rest of the system. **Coupling** measures how strongly one module depends on another. **Cohesion** measures how strongly the elements inside a single module belong together. Together they form the classic vocabulary, introduced in the structured design work of Stevens, Myers, and Constantine (1970s) and refined by Parnas' information-hiding principle (1972), for judging the quality of a decomposition.

The guiding heuristic is: **maximize cohesion within modules and minimize coupling between modules.** A module with high cohesion has one clear purpose; a system with low coupling lets you change one module without rippling changes through others.

In robotics and automation these properties have direct physical and operational consequences:

- A perception change (new camera, new detection model) should not force changes in the motion controller.
- A hardware substitution (new servo drive, new gripper) should be contained in a driver module.
- Safety-relevant logic should be isolated in small, cohesive, independently verifiable modules.
- Modules that run in different timing domains (a 1 kHz control loop versus a 1 Hz mission planner) should be coupled only through narrow, bounded interfaces.
- Simulation, replay, and unit testing depend on modules that can be exercised without their neighbors.

**Key Points**

- A **module** is a unit with a defined interface and hidden implementation; it may be a function, class, package, library, ROS 2 node, process, or service, depending on the level of analysis.
- **Information hiding** (Parnas) is the primary criterion for module boundaries: hide design decisions that are likely to change.
- **Cohesion** is a property *inside* a module; **coupling** is a property *between* modules. Both can be assessed at every level of granularity.
- Coupling comes in several kinds (data, stamp, control, common, content, temporal, and others); some are far more harmful than others.
- Coupling is not eliminated, only managed: a system with zero coupling does nothing. The goal is *appropriate, explicit, and minimal* coupling.
- Metrics (afferent/efferent coupling, instability, LCOM, connascence) support, but do not replace, engineering judgment.
- In real-time systems, abstraction that reduces coupling can add latency or non-determinism; the trade-off must be evaluated by measurement.

---

### Part 1: Modularity

#### 1.1 Why Modularity Matters

| Benefit | Explanation | Robotics Illustration |
| --- | --- | --- |
| **Comprehensibility** | A developer can reason about one module at a time | Understand the localization module without reading the grasp planner |
| **Independent development** | Teams work in parallel against interfaces | Perception team and controls team release independently |
| **Changeability** | Changes are localized | Swap a LiDAR vendor by editing one driver |
| **Testability** | Modules can be tested in isolation | Test trajectory generation with a fake robot model |
| **Reuse** | A well-bounded module can serve multiple products | Same kinematics library across several arm models |
| **Fault containment** | Failures can be confined | A crashing visualization module does not stop control |
| **Verification and certification** | Small, isolated modules are easier to analyze | Safety monitor kept minimal and separate |

#### 1.2 Parnas' Information Hiding

Parnas argued that decomposition should not follow the flowchart of processing steps but should isolate **design decisions likely to change**, so each module hides one such decision behind a stable interface.

| Decomposition Basis | Description | Consequence |
| --- | --- | --- |
| **By processing step** | Modules for "read input", "process", "write output" | A change in data format ripples through all steps |
| **By hidden decision** | A module hides the sensor's message format; another hides the map representation | Changing one decision touches one module |

**Example: Hiding a decision behind an interface**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import List


@dataclass(frozen=True)
class Range:
    angle_rad: float
    distance_m: float


class RangeSensor(ABC):
    """Hides how ranges are acquired (vendor SDK, serial protocol, simulation)."""

    @abstractmethod
    def scan(self) -> List[Range]: ...


class SimulatedSensor(RangeSensor):
    def scan(self) -> List[Range]:
        return [Range(0.0, 2.0), Range(0.1, 1.8), Range(0.2, 0.6)]


def nearest_obstacle(sensor: RangeSensor) -> float:
    return min(r.distance_m for r in sensor.scan())


print(nearest_obstacle(SimulatedSensor()))
```

**Output**

```text
0.6
```

`nearest_obstacle` knows nothing about the hardware; replacing the sensor changes only the class implementing `RangeSensor`.

#### 1.3 Levels of Modularity

| Level | Unit | Boundary Enforced By | Typical Robotics Example |
| --- | --- | --- | --- |
| Function | Function or method | Signature | `compute_inverse_kinematics()` |
| Class | Class or struct | Access modifiers | `TrajectoryGenerator` |
| Package / library | Namespace, shared library | Visibility rules, build targets | `robot_kinematics` library |
| Component / node | ROS 2 node, RTOS task | Message and service interfaces | `obstacle_detector` node |
| Process | OS process | Memory protection, IPC | Perception process versus control process |
| Service | Networked service | API contract | Fleet management service |
| Deployment unit | Container, firmware image | Packaging | Safety controller firmware |

The same coupling and cohesion concepts apply at each level; only the mechanisms differ.

#### 1.4 Properties of Good Modules

- **Well-defined interface**: small, documented, stable.
- **Hidden implementation**: internals can change without affecting clients.
- **Single, clear responsibility**: one reason to change.
- **Explicit dependencies**: what a module needs is visible in its interface or configuration, not hidden in globals.
- **Substitutability**: any implementation honoring the contract can replace another.
- **Independent testability**: can be exercised with fakes for its dependencies.

#### 1.5 Module Structure

```mermaid
flowchart LR
    CLIENT["Client Modules"] --> API
    subgraph Module["Module: Trajectory Generation"]
        API["Public Interface"]
        IMPL["Hidden Implementation (algorithms, state, data structures)"]
        API --> IMPL
    end
    IMPL --> DEP["Required Interface: Robot Model"]
```

---

### Part 2: Cohesion

#### 2.1 Definition

**Cohesion** describes how closely the responsibilities and elements of a module relate to one another. A highly cohesive module does one well-defined thing; a low-cohesion module is a grab bag of unrelated operations.

#### 2.2 Types of Cohesion (Classic Ranking)

From weakest (worst) to strongest (best):

| Rank | Type | Description | Robotics Example |
| --- | --- | --- | --- |
| 1 | **Coincidental** | Elements grouped arbitrarily | `utils` module with unit conversion, CAN parsing, and logging setup |
| 2 | **Logical** | Elements do similar categories of things, selected by a flag | `handle_device(type, ...)` that branches for camera, gripper, and drive |
| 3 | **Temporal** | Elements grouped because they run at the same time | `startup()` that opens sensors, loads maps, and starts logging |
| 4 | **Procedural** | Elements grouped because they execute in a sequence | A function that reads, validates, and forwards data in one block |
| 5 | **Communicational** | Elements operate on the same data | Functions all operating on the same point cloud |
| 6 | **Sequential** | Output of one element is input to the next | Filter, then cluster, then classify |
| 7 | **Functional** | All elements contribute to a single well-defined task | `compute_forward_kinematics` |

The ranking is a guideline rather than a strict law; some practitioners treat categories 5 to 7 as acceptable and categories 1 to 3 as smells.

#### 2.3 Low vs. High Cohesion Example

**Example: A low-cohesion class**

```python
class RobotManager:
    """Low cohesion: unrelated responsibilities in one class."""

    def read_lidar(self): ...
    def plan_path(self, goal): ...
    def send_motor_command(self, cmd): ...
    def upload_logs_to_cloud(self): ...
    def render_dashboard(self): ...
    def authenticate_user(self, token): ...
```

**Example: Refactored into cohesive modules**

```python
class LidarDriver:
    def read(self): ...

class PathPlanner:
    def plan(self, goal): ...

class MotorInterface:
    def send(self, cmd): ...

class LogUploader:
    def upload(self): ...

class Dashboard:
    def render(self): ...

class Authenticator:
    def verify(self, token): ...
```

Each class now has one reason to change (hardware, planning algorithm, motor protocol, cloud API, UI, security policy).

#### 2.4 Related Principles

| Principle | Statement | Relation to Cohesion |
| --- | --- | --- |
| **Single Responsibility Principle (SRP)** | A module should have one reason to change | Practical form of functional cohesion |
| **Separation of Concerns** | Distinct concerns live in distinct modules | Prevents mixed responsibilities |
| **Common Closure Principle** | Group classes that change together | Package-level cohesion |
| **Common Reuse Principle** | Do not force users to depend on things they do not use | Package-level cohesion and coupling |
| **Reuse-Release Equivalence** | Unit of reuse is the unit of release | Guides component boundaries |
| **Interface Segregation** | Prefer small, client-specific interfaces | Keeps interfaces cohesive |

#### 2.5 Detecting Low Cohesion

Common symptoms:

- Module names that need "and" or "manager", "util", "helper", "common", or "misc".
- Large modules whose methods use disjoint subsets of the data.
- A module that changes for many unrelated reasons.
- Difficulty writing a one-sentence description of what it does.
- Test setups requiring many unrelated fakes.

**Example: LCOM (Lack of Cohesion of Methods) estimate**

A widely used metric family, LCOM, estimates cohesion by how many methods in a class share instance fields. The sketch below counts pairs of methods that share no fields (P) versus pairs that share at least one (Q) and computes a simple LCOM1-style value, `max(P - Q, 0)`.

```python
from itertools import combinations


def lcom1(method_fields):
    """method_fields: {method_name: set(field_names_used)}"""
    p = q = 0
    for (_, a), (_, b) in combinations(method_fields.items(), 2):
        if a & b:
            q += 1
        else:
            p += 1
    return max(p - q, 0)


low_cohesion = {
    "read_lidar": {"lidar_port"},
    "plan_path": {"map", "goal"},
    "send_motor": {"motor_bus"},
    "upload_logs": {"cloud_client"},
}

high_cohesion = {
    "set_gains": {"kp", "kd", "integral"},
    "update": {"kp", "kd", "integral", "prev_error"},
    "reset": {"integral", "prev_error"},
}

print("low-cohesion class LCOM1:", lcom1(low_cohesion))
print("high-cohesion class LCOM1:", lcom1(high_cohesion))
```

**Output**

```text
low-cohesion class LCOM1: 6
high-cohesion class LCOM1: 0
```

Higher LCOM values suggest that a class may be doing several unrelated jobs and might be split. Several LCOM variants exist (LCOM1 through LCOM4 and others), and results should be interpreted with judgment.

---

### Part 3: Coupling

#### 3.1 Definition

**Coupling** is the degree of interdependence between modules: the extent to which a change in one module may require changes in another, or the extent to which one module must know about another to function.

#### 3.2 Types of Coupling (Classic Ranking)

From loosest (best) to tightest (worst):

| Rank | Type | Description | Robotics Example |
| --- | --- | --- | --- |
| 1 | **Message / no direct coupling** | Modules communicate only via messages over a defined channel | Publish/subscribe topics with documented schemas |
| 2 | **Data coupling** | Modules share only simple parameters | `compute_ik(target_pose)` returning joint angles |
| 3 | **Stamp (data-structure) coupling** | Modules share a composite structure but use only parts of it | Passing a giant `RobotState` struct when only battery level is needed |
| 4 | **Control coupling** | One module passes flags that control the other's logic | `move(cmd, mode_flag)` where the flag alters internal behavior |
| 5 | **External coupling** | Modules depend on an externally imposed format or device | Both depend on a vendor message format or a specific fieldbus |
| 6 | **Common (global) coupling** | Modules share global data | Global `robot_state` mutated from many modules |
| 7 | **Content coupling** | One module directly accesses or modifies another's internals | Writing to another module's private buffer or patching its memory |

#### 3.3 Additional Forms of Coupling Relevant to Robotics

| Form | Description | Robotics Example |
| --- | --- | --- |
| **Temporal coupling** | Operations must occur in a specific order or time relationship | Must call `configure()` before `activate()`; must read sensor within a timing window |
| **Structural / build coupling** | Modules must be built, linked, or versioned together | Shared header files forcing recompilation of many packages |
| **Deployment coupling** | Modules must be deployed together | Two services that always require simultaneous release |
| **Data / schema coupling** | Shared message or database schema | Multiple nodes reading the same custom message type |
| **Platform coupling** | Dependence on a specific OS, hardware, or middleware | Code that calls a specific RTOS API throughout |
| **Semantic coupling** | Shared assumptions about meaning, units, frames | One module assumes meters, another millimeters |
| **Behavioral coupling** | Reliance on undocumented behavior | Depending on callback order or timing quirks |

Semantic coupling is particularly dangerous in robotics: unit, frame, and sign-convention mismatches compile and run but move the robot incorrectly.

#### 3.4 Illustrating Coupling Levels

**Example: Data coupling (preferred)**

```python
def clamp_speed(requested_mps: float, limit_mps: float) -> float:
    return max(-limit_mps, min(limit_mps, requested_mps))


print(clamp_speed(2.5, 1.0))
```

**Output**

```text
1.0
```

**Example: Control coupling (avoid)**

```python
def move(target, mode):
    # mode flag alters internal behavior; caller must know internal details
    if mode == "fast_unsafe":
        ...
    elif mode == "slow_safe":
        ...
```

A cleaner approach exposes two intention-revealing operations (`move_nominal`, `move_cautious`) or passes a well-named policy object.

**Example: Common (global) coupling (avoid)**

```python
robot_state = {"x": 0.0, "mode": "IDLE"}   # global mutable state


def planner():
    robot_state["mode"] = "PLANNING"


def controller():
    if robot_state["mode"] == "PLANNING":   # hidden dependency on planner behavior
        ...
```

Any module can change the global at any time; behavior depends on hidden ordering and concurrency, which is especially hazardous with threads.

**Example: Replacing global state with explicit dependency**

```python
class ModeStore:
    def __init__(self):
        self._mode = "IDLE"

    def get(self):
        return self._mode

    def set(self, mode):
        self._mode = mode


class Planner:
    def __init__(self, modes: ModeStore):
        self._modes = modes

    def run(self):
        self._modes.set("PLANNING")


class Controller:
    def __init__(self, modes: ModeStore):
        self._modes = modes

    def step(self):
        return self._modes.get()


store = ModeStore()
Planner(store).run()
print(Controller(store).step())
```

**Output**

```text
PLANNING
```

The dependency is now visible in constructors, can be replaced by a fake, and can be made thread-safe in one place.

#### 3.5 Afferent and Efferent Coupling; Instability

For a module M:

- **Afferent coupling (Ca)**: number of other modules that depend on M (incoming).
- **Efferent coupling (Ce)**: number of modules M depends on (outgoing).
- **Instability** is defined as:

$$I = \frac{C_e}{C_a + C_e}$$

$I = 0$ indicates a maximally stable module (many depend on it, it depends on nothing); $I = 1$ indicates a maximally unstable one (it depends on others, nobody depends on it).

The **Stable Dependencies Principle** states that dependencies should point toward stability: modules that change often should depend on modules that change rarely, not the reverse.

The **Abstractness** of a module is:

$$A = \frac{N_a}{N_c}$$

where $N_a$ is the number of abstract types (interfaces, abstract classes) and $N_c$ is the total number of types. The **Stable Abstractions Principle** suggests stable modules should be abstract enough to be extended without modification. The **distance from the main sequence** is often computed as:

$$D = |A + I - 1|$$

Values of $D$ near zero indicate a balanced module; large values flag modules that are stable but concrete (rigid) or abstract but unstable (useless). These metrics are heuristics.

**Example: Computing coupling metrics from a dependency graph**

```python
def coupling_metrics(graph):
    """graph: {module: set(modules it depends on)}"""
    modules = set(graph) | {d for deps in graph.values() for d in deps}
    ce = {m: len(graph.get(m, set())) for m in modules}
    ca = {m: 0 for m in modules}
    for m, deps in graph.items():
        for d in deps:
            ca[d] += 1
    result = {}
    for m in sorted(modules):
        total = ca[m] + ce[m]
        instability = ce[m] / total if total else 0.0
        result[m] = {"Ca": ca[m], "Ce": ce[m], "I": round(instability, 2)}
    return result


deps = {
    "mission": {"planning", "fleet"},
    "planning": {"kinematics", "robot_model"},
    "control": {"kinematics", "robot_model", "hal"},
    "kinematics": {"robot_model"},
    "hal": set(),
    "robot_model": set(),
    "fleet": set(),
}

for name, m in coupling_metrics(deps).items():
    print(name, m)
```

**Output**

```text
control {'Ca': 0, 'Ce': 3, 'I': 1.0}
fleet {'Ca': 1, 'Ce': 0, 'I': 0.0}
hal {'Ca': 1, 'Ce': 0, 'I': 0.0}
kinematics {'Ca': 2, 'Ce': 1, 'I': 0.33}
mission {'Ca': 0, 'Ce': 2, 'I': 1.0}
planning {'Ca': 1, 'Ce': 2, 'I': 0.67}
robot_model {'Ca': 3, 'Ce': 0, 'I': 0.0}
```

`robot_model` is highly depended upon and depends on nothing, so it is stable and should be changed cautiously; `mission` and `control` are unstable, which is appropriate for top-level orchestration.

```mermaid
flowchart TD
    MISSION["mission (I=1.0)"] --> PLANNING["planning (I=0.67)"]
    MISSION --> FLEET["fleet (I=0.0)"]
    PLANNING --> KIN["kinematics (I=0.33)"]
    PLANNING --> RM["robot_model (I=0.0)"]
    CONTROL["control (I=1.0)"] --> KIN
    CONTROL --> RM
    CONTROL --> HAL["hal (I=0.0)"]
    KIN --> RM
```

#### 3.6 Connascence

**Connascence** (Meilir Page-Jones) generalizes coupling by classifying *how* two components must change together. It is assessed along three axes: **strength** (how hard the coupling is to refactor), **degree** (how many components are involved), and **locality** (how close the coupled components are).

| Form | Description | Example | Strength |
| --- | --- | --- | --- |
| **Name** | Agree on the name of an entity | Calling `set_speed` | Weak (good) |
| **Type** | Agree on the type | Passing a `float` | Weak |
| **Meaning (convention)** | Agree on the meaning of values | `0` means "open", `1` means "closed" | Moderate |
| **Position** | Agree on order of values | `move(x, y, z, roll, pitch, yaw)` | Moderate |
| **Algorithm** | Agree on an algorithm | Both sides implement the same checksum | Stronger |
| **Execution order** | Agree on the order of operations | `init()` before `start()` | Stronger |
| **Timing** | Agree on timing of execution | Response must arrive within 10 ms | Stronger |
| **Value** | Values must change together | Two constants that must remain equal | Strong |
| **Identity** | Refer to the same object instance | Shared mutable object reference | Strongest |

The guidance is to convert strong forms into weaker ones (for example, replace connascence of meaning and position with named fields and types) and to keep strong forms local (within a single module).

**Example: Reducing connascence of position and meaning**

```python
from dataclasses import dataclass
from enum import Enum


# Before: connascence of position and meaning
def move_bad(x, y, z, r, p, w, mode):   # what are r, p, w? what is mode == 2?
    ...


# After: connascence of name and type
class GripperState(Enum):
    OPEN = "open"
    CLOSED = "closed"


@dataclass(frozen=True)
class Pose:
    x_m: float
    y_m: float
    z_m: float
    roll_rad: float
    pitch_rad: float
    yaw_rad: float


def move(target: Pose, gripper: GripperState) -> None:
    ...


move(Pose(0.4, 0.1, 0.2, 0.0, 0.0, 1.57), GripperState.CLOSED)
```

Units are encoded in field names, positions are replaced with names, and magic numbers are replaced with an enumeration.

---

### Part 4: Techniques to Reduce Coupling and Increase Cohesion

#### 4.1 Toolbox

| Technique | Effect | Robotics Application |
| --- | --- | --- |
| **Interfaces / abstract ports** | Depend on abstractions, not concretions | `MotorCommandPort`, `RangeSensor` |
| **Dependency injection** | Pass dependencies in rather than constructing or globally accessing them | Inject sensor, clock, and logger into a node |
| **Dependency inversion** | High-level policy owns the interface; low-level details implement it | Planner defines `RobotModel` interface; vendor adapter implements it |
| **Publish/subscribe** | Decouple producers and consumers in space and time | Sensor topics consumed by multiple nodes |
| **Facade** | Present a simplified, stable interface over a complex subsystem | `ManipulatorFacade` over drivers, kinematics, and safety |
| **Adapter / anti-corruption layer** | Translate foreign interfaces so they do not leak inward | Wrap a vendor SDK |
| **Mediator** | Centralize interactions among peers | Task coordinator instead of many-to-many calls |
| **Immutable data transfer objects** | Avoid shared mutable state | Frozen dataclasses for messages |
| **Configuration over hard-coding** | Externalize parameters | YAML parameter files for gains and limits |
| **Split by responsibility** | Extract cohesive modules from large ones | Separate planning from execution |
| **Move behavior to the data** | Put methods with the data they use | Avoid "anemic" data classes manipulated everywhere |
| **Law of Demeter** | Talk only to immediate collaborators | Avoid `robot.arm.gripper.sensor.read()` chains |

#### 4.2 Dependency Injection Example

**Example**

```python
from abc import ABC, abstractmethod
import time


class Clock(ABC):
    @abstractmethod
    def now(self) -> float: ...


class SystemClock(Clock):
    def now(self):
        return time.monotonic()


class FakeClock(Clock):
    def __init__(self):
        self.t = 0.0

    def now(self):
        return self.t


class Watchdog:
    def __init__(self, clock: Clock, timeout_s: float):
        self._clock = clock
        self._timeout = timeout_s
        self._last = clock.now()

    def kick(self):
        self._last = self._clock.now()

    def expired(self) -> bool:
        return (self._clock.now() - self._last) > self._timeout


clock = FakeClock()
wd = Watchdog(clock, timeout_s=0.5)
clock.t = 0.4
print(wd.expired())
clock.t = 0.7
print(wd.expired())
```

**Output**

```text
False
True
```

Injecting the clock removes hidden coupling to system time and lets a test control time deterministically, which is valuable for timing-dependent robot logic.

#### 4.3 Facade Example

**Example**

```python
class ManipulatorFacade:
    """Stable, cohesive entry point hiding drivers, kinematics, and safety checks."""

    def __init__(self, kinematics, safety, drive):
        self._kin = kinematics
        self._safety = safety
        self._drive = drive

    def move_to(self, pose) -> str:
        joints = self._kin.inverse(pose)
        if not self._safety.within_limits(joints):
            return "rejected"
        self._drive.command(joints)
        return "accepted"
```

Clients depend on one narrow method instead of three subsystems, reducing the number of dependencies they carry.

#### 4.4 Reducing Middleware Coupling

Middleware types (for example, ROS 2 message classes) tend to spread through a code base if allowed. Keeping a thin adapter at the boundary contains the dependency.

```mermaid
flowchart LR
    subgraph Core["Core Logic (no middleware imports)"]
        ALG["Planning and Control Algorithms"]
        DOM["Domain Types: Pose, JointState"]
    end
    subgraph Adapter["Middleware Adapter"]
        ROS["ROS 2 Node: converts messages to domain types"]
    end
    ROS --> ALG
    ALG --> DOM
    EXT["ROS 2 Topics"] <--> ROS
```

---

### Part 5: The Trade-offs

#### 5.1 Coupling Is Necessary

A system of perfectly independent modules cannot collaborate. The aim is to choose **which** coupling to accept and to make it **explicit, narrow, stable, and local**.

| Trade-off | Discussion |
| --- | --- |
| **Decoupling versus performance** | Indirection, serialization, and dynamic dispatch add cost. On a high-rate control path, static dispatch or direct calls within one module may be preferable. [Inference: overhead is often small relative to I/O, but must be measured on the target platform.] |
| **Decoupling versus simplicity** | Excess interfaces and layers can make simple code hard to follow (over-engineering). Introduce an abstraction when a real variation, test need, or volatility justifies it. |
| **Cohesion versus reuse** | A very small, highly cohesive module may be reused widely but adds many dependencies; large modules bundle unneeded parts. |
| **DRY versus independence** | Sharing code between modules creates coupling; small duplication can be cheaper than a shared dependency that forces lockstep changes. |
| **Granularity** | Too coarse yields low cohesion; too fine yields excess coupling, wiring overhead, and communication cost. |
| **Distribution** | Splitting modules across processes or machines converts function calls into network calls with new failure modes; loose logical coupling does not equal loose runtime coupling. |

#### 5.2 Real-Time and Safety Considerations

- Keep modules on a **hard real-time path** cohesive and small, with bounded, allocation-free interfaces.
- Prefer **compile-time polymorphism** (templates, static dispatch) over deep virtual-call chains on the hot path where measurement shows a benefit.
- Isolate **safety functions** in minimal modules with narrow, audited interfaces and few dependencies, so independence and verification arguments are tractable. Certification standards (for example ISO 13849, IEC 61508) impose process requirements that modular structure alone does not satisfy.
- Avoid **shared mutable state** across timing domains; use bounded queues or lock-free handoffs at the boundaries.
- Watch **temporal coupling** in startup and shutdown; use managed lifecycles and explicit ordering.

**Example: C++ narrow, allocation-free interface on a control path**

```cpp
#include <array>

struct JointCommand { std::array<double, 6> position_rad; };
struct JointState   { std::array<double, 6> position_rad; };

// Cohesive, narrow contract: no allocation, no blocking, no exceptions.
template <typename Drive>
class ServoLoop {
public:
    explicit ServoLoop(Drive& drive) : drive_(drive) {}

    void step(const JointCommand& cmd, JointState& out) noexcept {
        drive_.write(cmd);
        drive_.read(out);
    }

private:
    Drive& drive_;
};
```

The `Drive` type parameter keeps the loop independent of a specific vendor while avoiding virtual dispatch on the hot path.

---

### Part 6: Measuring and Governing Modularity

#### 6.1 Metrics Overview

| Metric | Measures | Interpretation |
| --- | --- | --- |
| **Ca, Ce, Instability (I)** | Package-level coupling | Dependencies should point toward stable modules |
| **Abstractness (A), Distance (D)** | Balance of stability and abstraction | Large D suggests rigid or useless modules |
| **Coupling Between Objects (CBO)** | Number of classes a class is coupled to | High values indicate fragile classes |
| **LCOM** | Class-level cohesion | High values suggest splitting |
| **Fan-in / fan-out** | Callers and callees per function | Very high fan-out suggests a "god" function |
| **Cyclomatic complexity** | Number of independent paths | Complexity, related to cohesion and testability |
| **Cyclic dependencies** | Cycles in the module graph | Cycles prevent independent build and test |
| **Change coupling (co-change)** | Files that change together in version history | Reveals hidden coupling not visible in code |
| **Connascence audit** | Type, degree, and locality of coupling | Prioritizes refactoring targets |

Metrics are signals. A high value calls for inspection, not automatic refactoring.

#### 6.2 Detecting Cycles

Cyclic dependencies make modules impossible to understand, build, or test separately. A simple check finds them.

**Example**

```python
def find_cycle(graph):
    WHITE, GRAY, BLACK = 0, 1, 2
    color = {n: WHITE for n in graph}
    stack = []

    def dfs(n):
        color[n] = GRAY
        stack.append(n)
        for m in graph.get(n, ()):
            if m not in color:
                color[m] = WHITE
            if color[m] == GRAY:
                return stack[stack.index(m):] + [m]
            if color[m] == WHITE:
                cycle = dfs(m)
                if cycle:
                    return cycle
        stack.pop()
        color[n] = BLACK
        return None

    for node in list(graph):
        if color[node] == WHITE:
            cycle = dfs(node)
            if cycle:
                return cycle
    return None


deps = {
    "planning": ["control"],
    "control": ["perception"],
    "perception": ["planning"],   # cycle
}
print(find_cycle(deps))
```

**Output**

```text
['planning', 'control', 'perception', 'planning']
```

Cycles are typically broken by introducing an interface owned by one side (dependency inversion) or by extracting the shared concept into a lower-level module.

#### 6.3 Change Coupling from Version History

Modules that repeatedly change in the same commits are coupled in practice regardless of what the dependency graph says.

**Example**

```python
from collections import Counter
from itertools import combinations


def co_change(commits):
    """commits: list of sets of changed module names"""
    pairs = Counter()
    for files in commits:
        for a, b in combinations(sorted(files), 2):
            pairs[(a, b)] += 1
    return pairs.most_common()


history = [
    {"planner", "robot_model"},
    {"planner", "robot_model", "ui"},
    {"driver"},
    {"planner", "robot_model"},
    {"ui"},
]
print(co_change(history)[:2])
```

**Output**

```text
[(('planner', 'robot_model'), 3), (('planner', 'ui'), 1)]
```

The strong `planner` and `robot_model` co-change may be legitimate (closely related concepts) or may indicate a missing abstraction; it warrants review.

#### 6.4 Automated Enforcement

- **Build-system visibility**: CMake target dependencies, Bazel visibility, Gradle module rules, package-private access.
- **Architecture tests**: fail CI on forbidden imports or cycles.
- **Dependency graph tooling**: generate and review module graphs regularly.
- **Fitness functions**: automated checks (for example, "no module depends on `ui`", "core imports no middleware packages").

**Example: A layering and isolation check**

```python
FORBIDDEN = {
    ("core", "middleware"),
    ("core", "ui"),
    ("drivers", "planning"),
}


def check(edges):
    return [e for e in edges if e in FORBIDDEN]


edges = [("planning", "core"), ("core", "middleware"), ("ui", "core")]
print(check(edges))
```

**Output**

```text
[('core', 'middleware')]
```

---

### Part 7: Refactoring Toward Better Modularity

#### 7.1 Common Smells and Remedies

| Smell | Indicates | Remedy |
| --- | --- | --- |
| **God class / god module** | Low cohesion | Extract classes by responsibility |
| **Shotgun surgery** | One change touches many modules (high coupling) | Consolidate related behavior; introduce abstraction |
| **Divergent change** | One module changes for many unrelated reasons (low cohesion) | Split by reason to change |
| **Feature envy** | A method uses another module's data more than its own | Move the method |
| **Inappropriate intimacy** | Modules access each other's internals | Encapsulate; introduce interface |
| **Message chains** | `a.b().c().d()` | Hide delegation; apply Law of Demeter |
| **Middle man** | Module only delegates | Remove pass-through |
| **Global mutable state** | Common coupling | Inject explicit dependencies |
| **Cyclic dependency** | Tangled structure | Dependency inversion; extract shared lower module |
| **Primitive obsession** | Unit and meaning coupling | Introduce value types with units |
| **Utility dumping ground** | Coincidental cohesion | Distribute functions to owning modules |

#### 7.2 Refactoring Walkthrough

**Before: mixed responsibilities and hidden global coupling**

```python
GLOBAL_LIMIT = 1.0   # meters per second, undocumented unit


class Robot:
    def run(self):
        scan = self._read_serial_lidar()
        obstacle = min(scan)
        speed = 0.0 if obstacle < 0.5 else GLOBAL_LIMIT
        self._write_motor_bytes(speed)
        self._upload_to_cloud({"speed": speed})

    def _read_serial_lidar(self): return [2.0, 1.0, 0.4]
    def _write_motor_bytes(self, speed): print("motor <-", speed)
    def _upload_to_cloud(self, data): print("cloud <-", data)
```

**After: cohesive modules with explicit dependencies**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import List


@dataclass(frozen=True)
class SpeedPolicy:
    max_speed_mps: float
    stop_distance_m: float

    def decide(self, ranges_m: List[float]) -> float:
        return 0.0 if min(ranges_m) < self.stop_distance_m else self.max_speed_mps


class RangeSource(ABC):
    @abstractmethod
    def ranges_m(self) -> List[float]: ...

class MotorSink(ABC):
    @abstractmethod
    def set_speed(self, mps: float) -> None: ...

class Telemetry(ABC):
    @abstractmethod
    def report(self, data: dict) -> None: ...


class SpeedController:
    def __init__(self, source: RangeSource, motor: MotorSink,
                 telemetry: Telemetry, policy: SpeedPolicy):
        self._source, self._motor = source, motor
        self._telemetry, self._policy = telemetry, policy

    def step(self):
        speed = self._policy.decide(self._source.ranges_m())
        self._motor.set_speed(speed)
        self._telemetry.report({"speed_mps": speed})


class FakeSource(RangeSource):
    def ranges_m(self): return [2.0, 1.0, 0.4]

class FakeMotor(MotorSink):
    def set_speed(self, mps): print("motor <-", mps)

class FakeTelemetry(Telemetry):
    def report(self, data): print("cloud <-", data)


SpeedController(FakeSource(), FakeMotor(), FakeTelemetry(),
                SpeedPolicy(max_speed_mps=1.0, stop_distance_m=0.5)).step()
```

**Output**

```text
motor <- 0.0
cloud <- {'speed_mps': 0.0}
```

The decision logic (`SpeedPolicy`) is now a pure, easily tested, functionally cohesive unit; hardware, telemetry, and orchestration are separated behind interfaces; units appear in names; and the global constant is replaced by explicit configuration.

---

### Part 8: Modularity Across Architectural Scales

| Scale | Modularity Mechanism | Coupling Concerns | Cohesion Concerns |
| --- | --- | --- | --- |
| **Code** | Functions, classes, visibility | Parameters, globals, inheritance | Single-purpose functions and classes |
| **Package / library** | Namespaces, build targets | Dependency cycles, header exposure | Group by change and reuse |
| **Component / node** | Interfaces, ports, topics | Message schemas, timing, QoS | One capability per node |
| **Process** | OS isolation, IPC | Shared memory, startup order | Process per fault or timing domain |
| **Service** | API contracts | Network calls, shared databases, versioning | Bounded contexts |
| **System** | Subsystems, hardware allocation | Physical wiring, buses, safety interlocks | Functional subsystems (perception, motion, safety) |

Coupling that is cheap at one scale can be expensive at another: a direct function call is trivial in-process but a synchronous network call across services adds latency and failure modes. Conversely, cohesion boundaries should generally align across scales (a bounded context should map to a coherent set of packages and a coherent team).

---

### Part 9: Common Pitfalls and Antipatterns

- **Cosmetic modularity**: splitting code into many files or packages without hiding any decision, leaving the same coupling in place.
- **Modules by technical layer only**: "controllers", "services", "repositories" folders that mix all business concerns.
- **God module**: one component that everyone depends on and that does everything.
- **Utility dumping ground**: `common`, `utils`, `helpers` modules with coincidental cohesion.
- **Over-abstraction**: interfaces for everything, including things with one stable implementation and no test benefit.
- **Hidden coupling through globals, singletons, and shared files** that do not appear in interfaces.
- **Semantic coupling ignored**: mismatched units, frames, and conventions between modules.
- **Leaky abstractions**: implementation details (vendor error codes, middleware types) appearing in interfaces.
- **Cyclic dependencies** between packages or components.
- **Distributed monolith**: separate processes or services that cannot be changed or deployed independently.
- **Ignoring runtime cost** of decoupling on high-rate real-time paths.
- **Metric worship**: optimizing numbers rather than actual changeability.
- **Copy-paste coupling**: duplicated code that must be changed in several places consistently.
- **Temporal coupling left implicit**: required call orders that are undocumented and unenforced.

---

### Part 10: Design Checklist

- [ ] Each module has a one-sentence purpose without the word "and".
- [ ] Module boundaries hide design decisions likely to change (hardware, protocol, algorithm, storage).
- [ ] Interfaces are small, explicit, documented, and free of implementation details.
- [ ] Dependencies are explicit (constructor or configuration), not global or hidden.
- [ ] Dependencies point toward stable, abstract modules; there are no dependency cycles.
- [ ] Data crossing boundaries uses named, typed, immutable structures with explicit units and frames.
- [ ] Control flags and shared mutable state across modules are avoided or justified.
- [ ] Middleware, vendor SDK, and platform types are confined to adapters.
- [ ] Temporal coupling (call order, startup order, timing) is documented and enforced by lifecycle or types.
- [ ] Real-time and safety-relevant modules are small, cohesive, and have narrow, bounded interfaces.
- [ ] Each module can be tested in isolation with fakes for its dependencies.
- [ ] Boundaries are enforced automatically in CI (visibility rules, architecture tests, cycle detection).
- [ ] Coupling and cohesion metrics and co-change data are reviewed periodically and interpreted with judgment.
- [ ] Abstractions are introduced for real volatility or testing needs, not by reflex.
- [ ] Performance-sensitive paths have been measured on target hardware before and after adding indirection.

---

### Conclusion

Modularity, coupling, and cohesion together describe the internal quality of a software structure. Modularity supplies the mechanism: units with hidden implementations and stable interfaces, ideally drawn around design decisions likely to change. Cohesion asks whether each unit is focused on one well-defined purpose; coupling asks how much units must know about, and change with, one another. The best designs favor functional cohesion, data or message coupling, explicit dependencies, and weak forms of connascence kept local, while pushing volatile details (hardware, middleware, vendors, algorithms) behind adapters and interfaces. In robotics and automation these principles pay off in swappable hardware, simulation and replay-based testing, isolated and verifiable safety logic, and independent evolution of perception, planning, control, and fleet software. Because abstraction has costs, especially on real-time paths, and because metrics are only proxies, good practice combines these principles with measurement, automated boundary enforcement, and continual refactoring guided by how the system actually changes.

**Related Topics**

- Information hiding and Parnas' modular decomposition criteria
- SOLID principles (SRP, OCP, LSP, ISP, DIP)
- Connascence and coupling taxonomies
- Package principles: REP, CCP, CRP, ADP, SDP, SAP
- Dependency injection and inversion of control
- Layered, hexagonal, and component-based architectures
- Architecture fitness functions and conformance checking
- Domain-Driven Design: bounded contexts and context mapping
- Refactoring catalogs and code smell detection
- Real-time design patterns: static dispatch, lock-free queues, bounded interfaces
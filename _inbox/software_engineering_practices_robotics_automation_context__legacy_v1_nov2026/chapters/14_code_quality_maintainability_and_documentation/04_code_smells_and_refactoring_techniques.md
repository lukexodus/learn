## Code Smells and Refactoring Techniques


### Overview

A **code smell** is a surface-level symptom in source code that hints at a deeper design problem. Smells are not bugs: the code may work correctly, but its structure makes it harder to understand, test, and change. **Refactoring** is the disciplined practice of restructuring existing code to improve its internal design without changing its observable behavior.

In robotics and automation, refactoring carries extra weight. Code is coupled to physical hardware, timing constraints, coordinate frames, and units. Codebases often grow from quick lab prototypes into long-lived production systems, and untested "just make it move" scripts accumulate smells quickly. Careful refactoring, backed by tests and simulation, keeps that growth manageable.

**Key Points**

- Smells are heuristics that prompt investigation, not automatic verdicts; context decides whether a smell is worth fixing.
- Refactoring changes structure, not behavior. If behavior changes, it is a feature change or bug fix and should be a separate commit.
- Safe refactoring depends on a safety net: automated tests, simulation runs, static type checking, and version control.
- Refactoring is continuous and incremental, not a one-time cleanup project.

---

### The Refactoring Cycle

```mermaid
flowchart TD
    A[Notice smell] --> B[Confirm behavior is covered by tests]
    B -->|gaps| C[Add characterization tests]
    C --> B
    B -->|covered| D[Apply one small refactoring]
    D --> E[Run tests, linters, type checker]
    E -->|fail| F[Revert or fix]
    F --> D
    E -->|pass| G[Commit]
    G --> H{More smells?}
    H -->|yes| A
    H -->|no| I[Done]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 170" width="720" height="170" font-family="sans-serif" font-size="13">
<text x="360" y="20" text-anchor="middle" font-weight="bold">Behavior Preserved, Structure Improved (svg_diagram)</text>
<rect x="20" y="55" width="200" height="70" rx="8" fill="#fdecea" stroke="#c0392b" />
<text x="120" y="85" text-anchor="middle">Smelly code</text>
<text x="120" y="105" text-anchor="middle">same behavior</text>
<rect x="270" y="55" width="180" height="70" rx="8" fill="#fff4e0" stroke="#c98a1b" />
<text x="360" y="85" text-anchor="middle">Small refactoring</text>
<text x="360" y="105" text-anchor="middle">+ tests pass</text>
<rect x="500" y="55" width="200" height="70" rx="8" fill="#e6f4ea" stroke="#3b8a4e" />
<text x="600" y="85" text-anchor="middle">Cleaner code</text>
<text x="600" y="105" text-anchor="middle">same behavior</text>
<line x1="220" y1="90" x2="268" y2="90" stroke="#444" stroke-width="2" marker-end="url(#a4)" />
<line x1="450" y1="90" x2="498" y2="90" stroke="#444" stroke-width="2" marker-end="url(#a4)" />
</svg>

---

### Prerequisites for Safe Refactoring

1. **Version control**: commit before starting, and commit after each verified step, so any step can be reverted.
2. **Tests**: unit tests for logic, integration tests for interfaces, and simulation or hardware-in-the-loop (HIL) tests where behavior depends on dynamics.
3. **Static analysis**: type checkers and linters catch many mechanical mistakes introduced during restructuring.
4. **Small steps**: each step should be reversible and independently verifiable.

### Characterization Tests

When legacy code has no tests, write *characterization tests* that record what the code currently does, including its quirks, before changing it. They pin behavior so refactoring can proceed with confidence.

**Example**

```python
import pytest
from legacy_controller import compute_command

@pytest.mark.parametrize(
    "error, expected",
    [
        (0.0, 0.0),
        (0.5, 0.25),
        (2.0, 1.0),    # saturates at the legacy limit
        (-2.0, -1.0),
    ],
)
def test_compute_command_current_behavior(error, expected):
    assert compute_command(error) == pytest.approx(expected)
```

The expected values are captured from observed behavior, not from a specification. If a value looks wrong, investigate it separately from the refactoring.

---

### Catalog of Code Smells

Smells are commonly grouped into families. The taxonomy below follows widely used classifications; names and boundaries vary slightly between sources.

| Family | Smells | Core problem |
| --- | --- | --- |
| **Bloaters** | Long Method, Large Class, Long Parameter List, Primitive Obsession, Data Clumps | Units grown too large to grasp |
| **Object-Orientation Abusers** | Switch Statements on type, Temporary Field, Refused Bequest, Alternative Classes with Different Interfaces | Misuse of OO or missing polymorphism |
| **Change Preventers** | Divergent Change, Shotgun Surgery, Parallel Inheritance Hierarchies | One change forces many edits |
| **Dispensables** | Duplicate Code, Dead Code, Speculative Generality, Lazy Class, Excessive Comments | Code that should not exist |
| **Couplers** | Feature Envy, Inappropriate Intimacy, Message Chains, Middle Man | Excessive or misplaced coupling |

---

### Bloaters

### Long Method

A function that does too many things at multiple levels of abstraction.

**Refactoring**: Extract Function, Replace Temp with Query, Decompose Conditional.

**Before**

```python
def run_pick_cycle(robot, camera, target_label):
    frame = camera.capture()
    detections = []
    for box in camera.detect(frame):
        if box.score > 0.6 and box.label == target_label:
            detections.append(box)
    if not detections:
        print("nothing found")
        return False
    best = detections[0]
    for d in detections:
        if d.score > best.score:
            best = d
    x = (best.x_px - 320) * 0.001
    y = (best.y_px - 240) * 0.001
    robot.move(x, y, 0.2)
    robot.close_gripper()
    robot.move(0.0, 0.3, 0.2)
    robot.open_gripper()
    return True
```

**After**

```python
CONFIDENCE_THRESHOLD = 0.6
IMAGE_CENTER_PX = (320, 240)
METERS_PER_PIXEL = 0.001


def find_best_detection(camera, target_label):
    frame = camera.capture()
    candidates = [
        box for box in camera.detect(frame)
        if box.score > CONFIDENCE_THRESHOLD and box.label == target_label
    ]
    return max(candidates, key=lambda box: box.score, default=None)


def pixel_to_table_offset_m(x_px, y_px):
    return (
        (x_px - IMAGE_CENTER_PX[0]) * METERS_PER_PIXEL,
        (y_px - IMAGE_CENTER_PX[1]) * METERS_PER_PIXEL,
    )


def pick_and_place(robot, x_m, y_m):
    robot.move(x_m, y_m, 0.2)
    robot.close_gripper()
    robot.move(0.0, 0.3, 0.2)
    robot.open_gripper()


def run_pick_cycle(robot, camera, target_label) -> bool:
    detection = find_best_detection(camera, target_label)
    if detection is None:
        LOG.info("No %s detected", target_label)
        return False
    x_m, y_m = pixel_to_table_offset_m(detection.x_px, detection.y_px)
    pick_and_place(robot, x_m, y_m)
    return True
```

The refactored `run_pick_cycle` reads as a summary of the process, and each helper can be tested in isolation (the pixel conversion needs no camera or robot).

### Large Class ("God Object")

A class with many responsibilities, often accumulating hardware I/O, planning, logging, and UI logic.

**Refactoring**: Extract Class, Extract Interface.

```python
# Before: one class does everything
class RobotArm:
    def connect_serial(self): ...
    def send_raw(self, data): ...
    def compute_inverse_kinematics(self, pose): ...
    def plan_trajectory(self, waypoints): ...
    def log_telemetry(self): ...
    def draw_gui(self): ...

# After: responsibilities separated
class SerialLink:            # transport
    def connect(self): ...
    def send(self, data): ...

class Kinematics:            # math
    def inverse(self, pose): ...

class TrajectoryPlanner:     # planning
    def plan(self, waypoints): ...

class TelemetryLogger:       # observability
    def record(self, sample): ...

class RobotArm:              # coordinates collaborators
    def __init__(self, link, kinematics, planner, logger): ...
```

### Long Parameter List and Data Clumps

Groups of values that travel together signal a missing concept.

**Refactoring**: Introduce Parameter Object, Preserve Whole Object.

```python
# Before
def move(x, y, z, roll, pitch, yaw, speed, accel, frame): ...

# After
from dataclasses import dataclass

@dataclass(frozen=True)
class Pose:
    x_m: float
    y_m: float
    z_m: float
    roll_rad: float
    pitch_rad: float
    yaw_rad: float
    frame: str = "base_link"

@dataclass(frozen=True)
class MotionLimits:
    max_speed_mps: float
    max_accel_mps2: float

def move(target: Pose, limits: MotionLimits) -> None: ...
```

### Primitive Obsession

Raw floats, ints, and strings standing in for domain concepts (angles, distances, states, frames).

**Refactoring**: Replace Primitive with Value Object, Replace Type Code with Enum.

```python
from enum import Enum
from typing import NewType

Radians = NewType("Radians", float)
Meters = NewType("Meters", float)

class GripperState(Enum):
    OPEN = "open"
    CLOSED = "closed"
    FAULT = "fault"
```

`NewType` has no runtime cost and no runtime enforcement; benefits appear when a static type checker is used. For real dimensional analysis, libraries such as `pint` can be considered.

---

### Object-Orientation Abusers

### Switch Statements on Type Codes

Repeated `if/elif` chains keyed on a type code cause Shotgun Surgery when a new type is added.

**Refactoring**: Replace Conditional with Polymorphism, or with a dispatch table.

```python
# Before
def read_sensor(kind, raw):
    if kind == "lidar":
        return raw / 1000.0
    elif kind == "ultrasonic":
        return raw * 0.0343 / 2
    elif kind == "infrared":
        return 1.0 / (raw * 0.0001)
    raise ValueError(kind)

# After: strategy classes
from abc import ABC, abstractmethod

class RangeSensor(ABC):
    @abstractmethod
    def to_meters(self, raw: float) -> float: ...

class Lidar(RangeSensor):
    def to_meters(self, raw): return raw / 1000.0

class Ultrasonic(RangeSensor):
    def to_meters(self, raw): return raw * 0.0343 / 2

class Infrared(RangeSensor):
    def to_meters(self, raw): return 1.0 / (raw * 0.0001)
```

The conversion formulas above are illustrative placeholders, not calibrated sensor models. A dispatch dictionary mapping names to functions is a lighter alternative when classes would be overkill. Polymorphism is best when each variant carries multiple behaviors or state.

### Temporary Field

Instance attributes set only in certain paths, leaving `None` values that readers must reason about.

**Refactoring**: Extract Class, or pass values as local variables/parameters.

### Refused Bequest

A subclass inherits methods it does not want or cannot support (for example, a `SimulatedArm` inheriting `flash_firmware()` from `HardwareArm`).

**Refactoring**: Replace Inheritance with Delegation (composition), Extract Superclass with only shared behavior.

---

### Change Preventers

### Divergent Change

One class changes for several unrelated reasons (for example, a `Robot` class edited whenever the protocol, kinematics, or logging format changes).

**Refactoring**: Extract Class along axes of change (single-responsibility split).

### Shotgun Surgery

One conceptual change requires small edits across many files (for example, changing the encoder resolution touches five modules).

**Refactoring**: Move Method/Field to consolidate the knowledge; introduce a single source of truth.

```python
# Before: the constant 4096 is scattered
ticks_to_rad = lambda t: t * 2 * 3.14159 / 4096       # module A
revolutions = ticks / 4096                              # module B

# After: one authoritative definition
# encoder.py
import math
ENCODER_TICKS_PER_REV = 4096

def ticks_to_radians(ticks: int) -> float:
    return ticks * 2 * math.pi / ENCODER_TICKS_PER_REV

def ticks_to_revolutions(ticks: int) -> float:
    return ticks / ENCODER_TICKS_PER_REV
```

---

### Dispensables

### Duplicate Code

Identical or near-identical logic in multiple places.

**Refactoring**: Extract Function, Pull Up Method, Form Template Method.

**Key Points**

- Duplication of *knowledge* is the real target. Two blocks that look alike but change for different reasons can be left separate; merging them can create harmful coupling. [Inference] Many teams wait for roughly three occurrences before abstracting (the "rule of three"), but that threshold is a heuristic, not a standard.
- A wrong abstraction is often more costly than duplication, so prefer duplication until the shared shape is clear.

### Dead Code

Unused functions, unreachable branches, obsolete flags, and commented-out blocks.

**Refactoring**: Delete it. Version control preserves history. Tools such as `vulture` (Python) can identify candidates, but dynamic features (reflection, plugin loading, ROS launch files referencing names as strings) can produce false positives, so verify before deleting.

### Speculative Generality

Hooks, abstract classes, and parameters built "just in case" (YAGNI violations).

**Refactoring**: Collapse Hierarchy, Inline Class, Remove Parameter.

### Excessive or Misleading Comments

Comments that compensate for unclear code.

**Refactoring**: Rename, Extract Function with an expressive name, and keep comments that explain *why*.

```python
# Smell: comment compensates for a vague name
# check if the arm can move
if s == 2 and f == 0:
    ...

# Refactored
if arm.state is ArmState.READY and not arm.has_fault:
    ...
```

---

### Couplers

### Feature Envy

A method uses another object's data more than its own.

**Refactoring**: Move Method.

```python
# Before: envy of the Battery's internals
class Dashboard:
    def battery_percent(self, battery):
        return (battery.voltage_v - battery.min_v) / (battery.max_v - battery.min_v) * 100

# After
class Battery:
    def percent_remaining(self) -> float:
        return (self.voltage_v - self.min_v) / (self.max_v - self.min_v) * 100
```

Linear voltage-to-percentage mapping is a simplification; real battery chemistry is nonlinear, and this example only demonstrates the structural change.

### Message Chains (Law of Demeter Violations)

`robot.arm.controller.driver.port.write(...)` couples the caller to internal structure.

**Refactoring**: Hide Delegate, provide a method on the immediate collaborator (`robot.home()`).

### Inappropriate Intimacy

Two classes reach into each other's private state.

**Refactoring**: Move Method/Field, Extract Class, replace bidirectional links with a one-way dependency.

### Middle Man

A class that only forwards calls.

**Refactoring**: Remove Middle Man, Inline Method. (This is the counterbalance to Hide Delegate; apply whichever produces the simpler design.)

---

### Smells Specific to Robotics and Automation Code

| Smell | Symptom | Suggested direction |
| --- | --- | --- |
| **Unit ambiguity** | `speed`, `angle`, `timeout` with no unit | Encode units in names or types; centralize conversions |
| **Hidden frame assumptions** | Poses passed without frame information | Carry frame in a `Pose`-like type; validate at boundaries |
| **Magic tuning constants** | Gains, thresholds, and offsets inline | Move to named constants or configuration with documented provenance |
| **Blocking I/O in control loops** | `sleep()` or serial reads inside timing-critical code | Separate I/O from control; use timeouts, threads, or async |
| **Sentinel returns** | `-1` or `0` returned on sensor failure | Raise specific exceptions or return explicit result types |
| **Global mutable state** | Module-level robot handles and flags | Dependency injection; pass collaborators explicitly |
| **Hardware in business logic** | Planner imports `serial` directly | Introduce an interface (port/adapter) so logic runs against a simulator |
| **Untestable timing** | Calls to `time.time()` scattered through logic | Inject a clock abstraction |
| **Stringly-typed state machines** | `state == "RUNING"` typos | Enum-based states, exhaustive checks |
| **Safety logic mixed with convenience logic** | Limit checks interleaved with UI code | Isolate safety limits in a dedicated, heavily tested module |

### Example: Isolating Hardware Behind an Interface

```python
from typing import Protocol

class MotorPort(Protocol):
    def set_velocity(self, rad_per_s: float) -> None: ...
    def read_position(self) -> float: ...

class SerialMotor:
    def __init__(self, ser): self._ser = ser
    def set_velocity(self, rad_per_s: float) -> None:
        self._ser.write(f"V {rad_per_s:.3f}\n".encode("ascii"))
    def read_position(self) -> float:
        self._ser.write(b"P?\n")
        return float(self._ser.readline())

class FakeMotor:
    def __init__(self): self.position = 0.0; self.last_velocity = 0.0
    def set_velocity(self, rad_per_s: float) -> None:
        self.last_velocity = rad_per_s
    def read_position(self) -> float:
        return self.position

def hold_position(motor: MotorPort, target_rad: float, kp: float) -> None:
    error = target_rad - motor.read_position()
    motor.set_velocity(kp * error)
```

`hold_position` now runs under `pytest` against `FakeMotor` with no hardware present. This "seam" is one of the most valuable refactorings in robotics code.

### Example: Injecting a Clock

```python
import time
from typing import Callable

def wait_until_settled(read_error: Callable[[], float],
                       tolerance: float,
                       timeout_s: float,
                       clock: Callable[[], float] = time.monotonic,
                       sleep: Callable[[float], None] = time.sleep) -> bool:
    deadline = clock() + timeout_s
    while clock() < deadline:
        if abs(read_error()) <= tolerance:
            return True
        sleep(0.01)
    return False
```

Tests can pass a fake clock and a no-op `sleep`, making timeout behavior deterministic and instant.

---

### Catalog of Refactoring Techniques

| Technique | Use when | Effect |
| --- | --- | --- |
| **Extract Function** | A code fragment has a nameable purpose | Shorter, clearer functions |
| **Inline Function** | A function body is as clear as its name | Removes needless indirection |
| **Extract Variable** | A complex expression is hard to read | Names an intermediate concept |
| **Rename** | A name misleads or hides intent | Improves communication |
| **Introduce Parameter Object** | Parameters travel together | Reduces list length; names the concept |
| **Replace Magic Number with Constant** | A literal has domain meaning | Searchable, documented value |
| **Replace Conditional with Polymorphism** | Type-code switches repeat | Localizes variant behavior |
| **Decompose Conditional** | A condition or branch is complex | Named predicates and helpers |
| **Replace Nested Conditional with Guard Clauses** | Deep nesting hides the main path | Flat, readable flow |
| **Extract Class** | A class has multiple responsibilities | Single responsibility |
| **Move Method / Field** | Feature envy or misplaced data | Cohesion improves |
| **Hide Delegate** | Message chains expose structure | Looser coupling |
| **Replace Inheritance with Delegation** | Subclass refuses parent behavior | Composition over inheritance |
| **Encapsulate Field/Collection** | Callers mutate internals directly | Controlled access |
| **Replace Error Code with Exception** | Sentinel returns are ignored | Failures cannot be silently missed |
| **Introduce Null Object / Optional** | Repeated `None` checks | Simplified callers |
| **Separate Query from Modifier** | A function both reads and changes state | Predictable behavior |
| **Introduce Seam / Dependency Injection** | Code is untestable due to hardware or time | Enables fakes and simulation |
| **Split Phase** | One routine mixes parsing and acting | Distinct stages |
| **Replace Loop with Pipeline** | Loops build collections imperatively | Declarative comprehension |

### Example: Decompose Conditional and Guard Clauses

```python
# Before
def can_start(robot, mode, battery_pct):
    if robot.connected and not robot.fault and (mode == "auto" or mode == "manual") and battery_pct > 20:
        if robot.homed:
            return True
        else:
            return False
    else:
        return False

# After
MIN_BATTERY_PERCENT = 20
STARTABLE_MODES = {"auto", "manual"}

def can_start(robot, mode: str, battery_pct: float) -> bool:
    if not robot.connected or robot.fault:
        return False
    if mode not in STARTABLE_MODES:
        return False
    if battery_pct <= MIN_BATTERY_PERCENT:
        return False
    return robot.homed
```

### Example: Replace Error Code with Exception

```python
# Before: caller can ignore -1
def read_temperature_c(sensor):
    raw = sensor.read()
    if raw is None:
        return -1
    return raw * 0.1

# After: failure is explicit and cannot be mistaken for a reading
class SensorReadError(RuntimeError):
    """Raised when a sensor returns no data."""

def read_temperature_c(sensor) -> float:
    raw = sensor.read()
    if raw is None:
        raise SensorReadError("Temperature sensor returned no data")
    return raw * 0.1
```

---

### Refactoring in Practice: Worked Example

**Starting point**: a monolithic conveyor-sorting script.

```python
def main():
    import serial, time
    s = serial.Serial("/dev/ttyUSB0", 9600, timeout=1)
    count = 0
    while True:
        s.write(b"R\n")
        v = s.readline().decode().strip()
        if v == "":
            continue
        v = int(v)
        if v > 500:
            s.write(b"S1\n")
            count += 1
            print("sorted", count)
        else:
            s.write(b"S0\n")
        time.sleep(0.05)
```

**Smells identified**: hardcoded port and baud rate (magic values), cryptic names, no separation between I/O and decision logic, infinite loop with no shutdown path, a silent `continue` on empty reads, unhandled `int()` conversion errors, untestable without hardware.

**Refactoring steps** (each committed separately, tests run between steps):

1. Add a characterization test around the decision rule by extracting it first.
2. Extract Function: `should_divert(reading)`.
3. Replace Magic Number with Constant: `DIVERT_THRESHOLD`.
4. Introduce Seam: a `ConveyorPort` protocol with `read_sensor()` and `set_diverter(on)`.
5. Extract Class: `SortingController` that owns the decision logic.
6. Replace Error Code / silent `continue` with explicit handling and logging.
7. Add a stop condition for graceful shutdown.

**Result**

```python
from __future__ import annotations

import logging
import time
from dataclasses import dataclass, field
from typing import Callable, Protocol

LOG = logging.getLogger(__name__)

DIVERT_THRESHOLD = 500
POLL_PERIOD_S = 0.05


class ConveyorPort(Protocol):
    def read_sensor(self) -> int | None: ...
    def set_diverter(self, engaged: bool) -> None: ...


def should_divert(reading: int) -> bool:
    return reading > DIVERT_THRESHOLD


@dataclass
class SortingController:
    port: ConveyorPort
    diverted_count: int = field(default=0, init=False)

    def step(self) -> None:
        reading = self.port.read_sensor()
        if reading is None:
            LOG.warning("No sensor reading; skipping cycle")
            return
        divert = should_divert(reading)
        self.port.set_diverter(divert)
        if divert:
            self.diverted_count += 1
            LOG.info("Diverted item #%d", self.diverted_count)

    def run(self, should_stop: Callable[[], bool],
            sleep: Callable[[float], None] = time.sleep) -> None:
        try:
            while not should_stop():
                self.step()
                sleep(POLL_PERIOD_S)
        finally:
            self.port.set_diverter(False)  # safe state on exit
```

**Test**

```python
class FakePort:
    def __init__(self, readings):
        self._readings = iter(readings)
        self.diverter_history = []
    def read_sensor(self):
        return next(self._readings)
    def set_diverter(self, engaged):
        self.diverter_history.append(engaged)


def test_diverts_above_threshold_and_resets_on_exit():
    port = FakePort([100, 900, None, 501])
    controller = SortingController(port)
    calls = iter([False, False, False, False, True])
    controller.run(should_stop=lambda: next(calls), sleep=lambda _: None)

    assert controller.diverted_count == 2
    assert port.diverter_history[-1] is False   # safe state after shutdown
```

**Conclusion of the example**: Behavior is preserved for the sorting rule, while hardware access, decision logic, timing, and shutdown safety are now separable and testable. Note that the safe-state-on-exit behavior is *new*; in a strict refactoring it would be introduced as a separate behavior-changing commit and reviewed against the hardware's safety requirements.

---

### Detecting Smells with Tooling

| Tool | Ecosystem | Detects |
| --- | --- | --- |
| `ruff`, `pylint`, `flake8` | Python | Unused code, complexity, style, bug patterns |
| `radon` | Python | Cyclomatic complexity, maintainability index |
| `vulture` | Python | Potentially dead code |
| `mypy`, `pyright` | Python | Type inconsistencies exposed during refactoring |
| `clang-tidy`, `cppcheck` | C/C++ | Bug-prone patterns, modernization opportunities |
| SonarQube and similar platforms | Multi-language | Smells, duplication, technical-debt estimates |
| `git log` / churn analysis | Any | Files that change most often (hotspots) |

Cyclomatic complexity for a control-flow graph with $E$ edges, $N$ nodes, and $P$ connected components is:

$$M = E - N + 2P$$

Complexity thresholds are team conventions rather than universal limits. [Unverified] Commonly cited guidance treats values above roughly 10 per function as a prompt to consider simplification, but the appropriate value depends on context.

**Hotspot analysis** combines complexity with change frequency: code that is both complex and frequently modified is the best refactoring investment.

```bash
# Files changed most often in the last year (a simple churn proxy)
git log --since="1 year ago" --name-only --pretty=format: -- '*.py' \
| sort | uniq -c | sort -rn | head -20
```

---

### Strategies for Large-Scale Refactoring

- **Boy Scout Rule**: leave code a little cleaner than you found it; make small improvements while working nearby.
- **Preparatory refactoring**: restructure to make an upcoming feature easy, then add the feature.
- **Branch by Abstraction**: introduce an interface, migrate callers gradually, then remove the old implementation, keeping the system releasable throughout.
- **Strangler Fig pattern**: build new functionality alongside the legacy system and route traffic incrementally until the old code can be retired.
- **Parallel run / shadow mode**: run the new implementation next to the old one (in simulation or on recorded data) and compare outputs before switching.
- **Feature flags**: switch between old and new paths at runtime for controlled rollout. Remove the flag and dead path once the migration is complete.

```mermaid
flowchart LR
    A[Callers] --> B[New interface]
    B --> C[Legacy implementation]
    B -.-> D[New implementation]
    A2[Migrate callers gradually] --> B
    D --> E[Compare outputs on recorded data]
    E --> F[Switch default to new]
    F --> G[Delete legacy implementation]
```

### Safety Considerations for Robotics Refactoring

- Validate against **recorded data replay** (for example, rosbag playback) and simulation before touching hardware.
- Keep refactoring commits separate from behavior changes so regressions are easier to bisect.
- Re-verify timing-sensitive code, since extracting functions, adding abstraction layers, or introducing logging can change latency. [Inference] In hard real-time paths, such changes could affect deadlines, so measure rather than assume.
- Do not refactor safety-critical logic (limit checks, emergency-stop handling) without additional review and independent tests, and treat software checks as one layer among hardware safeguards.
- Behavior may vary by platform, interpreter version, and middleware; confirm results in the target environment.

---

### Common Pitfalls

- **Refactoring without tests**: structural edits then become unverified behavior changes.
- **Big-bang rewrites**: attempts to replace everything at once often stall; incremental change is generally lower risk.
- **Over-abstraction**: introducing patterns and layers the code does not need (Speculative Generality).
- **Mixing concerns in one commit**: bundling refactoring, features, and formatting hides regressions.
- **Refactoring for its own sake**: prioritize code that is being changed, is defective, or blocks progress.
- **Ignoring team context**: coordinate with teammates to avoid merge conflicts in heavily edited files.
- **Treating smells as absolutes**: a long function may be acceptable if it is simple, stable, and rarely touched.

---

### Best Practices Checklist

- Establish a safety net (tests, simulation, type checks) before changing structure.
- Refactor in small steps; run tests after each; commit frequently.
- Separate refactoring commits from feature and bug-fix commits.
- Prioritize hotspots: complex code that changes often.
- Name concepts explicitly: units, frames, states, and limits belong in names or types.
- Introduce seams (interfaces, dependency injection, injectable clocks) so hardware-dependent logic can be tested.
- Replace sentinel values and silent failures with explicit errors.
- Delete dead code rather than commenting it out.
- Prefer composition over inheritance where a subclass refuses parent behavior.
- Balance DRY against the cost of premature abstraction.
- Use automated tools to find candidates, and human judgment to decide.
- Record notable design changes in commit messages or architecture decision records.

---

**Conclusion**

Code smells are early warnings, and refactoring is the routine maintenance that keeps a codebase healthy. By recognizing recurring patterns such as bloated functions, tangled responsibilities, primitive obsession, and hardware-coupled logic, and applying small, test-backed transformations, teams can steadily improve design without stopping feature work. In robotics and automation, where code meets the physical world, the payoff includes testability without hardware, clearer units and frames, safer failure handling, and faster iteration, all of which reduce risk and long-term maintenance cost.

**Related Topics**

- Martin Fowler's refactoring catalog and Michael Feathers' techniques for legacy code
- Test-driven development and characterization testing
- Dependency injection and ports-and-adapters (hexagonal) architecture
- SOLID principles in depth
- Design patterns (Strategy, State, Adapter, Observer) for robotics software
- Technical debt measurement and management
- Static analysis and complexity metrics (`radon`, SonarQube)
- Hardware-in-the-loop and simulation-based regression testing
- Rosbag replay for behavior verification
- Feature flags and trunk-based development
- Code review practices for refactoring changes
- Architecture decision records (ADRs)
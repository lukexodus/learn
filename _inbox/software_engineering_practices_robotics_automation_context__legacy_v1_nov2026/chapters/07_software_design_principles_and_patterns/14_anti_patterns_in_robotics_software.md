## Anti Patterns in Robotics Software


### Overview

An **anti-pattern** is a commonly recurring solution to a problem that appears reasonable but produces more harm than good. The term was popularized by Andrew Koenig and expanded in the book *AntiPatterns* (Brown, Malveau, McCormick, Mowbray). A useful anti-pattern description contains four elements: the **symptoms** that reveal it, the **root causes** that produce it, the **consequences** of leaving it in place, and the **refactored solution** that replaces it.

Robotics software is unusually prone to anti-patterns because it sits at the intersection of several disciplines with different cultures: mechanical and electrical engineering, controls, computer vision and machine learning, embedded systems, distributed systems, and web and cloud development. Code is often written by domain experts who are not trained software engineers, prototypes are promoted into production under schedule pressure, and hardware is scarce, so testing is deferred until "the robot is available." The physical world adds consequences that pure software rarely faces: mishandled units can crash a vehicle, a stale sensor value can drive a manipulator into a fixture, and a retry loop can repeat a physical action.

**Key Points**

- Anti-patterns are recognized by *symptoms* and *consequences*, not by code style alone.
- Many robotics anti-patterns are the direct result of ignoring a physical constraint: time, units, frames, sensor uncertainty, actuator limits, or hardware unavailability.
- Each anti-pattern below is paired with a refactoring; the goal is detection and correction, not blame.
- Some practices labeled as anti-patterns are acceptable in throwaway prototypes. The harm arises when prototypes become products without redesign. [Inference]
- Examples use Python 3.10+ for structure and readability. Behavior of specific libraries, middleware, and operating systems varies by version and configuration.
- Software mitigations described here do not replace certified safety functions (safety PLCs, hardwired e-stop, safety-rated sensors and drives).

### Taxonomy of Robotics Anti-Patterns

| Category | Anti-Patterns Covered |
| --- | --- |
| Architecture and structure | God Node, Spaghetti Coupling, Hardware-Coupled Logic, Big Ball of Mud, Golden Hammer Middleware, Distributed Monolith |
| Data and units | Primitive Obsession (Unit Blindness), Frame Confusion, Magic Numbers, Stringly-Typed Messages |
| Time and concurrency | Sleep-Based Timing, Wall-Clock Control, Unbounded Blocking, Shared Mutable State, Callback Hell |
| Sensing and state | Trusting Raw Sensor Data, Stale Data Reuse, Global State, Implicit State Machines |
| Error handling and safety | Silent Failure, Software-Only Safety, Retry-Everything, Self-Clearing Faults, Missing Safe State |
| Configuration and deployment | Configuration Sprawl, Hard-Coded Environment, Works-On-My-Robot, Manual Deployment |
| Testing and process | Hardware-Only Testing, Simulation Divergence, Untested Failure Paths, Copy-Paste Reuse, Prototype-to-Production |
| Performance | Premature Optimization, Allocation in the Control Loop, Logging in the Hot Path, Polling Everything |

```mermaid
mindmap
  root((Robotics Anti-Patterns))
    Architecture
      God Node
      Spaghetti Coupling
      Hardware-Coupled Logic
      Distributed Monolith
    Data and Units
      Unit Blindness
      Frame Confusion
      Magic Numbers
    Time and Concurrency
      Sleep-Based Timing
      Wall-Clock Control
      Shared Mutable State
    Sensing and State
      Trusting Raw Data
      Stale Data Reuse
      Implicit State Machines
    Error and Safety
      Silent Failure
      Software-Only Safety
      Self-Clearing Faults
    Configuration
      Configuration Sprawl
      Works On My Robot
    Testing
      Hardware-Only Testing
      Simulation Divergence
```

### Architecture and Structure Anti-Patterns

#### God Node (The Blob)

**Description:** One process, class, or middleware node performs perception, planning, control, logging, and operator interface. It accumulates responsibilities because adding one more feature there is the path of least resistance.

**Symptoms**

- A single file with thousands of lines and dozens of parameters.
- Any change requires retesting the entire robot.
- One slow subsystem (for example, image processing) delays unrelated control code.
- Only one person understands the code.

**Consequences:** poor testability, timing interference between unrelated functions, high change risk, and no ability to reuse components across robots.

**Before**

```python
class RobotBrain:
    def __init__(self):
        self.camera = open_camera()
        self.motors = open_motor_bus()
        self.map = {}
        self.log_file = open("log.txt", "w")

    def loop(self):
        while True:
            frame = self.camera.read()                 # perception
            obstacles = self.detect(frame)
            self.map.update(obstacles)                 # mapping
            path = self.plan(self.map)                 # planning
            self.motors.send(self.follow(path))        # control
            self.log_file.write(f"{path}\n")           # logging
            self.update_dashboard()                    # UI
```

**After: separate responsibilities behind narrow interfaces**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass

@dataclass(frozen=True)
class Obstacles:
    stamp_s: float
    points_m: tuple[tuple[float, float], ...]

@dataclass(frozen=True)
class VelocityCommand:
    linear_m_s: float
    angular_rad_s: float

class Perception(ABC):
    @abstractmethod
    def latest_obstacles(self) -> Obstacles | None: ...

class Planner(ABC):
    @abstractmethod
    def plan(self, obstacles: Obstacles) -> VelocityCommand: ...

class MotionInterface(ABC):
    @abstractmethod
    def command(self, cmd: VelocityCommand) -> None: ...

class Navigator:
    """Coordinates three collaborators; owns no hardware and no algorithms."""
    def __init__(self, perception: Perception, planner: Planner, motion: MotionInterface):
        self._perception, self._planner, self._motion = perception, planner, motion

    def step(self) -> None:
        obstacles = self._perception.latest_obstacles()
        if obstacles is None:
            self._motion.command(VelocityCommand(0.0, 0.0))   # defined behavior without data
            return
        self._motion.command(self._planner.plan(obstacles))
```

Each part can now be tested with fakes, deployed separately, and given its own timing budget.

#### Spaghetti Coupling (Hidden Dependencies Through Topics and Globals)

**Description:** Components communicate through undocumented topic names, global variables, and shared files, so the real dependency graph exists only in developers' heads.

**Symptoms:** renaming a topic silently breaks another node; startup order matters; no diagram of data flow exists.

**Refactoring:** define explicit interface contracts (message types, rates, units, ownership), generate the dependency graph from configuration, and centralize topic names.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Channel:
    name: str
    message_type: str
    rate_hz: float
    producer: str
    consumers: tuple[str, ...]

CHANNELS = (
    Channel("scan", "RangeScan", 20.0, "lidar_driver", ("obstacle_detector",)),
    Channel("obstacles", "Obstacles", 20.0, "obstacle_detector", ("navigator",)),
    Channel("cmd_vel", "VelocityCommand", 50.0, "navigator", ("base_controller",)),
)

def validate(channels: tuple[Channel, ...]) -> list[str]:
    problems = []
    names = [c.name for c in channels]
    if len(names) != len(set(names)):
        problems.append("duplicate channel names")
    produced = {c.name for c in channels}
    for c in channels:
        if not c.consumers:
            problems.append(f"{c.name}: no consumers")
    return problems

print(validate(CHANNELS))
```

**Output**

```plaintext
[]
```

#### Hardware-Coupled Logic

**Description:** Control and decision code calls vendor SDKs, serial ports, or register addresses directly. The code cannot run without the physical device.

**Consequences:** no unit tests, no simulation, vendor lock-in, and duplicated vendor quirks throughout the codebase.

**Refactoring:** introduce a hardware abstraction layer (a port owned by the application, implemented by adapters for real hardware, simulators, and fakes). This applies the Dependency Inversion Principle, which states that high-level policy should depend on abstractions instead of low-level details.

```python
from abc import ABC, abstractmethod

class RangeSensor(ABC):
    @abstractmethod
    def read_m(self) -> float: ...

class VendorLidarAdapter(RangeSensor):
    def __init__(self, sdk):
        self._sdk = sdk
    def read_m(self) -> float:
        raw_mm = self._sdk.get_distance()      # vendor quirk: millimeters
        return raw_mm / 1000.0                 # translated once, here

class SimulatedRange(RangeSensor):
    def __init__(self, value_m: float):
        self._v = value_m
    def read_m(self) -> float:
        return self._v

def should_stop(sensor: RangeSensor, threshold_m: float) -> bool:
    return sensor.read_m() < threshold_m

print(should_stop(SimulatedRange(0.3), 0.5))
```

**Output**

```plaintext
True
```

#### Distributed Monolith

**Description:** Logic is split across many processes or services, but they must be deployed, started, and versioned in lockstep, and they call each other synchronously. The system pays the costs of distribution (latency, partial failure) without gaining independence.

**Symptoms:** a change in one node forces redeployment of five others; one crashed node hangs everything; startup requires a specific order.

**Refactoring:** decide boundaries by change and failure independence, use asynchronous messaging with explicit timeouts, version interfaces, and make each node tolerate absent peers.

#### Golden Hammer Middleware

**Description:** Using one communication mechanism for everything, such as publishing high-rate control commands over the same best-effort general-purpose channel as configuration and logs, or routing hard real-time control through a non-deterministic path.

**Refactoring:** match mechanism to requirement: deterministic cyclic exchange for control, reliable request-response for configuration, best-effort streaming for telemetry, and a bounded exchange between real-time and non-real-time domains.

| Data Type | Requirement | Appropriate Mechanism (Illustrative) |
| --- | --- | --- |
| Servo setpoints | Bounded latency, low jitter | Cyclic fieldbus or real-time shared memory |
| Sensor streams | Latest value matters, loss tolerable | Best-effort pub/sub with small history |
| Configuration and commands | Must arrive, ordering matters | Reliable request-response with acknowledgment |
| Logs and bulk telemetry | Throughput, not latency | Buffered, low-priority transport |

#### Big Ball of Mud and Prototype-to-Production

**Description:** A demonstration codebase, written to show a result before a deadline, is shipped and extended without redesign.

**Refactoring:** treat prototype code as disposable specification; extract the working algorithms into tested modules behind interfaces, and delete the rest. Reserve explicit time for this transition in the schedule.

### Data, Units, and Frames Anti-Patterns

#### Primitive Obsession and Unit Blindness

**Description:** Physical quantities are passed as bare `float` values with units implied by convention or a comment. Degrees and radians, millimeters and meters, and RPM and rad/s are interchanged by mistake. This class of error has caused well-documented mission failures in aerospace, where a units mismatch between software components contributed to the loss of a spacecraft (the Mars Climate Orbiter is a widely cited case).

**Before**

```python
def rotate(joint: int, angle: float) -> None:
    # Is angle in degrees or radians? Unknown to the caller.
    driver.set_angle(joint, angle)

rotate(1, 90)      # caller thinks degrees
```

**After: encode units in types**

```python
from __future__ import annotations
from dataclasses import dataclass
import math

@dataclass(frozen=True)
class Angle:
    _rad: float

    @staticmethod
    def from_rad(v: float) -> "Angle":
        return Angle(v)

    @staticmethod
    def from_deg(v: float) -> "Angle":
        return Angle(math.radians(v))

    @property
    def rad(self) -> float:
        return self._rad

    @property
    def deg(self) -> float:
        return math.degrees(self._rad)

@dataclass(frozen=True)
class Distance:
    _m: float

    @staticmethod
    def from_m(v: float) -> "Distance":
        return Distance(v)

    @staticmethod
    def from_mm(v: float) -> "Distance":
        return Distance(v / 1000.0)

    @property
    def m(self) -> float:
        return self._m

def rotate(joint: int, angle: Angle) -> None:
    driver_set_angle_rad(joint, angle.rad)

def driver_set_angle_rad(joint: int, rad: float) -> None:
    print(f"joint {joint} -> {rad:.4f} rad")

rotate(1, Angle.from_deg(90))
print(Distance.from_mm(250).m)
```

**Output**

```plaintext
joint 1 -> 1.5708 rad
0.25
```

A weaker but still valuable fix is to put the unit in the name (`angle_rad`, `timeout_s`, `speed_m_s`) and to convert at system boundaries once.

#### Frame Confusion

**Description:** Positions and orientations are used without recording which coordinate frame they are expressed in. Adding a point in the camera frame to a point in the base frame yields a plausible-looking but wrong result.

**Symptoms:** the robot reaches the right place only after "fudge offsets" are added; results differ after camera remounting; developers debate sign conventions.

**Refactoring:** attach a frame identifier to every pose, forbid arithmetic across frames unless an explicit transform is applied, and keep a single source of truth for transforms.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Point:
    x: float
    y: float
    frame: str

class FrameError(ValueError): ...

def translate_between(p: Point, target_frame: str, offsets: dict[tuple[str, str], tuple[float, float]]) -> Point:
    """Simplified 2-D translation-only transform for illustration."""
    if p.frame == target_frame:
        return p
    try:
        dx, dy = offsets[(p.frame, target_frame)]
    except KeyError:
        raise FrameError(f"no transform {p.frame} -> {target_frame}") from None
    return Point(p.x + dx, p.y + dy, target_frame)

def distance(a: Point, b: Point) -> float:
    if a.frame != b.frame:
        raise FrameError(f"frame mismatch: {a.frame} vs {b.frame}")
    return ((a.x - b.x) ** 2 + (a.y - b.y) ** 2) ** 0.5

TFS = {("camera", "base"): (0.10, 0.00)}
cam_pt = Point(0.5, 0.2, "camera")
base_pt = translate_between(cam_pt, "base", TFS)
print(base_pt, distance(base_pt, Point(0.0, 0.0, "base")))
try:
    distance(cam_pt, base_pt)
except FrameError as e:
    print("FrameError:", e)
```

**Output**

```plaintext
Point(x=0.6, y=0.2, frame='base') 0.6324555320336759
FrameError: frame mismatch: camera vs base
```

Real systems use full rigid-body transforms (rotation and translation) with time-stamped transform trees; the principle is that the frame is part of the data.

#### Magic Numbers

**Description:** Unexplained literals embedded in code (`if dist < 0.37`, `torque *= 1.18`), often tuned on one robot in one room.

**Refactoring:** give each constant a name, unit, rationale, and source of truth (configuration or calibration record), and validate ranges at load time.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class SafetyMargins:
    """Distances in meters. Values come from the risk assessment, not from tuning sessions."""
    stop_distance_m: float
    slow_distance_m: float

    def __post_init__(self) -> None:
        if not 0.0 < self.stop_distance_m < self.slow_distance_m:
            raise ValueError("require 0 < stop_distance_m < slow_distance_m")

margins = SafetyMargins(stop_distance_m=0.40, slow_distance_m=1.20)
```

#### Stringly-Typed Messages

**Description:** Commands and states are strings or untyped dictionaries (`{"cmd": "mvoe", "x": "1.0"}`). Typos and type changes fail at runtime, often in the field.

**Refactoring:** use enumerations, typed messages, and schema validation at boundaries.

```python
from dataclasses import dataclass
from enum import Enum

class CommandType(Enum):
    MOVE = "move"
    STOP = "stop"

@dataclass(frozen=True)
class MoveCommand:
    type: CommandType
    x_m: float
    y_m: float

def parse_command(raw: dict) -> MoveCommand:
    try:
        return MoveCommand(CommandType(raw["cmd"]), float(raw["x_m"]), float(raw["y_m"]))
    except (KeyError, ValueError) as exc:
        raise ValueError(f"invalid command payload: {raw!r}") from exc
```

### Time and Concurrency Anti-Patterns

#### Sleep-Based Timing

**Description:** A control or sampling loop paces itself with `sleep(period)`. The actual period is `period + execution time + scheduling delay`, so the rate drifts and jitters, and the controller's discrete-time assumptions are violated.

**Before**

```python
import time
while True:
    step()
    time.sleep(0.01)      # actual period is 0.01 s plus step() time plus wake-up latency
```

**After: schedule against absolute release times and measure lateness**

```python
import time
from typing import Callable

def periodic(period_s: float, body: Callable[[float], None], iterations: int,
             clock: Callable[[], float] = time.monotonic,
             sleep: Callable[[float], None] = time.sleep) -> int:
    """Runs body(dt) at fixed absolute release times. Returns the number of overruns."""
    start = clock()
    prev = start
    overruns = 0
    for k in range(1, iterations + 1):
        release = start + k * period_s
        delay = release - clock()
        if delay > 0:
            sleep(delay)
        else:
            overruns += 1                    # missed the release: record, do not hide
        now = clock()
        body(now - prev)                     # use the measured dt in the control law
        prev = now
    return overruns
```

[Inference] Even with absolute scheduling, a general-purpose operating system does not guarantee bounded wake-up latency; hard real-time loops belong on a real-time operating system or a dedicated real-time domain.

#### Wall-Clock Control

**Description:** Using `time.time()` (wall-clock) for intervals and timeouts. Network time synchronization or manual clock changes can make the clock jump forward or backward, producing negative or enormous intervals.

**Refactoring:** use a monotonic clock for durations and timeouts; use wall-clock time only for human-facing timestamps. Inject the clock for testability.

#### Unbounded Blocking

**Description:** Calls that can wait forever: socket reads without timeouts, waiting for a device acknowledgment, or acquiring a lock held by a stalled thread. A fault becomes a hang, and the robot keeps executing its last command.

**Refactoring:** every blocking call gets an explicit timeout and a defined reaction to expiry, and a watchdog supervises the loop.

```python
import queue

def read_command(q: "queue.Queue", timeout_s: float):
    try:
        return q.get(timeout=timeout_s)
    except queue.Empty:
        return None      # caller must treat "no command" as a defined state, e.g. hold or stop
```

#### Shared Mutable State Without Ownership

**Description:** Multiple threads or callbacks read and write the same variables (`self.pose`, `self.goal`) with no synchronization or clear owner. Symptoms are intermittent, unreproducible behavior and torn reads (partially updated composite values).

**Refactoring:** assign one owner per piece of state; pass immutable snapshots between threads; use bounded queues or latest-value mailboxes.

```python
import threading
from dataclasses import dataclass

@dataclass(frozen=True)
class PoseSnapshot:
    x_m: float
    y_m: float
    stamp_s: float

class PoseMailbox:
    """Single writer publishes an immutable snapshot; readers get a consistent value."""
    def __init__(self) -> None:
        self._lock = threading.Lock()
        self._latest: PoseSnapshot | None = None

    def publish(self, snap: PoseSnapshot) -> None:
        with self._lock:
            self._latest = snap        # replaces the whole object atomically

    def latest(self) -> PoseSnapshot | None:
        with self._lock:
            return self._latest
```

Because the snapshot is immutable and replaced as a unit, readers cannot observe a half-updated pose.

#### Callback Hell and Hidden Control Flow

**Description:** Behavior emerges from dozens of callbacks that mutate shared variables and trigger one another. The sequence of a task ("approach, grasp, lift, place") cannot be read anywhere.

**Refactoring:** express sequences as explicit state machines, behavior trees, or structured asynchronous code, so control flow is visible and testable.

```mermaid
stateDiagram-v2
    [*] --> Approach
    Approach --> Grasp: at pre-grasp pose
    Grasp --> Lift: grip confirmed
    Grasp --> Retry: grip not confirmed
    Retry --> Approach: attempts remaining
    Retry --> Fault: attempts exhausted
    Lift --> Place: at place pose
    Place --> [*]: released and retracted
    Fault --> [*]
```

### Sensing and State Anti-Patterns

#### Trusting Raw Sensor Data

**Description:** Sensor values are used directly as ground truth. Real sensors produce `NaN`, dropouts, spikes, saturation, drift, and stale samples.

**Consequences:** a single bad reading commands a violent motion.

**Refactoring:** validate range, rate of change, finiteness, and freshness at the boundary; represent validity explicitly; cross-check redundant sensors.

```python
import math
from dataclasses import dataclass
from enum import Enum, auto

class Validity(Enum):
    VALID = auto()
    STALE = auto()
    OUT_OF_RANGE = auto()
    IMPLAUSIBLE = auto()
    NOT_FINITE = auto()

@dataclass(frozen=True)
class Checked:
    value_m: float | None
    validity: Validity

def check_range(value_m: float, stamp_s: float, now_s: float, prev_m: float | None,
                prev_stamp_s: float | None, max_age_s: float = 0.2,
                lo_m: float = 0.05, hi_m: float = 30.0, max_rate_m_s: float = 5.0) -> Checked:
    if not math.isfinite(value_m):
        return Checked(None, Validity.NOT_FINITE)
    if now_s - stamp_s > max_age_s:
        return Checked(None, Validity.STALE)
    if not lo_m <= value_m <= hi_m:
        return Checked(None, Validity.OUT_OF_RANGE)
    if prev_m is not None and prev_stamp_s is not None and stamp_s > prev_stamp_s:
        if abs(value_m - prev_m) / (stamp_s - prev_stamp_s) > max_rate_m_s:
            return Checked(None, Validity.IMPLAUSIBLE)
    return Checked(value_m, Validity.VALID)

print(check_range(float("nan"), 1.0, 1.05, None, None).validity.name)
print(check_range(2.0, 1.0, 1.5, None, None).validity.name)
print(check_range(2.0, 1.0, 1.05, 1.0, 0.9).validity.name)
```

**Output**

```plaintext
NOT_FINITE
STALE
IMPLAUSIBLE
```

#### Stale Data Reuse

**Description:** The controller keeps using the last received value when a sensor stops publishing, so the robot acts on a world that no longer exists. "Last known value" is silently promoted to "current value."

**Refactoring:** carry timestamps with every measurement, enforce a maximum age, and define a degraded or safe behavior when data is stale.

#### Global State

**Description:** Module-level variables and singletons hold pose, mode, and configuration. Tests interfere with each other, and behavior depends on initialization order.

**Refactoring:** pass dependencies explicitly (constructor injection), group state into owned objects, and keep a composition root that wires the system at startup.

#### Implicit State Machines

**Description:** Robot modes are encoded as combinations of boolean flags (`is_homed`, `is_moving`, `is_faulted`, `gripper_busy`), producing impossible combinations and untested transitions.

**Before**

```python
class Arm:
    def __init__(self):
        self.homed = False
        self.moving = False
        self.faulted = False

    def move(self):
        if self.homed and not self.faulted:    # what if moving is also True?
            self.moving = True
```

**After: an explicit mode with checked transitions**

```python
from enum import Enum, auto

class Mode(Enum):
    UNHOMED = auto()
    READY = auto()
    MOVING = auto()
    FAULTED = auto()

_ALLOWED = {
    Mode.UNHOMED: {Mode.READY, Mode.FAULTED},
    Mode.READY: {Mode.MOVING, Mode.FAULTED},
    Mode.MOVING: {Mode.READY, Mode.FAULTED},
    Mode.FAULTED: {Mode.UNHOMED},            # only via deliberate reset and re-homing
}

class Arm:
    def __init__(self) -> None:
        self.mode = Mode.UNHOMED

    def _transition(self, target: Mode) -> None:
        if target not in _ALLOWED[self.mode]:
            raise RuntimeError(f"illegal transition {self.mode.name} -> {target.name}")
        self.mode = target

    def home(self) -> None:
        self._transition(Mode.READY)

    def begin_move(self) -> None:
        self._transition(Mode.MOVING)

a = Arm()
try:
    a.begin_move()
except RuntimeError as e:
    print(e)
a.home()
a.begin_move()
print(a.mode.name)
```

**Output**

```plaintext
illegal transition UNHOMED -> MOVING
MOVING
```

### Error Handling and Safety Anti-Patterns

#### Silent Failure (Swallowed Errors)

**Description:** Exceptions are caught and ignored, or error return codes are dropped, so the program continues in an undefined state.

```python
try:
    arm.move_to(target)
except Exception:
    pass                     # anti-pattern: the mission now believes the move succeeded
```

**Refactoring:** catch specific exceptions, handle them at the layer with enough context, log once with structured detail, and transition to a defined state. Use fail-fast checks for programmer errors and typed errors for expected failures.

#### Software-Only Safety

**Description:** Personnel safety depends entirely on application code (for example, "the planner will not drive into people"), with no independent safety-rated hardware or certified safety controller.

**Consequences:** a software bug, crash, or hang removes the only protection. Application software running on general-purpose systems cannot provide the integrity and determinism required for safety functions.

**Refactoring:** treat application-level obstacle avoidance as a performance feature, and implement protective functions (emergency stop, safe torque off, speed and separation monitoring, safety-rated scanners) in independent, certified components designed to the applicable functional safety standards. [Inference] Consult the standards relevant to your machine (for example, those covering industrial robots and machinery safety) and a qualified safety engineer.

#### Retry-Everything

**Description:** A blanket retry decorator wraps every call, including non-idempotent physical actions.

**Consequences:** a timeout on `dispense()` or `start_mission()` triggers a duplicate action; a failed motion is repeated without checking why.

**Refactoring:** retry only transient, idempotent operations, cap attempts and total time, use jitter, and use idempotency keys for commands that may be delivered more than once.

```python
import random
import time
from typing import Callable, TypeVar

R = TypeVar("R")

class TransientError(Exception): ...

def retry_idempotent(fn: Callable[[], R], attempts: int = 3, base_s: float = 0.1,
                     sleep: Callable[[float], None] = time.sleep) -> R:
    for i in range(attempts):
        try:
            return fn()
        except TransientError:
            if i == attempts - 1:
                raise
            sleep(random.uniform(0, base_s * 2 ** i))
    raise AssertionError("unreachable")

# Never wrap non-idempotent physical actions with this without an idempotency key.
```

#### Self-Clearing Faults

**Description:** A fault flag clears automatically when the triggering condition disappears, and motion resumes without operator awareness (for example, an overcurrent that clears after a cool-down, or an obstacle that steps away).

**Refactoring:** latch serious faults until a deliberate, authorized reset that confirms the cause is resolved.

```python
class FaultLatch:
    def __init__(self) -> None:
        self._active: list[str] = []

    def trip(self, code: str) -> None:
        if code not in self._active:
            self._active.append(code)

    @property
    def active(self) -> bool:
        return bool(self._active)

    def reset(self, authorized: bool, cause_resolved: bool) -> None:
        if not (authorized and cause_resolved):
            raise PermissionError("reset refused: authorization and resolved cause required")
        self._active.clear()

latch = FaultLatch()
latch.trip("OVERCURRENT_AXIS2")
print(latch.active)               # remains True even if current returns to normal
```

**Output**

```plaintext
True
```

#### Missing Safe State

**Description:** No defined answer to "what should every actuator do if this process dies, this link drops, or this sensor fails?" Outputs freeze at their last commanded values.

**Refactoring:** define a safe state per subsystem (brakes engaged, torque off, valves closed, tool retracted), implement it in hardware watchdogs or drive-side timeouts as well as in software, and test it by killing processes and pulling cables.

#### Ignoring Deadline Misses

**Description:** Control tasks overrun their periods and nobody notices, because there is no measurement or reaction.

**Refactoring:** measure execution time and lateness in every real-time task, expose overrun counters, and define a reaction (skip, degrade, safe stop) for misses.

### Configuration and Deployment Anti-Patterns

#### Configuration Sprawl

**Description:** Parameters live in code, launch files, environment variables, wiki pages, and individual engineers' laptops. Nobody knows which values a given robot is actually running.

**Refactoring:** a single, versioned, schema-validated configuration per robot, with layered overrides (defaults, robot model, individual unit, site), and a record of the effective configuration logged at startup.

```python
from dataclasses import dataclass, fields

@dataclass(frozen=True)
class ControlConfig:
    control_hz: int = 500
    max_speed_m_s: float = 1.0
    torque_limit_nm: float = 10.0

def load_config(*layers: dict) -> ControlConfig:
    merged: dict = {}
    for layer in layers:                     # later layers override earlier ones
        merged.update(layer)
    known = {f.name for f in fields(ControlConfig)}
    unknown = set(merged) - known
    if unknown:
        raise ValueError(f"unknown configuration keys: {sorted(unknown)}")
    cfg = ControlConfig(**merged)
    if cfg.control_hz < 10 or cfg.max_speed_m_s <= 0 or cfg.torque_limit_nm <= 0:
        raise ValueError("configuration out of range")
    return cfg

cfg = load_config({"max_speed_m_s": 1.5}, {"torque_limit_nm": 8.0})
print(cfg)
```

**Output**

```plaintext
ControlConfig(control_hz=500, max_speed_m_s=1.5, torque_limit_nm=8.0)
```

Rejecting unknown keys catches misspelled parameters that would otherwise be silently ignored.

#### Hard-Coded Environment

**Description:** File paths, IP addresses, device names (`/dev/ttyUSB0`), and site-specific coordinates are embedded in code.

**Refactoring:** externalize environment-specific values, use stable device identifiers where the platform supports them, and separate site configuration from robot software.

#### Works-On-My-Robot

**Description:** Software depends on undocumented local state: a manually installed library, a calibration file on one laptop, a tweak to the operating system.

**Refactoring:** reproducible builds (pinned dependency versions, lock files), containers or immutable images where appropriate, calibration stored in a versioned, backed-up location tied to the robot's serial number, and a scripted provisioning process.

#### Manual Deployment and Unversioned Firmware

**Description:** Updates are copied by hand to robots; nobody can state which version runs on which unit.

**Refactoring:** automated, auditable deployment with staged rollout, health checks, and rollback; a fleet inventory recording software, firmware, and configuration versions per robot. [Inference] For fielded robots with certification obligations, changes usually also require documented change-impact analysis and re-validation.

### Testing and Process Anti-Patterns

#### Hardware-Only Testing

**Description:** The only way to test is on the physical robot. Hardware is shared, breakable, and scarce, so tests are rare and manual.

**Consequences:** slow feedback, untested failure paths (nobody wants to crash the robot on purpose), regressions found in the field.

**Refactoring:** a test pyramid with many fast unit tests (pure logic with fakes), component tests against simulators and recorded data, and a smaller number of hardware-in-the-loop and on-robot tests.

```mermaid
flowchart TD
    A[On-robot and field tests: few, slow, expensive] 
    B[Hardware-in-the-loop and integration tests: some]
    C[Simulation and recorded-data replay: many]
    D[Unit tests with fakes: most, fast, run on every commit]
    D --> C --> B --> A
```

#### Simulation Divergence and Over-Trust

**Description:** Two failure modes: (1) the simulator is never used, or (2) the simulator is trusted as if it were reality. Simulated sensors are noise-free, friction and latency are idealized, and code tuned in simulation fails on hardware.

**Refactoring:** model sensor noise, delay, dropouts, and actuator limits in simulation; validate simulator fidelity against recorded real data; treat simulation as evidence for logic correctness, not as proof of physical performance.

```python
import random

class NoisyDelayedRange:
    """Simulated sensor with noise, dropout, and latency, so tests exercise realistic behavior."""
    def __init__(self, true_value_m: float, noise_std_m: float, dropout_prob: float,
                 latency_steps: int, seed: int = 0) -> None:
        self._true = true_value_m
        self._std = noise_std_m
        self._drop = dropout_prob
        self._buffer: list[float | None] = [None] * latency_steps
        self._rng = random.Random(seed)

    def step(self) -> float | None:
        sample = None if self._rng.random() < self._drop else self._true + self._rng.gauss(0, self._std)
        self._buffer.append(sample)
        return self._buffer.pop(0)          # value delayed by latency_steps
```

Seeding the random generator keeps tests reproducible.

#### Untested Failure Paths

**Description:** Only the happy path is tested. Timeouts, sensor dropouts, low battery, network loss, and e-stop recovery are exercised for the first time in production.

**Refactoring:** enumerate failure modes (a failure mode and effects analysis is one systematic method), and write a test for each reaction using fault injection in simulation and hardware-in-the-loop.

```python
import unittest

class TestSensorChecks(unittest.TestCase):
    def test_nan_is_rejected(self):
        self.assertEqual(check_range(float("nan"), 1.0, 1.0, None, None).validity, Validity.NOT_FINITE)

    def test_stale_data_is_rejected(self):
        self.assertEqual(check_range(2.0, 0.0, 5.0, None, None).validity, Validity.STALE)

class TestFaultLatch(unittest.TestCase):
    def test_fault_does_not_self_clear(self):
        latch = FaultLatch()
        latch.trip("E1")
        self.assertTrue(latch.active)

    def test_reset_requires_authorization(self):
        latch = FaultLatch()
        latch.trip("E1")
        with self.assertRaises(PermissionError):
            latch.reset(authorized=False, cause_resolved=True)

if __name__ == "__main__":
    unittest.main()
```

#### Copy-Paste Reuse (Cloned Robots and Cloned Code)

**Description:** A new robot model is created by copying the previous repository and editing it. Bug fixes must then be applied to N divergent copies, and they are missed.

**Refactoring:** extract shared behavior into libraries, express differences as configuration or plug-in implementations of stable interfaces, and maintain a single source for common components.

#### Untracked Calibration and Tuning

**Description:** Kinematic calibration, camera intrinsics, and controller gains are adjusted by hand and never recorded, so a replaced part or reinstalled software silently changes behavior.

**Refactoring:** treat calibration as versioned data with provenance (who, when, which robot, which procedure), validated on load, with automatic checks that flag drift.

### Performance Anti-Patterns

#### Premature Optimization and Its Opposite

**Description:** Two symmetrical mistakes: rewriting readable code for speculative gains before profiling, and ignoring the timing budget of the control loop entirely.

**Refactoring:** profile on target hardware with realistic load, optimize the measured bottleneck, and set explicit timing budgets for real-time paths (with worst-case measurements, not means).

#### Allocation and Logging in the Control Loop

**Description:** Dynamic memory allocation, string formatting, file I/O, and console logging in a periodic control path. These operations have variable and sometimes unbounded latency.

**Before**

```python
def control_step(state):
    print(f"pos={state.pos} vel={state.vel}")      # I/O and formatting in the hot path
    history = list(state.history) + [state.pos]     # allocation every cycle
    return compute(history)
```

**After: preallocate and defer logging to a low-priority consumer**

```python
from collections import deque

class LoopLogger:
    """Hot path only enqueues a small record; a separate low-priority task drains and writes."""
    def __init__(self, capacity: int) -> None:
        self._q: deque = deque(maxlen=capacity)       # bounded: oldest records dropped on overflow
        self.dropped = 0

    def record(self, pos: float, vel: float) -> None:
        if len(self._q) == self._q.maxlen:
            self.dropped += 1
        self._q.append((pos, vel))

    def drain(self) -> list[tuple[float, float]]:
        out = list(self._q)
        self._q.clear()
        return out
```

[Inference] In a garbage-collected runtime such as Python, even this structure does not give hard real-time guarantees; the pattern is shown for its structure, and hard real-time loops are implemented in languages and runtimes with bounded behavior.

#### Polling Everything

**Description:** Every component polls every other in tight loops, wasting CPU and adding latency and jitter, when event-driven notification would suffice.

**Refactoring:** use events or subscriptions for infrequent changes, cyclic reads for control data, and poll only where the interface offers nothing else, at a defined, justified rate.

### Human and Process Anti-Patterns

| Anti-Pattern | Description | Consequence | Remedy |
| --- | --- | --- | --- |
| Hero Culture | One engineer holds all knowledge and fixes everything ad hoc | Bus-factor risk, burnout, undocumented behavior | Documentation, code review, pair work, rotation |
| Demo-Driven Development | Features are built to look good in a demo, not to be reliable | Fragile paths, hidden manual steps | Definition of done including failure handling and tests |
| No Ownership | Shared code with no responsible team | Decay, unresolved bugs | Named owners per component and interface |
| Blame-Oriented Incident Response | Failures lead to finger-pointing | Hidden problems, no learning | Blameless reviews with actionable follow-ups |
| Requirements by Hallway | Timing, safety, and interface requirements exist only verbally | Disputes and rework | Written, testable requirements with acceptance criteria |
| Ignoring Domain Experts | Software design proceeds without mechanical, controls, or operations input | Models that do not match the machine | Shared vocabulary, joint design sessions |
| Alarm Flooding | Every warning is raised at high severity | Operators ignore real alarms | Alarm rationalization, severity discipline, deduplication |
| Undocumented Operator Workarounds | Field teams develop unofficial procedures to cope with defects | Unsafe or irreproducible operation | Capture workarounds as defects, fix root causes |

### Detecting Anti-Patterns

| Technique | What It Reveals |
| --- | --- |
| Static analysis and linters | Swallowed exceptions, unused code, complexity hotspots |
| Complexity and size metrics | God classes, deeply nested control flow |
| Dependency graph analysis | Cycles, hidden coupling, layering violations |
| Code review checklists | Units, frames, timeouts, and error handling omissions |
| Log and trace analysis | Timing overruns, retry storms, repeated warnings |
| Fault injection and chaos testing | Missing safe states, silent failure, hangs |
| Architecture decision records | Undocumented or accidental design choices |
| Incident postmortems | Recurring root causes across events |
| Runtime metrics (latency percentiles, overrun counters) | Real-time violations invisible to functional tests |

```python
import ast
import sys

def find_swallowed_exceptions(source: str) -> list[int]:
    """Return line numbers of except-blocks whose body is only 'pass' or '...'."""
    hits = []
    for node in ast.walk(ast.parse(source)):
        if isinstance(node, ast.ExceptHandler):
            body = node.body
            if all(isinstance(s, ast.Pass) or
                   (isinstance(s, ast.Expr) and isinstance(s.value, ast.Constant) and s.value.value is Ellipsis)
                   for s in body):
                hits.append(node.lineno)
    return hits

sample = """
try:
    move()
except Exception:
    pass
"""
print(find_swallowed_exceptions(sample))
```

**Output**

```plaintext
[4]
```

Simple automated checks catch only a subset; they complement review and testing, and should be tuned to avoid false positives that teach developers to ignore them.

### Refactoring Strategy

```mermaid
flowchart LR
    A[Identify symptom via metrics, incidents, review] --> B[Name the anti-pattern and its consequences]
    B --> C[Write characterization tests to pin current behavior]
    C --> D[Introduce interface or seam]
    D --> E[Refactor in small, verified steps]
    E --> F[Add regression test and automated check]
    F --> G[Record decision and update guidelines]
```

**Guidelines**

- **Characterize before changing:** write tests that capture current behavior (including bugs that operators depend on) before restructuring.
- **Create seams:** introduce interfaces at hardware, clock, and network boundaries so code becomes testable.
- **Small steps:** in physical systems, change one thing at a time and verify on the simulator and then the hardware.
- **Prioritize by risk:** address anti-patterns that can cause physical harm (missing safe states, unit blindness, unbounded blocking, self-clearing faults) before those that only cause inconvenience.
- **Prevent recurrence:** convert each fixed anti-pattern into a lint rule, a review checklist item, a test, or a type that makes the mistake unrepresentable.
- **Do not refactor safety-certified code informally:** changes to certified components follow the change-management and re-validation process required by the applicable standards. [Inference]

### Anti-Pattern Quick Reference

| Anti-Pattern | Key Symptom | Primary Remedy |
| --- | --- | --- |
| God Node | One file or node does everything | Split by responsibility behind interfaces |
| Spaghetti Coupling | Renaming a topic breaks unrelated nodes | Explicit, documented interface contracts |
| Hardware-Coupled Logic | Cannot run without the device | Hardware abstraction layer with adapters and fakes |
| Distributed Monolith | Lockstep deployment, cascading hangs | Independent deployability, async messaging, timeouts |
| Unit Blindness | Bare floats for physical quantities | Unit-carrying types or explicit unit naming |
| Frame Confusion | Fudge offsets after remounting | Frame-tagged poses and explicit transforms |
| Magic Numbers | Unexplained literals | Named, validated, sourced configuration |
| Sleep-Based Timing | Period drifts and jitters | Absolute release times, measured dt, real-time domain |
| Wall-Clock Control | Negative or huge intervals after time sync | Monotonic clocks |
| Unbounded Blocking | Hang on device or network loss | Timeouts plus watchdog |
| Shared Mutable State | Intermittent, unreproducible bugs | Single owner, immutable snapshots, mailboxes |
| Trusting Raw Sensor Data | Violent motion from one bad sample | Validity checks and plausibility limits |
| Stale Data Reuse | Robot acts on old world state | Timestamps and maximum age |
| Implicit State Machine | Boolean flag combinations | Explicit modes with checked transitions |
| Silent Failure | `except: pass` | Specific handling, logging, defined state |
| Software-Only Safety | No independent protective hardware | Certified, independent safety functions |
| Retry-Everything | Duplicate physical actions | Idempotent-only retries with limits and keys |
| Self-Clearing Faults | Unexpected restart of motion | Latched faults with authorized reset |
| Missing Safe State | Outputs freeze on failure | Defined safe states in hardware and software |
| Configuration Sprawl | Unknown effective parameters | Single validated, versioned configuration |
| Hardware-Only Testing | Rare, manual, risky tests | Test pyramid with fakes and simulation |
| Simulation Over-Trust | Works in sim, fails on robot | Model noise and latency; validate fidelity |
| Untested Failure Paths | First failure occurs in production | Fault injection for each defined reaction |
| Allocation and Logging in Loop | Variable loop latency | Preallocation, deferred logging, bounded queues |

### Review Checklist

| Area | Question |
| --- | --- |
| Structure | Does each component have one responsibility and an explicit interface? |
| Hardware | Can core logic run against a fake or simulator without the device? |
| Units and frames | Are units and coordinate frames encoded in types or names and converted only at boundaries? |
| Constants | Is every numeric threshold named, justified, and validated? |
| Time | Are monotonic clocks and absolute release times used, with measured period and overrun counters? |
| Blocking | Does every blocking call have a timeout and a defined reaction? |
| State | Does each piece of mutable state have exactly one owner? |
| Sensors | Is all sensor input validated for finiteness, range, rate, and freshness? |
| Modes | Are robot modes an explicit state machine with tested transitions? |
| Errors | Are exceptions handled specifically and never silently swallowed? |
| Retries | Are retries restricted to idempotent operations and bounded? |
| Faults | Do serious faults latch until deliberate reset? |
| Safe state | Is a safe state defined and tested for every actuator and every failure of the supervising software? |
| Safety | Are protective functions implemented in independent, certified components? |
| Configuration | Is there one validated, versioned source of configuration, logged at startup? |
| Reproducibility | Can any robot's software, firmware, and calibration be recreated from records? |
| Testing | Are failure paths tested by fault injection, and is simulation fidelity checked against real data? |
| Performance | Are timing budgets set and measured on target hardware, with no allocation or logging in the hot path? |

**Conclusion**

Anti-patterns in robotics software are seldom exotic mistakes; they are ordinary shortcuts that become dangerous because software drives physical processes. Structural anti-patterns (God Node, hardware-coupled logic, spaghetti coupling) block testing and reuse. Data anti-patterns (unit blindness, frame confusion, magic numbers) turn small ambiguities into physical errors. Timing and concurrency anti-patterns (sleep-based loops, wall-clock control, unbounded blocking, shared mutable state) make behavior nondeterministic. Sensing and error-handling anti-patterns (trusting raw data, stale reuse, silent failure, self-clearing faults, missing safe states) determine what the machine does when reality departs from the plan. Effective remedies share a theme: make assumptions explicit in types, interfaces, configuration, and state machines; bound every wait and every queue; define and test safe reactions to failure; and keep certified, independent safety functions beneath application software. Treat each fixed anti-pattern as an opportunity to add a test, a type, a lint rule, or a review item so it stays fixed.

**Related Topics**

- Refactoring Legacy Code with Characterization Tests
- Hardware Abstraction Layer Design
- Units-of-Measure Libraries and Type-Driven Design
- Coordinate Frames, Transform Trees, and Rigid-Body Kinematics
- Real-Time Design Patterns and Scheduling Analysis
- Error Handling Patterns and Fault Detection, Isolation, and Recovery
- Failure Mode and Effects Analysis (FMEA) and Fault Tree Analysis
- Functional Safety Standards (IEC 61508, ISO 13849, ISO 10218)
- Simulation-Based Testing and Hardware-in-the-Loop
- Configuration Management and Fleet Deployment
- Architecture Decision Records and Technical Debt Management
- Static Analysis and Linting for Safety-Critical Software
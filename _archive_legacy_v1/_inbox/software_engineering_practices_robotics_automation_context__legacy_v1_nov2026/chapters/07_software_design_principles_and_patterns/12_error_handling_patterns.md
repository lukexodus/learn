## Error Handling Patterns


### Overview

**Error handling** is the set of design decisions and mechanisms by which a program detects, represents, propagates, recovers from, and reports abnormal conditions. An **error handling pattern** is a reusable solution to a recurring problem in that space: how to signal failure, how to keep failure from corrupting state, how to retry safely, how to isolate faults, and how to degrade gracefully.

In robotics and automation, error handling is not a secondary concern. Sensors drop out, networks partition, actuators stall, calibrations drift, and operators issue invalid commands. Software runs against physical processes where an unhandled or mishandled failure can damage equipment, spoil product, or endanger people. A robust design distinguishes *what failed*, *who can fix it*, and *what state the machine must enter meanwhile*.

**Key Points**

- Classify failures before choosing a mechanism: programmer errors (bugs), expected runtime failures (timeouts, sensor dropout), and unrecoverable faults (hardware failure, resource exhaustion) call for different responses.
- Errors should be **detected close to the source, handled at the level that has enough context to decide**, and never silently swallowed.
- Every error path must leave the system in a **defined, safe state**; for machines this often means "stop and hold" or a controlled ramp-down, not "continue."
- Retry, timeout, circuit breaker, and fallback patterns address *transient* failures; they must be bounded and must respect idempotency.
- Software error handling supports, but does not replace, certified safety functions (safety PLCs, hardwired e-stop, safety-rated sensors).
- Examples use Python 3.10+ with type hints. Behavior of specific libraries and runtimes varies by version and configuration.

### Error Taxonomy

| Category | Cause | Example | Typical Response |
| --- | --- | --- | --- |
| Programmer error (bug) | Violated contract, logic flaw | Negative timeout, `None` where object required | Fail fast, log, fix the code; do not "recover" |
| Expected runtime failure | Foreseeable environmental condition | Sensor timeout, network drop, file missing | Handle locally or propagate as typed error; retry or fall back |
| Invalid external input | Untrusted or malformed data | Bad operator command, corrupt message | Validate at boundary; reject with clear message |
| Resource failure | Exhausted or unavailable resource | Out of memory, disk full, bus contention | Shed load, degrade, or safe-stop |
| Hardware fault | Device malfunction | Motor overcurrent, encoder mismatch | Latch fault, drive to safe state, require deliberate reset |
| Environmental hazard | Physical condition | Obstacle in path, thermal limit | Stop or replan; escalate if repeated |

```mermaid
flowchart TD
    E[Failure detected] --> Q1{Bug in the program?}
    Q1 -- yes --> A[Fail fast: assert, log, safe state]
    Q1 -- no --> Q2{Transient and retry-safe?}
    Q2 -- yes --> B[Retry with backoff and limit]
    Q2 -- no --> Q3{Fallback available?}
    Q3 -- yes --> C[Degrade gracefully]
    Q3 -- no --> D[Escalate: latch fault, safe state, alert]
    B -- exhausted --> Q3
```

### Signaling Failure: Mechanisms

| Mechanism | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Exceptions | Non-local control transfer with typed error objects | Separates happy path; carries context and stack traces | Can be ignored or caught too broadly; unclear cost in real-time loops |
| Error return codes | Function returns status | Explicit, predictable, no unwinding | Easily ignored; clutters call sites |
| Result / Either types | Return value is success or error, enforced by the type system | Cannot be ignored silently; composable | More verbose in languages without native support |
| Optional / Maybe | Presence or absence of a value | Simple for "not found" cases | Loses reason for failure |
| Callbacks / error channels | Errors delivered asynchronously | Fits event-driven and async APIs | Control flow harder to follow |
| Status flags / fault registers | Persistent state indicating fault | Suits PLCs and fieldbus devices | Must be polled and cleared deliberately |
| Panics / aborts | Terminate immediately | Appropriate for unrecoverable bugs | Must be paired with a safe-state hook |

[Inference] Real-time control code frequently avoids exceptions in the innermost loop because of unbounded unwinding cost in some runtimes, and uses status returns or Result-style types there, while higher-level orchestration uses exceptions. Verify against the language and runtime in use.

### Exception Design Patterns

#### Exception Hierarchy

Define a base class for the library or subsystem so callers can catch broadly or narrowly. Separate **expected failures** from **contract violations**.

```python
class RobotError(Exception):
    """Base for all expected, handleable robot-domain failures."""

class CommunicationError(RobotError): ...
class SensorTimeout(CommunicationError):
    def __init__(self, sensor_id: str, timeout_s: float):
        super().__init__(f"sensor {sensor_id!r} gave no reading within {timeout_s}s")
        self.sensor_id = sensor_id
        self.timeout_s = timeout_s

class MotionError(RobotError): ...
class UnreachableTarget(MotionError): ...
class MotorFault(MotionError):
    def __init__(self, axis: int, code: int):
        super().__init__(f"axis {axis} fault code {code}")
        self.axis, self.code = axis, code

class ConfigurationError(RobotError): ...
```

**Guidelines**

- Name exceptions for *what went wrong*, not where it was raised.
- Carry structured data (axis, code, sensor ID) as attributes so handlers need not parse messages.
- Do not use exceptions for ordinary control flow such as loop termination.
- Do not make the hierarchy too deep; two or three levels are typically enough.

#### Catch Specifically, Handle Meaningfully

```python
import logging
log = logging.getLogger("robot")

def read_distance(sensor) -> float:
    try:
        return sensor.read(timeout_s=0.1)
    except SensorTimeout as exc:               # specific, expected
        log.warning("timeout on %s", exc.sensor_id)
        raise                                   # let a higher layer decide policy
    # Not caught: programmer errors (TypeError, AssertionError) propagate visibly
```

**Anti-patterns**

```python
try:
    do_motion()
except Exception:      # too broad: hides bugs
    pass               # swallowed: failure becomes invisible
```

If a broad catch is required (a top-level supervisor), it must log the full traceback, transition the system to a safe state, and either re-raise or report the fault to a supervisor.

#### Preserving Context: Exception Chaining and Wrapping

Translate low-level errors into domain errors at layer boundaries while retaining the original cause.

```python
class DriverError(Exception): ...

def set_velocity(axis: int, v: float) -> None:
    try:
        low_level_write(axis, v)
    except OSError as exc:
        raise CommunicationError(f"failed to command axis {axis}") from exc   # cause preserved
```

The `from exc` clause records the original exception as `__cause__`, so tracebacks show both. Wrap to **translate abstraction level**, not to hide information.

#### Cleanup: Finally and Context Managers

Resources and hardware state must be restored on every path.

```python
from contextlib import contextmanager

@contextmanager
def motors_enabled(motors):
    motors.enable()
    try:
        yield motors
    finally:
        motors.stop()          # always reach a stopped state
        motors.disable()

def run_job(motors, program) -> None:
    with motors_enabled(motors) as m:
        for step in program:
            m.execute(step)    # any exception still triggers stop and disable
```

### Result Types and Explicit Error Values

A **Result** type makes failure part of the function signature, so callers cannot forget to handle it.

```python
from __future__ import annotations
from dataclasses import dataclass
from typing import Generic, TypeVar, Callable

T = TypeVar("T")
U = TypeVar("U")
E = TypeVar("E")

@dataclass(frozen=True)
class Ok(Generic[T]):
    value: T

@dataclass(frozen=True)
class Err(Generic[E]):
    error: E

Result = Ok[T] | Err[E]

def parse_speed(text: str) -> Result[float, str]:
    try:
        v = float(text)
    except ValueError:
        return Err(f"not a number: {text!r}")
    if not 0.0 <= v <= 2.0:
        return Err(f"speed {v} outside [0, 2] m/s")
    return Ok(v)

def and_then(r: Result[T, E], fn: Callable[[T], Result[U, E]]) -> Result[U, E]:
    return fn(r.value) if isinstance(r, Ok) else r

for raw in ["1.2", "abc", "5"]:
    match parse_speed(raw):
        case Ok(value):
            print("ok", value)
        case Err(error):
            print("error:", error)
```

**Output**

```plaintext
ok 1.2
error: not a number: 'abc'
error: speed 5.0 outside [0, 2] m/s
```

| Use Result When | Use Exceptions When |
| --- | --- |
| Failure is a common, expected outcome (parsing, validation) | Failure is exceptional and usually handled far from the source |
| Code runs in tight or real-time loops | Deep call stacks where propagation by hand would be noisy |
| Callers must be forced to decide | Programmer errors and contract violations |
| Errors must be aggregated (validation of many fields) | Cleanup ordering relies on unwinding |

#### Error Aggregation (Validation)

```python
def validate_config(cfg: dict) -> list[str]:
    problems: list[str] = []
    if cfg.get("max_speed_m_s", 0) <= 0:
        problems.append("max_speed_m_s must be positive")
    if "port" not in cfg:
        problems.append("port is required")
    if cfg.get("control_hz", 0) < 10:
        problems.append("control_hz must be at least 10")
    return problems      # report all problems at once, not one per run

print(validate_config({"max_speed_m_s": -1}))
```

**Output**

```plaintext
['max_speed_m_s must be positive', 'port is required', 'control_hz must be at least 10']
```

### Fail-Fast and Defensive Boundaries

- **Fail fast:** detect a violated assumption as early as possible and stop, instead of propagating corrupt data downstream.
- **Validate at boundaries:** operator input, network messages, files, and device readings are untrusted; check type, range, and freshness on entry.
- **Assert internally:** use assertions or contract checks for programmer obligations between trusted components.

```python
import math
from dataclasses import dataclass
import time

@dataclass(frozen=True)
class Reading:
    value: float
    stamp_s: float

def accept_reading(raw: dict, now_s: float, max_age_s: float = 0.2) -> Reading:
    """Boundary validation for an untrusted sensor message."""
    v, t = raw.get("value"), raw.get("stamp_s")
    if not isinstance(v, (int, float)) or math.isnan(v) or math.isinf(v):
        raise ValueError("reading value is not a finite number")
    if not isinstance(t, (int, float)):
        raise ValueError("reading has no timestamp")
    if now_s - t > max_age_s:
        raise ValueError(f"stale reading: age {now_s - t:.3f}s exceeds {max_age_s}s")
    return Reading(float(v), float(t))
```

Stale, `NaN`, and out-of-range data are among the most common causes of downstream control faults; rejecting them at the boundary keeps the core logic simple.

### Resilience Patterns for Transient Failures

#### Timeout

Every call that can block on hardware or network needs a bounded wait. An unbounded wait converts a fault into a hang.

```python
import concurrent.futures as cf

def call_with_timeout(fn, timeout_s: float, *args, **kwargs):
    with cf.ThreadPoolExecutor(max_workers=1) as pool:
        future = pool.submit(fn, *args, **kwargs)
        try:
            return future.result(timeout=timeout_s)
        except cf.TimeoutError as exc:
            raise TimeoutError(f"{fn.__name__} exceeded {timeout_s}s") from exc
```

[Unverified] A thread-based timeout stops waiting but does not necessarily cancel the underlying work; cooperative cancellation or a device-level timeout is often required to actually halt the operation.

#### Retry with Exponential Backoff and Jitter

Retry only failures that are plausibly transient and only operations that are **idempotent** (or protected by idempotency keys). Bound the attempts and the total time.

```python
import random
import time
from typing import Callable, TypeVar

R = TypeVar("R")

def retry(fn: Callable[[], R], *, attempts: int = 4, base_s: float = 0.1,
          cap_s: float = 2.0, retryable: tuple[type[BaseException], ...] = (CommunicationError,),
          sleep: Callable[[float], None] = time.sleep) -> R:
    last: BaseException | None = None
    for attempt in range(attempts):
        try:
            return fn()
        except retryable as exc:
            last = exc
            if attempt == attempts - 1:
                break
            delay = random.uniform(0, min(cap_s, base_s * 2 ** attempt))   # full jitter
            sleep(delay)
    assert last is not None
    raise last

# Deterministic demonstration with an injected sleep
calls = {"n": 0}
def flaky() -> str:
    calls["n"] += 1
    if calls["n"] < 3:
        raise SensorTimeout("lidar", 0.1)
    return "ok"

print(retry(flaky, sleep=lambda s: None), "after", calls["n"], "calls")
```

**Output**

```plaintext
ok after 3 calls
```

| Retry Guideline | Reason |
| --- | --- |
| Retry only transient error classes | Retrying a bug or a permanent fault wastes time |
| Cap attempts and total elapsed time | Prevents indefinite stalls |
| Use jitter | Avoids synchronized retry storms across a fleet |
| Ensure idempotency | A retried "start mission" must not start two missions |
| Never blindly retry motion commands | A repeated physical action may not be safe or reversible |

#### Circuit Breaker

A circuit breaker stops calling a dependency that is repeatedly failing, giving it time to recover and preventing cascading delays.

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Open: failures >= threshold
    Open --> HalfOpen: cool-down elapsed
    HalfOpen --> Closed: trial call succeeds
    HalfOpen --> Open: trial call fails
```

```python
import time
from typing import Callable

class CircuitOpenError(RobotError):
    pass

class CircuitBreaker:
    def __init__(self, failure_threshold: int, cooldown_s: float,
                 clock: Callable[[], float] = time.monotonic) -> None:
        self._threshold = failure_threshold
        self._cooldown = cooldown_s
        self._clock = clock
        self._failures = 0
        self._opened_at: float | None = None

    def call(self, fn: Callable[[], object]):
        if self._opened_at is not None:
            if self._clock() - self._opened_at < self._cooldown:
                raise CircuitOpenError("circuit open; call rejected")
            # half-open: allow one trial call
        try:
            result = fn()
        except CommunicationError:
            self._failures += 1
            if self._failures >= self._threshold or self._opened_at is not None:
                self._opened_at = self._clock()
            raise
        self._failures = 0
        self._opened_at = None
        return result

t = {"now": 0.0}
cb = CircuitBreaker(failure_threshold=2, cooldown_s=5.0, clock=lambda: t["now"])
def bad():
    raise SensorTimeout("cam", 0.1)

for _ in range(2):
    try: cb.call(bad)
    except SensorTimeout: pass
try:
    cb.call(bad)
except CircuitOpenError as e:
    print("rejected:", e)
t["now"] = 6.0
try:
    cb.call(bad)
except SensorTimeout:
    print("trial call ran and failed; circuit reopened")
```

**Output**

```plaintext
rejected: circuit open; call rejected
trial call ran and failed; circuit reopened
```

[Inference] This educational breaker is not thread-safe; production use requires synchronization or a maintained library.

#### Fallback and Graceful Degradation

When the preferred source fails, switch to a lower-fidelity alternative with a defined quality level.

```python
from enum import Enum, auto

class LocalizationQuality(Enum):
    FULL = auto()
    DEGRADED = auto()
    LOST = auto()

def estimate_pose(lidar, wheel_odometry):
    try:
        return lidar.localize(), LocalizationQuality.FULL
    except SensorTimeout:
        try:
            return wheel_odometry.integrate(), LocalizationQuality.DEGRADED
        except SensorTimeout:
            return None, LocalizationQuality.LOST

def speed_limit_for(quality: LocalizationQuality) -> float:
    return {LocalizationQuality.FULL: 1.5,
            LocalizationQuality.DEGRADED: 0.3,       # slow down when less certain
            LocalizationQuality.LOST: 0.0}[quality]  # stop when blind
```

Degradation must be **visible**: report the reduced mode to operators and downstream logic, and tighten limits (speed, force, workspace) in proportion to lost certainty.

#### Bulkhead

Partition resources so one failing component cannot exhaust shared capacity. Examples: separate thread pools or queues for perception, planning, and logging; per-robot connection limits; separate processes for non-critical analytics.

#### Watchdog and Heartbeat

A **watchdog** detects that a component has stopped making progress and triggers a defined reaction.

```python
import time
from typing import Callable

class Watchdog:
    def __init__(self, timeout_s: float, on_expire: Callable[[], None],
                 clock: Callable[[], float] = time.monotonic) -> None:
        self._timeout, self._on_expire, self._clock = timeout_s, on_expire, clock
        self._last = clock()
        self._tripped = False

    def kick(self) -> None:
        self._last = self._clock()

    def poll(self) -> None:
        if not self._tripped and self._clock() - self._last > self._timeout:
            self._tripped = True
            self._on_expire()          # e.g., command safe stop

t = {"now": 0.0}
events: list[str] = []
wd = Watchdog(0.5, lambda: events.append("SAFE_STOP"), clock=lambda: t["now"])
t["now"] = 0.3; wd.kick(); wd.poll()
t["now"] = 1.0; wd.poll()
print(events)
```

**Output**

```plaintext
['SAFE_STOP']
```

Software watchdogs are complemented by **hardware watchdogs** that reset or de-energize outputs if software stops responding; hardware watchdogs are independent of the process they monitor.

### Robotics-Specific Patterns

#### Safe State and Fault Latching

Define, for every subsystem, a **safe state** (motors de-energized or held with brakes, tool retracted, valves closed) and the transitions that reach it. A serious fault should **latch**: the system stays in the fault state until a deliberate, authorized reset, so a fault that clears by itself does not restart motion unexpectedly.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: start [no active fault]
    Running --> Degraded: recoverable fault
    Degraded --> Running: fault cleared and verified
    Running --> Faulted: serious fault
    Degraded --> Faulted: fault escalates
    Faulted --> Idle: operator reset [cause resolved]
    Running --> Faulted: emergency stop
```

```python
from enum import Enum, auto
from dataclasses import dataclass, field

class Mode(Enum):
    IDLE = auto()
    RUNNING = auto()
    FAULTED = auto()

@dataclass
class FaultRecord:
    code: str
    detail: str

@dataclass
class Machine:
    mode: Mode = Mode.IDLE
    faults: list[FaultRecord] = field(default_factory=list)

    def raise_fault(self, code: str, detail: str) -> None:
        self.faults.append(FaultRecord(code, detail))
        self._enter_safe_state()
        self.mode = Mode.FAULTED               # latched

    def _enter_safe_state(self) -> None:
        print("outputs de-energized, brakes engaged")

    def start(self) -> None:
        if self.mode is Mode.FAULTED:
            raise RobotError("cannot start: latched fault active; reset required")
        self.mode = Mode.RUNNING

    def reset(self, authorized: bool, cause_resolved: bool) -> None:
        if not (authorized and cause_resolved):
            raise RobotError("reset refused")
        self.faults.clear()
        self.mode = Mode.IDLE

m = Machine()
m.start()
m.raise_fault("E101", "overcurrent on axis 2")
try:
    m.start()
except RobotError as e:
    print("refused:", e)
```

**Output**

```plaintext
outputs de-energized, brakes engaged
refused: cannot start: latched fault active; reset required
```

#### Compensating Actions and Rollback of Physical Operations

Physical operations cannot always be undone. When a multi-step operation fails midway, define **compensating actions** (retract tool, release grip, return to a known-good pose) rather than assuming rollback.

```python
def pick_and_place(robot, pick_pose, place_pose) -> None:
    completed: list[str] = []
    try:
        robot.move_to(pick_pose);  completed.append("moved_to_pick")
        robot.grip();               completed.append("gripped")
        robot.move_to(place_pose);  completed.append("moved_to_place")
        robot.release();            completed.append("released")
    except RobotError:
        # Compensation depends on how far we got
        if "gripped" in completed and "released" not in completed:
            robot.hold_or_place_at_safe_location()   # do not drop the part unplanned
        robot.retract_to_home()
        raise
```

This mirrors the **Saga** idea from distributed systems: a sequence of steps, each with a defined compensation.

#### Emergency Stop Semantics

- An emergency stop path should have the **weakest possible preconditions** and minimal dependencies; it must work in every state.
- It should be triggered by hardware circuits where required, with software mirroring the state for logging and coordination.
- Software should treat an e-stop as a mode transition with mandatory acknowledgement and re-homing where applicable, not as a transient exception.

#### Sensor Validity and Plausibility Checking

```python
def plausible(range_m: float, prev_m: float | None, dt_s: float,
              max_range_m: float = 30.0, max_rate_m_s: float = 5.0) -> bool:
    if not (0.0 <= range_m <= max_range_m):
        return False
    if prev_m is not None and abs(range_m - prev_m) / dt_s > max_rate_m_s:
        return False           # physically implausible jump
    return True
```

Combine range checks, rate-of-change checks, cross-sensor consistency (redundant sensors disagreeing), and freshness checks. Treat a failed plausibility check as a sensor fault, not as data.

#### Debounce and Hysteresis for Fault Detection

Avoid nuisance trips and rapid oscillation by requiring a condition to persist before declaring a fault, and a different threshold before clearing it.

```python
class DebouncedFault:
    def __init__(self, trip_after: int, clear_after: int) -> None:
        self._trip_after, self._clear_after = trip_after, clear_after
        self._bad = self._good = 0
        self.active = False

    def update(self, condition_bad: bool) -> bool:
        if condition_bad:
            self._bad += 1; self._good = 0
            if self._bad >= self._trip_after:
                self.active = True
        else:
            self._good += 1; self._bad = 0
            if self.active and self._good >= self._clear_after:
                self.active = False
        return self.active

f = DebouncedFault(trip_after=3, clear_after=5)
print([f.update(b) for b in [True, True, True, False, False]])
```

**Output**

```plaintext
[False, False, True, True, True]
```

Debounce windows add detection latency; choose values in light of the process's safety time and the hazard's onset speed.

### Error Propagation Architecture

```mermaid
flowchart TD
    D[Device driver: raw faults] --> H[Hardware abstraction: translate to domain errors]
    H --> C[Controller: local recovery, retries, fallbacks]
    C --> O[Orchestrator: mission-level policy, replan, abort]
    O --> U[Operator interface: alerts, guidance]
    C -. fault latch, safe state .-> S[Safety supervisor]
    S -. independent authority .-> D
```

| Layer | Handles | Escalates |
| --- | --- | --- |
| Driver | Retry of low-level transient I/O; translation of codes | Persistent I/O failure as typed error |
| Controller | Fallback, degrade, local safe stop | Faults it cannot resolve within its time budget |
| Orchestrator | Replan, reassign, cancel mission | Unresolvable mission failure |
| Operator interface | Presents actionable information | Requests human decision |

**Principle:** handle an error at the lowest layer that has enough context to decide correctly, and no lower.

### Logging, Diagnostics, and Observability

| Practice | Purpose |
| --- | --- |
| Structured logs with error codes, IDs, and context fields | Machine-searchable diagnosis |
| Correlation IDs across components | Trace one mission or request through the system |
| Log once, at the handling layer | Avoids duplicate noise from log-and-rethrow at every level |
| Severity discipline (debug, info, warning, error, critical) | Prioritizes operator attention |
| Rate limiting and deduplication of repeated errors | Prevents log floods that hide root cause or exhaust storage |
| Black-box recorder (ring buffer of recent state) | Post-incident reconstruction of the seconds before a fault |
| Metrics and alerts on error rates and latencies | Detects degradation before failure |

```python
import json
import logging

def log_fault(logger: logging.Logger, code: str, **context) -> None:
    logger.error(json.dumps({"event": "fault", "code": code, **context}))

# log_fault(log, "E101", axis=2, current_a=14.2, mission_id="m_8f2a")
```

**Security note:** do not log secrets or personal data, and avoid exposing internal details (stack traces, file paths) in messages returned to untrusted clients.

### Error Messages and Operator Guidance

A useful message states *what happened*, *why it matters*, and *what to do next*.

| Poor | Better |
| --- | --- |
| `Error 42` | `E042 Axis 2 overcurrent (14.2 A > 12 A limit). Motion stopped. Check for obstruction, then press Reset.` |
| `Operation failed` | `Gripper closed without detecting a part. Verify part presence at station 3 and retry.` |

Assign stable error codes and document them, with cause, effect, and remedy, so field technicians can act without reading the source.

### Error Handling in Asynchronous and Concurrent Code

- **Do not lose errors in background tasks.** An exception in a thread or task that nobody awaits may vanish silently. Attach result callbacks or use structured concurrency so errors propagate to a parent.
- **Cancellation is a failure mode.** Design cancellation paths (cooperative flags, cancel tokens) and make cleanup run on cancellation.
- **Timeouts at every await point** that depends on external systems.

```python
import asyncio

async def read_sensor(name: str, delay_s: float) -> str:
    await asyncio.sleep(delay_s)
    return f"{name}: ok"

async def main() -> None:
    try:
        async with asyncio.timeout(0.2):                  # Python 3.11+
            results = await asyncio.gather(
                read_sensor("imu", 0.05),
                read_sensor("lidar", 1.0),               # too slow
            )
            print(results)
    except TimeoutError:
        print("sensor group timed out; entering degraded mode")

asyncio.run(main())
```

**Output**

```plaintext
sensor group timed out; entering degraded mode
```

[Unverified] `asyncio.timeout` requires Python 3.11 or later; older versions use `asyncio.wait_for`. When one task in a gather fails, behavior toward the remaining tasks depends on parameters and version, so prefer structured constructs such as task groups where available and verify cancellation semantics.

### Idempotency and Exactly-Once Illusions

Retries and duplicate deliveries mean the same command can arrive more than once. Make handlers **idempotent** by design.

```python
class CommandProcessor:
    def __init__(self) -> None:
        self._seen: dict[str, str] = {}

    def handle(self, command_id: str, action) -> str:
        if command_id in self._seen:
            return self._seen[command_id]      # duplicate: return prior result, do nothing
        result = action()
        self._seen[command_id] = result
        return result

p = CommandProcessor()
count = {"n": 0}
def start_mission() -> str:
    count["n"] += 1
    return "started"

print(p.handle("cmd-1", start_mission), p.handle("cmd-1", start_mission), count["n"])
```

**Output**

```plaintext
started started 1
```

[Inference] In unreliable networks, "exactly once" delivery is generally achieved by at-least-once delivery combined with idempotent processing, not by the transport alone.

### Testing Error Handling

Failure paths are the least exercised code and the most consequential. Test them deliberately.

| Technique | Purpose |
| --- | --- |
| Unit tests of each error branch | Verify specific exceptions and results |
| Fault injection | Force timeouts, corrupt data, and device faults in simulation |
| Chaos and soak testing | Random failures over long runs to expose leaks and state corruption |
| Hardware-in-the-loop fault scenarios | Unplug cables, cut power to a sensor, inject bus errors |
| Property-based tests | Random inputs never produce uncaught exceptions at boundaries or unsafe outputs |
| Recovery tests | After a fault and reset, the system returns to a correct operational state |
| Timing tests | Fault reaction completes within the required time budget |

```python
import unittest

class FlakySensor:
    def __init__(self, failures: int) -> None:
        self.failures = failures
    def read(self, timeout_s: float) -> float:
        if self.failures > 0:
            self.failures -= 1
            raise SensorTimeout("flaky", timeout_s)
        return 1.0

class TestErrorHandling(unittest.TestCase):
    def test_retry_recovers_from_transient_failures(self):
        s = FlakySensor(failures=2)
        value = retry(lambda: s.read(0.1), attempts=4, sleep=lambda _: None)
        self.assertEqual(value, 1.0)

    def test_retry_gives_up_after_limit(self):
        s = FlakySensor(failures=10)
        with self.assertRaises(SensorTimeout):
            retry(lambda: s.read(0.1), attempts=3, sleep=lambda _: None)

    def test_latched_fault_blocks_start(self):
        m = Machine()
        m.raise_fault("E1", "test")
        with self.assertRaises(RobotError):
            m.start()

    def test_validation_rejects_stale_data(self):
        with self.assertRaises(ValueError):
            accept_reading({"value": 1.0, "stamp_s": 0.0}, now_s=10.0)

if __name__ == "__main__":
    unittest.main()
```

Inject clocks and sleep functions so retry, timeout, and watchdog behavior is tested deterministically without real waiting.

### Pattern Selection Guide

| Symptom | Consider |
| --- | --- |
| Failures silently ignored | Result types, narrow exception handling, logging discipline |
| Hang when a device stops responding | Timeouts, watchdogs |
| Occasional network or bus glitches | Retry with backoff and jitter (idempotent operations only) |
| Repeated calls to a dead dependency slow everything | Circuit breaker, bulkhead |
| One sensor loss halts the whole system | Fallback, graceful degradation with tightened limits |
| Robot restarts unexpectedly after a fault clears | Fault latching with deliberate reset |
| Multi-step physical operation fails midway | Compensating actions (saga-style) |
| Cannot diagnose field failures | Structured logging, correlation IDs, black-box recorder |
| Duplicate commands from retries | Idempotency keys |
| Flapping fault alarms | Debounce and hysteresis |

### Common Pitfalls

- **Swallowing exceptions** (`except: pass`) or catching overly broad types, hiding defects.
- **Log-and-rethrow at every layer,** producing duplicate log entries and noise.
- **Using exceptions for expected control flow** in hot paths.
- **Retrying non-idempotent or unsafe operations,** such as repeated motion or dispensing commands.
- **Unbounded retries or waits,** which convert a fault into an indefinite stall.
- **Returning error codes that callers ignore,** especially in languages without enforced checks.
- **Recovering from programmer errors** instead of failing fast; corrupted state may make "recovery" more dangerous than stopping.
- **Continuing after sensor loss** as if the last value were still valid; stale data is a hazard.
- **Self-clearing latched faults,** allowing unexpected restart of motion.
- **Cleanup that can itself fail** (a `finally` block that raises) masking the original error; keep cleanup minimal and guard it.
- **Inconsistent error semantics across modules,** for example one layer returning `None` on failure and another raising.
- **Leaking sensitive details** through error messages exposed to external users.
- **Treating software error handling as the safety mechanism;** certified, independent safety functions remain required where hazards exist.
- **Never testing failure paths,** so the first real execution happens in production.

### Design Checklist

| Area | Question |
| --- | --- |
| Taxonomy | Are bugs, expected failures, invalid input, and hardware faults distinguished? |
| Signaling | Is one consistent mechanism used per layer, with typed, structured errors? |
| Boundaries | Is all external input validated for type, range, and freshness? |
| Handling level | Is each error handled at the lowest layer with enough context? |
| Cleanup | Does every path release resources and reach a defined safe state? |
| Timeouts | Does every blocking call have a bounded wait? |
| Retries | Are retries bounded, jittered, and limited to idempotent operations? |
| Isolation | Are circuit breakers and bulkheads protecting shared resources? |
| Degradation | Are fallback modes defined, visible, and coupled to tighter limits? |
| Faults | Do serious faults latch, and is reset deliberate and authorized? |
| Watchdogs | Are software and hardware watchdogs in place with defined reactions? |
| Observability | Are errors logged once, with codes, context, and correlation IDs? |
| Operator guidance | Do messages say what happened, why, and what to do? |
| Testing | Are failure paths exercised through fault injection and hardware-in-the-loop tests? |
| Safety boundary | Are certified safety functions independent of application error handling? |

**Conclusion**

Error handling patterns turn failure from an accident into a designed behavior. Classifying failures separates bugs to be exposed from environmental conditions to be absorbed; typed exceptions and Result values keep failures visible and carry context; boundary validation stops bad data at the door; and timeouts, bounded retries, circuit breakers, bulkheads, and fallbacks contain transient problems without cascading. In robotics and automation, the additional obligations are defined safe states, latched faults with deliberate reset, compensating actions for partially completed physical operations, watchdogs, and plausibility checking of sensor data, all verified through fault injection and hardware-in-the-loop testing, and all layered beneath independent, certified safety functions rather than standing in for them.

**Related Topics**

- Design by Contract and Fail-Fast Design
- Exception Handling Semantics in C++, Python, Java, and Rust
- Result and Option Types, Railway-Oriented Programming
- Resilience Patterns: Circuit Breaker, Bulkhead, Retry, Timeout
- Saga and Compensating Transaction Patterns
- Watchdog Timers and Heartbeat Monitoring
- Fault Detection, Isolation, and Recovery (FDIR)
- Functional Safety Standards (IEC 61508, ISO 13849, ISO 10218)
- Failure Mode and Effects Analysis (FMEA) and Fault Tree Analysis
- Structured Concurrency and Cancellation
- Chaos Engineering and Fault Injection Testing
- Structured Logging, Tracing, and Black-Box Recording
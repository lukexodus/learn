## Interface Definition and Component Contracts


### Overview

An **interface** is the boundary through which a component offers services to, or requests services from, its environment. A **component contract** is the complete, explicit agreement governing that boundary: not only the syntactic shape of operations and messages, but also their meaning, timing, threading, error behavior, resource use, quality of service, and evolution rules. Interfaces answer *"what can be called or sent?"*; contracts answer *"what may each side assume, and what must each side guarantee?"*

The ideas descend from several traditions:

- **Parnas' information hiding**: an interface reveals only what clients need and hides design decisions likely to change.
- **Design by Contract** (Bertrand Meyer): operations are specified by *preconditions*, *postconditions*, and *class invariants*, forming an obligation-and-benefit agreement between supplier and client.
- **Liskov Substitution Principle**: an implementation may replace another only if it honors the same contract (weaker preconditions, stronger or equal postconditions).
- **Interface Definition Languages (IDLs)**: technology-neutral notations (ROS 2 `.msg`/`.srv`/`.action`, Protocol Buffers, OMG IDL, OpenAPI, AsyncAPI, OPC UA information models) that describe interfaces independently of implementation language.

In robotics and automation, contracts carry physical stakes. A mismatch in units, coordinate frames, timing, or lifecycle assumptions compiles, links, and runs, yet moves a robot incorrectly. Contracts must therefore capture semantics (units, frames, sign conventions), timing (rates, deadlines, jitter), and failure behavior (what happens on stale data, lost connection, or invalid command) as first-class content.

**Key Points**

- An interface is the *shape*; a contract is the *shape plus behavior plus guarantees plus evolution rules*.
- A complete contract has several dimensions: syntactic, semantic, timing, threading, error handling, resource use, quality of service, security, and versioning.
- Preconditions bind the caller; postconditions and invariants bind the provider. Violating a precondition is the caller's fault; violating a postcondition is the provider's.
- IDLs and schemas make the syntactic part machine-checkable; the semantic, timing, and behavioral parts need explicit documentation and executable tests.
- Provided and required interfaces should be small, cohesive, and expressed in domain types with explicit units and frames.
- Contracts must be versioned, and changes classified as compatible or breaking; contract tests keep providers and consumers honest.
- Safety-relevant and real-time interfaces need contracts that are bounded and analyzable, verified by measurement on the target platform.

---

### Part 1: Interfaces

#### 1.1 Kinds of Interfaces

| Kind | Description | Robotics Example |
| --- | --- | --- |
| **Provided interface** | Services a component offers | `TrajectoryFollower.execute(trajectory)` |
| **Required interface** | Services a component depends on | `JointStateSource`, `MotorCommandSink` |
| **Operation (call) interface** | Functions or methods invoked by clients | `move_to(pose)` |
| **Message (data) interface** | Typed messages on channels | `JointState` on `/joint_states` |
| **Event interface** | Notifications of state changes | `EStopTriggered`, `GraspCompleted` |
| **Stream interface** | Continuous sequence of values | LiDAR scan stream |
| **Action / long-running interface** | Goal, feedback, result, cancel | `NavigateToPose` |
| **Configuration interface** | Externally settable parameters | Gains, limits, frame names |
| **Lifecycle interface** | Managed state transitions | `configure`, `activate`, `deactivate` |
| **Diagnostic interface** | Health and status reporting | Heartbeat, error counters |
| **Hardware interface** | Electrical/protocol boundary | EtherCAT PDO mapping, CAN frames |
| **Human interface** | UI or operator boundary | Teach pendant, dashboard |

#### 1.2 Interface Structure

```mermaid
flowchart LR
    CLIENT["Client Component"] -->|uses| PI
    subgraph Component["Component: TrajectoryFollower"]
        PI["Provided Interface: execute(trajectory), cancel()"]
        IMPL["Hidden Implementation"]
        RI1["Required Interface: JointStateSource"]
        RI2["Required Interface: MotorCommandSink"]
        PI --> IMPL
        IMPL --> RI1
        IMPL --> RI2
    end
    RI1 -->|bound to| P1["Provider: State Estimator"]
    RI2 -->|bound to| P2["Provider: Motor Driver"]
```

#### 1.3 Qualities of a Good Interface

| Quality | Guidance |
| --- | --- |
| **Cohesive** | All operations relate to one purpose (interface segregation) |
| **Minimal** | Expose only what clients need; every addition is a permanent commitment |
| **Intention-revealing** | Operation names describe *what*, not *how* (`move_to_pose`, not `set_motor3_torque`) |
| **Implementation-independent** | No vendor types, middleware classes, or storage details leak through |
| **Explicit** | No hidden inputs (globals, singletons, ambient time) |
| **Typed and unit-safe** | Domain types with units and frames encoded in names or types |
| **Hard to misuse** | Illegal states are unrepresentable where possible |
| **Stable** | Designed for evolution; additive change is easy |
| **Testable** | Can be substituted with fakes and simulators |
| **Coarse enough for remote use** | Avoid chatty fine-grained calls across process or network boundaries |

#### 1.4 Interface Granularity

| Too Fine | Too Coarse |
| --- | --- |
| Many round trips, high latency | Large interfaces forcing clients to depend on unused operations |
| Fragile call sequences with temporal coupling | Hard to substitute or mock |
| Overhead in serialization and scheduling | Multiple reasons to change |

Rule of thumb: fine-grained inside a component, coarse-grained across process or network boundaries, and segregated by client role everywhere.

---

### Part 2: The Anatomy of a Component Contract

#### 2.1 Contract Dimensions

| Dimension | Question Answered | Robotics Example |
| --- | --- | --- |
| **Syntactic** | What operations, messages, fields, and types exist? | `Pose` has seven `double` fields |
| **Semantic** | What does each operation mean? What are pre- and postconditions? | `move_to` requires a reachable pose; postcondition is a stopped arm at target within tolerance |
| **Units and frames** | What units, frames, sign and angle conventions apply? | Meters, radians, `base_link`, right-handed frame |
| **Timing** | What rate, latency, deadline, and jitter apply? | Publishes at ≥ 500 Hz; call returns within a bound |
| **Threading and reentrancy** | Who may call, from which threads, concurrently? | Thread-safe; callable from real-time threads |
| **Error handling** | What failures occur and how are they reported? | Returns `StaleData`; never throws in the hot path |
| **Resource use** | Are allocation, blocking, or I/O permitted? | No dynamic allocation; non-blocking |
| **Lifecycle** | In which states are operations valid? | Only valid in `Active` state |
| **Quality of Service** | Reliability, ordering, history, durability | Reliable, keep-last 10, transient-local |
| **Ordering and idempotency** | Are calls repeatable? What ordering is guaranteed? | `set_target` is idempotent |
| **Safety** | Failure modes, safe states, independence claims | Loss of heartbeat triggers safe stop |
| **Security** | Authentication, authorization, integrity | Only fleet service may publish commands |
| **Versioning** | How does the interface evolve? | Semantic versioning; additive changes only within a major version |
| **Non-functional guarantees** | Throughput, accuracy, availability | Position accuracy of ±0.5 mm |

#### 2.2 Design by Contract Vocabulary

| Term | Meaning | Who Is Responsible |
| --- | --- | --- |
| **Precondition** | What must be true before an operation is invoked | Caller |
| **Postcondition** | What the operation guarantees on completion | Provider |
| **Invariant** | Condition always true of the component's observable state | Provider |
| **Rely condition / assumption** | Assumptions about the environment (for example, clock accuracy) | Environment or integrator |
| **Guarantee** | Behavior promised given assumptions hold | Provider |
| **Exceptional postcondition** | What is guaranteed when the operation fails | Provider |

Assume/guarantee reasoning underpins compositional verification: if each component meets its guarantee under its assumptions, and each assumption is discharged by another component's guarantee, the composition is correct with respect to the specified properties.

#### 2.3 Behavioral Subtyping (Substitutability)

For an implementation *B* to substitute for an interface *A* without breaking clients:

- **Preconditions** of *B* must be equal to or weaker than those of *A* (accept at least as much).
- **Postconditions** of *B* must be equal to or stronger than those of *A* (promise at least as much).
- **Invariants** of *A* must be preserved.
- **Timing and resource bounds** of *B* must not be worse than those of *A*.

**Example: A substitutability violation**

```python
from abc import ABC, abstractmethod


class MotorCommandPort(ABC):
    @abstractmethod
    def set_velocity(self, rad_s: float) -> None:
        """Precondition: |rad_s| <= 10.0.
        Postcondition: command accepted or ValueError raised; never blocks."""


class WellBehavedMotor(MotorCommandPort):
    def set_velocity(self, rad_s: float) -> None:
        if abs(rad_s) > 10.0:
            raise ValueError("out of range")
        # non-blocking write


class BadMotor(MotorCommandPort):
    def set_velocity(self, rad_s: float) -> None:
        if abs(rad_s) > 5.0:            # stronger precondition: rejects valid input
            raise ValueError("out of range")
        import time
        time.sleep(0.05)                # violates the "never blocks" postcondition
```

`BadMotor` strengthens the precondition and breaks the timing guarantee, so a client written against `MotorCommandPort` may fail at runtime even though the code type-checks.

---

### Part 3: Interface Definition Languages and Schemas

#### 3.1 Why Use an IDL

| Benefit | Explanation |
| --- | --- |
| **Single source of truth** | Interface defined once; code generated for each language |
| **Language neutrality** | C++ controller and Python planner share one definition |
| **Machine-checkable syntax** | Tooling detects incompatible changes |
| **Documentation** | Comments and annotations travel with the definition |
| **Serialization** | Wire format derived from the schema |
| **Contract-first workflow** | Provider and consumer teams develop in parallel |

Limitation: an IDL captures structure, not behavior. Semantics, timing, and error behavior still need documentation and tests.

#### 3.2 Common Contract Technologies

| Technology | Definition Format | Typical Use |
| --- | --- | --- |
| **ROS 2 interfaces** | `.msg`, `.srv`, `.action` | Topics, services, actions between nodes |
| **Protocol Buffers / gRPC** | `.proto` | Typed RPC and streaming between services |
| **OMG IDL (DDS)** | `.idl` | DDS-based data-centric systems |
| **OpenAPI** | YAML/JSON | REST/HTTP APIs |
| **AsyncAPI** | YAML/JSON | Event-driven and message-broker APIs |
| **JSON Schema / Avro** | JSON | Event and data payload validation |
| **OPC UA information model** | NodeSet XML | Industrial machine interfaces |
| **Language-level interfaces** | Abstract classes, protocols, traits, concepts | In-process component boundaries |
| **C headers with ABI stability** | `.h` files | Plugin and driver boundaries |

#### 3.3 ROS 2 Interface Definitions

**Example: A message with documented units and frames (`JointTarget.msg`)**

```text
# Target for a single joint.
# Frame: not applicable (joint space).
std_msgs/Header header        # stamp = time the target was computed
string joint_name
float64 position_rad          # radians, within joint limits
float64 max_velocity_rad_s    # radians per second, > 0
```

**Example: A service (`SetSpeedLimit.srv`)**

```text
# Request: set the maximum Cartesian speed.
float64 limit_mps             # meters per second, in (0, 1.5]
---
# Response
bool accepted
string reason                 # empty when accepted
```

**Example: An action (`FollowTrajectory.action`)**

```text
# Goal
trajectory_msgs/JointTrajectory trajectory
float64 goal_tolerance_rad
---
# Result
int32 error_code              # 0 = SUCCESS, see constants below
string error_string
---
# Feedback
float64 progress_fraction     # in [0, 1]
float64 max_tracking_error_rad
```

#### 3.4 Protocol Buffers with Compatibility Discipline

**Example**

```protobuf
syntax = "proto3";

package robot.motion.v1;

message Pose {
  double x_m = 1;
  double y_m = 2;
  double z_m = 3;
  double qx = 4;
  double qy = 5;
  double qz = 6;
  double qw = 7;
  string frame_id = 8;      // e.g. "base_link"
}

message MoveRequest {
  string request_id = 1;    // idempotency key
  Pose target = 2;
  double max_speed_mps = 3; // must be in (0, 1.5]
  reserved 4;               // removed field: never reuse the number
  reserved "legacy_mode";
}

message MoveResponse {
  enum Status {
    STATUS_UNSPECIFIED = 0;
    ACCEPTED = 1;
    REJECTED = 2;
  }
  Status status = 1;
  string reason = 2;
}

service MotionService {
  rpc MoveToPose (MoveRequest) returns (MoveResponse);
}
```

Compatibility rules (verify against the current Protocol Buffers documentation): never change the field number or type of an existing field, reserve removed numbers and names, add new fields with new numbers, and give enums an explicit zero "unspecified" value.

#### 3.5 Language-Level Interfaces in Python and C++

**Example: A Python interface with a documented contract**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Optional


@dataclass(frozen=True)
class JointState:
    stamp_s: float                 # seconds, monotonic clock
    position_rad: tuple            # radians, one entry per joint
    velocity_rad_s: tuple          # radians per second


class JointStateSource(ABC):
    """Provided interface: latest measured joint state.

    Preconditions:
        - Component is Active.
    Postconditions:
        - Returns a state with stamp_s <= now, or None if no sample has
          been received within stale_after_s.
    Timing:
        - Updated at >= 500 Hz; latest() completes in <= 20 microseconds.
    Threading:
        - Thread-safe; callable from real-time threads.
    Errors:
        - Never raises for normal data loss; returns None instead.
    """

    @abstractmethod
    def latest(self) -> Optional[JointState]: ...
```

**Example: A C++ interface expressed as a concept (no virtual dispatch)**

```cpp
#include <array>
#include <concepts>

struct JointCommand { std::array<double, 6> position_rad; };

template <typename T>
concept MotorPort = requires(T t, const JointCommand& c) {
    { t.write(c) } noexcept;   // contract: non-throwing, non-blocking
};

template <MotorPort Motors>
class ServoLoop {
public:
    explicit ServoLoop(Motors& m) : motors_(m) {}
    void step(const JointCommand& c) noexcept { motors_.write(c); }
private:
    Motors& motors_;
};
```

The concept documents and enforces the syntactic and `noexcept` parts at compile time; timing and semantics still require documentation and tests.

---

### Part 4: Specifying Semantics

#### 4.1 Units, Frames, and Conventions

Semantic mismatches are the most dangerous contract failures in robotics because they are silent.

| Convention | Specify |
| --- | --- |
| **Units** | SI units by default; encode in names (`speed_mps`, `angle_rad`) or types |
| **Coordinate frames** | Named frames (`base_link`, `tool0`, `map`); direction of transform |
| **Handedness and axes** | Right-handed, x forward, z up (or the applicable convention) |
| **Angle wrapping** | Range, for example [−π, π) |
| **Quaternion order** | (x, y, z, w) or (w, x, y, z) |
| **Time base** | Monotonic vs. wall clock; which clock produced a timestamp |
| **Sign conventions** | Positive rotation direction, positive force direction |
| **Reference for "zero"** | Joint zero, encoder offsets, calibration source |

**Example: Type-level unit safety**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Meters:
    value: float

    def __add__(self, other: "Meters") -> "Meters":
        return Meters(self.value + other.value)


@dataclass(frozen=True)
class Millimeters:
    value: float

    def to_meters(self) -> Meters:
        return Meters(self.value / 1000.0)


def set_gripper_opening(opening: Meters) -> None:
    print(f"opening = {opening.value} m")


set_gripper_opening(Millimeters(35.0).to_meters())
```

**Output**

```text
opening = 0.035 m
```

Passing `Millimeters` directly to `set_gripper_opening` would be flagged by a static type checker, turning a silent semantic mismatch into a detectable error.

#### 4.2 Preconditions, Postconditions, and Invariants in Code

**Example: Executable contract checks**

```python
class ContractViolation(Exception):
    pass


def requires(cond, msg):
    if not cond:
        raise ContractViolation(f"precondition failed: {msg}")


def ensures(cond, msg):
    if not cond:
        raise ContractViolation(f"postcondition failed: {msg}")


class SpeedLimiter:
    def __init__(self, limit_mps: float):
        requires(limit_mps > 0.0, "limit must be positive")
        self._limit = limit_mps

    def clamp(self, requested_mps: float) -> float:
        requires(requested_mps == requested_mps, "requested must not be NaN")
        out = max(-self._limit, min(self._limit, requested_mps))
        ensures(abs(out) <= self._limit, "output within limit")
        return out


lim = SpeedLimiter(1.0)
print(lim.clamp(2.5))
try:
    lim.clamp(float("nan"))
except ContractViolation as e:
    print(e)
```

**Output**

```text
1.0
precondition failed: requested must not be NaN
```

Contract checks can be enabled in development and test builds and reduced or removed in production hot paths; the decision requires measurement, and safety-relevant checks are often retained deliberately.

#### 4.3 Error Semantics

| Approach | Description | Suitable For |
| --- | --- | --- |
| **Exceptions** | Non-local error propagation | Non-real-time code with clear handling boundaries |
| **Result / status types** | Explicit success-or-error return values | Real-time paths, cross-language boundaries |
| **Error codes with enumerations** | Stable numeric codes in the interface | Message and RPC interfaces |
| **Out-of-band diagnostics** | Error reported on a diagnostic channel | Continuous streams |
| **Fail-safe defaults** | Defined safe behavior on any error | Actuator interfaces |

Contracts should classify errors: *caller errors* (precondition violations), *transient errors* (retry may succeed), *permanent errors*, and *provider faults* (internal failure). Each class has a documented response.

**Example: Result type with explicit error categories**

```python
from dataclasses import dataclass
from enum import Enum
from typing import Generic, Optional, TypeVar

T = TypeVar("T")


class ErrorKind(Enum):
    INVALID_ARGUMENT = "invalid_argument"   # caller error; do not retry
    UNAVAILABLE = "unavailable"             # transient; retry with backoff
    FAULT = "fault"                         # provider fault; escalate


@dataclass(frozen=True)
class Result(Generic[T]):
    value: Optional[T] = None
    error: Optional[ErrorKind] = None
    detail: str = ""

    @property
    def ok(self) -> bool:
        return self.error is None


def read_gripper_force(sensor_ready: bool) -> Result[float]:
    if not sensor_ready:
        return Result(error=ErrorKind.UNAVAILABLE, detail="sensor warming up")
    return Result(value=12.5)


print(read_gripper_force(False))
print(read_gripper_force(True))
```

**Output**

```text
Result(value=None, error=<ErrorKind.UNAVAILABLE: 'unavailable'>, detail='sensor warming up')
Result(value=12.5, error=None, detail='')
```

---

### Part 5: Timing, Threading, and Resource Contracts

#### 5.1 Timing Contracts

| Element | Description | Example |
| --- | --- | --- |
| **Period / rate** | Nominal update frequency | 1 kHz control cycle |
| **Deadline** | Latest acceptable completion time | Response within 10 ms of request |
| **Latency bound** | Maximum delay from input to output | Sensor-to-command ≤ 5 ms |
| **Jitter bound** | Permitted variation of period | ≤ 50 µs |
| **Staleness** | Age after which data is invalid | Joint state older than 5 ms is stale |
| **Worst-case execution time (WCET)** | Upper bound on computation | Analyzed or measured with margin |
| **Timeout** | Client-side wait limit | 200 ms for a service call |

All figures above are illustrative; real values derive from hazard analysis and measurement on the target platform, and behavior may vary across hardware, operating system, and middleware versions.

#### 5.2 Threading Contracts

Document, for every operation:

- Which **threads or executors** may call it.
- Whether it is **thread-safe**, **reentrant**, or requires external synchronization.
- Whether callbacks are invoked on the caller's thread or a provider-owned thread.
- Whether it may **block**, and for how long.
- Lock ordering, if locks are exposed.

**Example: A thread-safe latest-value holder**

```python
import threading
from typing import Optional


class LatestValue:
    """Contract: set() and get() are thread-safe. get() never blocks longer
    than the lock hold time. Returns None until the first set()."""

    def __init__(self):
        self._lock = threading.Lock()
        self._value = None

    def set(self, value) -> None:
        with self._lock:
            self._value = value

    def get(self) -> Optional[object]:
        with self._lock:
            return self._value


lv = LatestValue()
print(lv.get())
lv.set(3.14)
print(lv.get())
```

**Output**

```text
None
3.14
```

On hard real-time threads, a lock-free or bounded mechanism replaces the mutex, and the contract states this explicitly.

#### 5.3 Resource Contracts

| Resource | Contract Statement |
| --- | --- |
| **Memory** | Allocates only at configuration time; none in the cyclic path |
| **CPU** | Bounded execution per cycle |
| **I/O** | No file or network I/O in real-time callbacks |
| **Ownership** | Who owns and frees buffers passed across the interface |
| **Lifetime** | How long a returned reference or pointer remains valid |
| **Bandwidth** | Maximum message size and rate |

---

### Part 6: Lifecycle and Protocol Contracts

#### 6.1 State-Dependent Operations

Many robot components are valid only in certain states. The contract should be a state machine rather than an unordered list of operations.

```mermaid
stateDiagram-v2
    [*] --> Unconfigured
    Unconfigured --> Inactive : configure()
    Inactive --> Active : activate()
    Active --> Inactive : deactivate()
    Inactive --> Unconfigured : cleanup()
    Active --> Error : fault
    Error --> Unconfigured : reset()
    note right of Active
        execute() and cancel() valid only here
    end note
```

| Operation | Valid States | Behavior in Other States |
| --- | --- | --- |
| `configure()` | Unconfigured | Returns `WRONG_STATE` |
| `activate()` | Inactive | Returns `WRONG_STATE` |
| `execute(traj)` | Active | Rejected with `NOT_ACTIVE` |
| `cancel()` | Active | Idempotent no-op elsewhere |

**Example: Enforcing a state-dependent contract**

```python
from enum import Enum, auto


class State(Enum):
    UNCONFIGURED = auto()
    INACTIVE = auto()
    ACTIVE = auto()


class WrongState(Exception):
    pass


class Follower:
    def __init__(self):
        self.state = State.UNCONFIGURED

    def configure(self):
        self._expect(State.UNCONFIGURED)
        self.state = State.INACTIVE

    def activate(self):
        self._expect(State.INACTIVE)
        self.state = State.ACTIVE

    def execute(self, trajectory):
        self._expect(State.ACTIVE)
        return f"executing {len(trajectory)} waypoints"

    def _expect(self, required):
        if self.state != required:
            raise WrongState(f"need {required.name}, in {self.state.name}")


f = Follower()
try:
    f.execute([1, 2, 3])
except WrongState as e:
    print("rejected:", e)
f.configure()
f.activate()
print(f.execute([1, 2, 3]))
```

**Output**

```text
rejected: need ACTIVE, in UNCONFIGURED
executing 3 waypoints
```

#### 6.2 Protocol Contracts (Interaction Order)

Contracts may constrain *sequences* of calls, not just individual calls (for example, "`open` before `read`", "goal, then feedback, then exactly one result"). Sequence diagrams and state machines document these; session types and typestate patterns can enforce them in some languages.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Action Server
    C->>S: send_goal(trajectory)
    S-->>C: goal_accepted
    loop while executing
        S-->>C: feedback(progress)
    end
    alt completes
        S-->>C: result(SUCCESS)
    else canceled
        C->>S: cancel_goal()
        S-->>C: result(CANCELED)
    end
```

---

### Part 7: Quality of Service in Message Contracts

Publish/subscribe contracts include delivery semantics. In ROS 2 (built on DDS concepts), QoS policies are part of the interface: publisher and subscriber policies must be compatible, and incompatible pairings can result in no communication. Confirm exact defaults and semantics for the ROS 2 distribution and middleware in use.

| Policy | Contract Meaning |
| --- | --- |
| **Reliability** | Best effort vs. reliable delivery |
| **Durability** | Whether late joiners receive prior samples |
| **History and depth** | Samples retained per topic |
| **Deadline** | Expected maximum interval between samples |
| **Lifespan** | Age after which a sample is discarded |
| **Liveliness** | How publisher failure is detected |

**Example: Documenting QoS per interface**

```yaml
interfaces:
  - topic: /joint_states
    type: sensor_msgs/msg/JointState
    rate_hz: ">= 500"
    qos: { reliability: best_effort, durability: volatile, history: keep_last, depth: 5 }
    stale_after_ms: 5
  - topic: /joint_commands
    type: trajectory_msgs/msg/JointTrajectoryPoint
    qos: { reliability: reliable, durability: volatile, history: keep_last, depth: 10 }
  - topic: /safety/alarms
    type: robot_msgs/msg/Alarm
    qos: { reliability: reliable, durability: transient_local, history: keep_last, depth: 20 }
```

---

### Part 8: Versioning and Evolution

#### 8.1 Compatibility Classification

| Change | Compatibility | Guidance |
| --- | --- | --- |
| Add optional field with default | Backward compatible | Consumers ignore unknown fields |
| Add new operation or message type | Backward compatible | Existing clients unaffected |
| Add enum value | Potentially breaking | Consumers must handle unknown values |
| Remove or rename field or operation | Breaking | Deprecate, then remove in a major version |
| Change unit, frame, or meaning | Breaking (and dangerous) | Introduce a new field or new interface version |
| Tighten a precondition | Breaking | Clients that were valid become invalid |
| Loosen a postcondition or worsen timing | Breaking | Clients relying on guarantees fail |
| Loosen a precondition | Compatible | Accepts more inputs |
| Strengthen a postcondition | Compatible | Promises more |

#### 8.2 Versioning Strategies

| Strategy | Description |
| --- | --- |
| **Semantic versioning** | `MAJOR.MINOR.PATCH`; major for breaking, minor for additive, patch for fixes |
| **Version in name or path** | `robot.motion.v1`, `/v1/robots` |
| **Parallel versions** | Provide `v1` and `v2` simultaneously during migration |
| **Adapters** | Translate between versions at the boundary |
| **Feature negotiation** | Peers exchange supported capabilities at connection time |
| **Deprecation policy** | Announce, mark, monitor usage, retire with a schedule |

#### 8.3 Postel's Law and Tolerant Readers

Being "conservative in what you send, liberal in what you accept" supports evolution: consumers ignore unknown fields and tolerate additions. For safety-relevant commands, tolerance must not extend to accepting ambiguous or out-of-range input; validate strictly at the boundary.

**Example: A tolerant reader with strict validation of critical fields**

```python
def parse_speed_command(payload: dict) -> float:
    if "speed_mps" not in payload:
        raise ValueError("missing required field speed_mps")
    speed = float(payload["speed_mps"])
    if not (0.0 <= speed <= 1.5):
        raise ValueError("speed_mps out of range [0, 1.5]")
    # unknown extra fields are ignored (tolerant reader)
    return speed


print(parse_speed_command({"speed_mps": 0.8, "future_field": "ignored"}))
try:
    parse_speed_command({"speed_mps": 9.0})
except ValueError as e:
    print("rejected:", e)
```

**Output**

```text
0.8
rejected: out of range [0, 1.5]
```

#### 8.4 Detecting Breaking Changes Automatically

A simple schema-diff check can gate merges in continuous integration. Production teams use dedicated tools (for example, `buf breaking` for Protocol Buffers, or OpenAPI diff tools); the sketch shows the idea.

```python
def breaking_changes(old_fields: dict, new_fields: dict):
    """fields: {name: (type, required)}"""
    problems = []
    for name, (typ, required) in old_fields.items():
        if name not in new_fields:
            problems.append(f"removed field: {name}")
        elif new_fields[name][0] != typ:
            problems.append(f"type changed: {name} {typ} -> {new_fields[name][0]}")
    for name, (typ, required) in new_fields.items():
        if name not in old_fields and required:
            problems.append(f"new required field: {name}")
    return problems


old = {"x_m": ("double", True), "y_m": ("double", True)}
new = {"x_m": ("float", True), "z_m": ("double", True)}
for p in breaking_changes(old, new):
    print(p)
```

**Output**

```text
removed field: y_m
type changed: x_m double -> float
new required field: z_m
```

---

### Part 9: Verifying Contracts

#### 9.1 Contract Verification Approaches

| Approach | What It Verifies | Notes |
| --- | --- | --- |
| **Static typing and IDL compilation** | Syntactic conformance | Cheapest; catches structural errors |
| **Runtime assertions** | Pre/postconditions and invariants | Enable in test; selectively in production |
| **Contract test suite** | Any implementation honors the interface | Reused across real, simulated, and fake providers |
| **Consumer-driven contract tests** | Providers satisfy what consumers actually use | Consumers publish expectations; providers verify in CI |
| **Property-based testing** | Invariants over generated inputs | Finds edge cases in semantics |
| **Timing measurement** | Rate, latency, jitter, deadlines | On target hardware, with percentiles |
| **Fault injection** | Error and degraded-mode behavior | Drop, delay, duplicate, reorder, crash |
| **Formal methods / model checking** | Protocol and state-machine properties | Used for high-integrity parts |
| **Static analysis** | Threading, ownership, resource-use rules | Compiler warnings, linters, analyzers |

#### 9.2 A Reusable Contract Test Suite

**Example: One suite, many implementations**

```python
def joint_state_source_contract(make_source):
    src = make_source()
    state = src.latest()
    # Contract: returns None or a well-formed JointState
    if state is not None:
        assert len(state.position_rad) == len(state.velocity_rad_s)
        assert state.stamp_s >= 0.0
    # Contract: repeated calls never raise
    for _ in range(100):
        src.latest()


class FakeSource(JointStateSource):
    def latest(self):
        return JointState(1.0, (0.0, 0.5), (0.0, 0.1))


joint_state_source_contract(FakeSource)
print("contract passed for FakeSource")
```

**Output**

```text
contract passed for FakeSource
```

The same function should be run against the simulator-backed, replay-backed, and hardware-backed implementations, which helps ensure substitutability.

#### 9.3 Property-Based Contract Test

**Example (using the `hypothesis` library)**

```python
from hypothesis import given, strategies as st


def clamp(requested: float, limit: float) -> float:
    return max(-limit, min(limit, requested))


@given(st.floats(allow_nan=False, allow_infinity=False, min_value=-1e6, max_value=1e6),
       st.floats(min_value=0.01, max_value=10.0))
def test_clamp_postcondition(requested, limit):
    out = clamp(requested, limit)
    assert -limit <= out <= limit
    if abs(requested) <= limit:
        assert out == requested   # identity inside the limit


test_clamp_postcondition()
print("property holds")
```

**Output**

```text
property holds
```

#### 9.4 Consumer-Driven Contracts

```mermaid
flowchart LR
    C["Consumer Team: Planner"] -->|publishes expectations| PACT["Contract Repository"]
    PACT -->|verified against| P["Provider CI: Motion Service"]
    P -->|pass or fail| GATE["Merge / Release Gate"]
    C -->|runs against provider stub| STUB["Generated Stub"]
```

Consumers record the interactions they depend on; providers replay them in CI. A failing verification blocks the provider's release before consumers break in the field.

#### 9.5 Runtime Contract Monitoring

Monitors observe an interface in operation and flag violations.

**Example: A timing and staleness monitor**

```python
class TopicMonitor:
    def __init__(self, min_rate_hz: float, stale_after_s: float):
        self.max_period = 1.0 / min_rate_hz
        self.stale_after = stale_after_s
        self.last_t = None
        self.violations = []

    def on_sample(self, t: float):
        if self.last_t is not None and (t - self.last_t) > self.max_period:
            self.violations.append(f"period {t - self.last_t:.4f}s exceeds {self.max_period:.4f}s")
        self.last_t = t

    def is_stale(self, now: float) -> bool:
        return self.last_t is None or (now - self.last_t) > self.stale_after


m = TopicMonitor(min_rate_hz=500.0, stale_after_s=0.005)
for t in [0.000, 0.002, 0.004, 0.0095]:
    m.on_sample(t)
print(m.violations)
print(m.is_stale(now=0.0150))
```

**Output**

```text
['period 0.0055s exceeds 0.0020s']
True
```

---

### Part 10: Contracts at Different Architectural Boundaries

| Boundary | Typical Contract Form | Special Concerns |
| --- | --- | --- |
| **Function / class** | Signature plus documented pre/postconditions | Ownership, exceptions, thread-safety |
| **Library / package** | Public headers or API modules, semantic versioning | ABI stability, visibility rules |
| **Plugin / driver** | Stable abstract interface or C ABI | Binary compatibility, lifecycle, sandboxing |
| **Component / node** | Ports, topics, services, actions, parameters, lifecycle | QoS, timing, startup order |
| **Process** | IPC messages, shared memory layouts | Memory layout agreement, synchronization |
| **Service** | OpenAPI / gRPC contracts, SLOs | Timeouts, idempotency, retries, versioning |
| **Hardware / fieldbus** | Object dictionary, PDO mapping, register maps | Byte order, scaling, cycle time |
| **Real-time / safety boundary** | Narrow, bounded, analyzable interface | Independence, deterministic timing, fail-safe defaults |
| **Organizational (team) boundary** | Published contract plus service catalog | Ownership, change process, deprecation policy |

#### 10.1 Contracts for Hardware Drivers

A hardware abstraction contract isolates control logic from vendor specifics.

**Example: A driver port contract**

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
from typing import Tuple


@dataclass(frozen=True)
class DriveFeedback:
    position_rad: float
    velocity_rad_s: float
    torque_nm: float
    fault: bool


class JointDrive(ABC):
    """Abstraction over a servo drive.

    Units: radians, rad/s, newton-meters. Positive direction follows the
    joint axis by the right-hand rule.
    Lifecycle: enable() before command(); disable() must always be safe to call.
    Timing: command() and read() are non-blocking and complete within one
    control cycle.
    Errors: faults are reported via DriveFeedback.fault, not exceptions.
    Safe state: after disable() or a fault, torque output is zero.
    """

    @abstractmethod
    def enable(self) -> bool: ...

    @abstractmethod
    def disable(self) -> None: ...

    @abstractmethod
    def command(self, position_rad: float, max_torque_nm: float) -> None: ...

    @abstractmethod
    def read(self) -> DriveFeedback: ...
```

#### 10.2 Contracts for Safety-Related Interfaces

- Keep the interface **minimal and audited**, with few operations and few dependencies.
- Define **safe defaults**: the state assumed on loss of communication or invalid data.
- Specify **independence**: which inputs the safety function does not share with non-safety components.
- Specify **diagnostic coverage** and detection mechanisms (heartbeats, sequence counters, CRCs).
- Treat any unvalidated input as untrusted.

Safety standards (for example, ISO 13849, IEC 61508, ISO 10218) impose process, verification, and independence requirements that a well-written interface contract supports but does not satisfy on its own.

**Example: A heartbeat contract with fail-safe behavior**

```python
class SafeStopMonitor:
    """Contract: if no heartbeat arrives within timeout_s, output 'STOP'.
    Default (before first heartbeat) is 'STOP' (fail-safe)."""

    def __init__(self, timeout_s: float):
        self.timeout_s = timeout_s
        self.last = None

    def heartbeat(self, t: float):
        self.last = t

    def command(self, now: float) -> str:
        if self.last is None or (now - self.last) > self.timeout_s:
            return "STOP"
        return "RUN"


mon = SafeStopMonitor(timeout_s=0.1)
print(mon.command(0.0))
mon.heartbeat(0.0)
print(mon.command(0.05))
print(mon.command(0.30))
```

**Output**

```text
STOP
RUN
STOP
```

---

### Part 11: Documenting Contracts

#### 11.1 Interface Specification Template

```text
Interface: <Name> (v<major>.<minor>)
Purpose:       One sentence describing the capability.
Owner:         Team or role responsible.
Provided by:   Component(s).
Consumed by:   Known consumers.

Operations / Messages:
  <name>(<params>) -> <result>
    Semantics:      What it means.
    Preconditions:  What the caller must ensure.
    Postconditions: What the provider guarantees.
    Units/Frames:   Explicit units, frames, conventions.
    Errors:         Enumerated errors and recommended handling.
    Timing:         Rate, latency, deadline, jitter, timeout.
    Threading:      Callable from which threads; thread-safety.
    Resources:      Allocation, blocking, I/O rules.
    Idempotency:    Safe to retry? Deduplication key?

Lifecycle:      Valid states per operation.
QoS:            Reliability, durability, history, deadline.
Security:       Authentication and authorization requirements.
Safety:         Failure modes, safe state, independence claims.
Versioning:     Compatibility policy and deprecation status.
Examples:       Nominal and error-case examples.
Verification:   Contract tests, timing measurements, fault-injection tests.
```

#### 11.2 Interface Control Document (ICD)

For integration between teams or vendors, an **Interface Control Document** collects contracts into a formally reviewed artifact, covering physical connectors, electrical levels, protocols, message layouts, timing, and error handling. In multi-vendor robot cells, ICDs are frequently the primary integration deliverable.

#### 11.3 Keeping Documentation Consistent

- Generate documentation from IDL files and annotations so it cannot drift.
- Store contracts in version control next to the code.
- Review interface changes in the same pull request as the implementation.
- Link each operation to its contract tests.
- Record significant interface decisions in architecture decision records (ADRs).

---

### Part 12: Design Guidance and Patterns

| Guideline | Rationale |
| --- | --- |
| **Design contract-first** | Provider and consumer teams work in parallel; forces clarity |
| **Depend on abstractions** | Dependency inversion; the consumer owns the port it needs |
| **Prefer many small role-specific interfaces** | Interface segregation; easier substitution |
| **Use immutable value types across boundaries** | Avoids shared mutable state and thread hazards |
| **Make illegal states unrepresentable** | Enumerations, sum types, validated constructors |
| **Encode units and frames** | Prevents silent semantic errors |
| **Make time explicit** | Inject clocks; carry timestamps; specify staleness |
| **Design for failure** | Define behavior on loss, timeout, and invalid data |
| **Version from the beginning** | Retrofitting compatibility is costly |
| **Validate at the boundary** | Never trust callers for physically hazardous inputs |
| **Keep adapters thin** | Translate at the edge; keep core logic contract-driven |
| **Keep the hot path narrow** | Real-time interfaces use bounded, allocation-free calls |

#### 12.1 Consumer-Owned Interfaces (Ports)

The component that *needs* a capability should define the interface it requires; providers adapt to it. This inverts dependencies so high-level logic does not depend on low-level details.

```mermaid
flowchart LR
    subgraph Core["Planning Core"]
        LOGIC["Planning Logic"]
        PORT["Port: RobotModel (defined by core)"]
        LOGIC --> PORT
    end
    ADAPT1["Adapter: URDF Robot Model"] -.implements.-> PORT
    ADAPT2["Adapter: Vendor Kinematics SDK"] -.implements.-> PORT
```

#### 12.2 Validating at the Boundary

**Example: A command gateway that enforces contract preconditions**

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class MoveCommand:
    request_id: str
    x_m: float
    y_m: float
    max_speed_mps: float


WORKSPACE = {"x": (-1.0, 1.0), "y": (-1.0, 1.0)}
MAX_SPEED = 1.5


def validate(cmd: MoveCommand):
    errors = []
    if not cmd.request_id:
        errors.append("request_id required")
    if not (WORKSPACE["x"][0] <= cmd.x_m <= WORKSPACE["x"][1]):
        errors.append("x_m outside workspace")
    if not (WORKSPACE["y"][0] <= cmd.y_m <= WORKSPACE["y"][1]):
        errors.append("y_m outside workspace")
    if not (0.0 < cmd.max_speed_mps <= MAX_SPEED):
        errors.append("max_speed_mps outside (0, 1.5]")
    return errors


print(validate(MoveCommand("r1", 0.5, 0.2, 1.0)))
print(validate(MoveCommand("", 2.0, 0.2, 3.0)))
```

**Output**

```text
[]
['request_id required', 'x_m outside workspace', 'max_speed_mps outside (0, 1.5]']
```

---

### Part 13: Common Pitfalls and Antipatterns

- **Signature-only contracts**: documenting types but not semantics, timing, threading, or error behavior.
- **Undocumented units and frames**: silent mismatches between meters and millimeters, degrees and radians, or coordinate frames.
- **Leaky abstractions**: vendor error codes, middleware message types, or ORM objects appearing in interfaces.
- **Fat interfaces**: large interfaces forcing clients to depend on unused operations.
- **Chatty interfaces**: fine-grained calls across process or network boundaries.
- **Implicit temporal coupling**: required call order that is undocumented and unenforced.
- **Control flags and mode parameters** that change an operation's meaning (control coupling).
- **Shared mutable objects** passed across the boundary, creating hidden coupling and race conditions.
- **Substitutability violations**: implementations that strengthen preconditions or weaken postconditions.
- **Silent behavior changes**: altering semantics or timing without a version bump.
- **Unbounded or unspecified timing** on real-time paths.
- **Ambiguous error reporting**: mixing exceptions, return codes, and logs with no classification or retry guidance.
- **Trusting the caller**: no server-side validation of physically hazardous commands.
- **Incompatible QoS** between publisher and subscriber, causing silent loss of communication.
- **Contract rot**: documentation that no longer matches behavior because nothing verifies it.
- **Over-specification**: contracts that fix implementation details, blocking evolution.
- **Under-specification**: leaving behavior undefined so consumers depend on accidental implementation quirks (Hyrum's Law: with enough users, every observable behavior becomes depended upon).

---

### Part 14: Design Checklist

- [ ] Each interface has a one-sentence purpose, an owner, and a version.
- [ ] Operations are intention-revealing, cohesive, and role-specific.
- [ ] Syntax is defined in an IDL or typed interface and machine-checked.
- [ ] Every operation states preconditions, postconditions, and invariants.
- [ ] Units, frames, angle ranges, quaternion order, and time base are explicit.
- [ ] Errors are enumerated, classified (caller, transient, permanent, fault), and paired with handling guidance.
- [ ] Timing (rate, deadline, latency, jitter, staleness, timeout) is specified and measured on target hardware.
- [ ] Threading, reentrancy, blocking, allocation, and I/O rules are documented.
- [ ] Lifecycle states in which each operation is valid are defined and enforced.
- [ ] QoS policies for message interfaces are stated and checked for compatibility.
- [ ] Idempotency and retry behavior are documented; commands carry idempotency keys where needed.
- [ ] Safety-relevant interfaces define safe defaults, independence, and diagnostic mechanisms.
- [ ] Inputs that can cause physical motion are validated at the boundary regardless of caller.
- [ ] Compatibility rules, deprecation policy, and version negotiation are defined.
- [ ] A reusable contract test suite runs against every implementation (real, simulated, fake).
- [ ] Breaking-change detection and consumer-driven contract tests run in CI.
- [ ] Documentation is generated from or verified against the definitions and tests.
- [ ] Runtime monitors detect rate, staleness, and deadline violations where warranted.

---

### Conclusion

An interface is the visible surface of a component, but the contract behind it is what makes composition safe. A complete contract goes well beyond names and types: it states what callers must ensure, what providers guarantee, what units and frames apply, how fast and how often things happen, which threads may call what, how failures are reported, which lifecycle states permit which operations, what delivery guarantees hold, and how the interface may change over time. IDLs such as ROS 2 interface files, Protocol Buffers, OpenAPI, and OPC UA models make the structural part machine-checkable; assertions, reusable contract test suites, consumer-driven contract tests, property-based tests, timing measurements, fault injection, and runtime monitors verify the behavioral part. In robotics and automation, where silent mismatches translate into physical motion, disciplined contracts allow hardware to be swapped, simulators to stand in for devices, teams and vendors to integrate in parallel, and safety-relevant logic to be isolated behind narrow, auditable boundaries. Because abstraction and checking carry costs on real-time paths, the depth of contract enforcement should be chosen deliberately and validated by measurement on the target platform.

**Related Topics**

- Design by Contract, Liskov Substitution Principle, and behavioral subtyping
- Interface Definition Languages: ROS 2 IDL, Protocol Buffers, OMG IDL, OpenAPI, AsyncAPI
- Semantic versioning, schema evolution, and breaking-change detection tools
- Consumer-driven contract testing (Pact) and schema registries
- Assume/guarantee reasoning and compositional verification
- ROS 2 QoS, lifecycle nodes, and interface conventions (REP documents)
- Ports and adapters, dependency inversion, and anti-corruption layers
- Interface Control Documents and systems-engineering interface management
- Timing analysis: WCET, schedulability, and end-to-end latency budgeting
- Safety-oriented interface design and safety case documentation
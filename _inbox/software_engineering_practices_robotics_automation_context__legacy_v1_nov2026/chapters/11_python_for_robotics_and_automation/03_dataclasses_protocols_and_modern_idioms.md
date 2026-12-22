## Dataclasses, Protocols, and Modern Idioms


### Overview

Modern Python offers a compact set of language features for modeling data and interfaces without boilerplate: **dataclasses** generate the plumbing for record-like classes, **Protocols** describe interfaces by structure rather than inheritance, and a family of newer idioms (`match` statements, `Enum`, `functools`, context managers, `pathlib`, walrus expressions, `slots`, keyword-only arguments) make code shorter and easier to check.

In robotics and automation these features map directly onto recurring needs: poses, joint states, sensor readings, and configuration are records. Drivers, planners, and controllers are interfaces with many implementations (real hardware, simulator, fake for tests). Commands and events are closed sets of variants that benefit from exhaustive handling.

**Key Points**

- A `@dataclass` is an ordinary class. The decorator generates methods (`__init__`, `__repr__`, `__eq__`, optionally ordering, `__hash__`, and `__match_args__`) from annotated fields.
- A `Protocol` is a **structural** type. Any class with matching members satisfies it without inheriting from it. Conformance is verified by static checkers (mypy, pyright), not by the interpreter, unless `@runtime_checkable` is used for limited `isinstance` checks.
- Features here target Python 3.10 or newer unless noted. Version-specific parameters are flagged inline, and behavior varies by interpreter version.
- Combining frozen dataclasses (immutable data) with Protocols (narrow interfaces) yields designs that are easy to test, easy to reason about across threads, and easy to swap between simulation and hardware.

### Design Map

```mermaid
flowchart TD
    M[Modern idioms] --> D[Dataclasses: data records]
    M --> P[Protocols: structural interfaces]
    M --> E[Enum / Literal: closed sets]
    M --> MT[match: destructuring and dispatch]
    M --> F[functools / itertools: composition]
    M --> C[Context managers: resource safety]
    D --> DF[frozen, slots, kw_only, field, __post_init__]
    D --> DI[replace, asdict, astuple]
    P --> PR[Static conformance via checker]
    P --> PC[runtime_checkable: presence checks only]
    D & P --> APP[Hardware abstraction, testable seams, config models]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240" width="640" height="240" font-family="monospace" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Nominal vs Structural Typing (svg_diagram)</text>
<rect x="20" y="40" width="290" height="180" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="165" y="62" text-anchor="middle">Nominal (ABC / inheritance)</text>
<rect x="100" y="80" width="130" height="32" rx="4" fill="#fff" stroke="#1e40af" />
<text x="165" y="101" text-anchor="middle">class Driver(ABC)</text>
<rect x="50" y="160" width="100" height="32" rx="4" fill="#fff" stroke="#1e40af" />
<text x="100" y="181" text-anchor="middle">SimDriver</text>
<rect x="180" y="160" width="100" height="32" rx="4" fill="#fff" stroke="#1e40af" />
<text x="230" y="181" text-anchor="middle">CanDriver</text>
<line x1="100" y1="160" x2="140" y2="112" stroke="#111" />
<line x1="230" y1="160" x2="190" y2="112" stroke="#111" />
<text x="165" y="140" text-anchor="middle" font-size="11">must inherit</text>
<rect x="330" y="40" width="290" height="180" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="475" y="62" text-anchor="middle">Structural (Protocol)</text>
<rect x="410" y="80" width="130" height="32" rx="4" fill="#fff" stroke="#166534" />
<text x="475" y="101" text-anchor="middle">Protocol Driver</text>
<rect x="360" y="160" width="100" height="32" rx="4" fill="#fff" stroke="#166534" />
<text x="410" y="181" text-anchor="middle">SimDriver</text>
<rect x="490" y="160" width="100" height="32" rx="4" fill="#fff" stroke="#166534" />
<text x="540" y="181" text-anchor="middle">CanDriver</text>
<line x1="410" y1="160" x2="450" y2="112" stroke="#111" stroke-dasharray="4" />
<line x1="540" y1="160" x2="500" y2="112" stroke="#111" stroke-dasharray="4" />
<text x="475" y="140" text-anchor="middle" font-size="11">matching shape is enough</text>
</svg>

### Dataclasses

#### The basics

```python
from dataclasses import dataclass

@dataclass
class JointState:
    name: str
    position: float          # rad
    velocity: float = 0.0    # rad/s
    effort: float = 0.0      # N*m

js = JointState("elbow", 0.52)
print(js)                    # JointState(name='elbow', position=0.52, velocity=0.0, effort=0.0)
print(js == JointState("elbow", 0.52))   # True: field-by-field equality
```

**Output**

```plaintext
JointState(name='elbow', position=0.52, velocity=0.0, effort=0.0)
True
```

Fields are the class-level annotated names. Fields with defaults must follow fields without defaults, unless `kw_only` is used (below).

#### Decorator parameters

| Parameter | Effect | Notes |
| --- | --- | --- |
| `frozen=True` | Instances are immutable (assignment raises `FrozenInstanceError`) | Also generates `__hash__` when `eq=True` |
| `slots=True` | Uses `__slots__`: lower memory, faster attribute access, no per-instance `__dict__` | Python 3.10+ |
| `kw_only=True` | All fields become keyword-only in `__init__` | Python 3.10+ |
| `order=True` | Generates `<`, `<=`, `>`, `>=` comparing fields as tuples | Field order defines sort order |
| `eq=True` (default) | Generates `__eq__` | With `eq=True` and `frozen=False`, `__hash__` is set to `None` (unhashable) |
| `unsafe_hash=True` | Forces `__hash__` generation | Only safe if you never mutate hashed fields |
| `repr=True` (default) | Generates `__repr__` |  |
| `init=True` (default) | Generates `__init__` |  |
| `match_args=True` (default) | Generates `__match_args__` for positional patterns | Python 3.10+ |
| `weakref_slot=True` | Adds a weakref slot when combined with `slots=True` | Python 3.11+ |

```python
@dataclass(frozen=True, slots=True, kw_only=True)
class Waypoint:
    x: float
    y: float
    heading: float = 0.0

wp = Waypoint(x=1.0, y=2.0)
# wp.x = 5.0            -> FrozenInstanceError
# Waypoint(1.0, 2.0)    -> TypeError: keyword-only arguments
```

#### The `field()` function

```python
from dataclasses import dataclass, field

@dataclass
class Trajectory:
    name: str
    waypoints: list[Waypoint] = field(default_factory=list)   # never a bare [] default
    tags: set[str] = field(default_factory=set)
    _cache: dict[str, float] = field(default_factory=dict, repr=False, compare=False)
    id: int = field(default=0, kw_only=True)                   # per-field kw_only, 3.10+
```

| `field()` argument | Purpose |
| --- | --- |
| `default` / `default_factory` | Constant or factory-created default (use the factory for mutable values) |
| `init=False` | Exclude from `__init__` (set in `__post_init__` or elsewhere) |
| `repr=False` | Hide from `repr` (large arrays, secrets) |
| `compare=False` | Exclude from `==` and ordering |
| `hash=None/True/False` | Control inclusion in `__hash__` |
| `kw_only=True` | Make this field keyword-only (3.10+) |
| `metadata={...}` | Arbitrary read-only mapping for tooling (units, validation hints, serialization names) |

A dataclass raises `ValueError` if a `list`, `dict`, or `set` literal is used as a default, which prevents the shared-mutable-default bug.

#### Validation and derived fields with `__post_init__`

```python
import math
from dataclasses import dataclass, field

@dataclass(frozen=True, slots=True)
class JointLimits:
    lower: float
    upper: float
    max_velocity: float = 1.0
    span: float = field(init=False)

    def __post_init__(self) -> None:
        if self.lower > self.upper:
            raise ValueError(f"lower ({self.lower}) > upper ({self.upper})")
        if not math.isfinite(self.max_velocity) or self.max_velocity <= 0:
            raise ValueError("max_velocity must be positive and finite")
        object.__setattr__(self, "span", self.upper - self.lower)   # frozen: bypass __setattr__

    def clip(self, q: float) -> float:
        return min(max(q, self.lower), self.upper)
```

For frozen classes, assign derived values with `object.__setattr__`. Alternatively compute the value in a `@property` or `functools.cached_property` (note that `cached_property` needs a `__dict__`, so it does not work with `slots=True`).

`InitVar` marks an init-only pseudo-field that is passed to `__init__` and `__post_init__` but is not stored:

```python
from dataclasses import dataclass, field, InitVar

@dataclass
class Calibration:
    offset_deg: InitVar[float]
    offset_rad: float = field(init=False)

    def __post_init__(self, offset_deg: float) -> None:
        self.offset_rad = offset_deg * 3.141592653589793 / 180.0
```

#### Copying and converting

```python
from dataclasses import replace, asdict, astuple, fields, is_dataclass

home = Waypoint(x=0.0, y=0.0)
goal = replace(home, x=2.5)          # new instance with one field changed (works on frozen classes)

asdict(goal)      # {'x': 2.5, 'y': 0.0, 'heading': 0.0}, recursively converts nested dataclasses
astuple(goal)     # (2.5, 0.0, 0.0)
[f.name for f in fields(goal)]
```

`replace` is the idiomatic way to "modify" immutable records, and it re-runs `__init__` and `__post_init__`, so validation applies to the new instance. `asdict` deep-copies values, which can be costly for large nested data or NumPy arrays.

#### Inheritance

```python
@dataclass
class SensorReading:
    stamp_ns: int
    frame_id: str

@dataclass
class ImuReading(SensorReading):
    accel: tuple[float, float, float]
    gyro: tuple[float, float, float]
```

Fields accumulate in base-to-derived order. A base field with a default followed by a derived field without one raises `TypeError` unless `kw_only=True` is used. `kw_only` is the modern way to avoid the ordering restriction. A frozen dataclass cannot inherit from a non-frozen one, or the reverse.

#### Ordering, sorting, and hashing

```python
@dataclass(order=True, frozen=True)
class Task:
    priority: int
    name: str = field(compare=False)

tasks = sorted([Task(2, "scan"), Task(1, "home")])       # sorts by priority only
visited: set[Waypoint] = {Waypoint(x=0.0, y=0.0)}        # hashable because frozen and eq are set
```

Only hash on fields that are immutable and participate in equality. Objects that compare equal must have equal hashes.

#### Slots, memory, and performance

`slots=True` removes the per-instance dictionary. This reduces memory and can speed attribute access, which matters when creating millions of small records (for example point clouds represented as objects). For large numeric batches, a NumPy structured array or separate arrays is far more efficient than a list of dataclass objects. The magnitude of the gain depends on the interpreter version and workload, so measure.

Caveats with `slots=True`: the decorator returns a new class, so `super()` without arguments in methods works but explicit references to the old class object can break. Multiple inheritance from several slotted bases with non-empty slots can conflict. Pickling of slotted frozen dataclasses is supported in modern versions, but verify on your interpreter.

#### Dataclasses vs alternatives

| Tool | Strength | Trade-off |
| --- | --- | --- |
| `dataclass` | Standard library, minimal, well supported by checkers | No built-in runtime validation or coercion |
| `NamedTuple` | Immutable, tuple-compatible, unpackable | Cannot have mutable state; behaves like a tuple (indexing, equality with tuples) |
| `TypedDict` | Types dict shapes, natural for JSON | No methods, no runtime enforcement |
| `attrs` (third-party) | Validators, converters, more options, predates dataclasses | Extra dependency |
| `pydantic` (third-party) | Parsing, coercion, validation, JSON schema | Runtime cost, extra dependency |
| `msgspec` (third-party) | Very fast encode and decode with validation | Extra dependency, different ecosystem |
| Plain class | Full control | Boilerplate |

A practical rule: use dataclasses for internal domain models, and use a validating library at trust boundaries (config files, network messages) where untrusted data becomes typed objects.

#### Serialization patterns

```python
import json
from dataclasses import dataclass, asdict

@dataclass(frozen=True, slots=True)
class MotorConfig:
    id: int
    kp: float
    kd: float = 0.0

    @classmethod
    def from_dict(cls, d: dict[str, object]) -> "MotorConfig":
        return cls(id=int(d["id"]), kp=float(d["kp"]), kd=float(d.get("kd", 0.0)))

cfg = MotorConfig.from_dict(json.loads('{"id": 3, "kp": 12.5}'))
text = json.dumps(asdict(cfg))
```

Explicit `from_dict` constructors keep parsing, defaults, and error messages under your control. Unknown keys are silently ignored unless you check for them.

### Protocols

#### Defining and satisfying a Protocol

```python
from typing import Protocol

class JointDriver(Protocol):
    def read(self) -> JointState: ...
    def write_effort(self, effort: float) -> None: ...

class SimDriver:                       # no inheritance from JointDriver
    def __init__(self) -> None:
        self._q = 0.0
    def read(self) -> JointState:
        return JointState("sim", self._q)
    def write_effort(self, effort: float) -> None:
        self._q += effort * 0.001

class CanDriver:
    def read(self) -> JointState: ...
    def write_effort(self, effort: float) -> None: ...

def control_step(driver: JointDriver, target: float) -> None:
    state = driver.read()
    driver.write_effort(10.0 * (target - state.position))

control_step(SimDriver(), 1.0)         # accepted: structure matches
control_step(object(), 1.0)            # rejected by the type checker: missing methods
```

The checker verifies method names, parameter types, and return types (with the usual variance rules). Protocol method bodies are conventionally `...`.

#### Protocol members

```python
from typing import Protocol, ClassVar

class Sensor(Protocol):
    name: str                          # attribute member (a read-write attribute)
    rate_hz: ClassVar[float]           # class variable member

    @property
    def frame_id(self) -> str: ...     # read-only property member

    def read(self) -> float: ...
```

- An attribute declared as `name: str` requires a writable attribute in implementers. Declare a read-only property when implementers may expose the value as a property or a frozen field.
- A Protocol can inherit from other Protocols. Inheriting from a non-Protocol class as well makes the result a regular class, not a Protocol.
- Protocols can define default method implementations, and an **explicit subclass** of the Protocol inherits them. Structural (implicit) implementers do not inherit them.

#### Explicit vs implicit implementation

```python
class LoggingDriver(JointDriver):      # explicit subclass: checker verifies completeness immediately
    def read(self) -> JointState: ...
    def write_effort(self, effort: float) -> None: ...
```

Explicit subclassing gives earlier, more localized error messages when a method is missing, and allows inheriting default implementations. Implicit conformance keeps modules decoupled, which suits third-party classes you cannot modify.

#### `@runtime_checkable`

```python
from typing import Protocol, runtime_checkable

@runtime_checkable
class Closable(Protocol):
    def close(self) -> None: ...

def shutdown(resources: list[object]) -> None:
    for r in resources:
        if isinstance(r, Closable):    # checks that a 'close' attribute exists
            r.close()
```

**Key Points**

- `isinstance` against a runtime-checkable Protocol checks only that the member names exist. It does not check signatures, parameter types, or return types.
- `issubclass` works only for Protocols with **method** members only (no data members), and behavior for non-method members raises `TypeError`.
- Runtime checks are relatively slow compared with a normal `isinstance`, and semantics of attribute inspection changed in Python 3.12 (it uses static lookup that avoids triggering properties). Behavior varies by version.

#### Generic Protocols and callables

```python
from typing import Protocol, TypeVar

T_co = TypeVar("T_co", covariant=True)

class Source(Protocol[T_co]):
    def get(self) -> T_co: ...

class Camera:
    def get(self) -> bytes: ...

def consume(src: Source[bytes]) -> None: ...
consume(Camera())
```

In Python 3.12+, `class Source[T](Protocol): ...` uses the PEP 695 syntax, and checkers infer variance automatically.

A Protocol with `__call__` describes callables with keyword arguments, defaults, or overloads that `Callable[[...], ...]` cannot express:

```python
class ErrorCallback(Protocol):
    def __call__(self, code: int, *, retry: bool = False) -> None: ...

def on_fault(cb: ErrorCallback) -> None:
    cb(42, retry=True)
```

#### Protocols vs ABCs

| Aspect | `Protocol` | `abc.ABC` |
| --- | --- | --- |
| Subtyping | Structural (shape) | Nominal (inheritance or `register`) |
| Third-party classes | Work if the shape matches | Must be registered or wrapped |
| Runtime enforcement | None by default (checker only) | Cannot instantiate a class with unimplemented abstract methods |
| Shared implementation | Only through explicit subclassing | Natural (template methods, mixins) |
| Best for | Narrow seams, test doubles, plug-in interfaces | Class hierarchies that share behavior and invariants |

The two can be combined: a Protocol as the public type in function signatures and an ABC as an optional convenience base for implementers.

#### Keep Protocols small

Following the interface segregation principle, define minimal protocols per consumer (`SupportsRead`, `SupportsWrite`) rather than one large interface. A consumer then depends only on what it uses, and fakes for tests stay tiny.

```python
class SupportsRead(Protocol):
    def read(self) -> JointState: ...

class SupportsWriteEffort(Protocol):
    def write_effort(self, effort: float) -> None: ...

def monitor(src: SupportsRead) -> float:
    return src.read().position
```

### Combining Dataclasses and Protocols: Testable Architecture

```python
from dataclasses import dataclass, field, replace
from typing import Protocol

@dataclass(frozen=True, slots=True)
class Pose:
    x: float
    y: float
    theta: float = 0.0

@dataclass(frozen=True, slots=True)
class Velocity:
    linear: float
    angular: float

class Localizer(Protocol):
    def pose(self) -> Pose: ...

class Planner(Protocol):
    def next_velocity(self, current: Pose, goal: Pose) -> Velocity: ...

class BaseDrive(Protocol):
    def command(self, v: Velocity) -> None: ...

@dataclass
class Navigator:
    localizer: Localizer               # dependencies injected as Protocol-typed fields
    planner: Planner
    drive: BaseDrive
    tolerance: float = 0.05
    steps: int = field(default=0, init=False)

    def step(self, goal: Pose) -> bool:
        current = self.localizer.pose()
        if abs(goal.x - current.x) < self.tolerance and abs(goal.y - current.y) < self.tolerance:
            self.drive.command(Velocity(0.0, 0.0))
            return True
        self.drive.command(self.planner.next_velocity(current, goal))
        self.steps += 1
        return False
```

Test with lightweight fakes, with no mocking library required:

```python
@dataclass
class FakeLocalizer:
    _pose: Pose
    def pose(self) -> Pose:
        return self._pose

class StraightPlanner:
    def next_velocity(self, current: Pose, goal: Pose) -> Velocity:
        return Velocity(0.5, 0.0)

@dataclass
class RecordingDrive:
    commands: list[Velocity] = field(default_factory=list)
    def command(self, v: Velocity) -> None:
        self.commands.append(v)

def test_navigator_stops_at_goal():
    drive = RecordingDrive()
    nav = Navigator(FakeLocalizer(Pose(1.0, 1.0)), StraightPlanner(), drive)
    assert nav.step(Pose(1.0, 1.0)) is True
    assert drive.commands == [Velocity(0.0, 0.0)]
```

Because `Navigator` depends on Protocols, the same code runs against a simulator, a ROS 2 adapter, or a fake, and the type checker confirms that each implementation satisfies the seam.

### Modern Idioms

#### Structural pattern matching (3.10+)

```python
from dataclasses import dataclass

@dataclass(frozen=True, slots=True)
class MoveTo:
    x: float
    y: float

@dataclass(frozen=True, slots=True)
class SetSpeed:
    value: float

@dataclass(frozen=True, slots=True)
class Stop:
    pass

Command = MoveTo | SetSpeed | Stop        # union alias (tagged by class)

def execute(cmd: Command) -> str:
    match cmd:
        case MoveTo(x, y) if x < 0 or y < 0:
            return "rejected: negative coordinates"
        case MoveTo(x, y):                  # positional pattern uses __match_args__
            return f"moving to ({x}, {y})"
        case SetSpeed(value=v) if v > 2.0:  # keyword pattern with guard
            return "rejected: too fast"
        case SetSpeed(value=v):
            return f"speed {v}"
        case Stop():
            return "stopping"
```

Dataclasses are natural match targets because they generate `__match_args__`. Combined with `assert_never` (3.11+) in a final `case _:` branch, checkers report unhandled variants when a new command class is added to the union.

```python
from typing import assert_never

def label(cmd: Command) -> str:
    match cmd:
        case MoveTo(): return "move"
        case SetSpeed(): return "speed"
        case Stop(): return "stop"
        case _ as unreachable:
            assert_never(unreachable)
```

Mapping and sequence patterns also work for parsed JSON messages:

```python
def handle(msg: dict[str, object]) -> str:
    match msg:
        case {"type": "pose", "data": [x, y, *_]}:
            return f"pose {x},{y}"
        case {"type": "ping"}:
            return "pong"
        case _:
            return "unknown"
```

#### Enums for closed sets

```python
from enum import Enum, IntEnum, StrEnum, Flag, auto      # StrEnum: 3.11+

class DriveMode(StrEnum):
    IDLE = auto()          # value is the lowercase member name: 'idle'
    POSITION = auto()
    TORQUE = auto()

class Fault(Flag):         # combinable bit flags
    NONE = 0
    OVERTEMP = auto()
    OVERCURRENT = auto()
    ENCODER = auto()

faults = Fault.OVERTEMP | Fault.ENCODER
print(Fault.ENCODER in faults)        # True
```

Enums make invalid states unrepresentable and are exhaustively checkable in `match`. `IntEnum` interoperates with integers (useful for wire protocols) but weakens type safety because members compare equal to plain ints. `Literal["idle", "position"]` is a lighter alternative when only static checking is needed and members carry no behavior.

#### Keyword-only and positional-only parameters

```python
def move_joint(name: str, /, position: float, *, velocity: float = 1.0, wait: bool = True) -> None: ...

move_joint("elbow", 0.5, velocity=0.2)     # clear at call sites
# move_joint("elbow", 0.5, 0.2)            # TypeError
```

Keyword-only flags avoid mystery booleans at call sites and let you add parameters later without breaking callers.

#### Comprehensions, generators, and unpacking

```python
positions = {js.name: js.position for js in states if js.effort < 5.0}
first, *rest = waypoints
merged = defaults | overrides                       # dict union, 3.9+
total_effort = sum(js.effort for js in states)      # generator expression, no temporary list
```

#### Walrus operator (3.8+)

```python
while (frame := camera.grab()) is not None:
    process(frame)

if (n := len(waypoints)) > 100:
    log.warning("long trajectory: %d waypoints", n)
```

Use it where it removes duplicated computation, and avoid it when it hurts readability.

#### Context managers

```python
from contextlib import contextmanager, suppress, ExitStack, closing
import time

@contextmanager
def torque_enabled(driver):
    driver.enable()
    try:
        yield driver
    finally:
        driver.disable()          # always runs, even on exception

with torque_enabled(driver) as d, suppress(TimeoutError):
    d.write_effort(1.0)
```

Class-based context managers implement `__enter__` and `__exit__`. Use `ExitStack` when the number of resources is dynamic. Parenthesized multi-item `with` statements are supported in Python 3.10+ (and were accepted unofficially in 3.9).

```python
with (
    open("a.log", "w", encoding="utf-8") as fa,
    open("b.log", "w", encoding="utf-8") as fb,
):
    ...
```

#### `functools` and `itertools`

```python
from functools import partial, lru_cache, cache, cached_property, singledispatch, reduce
from itertools import pairwise, islice, chain, groupby        # pairwise: 3.10+

deltas = [b - a for a, b in pairwise([0.0, 0.1, 0.3, 0.6])]

@cache                                # unbounded memoization, 3.9+; arguments must be hashable
def rotation_matrix(deg: int): ...

@singledispatch
def serialize(obj: object) -> str:
    raise TypeError(type(obj))

@serialize.register
def _(obj: Pose) -> str:
    return f"{obj.x},{obj.y},{obj.theta}"
```

`cached_property` caches an expensive computed attribute per instance (requires an instance `__dict__`). `lru_cache` on instance methods keeps references to `self` alive, so prefer module-level functions or `cached_property` for per-instance data.

#### `pathlib`, `f-strings`, and `tomllib`

```python
from pathlib import Path
import tomllib                         # stdlib in 3.11+

cfg_file = Path(__file__).parent / "config" / "robot.toml"
cfg = tomllib.loads(cfg_file.read_text(encoding="utf-8"))
print(f"{cfg['name']=!r} kp={cfg['kp']:.2f}")
```

#### Self, override, and Final

```python
from typing import Self, Final, override       # Self: 3.11+, override: 3.12+
from dataclasses import dataclass, replace

MAX_EFFORT: Final = 12.0

@dataclass(frozen=True, slots=True)
class Gains:
    kp: float
    kd: float = 0.0

    def scaled(self, k: float) -> Self:
        return replace(self, kp=self.kp * k, kd=self.kd * k)
```

`@override` makes a checker report an error when a method that is supposed to override a base method does not match any base method, which catches typos after refactors.

#### Exception groups and `TaskGroup` (3.11+)

```python
import asyncio

async def main() -> None:
    try:
        async with asyncio.TaskGroup() as tg:
            tg.create_task(read_imu())
            tg.create_task(read_camera())
    except* TimeoutError as eg:
        for exc in eg.exceptions:
            log.error("timeout: %s", exc)
```

Structured concurrency ensures that child tasks finish or are cancelled before the block exits, which simplifies shutdown logic in robot clients.

#### Newer typing features worth knowing

- `type Alias = ...` statement and `def f[T](x: T)` syntax (3.12+).
- `TypedDict` with `Required`, `NotRequired`, and `ReadOnly` (the last from 3.13).
- `TypeIs` for narrowing in both branches (3.13, or `typing_extensions`).
- Deferred annotation evaluation in 3.14 (PEP 649). Introspect annotations with `annotationlib` or `typing.get_type_hints` rather than reading `__annotations__` directly.

### Worked Example: Typed Command Bus with Dataclasses, Protocols, and `match`

```python
from __future__ import annotations

import logging
from dataclasses import dataclass, field
from enum import StrEnum, auto
from typing import Protocol, assert_never

log = logging.getLogger("bus")

class Priority(StrEnum):
    LOW = auto()
    NORMAL = auto()
    URGENT = auto()

@dataclass(frozen=True, slots=True, kw_only=True)
class Envelope:
    seq: int
    priority: Priority = Priority.NORMAL

@dataclass(frozen=True, slots=True, kw_only=True)
class MoveJoint(Envelope):
    joint: str
    target: float

@dataclass(frozen=True, slots=True, kw_only=True)
class Halt(Envelope):
    reason: str = "unspecified"

Message = MoveJoint | Halt

class Actuator(Protocol):
    def move(self, joint: str, target: float) -> None: ...
    def halt(self) -> None: ...

@dataclass
class Dispatcher:
    actuator: Actuator
    handled: list[int] = field(default_factory=list)

    def dispatch(self, msg: Message) -> None:
        match msg:
            case MoveJoint(joint=j, target=t):
                self.actuator.move(j, t)
            case Halt(reason=r):
                log.warning("halt requested: %s", r)
                self.actuator.halt()
            case _ as unreachable:
                assert_never(unreachable)
        self.handled.append(msg.seq)

    def dispatch_all(self, msgs: list[Message]) -> None:
        urgent_first = sorted(msgs, key=lambda m: (m.priority is not Priority.URGENT, m.seq))
        for m in urgent_first:
            self.dispatch(m)

@dataclass
class RecordingActuator:
    calls: list[tuple[str, ...]] = field(default_factory=list)
    def move(self, joint: str, target: float) -> None:
        self.calls.append(("move", joint, str(target)))
    def halt(self) -> None:
        self.calls.append(("halt",))

act = RecordingActuator()
Dispatcher(act).dispatch_all([
    MoveJoint(seq=1, joint="elbow", target=0.5),
    Halt(seq=2, priority=Priority.URGENT, reason="operator"),
])
print(act.calls)
```

**Output**

```plaintext
[('halt',), ('move', 'elbow', '0.5')]
```

Notes on the design: `kw_only=True` on the base class and subclasses avoids default-ordering conflicts and makes construction self-documenting. Frozen slotted messages are safe to share across threads. `match` destructures by class and keyword, and `assert_never` makes the checker prove that every `Message` variant is handled. The `Actuator` Protocol lets the real driver, a simulator, or `RecordingActuator` plug in unchanged.

### Design Guidance

1. **Default to `@dataclass(frozen=True, slots=True, kw_only=True)`** for value objects (poses, commands, configuration), then relax a flag only when you have a reason.
2. **Use mutable dataclasses sparingly**, for state holders that genuinely change (a navigator's counters), and keep them out of hashed containers.
3. **Use `replace()`** to derive modified copies instead of mutating shared records.
4. **Define Protocols at consumer boundaries**, keep them narrow, and name them after the capability (`SupportsRead`) or role (`Planner`).
5. **Inject dependencies as Protocol-typed fields or parameters** so tests need fakes, not patching.
6. **Model variants as a union of small dataclasses** and dispatch with `match`, proving exhaustiveness with `assert_never`.
7. **Validate in `__post_init__`** for invariants of the record, and use a parsing library at external trust boundaries.
8. **Prefer `Enum`/`StrEnum` over string constants** for closed sets that carry meaning at runtime.
9. **Keep type checking in CI** with a pinned checker version, because Protocol conformance is enforced only statically.
10. **Prefer clarity over cleverness**: use walrus, decorators, and dispatch tables only where they simplify the code.

### Common Pitfalls

1. **Mutable defaults**: `field(default_factory=list)` is required, and a shared default is rejected by dataclasses for `list`, `dict`, and `set` but not for arbitrary mutable objects (for example a custom class instance used as a default is shared across instances). Use `default_factory` for any mutable value.
2. **Mutating a hashed dataclass**: `unsafe_hash=True` on a mutable class allows silent corruption of sets and dict keys.
3. **Assuming the decorator validates types**: `Pose(x="a", y=None)` runs without error, since annotations are not enforced. Add validation or use a validating library at boundaries.
4. **`frozen=True` is shallow**: a frozen dataclass holding a `list` still allows `obj.items.append(...)`. Use tuples or `frozenset` for true immutability.
5. **`slots=True` and `cached_property`**: `cached_property` needs `__dict__` and fails on slotted classes. Also, adding attributes not declared as fields raises `AttributeError`.
6. **Field ordering with inheritance**: a default in a base class followed by a non-default in a subclass raises `TypeError`, so use `kw_only=True`.
7. **`asdict` cost and surprises**: it recursively deep-copies, converting nested dataclasses to dicts but leaving other objects as copies. Large arrays make it slow.
8. **`isinstance` with `@runtime_checkable`** checks only member names, so a class with `read` and `write_effort` of the wrong signature still passes.
9. **Protocol attribute mutability**: a Protocol attribute `name: str` requires a writable attribute, so a frozen dataclass field may be reported as incompatible. Use a read-only property in the Protocol.
10. **Forgetting explicit `Protocol` base for Protocol subclasses**: `class SubP(Base)` where `Base` is a Protocol creates a regular class. Write `class SubP(Base, Protocol)`.
11. **Overly wide Protocols** force test doubles to implement methods that the consumer never calls.
12. **Pattern matching on `dict` inputs** without a fallback `case _` leaves unknown messages silently ignored, so log or raise in the default case.
13. **Guard and capture confusion in `match`**: a bare name in a pattern (`case Stop:`) is a capture that matches anything, not a comparison. Use `Stop()` for class patterns and dotted names (`Mode.IDLE`) for constants.
14. **`lru_cache` on methods** can keep instances alive and cache across `self` values unexpectedly.
15. **Relying on `__annotations__` directly** breaks under deferred annotation evaluation. Use `typing.get_type_hints` or `dataclasses.fields`.

**Conclusion**

Dataclasses, Protocols, and the modern idioms around them let Python code express structure precisely with little ceremony: frozen slotted dataclasses for values, narrow Protocols for seams, Enums and unions for closed sets, `match` for exhaustive dispatch, and context managers for resource safety. Used together and checked by a static type checker in CI, they produce robotics software whose interfaces are explicit, whose hardware dependencies are swappable, and whose tests need only small fakes. Add runtime validation at trust boundaries, keep hard real-time paths in compiled code, and measure before optimizing.

**Related Topics**

- `attrs`, `pydantic` v2, and `msgspec` for validated and high-speed data models
- Descriptors, `__set_name__`, and how `dataclass` and `property` are built on the data model
- `typing.dataclass_transform` (PEP 681) and typing custom model libraries
- Advanced Protocol design: generic and recursive Protocols, variance, and `ParamSpec`
- Dependency injection patterns and lightweight service containers in Python
- Structured concurrency with `asyncio.TaskGroup` and cancellation semantics
- Serialization formats for robot data: JSON Lines, MessagePack, Protocol Buffers, MCAP
- Property-based testing of dataclass invariants with `hypothesis`
- Python 3.13 and 3.14 features: free-threaded builds, deferred annotations, `annotationlib`
- ROS 2 `rclpy` node design using dataclass configuration and Protocol-typed adapters
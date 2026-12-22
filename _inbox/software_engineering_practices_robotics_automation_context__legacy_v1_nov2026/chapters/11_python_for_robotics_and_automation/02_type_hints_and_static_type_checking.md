## Type Hints and Static Type Checking


### Overview

A **type hint** (or type annotation) is metadata attached to a variable, parameter, or return value that states the intended type. CPython stores hints but does not enforce them at runtime. A **static type checker** (mypy, pyright, pyre, pytype) reads the source without running it and reports inconsistencies, such as passing a `str` where a `float` is expected. This gives many of the safety benefits of a compiled language while keeping Python's flexibility.

In robotics and automation, type hints pay off in several concrete ways. Units and array shapes are easy to confuse, message and configuration schemas evolve, hardware abstraction layers have many implementations of one interface, and a wrong-type bug found on a real robot is far more expensive than one caught in CI. Hints also serve as executable documentation and power IDE completion and refactoring.

**Key Points**

- Type hints are **gradual**: you can annotate part of a codebase, and unannotated code is treated as `Any` (dynamic) by default.
- Hints are **not enforced at runtime** by the interpreter. Libraries such as `pydantic`, `typeguard`, and `beartype` can enforce them at runtime.
- Static checkers can differ in how they infer types and interpret the specification. Behavior varies by tool and version, so pin your checker version in CI.
- The typing features described here target Python 3.10 or newer unless noted. Older versions need `from __future__ import annotations` or `typing_extensions` backports.

### How Static Checking Fits the Toolchain

```mermaid
flowchart LR
    SRC[Source with annotations] --> PARSE[Parser builds AST]
    PARSE --> INFER[Checker infers and propagates types]
    INFER --> RULES[Assignability, variance, protocol, overload rules]
    RULES --> REPORT[Diagnostics: errors and warnings]
    REPORT --> CI[CI gate / pre-commit / IDE]
    SRC --> RUN[CPython runtime: hints stored in __annotations__, not enforced]
    STUBS[.pyi stubs and py.typed packages] --> INFER
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" font-family="monospace" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Static vs Runtime Checking (svg_diagram)</text>
<rect x="30" y="45" width="180" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="120" y="70" text-anchor="middle">Source + hints</text>
<text x="120" y="90" text-anchor="middle">def f(x: float) -&gt; float</text>
<rect x="260" y="45" width="160" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="340" y="70" text-anchor="middle">Static checker</text>
<text x="340" y="90" text-anchor="middle">before execution</text>
<rect x="470" y="45" width="140" height="60" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="540" y="70" text-anchor="middle">CI / IDE</text>
<text x="540" y="90" text-anchor="middle">errors reported</text>
<line x1="210" y1="75" x2="260" y2="75" stroke="#111" />
<line x1="420" y1="75" x2="470" y2="75" stroke="#111" />
<rect x="260" y="140" width="160" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="340" y="165" text-anchor="middle">CPython runtime</text>
<text x="340" y="185" text-anchor="middle">ignores hints</text>
<line x1="120" y1="105" x2="260" y2="165" stroke="#111" stroke-dasharray="4" />
</svg>

### Basic Annotation Syntax

```python
import math

speed: float = 0.5                      # variable annotation with value
name: str                               # declaration without value
count: int = 0

def clamp(value: float, lo: float, hi: float) -> float:
    return max(lo, min(hi, value))

def log_event(msg: str) -> None:        # returns nothing
    print(msg)

class Joint:
    limit: float                        # class-level annotation
    def __init__(self, limit: float) -> None:
        self.limit = limit
```

- Function annotations go after each parameter and after `->` for the return type. `__init__` is conventionally annotated `-> None`.
- Annotations are stored in `__annotations__` and can be read with `typing.get_type_hints()`, which resolves forward references.
- **Numeric tower:** by convention, a parameter annotated `float` also accepts `int`, and `complex` accepts `float` and `int` (PEP 484). It does not work in the other direction.
- `from __future__ import annotations` (PEP 563) defers evaluation of annotations by storing them as strings. Python 3.14 changes annotation evaluation semantics (PEP 649/749), so check your interpreter version if you introspect annotations at runtime.

### Core Type Constructs

| Construct | Meaning | Example |
| --- | --- | --- |
| Built-in generics (3.9+) | Parameterized containers | `list[float]`, `dict[str, int]`, `tuple[float, float]`, `set[str]` |
| Variadic tuple | Homogeneous tuple of any length | `tuple[float, ...]` |
| Union (3.10+) | One of several types | `int | str` (older: `Union[int, str]`) |
| Optional | Value or `None` | `float | None` (older: `Optional[float]`) |
| `Any` | Opts out of checking | `Any` |
| `object` | Any value, but only `object` operations allowed | `object` |
| `Callable` | Function type | `Callable[[float, float], bool]` |
| `Literal` | Specific values | `Literal["idle", "run"]` |
| `Final` | Should not be reassigned | `MAX_VEL: Final = 2.0` |
| `ClassVar` | Class-level attribute | `ClassVar[int]` |
| `Type[T]` / `type[T]` | Class object | `type[Controller]` |
| `NoReturn` / `Never` | Never returns normally | `def fail() -> NoReturn` |
| `Sequence`, `Mapping`, `Iterable` | Abstract collection interfaces | `Iterable[float]` |

```python
from typing import Literal, Final, Callable, Iterable, Sequence, Mapping, Any

Mode = Literal["idle", "position", "torque"]
MAX_TORQUE: Final = 12.0

def set_mode(mode: Mode) -> None: ...
set_mode("position")     # OK
set_mode("velocity")     # error reported by the checker: not a member of the Literal

def mean(values: Iterable[float]) -> float:
    vals = list(values)
    return sum(vals) / len(vals)

def apply(fn: Callable[[float], float], xs: Sequence[float]) -> list[float]:
    return [fn(x) for x in xs]
```

**Guideline (Postel's law for types):** accept the most general abstract type you need for parameters (`Sequence`, `Iterable`, `Mapping`), and return a concrete type (`list`, `dict`) so callers know exactly what they get.

### Optional Values and Narrowing

A checker tracks **type narrowing**: after a test, it refines the type within the branch.

```python
def scale(x: float | None, k: float) -> float:
    if x is None:
        return 0.0
    return x * k                     # x is float here

def describe(v: int | str | list[int]) -> str:
    if isinstance(v, int):
        return f"int {v}"
    elif isinstance(v, str):
        return v.upper()
    return f"list of {len(v)}"       # list[int]
```

Narrowing constructs recognized by most checkers include `is None`, `isinstance`, `issubclass`, `in` on literal collections, truthiness checks, `callable()`, and user-defined `TypeGuard` and `TypeIs` functions.

```python
from typing import TypeGuard   # TypeIs is available in 3.13 (and typing_extensions)

def is_float_list(x: list[object]) -> TypeGuard[list[float]]:
    return all(isinstance(i, float) for i in x)
```

A common defect is dereferencing an `Optional` without checking it. Under `--strict` this is reported as an error, which is valuable for sensor drivers that return `None` on timeout.

### Generics and Type Variables

A **TypeVar** expresses that a function's output type depends on its input type.

```python
from typing import TypeVar, Generic, Sequence

T = TypeVar("T")
N = TypeVar("N", int, float)                    # constrained: exactly int or float
K = TypeVar("K", bound="Comparable")            # bounded: any subtype of the bound

def first(items: Sequence[T]) -> T:
    return items[0]

x = first([1.0, 2.0])          # inferred float
s = first(["a", "b"])          # inferred str

class RingBuffer(Generic[T]):
    def __init__(self, capacity: int) -> None:
        self._data: list[T] = []
        self._cap = capacity

    def push(self, item: T) -> None:
        if len(self._data) == self._cap:
            self._data.pop(0)
        self._data.append(item)

    def latest(self) -> T | None:
        return self._data[-1] if self._data else None

imu_buf: RingBuffer[float] = RingBuffer(100)
```

**PEP 695 syntax (Python 3.12+)** makes generics more concise:

```python
def first[T](items: Sequence[T]) -> T:
    return items[0]

class RingBuffer[T]:
    def push(self, item: T) -> None: ...

type Vec3 = tuple[float, float, float]      # type alias statement, 3.12+
```

**Variance.** A generic container's subtype relationship to its parameter is one of three kinds.

- **Covariant** (read-only producers): `Sequence[Dog]` is a `Sequence[Animal]`.
- **Contravariant** (consumers): `Callable[[Animal], None]` can be used where `Callable[[Dog], None]` is required.
- **Invariant** (read and write): `list[Dog]` is not a `list[Animal]`, because a function could append a `Cat` through the `list[Animal]` view.

```python
def feed_all(animals: list[Animal]) -> None: ...
dogs: list[Dog] = [Dog()]
feed_all(dogs)                     # error: list is invariant
def feed_all_ro(animals: Sequence[Animal]) -> None: ...
feed_all_ro(dogs)                  # OK: Sequence is covariant
```

### Protocols: Structural Subtyping

A **Protocol** describes an interface by its shape. Any class with matching members is compatible, with no inheritance required. This matches Python's duck typing and suits hardware abstraction.

```python
from typing import Protocol, runtime_checkable

class Sensor(Protocol):
    def read(self) -> float: ...
    @property
    def rate_hz(self) -> float: ...

class Lidar:
    rate_hz: float = 10.0
    def read(self) -> float:
        return 3.2

class FakeImu:
    @property
    def rate_hz(self) -> float:
        return 200.0
    def read(self) -> float:
        return 0.01

def poll(s: Sensor) -> float:
    return s.read()

poll(Lidar())       # OK: structurally matches
poll(FakeImu())     # OK

@runtime_checkable
class Closable(Protocol):
    def close(self) -> None: ...

isinstance(open("f.txt"), Closable)   # True (checks method presence only)
```

**Key Points**

- `@runtime_checkable` allows `isinstance` checks, which verify only the presence of members, not their signatures.
- Prefer a Protocol when you want to accept third-party or test-double implementations. Prefer an **ABC** (`abc.ABC`) when you want to share implementation or enforce registration and instantiation errors.
- Protocols make fakes trivial: any object that has the right methods works in unit tests without mock inheritance.

### Callable, ParamSpec, and Decorators

Typing a decorator so that it preserves the wrapped function's signature requires `ParamSpec`.

```python
from typing import Callable, TypeVar, ParamSpec
import functools, time

P = ParamSpec("P")
R = TypeVar("R")

def timed(fn: Callable[P, R]) -> Callable[P, R]:
    @functools.wraps(fn)
    def wrapper(*args: P.args, **kwargs: P.kwargs) -> R:
        t0 = time.perf_counter()
        try:
            return fn(*args, **kwargs)
        finally:
            print(f"{fn.__name__}: {time.perf_counter() - t0:.4f}s")
    return wrapper

@timed
def move(x: float, y: float, *, speed: float = 1.0) -> bool: ...

move(1.0, 2.0, speed=0.5)     # signature preserved for checker and IDE
move("a", 2.0)                # error: str is not float
```

`Concatenate` adds or removes leading parameters (for example a decorator that injects a `robot` argument), and `Protocol` classes with `__call__` describe callables with keyword arguments or overloads that `Callable` cannot express.

### Overloads

`@overload` declares multiple call signatures for one implementation, so the return type depends on the argument types.

```python
from typing import overload, Literal

@overload
def read_pose(frame: str, as_matrix: Literal[True]) -> list[list[float]]: ...
@overload
def read_pose(frame: str, as_matrix: Literal[False] = ...) -> tuple[float, float, float]: ...
def read_pose(frame: str, as_matrix: bool = False):
    if as_matrix:
        return [[1.0, 0.0, 0.0], [0.0, 1.0, 0.0], [0.0, 0.0, 1.0]]
    return (0.0, 0.0, 0.0)
```

The implementation itself is not visible to callers and must be compatible with all overloads. Use overloads sparingly, since they add maintenance cost. Often a `Union` return with separate functions is clearer.

### Structured Data Types

#### dataclass

```python
from dataclasses import dataclass, field

@dataclass(frozen=True, slots=True)
class Pose:
    x: float
    y: float
    theta: float = 0.0

@dataclass
class Trajectory:
    name: str
    waypoints: list[Pose] = field(default_factory=list)
```

Checkers understand `dataclass` (via the `dataclass_transform` mechanism, PEP 681, for third-party libraries too), so constructor calls are validated: `Pose(1.0, "a")` is flagged.

#### TypedDict

`TypedDict` types dictionary shapes with per-key types, which suits JSON and YAML configuration and message payloads.

```python
from typing import TypedDict, NotRequired, Required

class MotorConfig(TypedDict):
    id: int
    kp: float
    kd: NotRequired[float]          # optional key (3.11+)

cfg: MotorConfig = {"id": 3, "kp": 12.5}
cfg["kd"]                           # checker warns: key may be missing
cfg.get("kd", 0.1)                  # OK
```

#### NamedTuple

```python
from typing import NamedTuple

class Range(NamedTuple):
    lo: float
    hi: float

r = Range(0.0, 1.0)
lo, hi = r
```

#### Enum and Literal

```python
from enum import Enum, auto

class State(Enum):
    IDLE = auto()
    HOMING = auto()
    RUNNING = auto()

def step(s: State) -> State:
    match s:
        case State.IDLE:
            return State.HOMING
        case State.HOMING:
            return State.RUNNING
        case State.RUNNING:
            return State.RUNNING
```

With `assert_never` (3.11+) at the end of a `match` or `if` chain, the checker proves exhaustiveness: adding a new enum member later produces an error at every unhandled site.

```python
from typing import assert_never

def label(s: State) -> str:
    if s is State.IDLE: return "idle"
    elif s is State.HOMING: return "homing"
    elif s is State.RUNNING: return "running"
    else:
        assert_never(s)             # error if a State member is not handled above
```

### NewType and Units of Measure

Physical units are a classic source of robotics bugs, such as mixing degrees and radians or metres and millimetres. `NewType` creates a distinct type at zero runtime cost (the constructor is an identity function).

```python
from typing import NewType
import math

Radians = NewType("Radians", float)
Degrees = NewType("Degrees", float)
Meters = NewType("Meters", float)

def to_radians(d: Degrees) -> Radians:
    return Radians(math.radians(d))

def set_joint(angle: Radians) -> None: ...

set_joint(to_radians(Degrees(90.0)))   # OK
set_joint(90.0)                        # error: float is not Radians
set_joint(Degrees(90.0))               # error: Degrees is not Radians
```

Limitations: `NewType` values still behave as `float` in arithmetic, so `Radians(1.0) + Degrees(2.0)` yields a plain `float` and is not flagged. For full dimensional analysis use runtime libraries such as `pint`, or a wrapper class with typed operator overloads. Type checking here is a guard rail, not a complete unit system.

### NumPy and Array Typing

```python
import numpy as np
from numpy.typing import NDArray, ArrayLike

Vec = NDArray[np.float64]

def rotate(points: NDArray[np.float64], theta: float) -> NDArray[np.float64]:
    c, s = np.cos(theta), np.sin(theta)
    R = np.array([[c, -s], [s, c]])
    return points @ R.T

def normalize(x: ArrayLike) -> Vec:
    arr = np.asarray(x, dtype=np.float64)
    return arr / np.linalg.norm(arr)
```

- `NDArray[np.float64]` checks the dtype but **not the shape**. NumPy's static shape typing is limited. Third-party projects (`jaxtyping`, `nptyping`) annotate shapes such as `Float[Array, "n 3"]`, and enforcement requires a runtime checker such as `beartype` or `typeguard`.
- Use `ArrayLike` for inputs that accept lists, tuples, and arrays, and `NDArray` for outputs.
- Document shape and frame conventions in the docstring in addition to the type.

### Classes, Self, and Inheritance

```python
from typing import Self, ClassVar, override    # Self and override: 3.11 and 3.12
from abc import ABC, abstractmethod

class Controller(ABC):
    registry: ClassVar[dict[str, type["Controller"]]] = {}

    @abstractmethod
    def compute(self, error: float) -> float: ...

    def with_name(self, name: str) -> Self:      # returns the subclass type in chains
        self.name = name
        return self

class PID(Controller):
    def __init__(self, kp: float, ki: float, kd: float) -> None:
        self.kp, self.ki, self.kd = kp, ki, kd
        self._i = 0.0
        self._prev = 0.0

    @override                                    # error if the base has no compute
    def compute(self, error: float) -> float:
        self._i += error
        d = error - self._prev
        self._prev = error
        return self.kp * error + self.ki * self._i + self.kd * d
```

- **Liskov substitution:** an override should accept at least the parameter types of the base (contravariant) and return at most the base return type (covariant). Checkers flag incompatible overrides.
- Use string (quoted) forward references, or `from __future__ import annotations`, when a class refers to itself or a later class.
- `@final` on classes and methods prevents subclassing or overriding, which the checker enforces.

### Asynchronous and Iterator Types

```python
from typing import AsyncIterator, Iterator, Generator, Awaitable
import asyncio

def readings() -> Iterator[float]:
    yield 0.1
    yield 0.2

def accumulator() -> Generator[float, float, str]:   # yield type, send type, return type
    total = 0.0
    while total < 10:
        total += (yield total)
    return "done"

async def stream(port: str) -> AsyncIterator[bytes]:
    for _ in range(3):
        await asyncio.sleep(0.01)
        yield b"\x00"

async def fetch_pose() -> tuple[float, float]:
    await asyncio.sleep(0.01)
    return (1.0, 2.0)
```

An `async def` function annotated `-> T` is a coroutine function whose call returns `Coroutine[Any, Any, T]`, so callers must `await` it. Checkers flag unawaited coroutines in many cases, which prevents a frequent bug in async robot clients.

### Configuring the Checkers

#### mypy

```toml
# pyproject.toml
[tool.mypy]
python_version = "3.11"
strict = true
warn_unused_ignores = true
warn_redundant_casts = true
disallow_untyped_defs = true
plugins = ["numpy.typing.mypy_plugin"]     # only for older NumPy versions; usually unnecessary today
exclude = ["build/", "tests/legacy/"]

[[tool.mypy.overrides]]
module = ["serial.*", "vendor_sdk.*"]
ignore_missing_imports = true
```

```plaintext
$ mypy src/ --strict
src/robot/arm.py:42: error: Argument 1 to "set_joint" has incompatible type "float"; expected "Radians"  [arg-type]
Found 1 error in 1 file (checked 24 source files)
```

#### pyright

```json
{
  "include": ["src"],
  "pythonVersion": "3.11",
  "typeCheckingMode": "strict",
  "reportMissingTypeStubs": "warning"
}
```

Pyright powers the Pylance extension in VS Code and is generally fast on large codebases. Mypy supports plugins and incremental caching (`--incremental`, `dmypy` daemon). The two disagree in some edge cases, for example on inference of empty containers and on handling of `Any` in generics, so choose one as the CI gate and treat the other as advisory. Behavior varies by version.

#### Strictness ladder for adoption

1. Start with the default (lenient) mode and fix crashes and obvious mismatches.
2. Enable `warn_return_any`, `no_implicit_optional`, and `check_untyped_defs`.
3. Turn on `disallow_untyped_defs` per package with per-module overrides, moving from leaf modules toward core.
4. Move the whole project to `strict = true`.

### Handling Untyped Dependencies

- **Inline types:** packages that ship a `py.typed` marker (PEP 561) provide inline annotations.
- **Stub packages:** many libraries have `types-*` packages on PyPI (for example `types-PyYAML`, `types-requests`), and typeshed bundles stubs for the standard library.
- **Local stubs:** write `.pyi` files in a `stubs/` directory and point the checker to it (`mypy_path` or pyright `stubPath`).
- **ROS 2:** `rclpy` and generated message packages have partial or no type information depending on the distribution. Wrapping them behind your own typed adapter confines the untyped surface to one module.

```python
# stubs/vendor_sdk.pyi
class Device:
    def __init__(self, port: str) -> None: ...
    def read_frame(self) -> bytes: ...
    def close(self) -> None: ...
```

```python
# A thin typed adapter around an untyped SDK
from typing import Any, cast
import vendor_sdk   # untyped

class TypedDevice:
    def __init__(self, port: str) -> None:
        self._dev: Any = vendor_sdk.Device(port)

    def read_frame(self) -> bytes:
        return cast(bytes, self._dev.read_frame())   # cast asserts, does not verify
```

### Escape Hatches and Suppression

| Tool | Effect | Guidance |
| --- | --- | --- |
| `Any` | Disables checking for a value | Use at untyped boundaries only |
| `cast(T, x)` | Tells the checker `x` is `T`, no runtime check | Prefer narrowing (`isinstance`) when possible |
| `# type: ignore[code]` | Suppresses one error on a line | Always include the error code and a reason |
| `# pyright: ignore[rule]` | Pyright equivalent | Same guidance |
| `TYPE_CHECKING` block | Imports evaluated only by checkers | Avoids circular imports and heavy imports |
| `reveal_type(x)` | Prints the inferred type during checking | Debug aid, not valid at runtime in older versions |

```python
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from robot.planner import Planner      # not imported at runtime

class Executor:
    def __init__(self, planner: "Planner") -> None:
        self.planner = planner
```

Enable `warn_unused_ignores` so stale suppressions are removed, and track the count of ignores over time as a quality metric.

### Runtime Validation Complements Static Checking

Static analysis cannot see data that arrives from outside the program: YAML files, network messages, sensor packets, ROS parameters. Validate at these **trust boundaries**.

```python
from pydantic import BaseModel, Field, ValidationError

class JointConfig(BaseModel):
    name: str
    kp: float = Field(gt=0)
    kd: float = Field(default=0.0, ge=0)
    limits: tuple[float, float]

raw = {"name": "elbow", "kp": 12.0, "limits": [-1.5, 1.5]}
try:
    cfg = JointConfig.model_validate(raw)      # pydantic v2 API
except ValidationError as e:
    print(e)
```

Pydantic (third-party) parses and validates data into typed objects, and the resulting objects are then fully understood by static checkers. Alternatives include `attrs` with validators, `msgspec`, and `dataclasses` plus manual checks. For enforcing hints on function calls at runtime, `beartype` and `typeguard` can be enabled in tests and disabled in production to avoid overhead.

### Testing Type Correctness

Types themselves can be tested. Use `assert_type` (3.11+) to assert that the checker infers an expected type, and negative tests to ensure that misuse is rejected.

```python
from typing import assert_type

def first(items: list[float]) -> float:
    return items[0]

assert_type(first([1.0]), float)      # checker verifies; no-op at runtime
```

```python
# tests/typing/test_misuse.py : run through mypy, expecting specific errors
set_joint(90.0)  # type: ignore[arg-type]   # combined with warn_unused_ignores, fails if error disappears
```

Tools such as `pytest-mypy-plugins` and `typing_extensions` test suites automate expected-error checks for library authors. Public libraries should ship `py.typed` and validate their own stubs.

### CI and Editor Integration

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/pre-commit/mirrors-mypy
    rev: v1.10.0            # pin the version; example only, check for the current release
    hooks:
      - id: mypy
        args: [--strict]
        additional_dependencies: [types-PyYAML, numpy]
```

```yaml
# GitHub Actions excerpt
- run: pip install -e ".[dev]"
- run: mypy src tests
- run: pytest -q
```

Recommendations:

- Run the checker in CI and fail on new errors. For large legacy code, use a **baseline** (pyright's `--baseline`-style features or mypy per-module overrides) so that only new code is held to the standard.
- Pin the checker version, because new releases can add diagnostics that break builds.
- Use the same interpreter and dependency set in CI as in deployment so that stubs and versions match.
- Keep hints and docstrings consistent. Do not repeat types in prose docstrings that can drift out of sync.

### Worked Example: Typed Hardware Abstraction Layer

```python
from __future__ import annotations

from dataclasses import dataclass
from typing import NewType, Protocol, Final
import numpy as np
from numpy.typing import NDArray

Radians = NewType("Radians", float)
Newtons = NewType("Newtons", float)

MAX_TORQUE: Final[Newtons] = Newtons(12.0)

@dataclass(frozen=True, slots=True)
class JointState:
    position: Radians
    velocity: float
    stamp_ns: int

class JointDriver(Protocol):
    def read(self) -> JointState: ...
    def write_torque(self, tau: Newtons) -> None: ...

class Controller(Protocol):
    def compute(self, state: JointState, target: Radians) -> Newtons: ...

class PDController:
    def __init__(self, kp: float, kd: float) -> None:
        self._kp, self._kd = kp, kd

    def compute(self, state: JointState, target: Radians) -> Newtons:
        tau = self._kp * (target - state.position) - self._kd * state.velocity
        return Newtons(float(np.clip(tau, -MAX_TORQUE, MAX_TORQUE)))

class SimDriver:
    def __init__(self) -> None:
        self._q = Radians(0.0)
        self._dq = 0.0
        self._t = 0

    def read(self) -> JointState:
        return JointState(self._q, self._dq, self._t)

    def write_torque(self, tau: Newtons) -> None:
        dt = 0.001
        self._dq += float(tau) * dt
        self._q = Radians(self._q + self._dq * dt)
        self._t += 1_000_000

def run_loop(driver: JointDriver, ctrl: Controller, target: Radians, steps: int) -> list[JointState]:
    history: list[JointState] = []
    for _ in range(steps):
        state = driver.read()
        driver.write_torque(ctrl.compute(state, target))
        history.append(state)
    return history

trace = run_loop(SimDriver(), PDController(20.0, 2.0), Radians(1.0), 1000)
```

What the checker verifies here: `run_loop` accepts any driver or controller with matching methods (protocols), `write_torque(0.5)` is rejected because `float` is not `Newtons`, `compute(state, 1.0)` is rejected because `1.0` is not `Radians`, and mutating the frozen `JointState` is flagged. Note that `target - state.position` is plain `float` arithmetic, which is accepted, so unit safety covers boundaries and not every arithmetic expression.

### Design Guidance

1. **Annotate public APIs first** (function signatures, class attributes, module constants). Internal locals are usually inferred.
2. **Prefer abstract parameter types and concrete return types.**
3. **Use `X | None` deliberately.** Return `None` only when absence is a valid result, and handle it at the call site.
4. **Model states with `Literal`, `Enum`, and tagged unions** to make invalid states unrepresentable, then verify exhaustiveness with `assert_never`.
5. **Use Protocols at seams** where multiple implementations exist (real hardware, simulator, fake).
6. **Use `NewType` or wrapper classes** for units and identifiers (frame IDs, joint IDs) that must not be mixed.
7. **Validate at trust boundaries** and rely on static types inside them.
8. **Keep `Any` contained** in adapter modules around untyped libraries.
9. **Avoid over-annotating**: extremely complex generic signatures reduce readability. If a type takes more than a few lines to express, consider a type alias or a redesign.

### Common Pitfalls

1. **Assuming hints are enforced at runtime.** A wrongly typed value still executes unless a runtime validator is used.
2. **Mutable default arguments** annotated but still shared: `def f(x: list[int] = [])` type-checks and still has the shared-default bug.
3. **`list` invariance surprises**, such as passing `list[int]` where `list[float]` is expected. Use `Sequence[float]`.
4. **Implicit `Any` leaks.** Unannotated functions return `Any`, which silently disables checking downstream. Use `disallow_untyped_defs` and `warn_return_any`.
5. **Overusing `cast` and `# type: ignore`**, which hide real defects. Use narrowing and typed adapters.
6. **Circular imports** caused by annotation imports. Use `TYPE_CHECKING` and string annotations.
7. **Treating `NDArray` as a shape check.** Only dtype is checked statically.
8. **Version drift.** Different checker or stub versions produce different results locally and in CI. Pin versions.
9. **`Optional` parameters with default `None` but no `| None`.** Modern checkers treat implicit Optional as an error (`no_implicit_optional`).
10. **Confusing `Callable` variance and signatures**, particularly with keyword arguments. Use a `Protocol` with `__call__` for precise signatures.
11. **Runtime introspection of annotations** breaking under `from __future__ import annotations` or Python 3.14 deferred evaluation. Use `typing.get_type_hints` or `annotationlib` (3.14) rather than reading `__annotations__` directly.

**Conclusion**

Type hints turn implicit contracts in Python code into machine-checkable statements, and static checkers use them to catch a broad class of defects before code reaches a robot. The most effective approach is incremental and boundary-focused: annotate public interfaces, model units, states, and interfaces with `NewType`, `Enum`, `Literal`, and `Protocol`, contain untyped third-party code behind typed adapters, validate external data at trust boundaries with a runtime library, and enforce the results in CI with a pinned checker. Static typing does not replace testing or runtime validation, but combined with them it makes robotics codebases easier to refactor, safer to extend, and simpler for teams to understand.

**Related Topics**

- PEP 484, 526, 544, 585, 604, 612, 646, 675, 681, 695 and the typing specification maintained at typing.python.org
- mypy plugins, daemon mode, and incremental checking for large repositories
- Pyright configuration, baselines, and Pylance integration in VS Code
- `pydantic`, `msgspec`, and `attrs` for validated data models
- Shape-aware array typing with `jaxtyping` and runtime checking with `beartype`
- Units and quantities with `pint` and typed wrapper classes
- Writing and distributing `.pyi` stubs and `py.typed` packages
- Typing `rclpy` nodes, ROS 2 messages, and parameter schemas
- `TypeVarTuple` and variadic generics for tensors and pipelines
- Gradual typing migration strategies for legacy automation scripts
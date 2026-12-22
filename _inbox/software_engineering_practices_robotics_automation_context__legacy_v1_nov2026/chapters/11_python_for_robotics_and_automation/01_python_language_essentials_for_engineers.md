## Python Language Essentials for Engineers


### Overview

Python is the dominant orchestration language in robotics and automation. It drives ROS 2 nodes (`rclpy`), test harnesses, data pipelines, calibration tools, simulation scripts, and machine-learning workflows, while performance-critical kernels usually live in C++ or in compiled numerical libraries such as NumPy. Engineers benefit from knowing the language's core semantics well enough to write code that is correct, readable, testable, and fast enough.

Python is **dynamically typed** (types are attached to values, not names), **garbage collected** (reference counting plus a cyclic collector in CPython), and **interpreted** (CPython compiles source to bytecode executed by a virtual machine). Behavior described here targets CPython 3.10 or newer unless stated otherwise, and some details vary by version and implementation.

**Key Points**

- Everything is an object, including functions, classes, and modules. Names are references to objects, and assignment binds a name rather than copying data.
- Indentation is syntax. Blocks are defined by consistent indentation (4 spaces by convention, per PEP 8).
- The **GIL** (Global Interpreter Lock) in standard CPython lets only one thread execute Python bytecode at a time. Free-threaded builds exist in recent versions (experimental status is version dependent), so verify against your interpreter.
- Python favors readability and explicitness. Idiomatic code ("Pythonic" code) uses built-in protocols such as iteration, context managers, and duck typing.

### Language Map

```mermaid
flowchart TD
    PY[Python essentials] --> DT[Data model and types]
    PY --> CF[Control flow]
    PY --> FN[Functions and scope]
    PY --> OOP[Classes and dataclasses]
    PY --> IT[Iteration: comprehensions, generators]
    PY --> ERR[Errors and context managers]
    PY --> MOD[Modules, packages, environments]
    PY --> CONC[Concurrency: threads, processes, asyncio]
    PY --> NUM[Numerical: NumPy]
    PY --> QUAL[Typing, testing, tooling]
    DT --> MUT[Mutable vs immutable]
    DT --> REF[Names bind to objects]
    CONC --> GIL[GIL implications]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 230" width="640" height="230" font-family="monospace" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Names and Objects (svg_diagram)</text>
<rect x="30" y="50" width="90" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="72" text-anchor="middle">a</text>
<rect x="30" y="110" width="90" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="132" text-anchor="middle">b</text>
<rect x="30" y="170" width="90" height="34" rx="5" fill="#dbeafe" stroke="#1e40af" />
<text x="75" y="192" text-anchor="middle">c</text>
<rect x="300" y="70" width="180" height="50" rx="5" fill="#dcfce7" stroke="#166534" />
<text x="390" y="92" text-anchor="middle">list object</text>
<text x="390" y="110" text-anchor="middle">[1, 2, 3]</text>
<rect x="300" y="160" width="180" height="50" rx="5" fill="#fef3c7" stroke="#92400e" />
<text x="390" y="182" text-anchor="middle">list object</text>
<text x="390" y="200" text-anchor="middle">[1, 2, 3] (copy)</text>
<line x1="120" y1="67" x2="300" y2="90" stroke="#111" />
<line x1="120" y1="127" x2="300" y2="105" stroke="#111" />
<line x1="120" y1="187" x2="300" y2="185" stroke="#111" />
<text x="520" y="100" font-size="11">a, b: same object</text>
<text x="520" y="190" font-size="11">c: distinct object</text>
</svg>

### Data Model: Names, Objects, and Mutability

A variable is a **name bound to an object**. Assignment never copies the object.

```python
a = [1, 2, 3]
b = a              # b refers to the same list
b.append(4)
print(a)           # [1, 2, 3, 4]

c = a.copy()       # shallow copy: new outer list, same inner objects
print(c is a, c == a)   # False True
```

**Output**

```plaintext
[1, 2, 3, 4]
False True
```

- `is` tests identity (same object). `==` tests equality (calls `__eq__`). Use `is` for `None` checks (`if x is None`).
- **Immutable** types cannot change after creation: `int`, `float`, `bool`, `str`, `bytes`, `tuple`, `frozenset`. **Mutable** types can: `list`, `dict`, `set`, `bytearray`, and most user-defined objects.
- A tuple containing a list is itself immutable in structure, but the list inside can still change.
- **Shallow vs deep copy:** `copy.copy` copies the container only. `copy.deepcopy` recursively copies nested objects. Deep copies of large structures are expensive.

**Mutable default argument pitfall**

```python
def add_sample(x, buffer=[]):      # BUG: default list is created once at definition time
    buffer.append(x)
    return buffer

def add_sample_safe(x, buffer=None):
    if buffer is None:
        buffer = []
    buffer.append(x)
    return buffer
```

### Built-in Types

| Type | Notes | Typical robotics use |
| --- | --- | --- |
| `int` | Arbitrary precision | Counters, IDs, timestamps in nanoseconds |
| `float` | IEEE 754 double | Joint angles, gains, times |
| `complex` | Complex numbers | Frequency-domain analysis |
| `bool` | Subclass of `int` | Flags |
| `str` | Immutable Unicode text | Frame names, topic names, log messages |
| `bytes` / `bytearray` | Binary data | Serial packets, sensor frames |
| `list` | Ordered, mutable, dynamic array | Sequences of waypoints |
| `tuple` | Ordered, immutable | Fixed records, dictionary keys |
| `dict` | Hash map, insertion ordered (3.7+) | Parameters, configuration |
| `set` / `frozenset` | Unique unordered elements | Visited-state tracking |
| `None` | Absence of a value | Optional results |

**Floating-point cautions.** Floats are binary approximations, so equality comparisons are fragile.

```python
import math
print(0.1 + 0.2 == 0.3)                   # False
print(math.isclose(0.1 + 0.2, 0.3))       # True
print(math.isclose(a=1e-12, b=0.0, abs_tol=1e-9))   # use abs_tol near zero
```

Also note that `float('nan') != float('nan')` and that `math.isnan` is the correct test.

**Integer division and modulo.** `//` floors toward negative infinity, and `%` takes the sign of the divisor, which matters for angle wrapping.

```python
print(-7 // 2, -7 % 2)        # -4 1
def wrap_angle(a):            # wrap to [-pi, pi)
    return (a + math.pi) % (2 * math.pi) - math.pi
```

### Strings and Formatting

```python
name, kp, dt = "shoulder", 12.5, 0.002
print(f"{name}: kp={kp:.2f}, dt={dt * 1e3:.1f} ms")   # shoulder: kp=12.50, dt=2.0 ms
print(f"{kp=}")                                        # kp=12.5 (debug form, 3.8+)
print(f"{1234567:,}")                                  # 1,234,567
print(f"{0.257:.1%}")                                  # 25.7%
```

- Strings are immutable, so building a large string with repeated `+=` is quadratic in the worst case. Collect pieces in a list and use `"".join(parts)`.
- Use `str.split`, `strip`, `startswith`, `removeprefix` (3.9+), and `pathlib` rather than manual slicing for paths.
- Encode and decode explicitly: `text.encode("utf-8")`, `data.decode("utf-8", errors="replace")`.

### Control Flow

```python
# Conditional expression
mode = "safe" if battery < 0.2 else "normal"

# for/else: else runs only if the loop was not broken
for point in points:
    if point.is_obstacle:
        print("blocked")
        break
else:
    print("path clear")

# Structural pattern matching (3.10+)
def handle(cmd):
    match cmd:
        case {"type": "move", "x": x, "y": y}:
            return f"move to {x},{y}"
        case {"type": "stop"}:
            return "stop"
        case [first, *rest]:
            return f"sequence starting {first}"
        case _:
            return "unknown"

# Assignment expression (walrus, 3.8+)
while (chunk := stream.read(1024)):
    process(chunk)
```

**Truthiness.** Empty containers, `0`, `0.0`, `""`, and `None` are falsy. Prefer explicit checks (`if x is None`, `if len(x) == 0` or `if not x` where intent is clear) when `0` or an empty value is a valid input.

### Functions and Scope

```python
def clamp(value, lo, hi, /, *, name="value"):   # positional-only before '/', keyword-only after '*'
    if lo > hi:
        raise ValueError(f"{name}: lo > hi")
    return max(lo, min(hi, value))

def stats(*values, **options):                   # variadic positional and keyword arguments
    total = sum(values)
    return total / len(values) if options.get("mean") else total

print(stats(1, 2, 3, mean=True))                # 2.0
```

- Arguments are passed by **object reference** ("pass by assignment"). Rebinding a parameter does not affect the caller, but mutating a mutable argument does.
- Scope follows **LEGB**: Local, Enclosing, Global, Built-in. Use `nonlocal` and `global` sparingly.
- **Closures** capture variables, not values, and late binding surprises appear in loops.

```python
callbacks = [lambda: i for i in range(3)]
print([f() for f in callbacks])                     # [2, 2, 2]  (late binding)
callbacks = [lambda i=i: i for i in range(3)]
print([f() for f in callbacks])                     # [0, 1, 2]
```

- Functions are first-class objects. `functools.partial` binds arguments, and `functools.lru_cache` memoizes pure functions with hashable arguments.

```python
from functools import partial, lru_cache

kp_controller = partial(clamp, lo=-10.0, hi=10.0)   # note: keyword binding

@lru_cache(maxsize=256)
def rotation_key(angle_deg: int) -> float:
    return math.radians(angle_deg)
```

### Decorators

A **decorator** is a callable that takes a function and returns a replacement. They add cross-cutting behavior such as timing, retry, and logging.

```python
import functools, time, logging

log = logging.getLogger(__name__)

def timed(fn):
    @functools.wraps(fn)                  # preserve name and docstring
    def wrapper(*args, **kwargs):
        t0 = time.perf_counter()
        try:
            return fn(*args, **kwargs)
        finally:
            log.debug("%s took %.3f ms", fn.__name__, (time.perf_counter() - t0) * 1e3)
    return wrapper

def retry(times=3, delay=0.1, exceptions=(IOError,)):    # decorator with parameters
    def deco(fn):
        @functools.wraps(fn)
        def wrapper(*args, **kwargs):
            for attempt in range(1, times + 1):
                try:
                    return fn(*args, **kwargs)
                except exceptions:
                    if attempt == times:
                        raise
                    time.sleep(delay)
        return wrapper
    return deco

@retry(times=5, delay=0.05, exceptions=(TimeoutError,))
@timed
def read_sensor():
    ...
```

### Comprehensions, Iterators, and Generators

```python
squares = [x * x for x in range(10) if x % 2 == 0]        # list comprehension
lookup  = {name: idx for idx, name in enumerate(["a", "b"])}   # dict comprehension
unique  = {round(v, 2) for v in [0.101, 0.104, 0.5]}       # set comprehension
total   = sum(x * x for x in range(10**6))                 # generator expression, O(1) memory
```

An **iterator** implements `__iter__` and `__next__`. A **generator function** uses `yield` to produce values lazily and preserves local state between yields. Generators suit streaming data such as sensor logs that do not fit in memory.

```python
def read_lines(path):
    with open(path, "r", encoding="utf-8") as f:
        for line in f:                        # file objects are lazy iterators
            yield line.rstrip("\n")

def moving_average(stream, window):
    from collections import deque
    buf, total = deque(maxlen=window), 0.0
    for x in stream:
        if len(buf) == window:
            total -= buf[0]
        buf.append(x)
        total += x
        yield total / len(buf)
```

Useful tools: `itertools` (`chain`, `islice`, `groupby`, `pairwise` in 3.10+, `batched` in 3.12+), `zip(strict=True)` (3.10+) to detect length mismatches, `enumerate`, `sorted(key=...)`, `min`/`max` with `key`, `any`, `all`.

### Collections Module and Data Structures

| Structure | Strength | Complexity notes |
| --- | --- | --- |
| `list` | Indexing, append at end | Index O(1), append amortized O(1), insert at front O(n) |
| `collections.deque` | Fast appends and pops at both ends, `maxlen` ring buffer | O(1) at both ends, O(n) random access in the middle |
| `dict` | Key lookup | Average O(1) |
| `set` | Membership tests | Average O(1) |
| `heapq` | Priority queue (min-heap) | Push and pop O(log n) |
| `bisect` | Binary search in sorted lists | O(log n) search, O(n) insert |
| `collections.Counter` | Frequency counting |  |
| `collections.defaultdict` | Auto-created values |  |
| `collections.OrderedDict` | Order-sensitive equality, `move_to_end` |  |
| `queue.Queue` | Thread-safe FIFO | Blocking operations |

```python
import heapq

def a_star(start, goal, neighbors, h):
    open_heap = [(h(start), 0.0, start)]
    g = {start: 0.0}
    came_from = {}
    while open_heap:
        _, cost, node = heapq.heappop(open_heap)
        if node == goal:
            path = [node]
            while node in came_from:
                node = came_from[node]
                path.append(node)
            return path[::-1]
        if cost > g.get(node, float("inf")):     # stale heap entry
            continue
        for nxt, step in neighbors(node):
            ng = cost + step
            if ng < g.get(nxt, float("inf")):
                g[nxt] = ng
                came_from[nxt] = node
                heapq.heappush(open_heap, (ng + h(nxt), ng, nxt))
    return None
```

Dictionary keys must be **hashable**. Objects that define `__eq__` without `__hash__` become unhashable, and mutable objects should not be used as keys.

### Classes and Object-Oriented Design

```python
from dataclasses import dataclass, field
from typing import ClassVar

@dataclass(slots=True, frozen=False)          # slots=True requires 3.10+
class JointLimits:
    lower: float
    upper: float
    max_vel: float = 1.0

    def __post_init__(self):
        if self.lower > self.upper:
            raise ValueError("lower must be <= upper")

    def clip(self, q: float) -> float:
        return min(max(q, self.lower), self.upper)

@dataclass(frozen=True, order=True)
class Pose2D:
    x: float
    y: float
    theta: float = 0.0
    origin: ClassVar[str] = "map"

@dataclass
class Robot:
    name: str
    joints: dict[str, JointLimits] = field(default_factory=dict)   # never use a bare mutable default
```

- `@dataclass` generates `__init__`, `__repr__`, `__eq__`, and optionally ordering and `__hash__` (with `frozen=True`).
- Use `field(default_factory=...)` for mutable defaults. Dataclasses raise an error if you use a list or dict literal as a default.
- `@property` exposes computed or validated attributes while keeping attribute syntax. `@classmethod` gives alternative constructors. `@staticmethod` groups utility functions.
- **Special methods** ("dunder" methods) hook into language protocols: `__repr__`, `__eq__`, `__hash__`, `__len__`, `__iter__`, `__getitem__`, `__enter__`/`__exit__`, `__call__`.
- **Duck typing and protocols:** an object need only provide the required methods. `typing.Protocol` formalizes that structurally for static checkers.
- **Abstract base classes** (`abc.ABC`, `@abstractmethod`) enforce that subclasses implement an interface.

```python
from abc import ABC, abstractmethod
from typing import Protocol
import numpy as np

class Controller(ABC):
    @abstractmethod
    def compute(self, state: np.ndarray, target: np.ndarray) -> np.ndarray: ...

class PD(Controller):
    def __init__(self, kp: float, kd: float):
        self.kp, self.kd = kp, kd

    def compute(self, state, target):
        q, dq = state[0], state[1]
        return self.kp * (target - q) - self.kd * dq

class SupportsCompute(Protocol):
    def compute(self, state: np.ndarray, target: np.ndarray) -> np.ndarray: ...

def run(ctrl: SupportsCompute, state, target):   # any object with a compatible compute works
    return ctrl.compute(state, target)
```

**Composition over inheritance.** Prefer holding collaborators as attributes (a `Robot` has a `Controller`) over deep class hierarchies. In multiple inheritance, method resolution follows the **MRO** (C3 linearization), viewable through `ClassName.__mro__`, and cooperative calls use `super()`.

### Error Handling

```python
class HardwareFault(RuntimeError):
    """Raised when a device reports a fault."""

def read_encoder(dev):
    try:
        raw = dev.read()
    except TimeoutError as exc:
        raise HardwareFault("encoder timeout") from exc     # exception chaining preserves cause
    except (OSError, ValueError):
        log.exception("unexpected I/O error")
        raise                                                # re-raise without losing traceback
    else:
        return raw * 0.001                                   # runs only if no exception
    finally:
        dev.flush()                                          # always runs
```

- Catch **specific** exceptions. A bare `except:` also catches `KeyboardInterrupt` and `SystemExit`.
- Follow **EAFP** ("easier to ask forgiveness than permission") where it is natural, and use explicit checks where failure is common and cheap to test.
- Exception groups and `except*` (3.11+) handle multiple concurrent errors, for example in task groups.
- Use `assert` for internal invariants only. Assertions are removed when Python runs with `-O`, so never use them for input validation.

### Context Managers

A context manager guarantees setup and teardown through the `with` statement.

```python
from contextlib import contextmanager, ExitStack
import serial, time

@contextmanager
def open_port(path, baud=115200):
    port = serial.Serial(path, baud, timeout=0.1)
    try:
        yield port
    finally:
        port.close()

@contextmanager
def stopwatch(label):
    t0 = time.perf_counter()
    yield
    print(f"{label}: {time.perf_counter() - t0:.4f} s")

with open_port("/dev/ttyUSB0") as port, stopwatch("read"):
    data = port.read(64)

with ExitStack() as stack:                                   # dynamic number of resources
    files = [stack.enter_context(open(p, "rb")) for p in paths]
```

Use context managers for files, sockets, locks, hardware handles, temporary directories (`tempfile`), and any resource that must be released on error.

### Modules, Packages, and Environments

- A **module** is a `.py` file. A **package** is a directory of modules (with `__init__.py`, or a namespace package without it).
- Use absolute imports for clarity, and relative imports (`from . import sibling`) inside a package.
- Guard script entry points:

```python
def main() -> int:
    ...
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
```

- **Virtual environments** isolate dependencies: `python -m venv .venv`, then activate it. Alternatives include `uv`, `poetry`, `conda`, and `pipenv`. Always pin versions for reproducible deployments (lock files or `requirements.txt` with hashes).
- Project metadata lives in `pyproject.toml` (PEP 517/518/621). A minimal example:

```toml
[project]
name = "robot-tools"
version = "0.1.0"
requires-python = ">=3.10"
dependencies = ["numpy>=1.26", "pyyaml"]

[project.optional-dependencies]
dev = ["pytest", "ruff", "mypy"]

[project.scripts]
robot-calibrate = "robot_tools.cli:main"

[build-system]
requires = ["setuptools>=68"]
build-backend = "setuptools.build_meta"
```

- **ROS 2 note:** ROS distributions bind to a specific system Python. Mixing a virtual environment with ROS packages requires care (for example `--system-site-packages`), and behavior depends on the distribution and installation method.

**Import pitfalls.** Circular imports, shadowing a standard-library module with a local file (`random.py`, `queue.py`), and mutating `sys.path` are common causes of confusing failures.

### File I/O, Paths, and Configuration

```python
from pathlib import Path
import json, csv, tomllib, yaml     # tomllib is in the standard library from 3.11; PyYAML is third-party

root = Path(__file__).resolve().parent
cfg_path = root / "config" / "robot.yaml"

with cfg_path.open("r", encoding="utf-8") as f:
    cfg = yaml.safe_load(f)                 # safe_load avoids arbitrary object construction

Path("logs").mkdir(parents=True, exist_ok=True)
with open("logs/run.jsonl", "a", encoding="utf-8") as f:
    f.write(json.dumps({"t": 1.25, "q": [0.1, 0.2]}) + "\n")

with open("trace.csv", newline="", encoding="utf-8") as f:
    rows = list(csv.DictReader(f))
```

- Prefer `pathlib.Path` over string concatenation for paths.
- Always specify `encoding`. The default is platform dependent.
- Use `yaml.safe_load`, not `yaml.load` on untrusted input. Never `pickle.load` untrusted data, since unpickling can execute arbitrary code.
- Prefer JSON Lines, Parquet, or HDF5 for logged time series, and `struct` or NumPy for fixed binary layouts.

```python
import struct
packet = struct.pack("<BHf", 0x7E, 42, 3.14)     # little-endian: uint8, uint16, float32
hdr, seq, val = struct.unpack("<BHf", packet)
```

### NumPy Essentials

NumPy provides the N-dimensional `ndarray`, stored as a contiguous typed buffer with vectorized operations implemented in compiled code.

```python
import numpy as np

q = np.linspace(0.0, np.pi, 5)          # shape (5,)
R = np.array([[np.cos(0.5), -np.sin(0.5)],
              [np.sin(0.5),  np.cos(0.5)]])
pts = np.random.default_rng(0).normal(size=(1000, 2))
rotated = pts @ R.T                       # matrix multiply, vectorized
dist = np.linalg.norm(pts, axis=1)        # per-row norm
mask = dist < 1.0
inside = pts[mask]                        # boolean indexing (copy)
```

- **Vectorize** instead of looping in Python. A vectorized expression can be orders of magnitude faster, although the gain depends on array size and operation.
- **Broadcasting** aligns shapes from the trailing axis: shapes `(N, 3)` and `(3,)` broadcast, and `(N, 3)` with `(N,)` does not.
- **Views vs copies.** Basic slicing returns a view that shares memory. Fancy (integer or boolean) indexing returns a copy.

```python
a = np.arange(6)
v = a[1:4]; v[0] = 99      # modifies a
c = a[[1, 2, 3]]; c[0] = 7 # does not modify a
```

- `dtype` matters: `float64` is the default, `float32` halves memory, and integer overflow wraps silently for fixed-width types.
- Solve linear systems with `np.linalg.solve(A, b)` instead of `np.linalg.inv(A) @ b`, and use `np.linalg.lstsq` for least squares.
- Use `np.allclose` and `np.testing.assert_allclose` for numerical comparison.
- Pass an explicit `rng = np.random.default_rng(seed)` for reproducible experiments.

$$\mathbf{p}' = R(\theta)\,\mathbf{p} + \mathbf{t}, \qquad R(\theta) = \begin{bmatrix}\cos\theta & -\sin\theta\\ \sin\theta & \cos\theta\end{bmatrix}$$

```python
def transform(points, theta, t):
    c, s = np.cos(theta), np.sin(theta)
    R = np.array([[c, -s], [s, c]])
    return points @ R.T + t             # broadcasting adds t to every row
```

### Concurrency and Parallelism

```mermaid
flowchart TD
    Q{Workload type} -->|I/O bound: sockets, serial, files| A[threading or asyncio]
    Q -->|CPU bound Python code| B[multiprocessing / ProcessPoolExecutor]
    Q -->|Numerical kernels| C[NumPy / C++ extension releases GIL]
    Q -->|Many concurrent connections| D[asyncio]
    A --> E[Shared memory but GIL limits bytecode parallelism]
    B --> F[Separate memory: serialize data between processes]
```

| Model | Best for | Caveats |
| --- | --- | --- |
| `threading` | Blocking I/O, callbacks, hardware polling | GIL prevents parallel Python bytecode; shared state needs locks |
| `asyncio` | Many concurrent I/O tasks, network clients | One thread, cooperative; blocking calls stall the whole loop |
| `multiprocessing` / `concurrent.futures.ProcessPoolExecutor` | CPU-bound Python | Data must be pickled or placed in shared memory; process start cost |
| Native extensions | Numeric loops | Many release the GIL during heavy compute (library dependent) |

```python
import asyncio

async def poll(name, period):
    while True:
        await asyncio.sleep(period)          # yields to the event loop
        print(f"{name} tick")

async def main():
    async with asyncio.TaskGroup() as tg:    # 3.11+
        tg.create_task(poll("imu", 0.01))
        tg.create_task(poll("camera", 0.033))
        await asyncio.sleep(0.1)             # demo duration; tasks are cancelled on exit

asyncio.run(main())
```

```python
from concurrent.futures import ThreadPoolExecutor, ProcessPoolExecutor

def fetch(url): ...
def heavy(x): return sum(i * i for i in range(x))

with ThreadPoolExecutor(max_workers=8) as pool:
    results = list(pool.map(fetch, urls))

if __name__ == "__main__":                    # required for spawn-based platforms
    with ProcessPoolExecutor() as pool:
        print(list(pool.map(heavy, [10**6] * 4)))
```

**Thread-safety basics**

```python
import threading, queue

lock = threading.Lock()
counter = 0
def inc():
    global counter
    with lock:                 # compound updates are not atomic
        counter += 1

jobs: "queue.Queue[int]" = queue.Queue(maxsize=100)   # thread-safe producer-consumer channel
```

**Key Points**

- Python is **not** a hard real-time language. Garbage collection, the GIL, and interpreter overhead introduce variable latency, so keep deadline-critical control loops in C++ or on a real-time controller, and use Python for supervision, tooling, and non-critical loops.
- Never block the asyncio event loop with `time.sleep` or long computation. Use `await asyncio.sleep`, `asyncio.to_thread`, or an executor.
- Use `time.monotonic()` and `time.perf_counter()` for intervals. `time.time()` can jump when the wall clock is adjusted.
- Daemon threads are killed abruptly at interpreter exit and may not run cleanup code. Prefer explicit stop events (`threading.Event`).

### Type Hints and Static Analysis

Type hints are annotations that are ignored at runtime unless a tool uses them. Static checkers (`mypy`, `pyright`) verify them.

```python
from typing import Optional, Callable, TypeVar, Iterable, Literal, TypedDict
import numpy as np
from numpy.typing import NDArray

T = TypeVar("T")

def first(items: Iterable[T], default: T | None = None) -> T | None:   # `X | Y` syntax: 3.10+
    return next(iter(items), default)

Vec = NDArray[np.float64]

def integrate(q: Vec, dq: Vec, dt: float) -> Vec:
    return q + dq * dt

Mode = Literal["idle", "position", "torque"]

class Command(TypedDict):
    joint: str
    value: float

Callback = Callable[[float, Vec], None]
```

- Adopt hints incrementally at module boundaries and public APIs first.
- Use `dataclass`, `TypedDict`, or `pydantic` (third-party) models to validate structured configuration and message payloads.
- Run a formatter and linter (`ruff` or `black` plus `flake8`) and a type checker in CI.

### Testing

```python
# tests/test_kinematics.py
import math
import numpy as np
import pytest
from robot_tools.kinematics import fk_2link

@pytest.mark.parametrize(
    "q, expected",
    [((0.0, 0.0), (2.0, 0.0)), ((math.pi / 2, 0.0), (0.0, 2.0))],
)
def test_fk_known_poses(q, expected):
    np.testing.assert_allclose(fk_2link(1.0, 1.0, q), expected, atol=1e-12)

def test_invalid_length_raises():
    with pytest.raises(ValueError, match="length"):
        fk_2link(-1.0, 1.0, (0.0, 0.0))

@pytest.fixture
def fake_device():
    class Dev:
        def read(self): return 1000
        def flush(self): pass
    return Dev()
```

- Use `pytest` fixtures for setup, `parametrize` for tables of cases, and `unittest.mock` (`Mock`, `patch`) or dependency injection to replace hardware.
- Use `hypothesis` (third-party) for property-based tests such as "forward then inverse kinematics recovers the pose within tolerance".
- Measure coverage with `pytest-cov`, and keep hardware-in-the-loop tests separate from fast unit tests using markers (`@pytest.mark.hardware`).

### Logging

```python
import logging

def setup_logging(level=logging.INFO):
    logging.basicConfig(
        level=level,
        format="%(asctime)s %(levelname)s %(name)s: %(message)s",
    )

log = logging.getLogger("robot.arm")
log.info("homing joint %s", "shoulder")          # lazy formatting: no string built if disabled
log.warning("torque %.2f near limit", 9.7)
try:
    1 / 0
except ZeroDivisionError:
    log.exception("unrecoverable math error")    # includes traceback
```

Use `logging` rather than `print` in libraries, configure it once in the application entry point, and use `%`-style lazy arguments to avoid needless formatting cost. In ROS 2 nodes, use `self.get_logger()` so messages reach the ROS logging system.

### Command-Line Tools and Configuration

```python
import argparse

def parse_args(argv=None):
    p = argparse.ArgumentParser(description="Calibrate joint offsets")
    p.add_argument("--port", default="/dev/ttyUSB0")
    p.add_argument("--samples", type=int, default=100)
    p.add_argument("--dry-run", action="store_true")
    p.add_argument("config", type=Path)
    return p.parse_args(argv)           # argv parameter makes the parser testable
```

Keep secrets out of source and out of logs. Read them from environment variables (`os.environ`) or a secrets manager, and validate configuration at startup, failing early with clear messages.

### Performance and Profiling

1. **Measure first.** Use `time.perf_counter`, `timeit`, `cProfile`, `py-spy` (sampling profiler), `line_profiler`, and `tracemalloc` for memory.
2. **Choose algorithms and data structures first**, for example a `set` for membership instead of scanning a `list`.
3. **Vectorize** with NumPy, and avoid per-element Python loops over large arrays.
4. **Avoid repeated work** in loops: hoist invariant computation, cache with `lru_cache`, and use local variable aliases in very hot loops.
5. **Use generators** for streaming and avoid building large intermediate lists.
6. **Move hot spots to compiled code** with Numba, Cython, pybind11 or nanobind, or Rust extensions, once profiling proves the need.
7. **Use `__slots__`** (or `dataclass(slots=True)`) to reduce per-instance memory for large numbers of small objects.

```python
import timeit
setup = "import numpy as np; a = np.random.rand(1_000_000)"
print(timeit.timeit("sum(x * x for x in a)", setup=setup, number=1))       # Python loop over array
print(timeit.timeit("float(a @ a)", setup=setup, number=1))                # vectorized
```

Relative timings depend on hardware, versions, and array size, so run the comparison on your target system.

### Common Idioms

```python
# Swap and unpack
a, b = b, a
first, *middle, last = [1, 2, 3, 4, 5]

# Dictionary helpers
cfg = {"kp": 1.0}
kd = cfg.get("kd", 0.1)
cfg.setdefault("ki", 0.0)
merged = {**defaults, **overrides}                # or defaults | overrides in 3.9+

# Sorting with a key and stable order
waypoints.sort(key=lambda w: (w.priority, w.time))

# Enumerate and zip
for i, (name, limit) in enumerate(zip(names, limits, strict=True)):
    ...

# Safe temp files and directories
import tempfile
with tempfile.TemporaryDirectory() as tmp:
    ...

# Time-stamped, monotonic loop timing (soft timing only)
import time
period = 0.02
next_t = time.monotonic()
while running:
    step()
    next_t += period
    time.sleep(max(0.0, next_t - time.monotonic()))
```

### Common Pitfalls

1. **Mutable default arguments** that persist across calls.
2. **Aliasing surprises**: `b = a` shares the object, and `[[0] * 3] * 3` repeats one inner list three times.
3. **Late-binding closures** in loops and lambdas.
4. **Float equality** and accumulated rounding error. Use `math.isclose`, `np.isclose`, and tolerances.
5. **Modifying a list while iterating** over it. Iterate over a copy or build a new list.
6. **Bare `except:`** and swallowed exceptions that hide hardware faults.
7. **Blocking calls inside `asyncio`** and long callbacks in a ROS 2 executor thread.
8. **Assuming threads give CPU parallelism** for pure Python code.
9. **`is` for value comparison** (`x is 1000`). Small-integer caching makes it appear to work and then fail.
10. **Using `time.time()`** for durations, or `datetime.now()` for timestamps that must be timezone-aware and monotonic.
11. **Unbounded queues and logs** in long-running robots, which grow until memory is exhausted.
12. **Unsafe deserialization** (`pickle`, `yaml.load`) and shell injection with `subprocess.run(cmd, shell=True)` on untrusted input. Pass an argument list and leave `shell=False`.
13. **NumPy view and copy confusion**, dtype overflow, and shape errors from broadcasting `(N,)` against `(N, 1)`.
14. **Shadowing built-ins** (`list`, `id`, `type`) or standard-library module names with local variables and files.

**Conclusion**

Python's value in robotics comes from combining a small, consistent language model with a large scientific ecosystem. Engineers who understand names and mutability, iteration and generator protocols, context managers, dataclasses and protocols, exception handling, and the concurrency model (including what the GIL does and does not permit) write scripts that are more reliable and easier to maintain. Pair this with NumPy vectorization, type hints, pytest-based testing, structured logging, and profiling-driven optimization. Keep hard real-time and throughput-critical paths in compiled code, and use Python where its expressiveness and ecosystem give the greatest leverage: orchestration, analysis, tooling, and integration.

**Related Topics**

- Python data model in depth: descriptors, metaclasses, `__slots__`, and the import system
- NumPy internals: strides, memory layout, `einsum`, and structured arrays
- SciPy for optimization, interpolation, signal processing, and rotations (`scipy.spatial.transform`)
- `rclpy` node structure, executors, callback groups, and QoS in ROS 2
- `asyncio` patterns for robotics networking and its interaction with ROS 2 executors
- Python-C++ bindings with pybind11 and nanobind
- Numba, Cython, and JAX for accelerating numerical code
- Packaging and distribution: wheels, `uv`, `pip-tools`, and reproducible environments
- Property-based testing with `hypothesis` and hardware-in-the-loop test design
- Data logging formats: rosbag2 (MCAP), Parquet, HDF5, and Arrow
- Profiling tools: `py-spy`, `scalene`, `line_profiler`, and `tracemalloc`
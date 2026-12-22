## Object-Oriented and Functional Programming Concepts


### Overview

Cyber-Physical Systems (CPS) couple software with physical processes, and Industry 4.0 factories connect many heterogeneous devices, gateways, and analytics services. As these systems grow, code organization becomes as important as algorithmic correctness. Two paradigms dominate how that code is structured:

- **Object-Oriented Programming (OOP)** organizes software around *objects* that bundle state and behavior. It maps naturally onto physical assets: a `Motor`, `Valve`, or `TemperatureSensor` becomes a class with data (setpoint, calibration) and operations (start, read).
- **Functional Programming (FP)** organizes software around *functions* that transform data, favoring immutability and the absence of side effects. It maps naturally onto signal processing, telemetry pipelines, and stream analytics, where data flows through a chain of transformations.

Neither paradigm is universally superior. Practical CPS software combines them: objects model devices and lifecycles, and pure functions implement filters, conversions, and validation.

**Key Points**

- OOP manages complexity by encapsulating state behind interfaces, so devices with different internals can be used uniformly.
- FP manages complexity by minimizing shared mutable state, which improves testability and reduces concurrency defects.
- Examples use Python 3.10 or later and C11. Language features and behavior may vary by version and compiler.

### Paradigms in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">OOP and FP Roles in CPS Software (svg_diagram)</text>
<rect x="30" y="50" width="320" height="130" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="190" y="76" text-anchor="middle" font-weight="bold">Object-Oriented</text>
<text x="190" y="102" text-anchor="middle">Device models and drivers</text>
<text x="190" y="122" text-anchor="middle">State machines and lifecycles</text>
<text x="190" y="142" text-anchor="middle">Plugin and protocol adapters</text>
<text x="190" y="162" text-anchor="middle">Digital twin entities</text>
<rect x="410" y="50" width="320" height="130" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="570" y="76" text-anchor="middle" font-weight="bold">Functional</text>
<text x="570" y="102" text-anchor="middle">Signal filters and conversions</text>
<text x="570" y="122" text-anchor="middle">Stream and batch pipelines</text>
<text x="570" y="142" text-anchor="middle">Validation and rule evaluation</text>
<text x="570" y="162" text-anchor="middle">Parallel and distributed maps</text>
<line x1="350" y1="115" x2="410" y2="115" stroke="#333" stroke-width="2" />
<text x="380" y="108" text-anchor="middle" font-size="10">combine</text>
<rect x="30" y="210" width="700" height="60" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="245" text-anchor="middle">Goal: maintainable, testable, extensible, predictable code</text>
</svg>

### Part I: Object-Oriented Programming

#### Core Concepts

| Concept | Meaning | CPS example |
| --- | --- | --- |
| Class | Blueprint defining data and behavior | `Sensor` class |
| Object (instance) | Concrete realization of a class | `temp_A = Sensor(...)` |
| Encapsulation | Hiding internal state behind an interface | Private calibration offset |
| Abstraction | Exposing essential operations only | `read()` hides bus protocol |
| Inheritance | A class derives from another | `ThermocoupleSensor` extends `Sensor` |
| Polymorphism | Different types respond to the same call | `device.read()` works on any device |
| Composition | Object built from other objects | `Robot` has `Motor`s and `Sensor`s |

#### Classes and Encapsulation in Python

```python
class TemperatureSensor:
    def __init__(self, sensor_id: str, offset: float = 0.0):
        self.sensor_id = sensor_id
        self._offset = offset          # convention: leading underscore = internal
        self._last = None

    def _read_raw(self) -> float:
        return 25.0                    # placeholder for hardware access

    def read(self) -> float:
        self._last = self._read_raw() + self._offset
        return self._last

    @property
    def last(self):
        return self._last

s = TemperatureSensor("temp-A", offset=-0.5)
print(s.read(), s.last)
```

**Output**

```text
24.5 24.5
```

Python does not enforce privacy. A leading underscore is a naming convention, and double underscores trigger name mangling rather than true access control.

#### Encapsulation in C (Opaque Types)

C has no classes, but the same idea is achieved with opaque pointers, where the header exposes only an incomplete type.

```c
/* sensor.h */
#ifndef SENSOR_H
#define SENSOR_H
typedef struct Sensor Sensor;                 /* incomplete type: layout hidden */

Sensor *sensor_create(int id, float offset);
float   sensor_read(Sensor *s);
void    sensor_destroy(Sensor *s);
#endif
```

```c
/* sensor.c */
#include <stdlib.h>
#include "sensor.h"

struct Sensor { int id; float offset; float last; };

Sensor *sensor_create(int id, float offset) {
    Sensor *s = malloc(sizeof *s);
    if (s) { s->id = id; s->offset = offset; s->last = 0.0f; }
    return s;
}

float sensor_read(Sensor *s) {
    s->last = 25.0f + s->offset;              /* placeholder for hardware access */
    return s->last;
}

void sensor_destroy(Sensor *s) { free(s); }
```

Callers cannot access fields directly, so the implementation can change without breaking client code.

#### Inheritance and Polymorphism

Inheritance expresses an *is-a* relationship. Polymorphism lets code depend on an abstract interface rather than concrete types. Python's `abc` module defines abstract base classes.

```python
from abc import ABC, abstractmethod

class Device(ABC):
    def __init__(self, name: str):
        self.name = name

    @abstractmethod
    def read(self) -> float: ...

class Thermocouple(Device):
    def read(self) -> float:
        return 310.2

class PressureTransducer(Device):
    def read(self) -> float:
        return 101.3

def poll(devices):
    for d in devices:
        print(f"{d.name}: {d.read()}")

poll([Thermocouple("tc-1"), PressureTransducer("pt-1")])
```

**Output**

```text
tc-1: 310.2
pt-1: 101.3
```

`poll` works with any object that implements `read`, including future device types, without modification. This is the Open/Closed Principle in practice.

#### Polymorphism in C with Function Pointers

C implements dynamic dispatch manually with a table of function pointers (a "vtable").

```c
#include <stdio.h>

typedef struct Device Device;
typedef struct {
    float (*read)(Device *self);
} DeviceOps;

struct Device {
    const DeviceOps *ops;
    const char *name;
};

static float tc_read(Device *d) { (void)d; return 310.2f; }
static float pt_read(Device *d) { (void)d; return 101.3f; }

static const DeviceOps TC_OPS = { tc_read };
static const DeviceOps PT_OPS = { pt_read };

int main(void) {
    Device devs[] = { { &TC_OPS, "tc-1" }, { &PT_OPS, "pt-1" } };
    for (int i = 0; i < 2; ++i)
        printf("%s: %.1f\n", devs[i].name, devs[i].ops->read(&devs[i]));
    return 0;
}
```

This pattern is common in device driver frameworks and hardware abstraction layers (HALs). Because the ops tables are `const`, they can live in flash on microcontrollers.

```mermaid
classDiagram
    class Device {
        \<\<abstract\>\>
        +name: str
        +read() float
    }
    class Thermocouple {
        +read() float
    }
    class PressureTransducer {
        +read() float
    }
    Device <|-- Thermocouple
    Device <|-- PressureTransducer
```

#### Composition over Inheritance

Deep inheritance hierarchies become brittle. A common guideline is to prefer composition (a *has-a* relationship) and delegate work to component objects.

```python
class Motor:
    def set_speed(self, rpm: float): self.rpm = rpm

class Encoder:
    def position(self) -> float: return 0.0

class Axis:
    def __init__(self, motor: Motor, encoder: Encoder):
        self.motor, self.encoder = motor, encoder    # dependency injection

    def move_to(self, target: float):
        error = target - self.encoder.position()
        self.motor.set_speed(10.0 * error)
```

Passing dependencies in through the constructor (dependency injection) lets tests substitute simulated hardware.

#### Dataclasses, Special Methods, and Value Objects

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Reading:
    sensor_id: str
    value: float
    timestamp_ms: int

    def __post_init__(self):
        if not (-273.15 <= self.value <= 5000):
            raise ValueError("value out of physical range")

r = Reading("temp-A", 24.5, 1_700_000_000_000)
```

A frozen dataclass is immutable, which blends OOP with functional style. Special (dunder) methods such as `__eq__`, `__repr__`, `__iter__`, and `__enter__`/`__exit__` let objects integrate with language syntax. Context managers are especially useful for guaranteed resource release:

```python
class BusSession:
    def __enter__(self):
        print("bus acquired")
        return self
    def __exit__(self, exc_type, exc, tb):
        print("bus released")
        return False          # do not suppress exceptions

with BusSession() as bus:
    pass
```

**Output**

```text
bus acquired
bus released
```

#### The State Pattern for Device Lifecycles

Physical equipment moves through defined modes. Encoding each mode as an object avoids large `if/elif` chains.

```python
class State:
    def handle(self, ctx, event): raise NotImplementedError

class Idle(State):
    def handle(self, ctx, event):
        if event == "start":
            ctx.state = Running()

class Running(State):
    def handle(self, ctx, event):
        if event == "stop":
            ctx.state = Idle()
        elif event == "overtemp":
            ctx.state = Fault()

class Fault(State):
    def handle(self, ctx, event):
        if event == "reset":
            ctx.state = Idle()

class Machine:
    def __init__(self): self.state = Idle()
    def dispatch(self, event): self.state.handle(self, event)

m = Machine()
for e in ("start", "overtemp", "reset"):
    m.dispatch(e)
    print(e, "->", type(m.state).__name__)
```

**Output**

```text
start -> Running
overtemp -> Fault
reset -> Idle
```

#### Common Design Patterns in CPS

| Pattern | Purpose | CPS use |
| --- | --- | --- |
| Observer | Notify subscribers of changes | Publish sensor updates to dashboards and loggers |
| Strategy | Swap algorithms at runtime | Choose PID, bang-bang, or MPC controller |
| Adapter | Convert one interface to another | Wrap Modbus, OPC UA, or MQTT behind one API |
| Factory | Create objects without naming concrete types | Instantiate drivers from a config file |
| Singleton | Single shared instance | Hardware bus manager (use sparingly) |
| Command | Encapsulate requests as objects | Queued, logged, undoable actuator commands |

```python
class Observable:
    def __init__(self): self._subs = []
    def subscribe(self, fn): self._subs.append(fn)
    def publish(self, value):
        for fn in self._subs:
            fn(value)

temp = Observable()
temp.subscribe(lambda v: print("log:", v))
temp.subscribe(lambda v: print("alarm!" if v > 80 else "ok"))
temp.publish(91.0)
```

**Output**

```text
log: 91.0
alarm!
```

#### SOLID Principles

| Principle | Statement |
| --- | --- |
| Single Responsibility | A class has one reason to change |
| Open/Closed | Open for extension, closed for modification |
| Liskov Substitution | Subtypes must be usable wherever the base type is expected |
| Interface Segregation | Prefer small, focused interfaces |
| Dependency Inversion | Depend on abstractions, not concrete implementations |

These are design heuristics rather than laws. Applying them rigidly can add unnecessary indirection, especially on resource-constrained targets.

### Part II: Functional Programming

#### Core Concepts

| Concept | Meaning | CPS example |
| --- | --- | --- |
| Pure function | Output depends only on inputs, no side effects | Unit conversion |
| Immutability | Data is not modified after creation | Frozen telemetry record |
| First-class functions | Functions are values | Pass a filter as an argument |
| Higher-order function | Takes or returns functions | `map`, `filter`, `reduce` |
| Closure | Function capturing surrounding variables | Configurable scaling function |
| Recursion | Repetition through self-reference | Tree traversal |
| Function composition | Chain functions into pipelines | Calibrate, filter, then validate |
| Referential transparency | A call can be replaced by its result | Enables caching and reasoning |

#### Pure Functions versus Side Effects

```python
# Impure: depends on and mutates external state
total = 0
def accumulate(x):
    global total
    total += x
    return total

# Pure: same input always yields same output, nothing else changes
def celsius_to_fahrenheit(c: float) -> float:
    return c * 9 / 5 + 32
```

Pure functions are easy to unit test, safe to run in parallel, and cacheable. Side effects (I/O, actuator writes, logging) cannot be eliminated in a CPS, so a common strategy is to push them to the *edges* of the program and keep the core pure.

```mermaid
flowchart LR
    subgraph Impure_Shell
        A[Read sensor I/O]
        F[Write actuator I/O]
    end
    subgraph Pure_Core
        B[Calibrate] --> C[Filter] --> D[Validate] --> E[Control law]
    end
    A --> B
    E --> F
```

#### Higher-Order Functions: map, filter, reduce

```python
from functools import reduce

raw = [102, 98, -999, 105, 101]          # -999 marks a bad reading

valid   = list(filter(lambda x: x > 0, raw))
scaled  = list(map(lambda x: x * 0.1, valid))
total   = reduce(lambda a, b: a + b, scaled, 0.0)

print(valid, [round(x, 1) for x in scaled], round(total, 1))
```

**Output**

```text
[102, 98, 105, 101] [10.2, 9.8, 10.5, 10.1] 40.6
```

Idiomatic Python often prefers comprehensions and generator expressions, which express the same idea:

```python
scaled = [x * 0.1 for x in raw if x > 0]
```

#### Closures and Partial Application

A closure remembers variables from its defining scope. This is useful for building configured processing functions.

```python
from functools import partial

def make_scaler(gain: float, offset: float):
    def scale(x: float) -> float:
        return gain * x + offset
    return scale

thermistor = make_scaler(0.1, -40.0)
print(thermistor(650))

def scale(x, gain, offset):
    return gain * x + offset

pressure = partial(scale, gain=0.01, offset=0.0)
print(pressure(10130))
```

**Output**

```text
25.0
101.3
```

#### Function Composition and Pipelines

```python
from functools import reduce

def compose(*fns):
    """compose(f, g, h)(x) == f(g(h(x)))"""
    return reduce(lambda f, g: lambda x: f(g(x)), fns)

calibrate = lambda x: x * 0.1 - 40.0
clamp     = lambda x: max(-50.0, min(150.0, x))
round1    = lambda x: round(x, 1)

pipeline = compose(round1, clamp, calibrate)
print(pipeline(650), pipeline(9999))
```

**Output**

```text
25.0
150.0
```

Mathematically, composition is written $(f \circ g)(x) = f(g(x))$. A pipeline of $n$ stages is $f_n \circ \dots \circ f_2 \circ f_1$.

#### Lazy Evaluation with Generators

Generators produce values on demand, which suits unbounded sensor streams because memory use stays constant.

```python
import itertools

def sensor_stream():
    n = 0
    while True:
        yield 20.0 + (n % 5)
        n += 1

def above(threshold, stream):
    return (x for x in stream if x > threshold)

first_alarms = list(itertools.islice(above(22.0, sensor_stream()), 3))
print(first_alarms)
```

**Output**

```text
[23.0, 24.0, 23.0]
```

#### Immutability and Persistent Data

Immutable data prevents accidental modification and makes concurrent access safer.

```python
from dataclasses import dataclass, replace

@dataclass(frozen=True)
class Setpoint:
    temp: float
    ramp: float

sp = Setpoint(80.0, 2.0)
sp2 = replace(sp, temp=85.0)      # new object; sp is unchanged
print(sp, sp2)
```

Immutable records create new objects on change, which costs allocation. In firmware, the equivalent discipline is passing `const` pointers and copying small structs by value.

#### Recursion and Tail Calls

```python
def flatten(tree):
    """Flatten a nested device hierarchy into a list of leaf IDs."""
    if not isinstance(tree, list):
        return [tree]
    return [leaf for child in tree for leaf in flatten(child)]

print(flatten(["plant", ["line1", ["m1", "m2"]], ["line2", ["m3"]]]))
```

**Output**

```text
['plant', 'line1', 'm1', 'm2', 'line2', 'm3']
```

CPython does not perform tail-call optimization and has a recursion depth limit (commonly 1000 by default), so deep recursion should be rewritten iteratively. In embedded C, recursion is often prohibited by safety standards because stack usage cannot be bounded statically.

#### Functional Techniques in C

C supports function pointers, enabling higher-order functions and callbacks.

```c
#include <stddef.h>
#include <stdio.h>

typedef float (*Transform)(float);

static float to_fahrenheit(float c) { return c * 9.0f / 5.0f + 32.0f; }
static float halve(float x)         { return x * 0.5f; }

void map_in_place(float *a, size_t n, Transform f) {
    for (size_t i = 0; i < n; ++i) a[i] = f(a[i]);
}

int main(void) {
    float t[3] = {0.0f, 25.0f, 100.0f};
    map_in_place(t, 3, to_fahrenheit);
    for (int i = 0; i < 3; ++i) printf("%.1f ", t[i]);
    printf("\n");
    return 0;
}
```

**Output**

```text
32.0 77.0 212.0
```

C has no closures. The idiomatic workaround is a callback that accepts a `void *context` argument carrying captured state.

```c
typedef float (*TransformCtx)(float x, void *ctx);

typedef struct { float gain, offset; } ScaleCfg;

static float scale_cb(float x, void *ctx) {
    const ScaleCfg *c = ctx;
    return c->gain * x + c->offset;
}
```

### Combining OOP and FP in a CPS Pipeline

A practical architecture uses objects for stateful devices and pure functions for data transformations.

```python
from dataclasses import dataclass
from typing import Callable, Iterable

@dataclass(frozen=True)
class Reading:
    sensor_id: str
    value: float

Stage = Callable[[Reading], Reading]

def scale(gain: float) -> Stage:
    return lambda r: Reading(r.sensor_id, r.value * gain)

def clip(lo: float, hi: float) -> Stage:
    return lambda r: Reading(r.sensor_id, max(lo, min(hi, r.value)))

class Channel:
    """Stateful object (OOP) applying a pure pipeline (FP)."""
    def __init__(self, name: str, stages: Iterable[Stage]):
        self.name, self._stages = name, tuple(stages)
        self.count = 0

    def process(self, r: Reading) -> Reading:
        for st in self._stages:
            r = st(r)
        self.count += 1
        return r

ch = Channel("temp-A", [scale(0.1), clip(0.0, 100.0)])
print(ch.process(Reading("temp-A", 1500.0)), ch.count)
```

**Output**

```text
Reading(sensor_id='temp-A', value=100.0) 1
```

The `Channel` object owns mutable bookkeeping (`count`), while the transformation stages remain pure and independently testable.

### Comparison of Paradigms

| Aspect | OOP | FP |
| --- | --- | --- |
| Primary unit | Object (state plus behavior) | Function (input to output) |
| State | Encapsulated, mutable | Minimized, immutable |
| Reuse mechanism | Inheritance, composition, interfaces | Composition, higher-order functions |
| Concurrency | Needs synchronization for shared state | Simpler when data is immutable |
| Testing | Often needs mocks or fakes | Direct input/output assertions |
| Best fit | Devices, lifecycles, plugin systems | Transformations, analytics, pipelines |
| Typical risks | Deep hierarchies, hidden coupling | Allocation overhead, awkward I/O modeling |

### Embedded and Real-Time Considerations

- **Dynamic dispatch has a cost.** A virtual or function-pointer call adds indirection that can hinder inlining and worst-case execution time (WCET) analysis. It is usually acceptable, but measure on the target [Inference].
- **Avoid hidden allocation.** Closures, generators, and immutable copies in Python allocate memory. Python is therefore better suited to supervisory and gateway layers than to hard real-time loops.
- **Prefer static allocation in C.** Use fixed pools and preallocated structs rather than `malloc` in steady-state control code.
- **Keep the pure core large.** The more logic in pure functions, the more of it can be validated by simulation and unit tests before touching hardware.
- **Isolate I/O.** Wrapping hardware access behind an interface enables testing against simulated devices, which is important when physical testing is costly or unsafe.

### Testing Strategies

```python
# Test a pure function directly
def test_fahrenheit():
    assert celsius_to_fahrenheit(100.0) == 212.0

# Test an OOP component using a fake device (dependency injection)
class FakeMotor:
    def __init__(self): self.rpm = None
    def set_speed(self, rpm): self.rpm = rpm

class FakeEncoder:
    def position(self): return 2.0

def test_axis_moves_toward_target():
    m = FakeMotor()
    Axis(m, FakeEncoder()).move_to(5.0)
    assert m.rpm == 30.0
```

Property-based testing (for example with the `hypothesis` library) suits pure functions well, since invariants such as "output is always within clamp limits" can be checked across many generated inputs.

### Common Pitfalls

- **Overusing inheritance:** deep hierarchies couple subclasses to base-class internals. Prefer composition and interfaces.
- **Mutable default arguments in Python:** `def f(x, buf=[])` shares one list across calls.
- **Late-binding closures in loops:** closures created in a loop capture the *variable*, not its value at that iteration.

```python
fns = [lambda: i for i in range(3)]
print([f() for f in fns])                 # [2, 2, 2]

fns = [lambda i=i: i for i in range(3)]   # bind current value
print([f() for f in fns])                 # [0, 1, 2]
```

- **Hidden side effects in "pure" code:** logging, time reads, and random numbers make functions impure. Inject them as parameters.
- **Reference cycles and shared mutation:** objects holding references to each other complicate lifetime and ownership, particularly in C where they invite leaks and dangling pointers.
- **Treating paradigms as dogma:** choose the style that fits the problem and the target hardware.

**Conclusion**

Object-oriented programming provides structure for modeling physical assets, lifecycles, and extensible interfaces, while functional programming provides predictable, testable transformations for signals and data streams. In CPS and Industry 4.0 software, the strongest designs pair the two: encapsulated objects manage state and hardware access, and a pure functional core performs calibration, filtering, validation, and analytics. Understanding how each paradigm is expressed in both Python and C allows the same design principles to span firmware, gateways, and cloud services.

**Related Topics**

- Design patterns (Gang of Four) and architectural patterns for embedded systems
- Interface-based design and hardware abstraction layers (HALs)
- Reactive programming and stream processing frameworks
- Type systems, generics, and static typing with `mypy`
- Concurrency models: actors, message passing, and immutability
- Domain-driven design for digital twins and asset models
- Unit testing, mocking, and property-based testing
- Functional languages and features in Rust, Haskell, and Scala
- Real-time and safety-critical coding standards (MISRA C)
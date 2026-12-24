## Programming Fundamentals in Python and C


### Overview

Cyber-Physical Systems (CPS) tightly couple computation with physical processes such as motors, sensors, valves, and conveyors. Industry 4.0 extends this to networked factories where field devices, edge gateways, and cloud analytics exchange data continuously. Two languages cover most of this stack:

- **C** targets the *deterministic, resource-constrained* layer: microcontroller firmware, device drivers, real-time control loops, protocol stacks, and performance-critical libraries.
- **Python** targets the *orchestration, analytics, and integration* layer: data acquisition, prototyping, machine learning, dashboards, test automation, and gateway logic.

**Key Points**

- C gives direct control over memory layout, integer widths, and hardware registers. The cost is manual memory management and undefined behavior when rules are violated.
- Python gives productivity, a large ecosystem, and safety from most memory errors. The cost is interpreter overhead, a non-deterministic garbage collector, and limited real-time guarantees.
- Language behavior may vary by compiler, target architecture, and interpreter version. Examples below assume a C11 compiler (GCC/Clang) and CPython 3.10 or later.

### Language Roles in a CPS Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Language Roles Across the CPS Stack (svg_diagram)</text>
<rect x="30" y="50" width="200" height="90" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="130" y="80" text-anchor="middle" font-weight="bold">Cloud / Analytics</text>
<text x="130" y="102" text-anchor="middle">Python (ML, ETL, APIs)</text>
<rect x="260" y="50" width="200" height="90" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="360" y="80" text-anchor="middle" font-weight="bold">Edge Gateway</text>
<text x="360" y="102" text-anchor="middle">Python + C extensions</text>
<rect x="490" y="50" width="200" height="90" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="590" y="80" text-anchor="middle" font-weight="bold">Field Controller</text>
<text x="590" y="102" text-anchor="middle">C (RTOS / bare metal)</text>
<rect x="490" y="190" width="200" height="70" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="590" y="222" text-anchor="middle" font-weight="bold">Sensors / Actuators</text>
<text x="590" y="242" text-anchor="middle">Physical process</text>
<line x1="230" y1="95" x2="260" y2="95" stroke="#333" stroke-width="2" />
<line x1="460" y1="95" x2="490" y2="95" stroke="#333" stroke-width="2" />
<line x1="590" y1="140" x2="590" y2="190" stroke="#333" stroke-width="2" />
<text x="245" y="88" text-anchor="middle" font-size="10">MQTT</text>
<text x="475" y="88" text-anchor="middle" font-size="10">Modbus</text>
<text x="640" y="170" text-anchor="middle" font-size="10">ADC/PWM</text>
</svg>

### Execution Models

| Aspect | C | Python (CPython) |
| --- | --- | --- |
| Translation | Ahead-of-time compiled to native machine code | Source compiled to bytecode, executed by a virtual machine |
| Typing | Static, weak (implicit conversions allowed) | Dynamic, strong |
| Memory | Manual (stack, static, heap) | Automatic (reference counting plus cyclic GC) |
| Timing | Predictable when written carefully | Non-deterministic pauses possible |
| Typical output | Firmware image, shared library, executable | Scripts, packages, services |

The C build pipeline consists of four stages:

1. **Preprocessing** expands `#include` and `#define`.
2. **Compilation** translates to assembly.
3. **Assembly** produces object files.
4. **Linking** resolves symbols into an executable.

```bash
gcc -std=c11 -Wall -Wextra -O2 -c sensor.c -o sensor.o
gcc sensor.o main.o -o controller
```

```mermaid
flowchart LR
    subgraph C_Toolchain
        A[.c source] --> B[Preprocessor]
        B --> C[Compiler]
        C --> D[Assembler .o]
        D --> E[Linker]
        E --> F[Native binary / firmware]
    end
    subgraph Python_Runtime
        G[.py source] --> H[Bytecode compiler]
        H --> I[.pyc bytecode]
        I --> J[Python VM]
    end
```

### Variables, Types, and Data Representation

#### C: Fixed-Width Integers

The size of `int` and `long` is implementation-defined. Embedded and protocol code should use the fixed-width types from `<stdint.h>`.

```c
#include <stdint.h>
#include <stdbool.h>

uint8_t  status   = 0x01;      /* 8-bit unsigned  */
int16_t  raw_temp = -1250;     /* 16-bit signed   */
uint32_t ticks    = 0;         /* 32-bit unsigned */
float    voltage  = 3.3f;      /* single precision */
bool     alarm    = false;
```

Signed integer overflow is undefined behavior in C. Unsigned overflow wraps modulo $2^N$, which is well defined and is what free-running tick counters rely on.

#### Python: Arbitrary-Precision Integers and IEEE 754 Floats

```python
count = 10**30          # int has no fixed width
temp = 23.5             # float is a C double (IEEE 754 binary64 on most platforms)
alarm = False
label = "pump-01"       # str is Unicode text
frame = b"\x01\x03\x00" # bytes is immutable binary data
```

#### Floating-Point Caveats

Floating-point numbers have finite precision. With machine epsilon $\epsilon$, a representable value $x$ is approximated as:

$$fl(x) = x(1 + \delta), \quad |\delta| \le \epsilon$$

For binary32, $\epsilon \approx 1.19 \times 10^{-7}$. For binary64, $\epsilon \approx 2.22 \times 10^{-16}$. Never compare floats with `==`. Compare within a tolerance instead:

```python
import math
math.isclose(0.1 + 0.2, 0.3, rel_tol=1e-9)   # True
```

```c
#include <math.h>
bool nearly_equal(float a, float b, float tol) { return fabsf(a - b) <= tol; }
```

### Operators and Bit Manipulation

Bitwise operations are essential for register access, flags, and protocol fields. The operators are identical in both languages: `&`, `|`, `^`, `~`, `\<\<`, `\>\>`.

```c
#define BIT(n)          (1u \<\< (n))
#define SET_BIT(r, n)   ((r) |=  BIT(n))
#define CLEAR_BIT(r, n) ((r) &= ~BIT(n))
#define TOGGLE_BIT(r,n) ((r) ^=  BIT(n))
#define READ_BIT(r, n)  (((r) \>\> (n)) & 1u)

uint8_t ctrl = 0;
SET_BIT(ctrl, 3);      /* 0b00001000 */
```

```python
ctrl = 0
ctrl |= 1 \<\< 3         # set bit 3
ctrl &= ~(1 << 3)      # clear bit 3
is_set = (ctrl \>\> 3) & 1
```

**Output**

```text
ctrl after SET_BIT(ctrl, 3): 0x08
```

### Control Flow

Both languages provide conditionals and loops. Python uses indentation for blocks, and C uses braces.

```c
for (size_t i = 0; i < n; ++i) {
    if (samples[i] > LIMIT) { alarm = true; break; }
}

switch (state) {
    case IDLE:    /* ... */ break;
    case RUNNING: /* ... */ break;
    default:      /* fault handling */ break;
}
```

```python
for s in samples:
    if s > LIMIT:
        alarm = True
        break

match state:            # structural pattern matching, Python 3.10+
    case "IDLE":    ...
    case "RUNNING": ...
    case _:         ...
```

A finite state machine (FSM) is the dominant control-flow pattern in CPS. It is a model with a finite set of states and transitions triggered by events. Both languages implement it as a `switch`/`match` over a state variable or as a transition table.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> RUNNING: start_cmd
    RUNNING --> IDLE: stop_cmd
    RUNNING --> FAULT: overtemp
    FAULT --> IDLE: reset && temp_ok
```

### Functions and Modularity

#### C

C requires declarations before use. Headers hold declarations and `.c` files hold definitions. Include guards prevent double inclusion.

```c
/* pid.h */
#ifndef PID_H
#define PID_H

typedef struct {
    float kp, ki, kd;
    float integral, prev_err;
    float out_min, out_max;
} Pid;

void  pid_init(Pid *p, float kp, float ki, float kd, float lo, float hi);
float pid_step(Pid *p, float setpoint, float measurement, float dt);

#endif
```

Arguments are passed by value. To let a function modify the caller's data, pass a pointer.

#### Python

```python
def clamp(x: float, lo: float, hi: float) -> float:
    """Limit x to [lo, hi]."""
    return max(lo, min(hi, x))
```

Python supports default arguments, keyword arguments, `*args`/`**kwargs`, closures, and type hints. Type hints are not enforced at runtime.

**Key Points**

- Never use a mutable default argument (for example `def f(x, buf=[])`). The default object is created once and shared across calls.
- Keep functions small and side-effect-explicit so they can be unit tested in isolation.

### Pointers, Arrays, and the C Memory Model

A pointer stores a memory address. An array name in most expressions decays to a pointer to its first element.

```c
int32_t values[4] = {10, 20, 30, 40};
int32_t *p = values;        /* points to values[0] */
*(p + 2) = 99;              /* same as values[2] = 99 */
```

Pointer arithmetic scales by element size: `p + 1` advances by `sizeof(*p)` bytes.

```mermaid
flowchart TB
    subgraph Process_Memory
        T[Text: machine code, read-only]
        D[Data / BSS: globals and statics]
        H[Heap: malloc/free, grows up]
        S[Stack: locals and call frames, grows down]
    end
    T --- D --- H --- S
```

| Region | Lifetime | Typical use |
| --- | --- | --- |
| Stack | Function scope | Local variables, return addresses |
| Static/global | Whole program | Configuration, calibration tables |
| Heap | Until `free` | Dynamically sized buffers |

Many safety-critical embedded standards (for example MISRA C guidelines) discourage or forbid dynamic allocation after initialization, so firmware often uses statically allocated buffers instead.

#### Dynamic Allocation

```c
#include <stdlib.h>

float *buf = malloc(n * sizeof *buf);
if (buf == NULL) { /* handle allocation failure */ }
/* ... use buf ... */
free(buf);
buf = NULL;
```

**Common defects:**

- Buffer overflow (writing past array bounds)
- Use-after-free
- Double free
- Memory leak
- Reading uninitialized memory
- Dangling pointer to a stack variable

All of these are undefined behavior or resource faults. Tools such as AddressSanitizer (`-fsanitize=address`), UBSan (`-fsanitize=undefined`), and Valgrind help detect them.

### Structures, Unions, and Enumerations

```c
typedef enum { SENSOR_OK = 0, SENSOR_TIMEOUT, SENSOR_CRC_ERR } SensorStatus;

typedef struct {
    uint16_t     id;
    float        value;
    uint32_t     timestamp_ms;
    SensorStatus status;
} Reading;
```

The compiler may insert padding between members for alignment. `sizeof(Reading)` can therefore exceed the sum of the member sizes. Do not `memcpy` a struct onto the wire and assume a portable layout, because padding and endianness vary across platforms. Serialize field by field:

```c
void put_u16_be(uint8_t *out, uint16_t v) {
    out[0] = (uint8_t)(v >> 8);
    out[1] = (uint8_t)(v & 0xFF);
}
```

A `union` overlays members on the same storage. Reading a member other than the one last written is permitted in C11 for type punning, but is implementation-dependent in some respects and is not allowed in C++.

### Python Data Structures and Object Orientation

| Type | Mutable | Ordered | Use in CPS |
| --- | --- | --- | --- |
| `list` | Yes | Yes | Sample buffers |
| `tuple` | No | Yes | Fixed records |
| `dict` | Yes | Insertion-ordered | Tag-to-value maps |
| `set` | Yes | No | Unique device IDs |
| `collections.deque` | Yes | Yes | Efficient ring/sliding window |

```python
from dataclasses import dataclass, field
from collections import deque

@dataclass
class Reading:
    sensor_id: int
    value: float
    timestamp_ms: int

@dataclass
class Channel:
    name: str
    window: deque = field(default_factory=lambda: deque(maxlen=8))

    def update(self, x: float) -> float:
        self.window.append(x)
        return sum(self.window) / len(self.window)
```

Comprehensions and generators support concise, memory-efficient streaming:

```python
valid = [r for r in readings if 0.0 <= r.value <= 100.0]

def stream(source):
    for raw in source:
        yield float(raw) * 0.1
```

### Error Handling

#### C: Return Codes

C has no exceptions. Functions conventionally return status codes and write results through pointers.

```c
typedef enum { ERR_NONE = 0, ERR_RANGE, ERR_TIMEOUT } Err;

Err read_temp(float *out) {
    if (out == NULL) return ERR_RANGE;
    /* ... talk to the sensor ... */
    *out = 25.0f;
    return ERR_NONE;
}
```

#### Python: Exceptions

```python
try:
    value = read_register(0x10)
except TimeoutError:
    value = None
except (ValueError, OSError) as exc:
    log.error("read failed: %s", exc)
    raise
else:
    process(value)
finally:
    release_bus()
```

**Key Points**

- Catch specific exceptions, and never silently swallow errors in a control system.
- In C, check every return value that can fail, including `malloc`, `fopen`, and I/O calls.

### Worked Example: Moving-Average Filter

A moving average smooths noisy sensor data. For window size $N$:

$$y[k] = \frac{1}{N}\sum_{i=0}^{N-1} x[k-i]$$

#### C Implementation (Ring Buffer with Running Sum)

```c
#include <stddef.h>
#include <string.h>

#define WINDOW 8

typedef struct {
    float  buf[WINDOW];
    size_t idx, count;
    float  sum;
} MovingAvg;

void ma_init(MovingAvg *m) { memset(m, 0, sizeof *m); }

float ma_update(MovingAvg *m, float x) {
    if (m->count == WINDOW) m->sum -= m->buf[m->idx];
    else                    m->count++;
    m->buf[m->idx] = x;
    m->sum += x;
    m->idx = (m->idx + 1) % WINDOW;
    return m->sum / (float)m->count;
}
```

The running sum makes each update $O(1)$. Accumulated floating-point rounding error can drift over very long runs. Periodically recomputing the sum from the buffer is a common mitigation.

#### Python Implementation

```python
from collections import deque

class MovingAverage:
    def __init__(self, n: int = 8):
        self._w = deque(maxlen=n)

    def update(self, x: float) -> float:
        self._w.append(x)
        return sum(self._w) / len(self._w)

ma = MovingAverage(4)
for x in (10, 12, 11, 30, 12):
    print(round(ma.update(x), 2))
```

**Output**

```text
10.0
11.0
11.0
15.75
16.25
```

### Worked Example: Discrete PID Controller

A Proportional-Integral-Derivative (PID) controller computes a control output $u$ from the error $e = r - y$ between setpoint $r$ and measurement $y$. In discrete form with sample period $\Delta t$:

$$u[k] = K_p\, e[k] + K_i \sum_{j=0}^{k} e[j]\,\Delta t + K_d\, \frac{e[k]-e[k-1]}{\Delta t}$$

#### C Implementation with Anti-Windup Clamping

```c
#include "pid.h"

void pid_init(Pid *p, float kp, float ki, float kd, float lo, float hi) {
    p->kp = kp; p->ki = ki; p->kd = kd;
    p->integral = 0.0f; p->prev_err = 0.0f;
    p->out_min = lo; p->out_max = hi;
}

float pid_step(Pid *p, float setpoint, float meas, float dt) {
    float err = setpoint - meas;
    float candidate_i = p->integral + err * dt;
    float deriv = (err - p->prev_err) / dt;

    float u = p->kp * err + p->ki * candidate_i + p->kd * deriv;

    if (u > p->out_max)      u = p->out_max;   /* saturate */
    else if (u < p->out_min) u = p->out_min;
    else                     p->integral = candidate_i; /* integrate only if not saturated */

    p->prev_err = err;
    return u;
}
```

#### Python Implementation

```python
class PID:
    def __init__(self, kp, ki, kd, out_min, out_max):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self.integral = 0.0
        self.prev_err = 0.0

    def step(self, setpoint: float, meas: float, dt: float) -> float:
        err = setpoint - meas
        cand_i = self.integral + err * dt
        deriv = (err - self.prev_err) / dt
        u = self.kp * err + self.ki * cand_i + self.kd * deriv
        if u > self.out_max:
            u = self.out_max
        elif u < self.out_min:
            u = self.out_min
        else:
            self.integral = cand_i
        self.prev_err = err
        return u

# Simple first-order plant simulation
pid = PID(2.0, 0.5, 0.05, 0.0, 100.0)
y, dt = 0.0, 0.1
for k in range(5):
    u = pid.step(50.0, y, dt)
    y += (u - y) * 0.1
    print(f"k={k} u={u:.2f} y={y:.2f}")
```

Exact printed values depend on the plant model and gains chosen.

**Key Points**

- A fixed, known $\Delta t$ matters. In C, drive the step from a hardware timer interrupt. In Python, timing jitter is larger, so the control loop is usually kept in firmware and Python handles supervisory setpoints.
- Derivative action amplifies noise, so real implementations often low-pass filter the derivative term.

### Interrupts, Volatile, and Shared State in C

Firmware commonly shares data between an Interrupt Service Routine (ISR) and the main loop. The `volatile` qualifier tells the compiler not to cache a variable in a register or optimize away reads and writes.

```c
#include <stdint.h>

static volatile uint8_t data_ready = 0;
static volatile uint16_t adc_value = 0;

void ADC_IRQHandler(void) {          /* name is device-specific */
    adc_value  = read_adc_register();
    data_ready = 1;
}

int main(void) {
    for (;;) {
        if (data_ready) {
            data_ready = 0;
            control_step(adc_value);
        }
    }
}
```

`volatile` does not provide atomicity or memory ordering between threads or cores. For multi-word shared data, disable interrupts briefly around access, or use C11 `<stdatomic.h>` or RTOS primitives. Whether a plain 16-bit read is atomic depends on the processor architecture.

### Concurrency and Timing in Python

CPython's Global Interpreter Lock (GIL) allows only one thread to execute Python bytecode at a time in standard builds. An optional free-threaded build exists in recent releases, but support varies by version and package.

| Workload | Suitable approach |
| --- | --- |
| Many concurrent I/O waits (sensors, MQTT, HTTP) | `asyncio` or threads |
| CPU-heavy computation | `multiprocessing`, NumPy, or C extensions |
| Hard real-time control | Do not rely on Python; use firmware or an RTOS |

```python
import asyncio, random

async def poll_sensor(name: str, period: float, queue: asyncio.Queue):
    while True:
        await queue.put((name, random.uniform(20, 30)))
        await asyncio.sleep(period)

async def consumer(queue: asyncio.Queue):
    while True:
        name, value = await queue.get()
        print(f"{name}: {value:.2f}")

async def main():
    q = asyncio.Queue()
    tasks = [
        asyncio.create_task(poll_sensor("temp-A", 0.5, q)),
        asyncio.create_task(poll_sensor("temp-B", 0.8, q)),
        asyncio.create_task(consumer(q)),
    ]
    await asyncio.sleep(3)
    for t in tasks:
        t.cancel()

asyncio.run(main())
```

### Binary I/O and Protocol Frames

Field devices exchange compact binary frames. Both languages must agree on byte order (endianness) and field layout.

Example frame, big-endian: `[sensor_id:u16][value:f32][status:u8]` (7 bytes).

#### Python

```python
import struct

FRAME = struct.Struct(">HfB")     # > = big-endian, no padding

def decode(data: bytes):
    sensor_id, value, status = FRAME.unpack(data)
    return sensor_id, value, status

def encode(sensor_id: int, value: float, status: int) -> bytes:
    return FRAME.pack(sensor_id, value, status)

pkt = encode(7, 25.5, 1)
print(pkt.hex(), decode(pkt))
```

**Output**

```text
0007 41cc0000 01 -> (7, 25.5, 1)
```

The hex is shown with spaces here for readability; `bytes.hex()` prints it without spaces, so the actual output is `000741cc000001`.

#### C

```c
#include <stdint.h>
#include <string.h>

typedef struct { uint16_t id; float value; uint8_t status; } Frame;

static uint32_t float_bits(float f) { uint32_t u; memcpy(&u, &f, sizeof u); return u; }

void frame_encode(const Frame *f, uint8_t out[7]) {
    uint32_t u = float_bits(f->value);
    out[0] = (uint8_t)(f->id >> 8);  out[1] = (uint8_t)f->id;
    out[2] = (uint8_t)(u >> 24);     out[3] = (uint8_t)(u >> 16);
    out[4] = (uint8_t)(u >> 8);      out[5] = (uint8_t)u;
    out[6] = f->status;
}
```

`memcpy` is the well-defined way to reinterpret a float's bits. This example assumes the platform uses IEEE 754 binary32 for `float`, which is near-universal but not mandated by the C standard.

#### Integrity Checking

Frames often carry a cyclic redundancy check (CRC). A CRC-16/MODBUS routine:

```c
uint16_t crc16_modbus(const uint8_t *data, size_t len) {
    uint16_t crc = 0xFFFF;
    for (size_t i = 0; i < len; ++i) {
        crc ^= data[i];
        for (int b = 0; b < 8; ++b)
            crc = (crc & 1) ? (uint16_t)((crc >> 1) ^ 0xA001) : (uint16_t)(crc >> 1);
    }
    return crc;
}
```

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc
```

### Bridging Python and C

A common Industry 4.0 pattern keeps hot loops or vendor drivers in C and calls them from Python.

#### Build a Shared Library

```bash
gcc -std=c11 -O2 -fPIC -shared pid.c -o libpid.so
```

On Windows the output is a `.dll`, and on macOS a `.dylib`.

#### Call via `ctypes`

```python
import ctypes as ct

class Pid(ct.Structure):
    _fields_ = [("kp", ct.c_float), ("ki", ct.c_float), ("kd", ct.c_float),
                ("integral", ct.c_float), ("prev_err", ct.c_float),
                ("out_min", ct.c_float), ("out_max", ct.c_float)]

lib = ct.CDLL("./libpid.so")
lib.pid_init.argtypes = [ct.POINTER(Pid)] + [ct.c_float] * 5
lib.pid_init.restype = None
lib.pid_step.argtypes = [ct.POINTER(Pid)] + [ct.c_float] * 3
lib.pid_step.restype = ct.c_float

p = Pid()
lib.pid_init(ct.byref(p), 2.0, 0.5, 0.05, 0.0, 100.0)
print(lib.pid_step(ct.byref(p), 50.0, 20.0, 0.1))
```

The `_fields_` order and types must exactly match the C `struct`. Always declare `argtypes` and `restype`. Otherwise `ctypes` assumes `int` and can corrupt values or crash.

Other bridging options include `cffi`, Cython, `pybind11` (for C++), and the CPython C-API.

### Testing and Tooling

| Purpose | C | Python |
| --- | --- | --- |
| Compile-time warnings | `-Wall -Wextra -Wconversion` | `python -W error` |
| Static analysis | `clang-tidy`, `cppcheck` | `mypy`, `ruff`, `pylint` |
| Runtime checks | ASan, UBSan, Valgrind | `faulthandler`, `tracemalloc` |
| Unit tests | Unity, CMocka | `pytest`, `unittest` |
| Build | `make`, CMake | `pip`, `venv`, `pyproject.toml` |

```python
# test_pid.py
def test_output_is_clamped():
    pid = PID(100.0, 0.0, 0.0, 0.0, 10.0)
    assert pid.step(50.0, 0.0, 0.1) == 10.0
```

### Best Practices Summary

- Use `<stdint.h>` types and explicit casts in C. Enable warnings and treat them as errors in CI.
- Initialize every variable, validate pointer arguments, and bound every buffer access.
- Avoid dynamic allocation in steady-state control code.
- Keep timing-critical control in C or RTOS tasks, and place supervisory and analytics logic in Python.
- Use type hints, dataclasses, and virtual environments in Python, and pin dependency versions.
- Define wire formats explicitly (byte order, sizes, CRC) and test encoders and decoders against each other across both languages.
- Log and surface errors instead of ignoring them.

**Conclusion**

C and Python complement each other across the CPS stack. C supplies deterministic, low-level control over hardware and memory. Python supplies rapid development, rich libraries, and integration with networks and analytics. Fluency in both, plus the ability to bridge them, is a foundational skill for building Industry 4.0 systems.

**Related Topics**

- Embedded C: registers, memory-mapped I/O, linker scripts, startup code
- Real-Time Operating Systems (RTOS) and scheduling
- Data structures and algorithms for signal processing
- Numerical computing with NumPy and SciPy
- Industrial protocols: Modbus, OPC UA, MQTT
- Python extension modules: Cython, cffi, pybind11
- Concurrency models: threads, processes, `asyncio`
- Safety-critical coding standards (MISRA C) and static analysis
- Unit testing and continuous integration for firmware and gateway code
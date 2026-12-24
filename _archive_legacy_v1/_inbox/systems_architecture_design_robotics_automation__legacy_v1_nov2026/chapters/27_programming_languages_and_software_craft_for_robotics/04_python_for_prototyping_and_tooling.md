## Python for Prototyping and Tooling


### Overview and Scope

In robotics and automation systems, Python is the dominant language for the work around the real-time core: exploring algorithms, simulating plants, wrapping devices, analyzing logs, generating test data, and orchestrating builds and deployments. It is less often used for the hard real-time control path itself. This reference covers:

- Where Python sits in a layered robotics architecture.
- Language features that make prototypes robust.
- Numerical prototyping (kinematics, control).
- Hardware abstraction and device protocol tooling.
- Concurrency and timing realities.
- Middleware integration (ROS 2 via `rclpy`).
- Log analysis and CLI tooling.
- Testing, performance engineering, packaging, and the path from prototype to production.

Behavior described here may vary by Python version, operating system, hardware, and library version. Measure on your own target.

### Where Python Fits in a Robotics Architecture

A typical robotic system separates concerns by timing criticality:

| Layer | Typical timing | Typical language | Python's role |
| --- | --- | --- | --- |
| Firmware / motor drivers | 10 µs – 1 ms, hard real-time | C, C++, Rust | Flashing, config, test harness |
| Real-time control loop | 0.1 – 10 ms, bounded jitter | C++, Rust, PLC languages | Prototype, simulate, tune, analyze |
| Perception / planning | 10 – 500 ms | C++, Python with native kernels | Prototype, glue, inference orchestration |
| Supervision / task logic | 100 ms – seconds | Python, C++, behavior trees | Often production-viable |
| Tooling / ops / analysis | Offline | Python | Primary language |

This is sometimes called the **two-language problem**: researchers prototype in a high-productivity language, then rewrite in a performance language. Python mitigates it with native-backed libraries (NumPy, SciPy, PyTorch) and thin bindings to compiled code (ctypes, cffi, pybind11, nanobind, PyO3).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" width="780" height="320" role="img">
<title>Prototype-to-production path (svg_diagram)</title>
<rect x="0" y="0" width="780" height="320" fill="#ffffff" stroke="#b0bec5" />
<text x="390" y="30" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Prototype-to-Production Path (svg_diagram)</text>
<rect x="15" y="60" width="150" height="100" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="90" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">1. Explore</text>
<text x="90" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">REPL, notebooks,</text>
<text x="90" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">plots, quick scripts</text>
<rect x="215" y="60" width="150" height="100" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="290" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">2. Prototype</text>
<text x="290" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Algorithm module +</text>
<text x="290" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">simulated adapters</text>
<rect x="415" y="60" width="150" height="100" rx="8" fill="#fff8e1" stroke="#f9a825" />
<text x="490" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">3. Contract</text>
<text x="490" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Protocols, schemas,</text>
<text x="490" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">golden traces, tests</text>
<rect x="615" y="60" width="150" height="100" rx="8" fill="#fce4ec" stroke="#c2185b" />
<text x="690" y="88" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">4. Production</text>
<text x="690" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">C++ / Rust / firmware</text>
<text x="690" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">or hardened Python</text>
<line x1="165" y1="110" x2="213" y2="110" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="365" y1="110" x2="413" y2="110" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="565" y1="110" x2="613" y2="110" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="15" y="185" width="350" height="36" rx="6" fill="#f5f5f5" stroke="#90a4ae" />
<text x="190" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Fast iteration, low ceremony</text>
<rect x="415" y="185" width="350" height="36" rx="6" fill="#f5f5f5" stroke="#90a4ae" />
<text x="590" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Stable interfaces, deterministic runtime</text>
<rect x="15" y="250" width="750" height="44" rx="6" fill="#eceff1" stroke="#607d8b" />
<text x="390" y="277" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Python tooling spans every stage: log analysis, replay, CLI utilities, plotting, CI</text>
</svg>

### Prototyping Workflow

A productive robotics prototyping loop typically looks like this:

1. **Explore interactively.** Use a REPL (`python -i`, IPython) or notebooks to probe sensor data, test math, and plot.
2. **Extract into a module.** Move working snippets into a package with typed functions and no hidden global state.
3. **Simulate.** Run the algorithm against a simulated plant at a fixed timestep.
4. **Write tests early.** Capture expected behavior as unit and property tests.
5. **Introduce real I/O behind an interface.** Swap the simulator for a hardware adapter without touching the algorithm.
6. **Record telemetry.** Log structured data, then analyze and replay it offline.
7. **Decide what graduates.** Keep Python, port to native code, or bind native kernels into Python.

Common simulators with Python APIs include PyBullet, MuJoCo (`mujoco` bindings), and Isaac Sim. Gazebo is commonly driven through ROS 2. Availability and API details vary by version.

### Language Features That Pay Off

#### Dataclasses and Immutable Messages

Value objects with explicit fields make interfaces self-documenting. `frozen=True` prevents accidental mutation across threads, and `slots=True` (Python 3.10+) reduces per-instance memory.

```python
from __future__ import annotations
from dataclasses import dataclass

@dataclass(frozen=True, slots=True)
class JointState:
    stamp_s: float          # seconds, monotonic clock
    position_rad: float
    velocity_rad_s: float
    effort_nm: float = 0.0
```

#### Structural Typing with Protocols

A `typing.Protocol` defines an interface by shape rather than inheritance. Any class with matching methods satisfies it, which suits swapping simulated and real devices.

```python
from typing import Protocol

class Motor(Protocol):
    def set_velocity(self, rad_s: float) -> None: ...
    def read_velocity(self) -> float: ...
```

#### Other Features Worth Using

- **`enum.Enum` / `enum.IntEnum`:** state machine states, error codes, device modes.
- **`pathlib.Path`:** portable file handling for logs, configs, calibration data.
- **Context managers (`with`):** guarantee that serial ports, files, and motors are released or disabled on exit.
- **Generators:** stream large logs without loading them whole.
- **`functools.lru_cache` / `cached_property`:** cache expensive calibration-derived values.
- **Type hints plus a checker (mypy or pyright):** catch interface drift early.

**Example**: A context manager that guarantees a motor is commanded to zero on exit, even on exceptions:

```python
from contextlib import contextmanager

@contextmanager
def safe_motor(motor: Motor):
    try:
        yield motor
    finally:
        motor.set_velocity(0.0)
```

This is a convenience for prototypes. It does not replace a hardware or firmware-level safety stop, because a crashed or killed process never runs `finally` blocks.

### Numerical Prototyping

NumPy provides n-dimensional arrays with vectorized operations backed by compiled code. SciPy adds optimization, signal processing, interpolation, and rotation utilities. Matplotlib is the standard plotting library.

#### Forward and Inverse Kinematics

**Forward kinematics (FK)** maps joint angles to end-effector position. For a planar two-link arm with link lengths $l_1, l_2$:

$$x = l_1\cos\theta_1 + l_2\cos(\theta_1+\theta_2), \qquad y = l_1\sin\theta_1 + l_2\sin(\theta_1+\theta_2)$$

**Inverse kinematics (IK)** recovers joint angles from a target position. With

$$c_2 = \frac{x^2 + y^2 - l_1^2 - l_2^2}{2\,l_1 l_2}, \qquad s_2 = \pm\sqrt{1 - c_2^2}$$

the solution is $\theta_2 = \operatorname{atan2}(s_2, c_2)$ and $\theta_1 = \operatorname{atan2}(y, x) - \operatorname{atan2}(l_2 s_2,\; l_1 + l_2 c_2)$. The sign of $s_2$ selects one of two elbow configurations. The target is unreachable when $|c_2| > 1$.

**Example**:

```python
from __future__ import annotations
import numpy as np

L1, L2 = 0.5, 0.4

def fk(theta1: float, theta2: float, l1: float = L1, l2: float = L2) -> np.ndarray:
    x = l1 * np.cos(theta1) + l2 * np.cos(theta1 + theta2)
    y = l1 * np.sin(theta1) + l2 * np.sin(theta1 + theta2)
    return np.array([x, y])

def ik(x: float, y: float, l1: float = L1, l2: float = L2,
       positive_elbow: bool = True) -> tuple[float, float]:
    c2 = (x * x + y * y - l1 * l1 - l2 * l2) / (2.0 * l1 * l2)
    if abs(c2) > 1.0 + 1e-9:
        raise ValueError(f"target ({x:.3f}, {y:.3f}) is outside the workspace")
    c2 = float(np.clip(c2, -1.0, 1.0))      # absorb floating-point overshoot
    s2 = np.sqrt(1.0 - c2 * c2) * (1.0 if positive_elbow else -1.0)
    theta2 = np.arctan2(s2, c2)
    theta1 = np.arctan2(y, x) - np.arctan2(l2 * s2, l1 + l2 * c2)
    return float(theta1), float(theta2)

if __name__ == "__main__":
    t1, t2 = ik(0.6, 0.3)
    print(f"theta1={t1:.4f} rad, theta2={t2:.4f} rad")
    print("fk round trip:", np.round(fk(t1, t2), 6))
```

**Output** (rounded):

```text
theta1=-0.1715 rad, theta2=1.4706 rad
fk round trip: [0.6 0.3]
```

#### Vectorized Batches

Replacing Python loops with array operations commonly yields large speedups. The exact factor depends on array size and hardware.

```python
def fk_batch(theta: np.ndarray, l1: float = L1, l2: float = L2) -> np.ndarray:
    """theta: (N, 2) array of joint angles -> (N, 2) array of xy positions."""
    t1 = theta[:, 0]
    t12 = theta[:, 0] + theta[:, 1]
    return np.stack([l1 * np.cos(t1) + l2 * np.cos(t12),
                     l1 * np.sin(t1) + l2 * np.sin(t12)], axis=1)

rng = np.random.default_rng(seed=0)
samples = rng.uniform(low=[-np.pi, 0.0], high=[np.pi, np.pi], size=(100_000, 2))
workspace_points = fk_batch(samples)      # sample the reachable workspace
```

### Control Loop Prototyping

A **PID controller** computes an actuator command from the error $e = r - y$ between setpoint and measurement. The discrete form with sample period $\Delta t$ is:

$$u_k = K_p e_k + K_i \sum_{j=0}^{k} e_j\,\Delta t + K_d \frac{e_k - e_{k-1}}{\Delta t}$$

Two practical issues dominate prototypes:

- **Integrator windup:** when the actuator saturates, the integral keeps growing and causes large overshoot once the error reverses. The implementation below uses conditional integration, which stops integrating while saturated in the direction of the error.
- **Derivative kick and noise:** differentiating a noisy measurement amplifies noise. Production implementations typically filter the derivative term or differentiate the measurement rather than the error.

For a first-order motor model $\tau\dot\omega = -\omega + K u$ under PI control, the closed-loop characteristic equation (ignoring saturation) is:

$$\tau s^2 + (1 + K K_p)\,s + K K_i = 0$$

This lets you check stability and damping analytically before simulating.

**Example**:

```python
from __future__ import annotations
from dataclasses import dataclass, field

@dataclass
class PID:
    kp: float
    ki: float
    kd: float
    out_min: float = -1.0
    out_max: float = 1.0
    _integral: float = field(default=0.0, init=False, repr=False)
    _prev_error: float | None = field(default=None, init=False, repr=False)

    def reset(self) -> None:
        self._integral = 0.0
        self._prev_error = None

    def step(self, setpoint: float, measurement: float, dt: float) -> float:
        error = setpoint - measurement
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        self._prev_error = error
        candidate = self._integral + error * dt
        u_raw = self.kp * error + self.ki * candidate + self.kd * derivative
        u = min(max(u_raw, self.out_min), self.out_max)
        pushing_high = u_raw > self.out_max and error > 0
        pushing_low = u_raw < self.out_min and error < 0
        if not (pushing_high or pushing_low):      # conditional-integration anti-windup
            self._integral = candidate
        return u


def simulate(pid: PID, setpoint: float = 5.0, duration_s: float = 2.0,
             dt: float = 0.001, tau: float = 0.15, gain: float = 10.0):
    omega = 0.0
    trace = []
    for k in range(int(round(duration_s / dt))):
        t = k * dt                                   # derive time from index, not accumulation
        u = pid.step(setpoint, omega, dt)
        omega += dt * (-omega + gain * u) / tau      # explicit Euler integration of the plant
        trace.append((t, setpoint, omega, u))
    return trace


if __name__ == "__main__":
    trace = simulate(PID(kp=0.8, ki=2.0, kd=0.0))
    peak = max(row[2] for row in trace)
    print(f"final speed = {trace[-1][2]:.3f}, peak speed = {peak:.3f}")
```

**Output**: With these gains, the closed-loop polynomial is $0.15s^2 + 9s + 20 = 0$, whose roots are real and negative, so the response is overdamped. Expect the speed to rise quickly (the actuator saturates early) and approach the setpoint of 5 without significant overshoot. Exact printed values depend on the integration scheme and step size, so run the script to confirm.

#### Fixed-Timestep Discipline

- Use a fixed $\Delta t$ in simulation so runs are deterministic and reproducible.
- Derive timestamps from an integer step index ($t_k = k\,\Delta t$), because repeated floating-point addition accumulates error.
- Keep the plant model and controller in separate objects so the same controller can be driven by a simulator or a real device.

### Hardware Abstraction and Swappable Backends

**Hexagonal architecture** (ports and adapters) isolates core logic behind interfaces ("ports"), with concrete implementations ("adapters") for each environment. In a robotics prototype, the algorithm depends only on a `Protocol`, and you supply a simulated adapter in tests and a real adapter on hardware.

```python
from __future__ import annotations
from typing import Protocol

class Motor(Protocol):
    def set_velocity(self, rad_s: float) -> None: ...
    def read_velocity(self) -> float: ...

class SimMotor:
    def __init__(self, tau: float = 0.15, gain: float = 10.0, dt: float = 0.001):
        self._omega, self._cmd = 0.0, 0.0
        self._tau, self._gain, self._dt = tau, gain, dt

    def set_velocity(self, rad_s: float) -> None:
        self._cmd = rad_s

    def read_velocity(self) -> float:
        self._omega += self._dt * (-self._omega + self._gain * self._cmd) / self._tau
        return self._omega

class SerialMotor:
    """Adapter for a real driver; framing handled by a separate, testable parser."""
    def __init__(self, port):                      # port: a pyserial Serial-like object
        self._port = port
    def set_velocity(self, rad_s: float) -> None:
        self._port.write(encode_frame(f"V{rad_s:.4f}".encode()))
    def read_velocity(self) -> float:
        raise NotImplementedError   # parse telemetry frames here
```

Benefits: algorithm tests need no hardware, adapters are small and independently testable, and the interface becomes the contract that a later native rewrite must satisfy.

### Device I/O and Protocol Tooling

Python is widely used to talk to devices through libraries such as `pyserial` (UART/USB serial), `python-can` (CAN bus), `pymodbus` (Modbus), `smbus2` (I²C), and `gpiozero` (Raspberry Pi GPIO). Library names and APIs are stable enough to rely on, but verify against the version you install.

A frequent need is a byte-stream framing parser. Serial reads can return partial frames, multiple frames, or garbage, so the parser should be a pure function of the bytes fed to it, which makes it testable without hardware.

**Example**: Frame format `0xAA 0x55 | length (1 byte) | payload | CRC-16 (big-endian)`, where the CRC covers the length byte and payload:

```python
from __future__ import annotations
import binascii
import struct

SYNC = b"\xAA\x55"

def encode_frame(payload: bytes) -> bytes:
    if len(payload) > 255:
        raise ValueError("payload too long for 1-byte length field")
    body = bytes([len(payload)]) + payload
    crc = binascii.crc_hqx(body, 0xFFFF)          # CRC-16/CCITT-FALSE
    return SYNC + body + struct.pack(">H", crc)

class FrameParser:
    def __init__(self) -> None:
        self._buf = bytearray()

    def feed(self, data: bytes) -> list[bytes]:
        self._buf.extend(data)
        frames: list[bytes] = []
        while True:
            idx = self._buf.find(SYNC)
            if idx < 0:
                del self._buf[:-1]                # keep one byte: may be half a sync marker
                break
            if idx > 0:
                del self._buf[:idx]
            if len(self._buf) < 3:
                break
            n = self._buf[2]
            total = 2 + 1 + n + 2
            if len(self._buf) < total:
                break                              # wait for the rest of the frame
            body = bytes(self._buf[2:3 + n])
            (crc,) = struct.unpack(">H", self._buf[3 + n:total])
            if binascii.crc_hqx(body, 0xFFFF) == crc:
                frames.append(body[1:])
                del self._buf[:total]
            else:
                del self._buf[:1]                  # bad CRC: drop one byte and resync
        return frames
```

**Key Points**:

- Keep framing and decoding separate from the port object so it can be tested with plain byte strings.
- Always validate length and checksum, and design for resynchronization after corruption.
- Use timeouts on every blocking read so a dead device cannot hang the process.

### Concurrency and Timing

The **Global Interpreter Lock (GIL)** in standard CPython allows only one thread to execute Python bytecode at a time. Threads still help for I/O-bound waits, and many native extensions (NumPy, serial drivers) release the GIL during long operations. Python 3.13 introduced an experimental free-threaded build (PEP 703) and later releases have continued maturing it. Support across third-party extensions and real-world performance vary by workload and version [Unverified for any specific workload].

| Model | Best for | Caveats |
| --- | --- | --- |
| `threading` | Blocking I/O (serial, sockets), simple background readers | GIL contention for CPU-bound work; shared-state races |
| `asyncio` | Many concurrent I/O waiters, periodic tasks, network services | One blocking call stalls every task |
| `multiprocessing` | CPU-bound parallel work (vision, planning) | Serialization cost; shared memory needs care |
| Native extension | Tight inner loops | Build and packaging complexity |

**Example**: Drift-free periodic tasks with `asyncio` (Python 3.11+ for `TaskGroup` and `timeout`):

```python
import asyncio

async def every(period_s: float, fn, *, label: str) -> None:
    loop = asyncio.get_running_loop()
    deadline = loop.time()
    while True:
        fn()
        deadline += period_s                         # absolute schedule prevents cumulative drift
        delay = deadline - loop.time()
        if delay < 0:
            print(f"{label}: overrun by {-delay * 1e3:.2f} ms")
            deadline = loop.time()                   # resynchronize after an overrun
            delay = 0.0
        await asyncio.sleep(delay)

async def main() -> None:
    state = {"speed": 0.0, "cmd": 0.0}
    def read_sensor() -> None: state["speed"] += 0.01 * (state["cmd"] - state["speed"])
    def control() -> None:     state["cmd"] = 1.0
    try:
        async with asyncio.timeout(1.0):
            async with asyncio.TaskGroup() as tg:
                tg.create_task(every(0.010, read_sensor, label="sensor"))
                tg.create_task(every(0.020, control, label="control"))
    except TimeoutError:
        print("final speed:", round(state["speed"], 3))

asyncio.run(main())
```

#### Timing Realities

For a loop of frequency $f$ with period $T = 1/f$, the per-iteration budget must satisfy:

$$t_{\text{compute}} + t_{\text{I/O}} + t_{\text{jitter}} < T$$

- Python itself is not a hard real-time environment. Interpreter overhead, memory allocation, and garbage collection can add latency spikes [Inference: magnitude is system-dependent, so measure tail latency (p99, max), not averages].
- Use a monotonic clock (`time.monotonic()` or `time.perf_counter()`), never wall-clock time, for control timing.
- On Linux, a real-time kernel (PREEMPT_RT), `os.sched_setscheduler(0, os.SCHED_FIFO, os.sched_param(50))`, and memory locking can reduce jitter. These typically require elevated privileges and are Linux-specific.
- Safety-critical functions (emergency stop, current limits, watchdogs) belong in firmware or hardware independent of the Python process.

### Middleware Integration

**ROS 2** (Robot Operating System 2) is a widely used middleware that provides publish/subscribe topics, services, actions, parameters, and tooling. Its Python client library is `rclpy`. The structure below follows the standard node pattern. Message types and distribution-specific details vary by ROS 2 release.

**Example**: A controller node that reuses the `PID` class from the control section:

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64

class SpeedController(Node):
    def __init__(self) -> None:
        super().__init__("speed_controller")
        self.declare_parameter("kp", 0.8)
        self.declare_parameter("ki", 2.0)
        self.declare_parameter("setpoint", 5.0)
        self._pid = PID(kp=self.get_parameter("kp").value,
                        ki=self.get_parameter("ki").value, kd=0.0)
        self._measured = 0.0
        self._dt = 0.02
        self._pub = self.create_publisher(Float64, "motor_cmd", 10)
        self.create_subscription(Float64, "motor_speed", self._on_speed, 10)
        self.create_timer(self._dt, self._tick)

    def _on_speed(self, msg: Float64) -> None:
        self._measured = msg.data

    def _tick(self) -> None:
        sp = self.get_parameter("setpoint").value
        out = Float64()
        out.data = self._pid.step(sp, self._measured, self._dt)
        self._pub.publish(out)

def main() -> None:
    rclpy.init()
    node = SpeedController()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()

if __name__ == "__main__":
    main()
```

**Key Points**:

- The timer uses a nominal `_dt`. Real callbacks can fire late, so a more rigorous node measures actual elapsed time from the node clock.
- Declare parameters instead of hard-coding gains so they can be tuned at runtime.
- Never block inside callbacks. Offload slow work to another thread or process.
- Keep the algorithm class free of ROS imports so it stays testable and portable.

### Tooling: Log Analysis, CLI Utilities, Visualization

A large share of Python's value in robotics is offline tooling.

- **Structured logging:** write JSON Lines (one JSON object per line) or a columnar/binary format. MCAP is a common container for ROS 2 recordings, and the `mcap` Python package can read it.
- **Analysis:** NumPy and pandas for statistics; Matplotlib or Plotly for plots.
- **Visualization front-ends:** tools such as Foxglove, PlotJuggler, and Rerun (which has a Python SDK) are commonly used alongside scripts.
- **CLI utilities:** `argparse` (stdlib) or third-party libraries such as Typer and Click.

**Example**: A loop-timing analyzer. Define the period error for sample $k$ as $J_k = (t_k - t_{k-1}) - T_{\text{nominal}}$.

```python
from __future__ import annotations
import argparse
import json
from pathlib import Path
import numpy as np

def load_timestamps(path: Path) -> np.ndarray:
    stamps: list[float] = []
    with path.open() as f:
        for line in f:
            line = line.strip()
            if line:
                stamps.append(json.loads(line)["t"])
    return np.asarray(stamps, dtype=np.float64)

def summarize(ts: np.ndarray, nominal_dt: float) -> dict[str, float]:
    dt = np.diff(ts)
    jitter = dt - nominal_dt
    return {
        "samples": float(ts.size),
        "mean_dt_ms": float(dt.mean() * 1e3),
        "jitter_std_ms": float(jitter.std(ddof=1) * 1e3),
        "jitter_p99_ms": float(np.percentile(np.abs(jitter), 99) * 1e3),
        "jitter_max_ms": float(np.abs(jitter).max() * 1e3),
    }

def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Analyze control-loop timing from a JSONL log")
    ap.add_argument("log", type=Path, help="JSONL file with a 't' field in seconds")
    ap.add_argument("--hz", type=float, required=True, help="nominal loop rate")
    args = ap.parse_args(argv)
    ts = load_timestamps(args.log)
    if ts.size < 3:
        print("not enough samples")
        return 1
    for key, value in summarize(ts, 1.0 / args.hz).items():
        print(f"{key:>14}: {value:.3f}")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
```

Accepting `argv` in `main` makes CLI tools testable from `pytest` without spawning subprocesses.

### Testing and Simulation

`pytest` is the de facto test runner. Property-based testing with `hypothesis` is particularly effective for geometry and parsing code because it explores edge cases that hand-written examples miss.

**Example**:

```python
import numpy as np
from hypothesis import given, strategies as st

# --- parser tests ---
def test_frame_roundtrip_and_fragmentation():
    frame = encode_frame(b"hello")
    parser = FrameParser()
    assert parser.feed(frame[:4]) == []              # partial frame yields nothing
    assert parser.feed(frame[4:]) == [b"hello"]

def test_corrupted_crc_is_rejected_and_stream_resyncs():
    bad = bytearray(encode_frame(b"abc"))
    bad[-1] ^= 0xFF
    good = encode_frame(b"xyz")
    assert FrameParser().feed(bytes(bad) + good) == [b"xyz"]

# --- property test: FK(IK(p)) == p ---
@given(st.floats(-3.0, 3.0), st.floats(0.05, 3.0))      # avoid the fully-stretched singularity
def test_ik_fk_roundtrip(t1, t2):
    p = fk(t1, t2)
    t1r, t2r = ik(*p)
    np.testing.assert_allclose(fk(t1r, t2r), p, atol=1e-9)
```

Testing strategies for robotics code:

- **Simulation-in-the-loop:** run the algorithm against a simulated plant in CI.
- **Fakes over mocks:** a `SimMotor` that behaves like hardware catches more bugs than a mock that records calls.
- **Golden-trace replay:** record real sensor streams and replay them through the algorithm, asserting on outputs within tolerance.
- **Hardware-in-the-loop (HIL):** a small number of slow tests on a bench rig, tagged so they are excluded from default CI.
- **Deterministic seeds:** seed every random generator (`np.random.default_rng(seed)`) and record the seed in test output.

### Performance Engineering

Profile before optimizing. **Amdahl's law** bounds the overall speedup $S$ when a fraction $p$ of runtime is accelerated by a factor $s$:

$$S = \frac{1}{(1-p) + \dfrac{p}{s}}$$

If a hot function accounts for 60% of runtime ($p = 0.6$), even an infinitely fast replacement caps the overall speedup at $2.5\times$.

| Technique | Use when | Notes |
| --- | --- | --- |
| `cProfile`, `py-spy`, `line_profiler` | Always, first | Sampling profilers add little overhead |
| NumPy vectorization | Loops over numeric arrays | Memory-bound for very large arrays |
| Numba (`@njit`) | Numeric loops that resist vectorization | Supported Python/NumPy versions vary |
| Cython | Typed hot paths, C interop | Adds a build step |
| `ctypes` / `cffi` | Calling an existing C library | No compile step on the Python side |
| pybind11 / nanobind | Exposing C++ classes to Python | Common for robotics libraries |
| PyO3 + maturin | Exposing Rust code to Python | Growing ecosystem |
| `multiprocessing` / shared memory | Coarse-grained CPU parallelism | IPC cost can dominate small tasks |

Practical guidance:

- Avoid per-sample Python object allocation in tight loops, and preallocate arrays.
- Avoid copying large arrays (images, point clouds) between processes. Use shared memory or zero-copy transports where available.
- Treat measured percentile latency as the acceptance metric for control code, not mean throughput.

### Packaging and Reproducibility

Reproducible environments prevent "works on my robot" failures.

- Use isolated environments (`venv`, or an environment manager such as `uv`) and commit a lockfile or pinned requirements.
- Declare metadata and dependencies in `pyproject.toml`.
- Expose tools as console scripts so they install as normal commands.
- Run a formatter/linter (Ruff is common) and a type checker (mypy or pyright) in CI.
- Containerize deployment environments when the target runs a different OS or when native dependencies are heavy. Pin the Python version.

**Example**: `pyproject.toml` for a tooling package:

```toml
[project]
name = "robot-tools"
version = "0.1.0"
requires-python = ">=3.11"
dependencies = ["numpy>=1.26", "pyserial>=3.5"]

[project.optional-dependencies]
dev = ["pytest", "hypothesis", "ruff", "mypy"]

[project.scripts]
loopstats = "robot_tools.loopstats:main"

[tool.ruff]
line-length = 100

[tool.mypy]
strict = true
```

### Promoting a Prototype to Production

Questions that typically decide what stays in Python:

1. **Timing:** Does it need bounded, microsecond-scale jitter? If yes, native code or an RT-hardened runtime.
2. **Safety:** Is it a safety function? If yes, it needs an independent, certified path. Applicable standards (for example ISO 13849 or IEC 61508 families) depend on the application.
3. **Resources:** Does it run on a constrained controller where an interpreter is impractical?
4. **Maintainability:** Is the logic changing frequently? Python's iteration speed can outweigh runtime cost for supervision and orchestration.
5. **Hot spots:** Is only a small kernel slow? Replace just that kernel with native code behind the same interface.

```mermaid
flowchart LR
    subgraph Core["Algorithm core (pure Python)"]
        A["Controller / planner logic"]
    end
    A --> P["Ports: Protocol interfaces"]
    P --> S["SimAdapter"]
    P --> H["HardwareAdapter"]
    S --> SIM["Simulator"]
    H --> DEV["Real device"]
    A --> L["Telemetry log (JSONL or MCAP)"]
    L --> T["Analysis and replay tools"]
    T --> R["Regression tests"]
    R --> A
```

A durable promotion path: freeze the port interfaces, capture golden traces from the Python prototype, implement the native version, and require it to reproduce the traces within tolerance. The Python prototype then becomes the executable specification and a test oracle.

### Common Pitfalls

- **Mutable default arguments** (`def f(x, buf=[])`) share state across calls. Use `None` and create inside the function.
- **Wall-clock timing:** `time.time()` can jump with clock adjustments. Use monotonic clocks.
- **Time accumulation:** adding $\Delta t$ repeatedly drifts. Compute $t = k\,\Delta t$.
- **`time.sleep` as a scheduler:** sleep granularity and cumulative drift make it a poor loop timer. Use absolute deadlines.
- **Blocking calls in callbacks or event loops:** one slow call stalls every callback or task.
- **Angle wrapping:** normalize differences to $[-\pi, \pi)$, e.g. `(a + np.pi) % (2 * np.pi) - np.pi`.
- **Quaternion convention mismatches:** SciPy's `Rotation` and ROS messages order components as $(x, y, z, w)$, while some libraries use $(w, x, y, z)$. Verify per library.
- **Unit confusion:** encode units in names (`position_rad`, `timeout_s`) or use typed wrappers.
- **Unbounded buffers:** queues between producer and consumer threads need a size limit and a drop or backpressure policy.
- **Silent exception swallowing** in background threads. Log and propagate, and make a supervisor aware of thread death.
- **Relying on `finally` for safety:** process crashes and signals bypass it. Use an independent watchdog.
- **Over-trusting a prototype:** passing simulation does not validate behavior under sensor noise, latency, and actuator limits. Add those to the simulator deliberately.

**Key Points**:

- Python is strongest in the exploration, simulation, tooling, orchestration, and analysis layers of a robotics stack, and weakest in hard real-time and safety-critical paths.
- Interfaces (`Protocol` classes, message dataclasses, framing specifications) are the durable asset. Implementations can be swapped between simulated, Python, and native versions.
- Pure, hardware-free logic (parsers, controllers, kinematics) is easy to test with `pytest` and `hypothesis`.
- Measure latency distributions and profile before optimizing, and use native code selectively for proven hot spots.
- Reproducible packaging and structured telemetry turn one-off scripts into reliable engineering tools.

**Conclusion**: Python for prototyping and tooling accelerates every stage of robotics development: validating math, simulating controllers, wrapping devices, analyzing recorded behavior, and automating tests. Applying hexagonal boundaries, deterministic simulation, rigorous testing, and measured performance work keeps the prototype's value intact when parts of it later move to native code.

**Related Topics**:

- C++ for real-time control and performance-critical components
- Rust for memory-safe robotics software
- ROS 2 architecture: nodes, QoS, executors, and lifecycle management
- Real-time Linux (PREEMPT_RT) configuration and latency measurement
- Python/C++ interoperability with pybind11, nanobind, and PyO3
- Simulation frameworks (MuJoCo, PyBullet, Gazebo, Isaac Sim) and sim-to-real gaps
- Behavior trees and finite state machine libraries
- Telemetry formats and replay tooling (MCAP, rosbag2, Foxglove)
- Continuous integration and hardware-in-the-loop test rigs for robotics
- Functional safety principles and watchdog design for automation systems
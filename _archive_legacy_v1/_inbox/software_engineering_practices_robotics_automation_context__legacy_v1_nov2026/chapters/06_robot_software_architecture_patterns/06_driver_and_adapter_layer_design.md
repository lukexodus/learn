## Driver and Adapter Layer Design


### Overview

A **driver and adapter layer** is the portion of robot software that connects the system's internal, device-independent interfaces to the concrete outside world: vendor SDKs, serial and fieldbus protocols, network services, simulators, and legacy systems. It is where vendor-specific protocol details, units, timing behavior, and failure modes are converted into the internal contracts that the rest of the software expects.

Two related roles are distinguished:

- **Driver:** software that speaks a device's native protocol. It handles framing, encoding, handshakes, timing, and error codes, and exposes the device's raw capabilities in a form suitable for wrapping.
- **Adapter:** software that translates between two interfaces so that a component written against one contract can use a provider that implements another. It implements the *Adapter* design pattern (Gamma et al.) and is the mechanism by which a driver is made to conform to an internal interface.

In practice the two are often layered: a **transport** carries bytes, a **protocol driver** encodes and decodes messages, and an **adapter** maps the decoded content onto the internal device interface (for example, a hardware abstraction layer contract).

**Key Points**

- The layer isolates **vendor and protocol volatility** from stable application logic.
- A well-structured layer separates **transport**, **protocol**, **translation**, and **policy** concerns instead of fusing them in one class.
- Drivers should be **testable without hardware** through injected transports and recorded traffic.
- Correct handling of **timing, timestamps, reconnection, and errors** matters more than function signatures.
- The same adapter pattern serves hardware, simulators, cloud services, legacy systems, and middleware bridges.

### Position in the Architecture

```mermaid
flowchart TD
    APP[Application and Algorithms] --> IFACE[Internal Device Interface / HAL Contract]
    IFACE --> AD[Adapter: translation to internal contract]
    AD --> PD[Protocol Driver: framing, encode, decode, state]
    PD --> TR[Transport: serial, CAN, UDP, USB, EtherCAT]
    TR --> DEV[Physical Device or Vendor Firmware]
    AD --> SDK[Vendor SDK - alternative to PD and TR]
    SDK --> DEV
```

| Sub-layer | Responsibility | Knows About | Should Not Know About |
| --- | --- | --- | --- |
| **Transport** | Move bytes reliably (open, read, write, close) | Port, socket, or bus semantics | Message meaning |
| **Protocol driver** | Frame, parse, checksum, sequence, handshake | Device message format and state machine | Application-level use |
| **Adapter** | Convert to internal types, units, frames, and error model | Both the protocol model and the internal contract | Task logic |
| **Policy decorators** | Limits, filtering, watchdogs, logging | The internal contract only | Vendor specifics |

### Core Concepts and Terminology

**Transport**

The channel carrying bytes or frames (UART, USB, CAN, Ethernet, shared memory). It is separated from protocol logic so that the same protocol can run over different channels.

**Protocol Driver**

The implementation of a device's message format and interaction rules, including framing, checksums, request/response pairing, and connection state.

**Adapter (Wrapper)**

A component that implements a target interface by delegating to an incompatible existing interface, translating data and semantics as needed.

**Anti-Corruption Layer**

A domain-driven-design term for an adapter layer that prevents an external model's concepts and quirks from leaking into the internal model.

**Port**

An interface owned by the application core that describes what it needs from the outside (ports-and-adapters or hexagonal architecture). Adapters implement ports.

**Vendor SDK Wrapper**

An adapter that hides a proprietary library, often with its own threading and lifecycle assumptions.

**Bridge**

An adapter between two middleware systems or protocols (for example, between two message buses).

**Backend**

One selectable implementation behind an interface: real, simulated, replayed, or mocked.

### Structuring the Layer

#### Separate Transport from Protocol

**Example: transport abstraction with an injectable test double**

```python
from abc import ABC, abstractmethod

class Transport(ABC):
    @abstractmethod
    def open(self) -> None: ...

    @abstractmethod
    def close(self) -> None: ...

    @abstractmethod
    def write(self, data: bytes) -> int: ...

    @abstractmethod
    def read(self, max_bytes: int, timeout_s: float) -> bytes: ...


class LoopbackTransport(Transport):
    """In-memory transport for tests. Bytes written become readable."""
    def __init__(self):
        self._buffer = bytearray()
        self._is_open = False

    def open(self):
        self._is_open = True

    def close(self):
        self._is_open = False
        self._buffer.clear()

    def write(self, data):
        if not self._is_open:
            raise IOError("transport not open")
        self._buffer.extend(data)
        return len(data)

    def read(self, max_bytes, timeout_s):
        chunk = bytes(self._buffer[:max_bytes])
        del self._buffer[:max_bytes]
        return chunk
```

A real implementation would wrap a serial port, socket, or CAN interface behind the same methods.

#### Protocol Driver: Framing and Parsing

Many device protocols use a start byte, length, payload, and checksum. A driver must tolerate partial reads, garbage bytes, and corrupted frames.

**Example: framed protocol parser with resynchronization**

```python
import struct

START = 0xA5

def checksum(payload: bytes) -> int:
    return sum(payload) & 0xFF

def encode_frame(msg_id: int, payload: bytes) -> bytes:
    body = bytes([msg_id]) + payload
    return bytes([START, len(body)]) + body + bytes([checksum(body)])

class FrameParser:
    """Incremental parser: feed arbitrary byte chunks, receive complete frames."""
    def __init__(self):
        self._buf = bytearray()
        self.dropped_frames = 0

    def feed(self, data: bytes):
        self._buf.extend(data)
        frames = []
        while True:
            # Resynchronize on the start byte
            idx = self._buf.find(bytes([START]))
            if idx < 0:
                self._buf.clear()
                break
            if idx > 0:
                del self._buf[:idx]
            if len(self._buf) < 2:
                break
            length = self._buf[1]
            total = 2 + length + 1
            if len(self._buf) < total:
                break
            body = bytes(self._buf[2:2 + length])
            expected = self._buf[2 + length]
            if checksum(body) == expected:
                frames.append((body[0], body[1:]))
                del self._buf[:total]
            else:
                self.dropped_frames += 1
                del self._buf[:1]       # discard start byte, resync
        return frames
```

**Example: parser behavior on noisy input**

```python
parser = FrameParser()
good = encode_frame(0x01, struct.pack("<hh", 100, -50))
noisy = b"\x00\xff" + good[:4]          # garbage plus partial frame
print(parser.feed(noisy))               # incomplete: no frames yet
print(parser.feed(good[4:]))            # remainder completes the frame
```

**Output**



```
[]
[(1, b'd\x00\xce\xff')]
```

The first call returns nothing because the frame is incomplete; the second returns the decoded message id and payload. The payload bytes represent little-endian 100 and -50.

#### The Adapter: Translating to the Internal Contract

**Example: adapter converting a vendor drive protocol into an internal joint interface**

```python
import struct
from abc import ABC, abstractmethod

class JointDrive(ABC):
    """Internal contract: SI units only."""
    @abstractmethod
    def position_rad(self) -> float: ...
    @abstractmethod
    def command_velocity(self, rad_s: float) -> None: ...

COUNTS_PER_REV = 4096
MSG_STATE = 0x01
MSG_SET_VEL = 0x10

class VendorDriveAdapter(JointDrive):
    def __init__(self, transport, parser=None):
        self._t = transport
        self._parser = parser or FrameParser()
        self._position_counts = 0

    def _pump(self):
        data = self._t.read(256, timeout_s=0.0)
        for msg_id, payload in self._parser.feed(data):
            if msg_id == MSG_STATE:
                self._position_counts, _ = struct.unpack("<ii", payload[:8])

    def position_rad(self) -> float:
        self._pump()
        return 2.0 * 3.141592653589793 * self._position_counts / COUNTS_PER_REV

    def command_velocity(self, rad_s: float) -> None:
        counts_per_s = int(rad_s * COUNTS_PER_REV / (2.0 * 3.141592653589793))
        self._t.write(encode_frame(MSG_SET_VEL, struct.pack("<i", counts_per_s)))
```

The adapter owns two translations: **units** (counts to radians, radians per second to counts per second) and **message mapping** (internal method to device frame). The transport and the parser are injected, so the class is testable with a loopback transport.

### Design Patterns for the Layer

| Pattern | Use in Driver and Adapter Design |
| --- | --- |
| **Adapter** | Make a vendor API or protocol conform to an internal interface |
| **Facade** | Present a simplified interface over a multi-step vendor SDK |
| **Bridge** | Decouple abstraction from implementation (for example, protocol logic independent of transport) |
| **Strategy** | Select protocol variants or backends at runtime |
| **Factory / Registry** | Construct the right adapter from configuration |
| **Proxy** | Add remote access, caching, or simulation stand-ins |
| **Decorator** | Add limits, filtering, retries, or logging around an adapter |
| **State** | Model connection and device lifecycle |
| **Template Method** | Share connect, handshake, and shutdown flow across drivers |
| **Anti-Corruption Layer** | Keep external terminology and data models out of the core |

```mermaid
classDiagram
    class JointDrive {
        \<\<interface\>\>
        +position_rad() float
        +command_velocity(rad_s)
    }
    class VendorDriveAdapter {
        -transport
        -parser
    }
    class Transport {
        \<\<interface\>\>
        +open()
        +close()
        +write(data)
        +read(n, timeout)
    }
    class SerialTransport
    class CanTransport
    class LoopbackTransport
    class LimitDecorator
    JointDrive <|.. VendorDriveAdapter
    JointDrive <|.. LimitDecorator
    LimitDecorator o-- JointDrive
    VendorDriveAdapter --> Transport
    Transport <|.. SerialTransport
    Transport <|.. CanTransport
    Transport <|.. LoopbackTransport
```

### Wrapping Vendor SDKs

Vendor libraries introduce specific challenges.

| Challenge | Typical Symptom | Mitigation |
| --- | --- | --- |
| **Own threads and callbacks** | Callbacks arrive on unknown threads | Marshal data through a thread-safe queue into your loop |
| **Blocking calls** | Read or connect blocks indefinitely | Run in a worker thread with timeouts and cancellation |
| **Global state / singletons** | Only one device instance allowed | Encapsulate in a single manager owned by the adapter |
| **Inconsistent units and frames** | Degrees, millimeters, left-handed axes | Convert once at the adapter boundary |
| **Opaque error codes** | Integers with sparse documentation | Map to a common error taxonomy, log the raw code |
| **Binary-only, ABI-fragile libraries** | Breakage across OS or compiler versions | Isolate in a separate process behind IPC if needed |
| **License or export limits** | Cannot redistribute the SDK | Keep it behind an optional plugin |
| **Memory ownership ambiguity** | Leaks or use-after-free | Wrap handles in RAII types or context managers |

**Example: bridging a callback-based SDK to a pull-based interface**

```python
import queue
import threading
import time

class CallbackSdk:
    """Stand-in for a vendor SDK that pushes data on its own thread."""
    def __init__(self):
        self._cb = None
        self._thread = None
        self._stop = threading.Event()

    def register(self, callback):
        self._cb = callback

    def start(self):
        def loop():
            i = 0
            while not self._stop.is_set():
                self._cb({"value_mm": 1000 + i})
                i += 1
                time.sleep(0.02)
        self._thread = threading.Thread(target=loop, daemon=True)
        self._thread.start()

    def stop(self):
        self._stop.set()
        if self._thread:
            self._thread.join(timeout=1.0)


class SdkRangeAdapter:
    """Pull-based adapter; keeps only the newest sample to avoid queue growth."""
    def __init__(self, sdk):
        self._sdk = sdk
        self._q = queue.Queue(maxsize=1)
        sdk.register(self._on_sample)

    def _on_sample(self, raw):
        sample = (time.monotonic(), raw["value_mm"] / 1000.0)   # mm -> m, stamp on arrival
        try:
            self._q.put_nowait(sample)
        except queue.Full:
            try:
                self._q.get_nowait()
            except queue.Empty:
                pass
            self._q.put_nowait(sample)

    def start(self): self._sdk.start()
    def stop(self): self._sdk.stop()

    def latest(self, timeout_s=0.5):
        return self._q.get(timeout=timeout_s)   # raises queue.Empty on timeout
```

The bounded queue with drop-oldest policy prevents unbounded memory growth if the consumer is slow. Whether to drop, block, or buffer depends on the data type: control feedback usually wants the newest sample, while logging may need every sample.

### Timing, Timestamps, and Data Integrity

| Concern | Guidance |
| --- | --- |
| **Acquisition time** | Stamp as close to the physical measurement as possible; use device timestamps when available and translate them to host time |
| **Clock domains** | Track offset and drift between device and host clocks; do not silently mix them |
| **Monotonic vs wall clock** | Use a monotonic clock for durations and ordering; wall time only for labeling |
| **Latency reporting** | Document or measure the delay between measurement and availability |
| **Rate handling** | Detect and report missed or duplicate samples using sequence numbers |
| **Staleness** | Expose age of data so consumers can reject old values |
| **Backpressure** | Decide on drop, block, or coalesce policy per stream |
| **Integrity** | Verify checksums, sequence counters, and value ranges; count and report failures |

**Example: sequence-gap detection**

```python
class SequenceMonitor:
    def __init__(self, modulus=256):
        self.modulus = modulus
        self._last = None
        self.lost = 0

    def observe(self, seq: int) -> int:
        gap = 0
        if self._last is not None:
            expected = (self._last + 1) % self.modulus
            gap = (seq - expected) % self.modulus
            self.lost += gap
        self._last = seq
        return gap
```

### Connection Lifecycle and Resilience

Devices disconnect, reboot, and misbehave. Drivers must treat these as normal events.

```mermaid
stateDiagram-v2
    [*] --> Disconnected
    Disconnected --> Connecting: connect requested
    Connecting --> Handshaking: transport open
    Connecting --> Backoff: open failed
    Handshaking --> Streaming: identity and version verified
    Handshaking --> Backoff: handshake failed
    Streaming --> Degraded: errors above threshold
    Degraded --> Streaming: errors cleared
    Streaming --> Backoff: link lost
    Degraded --> Backoff: link lost
    Backoff --> Connecting: retry timer expired
    Streaming --> Disconnected: stop requested
    Disconnected --> [*]
```

| Element | Recommendation |
| --- | --- |
| **Handshake** | Verify device identity, firmware version, and supported features before streaming |
| **Reconnection** | Retry with exponential backoff and a cap; add jitter to avoid synchronized retries |
| **Timeouts** | Every blocking operation has a bounded timeout |
| **Heartbeats** | Detect silent failures with periodic keepalives or sample-rate monitors |
| **Idempotent init** | Re-running initialization after a reconnect leaves the device in a known state |
| **Safe state on loss** | Define what actuators do when the link fails (stop, hold, or coast) and configure the device-side watchdog when supported |
| **Resource cleanup** | Release ports, threads, and handles on every exit path |

**Example: reconnect loop with exponential backoff**

```python
import random
import time

def backoff_delays(base_s=0.2, cap_s=5.0, jitter=0.1):
    delay = base_s
    while True:
        yield delay * (1.0 + random.uniform(-jitter, jitter))
        delay = min(cap_s, delay * 2.0)

def connect_with_retry(connect_fn, max_attempts=8, sleep=time.sleep):
    for attempt, delay in zip(range(1, max_attempts + 1), backoff_delays()):
        try:
            return connect_fn()
        except (IOError, TimeoutError) as exc:
            print(f"attempt {attempt} failed: {exc}; retrying in {delay:.2f}s")
            sleep(delay)
    raise ConnectionError("device unreachable after retries")
```

### Error Model and Diagnostics

Vendors report faults in incompatible ways. The adapter should normalize them while preserving raw detail for debugging.

| Practice | Description |
| --- | --- |
| **Common taxonomy** | Map vendor codes to categories such as communication loss, over-temperature, over-current, sensor fault, invalid command |
| **Severity levels** | Distinguish informational, warning, recoverable error, and fatal fault |
| **Preserve raw codes** | Log the original code and message alongside the mapped category |
| **Counters** | Track checksum errors, timeouts, reconnects, and dropped frames |
| **Health publication** | Publish diagnostics through a standard channel |
| **No silent fallbacks** | Never return stale or default values without marking them invalid |

**Example: error translation preserving raw detail**

```python
from dataclasses import dataclass
from enum import Enum, auto

class ErrorKind(Enum):
    COMMUNICATION = auto()
    OVER_TEMPERATURE = auto()
    OVER_CURRENT = auto()
    INVALID_COMMAND = auto()
    UNKNOWN = auto()

@dataclass(frozen=True)
class DeviceError:
    kind: ErrorKind
    severity: str          # "warning" | "error" | "fatal"
    raw_code: int
    message: str

_VENDOR_MAP = {
    0x11: (ErrorKind.OVER_TEMPERATURE, "error"),
    0x12: (ErrorKind.OVER_CURRENT, "fatal"),
    0x21: (ErrorKind.COMMUNICATION, "error"),
    0x30: (ErrorKind.INVALID_COMMAND, "warning"),
}

def translate_error(code: int) -> DeviceError:
    kind, severity = _VENDOR_MAP.get(code, (ErrorKind.UNKNOWN, "error"))
    return DeviceError(kind, severity, code, f"vendor code 0x{code:02X}")
```

The codes are invented for illustration; real mappings come from vendor documentation and should be reviewed for safety implications.

### Concurrency and Real-Time Considerations

| Concern | Guidance |
| --- | --- |
| **Thread ownership** | Assign device I/O to a known thread or executor; avoid ad hoc locking from many callers |
| **Real-time path** | In hard real-time loops avoid dynamic allocation, blocking I/O, and unbounded locks |
| **Decoupling** | Use bounded, lock-free or wait-free buffers between non-real-time I/O and real-time control |
| **Cycle discipline** | Follow read, compute, write ordering with fixed periods |
| **Priority** | Give time-critical I/O appropriate scheduling priority and memory locking on a real-time OS |
| **Bus determinism** | Account for bus cycle time and arbitration (for example, EtherCAT cycles or CAN priorities) |
| **Isolation** | Consider running unstable or blocking vendor code in a separate process |

Actual jitter and worst-case latency depend on the operating system, hardware, and configuration, and should be measured on the target platform.

### Adapter Layers Beyond Hardware

The same pattern applies at other system boundaries.

| Boundary | Adapter Role | Example |
| --- | --- | --- |
| **Middleware** | Convert between internal types and middleware messages | Thin node translating core data to ROS 2 messages |
| **Middleware bridge** | Connect two message systems | Bridge between ROS 2 and another bus |
| **Simulator** | Present simulated sensors and actuators through the same contract | Simulator plugin implementing device interfaces |
| **Legacy system** | Wrap old protocols or databases | Adapter for a factory PLC over Modbus or OPC UA |
| **Cloud / fleet services** | Isolate network APIs and retries | Adapter for telemetry upload and command intake |
| **File formats** | Read recorded data through device interfaces | Replay adapter over recorded logs |
| **Human interfaces** | Map UI events to internal commands | Joystick adapter producing velocity commands |

**Example: joystick adapter producing internal commands**

```python
def joystick_to_velocity(axes, deadband=0.1, max_lin=1.0, max_ang=1.5):
    """axes: (forward, turn) in [-1, 1]. Returns (linear m/s, angular rad/s)."""
    def shape(x):
        return 0.0 if abs(x) < deadband else x
    return (shape(axes[0]) * max_lin, shape(axes[1]) * max_ang)
```

### Configuration and Composition

Backend choice, device parameters, and wiring should live outside adapter code.

**Example: configuration selecting adapters and transports**

```yaml
devices:
  left_wheel:
    adapter: vendor_drive
    transport:
      type: serial
      port: /dev/ttyUSB0
      baud_rate: 115200
    params:
      counts_per_rev: 4096
      max_velocity_rad_s: 20.0
  front_lidar:
    adapter: simulated_lidar
    params:
      frame_id: lidar_link
```

**Example: registry-based factory**

```python
ADAPTERS = {}

def register_adapter(name):
    def deco(cls):
        ADAPTERS[name] = cls
        return cls
    return deco

def build_device(cfg: dict, transports: dict):
    cls = ADAPTERS[cfg["adapter"]]
    transport = transports[cfg["transport"]["type"]](**{
        k: v for k, v in cfg["transport"].items() if k != "type"
    }) if "transport" in cfg else None
    return cls(transport=transport, **cfg.get("params", {}))
```

Validate configuration at load time (types, ranges, required fields) and fail with clear messages before any device is enabled.

### Testing Strategy

| Test Type | Target | Technique |
| --- | --- | --- |
| **Unit tests** | Parsers, unit conversions, error mapping | Plain inputs and expected outputs |
| **Fuzz and property tests** | Framing and parsing robustness | Random and corrupted byte streams; parser never crashes |
| **Golden-file tests** | Protocol conformance | Recorded device traffic replayed through the parser |
| **Fake device tests** | Adapter and lifecycle logic | Scripted fake device behind a loopback transport |
| **Contract tests** | Every adapter against the internal interface | Shared parametrized suite |
| **Fault injection** | Resilience | Drop, delay, duplicate, or corrupt frames; disconnect mid-stream |
| **Timing tests** | Rates and latency | Measure period statistics on target hardware |
| **Hardware-in-the-loop** | Integration with real devices | Bench setup with safe limits |

**Example: fuzz-style robustness test for the parser**

```python
import random

def test_parser_survives_random_bytes():
    rng = random.Random(1234)
    parser = FrameParser()
    for _ in range(1000):
        chunk = bytes(rng.randrange(256) for _ in range(rng.randrange(1, 64)))
        frames = parser.feed(chunk)          # must never raise
        for msg_id, payload in frames:
            assert 0 <= msg_id <= 255
```

**Example: golden-frame round trip**

```python
def test_encode_decode_roundtrip():
    frame = encode_frame(0x10, b"\x01\x02\x03")
    parser = FrameParser()
    assert parser.feed(frame) == [(0x10, b"\x01\x02\x03")]

def test_corrupt_checksum_is_dropped():
    frame = bytearray(encode_frame(0x10, b"\x01\x02\x03"))
    frame[-1] ^= 0xFF
    parser = FrameParser()
    assert parser.feed(bytes(frame)) == []
    assert parser.dropped_frames == 1
```

**Output** (expected from a standard `pytest` run of the two tests above)



```
2 passed
```

### Security Considerations

| Concern | Practice |
| --- | --- |
| **Untrusted input** | Treat all device and network data as untrusted; bound lengths and validate ranges before use |
| **Command authorization** | Restrict who can send actuation commands through the adapter |
| **Firmware update paths** | Verify signatures and integrity; require explicit, controlled procedures |
| **Network transports** | Use authenticated, encrypted channels where the platform supports it |
| **Least privilege** | Grant device-file and network permissions narrowly |
| **Logging** | Avoid logging credentials or sensitive payloads |

### Design Guidelines

1. **Layer explicitly:** transport, protocol, adapter, and policy decorators as separate, replaceable parts.
2. **Inject dependencies:** pass transports and clocks into drivers rather than creating them internally.
3. **Convert at the boundary:** units, frames, and enumerations are normalized once, inside the adapter.
4. **Design for partial data:** parsers are incremental and resynchronize after corruption.
5. **Bound everything:** timeouts, queue sizes, retry counts, and message lengths.
6. **Model lifecycle explicitly:** connect, handshake, stream, degrade, recover, shut down.
7. **Report honestly:** expose validity, age, and error state instead of hiding failures.
8. **Keep policy out of drivers:** mission decisions belong elsewhere; safety limits are enforced by decorators and by independent hardware.
9. **Make backends selectable:** real, simulated, replay, and mock implementations share one contract.
10. **Record and replay traffic:** captured device sessions become regression tests.
11. **Version protocol support:** detect firmware versions and handle known differences deliberately.
12. **Isolate the unsafe:** run unstable vendor code out of process when practical.

### Common Pitfalls

**Key Points**

- **God driver:** one class handling transport, parsing, translation, retries, and policy, which resists testing and reuse.
- **Assuming complete reads:** treating a single `read` as one full message instead of buffering partial data.
- **Blocking forever:** I/O without timeouts that hang the control loop.
- **Unbounded queues:** memory growth when consumers fall behind.
- **Timestamping at publication:** stamping data when it is forwarded instead of when it was measured.
- **Unit and frame leakage:** vendor conventions surfacing in application code.
- **Silent stale data:** returning the last value after a disconnect without flagging it.
- **Retry storms:** aggressive reconnects that flood a bus or device.
- **Hidden global state:** vendor singletons that break multi-device or multi-test use.
- **Callback threading surprises:** touching shared state from SDK threads without synchronization.
- **Leaky adapters:** exposing vendor types in the internal interface, defeating the layer's purpose.
- **Software-only safety:** relying on driver checks in place of certified hardware safety functions.
- **Untested unhappy paths:** verifying only the connected, healthy case.

### Worked Example: Adapting a CAN Motor Controller

**Scenario:** A mobile robot must support a new CAN-based wheel motor controller. The application uses an internal `JointDrive` contract with SI units. The controller reports velocity in units of 0.1 rpm, accepts a velocity command in the same units, sends periodic status frames, and includes a device-side timeout that stops the motor if commands cease.

| Design Decision | Choice | Rationale |
| --- | --- | --- |
| Transport | `CanTransport` implementing the common `Transport` interface | Reusable for other CAN devices; swappable for a loopback in tests |
| Protocol driver | Parses status frames, builds command frames, tracks sequence counters | Isolates the wire format |
| Adapter | Implements `JointDrive`; converts 0.1 rpm to rad/s | Confines the unit conversion |
| Decorators | Limit enforcement and command watchdog | Uniform safety-related policy across all drives |
| Device-side timeout | Configured during handshake, aligned with host watchdog period | Motor stops even if the host stalls |
| Error handling | Map controller fault register to common taxonomy | Uniform diagnostics |

```mermaid
sequenceDiagram
    participant App as Controller
    participant Dec as Limit + Watchdog Decorators
    participant Ad as CanDriveAdapter
    participant Pr as Protocol Driver
    participant Tr as CanTransport
    participant Dev as Motor Controller
    App->>Dec: command_velocity(rad/s)
    Dec->>Ad: clamped command
    Ad->>Pr: velocity in 0.1 rpm
    Pr->>Tr: CAN frame with command
    Tr->>Dev: frame on bus
    Dev-->>Tr: periodic status frame
    Tr-->>Pr: raw frame
    Pr-->>Ad: decoded status and fault bits
    Ad-->>App: position, velocity in SI units, mapped errors
```

**Example: unit conversion inside the adapter**

```python
import math

TENTH_RPM_TO_RAD_S = (2.0 * math.pi / 60.0) / 10.0

def tenth_rpm_to_rad_s(value: int) -> float:
    return value * TENTH_RPM_TO_RAD_S

def rad_s_to_tenth_rpm(value: float) -> int:
    return int(round(value / TENTH_RPM_TO_RAD_S))
```

**Output** (for input values `600` and `6.283185307`)



```
tenth_rpm_to_rad_s(600)      -> 6.283185307179586
rad_s_to_tenth_rpm(6.283185307) -> 600
```

600 tenths of an rpm is 60 rpm, which equals one revolution per second, or 2π ≈ 6.283 rad/s, so the round trip is consistent.

**Bring-up procedure**

1. Implement `CanTransport` and validate it with a loopback and a bus analyzer capture.
2. Write parser and encoder functions from the vendor protocol document; add golden-frame tests from captured traffic.
3. Implement the adapter and run the shared `JointDrive` contract tests against a fake controller.
4. Add limit and watchdog decorators; set device-side timeout consistent with the host watchdog.
5. Test fault injection: unplug the bus, corrupt frames, and stall the host; confirm the wheel stops safely.
6. Verify timing on the target computer, measuring status-frame period and command latency.
7. Commission the actual robot with wheels lifted or at low speed, verifying emergency-stop behavior independent of software before normal operation.

Behavior such as bus load, latency, and stop distance depends on the specific controller, bus configuration, and mechanical system and should be verified experimentally rather than assumed.

### Adapter Layer Versus Related Concepts

| Concept | Relationship |
| --- | --- |
| **Hardware Abstraction Layer** | Defines the internal device contracts that adapters implement |
| **Device driver (OS level)** | Kernel or system-level access to peripherals; robot drivers often build on it |
| **Middleware** | Transports internal messages; adapters translate at its boundaries |
| **Ports and adapters (hexagonal architecture)** | The general architectural style of which this layer is an instance |
| **Anti-corruption layer** | Adapter layer motivated by protecting the internal model |
| **Plugin architecture** | Delivery mechanism for adapters (dynamic loading by name) |
| **Gateway / bridge** | Adapter between two external systems or middleware |

### Conclusion

The driver and adapter layer is where a robot system meets the messy reality of vendor SDKs, wire protocols, timing quirks, and unreliable links. Structuring it as separate transport, protocol, adapter, and policy components, injecting dependencies, converting units and errors once at the boundary, modeling connection lifecycle explicitly, and testing with loopback transports, recorded traffic, fuzzing, and fault injection keeps that messiness contained. The reward is application software that can run unchanged across hardware variants, simulators, and replayed data, while safety-relevant behavior remains anchored in independent, verified hardware functions rather than in driver code alone.

**Related Topics**

- Hardware Abstraction Layers for Robots
- Hexagonal Architecture and Ports and Adapters
- Plugin Architectures and Dynamic Loading
- Fieldbus and Device Protocols (CAN, CANopen, EtherCAT, Modbus, OPC UA)
- ROS 2 `ros2_control` Hardware Interfaces
- Time Synchronization and Timestamping for Sensors
- Real-Time Scheduling and Lock-Free Communication
- Fault Injection and Resilience Testing
- Middleware Bridges and Gateway Design
- Functional Safety Architectures and Watchdog Design
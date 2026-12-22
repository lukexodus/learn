## Integration Testing


**Integration testing** verifies that separately developed components work correctly *together*: that data crosses their boundaries intact, that their assumptions about each other hold, and that failures propagate and are handled as designed. In robotics and automation, many of the costliest defects live at boundaries: a unit mismatch between a planner and a controller, a coordinate frame convention disagreement, a serialization change, a mismatched middleware quality-of-service (QoS) setting, a driver that blocks a control loop, or a start-up ordering race. Unit tests rarely expose these, and full-system tests expose them only slowly and with poor diagnostics.

---

### Terminology Refresher

- **Unit test**: verifies a small piece of logic in isolation, usually with collaborators replaced by test doubles.
- **Test Pyramid**: a heuristic model with many fast unit tests at the base, fewer integration tests in the middle, and few end-to-end tests at the top.
- **Testing Trophy**: a model that places the largest share of effort on integration tests, supported by static analysis, because they offer high confidence per unit of effort.
- **Integration point (interface)**: a boundary where two components exchange data or control (function call, message topic, service, serial link, HTTP API, database, file, shared memory).
- **System under test (SUT)**: the set of real components exercised by a test.
- **Test double**: a stand-in for a dependency. Variants are dummy, stub (canned answers), fake (simplified working implementation), spy (records calls), and mock (verifies expected calls).
- **Test driver vs device driver**: in integration-testing vocabulary a *test driver* is a harness that calls a component under test. In robotics a *device driver* is software that talks to hardware. The two terms are unrelated.
- **Hardware abstraction layer (HAL)**: an interface that hides device specifics so real, simulated, or fake hardware can be swapped in.
- **Contract test**: a suite written against an interface that every implementation of that interface (real and fake) must pass.
- **Middleware**: a communication layer between components, for example ROS 2 (which runs over DDS, the Data Distribution Service), MQTT, or gRPC.
- **QoS (Quality of Service)**: middleware settings (reliability, durability, history depth, deadlines) that publishers and subscribers must agree on.
- **Hardware-in-the-loop (HIL)**: testing real control software or an embedded target against simulated or partially real hardware signals.
- **Flaky test**: a test that passes and fails non-deterministically with no code change.

---

### Purpose and Scope

#### What Integration Tests Catch

| Defect Class | Robotics Illustration |
| --- | --- |
| Interface and contract mismatch | Planner outputs degrees, controller expects radians |
| Frame and convention errors | Transform chain applies `base_link` to `map` in the wrong direction; axis sign flipped |
| Serialization and schema errors | Message field renamed; byte order differs; schema version skew between nodes |
| Middleware configuration errors | Publisher uses best-effort reliability, subscriber requires reliable, so nothing is delivered |
| Lifecycle and ordering bugs | Node publishes before subscribers are ready; configure/activate steps run in the wrong order |
| Error propagation gaps | Driver raises a timeout, but the layer above swallows it and keeps commanding the last value |
| Concurrency and timing issues | Callback blocks the control loop; data race between sensor thread and controller |
| Resource and persistence issues | Database schema mismatch after upgrade; file handles or sockets leak |
| Configuration and launch errors | Parameter name typo in a launch file; wrong topic remapping |
| Retry and timeout behavior | Client retries a non-idempotent command and the robot executes it twice |

#### How It Differs from Neighboring Test Levels

| Level | Question Answered | Typical Scope | Dependencies |
| --- | --- | --- | --- |
| Unit | Is this logic correct? | One function or class | Doubled or absent |
| **Integration** | **Do these components cooperate correctly across their real interfaces?** | **Two or more real components, plus any real infrastructure at the boundary** | **Real inside the boundary; doubles only where the system leaves the process or machine** |
| System / end-to-end | Does the whole product meet requirements through its external interface? | Full stack, often with simulator or hardware | Mostly real |
| Contract | Does each side honor the agreed interface? | One interface, tested from each side | Other side doubled or a shared suite |

#### Narrow vs Broad Integration Tests

Martin Fowler's writing distinguishes two styles:

- **Narrow integration tests** exercise only the code in one component that talks to another component, using test doubles (often contract-verified fakes) for the other side. They are fast and focused.
- **Broad integration tests** require live versions of the collaborating components or services to run together. They give more realism but are slower, need more environment, and are harder to diagnose.

Most teams mix both: many narrow tests for each boundary, and a smaller number of broad tests along critical paths.

**Key Points**

- Integration tests target *interactions*. They should avoid re-verifying the internal logic that unit tests already cover.
- Keep real code inside the test boundary and place doubles only at the edges where the system leaves the process or machine (hardware, third-party services, remote networks).
- Integration tests tend to be slower and more fragile than unit tests, so they need deliberate design for determinism, isolation, and diagnosability.

#### Integration Scope (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Integration Test Scope (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#888888">Integration Test Scope (svg_diagram)</text>
<rect x="20" y="90" width="140" height="140" rx="10" fill="#d6c4ea" stroke="#555555" stroke-width="1.5" />
<text x="90" y="135" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Test harness</text>
<text x="90" y="158" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">pytest or</text>
<text x="90" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">launch_testing</text>
<text x="90" y="198" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">stimulus + asserts</text>
<rect x="200" y="50" width="330" height="225" rx="14" fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="8,5" />
<text x="365" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Real code under test (integration boundary)</text>
<rect x="225" y="88" width="280" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="365" y="116" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Command and control logic</text>
<rect x="225" y="153" width="280" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="365" y="181" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Real middleware and serialization</text>
<rect x="225" y="218" width="280" height="45" rx="8" fill="#9fc9f0" stroke="#555555" stroke-width="1.5" />
<text x="365" y="246" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Device adapter (real code)</text>
<line x1="365" y1="135" x2="365" y2="151" stroke="#888888" stroke-width="2" marker-end="url(#intarrow)" />
<line x1="365" y1="200" x2="365" y2="216" stroke="#888888" stroke-width="2" marker-end="url(#intarrow)" />
<rect x="570" y="90" width="130" height="140" rx="10" fill="#b5dcb5" stroke="#555555" stroke-width="1.5" />
<text x="635" y="130" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Edge doubles</text>
<text x="635" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">simulated plant</text>
<text x="635" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">local test server</text>
<text x="635" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">temporary database</text>
<text x="635" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">fake clock</text>
<line x1="162" y1="160" x2="198" y2="160" stroke="#888888" stroke-width="2" marker-end="url(#intarrow)" />
<line x1="532" y1="160" x2="568" y2="160" stroke="#888888" stroke-width="2" marker-end="url(#intarrow)" />
<text x="360" y="309" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#888888">Real code inside the boundary; doubles only where the system leaves the process or machine</text>
</svg>

---

### Integration Strategies

Integration strategy decides *in what order* components are combined and tested.

| Strategy | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Big bang** | Combine everything at once, then test | Little up-front test scaffolding | Failures are hard to localize; defects found late; generally discouraged |
| **Top-down** | Start with top-level components; **stubs** stand in for lower layers | Validates high-level flow and architecture early | Lower layers are validated late; many stubs needed |
| **Bottom-up** | Start with low-level components; **test drivers** call them | Low-level behavior (drivers, codecs) verified early; failures easy to localize | Top-level flow validated late |
| **Sandwich (hybrid)** | Work top-down and bottom-up simultaneously and meet in the middle | Parallelizes work across teams | More coordination and scaffolding |
| **Incremental / continuous** | Add one component or interface at a time, keeping the system runnable (a "walking skeleton"), and test on every commit | Fast failure localization; always a working baseline | Requires disciplined CI and good fakes |
| **Risk-based** | Order integration by risk (safety path, novel interface, vendor SDK) | Focuses effort where defects are costliest | Requires an honest risk assessment |

```mermaid
flowchart TD
    A["Plan integration of components"] --> B{"Are the low-level components ready first?"}
    B -- Yes --> C["Bottom-up: test drivers exercise the real low-level parts"]
    B -- No --> D{"Is the top-level control flow the highest risk?"}
    D -- Yes --> E["Top-down: stub the lower layers"]
    D -- No --> F{"Are both ends available but the middle missing?"}
    F -- Yes --> G["Sandwich: converge from both ends"]
    F -- No --> H["Incremental by risk: add one interface at a time"]
```

#### Why Not Test Every Pair?

A system with $n$ components has at most

$$\binom{n}{2} = \frac{n(n-1)}{2}$$

possible pairwise interactions, which grows quadratically. For $n = 20$ that is 190 pairs. Real systems have far fewer *actual* interfaces than the theoretical maximum, so integration tests should target interfaces that exist in the architecture (declared topics, services, APIs, files, ports), prioritized by risk.

---

### Robotics-Specific Considerations

#### Integration Points to Cover

| Integration Point | What to Verify | Typical Double at the Edge |
| --- | --- | --- |
| Algorithm ↔ algorithm (in-process) | Units, frames, data shapes, call ordering across modules | None needed (real objects) |
| Logic ↔ HAL | Commands reach the adapter; faults propagate upward | Fake device with simple dynamics |
| Node ↔ node (middleware) | Message types, topic names, QoS compatibility, remappings, discovery timing | None (real middleware), isolated network or domain |
| Service/action interactions | Request/response semantics, timeouts, cancellation, feedback | Real server node or in-process stand-in |
| Lifecycle management | Valid state transitions, ordering of configure/activate | Real nodes |
| Launch and configuration | Parameters, remaps, namespaces, node startup | Real launch files |
| Serial/CAN/fieldbus codecs | Framing, checksums, resynchronization after corruption | In-memory byte transport |
| Network clients (fleet manager, cloud) | Serialization, error codes, timeouts, retries | Local test server on an ephemeral port |
| Persistence (logs, maps, missions) | Schema, durability across restarts, migrations | Temporary file or containerized database |
| Recorded data replay | Perception or estimation pipeline on captured sensor data | Replayed bag/log as the input source |
| Simulator coupling | Controller behavior against physics | Simulator process (see simulation testing) |

#### Why It Is Harder Than Typical Application Testing

- **Asynchrony**: components communicate by messages, so effects appear after nondeterministic delays and tests need bounded waiting rather than fixed sleeps.
- **Discovery latency**: in decentralized middleware, a publisher and subscriber may not be matched for some time after both start. Messages sent before matching can be lost, depending on QoS.
- **Time**: control loops depend on clocks, rates, and deadlines. Wall-clock timing varies with CI machine load.
- **Physics and noise**: real sensors are noisy and non-repeatable, so integration tests lean on fakes and seeded simulated noise.
- **Safety**: tests must never command real actuators unless the environment is explicitly a supervised test bench.
- **Hardware scarcity**: physical rigs are limited, so most integration coverage must run without them.

---

### Designing Reliable Integration Tests

#### Principles

1. **Test the interface, not the implementation.** Assert on what crosses the boundary (messages, return values, persisted data), not on private state.
2. **Keep the real thing real.** Use doubles only at the boundary where the system leaves the process or machine, or where the dependency is unsafe, slow, or unavailable.
3. **Make each test independent.** Fresh processes, ports, temporary directories, database files, and middleware domains per test or per job.
4. **Be deterministic.** Seed random generators, inject or simulate clocks where possible, and script faults rather than waiting for them.
5. **Wait on conditions, never on durations.** Poll for an observable condition with a deadline.
6. **Fail with evidence.** On failure, preserve logs, recorded messages, seeds, and artifacts so the failure can be diagnosed without rerunning.
7. **Cover failure paths.** Timeouts, malformed data, dropped messages, restarts, and partial availability deserve explicit tests, because integration is where error handling is actually exercised.

#### Bounded Waiting Helper

A fixed `sleep` is either too short (flaky) or too long (slow). A deadline-based wait is both faster on average and more reliable.

**Example**

```python
# testing_utils.py
import time
from typing import Callable


def wait_until(
    predicate: Callable[[], bool],
    timeout_s: float = 5.0,
    interval_s: float = 0.01,
    message: str = "condition not met",
) -> None:
    """Poll predicate until it returns True; raise AssertionError at the deadline."""
    deadline = time.monotonic() + timeout_s
    while True:
        if predicate():
            return
        if time.monotonic() >= deadline:
            raise AssertionError(f"timed out after {timeout_s}s: {message}")
        time.sleep(interval_s)
```

Choose the timeout generously (it only costs time on failure) while keeping assertions on *correctness* strict. [Inference] A common practice is to set deadlines several times above the typical observed latency, but the right margin depends on the CI hardware and should be tuned from measured data.

#### Flakiness Compounds

If each of $n$ independent tests has a spurious failure probability $p$, the probability that at least one fails by chance is:

$$P(\text{spurious failure}) = 1 - (1 - p)^{n}$$

For $p = 0.01$ and $n = 100$, this is about $0.634$. Because integration tests have a higher natural $p$ than unit tests, their count and design deserve more care.

---

### Practical Examples

#### Example 1: In-Process Closed-Loop Integration (Controller, Supervisor, Fake Plant)

This integration test wires together three real components, a PID controller, a safety supervisor, and a position controller, against a simulated cart and a fake clock. Unit tests of each part in isolation cannot catch a wrong composition order, such as applying the safety filter before the controller.

**Example**

```python
# components.py
from typing import Callable


class PID:
    def __init__(self, kp: float, ki: float, kd: float, out_min: float, out_max: float):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self._integral = 0.0
        self._prev_error = None  # no anti-windup here; kept minimal for the example

    def update(self, setpoint: float, measurement: float, dt: float) -> float:
        error = setpoint - measurement
        self._integral += error * dt
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        self._prev_error = error
        out = self.kp * error + self.ki * self._integral + self.kd * derivative
        return min(max(out, self.out_min), self.out_max)


class SafetySupervisor:
    """Clamps speed and outputs zero when the heartbeat is stale (non-latching, for brevity)."""

    def __init__(self, max_speed_mps: float, heartbeat_timeout_s: float, clock: Callable[[], float]):
        self._max = max_speed_mps
        self._timeout = heartbeat_timeout_s
        self._clock = clock
        self._last_beat = clock()

    def heartbeat(self) -> None:
        self._last_beat = self._clock()

    def filter(self, command_mps: float) -> float:
        if self._clock() - self._last_beat > self._timeout:
            return 0.0
        return min(max(command_mps, -self._max), self._max)


class PositionController:
    def __init__(self, pid, supervisor, sensor, motor):
        self._pid, self._supervisor = pid, supervisor
        self._sensor, self._motor = sensor, motor

    def step(self, target_m: float, dt: float) -> float:
        position = self._sensor.read_position_m()
        raw = self._pid.update(target_m, position, dt)
        command = self._supervisor.filter(raw)
        self._motor.set_velocity(command)
        return command
```

```python
# fakes.py
class FakeClock:
    def __init__(self):
        self.now = 0.0

    def __call__(self) -> float:
        return self.now

    def advance(self, dt: float) -> None:
        self.now += dt


class SimulatedCart:
    """Velocity follows the command with time constant tau_s; position integrates velocity."""

    def __init__(self, tau_s: float = 0.1):
        self.tau_s = tau_s
        self.position = 0.0
        self.velocity = 0.0
        self.command = 0.0

    def step(self, dt: float) -> None:
        alpha = min(dt / self.tau_s, 1.0)
        self.velocity += alpha * (self.command - self.velocity)
        self.position += self.velocity * dt


class CartMotor:
    def __init__(self, cart: SimulatedCart):
        self._cart = cart

    def set_velocity(self, mps: float) -> None:
        self._cart.command = mps


class CartSensor:
    def __init__(self, cart: SimulatedCart):
        self._cart = cart

    def read_position_m(self) -> float:
        return self._cart.position
```

```python
# tests/integration/test_position_loop.py
from types import SimpleNamespace

import pytest

from components import PID, PositionController, SafetySupervisor
from fakes import CartMotor, CartSensor, FakeClock, SimulatedCart

DT = 0.01


@pytest.fixture
def rig():
    clock = FakeClock()
    cart = SimulatedCart(tau_s=0.1)
    supervisor = SafetySupervisor(max_speed_mps=0.5, heartbeat_timeout_s=0.5, clock=clock)
    pid = PID(kp=1.0, ki=0.0, kd=0.0, out_min=-2.0, out_max=2.0)
    controller = PositionController(pid, supervisor, CartSensor(cart), CartMotor(cart))
    return SimpleNamespace(clock=clock, cart=cart, supervisor=supervisor, controller=controller)


def run(rig, target_m: float, seconds: float, heartbeat_until: float | None = None) -> float:
    """Advance the closed loop. Returns the peak absolute cart speed observed."""
    peak_speed = 0.0
    for _ in range(round(seconds / DT)):
        if heartbeat_until is None or rig.clock() < heartbeat_until:
            rig.supervisor.heartbeat()
        rig.controller.step(target_m, DT)
        rig.cart.step(DT)
        rig.clock.advance(DT)
        peak_speed = max(peak_speed, abs(rig.cart.velocity))
    return peak_speed


def test_reaches_target_without_exceeding_the_speed_limit(rig):
    peak = run(rig, target_m=2.0, seconds=15.0)

    assert rig.cart.position == pytest.approx(2.0, abs=0.01)
    assert peak <= 0.5 + 1e-9


def test_lost_heartbeat_overrides_the_controller_and_stops_the_cart(rig):
    run(rig, target_m=5.0, seconds=6.0, heartbeat_until=2.0)

    assert abs(rig.cart.velocity) < 1e-3
    assert rig.cart.position < 2.0  # stopped far short of the 5.0 m target
```

**Output** (illustrative)



```
tests/integration/test_position_loop.py ..                     [100%]
2 passed in 0.05s
```

The speed limit and heartbeat override are properties of the *composition*. Convergence depends on the chosen gains and the simplified plant (a first-order velocity response), so results against a real motor will differ. The test uses a fake clock, so it runs in milliseconds with no sleeping.

#### Example 2: Serial Protocol Codec Integration

Here an encoder, a streaming parser, and a byte transport must cooperate. The transport delivers bytes in arbitrary chunk sizes, as real serial links do, and may include noise.

Frame layout: `0x7E | length (1 byte) | msg_id (1 byte) | payload | CRC-16 (2 bytes, big-endian)`, where the CRC covers `length`, `msg_id`, and the payload.

**Example**

```python
# framing.py
import binascii

START = 0x7E


def encode_frame(msg_id: int, payload: bytes) -> bytes:
    if not 0 <= msg_id <= 255:
        raise ValueError("msg_id must fit in one byte")
    if len(payload) > 255:
        raise ValueError("payload too long")
    body = bytes([len(payload), msg_id]) + payload
    crc = binascii.crc_hqx(body, 0xFFFF)
    return bytes([START]) + body + crc.to_bytes(2, "big")


class FrameParser:
    """Incremental parser. Drops damaged frames and resynchronizes on the next start byte.

    Simplification: payload bytes equal to START are not escaped. Production
    protocols typically add byte stuffing or an encoding such as COBS.
    """

    def __init__(self):
        self._buf = bytearray()

    def feed(self, data: bytes) -> list[tuple[int, bytes]]:
        self._buf.extend(data)
        frames: list[tuple[int, bytes]] = []
        while True:
            start = self._buf.find(bytes([START]))
            if start == -1:
                self._buf.clear()
                break
            del self._buf[:start]
            if len(self._buf) < 2:
                break
            length = self._buf[1]
            total = 5 + length  # start, length, id, payload, 2 CRC bytes
            if len(self._buf) < total:
                break
            body = bytes(self._buf[1 : 3 + length])
            crc_rx = (self._buf[3 + length] << 8) | self._buf[4 + length]
            if binascii.crc_hqx(body, 0xFFFF) == crc_rx:
                frames.append((self._buf[2], bytes(self._buf[3 : 3 + length])))
                del self._buf[:total]
            else:
                del self._buf[:1]  # false start or damaged frame: resynchronize
        return frames
```

```python
# tests/integration/test_framing_stream.py
import random

import pytest

from framing import FrameParser, encode_frame

FRAMES = [
    (1, b"\x01\x02\x03"),
    (2, b""),
    (7, bytes(range(1, 100))),
    (9, b"hello"),
]


def chunks(data: bytes, rng: random.Random):
    """In-memory transport: delivers bytes in small, irregular pieces."""
    i = 0
    while i < len(data):
        n = rng.randint(1, 7)
        yield data[i : i + n]
        i += n


@pytest.mark.parametrize("seed", range(25))
def test_frames_survive_arbitrary_chunking_and_leading_noise(seed):
    rng = random.Random(seed)
    stream = b"\x00\x13\x37" + b"".join(encode_frame(i, p) for i, p in FRAMES)
    parser = FrameParser()

    received = []
    for piece in chunks(stream, rng):
        received.extend(parser.feed(piece))

    assert received == FRAMES


def test_damaged_frame_is_dropped_and_the_stream_resynchronizes():
    before = encode_frame(1, b"\x01\x02\x03")
    damaged = bytearray(encode_frame(2, b"\x04\x05\x06"))
    damaged[3] ^= 0x01  # flip one bit in the first payload byte
    after = encode_frame(3, b"\x07\x08")
    parser = FrameParser()

    received = parser.feed(before + bytes(damaged) + after)
    received += parser.feed(bytes(260))  # idle line bytes flush any pending false start

    assert received == [(1, b"\x01\x02\x03"), (3, b"\x07\x08")]
```

The seed is part of the test ID, so a failing chunking pattern can be reproduced exactly. This test crosses three real pieces (encoder, parser, transport behavior) and checks a property that none of them can verify alone: framing survives arbitrary delivery boundaries.

#### Example 3: Persistence Integration with a Real Database

Instead of mocking the database, run the real engine on a temporary file. This catches SQL errors, schema problems, and durability bugs that a mocked repository would hide.

**Example**

```python
# mission_log.py
import sqlite3


class MissionLog:
    def __init__(self, path):
        self._conn = sqlite3.connect(path)
        with self._conn:
            self._conn.execute(
                """CREATE TABLE IF NOT EXISTS events (
                       id INTEGER PRIMARY KEY AUTOINCREMENT,
                       t REAL NOT NULL,
                       kind TEXT NOT NULL,
                       detail TEXT NOT NULL DEFAULT ''
                   )"""
            )

    def record(self, t: float, kind: str, detail: str = "") -> None:
        with self._conn:  # commits on success, rolls back on error
            self._conn.execute(
                "INSERT INTO events (t, kind, detail) VALUES (?, ?, ?)", (t, kind, detail)
            )

    def events(self, kind: str | None = None) -> list[tuple]:
        if kind is None:
            rows = self._conn.execute("SELECT t, kind, detail FROM events ORDER BY id")
        else:
            rows = self._conn.execute(
                "SELECT t, kind, detail FROM events WHERE kind = ? ORDER BY id", (kind,)
            )
        return [tuple(r) for r in rows]

    def close(self) -> None:
        self._conn.close()
```

```python
# tests/integration/test_mission_log.py
import pytest

from mission_log import MissionLog


@pytest.fixture
def db_path(tmp_path):
    return tmp_path / "mission.db"  # unique per test, deleted by pytest's tmp_path retention policy


def test_events_survive_a_restart(db_path):
    log = MissionLog(db_path)
    log.record(1.0, "start")
    log.record(2.5, "obstacle_stop", "range=0.31")
    log.close()

    reopened = MissionLog(db_path)
    try:
        assert reopened.events() == [
            (1.0, "start", ""),
            (2.5, "obstacle_stop", "range=0.31"),
        ]
    finally:
        reopened.close()


def test_filtering_by_kind_preserves_order(db_path):
    log = MissionLog(db_path)
    try:
        log.record(1.0, "start")
        log.record(2.0, "obstacle_stop")
        log.record(3.0, "obstacle_stop")

        assert [t for t, _, _ in log.events(kind="obstacle_stop")] == [2.0, 3.0]
    finally:
        log.close()


def test_special_characters_are_stored_verbatim(db_path):
    log = MissionLog(db_path)
    try:
        hostile = "'; DROP TABLE events; --"
        log.record(1.0, "note", hostile)

        assert log.events() == [(1.0, "note", hostile)]
    finally:
        log.close()
```

Behavior of the database engine (locking, type affinity, durability guarantees) may vary by engine and version. When production uses a different database server, run the same tests against a containerized instance of that server (see the CI section).

#### Example 4: Network Client Against a Real Local Server

A local server bound to an ephemeral port tests the client's real HTTP behavior, including error codes and timeouts, without mocking the HTTP library.

**Example**

```python
# fleet_client.py
import json
import urllib.error
import urllib.request


class FleetError(Exception):
    pass


class FleetClient:
    def __init__(self, base_url: str, timeout_s: float = 1.0):
        self._base_url = base_url.rstrip("/")
        self._timeout_s = timeout_s

    def report_status(self, robot_id: str, battery_pct: float) -> dict:
        body = json.dumps({"robot_id": robot_id, "battery_pct": battery_pct}).encode()
        request = urllib.request.Request(
            f"{self._base_url}/status",
            data=body,
            headers={"Content-Type": "application/json"},
            method="POST",
        )
        try:
            with urllib.request.urlopen(request, timeout=self._timeout_s) as response:
                return json.loads(response.read())
        except urllib.error.HTTPError as exc:
            raise FleetError(f"server returned {exc.code}") from exc
        except OSError as exc:  # URLError and socket timeouts are OSError subclasses
            raise FleetError(f"transport failure: {exc}") from exc
```

```python
# tests/integration/test_fleet_client.py
import json
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from types import SimpleNamespace

import pytest

from fleet_client import FleetClient, FleetError


@pytest.fixture
def fleet_server():
    state = SimpleNamespace(status=200, delay_s=0.0, received=[], url="")

    class Handler(BaseHTTPRequestHandler):
        def do_POST(self):
            length = int(self.headers.get("Content-Length", 0))
            state.received.append(json.loads(self.rfile.read(length)))
            time.sleep(state.delay_s)
            body = json.dumps({"ack": True}).encode()
            self.send_response(state.status)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)

        def log_message(self, *args):  # keep test output quiet
            pass

    server = ThreadingHTTPServer(("127.0.0.1", 0), Handler)  # port 0: OS picks a free port
    thread = threading.Thread(
        target=lambda: server.serve_forever(poll_interval=0.05), daemon=True
    )
    thread.start()
    state.url = f"http://127.0.0.1:{server.server_address[1]}"
    yield state
    server.shutdown()
    server.server_close()
    thread.join(timeout=2.0)


def test_status_report_reaches_the_server_as_json(fleet_server):
    client = FleetClient(fleet_server.url, timeout_s=1.0)

    reply = client.report_status("amr-07", 81.5)

    assert reply == {"ack": True}
    assert fleet_server.received == [{"robot_id": "amr-07", "battery_pct": 81.5}]


def test_server_error_is_reported_as_fleet_error(fleet_server):
    fleet_server.status = 503
    client = FleetClient(fleet_server.url, timeout_s=1.0)

    with pytest.raises(FleetError, match="503"):
        client.report_status("amr-07", 81.5)


def test_slow_server_triggers_the_client_timeout(fleet_server):
    fleet_server.delay_s = 0.5
    client = FleetClient(fleet_server.url, timeout_s=0.05)

    with pytest.raises(FleetError, match="transport failure"):
        client.report_status("amr-07", 81.5)
```

Binding to port `0` avoids port collisions when tests run in parallel. Timeout-based tests depend on scheduler behavior, so keep the ratio between server delay and client timeout wide (here 10x) to limit flakiness.

#### Example 5: ROS 2 Node Integration with `launch_testing`

`launch_testing` starts real processes (nodes) and runs test code alongside them, over real middleware. The example below uses a hypothetical package `robot_safety` with an executable `speed_limiter` that subscribes to `cmd_vel_raw` (`geometry_msgs/msg/Twist`), clamps the linear velocity to the `max_linear_mps` parameter, and publishes on `cmd_vel`.

**Example**

```python
# test/test_speed_limiter.py
import time
import unittest

import launch
import launch_ros.actions
import launch_testing
import launch_testing.actions
import launch_testing.asserts
import pytest
import rclpy
from geometry_msgs.msg import Twist


@pytest.mark.launch_test
def generate_test_description():
    limiter = launch_ros.actions.Node(
        package="robot_safety",
        executable="speed_limiter",
        parameters=[{"max_linear_mps": 0.8}],
        output="screen",
    )
    return launch.LaunchDescription([limiter, launch_testing.actions.ReadyToTest()])


class TestSpeedLimiter(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        rclpy.init()

    @classmethod
    def tearDownClass(cls):
        rclpy.shutdown()

    def setUp(self):
        self.node = rclpy.create_node("speed_limiter_test")
        self.received = []
        self.node.create_subscription(Twist, "cmd_vel", self.received.append, 10)
        self.pub = self.node.create_publisher(Twist, "cmd_vel_raw", 10)

    def tearDown(self):
        self.node.destroy_node()

    def _publish_until_response(self, msg: Twist, timeout_s: float = 10.0) -> None:
        """Republish until a response arrives, tolerating discovery races."""
        deadline = time.monotonic() + timeout_s
        while time.monotonic() < deadline and not self.received:
            self.pub.publish(msg)
            rclpy.spin_once(self.node, timeout_sec=0.1)
        self.assertTrue(self.received, "no response on cmd_vel before the deadline")

    def test_excessive_linear_speed_is_clamped(self):
        msg = Twist()
        msg.linear.x = 3.0
        msg.angular.z = 0.4

        self._publish_until_response(msg)

        for out in self.received:
            self.assertAlmostEqual(out.linear.x, 0.8, places=6)
            self.assertAlmostEqual(out.angular.z, 0.4, places=6)

    def test_speed_below_the_limit_passes_through(self):
        msg = Twist()
        msg.linear.x = 0.3

        self._publish_until_response(msg)

        for out in self.received:
            self.assertAlmostEqual(out.linear.x, 0.3, places=6)


@launch_testing.post_shutdown_test()
class TestProcessExit(unittest.TestCase):
    def test_exit_codes(self, proc_info):
        # Passes only if the node exited cleanly after the tests finished.
        launch_testing.asserts.assertExitCodes(proc_info)
```

```cmake
# CMakeLists.txt (excerpt)
if(BUILD_TESTING)
  find_package(launch_testing_ament_cmake REQUIRED)
  add_launch_test(test/test_speed_limiter.py)
endif()
```

```bash
colcon build --packages-select robot_safety
colcon test --packages-select robot_safety --event-handlers console_direct+
colcon test-result --verbose
```

Points to note:

- `ReadyToTest()` signals that the launch description has started its actions. It does **not** guarantee the node has finished initializing or that DDS discovery has completed. That is why the test republishes until it observes a response.
- The `post_shutdown_test` class runs after all processes have terminated and can inspect exit codes and captured output.
- The `package.xml` needs test dependencies such as `launch_testing`, `launch_testing_ament_cmake`, `launch_ros`, and `geometry_msgs`.
- Some distributions also ship helpers in `launch_testing_ros` (for example `WaitForTopics`). Availability and APIs vary by ROS 2 distribution, so check the documentation for yours.
- Behavior may vary by distribution, RMW (middleware) implementation, and machine load.

```mermaid
sequenceDiagram
    participant L as launch_testing runner
    participant N as Node under test (separate process)
    participant T as Test node (in test process)
    L->>N: start process with parameters
    L->>T: ReadyToTest, begin active tests
    loop until a response arrives or the deadline passes
        T->>N: publish cmd_vel_raw at 3.0 m/s
        N-->>T: publish cmd_vel at 0.8 m/s
    end
    T->>T: assert clamped values
    L->>N: shutdown (SIGINT)
    L->>L: post-shutdown tests check exit codes
```

#### Isolating Middleware Traffic Between Tests

Concurrent test jobs on one machine or network can see each other's topics, producing phantom messages and flaky failures.

| Technique | Notes |
| --- | --- |
| Unique `ROS_DOMAIN_ID` per concurrent job or process | Domain IDs partition DDS traffic. Use IDs in the range recommended by your distribution's documentation |
| Restrict discovery to the local host | `ROS_LOCALHOST_ONLY=1` on older distributions. Newer ones introduce `ROS_AUTOMATIC_DISCOVERY_RANGE`. Variables vary by distribution |
| Isolated test macros | Recent `ament_cmake_ros` releases provide variants such as `ament_add_ros_isolated_gtest` that assign unique domain IDs. Availability varies by distribution |
| Unique topic namespaces per test | Cheap and portable, but only helps if the code under test honors namespaces |

#### Replaying Recorded Data

For perception or estimation pipelines, replaying a recorded dataset (for example with `ros2 bag play`, using `--clock` to publish simulated time) gives realistic, repeatable inputs. Assert on stable properties (output was produced, pose stays within a tolerance of a reference trajectory) rather than exact floating-point sequences, since results can vary with CPU architecture, library versions, and scheduling. Keep bag files small and version them with the tests (or in artifact storage) so the test inputs are traceable.

---

### Test Doubles in Integration Tests

| Dependency | Use Real? | Recommended Double |
| --- | --- | --- |
| Your own modules inside the boundary | Yes | None |
| Middleware (topics, services) | Yes, with domain isolation | None |
| Message and value types | Yes | None |
| Hardware devices | No, unless on a supervised bench | Fake with simple dynamics, verified by a contract test |
| Remote services (cloud, fleet manager) | Prefer a local server | Local test server or recorded-response server |
| Databases | Yes, ideally the same engine as production | Temporary file or container |
| Clock | Real clock for process-level tests, fake clock for in-process tests | Injected fake clock |
| Randomness | Seeded generator | Injected seed |
| Physics | Only in simulation tests | Simplified plant model |

**Contract tests keep fakes honest.** A fake that drifts from the real device silently invalidates every test that relies on it. Run one shared test suite against both the fake and the real implementation (the real one on a hardware runner on a schedule), and update the fake when the real device behaves in a way the fake does not.

---

### Fault Injection

Integration tests are where error handling is truly exercised. Script faults deliberately rather than waiting for them to occur.

| Fault | How to Inject | Behavior to Verify |
| --- | --- | --- |
| Sensor dropout or stuck value | Fake sensor that stops updating or repeats a value | Staleness detection; safe stop |
| NaN or out-of-range readings | Scripted fake values | Rejection; fail-safe behavior |
| Message loss, delay, reordering | Lossy or delaying wrapper around a transport | Retry, timeout, or graceful degradation |
| Peer process crash | Terminate a process mid-test | Detection, restart, or safe state |
| Slow dependency | Server with configurable latency (as in Example 4) | Timeout and backoff behavior |
| Malformed or damaged data | Corrupt a byte stream (as in Example 2) | Rejection, resynchronization, no crash |
| Resource exhaustion | Small queues, full disk on a temporary volume | Backpressure and error reporting |
| Duplicate requests | Re-send the same command | Idempotency of the handler |

---

### Environments and CI Organization

#### Pipeline Placement

```mermaid
flowchart LR
    C["Commit"] --> S["Static analysis"]
    S --> U["Unit tests"]
    U --> N["Narrow integration tests (in-process, fakes)"]
    N --> B["Broad integration tests (launch_testing, containers)"]
    B --> M["Simulation and HIL (scheduled or gated)"]
```

Cheap checks run first, so failures surface quickly and expensive environments are used only when earlier stages pass.

#### Example CI Sketch

```yaml
name: integration
on: [push, pull_request]

jobs:
  python-integration:
    runs-on: ubuntu-22.04
    services:
      postgres:
        image: postgres:16
        env:
          POSTGRES_PASSWORD: test
        ports: ["5432:5432"]
        options: >-
          --health-cmd "pg_isready -U postgres"
          --health-interval 5s
          --health-timeout 5s
          --health-retries 10
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install pytest
      - run: pytest tests/integration -q --junitxml=integration-results.xml
        env:
          TEST_DATABASE_URL: postgresql://postgres:test@localhost:5432/postgres
      - uses: actions/upload-artifact@v4
        if: failure()
        with:
          name: integration-diagnostics
          path: |
            integration-results.xml
            **/*.log

  ros-integration:
    runs-on: ubuntu-22.04
    container: ros:humble
    env:
      ROS_DOMAIN_ID: "42"
    steps:
      - uses: actions/checkout@v4
      - shell: bash
        run: |
          source /opt/ros/humble/setup.bash
          colcon build
          colcon test --event-handlers console_direct+
          colcon test-result --verbose
```

Adjust images, versions, runners, and environment variables to your project. Simulation and HIL stages usually run on dedicated or scheduled runners because of cost and hardware requirements.

#### Operational Practices

- **Mark and select** integration tests (`-m integration`, separate directories) so developers can run them locally on demand and CI can stage them.
- **Parallelize safely.** Parallel execution requires unique ports, domain IDs, temporary directories, and database names per worker.
- **Preserve diagnostics.** Upload logs, recorded messages, bag files, seeds, and junit reports on failure.
- **Quarantine flaky tests quickly**, track them in a backlog, and fix the root cause. Blanket automatic retries can hide real intermittent defects such as race conditions.
- **Keep environments reproducible** with pinned container images and dependency versions.

---

### Metrics and Governance

| Metric | Purpose | Caution |
| --- | --- | --- |
| Interface coverage (declared topics, services, APIs with at least one test) | Shows which boundaries are untested | A listed interface may be tested only on the happy path |
| Integration suite duration | Tracks feedback speed | Watch for creeping slowness; split suites if needed |
| Flake rate per test | Measures trust in the suite | Track individual tests, not only the suite average |
| Escaped defects by origin layer | Shows where tests are missing | Requires disciplined defect tagging |
| Failure localization time | How long a failing test takes to diagnose | Improves with better logging and narrower tests |
| Fault scenarios covered | Tracks error-path coverage | Prioritize safety-relevant faults |

---

### Anti-Patterns and Pitfalls

| Anti-Pattern | Symptom | Remedy |
| --- | --- | --- |
| **Fixed sleeps for synchronization** | Slow and still flaky | Poll for conditions with a deadline |
| **Over-mocking at integration level** | "Integration" test verifies mocks | Use real components inside the boundary |
| **Shared global state** | Tests pass alone, fail together | Per-test processes, ports, domains, directories |
| **Re-testing unit logic** | Integration suite duplicates unit assertions | Assert on interface-level behavior only |
| **Giant end-to-end scenarios disguised as integration tests** | Slow, vague failures | Split into narrower boundary tests |
| **Environment coupling** | Works only on one developer machine | Containerize and pin dependencies |
| **Ignoring failure paths** | Only happy paths covered | Add scripted fault injection |
| **Drifting fakes** | Tests pass with the fake, fail on hardware | Contract tests and periodic real-device runs |
| **Unseeded randomness** | Irreproducible failures | Seed generators and log the seed |
| **Missing diagnostics** | "It failed in CI" with no evidence | Capture logs, messages, and artifacts |
| **Real actuators in automated tests** | Safety incident risk | Fakes by default; hardware only on supervised benches |
| **Blanket retries** | Real intermittent bugs hidden | Quarantine and fix instead |

---

### Best Practices Checklist

- Identify integration points from the architecture (interfaces, topics, protocols, files, databases) and cover each one that carries risk.
- Choose an incremental, risk-based integration order and keep a runnable system at every step.
- Keep real code inside the test boundary and place doubles at the edges: hardware, remote services, clocks, and randomness.
- Prefer narrow integration tests for most boundaries and reserve broad tests for critical paths.
- Wait on observable conditions with deadlines, and never on fixed delays.
- Isolate tests from each other: unique ports, middleware domains, directories, and database files.
- Seed all randomness and log the seed on failure.
- Script faults (timeouts, corruption, dropouts, restarts) and verify safe behavior.
- Verify fakes with contract tests against the real implementation.
- Preserve logs and artifacts on failure so diagnosis does not require reruns.
- Run cheap suites first, stage expensive suites, and track flake rate per test.
- Treat any real-actuator test as a supervised, explicitly gated activity.

**Conclusion**

Integration testing verifies the seams of a system: the places where components meet and where assumptions about units, frames, timing, message formats, and error handling are most likely to be wrong. For robotics and automation, effective practice combines in-process closed-loop tests with fake plants, codec and protocol tests over in-memory transports, real persistence engines on temporary storage, local servers for network clients, and process-level middleware tests such as `launch_testing`. Determinism comes from fake clocks, seeded randomness, isolated middleware domains, and condition-based waiting, while contract tests keep fakes faithful to real hardware. Combined with a staged CI pipeline, preserved diagnostics, and systematic fault injection, integration tests find the boundary defects that unit tests cannot see, without the slowness and ambiguity of full-system testing.

**Related Topics**

- Test Pyramid and Testing Trophy
- Unit testing practices and test doubles (mocks, stubs, fakes, spies)
- Contract testing and consumer-driven contracts
- Hardware abstraction layers and dependency injection
- ROS 2 testing tools (`launch_testing`, `launch_testing_ros`, `colcon test`)
- Simulation-based testing and scenario generation
- Software-in-the-loop and hardware-in-the-loop testing
- Fault injection and chaos engineering for robot software
- Record-and-replay testing with bag files
- Flaky test detection, quarantine, and root-cause analysis
- Containerized test environments and ephemeral infrastructure
- End-to-end and system acceptance testing
- Middleware QoS configuration and compatibility testing
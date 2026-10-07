## Building Protocol Simulators and Test Harnesses


### Scope and Context

This reference covers how to build simulators (software stand-ins for devices, controllers, brokers, and plants) and test harnesses (the automation that drives a system under test, injects faults, and judges the outcome) for industrial protocols. Examples cover Modbus (TCP and RTU), OPC UA, CANopen, MQTT/Sparkplug B, and C/C++ firmware-style components.

**Key Points**

- A simulator is only as useful as its **fidelity to the behaviours that matter**: framing, timing, error semantics, and device quirks. Matching the happy path alone gives false confidence.
- Separate **pure protocol logic** (codecs, state machines) from **I/O and clocks** (the "sans-I/O" pattern). This makes logic unit-testable, fuzzable, and reusable across Python, C, and C++.
- Make everything **deterministic**: seeded randomness, injectable clocks, explicit fault schedules. A failing run must be reproducible from its seed and its captured traffic.
- Fault injection (delay, loss, truncation, fragmentation, corruption, partition, reboot) finds more production defects than conformance testing alone.
- Validate simulators against real devices using recorded traces. An unvalidated simulator drifts and encodes its author's assumptions.

---

### Purposes and Fidelity Levels

| Purpose | What the simulator must provide |
| --- | --- |
| Development without hardware | Correct framing and a plausible data model |
| Unit and integration testing in CI | Deterministic behaviour, fast startup, ephemeral ports |
| Fault and robustness testing | Controllable faults at the byte, message, session, and network layers |
| Conformance and interoperability | Strict spec behaviour, plus a reference implementation to cross-check |
| Load and soak testing | Realistic latency distributions, connection limits, scale |
| Security testing | Malformed and hostile input generation, access-control behaviour |
| Training, commissioning rehearsal, virtual commissioning | Process dynamics, alarms, operator-visible behaviour |

| Fidelity level | Description | Typical tooling | Cost |
| --- | --- | --- | --- |
| **Stub / mock** | Canned bytes or return values at an API boundary | Test doubles, scripted transports | Lowest |
| **Protocol simulator** | Speaks the wire protocol over real sockets or buses, with a static or scripted data model | pymodbus, asyncua, open62541 servers, `vcan`, python-can virtual bus | Low |
| **Behavioural device simulator** | Adds device quirks, timing distributions, state (modes, faults, reboot) | Custom simulators with device profiles | Medium |
| **Process-coupled simulator** | Device registers driven by a plant model (software-in-the-loop) | Simulator plus plant model code, soft-PLC runtimes such as OpenPLC | Medium to high |
| **Emulator / hardware-in-the-loop** | Runs real firmware on a simulated MCU, or real hardware on a test rig | Renode, QEMU, Zephyr `native_sim`, labgrid-managed boards | Highest |

Choose the lowest level that exposes the defects you care about. Escalate when a real-device incident shows a gap.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 340" width="780" height="340" role="img" aria-labelledby="th">
<title id="th">Test Harness Topology (svg_diagram)</title>
<rect width="780" height="340" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Test Harness Topology (svg_diagram)</text>
<rect x="20" y="50" width="170" height="80" rx="8" fill="#f4e8ff" stroke="#636" />
<text x="105" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Test Driver</text>
<text x="105" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">scenarios, seeds, clock</text>
<rect x="20" y="210" width="170" height="80" rx="8" fill="#fff4e0" stroke="#963" />
<text x="105" y="242" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Oracle</text>
<text x="105" y="260" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">invariants, assertions</text>
<rect x="250" y="110" width="140" height="100" rx="8" fill="#e9f8ec" stroke="#363" />
<text x="320" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">System Under</text>
<text x="320" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Test (SUT)</text>
<rect x="450" y="110" width="120" height="100" rx="8" fill="#ffe8e8" stroke="#933" />
<text x="510" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Fault Injector</text>
<text x="510" y="170" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">delay, loss, cut</text>
<rect x="630" y="50" width="130" height="240" rx="8" fill="#e8f1ff" stroke="#336" />
<text x="695" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Simulator</text>
<rect x="642" y="92" width="106" height="50" rx="5" fill="#ffffff" stroke="#336" />
<text x="695" y="122" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Protocol engine</text>
<rect x="642" y="152" width="106" height="50" rx="5" fill="#ffffff" stroke="#336" />
<text x="695" y="182" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Device model</text>
<rect x="642" y="212" width="106" height="50" rx="5" fill="#ffffff" stroke="#336" />
<text x="695" y="242" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222">Plant model</text>
<rect x="250" y="260" width="320" height="40" rx="6" fill="#f0f0f0" stroke="#666" />
<text x="410" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Recorder: pcap, logs, metrics, seed</text>
<line x1="190" y1="90" x2="248" y2="145" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="390" y1="150" x2="448" y2="150" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="570" y1="150" x2="628" y2="150" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="628" y1="175" x2="572" y2="175" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="448" y1="175" x2="392" y2="175" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="290" y1="260" x2="190" y2="245" stroke="#444" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="105" y1="130" x2="105" y2="208" stroke="#444" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#ah)" />
<text x="130" y="175" font-family="sans-serif" font-size="10" fill="#666">expectations</text>
</svg>

```mermaid
flowchart LR
    A["Scenario definition"] --> B["Start simulators with seeded faults"]
    B --> C["Start SUT"]
    C --> D["Apply stimulus and faults"]
    D --> E["Observe outputs and traces"]
    E --> F{"Oracle checks pass"}
    F -->|"Yes"| G["Teardown and archive artifacts"]
    F -->|"No"| H["Archive pcap, logs, seed"]
    H --> G
```

| Component | Responsibility |
| --- | --- |
| **Test driver** | Orchestrates the lifecycle, owns the seed and clock, applies stimulus |
| **SUT** | The client, gateway, firmware, or host application being verified |
| **Fault injector** | Alters traffic or timing between the SUT and the simulator |
| **Simulator** | Protocol engine, device model (registers, nodes, objects), optional plant model |
| **Oracle** | Checks protocol invariants and expected outcomes. It is independent of the SUT's own logic |
| **Recorder** | Captures packets, logs, metrics, and the seed, so every failure is reproducible |

---

### Design Principles

1. **Sans-I/O core.** Implement codecs and state machines as pure functions that take bytes (and a time value) and return bytes and events. Wrap them in thin socket, serial, or bus adapters. The same core then serves unit tests, simulators, fuzz targets, and production code.
2. **Determinism.** Seed every random source. Inject a clock instead of calling the system clock inside logic. Log the seed at test start.
3. **Data-driven device profiles.** Register maps, object dictionaries, timing, and quirks live in data files, not code, so a new device does not need a new simulator.
4. **Strict by default, lenient on request.** A simulator that accepts malformed input hides client bugs. Make strictness the default and keep a switch to emulate a sloppy real device.
5. **Model quirks explicitly.** Real devices deviate from the specification: they ignore the unit ID, cap reads below the protocol maximum, use unusual word order, or answer slowly after idle. Record these in the profile and test against them.
6. **Observability.** Log every request and response with timestamps. Expose counters (requests, errors, connections) the oracle can assert on.
7. **Isolation.** Use ephemeral ports (port 0), unique bus channel names, and network namespaces so tests run in parallel without collisions.
8. **Wait on conditions, not on sleeps.** Poll for a predicate with a timeout instead of sleeping a fixed time:

```python
import asyncio, time

async def wait_until(predicate, timeout=2.0, interval=0.01):
    end = time.monotonic() + timeout
    while time.monotonic() < end:
        if predicate():
            return
        await asyncio.sleep(interval)
    raise AssertionError("condition not met within timeout")
```

#### Device Quirk Profile (illustrative schema)

This is a project-defined schema, not a standard.

```yaml
device: acme-vfd-200
transport: { type: tcp, max_connections: 3, idle_timeout_s: 60 }
timing:   { response_ms: { p50: 12, p99: 90 }, reboot_s: 8 }
quirks:
  word_order: CDAB            # 32-bit values: low word first
  unit_id: ignored            # answers any unit ID
  max_read_regs: 100          # below the protocol maximum of 125
  gap_read_exception: 2       # illegal data address when a read spans unmapped registers
registers:
  - { name: speed_rpm,   addr: 0,  type: u16, access: ro }
  - { name: setpoint,    addr: 10, type: f32, access: rw }
```

**Latency model.** Real response times are right-skewed, so a log-normal distribution is a better default than a constant delay. Given a median $p_{50}$ and a 99th percentile $p_{99}$, the parameters are:

$$\mu = \ln p_{50}, \qquad \sigma = \frac{\ln p_{99} - \ln p_{50}}{z_{0.99}}, \quad z_{0.99} \approx 2.3263$$

For $p_{50} = 12\,\text{ms}$ and $p_{99} = 90\,\text{ms}$, $\mu \approx 2.485$ and $\sigma \approx 0.866$.

```python
import math, random

def lognormal_params(p50_s: float, p99_s: float):
    mu = math.log(p50_s)
    return mu, (math.log(p99_s) - mu) / 2.3263

rng = random.Random(42)
mu, sigma = lognormal_params(0.012, 0.090)
delay_s = rng.lognormvariate(mu, sigma)      # sample one response delay
```

---

### Fault Injection Catalog

| Layer | Fault | Behaviour it exposes in the SUT |
| --- | --- | --- |
| Byte | Truncated frame, fragmentation (one byte at a time), coalesced frames | Partial-read handling, framing and reassembly bugs |
| Byte | Corrupted bytes, bad CRC or checksum | Validation and error counters |
| Message | Wrong transaction ID, wrong function code, wrong length field | Response matching and bounds checks |
| Message | Protocol exception responses | Error mapping and retry policy |
| Message | Duplicate or out-of-order responses | State machine robustness |
| Timing | Fixed or random delay, slow-first-response, response after timeout | Timeout budgeting, late-response handling |
| Session | Connection reset, half-open connection, idle close, connection limit reached | Reconnect logic, resource cleanup |
| Network | Packet loss, reordering, duplication, bandwidth cap, partition | TCP-level behaviour, keep-alive, backoff |
| Device | Reboot (unreachable for N seconds, then state reset), mode change, stale values | Quality handling, rebirth or re-subscription |
| Data | Out-of-range values, NaN, sensor failure status | Validation, alarm paths |

#### Kernel-Level Network Faults (Linux `tc netem`)

```bash
# Delay with jitter, loss, duplication, corruption on the loopback device
sudo tc qdisc add dev lo root netem delay 100ms 20ms distribution normal loss 1% duplicate 0.5% corrupt 0.1%

# Reordering (requires a delay)
sudo tc qdisc change dev lo root netem delay 10ms reorder 25% 50%

# Bandwidth cap
sudo tc qdisc change dev lo root netem rate 256kbit

# Remove
sudo tc qdisc del dev lo root
```

Applying `netem` to `lo` affects all loopback traffic on the host. Prefer a dedicated **network namespace** with a `veth` pair so faults stay scoped to the test (`ip netns add`, `ip link add ... type veth peer ...`).

#### Application-Level Proxies

Toxiproxy provides a TCP proxy with runtime-configurable "toxics" (`latency`, `bandwidth`, `slicer`, `timeout`, `limit_data`, `reset_peer`, `slow_close`):

```bash
toxiproxy-cli create --listen 127.0.0.1:5020 --upstream 127.0.0.1:502 modbus
toxiproxy-cli toxic add -t latency -a latency=500 modbus
toxiproxy-cli toxic add -t slicer -a average_size=1 modbus
```

#### A Protocol-Agnostic Chaos Proxy (Python)

Useful when you need seeded, in-process control that a test can toggle mid-run.

```python
import asyncio
import random


class ChaosProxy:
    """TCP proxy with runtime-switchable faults. Latency applies per direction."""

    def __init__(self, upstream, latency_s=0.0, jitter_s=0.0, corrupt_prob=0.0, chunk=0, seed=1):
        self.upstream = upstream            # (host, port)
        self.latency_s, self.jitter_s = latency_s, jitter_s
        self.corrupt_prob, self.chunk = corrupt_prob, chunk
        self.blackhole = False              # swallow all traffic (network partition)
        self.rng = random.Random(seed)
        self._server = None
        self._writers = set()

    async def start(self, host="127.0.0.1", port=0) -> int:
        self._server = await asyncio.start_server(self._on_client, host, port)
        return self._server.sockets[0].getsockname()[1]

    async def stop(self):
        self._server.close()
        for w in list(self._writers):       # close active connections first so wait_closed() cannot block
            w.close()
        await self._server.wait_closed()

    async def _on_client(self, cr, cw):
        try:
            ur, uw = await asyncio.open_connection(*self.upstream)
        except OSError:
            cw.close()
            return
        self._writers |= {cw, uw}
        await asyncio.gather(self._pipe(cr, uw), self._pipe(ur, cw), return_exceptions=True)
        for w in (cw, uw):
            w.close()
            self._writers.discard(w)

    async def _pipe(self, reader, writer):
        try:
            while data := await reader.read(4096):
                if self.blackhole:
                    continue
                if self.latency_s or self.jitter_s:
                    await asyncio.sleep(self.latency_s + self.rng.uniform(0, self.jitter_s))
                if self.corrupt_prob:
                    data = bytes(b ^ 0xFF if self.rng.random() < self.corrupt_prob else b for b in data)
                step = self.chunk or len(data)
                for i in range(0, len(data), step):
                    writer.write(data[i:i + step])
                    await writer.drain()
                    if self.chunk:
                        await asyncio.sleep(0.001)
        except ConnectionError:
            pass
        finally:
            writer.close()
```

Sequence of a partition test using the proxy:

```mermaid
sequenceDiagram
    participant T as Test Driver
    participant S as SUT Driver
    participant P as Fault Proxy
    participant D as Device Simulator
    T->>D: start with seed
    T->>S: start polling
    S->>P: read request
    P->>D: forward
    D-->>S: response
    T->>P: enable blackhole
    S->>P: read request
    Note over S: timeout, mark quality BAD
    T->>P: disable blackhole
    S->>P: reconnect with backoff
    S->>D: read request
    D-->>S: response
    Note over S: quality returns to GOOD
```

---

### Modbus TCP: A Complete Simulator and Harness (Python)

The design splits into a **sans-I/O core**, an **asyncio simulator with fault hooks**, a **SUT client**, and a **pytest harness**.

#### Core: Codec and Device Model (`modbus_core.py`)

```python
"""Sans-I/O Modbus TCP core: pure functions and a device model. No sockets, no clocks."""
from __future__ import annotations

import struct
from dataclasses import dataclass


class ProtocolError(Exception):
    """The only exception decoders may raise on malformed input."""


class ModbusException(Exception):
    def __init__(self, code: int):
        super().__init__(f"Modbus exception 0x{code:02X}")
        self.code = code


@dataclass(frozen=True)
class Mbap:
    tid: int
    length: int      # unit ID byte + PDU
    unit: int


def parse_mbap(buf: bytes) -> Mbap:
    if len(buf) < 7:
        raise ProtocolError("short header")
    tid, pid, length, unit = struct.unpack(">HHHB", buf[:7])
    if pid != 0:
        raise ProtocolError("protocol id must be 0")
    if not 2 <= length <= 254:
        raise ProtocolError("length out of range")
    return Mbap(tid, length, unit)


def build_adu(tid: int, unit: int, pdu: bytes) -> bytes:
    if not 1 <= len(pdu) <= 253:
        raise ValueError("PDU must be 1..253 bytes")
    return struct.pack(">HHHB", tid & 0xFFFF, 0, len(pdu) + 1, unit) + pdu


def exc_pdu(fc: int, code: int) -> bytes:
    return bytes([fc | 0x80, code])


class RegisterBank:
    """Holding and input registers with optional read-only ranges. handle() is total: it never raises."""

    def __init__(self, size: int = 1000, readonly: tuple[tuple[int, int], ...] = ()):
        self.holding = [0] * size
        self.inputs = [0] * size
        self.readonly = readonly                       # (start, end_exclusive) ranges

    def _is_ro(self, addr: int, qty: int) -> bool:
        return any(addr < hi and addr + qty > lo for lo, hi in self.readonly)

    def handle(self, pdu: bytes) -> bytes:
        fc = pdu[0]
        if fc in (0x03, 0x04):
            if len(pdu) != 5:
                return exc_pdu(fc, 3)
            addr, qty = struct.unpack(">HH", pdu[1:])
            if not 1 <= qty <= 125:
                return exc_pdu(fc, 3)
            bank = self.holding if fc == 0x03 else self.inputs
            if addr + qty > len(bank):
                return exc_pdu(fc, 2)
            return bytes([fc, 2 * qty]) + struct.pack(f">{qty}H", *bank[addr:addr + qty])
        if fc == 0x06:
            if len(pdu) != 5:
                return exc_pdu(fc, 3)
            addr, val = struct.unpack(">HH", pdu[1:])
            if addr >= len(self.holding) or self._is_ro(addr, 1):
                return exc_pdu(fc, 2)
            self.holding[addr] = val
            return pdu                                  # normal response echoes the request
        if fc == 0x10:
            if len(pdu) < 6:
                return exc_pdu(fc, 3)
            addr, qty, bc = struct.unpack(">HHB", pdu[1:6])
            if not 1 <= qty <= 123 or bc != 2 * qty or len(pdu) != 6 + bc:
                return exc_pdu(fc, 3)
            if addr + qty > len(self.holding) or self._is_ro(addr, qty):
                return exc_pdu(fc, 2)
            self.holding[addr:addr + qty] = struct.unpack(f">{qty}H", pdu[6:])
            return struct.pack(">BHH", fc, addr, qty)
        return exc_pdu(fc, 1)                           # illegal function
```

#### Simulator with Fault Hooks (`modbus_sim.py`)

```python
import asyncio
import random
import struct
from dataclasses import dataclass

from modbus_core import ProtocolError, RegisterBank, build_adu, exc_pdu, parse_mbap


@dataclass
class Faults:
    delay_s: float = 0.0
    drop_prob: float = 0.0              # close the connection instead of replying
    ignore_prob: float = 0.0            # swallow the request, keep the connection open
    exception_code: int | None = None   # force an exception response
    wrong_tid: bool = False
    truncate: bool = False              # send only half of the response
    fragment: int = 0                   # >0: send in chunks of this many bytes
    bad_length: bool = False            # corrupt the MBAP length field
    seed: int = 1234

    def __post_init__(self):
        self.rng = random.Random(self.seed)


class ModbusSim:
    def __init__(self, bank: RegisterBank | None = None, faults: Faults | None = None):
        self.bank = bank or RegisterBank()
        self.faults = faults or Faults()
        self.requests: list[tuple[int, bytes]] = []     # (unit, pdu) log for assertions
        self._server = None
        self._writers = set()

    async def start(self, host="127.0.0.1", port=0) -> int:
        self._server = await asyncio.start_server(self._serve, host, port)
        return self._server.sockets[0].getsockname()[1]

    async def stop(self):
        self._server.close()
        for w in list(self._writers):
            w.close()
        await self._server.wait_closed()

    async def _serve(self, reader, writer):
        self._writers.add(writer)
        f = self.faults
        try:
            while True:
                mbap = parse_mbap(await reader.readexactly(7))
                pdu = await reader.readexactly(mbap.length - 1)
                self.requests.append((mbap.unit, pdu))
                if f.delay_s:
                    await asyncio.sleep(f.delay_s)
                if f.rng.random() < f.drop_prob:
                    return
                if f.rng.random() < f.ignore_prob:
                    continue
                resp = exc_pdu(pdu[0], f.exception_code) if f.exception_code else self.bank.handle(pdu)
                adu = build_adu(mbap.tid + 1 if f.wrong_tid else mbap.tid, mbap.unit, resp)
                if f.bad_length:
                    adu = adu[:4] + struct.pack(">H", 0xFFFF) + adu[6:]
                if f.truncate:
                    adu = adu[: len(adu) // 2]
                await self._send(writer, adu, f.fragment)
        except (asyncio.IncompleteReadError, ConnectionError, ProtocolError):
            pass
        finally:
            self._writers.discard(writer)
            writer.close()

    @staticmethod
    async def _send(writer, data: bytes, fragment: int):
        if fragment <= 0:
            writer.write(data)
            await writer.drain()
            return
        for i in range(0, len(data), fragment):
            writer.write(data[i:i + fragment])
            await writer.drain()
            await asyncio.sleep(0.001)
```

#### SUT: A Strict Client (`modbus_client.py`)

```python
import asyncio
import struct

from modbus_core import ModbusException, ProtocolError, build_adu, parse_mbap


class ModbusClient:
    def __init__(self, host: str, port: int, timeout: float = 0.5):
        self.host, self.port, self.timeout = host, port, timeout
        self._tid = 0
        self._r = self._w = None

    async def connect(self):
        self._r, self._w = await asyncio.wait_for(
            asyncio.open_connection(self.host, self.port), self.timeout)

    async def close(self):
        if self._w:
            self._w.close()
            try:
                await self._w.wait_closed()
            except Exception:
                pass

    async def _exchange(self, unit: int, pdu: bytes) -> bytes:
        self._tid = (self._tid + 1) & 0xFFFF
        self._w.write(build_adu(self._tid, unit, pdu))
        await self._w.drain()
        mbap = parse_mbap(await asyncio.wait_for(self._r.readexactly(7), self.timeout))
        if mbap.tid != self._tid:
            raise ProtocolError("transaction id mismatch")
        body = await asyncio.wait_for(self._r.readexactly(mbap.length - 1), self.timeout)
        if body[0] == pdu[0] | 0x80:
            raise ModbusException(body[1] if len(body) > 1 else 0)
        if body[0] != pdu[0]:
            raise ProtocolError("function code mismatch")
        return body

    async def read_holding(self, unit: int, addr: int, qty: int) -> list[int]:
        body = await self._exchange(unit, struct.pack(">BHH", 0x03, addr, qty))
        if len(body) != 2 + 2 * qty or body[1] != 2 * qty:
            raise ProtocolError("bad byte count")
        return list(struct.unpack(f">{qty}H", body[2:]))
```

After any `ProtocolError` or timeout the connection state is unknown (a late reply could still arrive for the old transaction), so a robust SUT closes and reconnects rather than reusing the socket.

#### Harness: pytest Fixtures and Fault Tests (`test_modbus_client.py`)

`pytest.ini`:

```ini
[pytest]
asyncio_mode = auto
```

```python
import asyncio

import pytest
import pytest_asyncio

from modbus_client import ModbusClient
from modbus_core import ModbusException, ProtocolError, RegisterBank
from modbus_sim import Faults, ModbusSim


@pytest_asyncio.fixture
async def rig():
    bank = RegisterBank(size=200, readonly=((100, 110),))
    bank.holding[0:3] = [10, 20, 30]
    sim = ModbusSim(bank, Faults())
    port = await sim.start()                         # ephemeral port, safe for parallel runs
    client = ModbusClient("127.0.0.1", port, timeout=0.3)
    await client.connect()
    yield sim, client
    await client.close()
    await sim.stop()


async def test_read_ok(rig):
    sim, client = rig
    assert await client.read_holding(1, 0, 3) == [10, 20, 30]
    assert sim.requests == [(1, bytes.fromhex("03 0000 0003"))]


async def test_illegal_address(rig):
    _, client = rig
    with pytest.raises(ModbusException) as e:
        await client.read_holding(1, 199, 5)
    assert e.value.code == 2


@pytest.mark.parametrize("code", [1, 2, 3, 4, 6, 10, 11])
async def test_forced_exceptions(rig, code):
    sim, client = rig
    sim.faults.exception_code = code
    with pytest.raises(ModbusException) as e:
        await client.read_holding(1, 0, 1)
    assert e.value.code == code


async def test_wrong_tid(rig):
    sim, client = rig
    sim.faults.wrong_tid = True
    with pytest.raises(ProtocolError):
        await client.read_holding(1, 0, 1)


async def test_slow_device_times_out(rig):
    sim, client = rig
    sim.faults.delay_s = 1.0                         # exceeds the 0.3 s client timeout
    with pytest.raises(asyncio.TimeoutError):
        await client.read_holding(1, 0, 1)


async def test_fragmented_response_is_reassembled(rig):
    sim, client = rig
    sim.faults.fragment = 1                          # one byte per TCP write
    assert await client.read_holding(1, 0, 3) == [10, 20, 30]


async def test_truncated_response_times_out(rig):
    sim, client = rig
    sim.faults.truncate = True
    with pytest.raises(asyncio.TimeoutError):
        await client.read_holding(1, 0, 3)


async def test_dropped_connection(rig):
    sim, client = rig
    sim.faults.drop_prob = 1.0
    with pytest.raises(asyncio.IncompleteReadError):
        await client.read_holding(1, 0, 1)


async def test_ignored_request_times_out(rig):
    sim, client = rig
    sim.faults.ignore_prob = 1.0
    with pytest.raises(asyncio.TimeoutError):
        await client.read_holding(1, 0, 1)


async def test_bad_length_rejected(rig):
    sim, client = rig
    sim.faults.bad_length = True
    with pytest.raises(ProtocolError):
        await client.read_holding(1, 0, 1)
```

**Output** (illustrative)



```
$ pytest -q test_modbus_client.py
................                                                         [100%]
16 passed in 2.4s
```

#### Property-Based Tests (Hypothesis) (`test_core_properties.py`)

Property tests assert invariants over generated inputs and find edge cases that hand-written examples miss.

```python
import struct

from hypothesis import given, strategies as st

from modbus_core import ProtocolError, RegisterBank, build_adu, parse_mbap


@given(st.binary(max_size=300))
def test_parse_mbap_only_raises_protocol_error(data):
    try:
        parse_mbap(data)
    except ProtocolError:
        pass                                          # any other exception type fails the test


@given(tid=st.integers(0, 65535), unit=st.integers(0, 255), pdu=st.binary(min_size=1, max_size=253))
def test_adu_roundtrip(tid, unit, pdu):
    adu = build_adu(tid, unit, pdu)
    m = parse_mbap(adu)
    assert (m.tid, m.unit, m.length) == (tid, unit, len(pdu) + 1)
    assert adu[7:] == pdu


@given(st.binary(min_size=1, max_size=253))
def test_bank_handle_is_total(pdu):
    resp = RegisterBank(size=64).handle(pdu)
    assert 1 <= len(resp) <= 253
    assert resp[0] in (pdu[0], pdu[0] | 0x80)


@given(addr=st.integers(0, 60), vals=st.lists(st.integers(0, 65535), min_size=1, max_size=4))
def test_write_then_read_roundtrip(addr, vals):
    bank = RegisterBank(size=64)
    qty = len(vals)
    w = bank.handle(struct.pack(">BHHB", 0x10, addr, qty, 2 * qty) + struct.pack(f">{qty}H", *vals))
    assert w == struct.pack(">BHH", 0x10, addr, qty)
    r = bank.handle(struct.pack(">BHH", 0x03, addr, qty))
    assert list(struct.unpack(f">{qty}H", r[2:])) == vals
```

---

### Process-Coupled Simulation (Plant Models)

To test control logic, alarms, and operator displays, drive the simulated registers from a plant model. A **PLC scan cycle** reads inputs, executes logic, and writes outputs, so the simulator mirrors it: read actuator registers, step the plant, write sensor registers.

A first-order thermal process:

$$\tau \frac{dT}{dt} = T_{amb} + K\,u - T$$

where $u$ is the heater duty (0 to 100), $K$ the gain in degrees per duty percent, and $\tau$ the time constant. The steady state is $T_{ss} = T_{amb} + K u$ and the continuous step response is:

$$T(t) = T_{ss} + (T_0 - T_{ss})\,e^{-t/\tau}$$

A forward-Euler discretization with step $\Delta t$ gives:

$$T_{k+1} = T_k + \frac{\Delta t}{\tau}\left(T_{amb} + K u_k - T_k\right)$$

The discrete update is stable only for $\Delta t < 2\tau$ and accurate for $\Delta t \ll \tau$. Choose $\Delta t \le \tau/100$ for faithful dynamics.

```python
import math


class TankHeater:
    """First-order thermal lag. step() is pure state advance: no clock, no I/O."""

    def __init__(self, tau=30.0, ambient=20.0, gain=0.8, temp=None):
        self.tau, self.ambient, self.gain = tau, ambient, gain
        self.temp = ambient if temp is None else temp

    def step(self, duty: float, dt: float) -> float:
        duty = min(100.0, max(0.0, duty))
        target = self.ambient + self.gain * duty
        self.temp += (dt / self.tau) * (target - self.temp)
        return self.temp


HEATER_DUTY, TEMP_X10 = 0, 1        # holding register 0 = duty, input register 1 = temperature in tenths of a degree


def scan_once(bank, plant: TankHeater, dt: float):
    t = plant.step(bank.holding[HEATER_DUTY], dt)
    bank.inputs[TEMP_X10] = int(round(t * 10)) & 0xFFFF      # two's complement for negative temperatures


def test_step_response_matches_analytic_solution():
    from modbus_core import RegisterBank
    import pytest
    bank, plant = RegisterBank(size=8), TankHeater()
    bank.holding[HEATER_DUTY] = 50                             # T_ss = 20 + 0.8 * 50 = 60
    for _ in range(1500):                                      # 150 s at dt = 0.1 s = 5 tau
        scan_once(bank, plant, 0.1)
    assert plant.temp == pytest.approx(60 - 40 * math.exp(-5), abs=0.1)
```

**Key Points**

- Keep `step()` free of clocks so tests run thousands of simulated seconds instantly (virtual time). For interactive use, a separate coroutine calls `scan_once` every $\Delta t$ of real time.
- Add sensor noise, quantization, and dead time to the plant when testing filters and controllers.
- Inject sensor faults (stuck value, drift, out-of-range, bad-quality status) at the device-model layer, independent of transport faults.

---

### Serial (Modbus RTU) Simulation

Without hardware, create a pseudo-terminal pair and attach the SUT to one end and the simulator to the other:

```bash
socat -d -d pty,raw,echo=0,link=/tmp/ttyA pty,raw,echo=0,link=/tmp/ttyB
```

A pty does not reproduce baud-rate timing, so timing faults (inter-character gaps, slow replies) must be simulated explicitly. For reference, with 11 bits per character (start, 8 data, parity, stop):

$$T_{char} = \frac{11}{\text{baud}}, \qquad T_{3.5} = 3.5\,T_{char}$$

| Baud | $T_{char}$ | $T_{3.5}$ |
| --- | --- | --- |
| 9600 | 1.146 ms | 4.01 ms |
| 19200 | 0.573 ms | 2.01 ms |
| above 19200 | n/a | fixed at 1.75 ms by the specification |

Operating-system scheduling cannot reliably resolve sub-millisecond gaps, so simulators typically use a more generous idle timeout (for example 10 to 20 ms) to delimit frames.

```python
import struct


def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc


def rtu_frame(unit: int, pdu: bytes) -> bytes:
    body = bytes([unit]) + pdu
    return body + struct.pack("<H", crc16_modbus(body))      # CRC is transmitted low byte first


assert rtu_frame(1, bytes.fromhex("03 00 00 00 0A")).hex(" ") == "01 03 00 00 00 0a c5 cd"
```

```python
import serial                                                 # pyserial
from modbus_core import RegisterBank


def rtu_slave(port: str, bank: RegisterBank, unit: int = 1, baud: int = 19200, idle_s: float = 0.02):
    ser = serial.Serial(port, baud, bytesize=8, parity="E", stopbits=1,
                        timeout=None, inter_byte_timeout=idle_s)
    while True:
        frame = ser.read(256)       # [Unverified] blocks for the first byte, then returns after idle_s of silence; verify on the target OS and driver
        if len(frame) < 4 or frame[0] != unit:
            continue                                          # not for us
        if crc16_modbus(frame[:-2]) != struct.unpack("<H", frame[-2:])[0]:
            continue                                          # real slaves stay silent on a bad CRC
        ser.write(rtu_frame(unit, bank.handle(frame[1:-2])))
```

RTU-specific faults to inject: bad CRC, a response arriving during the master's turnaround, a gap longer than $1.5\,T_{char}$ inside a frame, two slaves answering the same address (bus contention), and a slave that does not reply (the master must time out and either retry or move on).

---

### OPC UA: Simulator and Harness (Python, asyncua)

An OPC UA server provides a realistic address space (nodes, data types, status codes, subscriptions). The fixture below starts a server on a free port per test.

```python
import asyncio
import socket

import pytest_asyncio
from asyncua import Client, Server


def free_port() -> int:
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


@pytest_asyncio.fixture
async def opcua_sim():
    url = f"opc.tcp://127.0.0.1:{free_port()}/sim/"
    server = Server()
    await server.init()
    server.set_endpoint(url)
    idx = await server.register_namespace("urn:example:sim")
    plant = await server.nodes.objects.add_object(idx, "Plant")
    temp = await plant.add_variable(idx, "Temperature", 20.0)
    sp = await plant.add_variable(idx, "SetPoint", 25.0)
    await sp.set_writable()
    async with server:
        yield url, temp, sp


async def test_read_and_write(opcua_sim):
    url, temp, sp = opcua_sim
    async with Client(url=url, timeout=5) as client:
        node = client.get_node(sp.nodeid)
        assert await node.read_value() == 25.0
        await node.write_value(30.0)
        assert await sp.read_value() == 30.0


class Collector:
    def __init__(self):
        self.q: asyncio.Queue = asyncio.Queue()

    def datachange_notification(self, node, val, data):
        self.q.put_nowait(val)


async def test_subscription_delivers_changes(opcua_sim):
    url, temp, _ = opcua_sim
    col = Collector()
    async with Client(url=url, timeout=5) as client:
        sub = await client.create_subscription(100, col)         # 100 ms publishing interval
        await sub.subscribe_data_change(client.get_node(temp.nodeid))
        await asyncio.wait_for(col.q.get(), 2)                   # initial value notification
        await temp.write_value(21.5)
        assert await asyncio.wait_for(col.q.get(), 2) == 21.5
```

Fault and negative scenarios for an OPC UA client under test:

| Scenario | How to produce it |
| --- | --- |
| Bad-quality value | Write a `DataValue` with a Bad status code to the node. The construction details (for example the `StatusCode_` field name) vary by asyncua version [Unverified] |
| Server restart mid-subscription | Stop and start the `Server` object. Verify the client re-creates the session, subscription, and monitored items |
| Certificate rejection | Configure the server with a security policy and an untrusted client certificate. Verify the client reports a clear error and does not fall back to `None` security silently |
| Slow publishing | Place a latency proxy in front of the endpoint, and check keep-alive and lifetime handling |
| Large address space | Generate thousands of nodes, and measure browse time and memory |
| Deprecated security policy | Offer only a deprecated policy, and verify the client refuses it by default |

For C or C++ SUTs, open62541 can run a server in the same test process or as a subprocess. Compliance-grade verification uses the OPC Foundation Compliance Test Tool (CTT).

---

### CANopen Device Simulator on a Virtual Bus (Python)

python-can's `virtual` interface needs no root privileges and no kernel module, so it suits CI. Instances on the same channel name in one process share a bus. (The keyword is `interface=` in current python-can releases and `bustype=` in older ones [Unverified for your version].)

```python
import struct
import threading

import can


class CanopenSim:
    """Minimal CANopen node: heartbeat producer plus expedited SDO upload server."""

    OD = {(0x1000, 0): 0x00020192, (0x1018, 1): 0x000000FA}     # (index, sub) -> u32 value

    def __init__(self, channel: str, node_id: int = 1, hb_period: float = 0.5):
        self.node_id, self.hb_period = node_id, hb_period
        self.bus = can.Bus(interface="virtual", channel=channel)
        self._stop = threading.Event()
        self._threads = [threading.Thread(target=self._rx, daemon=True),
                         threading.Thread(target=self._hb, daemon=True)]

    def start(self):
        for t in self._threads:
            t.start()
        return self

    def stop(self):
        self._stop.set()
        for t in self._threads:
            t.join(timeout=1)
        self.bus.shutdown()

    def _hb(self):                                              # heartbeat on 0x700 + node ID, state 0x05 = operational
        while not self._stop.wait(self.hb_period):
            self.bus.send(can.Message(arbitration_id=0x700 + self.node_id,
                                      is_extended_id=False, data=[0x05]))

    def _rx(self):                                              # SDO request on 0x600 + node ID, response on 0x580 + node ID
        while not self._stop.is_set():
            msg = self.bus.recv(timeout=0.05)
            if msg is None or msg.arbitration_id != 0x600 + self.node_id or len(msg.data) != 8:
                continue
            if msg.data[0] != 0x40:                             # only "initiate upload" is implemented
                continue
            idx, sub = struct.unpack("<HB", bytes(msg.data[1:4]))
            if (idx, sub) in self.OD:
                data = bytes([0x43]) + bytes(msg.data[1:4]) + struct.pack("<I", self.OD[(idx, sub)])
            else:                                               # SDO abort: object does not exist (0x06020000)
                data = bytes([0x80]) + bytes(msg.data[1:4]) + struct.pack("<I", 0x06020000)
            self.bus.send(can.Message(arbitration_id=0x580 + self.node_id,
                                      is_extended_id=False, data=data))
```

```python
import struct
import time

import can
import pytest


def recv_id(bus, arb_id, timeout):
    """Receive until a frame with the given ID arrives (heartbeats and other traffic are skipped)."""
    end = time.monotonic() + timeout
    while (rem := end - time.monotonic()) > 0:
        m = bus.recv(timeout=rem)
        if m is not None and m.arbitration_id == arb_id:
            return m
    raise AssertionError(f"no frame 0x{arb_id:X} within {timeout}s")


@pytest.fixture
def rig():
    sim = CanopenSim(channel="t-sdo").start()
    cli = can.Bus(interface="virtual", channel="t-sdo")
    yield sim, cli
    cli.shutdown()
    sim.stop()


def test_sdo_upload_device_type(rig):
    _, cli = rig
    cli.send(can.Message(arbitration_id=0x601, is_extended_id=False, data=[0x40, 0x00, 0x10, 0x00, 0, 0, 0, 0]))
    rsp = recv_id(cli, 0x581, 1.0)
    assert rsp.data[0] == 0x43
    assert struct.unpack("<I", bytes(rsp.data[4:8]))[0] == 0x00020192


def test_sdo_abort_for_unknown_object(rig):
    _, cli = rig
    cli.send(can.Message(arbitration_id=0x601, is_extended_id=False, data=[0x40, 0x34, 0x12, 0x00, 0, 0, 0, 0]))
    rsp = recv_id(cli, 0x581, 1.0)
    assert rsp.data[0] == 0x80
    assert struct.unpack("<I", bytes(rsp.data[4:8]))[0] == 0x06020000


def test_heartbeat_period(rig):
    sim, cli = rig
    ts = [recv_id(cli, 0x701, 2.0).timestamp for _ in range(4)]
    gaps = [b - a for a, b in zip(ts, ts[1:])]
    assert all(abs(g - sim.hb_period) < 0.15 for g in gaps)      # generous tolerance for scheduler jitter
```

For kernel-level testing against a real SocketCAN stack:

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set up vcan0
candump vcan0                        # monitor
cangen vcan0 -g 10 -I 601 -L 8       # generate frames
```

Additional CAN faults: bus-off and error-passive state transitions (use real adapters or `ip link set can0 type can ...` on hardware), frame loss under high bus load, duplicate node IDs, a missing heartbeat (consumer timeout), and an NMT reset of the simulated node (state reset and a boot-up message).

---

### MQTT and Sparkplug B: Scenario-Driven Harness

**Refresher.** Sparkplug B is an MQTT-based specification that defines topics of the form `spBv1.0/<group>/<message_type>/<edge_node>[/<device>]`, a Protobuf payload with typed metrics, and a session lifecycle: an Edge Node publishes NBIRTH (with `seq = 0` and a `bdSeq` metric) and DBIRTH messages, then NDATA and DDATA. A Host Application tracks the `seq` counter (0 to 255, wrapping) and requests a rebirth by publishing an NCMD with the metric `Node Control/Rebirth` set to true when it detects a gap. The broker publishes the Edge Node's Will, an NDEATH carrying the session's `bdSeq`.

For a SUT that is a Host Application (or an Edge Node), the harness plays the *other side* from a script. A table-driven runner keeps scenarios short and readable.

```python
import queue
import threading
import time

import paho.mqtt.client as mqtt
from paho.mqtt.enums import CallbackAPIVersion


class MqttScenario:
    """Scripted MQTT peer: publish, expect a matching message, or expect silence."""

    def __init__(self, host, port, subs, client_id="harness"):
        self.q: queue.Queue = queue.Queue()
        self._suback = threading.Event()
        self._pending = len(subs)
        self.c = mqtt.Client(CallbackAPIVersion.VERSION2, client_id=client_id)
        self.c.on_message = lambda c, u, m: self.q.put((m.topic, m.payload))
        self.c.on_subscribe = self._on_subscribe
        self.c.connect(host, port)
        self.c.loop_start()
        for s in subs:
            self.c.subscribe(s, qos=1)
        if not self._suback.wait(3):
            raise TimeoutError("subscriptions not acknowledged")

    def _on_subscribe(self, client, userdata, mid, reason_codes, properties):
        self._pending -= 1
        if self._pending <= 0:
            self._suback.set()

    def publish(self, topic, payload, qos=0, retain=False):
        self.c.publish(topic, payload, qos, retain).wait_for_publish(2)

    def expect(self, topic, pred=lambda p: True, timeout=2.0):
        """Return the first matching message. Non-matching messages are consumed and discarded."""
        end = time.monotonic() + timeout
        while (rem := end - time.monotonic()) > 0:
            try:
                t, p = self.q.get(timeout=rem)
            except queue.Empty:
                break
            if t == topic and pred(p):
                return p
        raise AssertionError(f"no matching message on {topic}")

    def expect_none(self, topic, window=0.5):
        end = time.monotonic() + window
        while (rem := end - time.monotonic()) > 0:
            try:
                t, _ = self.q.get(timeout=rem)
            except queue.Empty:
                return
            if t == topic:
                raise AssertionError(f"unexpected message on {topic}")

    def close(self):
        self.c.loop_stop()
        self.c.disconnect()
```

Payload helpers and a scenario for a Host Application under test (using the `sparkplug_b_pb2` module generated from the Eclipse Tahu `sparkplug_b.proto`):

```python
import os
import time

import sparkplug_b_pb2 as spb

BOOLEAN, INT64, DOUBLE = 11, 4, 10                              # Sparkplug DataType IDs
G, N = "TestGrp", "Node1"


def payload(seq=None, metrics=()):
    p = spb.Payload()
    p.timestamp = int(time.time() * 1000)
    if seq is not None:
        p.seq = seq
    for name, alias, dt, val in metrics:
        m = p.metrics.add()
        m.datatype = dt
        if name:
            m.name = name
        if alias is not None:
            m.alias = alias
        if dt == BOOLEAN:
            m.boolean_value = val
        elif dt == INT64:
            m.long_value = val
        elif dt == DOUBLE:
            m.double_value = val
    return p.SerializeToString()


def topic(mtype, device=None):
    return f"spBv1.0/{G}/{mtype}/{N}" + (f"/{device}" if device else "")


def is_rebirth(raw: bytes) -> bool:
    p = spb.Payload()
    p.ParseFromString(raw)
    return any(m.name == "Node Control/Rebirth" and m.boolean_value for m in p.metrics)


def test_host_requests_rebirth_on_seq_gap():
    # The Host Application under test is already connected and subscribed to the Sparkplug namespace.
    h = MqttScenario(os.environ.get("MQTT_HOST", "127.0.0.1"), int(os.environ.get("MQTT_PORT", "1883")),
                     subs=[topic("NCMD")])
    try:
        h.publish(topic("NBIRTH"), payload(0, [("bdSeq", None, INT64, 1),
                                              ("Node Control/Rebirth", None, BOOLEAN, False),
                                              ("Temp", 7, DOUBLE, 20.0)]))
        h.publish(topic("NDATA"), payload(1, [(None, 7, DOUBLE, 20.5)]))
        h.expect_none(topic("NCMD"), window=0.5)                 # in sequence: no rebirth request
        h.publish(topic("NDATA"), payload(5, [(None, 7, DOUBLE, 21.0)]))   # gap: seq 2 expected
        h.expect(topic("NCMD"), is_rebirth, timeout=3)
    finally:
        h.close()
```

A broker for the harness can run as a container. The `eclipse-mosquitto` image is commonly used. Its default configuration restricts remote access, so supply your own config file (listener on 1883 and allow anonymous access for tests) as a volume rather than relying on image-bundled configs, whose paths vary by tag [Unverified].

| Scenario (SUT = Host Application) | Stimulus from harness | Expected SUT behaviour |
| --- | --- | --- |
| Sequence gap | NDATA with `seq` skipping a value | NCMD rebirth request |
| Data before birth | NDATA with no preceding NBIRTH | NCMD rebirth request, no value forwarded by alias |
| Stale NDEATH | NDEATH whose `bdSeq` differs from the last NBIRTH | Ignored, node stays online |
| Valid NDEATH | NDEATH with matching `bdSeq` | All node and device metrics marked stale |
| Duplicate NBIRTH | Second NBIRTH, new `bdSeq` | Alias map replaced, state reset |
| Unknown alias | NDATA with an alias absent from the birth | Handled without crash, rebirth requested |
| Sequence wrap | 300 consecutive in-sequence NDATA | No false gap at 255 to 0 |
| Host restart | Restart SUT while node stays connected | Retained state handled, rebirth requested if needed |

| Scenario (SUT = Edge Node) | Stimulus from harness | Expected SUT behaviour |
| --- | --- | --- |
| Rebirth command | NCMD `Node Control/Rebirth = true` | New NBIRTH with `seq = 0`, same `bdSeq` |
| Broker connection loss | Kill the broker, restart it | Reconnect with incremented `bdSeq`, new Will, new NBIRTH |
| Primary host offline | Retained STATE `online = false` | Spec-defined behaviour for the version in use (verify against the Sparkplug TCK) |
| Device command write | DCMD to a writable metric | Value validated, written, new value published |
| Out-of-range write | DCMD outside limits | Rejected, no state change |

The Eclipse Sparkplug TCK provides authoritative conformance checks for Edge Nodes, Host Applications, and brokers, and is the reference for exact MUST/SHOULD requirements.

---

### C and C++ Harnesses

#### Dependency Injection with a Scripted Transport (GoogleTest)

Embedded-style C++ is testable on a host machine when I/O sits behind an interface. A scripted transport feeds exact byte sequences, in chosen chunk sizes, with no sockets and no timing dependence.

```cpp
#include <gtest/gtest.h>
#include <algorithm>
#include <cstdint>
#include <cstring>
#include <deque>
#include <vector>

struct ITransport {
    virtual ~ITransport() = default;
    virtual int send(const uint8_t* p, size_t n) = 0;                // bytes sent, or -1
    virtual int recv(uint8_t* p, size_t n, int timeout_ms) = 0;      // bytes read, 0 on timeout, -1 on error
};

enum class Status { Ok, Timeout, Protocol, Exception, Io };

namespace {
Status recv_exact(ITransport& t, uint8_t* p, size_t n, int timeout_ms) {
    size_t got = 0;
    while (got < n) {
        int r = t.recv(p + got, n - got, timeout_ms);
        if (r == 0) return Status::Timeout;
        if (r < 0) return Status::Io;
        got += static_cast<size_t>(r);
    }
    return Status::Ok;
}
}  // namespace

// Unit under test: Modbus TCP "read holding registers".
Status read_holding(ITransport& t, uint16_t tid, uint8_t unit, uint16_t addr, uint16_t qty,
                    std::vector<uint16_t>& out, int timeout_ms) {
    if (qty == 0 || qty > 125) return Status::Protocol;
    const uint8_t req[12] = {uint8_t(tid >> 8), uint8_t(tid), 0, 0, 0, 6, unit, 0x03,
                             uint8_t(addr >> 8), uint8_t(addr), uint8_t(qty >> 8), uint8_t(qty)};
    if (t.send(req, sizeof req) != static_cast<int>(sizeof req)) return Status::Io;

    uint8_t hdr[7];
    if (Status s = recv_exact(t, hdr, sizeof hdr, timeout_ms); s != Status::Ok) return s;
    const uint16_t rtid = uint16_t(hdr[0] << 8 | hdr[1]);
    const uint16_t pid  = uint16_t(hdr[2] << 8 | hdr[3]);
    const uint16_t len  = uint16_t(hdr[4] << 8 | hdr[5]);
    if (rtid != tid || pid != 0 || len < 2 || len > 254) return Status::Protocol;

    uint8_t pdu[253];
    const size_t plen = len - 1u;
    if (Status s = recv_exact(t, pdu, plen, timeout_ms); s != Status::Ok) return s;
    if (pdu[0] == (0x03 | 0x80)) return Status::Exception;
    if (pdu[0] != 0x03 || plen != 2u + 2u * qty || pdu[1] != 2 * qty) return Status::Protocol;
    out.resize(qty);
    for (size_t i = 0; i < qty; ++i) out[i] = uint16_t(pdu[2 + 2 * i] << 8 | pdu[3 + 2 * i]);
    return Status::Ok;
}

class ScriptedTransport : public ITransport {
public:
    std::vector<uint8_t> sent;
    void queue(const std::vector<uint8_t>& bytes, size_t chunk = 0) {
        const size_t step = chunk ? chunk : bytes.size();
        for (size_t i = 0; i < bytes.size(); i += step)
            chunks_.emplace_back(bytes.begin() + i, bytes.begin() + std::min(bytes.size(), i + step));
    }
    int send(const uint8_t* p, size_t n) override { sent.insert(sent.end(), p, p + n); return static_cast<int>(n); }
    int recv(uint8_t* p, size_t n, int) override {
        if (chunks_.empty()) return 0;                                // nothing scripted: behaves like a timeout
        auto& c = chunks_.front();
        const size_t k = std::min(n, c.size());
        std::memcpy(p, c.data(), k);
        c.erase(c.begin(), c.begin() + static_cast<std::ptrdiff_t>(k));
        if (c.empty()) chunks_.pop_front();
        return static_cast<int>(k);
    }
private:
    std::deque<std::vector<uint8_t>> chunks_;
};

static std::vector<uint8_t> adu(uint16_t tid, std::vector<uint8_t> pdu, uint8_t unit = 1) {
    const uint16_t len = static_cast<uint16_t>(pdu.size() + 1);
    std::vector<uint8_t> v = {uint8_t(tid >> 8), uint8_t(tid), 0, 0, uint8_t(len >> 8), uint8_t(len), unit};
    v.insert(v.end(), pdu.begin(), pdu.end());
    return v;
}

TEST(ReadHolding, EmitsExpectedRequestBytes) {
    ScriptedTransport t;
    t.queue(adu(7, {0x03, 0x04, 0x00, 0x0A, 0x00, 0x14}));
    std::vector<uint16_t> out;
    ASSERT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Ok);
    EXPECT_EQ(t.sent, (std::vector<uint8_t>{0, 7, 0, 0, 0, 6, 1, 3, 0, 0, 0, 2}));
}

TEST(ReadHolding, ReassemblesByteAtATimeResponse) {
    ScriptedTransport t;
    t.queue(adu(7, {0x03, 0x04, 0x00, 0x0A, 0x00, 0x14}), /*chunk=*/1);
    std::vector<uint16_t> out;
    ASSERT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Ok);
    EXPECT_EQ(out, (std::vector<uint16_t>{10, 20}));
}

TEST(ReadHolding, RejectsTransactionIdMismatch) {
    ScriptedTransport t;
    t.queue(adu(8, {0x03, 0x04, 0x00, 0x0A, 0x00, 0x14}));
    std::vector<uint16_t> out;
    EXPECT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Protocol);
}

TEST(ReadHolding, ReportsDeviceException) {
    ScriptedTransport t;
    t.queue(adu(7, {0x83, 0x02}));
    std::vector<uint16_t> out;
    EXPECT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Exception);
}

TEST(ReadHolding, TimesOutOnTruncatedResponse) {
    ScriptedTransport t;
    auto v = adu(7, {0x03, 0x04, 0x00, 0x0A, 0x00, 0x14});
    v.resize(v.size() - 2);
    t.queue(v);
    std::vector<uint16_t> out;
    EXPECT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Timeout);
}

TEST(ReadHolding, RejectsOversizedLengthWithoutOverread) {
    ScriptedTransport t;
    t.queue({0, 7, 0, 0, 0xFF, 0xFF, 1});                             // length field 65535
    std::vector<uint16_t> out;
    EXPECT_EQ(read_holding(t, 7, 1, 0, 2, out, 100), Status::Protocol);
}
```

Build with sanitizers so out-of-bounds and undefined behaviour fail the test:

```bash
g++ -std=c++17 -g -fsanitize=address,undefined test_modbus.cpp -lgtest -lgtest_main -pthread -o test_modbus && ./test_modbus
```

**Output** (illustrative)



```
[==========] Running 6 tests from 1 test suite.
[  PASSED  ] 6 tests.
```

#### Fuzzing a C Parser (libFuzzer)

```c
#include <stddef.h>
#include <stdint.h>

int mbap_parse(const uint8_t *b, size_t n, uint16_t *tid, uint16_t *len, uint8_t *unit)
{
    if (n < 7) return -1;
    uint16_t pid = (uint16_t)(b[2] << 8 | b[3]);
    uint16_t l   = (uint16_t)(b[4] << 8 | b[5]);
    if (pid != 0 || l < 2 || l > 254) return -1;
    *tid  = (uint16_t)(b[0] << 8 | b[1]);
    *len  = l;
    *unit = b[6];
    return 0;
}

int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
{
    uint16_t tid, len; uint8_t unit;
    if (mbap_parse(data, size, &tid, &len, &unit) == 0) {
        if (len > 254) __builtin_trap();            /* invariant: accepted length is always in range */
    }
    return 0;
}
```

```bash
clang -g -O1 -fsanitize=fuzzer,address,undefined mbap_fuzz.c -o mbap_fuzz
mkdir -p corpus && ./mbap_fuzz corpus/ -max_len=300 -max_total_time=60
```

Seed the corpus with captured real frames. Add invariant checks (accepted lengths, bounds on derived offsets) so the fuzzer finds logic errors as well as crashes. For stateful or networked fuzzing, use boofuzz (Python), AFL++ with a network harness, or fuzz the sans-I/O core directly (the best return per unit effort).

---

### Record and Replay

Recording real traffic gives ground truth for validating a simulator, and it can drive a "replay device" when a full model is not available.

```bash
tcpdump -i eth0 -w capture.pcap 'tcp port 502'
tshark -r capture.pcap -Y mbtcp -T fields -e frame.time_relative -e mbtcp.trans_id -e mbtcp.unit_id -e modbus.func_code
```

Build a request-to-response table from a capture, then serve it from the simulator:

```python
import struct
import subprocess

from modbus_core import exc_pdu


def extract_exchanges(pcap: str, unit: int, port: int = 502) -> dict[bytes, list[bytes]]:
    """Map each request PDU to the ordered list of response PDUs seen in the capture."""
    out = subprocess.run(
        ["tshark", "-r", pcap, "-Y", f"tcp.port=={port} && tcp.len>0", "-T", "fields",
         "-e", "tcp.stream", "-e", "tcp.dstport", "-e", "tcp.payload"],
        check=True, capture_output=True, text=True).stdout
    pending: dict[tuple[str, int], bytes] = {}
    table: dict[bytes, list[bytes]] = {}
    for line in out.splitlines():
        stream, dport, hexpl = line.split("\t")
        data = bytes.fromhex(hexpl.replace(":", ""))
        while len(data) >= 7:                                     # one TCP segment may carry several ADUs
            tid, _, length, u = struct.unpack(">HHHB", data[:7])
            if len(data) < 6 + length:
                break                                              # segment split mid-ADU: skip (reassembly not implemented)
            pdu, data = data[7:6 + length], data[6 + length:]
            if u != unit:
                continue
            if int(dport) == port:
                pending[(stream, tid)] = pdu
            elif (stream, tid) in pending:
                table.setdefault(pending.pop((stream, tid)), []).append(pdu)
    return table


class ReplayDevice:
    """Drop-in replacement for RegisterBank: replays recorded responses, cycling through repeats."""

    def __init__(self, table):
        self.table, self.pos = table, {}

    def handle(self, pdu: bytes) -> bytes:
        seq = self.table.get(pdu)
        if not seq:
            return exc_pdu(pdu[0], 2)                              # unrecorded request: illegal data address
        i = self.pos.get(pdu, 0)
        self.pos[pdu] = (i + 1) % len(seq)
        return seq[i]
```

Limits of replay: it cannot respond to requests it never saw, it ignores write side effects, and it reproduces time series only as a loop. Use it to bootstrap a **device profile**, then replace it with a model-based simulator. For packet-level replay against network stacks, `tcpreplay` operates on frames, which is a different tool for a different job.

---

### Load and Performance Testing

**Little's law** relates concurrency, arrival rate, and latency in steady state:

$$L = \lambda W$$

At $\lambda = 200$ requests per second and $W = 5\,\text{ms}$, the average concurrency is $L = 1.0$. A single serialized connection can sustain at most $\lambda_{max} = 1/W_{service}$.

Measure with an **open-loop** generator (fixed arrival rate), and compute latency from the *intended* send time. A closed-loop generator that waits for each reply before sending the next hides queueing delay because slow replies reduce the offered load (coordinated omission).

```python
import asyncio
import time


async def open_loop(call, rate_hz: float, duration_s: float) -> dict:
    start = time.monotonic()
    lat, errors, tasks = [], 0, []

    async def one(t_intended: float):
        nonlocal errors
        try:
            await call()
            lat.append(time.monotonic() - t_intended)
        except Exception:
            errors += 1

    for i in range(int(rate_hz * duration_s)):
        t_int = start + i / rate_hz
        await asyncio.sleep(max(0.0, t_int - time.monotonic()))
        tasks.append(asyncio.create_task(one(t_int)))
    await asyncio.gather(*tasks)

    lat.sort()
    pct = lambda p: lat[min(len(lat) - 1, int(p * len(lat)))] if lat else float("nan")
    return {"n": len(lat), "errors": errors, "p50": pct(0.50), "p99": pct(0.99), "max": lat[-1] if lat else float("nan")}


# Usage: serialize access to one connection, so queueing delay is included in the measured latency.
# lock = asyncio.Lock()
# async def call():
#     async with lock:
#         await client.read_holding(1, 0, 10)
# stats = await open_loop(call, rate_hz=100, duration_s=10)
```

Report percentiles (p50, p99, max) and error counts, never only the mean. Run the simulator with the realistic latency model, since a zero-latency simulator overstates throughput.

---

### Robustness, Statistical Confidence, and Coverage

| Technique | What it finds | Tools |
| --- | --- | --- |
| Unit tests with reference vectors | Codec and CRC errors | pytest, GoogleTest, spec examples |
| Property-based tests | Round-trip violations, crashes on odd input | Hypothesis |
| Coverage-guided fuzzing | Memory-safety and parser defects | libFuzzer, AFL++ |
| Grammar or protocol-aware fuzzing | Deep state-machine defects | boofuzz, radamsa with a harness |
| Fault injection | Timeout, reconnect, partial-read, and stale-data defects | `tc netem`, toxiproxy, chaos proxy |
| Interoperability testing | Specification misreadings | Cross-test two independent implementations |
| Soak testing | Leaks, handle exhaustion, clock and counter wrap | Long runs with sanitizer or memory monitoring |
| Recorded-trace regression | Behaviour changes versus real devices | pcap replay, golden files |

For a defect that appears with probability $p$ in each independent run, the number of runs needed to observe it at least once with confidence $P$ is:

$$N \ge \frac{\ln(1-P)}{\ln(1-p)}$$

With $p = 0.01$ and $P = 0.99$, $N \ge 459$ runs. Randomized fault schedules therefore need many seeded runs, and each failure must be reproducible from its seed.

Coverage goals worth tracking: every function code and exception code in the supported profile, every state in the connection state machine, every reconnect path, boundary values (quantity 1, 125, 126; address at the end of the map), and every message type in each protocol lifecycle.

---

### CI/CD Integration

```yaml
# docker-compose.test.yml
services:
  modbus-sim:
    build: ./sim
    command: ["python", "-m", "sim.modbus_server", "--port", "5020"]
    healthcheck:
      test: ["CMD", "python", "-c", "import socket; socket.create_connection(('127.0.0.1', 5020), 1)"]
      interval: 1s
      retries: 20
  sut:
    build: ./sut
    depends_on:
      modbus-sim:
        condition: service_healthy
```

```yaml
# .github/workflows/protocol-tests.yml
name: protocol-tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.12"
      - run: pip install -r requirements-test.txt
      - run: pytest -q --maxfail=1 --junitxml=report.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: reports
          path: |
            report.xml
            *.pcap
```

Pin action versions to the current major releases for your organization. Kernel features such as `vcan` or `tc netem` may be unavailable on hosted runners, so prefer in-process virtual buses and proxies in CI, and reserve kernel-level tests for self-hosted runners [Unverified for specific runner images].

Practices that keep the suite trustworthy:

- Run unit and property tests on every commit, integration and fault tests on every merge, and soak and fuzz campaigns nightly.
- Print the random seed at the start of every test, and accept a seed override on the command line.
- Archive pcaps, logs, and metrics for failed runs.
- Quarantine and fix flaky tests promptly. A flaky protocol test usually signals a real race.
- Assert timing with tolerances scaled for CI machine load, and prefer virtual time wherever the logic allows.

---

### Conformance and Traceability

Map each requirement to at least one test so gaps are visible.

| Requirement | Test layer | Test |
| --- | --- | --- |
| Responses echo the request transaction ID | Integration | `test_wrong_tid` rejects mismatches |
| MBAP length equals 1 + PDU length | Property | `test_adu_roundtrip` |
| Quantity limit of 125 registers for FC 03 | Unit | boundary tests at 125 and 126 |
| Unknown function code returns exception 01 | Unit | `RegisterBank.handle` with an unmapped FC |
| Address beyond the map returns exception 02 | Integration | `test_illegal_address` |
| Client times out and reconnects on silence | Fault | `test_ignored_request_times_out`, partition scenario |
| Sparkplug NBIRTH has `seq = 0` | Scenario | Edge Node rebirth scenario |
| Sparkplug stale NDEATH is ignored by hosts | Scenario | Host `bdSeq` mismatch scenario |

Authoritative conformance and certification programmes exist for several protocols: the Eclipse Sparkplug TCK, the OPC Foundation Compliance Test Tool, ODVA conformance testing for EtherNet/IP, and PI (PROFIBUS and PROFINET International) test labs. CAN-in-Automation (CiA) provides CANopen conformance resources, and the current tooling and scope should be confirmed with CiA [Unverified]. A simulator is a development aid and does not replace formal certification.

---

### Embedded and Hardware-in-the-Loop Testing

| Approach | Description | Tools |
| --- | --- | --- |
| **Host build of firmware logic** | Compile protocol and application logic for the development machine behind hardware abstraction interfaces | GoogleTest, Unity/CMock (C), sanitizers |
| **Native simulation of an RTOS** | Run the RTOS application as a host process | Zephyr `native_sim` |
| **Instruction-set or SoC emulation** | Run the real firmware binary against simulated peripherals and networks | Renode (supports scripted and Robot Framework tests), QEMU |
| **Board farm** | Real boards controlled over serial, debug probes, and power switches | labgrid, pytest with serial and probe fixtures |
| **Hardware-in-the-loop rig** | Real device plus programmable I/O, protocol adapters, and fault tools | USB RS-485 and CAN adapters, relay and GPIO boards, programmable power supply for brown-out tests, network switch with fault injection |

Embedded-specific scenarios to automate: power loss at every point of a flash write or a QoS state persistence step, watchdog expiry during a stuck transaction, buffer exhaustion with back-to-back requests, clock stepping (SNTP correction) during a session, and TLS handshake failure on certificate expiry.

---

### Tool Landscape

| Need | Options |
| --- | --- |
| Modbus simulators | pymodbus server and simulator, `diagslave`, ModbusPal, a custom simulator as above |
| OPC UA servers | asyncua, open62541, Eclipse Milo (Java), node-opcua |
| EtherNet/IP and CIP | OpENer (adapter), cpppo, libplctag's test server (verify current status) |
| S7 | Snap7 server |
| CAN | python-can virtual bus, SocketCAN `vcan`, `can-utils` |
| MQTT | Eclipse Mosquitto, other brokers in containers |
| Soft PLC | OpenPLC runtime (Modbus and other protocol endpoints) |
| ICS service emulation | Conpot (low-interaction emulation of several industrial protocols) |
| Network topologies | Linux network namespaces, Mininet, containers |
| Packet crafting and analysis | Scapy, Wireshark, tshark |
| Fault injection | `tc netem`, toxiproxy, custom proxies |
| Fuzzing | libFuzzer, AFL++, boofuzz, radamsa |
| Test frameworks | pytest (+ pytest-asyncio, Hypothesis), GoogleTest, Robot Framework |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Simulator only models the happy path | SUT passes tests, fails on real devices | Add faults, quirks, and timing from recorded real traffic |
| Simulator more lenient than real devices (or stricter) | False confidence, or false failures | Validate against captures from real hardware, and keep a profile of quirks |
| Fixed `sleep()` calls in tests | Slow and flaky tests | Wait on conditions with timeouts, and use virtual time for logic |
| Hard-coded ports and bus names | Parallel runs collide | Use port 0 and unique channel names |
| Unseeded randomness | Failures cannot be reproduced | Seed everything and log the seed |
| Reusing a connection after a timeout | Late replies match the wrong request | Close and reconnect in the SUT, and test that it does |
| Closed-loop load generator | Latency understated | Use open-loop load, with latency from the intended send time |
| Zero-latency simulator | Throughput overstated, races hidden | Model realistic latency distributions |
| Testing only the client against its own codec | Shared misreading of the spec goes undetected | Cross-test against an independent implementation and spec reference vectors |
| Simulator state leaks between tests | Order-dependent failures | Fresh simulator per test, or explicit reset |
| Timing assertions tuned to a fast laptop | CI flakiness | Use tolerances, relative checks, and virtual time |
| Fault injection on shared interfaces (`lo`, shared hosts) | Disrupts other work | Use network namespaces or in-process proxies |
| Treating simulator pass as certification | Failed formal conformance | Run the official conformance tools before release |

---

**Conclusion**

Effective protocol simulators and harnesses are built around a pure, deterministic protocol core, wrapped by thin I/O adapters, driven by data-defined device profiles, and coupled to a plant model where process behaviour matters. The harness controls time, randomness, and faults, records every run for replay, and checks protocol invariants through an independent oracle. Combine unit and property tests for logic, simulators with fault injection for integration, fuzzing for parsers, open-loop load tests for performance, and recorded-trace validation to keep simulators honest. Finish with the official conformance tools and real-hardware runs, since a simulator reflects only the behaviours its author modelled.

**Related Topics**

- Virtual commissioning and digital twins for automation systems
- Soft-PLC runtimes and IEC 61131-3 execution for simulation
- OPC UA information-model-driven simulator generation (nodeset import)
- Deterministic simulation testing and virtual-time event loops
- Chaos engineering for OT/IT gateways and brokers
- Protocol fuzzing of stateful industrial protocols (boofuzz, AFL++ network harnesses)
- Renode and Robot Framework for firmware-in-the-loop testing
- Time-sensitive networking (TSN) and EtherCAT test setups, including distributed-clock jitter measurement
- Sparkplug TCK usage and broker conformance testing
- Passive network monitoring and anomaly detection for industrial protocols
- Test data management: golden traces, pcap corpora, and anonymization of captured plant traffic
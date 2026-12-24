## Polling Strategies and Performance Optimization


### Overview

Modbus is a strict request/response protocol. A single client (historically called the *master*) sends a request, and a server (historically the *slave*) replies. A Modbus server never transmits on its own initiative, so every piece of process data a supervisory system sees is the result of a **poll**: a deliberately issued read request. Polling design therefore determines three things:

- **Data freshness:** how old a value is when an application consumes it.
- **Bus or network load:** how much of the link's capacity is consumed.
- **Resilience:** how the system behaves when devices are slow, noisy, or offline.

A *transaction* is one request frame plus its response (or a timeout). A *poll cycle* (or *scan*) is one pass through all transactions the master intends to perform.

**Key Points**

- Total cost of a transaction is dominated by **fixed overhead** (framing, addressing, CRC, turnaround, inter-frame gaps), not just payload bytes.
- The cheapest optimization is almost always **fewer, larger reads** (block coalescing).
- Different data deserves different update rates (**multi-rate scan classes**).
- Offline devices can destroy cycle time through timeouts, so **per-device health tracking and backoff** are essential.
- Serial links serialize everything on one bus, while TCP links can run concurrently. The optimization levers differ.
- Always measure. Device turnaround times, concurrency limits, and gateway behavior vary by vendor and firmware.

---

### Transaction Timing Model

#### Serial (RTU) Timing

In Modbus RTU, each character on the wire is normally 11 bits: 1 start, 8 data, 1 parity, 1 stop (or 2 stop bits when parity is none, which preserves 11 bits). Character time is:

$$T_{char} = \frac{N_{bits}}{baud}$$

where $N_{bits}=11$ in the standard case (some devices use 10-bit characters, N-8-1, so recompute if so).

The RTU framing rules require a silent interval of at least 3.5 character times between frames. For baud rates above 19200, the specification fixes this at 1.75 ms (and the inter-character timeout at 750 µs):

$$T_{3.5} = 3.5 \cdot T_{char} \quad (\text{baud} \le 19200)$$

For a read of $N$ registers using function code 03 or 04:

| Frame | Bytes | Composition |
| --- | --- | --- |
| Request | 8 | address (1) + function (1) + start (2) + quantity (2) + CRC (2) |
| Response | $5+2N$ | address (1) + function (1) + byte count (1) + data ($2N$) + CRC (2) |

The full transaction time is:

$$T_{txn} = \frac{8 \cdot N_{bits}}{baud} + T_{turn} + \frac{(5+2N) \cdot N_{bits}}{baud} + T_{3.5}$$

where $T_{turn}$ is the server's processing/turnaround time between receiving the request and starting its reply. It is device-dependent, and values from about 1 ms to tens of milliseconds are common [Inference: measure per device model].

The fraction of wire bytes that carries register data is:

$$\eta = \frac{2N}{13+2N}$$

| Registers per read ($N$) | Wire bytes | Data bytes | $\eta$ |
| --- | --- | --- | --- |
| 1 | 15 | 2 | 13.3% |
| 10 | 33 | 20 | 60.6% |
| 50 | 113 | 100 | 88.5% |
| 125 | 263 | 250 | 95.1% |

(svg_diagram) The following diagram shows the time budget of one RTU transaction:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="100%" role="img" aria-label="Modbus RTU transaction timeline (svg_diagram)" font-family="sans-serif">
<title>Modbus RTU Transaction Timeline (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Modbus RTU Transaction Timeline (svg_diagram)</text>
<text x="380" y="46" text-anchor="middle" font-size="12" fill="currentColor">FC03 read of 10 registers, 9600 baud, 11-bit characters, 5 ms assumed turnaround</text>
<rect x="30" y="80" width="137" height="50" fill="#3b82f6" stroke="currentColor" />
<rect x="167" y="80" width="75" height="50" fill="#9ca3af" fill-opacity="0.5" stroke="currentColor" stroke-dasharray="4 3" />
<rect x="242" y="80" width="429" height="50" fill="#22c55e" stroke="currentColor" />
<rect x="671" y="80" width="60" height="50" fill="#f59e0b" fill-opacity="0.5" stroke="currentColor" stroke-dasharray="4 3" />
<text x="98" y="72" text-anchor="middle" font-size="12" fill="currentColor">Request</text>
<text x="204" y="72" text-anchor="middle" font-size="12" fill="currentColor">Turnaround</text>
<text x="456" y="72" text-anchor="middle" font-size="12" fill="currentColor">Response</text>
<text x="701" y="72" text-anchor="middle" font-size="12" fill="currentColor">Silence</text>
<text x="98" y="150" text-anchor="middle" font-size="11" fill="currentColor">8 bytes</text>
<text x="98" y="165" text-anchor="middle" font-size="11" fill="currentColor">9.17 ms</text>
<text x="204" y="150" text-anchor="middle" font-size="11" fill="currentColor">device</text>
<text x="204" y="165" text-anchor="middle" font-size="11" fill="currentColor">5.00 ms</text>
<text x="456" y="150" text-anchor="middle" font-size="11" fill="currentColor">25 bytes (5 + 2N)</text>
<text x="456" y="165" text-anchor="middle" font-size="11" fill="currentColor">28.65 ms</text>
<text x="701" y="150" text-anchor="middle" font-size="11" fill="currentColor">3.5 char</text>
<text x="701" y="165" text-anchor="middle" font-size="11" fill="currentColor">4.01 ms</text>
<line x1="30" y1="195" x2="731" y2="195" stroke="currentColor" />
<line x1="30" y1="188" x2="30" y2="202" stroke="currentColor" />
<line x1="731" y1="188" x2="731" y2="202" stroke="currentColor" />
<text x="380" y="218" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Total ≈ 46.8 ms per transaction</text>
<text x="380" y="244" text-anchor="middle" font-size="11" fill="currentColor">Register data is 20 of 33 wire bytes; framing, CRC, turnaround and gaps are paid on every transaction</text>
</svg>

**Example**

Worked calculation for $N=10$ at 9600 baud (11-bit characters, 5 ms turnaround):

- Request: $8 \cdot 11 / 9600 = 9.17$ ms
- Response: $25 \cdot 11 / 9600 = 28.65$ ms
- Turnaround: 5.00 ms
- Inter-frame silence: $3.5 \cdot 11 / 9600 = 4.01$ ms
- **Total: ≈ 46.8 ms**

#### Modbus TCP Timing

Modbus TCP wraps the same PDU (function code plus data) in a 7-byte MBAP header (transaction ID 2 bytes, protocol ID 2 bytes = 0, length 2 bytes, unit ID 1 byte) and sends it over a TCP connection, normally to port 502. There is no CRC (TCP provides integrity) and no 3.5-character silence. The maximum ADU is 260 bytes.

For a read of $N$ registers, the response ADU is $9+2N$ bytes. A transaction takes approximately:

$$T_{txn} \approx RTT + T_{serialize} + T_{process}$$

At 100 Mbit/s or faster, serialization of a few hundred bytes is negligible. Latency is dominated by round-trip time and **device processing time**, which on embedded TCP stacks can be several milliseconds or more [Inference: device-dependent].

Example raw frames for reading 14 holding registers from unit 1 starting at address 0:

```text
Request : 00 01  00 00  00 06  01  03  00 00  00 0E
          TID    PID    LEN    UID FC  start  qty
Response: 00 01  00 00  00 1F  01  03  1C  <28 data bytes>
          TID    PID    LEN=31 UID FC  bytecount
```

#### Protocol Limits That Shape Polling

| Function | Code | Max quantity per request |
| --- | --- | --- |
| Read Coils | 01 | 2000 bits |
| Read Discrete Inputs | 02 | 2000 bits |
| Read Holding Registers | 03 | 125 registers |
| Read Input Registers | 04 | 125 registers |
| Write Multiple Coils | 15 | 1968 bits |
| Write Multiple Registers | 16 | 123 registers |
| Read/Write Multiple Registers | 23 | read 125, write 121 |

Valid unicast server addresses on serial are 1–247 (0 is broadcast, 248–255 are reserved). Many devices cap their supported block size below the protocol maximum, so consult the device manual.

---

### Polling Strategy Catalog

#### Cyclic (Round-Robin) Polling

The master walks a fixed list of transactions in order and repeats. It is simple, deterministic, and easy to reason about:

$$T_{cycle} = \sum_{i=1}^{M} T_{txn,i}$$

Every point is refreshed at the same rate (the cycle time), whether or not it needs to be. As the device count grows, cycle time grows linearly, and slow-changing data wastes bandwidth that fast-changing data needs.

#### Multi-Rate (Scan Class) Polling

Points are grouped into **scan classes** by required update rate, such as fast (100–500 ms), normal (1–5 s), and slow (30–300 s) for configuration, totalizers, or diagnostics. Each transaction has a period $P_i$ and a next-due time, and the scheduler issues whichever transaction is due, highest priority first. This is the most common production approach.

#### Change-Driven (Report-by-Exception Emulation)

Modbus has no native unsolicited reporting, so exception-style behavior must be emulated:

- **Change counter / data-version register:** The device increments a register whenever a block of data changes. The master polls only that small register and reads the full block when it differs. With a small poll cost $T_s$, a full read cost $T_f$, and a probability $p$ that data changed since the last cycle, the expected cost is $T_s + pT_f$. This beats always reading when:

$$p < 1 - \frac{T_s}{T_f}$$

- **Event/alarm flag register:** Poll one status word frequently and read detail blocks only when bits are set.
- **Serial-line event functions:** Function 0x07 (Read Exception Status), 0x0B (Get Comm Event Counter), and 0x0C (Get Comm Event Log) exist on serial line only, and device support varies.
- **Read FIFO Queue (0x18):** Useful when the device buffers events in a FIFO register queue.

This works only if the device updates the counter atomically with the data it describes, which should be verified.

#### On-Demand (Event-Driven) Transactions

Operator requests, commands, and diagnostics are injected into the scheduler as high-priority one-shot transactions rather than waiting for the next cycle. This reduces command latency but must be bounded so it cannot starve the cyclic reads.

#### Adaptive Polling

The scheduler changes rates at runtime:

- Slow down or back off for devices that fail.
- Speed up points that are in alarm, being trended, or displayed on an open operator screen (demand-driven or "visible-only" polling).
- Reduce polling when the link utilization exceeds a threshold.

#### Staggered (Phase-Offset) Polling

When many transactions share the same period, offsetting their first-due times prevents synchronized bursts that create queueing spikes. Spread phases evenly across the period, for example by offsetting by $P/M$ for $M$ equal-period jobs.

#### Strategy Comparison

| Strategy | Bandwidth efficiency | Latency determinism | Complexity | Best for |
| --- | --- | --- | --- | --- |
| Cyclic | Low–medium | High | Low | Small, uniform systems |
| Multi-rate | High | Medium–high | Medium | General SCADA/gateways |
| Change-driven | Very high (if changes rare) | Medium | Medium–high | Large mostly-static data sets |
| On-demand | n/a | Best for commands | Medium | Writes, operator actions |
| Adaptive | High | Variable | High | Mixed or unreliable fleets |

---

### Capacity Planning and Schedulability

#### Cycle Time Versus Baud Rate

For 20 devices, each read with one FC03 block of 30 registers (73 wire bytes, 803 bits per transaction), a 5 ms turnaround, and sequential polling:

| Baud | Transaction (ms) | Cycle, 20 devices (ms) | Turnaround share of transaction |
| --- | --- | --- | --- |
| 9600 | 92.66 | 1853 | 5.4% |
| 19200 | 48.83 | 977 | 10.2% |
| 38400 | 27.66 | 553 | 18.1% |
| 57600 | 20.69 | 414 | 24.2% |
| 115200 | 13.72 | 274 | 36.4% |

At higher baud rates, **turnaround and inter-frame gaps dominate**. Raising the baud rate yields diminishing returns, and block coalescing and parallel buses matter more.

#### Bus Utilization

For periodic jobs with transaction time $T_i$ and period $P_i$:

$$U = \sum_{i} \frac{T_i}{P_i}$$

$U$ must stay below 1 for the schedule to be sustainable. Because transactions cannot be preempted once started, and retries and timeouts consume time, design for a margin, such as $U \le 0.6$–$0.7$ [Inference: a conservative engineering rule of thumb, not a protocol requirement].

**Example**

At 19200 baud with a 5 ms turnaround:

- Fast class: 5 devices, 4 registers each, every 250 ms. $T=19.04$ ms each, so $5 \times 19.04 = 95.2$ ms per period, giving $U_{fast}=0.381$.
- Slow class: 20 devices, 30 registers each, every 5 s. $976.6$ ms per period gives $U_{slow}=0.195$.
- Total: $U \approx 0.576$, which is sustainable with margin.

#### Head-of-Line Blocking

A large block read cannot be interrupted. A high-priority request can wait for at most the longest in-flight transaction, $B_{max}=\max_i T_i$. At 19200 baud, a 125-register read takes about 146 ms on the wire alone. The worst-case age of a value is approximately:

$$A_i \approx P_i + W_i + T_i$$

where $W_i$ is the wait for the bus (up to $B_{max}$ plus any higher-priority work). Large blocks improve efficiency but worsen worst-case latency for fast and priority traffic. Cap block sizes for latency-critical bus segments.

---

### Register Block Optimization

#### Coalescing Adjacent and Near-Adjacent Reads

Instead of one transaction per tag, sort tags by address and merge those whose gap is small enough that reading the extra "gap" registers costs less than a separate transaction.

The break-even gap is the per-transaction overhead divided by the per-register cost:

$$G^{*} = \frac{T_{overhead}}{T_{reg}}, \quad T_{reg} = \frac{2 \cdot N_{bits}}{baud}$$

where $T_{overhead}$ includes the 8-byte request, the 5 fixed response bytes, the turnaround, and the inter-frame silence.

**Example**

- At 9600 baud: $T_{overhead}=9.17+5.73+5+4.01=23.91$ ms and $T_{reg}=2.29$ ms, so $G^{*}\approx 10$ registers.
- At 115200 baud: $T_{overhead}=0.76+0.48+5+1.75=7.99$ ms and $T_{reg}=0.19$ ms, so $G^{*}\approx 42$ registers.

Because turnaround dominates at high speed, **higher baud rates justify merging larger gaps**.

#### Constraints on Coalescing

- **Unmapped addresses:** Many devices return exception 0x02 (Illegal Data Address) if any register in the requested range is not implemented. Never merge across known unmapped ranges.
- **Block-size limits:** Respect the function-code maximum (125 for FC03/04) and any lower device-specific limit.
- **Atomicity:** A single multi-register read gives a consistent snapshot for multi-word values (32-bit or 64-bit values, or related measurements) if the device implements it that way [Inference: device-dependent]. Splitting reads can produce torn values.
- **Function-code mix:** FC03 and FC04 cannot be combined in one request. Group by function code and unit.
- **Bit data:** Coils and discrete inputs are packed 8 per byte. 16 status bits cost the same payload as one register, so use FC01/02 for bulk booleans where the device supports it.
- **Remapping:** Some devices offer user-definable register maps or mirror blocks that gather scattered values into one contiguous region. This is vendor-specific but is the most powerful optimization when available.

#### Block Planner Implementation

**Example**

```python
from dataclasses import dataclass, field


@dataclass(frozen=True)
class Tag:
    name: str
    address: int          # 0-based register address
    count: int = 1        # registers occupied


@dataclass
class Block:
    start: int
    count: int
    tags: list = field(default_factory=list)


def crosses_hole(a, b, holes):
    """True if the gap region [a, b) overlaps any unreadable range."""
    return any(a < h_end and b > h_start for h_start, h_end in holes)


def plan_blocks(tags, max_gap=10, max_regs=125, holes=()):
    blocks, cur = [], None
    for t in sorted(tags, key=lambda t: t.address):
        if cur is None:
            cur = Block(t.address, t.count, [t])
            continue
        cur_end = cur.start + cur.count
        gap = t.address - cur_end
        new_end = max(cur_end, t.address + t.count)
        mergeable = (
            gap <= max_gap
            and (new_end - cur.start) <= max_regs
            and not (gap > 0 and crosses_hole(cur_end, t.address, holes))
        )
        if mergeable:
            cur.count = new_end - cur.start
            cur.tags.append(t)
        else:
            blocks.append(cur)
            cur = Block(t.address, t.count, [t])
    if cur:
        blocks.append(cur)
    return blocks


tags = [
    Tag("Voltage", 0), Tag("Current", 1), Tag("Power", 2, 2),
    Tag("Energy", 4, 2), Tag("Temp", 12), Tag("Status", 13),
    Tag("Alarm", 100),
]

for b in plan_blocks(tags, max_gap=10):
    print(f"start={b.start} count={b.count} tags={[t.name for t in b.tags]}")

# Registers 6-11 are known to be unmapped on this device:
print(len(plan_blocks(tags, max_gap=10, holes=[(6, 12)])))
```

**Output**

```text
start=0 count=14 tags=['Voltage', 'Current', 'Power', 'Energy', 'Temp', 'Status']
start=100 count=1 tags=['Alarm']
3
```

Seven single-tag reads collapse into two transactions (or three if an unmapped hole separates the groups).

#### Self-Healing Block Splitting

If a coalesced read returns exception 0x02, a robust master **bisects** the block: it retries the two halves separately, recursing until the offending address is isolated, then records the unreadable range as a "hole" so it is never merged across again. This lets coalescing work against devices with incomplete documentation.

---

### Link-Level Tuning

#### Serial Line (RS-485/RS-232)

- **Baud rate:** Choose the highest rate that every device supports reliably for the cable length and noise environment. Verify with error counters, not just "it works."
- **Frame format:** 8E1 (spec default) and 8N2 both give 11-bit characters. 8N1 (10 bits) is a common non-standard choice that is slightly faster but not universally compatible.
- **Timeouts:** Set the response timeout to the measured worst-case device response (such as P99 or maximum) times a safety factor of 2–3, rather than a generic 1 s default. Too short causes false failures, and too long makes every dead device expensive.
- **Retries:** Keep retries low (0–2). Each retry multiplies the cost of a failure.
- **USB-serial adapters:** Driver latency can add milliseconds to every transaction. For example, FTDI adapters default to a 16 ms latency timer, which can be reduced to 1 ms (on Linux via `/sys/bus/usb-serial/devices/ttyUSB0/latency_timer`; driver- and OS-dependent). The latency applies per transaction and is easily the largest hidden cost on fast links.
- **Direction control:** RS-485 half-duplex adapters that toggle RTS in software add jitter. Prefer hardware automatic direction control.
- **Parallel buses:** Splitting devices across $K$ independent serial ports reduces the cycle to roughly the slowest bus:

$$T_{cycle} \approx \max_j T_{cycle,j}$$

- **Bus population:** A standard RS-485 transceiver is 1 unit load and supports 32 loads, and reduced-load transceivers allow more. Device count is also limited by addressing (247).
- **Broadcast writes:** Unit ID 0 writes the same value to all devices with no responses, so there is no per-device cost. After a broadcast the master should wait a turnaround delay (typically on the order of 100–200 ms per serial-line guidance) before the next request.
- **Single master:** Modbus serial allows one master per bus. Redundant masters need an application-level arbitration scheme.

#### Modbus TCP

- **Persistent connections:** Keep one long-lived connection per device. Opening and closing a connection per poll adds handshake latency and can exhaust device connection tables.
- **TCP_NODELAY:** Disable Nagle's algorithm so small requests are sent immediately rather than interacting with delayed ACKs and adding tens of milliseconds of latency.
- **Concurrency:** Poll different devices concurrently (async I/O or per-connection workers). Cycle time becomes approximately the slowest device rather than the sum.
- **Pipelining:** The MBAP transaction ID allows multiple requests to be outstanding on a connection. Many embedded stacks process only one at a time, and some mishandle more, so test before relying on it [Inference: device-dependent].
- **Connection limits:** Devices commonly accept only a small number of simultaneous TCP clients (check the manual). Multiple independent pollers can exhaust the limit, so funnel consumers through one polling service with a cache.
- **Gateways (TCP to RTU):** A gateway forwards requests onto a serial bus that processes one transaction at a time. Concurrent TCP clients queue behind each other, and the serial side sets throughput. Use the unit ID to address downstream devices, and tune the gateway's serial timeout and queue depth.
- **Timeouts:** Use separate connect and response timeouts, and apply exponential backoff on reconnect.
- **Modbus/TCP Security:** TLS (typically port 802) adds a handshake cost. Persistent connections amortize it.

(Mermaid) Pipelined requests on one TCP connection are correlated by transaction ID:

```mermaid
sequenceDiagram
    participant M as Master
    participant D as TCP Device
    M->>D: Request TID=1 read block A
    M->>D: Request TID=2 read block B
    D-->>M: Response TID=1
    D-->>M: Response TID=2
```

---

### Scheduler Design

#### Architecture Pattern

A robust polling engine separates concerns:

- **Poll engine (one per bus or connection):** owns the link, a job table, and scheduling.
- **Data cache:** stores the latest value, quality, and timestamp per point. Consumers (HMI, historian, gateways) read from the cache, so their demand does not increase bus load.
- **Priority queue:** commands and writes first, then fast reads, normal reads, slow reads, and diagnostics.
- **Health tracker (per device, not per job):** one dead device should cost one timeout per backoff interval, not one per register block.

Timestamps should be taken as the midpoint between request send and response receive, or at receipt, and the quality (good, stale, bad) should be stored with each value.

```mermaid
flowchart TD
    A[Start loop] --> B{Write queue empty?}
    B -- No --> C[Execute write command]
    C --> B
    B -- Yes --> D[Select ready jobs: due time reached and unit not in backoff]
    D --> E{Any ready job?}
    E -- No --> F[Sleep until next due time or write arrival]
    F --> A
    E -- Yes --> G[Pick highest priority job]
    G --> H[Send read request]
    H --> I{Result}
    I -- Success --> J[Update cache with timestamp, reset unit failures, reschedule]
    I -- Timeout or CRC error --> K[Increment unit failures, apply backoff]
    I -- Exception 0x06 --> L[Short retry delay]
    I -- Exception 0x02 --> M[Disable job and flag configuration error]
    J --> A
    K --> A
    L --> A
    M --> A
```

#### Reference Implementation

**Example**

```python
import asyncio
import time
from collections import defaultdict
from dataclasses import dataclass


class ModbusExc(Exception):
    def __init__(self, code):
        super().__init__(f"Modbus exception 0x{code:02X}")
        self.code = code


@dataclass
class PollJob:
    name: str
    unit: int
    start: int
    count: int
    period: float            # seconds
    prio: int = 5            # lower number = higher priority
    next_due: float = 0.0
    disabled: bool = False


class PollEngine:
    BACKOFF = (1.0, 2.0, 5.0, 10.0, 30.0, 60.0)   # seconds
    FAILS_BEFORE_OFFLINE = 3

    def __init__(self, read_fn, write_fn):
        self.read_fn = read_fn        # async (unit, start, count) -> list[int]
        self.write_fn = write_fn      # async (unit, start, values) -> None
        self.jobs: list[PollJob] = []
        self.cache = {}               # (unit, name) -> (registers, timestamp)
        self.unit_fails = defaultdict(int)
        self.unit_hold = defaultdict(float)   # monotonic time until unit is skipped
        self._writes: asyncio.Queue = asyncio.Queue()
        self._wake = asyncio.Event()

    def add(self, job: PollJob):
        job.next_due = time.monotonic()
        self.jobs.append(job)

    def submit_write(self, unit, start, values):
        self._writes.put_nowait((unit, start, values))
        self._wake.set()

    async def run(self):
        while True:
            self._wake.clear()                       # clear before draining writes
            while not self._writes.empty():          # writes always go first
                unit, start, values = self._writes.get_nowait()
                try:
                    await self.write_fn(unit, start, values)
                except Exception as exc:
                    print(f"write failed on unit {unit}: {exc}")

            now = time.monotonic()
            active = [j for j in self.jobs if not j.disabled]
            ready = [j for j in active
                     if j.next_due <= now and self.unit_hold[j.unit] <= now]
            if not ready:
                if active:
                    nxt = min(max(j.next_due, self.unit_hold[j.unit]) for j in active)
                    wait = max(0.0, nxt - now)
                else:
                    wait = 3600.0
                try:
                    await asyncio.wait_for(self._wake.wait(), timeout=wait)
                except asyncio.TimeoutError:
                    pass
                continue

            job = min(ready, key=lambda j: (j.prio, j.next_due))
            await self._poll(job)

    async def _poll(self, job: PollJob):
        t0 = time.monotonic()
        try:
            regs = await self.read_fn(job.unit, job.start, job.count)
        except ModbusExc as exc:
            if exc.code == 0x06:                    # server busy: retry shortly
                job.next_due = time.monotonic() + 0.2
            elif exc.code == 0x02:                  # illegal address: config error
                job.disabled = True
            else:
                self._fail(job)
            return
        except (asyncio.TimeoutError, OSError):
            self._fail(job)
            return

        self.unit_fails[job.unit] = 0
        now = time.monotonic()
        self.cache[(job.unit, job.name)] = (regs, (t0 + now) / 2)
        while job.next_due <= now:                  # skip missed periods, no catch-up burst
            job.next_due += job.period

    def _fail(self, job: PollJob):
        self.unit_fails[job.unit] += 1
        n = self.unit_fails[job.unit]
        now = time.monotonic()
        if n < self.FAILS_BEFORE_OFFLINE:
            job.next_due = now + min(job.period, 0.5)       # quick retry
        else:
            idx = min(n - self.FAILS_BEFORE_OFFLINE, len(self.BACKOFF) - 1)
            self.unit_hold[job.unit] = now + self.BACKOFF[idx]   # whole device on hold
```

Binding the engine to a real client (pymodbus shown; the constructor options and the unit-ID keyword, `slave` versus `device_id`, vary by pymodbus release, so check the installed version):

```python
from pymodbus.client import AsyncModbusSerialClient

client = AsyncModbusSerialClient(
    "/dev/ttyUSB0", baudrate=19200, parity="N", stopbits=2,   # 8N2 = 11-bit chars
    bytesize=8, timeout=0.3, retries=0,
)

async def read_fn(unit, start, count):
    rr = await client.read_holding_registers(start, count=count, slave=unit)
    if rr.isError():
        code = getattr(rr, "exception_code", None)
        if code is not None:
            raise ModbusExc(code)
        raise OSError("no valid response")      # timeout / CRC / framing
    return rr.registers

async def main():
    await client.connect()
    engine = PollEngine(read_fn, write_fn=lambda *a: asyncio.sleep(0))
    engine.add(PollJob("fast", unit=1, start=0, count=4, period=0.25, prio=1))
    engine.add(PollJob("slow", unit=1, start=100, count=30, period=5.0, prio=5))
    await engine.run()

asyncio.run(main())
```

Design notes:

- A continuously overrunning high-priority class can starve lower classes. Monitor utilization and cap fast-class load.
- Per-unit hold implements device-level backoff, so many jobs on one dead unit do not each pay a timeout.
- For TCP, run one engine per connection concurrently (for example, one `asyncio` task per device).

---

### Error Handling and Resilience

#### Exception Responses

A server that receives a valid frame it cannot satisfy returns the function code with its high bit set plus an exception code. The master should handle each differently:

| Code | Name | Polling response |
| --- | --- | --- |
| 0x01 | Illegal Function | Function unsupported. Disable the job and flag a configuration error |
| 0x02 | Illegal Data Address | Bisect the block to isolate the bad address, or disable the job |
| 0x03 | Illegal Data Value | Usually a bad quantity. Reduce block size |
| 0x04 | Server Device Failure | Count as a failure and apply backoff |
| 0x05 | Acknowledge | Long-running command accepted. Poll for completion |
| 0x06 | Server Device Busy | Retry after a short delay (hundreds of ms) |
| 0x0A | Gateway Path Unavailable | Gateway cannot route. Check gateway configuration and downstream port |
| 0x0B | Gateway Target Failed to Respond | Downstream device offline. Treat as device failure |

#### Cost of Failure

A device that never responds costs:

$$T_{fail} = (R+1)\left(T_{req} + T_{timeout}\right)$$

with $R$ retries. **Example:** at 19200 baud with a 1000 ms timeout and $R=3$, one dead device costs $4 \times (4.58+1000) \approx 4.02$ s per attempt. Three dead devices among 20 would add roughly 12 s to every cycle, so a 1 s cycle becomes 13 s. Mitigations:

- Tune the timeout to the measured device response time rather than a default.
- Use $R \le 2$.
- Apply per-device exponential backoff (for example 1, 2, 5, 10, 30, 60 s) and periodically probe the offline device with a cheap request.
- Mark cached values stale or bad quality rather than silently freezing them.

#### Lightweight Health Probes

Rather than polling a full block to test an offline device, use the cheapest valid request: a 1-register read of a known-good address. On serial links, Read Exception Status (0x07) or Diagnostics (0x08, sub-function 0x0000 echo) are options if the device supports them.

#### Noise and CRC Errors

Occasional CRC errors on serial are expected in noisy environments. Track the error *rate* per device. A persistent rate above a small fraction indicates wiring, termination, grounding, or baud-rate problems, and lowering the baud rate is a legitimate fix.

---

### Write Handling

- **Priority:** Writes and commands pre-empt scheduled reads *between* transactions, never mid-transaction.
- **Write on change:** Do not periodically re-write unchanged setpoints. Some devices store parameters in non-volatile memory, where frequent writes can cause wear or delays [Inference: device-dependent].
- **Batch writes:** Use FC16 (up to 123 registers) instead of repeated FC06.
- **Combined transactions:** FC23 (Read/Write Multiple Registers) performs a write and a read in one transaction, which saves a transaction for command-plus-feedback patterns.
- **Verification:** Read back only when the application requires confirmation, since each read-back costs a full transaction.
- **Broadcast:** Use unit 0 only for identical writes to many devices where no acknowledgement is required.

---

### Measurement and Diagnostics

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Cycle time | Time for one full scan | Upper bound on data age for cyclic polling |
| Update-rate jitter | Variation in actual period versus configured | Indicates queueing and overload |
| Bus utilization | $\sum T_{wire}/T_{cycle}$ | Headroom for new devices or faster rates |
| Response time (P50/P95/P99) | Per device and per block | Basis for timeout tuning |
| Timeout and retry rate | Per device | Wiring, device, or configuration health |
| CRC and exception rate | Per device and function | Noise and mapping errors |
| Data age | Now minus value timestamp | Directly measures freshness for consumers |

Tools: a protocol analyzer or RS-485 sniffer for serial timing, Wireshark (display filter `mbtcp`) for Modbus TCP, and master-side logs with per-transaction timestamps. Measure turnaround from the end of the request to the start of the reply, and record it per device model.

---

### Tuning Checklist

1. Inventory every point with its required update rate, then classify into scan classes.
2. Map the readable register ranges and mark unmapped holes.
3. Build coalesced blocks per unit and function code, using the break-even gap for the actual baud rate and turnaround.
4. Cap block size to bound head-of-line blocking for fast and priority traffic.
5. Measure per-device response and turnaround times, then set timeouts to roughly 2–3 times the worst observed.
6. Raise the baud rate (serial) while watching error counters, and reduce USB-serial latency.
7. Compute utilization $U$ and keep margin. Add a second bus, a concurrent TCP connection, or a slower class if $U$ is too high.
8. Implement per-device health tracking with exponential backoff.
9. Put a cache between the poll engine and all consumers.
10. Monitor cycle time, data age, and error rates continuously, and re-tune when devices are added.

### Common Pitfalls

- Default 1 s or longer timeouts with multiple retries, which lets one dead device stall the whole cycle.
- One transaction per tag, which wastes most of the bandwidth on overhead.
- Merging across unmapped registers, causing exception 0x02 on the whole block.
- Assuming a higher baud rate fixes slow polling when turnaround or adapter latency dominates.
- Several independent clients polling the same device or gateway, exhausting connection limits and serial capacity.
- Treating TCP as free of limits, since embedded devices and gateways often have small concurrency and slow processing.
- Splitting related multi-register values across separate transactions, producing inconsistent (torn) readings.
- Serving stale cached values without a quality or timestamp indicator.
- Repeatedly writing setpoints that did not change.

---

**Conclusion**

Modbus polling performance is governed by per-transaction overhead, not just data volume. The highest-leverage techniques, in rough order, are coalescing registers into fewer larger reads, scheduling by required update rate, tuning timeouts and backing off offline devices, and adding parallelism through multiple buses or concurrent TCP connections. Link tuning (baud rate, adapter latency) helps until turnaround dominates. Because device turnaround, block limits, concurrency, and gateway behavior vary by vendor and firmware, treat every number here as a model to be validated by measurement on the real system.

**Related Topics**

- Modbus RTU framing, CRC, and timing parameters in depth
- Modbus TCP connection management, MBAP, and transaction ID handling
- Modbus gateways (TCP/RTU bridges) and serial server configuration
- RS-485 wiring, termination, biasing, and grounding
- Register map design and vendor-specific remapping features
- Data quality, timestamping, and stale-data handling in SCADA drivers
- Protocol alternatives with native publish/subscribe or report-by-exception (OPC UA, MQTT Sparkplug B)
- Modbus/TCP Security (TLS) and its performance implications
- Network and bus monitoring, protocol analyzers, and diagnostics
- Redundant master architectures and failover strategies
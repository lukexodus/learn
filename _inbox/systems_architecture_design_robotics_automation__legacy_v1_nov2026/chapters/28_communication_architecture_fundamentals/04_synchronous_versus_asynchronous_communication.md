## Synchronous versus Asynchronous Communication


### Overview

"Synchronous" and "asynchronous" are overloaded terms in systems architecture. In robotics and automation they are used at **four distinct levels**, and conflating them is a common source of design errors:

| Level | Synchronous means | Asynchronous means |
| --- | --- | --- |
| **Physical / link (signaling)** | Sender and receiver share a clock (explicit clock line, or clock recovered from the data stream) | Each side uses its own clock; framing bits (start/stop) let the receiver resynchronize per character |
| **Medium access / scheduling** | Transmissions occur in pre-planned time slots tied to a global time base (TDMA, cyclic frames) | Transmissions occur on demand, arbitrated at run time (CSMA, priority arbitration) |
| **Interaction / programming model** | The caller blocks until the response arrives (request-response, RPC) | The caller continues; the response is delivered later via callback, future, event, or message (publish-subscribe, queues) |
| **System / control timing** | Producers and consumers are locked to a common cycle with bounded jitter (isochronous, distributed clocks) | Components run on independent clocks and rates; data is exchanged with timestamps and buffering |

A single system uses all four. For example, EtherCAT is synchronous at the scheduling level (cyclic frames, distributed clocks), and ROS 2 topics are asynchronous at the interaction level, though they can run on top of a UART that is asynchronous at the physical level.

**Key Points**

- **Synchronous does not mean blocking**, and **asynchronous does not mean non-deterministic**. A time-triggered bus is synchronous and non-blocking; an asynchronous message queue with bounded depth and priorities can have a provable worst-case latency.
- Synchronous designs buy **determinism and low jitter** at the cost of **rigidity** (fixed schedules, global time, engineering effort).
- Asynchronous designs buy **flexibility, decoupling, and fault isolation** at the cost of **variable latency, buffering, and ordering concerns**.
- Hard real-time inner loops (current, torque, position control, motion interpolation) lean synchronous; supervision, planning, perception, fleet management, and cloud connectivity lean asynchronous.
- The boundary between the two worlds is a design artifact in its own right and needs explicit handling (timestamping, buffering, sample-rate conversion, interpolation).

---

### Level 1: Physical and Link-Layer Signaling

#### Asynchronous Serial (UART, RS-232, RS-485)

No clock line is shared. Each character is framed by a **start bit** (line goes from idle to active), 5-9 data bits, an optional parity bit, and 1-2 **stop bits**. The receiver detects the start edge, then samples each bit at the middle of its nominal bit period using its own local clock (commonly oversampled by 16x).



```
Idle (mark)  Start  D0  D1  D2  D3  D4  D5  D6  D7  Parity  Stop  Idle
    ‾‾‾‾‾‾‾‾‾\____/‾‾‾‾\__/‾‾‾‾\_____/‾‾‾ ... ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
```

**Timing tolerance.** The receiver resynchronizes on every start bit, so accumulated clock error only has to stay small across one frame. For an $N$-bit frame (start + data + parity + stop), the last bit must still be sampled inside its bit window, giving a rough bound on the total relative clock mismatch $\epsilon$:

$$|\epsilon|\cdot N < \frac{1}{2}\ \text{bit}\ \Rightarrow\ |\epsilon| < \frac{1}{2N}$$

For a common 8N1 frame ($N=10$) this gives about $\pm5\%$ in theory. Real designs budget far less (typically 1-2% total) to leave margin for sampling jitter and edge distortion.

**Efficiency.** For 8N1 framing, 8 of every 10 transmitted bits are payload:

$$\eta_{async}=\frac{8}{10}=80\%$$

Higher-level protocols add their own headers, checksums, and inter-frame gaps, so the effective throughput is lower.

#### Synchronous Serial

A clock is transmitted alongside data (SPI, I²C) or **embedded in the data** and recovered by the receiver (Manchester encoding, 8b/10b, 64b/66b with scrambling, Ethernet PHYs).

| Interface | Clocking | Notes |
| --- | --- | --- |
| SPI | Dedicated SCLK from master; data sampled on a defined edge (CPOL/CPHA modes 0-3) | High speed, no framing overhead, master-driven |
| I²C | Shared SCL driven by master (with clock stretching by slaves); open-drain | Multi-master capable, lower speed, address-based |
| Manchester / differential Manchester | Clock recovered from guaranteed mid-bit transitions | Costs 2x bandwidth relative to NRZ for a self-clocking property |
| 8b/10b and 64b/66b | Clock data recovery (CDR) PLL locks to transition density | Line coding bounds run length so CDR stays locked |
| Serial absolute encoder links (e.g., SSI, BiSS-C) | Master supplies clock; encoder returns data synchronous to it | Position sampled and shifted out on a defined clock edge |

**Clock recovery** is performed by a PLL or digital CDR. A line code that guarantees a minimum transition density (bounded run length) is what makes a *self-clocking* physical layer possible, even though no separate clock wire exists.

**Mixed case.** CAN is often described as asynchronous because there is no clock line, but the controller **hard-synchronizes** on the start-of-frame edge and **resynchronizes** on later recessive-to-dominant edges within the frame, using programmable segments (Sync, Prop, Phase 1, Phase 2) and a resynchronization jump width (SJW). It is better classified as *asynchronous at the message level with bit-level synchronization*.

---

### Level 2: Medium Access and Scheduling

#### Time-Triggered (Synchronous) Access

All nodes share a **global time base** and a **pre-computed schedule** that assigns each transmission a fixed slot within a repeating cycle.

- **Strengths**: deterministic latency, near-zero jitter, collision-free, easy to prove worst-case timing, natural fit for periodic control loops.
- **Weaknesses**: unused slots are wasted (bandwidth reserved for events that may not occur), schedule must be re-engineered when the system changes, requires accurate clock synchronization, poor fit for sporadic traffic.
- **Examples**: TTEthernet, TSN with IEEE 802.1Qbv time-aware shaper, PROFINET IRT, SERCOS III, POWERLINK (managed cycle with isochronous and asynchronous phases), FlexRay static segment, TTCAN, EtherCAT with distributed clocks.

#### Event-Triggered (Asynchronous) Access

Any node may transmit when it has data; contention is resolved at run time.

- **CAN**: non-destructive bitwise arbitration on the identifier (lower ID wins). A message's worst-case latency is bounded, but depends on higher-priority traffic, so it must be computed by **response-time analysis**.
- **CSMA/CD and switched Ethernet**: shared media uses collision detection and backoff (non-deterministic); switched full-duplex Ethernet has no collisions but queues frames at egress ports, so latency depends on other traffic. Strict-priority queues (IEEE 802.1p) reduce but do not eliminate interference.
- **Wi-Fi (CSMA/CA)** and other contention-based wireless links have probabilistic access delay.

#### Hybrid Cycles

Most industrial buses split each cycle into a **synchronous (isochronous) phase** for hard real-time data and an **asynchronous phase** for configuration, diagnostics, and acyclic traffic. FlexRay (static + dynamic segment), POWERLINK (isochronous + asynchronous phase), and TSN (scheduled windows plus best-effort gaps) all follow this pattern.

#### Response-Time Analysis for Event-Triggered Buses

For classical CAN, the worst-case response time of message $m$ with transmission time $C_m$, period $T_j$ of each higher-priority message $j \in hp(m)$, blocking time $B_m$ (longest lower-priority frame already on the bus), and queuing jitter $J_j$ is found by iterating:

$$w_m^{(n+1)}=B_m+\sum_{j\in hp(m)}\left\lceil\frac{w_m^{(n)}+J_j+\tau_{bit}}{T_j}\right\rceil C_j$$



$$R_m=J_m+w_m+C_m$$

The iteration starts at $w_m^{(0)}=B_m$ and stops when it converges; the message is schedulable if $R_m\le D_m$ (its deadline). This is the standard formulation from the corrected Davis et al. CAN analysis; verify the exact form against the publication you rely on.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img" aria-label="Time-Triggered versus Event-Triggered Medium Access (svg_diagram)">
<title>Time-Triggered versus Event-Triggered Medium Access (svg_diagram)</title>
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Time-Triggered versus Event-Triggered Medium Access (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#222222">

<text x="40" y="62" font-weight="bold">Time-triggered (synchronous): fixed slots in a repeating cycle</text>
<line x1="40" y1="170" x2="860" y2="170" stroke="#555555" stroke-width="1.5" />
<g stroke="#1f4e79" stroke-width="1.5">
<rect x="40" y="90" width="80" height="60" fill="#4a90d9" />
<rect x="120" y="90" width="80" height="60" fill="#e8a33d" />
<rect x="200" y="90" width="80" height="60" fill="#7bc47f" />
<rect x="280" y="90" width="80" height="60" fill="#cfcfcf" />
<rect x="360" y="90" width="80" height="60" fill="#4a90d9" />
<rect x="440" y="90" width="80" height="60" fill="#e8a33d" />
<rect x="520" y="90" width="80" height="60" fill="#7bc47f" />
<rect x="600" y="90" width="80" height="60" fill="#cfcfcf" />
<rect x="680" y="90" width="80" height="60" fill="#4a90d9" />
<rect x="760" y="90" width="80" height="60" fill="#e8a33d" />
</g>
<g text-anchor="middle">
<text x="80" y="125">Node A</text>
<text x="160" y="125">Node B</text>
<text x="240" y="125">Node C</text>
<text x="320" y="125">idle</text>
<text x="400" y="125">Node A</text>
<text x="480" y="125">Node B</text>
<text x="560" y="125">Node C</text>
<text x="640" y="125">idle</text>
<text x="720" y="125">Node A</text>
<text x="800" y="125">Node B</text>
</g>
<line x1="40" y1="82" x2="360" y2="82" stroke="#222222" stroke-width="1" />
<text x="200" y="78" text-anchor="middle">cycle (period T)</text>
<text x="40" y="190">Slot positions never change; unused slots (idle) are wasted but timing is fully predictable.</text>



```

<text x="40" y="236" font-weight="bold">Event-triggered (asynchronous): transmit on demand, arbitrate at run time</text>
<line x1="40" y1="330" x2="860" y2="330" stroke="#555555" stroke-width="1.5" />
<g stroke="#1f4e79" stroke-width="1.5">
  <rect x="70" y="262" width="60" height="50" fill="#4a90d9" />
  <rect x="130" y="262" width="110" height="50" fill="#7bc47f" />
  <rect x="360" y="262" width="60" height="50" fill="#e8a33d" />
  <rect x="420" y="262" width="60" height="50" fill="#4a90d9" />
  <rect x="480" y="262" width="80" height="50" fill="#7bc47f" />
  <rect x="690" y="262" width="60" height="50" fill="#e8a33d" />
</g>
<g text-anchor="middle">
  <text x="100" y="292">A</text>
  <text x="185" y="292">C</text>
  <text x="390" y="292">B</text>
  <text x="450" y="292">A</text>
  <text x="520" y="292">C</text>
  <text x="720" y="292">B</text>
</g>
<text x="40" y="350">Bandwidth is used only when needed, but each frame's latency depends on competing traffic.</text>
```

</g>
</svg>

---

### Level 3: Interaction Models

#### Synchronous Interaction

The caller sends a request and **blocks** (or is logically coupled) until the reply arrives.

- **Patterns**: RPC, ROS 2 services called with a blocking wait, Modbus request-response, CANopen SDO transfers, OPC UA Read/Write/Call, HTTP/REST calls, Remote I/O reads.
- **Strengths**: simple control flow, natural error propagation (the reply or timeout tells the caller the outcome), easy to reason about ordering.
- **Weaknesses**: the caller's latency is the sum of network latency and server processing time; a slow or failed server stalls the caller; **cascading blocking** can propagate through call chains; blocking inside a real-time control loop is dangerous.

**Timeout design.** A blocking call must always carry a timeout. A reasonable engineering approach is to set the timeout from measured tail latency plus margin:

$$t_{timeout}\ge t_{p99.9}+t_{margin}$$

and to define the fallback behavior (safe state, retry with backoff, degrade) before choosing the number. The correct value is application-specific.

#### Asynchronous Interaction

The sender hands the message to a transport or queue and **continues immediately**. The result, if any, arrives later.

- **Patterns**:
  - **Publish-subscribe** (ROS 2 topics, DDS, MQTT, OPC UA PubSub): producers and consumers are decoupled in time, space, and identity.
  - **Message queues** (AMQP, MQTT with queued sessions, Kafka-style logs): durable buffering between producer and consumer.
  - **Futures / promises / callbacks** (C++ `std::future`, ROS 2 `async_send_request`, `asyncio`).
  - **Actions** (ROS 2 actions): goal submission returns immediately; feedback streams while running; the result arrives later; cancellation is supported.
  - **Fire-and-forget commands** and **event notification** (interrupts, CANopen PDO event-driven transmission).
- **Strengths**: decoupling, parallelism, tolerance of slow consumers, natural fit for events and long-running operations, enables fan-out.
- **Weaknesses**: ordering and delivery guarantees must be designed, correlating requests to responses needs identifiers, debugging is harder (no single call stack), buffers can overflow or add hidden latency.

#### Comparison

| Aspect | Synchronous interaction | Asynchronous interaction |
| --- | --- | --- |
| Coupling | Tight (temporal and usually identity) | Loose (temporal; often identity too) |
| Failure behavior | Caller sees failure/timeout directly | Failure may be silent unless acknowledged or monitored |
| Latency to caller | Round-trip plus processing | Send cost only; result later |
| Back-pressure | Implicit (caller waits) | Must be explicit (queue depth, QoS, drop policy) |
| Ordering | Naturally sequential per caller | Must be specified (FIFO per topic, sequence numbers) |
| Typical use | Configuration, parameter get/set, one-shot queries | Sensor streams, events, long tasks, telemetry |
| Real-time suitability | Poor inside hard real-time loops | Good, if buffers and priorities are bounded |

```mermaid
sequenceDiagram
    participant C as Client (Planner)
    participant S as Server (Gripper Driver)
    Note over C,S: Synchronous request-response (caller blocked)
    C->>S: GetStatus request
    activate C
    S-->>C: Status reply
    deactivate C
    Note over C,S: Asynchronous action (caller continues)
    C->>S: SendGoal(close_gripper)
    S-->>C: Goal accepted (immediate)
    Note over C: Planner continues other work
    S-->>C: Feedback (force 10 N)
    S-->>C: Feedback (force 25 N)
    S-->>C: Result (success)
```

#### Asynchronous Messaging Hazards and Controls

| Hazard | Cause | Control |
| --- | --- | --- |
| Unbounded latency growth | Queue fills when consumer is slower than producer | Bounded queues, QoS depth, drop-oldest for sensor streams, back-pressure for commands |
| Stale data | Consumer processes old samples after a stall | Timestamps and freshness checks (deadline or lifespan QoS) |
| Lost messages | Best-effort transport, overflow | Acknowledged/reliable delivery, retransmission, sequence-number gap detection |
| Duplicate delivery | Retransmission, at-least-once semantics | Idempotent handlers, deduplication by ID |
| Reordering | Multipath, multiple publishers, retries | Sequence numbers, single-writer topics, ordered transports |
| Priority inversion | Low-priority messages blocking high-priority ones in shared queues | Priority queues, separate channels per criticality, real-time executors |
| Orphaned requests | Server dies after accepting work | Heartbeats/liveliness, action timeouts, supervisory watchdogs |

---

### Level 4: System-Level Timing

#### Synchronous (Isochronous, Clock-Locked) Systems

Producers and consumers are locked to a **common time base**, so that sampling, communication, and actuation occur at deterministic phases of each control cycle.

- **Distributed clocks (EtherCAT)**: the reference clock in the first DC-capable slave timestamps frame propagation; each slave computes its offset and propagation delay and adjusts its local time, so SYNC events fire across devices within a small jitter (commonly well under 1 µs in typical deployments; actual figures depend on hardware and topology).
- **IEEE 1588 PTP and IEEE 802.1AS (gPTP)**: boundary or transparent clocks and hardware timestamping synchronize network devices to a grandmaster.
- **Isochronous motion control**: drives sample feedback and apply new setpoints at the same instant each cycle, which is essential for coordinated multi-axis interpolation (e.g., electronic gearing, CNC contouring).

**Clock offset estimation (PTP).** With timestamps $t_1$ (Sync sent by master), $t_2$ (Sync received by slave), $t_3$ (Delay_Req sent by slave), $t_4$ (Delay_Req received by master), and assuming a symmetric path:

$$\text{offset}=\frac{(t_2-t_1)-(t_4-t_3)}{2}\qquad \text{delay}=\frac{(t_2-t_1)+(t_4-t_3)}{2}$$

Path asymmetry produces an offset error equal to half the asymmetry, which PTP alone cannot detect.

**Drift accumulation.** Two free-running oscillators with a relative frequency error $\delta$ (in ppm) diverge by:

$$\Delta t = \delta\cdot 10^{-6}\cdot t$$

At $\delta=50$ ppm, the clocks drift 50 µs per second. After 20 ms the error is 1 µs, so an unsynchronized 1 kHz control loop on two nodes would slip by 50 ns every millisecond cycle, and the phase relationship between their samples would wander continuously.

#### Asynchronous (Independent-Clock) Systems

Components run at their own rates (camera at 30 Hz, lidar at 10 Hz, IMU at 400 Hz, planner at 5 Hz), with no common cycle. Data is related through **timestamps**, and consumers cope with the mismatch.

Techniques:

- **Timestamping at the source** (hardware timestamps preferred), not at arrival. A message's arrival time includes variable transport delay and is a poor substitute for the measurement time.
- **Buffering and interpolation**: look up transforms or states at the sensor's capture time (e.g., a transform buffer in ROS 2 with timestamped lookups).
- **Approximate-time synchronization**: pair messages whose timestamps fall within a tolerance (ROS `message_filters` `ApproximateTimeSynchronizer`, ExactTime policy for identical stamps).
- **Sample-rate conversion**: hold, decimate, or interpolate between rates.
- **State estimation**: Kalman-type filters with delayed-measurement handling process out-of-sequence measurements with their true timestamps.

#### Control Performance Impact

For a sampled-data control loop, communication delay $\tau$ and jitter reduce phase margin. A pure delay contributes a phase lag that grows linearly with frequency:

$$\phi_{delay}(\omega)=-\omega\tau\ \text{(radians)}$$

At the gain crossover frequency $\omega_c$, the phase margin lost to delay is $\omega_c\tau$. For a loop with $\omega_c = 2\pi\cdot 100\ \text{rad/s}$ and $\tau = 1\ \text{ms}$, the loss is $0.628\ \text{rad}\approx 36^\circ$, which can destabilize a loop designed with a 45° margin. Variable delay (jitter) additionally modulates the loop and can excite instability even when the mean delay is acceptable. This is the quantitative reason fast inner loops use synchronous, low-jitter communication, or are closed locally inside the drive.

---

### Determinism, Latency, and Jitter

**Latency decomposition** for one message:

$$T_{total}=T_{proc,tx}+T_{queue}+T_{ser}+T_{prop}+T_{switch}+T_{proc,rx}$$

| Term | Synchronous / scheduled | Asynchronous / event-driven |
| --- | --- | --- |
| Queuing $T_{queue}$ | Fixed by schedule (waiting for slot) | Variable, depends on contention |
| Processing $T_{proc}$ | Bounded by cycle design | Variable (OS scheduling, interrupts, GC) |
| Jitter | Sub-microsecond to microseconds with hardware support | Microseconds to tens of milliseconds (software stacks) |

**Jitter** is the variation of latency, commonly measured as peak-to-peak or standard deviation of the inter-arrival interval:

$$J_{pp}=\max_i(T_i)-\min_i(T_i)$$

Synchronous designs control $T_{queue}$ by construction. Asynchronous designs must **bound** it using priorities, shaping, bounded queues, and admission control, and then verify the bound with analysis or measurement.

A frequent mistake is to measure only **average latency**. Hard real-time design depends on the **worst case** (and tail percentiles for soft real-time), so latency histograms with p99, p99.9, and maximum values are the relevant evidence.

---

### Mapping to Robotics and Automation Technologies

| Technology | Scheduling | Interaction | Notes |
| --- | --- | --- | --- |
| EtherCAT (cyclic PDO) | Synchronous, with DC | Cyclic process data | Distributed clocks give isochronous sampling and actuation; acyclic mailbox (CoE) for configuration |
| PROFINET RT / IRT | RT: priority-based; IRT: scheduled time slots | Cyclic IO plus acyclic records | IRT requires topology-aware engineering |
| TSN (802.1Qbv/Qbu/CB) | Scheduled windows plus best-effort | Mixed | Converges real-time and IT traffic on one network |
| CANopen | Event-triggered (arbitration); SYNC object makes PDOs synchronous | PDO (async or sync), SDO (sync request-response) | SYNC message gives time-aligned sampling across nodes |
| FlexRay | Static (time-triggered) plus dynamic (event-triggered) segments | Cyclic | Automotive heritage, used in some mechatronics |
| Modbus RTU/TCP | Master-initiated polling | Synchronous request-response | Simple, deterministic only through master discipline |
| ROS 2 / DDS topics | Event-driven, QoS-governed | Asynchronous publish-subscribe | Real-time behavior depends on executor, OS, and QoS |
| ROS 2 services | Event-driven | Request-response (callers should use async clients) | Blocking inside callbacks can deadlock a single-threaded executor |
| ROS 2 actions | Event-driven | Asynchronous goal/feedback/result | Suited to long-running tasks |
| MQTT | Event-driven via broker | Asynchronous publish-subscribe | QoS 0/1/2 trade delivery guarantees for overhead |
| OPC UA client-server | Event-driven | Synchronous or async services | Subscriptions and monitored items give asynchronous data change notification |
| OPC UA PubSub over TSN | Scheduled | Asynchronous publish-subscribe, deterministic transport | Combines decoupled model with scheduled transport |
| REST / gRPC | Event-driven | Synchronous (blocking or async client) | gRPC also supports streaming |
| Wi-Fi / 5G | Contention or scheduled grants | Any | Latency tails depend on radio conditions |

Behavior varies with vendor firmware, middleware version, and configuration, so verify the figures against product documentation and measure on the target system.

#### CANopen Synchronous versus Asynchronous PDOs

CANopen's PDO transmission types illustrate both models within one protocol:

| Transmission type | Behavior |
| --- | --- |
| Synchronous (acyclic) | PDO sent in response to a SYNC only if an event occurred |
| Synchronous (cyclic) | PDO sent every $n$-th SYNC message |
| Asynchronous (event-driven) | PDO sent when the application value changes, or on an event timer |
| RTR-only | PDO sent only when requested by a remote frame (rarely used on modern stacks) |

A common pattern is to put feedback that must be aligned across axes (positions) on synchronous PDOs, and put sporadic status and alarms on asynchronous PDOs.

---

### Reliability and Failure Semantics

**Delivery guarantees** are a separate dimension from sync/async but interact with it:

| Semantics | Meaning | Typical mechanism | Typical use |
| --- | --- | --- | --- |
| At-most-once | May lose, never duplicates | Best-effort UDP, MQTT QoS 0, DDS best-effort | High-rate sensor streams where the newest sample supersedes the old |
| At-least-once | Never loses (if sender persists), may duplicate | Acknowledgment plus retransmission (MQTT QoS 1, DDS reliable) | Commands with idempotent handlers |
| Exactly-once (effectively) | No loss, no duplicates | Deduplication on top of at-least-once (MQTT QoS 2 handshake, idempotency keys) | Billing-like events, non-idempotent actions |

**Real-time cyclic data** usually uses *at-most-once with freshness monitoring*: a lost frame is not retransmitted because a newer one arrives next cycle. Control layers detect missing frames through **watchdogs** and **sequence counters** and then enter a defined degraded or safe state.

**Safety communication** (PROFIsafe, CIP Safety, FSoE) follows the **black channel** principle. The safety layer adds sequence numbers, timeouts, CRCs, and connection authentication so it can detect corruption, loss, repetition, insertion, wrong sequence, and excessive delay in a transport that is itself not trusted. The transport may be synchronous or asynchronous; the safety layer's own watchdog timing governs whether the safe function can remain available.

---

### Practical Examples

**Example 1: Blocking versus Non-Blocking Requests in Python**

The program compares sequential blocking calls with concurrent asynchronous calls to three simulated devices. Each device takes a different time to answer.

```python
import asyncio
import time

DEVICES = {"gripper": 0.20, "camera": 0.35, "force_sensor": 0.10}  # reply time, seconds

def query_blocking(name: str, delay: float) -> str:
    time.sleep(delay)                 # caller is blocked for the whole reply time
    return f"{name}: ok"

async def query_async(name: str, delay: float) -> str:
    await asyncio.sleep(delay)        # caller yields; other queries proceed
    return f"{name}: ok"

def run_sync() -> float:
    start = time.perf_counter()
    for name, delay in DEVICES.items():
        query_blocking(name, delay)
    return time.perf_counter() - start

async def run_async() -> float:
    start = time.perf_counter()
    await asyncio.gather(*(query_async(n, d) for n, d in DEVICES.items()))
    return time.perf_counter() - start

if __name__ == "__main__":
    t_sync = run_sync()
    t_async = asyncio.run(run_async())
    print(f"sequential blocking : {t_sync:.2f} s  (sum of delays = {sum(DEVICES.values()):.2f} s)")
    print(f"concurrent async    : {t_async:.2f} s  (max delay      = {max(DEVICES.values()):.2f} s)")
```

**Output** (approximate; exact timings vary with scheduler overhead)



```
sequential blocking : 0.65 s  (sum of delays = 0.65 s)
concurrent async    : 0.35 s  (max delay      = 0.35 s)
```

Blocking latency is the **sum** of the individual delays; concurrent asynchronous latency is the **maximum**. This gain applies to I/O-bound waiting. It does not make the devices answer faster, and asynchronous code still needs timeouts and error handling for each call.

**Example 2: Bounded Asynchronous Queue with Drop-Oldest Policy**

A sensor producer is faster than its consumer. A bounded queue that discards the oldest entry keeps latency bounded and the data fresh, which is the standard "keep last N" behavior for sensor streams.

```python
from collections import deque
import time

class LatestQueue:
    """Bounded queue that overwrites the oldest item when full (keep-last-N)."""
    def __init__(self, depth: int):
        self._q = deque(maxlen=depth)
        self.dropped = 0

    def push(self, item) -> None:
        if len(self._q) == self._q.maxlen:
            self.dropped += 1         # deque(maxlen=...) discards the oldest automatically
        self._q.append(item)

    def pop(self):
        return self._q.popleft() if self._q else None

q = LatestQueue(depth=3)
PRODUCER_HZ, CONSUMER_HZ, DURATION_S = 100, 40, 1.0

produced = consumed = 0
max_age_ms = 0.0
t_next_consume = 0.0
for k in range(int(PRODUCER_HZ * DURATION_S)):
    now = k / PRODUCER_HZ
    q.push(now)                       # message carries its capture timestamp
    produced += 1
    if now >= t_next_consume:
        stamp = q.pop()
        if stamp is not None:
            consumed += 1
            max_age_ms = max(max_age_ms, (now - stamp) * 1000)
        t_next_consume += 1 / CONSUMER_HZ

print(f"produced={produced} consumed={consumed} dropped={q.dropped}")
print(f"max message age at consumption: {max_age_ms:.1f} ms (bounded by depth/producer rate)")
```

**Output**



```
produced=100 consumed=40 dropped=57
max message age at consumption: 20.0 ms (bounded by depth/producer rate)
```

The queue depth of 3 at 100 Hz bounds the worst-case age of a consumed message to roughly $\text{depth}/f_{producer}=30$ ms (the run above shows 20 ms for this particular sample schedule). Without the bound, the backlog and latency would grow without limit. For command streams where loss is unacceptable, use back-pressure or acknowledged delivery instead of dropping.

**Example 3: Approximate-Time Synchronization of Asynchronous Streams**

Two sensors publish at different rates with independent clocks. The matcher pairs each camera frame with the nearest IMU sample within a tolerance, which is the core idea behind approximate-time policies.

```python
import bisect

def match_nearest(camera_stamps, imu_stamps, tolerance):
    """Pair each camera stamp with the nearest IMU stamp within `tolerance` seconds."""
    pairs = []
    for c in camera_stamps:
        i = bisect.bisect_left(imu_stamps, c)
        candidates = imu_stamps[max(0, i - 1): i + 1]
        if not candidates:
            continue
        best = min(candidates, key=lambda s: abs(s - c))
        if abs(best - c) <= tolerance:
            pairs.append((c, best, best - c))
    return pairs

camera = [0.000, 0.033, 0.067, 0.100, 0.133]               # ~30 Hz
imu    = [round(0.0025 * k + 0.0011, 4) for k in range(60)]  # 400 Hz, offset clock

for c, m, dt in match_nearest(camera, imu, tolerance=0.003):
    print(f"camera {c:.3f}  imu {m:.4f}  skew {dt * 1000:+.2f} ms")
```

**Output**



```
camera 0.000  imu 0.0011  skew +1.10 ms
camera 0.033  imu 0.0336  skew +0.60 ms
camera 0.067  imu 0.0661  skew -0.90 ms
camera 0.100  imu 0.1011  skew +1.10 ms
camera 0.133  imu 0.1336  skew +0.60 ms
```

The residual skew is bounded by half the faster stream's period (here 1.25 ms) plus any clock offset. When the skew matters for accuracy (e.g., sensor fusion at high speed), interpolate the faster stream to the exact capture time instead of using the nearest sample, and use hardware timestamps with a synchronized clock to remove the offset term.

**Example 4: ROS 2 Synchronous versus Asynchronous Service Call**

A blocking wait on a service future inside a callback can deadlock a single-threaded executor, because the executor cannot process the reply while it is waiting inside the callback.

```python
import rclpy
from rclpy.node import Node
from std_srvs.srv import Trigger

class Caller(Node):
    def __init__(self):
        super().__init__("caller")
        self.client = self.create_client(Trigger, "gripper/home")
        self.timer = self.create_timer(1.0, self.on_timer)
        self.pending = None

    def on_timer(self):
        # Non-blocking pattern: send the request, attach a done-callback, return immediately.
        if self.pending is not None and not self.pending.done():
            return                                   # previous request still outstanding
        if not self.client.service_is_ready():
            self.get_logger().warn("service not available")
            return
        self.pending = self.client.call_async(Trigger.Request())
        self.pending.add_done_callback(self.on_response)

    def on_response(self, future):
        result = future.result()
        self.get_logger().info(f"homing: success={result.success} msg='{result.message}'")

def main():
    rclpy.init()
    rclpy.spin(Caller())

if __name__ == "__main__":
    main()
```

A blocking call such as `rclpy.spin_until_future_complete(self, future)` inside a callback of the same node (spinning on the same executor) is the typical cause of deadlock. If a synchronous style is required, call from a separate thread, use a multi-threaded executor with a reentrant callback group, or structure the logic as a state machine driven by the done-callbacks (behavior may vary by ROS 2 distribution and client library).

**Example 5: Phase Margin Lost to Communication Delay**

```python
import math

def phase_loss_deg(crossover_hz: float, delay_s: float) -> float:
    """Phase lag (degrees) contributed by a pure delay at the gain-crossover frequency."""
    return math.degrees(2 * math.pi * crossover_hz * delay_s)

for fc in (10, 50, 100, 200):
    row = "  ".join(f"tau={t*1e3:>4.1f} ms: {phase_loss_deg(fc, t):>6.1f} deg"
                    for t in (0.1e-3, 1e-3, 5e-3))
    print(f"crossover {fc:>3} Hz -> {row}")
```

**Output**



```
crossover  10 Hz -> tau= 0.1 ms:    0.4 deg  tau= 1.0 ms:    3.6 deg  tau= 5.0 ms:   18.0 deg
crossover  50 Hz -> tau= 0.1 ms:    1.8 deg  tau= 1.0 ms:   18.0 deg  tau= 5.0 ms:   90.0 deg
crossover 100 Hz -> tau= 0.1 ms:    3.6 deg  tau= 1.0 ms:   36.0 deg  tau= 5.0 ms:  180.0 deg
crossover 200 Hz -> tau= 0.1 ms:    7.2 deg  tau= 1.0 ms:   72.0 deg  tau= 5.0 ms:  360.0 deg
```

A 100 Hz crossover tolerates sub-millisecond delay but not 5 ms of event-driven latency and jitter. A 10 Hz outer loop (e.g., a path planner) tolerates both easily, which is why outer loops can run over asynchronous middleware while inner loops cannot.

---

### Architectural Patterns

#### Layered Timing Domains

Separate the system into **timing domains** and define explicit interfaces between them:

```mermaid
flowchart TD
    subgraph D1["Domain 1: Hard real-time, synchronous (50 us - 1 ms)"]
        CUR["Current / torque loop (in drive)"]
        POS["Position / velocity loop"]
        MOT["Motion interpolation + cyclic fieldbus"]
    end
    subgraph D2["Domain 2: Soft real-time, scheduled or prioritized (1 - 50 ms)"]
        TRAJ["Trajectory generation"]
        SAF["Safety supervision"]
        EST["State estimation"]
    end
    subgraph D3["Domain 3: Asynchronous, best-effort (50 ms and slower)"]
        PLAN["Planning / task allocation"]
        PERC["Perception pipelines"]
        FLEET["Fleet manager / cloud / UI"]
    end
    FLEET -->|"async pub-sub / actions"| PLAN
    PLAN -->|"async goals"| TRAJ
    PERC -->|"timestamped streams"| EST
    EST -->|"bounded queue"| TRAJ
    TRAJ -->|"setpoint buffer"| MOT
    MOT -->|"cyclic sync frames"| POS
    POS --> CUR
    SAF -.->|"watchdog / STO"| MOT
```

#### Pattern Catalogue

| Pattern | Description | Typical use |
| --- | --- | --- |
| **Cyclic synchronous setpoints** | Controller writes setpoints and reads feedback each bus cycle (e.g., CiA 402 cyclic synchronous position/velocity/torque modes) | Multi-axis servo coordination |
| **Setpoint buffer / trajectory streaming** | Asynchronous producer fills a buffer; synchronous consumer drains it at a fixed rate with interpolation | Bridging planner and servo loop |
| **Command with acknowledgment** | Asynchronous command carries an ID; the receiver acknowledges; the sender retries on timeout | Mode changes, tool commands |
| **Heartbeat / watchdog** | Periodic message proves liveness; absence triggers a safe state | Safety, fieldbus supervision |
| **Latest-value cache (blackboard)** | Consumers read the newest value without blocking the producer | Sensor data used by slower tasks |
| **Event sourcing / log** | Append-only ordered log of events consumed asynchronously | Fleet telemetry, auditing |
| **Request-reply over async transport** | Correlation IDs plus reply topics emulate RPC on a pub-sub bus | Brokered cloud-to-robot commands |
| **Sync-async bridge** | Gateway adapts a scheduled fieldbus to an event-driven middleware, timestamping and decimating data | EtherCAT master publishing to ROS 2 |

---

### Design Guidance

**Decision criteria**

1. **Control-loop bandwidth**: if the loop crossover frequency times the tolerable jitter yields only a few degrees of phase lag, communication must be synchronous or closed locally.
2. **Traffic nature**: periodic with fixed period suits scheduling; sporadic or bursty suits event triggering; mixed suits a hybrid cycle.
3. **Number of changing participants**: dynamic systems (plug-and-play tools, mobile robots joining a fleet) favor asynchronous discovery and publish-subscribe, because static schedules are expensive to regenerate.
4. **Fault containment**: asynchronous decoupling stops a slow consumer from stalling a producer; synchronous designs need explicit watchdogs because a missed slot is the only signal.
5. **Verification effort**: a time-triggered schedule is easier to verify offline; an event-triggered system requires response-time analysis or exhaustive measurement.
6. **Safety classification**: place safety-relevant functions on channels with defined timeout monitoring and independent of best-effort traffic.

**Rules of thumb**

- Close the fastest loops as locally as possible; communicate setpoints, not raw feedback, across the network.
- Never block in a real-time thread on a network call.
- Always attach a timestamp (source time) and a sequence number to asynchronous streams.
- Bound every queue and decide the overflow policy per data type: drop-oldest for sensor streams, back-pressure or reject for commands.
- Specify deadlines and liveliness so the system detects an asynchronous producer that has silently stopped.
- Treat the sync-async boundary as a component with its own design, test, and monitoring.

---

### Common Pitfalls

- **Treating "asynchronous" as "fast"**: asynchronous I/O improves concurrency, not per-message latency.
- **Blocking calls inside callbacks**: single-threaded executors deadlock waiting for replies they cannot process.
- **Unbounded queues**: hide overload until memory is exhausted or latency becomes unacceptable.
- **Arrival-time timestamps**: variable transport delay corrupts sensor fusion; stamp at the source.
- **Assuming ordering across topics**: independent topics have no global order guarantee.
- **Retries without idempotency**: duplicated commands (e.g., "move 100 mm relative") execute twice.
- **Clock domain mix-ups**: mixing wall-clock, monotonic, and PTP time produces jumps (NTP step adjustments) or offsets; use a monotonic clock for intervals and a synchronized clock for cross-device timestamps.
- **Over-synchronizing**: forcing every subsystem into a global cycle raises engineering cost and propagates the failure of one node to all.
- **Ignoring OS jitter**: a synchronous bus with a non-real-time operating system on the master loses determinism in software (use PREEMPT_RT, CPU isolation, or a dedicated real-time core).
- **Unmonitored asynchronous links**: without heartbeats or deadline monitoring, a dead publisher looks identical to a quiet one.

---

**Conclusion**

Synchronous versus asynchronous is not a single binary choice but a decision made independently at the signaling, medium-access, interaction, and system-timing levels. Synchronous mechanisms (shared clocks, scheduled slots, isochronous cycles) deliver the low, predictable jitter that fast control loops require, at the cost of rigidity and engineering effort. Asynchronous mechanisms (event triggering, publish-subscribe, queues, futures) deliver decoupling, flexibility, and fault isolation, at the cost of variable latency and the need to design buffering, ordering, delivery guarantees, and liveness monitoring explicitly. Robust robotic architectures partition the system into timing domains, keep hard real-time loops synchronous and local, run planning and perception asynchronously with timestamps and bounded queues, and treat the interfaces between these domains as first-class design elements verified by worst-case analysis and measurement.

**Related Topics**

- Real-time operating systems and executor design (PREEMPT_RT, ROS 2 executors, CPU isolation)
- Clock synchronization (IEEE 1588 PTP, 802.1AS gPTP, EtherCAT distributed clocks)
- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1CB, 802.1Qci)
- CAN/CANopen scheduling and worst-case response-time analysis
- DDS QoS policies (reliability, deadline, lifespan, history, liveliness)
- Publish-subscribe, message queue, and event-sourcing architectures
- Latency, jitter, and determinism measurement methodology
- Sensor fusion with out-of-sequence and delayed measurements
- Networked control systems and delay-tolerant controller design
- Safety communication and the black channel principle (PROFIsafe, CIP Safety, FSoE)
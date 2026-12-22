## Cyclic vs Acyclic Fieldbus Services


### Overview

Fieldbus traffic falls into two fundamental service patterns:

- **Cyclic services** exchange a fixed set of data at a fixed period, whether or not the values have changed. They carry the process data that closed-loop control depends on, such as sensor inputs, actuator outputs and drive setpoints. The timing is predictable and the transfer needs no per-message request from the application.
- **Acyclic services** exchange data only when something asks for it or something happens. They carry parameters, diagnostics, alarms, identification data, firmware and recipes. The timing is event-driven, the data can be large, and each transfer is usually confirmed.

Every fieldbus must serve both patterns on one shared medium. The central engineering problem is to guarantee that cyclic traffic always meets its deadlines while acyclic traffic still gets enough bandwidth to make progress. Different protocols solve this with different cycle structures, but the underlying trade-offs are the same. Service names, parameter ranges and exact behavior vary by protocol, edition and vendor implementation, so figures below are typical or illustrative unless stated otherwise.

### Terminology Refresher

- **Cycle time ($T_{cycle}$):** the period at which a master or scheduler repeats its communication schedule.
- **Update time ($T_{upd}$):** the interval at which one particular device's data is refreshed. It can equal the cycle time or be a multiple of it.
- **Process image:** a memory area in the controller (and in the device) that holds the latest copy of input and output data. Cyclic services keep the process image up to date.
- **Producer/consumer (publisher/subscriber):** a model in which one node sends data once and any number of nodes receive it, without a per-consumer request.
- **Confirmed service:** a service with a request and a response, so the initiator learns whether the operation succeeded. An **unconfirmed service** sends data with no response.
- **Watchdog (time-out supervision):** a timer in a consumer that expects fresh data within a limit and triggers a defined reaction (for example, outputs go to a safe state) when it expires.
- **Jitter:** the variation of the actual update interval from its nominal value.
- **Segmentation:** splitting a large data block into several smaller messages that are sent over successive cycles.

### Cycle Structure

Most fieldbus protocols divide each cycle into phases. Cyclic data has first claim on the time, and acyclic traffic uses the remainder.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Cycle Structure with Cyclic and Acyclic Phases (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cycle Structure with Cyclic and Acyclic Phases (svg_diagram)</text>
<rect x="40" y="60" width="30" height="64" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.5" />
<text x="55" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Sync</text>
<rect x="70" y="60" width="160" height="64" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="1.5" />
<text x="150" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cyclic phase</text>
<text x="150" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Process data</text>
<rect x="230" y="60" width="100" height="64" fill="#fff4e5" stroke="#b86e00" stroke-width="1.5" />
<text x="280" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Acyclic</text>
<text x="280" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">window</text>
<rect x="330" y="60" width="50" height="64" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text x="355" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Guard</text>
<rect x="380" y="60" width="30" height="64" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="1.5" />
<text x="395" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Sync</text>
<rect x="410" y="60" width="160" height="64" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="1.5" />
<text x="490" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cyclic phase</text>
<text x="490" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Process data</text>
<rect x="570" y="60" width="100" height="64" fill="#fff4e5" stroke="#b86e00" stroke-width="1.5" />
<text x="620" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Acyclic</text>
<text x="620" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">window</text>
<rect x="670" y="60" width="50" height="64" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text x="695" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Guard</text>
<line x1="40" y1="142" x2="380" y2="142" stroke="#444444" stroke-width="1.5" />
<line x1="40" y1="136" x2="40" y2="148" stroke="#444444" stroke-width="1.5" />
<line x1="380" y1="136" x2="380" y2="148" stroke="#444444" stroke-width="1.5" />
<text x="210" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_cycle (cycle 1)</text>
<line x1="380" y1="142" x2="720" y2="142" stroke="#444444" stroke-width="1.5" />
<line x1="720" y1="136" x2="720" y2="148" stroke="#444444" stroke-width="1.5" />
<text x="550" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">T_cycle (cycle 2)</text>
<rect x="40" y="184" width="330" height="136" rx="8" fill="#f6fbf7" stroke="#1e7a3c" stroke-width="2" />
<text x="205" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cyclic services</text>
<text x="205" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fixed period, fixed schedule</text>
<text x="205" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Small, fixed-size process data</text>
<text x="205" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mostly unconfirmed, watchdog supervised</text>
<text x="205" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Latest value wins (state data)</text>
<text x="205" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bounded latency and low jitter</text>
<rect x="390" y="184" width="330" height="136" rx="8" fill="#fffaf2" stroke="#b86e00" stroke-width="2" />
<text x="555" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Acyclic services</text>
<text x="555" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">On demand or on event</text>
<text x="555" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable size, often segmented</text>
<text x="555" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mostly confirmed, with retries</text>
<text x="555" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Queued, must not be lost (event data)</text>
<text x="555" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Best-effort latency within bandwidth left</text>
</svg>

```mermaid
flowchart LR
    A[Cycle start and synchronization] --> B[Cyclic phase: process data exchange]
    B --> C[Acyclic window: parameters, diagnostics, alarms]
    C --> D[Guard time and idle]
    D --> A
```

### Cyclic Services in Detail

#### Characteristics

- **Periodic and scheduled.** The schedule is fixed at configuration time, so each node knows when it sends and receives.
- **Small and fixed-size payloads.** The data layout (which bits and bytes mean what) is agreed during configuration and is not repeated in every message. This keeps frames short.
- **State semantics.** Each update overwrites the previous one, so only the latest value matters ("last is best"). A missed update is recovered by the next one.
- **Supervised by time.** The consumer expects an update within a deadline. A timeout is treated as a communication failure and triggers a defined reaction.
- **Low overhead.** Cyclic exchange typically avoids a per-value request and response, either by broadcasting (producer/consumer), by passing one frame through all devices, or by a compact poll.

#### Cyclic exchange mechanisms

| Mechanism | How it works | Example technologies |
| --- | --- | --- |
| Master polling | The master addresses each slave in turn. Output data goes out with the request and input data returns in the response. | PROFIBUS DP, Modbus polling, AS-Interface |
| Producer/consumer | A producer publishes at its configured rate. Consumers receive it without a request. | CIP implicit I/O, FOUNDATION Fieldbus publisher/subscriber, CANopen PDO |
| Summation frame | One frame carries the data of all devices and is shifted through the ring. | INTERBUS |
| Processing on the fly | One Ethernet frame passes through all devices, and each reads its outputs and writes its inputs as it passes. | EtherCAT |
| Time-slotted cyclic frames | Each node sends in its own assigned slot of the cycle. | PROFINET IRT, POWERLINK, SERCOS III |
| Link-device refresh | Devices refresh shared memory areas on a cyclic basis. | CC-Link IE cyclic transmission |

#### Cyclic timing quantities

For a polled network, the cyclic time is the sum of the individual exchanges:

$$T_{cyc} = \sum_{i=1}^{N}\left(T_{req,i} + T_{turn,i} + T_{resp,i} + T_{gap,i}\right)$$

For a frame-based Ethernet cycle in which each device sends one frame of $L_i$ payload bytes, the time on the wire at link rate $R$ (bit/s) is:

$$T_{frame,i} = \frac{8\left(L_{oh} + \max(L_{min}, L_i)\right)}{R}$$

where $L_{oh} = 38$ bytes (preamble 8, header 14, FCS 4, inter-frame gap 12) and $L_{min} = 46$ bytes for standard Ethernet frames without a VLAN tag.

The share of the cycle used by cyclic data is:

$$U_{cyc} = \frac{T_{cyc}}{T_{cycle}}$$

The **watchdog time** that supervises a cyclic connection is normally a multiple $k$ of the update time:

$$T_{wd} = k \cdot T_{upd}$$

The multiple must be large enough to tolerate occasional delays without false alarms, and small enough for the application's safe reaction time.

#### Worst-case data age

The age of a value when the controller uses it depends on three sampling stages: the device's own input sampling or filtering, the communication update, and the controller's program cycle. An illustrative bound for an input-to-output loop through the controller is:

$$T_{loop,max} \approx T_{in} + T_{upd} + T_{PLC} + T_{PLC} + T_{upd} + T_{out}$$

The controller term appears twice because an input that arrives just after the program has sampled the process image waits a full program cycle before it is read, and then a further cycle may pass before the output is written [Inference: a conservative rule of thumb; actual behavior depends on how the controller's task and the bus cycle are synchronized].

### Acyclic Services in Detail

#### Characteristics

- **Event-driven or on-demand.** A transfer starts when an application requests it, a device raises an alarm, or a tool connects.
- **Variable and sometimes large data.** Parameters, diagnostics, identification records, trend buffers, firmware images and recipes do not fit into a fixed cyclic frame.
- **Confirmed and reliable.** Acyclic services usually use request/response with retries, so the initiator learns the result and failed transfers can be repeated.
- **Event semantics.** An alarm or a command must not be silently overwritten, so acyclic data is usually queued, acknowledged and sequenced.
- **Best-effort timing.** Latency depends on the bandwidth remaining after cyclic traffic, on queue depth and on message size.

#### Typical acyclic use cases

| Use case | Typical service | Notes |
| --- | --- | --- |
| Reading or writing device parameters | Read and write by index, class/instance/attribute or object dictionary entry | Commissioning, recipe changes |
| Diagnostics and device health | Diagnostic record read, status request | Can be pulled on demand or pushed through an alarm |
| Alarms and events | Alarm notification with acknowledge | Must be queued and acknowledged to avoid loss |
| Device identification | Identity read, I&M data, unique identifier | Used in asset management and plug-and-play checks |
| Firmware or configuration transfer | Domain download and upload, file transfer | Segmented over many messages |
| Network management | Address assignment, name resolution, topology discovery | Typically during start-up or maintenance |
| Time distribution | Time broadcast or synchronization messages | Often acyclic in structure but periodic in practice |

#### Acyclic bandwidth and latency

The time left for acyclic traffic in each cycle is:

$$T_{acyc} = T_{cycle} - T_{sync} - T_{cyc} - T_{guard}$$

Operators often cap the acyclic share to protect the cyclic part, so the usable budget is the smaller of $T_{acyc}$ and the reserved share.

If a transfer of $S$ bytes is split into segments of $L$ bytes and $n$ segments are allowed per cycle, then the segment count and the approximate transfer time are:

$$N_{seg} = \left\lceil \frac{S}{L} \right\rceil, \qquad T_{xfer} \approx \left\lceil \frac{N_{seg}}{n} \right\rceil \cdot T_{cycle}$$

The effective acyclic payload throughput is:

$$B_{acyc} = \frac{n \cdot L}{T_{cycle}}$$

Acyclic latency therefore depends on the cycle time, which is why a long cycle makes parameter access feel slow even when the bus is lightly loaded.

### Comparison

| Aspect | Cyclic services | Acyclic services |
| --- | --- | --- |
| Trigger | Timer or schedule | Application request or event |
| Data | Process I/O, setpoints, status words | Parameters, diagnostics, alarms, files |
| Size | Small and fixed | Variable, can be large |
| Semantics | State (latest value) | Event or command (must not be lost) |
| Confirmation | Usually none (watchdog instead) | Usually confirmed with retry |
| Timing | Deterministic, low jitter | Best effort within spare bandwidth |
| Failure detection | Missed update timeout | Service timeout and error response |
| Typical priority | Highest | Lower, except alarms |
| Efficiency | High, with no per-value overhead | Lower, with addressing in each message |

### Implementation Across Protocol Families

| Family | Cyclic mechanism | Acyclic mechanism | Bandwidth sharing (typical) |
| --- | --- | --- | --- |
| PROFIBUS DP | DP-V0 cyclic data exchange with each slave | DP-V1 acyclic read and write (class 1 and class 2 master), alarms | Acyclic messages use time left in the token rotation after cyclic exchange |
| PROFINET IO | RT frames with a frame ID at a configured update time; IRT adds time slots | Record data read and write over RPC on UDP, alarms on a separate channel | Cyclic traffic gets priority; the remainder is available to acyclic and standard traffic |
| EtherNet/IP and CIP | Implicit I/O connections, normally UDP, at a configured requested packet interval | Explicit messaging, normally TCP | Transport separation and Ethernet priority mechanisms |
| EtherCAT | Cyclic process data datagrams in the frame | Mailbox protocols (for example CoE for object dictionary access) | Mailbox data rides in the frames at a lower rate |
| Ethernet POWERLINK | Isochronous phase with poll request and response | Asynchronous phase with one asynchronous message per cycle | Fixed phase layout inside the cycle |
| FOUNDATION Fieldbus H1 | Scheduled transfers triggered by the link active scheduler | Unscheduled transfers by token | Scheduled traffic is served first; the rest of the macrocycle is for unscheduled |
| CANopen | PDOs on events, sync or timer | SDOs (client/server), NMT and emergency messages | CAN identifier priority decides |
| HART | The 4–20 mA analog signal carries the primary value continuously | Digital commands on demand (burst mode can repeat a message) | Digital data rides on the analog loop at a low rate |
| IO-Link | Process data exchange every cycle | On-request data (ISDU parameter access) and events | Parameter access is spread over many cycles |
| CC-Link IE | Cyclic transmission to link devices | Transient transmission | Transient messages use time left after the cyclic part |
| SERCOS III | Real-time channel with cyclic telegrams | Service channel inside the cyclic telegrams, plus a non-real-time channel | Fixed channels inside the cycle |
| Modbus | Application-defined polling loop | Request and response on demand | No built-in distinction. The master software decides |

Details such as port numbers, window sizes and limits are version and vendor dependent, so check the relevant profile and device documentation.

#### Acyclic services carried inside cyclic data

Some systems add an acyclic channel that travels inside the cyclic frames. A parameter channel in the process data (a request word, a response word and a handshake or toggle bit) lets an application read and write parameters without a separate acyclic connection. This keeps parameter access in the same deterministic schedule but spends cyclic bandwidth on it, and the exchange takes at least a few cycles. SERCOS service channels and some drive profiles work like this [Unverified: layout and handshake details differ by profile].

### Timing Examples

#### PROFINET-style update time

In PROFINET RT, the update time is set from a base clock and a reduction ratio. The base ("send clock") is a multiple of 31.25 µs, and the reduction ratio is a power of two:

$$T_{upd} = n_{SC} \cdot 31.25\ \mu s \cdot RR$$

For $n_{SC} = 32$ (a 1 ms send clock) and $RR = 8$:

$$T_{upd} = 32 \times 31.25\ \mu s \times 8 = 8\ ms$$

With a watchdog factor of $k = 3$, the supervision time is $T_{wd} = 24\ ms$. Slow devices can therefore use a high reduction ratio to save bandwidth, while fast devices use a low one.

#### CIP connection timeout

For a CIP implicit connection, the consumer drops the connection when no data arrives within the requested packet interval multiplied by a factor derived from the timeout multiplier $m$:

$$T_{timeout} = RPI \times 2^{m+2}$$

For $RPI = 20\ ms$ and $m = 1$:

$$T_{timeout} = 20 \times 2^{3} = 160\ ms$$

#### Cycle budget calculation

The first example estimates how much of a 1 ms Ethernet cycle is used by cyclic frames and how much remains for acyclic traffic. It is a simplified model: it counts only frame time on one direction of a full-duplex link and ignores switch delays, synchronization overhead and the headers of higher-layer protocols.

**Example**

```python
import math

def wire_bytes(payload):
    # preamble 8 + header 14 + FCS 4 + inter-frame gap 12 = 38 bytes
    return 38 + max(46, payload)

def frame_time_us(payload, rate_bps):
    return wire_bytes(payload) * 8 / rate_bps * 1e6

rate = 100_000_000          # 100 Mbit/s full duplex
cycle_us = 1000.0           # 1 ms cycle
n_dev = 20
out_payload = 40            # bytes of cyclic data per device
acyc_share = 0.30           # policy: acyclic may use at most 30 % of the cycle
seg_payload = 1500          # bytes per acyclic segment (simplified)

cyc_us = n_dev * frame_time_us(out_payload, rate)
spare_us = cycle_us - cyc_us
acyc_cap_us = cycle_us * acyc_share
seg_us = frame_time_us(seg_payload, rate)
n_seg_per_cycle = int(acyc_cap_us // seg_us)
throughput = n_seg_per_cycle * seg_payload * (1e6 / cycle_us)

print(f"cyclic load: {cyc_us:.1f} us ({cyc_us / cycle_us:.2%} of cycle)")
print(f"spare time per cycle: {spare_us:.1f} us")
print(f"acyclic cap ({acyc_share:.0%}): {acyc_cap_us:.1f} us")
print(f"max-size acyclic frames per cycle within cap: {n_seg_per_cycle}")
print(f"acyclic payload throughput: {throughput / 1e6:.2f} MB/s "
      f"({throughput * 8 / 1e6:.1f} Mbit/s)")

size = 64 * 1024
n_seg = math.ceil(size / seg_payload)
cycles = math.ceil(n_seg / n_seg_per_cycle)
print(f"64 KiB transfer: {n_seg} segments -> {cycles} cycles "
      f"-> {cycles * cycle_us / 1000:.1f} ms")
```

**Output**

```text
cyclic load: 134.4 us (13.44% of cycle)
spare time per cycle: 865.6 us
acyclic cap (30%): 300.0 us
max-size acyclic frames per cycle within cap: 2
acyclic payload throughput: 3.00 MB/s (24.0 Mbit/s)
64 KiB transfer: 44 segments -> 22 cycles -> 22.0 ms
```

A minimum-size frame needs $84 \times 8 / 10^{8} = 6.72\ \mu s$, so 20 frames use 134.4 µs. A 1500-byte segment needs $1538 \times 8 / 10^{8} = 123.04\ \mu s$, so only two fit under the 300 µs cap. If the acyclic share were limited to a few percent instead, the same transfer would take many times longer, which is why a cap must be chosen from the application's needs.

#### Interleaving a cyclic schedule with an acyclic queue

The second example models a master that runs a fixed cyclic job list each cycle and then serves queued acyclic requests while time remains. It shows head-of-line blocking: a large request at the head of the queue delays smaller requests behind it, even when the smaller ones would fit.

**Example**

```python
from collections import deque

def run(cycle_ms, cyclic_jobs_ms, acyclic_requests, n_cycles):
    q = deque(acyclic_requests)           # (name, cost_ms), served in FIFO order
    used = round(sum(cyclic_jobs_ms), 3)
    for c in range(n_cycles):
        budget = cycle_ms - used
        done = []
        while q and q[0][1] <= budget:
            name, cost = q.popleft()
            budget -= cost
            done.append(name)
        print(f"cycle {c}: cyclic={used:.1f} ms spare_left={budget:.1f} ms "
              f"acyclic_done={done}")
    print(f"pending: {[n for n, _ in q]}")

run(
    cycle_ms=10.0,
    cyclic_jobs_ms=[1.2] * 5,
    acyclic_requests=[("read_diag", 1.5), ("write_param", 1.0),
                      ("upload_block", 3.0), ("read_param", 0.5)],
    n_cycles=3,
)
```

**Output**

```text
cycle 0: cyclic=6.0 ms spare_left=1.5 ms acyclic_done=['read_diag', 'write_param']
cycle 1: cyclic=6.0 ms spare_left=0.5 ms acyclic_done=['upload_block', 'read_param']
cycle 2: cyclic=6.0 ms spare_left=4.0 ms acyclic_done=[]
pending: []
```

In cycle 0, `read_param` (0.5 ms) would have fitted into the 1.5 ms left, but `upload_block` (3.0 ms) sits ahead of it and does not fit, so both wait. Splitting large transfers into smaller segments, or allowing small requests to overtake, reduces this effect. Real implementations differ in how they prioritize and segment.

### Design Guidance: What Goes Where

```mermaid
flowchart TD
    A[Data item or operation] --> B{Needed by the control loop every cycle?}
    B -- Yes --> C{Small and fixed size?}
    C -- Yes --> D[Cyclic process data]
    C -- No --> E[Split: critical part cyclic, remainder acyclic]
    B -- No --> F{Event driven or on demand?}
    F -- Yes --> G{Must never be lost?}
    G -- Yes --> H[Acyclic confirmed service or queued alarm]
    G -- No --> I[Acyclic unconfirmed or low-rate cyclic]
    F -- No --> J{Slow periodic monitoring?}
    J -- Yes --> K[Low-rate cyclic using a higher reduction ratio, or acyclic polling]
    J -- No --> L[Acyclic on demand]
```

| Data or operation | Recommended service | Reason |
| --- | --- | --- |
| Measured value used in a control loop | Cyclic | Needs bounded age and jitter |
| Drive setpoint or actuator command | Cyclic | Needs periodic refresh and watchdog protection |
| Device status word and quality bits | Cyclic | Small, needed every cycle for safe handling |
| Process alarm (limit exceeded) | Acyclic alarm with acknowledge, or a status bit in cyclic data plus detail by acyclic read | Must not be lost, details are larger than a status bit |
| Parameter change during operation | Acyclic confirmed write | Needs confirmation and error reporting |
| Rarely changing configuration | Acyclic at start-up | Avoids wasting cyclic bandwidth |
| Slow temperature or energy counter | Cyclic with a high reduction ratio, or acyclic polling | Saves bandwidth when fast updates add no value |
| Firmware update | Acyclic segmented transfer | Large and not time critical |
| Safety-related data | Cyclic with a safety protocol layer | Needs supervised, periodic exchange |

### Design Rules and Practical Tips

1. **Keep cyclic payloads small.** Every byte in the cyclic frame is paid for in every cycle by every device. Move rarely used data to acyclic services.
2. **Match update times to the process.** A slow thermal process does not need a 1 ms update. Higher reduction ratios or slower connection intervals leave room for faster loops.
3. **Reserve acyclic bandwidth deliberately.** Decide how much of the cycle acyclic traffic may use, then check that parameter reads, diagnostics and alarm bursts still complete in acceptable time.
4. **Segment large transfers.** Smaller pieces keep any single acyclic message from blocking the queue or stretching a cycle.
5. **Supervise cyclic exchanges.** Configure watchdog times and define the safe behavior of outputs when data stops arriving.
6. **Treat acyclic writes with care.** Parameters may be written to flash memory with limited write endurance, so avoid writing them continuously from a control program. Writing is also often permitted only in specific device states.
7. **Make acyclic operations tolerant of retries.** If a response is lost, a retry may repeat a request that already took effect. Prefer operations that give the same result when repeated (setting a value) over those that do not (incrementing a counter), or use sequence numbers.
8. **Handle alarms explicitly.** Alarm channels typically need an acknowledge so the device knows the controller received them, and the application must drain the alarm queue.
9. **Mind the time base.** The controller's program task, the bus cycle and the device's internal sampling are separate clocks unless synchronized. This affects both jitter and data age.
10. **Verify with the device description file.** The description file (for example GSD/GSDML, EDS, ESI) normally states the supported cycle times, connection types and acyclic services of each device.

### Common Pitfalls

- **Using acyclic reads as a polling loop for control values.** The latency is unbounded compared with cyclic exchange, and the extra load can starve other traffic.
- **Putting bulky diagnostics in the cyclic frame.** Cycle time and network load grow for every device, although the data is rarely needed.
- **Setting the watchdog too tight.** A factor of 1 turns a single delayed frame into a connection loss. Setting it too loose delays fault detection.
- **Ignoring head-of-line blocking.** One large acyclic job delays all queued jobs behind it.
- **Assuming acyclic data is time-critical.** Acyclic latency scales with cycle time and queue depth. Alarm reaction times should be validated, not assumed.
- **Treating cyclic and acyclic data as consistent with each other.** A value read acyclically and a value in the cyclic image may be sampled at different instants.
- **Overloading the acyclic window during start-up.** Many devices reading or writing parameters at once can take much longer than expected.
- **Forgetting that cyclic data has no history.** If an event occurs between two updates and then disappears, the cyclic image may never show it. Use acyclic alarms or event buffers for such events.
- **Writing parameters cyclically.** Frequent writes to non-volatile parameters can wear out device memory [Unverified: depends on device implementation].

**Key Points**

- Cyclic services exchange small, fixed-layout process data at a fixed period with low overhead and watchdog supervision. They carry state data where the latest value is what matters.
- Acyclic services transfer parameters, diagnostics, alarms and files on demand, usually with confirmation, retries and queueing, and they carry event data that must not be lost.
- Each cycle is divided into phases, and cyclic data gets guaranteed time. Acyclic traffic uses the remaining time, which makes its latency depend on cycle time, queue depth and message size.
- The central design quantities are $T_{cycle}$, $T_{upd}$, $U_{cyc}$, the watchdog time $T_{wd} = k \cdot T_{upd}$, and the acyclic capacity $B_{acyc} = n \cdot L / T_{cycle}$.
- Protocol families implement the split differently (DP-V0 and DP-V1, RT frames and record data, implicit and explicit messaging, PDO and SDO, mailbox protocols, isochronous and asynchronous phases), but the same trade-offs apply.
- Good design keeps cyclic payloads small, segments large acyclic transfers, reserves a deliberate share for acyclic traffic and supervises every cyclic connection.

**Related Topics**

- Medium access control and bus arbitration
- Application relationships and communication models
- PROFINET send clock, reduction ratio and IRT scheduling
- CIP implicit and explicit messaging, requested packet interval
- EtherCAT process data and mailbox protocols
- CANopen PDO mapping and SDO transfer
- Alarm and diagnostic handling in fieldbus devices
- Watchdogs, fail-safe states and substitute values
- Device description files (GSDML, EDS, ESI, FDI) and cyclic data configuration
- Time synchronization and isochronous operation
- Time-Sensitive Networking traffic classes
- Fieldbus performance analysis and cycle time budgeting
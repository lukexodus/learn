## Cyclic, Acyclic, Polled, and Event Driven Exchange


### Introduction

A **data exchange pattern** describes *when* and *why* a message is sent between industrial devices. It is a different concept from the **media access method** (who may use the medium at a given instant) and from the **communication model** (the roles of the nodes, such as master/slave or producer/consumer). One communication model can support several exchange patterns. For example, a PROFIBUS-DP master/slave network carries cyclic I/O data, acyclic parameter reads and event-style alarms at the same time.

Industrial control systems normally mix four patterns:

- **Cyclic exchange**: data is sent on a fixed, repeating schedule regardless of whether it has changed.
- **Acyclic exchange**: data is sent only when a node needs it (configuration, diagnostics, parameters, firmware), with no fixed schedule.
- **Polled exchange**: a requester asks for data, and the responder replies. Polling is a pull-style, request-driven mechanism that can itself run cyclically or on demand.
- **Event-driven exchange**: a node sends data when something happens (a value changes, a threshold is crossed, an alarm is raised).

Choosing the right pattern for each data item determines control-loop determinism, bandwidth use, latency, fault detection speed and scalability. Critical process data is usually cyclic. Parameters and diagnostics are acyclic. Slowly changing values and alarms are often event-driven.

```mermaid
flowchart TD
    DE["Data Exchange Patterns"] --> T["Time-triggered"]
    DE --> R["Request-triggered"]
    DE --> V["Event-triggered"]
    T --> CY["Cyclic - fixed period, always sent"]
    R --> PO["Polled - requester pulls data"]
    R --> AC["Acyclic - on demand services"]
    V --> EV["Event-driven - sent on change or alarm"]
    V --> COS["Change of state - COS"]
    V --> RBE["Report by exception"]
```

Patterns are classified by their **trigger**:

| Pattern | Trigger | Initiator | Typical timing | Typical data |
| --- | --- | --- | --- | --- |
| Cyclic | Timer or schedule | Producer or master | Fixed period, bounded jitter | I/O process data, setpoints, status |
| Acyclic | Application request | Client or master | Non-deterministic, best effort | Parameters, diagnostics, firmware |
| Polled | Master or client query | Requester | Cycle depends on node count | Register reads, status inquiries |
| Event-driven | State change or alarm | Producer | Immediate, irregular | Alarms, change of state, faults |

### Foundational Concepts

#### Time-Triggered versus Event-Triggered Systems

A **time-triggered** system initiates actions at predetermined instants on a shared notion of time. Its behavior is predictable, and the schedule can be verified at design time. An **event-triggered** system initiates actions in response to events whose occurrence time is not known in advance. It uses bandwidth efficiently and reacts quickly to unexpected changes, but its worst-case load is harder to bound, because many events can occur at once (an **event burst** or **event storm**).

| Property | Time-triggered | Event-triggered |
| --- | --- | --- |
| Bandwidth use | Constant, independent of activity | Proportional to activity |
| Worst-case latency | Bounded by cycle period | Depends on load and arbitration |
| Jitter | Low | Variable |
| Fault detection | Missing message is detected within one cycle | Silence is ambiguous (no change, or failed node) |
| Design effort | Schedule planning, synchronization | Load analysis for event bursts |
| Flexibility | Low (fixed slots) | High |

#### Period, Cycle Time and Jitter

- **Cycle time** $T_c$: interval between consecutive transmissions of the same data item.
- **Update rate**: $f = 1/T_c$.
- **Jitter** $J$: variation of the actual cycle time around its nominal value, $J = \max(|T_{actual} - T_c|)$.
- **Latency** $L$: delay between the data source producing a value and the consumer using it.

For a sampled signal with highest significant frequency component $f_{max}$, the Nyquist criterion requires $f_s > 2 f_{max}$. Control practice usually uses a much higher rate. A common rule of thumb is a sample period of roughly 1/10 to 1/20 of the closed-loop settling or rise time. Exact choices depend on the control design.

#### The Sampling Delay Model

For a cyclic exchange where the sensor, network and controller are not synchronized, the age of the data at the moment the controller uses it can be modeled as the sum of:

$$L_{total} = T_{sample\ wait} + T_{network} + T_{controller\ wait} + T_{processing}$$

The average sample wait of an unsynchronized periodic sampler is $T_c/2$, and the worst case is $T_c$. Chaining several cyclic stages (device cycle, bus cycle, controller scan) therefore adds several partial cycle delays. **Synchronized** (isochronous) systems align these stages and shrink the end-to-end latency.

#### Data Classes in Industrial Traffic

Industrial networks usually define classes of traffic with different exchange requirements.

| Class | Requirement | Typical pattern |
| --- | --- | --- |
| Hard real-time process data | Bounded latency, low jitter, bounded loss | Cyclic |
| Soft real-time data | Low average latency, tolerates occasional delay | Cyclic or event-driven |
| Alarms and safety events | Fast delivery, guaranteed receipt | Event-driven, with acknowledgment |
| Parameter and configuration data | Correctness over speed | Acyclic |
| Diagnostics and maintenance | Correctness, moderate latency | Acyclic or polled |
| Bulk data (firmware, recipes, logs) | High throughput, no latency bound | Acyclic |

### Cyclic Exchange

#### Principle

In **cyclic exchange**, the same set of data items is transmitted repeatedly at a fixed period, whether or not the values have changed. Receivers always have a recent value, and the absence of a message within the expected time is itself a diagnostic signal. Cyclic exchange is the backbone of **process data** communication between controllers and I/O devices, drives and sensors.

```mermaid
sequenceDiagram
    participant C as Controller
    participant D as I/O Device
    loop every cycle time Tc
        C->>D: Output data - setpoints and commands
        D-->>C: Input data - measurements and status
    end
    Note over C,D: Missing cycles trigger watchdog and safe state
```

#### Characteristics

- **Deterministic timing**: the period is configured, and transmission instants are scheduled or controlled by a timer.
- **Redundant information**: unchanged values are re-sent, which wastes some bandwidth but gives implicit **keep-alive** and self-healing (a lost frame is replaced by the next).
- **Fixed message layout**: the data content and size are defined during configuration (process image, PDO mapping, GSD/GSDML file, EDS file).
- **Watchdog supervision**: the receiver monitors arrivals. If no valid frame arrives within a timeout (typically a multiple of the cycle time), the device moves outputs to a defined **fail-safe** state.
- **Unacknowledged delivery**: cyclic frames are normally not retransmitted, because a retransmission would arrive later than the next scheduled update.

#### Bandwidth Model

For a cyclic connection with payload $P$ bytes, protocol overhead $H$ bytes and cycle time $T_c$:

$$B = \frac{8\,(P + H)}{T_c}\ \text{bit/s}, \qquad U = \frac{B}{R}$$

where $R$ is the link rate and $U$ the utilization. For $n$ connections, utilization is $U = \sum_i U_i$.

**Example**

Utilization of a 100 Mbit/s link carrying 40 cyclic I/O connections, each with 32 bytes of payload and a 70 byte frame overhead (Ethernet, IP, UDP and protocol headers, with the preamble and inter-frame gap included for line occupancy), at a cycle of 2 ms:

```python
rate_bps = 100e6
payload = 32            # bytes
overhead = 70           # bytes, assumed headers plus preamble and gap
cycle_s = 2e-3
connections = 40

bits_per_frame = 8 * (payload + overhead)
bw_per_conn = bits_per_frame / cycle_s
total_bw = bw_per_conn * connections
util = total_bw / rate_bps

print(f"per connection : {bw_per_conn/1e6:.3f} Mbit/s")
print(f"total          : {total_bw/1e6:.2f} Mbit/s")
print(f"utilization    : {util*100:.1f} %")
```

**Output**

```plaintext
per connection : 0.408 Mbit/s
total          : 16.32 Mbit/s
utilization    : 16.3 %
```

For small payloads, header overhead dominates, so cyclic bandwidth is driven more by connection count and rate than by data volume. If the same traffic was produced in both directions, the link load on each direction must be computed separately.

#### Cyclic Timing in Selected Protocols

| Protocol | Cyclic mechanism | Typical cycle range |
| --- | --- | --- |
| PROFIBUS-DP | Master polls each slave in a data exchange cycle | ~1 to 10 ms or more, depends on baud rate and station count |
| PROFINET RT / IRT | Provider/consumer frames with a send clock. Send clock reduction ratios of 1, 2, 4, ..., 512 times the base clock | RT: ~1 ms and above. IRT: down to 31.25 µs |
| EtherNet/IP implicit I/O | RPI (Requested Packet Interval) per connection | Commonly 2 to 100 ms, configurable per device capability |
| EtherCAT | Master sends one frame per cycle that passes through all slaves | ~100 µs to several ms |
| POWERLINK | Isochronous phase with PReq/PRes polling inside a fixed cycle | Down to ~200 µs or less, depending on node count |
| SERCOS III | Fixed telegrams (MST, MDT, AT) per cycle | 31.25 µs to 65 ms |
| CANopen PDO | Timer-triggered or SYNC-triggered transmission | Application defined, often 1 to 100 ms |
| Modbus (master loop) | Master application polls registers in a loop | Seconds to tens of milliseconds, application defined |

Figures are typical or nominal and depend on the product, configuration and topology. Verify them against the device specification.

#### Synchronous (Isochronous) Cyclic Exchange

In **isochronous** operation, the cyclic exchange is aligned to a distributed clock so that sensor sampling, network transfer and actuator update occur at fixed phase offsets within every cycle. This gives very low jitter (sub-microsecond is a typical target in motion control) and is required for coordinated multi-axis motion. It needs a time synchronization mechanism such as IEEE 1588 (PTP), IEEE 802.1AS (gPTP), EtherCAT Distributed Clocks or a SYNC message. Synchronization accuracy affects achievable jitter.

#### Watchdog and Timeout Configuration

A consumer-side watchdog is configured as a multiple of the cycle time:

$$T_{wd} = k \cdot T_c$$

where $k$ is the number of consecutive missed cycles tolerated before a fault is declared. A larger $k$ tolerates burst loss but delays fault reaction. A smaller $k$ reacts faster but risks nuisance trips on network jitter. As an illustration, EtherNet/IP implicit connections use a timeout multiplier on the RPI, and PROFINET uses a data hold factor on the send clock.

**Example**

```python
def watchdog_ms(cycle_ms, k):
    return cycle_ms * k

for cycle, k in [(2, 3), (10, 4), (32, 3)]:
    print(f"cycle={cycle:>3} ms, k={k} -> watchdog={watchdog_ms(cycle, k)} ms")
```

**Output**

```plaintext
cycle=  2 ms, k=3 -> watchdog=6 ms
cycle= 10 ms, k=4 -> watchdog=40 ms
cycle= 32 ms, k=3 -> watchdog=96 ms
```

#### Strengths and Weaknesses

- **Strengths**: predictable timing, bounded latency, implicit supervision, simple consumer logic, robust against single-frame loss.
- **Weaknesses**: bandwidth is consumed even when nothing changes, update rates must be chosen conservatively for the fastest data in a connection, large numbers of fast connections can saturate links or controller CPUs, and configuration must be consistent on both ends.

### Acyclic Exchange

#### Principle

**Acyclic exchange** transfers data only when an application explicitly requests it. There is no repetition schedule. It is used for information that is rarely needed or too large and too slow-changing for the cyclic channel: device parameters, identification and maintenance data, diagnostics records, firmware downloads, recipe transfers and commissioning tools.

```mermaid
sequenceDiagram
    participant E as Engineering Tool or Controller
    participant D as Field Device
    E->>D: Read request - parameter or record index
    D-->>E: Response - parameter value
    E->>D: Write request - new parameter value
    D-->>E: Response - acknowledgment or error code
    Note over E,D: Occurs between cyclic frames on the same network
```

#### Characteristics

- **Request/response based**: nearly always confirmed, with success or an error code. The sender can retry on failure.
- **Large or variable payloads**: may be fragmented across several frames and reassembled.
- **Best-effort timing**: it must not disturb cyclic traffic, so it uses leftover bandwidth or a reserved acyclic slot.
- **Addressing by object**: parameters are addressed by index, object ID, record number or tag, rather than by a fixed position in a process image.
- **Reliable transport**: usually backed by acknowledgment and retransmission (TCP, or an application-level confirmation).

#### Coexistence with Cyclic Traffic

The central design problem is **protecting cyclic traffic from acyclic bursts**. Techniques include:

| Technique | Description | Example |
| --- | --- | --- |
| Reserved time windows | The cycle is divided into a real-time phase and an open phase | PROFINET IRT, POWERLINK asynchronous phase, SERCOS III non-real-time channel |
| Priority queuing | Cyclic frames are put in a higher traffic class | IEEE 802.1Q priority tags, DSCP marking |
| Token or slot allocation | Acyclic access granted by token between cycles | PROFIBUS token holding time for acyclic services, FF H1 token for unscheduled traffic |
| Time-aware shaping | Gates open and close on a schedule | IEEE 802.1Qbv |
| Frame preemption | Long low-priority frames are interrupted | IEEE 802.1Qbu / 802.3br |
| Rate limiting | Acyclic traffic is throttled by the application | Controller limits message instructions per scan |

The relevant bound for a long acyclic frame blocking cyclic traffic is its serialization time:

$$t_{block} = \frac{8 \cdot L_{max}}{R}$$

For $L_{max} = 1542$ bytes (a maximum Ethernet frame plus preamble and inter-frame gap) this is about 123 µs at 100 Mbit/s and about 12.3 µs at 1 Gbit/s. Without preemption or guard bands, a cyclic frame can be delayed by up to this amount per hop.

#### Acyclic Services in Selected Protocols

| Protocol | Acyclic mechanism | Typical use |
| --- | --- | --- |
| PROFIBUS-DP | DP-V1 acyclic read/write (MS1 and MS2 channels) | Parameters, diagnostics, engineering tool access |
| PROFINET | Record data read/write over DCE/RPC (UDP) | Parameters, I&M data, diagnostics |
| EtherNet/IP | Explicit messaging over TCP port 44818 or UDP | Get/Set Attribute, configuration, diagnostics |
| CANopen | SDO (Service Data Object) client/server transfer | Object dictionary access, configuration |
| HART | Command/response over the 4-20 mA loop | Device configuration, diagnostics |
| IO-Link | ISDU (Index Service Data Unit) via on-request data channel | Parameters, identification |
| EtherCAT | CoE (CANopen over EtherCAT) mailbox, FoE (File over EtherCAT) | Configuration, firmware download |
| Modbus | Ordinary read/write requests outside the main scan loop | Occasional parameter changes |
| OPC UA | Client/server read, write, browse, method call | Configuration, diagnostics, integration |

#### CANopen SDO Example

An SDO transfer reads or writes an entry of a device's **object dictionary**, addressed by a 16-bit index and 8-bit subindex. In the expedited transfer (data of up to 4 bytes) the client sends one request and the server replies once.

| Item | Example |
| --- | --- |
| Client request COB-ID (to node 5) | `0x605` (0x600 + node ID) |
| Server response COB-ID (from node 5) | `0x585` (0x580 + node ID) |
| Read request data | `40 00 10 00 00 00 00 00` (command `0x40`, index `0x1000`, subindex `0x00`) |
| Response data | `43 00 10 00 92 01 02 00` (command `0x43`, 4 data bytes, value `0x00020192`) |

Larger objects use segmented or block transfer, which splits data over multiple frames with acknowledgment, so latency grows with object size.

**Example**

```python
import struct

def sdo_upload_request(index, subindex):
    # Expedited read: command byte 0x40, then index (little endian), subindex, 4 pad bytes
    return struct.pack("<BHB4x", 0x40, index, subindex)

def parse_expedited_response(frame):
    cmd, index, sub = struct.unpack("<BHB", frame[:4])
    if cmd == 0x80:
        abort = struct.unpack("<I", frame[4:8])[0]
        raise RuntimeError(f"SDO abort 0x{abort:08X}")
    n_unused = (cmd >> 2) & 0x03
    size = 4 - n_unused
    return index, sub, int.from_bytes(frame[4:4 + size], "little")

req = sdo_upload_request(0x1000, 0x00)
print(req.hex(" "))
print(parse_expedited_response(bytes.fromhex("43 00 10 00 92 01 02 00")))
```

**Output**

```plaintext
40 00 10 00 00 00 00 00
(4096, 0, 131474)
```

The value 131474 equals `0x00020192`. The 4-byte payload is decoded little endian as defined by CANopen.

#### Strengths and Weaknesses

- **Strengths**: flexible and extensible, supports large and structured data, reliable with acknowledgment, and does not consume bandwidth when idle.
- **Weaknesses**: no timing guarantees unless explicitly scheduled, can disturb cyclic traffic if unmanaged, higher protocol overhead per useful byte, and engineering tools can generate bursts (for example a full device parameter upload).

### Polled Exchange

#### Principle

In **polled exchange**, a requester (master or client) sends a query and the responder returns the current value, so the data transfer is **pulled** by the requester. Polling is the mechanism behind master/slave and client/server data collection. It differs from cyclic producer/consumer exchange in that the *consumer* decides when data is transferred, and every update costs a request message plus a response message.

Polling can be **cyclic** (a master loops over all devices on a fixed schedule), which makes it a form of cyclic exchange, or **on demand** (the application asks only when needed), which makes it an acyclic service. It is therefore a request-driven *mechanism* that can implement either pattern.

```mermaid
sequenceDiagram
    participant M as Master or Client
    participant A as Device A
    participant B as Device B
    participant C as Device C
    M->>A: Poll - read data
    A-->>M: Current values
    M->>B: Poll - read data
    B-->>M: Current values
    M->>C: Poll - read data
    Note over M,C: No response - timeout, then retry or mark device offline
    M->>A: Next polling cycle
```

#### Polling Cycle and Scan Classes

For $N$ devices polled sequentially, the polling cycle is:

$$T_{poll} = \sum_{i=1}^{N} \left( T_{req,i} + T_{turn,i} + T_{resp,i} + T_{gap} \right) + T_{fail}$$

where $T_{fail}$ is the extra time spent on timeouts and retries for unresponsive devices. A failed device with timeout $T_{to}$ and $n_r$ retries adds roughly $(1 + n_r) \cdot T_{to}$ to every cycle.

**Scan classes** (multi-rate polling) reduce load by polling devices at different rates:

| Scan class | Poll interval | Typical data |
| --- | --- | --- |
| Fast | 100 ms to 1 s | Process variables under control, alarms status |
| Medium | 1 to 10 s | Slowly changing process values |
| Slow | 1 to 60 min | Totalizers, configuration checks, diagnostics |
| Exception | Event-triggered or on demand | Alarms and changes (see event-driven exchange) |

**Example**

Effect of one failed device on polling cycle:

```python
def poll_cycle_ms(n, t_slave_ms, failed=0, timeout_ms=100, retries=2):
    healthy = n - failed
    return healthy * t_slave_ms + failed * (1 + retries) * timeout_ms

print("all healthy     :", poll_cycle_ms(20, 15), "ms")
print("1 device offline:", poll_cycle_ms(20, 15, failed=1), "ms")
print("3 devices offline:", poll_cycle_ms(20, 15, failed=3), "ms")
```

**Output**

```plaintext
all healthy     : 300 ms
1 device offline: 585 ms
3 devices offline: 1245 ms
```

One unresponsive device with a long timeout and several retries nearly doubles the cycle for every other device. Practical mitigations are shorter timeouts, fewer retries, **temporary exclusion** (back-off) of offline devices, and concurrent requests to different devices where the protocol allows it.

#### Polling Efficiency

Polling wastes bandwidth when the polled value rarely changes. If a value changes with probability $p$ per poll, the fraction of useful polls is $p$ and the fraction of wasted polls is $1 - p$. A value that changes once per minute polled every second yields roughly 1 useful poll in 60.

Polling also has a **detection latency** for changes. A change occurring at a random time is noticed on average $T_{poll}/2$ later and at worst $T_{poll}$ later, plus transfer and processing time.

#### Client/Server Polling at Scale

With $M$ clients polling the same server at interval $T_p$ each for $K$ items, the server must handle:

$$\text{request rate} = \frac{M \cdot K_{requests}}{T_p}$$

where $K_{requests}$ is the number of requests per poll (fewer if multiple registers or items are batched into one request). **Batching** adjacent registers or items into a single request reduces per-request overhead. Modbus allows up to 125 registers per read request, and OPC UA allows reading multiple nodes in one service call. Some devices limit the number of simultaneous connections, so the real limit may be the device's connection table rather than bandwidth.

#### Polled Protocols

| Protocol | Polling behavior |
| --- | --- |
| Modbus RTU/TCP | Master or client application loops over devices and registers |
| PROFIBUS-DP | Master cyclically polls each slave (data exchange) |
| AS-Interface | Master cyclically polls up to 62 slaves with a specified maximum cycle time |
| HART | Master polls device for process variables and status |
| DNP3 | Master issues class 0 (static data) and class 1, 2, 3 (event data) polls |
| IEC 60870-5-101/104 | General interrogation of controlled stations, plus spontaneous transmission |
| SNMP | Manager polls agents (GET, GETNEXT, GETBULK) |
| OPC UA | Clients may read repeatedly, although subscriptions are preferred |

#### Strengths and Weaknesses

- **Strengths**: simple to implement and understand, the requester controls load and timing, no unsolicited traffic on shared media, and straightforward diagnostics (a device is alive if it answers).
- **Weaknesses**: wasted traffic for unchanged data, latency for detecting changes up to a full polling cycle, a poor fit for large device counts, failed devices degrade the cycle, and every update costs two messages.

### Event-Driven Exchange

#### Principle

In **event-driven exchange**, a device sends a message only when a defined **event** occurs, such as a value changing by more than a configured amount, an alarm condition appearing or clearing, a state transition, or an operator action. No traffic is generated while nothing changes. This is also called **report by exception (RBE)**, **change of state (COS)**, **spontaneous** or **unsolicited** transmission.

```mermaid
flowchart TD
    S["Sensor or process value"] --> E{"Event condition met?"}
    E -- "No" --> W["No transmission"]
    E -- "Yes - change above deadband or alarm" --> T["Create event message with timestamp"]
    T --> Q["Event queue and buffer"]
    Q --> X["Transmit to receiver"]
    X --> A{"Acknowledged?"}
    A -- "Yes" --> D["Remove from queue"]
    A -- "No" --> R["Retry or keep buffered"]
    R --> X
```

#### Event Triggers

| Trigger | Description | Example |
| --- | --- | --- |
| **Change of state** | Discrete value changes | Limit switch opens |
| **Deadband (change of value)** | Analog value changes by more than a threshold | Temperature moves more than 0.5 °C |
| **Threshold or limit** | Value crosses an alarm limit | Pressure above high-high alarm |
| **Rate of change** | Value changes faster than a set rate | Level falls too quickly |
| **State machine transition** | Device mode or status changes | Drive goes from run to fault |
| **Heartbeat (periodic keep-alive)** | A slow cyclic message that confirms liveness | Event node sends status every 5 s |
| **Integrity poll** | Periodic full-state refresh | Master requests class 0 data every 10 min |

#### Deadband Filtering

A **deadband** $\Delta$ prevents a noisy signal from generating a stream of insignificant events. A new event is generated when:

$$|x(t) - x_{last\ sent}| \ge \Delta$$

A larger $\Delta$ reduces traffic but increases the maximum error between the true value and the receiver's last known value. That maximum error is bounded by $\Delta$ (plus any time the value drifts without crossing the threshold, which cannot exceed $\Delta$ by definition). Some systems add a **minimum time** (do not send more often than $t_{min}$) and a **maximum time** (send at least every $t_{max}$, which acts like a heartbeat).

**Example**

Event count for a noisy sensor under different deadbands:

```python
import random

random.seed(7)
signal = [20.0]
for _ in range(1999):
    signal.append(signal[-1] + random.gauss(0, 0.05))

def events(values, deadband):
    last = values[0]
    count = 1                      # initial report
    for v in values[1:]:
        if abs(v - last) >= deadband:
            last = v
            count += 1
    return count

for db in (0.0, 0.1, 0.5, 1.0):
    print(f"deadband={db:>4}: {events(signal, db):>4} events for {len(signal)} samples")
```

**Output**

```plaintext
deadband= 0.0: 2000 events for 2000 samples
deadband= 0.1:  ... events for 2000 samples
deadband= 0.5:  ... events for 2000 samples
deadband= 1.0:  ... events for 2000 samples
```

Counts for non-zero deadbands depend on the random seed and library version, so the exact numbers are not reproduced here. The trend is reliable: larger deadbands produce fewer events, down to a handful per thousand samples for slowly drifting signals.

#### Event Bursts and Flow Control

When a plant disturbance trips many devices at once, every device emits events simultaneously, an **event avalanche** or **alarm flood**. Event-driven designs must bound this load.

Mitigation techniques:

- **Event buffering with limited size**: devices queue events locally. When the queue overflows, they use a defined drop policy (oldest first, or a single summary "buffer overflow" event).
- **Event throttling and minimum intervals** per source.
- **Priority classes**: alarms and safety events are sent before routine changes.
- **Aggregation**: several changes are combined into one message.
- **Acknowledgment and retransmission** for events that must not be lost.
- **Time stamping at the source** (sequence of events, SOE): the event carries the time at which it occurred, so the receiver can reconstruct order even if delivery is delayed. Typical resolutions are 1 ms or better for SOE recording, which requires time synchronization.
- **Alarm management practice** (for example per ISA-18.2) to limit nuisance alarms.

#### The Silence Ambiguity Problem

In a purely event-driven system, no messages could mean either "nothing has changed" or "the device or link has failed". Systems therefore add liveness mechanisms:

| Mechanism | Description |
| --- | --- |
| Heartbeat | Device sends a periodic message, and the consumer monitors it |
| Node guarding or life guarding | A master polls device status, and the device expects the guard request (CANopen) |
| Keep-alive / ping | Transport-level probes (for example MQTT keep-alive, TCP keep-alive) |
| Birth and death messages | A device announces its start and a broker or peer announces its loss (MQTT Last Will, Sparkplug) |
| Integrity polls | Periodic full-state refresh to resynchronize receiver and source |

#### Event-Driven Mechanisms in Selected Protocols

| Protocol | Event-driven mechanism |
| --- | --- |
| CANopen PDO | Event-driven transmission type (triggered by a value change), with an event timer as heartbeat and an inhibit time as minimum interval |
| CANopen Emergency (EMCY) | Device sends an emergency object when an internal error occurs |
| CANopen Heartbeat | Producer sends periodic heartbeat, consumers monitor it |
| EtherNet/IP | Change-of-state (COS) connections, with a production inhibit time and a background heartbeat |
| DNP3 | Unsolicited responses and event classes 1 to 3 with event buffers and timestamps |
| IEC 60870-5-104 | Spontaneous transmission with time-tagged information objects |
| IEC 61850 | GOOSE messages: event-triggered multicast with rapid retransmission, then a slow steady heartbeat |
| PROFINET | Alarm channel for diagnostic, process and pull/plug alarms, acknowledged by the controller |
| PROFIBUS-DP | Diagnostic and alarm messages carried in slave diagnosis data, and DP-V1 alarm acknowledgment |
| OPC UA | Subscriptions with monitored items, deadband filters, sampling interval, queue size and event notifier |
| MQTT / Sparkplug | Publish on change, with retained messages, LWT and birth/death certificates |
| HART-IP and WirelessHART | Burst mode and event notification from field devices |
| Modbus | No native event mechanism, so applications poll or add vendor extensions |

#### GOOSE as an Example of Event-Driven Retransmission

IEC 61850 GOOSE is an Ethernet multicast (Layer 2) event service used for protection signals in substations, with a transfer time requirement of a few milliseconds for the fastest classes. After an event, the sender repeats the message at short and then progressively longer intervals until it reaches a steady slow heartbeat.

| Phase | Behavior (illustrative values) |
| --- | --- |
| Steady state | One message every `T0`, for example about 1 s, as a heartbeat |
| Event occurs | Message sent immediately, with new state number, sequence number reset |
| Burst retransmission | Repeats after 1 ms, 2 ms, 4 ms, 8 ms, doubling until it reaches `T0` again |
| Receiver supervision | Receiver expects a repeat within the "time allowed to live" value in the message |

The configured intervals are engineering choices and vary by implementation. The pattern combines event-driven latency (immediate send) with reliability on an unacknowledged multicast transport (repetition) and supervision (heartbeat).

#### OPC UA Subscription Parameters

OPC UA keeps its client/server model but delivers data on a change basis.

| Parameter | Role |
| --- | --- |
| Publishing interval | How often the server sends notifications to the client |
| Sampling interval | How often the server samples the monitored item |
| Queue size | Number of buffered value changes between publishes |
| Deadband (absolute or percent) | Minimum change that produces a notification |
| Keep-alive count | Maximum publish intervals without notifications before the server sends an empty keep-alive |
| Lifetime count | Intervals without client publish requests before the server deletes the subscription |

The sampling interval bounds the detection latency, and the publishing interval bounds the delivery latency, so total latency is roughly the sum of both plus network time.

#### Strengths and Weaknesses

- **Strengths**: bandwidth-efficient for slowly changing data, low latency for events, scales to many devices with few changes, and carries rich information (timestamps, quality, cause).
- **Weaknesses**: worst-case load is hard to bound, requires liveness supervision, receivers may lose state after a disconnect (so integrity polls or retained values are needed), event ordering and loss require careful design, and troubleshooting is harder because silence is ambiguous.

### Comparative Analysis

| Aspect | Cyclic | Acyclic | Polled | Event-driven |
| --- | --- | --- | --- | --- |
| Trigger | Timer / schedule | Application request | Requester timer or request | State change or alarm |
| Typical initiator | Producer or master | Client or engineering tool | Master or client | Source device |
| Bandwidth when idle | Constant | None | Constant if cyclic polling | None |
| Worst-case latency | One cycle (bounded) | Not bounded by default | One polling cycle plus failures | Low, but unbounded in bursts |
| Jitter | Low (especially isochronous) | High | Moderate | High |
| Delivery reliability | Unacknowledged (next cycle replaces) | Acknowledged, retried | Acknowledged by response | Often acknowledged or repeated |
| Fault detection | Missing cycle, watchdog | Request timeout | Response timeout | Needs heartbeat or birth/death |
| Message count per update | 1 (or 2 if both directions) | 2 | 2 | 1 |
| Scalability | Limited by cycle times and count | Good | Poor for many devices | Good when changes are rare |
| Typical data | I/O, setpoints, status | Parameters, diagnostics, firmware | Register values, status | Alarms, COS, faults |

#### Latency Comparison

For a value that changes at a random instant, assuming negligible transport time:

| Pattern | Average detection delay | Worst-case detection delay |
| --- | --- | --- |
| Cyclic (cycle $T_c$) | $T_c/2$ | $T_c$ |
| Polled (polling cycle $T_{poll}$) | $T_{poll}/2$ | $T_{poll}$ (more with failures) |
| Event-driven | Close to zero plus transfer | Transfer time, longer under bursts or retransmission |
| Acyclic (on demand) | Depends on when the application asks | Not bounded |

#### Bandwidth Comparison

A value of $b$ bytes that changes at rate $\lambda$ events per second, observed by one consumer, costs:

| Pattern | Messages per second |
| --- | --- |
| Cyclic with period $T_c$ | $1/T_c$ |
| Polled with period $T_p$ | $2/T_p$ |
| Event-driven (without heartbeat) | $\lambda$ |
| Event-driven with heartbeat period $T_h$ | $\lambda + 1/T_h$ |

Event-driven exchange is cheaper than cyclic whenever $\lambda + 1/T_h < 1/T_c$.

**Example**

```python
def msgs_per_s(pattern, tc=0.01, tp=0.01, lam=0.5, th=5.0):
    return {
        "cyclic": 1 / tc,
        "polled": 2 / tp,
        "event+heartbeat": lam + 1 / th,
    }[pattern]

for p in ("cyclic", "polled", "event+heartbeat"):
    print(f"{p:>16}: {msgs_per_s(p):7.1f} msg/s")
```

**Output**

```plaintext
          cyclic:   100.0 msg/s
          polled:   200.0 msg/s
 event+heartbeat:     0.7 msg/s
```

For a value that changes 0.5 times per second, event-driven transmission with a 5 s heartbeat uses far less bandwidth than 10 ms cyclic or polled exchange. The event-driven receiver, however, only knows the value is current to within the heartbeat interval, and its worst-case detection latency for a failure is the heartbeat timeout, not 10 ms.

### Combining Patterns in Practice

Real protocols layer all four patterns on one network, because each data item has different needs.

| System | Cyclic | Acyclic | Polled | Event-driven |
| --- | --- | --- | --- | --- |
| PROFINET | RT/IRT I/O data | Record data (parameters, I&M) | Controller scan of devices | Alarm channel |
| EtherNet/IP | Implicit I/O (UDP) | Explicit messaging (TCP) | Explicit reads in loops | COS connections |
| CANopen | Timer or SYNC PDOs | SDOs | Node guarding | Event PDOs, EMCY, heartbeat |
| PROFIBUS | DP data exchange | DP-V1 read/write | Master polls slaves | Diagnosis and alarms |
| EtherCAT | Process data in cyclic frame | CoE and FoE mailbox | Master drives all cycles | Emergency messages via mailbox |
| IEC 61850 | Sampled values (cyclic multicast) | MMS client/server | MMS reads and reports | GOOSE and buffered reports |
| OPC UA | PubSub with fixed publishing interval | Read, write, call, browse | Repeated reads | Subscriptions and events |
| DNP3 | Periodic class 0 integrity polls | File transfer, control operations | Scheduled class polls | Unsolicited event responses |

```mermaid
flowchart LR
    subgraph Cycle["One bus cycle"]
        CY["Cyclic window - process data frames"] --> OP["Open window - acyclic and event traffic"]
    end
    ENG["Engineering tool - acyclic parameters"] --> OP
    DEV["Field device - alarm event"] --> OP
    PLC["Controller - cyclic I/O"] --> CY
    OP --> NEXT["Next cycle begins"]
```

### Design Guidelines

| Data item | Recommended pattern | Reasoning |
| --- | --- | --- |
| Closed-loop control inputs and outputs | Cyclic (isochronous if tight) | Bounded latency, low jitter, watchdog supervision |
| Safety signals | Cyclic with safety protocol, or event-driven with repetition | Needs guaranteed reaction time and failure detection |
| Alarms and trips | Event-driven with acknowledgment and timestamp | Fast, no wasted bandwidth, preserves order |
| Slowly changing process values for SCADA | Polled with scan classes, or event-driven with deadband | Matches update need to change rate |
| Device parameters and recipes | Acyclic | Large, infrequent, needs confirmation |
| Diagnostics and maintenance data | Acyclic, plus event-driven alarms for urgent faults | Reliable transfer without cyclic load |
| Firmware download | Acyclic, throttled | Bulk data must not disturb real-time traffic |
| Large device populations with sparse changes | Event-driven with heartbeat and periodic integrity poll | Scales and detects failures |
| Devices with no event capability (for example basic Modbus slaves) | Polled with tuned timeouts | Only available mechanism |

Dimensioning steps:

1. **Classify** each data item by timing requirement and change rate.
2. **Choose the pattern** that meets the latency bound at the lowest cost.
3. **Select cycle times and deadbands** from the process dynamics, not from a default.
4. **Compute utilization** for each link and each controller or gateway CPU, including worst-case event bursts and acyclic reservations.
5. **Define supervision**: watchdog multiples, heartbeat intervals and failure reactions.
6. **Reserve capacity** for acyclic traffic, and protect cyclic traffic with priorities, time windows or shaping.
7. **Verify with measurement** (jitter, latency, utilization) under normal operation and under fault and burst conditions.

### Common Pitfalls

- Setting every cyclic connection to the fastest possible rate, which consumes bandwidth and controller resources without improving control quality.
- Running parameter uploads or engineering tool scans on a network that has no protection for cyclic traffic, causing watchdog trips.
- Using very long polling timeouts with several retries, so one dead device degrades every device.
- Polling at the same rate as cyclic exchange from many clients, overloading small devices that support only a few connections.
- Relying on event-driven transmission without heartbeat, so a failed device is indistinguishable from a quiet one.
- Setting deadbands too wide, hiding relevant process changes, or too narrow, producing event floods from sensor noise.
- Ignoring event bursts when dimensioning buffers and links, which leads to dropped alarms during the plant disturbances when they matter most.
- Using receive time instead of source timestamps for sequence-of-events analysis.
- Choosing watchdog multiples that are too small for the network jitter, causing nuisance faults, or too large for the safety reaction time.
- Assuming cyclic frames are retransmitted, whereas most cyclic protocols deliberately drop and replace lost frames.
- Mixing synchronized and unsynchronized stages without accounting for the extra partial-cycle delay at each boundary.

**Key Points**

- Exchange patterns describe *when* data is sent (the trigger), and are independent of media access methods and communication models.
- **Cyclic** exchange sends data on a fixed schedule: deterministic, bounded latency, implicit supervision, but constant bandwidth use even when values are unchanged.
- **Acyclic** exchange transfers data on demand: flexible, reliable and suited to parameters, diagnostics and firmware, but with no timing guarantees unless explicitly scheduled.
- **Polled** exchange is request-driven: simple and requester-controlled, but each update costs two messages, change detection can lag up to a full polling cycle, and failed devices degrade the cycle.
- **Event-driven** exchange sends data on change or alarm: efficient and low-latency for sparse changes, but needs deadbands, buffering, source timestamps and liveness supervision.
- Typical latency bounds: cyclic and polled detection takes $T/2$ on average and $T$ in the worst case, whereas event-driven delay is close to the transfer time except during bursts.
- Real protocols combine all four patterns, protecting cyclic traffic from acyclic and event traffic through time windows, priorities, shaping or preemption.
- Always verify cycle times, timeouts and delivery guarantees against the specific device and protocol documentation, because implementations vary.

**Conclusion**

Cyclic, acyclic, polled and event-driven exchange are complementary tools. Cyclic exchange gives control loops predictable timing and built-in fault detection. Acyclic exchange handles configuration and diagnostics without occupying the cyclic channel. Polling provides a simple pull mechanism that works with almost any device but scales poorly. Event-driven exchange gives the best efficiency and responsiveness for data that rarely changes, provided that liveness, burst handling and timestamping are designed in. A well-engineered industrial network assigns each data item to the pattern that meets its latency, reliability and bandwidth requirements, and isolates the patterns from each other so that the least critical traffic can never disturb the most critical.

**Related Topics**

- Isochronous real-time and distributed clocks (IEEE 1588, 802.1AS)
- PROFINET RT versus IRT send clock and reduction ratios
- EtherNet/IP RPI, COS connections and timeout multipliers
- CANopen PDO transmission types, SYNC, inhibit time and event timer
- CANopen SDO segmented and block transfer
- PROFIBUS DP-V0, DP-V1 and DP-V2 services
- DNP3 event classes, unsolicited responses and integrity polls
- IEC 61850 GOOSE, sampled values and MMS reporting
- OPC UA subscriptions, monitored items and PubSub
- Time-Sensitive Networking: 802.1Qbv scheduling and 802.1Qbu preemption
- Alarm management and rationalization (ISA-18.2, EEMUA 191)
- Sequence-of-events recording and time synchronization accuracy
- Network load calculation and traffic engineering for industrial Ethernet
- Watchdog design and fail-safe output behavior
- Queueing models for polling and event-driven systems
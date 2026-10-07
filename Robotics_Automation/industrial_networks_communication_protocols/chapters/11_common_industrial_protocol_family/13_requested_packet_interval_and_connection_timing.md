## Requested Packet Interval and Connection Timing


### Introduction

In EtherNet/IP, the timing of every cyclic I/O exchange is governed by a small set of parameters negotiated when a connection is opened. The central one is the **Requested Packet Interval (RPI)**, the update period an originator asks for. Around it sit the **Actual Packet Interval (API)**, the **Connection Timeout Multiplier**, production inhibit time, and the unconnected-message timing fields used during setup. Together they determine how fresh the data is, how much bandwidth and CPU a connection consumes, and how quickly a failure is detected.

**Refresher: Forward_Open.** Forward_Open (service code 0x54, or Large Forward_Open 0x5B) is the Connection Manager service, sent to Class 0x06, Instance 1, that establishes a CIP connection. It carries the RPI, network connection parameters, transport class/trigger, and connection path for both directions.

**Refresher: Implicit I/O messaging.** Implicit messaging exchanges cyclic connected UDP datagrams (port 2222) on a producer/consumer basis. There are no acknowledgments or retransmissions; a lost packet is superseded by the next scheduled one.

**Refresher: Originator and Target.** The originator (O) is the device that sends the Forward_Open, usually a scanner or controller. The target (T) receives it, usually an adapter or drive. O→T is the originator-to-target direction and T→O is the reverse.

### Key Points

- The **RPI** is specified in **microseconds**, independently for the O→T and T→O directions
- The target answers with the **API**, the interval it can actually deliver, which may differ from the RPI
- Connection loss is detected by an **inactivity watchdog** equal to the API multiplied by the **Connection Timeout Multiplier**
- Timing is supervised **per consumer**: each side times out if no valid packet arrives in its window
- **Change of State (COS)** and **application-triggered** connections use the RPI differently from cyclic ones
- Shorter RPIs raise network load, CPU load, and connection-count pressure; the goal is the slowest RPI that meets the process requirement
- Standard EtherNet/IP timing is soft real-time; tight synchronization relies on CIP Sync (IEEE 1588)

### Timing Parameter Overview

| Parameter | Where Defined | Unit | Meaning |
| --- | --- | --- | --- |
| RPI (O→T, T→O) | Forward_Open request | µs | Requested update period per direction |
| API (O→T, T→O) | Forward_Open reply | µs | Interval the target commits to |
| Connection Timeout Multiplier | Forward_Open request | encoded 0-7 | Scales the API to give the inactivity watchdog |
| Production Inhibit Time | Connection path (network segment) | ms | Minimum time between COS productions |
| Priority/Time_tick, Time-out_ticks | Forward_Open request | tick-based | Timing of the unconnected Forward_Open message itself |
| Encapsulation Timeout | SendRRData header | seconds | How long the target should wait to process an unconnected request |
| Expected Packet Rate | Connection Object | ms | Value derived from API used for supervision |

```mermaid
flowchart LR
    A["Originator requests RPI"] --> B["Target evaluates capability"]
    B --> C{"RPI supported?"}
    C -- "Yes" --> D["API = RPI or nearest supported rate"]
    C -- "No" --> E["Reject: extended status 0x0111"]
    D --> F["Forward_Open reply returns API"]
    F --> G["Watchdog = API x Timeout Multiplier"]
```

### RPI and API

The **RPI** expresses the originator's desired producing period. In the Forward_Open request it appears twice, once for each direction:

| Field | Size | Meaning |
| --- | --- | --- |
| O→T RPI | 4 bytes (UDINT) | Period at which the originator produces and the target expects data |
| T→O RPI | 4 bytes (UDINT) | Period at which the target produces and the originator expects data |

The target may accept the RPI unchanged or adjust it to a value it can support, for example rounding to a multiple of its internal scheduling tick. The result is returned as the **API** for each direction in the Forward_Open reply. If the target cannot support the requested rate at all, it rejects the request (general status 0x01, extended status 0x0111, RPI not supported; other codes such as 0x0112 and 0x0113 refer to RPI out-of-range and resource limits respectively, and meanings should be confirmed against the current ODVA specification).

Two practical consequences follow:

- The API, not the RPI, is what both sides use for supervision, so an adjusted API changes the watchdog.
- Because the two directions are independent, an asymmetric configuration is legal, such as a fast T→O input rate and a slower O→T output rate.

| Typical RPI Range | Common Application |
| --- | --- |
| 1 - 5 ms | Drives, servo interfaces, fast discrete I/O |
| 5 - 20 ms | General discrete I/O, valve manifolds |
| 20 - 100 ms | Analog I/O, process instruments |
| 100 ms and above | Slowly changing data, diagnostics, supervisory devices |

Ranges are illustrative; achievable values depend on the device and its documentation [Inference: vendor-dependent].

### Connection Timeout Multiplier

The **Connection Timeout Multiplier** is a one-byte code in the Forward_Open request. It selects a multiplier applied to the API to form the inactivity watchdog:

| Code | Multiplier |
| --- | --- |
| 0 | ×4 |
| 1 | ×8 |
| 2 | ×16 |
| 3 | ×32 |
| 4 | ×64 |
| 5 | ×128 |
| 6 | ×256 |
| 7 | ×512 |

$$T_{watchdog} = \text{API} \times 2^{\,\text{code}+2}$$

If a consumer receives no valid packet on the connection within $T_{watchdog}$, it declares the connection timed out. The consumer then closes its side, and the application acts on the loss, typically raising a fault or moving outputs to a configured fail-safe state.

**Worked example 1.** API = 5 ms, code = 2 (multiplier 16):

$$T_{watchdog} = 5\ \text{ms} \times 16 = 80\ \text{ms}$$

**Worked example 2.** API = 2 ms, code = 0 (multiplier 4):

$$T_{watchdog} = 2\ \text{ms} \times 4 = 8\ \text{ms}$$

With a multiplier of 4, up to three consecutive packets can be lost or delayed before the fourth interval expires. Each received valid packet restarts the timer.

| Multiplier Choice | Effect |
| --- | --- |
| Low (×4) | Fast fault detection; sensitive to jitter and brief congestion |
| Medium (×16 to ×32) | Tolerates transient loss; common for general I/O |
| High (×128 and above) | Very tolerant; fault detection may be slow relative to process needs |

Many engineering tools expose this as a "timeout multiplier" or compute the timeout automatically. Some tools present a "Connection Timeout" in milliseconds instead of the code.

### Timeout Supervision in Both Directions

Each direction has its own consumer and therefore its own watchdog:

| Direction | Producer | Consumer | Consumer's Action on Timeout |
| --- | --- | --- | --- |
| O→T | Originator | Target | Target closes connection; outputs go to their fault/idle state per device configuration |
| T→O | Target | Originator | Originator flags a connection fault; input data is marked bad |

```mermaid
sequenceDiagram
    participant O as Originator
    participant T as Target
    O->>T: Forward_Open (RPI 10 ms, multiplier code 0)
    T-->>O: Reply (API 10 ms)
    loop Normal operation
        O->>T: Output packet each 10 ms
        T->>O: Input packet each 10 ms
    end
    Note over T: No O to T packet for 40 ms
    T->>T: Watchdog expires, connection closed, outputs to fault state
    Note over O: No T to O packet for 40 ms
    O->>O: Watchdog expires, connection fault flagged
```

Because the target's outputs depend on the O→T watchdog, this is the timer that defines how long a machine keeps running on stale commands after the controller or network fails. Safety functions are not built on this mechanism; they use CIP Safety with its own timing rules.

### Trigger Types and Their Use of Timing

| Trigger | Production Rule | Role of RPI | Watchdog Basis |
| --- | --- | --- | --- |
| Cyclic | Send every RPI regardless of change | Exact production period | API × multiplier |
| Change of State (COS) | Send on change, plus heartbeat | Heartbeat period; production inhibit time limits the fastest rate | Heartbeat interval × multiplier |
| Application-triggered | Application decides | Maximum interval between productions | API × multiplier |

**Production Inhibit Time.** For COS connections, an optional inhibit time (in milliseconds, carried in a network segment of the connection path) sets the minimum spacing between two consecutive productions. It prevents a rapidly changing input from flooding the network. The value 0 means no inhibit [Inference: behavior of COS with respect to RPI varies between implementations; consult the target's documentation].

### Timing of the Forward_Open Message Itself

The unconnected Forward_Open request carries its own timing fields, separate from the RPI:

| Field | Size | Meaning |
| --- | --- | --- |
| Priority/Time_tick | 1 byte | Bits 0-3 select the tick time as $2^{n}$ ms; bit 4 is the priority bit |
| Time-out_ticks | 1 byte | Number of ticks the request may take to complete |

$$T_{request} = \text{Time-out\_ticks} \times 2^{\,\text{tick\_time}}\ \text{ms}$$

**Worked example.** Tick time code 10 gives 1024 ms per tick; with Time-out_ticks = 5, the request timeout is about 5.1 s. The SendRRData **Encapsulation Timeout** (in seconds) is a separate, lower-level control, and a value of 0 defers to CIP-level timing.

### Jitter, Latency, and Data Age

RPI defines when packets are produced, not when the application uses them. End-to-end data age combines several components:

$$\text{Data age}_{max} \approx T_{sample} + \text{RPI}_{T \to O} + T_{network} + T_{scan}$$

| Component | Description |
| --- | --- |
| $T_{sample}$ | Delay between the physical event and the target's sampling of it |
| RPI | Wait until the next production |
| $T_{network}$ | Switch and wire delay, queueing, and jitter |
| $T_{scan}$ | Wait until the controller's program scan consumes the data |

**Worked example.** A 10 ms RPI, a 10 ms controller scan, 1 ms sample delay, and 0.5 ms network delay give a worst-case data age near 21.5 ms. A round trip from an input change to an output response can approach the sum of both directions' RPIs plus two scan periods in the worst case.

| Jitter Source | Mitigation |
| --- | --- |
| Switch queueing behind bulk traffic | DSCP/802.1p prioritization of I/O |
| Multicast flooding | IGMP snooping with a querier |
| Explicit-message bursts on the same link | Limit explicit traffic; schedule diagnostics |
| Controller scan misalignment | Align RPI with task period; use periodic tasks |
| Target CPU load | Avoid excessive RPIs and heavy configuration traffic |

Controllers often deliver I/O data asynchronously to the program scan. Unless the I/O update is tied to a periodic task, the effective sampling of the data by logic can be delayed by up to a full scan.

### Bandwidth, CPU, and Connection Budgeting

Each connection consumes network bandwidth and adapter resources in proportion to its packet rate:

$$\text{Packet rate} = \frac{1}{\text{RPI}}$$



$$\text{Bandwidth (bit/s)} \approx \frac{8 \times (\text{Frame} + 20)}{\text{RPI (s)}} \times N_{\text{connections}}$$

Here Frame is the Ethernet frame size including FCS, and the additional 20 bytes represent preamble and inter-frame gap.

**Worked example.** 40 connections, each producing 92-byte frames in each of two directions at a 10 ms RPI:

$$\text{One direction: } \frac{8 \times 112}{0.010} = 89{,}600\ \text{bit/s}$$



$$\text{Total} = 89{,}600 \times 2 \times 40 = 7{,}168{,}000\ \text{bit/s} \approx 7.2\ \text{Mbit/s}$$

That is about 7% of a 100 Mbit/s link, which is comfortable, but dropping the RPI to 1 ms would raise it to roughly 72 Mbit/s and would likely overload both the link and many adapters.

| Resource | Constraint |
| --- | --- |
| Link bandwidth | Aggregate I/O plus explicit and multicast traffic |
| Packets per second (PPS) | Controller Ethernet module and adapter limits, often expressed as PPS rather than bit/s |
| Connection count | Each adapter and each communication module supports a finite number of connections |
| Adapter CPU | Very short RPIs on many connections can saturate a small device |

Vendors publish module limits for connections and packets per second. Use these figures when sizing, and note that behavior at the limits varies by product [Inference: limit values vary by vendor and model].

### Design Guidance

1. **Derive the RPI from the process requirement.** Choose the slowest RPI that still meets response, control loop, and safety-of-process needs.
2. **Match the RPI to the controller task period.** An RPI that is a small fraction of the scan period adds load without improving effective update rates.
3. **Use a timeout multiplier that tolerates realistic jitter.** Multipliers of ×4 are aggressive and appropriate only for well-controlled networks.
4. **Set asymmetric RPIs when appropriate.** Slow-changing outputs need not update as often as fast inputs.
5. **Prefer COS with a moderate heartbeat for sparse data.** Reduces load when values rarely change, subject to device support.
6. **Validate with measurement.** Capture traffic and calculate inter-arrival statistics rather than trusting the configured value.
7. **Leave headroom.** Sizing to a large fraction of adapter or link capacity increases sensitivity to bursts.

### Example

**Example: Computing timing parameters from a Forward_Open**

The following Python sketch decodes RPI, multiplier, and derived values, and estimates bandwidth for a connection.

```python
import struct

def decode_timing(rpi_ot_us, rpi_to_us, mult_code, payload_bytes):
    multiplier = 1 << (mult_code + 2)              # 4, 8, 16 ... 512
    wd_ot_ms = (rpi_ot_us / 1000.0) * multiplier   # target-side watchdog
    wd_to_ms = (rpi_to_us / 1000.0) * multiplier   # originator-side watchdog
    overhead = 14 + 20 + 8 + 2 + 2 + 2 + 4 + 4 + 2 + 2 + 2 + 4  # Ethernet..CIP seq + FCS
    frame = overhead + payload_bytes
    bps_ot = 8 * (frame + 20) / (rpi_ot_us / 1e6)
    bps_to = 8 * (frame + 20) / (rpi_to_us / 1e6)
    return {
        "multiplier": multiplier,
        "watchdog_O_to_T_ms": wd_ot_ms,
        "watchdog_T_to_O_ms": wd_to_ms,
        "bandwidth_O_to_T_kbps": bps_ot / 1000,
        "bandwidth_T_to_O_kbps": bps_to / 1000,
    }

def parse_forward_open_rpi(fo_body):
    """Extract RPI and timeout multiplier from a standard Forward_Open request body.
    Layout: tick(1) timeout_ticks(1) O2T_ID(4) T2O_ID(4) serial(2) vendor(2)
            orig_serial(4) mult(1) reserved(3) O2T_RPI(4) O2T_params(2)
            T2O_RPI(4) T2O_params(2) ...
    """
    mult_code = fo_body[18]
    o2t_rpi, = struct.unpack_from("<I", fo_body, 22)
    t2o_rpi, = struct.unpack_from("<I", fo_body, 28)
    return o2t_rpi, t2o_rpi, mult_code

print(decode_timing(rpi_ot_us=20000, rpi_to_us=10000, mult_code=1, payload_bytes=32))
```

**Output**

```plaintext
{'multiplier': 8, 'watchdog_O_to_T_ms': 160.0, 'watchdog_T_to_O_ms': 80.0,
 'bandwidth_O_to_T_kbps': 47.2, 'bandwidth_T_to_O_kbps': 94.4}
```

The bandwidth figures use a fixed overhead assumption for a Class 1 packet and do not include the 4-byte Run/Idle header on O→T data or any VLAN tag. Results are estimates, and the byte offsets in `parse_forward_open_rpi` apply to the standard (not Large) Forward_Open layout as described above.

### Measuring and Verifying Timing

| Method | What It Shows |
| --- | --- |
| Wireshark I/O graphs and inter-arrival times (`udp.port == 2222`, `frame.time_delta_displayed`) | Actual production period and jitter |
| Sequence number inspection | Lost or duplicated packets |
| Controller diagnostics | Connection status, packet counters, connection timeout counts |
| Device web pages and CIP diagnostic objects | Adapter-side counters and connection state |
| Port mirroring or a network TAP | Non-intrusive capture at the switch |

Checks to perform:

1. Confirm the API in the Forward_Open reply matches expectations.
2. Compare measured mean inter-arrival time to the API.
3. Compute the maximum observed gap and confirm it is well below the watchdog time.
4. Inspect Class 1 sequence counts for gaps.
5. Repeat under peak network load, such as during explicit traffic bursts or file transfers.

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Intermittent connection timeouts | Watchdog too tight relative to jitter; congestion | Raise the multiplier or RPI; add QoS |
| Forward_Open rejected with RPI-related extended status | Requested RPI outside the target's supported range | Choose a supported RPI per the EDS file |
| Measured period differs from configured RPI | Adapter rounded to the API; controller scheduling | Read the API from the reply; adjust expectations |
| Rising controller CPU as I/O is added | Aggregate PPS or connection load too high | Increase RPIs; use COS; split across modules |
| Timeouts only during large explicit transfers | Explicit traffic competing with I/O | Prioritize I/O by DSCP; rate-limit explicit traffic |
| Multicast connection drops after minutes | IGMP membership aging without a querier | Enable a querier on the segment |

Behavior varies by vendor and firmware version.

### Security and Reliability Considerations

- An attacker able to flood a device or link can push jitter beyond the watchdog and force connection timeouts, so rate limiting and segmentation contribute to availability
- Standard implicit I/O is neither authenticated nor encrypted; **CIP Security** (DTLS for implicit traffic) adds protection, and the added processing may affect the achievable RPI on constrained devices [Inference: performance impact depends on hardware]
- Short watchdogs improve failure detection but increase the chance of nuisance trips; choose them in line with a risk assessment rather than by default

### Conclusion

The RPI, API, and Connection Timeout Multiplier form the timing contract of an EtherNet/IP connection. The originator requests an update rate, the target confirms what it can deliver, and each consumer supervises the stream with a watchdog derived from that rate. Good design balances data freshness against network, CPU, and connection-count limits, uses multipliers that tolerate realistic jitter, and verifies actual behavior with packet captures rather than relying on configured values alone.

### Related Topics

- Forward_Open and Large Forward_Open parameter encoding
- Transport classes, trigger types, and production inhibit time
- Connection Object state machine and Expected Packet Rate
- QoS, DSCP marking, and IEEE 802.1Q/p prioritization for I/O
- IGMP snooping and querier configuration
- CIP Sync and IEEE 1588 time synchronization
- CIP Motion update cycles and connection timing
- CIP Safety timing: connection reaction time and safety time expectation
- Controller task scheduling and I/O update alignment
- Wireshark analysis of inter-arrival jitter and packet loss
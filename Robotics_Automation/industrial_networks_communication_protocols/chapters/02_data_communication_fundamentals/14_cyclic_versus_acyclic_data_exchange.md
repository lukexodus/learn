## Cyclic versus Acyclic Data Exchange

### Overview

Industrial communication systems carry two fundamentally different classes of traffic:

- **Cyclic data exchange**: data transferred repeatedly at a fixed, configured period, regardless of whether the values have changed. Transfers are scheduled in advance, so timing is predictable.
- **Acyclic data exchange** (also called **event-driven**, **sporadic**, or **on-demand** exchange): data transferred only when needed, triggered by an application request, an operator action, a diagnostic event, or a value change. Timing is not fixed in advance.

Cyclic exchange serves **process and control data** (I/O values, setpoints, feedback, status words) where the control application needs fresh data every scan. Acyclic exchange serves **parameters, configuration, diagnostics, alarms, and engineering access**, where data is large, infrequent, or unpredictable in timing.

Most industrial protocols carry both classes over the same physical network, so a central design task is to **reserve bandwidth and time for cyclic traffic** while still allowing acyclic traffic to be served without disturbing control determinism.

**Key Points**

- Cyclic exchange trades bandwidth efficiency for determinism: data is sent every period even if unchanged.
- Acyclic exchange trades determinism for efficiency and flexibility: data is sent only when needed, and delivery time is best-effort or bounded only loosely.
- Cyclic traffic is typically **connection-based and configured at commissioning**; acyclic traffic is typically **request-response and issued at runtime**.
- Protocols separate the two classes using time slots, priority classes, separate channels, or separate services.
- The correct classification of a data item (cyclic vs. acyclic) is a design decision affecting network load, control-loop quality, and diagnostics capability.

### Key Terminology

| Term | Definition |
| --- | --- |
| Cycle time | The fixed period at which a cyclic transfer repeats |
| Update time / RPI | The interval at which a producer refreshes cyclic data (RPI = Requested Packet Interval in CIP) |
| Bus cycle | One complete pass of all scheduled communication on a network |
| Process data | Cyclic data used directly by control logic (I/O images, setpoints, feedback) |
| Service data / Parameter data | Acyclic data used for configuration, diagnostics, and identification |
| Jitter | Variation in the actual transfer time relative to the nominal cycle |
| Watchdog / Connection timeout | A monitor that declares a fault if expected cyclic data does not arrive within a set time |
| Isochronous | Cyclic exchange synchronized to a common clock with very low jitter |
| Event-driven | Transfer triggered by a change of state or condition |
| Change of State (COS) | Transmission triggered by a data value change rather than the clock |
| Best-effort | Delivery with no guaranteed upper bound on latency |
| Implicit messaging | Cyclic, connection-based exchange whose content meaning is fixed by configuration |
| Explicit messaging | Self-describing request-response messages carrying a service code and object path |

### Cyclic Data Exchange

#### Description

In cyclic exchange, a **sender** (producer, master, or controller) transmits a defined data block at a constant interval, and a **receiver** consumes it every cycle. The content layout (which bytes mean what) is fixed during configuration, so each message carries **only the data values**, with no per-message metadata such as tag names or service codes. This keeps frames small and processing fast.

```mermaid
sequenceDiagram
    participant C as Controller
    participant D as IO Device
    loop Every cycle (fixed period T)
        C->>D: Output data (setpoints)
        D-->>C: Input data (feedback, status)
    end
    Note over C,D: Content layout fixed at configuration
```

#### Timing Model

Let $T_c$ be the cycle time. The ideal transmission instants of the $k$-th cycle are:

$$t_k = t_0 + k \cdot T_c$$

The **jitter** of the $k$-th transfer is the deviation of the actual time $t_k^{actual}$ from that ideal instant:

$$J_k = t_k^{actual} - t_k$$

A cyclic system's quality is characterized by the maximum absolute jitter $\max_k |J_k|$ and by the worst-case end-to-end latency. Motion control commonly demands jitter in the microsecond to sub-microsecond range (for example, isochronous drive synchronization), whereas process automation tolerates jitter in the tens of milliseconds. [Specific requirements vary by application and standard; verify against the relevant specification.]

#### Update Rate and Bandwidth

For a cyclic connection with payload size $S$ bytes per message and frame overhead $O$ bytes, the network load is:

$$B_{cyc} = \frac{(S + O) \cdot 8}{T_c} \quad \text{(bits per second)}$$

For a network with $N$ cyclic connections having individual sizes $S_i$, overheads $O_i$, and cycle times $T_{c,i}$:

$$B_{total} = \sum_{i=1}^{N} \frac{(S_i + O_i) \cdot 8}{T_{c,i}}$$

The link utilization is $U = B_{total} / R$, where $R$ is the link rate. To preserve headroom for acyclic traffic and for scheduling variations, designers commonly keep cyclic utilization well below the link capacity. [The specific target percentage is a design choice, not a universal rule.]

#### Fault Supervision

Because cyclic data arrives at known intervals, its **absence** is itself information. Receivers implement a **watchdog** with timeout:

$$T_{wd} = m \cdot T_c$$

where $m$ is a configurable multiplier (commonly a small integer such as 3 or 4 in many systems, sometimes configured as a "watchdog factor" or "timeout multiplier"). If no valid message is received within $T_{wd}$, the receiver declares a communication fault and applies a defined **fail-safe state** (hold last value, set to zero, or apply a safe substitute value). A larger $m$ tolerates transient losses but delays fault detection; a smaller $m$ detects faults faster but risks nuisance trips.

**Data validity** may additionally be signaled through **provider/consumer status bytes** (for example, PROFINET IOPS/IOCS) or run/idle flags.

#### Cyclic Traffic Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Strict periodic | Fixed period, fixed data | I/O scanning, drive setpoints |
| Synchronous (isochronous) | Cycle aligned to a common clock | Multi-axis motion, coordinated drives |
| Multi-rate cyclic | Different connections with different periods | Fast motion I/O with slower process I/O |
| Polled cyclic | Master addresses each slave in turn each cycle | Modbus RTU polling, PROFIBUS DP |
| Broadcast/multicast cyclic | One producer, many consumers per cycle | CIP implicit I/O, CANopen PDO |
| Summation frame | One frame passes all devices each cycle | EtherCAT |

#### Advantages

- Deterministic timing suited to closed-loop control.
- Small, fixed-format frames with low protocol overhead.
- Implicit fault detection via missing updates.
- Predictable bandwidth usage, simplifying network dimensioning.
- Simple data model on the receiving side (memory-mapped I/O images).

#### Disadvantages

- Bandwidth is consumed even when data does not change.
- All data in a connection is refreshed at the same rate, so slow-changing values waste capacity when packaged with fast ones.
- Requires configuration and engineering effort (assemblies, mapping, cycle-time selection).
- Not suitable for large, rare, or variable-size transfers.
- Fixed data layout offers little runtime flexibility.

**Example**

A PLC exchanges data with a remote I/O block every 4 ms (cycle time $T_c = 4$ ms). The output message is 8 bytes and the input message is 12 bytes, with 60 bytes of combined Ethernet/IP/UDP/CIP overhead per frame (illustrative figure; actual overhead depends on the protocol stack and frame contents).

Load for the output direction:

$$B_{out} = \frac{(8 + 60) \cdot 8}{0.004} = 136{,}000 \ \text{bit/s} = 136 \ \text{kbit/s}$$

Load for the input direction:

$$B_{in} = \frac{(12 + 60) \cdot 8}{0.004} = 144{,}000 \ \text{bit/s} = 144 \ \text{kbit/s}$$

If the watchdog multiplier is $m = 4$, the timeout is $T_{wd} = 4 \cdot 4 \text{ ms} = 16$ ms, so the receiver declares a fault if no valid frame arrives within 16 ms.

**Output**

```plaintext
Cycle 1 (t = 0 ms):   PLC -> IO: [Out Data]   IO -> PLC: [In Data]
Cycle 2 (t = 4 ms):   PLC -> IO: [Out Data]   IO -> PLC: [In Data]
Cycle 3 (t = 8 ms):   PLC -> IO: [Out Data]   IO -> PLC: [In Data]
...
If frames stop for > 16 ms -> watchdog fault -> outputs go to safe state
```

### Acyclic Data Exchange

#### Description

In acyclic exchange, a transfer is **initiated only when the application needs it**. Each transfer is typically **self-describing**: the message carries a service (read, write, notify), an addressing path (object, index, or tag), and possibly a length. This makes acyclic messaging flexible but heavier per message than cyclic.

Acyclic traffic covers several categories:

| Category | Examples |
| --- | --- |
| Parameter access | Reading or writing drive parameters, sensor scaling, filter settings |
| Configuration and commissioning | Device configuration, firmware download, parameter set upload/download |
| Diagnostics | Reading diagnostic buffers, error codes, device health counters |
| Identification and maintenance | Reading serial numbers, firmware versions, I&M data |
| Alarms and events | Threshold violations, device faults, process alarms |
| Engineering and HMI access | Engineering tool sessions, screen refreshes, on-demand values |
| File and bulk transfer | Recipes, logs, firmware images |

#### Triggering Mechanisms

```mermaid
flowchart TD
    A[Acyclic Data Exchange] --> B[Application-Requested]
    A --> C[Event-Triggered]
    A --> D[Change-Triggered]
    B --> B1[Read or write parameter<br/>Client request-response]
    C --> C1[Alarm or diagnostic event<br/>Device-initiated notification]
    D --> D1[Change of State<br/>Send only on value change]
```

- **Application-requested (on-demand)**: a client sends a request (read/write) and receives a response.
- **Event-triggered**: a device autonomously raises an alarm, diagnostic, or notification when a condition occurs.
- **Change-of-state (COS)**: data is transmitted only when a value changes (often with a heartbeat or maximum interval as fallback).

#### Timing Behavior

Acyclic transfers typically have **no hard deadline**. The service time depends on the network load, the device's internal processing, and how much time the protocol reserves for acyclic traffic. The round-trip time of an acyclic transaction can be modeled as:

$$T_{acyc} = t_{queue} + t_{tx,req} + t_{proc} + t_{tx,resp}$$

where $t_{queue}$ is the wait until an acyclic opportunity is available (for example, until the acyclic phase of the bus cycle begins), $t_{proc}$ is the device's internal service time, and $t_{tx}$ terms are transmission times.

In cycle-based protocols where acyclic traffic is served only in dedicated windows, $t_{queue}$ can be up to roughly one bus cycle:

$$t_{queue} \leq T_c$$

For large transfers that must be **segmented** across multiple cycles (for example, a large parameter block or firmware chunk moved a fixed number of bytes per cycle), the total transfer time is approximately:

$$T_{transfer} \approx \left\lceil \frac{L}{P_{acyc}} \right\rceil \cdot T_c$$

where $L$ is the total data length and $P_{acyc}$ is the payload of acyclic data that can be carried per cycle.

#### Reliability

Since acyclic transfers are single events, they typically rely on **acknowledgment and retry** mechanisms:

- The response confirms successful execution (or reports an error code).
- The requester applies a **timeout** and may retry.
- Retries of non-idempotent operations (such as "start", "toggle", or "increment") risk duplicate execution; well-designed commands use explicit state values or sequence numbers to be safe under retry.

#### Advantages

- Bandwidth is used only when needed.
- Supports variable-length and large data transfers (with segmentation).
- Flexible and self-describing, so access to any object or parameter is possible at runtime.
- Enables diagnostics, identification, and maintenance functions without changing the cyclic configuration.
- No configuration change needed to read a new parameter.

#### Disadvantages

- No guaranteed latency; delivery can be delayed by cyclic traffic or by device load.
- Higher per-message overhead.
- The absence of data does not signal a fault (silence is normal).
- Excessive acyclic requests (such as aggressive polling by many tools) can disturb cyclic performance if the protocol or device does not isolate the two classes.
- Requires request/response logic, error handling, and possible retry logic in the application.

**Example**

A drive parameter read using an acyclic service:

```plaintext
Request  (Controller -> Drive):
   Service:  Read parameter
   Address:  Parameter number 1234 (motor rated current)

Response (Drive -> Controller):
   Status:   Success
   Value:    12.5 (A)
```

The transaction occurs once, when the engineering software or program logic requests it, and does not repeat unless requested again.

### Comparison

| Aspect | Cyclic | Acyclic |
| --- | --- | --- |
| Trigger | Timer (fixed period) | Application request, event, or change |
| Timing | Deterministic, low jitter | Non-deterministic or loosely bounded |
| Data type | Process data (I/O, setpoints, feedback) | Parameters, diagnostics, alarms, files |
| Message structure | Fixed layout, minimal overhead | Self-describing, higher overhead |
| Configuration | Configured at commissioning | Used dynamically at runtime |
| Bandwidth use | Constant, whether data changes or not | Proportional to activity |
| Fault detection | Loss of updates detected by watchdog | Timeout on individual request |
| Payload size | Small to moderate | Small to large (segmented) |
| Direction | Producer/consumer or master/slave, typically paired | Request-response, or device-initiated notification |
| Typical priority | High | Lower (best-effort) |
| Determinism impact | Provides determinism | Can degrade it if unmanaged |

### Coexistence Strategies

Since both classes share the same network, protocols implement mechanisms to keep acyclic traffic from harming cyclic timing.

#### Time-Division Separation

The bus cycle is divided into phases: a reserved cyclic (real-time) phase and an open acyclic phase.

```mermaid
gantt
    title One Bus Cycle: Cyclic and Acyclic Phases
    dateFormat  X
    axisFormat %s
    section Cycle
    Sync           :0, 1
    Cyclic phase (reserved)   :1, 6
    Acyclic phase (open)      :6, 9
    Idle/guard     :9, 10
```

- **PROFINET IRT**: the communication cycle contains a reserved isochronous phase for real-time frames and an open phase for standard TCP/IP and acyclic traffic.
- **SERCOS III**: fixed cycle with a real-time channel and a non-real-time (IP) channel.
- **ControlNet**: the Network Update Time is divided into a scheduled phase (cyclic), an unscheduled phase (acyclic), and a guardband.
- **IEEE 802.1Qbv (TSN)**: time-aware shaper opens and closes egress queue gates on a schedule, isolating scheduled traffic from best-effort traffic.

#### Priority-Based Separation

Frames carry a priority marking, and switches or nodes serve high-priority queues first.

- **IEEE 802.1Q/802.1p** VLAN priority tags (PCP field) on Ethernet.
- **PROFINET RT** frames use a high priority (commonly VLAN priority 6), while acyclic and standard traffic uses lower priorities. [Confirm the exact priority values used in a given deployment.]
- **CAN** uses identifier-based arbitration, giving lower identifiers higher priority, so cyclic process data and acyclic service data can be separated through identifier assignment.

#### Channel or Service Separation

Different protocol services or transport channels are used for each class.

- **CANopen**: PDOs carry cyclic (or event-driven) process data, while SDOs carry acyclic parameter access.
- **EtherNet/IP (CIP)**: implicit messaging (Class 1, UDP) for cyclic I/O; explicit messaging (Class 3 or UCMM, typically TCP or UDP) for acyclic access.
- **PROFIBUS DP**: DP-V0 cyclic exchange; DP-V1 adds acyclic read/write services (MS1, MS2) interleaved into the cycle.
- **PROFINET**: cyclic RT/IRT frames for I/O data; acyclic record data read/write and alarms via a separate service channel (often using UDP/RPC for record data).
- **Modbus RTU/TCP**: no explicit separation; a master's polling loop implements cyclic behavior through repeated reads, and configuration or diagnostic access uses the same request-response mechanism.

#### Bandwidth Reservation and Shaping

- Limit the acyclic rate at the source (throttling engineering tools, limiting the number of concurrent sessions).
- Use **QoS queues, traffic shaping, and rate limiting** on managed switches.
- Size the acyclic budget explicitly, for example:

$$B_{acyc,max} = R - B_{cyc,total} - B_{reserve}$$

where $R$ is the link rate, $B_{cyc,total}$ is the total cyclic load, and $B_{reserve}$ is a safety margin.

### Protocol Examples

#### PROFIBUS DP

- **DP-V0**: cyclic data exchange between master and slaves (polling); diagnostics returned via diagnostic telegrams.
- **DP-V1**: adds acyclic read/write of data records and alarm handling, executed in time reserved within the cycle.
- The **Target Token Rotation Time** ($T_{TR}$) determines the time available in the bus cycle for acyclic transfers after cyclic polling is complete.

#### PROFINET

- **Cyclic**: RT (Real-Time, Layer 2 frames with a defined EtherType 0x8892) and IRT (Isochronous Real-Time, scheduled) data exchange between an IO Controller and IO Devices, with a **send clock** and **reduction ratio** defining the update time per device.
- **Acyclic**: record data read/write (parameterization and diagnostics), alarms, and the DCP/LLDP protocols for discovery and neighborhood detection.
- **Relationship**: update time is expressed as

$$T_{update} = SendClock \times ReductionRatio$$

where the send clock is the base cycle unit and the reduction ratio is an integer factor allowing slower devices to update less often. [Available values depend on device and controller capabilities.]

#### EtherNet/IP and CIP

- **Implicit (cyclic)**: connections established via **Forward_Open**, exchanging I/O data at the configured RPI, commonly over UDP port 2222; triggered by cyclic timer, change-of-state, or application object.
- **Explicit (acyclic)**: request-response messages using services such as Get_Attribute_Single, Set_Attribute_Single, and generic services over TCP port 44818 (or UDP for some messages).
- **Trigger types** for connections include **cyclic**, **change of state**, and **application-triggered**, illustrating that a "cyclic" configuration and a "COS" configuration are both connection-based but differ in how transmission is triggered (with COS typically still carrying a heartbeat at a slower period to maintain the connection).

#### CANopen

- **PDO** (Process Data Object): cyclic, synchronous (triggered by a SYNC message), or event-driven (COS/timer) transmission; no protocol overhead beyond the CAN frame.
- **SDO** (Service Data Object): acyclic access to the object dictionary using a confirmed client-server protocol, with segmented or block transfer for larger data.
- **Emergency (EMCY)** messages: device-initiated, event-triggered fault notifications.
- **Heartbeat/Node guarding**: cyclic supervision messages that detect node loss.

#### Modbus

- Modbus does not distinguish cyclic and acyclic at the protocol level. A **master implements cyclic behavior** by repeatedly issuing read/write requests at a fixed scan rate and treats configuration or diagnostic reads as ad-hoc requests inserted into the polling loop.

#### OPC UA

- **Cyclic-like**: subscriptions with **monitored items** and a configured **publishing interval** and **sampling interval**; notifications are sent only when values change (report by exception), with keep-alive messages during quiet periods.
- **Acyclic**: Read, Write, Call, and Browse services on demand.
- **OPC UA PubSub** provides cyclic (periodic publish) distribution and, combined with TSN, can approach deterministic behavior.

#### EtherCAT

- **Cyclic**: process data objects carried in the cyclic frame that passes through all devices each cycle.
- **Acyclic**: **mailbox communication** (CoE, FoE, EoE, SoE) used for parameterization, file transfer, and Ethernet tunneling; mailbox data is transported in the same frame stream without disturbing the cyclic process data.

#### IO-Link

- **Process data**: cyclic exchange between master and device at the device's configured cycle time.
- **On-request data**: acyclic access to parameters and identification via ISDU (Index Service Data Unit).
- **Events**: device-initiated diagnostic messages.
- **Data storage**: automatic parameter backup and restore.

### Design Guidelines

1. **Classify each data item**: put data used every control cycle (I/O, setpoints, feedback, status) in the cyclic channel; put configuration, rarely-read diagnostics, and bulk data in the acyclic channel.
2. **Choose cycle times by control need**: a cycle that is too fast wastes bandwidth and CPU; one too slow degrades control quality. Base the choice on the process dynamics and controller task rates, and remember that the effective end-to-end latency includes the controller scan time, network cycle, and device processing time, not just the network cycle.
3. **Group by rate**: place fast-changing values in fast connections and slow-changing values in slower connections or in COS/report-by-exception mechanisms.
4. **Keep cyclic payloads compact**: include only what the control logic requires.
5. **Configure watchdogs deliberately**: set timeout multipliers so that transient packet loss does not cause false trips, yet real faults are detected within the process safety time.
6. **Define fail-safe behavior** on cyclic communication loss for every output.
7. **Limit acyclic load**: throttle engineering tools, historians, and diagnostic pollers; avoid many simultaneous clients hitting a small device.
8. **Use event-driven or subscription mechanisms** in place of aggressive polling of acyclic data.
9. **Reserve bandwidth headroom** for acyclic bursts such as firmware downloads or device replacement parameter restore.
10. **Segment and schedule bulk transfers** during maintenance windows when possible.
11. **Verify with measurement**: use network analyzers to confirm actual cycle times, jitter, and acyclic response times under realistic load.

**Example**

Design decision for a packaging machine:

| Data Item | Direction | Class | Rationale |
| --- | --- | --- | --- |
| Servo target position | Controller to Drive | Cyclic, 1 ms isochronous | Motion control needs deterministic updates |
| Servo actual position, status word | Drive to Controller | Cyclic, 1 ms isochronous | Feedback for closed-loop control |
| Digital I/O (sensors, valves) | Both | Cyclic, 4 ms | Machine sequencing |
| Temperature reading | Sensor to Controller | Cyclic, 100 ms | Slow process value |
| Drive parameter set | Both | Acyclic | Commissioning and recipe changeover only |
| Diagnostic counters | Device to Controller | Acyclic (on request) | Maintenance access |
| Overload alarm | Device to Controller | Acyclic (event-triggered) | Rare, unpredictable |
| Firmware image | Engineering tool to Device | Acyclic (segmented) | Bulk, non-critical timing |

### Common Pitfalls

- **Putting slow or rarely used data into fast cyclic connections**, inflating traffic.
- **Using acyclic services for control-loop data**, causing variable latency and jitter.
- **Ignoring timeout and watchdog configuration**, resulting in either nuisance trips or delayed fault detection.
- **Overloading a device with acyclic requests** (for example, several SCADA and engineering tools polling parameters), which can lengthen cyclic processing time in devices with limited CPU capacity. [Behavior depends on device design and firmware.]
- **Assuming cycle time equals end-to-end latency**: control latency also includes controller scan time, output update timing, and device internal processing.
- **Non-idempotent acyclic commands retried after timeouts**, producing duplicate actions.
- **Neglecting synchronization requirements**: cyclic data from different devices may be sampled at different instants unless the network provides time synchronization (for example, IEEE 1588 PTP or isochronous cycles).
- **Confusing COS with cyclic**: COS traffic depends on the process, so peak load can spike when many values change simultaneously (for example, during a process upset), unlike constant cyclic load.
- **Mixing unscheduled bulk traffic with real-time traffic on unmanaged switches**, without QoS or scheduling.
- **Not budgeting acyclic capacity**, causing failed firmware downloads or slow diagnostics during production.

**Conclusion**

Cyclic exchange provides predictable, low-overhead delivery of process data and supports built-in fault supervision through watchdogs, making it the foundation of closed-loop control communication. Acyclic exchange provides flexible, on-demand access to parameters, diagnostics, alarms, and bulk data without permanently consuming bandwidth. Industrial protocols combine the two through time-division phases, priority classes, separate services, or separate channels, and good network design classifies each data item correctly, sets cycle times and watchdogs to match application needs, and protects cyclic timing from unmanaged acyclic load.

**Related Topics**

- Real-time classes and determinism metrics: latency, jitter, and cycle time analysis
- PROFINET RT vs. IRT: send clock, reduction ratio, and phase scheduling
- CIP connection parameters: RPI, trigger types, timeout multiplier, and Forward_Open
- CANopen PDO mapping and transmission types, SDO transfer modes
- PROFIBUS DP-V1 acyclic services and token rotation time
- EtherCAT mailbox protocols (CoE, FoE, EoE) and distributed clocks
- IO-Link process data, ISDU, and event handling
- OPC UA subscriptions, sampling versus publishing intervals, and PubSub
- Time-Sensitive Networking: IEEE 802.1Qbv, 802.1AS, and traffic classes
- Quality of Service and VLAN prioritization in industrial Ethernet
- Watchdog and fail-safe design for safety-related communication (PROFIsafe, CIP Safety)
- Network load calculation and bandwidth budgeting
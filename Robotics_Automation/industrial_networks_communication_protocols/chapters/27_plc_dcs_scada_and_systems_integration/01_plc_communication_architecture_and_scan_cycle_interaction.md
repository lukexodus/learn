## PLC Communication Architecture and Scan Cycle Interaction


### Purpose and Scope

A **PLC communication architecture** is the set of physical links, protocol stacks, buffers, and software services that move data between a PLC CPU and its I/O, drives, peer controllers, and supervisory systems. The **scan cycle** is the repeating CPU sequence of reading inputs, executing the user program, writing outputs, and servicing housekeeping and communications.

Most PLC timing problems come from the interface between these two: network data arrives and departs on its own schedule, while the program sees and produces data only at defined points in the scan.

**Key Points**

- Cyclic network I/O is usually **asynchronous** to the program scan unless synchronization is explicitly configured, so end-to-end latency includes both network update intervals and scan quantization.
- Explicit (request/response) communication is typically serviced in a **time slice** or by a lower-priority communication task, so heavy communication load can lengthen the scan.
- Multi-word data transferred between devices can be **inconsistent** (torn) unless the platform or the application guarantees coherence.
- Behavior, defaults, and parameter names are platform- and firmware-specific. Verify against vendor documentation for the exact CPU and firmware version.

### Reference Architecture

Industrial control systems are commonly described in layers: field devices, control (PLC), supervisory (SCADA/HMI), and enterprise systems. The PLC sits at the control layer and bridges field-level cyclic communication and supervisory-level request/response or subscription communication.

```mermaid
flowchart TD
    ENT["Enterprise systems: MES, historian, analytics"] --> SUP["Supervisory: SCADA, HMI, OPC UA clients"]
    SUP -->|"Polling, subscriptions, explicit messages"| CPU
    subgraph PLC["PLC"]
        CPU["CPU: scan cycle, user program, memory"] <--> BP["Backplane or internal bus"]
        BP <--> CP["Communication module or integrated Ethernet port"]
        BP <--> LIO["Local I/O modules"]
    end
    CP -->|"Cyclic I/O, implicit messaging"| RIO["Remote I/O, drives, field devices"]
    CP -->|"Produced and consumed data, messages"| PEER["Peer PLCs"]
    CP -->|"Gateway"| SER["Serial slaves on RS-485"]
```

#### Architectural Elements

| Element | Role | Timing-relevant property |
| --- | --- | --- |
| CPU and program memory | Executes user program; owns process image and data tables | Scan time, task priorities, watchdog |
| Backplane or internal bus | Moves data between CPU, local I/O, and communication modules | Backplane update time, module data buffering |
| Communication stack (integrated port or module) | Implements protocol (frame handling, connections, sessions) | Packets per second capacity, connection limits, whether it runs on separate hardware |
| Local I/O | Input filtering and output driving | Input filter time, output switching delay |
| Remote I/O and drives | Sample inputs and apply outputs on their own device cycle | Device update interval, internal processing time |
| Network infrastructure (switches, ring redundancy) | Forwards frames | Latency, jitter, reconvergence time |

#### Communication Paths

| Mechanism | Examples | Timing model | Interaction with scan |
| --- | --- | --- | --- |
| Cyclic (implicit) I/O | PROFINET IO RT/IRT, EtherNet/IP Class 1 implicit connections, EtherCAT, PROFIBUS DP | Periodic, driven by network or device | Data buffered by the communication stack and exchanged with the process image at defined points |
| Request/response (explicit, acyclic) | Modbus TCP/RTU, CIP explicit messages, vendor PUT/GET or MSG instructions, PROFINET record data | Event-driven, on demand | Queued and serviced in a communication time slice or by a communication task |
| Subscription | OPC UA subscriptions | Server samples variables at a sampling interval and publishes at a publishing interval | Server reads CPU memory; values change only at program-driven moments |
| Peer produced/consumed | CIP produced/consumed tags, PROFINET I-Device, OPC UA PubSub | Periodic or triggered | Behaves like cyclic I/O between controllers |
| Internal | Backplane transfers, dual-port memory exchange | Platform-defined | Often tied to scan boundaries |

### Scan Cycle Fundamentals

A conventional PLC scan has four phases.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" role="img" font-family="Arial, Helvetica, sans-serif">
<title>PLC Scan Cycle and Asynchronous Network Updates (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PLC Scan Cycle and Asynchronous Network Updates (svg_diagram)</text>
<path d="M780,60 L780,42 L85,42 L85,58" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="430" y="37" text-anchor="middle" font-size="12" fill="#111111">next scan</text>
<rect x="20" y="60" width="130" height="60" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="85" y="86" text-anchor="middle" font-size="13" fill="#111111">Input scan</text>
<text x="85" y="104" text-anchor="middle" font-size="12" fill="#111111">T_in</text>
<rect x="150" y="60" width="300" height="60" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="300" y="86" text-anchor="middle" font-size="13" fill="#111111">Program execution</text>
<text x="300" y="104" text-anchor="middle" font-size="12" fill="#111111">T_prog</text>
<rect x="450" y="60" width="130" height="60" fill="#e8f1fb" stroke="#2b5d9b" stroke-width="2" />
<text x="515" y="86" text-anchor="middle" font-size="13" fill="#111111">Output scan</text>
<text x="515" y="104" text-anchor="middle" font-size="12" fill="#111111">T_out</text>
<rect x="580" y="60" width="200" height="60" fill="#fdeedd" stroke="#b86a14" stroke-width="2" />
<text x="680" y="82" text-anchor="middle" font-size="13" fill="#111111">Communication and</text>
<text x="680" y="98" text-anchor="middle" font-size="13" fill="#111111">housekeeping</text>
<text x="680" y="114" text-anchor="middle" font-size="12" fill="#111111">T_svc</text>

<text x="450" y="150" text-anchor="middle" font-size="13" fill="`#111111`">Cyclic network frames (asynchronous to the scan)</text>

<g stroke="`#2b5d9b`" stroke-width="2">

<line x1="20" y1="160" x2="20" y2="190" />

<line x1="70" y1="160" x2="70" y2="190" />

<line x1="120" y1="160" x2="120" y2="190" />

<line x1="170" y1="160" x2="170" y2="190" />

<line x1="220" y1="160" x2="220" y2="190" />

<line x1="270" y1="160" x2="270" y2="190" />

<line x1="320" y1="160" x2="320" y2="190" />

<line x1="370" y1="160" x2="370" y2="190" />

<line x1="420" y1="160" x2="420" y2="190" />

<line x1="470" y1="160" x2="470" y2="190" />

<line x1="520" y1="160" x2="520" y2="190" />

<line x1="570" y1="160" x2="570" y2="190" />

<line x1="620" y1="160" x2="620" y2="190" />

<line x1="670" y1="160" x2="670" y2="190" />

<line x1="720" y1="160" x2="720" y2="190" />

<line x1="770" y1="160" x2="770" y2="190" />

</g>

<line x1="20" y1="190" x2="780" y2="190" stroke="`#2b5d9b`" stroke-width="1" />

<line x1="395" y1="192" x2="395" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="270" y="230" width="250" height="44" fill="#f3f3f3" stroke="#555555" stroke-width="2" />
<text x="395" y="250" text-anchor="middle" font-size="12" fill="#111111">Communication stack receive buffer</text>
<text x="395" y="266" text-anchor="middle" font-size="12" fill="#111111">(updated whenever a frame arrives)</text>
<path d="M270,252 L100,252 L100,124" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="185" y="244" text-anchor="middle" font-size="12" fill="#111111">copied at input scan</text>

<text x="450" y="304" text-anchor="middle" font-size="12" fill="`#111111`">Frames arriving after the input scan wait in the buffer until the next scan: up to one full T_scan of added latency</text>

</svg>

#### Phases

1. **Input scan**: physical inputs, and buffered network input data, are copied into the **input process image**. The program sees this frozen snapshot for the whole scan.
2. **Program execution**: the user program runs, reading the input image and internal memory and writing the output image.
3. **Output scan**: the output image is copied to physical outputs and to the buffers for network output data.
4. **Communication and housekeeping**: the CPU services communication requests, diagnostics, and internal tasks. Many platforms run this as a configurable time slice or in a parallel communication task.

The scan time is the sum of its phases:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

If a fraction $c$ of every cycle is reserved for communication service (a common model for a "communication load" or "system overhead" setting), then:

$$T_{scan} = \frac{T_{in} + T_{prog} + T_{out}}{1 - c}$$

**Example**

With $T_{in} + T_{prog} + T_{out} = 8$ ms and $c = 0.2$:

$$T_{scan} = \frac{8}{1 - 0.2} = 10\ \text{ms}$$

Reducing the communication share to $c = 0.1$ yields $8/0.9 \approx 8.9$ ms, but communication requests may then take more scans to complete. The exact scheduling model is CPU-specific.

#### Scan Time Variability

$T_{prog}$ varies with program flow (conditional branches, loops, array handling, on-demand instruction blocks). Consequences:

- **Jitter** in the instant when outputs change, bounded by the maximum scan time.
- **Variable sample time** for control algorithms such as PID if they run in the continuous scan. A controller that assumes a constant sample interval $\Delta t$ should run in a **periodic task** with a fixed interval.
- **Watchdog supervision**: if $T_{scan}$ exceeds the configured watchdog time, the CPU typically faults or triggers a fault routine. The watchdog should be set above the observed maximum scan time with margin (a common heuristic is a factor of about 2 or more [Inference]).

#### Task Models Beyond the Single Cyclic Scan

Modern controllers run several tasks with priorities:

| Task type | Trigger | Typical use |
| --- | --- | --- |
| Continuous/free-running | Restarts immediately after completion | General logic |
| Periodic/cyclic | Fixed time interval | Control loops, motion, sampling |
| Event/interrupt | Hardware or software event | Fast response, high-speed counters, alarm handling |
| Startup/fault | System state change | Initialization, error handling |

An IEC 61131-3 style configuration declares tasks and assigns programs:

```text
CONFIGURATION Plant
  RESOURCE Cpu1 ON PLC
    TASK Fast(INTERVAL := T#5ms, PRIORITY := 1);
    TASK Slow(INTERVAL := T#50ms, PRIORITY := 10);
    PROGRAM P_Motion WITH Fast : MotionLogic;
    PROGRAM P_Process WITH Slow : ProcessLogic;
  END_RESOURCE
END_CONFIGURATION
```

Higher-priority tasks preempt lower-priority ones. The preempted task's effective execution time (and the point at which communication tasks can read its data) becomes non-deterministic unless data exchange between tasks is designed explicitly.

### How Communication Interacts with the Scan

#### Cyclic I/O: Asynchronous Versus Synchronized

```mermaid
sequenceDiagram
    participant S as Field input device
    participant N as Cyclic network
    participant B as CPU receive buffer
    participant I as Input image
    participant P as User program
    participant O as Output image
    participant A as Field output device
    S->>N: Sample input and send at device update interval
    N->>B: Frame arrives at any moment during the scan
    Note over B,I: Input scan copies buffer to input image at start of scan
    B->>I: Latest buffered value
    I->>P: Program reads frozen image
    P->>O: Program writes outputs
    Note over O: Output scan at end of program execution
    O->>N: Publish output data at next network update
    N->>A: Device applies output at its next cycle
```

**Free-run (asynchronous) mode**: the network cycle and the scan run independently. The CPU stack buffers the newest frame, and the input scan picks up whatever is buffered. Latency varies from scan to scan, and a new value can be missed or reused (duplicate or skipped samples) when the two periods are unequal.

**Synchronized (isochronous) mode**: network cycles and the application task are aligned to a common time base. Examples include PROFINET IRT with an isochronous application, EtherCAT with distributed clocks and a task triggered per bus cycle, and CIP Sync based motion. The input-to-output delay becomes nearly constant, which matters for coordinated motion and fast closed loops.

For PROFINET RT, the cyclic update time is derived from the send clock:

$$T_{update} = 31.25\ \mu s \times SCF \times RR$$

where $SCF$ is the send clock factor and $RR$ the reduction ratio. For example, $SCF = 32$ and $RR = 8$ gives $T_{update} = 8$ ms.

**Key Points**

- Setting a network update interval much shorter than the scan time rarely improves control response in asynchronous mode, because the program reads the data only once per scan. It does increase network and CPU load.
- A common rule of thumb is to choose the I/O update interval at or somewhat below the scan time [Inference], then verify by measurement.

#### Explicit Messaging and the Communication Slice

Request/response traffic (a SCADA read, a Modbus request, a message instruction) is processed when the CPU or communication processor can service it. Typical behaviors, which vary by platform:

- Requests are **queued**; the queue length and the number of requests handled per scan are limited.
- Large requests can consume a significant fraction of the communication slice, increasing $T_{scan}$ or delaying other requests.
- Instruction-triggered messages (for example a message block started from ladder logic) complete **asynchronously**, usually over several scans. Programs must wait for a done or error flag instead of assuming immediate completion.
- Responses reflect data as of the moment of service, which may be mid-program on some platforms and at a scan boundary on others.

### Timing Analysis

#### End-to-End Response Time for Networked I/O

For a remote input driving a remote output via the PLC program (asynchronous mode), the worst-case response is approximately:

$$T_{resp,max} = T_{filt} + T_{upd,in} + 2 \cdot T_{scan} + T_{upd,out} + T_{dly,out}$$

where:

- $T_{filt}$ is the input filter time of the input device,
- $T_{upd,in}$ is the input device's network update interval,
- $2 \cdot T_{scan}$ accounts for a missed input scan plus the following full scan until outputs are written,
- $T_{upd,out}$ is the output network update interval,
- $T_{dly,out}$ is the output device's switching delay.

Additional terms apply for switch latency, backplane transfer, and device internal processing. For redundant rings, reconfiguration time adds to the worst case during a fault.

**Example**

Given $T_{filt} = 3$ ms, $T_{upd,in} = 4$ ms, $T_{scan} = 10$ ms, $T_{upd,out} = 4$ ms, and $T_{dly,out} = 1$ ms:

$$T_{resp,max} = 3 + 4 + 20 + 4 + 1 = 32\ \text{ms}$$

If the process requires a response within 25 ms, options include moving the logic to a faster periodic task, shortening $T_{scan}$, using a synchronized mode, or using local fast I/O with interrupt-driven logic.

#### Missed Short Events

An input pulse of width $t_p$ can be lost when $t_p < T_{scan}$ plus the filter and update delays, because the input image samples the signal only once per scan (and the device samples once per update interval). Solutions:

- Hardware pulse-stretch or latching inputs,
- High-speed counter or interrupt-driven input modules,
- Time-stamped input modules (sequence of events), which timestamp at the I/O with a resolution independent of the scan.

#### Controller-to-Controller Chains

When one PLC passes a value to another PLC, the delays accumulate. In the asynchronous case, the worst-case latency from a change at PLC A's program output to its use in PLC B's program is approximately:

$$T_{A \to B} \approx T_{scan,A} + T_{upd} + T_{scan,B}$$

where $T_{upd}$ is the produced/consumed or message interval. Long chains of such hand-offs (A to B to C) cause surprising delays and race conditions in interlocks, and critical interlocks are better hardwired or kept in one controller.

#### Serial Polling Example

For Modbus RTU at 9600 baud, 11 bits per character, reading 10 holding registers:

- Request: 8 bytes. Response: $5 + 2 \times 10 = 25$ bytes. Total: 33 bytes, so $33 \times 11 = 363$ bits, and $363/9600 \approx 37.8$ ms on the wire.
- Two inter-frame silences of at least 3.5 character times each (about 4.0 ms at this baud rate) add roughly 8 ms.
- Assuming a slave turnaround time of 5 ms, one transaction takes about 51 ms.

With 15 slaves polled sequentially, the poll cycle is about 15 × 51 ≈ 765 ms, so a PLC with a 10 ms scan sees each slave's data refreshed only about once per 0.77 s. This shows the scan time is irrelevant to the update rate of a slow serial link. Gateways from Modbus TCP to RTU add their own queuing delay.

### Data Consistency and Coherence

**Tearing** occurs when a reader obtains part of a data set before an update and part after. Typical causes:

- A communication request reads a multi-register structure while the program (or another task) is updating it,
- A transfer is split into several frames or several requests,
- A 32-bit or 64-bit value spans multiple 16-bit registers and the reads are separate.

Mitigations, from most to least robust:

1. **Use platform features** that guarantee consistent data for a defined block size (cyclic I/O data modules are generally consistent per module or per connection; message instructions may guarantee consistency only up to a limit). Consult the vendor documentation for the size and conditions.
2. **Keep related values in one request** and in one contiguous structure, so a single transfer carries them together. Modbus limits a single read to 125 registers (function 03) and a single multi-register write to 123 registers (function 16).
3. **Use a head/tail sequence counter** to detect inconsistent blocks.
4. **Use a handshake**: the writer sets a "new data" flag after the data is complete, and the reader clears it after consuming the data.

**Example**

Producer side: publish a block whose first and last words are counters.

```text
// Producer (runs every scan or every fixed period)
IF PublishRequest THEN
    Tx.SeqHead := Tx.SeqHead + 1;        // mark start of update
    Tx.Temperature := Meas.Temperature;
    Tx.Pressure    := Meas.Pressure;
    Tx.FlowRate    := Meas.FlowRate;
    Tx.SeqTail     := Tx.SeqHead;        // mark completion
END_IF;
```

Consumer side: accept a snapshot only if head and tail match, and supervise freshness.

```text
// Consumer: Rx is the received copy of the producer block
SnapshotOk := (Rx.SeqHead = Rx.SeqTail);

IF SnapshotOk THEN
    Local.Temperature := Rx.Temperature;
    Local.Pressure    := Rx.Pressure;
    Local.FlowRate    := Rx.FlowRate;
END_IF;

// Link supervision: detect that the producer's counter has stopped changing
HbChanged := (Rx.SeqHead <> LastHead);
LastHead  := Rx.SeqHead;
StaleTimer(IN := NOT HbChanged, PT := T#2S);   // TON timer
DataFresh := NOT StaleTimer.Q;
```

The consumer then marks values as bad quality or goes to a safe state when `DataFresh` is FALSE. This detects frozen data caused by a stopped producer, a cable fault, or a stalled connection. A value that merely stops changing (for example a constant temperature) must not be mistaken for stale data, which is why the counter, not the process value, is supervised.

**Byte and word order**: 32-bit integers and floats occupy two registers, and word order differs between devices (big-endian versus swapped). Document and test this at commissioning.

### Load and Capacity Planning

#### Network Utilization

For cyclic traffic, the utilization of a link with rate $R$ is:

$$U = \frac{\sum_{i} 8 \cdot L_i \cdot f_i}{R}$$

where $L_i$ is the on-the-wire size in bytes of each frame type (including preamble, headers, frame check sequence, and interframe gap) and $f_i$ its frames per second.

**Example**

50 devices, each exchanging one frame in each direction at 100 frames per second, with 200 bytes on the wire per frame:

- Frames per second at the controller port: $50 \times 2 \times 100 = 10{,}000$
- Bits per second: $10{,}000 \times 200 \times 8 = 16$ Mbit/s
- Utilization on a 100 Mbit/s link: $U = 16/100 = 16\%$

The controller port carries the aggregate of its devices, so the controller's uplink and its packet processing capacity are the usual bottlenecks, not the individual device links.

#### CPU and Stack Limits

| Resource | What limits it | Symptom when exceeded |
| --- | --- | --- |
| Connection count | Maximum simultaneous connections per CPU or module | Connection refused, devices fail to connect |
| Packets per second | Stack or communication processor throughput | Lost frames, rising timeouts |
| Scan time share for service | Communication slice size | Slow responses to SCADA, queue overflow |
| Message queue depth | Pending explicit requests | Message errors or dropped requests |
| Memory | Buffers, tag count, subscriptions | Faults or refused subscriptions |

Practical measures: use block transfers instead of many single-tag requests, stagger periodic messages, reduce update intervals that exceed what the process needs, move heavy supervisory traffic (historian, engineering access) to a separate communication module or a gateway, and use multicast filtering (such as IGMP snooping with a querier) so that cyclic multicast traffic does not flood unrelated ports.

### Platform Implementation Notes

Parameter names, defaults, and exact semantics differ by vendor, CPU family, and firmware. Treat the following as orientation and confirm in documentation.

| Platform family | Scan and tasks | Network I/O relationship to the program |
| --- | --- | --- |
| Siemens SIMATIC S7 | Cyclic organization block (main cycle) plus interrupt-driven blocks with priorities; configurable cycle monitoring time; a communication load setting for the share of the cycle devoted to communication on many CPUs | PROFINET IO data is exchanged with the process image at defined points; isochronous mode synchronizes the application with the bus cycle; process image partitions can be assigned to specific blocks |
| Rockwell Logix | Continuous, periodic, and event tasks; a system overhead time slice (a percentage that applies when a continuous task is present) governs service of communication | I/O and produced/consumed tags update at the requested packet interval (RPI), asynchronously to program scans; special instructions can force an immediate output update; explicit messaging uses message instructions |
| CODESYS-based controllers | IEC 61131-3 tasks (cyclic, event, freewheeling) with priorities and watchdogs | Fieldbus I/O is typically updated by a configured bus-cycle task; an I/O update is associated with the start or end of a task cycle, depending on configuration |
| Generic Modbus/serial devices | Master polling cycle is independent of the slave's scan | Slave registers map to PLC memory; the value read is the content at the moment of service |

### Supervisory Interaction: SCADA, HMI, and OPC UA

- **Polling**: a SCADA poll rate faster than the scan time returns repeated values, because variables change only when the program executes. Poll rates should reflect process dynamics, and bulk reads should be used where possible.
- **OPC UA subscriptions**: the server samples variables at a **sampling interval** and sends changes at a **publishing interval**. Sampling faster than the scan time adds load without new information. Queue sizes decide whether intermediate values are retained when the publishing interval is longer than the sampling interval.
- **Event and alarm time stamps**: a timestamp assigned in the program is quantized to the scan time, while one assigned at an input module with a sequence-of-events function has much finer resolution. For event ordering across devices, time synchronization (NTP or PTP) between PLCs and servers is required.
- **Report-by-exception protocols** such as DNP3 reduce polling load and buffer events locally in the controller, which helps when links are intermittent.
- **Write access**: SCADA writes arrive asynchronously. A write that lands mid-scan can change a value used by part of the program but not another part, so writes should go to a command buffer and be latched at a defined point in the program (for example the start of the program).

### Diagnostics and Monitoring

Useful measurements to collect and trend:

| Quantity | Why it matters |
| --- | --- |
| Current, minimum, and maximum scan time | Detects drift and spikes; the maximum drives the watchdog setting |
| Per-task execution time and overrun counters | Shows whether periodic tasks meet their deadlines |
| Communication load or service share | Indicates saturation of the communication slice |
| Connection status and timeout counters per device | Reveals unstable devices and cabling issues |
| Port error counters on switches (CRC, discards) | Identifies physical-layer faults that appear as I/O drops |
| Queue overflow or message error counts | Shows request overload |
| Producer heartbeat or sequence counters | Detects frozen data |

A scan-time spike that coincides with a SCADA connection, an engineering download, a diagnostic upload, or a bulk historian read points to a communication-load cause. Capturing traffic on a mirror port or TAP, and comparing the timing of requests with the scan-time trend, links the two.

### Design Guidelines

1. **Choose the architecture for the timing need first**: hardwired or local fast I/O for safety and hard real-time interlocks, synchronized network I/O for coordinated motion, and asynchronous cyclic I/O for general process control.
2. **Size the scan and the update intervals together** and compute the worst-case response with the formula above. Verify with an oscilloscope or logic analyzer measuring from input edge to output edge.
3. **Isolate time-critical logic** in a periodic task of the right priority, with a fixed interval for control loops.
4. **Bound communication load** with explicit limits: connection counts, request sizes, and polling rates per client.
5. **Design for consistency**: group related data, use handshakes or sequence counters, and document word order.
6. **Supervise every link**: heartbeats, quality bits, timeouts, and defined fail-safe states for outputs when communication is lost (hold last value versus go to safe value is a deliberate design decision).
7. **Treat safety communication separately**: safety protocols such as PROFIsafe and CIP Safety have their own watchdog times and are validated under the site's functional-safety process.
8. **Document the timing budget** (scan, task, update intervals, worst-case response) as part of the design records.
9. **Segment and restrict traffic**: separate control, supervisory, and engineering access with VLANs and firewalls, and allow only required services to the controller.

### Common Pitfalls

| Symptom | Likely cause related to the scan or communication interaction | What to check |
| --- | --- | --- |
| Outputs respond several tens of milliseconds late | Asynchronous update intervals plus $2 \cdot T_{scan}$ were not budgeted | Recompute $T_{resp,max}$; measure edge to edge |
| Scan time rises when HMI or SCADA connects | Large or frequent explicit reads consume the communication slice | Scan-time trend versus client activity; reduce request size and rate |
| Short pulses are missed | Pulse width shorter than scan plus filter and update times | Pulse stretch, interrupt input, or high-speed counter |
| Multi-register values occasionally wrong | Tearing across non-atomic transfers | Single block transfer, head/tail counters, handshake |
| Control loop behaves differently as program grows | Loop runs in the continuous scan with variable $\Delta t$ | Move loop to a periodic task |
| Peer data appears frozen but device shows no fault | No heartbeat or freshness monitoring | Add counter-based supervision and quality handling |
| Watchdog faults after adding devices or features | Combined $T_{prog}$ and communication load exceed the watchdog margin | Check maximum scan time and communication share |
| Intermittent I/O connection loss with good logic | Network or physical-layer problem rather than a scan problem | Switch counters, cable tests, multicast configuration |
| Race conditions between controllers | Chained asynchronous hand-offs | Reduce chain length, use handshakes, keep interlocks in one controller |
| Different results between vendors with the "same" logic | Different process image update points and task models | Read the platform's execution and I/O update documentation |

**Conclusion**

A PLC exchanges data with the outside world through buffers, not directly with the program. Cyclic network I/O fills and drains those buffers on its own schedule, explicit messaging competes for a share of CPU time with the scan, and the program itself sees a frozen snapshot of inputs once per scan. Worst-case latency, data consistency, and load are therefore properties of the combination of scan time, task structure, network update intervals, and communication service, not of any single component. Designing against a documented timing budget, supervising every link, and verifying with measurement keeps the system predictable as it grows.

**Related Topics**

- Process image update points and task scheduling on specific controller families
- PROFINET RT/IRT, EtherNet/IP implicit messaging, and EtherCAT distributed clocks in detail
- Time synchronization (NTP, PTP) and sequence-of-events recording
- OPC UA information modeling, subscriptions, and PubSub for controller-to-controller exchange
- Redundant controller architectures and bumpless transfer
- Network segmentation and zone/conduit models for control systems
- Latency measurement techniques with oscilloscopes and protocol analyzers
- Functional safety communication and safety response time calculation
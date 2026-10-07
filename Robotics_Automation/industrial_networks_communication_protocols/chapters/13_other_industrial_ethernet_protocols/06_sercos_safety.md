## Sercos Safety


### Overview

**Sercos Safety** (often called **CIP Safety on Sercos** in its standardized form) is the functional safety communication layer used with **Sercos III**. Safety data is exchanged between safety controllers, safety I/O, and safe drives over the same physical network and the same cyclic telegrams that carry standard motion and I/O data. It follows the **black channel** principle: the Sercos III network, its telegrams, and its Ethernet hardware are not trusted, and all safety measures reside in the endpoints (producer and consumer).

The safety protocol is **CIP Safety**, defined by ODVA and standardized in **IEC 61784-3-2** (FSCP 2/1). The Sercos III transport for it is described by **Sercos International (SI)** and ODVA in a joint specification. Sercos III itself is standardized in IEC 61158 (Type 19) and IEC 61784-2 (CPF 16). [Unverified: confirm profile numbers, clause references, and edition dates against the current standards.]

Safety Sercos III has historically been described as supporting two safety approaches: **CIP Safety on Sercos**, and (in earlier product generations) vendor-specific safety solutions on Sercos. The dominant, standardized approach today is CIP Safety on Sercos. [Unverified: legacy safety variants and their current status vary by vendor.]

**Key Points**

- Safety targets: up to **SIL 3** (IEC 61508 / IEC 62061) and **PL e / Category 4** (ISO 13849-1), as certified per product. [Unverified: certification applies per device and firmware version.]
- Safety data travels inside the **Sercos III cyclic telegrams** (in the connection data of MDT and AT), not in a separate network.
- The **black channel** principle means Sercos III hardware needs no safety certification.
- The safety protocol layer is **CIP Safety**, which is identical to the layer used on EtherNet/IP and DeviceNet; only the transport differs.
- Sercos III ring topology provides cable redundancy that improves availability, since fewer network outages produce fewer safe-state reactions.
- Safe motion functions (STO, SS1, SLS, SLP, and others) are typically implemented in the drive and requested by a safety controller over the network.

### Architecture

#### Protocol Layering

```mermaid
flowchart TB
    APP[Application: safety logic, safe motion functions, safe I/O]
    CIPS[CIP Safety Layer: Safety PDU, CRC, timestamp, time expectation, connection ID]
    CIP[CIP Object Model: connections, objects, services]
    SVC[Sercos Service and Real-Time Channels: connection data in MDT / AT]
    MAC[Ethernet MAC IEEE 802.3, EtherType 0x88CD]
    PHY[Physical: 100BASE-TX / 100BASE-FX full-duplex]
    APP --> CIPS --> CIP --> SVC --> MAC --> PHY
```

The safety layer sits above the standard Sercos III communication. The Sercos III cyclic channel is a transport for opaque safety containers. The safety layer detects any corruption, delay, or misrouting introduced below it.

#### Sercos III Recap

Sercos III uses a fixed communication cycle in which the master sends **Master Data Telegrams (MDT)** and receives **Acknowledge Telegrams (AT)**, with each slave inserting its data into an assigned field. Cycle times range from 31.25 µs to 65 ms. The **Real-Time Channel** carries cyclic data configured via connections, and the **Service Channel** carries acyclic parameter data. Safety containers occupy space in the Real-Time Channel, alongside standard connection data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="800" height="260" font-family="Arial, sans-serif" font-size="12">
<title>Sercos Safety Data in Cyclic Telegrams (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">Sercos Safety Data in Cyclic Telegrams (svg_diagram)</text>
<rect x="20" y="50" width="760" height="60" fill="#f3f4f6" stroke="#374151" />
<text x="30" y="45">MDT (Master to Slaves)</text>
<rect x="30" y="60" width="90" height="40" fill="#fde68a" stroke="#92400e" />
<text x="75" y="85" text-anchor="middle">MST</text>
<rect x="120" y="60" width="150" height="40" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="195" y="85" text-anchor="middle">Standard cyclic data</text>
<rect x="270" y="60" width="190" height="40" fill="#fecaca" stroke="#991b1b" />
<text x="365" y="85" text-anchor="middle">Safety container (outputs)</text>
<rect x="460" y="60" width="150" height="40" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="535" y="85" text-anchor="middle">Standard cyclic data</text>
<rect x="610" y="60" width="160" height="40" fill="#e9d5ff" stroke="#6b21a8" />
<text x="690" y="85" text-anchor="middle">Service channel</text>
<rect x="20" y="150" width="760" height="60" fill="#f3f4f6" stroke="#374151" />
<text x="30" y="145">AT (Slaves to Master)</text>
<rect x="30" y="160" width="90" height="40" fill="#fde68a" stroke="#92400e" />
<text x="75" y="185" text-anchor="middle">MST</text>
<rect x="120" y="160" width="150" height="40" fill="#bbf7d0" stroke="#166534" />
<text x="195" y="185" text-anchor="middle">Standard feedback</text>
<rect x="270" y="160" width="190" height="40" fill="#fecaca" stroke="#991b1b" />
<text x="365" y="185" text-anchor="middle">Safety container (inputs)</text>
<rect x="460" y="160" width="150" height="40" fill="#bbf7d0" stroke="#166534" />
<text x="535" y="185" text-anchor="middle">Standard feedback</text>
<rect x="610" y="160" width="160" height="40" fill="#e9d5ff" stroke="#6b21a8" />
<text x="690" y="185" text-anchor="middle">Service channel</text>
<text x="400" y="245" text-anchor="middle">Safety containers (red) share the cyclic telegrams with standard data</text>
</svg>

### Black Channel and Fault Model

The safety layer assumes that the transmission channel can corrupt, lose, repeat, reorder, insert, delay, or misroute messages. It defends against each threat at the endpoints:

| Threat | Countermeasure |
| --- | --- |
| Corruption | Safety CRCs over data and header (separate CRCs over different portions) |
| Loss | Sequence information monitored by the consumer, plus timeout |
| Repetition | Timestamp and sequence check |
| Reordering | Time/sequence check against the expected value |
| Insertion | Unique connection identification (network-unique device identifier plus connection serial data) |
| Masquerade / misrouting | Safety network number, device identity, and connection ID checked by the consumer |
| Delay | Time expectation check using a consumer-side time base and producer timestamps |
| Corruption inside a node | Redundant, diverse processing in safety devices |

### CIP Safety Concepts Used on Sercos

#### Safety Network Number (SNN)

Every safety network segment has a **Safety Network Number** (SNN), a 48-bit value combining a time-based portion and a manually assigned or generated ID. Each safety device stores the SNN it was configured with, and the configuring tool verifies it. The SNN, together with the device's own unique identifier, ensures that two devices with identical settings on different networks cannot be confused. [Unverified: SNN field composition should be checked against the CIP Safety specification.]

#### Unique Node Identifier (UNID)

The **UNID** combines the SNN with the node's network address and uniquely identifies a device in the safety domain. Connections are established between UNIDs, which prevents misrouted messages from being accepted.

#### Safety Connections

A **safety connection** is a producer/consumer relationship with:

- A **consumer-side time expectation** (a timeout based on the connection's requested packet interval and a timeout multiplier).
- A **ping/timestamp mechanism** allowing the consumer to detect delayed messages.
- A **connection serial number** identifying the instance.
- Configuration parameters verified by a **configuration signature** (CRC-based) on establishment.

Two connection types are relevant:

| Type | Function |
| --- | --- |
| **Single-cast safety connection** | One producer to one consumer, for safe I/O and controller-to-device exchange |
| **Multi-cast safety connection** | One producer to several consumers, for example controller-to-controller data sharing [Unverified: availability on Sercos depends on the implementation] |

#### Safety PDU Concepts

A safety message consists of a data portion and a safety status/control portion:

| Element | Purpose |
| --- | --- |
| Safety data (process data) | Safe inputs, outputs, or motion requests |
| Mode byte | Run/idle indication and status flags, with a redundant complement |
| CRC segments | Independent CRC values covering data, mode, and timestamp |
| Timestamp | Producer time value used for timeliness checks |
| Consumer acknowledgements | Time coordination and connection health feedback |

[Unverified: field widths, CRC polynomials, and exact PDU layouts are defined in the CIP Safety specification (IEC 61784-3-2). This table lists functional elements only.]

### Error Detection and Residual Error Rate

For a CRC of $n$ bits, and assuming random corruption, the probability that a corrupted message is accepted is approximately:

$$P_{undetected} \approx 2^{-n}$$

The residual error rate of the safety communication is estimated as:

$$\Lambda_{RER} = m \cdot R_{msg} \cdot P_{corrupt} \cdot P_{undetected} \cdot 3600$$

where $m$ is the number of safety connections, $R_{msg}$ is the message rate per connection per second, and $P_{corrupt}$ is the probability that a message is corrupted by the channel. IEC 61784-3 requires that the total communication contribution stay within a small fraction (commonly 1% per safety function) of the SIL limit. For SIL 3, the PFH target is below $10^{-7}$ per hour.

**Example:** With $m = 40$ connections at 1000 messages/s, $P_{corrupt} = 10^{-6}$, and $P_{undetected} = 10^{-9}$ for the combined code protection:

$$\Lambda_{RER} = 40 \times 1000 \times 10^{-6} \times 10^{-9} \times 3600 = 1.44\times10^{-7}\ \text{per hour}$$

This is too high for one function's budget, and it shows why designers use stronger coding, lower message rates, or fewer connections. [Inference: illustrative numbers only; the real analysis uses the certificate's published residual error rate.]

### Timing and Response Time

#### Cycle and Update Time

Safety connections are exchanged at a **requested packet interval (RPI)**, normally a multiple of the Sercos communication cycle $T_{cycle}$:

$$T_{RPI} = k \cdot T_{cycle}, \quad k \in \{1, 2, 3, \dots\}$$

Safety data may be updated less often than standard data to save telegram space.

#### Connection Timeout

The consumer's connection timeout is derived from the RPI and a multiplier:

$$T_{timeout} = T_{RPI} \cdot n_{mult}$$

where $n_{mult}$ is the timeout multiplier (number of tolerated missed packets plus margin). When the timeout expires, the consumer moves its outputs to the safe state.

#### Safety Function Response Time (SFRT)

The worst-case response time from a safety input change to the corresponding output reaction is:

$$T_{SFRT} = T_{in,filter} + T_{in,dev} + T_{net,in} + T_{logic} + T_{net,out} + T_{out,dev} + T_{actuator}$$

Each network term can be bounded by the connection's timeout or by the analyzed maximum network delay:

$$T_{net} \le T_{RPI} + T_{cycle} + T_{jitter} + T_{prop}$$

**Example:** With $T_{cycle} = 250\ \mu s$, $T_{RPI} = 1\ ms$, input filtering of 2 ms, safety logic execution time of 4 ms, an output device delay of 1 ms, and actuator stopping delay of 5 ms, each network leg is bounded near $1 + 0.25 + 0.05 + 0.01 \approx 1.3$ ms, giving:

$$T_{SFRT} \approx 2 + 1.3 + 4 + 1.3 + 1 + 5 \approx 14.6\ \text{ms}$$

[Inference: illustrative calculation; use the device manuals' worst-case values for real designs.]

### Safety Connection Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Configuring: SNN assigned, UNID set
    Configuring --> Validating: parameters downloaded, configuration signature computed
    Validating --> Establishing: signature matches, user validated
    Establishing --> Running: first valid safety messages, time coordination complete
    Running --> SafeState: timeout / CRC error / module fault
    SafeState --> Establishing: fault cleared, reintegration
    Running --> Idle: connection closed
```

1. **Address and SNN assignment**: each device receives a node address and the network's SNN, typically via the engineering tool. A device that has never been configured is in an "out-of-box" state and rejects safety connections.
2. **Configuration**: the safety controller downloads safety parameters (connection timing, sensor discrepancy times, safe motion limits) to each device.
3. **Validation**: the configuration signature is read back and confirmed by the user, ensuring the intended settings are active. This step is required for commissioning.
4. **Connection establishment**: the controller opens the safety connection using the CIP Forward_Open service (carried over the Sercos service channel or the standard connection setup path). [Unverified: exact setup path depends on the master implementation.]
5. **Cyclic operation**: safety messages flow in the cyclic telegrams and are monitored continuously.
6. **Safe-state reaction and reintegration**: after a fault, outputs go to the safe state (typically de-energized) until the fault cause is removed and a reset or acknowledge is given.

### Safe Motion Functions over Sercos

Safe drives implement functions from **IEC 61800-5-2**. The controller sends requests through safety containers and the drive reports its state back.

| Function | Abbreviation | Description |
| --- | --- | --- |
| Safe Torque Off | STO | Removes torque-generating energy from the motor |
| Safe Stop 1 | SS1 | Controlled stop followed by STO |
| Safe Stop 2 | SS2 | Controlled stop followed by safe operating stop |
| Safe Operating Stop | SOS | Standstill position monitored with torque retained |
| Safely Limited Speed | SLS | Speed monitored against a limit |
| Safely Limited Position | SLP | Position monitored against limits |
| Safe Direction | SDI | Motion allowed in one direction only |
| Safe Brake Control | SBC | Safe activation of the holding brake |

**Example (conceptual exchange for SLS):**

```text
Safety controller (producer)      Sercos III safety container      Safe drive (consumer)
SLS_request=1, limit_select=2 --> MDT connection data --> verify CRC, timestamp, UNID
                                                         monitor speed against limit 2
SLS_active=1, status_ok=1     <-- AT connection data  <-- report state in safety container
```

The drive's internal safety monitoring is independent of the standard motion controller, so a failure in the standard control loop cannot defeat the safety function.

### Topology, Redundancy, and Availability

- **Ring topology** in Sercos III sends telegrams on both ports. A single cable break does not interrupt communication, which prevents unnecessary safety timeouts. The safety layer remains valid in both ring and line operation, since it is independent of topology.
- **Line topology**: a cable break isolates downstream devices, and their safety connections time out and enter the safe state.
- **Hot plug** may be used with standard axes, but safety devices added at runtime must be configured and validated before they participate in a safety function. [Unverified: behavior depends on the implementation and certificate.]
- **Availability versus safety**: network faults do not compromise safety but reduce availability, since each fault can cause a safe-state reaction.

### Engineering Workflow

1. **Perform a risk assessment** (ISO 12100) and determine the required performance level or SIL for each safety function.
2. **Design the safety architecture** with sensors, logic, and actuators (including safe drives) and calculate PFH/PL per function.
3. **Plan the network**: choose the topology, cycle time, and safety RPI values, then estimate the response time.
4. **Assign SNN and node addresses** using the engineering tool, and confirm no duplicates.
5. **Configure safety devices** and download the parameters with a protected password level.
6. **Validate**: read back configuration signatures, compare them with documentation, and lock the configuration.
7. **Functionally test** every safety function, including fault injection (cable removal, forced timeouts, sensor discrepancies).
8. **Document** the safety configuration, versions, signatures, and test results in the safety report, and apply change control.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Safety connection does not establish | SNN mismatch, wrong UNID, or unconfigured device | Verify SNN, node address, and configuration status |
| Configuration signature mismatch | Parameter changed or download incomplete | Re-download, re-validate, and record the new signature |
| Frequent safety timeouts | Sercos communication errors, cycle overruns, cable faults | Check the Sercos error counters and physical layer; verify the timeout multiplier |
| Device stays in safe state | Fault present or reset not acknowledged | Clear the cause, then perform the required reset |
| Drive rejects a safe motion request | Function not enabled or parameter limits invalid | Check the drive's safety parameters and enabled functions |
| Ring reports a break | Cable or connector fault | Locate through topology diagnostics and repair; safety continues meanwhile |
| Unexpected stop after firmware update | Certified version combination violated | Restore the certified firmware and tool combination |

**Diagnostic tools**

- **Safety engineering software** showing connection status, error counters, and safety event logs.
- **Sercos diagnostics**: topology view, telegram error counters, and communication phase state (CP0 to CP4). Safety operation requires the network to reach the normal operating phase (CP4).
- **Wireshark** with a Sercos III dissector for the underlying telegrams. The safety container contents are generally opaque, and a CIP Safety dissector may be needed for deeper inspection. [Unverified: dissector support varies.]
- **Device LEDs**: module status, network status, and safety state indicators.

### Comparison with Other Safety Protocols

| Feature | Sercos Safety (CIP Safety) | PROFIsafe | FSoE | openSAFETY | SafetyNET p |
| --- | --- | --- | --- | --- | --- |
| Underlying network | Sercos III (also EtherNet/IP, DeviceNet) | PROFIBUS / PROFINET | EtherCAT | POWERLINK, Sercos, Modbus TCP, others | RTFN / RTFL |
| Safety principle | Black channel | Black channel | Black channel | Black channel | Black channel |
| Standard profile | IEC 61784-3-2 | IEC 61784-3-3 | IEC 61784-3-12 | IEC 61784-3-13 | IEC 61784-3-18 |
| Transport independence | Same safety layer across CIP networks | Tied to PROFIBUS/PROFINET | EtherCAT only | Transport independent | Independent of RTFN/RTFL |
| Ecosystem | ODVA, Sercos International, Rockwell, Bosch Rexroth | Siemens and PI members | Beckhoff and ETG members | B&R and EPSG members | Pilz |

[Unverified: standard part numbers should be verified against the IEC 61784-3 series.]

### Best Practices

**Key Points**

- Treat the network as untrusted and rely on the safety layer for all safety guarantees.
- Choose the safety RPI and timeout multiplier from the response time requirement and the worst-case Sercos jitter and error behavior, then confirm by measurement.
- Use ring topology for machines where unplanned stops are costly, since it improves availability without altering the safety analysis.
- Assign unique SNNs to separate safety networks, and never duplicate them by cloning projects without regenerating the SNN.
- Keep firmware, engineering tool versions, and device descriptions within the certified combinations listed in the safety manuals.
- Protect safety configuration with password levels and record configuration signatures for audit.
- Fault-inject during commissioning to verify safe-state reactions and reintegration behavior.
- Exact frame layouts, timing values, and certified capabilities vary by vendor, device, and specification version. Verify them against the CIP Safety specification, Sercos International documentation, and product safety manuals.

**Conclusion**

Sercos Safety carries CIP Safety inside the deterministic cyclic telegrams of Sercos III. Endpoint mechanisms (CRCs, timestamps, time expectation, unique network and device identifiers, and validated configuration signatures) implement the black channel principle, so standard and safety-related data can share one network up to SIL 3 and PL e. Sercos III's ring redundancy, fixed cycle timing, and safe drive functions make the combination well suited to multi-axis machines that require both precise motion and functional safety.

**Related Topics**

- CIP Safety specification and IEC 61784-3-2 in detail
- Safety Network Number (SNN) management and UNID assignment
- Black channel principle and residual error rate calculation
- Sercos III telegram structure and connection configuration
- Safe motion functions per IEC 61800-5-2 (STO, SS1, SLS, SDI)
- Safety function response time analysis
- Comparison of PROFIsafe, FSoE, openSAFETY, and CIP Safety
- Safety validation, fault injection, and commissioning documentation
- Sercos ring redundancy and availability engineering
- ISO 13849-1 PL determination and IEC 62061 SIL verification
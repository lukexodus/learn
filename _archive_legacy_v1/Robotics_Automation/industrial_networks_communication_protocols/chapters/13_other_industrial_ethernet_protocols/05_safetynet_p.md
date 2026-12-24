## SafetyNET p


### Overview

**SafetyNET p** is a real-time Ethernet protocol with an integrated functional safety layer. Standard and safety-related communication share one physical network. It was developed in Germany by Pilz together with partners, and is used in the Pilz PSS 4000 automation system. The **SafetyNET p User Organisation (SNPUO)** supports the technology. It is standardized in the IEC 61158 and IEC 61784 series:

| Standard | Content |
| --- | --- |
| IEC 61158 (Type 23) | Fieldbus data link and application layer definition |
| IEC 61784-2 (CPF 18) | Real-time Ethernet communication profile |
| IEC 61784-3-18 (FSCP 18/1) | Functional safety communication profile |

[Unverified: confirm clause numbers and edition dates against the current standards.]

The "p" denotes the **parallel** operation of safety-related and standard communication. Safety data travels inside ordinary real-time frames, and the safety layer follows the **black channel** principle. The transmission medium, switches, and lower layers are not trusted, and all safety measures reside in the endpoints.

**Key Points**

- Safety target: **SIL 3** (IEC 61508 / IEC 62061) and **PL e / Category 4** (ISO 13849-1), as certified for the respective products. [Unverified: certification applies per product and version.]
- Two real-time communication mechanisms exist on 100 Mbit/s Ethernet: **RTFN** (Real-Time Frame Network) and **RTFL** (Real-Time Frame Line).
- Safety, standard I/O, and non-real-time IP traffic can coexist on one cable.
- The safety protocol is application-layer only, so it is independent of the transport mechanism (RTFN or RTFL).
- Time-slot based scheduling gives deterministic cyclic transmission.
- Standard Ethernet cabling and, for RTFN, standard managed switches can be used.

### Architecture

#### Protocol Layering

```mermaid
flowchart TB
    APP[Application: safety functions, standard I/O, motion]
    SAFE[Safety Layer: Safety PDU, CRC, sequence, time monitoring, connection ID]
    RT[Real-Time Layer: RTFN switched or RTFL line]
    MAC[Ethernet MAC IEEE 802.3, VLAN priority tagging]
    PHY[Physical: 100BASE-TX / 100BASE-FX full-duplex]
    APP --> SAFE --> RT --> MAC --> PHY
```

The safety layer sits above the real-time layer. The real-time layer moves data between nodes and the safety layer detects any corruption or delay introduced by the channel.

#### Real-Time Communication Mechanisms

| Aspect | RTFN (Real-Time Frame Network) | RTFL (Real-Time Frame Line) |
| --- | --- | --- |
| Topology | Star, tree, or line using standard Ethernet switches | Line topology of devices with integrated two-port switches |
| Addressing | IP/UDP-based unicast and multicast | Layer 2 frames with position and cycle information |
| Typical use | Controller-to-controller, plant-wide safety and standard data | Device-level I/O, drives, and decentralized modules |
| Determinism | Time-slot scheduling with VLAN priorities | Fixed cycle with on-the-fly processing in the device chain |
| Hardware | Standard Ethernet switches with QoS | Devices with dedicated communication ASIC/FPGA |

[Inference: exact frame formats and EtherType values differ between the two; verify against IEC 61158 Type 23 and the SNPUO specification.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, sans-serif" font-size="12">
<title>SafetyNET p RTFN and RTFL Coexistence (svg_diagram)</title>
<text x="400" y="20" text-anchor="middle" font-size="14" font-weight="bold">SafetyNET p RTFN and RTFL Coexistence (svg_diagram)</text>
<rect x="320" y="40" width="160" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="400" y="70" text-anchor="middle">Safe Controller</text>
<rect x="320" y="120" width="160" height="40" fill="#fef3c7" stroke="#92400e" />
<text x="400" y="145" text-anchor="middle">Ethernet Switch (RTFN)</text>
<rect x="60" y="220" width="120" height="50" fill="#dcfce7" stroke="#166534" />
<text x="120" y="250" text-anchor="middle">Safe I/O 1</text>
<rect x="220" y="220" width="120" height="50" fill="#dcfce7" stroke="#166534" />
<text x="280" y="250" text-anchor="middle">Safe I/O 2</text>
<rect x="460" y="220" width="100" height="50" fill="#e9d5ff" stroke="#6b21a8" />
<text x="510" y="250" text-anchor="middle">RTFL Dev 1</text>
<rect x="580" y="220" width="100" height="50" fill="#e9d5ff" stroke="#6b21a8" />
<text x="630" y="250" text-anchor="middle">RTFL Dev 2</text>
<rect x="700" y="220" width="90" height="50" fill="#e9d5ff" stroke="#6b21a8" />
<text x="745" y="250" text-anchor="middle">RTFL Dev n</text>
<line x1="400" y1="90" x2="400" y2="120" stroke="#1e3a8a" stroke-width="2" />
<line x1="360" y1="160" x2="120" y2="220" stroke="#166534" stroke-width="2" />
<line x1="380" y1="160" x2="280" y2="220" stroke="#166534" stroke-width="2" />
<line x1="440" y1="160" x2="510" y2="220" stroke="#6b21a8" stroke-width="2" />
<line x1="560" y1="245" x2="580" y2="245" stroke="#6b21a8" stroke-width="2" />
<line x1="680" y1="245" x2="700" y2="245" stroke="#6b21a8" stroke-width="2" />
<text x="400" y="290" text-anchor="middle">RTFN through a switch (green); RTFL as a device line (purple); safety layer spans both</text>
</svg>

### Real-Time Scheduling

Both mechanisms use **cyclic communication with time slots**. Within each communication cycle, the schedule reserves windows for:

1. **Safety-related cyclic data** (highest priority)
2. **Standard real-time cyclic data**
3. **Acyclic and non-real-time traffic** (IP, engineering, diagnostics)

On RTFN, priority separation uses IEEE 802.1Q VLAN tags with priority bits (802.1p) in switches that support strict-priority queuing. On RTFL, the device chain forwards frames at fixed positions in the cycle. The cycle time is configurable, and shorter cycles require fewer nodes or less data per cycle. [Unverified: available cycle times depend on the product, typically in the low-millisecond range.]

The worst-case latency across a switched path can be bounded as:

$$T_{path} \le \sum_{k=1}^{H} \left(T_{fwd,k} + T_{queue,k} + T_{link,k}\right)$$

where $H$ is the number of hops, $T_{fwd,k}$ the switch forwarding delay, $T_{queue,k}$ the queuing delay caused by interfering traffic (bounded by the priority scheme), and $T_{link,k}$ the transmission plus propagation time on link $k$.

For a frame of $L$ bytes at 100 Mbit/s:

$$T_{frame} = \frac{8\,(L + 8 + 12)}{10^{8}}\ \text{s}$$

**Example:** A 200-byte frame takes $\dfrac{8 \times 220}{10^8} = 17.6\ \mu s$ per link. Across 3 switches with 5 µs forwarding delay each and up to one maximum-size interfering frame (about 123 µs) per hop in the worst case:

$$T_{path} \le 4 \times 17.6 + 3 \times (5 + 123) \approx 454\ \mu s$$

This bound is well below a 2 ms cycle. [Inference: illustrative calculation; real networks require the vendor's timing analysis.]

### Functional Safety Layer

#### Black Channel Principle

The safety layer assumes the underlying channel can corrupt, lose, repeat, reorder, delay, insert, or misroute messages, and that stored or mixed-up messages can reappear. The safety layer therefore detects these fault classes at the endpoints:

| Threat | Countermeasure |
| --- | --- |
| Corruption | Safety CRC over the safety data and header |
| Loss | Sequence/cycle counter monitored by the consumer |
| Repetition | Sequence/cycle counter plus timestamp |
| Reordering | Sequence counter checked for expected increment |
| Insertion | Connection identification (unique connection ID) |
| Masquerade / misrouting | Unique safety address and connection ID in the safety PDU |
| Delay | Time monitoring by consumer watchdog and safe timestamp |
| Memory or corrupted-source faults | Safe data processing, diverse channels in the producer |

#### Safety PDU

A safety message (Safety PDU, sometimes called safety container) travels inside the real-time frame payload and typically includes:

| Field | Purpose |
| --- | --- |
| Safety data (process data) | Safe inputs or outputs, such as emergency stop or enable state |
| Connection identifier / address | Unique identification of the safety connection and its producer and consumer |
| Sequence or cycle counter | Detects loss, repetition, and reordering |
| Timestamp | Supports timeliness monitoring |
| Status/mode flags | Fault/passivation indication, restart information |
| Safety CRC | Detects data corruption |

[Unverified: field widths, CRC polynomials, and exact PDU layout are defined in IEC 61784-3-18. The table lists the functional elements and not the bit-level layout.]

#### Error Detection Capability

For a CRC of $n$ bits, and assuming random corruption of the frame, the probability that a corrupted message passes the CRC check is approximately:

$$P_{undetected} \approx 2^{-n}$$

The residual error rate per hour of the safety communication is then:

$$\Lambda_{RER} = m \cdot R_{msg} \cdot P_{corrupt} \cdot P_{undetected} \cdot 3600$$

where $m$ is the number of safety connections, $R_{msg}$ the message rate per connection per second, and $P_{corrupt}$ the probability that a message is corrupted in the channel. IEC 61784-3 requires that the sum of residual error rates of all safety communication stay within a defined fraction (commonly 1% per safety function budget) of the SIL limit. For SIL 3, the average frequency of a dangerous failure per hour (PFH) target range is $10^{-8}$ to $<10^{-7}$ per hour, so the communication share is a small fraction of that. [Inference: the exact allocation depends on the safety function's architecture and the certificate.]

**Example:** With $m=20$ connections at 500 messages/s, $P_{corrupt}=10^{-6}$, and a 24-bit effective code ($P_{undetected}\approx 6\times10^{-8}$): $\Lambda_{RER} \approx 20 \times 500 \times 10^{-6} \times 6\times10^{-8} \times 3600 \approx 2.2\times10^{-9}$ per hour. [Inference: illustrative numbers only.]

#### Timing Supervision

Each consumer monitors the arrival of safety messages with a **safety watchdog time**. If no valid message arrives in time, the consumer moves its safe outputs to the **safe state** (fail-safe reaction). A common design rule is:

$$T_{watchdog} \ge n_{tol} \cdot T_{cycle} + T_{jitter} + T_{path,max}$$

where $n_{tol}$ is the number of tolerated consecutive lost or late cycles (at least 1 to 2), and $T_{path,max}$ is the worst-case network latency. The **safety function response time** (SFRT) adds sensor, network, logic, and actuator delays:

$$T_{SFRT} = T_{sensor} + T_{in,net} + T_{logic} + T_{out,net} + T_{actuator}$$

with each network term bounded by the watchdog time in the worst case.

### Safety Connection Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Parameterize: device identified
    Parameterize --> Validate: safety parameters loaded, CRC/signature check
    Validate --> Establish: configuration matches
    Establish --> Run: first valid safety messages, counters aligned
    Run --> Passivated: timeout / CRC error / module fault
    Passivated --> Establish: fault cleared, reintegration
    Run --> Init: reset
```

1. **Identification**: the safety controller finds each safety device by its unique address or serial number.
2. **Parameterization**: safety parameters (addresses, monitoring times, sensor discrepancy times) are downloaded, protected by a configuration CRC or signature.
3. **Validation**: the controller compares the expected configuration to the device's reported one, and the user confirms it during commissioning.
4. **Establishment**: producer and consumer synchronize their counters and begin the cyclic exchange.
5. **Run**: normal safe operation with continuous monitoring.
6. **Passivation and reintegration**: on a fault, safe values (typically 0 or the defined safe state) replace process data until the fault is cleared and reintegration is acknowledged.

### Engineering and Device Integration

- SafetyNET p devices are described by **device description files** that contain safe and standard I/O structure, parameters, and safety attributes. [Unverified: file format specifics are vendor and specification dependent.]
- In the Pilz PSS 4000 environment, the **PAS4000** engineering tool handles configuration, safe logic, network scheduling, and commissioning. The logic is programmed in IEC 61131-3 languages, including safe function blocks. [Unverified: verify against current product documentation.]
- **Network scheduling** is calculated by the engineering tool from the declared devices, data sizes, and required update times. The user typically does not configure switch schedules manually.
- **Safety-related parameters** are protected against unauthorized change via password levels and configuration CRCs.
- Devices offer **safe I/O, drives with safe functions** (safe torque off, safe stop, safe limited speed), and **safe controllers** exchanging data as producer/consumer.

**Example (conceptual safety exchange between controllers):**

```text
Controller A (producer)         Network (black channel)        Controller B (consumer)
safe_data + counter + CRC  -->  RTFN multicast frame  -->  verify CRC, counter, connection ID
                                                          watchdog reset on valid frame
                                                          timeout -> safe state
```

### Topology and Installation

| Item | Guideline |
| --- | --- |
| Physical layer | 100BASE-TX (copper, up to 100 m per segment) or 100BASE-FX (fiber) |
| RTFN infrastructure | Managed switches supporting VLAN, priority queuing, and adequate latency; industrial-grade recommended |
| RTFL wiring | Daisy-chain through two-port devices, no additional switches in the line |
| Cabling | Shielded Cat 5e or better with industrial connectors (M12 or RJ45) |
| Redundancy | Ring topologies with rapid ring protocols on the RTFN side. [Unverified: availability depends on the switch and product line.] |
| Segmentation | VLANs or separate segments recommended to protect real-time traffic from unrelated IT traffic |
| Grounding and EMC | Follow industrial Ethernet installation guides, shield termination at both ends, separation from power cabling |

Because of the black channel, the network components do not need safety certification. Their quality still affects **availability**, since more errors and timeouts trigger more safe-state reactions.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Safety device stays passivated | Parameter mismatch, connection not established | Verify addresses, configuration CRC, and firmware; reintegrate |
| Frequent safety timeouts | Network jitter, overloaded switch queues, cable faults | Check port statistics, priority settings, and cable quality |
| CRC errors reported | EMI, defective connectors | Improve shielding/grounding; replace cabling |
| Device not found | Wrong address/switch settings, duplicate identifiers | Check identification and address assignment |
| Cycle overrun in the engineering tool | Too much data for the chosen cycle time | Lengthen the cycle time or reduce the data |
| Non-safety traffic disturbs real-time | Missing VLAN/priority configuration | Enable strict priority and segment the network |
| Reintegration fails | Fault still present or acknowledge missing | Clear the cause, then send the acknowledge/reset |

**Diagnostic tools**

- **Engineering software diagnostics**: connection status, error counters, and safety event logs.
- **Managed switch statistics**: per-port error counters, queue drops, and latency indicators.
- **Wireshark**: for RTFN frames on a mirror port or TAP, VLAN and UDP analysis. Dissector support for the safety layer may be limited. [Unverified.]
- **Device LEDs**: run/safe state, communication link, and error indication.

### Comparison with Other Safety Protocols

| Feature | SafetyNET p | PROFIsafe | CIP Safety | FSoE (Safety over EtherCAT) | openSAFETY |
| --- | --- | --- | --- | --- | --- |
| Underlying network | RTFN/RTFL Ethernet | PROFIBUS / PROFINET | EtherNet/IP, DeviceNet | EtherCAT | POWERLINK, Modbus TCP, SERCOS III, others |
| Safety principle | Black channel | Black channel | Black channel | Black channel | Black channel |
| Standard profile | IEC 61784-3-18 | IEC 61784-3-3 | IEC 61784-3-2 | IEC 61784-3-12 | IEC 61784-3-13 |
| Integration | Native in Pilz PSS 4000 | Broad, multi-vendor | Rockwell and ODVA ecosystem | Beckhoff and ETG members | B&R and EPSG members |
| Market adoption | Niche, concentrated in one ecosystem | Very high | High in the Americas | High | Moderate |

[Unverified: the standard part numbers should be verified against the IEC 61784-3 series.]

### Best Practices

**Key Points**

- Do not rely on the network for safety. All fault detection belongs in the safety layer at producer and consumer.
- Set watchdog times using the worst-case network latency plus tolerance for lost cycles, and validate with measurements.
- Use strict priority queuing for safety and real-time traffic, and segment general IT traffic away from the machine network.
- Keep the configuration under change control and verify the safety configuration CRC after every download.
- Perform a documented **validation** of each safety function, including fault injection such as cable removal and forced timeouts, to confirm the safe-state reaction and reintegration behavior.
- Treat availability and safety separately. A poor network does not compromise safety, but it degrades machine uptime through spurious passivation.
- Keep firmware and engineering tool versions consistent with the certified product combination.
- Timing figures, frame details, and product capabilities vary by version and vendor. Verify them against IEC 61784-3-18, the SNPUO specification, and product safety manuals.

**Conclusion**

SafetyNET p combines two deterministic real-time Ethernet mechanisms, RTFN for switched networks and RTFL for line-topology device connections, with a black-channel safety layer that detects corruption, loss, repetition, reordering, insertion, masquerade, and delay. This allows safe and standard automation data to share one cable. Its scheduling engineering, time-slot based communication, and endpoint-based safety mechanisms support SIL 3 and PL e applications, and its use is concentrated in the Pilz PSS 4000 ecosystem.

**Related Topics**

- IEC 61784-3 functional safety communication profiles
- Black channel principle and residual error rate calculation
- RTFN and RTFL frame formats and scheduling in detail
- Pilz PSS 4000 architecture and PAS4000 engineering
- Safety watchdog time and safety function response time calculation
- Safe drive functions (STO, SS1, SLS) over industrial networks
- Comparison of PROFIsafe, CIP Safety, FSoE, and openSAFETY
- Ethernet VLAN priority and QoS for industrial real-time traffic
- Safety validation and fault injection testing
- Network redundancy for safety-related Ethernet systems
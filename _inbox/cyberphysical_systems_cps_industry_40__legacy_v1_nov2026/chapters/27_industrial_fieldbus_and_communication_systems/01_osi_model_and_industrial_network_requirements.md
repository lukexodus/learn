## OSI Model and Industrial Network Requirements


### Introduction

The **OSI (Open Systems Interconnection) reference model**, standardized as ISO/IEC 7498-1, divides network communication into seven abstract layers. Each layer provides services to the layer above and relies on the layer below. The model is a conceptual framework. Real protocol stacks (TCP/IP, PROFIBUS, Modbus, EtherNet/IP) do not map onto it perfectly, but it gives engineers a shared vocabulary for describing where a function (addressing, error detection, timing, security) is implemented.

**Industrial networks** connect sensors, actuators, drives, PLCs, DCS controllers, HMIs, historians, and enterprise systems. Their requirements differ from office IT networks: they must deliver **deterministic timing**, **high availability**, **robustness in harsh environments**, **long lifecycles**, and **safety and security** assurances. Many industrial protocols implement only a subset of the OSI layers, a design choice made to reduce latency and processing overhead on constrained devices.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, the same networks must also carry IT-class traffic (diagnostics, analytics, cloud connectivity) alongside real-time control traffic. This convergence makes a layered understanding of requirements essential.

### The Seven OSI Layers

| Layer | Name | Primary Function | Data Unit (PDU) | Typical Industrial Examples |
| --- | --- | --- | --- | --- |
| 7 | Application | Services used directly by applications (read/write variables, alarms, file transfer) | Data / message | Modbus application layer, CIP, OPC UA, MQTT, PROFINET application services, DNP3 |
| 6 | Presentation | Data representation, encoding, encryption, compression | Data | OPC UA binary encoding, JSON, Protocol Buffers (Sparkplug B), ASN.1, TLS (partly) |
| 5 | Session | Establishing, managing, and ending dialogues | Data | OPC UA sessions, MQTT sessions, RPC sessions |
| 4 | Transport | End-to-end delivery, segmentation, reliability, flow control | Segment / datagram | TCP, UDP |
| 3 | Network | Logical addressing and routing between networks | Packet | IP (IPv4/IPv6), routing |
| 2 | Data Link | Framing, MAC addressing, medium access, error detection on a link | Frame | Ethernet (IEEE 802.3), PROFIBUS FDL, CAN, HDLC, Wi-Fi MAC (802.11) |
| 1 | Physical | Signals, connectors, cabling, voltage levels, bit timing | Bit | RS-485, RS-232, Ethernet PHY (copper and fiber), 4–20 mA, IO-Link PHY |

**Mnemonic (top to bottom):** "All People Seem To Need Data Processing." (bottom to top: "Please Do Not Throw Sausage Pizza Away").

#### Encapsulation and Decapsulation

As data travels down the sender's stack, each layer adds its own header (and at layer 2, often a trailer). The receiver removes them in reverse order.

```mermaid
flowchart TB
    subgraph TX["Sender Stack"]
        direction TB
        A7["7 Application: sensor data message"]
        A4["4 Transport: add TCP/UDP header"]
        A3["3 Network: add IP header"]
        A2["2 Data Link: add Ethernet header and FCS"]
        A1["1 Physical: transmit bits"]
        A7 --> A4 --> A3 --> A2 --> A1
    end
    subgraph RX["Receiver Stack"]
        direction TB
        B1["1 Physical: receive bits"]
        B2["2 Data Link: check FCS, strip header"]
        B3["3 Network: check address, strip IP header"]
        B4["4 Transport: reassemble, strip header"]
        B7["7 Application: deliver message"]
        B1 --> B2 --> B3 --> B4 --> B7
    end
    A1 ==>|"Medium: copper, fiber, wireless"| B1
```

#### OSI Layer Stack with Industrial Mapping (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OSI Layers and Industrial Protocol Mapping (svg_diagram)</text>
<rect x="30" y="45" width="130" height="46" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="95" y="73" text-anchor="middle" fill="#0d47a1">7 Application</text>
<rect x="165" y="45" width="625" height="46" fill="#ffffff" stroke="#1565c0" />
<text x="477" y="73" text-anchor="middle" fill="#111111">OPC UA, MQTT, CIP, Modbus, DNP3, PROFINET services</text>
<rect x="30" y="96" width="130" height="46" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="95" y="124" text-anchor="middle" fill="#0d47a1">6 Presentation</text>
<rect x="165" y="96" width="625" height="46" fill="#ffffff" stroke="#1565c0" />
<text x="477" y="124" text-anchor="middle" fill="#111111">Data encoding (binary, JSON, Protobuf), encryption (TLS)</text>
<rect x="30" y="147" width="130" height="46" fill="#e8eefc" stroke="#1565c0" stroke-width="2" />
<text x="95" y="175" text-anchor="middle" fill="#0d47a1">5 Session</text>
<rect x="165" y="147" width="625" height="46" fill="#ffffff" stroke="#1565c0" />
<text x="477" y="175" text-anchor="middle" fill="#111111">OPC UA sessions, MQTT connections, application associations</text>
<rect x="30" y="198" width="130" height="46" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="95" y="226" text-anchor="middle" fill="#1b5e20">4 Transport</text>
<rect x="165" y="198" width="625" height="46" fill="#ffffff" stroke="#2e7d32" />
<text x="477" y="226" text-anchor="middle" fill="#111111">TCP (reliable), UDP (low overhead, used by real-time messaging)</text>
<rect x="30" y="249" width="130" height="46" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="95" y="277" text-anchor="middle" fill="#1b5e20">3 Network</text>
<rect x="165" y="249" width="625" height="46" fill="#ffffff" stroke="#2e7d32" />
<text x="477" y="277" text-anchor="middle" fill="#111111">IPv4 / IPv6, routing, firewalls, multicast (IGMP)</text>
<rect x="30" y="300" width="130" height="46" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="95" y="328" text-anchor="middle" fill="#bf360c">2 Data Link</text>
<rect x="165" y="300" width="625" height="46" fill="#ffffff" stroke="#ef6c00" />
<text x="477" y="328" text-anchor="middle" fill="#111111">Ethernet MAC, VLAN (802.1Q), TSN (802.1), CAN, PROFIBUS FDL</text>
<rect x="30" y="351" width="130" height="46" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="95" y="379" text-anchor="middle" fill="#bf360c">1 Physical</text>
<rect x="165" y="351" width="625" height="46" fill="#ffffff" stroke="#ef6c00" />
<text x="477" y="379" text-anchor="middle" fill="#111111">RS-485, 100BASE-TX, fiber, Single Pair Ethernet, 4–20 mA</text>
<text x="410" y="422" text-anchor="middle" font-size="11" fill="#333333">Many fieldbuses collapse layers 3 to 6 and use only layers 1, 2, and 7.</text>
</svg>

### Layer-by-Layer Detail

#### Layer 1: Physical

Defines the medium, connectors, signaling, and electrical or optical characteristics.

**Common industrial physical layers**

| Technology | Medium | Typical Characteristics |
| --- | --- | --- |
| **RS-232** | Point-to-point copper | Short distance (about 15 m), low speed |
| **RS-485** | Twisted pair, multidrop | Differential signaling, noise-immune, up to about 1200 m at low rates, up to 32 unit loads per segment (more with modern low-load transceivers) |
| **4–20 mA / HART** | Twisted pair | Analog current loop, digital signal superimposed (HART) |
| **Ethernet 10/100/1000BASE-T** | Cat5e/Cat6 copper | 100 m channel length, widespread |
| **Fiber (multimode / single-mode)** | Optical | Immunity to EMI, long distance, galvanic isolation |
| **Single Pair Ethernet (SPE, 10BASE-T1L / T1S)** | One twisted pair | Extends Ethernet to field devices, T1L reaches up to about 1000 m, and power over the same pair is possible (PoDL, with Ethernet-APL for hazardous areas) |
| **MBP (Manchester Bus Powered)** | Twisted pair | PROFIBUS PA and FOUNDATION Fieldbus H1 (31.25 kbit/s), intrinsically safe options |
| **Wireless (Wi-Fi, WirelessHART, ISA100.11a, LoRa, 5G)** | Radio | Mobility and retrofit, with latency, interference, and security considerations |

**Physical-layer requirements in industry**

- **EMC (electromagnetic compatibility):** Shielded or twisted-pair cabling, correct grounding, ferrites, and separation from power cables.
- **Environmental ratings:** IP-rated connectors (M12, M8), extended temperature range (commonly −40 °C to +70 °C or wider for field gear), vibration and shock resistance, chemical resistance.
- **Hazardous areas:** Intrinsic safety (Ex i), explosion-proof enclosures (ATEX, IECEx). Ethernet-APL is designed to bring Ethernet into such areas.
- **Powering:** Power over Ethernet (PoE, 802.3af/at/bt), bus power, or separate 24 VDC supply.
- **Connectors and cabling:** M12 D-coded or X-coded for Ethernet, fieldbus-specific colors and shielding rules.

**Bit time and bandwidth.** The time to transmit a bit is the inverse of the bit rate:

$$t_{bit} = \frac{1}{R}$$

At $R = 100$ Mbit/s, $t_{bit} = 10$ ns.

**Propagation delay** along a cable of length $L$ with propagation speed $v$ (typically about $0.6c$ to $0.7c$ in copper and about $0.67c$ in fiber, where $c \approx 3 \times 10^8$ m/s):

$$t_{prop} = \frac{L}{v}$$

For $L = 100$ m and $v = 2 \times 10^8$ m/s, $t_{prop} = 500$ ns.

#### Layer 2: Data Link

Provides framing, physical (MAC) addressing, medium access control, and error detection on a single link or segment. It is the most important layer for **real-time determinism**.

**Medium access methods**

| Method | Used By | Behavior | Determinism |
| --- | --- | --- | --- |
| **Master/slave (polling)** | Modbus RTU, PROFIBUS-DP | Master polls each slave | Predictable cycle, bounded by number of slaves |
| **Token passing** | PROFIBUS FDL (multi-master), ControlNet | Token grants the right to transmit | Bounded token rotation time |
| **CSMA/CD** | Legacy shared Ethernet (half duplex) | Random backoff after collision | Non-deterministic |
| **Full-duplex switched Ethernet** | Modern Ethernet | No collisions, but queueing delay in switches | Good, improved by priority and TSN |
| **CSMA/CR (bitwise arbitration)** | CAN, CANopen, DeviceNet | Lower identifier wins arbitration without data loss | Deterministic for high-priority messages |
| **Time-division (TDMA)** | WirelessHART, ISA100.11a, TSN time-aware shaper | Reserved time slots | Highly deterministic |
| **Summation frame / on-the-fly processing** | EtherCAT | One frame passes through all nodes, each reads and writes its data as the frame passes | Very low jitter, high efficiency |

**Error detection.** Ethernet uses a 32-bit **Frame Check Sequence (FCS)** computed with CRC-32. CAN and fieldbuses use their own CRCs. The generic form of a CRC is the remainder of polynomial division:

$$\text{CRC} = M(x)\cdot x^{r} \bmod G(x)$$

where $M(x)$ is the message polynomial, $G(x)$ is the generator polynomial of degree $r$.

**VLANs and prioritization (IEEE 802.1Q).** A 4-byte VLAN tag carries a 12-bit VLAN ID and a 3-bit Priority Code Point (PCP, 0 to 7) used by switches to prioritize frames. Industrial Ethernet protocols commonly map real-time traffic to higher PCP values (for example, PROFINET RT commonly uses priority 6 [Unverified: confirm in the specification for your version]).

**Time-Sensitive Networking (TSN).** A set of IEEE 802.1 standards that adds deterministic capabilities to standard Ethernet:

| TSN Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (generalized Precision Time Protocol, gPTP) |
| IEEE 802.1Qbv | Time-Aware Shaper (scheduled transmission gates) |
| IEEE 802.1Qbu / 802.3br | Frame preemption |
| IEEE 802.1Qav | Credit-Based Shaper |
| IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1Qcc | Stream reservation and configuration |

**Ethernet frame structure (simplified):**

```text
| Preamble+SFD (8 B) | Dest MAC (6) | Src MAC (6) | [802.1Q tag (4)] | EtherType (2) | Payload (46-1500) | FCS (4) | IFG (12 B) |
```

**Frame transmission time** for a frame of $L_f$ bytes at rate $R$ bit/s:

$$t_{frame} = \frac{8 L_f}{R}$$

A full-size frame (1518 B, plus 20 B of preamble and interframe gap = 1538 B) at 100 Mbit/s takes $\frac{8 \times 1538}{10^8} \approx 123\ \mu s$. A minimum-size frame (64 B plus 20 B overhead = 84 B) takes about $6.7\ \mu s$.

#### Layer 3: Network

Provides logical addressing and routing across multiple networks.

- **IP addressing** (IPv4, IPv6), subnetting, default gateways, and routing protocols.
- **Industrial relevance:** Many real-time fieldbus protocols (PROFINET RT, EtherCAT, POWERLINK, SERCOS III) operate **at layer 2 only** and are **not routable**. Protocols running over UDP/TCP (Modbus TCP, EtherNet/IP explicit messaging, OPC UA, MQTT) are routable.
- **Multicast:** EtherNet/IP implicit I/O commonly uses UDP multicast, which requires **IGMP snooping** on switches to avoid flooding all ports.
- **Network address translation (NAT)** at plant boundaries and **firewalls** at zone conduits (IEC 62443) operate at layers 3 and 4 (and above for deep packet inspection).
- **Subnetting example.** A /24 network offers $2^{8} - 2 = 254$ usable host addresses. A /26 offers $2^{6} - 2 = 62$.

#### Layer 4: Transport

Provides end-to-end data transfer between processes (identified by port numbers).

| Property | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (handshake) | Connectionless |
| Reliability | Acknowledgments, retransmission, ordering | None (application handles loss) |
| Flow/congestion control | Yes | No |
| Overhead | Higher (20 B header minimum) | Lower (8 B header) |
| Latency | Retransmission can add unpredictable delay | Minimal |
| Typical industrial use | Modbus TCP (port 502), OPC UA (4840), MQTT (1883 / 8883 TLS), EtherNet/IP explicit (44818), SCADA to historian links | EtherNet/IP implicit I/O (2222), time-critical cyclic data, SNMP, discovery |

TCP's head-of-line blocking and retransmission timers make it a poor fit for hard real-time cyclic data. Real-time Ethernet protocols therefore either bypass TCP/IP altogether (layer 2 frames) or use UDP with application-level supervision (watchdogs, sequence counters).

#### Layers 5 to 7: Session, Presentation, and Application

In the TCP/IP model these are often merged into one **application layer**.

- **Session:** OPC UA secure channels and sessions, MQTT connect/keep-alive and persistent sessions, and application relationships (for example, PROFINET AR, CIP connections).
- **Presentation:** Encoding such as OPC UA Binary, JSON, XML, Protocol Buffers (used by Sparkplug B), and encryption through TLS or DTLS.
- **Application:** Defines the semantics (read/write, publish/subscribe, alarms, diagnostics, device profiles).

**Common industrial application-layer protocols:**

| Protocol | Pattern | Notes |
| --- | --- | --- |
| **Modbus** (RTU, ASCII, TCP) | Request/response, master/slave | Simple, widely supported, no built-in security |
| **CIP (Common Industrial Protocol)** | Object-based, producer/consumer | Used by EtherNet/IP, DeviceNet, ControlNet, CompoNet |
| **PROFIBUS DP/PA**, **PROFINET IO** | Cyclic I/O plus acyclic services | PROFINET adds RT and IRT classes |
| **OPC UA** | Client/server and pub/sub | Information modeling, built-in security |
| **MQTT / Sparkplug B** | Publish/subscribe | Lightweight, IIoT and UNS architectures |
| **DNP3, IEC 60870-5-104, IEC 61850** | Telemetry and substation automation | Utilities and wide-area SCADA |
| **BACnet, KNX** | Building automation | Overlap with industrial facilities |
| **EtherCAT (ETG), POWERLINK, SERCOS III, CC-Link IE** | Real-time Ethernet | Motion control and fast I/O |

### Industrial Network Requirements

#### 1. Determinism and Real-Time Performance

**Determinism** means that a message is delivered within a known, bounded time, repeatedly. It is more important than raw throughput for control.

| Concept | Definition |
| --- | --- |
| **Latency** | Time from message transmission to delivery |
| **Jitter** | Variation in latency between successive messages |
| **Cycle time** | Period of cyclic exchange (for example, I/O update rate) |
| **Update time / response time** | Time from an input change to the corresponding output reaction |
| **Throughput** | Data carried per unit time |

**Typical application classes and indicative timing** [Unverified: figures are rules of thumb and vary by industry, vendor, and standard]:

| Application | Typical Cycle / Latency Need |
| --- | --- |
| Process control (temperature, level, flow) | 100 ms to several seconds |
| Discrete factory automation (I/O, interlocks) | 1 ms to 10 ms |
| Motion control (servo drives, robotics) | 31.25 μs to 1 ms, with jitter often below 1 μs |
| Power protection (IEC 61850 GOOSE) | Several milliseconds (often 3 to 4 ms or less) |
| SCADA polling | Seconds to minutes |
| Safety communications | Bounded by process safety time |

**Worst-case end-to-end latency** across $n$ switch hops, for a store-and-forward network:

$$L_{max} = \sum_{i=1}^{n} \left( t_{frame,i} + t_{prop,i} + t_{proc,i} + t_{queue,i} \right)$$

where $t_{queue,i}$ is the queuing delay at hop $i$. In the worst case for a lone high-priority frame, queueing delay can include the transmission time of one lower-priority frame already in progress (which TSN frame preemption reduces).

**Worked example.** A 100-byte control frame (wire size about 120 B including overhead) crosses 4 store-and-forward switches at 100 Mbit/s. Each hop contributes a frame time of $\frac{8 \times 120}{10^8} = 9.6\ \mu s$ and, in the worst case, a blocking delay of one maximum-size frame, $\approx 123\ \mu s$. Ignoring propagation and processing:

$$L_{max} \approx 4 \times (9.6 + 123)\ \mu s \approx 530\ \mu s$$

Add switch processing delay (a few microseconds each) and cable propagation to complete the budget. [Inference] Real switch behavior depends on the implementation, and measurement under load is required to validate.

**Cycle-time arithmetic for polling.** A master polling $N$ slaves, each exchange taking request time $t_{req}$, slave turnaround $t_{ta}$, and response time $t_{resp}$:

$$T_{cycle} = N \cdot (t_{req} + t_{ta} + t_{resp})$$

For RS-485 at 1.5 Mbit/s with 20 slaves and about 100 μs per exchange, $T_{cycle} \approx 2$ ms. This calculation shows why fieldbus cycle time grows with device count.

#### 2. Reliability and Availability

- Redundant paths and media (rings, dual networks), covered by IEC 62439 (MRP, PRP, HSR) and by protocol-specific mechanisms such as DLR.
- Fast recovery from link failure, with ring recovery times from sub-millisecond (PRP/HSR, zero recovery) to tens of milliseconds (MRP) to seconds (classic RSTP).
- Fault detection, diagnostics, and monitoring (SNMP, LLDP, protocol-specific diagnostics).
- Redundant power supplies and hot-swappable components.

Network availability follows the standard relation:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For parallel redundant independent paths $A_{sys} = 1 - \prod_{i}(1 - A_i)$.

#### 3. Environmental Robustness

Field networks face conditions that office gear does not:

- Temperature extremes, humidity, dust, water, chemical exposure.
- Electromagnetic interference from motors, drives, welders, and switching power supplies.
- Vibration and shock, wide supply voltage ranges, surge and transient protection.
- Applicable standards include IEC 61000 (EMC), IEC 60529 (IP codes), IEC 60068 (environmental testing), and the IEC 61918 / ISO/IEC 11801 families for installation and cabling (including industrial premises cabling).

#### 4. Topology and Scalability

| Topology | Characteristics | Industrial Use |
| --- | --- | --- |
| **Bus / multidrop** | One shared cable, simple, single point of failure per segment | PROFIBUS, Modbus RTU, CAN |
| **Star** | Switch at center, easy fault isolation | Ethernet in control rooms and cells |
| **Line (daisy chain)** | Devices with built-in two-port switches | PROFINET, EtherCAT, cable savings |
| **Ring** | Redundant path, one blocked link or ring master | MRP, DLR, HSR |
| **Tree / hybrid** | Combination | Plant-wide networks |
| **Mesh** | Multiple paths, wireless or backbone | WirelessHART, utility backbones |

Design for growth: spare ports and addresses, segmentation by function, and bandwidth headroom (many practitioners aim for sustained utilization well below the link capacity, such as under 30–50 %, to absorb bursts [Unverified: guidelines vary by vendor and application]).

#### 5. Interoperability and Openness

- Standardized protocols and device descriptions (GSD, EDS, ESI, IODD, FDI/EDDL, OPC UA companion specifications).
- Conformance and certification programs run by organizations such as PI (PROFIBUS and PROFINET International), ODVA, ETG, and the OPC Foundation.
- Vendor-neutral integration through OPC UA and MQTT, in line with Industry 4.0 reference models (RAMI 4.0) and the NAMUR Open Architecture.

#### 6. Functional Safety Communication

Safety data over a network follows the **black channel principle**: the safety protocol layer provides its own error detection (CRCs, sequence counters, time stamps, authenticity checks, timeouts), so the underlying network does not need to be certified. Examples: **PROFIsafe**, **CIP Safety**, **FSoE (Fail Safe over EtherCAT)**, **openSAFETY**. Relevant standards are IEC 61784-3 and IEC 61508.

Typical errors the safety layer must detect: corruption, repetition, deletion, insertion, incorrect sequence, delay, masquerade, and memory failure in switches. [Inference] Implementation details differ by protocol, so consult the specific profile specification.

#### 7. Cybersecurity

Industrial networks historically assumed trust within a closed plant. Convergence with IT removed that assumption.

| Measure | Layer / Scope | Notes |
| --- | --- | --- |
| Physical access control, port locking | L1 | Disable unused ports, lockable cabinets |
| 802.1X port authentication, MACsec | L2 | Controls device access, encrypts link traffic |
| VLANs, private VLANs, storm control | L2 | Segmentation and containment |
| Firewalls, ACLs, IDS/IPS, protocol-aware inspection | L3–L7 | Zones and conduits |
| TLS / DTLS, VPN (IPsec) | L4–L7 / L3 | Encrypting data in transit |
| Application authentication and authorization | L7 | OPC UA user and application certificates, MQTT credentials |
| Monitoring and anomaly detection | All | Passive OT monitoring, SIEM integration |

**Legacy protocols such as Modbus and many fieldbuses lack native authentication or encryption**, so compensating controls (segmentation, gateways, monitoring) are required. The framework is **IEC 62443** (zones and conduits, security levels), with guidance in **NIST SP 800-82**.

#### 8. Network Convergence and Quality of Service

Industrial networks carry mixed traffic classes. A typical priority scheme:

| Traffic Class | Examples | Priority |
| --- | --- | --- |
| Isochronous real-time | Motion control, TSN scheduled traffic | Highest |
| Cyclic real-time | Cyclic I/O data | High |
| Alarms and events | Alarm frames, safety diagnostics | High |
| Acyclic / configuration | Parameter reads and writes, diagnostics | Medium |
| Best effort | HMI, historian, engineering, file transfer | Low |
| Background / bulk | Backups, firmware updates, video | Lowest |

QoS mechanisms: 802.1p priorities (PCP), DSCP markings at layer 3, traffic shaping, rate limiting, and TSN scheduling.

#### 9. Power and Wiring Practicalities

- Power distribution: bus power, PoE, separate 24 VDC.
- Cable length limits: Ethernet copper is limited to 100 m per segment, RS-485 depends on baud rate, and fiber extends to kilometers.
- Fast connection or "fast start-up" features, for tool changers and flexible manufacturing.
- Simple commissioning: automatic addressing, device replacement without engineering tools (for example, name assignment via topology detection).

#### 10. Lifecycle and Maintainability

Plants run for decades. Requirements include long-term component availability, backward compatibility, in-service diagnostics, staged upgrades, documentation, and spares strategy. Network equipment designed for IT environments often has shorter support horizons than industrial-grade equipment.

### Fieldbus Stack Mapping

Many fieldbuses implement a **three-layer collapsed stack** (layers 1, 2, and 7), reducing overhead:

```mermaid
flowchart LR
    subgraph OSI["Full OSI Model"]
        direction TB
        O7["7 Application"]
        O6["6 Presentation"]
        O5["5 Session"]
        O4["4 Transport"]
        O3["3 Network"]
        O2["2 Data Link"]
        O1["1 Physical"]
        O7 --- O6 --- O5 --- O4 --- O3 --- O2 --- O1
    end
    subgraph FB["Typical Fieldbus (e.g., PROFIBUS-DP, Modbus RTU)"]
        direction TB
        F7["Application: device profile and services"]
        F2["Data Link: framing, access, CRC"]
        F1["Physical: RS-485 or MBP"]
        F7 --- F2 --- F1
    end
    subgraph IE["Industrial Ethernet over TCP/IP (e.g., Modbus TCP, EtherNet/IP)"]
        direction TB
        I7["Application: CIP, Modbus, OPC UA"]
        I4["Transport: TCP / UDP"]
        I3["Network: IP"]
        I2["Data Link: Ethernet"]
        I1["Physical: Ethernet PHY"]
        I7 --- I4 --- I3 --- I2 --- I1
    end
```

#### Comparison of Protocol Stacks

| Protocol | L1 | L2 | L3/L4 | L7 | Real-Time Mechanism | Routable |
| --- | --- | --- | --- | --- | --- | --- |
| **Modbus RTU** | RS-485/232 | Serial framing (CRC-16) | None | Modbus | Master polling | No |
| **Modbus TCP** | Ethernet | Ethernet | TCP/IP | Modbus | Best-effort | Yes |
| **PROFIBUS DP** | RS-485 | FDL (token + polling) | None | DP | Master polling, token | No |
| **PROFINET RT** | Ethernet | Ethernet (EtherType 0x8892, VLAN priority) | None for RT data | PROFINET IO | Prioritized layer-2 frames | RT data not routable |
| **PROFINET IRT** | Ethernet | Ethernet with scheduled time slots | None | PROFINET IO | Time-slot scheduling | No |
| **EtherNet/IP** | Ethernet | Ethernet | TCP/UDP/IP | CIP | UDP producer/consumer, CIP Sync | Yes (UDP, multicast with care) |
| **EtherCAT** | Ethernet | Ethernet with on-the-fly processing | None (or UDP for EtherCAT-over-UDP) | CoE, SoE, FoE | Summation frame | Layer-2 version no |
| **POWERLINK** | Ethernet | Ethernet with managed time slots | None | CANopen-based | Time-slot cycle | No |
| **CAN / CANopen / DeviceNet** | CAN PHY | CAN frames | None | CANopen / CIP | Priority arbitration | No |
| **OPC UA (over TCP)** | Ethernet | Ethernet | TCP/IP | OPC UA services | Best-effort (TSN planned for field-level pub/sub) | Yes |
| **MQTT** | Ethernet/Wi-Fi/cellular | Any | TCP/IP | MQTT | Broker-based, QoS 0/1/2 | Yes |

[Unverified] Protocol details evolve across specification versions, so verify against the current standards from the maintaining organization.

### Industrial Network Architecture: The Purdue Model and Zones

The **Purdue Enterprise Reference Architecture (PERA)** and its adaptation in ISA-95 and IEC 62443 organize networks into levels:

| Level | Name | Examples | Network Character |
| --- | --- | --- | --- |
| 0 | Process | Sensors, actuators | Field-level networks (IO-Link, fieldbus, 4–20 mA) |
| 1 | Basic control | PLCs, DCS controllers, RTUs | Real-time control networks |
| 2 | Area supervisory | HMI, SCADA servers, engineering stations | Supervisory LAN |
| 3 | Site operations | Historian, MES, asset management | Operations network |
| 3.5 | Industrial DMZ | Jump servers, proxies, replicated data | Boundary between OT and IT |
| 4–5 | Enterprise | ERP, business systems, cloud | IT networks |

```mermaid
flowchart TB
    L5["Level 4-5: Enterprise IT and Cloud"]
    DMZ["Level 3.5: Industrial DMZ"]
    L3["Level 3: Site Operations - Historian, MES"]
    L2["Level 2: Supervisory - SCADA, HMI"]
    L1["Level 1: Control - PLC, DCS Controller"]
    L0["Level 0: Field Devices - Sensors, Actuators"]
    L5 <-->|"Firewall"| DMZ
    DMZ <-->|"Firewall"| L3
    L3 --> L2
    L2 --> L1
    L1 --> L0
```

**Design principle:** Real-time, deterministic traffic stays at Levels 0 to 2. Information flows upward through controlled conduits, and the DMZ prevents direct sessions between enterprise and control systems. Industry 4.0 architectures such as the Unified Namespace and edge gateways are placed to respect these boundaries.

### Requirement Summary: OT vs. IT Networks

| Dimension | Office / IT Network | Industrial / OT Network |
| --- | --- | --- |
| Primary goal | Confidentiality, throughput | Availability, safety, determinism |
| Traffic | Bursty, large packets, many users | Small cyclic packets, periodic, few peers |
| Latency tolerance | Hundreds of ms acceptable | Microseconds to tens of ms |
| Environment | Climate-controlled | Heat, dust, EMI, vibration |
| Lifecycle | 3–5 years | 15–30 years |
| Change management | Frequent patching | Planned outages, validated changes |
| Failure consequence | Data loss, productivity | Safety hazards, equipment damage, product loss |
| Security approach | CIA triad (confidentiality emphasized) | Safety and availability prioritized, then integrity, then confidentiality |
| Protocols | HTTP, SMTP, SMB, etc. | Fieldbus, Industrial Ethernet, OPC UA, MQTT |

### Example 1: Frame and Latency Calculation (Python)

```python
def frame_time_us(payload_bytes: int, rate_mbps: float, vlan: bool = True) -> float:
    """Transmission time of an Ethernet frame including preamble, header, FCS, and IFG."""
    payload = max(payload_bytes, 46)              # minimum payload padding
    overhead = 8 + 14 + 4 + 12                    # preamble+SFD, header, FCS, IFG
    if vlan:
        overhead += 4                             # 802.1Q tag
    wire_bytes = payload + overhead
    return wire_bytes * 8 / rate_mbps             # bits / (Mbit/s) = microseconds


def worst_case_latency_us(hops: int, payload: int, rate_mbps: float,
                          blocking_payload: int = 1500, proc_us: float = 5.0,
                          cable_m: float = 50.0, v_mps: float = 2e8) -> float:
    """Store-and-forward worst case: own frame + one blocking max frame + processing + propagation per hop."""
    own = frame_time_us(payload, rate_mbps)
    block = frame_time_us(blocking_payload, rate_mbps)
    prop = cable_m / v_mps * 1e6
    return hops * (own + block + proc_us + prop)


print("Min frame @100M :", round(frame_time_us(46, 100), 2), "us")
print("Max frame @100M :", round(frame_time_us(1500, 100), 2), "us")
print("4 hops, 100 B   :", round(worst_case_latency_us(4, 100, 100), 1), "us @100M")
print("4 hops, 100 B   :", round(worst_case_latency_us(4, 100, 1000), 1), "us @1G")
```

**Output (approximate, values depend on the overhead assumptions in the code):**

```text
Min frame @100M : 6.72 us
Max frame @100M : 123.36 us
4 hops, 100 B   : 596.6 us @100M
4 hops, 100 B   : 69.4 us @1G
```

**Notes:** The calculation shows two things. First, blocking by a single large frame dominates latency at 100 Mbit/s, which motivates priority queuing, frame preemption, and scheduled traffic. Second, moving to 1 Gbit/s reduces serialization delay roughly tenfold. The model ignores queuing from other high-priority traffic, so measurement on the real network is required.

### Example 2: Layer-2 Frame Inspection with Scapy (Python)

Inspecting traffic from a mirror (SPAN) port helps verify VLAN priorities and protocol identifiers.

```python
from scapy.all import sniff, Ether, Dot1Q, IP, UDP, TCP

ETHERTYPES = {0x8892: "PROFINET", 0x88A4: "EtherCAT", 0x88AB: "POWERLINK", 0x88F7: "PTP/gPTP"}


def summarize(pkt):
    if not pkt.haslayer(Ether):
        return
    eth = pkt[Ether]
    etype = eth.type
    vlan = pkt[Dot1Q] if pkt.haslayer(Dot1Q) else None
    if vlan is not None:
        etype = vlan.type
    line = f"{eth.src} -> {eth.dst}"
    if vlan is not None:
        line += f" | VLAN {vlan.vlan} PCP {vlan.prio}"
    if etype in ETHERTYPES:
        line += f" | {ETHERTYPES[etype]} (L2)"
    elif pkt.haslayer(IP):
        proto = "UDP" if pkt.haslayer(UDP) else "TCP" if pkt.haslayer(TCP) else str(pkt[IP].proto)
        sport = pkt.sport if hasattr(pkt, "sport") else "-"
        dport = pkt.dport if hasattr(pkt, "dport") else "-"
        line += f" | IP {pkt[IP].src} -> {pkt[IP].dst} {proto} {sport}->{dport}"
    print(line)


# Requires elevated privileges and a capture interface connected to a SPAN port
sniff(iface="eth0", prn=summarize, store=False, count=50)
```

**Notes:**

- Run only on networks you are authorized to monitor, and prefer passive capture (SPAN/TAP) over active probing on live control networks.
- Layer-2 real-time protocols appear with their EtherType and no IP header, which confirms they are not routable. Cyclic data over UDP shows port numbers (for example, 2222 for EtherNet/IP implicit I/O).

### Example 3: Switch Configuration Sketch (VLAN, Priority, IGMP Snooping)

Vendor syntax differs, so this generic Cisco-style sketch illustrates the intent. Adapt to your switch's documented commands.

```text
! Segment control and engineering traffic
vlan 10
 name CONTROL_IO
vlan 20
 name SCADA
vlan 99
 name MGMT

! Access port to a PLC, restricted and hardened
interface GigabitEthernet1/0/5
 switchport mode access
 switchport access vlan 10
 switchport port-security maximum 2
 switchport port-security violation restrict
 storm-control broadcast level 5.00
 spanning-tree portfast
 spanning-tree bpduguard enable
 srr-queue bandwidth share 10 10 60 20   ! platform-specific QoS example

! Trunk to the next switch, only required VLANs
interface GigabitEthernet1/0/24
 switchport mode trunk
 switchport trunk allowed vlan 10,20,99

! Multicast control for EtherNet/IP implicit I/O
ip igmp snooping
ip igmp snooping vlan 10 querier

! Trust DSCP markings from controllers
mls qos
```

**Notes:** Industrial managed switches commonly provide protocol-specific profiles (for example, PROFINET or EtherNet/IP presets) that configure many of these settings together. Test on a staging network before applying to production, and avoid changes during critical process phases.

### Example 4: Requirement-to-Technology Selection (Python)

A small script that screens candidate technologies against application requirements. The capability table is illustrative, and values should come from vendor specifications.

```python
# Illustrative capability table: min achievable cycle (ms), routable, native security, max devices (typical)
TECH = {
    "Modbus RTU":     {"cycle_ms": 50.0,  "routable": False, "security": False, "devices": 247},
    "PROFIBUS DP":    {"cycle_ms": 2.0,   "routable": False, "security": False, "devices": 126},
    "Modbus TCP":     {"cycle_ms": 10.0,  "routable": True,  "security": False, "devices": 1000},
    "EtherNet/IP":    {"cycle_ms": 1.0,   "routable": True,  "security": False, "devices": 1000},
    "PROFINET RT":    {"cycle_ms": 1.0,   "routable": False, "security": False, "devices": 1000},
    "EtherCAT":       {"cycle_ms": 0.1,   "routable": False, "security": False, "devices": 65535},
    "OPC UA":         {"cycle_ms": 10.0,  "routable": True,  "security": True,  "devices": 1000},
    "MQTT":           {"cycle_ms": 100.0, "routable": True,  "security": True,  "devices": 100000},
}


def screen(required_cycle_ms, need_routable=False, need_security=False, device_count=1):
    ok = []
    for name, t in TECH.items():
        if t["cycle_ms"] > required_cycle_ms:
            continue
        if need_routable and not t["routable"]:
            continue
        if need_security and not t["security"]:
            continue
        if t["devices"] < device_count:
            continue
        ok.append(name)
    return ok


print("Motion cell (0.5 ms):         ", screen(0.5))
print("Plant I/O, routable (5 ms):   ", screen(5.0, need_routable=True))
print("Enterprise telemetry, secure: ", screen(1000.0, need_routable=True, need_security=True))
```

**Output:**

```text
Motion cell (0.5 ms):          ['EtherCAT']
Plant I/O, routable (5 ms):    ['EtherNet/IP']
Enterprise telemetry, secure:  ['OPC UA', 'MQTT']
```

**Notes:** Real selection also weighs device availability, ecosystem, skills, certification, cost, and security architecture. Many deployments use several technologies and join them with gateways.

### Troubleshooting Using the OSI Model

A layered approach isolates faults efficiently. Start at the bottom (physical) and move up, or divide and conquer from the middle.

| Layer | Symptom | Checks |
| --- | --- | --- |
| 1 | No link light, intermittent loss, CRC errors | Cable, connectors, shield grounding, termination (RS-485), media converters, EMI sources, SFP optics levels |
| 2 | Link up but no communication, high collisions or CRC errors, duplex mismatch | Speed/duplex, VLAN membership, MAC tables, spanning-tree state, loops, broadcast storms |
| 3 | Reachable on subnet but not across routers | IP/subnet/gateway, routing tables, ACLs, firewalls, NAT |
| 4 | Connection refused or time-outs | Port numbers, firewall rules, TCP retransmissions, UDP multicast and IGMP |
| 5–7 | Connection up but data wrong or rejected | Protocol version, addressing (unit IDs, node IDs), data type and byte order, certificates, user permissions, device profiles (GSD/EDS/ESI) |

**Common cross-layer issues:**

- **Duplex mismatch** (L1/L2): late collisions and poor throughput.
- **Broadcast storms** (L2): caused by loops. Spanning tree, ring managers, and storm control mitigate.
- **Byte-order mismatch** (L6/L7): big-endian vs. little-endian register ordering in Modbus values.
- **Multicast flooding** (L2/L3): missing IGMP snooping causes all ports to receive I/O multicast traffic.
- **Time sync drift** (L2/L7): inaccurate PTP or NTP causing event misordering.

**Useful tools:** link testers and cable certifiers, protocol analyzers (Wireshark with industrial dissectors), vendor diagnostic tools (for example, PROFINET topology tools), SNMP and LLDP monitoring, and passive OT network monitors.

### Standards and References

| Standard / Reference | Relevance |
| --- | --- |
| ISO/IEC 7498-1 | OSI Basic Reference Model |
| IEC 61158 / IEC 61784 | Fieldbus standards and communication profile families (CPF) |
| IEC 61784-3 | Functional safety fieldbuses |
| IEC 62439 | High-availability automation networks (MRP, PRP, HSR) |
| IEEE 802.3 | Ethernet |
| IEEE 802.1 TSN family | Deterministic Ethernet (802.1AS, Qbv, Qbu, CB, Qci, Qcc) |
| IEEE 802.1Q / 802.1p | VLANs and priority |
| IEC 62443 | Industrial cybersecurity |
| IEC 62541 | OPC UA |
| ISA-95 / IEC 62264 | Enterprise-control integration, functional levels |
| ISO/IEC 11801-3 | Generic cabling for industrial premises |
| IEC 61918 | Installation of communication networks in industrial premises |
| TIA-1005 | Telecommunications infrastructure for industrial premises |
| IEC 61000 series | Electromagnetic compatibility |
| NIST SP 800-82 | OT security guidance |
| IEEE 802.3cg, Ethernet-APL specifications | Single Pair Ethernet for field devices and hazardous areas |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using office-grade switches and cabling in the field | Failures from heat, vibration, EMI | Industrial-rated hardware and certified cabling |
| Ignoring shielding and grounding practice | Noise, intermittent errors | Follow IEC 61918 and vendor installation guides |
| Mixing real-time and bulk traffic without QoS or segmentation | Jitter, missed cycles | VLANs, priorities, TSN, dedicated networks for motion |
| Assuming "Ethernet" means "deterministic" | Unpredictable latency under load | Use real-time Ethernet profiles or TSN, and measure |
| Flat plant-wide network | Broadcast domains too large, large blast radius for faults and malware | Segmentation per IEC 62443 zones and conduits |
| Missing IGMP snooping with multicast I/O | Network flooding | Enable and verify snooping and queriers |
| RS-485 without proper termination or biasing | Reflection errors, unreliable bus | Terminate both ends, bias, respect topology rules |
| Relying on obscurity for security | Exploitable legacy protocols | Segmentation, gateways, monitoring, defense in depth |
| Ignoring clock synchronization | Inconsistent timestamps and event order | Deploy gPTP or PTP with a validated grandmaster |
| Overloaded links | Delay and loss | Capacity planning and utilization monitoring |
| Treating the safety network as the only protection | Misunderstanding of black channel scope | Safety protocols address communication errors, not cybersecurity |
| No documentation of addressing plans | Slow troubleshooting, conflicts | Maintain IP, VLAN, and device naming standards |

### Role in Industry 4.0 and CPS

- **IT/OT convergence:** TCP/IP, OPC UA, and MQTT carry data from the shop floor to analytics and cloud services, through edge gateways and the industrial DMZ.
- **TSN and OPC UA:** Standard Ethernet with TSN is being adopted so control traffic, motion, and IT traffic can share infrastructure. [Speculation] Full multi-vendor interoperability of TSN-based real-time control is still maturing, and migration timelines vary widely.
- **Single Pair Ethernet and Ethernet-APL:** Extend Ethernet to the sensor and process-instrument level, with fewer protocol conversions.
- **5G and private wireless:** Wireless for mobile assets and flexible layouts, with ultra-reliable low-latency communication (URLLC) as a target. Real deployments depend on spectrum, configuration, and network design.
- **Unified Namespace:** MQTT-based architectures use layers 5 to 7 semantics (topics, payload models) to give all systems a shared, real-time data view.
- **Digital twins and monitoring:** Network telemetry (latency, errors, topology) feeds operational twins and predictive maintenance for the network itself.
- **Zero trust and microsegmentation:** Identity-based access applied to OT while respecting determinism and availability constraints.

### Design Checklist

1. List the applications, their cycle times, jitter tolerance, data volumes, and criticality, including safety functions.
2. Map each application class to a communication technology and OSI layers involved (routable or layer-2 only).
3. Choose physical media, topology, and redundancy to meet availability and environmental conditions.
4. Segment the network (VLANs, zones, Purdue levels) and place firewalls and the DMZ per IEC 62443.
5. Define QoS, multicast handling, and (if needed) TSN configuration.
6. Compute latency and bandwidth budgets, then validate with measurements.
7. Plan addressing, naming, and time synchronization.
8. Specify security controls per layer: port security, 802.1X, encryption, application authentication, monitoring.
9. Define diagnostics, monitoring, and alarm integration for the network itself.
10. Document, test (FAT/SAT, failure injection), and train maintenance staff.
11. Plan lifecycle: spares, firmware management, change control, and long-term support.

**Key Points**

- The **OSI model** provides a seven-layer vocabulary: Physical, Data Link, Network, Transport, Session, Presentation, Application. Industrial protocols often **collapse layers** (typically 1, 2, and 7) to reduce overhead and latency.
- **Layer 2** is where determinism is won or lost: access method (polling, token, arbitration, time slots, summation frame), VLAN priority, and TSN mechanisms.
- **Real-time Ethernet** variants may run at layer 2 and be non-routable, while TCP/UDP-based protocols (Modbus TCP, EtherNet/IP, OPC UA, MQTT) are routable but need QoS and careful multicast handling.
- Industrial requirements go beyond bandwidth: **determinism, availability, environmental robustness, interoperability, safety communication (black channel), cybersecurity, and long lifecycle**.
- Use the **Purdue model** and **IEC 62443 zones and conduits** to segment networks, with an industrial DMZ between OT and IT.
- Layered troubleshooting (physical first) resolves most faults quickly. Calculate latency budgets, and confirm them by measurement.
- Protocol parameters, timing figures, and feature support vary by vendor, version, and configuration, so verify against current specifications and test in your own environment.

**Conclusion**

The OSI model gives industrial engineers a structured way to reason about where communication functions live and how they affect control performance. Industrial networks place unusual demands on every layer: rugged physical media, deterministic access and scheduling at the data link layer, controlled routing and multicast, transport choices suited to cyclic data, and application protocols that carry device semantics, safety, and security. Matching each application's timing, availability, and safety needs to the right technology, then segmenting and securing the network according to Purdue and IEC 62443 principles, produces systems that perform predictably over decades. As Industry 4.0 pushes more IT-class connectivity into the plant, a disciplined layered understanding becomes the basis for converging real-time control traffic and enterprise data on shared infrastructure without compromising reliability or safety.

**Related Topics**

- Fieldbus protocol deep dives: PROFIBUS, Modbus, CAN/CANopen, DeviceNet, FOUNDATION Fieldbus
- Industrial Ethernet: PROFINET, EtherNet/IP, EtherCAT, POWERLINK, SERCOS III, CC-Link IE
- Time-Sensitive Networking (TSN) configuration and gPTP clock synchronization
- Network redundancy: MRP, DLR, PRP, HSR, RSTP
- IO-Link and sensor-level communication
- Ethernet-APL and Single Pair Ethernet
- Functional safety communication: PROFIsafe, CIP Safety, FSoE
- OPC UA information modeling and PubSub over TSN
- MQTT, Sparkplug B, and Unified Namespace architecture
- Industrial wireless: WirelessHART, ISA100.11a, Wi-Fi, private 5G
- Industrial network cybersecurity: IEC 62443 zones, conduits, and DMZ design
- OT network monitoring, troubleshooting, and protocol analysis
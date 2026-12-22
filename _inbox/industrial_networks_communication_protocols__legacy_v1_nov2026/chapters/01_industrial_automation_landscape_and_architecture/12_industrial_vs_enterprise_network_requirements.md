## Industrial vs Enterprise Network Requirements


### Overview

Enterprise (IT) networks and industrial (OT) networks both carry Ethernet and IP traffic, but they are built to different priorities. An enterprise network moves information between people, applications, and cloud services. An industrial network moves control data between controllers, I/O, drives, sensors, and supervisory systems, and its failure can stop production, damage equipment, or endanger people.

The two differ in these areas:

- **Timing:** best-effort delivery versus bounded latency and jitter.
- **Availability:** tolerance for maintenance windows versus continuous operation.
- **Environment:** climate-controlled rooms versus heat, vibration, dust, moisture, and electrical noise.
- **Traffic:** human-driven, bursty, large-packet traffic versus machine-driven, periodic, small-packet traffic.
- **Security:** confidentiality-first versus availability-first.
- **Lifecycle:** 3–5 year refresh cycles versus 15–25 year installed lifetimes (typical ranges, varying by industry).
- **Operations:** IT staff and tools versus controls engineers and engineering software.

**Key Points**

- Industrial networks are designed around predictability (determinism), not peak throughput.
- Availability and safety outrank confidentiality in most control-level decisions.
- Industrial equipment must tolerate harsh physical and electromagnetic conditions.
- Industrial and enterprise networks are increasingly converged, so the boundary between them must be engineered deliberately.
- Behavior and figures in this reference are typical values. Actual results vary by vendor, firmware, protocol profile, and standard revision.

### Layered Reference Architecture

The Purdue Enterprise Reference Architecture (as used in ISA-95 and IEC 62443 zone modeling) divides a plant into functional levels. Requirements tighten progressively from the enterprise levels down to the process level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" font-family="Arial, Helvetica, sans-serif">
<title>Enterprise-to-Process Network Layering (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Enterprise-to-Process Network Layering (svg_diagram)</text>
<text x="280" y="46" text-anchor="middle" font-size="11" fill="#444444">Functional level</text>
<text x="645" y="46" text-anchor="middle" font-size="11" fill="#444444">Typical timescale (indicative)</text>
<rect x="20" y="54" width="520" height="52" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="280" y="76" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 4-5: Enterprise Network (IT)</text>
<text x="280" y="94" text-anchor="middle" font-size="11" fill="#111111">ERP, email, cloud, business analytics</text>
<rect x="550" y="54" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="84" text-anchor="middle" font-size="12" fill="#111111">Best effort, 100 ms to seconds+</text>
<rect x="20" y="112" width="520" height="52" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="280" y="134" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 3.5: Industrial DMZ</text>
<text x="280" y="152" text-anchor="middle" font-size="11" fill="#111111">Firewalls, jump hosts, historian mirror, patch relay</text>
<rect x="550" y="112" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="142" text-anchor="middle" font-size="12" fill="#111111">Conduit: policy enforcement</text>
<rect x="20" y="170" width="520" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="280" y="192" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 3: Site Operations</text>
<text x="280" y="210" text-anchor="middle" font-size="11" fill="#111111">MES, historians, site servers</text>
<rect x="550" y="170" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="200" text-anchor="middle" font-size="12" fill="#111111">100 ms to seconds</text>
<rect x="20" y="228" width="520" height="52" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="280" y="250" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 2: Area Supervisory</text>
<text x="280" y="268" text-anchor="middle" font-size="11" fill="#111111">HMI, SCADA, engineering workstations</text>
<rect x="550" y="228" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="258" text-anchor="middle" font-size="12" fill="#111111">10 ms to 1 s</text>
<rect x="20" y="286" width="520" height="52" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="280" y="308" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 1: Basic Control</text>
<text x="280" y="326" text-anchor="middle" font-size="11" fill="#111111">PLC, DCS controllers, safety controllers</text>
<rect x="550" y="286" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="316" text-anchor="middle" font-size="12" fill="#111111">1 ms to 100 ms cycles</text>
<rect x="20" y="344" width="520" height="52" rx="6" fill="#86efac" stroke="#166534" />
<text x="280" y="366" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Level 0: Process</text>
<text x="280" y="384" text-anchor="middle" font-size="11" fill="#111111">Sensors, actuators, drives, remote I/O</text>
<rect x="550" y="344" width="190" height="52" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="645" y="374" text-anchor="middle" font-size="12" fill="#111111">Down to microseconds (motion)</text>

<text x="380" y="422" text-anchor="middle" font-size="11" fill="`#111111`">Levels 4-5 emphasize CIA (Confidentiality, Integrity, Availability).</text>

<text x="380" y="438" text-anchor="middle" font-size="11" fill="`#111111`">Levels 3 to 0 emphasize AIC (Availability, Integrity, Confidentiality).</text>

</svg>

### Side-by-Side Comparison

| Dimension | Enterprise (IT) Network | Industrial (OT) Network |
| --- | --- | --- |
| Primary goal | Data throughput, user productivity, information access | Deterministic control, process continuity, safety |
| Latency tolerance | Tens to hundreds of ms; seconds acceptable | Microseconds to ~100 ms for control; seconds for supervisory |
| Jitter tolerance | Moderate (voice/video sensitive) | Very low for motion (sub-µs for isochronous); bounded for cyclic I/O |
| Delivery model | Best-effort, retransmission (TCP) | Cyclic, bounded; lost frame often tolerated for a few cycles, then watchdog trip |
| Availability | 99.9–99.99% typical; maintenance windows accepted | Near-continuous; planned shutdowns may occur only a few times per year |
| Failure impact | Lost productivity, data loss | Scrap product, equipment damage, environmental release, injury |
| Recovery time | Seconds to minutes acceptable | Milliseconds (ring/parallel redundancy) or none (PRP/HSR) |
| Packet size | Large (up to MTU), file/media transfer | Small (tens to a few hundred bytes), periodic |
| Traffic pattern | Client-server, north-south, bursty | Producer-consumer, east-west, periodic and multicast-heavy |
| Transport | TCP dominant, IP routed | Layer 2 real-time, UDP, some TCP; often non-routable |
| Topology | Star/tree, structured cabling | Line, ring, star, daisy-chain, redundant ring, field-level multidrop |
| Environment | Offices, climate-controlled closets | -40 to +70 °C or wider, shock/vibration, dust/moisture, EMI, hazardous areas |
| Power | 120/230 VAC, PoE | 24 VDC redundant, wide-range DC, DIN-rail |
| Time sync | NTP (millisecond-class) | PTP/gPTP, sub-microsecond class |
| Security priority | CIA | AIC |
| Patching | Frequent, automated, reboot acceptable | Infrequent, vendor-validated, scheduled outage |
| Lifecycle | 3–5 years | 15–25+ years |
| Management | SNMP, NMS, CLI automation, NetFlow | Engineering tools, protocol-native diagnostics, plus SNMP/LLDP |
| Staff | Network/IT administrators | Controls/automation engineers, maintenance technicians |
| Certification | Interoperability via IETF/IEEE standards | Protocol conformance (PI, ODVA, OPC Foundation), IEC 62443, hazardous-area approvals |

### Timing, Determinism, and Latency

#### Why timing dominates

Industrial control loops sample inputs, compute logic, and update outputs at a fixed cycle. If network delivery is late or irregular, the control algorithm sees stale data or fluctuating sample intervals, and the process can become unstable or trip a watchdog.

| Application class | Typical cycle / update time | Example technologies |
| --- | --- | --- |
| Motion control / servo synchronization | 31.25 µs – 1 ms | PROFINET IRT, EtherCAT, SERCOS III, CC-Link IE TSN, TSN-based profiles |
| Discrete machine control (PLC I/O) | 1 – 10 ms | PROFINET RT, EtherNet/IP implicit I/O, EtherCAT |
| Process control (DCS, loops) | 100 ms – 1 s | PROFINET RT, EtherNet/IP, HART-IP, Ethernet-APL |
| Protection signaling (substations) | ≤ 3 ms for fast messages | IEC 61850 GOOSE and Sampled Values |
| Supervisory / SCADA polling | 1 – 60 s | Modbus TCP, OPC UA, DNP3, IEC 60870-5-104 |
| Enterprise integration | Seconds and above | HTTPS, MQTT, REST, database replication |

#### Latency components

End-to-end one-way latency across a switched path is the sum of several terms.

$$L_{e2e} = \sum_{i=1}^{N_{links}} \left( t_{ser,i} + t_{prop,i} \right) + \sum_{j=1}^{N_{sw}} \left( t_{proc,j} + t_{queue,j} \right)$$

- $t_{ser}$ is serialization time, $\frac{\text{frame bits on wire}}{\text{link rate}}$.
- $t_{prop}$ is propagation delay, roughly 5 ns per meter in copper or fiber.
- $t_{proc}$ is switch processing and store-and-forward delay.
- $t_{queue}$ is queueing delay, the least predictable term in an unmanaged or poorly designed network.

On the wire, every Ethernet frame adds 8 bytes of preamble and start-of-frame delimiter plus a 12-byte inter-frame gap, so the occupied wire size is the frame size plus 20 bytes.

The worst-case queueing delay without priority scheduling is when $n$ devices transmit simultaneously toward one egress port.

$$t_{queue,max} \approx (n-1) \cdot t_{frame}$$

With strict-priority QoS, an in-flight lower-priority frame still blocks a high-priority frame because Ethernet transmission is non-preemptive. The blocking time is bounded by one maximum-size frame, $\frac{1542 \times 8}{R}$ for a VLAN-tagged 1518-byte frame at link rate $R$. That is about 123.4 µs at 100 Mbit/s and 12.3 µs at 1 Gbit/s. IEEE 802.1Qbu/802.3br frame preemption exists to remove this blocking term.

#### Jitter

Jitter is the variation in latency between successive frames:

$$J = \max(L_i) - \min(L_i)$$

Isochronous motion applications require jitter well below the cycle time, often sub-microsecond. This requires hardware-scheduled transmission (PROFINET IRT, EtherCAT hardware forwarding, or TSN time-aware shaping), not software-timed transmission.

#### Update time and watchdogs

Industrial protocols tie delivery to a cyclic update rate and detect failure with a watchdog. PROFINET RT is one example:

$$T_{update} = T_{sendclock} \times RR \qquad T_{watchdog} = T_{update} \times F_{dh}$$

- $RR$ is the reduction ratio.
- $F_{dh}$ is the data-hold factor, the number of consecutive missed updates tolerated.

EtherNet/IP uses the same idea. A connection times out after the Requested Packet Interval (RPI) multiplied by a timeout multiplier.

**Example**

A send clock of 1 ms, a reduction ratio of 4, and a data-hold factor of 3 give an update time of 4 ms and a watchdog time of 12 ms. If the network cannot deliver at least one frame within every 12 ms window, the device enters a safe state or the connection is aborted. An enterprise network never imposes this kind of hard deadline on its traffic.

#### Why TCP is a poor fit for hard cyclic control

TCP retransmits lost segments and applies congestion control, so a single loss can delay delivery by a retransmission timeout. The Linux minimum retransmission timeout is commonly 200 ms, which exceeds most control-loop watchdog times. This is why cyclic I/O uses Layer 2 frames or UDP, and why TCP-based protocols such as Modbus TCP are normally used for slower, non-hard-real-time exchanges. Behavior varies by TCP stack and configuration.

### Quantitative Network Budget Example

The following script models cyclic load and worst-case latency for a small cell. It is a simplified model: it ignores processing variance, frame preemption, and protocol-specific headers beyond those listed.

```python
CYCLE_US = 1000.0        # 1 ms cyclic update time
DEVICES = 20             # I/O devices on the controller
CYCLIC_PAYLOAD = 46      # FrameID(2) + I/O data(40) + APDU status(4), bytes
MAX_PAYLOAD = 1500       # maximum Ethernet payload, bytes
SWITCHES = 5             # store-and-forward switches in the path
LINKS = SWITCHES + 1
SWITCH_PROC_US = 5.0     # assumed per-switch processing delay
PROP_US_PER_LINK = 0.5   # ~100 m of copper at ~5 ns/m


def wire_time_us(payload, rate_mbps, vlan=True):
    frame = max(14 + (4 if vlan else 0) + payload + 4, 64)  # header+tag+payload+FCS, 64 B minimum
    return (frame + 8 + 12) * 8 / rate_mbps                 # + preamble/SFD + inter-frame gap; bits/Mbps = us


for rate in (100, 1000):
    t_cyc = wire_time_us(CYCLIC_PAYLOAD, rate)
    t_max = wire_time_us(MAX_PAYLOAD, rate)
    load = DEVICES * 2 * t_cyc                              # input + output frame per device
    fixed = LINKS * (t_cyc + PROP_US_PER_LINK) + SWITCHES * SWITCH_PROC_US
    best = fixed
    worst = fixed + SWITCHES * t_max                        # one max-size frame blocks at each egress port

    print(f"--- {rate} Mbit/s ---")
    print(f"{'Cyclic frame wire time':<28}: {t_cyc:.2f} us")
    print(f"{'Max-size frame wire time':<28}: {t_max:.2f} us")
    print(f"{'Cyclic load per cycle':<28}: {load:.2f} us ({load / CYCLE_US * 100:.2f} % of {CYCLE_US:.0f} us)")
    print(f"{'Best-case one-way latency':<28}: {best:.2f} us")
    print(f"{'Worst-case one-way latency':<28}: {worst:.2f} us")
```

**Output**

```text
--- 100 Mbit/s ---
Cyclic frame wire time      : 7.04 us
Max-size frame wire time    : 123.36 us
Cyclic load per cycle       : 281.60 us (28.16 % of 1000 us)
Best-case one-way latency   : 70.24 us
Worst-case one-way latency  : 687.04 us
--- 1000 Mbit/s ---
Cyclic frame wire time      : 0.70 us
Max-size frame wire time    : 12.34 us
Cyclic load per cycle       : 28.16 us (2.82 % of 1000 us)
Best-case one-way latency   : 32.22 us
Worst-case one-way latency  : 93.90 us
```

**Key Points**

- Cyclic control traffic uses small frames. The load is modest in bandwidth terms but must arrive on schedule.
- At 100 Mbit/s, one background frame of maximum size per hop pushes worst-case latency from about 70 µs to about 687 µs. That is a large fraction of a 1 ms cycle, which is why priority queuing, traffic segregation, or TSN mechanisms are used.
- Increasing link speed shrinks both serialization and blocking times, so a gigabit backbone with 100 Mbit/s device ports is a common design.
- Peak throughput on an enterprise network says nothing about whether a control cycle will be met.

### Availability, Reliability, and Redundancy

#### Availability arithmetic

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent redundant paths with individual availability $A_1$ and $A_2$:

$$A_{sys} = 1 - (1 - A_1)(1 - A_2)$$

| Availability | Downtime per year |
| --- | --- |
| 99.9% | ≈ 8.76 hours |
| 99.99% | ≈ 52.6 minutes |
| 99.999% | ≈ 5.26 minutes |

Two independent 99.9% paths give $1 - (0.001)(0.001) = 99.9999\%$. Common-cause failures (shared power, shared conduit, shared firmware defect) reduce the real-world gain.

#### Recovery time versus control tolerance

An enterprise network can reconverge in seconds without anyone noticing. An industrial network must restore communication before the device watchdog expires.

| Mechanism | Standard | Typical recovery behavior |
| --- | --- | --- |
| RSTP | IEEE 802.1D-2004 / 802.1Q | Sub-second to several seconds, depending on topology and timers; often too slow for fast control |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | Ring recovery profiles from 500 ms down to 10 ms (hardware dependent) |
| DLR (Device Level Ring) | ODVA (EtherNet/IP) | Millisecond-scale ring recovery |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Zero recovery time; frames sent over two independent LANs |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Zero recovery time; frames circulate both directions of a ring |
| TSN FRER | IEEE 802.1CB | Seamless redundancy using frame replication and elimination |

Recovery figures depend on ring size, device hardware, and configuration. Verify them against the vendor documentation for the specific devices.

**Example**

A packaging line has a 12 ms watchdog. MRP with a 10 ms recovery profile is borderline on that watchdog, so the design may either lengthen the data-hold factor (accepting a slower fault reaction) or select a seamless mechanism such as PRP.

### Physical Layer, Cabling, and Environment

#### Cabling and connectors

- **Enterprise:** structured cabling per TIA-568 / ISO/IEC 11801 with RJ45 and patch panels, in conditioned spaces.
- **Industrial:** ISO/IEC 11801-3 and TIA-1005 describe industrial premises cabling. Typical choices are M12 D-coded connectors for 100 Mbit/s (two-pair), M12 X-coded or ruggedized RJ45 for gigabit (four-pair), shielded cable rated for flexing in drag chains, and fiber for distance and noise immunity.
- **Segment limit:** twisted-pair Ethernet segments are limited to 100 m. Plants often need fiber, or switch or repeater placement, for longer runs.

#### Single Pair Ethernet and Ethernet-APL

| Technology | Standard | Characteristics |
| --- | --- | --- |
| 10BASE-T1L | IEEE 802.3cg | 10 Mbit/s over a single pair, reach up to 1000 m, power over data line options |
| 10BASE-T1S | IEEE 802.3cg | 10 Mbit/s, short reach, multidrop capable, used for field and sensor level |
| Ethernet-APL | Built on 10BASE-T1L | Intrinsically safe operation for process and hazardous areas (2-WISE), replaces 4–20 mA/HART wiring |

#### Environmental and electrical requirements

| Factor | Enterprise | Industrial |
| --- | --- | --- |
| Operating temperature | ~0 to 40 °C | -40 to +70/75 °C (some substation gear to +85 °C) |
| Ingress protection | IP20 | IP20 in cabinets, IP65/IP67 for field-mounted devices |
| Vibration/shock | Minimal | Per IEC 60068-2-6 / 60068-2-27 profiles |
| EMC | Office emissions/immunity | IEC 61000-6-2 (industrial immunity), IEC 61000-6-4 (industrial emissions); surge, EFT, ESD tests (IEC 61000-4-5/-4-4/-4-2) |
| Hazardous areas | Not applicable | ATEX/IECEx, Class I Div 2 / Zone 2 approvals |
| Power | AC mains, PoE | 24 VDC with redundant inputs, wide-range inputs |
| Cooling | Fans acceptable | Fanless, convection cooled, conformal coating options |
| Mounting | Rack | DIN-rail, panel, wall |
| Substation equipment | Not applicable | IEC 61850-3 / IEEE 1613 |

### Traffic Characteristics and Protocols

#### Traffic classes

| Class | Characteristics | Typical industrial examples |
| --- | --- | --- |
| Isochronous real-time | Time-scheduled, sub-ms, jitter in the ns–µs range | PROFINET IRT, EtherCAT, SERCOS III, TSN scheduled traffic |
| Cyclic real-time | Periodic, 1–100 ms, bounded latency | PROFINET RT, EtherNet/IP implicit I/O |
| Event / alarm | Sporadic, must be delivered quickly | PROFINET alarms, GOOSE, safety messages |
| Acyclic / configuration | Request/response, tolerant of delay | CIP explicit messaging, parameterization, diagnostics |
| Best-effort | Bulk and management | HTTP, FTP, SNMP, firmware transfer, backups |

An enterprise network is dominated by the last class. An industrial network must protect the first four classes from the fifth.

#### Protocol landscape

| Protocol | Transport / identifier | Domain |
| --- | --- | --- |
| PROFINET RT / IRT | Ethertype 0x8892 (Layer 2) | Discrete and process automation |
| EtherNet/IP (CIP) | UDP 2222 implicit I/O, TCP/UDP 44818 explicit | Discrete and process automation |
| Modbus TCP | TCP 502 | Simple device integration, SCADA |
| EtherCAT | Ethertype 0x88A4 | Motion and high-speed I/O |
| POWERLINK | Ethertype 0x88AB | Motion and machine control |
| IEC 61850 GOOSE / SV | Ethertype 0x88B8 / 0x88BA | Substation automation |
| OPC UA | TCP 4840; PubSub over UDP or TSN | Vertical integration, IT/OT data exchange |
| MQTT | TCP 1883 / 8883 (TLS) | Cloud and IIoT telemetry |

Enterprise networks use IP routing, DNS, DHCP, HTTP(S), SMTP, directory services, and dynamic routing protocols such as OSPF and BGP. Many real-time industrial protocols are Layer 2 and non-routable, so they require flat Layer 2 domains inside a cell and cannot be routed between cells without a gateway or a Layer 3 mechanism.

#### Multicast

Producer-consumer models send one frame to many consumers. In EtherNet/IP implicit I/O, multicast without IGMP snooping and an IGMP querier causes multicast frames to flood every port. This can saturate low-speed device links, so industrial switches should support IGMP snooping, and the network design should include a querier.

### Topology and Addressing

- **Enterprise:** hierarchical access/distribution/core, large VLANs, DHCP-assigned addresses, thousands of hosts.
- **Industrial:** cell/area zones with tens to a few hundred nodes per segment, static addresses or protocol-native naming (PROFINET device names assigned via DCP), line and ring topologies using switches embedded in devices.
- **Machine replication:** OEMs and system integrators duplicate identical machines with identical internal IP plans. A 1:1 NAT or a machine-boundary router lets many identical machines connect to a plant network without address conflicts.
- **Broadcast domains:** kept small in industrial networks, because broadcast and unknown-unicast flooding can disrupt control traffic at device-level port speeds.

### Time Synchronization

| Method | Typical accuracy | Typical use |
| --- | --- | --- |
| NTP | Milliseconds | IT servers, logs, HMI clocks |
| IEEE 1588 PTP | Sub-microsecond with hardware timestamping | Distributed control, sequence-of-events recording |
| IEEE 802.1AS (gPTP) | Sub-microsecond | TSN networks |
| PTCP (within PROFINET) | Sub-microsecond | PROFINET IRT |
| EtherCAT Distributed Clocks | Typically sub-microsecond | Multi-axis motion |
| Power profiles (IEEE C37.238 / IEC 61850-9-3) | Sub-microsecond | Substation automation |

Accuracy depends on hardware timestamping, the use of transparent or boundary clocks in every hop, and network asymmetry.

### Quality of Service and Time-Sensitive Networking

Enterprise QoS (DiffServ, IEEE 802.1p) prioritizes voice and video against bulk data. Industrial QoS must also provide bounded worst-case latency.

| Mechanism | Standard | Purpose |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS | Common network time base |
| Time-Aware Shaper | IEEE 802.1Qbv | Scheduled transmission windows for critical streams |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Interrupt non-critical frames to cut blocking time |
| Per-stream filtering and policing | IEEE 802.1Qci | Protect against misbehaving or malicious talkers |
| Seamless redundancy | IEEE 802.1CB (FRER) | Frame replication and elimination |
| Stream configuration | IEEE 802.1Qcc | Centralized or distributed stream management |
| Industrial profile | IEC/IEEE 60802 | Common TSN profile for industrial automation (check current publication status) |

OPC UA PubSub over TSN and other TSN-capable industrial protocol profiles aim to make a single converged network carry control, vision, and IT traffic. Interoperability between vendors still depends on profile support, so confirm it during design.

### Security Requirements

#### Different priorities

| Aspect | IT security | OT security |
| --- | --- | --- |
| Priority order | Confidentiality, Integrity, Availability | Availability, Integrity, Confidentiality |
| Patch cadence | Weekly to monthly, automated | Quarterly to yearly, validated by vendor, applied in outages |
| Legacy systems | Replaced on a short cycle | Windows 7-era HMIs and vendor-locked PLC firmware often remain in service |
| Scanning | Active vulnerability scans routine | Active scans can crash fragile devices; passive monitoring preferred |
| Authentication | Directory-based, MFA, 802.1X | Many field protocols (Modbus) have no authentication; device-level credentials often shared |
| Incident response | Isolate, reimage, restore | Maintain safe operation, may be forbidden to disconnect a running process |
| Consequence | Data breach, fraud | Physical process disruption, safety events |

#### Standards and architecture

- **IEC 62443 (ISA/IEC 62443):** defines zones and conduits, security levels SL 1–4, and requirements for system (62443-3-3), component (62443-4-2), and program (62443-2-1) security. Part 3-2 covers risk assessment and zone partitioning.
- **NIST SP 800-82:** guidance for securing industrial control systems.
- **Purdue model with an industrial DMZ (Level 3.5):** no direct IT-to-control traffic. Data is brokered through DMZ servers, historian mirrors, jump hosts, and application-layer proxies.
- **Segmentation:** per-cell VLANs and firewalls with protocol-aware inspection of industrial protocols (deep packet inspection for Modbus function codes, CIP services, and similar).
- **Monitoring:** passive OT network monitoring that builds asset inventories and flags anomalous commands.
- **Remote access:** brokered through an authenticated jump host with MFA, session recording, and time-limited access.

**Example**

A vendor needs remote access to a PLC. The enterprise-style answer is a VPN straight into the control VLAN. The industrial answer is a VPN terminating in the DMZ, MFA, a jump host with session recording, and a firewall rule that allows only the engineering protocol to the single PLC for a limited period.

### Switch and Infrastructure Features

| Feature | Enterprise switch | Industrial switch |
| --- | --- | --- |
| Redundancy | STP/RSTP, stacking, LACP | MRP, DLR, PRP/HSR, RSTP with tuned timers |
| Multicast | IGMP snooping optional | IGMP snooping with querier, essential for I/O multicast |
| Protocol awareness | Generic | PROFINET/EtherNet/IP diagnostic and device profiles, LLDP |
| Time sync | NTP client | PTP transparent or boundary clock, hardware timestamping |
| Configuration | CLI/NMS | Plus engineering-tool integration, web interface, GSDML/EDS device descriptions |
| Hardware | Rack, fans | DIN-rail, fanless, wide temperature, redundant DC power, alarm relay |
| Device replacement | Reconfigure manually | Automatic parameter and name assignment from topology (LLDP-based) |
| Port protection | Port security, 802.1X | Port security, storm control, MAC filtering, per-port policing |

A generic configuration sketch for a control-cell access port follows. Syntax is illustrative (Cisco IOS style) and varies by platform and software version.

```text
vlan 10
 name CELL1-CONTROL
!
interface GigabitEthernet1/1
 description PLC-Cell1
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 switchport port-security
 switchport port-security maximum 2
 switchport port-security violation restrict
!
ip igmp snooping
ip igmp snooping vlan 10 querier
```

Storm-control thresholds on multicast-heavy control VLANs need care. An overly aggressive multicast limit can discard legitimate implicit I/O traffic.

### Wireless in Industrial Environments

| Aspect | Enterprise Wi-Fi | Industrial wireless |
| --- | --- | --- |
| Goal | Throughput, coverage, user density | Reliability, mobility, deterministic behavior where possible |
| Typical technologies | Wi-Fi 6/6E/7 | Industrial Wi-Fi with fast roaming (802.11r/k/v), private 5G, WirelessHART (IEC 62591), ISA100.11a (IEC 62734), IO-Link Wireless |
| Use cases | Laptops, phones, guest access | AGVs/AMRs, mobile operator panels, sensor retrofits, remote assets |
| Latency expectation | Best effort | Bounded roaming times and low loss; 5G URLLC targets about 1 ms latency in 3GPP specifications, but achieved performance depends on deployment |
| Interference | Managed by channel planning | Metal structures, moving machinery, and RF noise require site surveys |

Wireless links are generally not used for hard real-time or safety-critical closed-loop control without specific certified solutions.

### Operations, Management, and Lifecycle

- **Tooling:** enterprise teams use SNMP, NetFlow, and configuration automation. Industrial operations also rely on controller engineering software (for example vendor engineering environments), protocol diagnostics, and LLDP-based topology discovery alongside SNMP.
- **Change management:** a change that is trivial in IT, such as adding a device to a VLAN, can alter timing and loading in a control network. OT practice uses management-of-change procedures, scheduled windows, and rollback plans.
- **Interoperability:** industrial devices are certified against protocol conformance programs (PI for PROFINET, ODVA for EtherNet/IP, OPC Foundation for OPC UA).
- **Brownfield reality:** plants mix serial fieldbuses (PROFIBUS, Modbus RTU, DeviceNet, HART, CANopen) with Ethernet, so gateways and protocol converters are part of the design.
- **Skills and ownership:** IT and OT teams usually have different tools, vocabulary, and risk tolerance. Shared ownership models and clear boundaries (for example the DMZ) reduce conflict.

### Protocol Selection Flow

```mermaid
flowchart TD
    A[Define control loop timing requirement] --> B{Cycle time below 1 ms?}
    B -- Yes --> C[Isochronous: PROFINET IRT, EtherCAT, SERCOS III, TSN 802.1Qbv]
    B -- No --> D{Cycle time 1 to 100 ms?}
    D -- Yes --> E[Cyclic real-time: PROFINET RT, EtherNet/IP implicit I/O]
    D -- No --> F[Supervisory or process: OPC UA, MQTT, Modbus TCP, HART-IP]
    C --> G[Dedicated or TSN-capable infrastructure with PTP synchronization]
    E --> H[Managed industrial switches with VLAN, QoS, IGMP snooping]
    F --> I[IT-style infrastructure acceptable when segmented and secured]
```

### Design Checklist: Translating IT Practice to OT

| Question | Enterprise default | Industrial requirement |
| --- | --- | --- |
| What is the worst-case latency budget? | Not defined | Calculated per control loop, with margin |
| What happens on link loss? | Reconverge in seconds | Recovery faster than device watchdog, or seamless redundancy |
| Can the device be rebooted for patching? | Yes | Only in a planned outage |
| Which traffic is protected? | Voice/video | Control and safety traffic, with bounded queueing |
| Is multicast controlled? | Often ignored | IGMP snooping with querier, verified per VLAN |
| Which time source is used? | NTP | PTP/gPTP where required, with a defined grandmaster and fallback |
| How are zones separated? | VLANs and ACLs | IEC 62443 zones and conduits, DMZ, protocol-aware firewalls |
| What are the physical conditions? | Office | Temperature, vibration, EMC, ingress, hazardous-area ratings |
| How long will it be supported? | 3–5 years | 15–25+ years, with spares and firmware policy |

### Common Pitfalls

- **Using office-grade switches** on the plant floor, which fail from heat, vibration, or electrical noise.
- **Leaving default spanning-tree timers** in place, causing recovery times longer than device watchdogs.
- **Missing IGMP querier**, which floods multicast I/O traffic across the network.
- **Mixing bulk traffic and control traffic** on shared links without prioritization, for example backups or video running alongside cyclic I/O.
- **Running aggressive active network scans** against live controllers.
- **Flat networks** spanning the entire plant, where one broadcast storm or malware infection stops production.
- **Assuming IP addressing is enough:** many industrial devices also depend on device names, GSDML/EDS files, or protocol-specific configuration.
- **Designing only for current load,** ignoring cable length, port speed, ring size, and future device growth.

**Conclusion**

Industrial and enterprise networks share Ethernet and IP, but their requirements diverge from the physical layer upward. Enterprise networks optimize throughput, flexibility, and confidentiality for humans and applications. Industrial networks optimize determinism, continuous availability, environmental resilience, and safety for machines and physical processes. Modern plants converge the two, using segmentation (IEC 62443 zones and a Level 3.5 DMZ), deterministic transport (PROFINET, EtherNet/IP, EtherCAT, TSN), and industrial-grade infrastructure. Applying enterprise assumptions to a control network, or the reverse, is the most common source of design failures.

**Related Topics**

- Purdue Model and ISA-95 Functional Hierarchy
- IEC 62443 Zones, Conduits, and Security Levels
- Industrial Ethernet Protocol Families (PROFINET, EtherNet/IP, EtherCAT, POWERLINK)
- Time-Sensitive Networking (TSN) Standards and Profiles
- Network Redundancy (MRP, DLR, RSTP, PRP, HSR)
- Industrial Switch Selection and Configuration
- Industrial Cabling, Connectors, and EMC Practices
- Single Pair Ethernet and Ethernet-APL
- IT/OT Convergence and Industrial DMZ Design
- OPC UA and IIoT Data Integration
- Industrial Wireless and Private 5G
- Fieldbus Legacy Systems and Migration Strategies
## Industrial Ethernet Fundamentals


### Overview

**Industrial Ethernet** is the use of standard Ethernet (IEEE 802.3) and the TCP/IP protocol suite in industrial automation environments, together with hardened hardware, real-time extensions, and application protocols designed for control. It connects PLCs, remote I/O, drives, HMIs, SCADA servers, and engineering workstations, and it increasingly bridges the control level with the enterprise (IT) level.

Compared with classical fieldbuses (such as PROFIBUS DP, DeviceNet, and Modbus RTU), Industrial Ethernet offers higher bandwidth, longer reach, larger address space, mainstream tooling, and convergence of control, diagnostics, safety, motion, and information traffic on a single infrastructure.

**Key Points**

- Industrial Ethernet = standard Ethernet + industrial-grade components + industrial application protocols (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, POWERLINK, CC-Link IE, SERCOS III, OPC UA).
- Standard Ethernet is **non-deterministic by nature**; determinism is achieved through full-duplex switching, prioritization (IEEE 802.1p/Q), scheduled transmission, or specialized frame handling.
- Network design (segmentation, topology, redundancy, cabling, EMC) matters as much as protocol choice.
- Industrial environments require extended temperature ranges, vibration resistance, EMC immunity, and often IP65/67 connectors.
- Security must be designed in from the start (segmentation, defense in depth, IEC 62443).

### Ethernet vs. Industrial Ethernet

| Aspect | Office (Commercial) Ethernet | Industrial Ethernet |
| --- | --- | --- |
| Temperature range | Typically 0 to 40 °C | Commonly -40 to +75 °C or wider (product-dependent) |
| Enclosure | Plastic, IP20 | Metal, DIN-rail or panel mount, IP20 to IP67 |
| Power supply | AC mains adapter | 24 V DC (often redundant inputs), wide-range DC options |
| Connectors | RJ45 | RJ45 (IP20), M12 D-coded or X-coded (IP65/67), fiber connectors (LC, SC) |
| Cabling | Unshielded, Cat5e/6 | Shielded (S/FTP, SF/UTP), PROFINET/EtherNet/IP-rated flexible or fixed cable |
| Vibration/shock | Not specified | Tested to industrial standards (e.g., IEC 60068 series) |
| Management | Basic | SNMP, LLDP, RSTP/MRP/DLR, port mirroring, VLAN, QoS |
| Availability targets | Best effort | Redundant topologies, fast recovery, diagnostics |
| Lifecycle | 3–5 years | 10–20 years typical expectation |
| Real-time behavior | Not required | Cyclic determinism (ms to µs) required for control |

Values are typical; consult product datasheets for actual ratings.

### Ethernet Standards Foundation

#### IEEE 802.3 Physical Layer Variants Used in Industry

| Standard | Rate | Medium | Max Distance (typical) | Notes |
| --- | --- | --- | --- | --- |
| **10BASE-T** | 10 Mbit/s | Cat3+ copper, 2 pairs | 100 m | Legacy |
| **100BASE-TX** | 100 Mbit/s | Cat5e copper, 2 pairs | 100 m | Dominant for field devices |
| **1000BASE-T** | 1 Gbit/s | Cat5e/6 copper, 4 pairs | 100 m | Backbones, vision, controllers |
| **100BASE-FX** | 100 Mbit/s | Multimode fiber | ~2 km | EMI immunity, isolation |
| **1000BASE-SX / LX** | 1 Gbit/s | Multimode / single-mode fiber | ~550 m / ~10 km | Plant backbones |
| **10GBASE-SR / LR** | 10 Gbit/s | Fiber | ~300 m / ~10 km | Data-heavy backbones |
| **100BASE-T1 / 1000BASE-T1** | 100 Mbit/s / 1 Gbit/s | Single twisted pair | Short (automotive-derived, tens of m) | Emerging in industry |
| **10BASE-T1L** | 10 Mbit/s | Single twisted pair, long reach | Up to 1000 m | Basis of Ethernet-APL |
| **10BASE-T1S** | 10 Mbit/s | Single pair, multidrop, short reach | Short (about 25 m, multidrop) | Emerging sensor-level use |

Distances are nominal; they depend on cable quality, connectors, and standards revision.

#### Ethernet Frame Structure

An Ethernet II frame carries payload between MAC addresses.

| Field | Size (bytes) | Purpose |
| --- | --- | --- |
| Preamble + SFD | 8 | Synchronization |
| Destination MAC | 6 | Receiver address |
| Source MAC | 6 | Sender address |
| 802.1Q VLAN tag (optional) | 4 | VLAN ID and priority (PCP) |
| EtherType | 2 | Upper protocol (e.g., `0x0800` IPv4, `0x8892` PROFINET, `0x88A4` EtherCAT) |
| Payload | 46–1500 | Data (padded if less than 46) |
| FCS (CRC-32) | 4 | Error detection |
| Interframe gap | 12 (equivalent) | Idle time between frames |

The minimum on-wire footprint of a frame (including preamble and interframe gap) is 84 bytes; the maximum standard-frame footprint is 1538 bytes (1542 with a VLAN tag).

The time to transmit a frame is:

$$T_{frame} = \frac{N_{bytes} \times 8}{R_{link}}$$

**Example:** A minimum frame (84 bytes on the wire) at 100 Mbit/s:

$$T_{frame} = \frac{84 \times 8}{100 \times 10^{6}} = 6.72\ \mu s$$

A maximum frame (1538 bytes) at 100 Mbit/s takes about $123\ \mu s$. This matters because a large non-real-time frame already being transmitted can delay a real-time frame by up to that duration, which is the motivation for frame preemption in TSN.

### From Shared Media to Switched Full-Duplex

Early Ethernet used a shared medium with **CSMA/CD** (Carrier Sense Multiple Access with Collision Detection), where collisions and backoff made timing unpredictable. Modern industrial networks use **full-duplex switched Ethernet**:

| Feature | Hub (shared, half-duplex) | Switch (full-duplex) |
| --- | --- | --- |
| Collision domain | Entire network | Single port; no collisions in full-duplex |
| Bandwidth | Shared | Dedicated per port |
| Traffic isolation | None | Unicast forwarded only to the destination port |
| Determinism | Poor | Much improved (queuing delay remains) |

Hubs are not used in modern industrial designs. Switches remove collisions, but delays still arise from queuing, store-and-forward latency, and traffic bursts.

**Switch forwarding modes:**

| Mode | Behavior | Latency | Error handling |
| --- | --- | --- | --- |
| **Store-and-forward** | Receives the entire frame, checks the FCS, then forwards | Frame-length dependent | Drops corrupted frames |
| **Cut-through** | Forwards after reading the destination address | Very low, nearly constant | May forward corrupted frames |

Per-hop store-and-forward latency for a frame is approximately its transmission time plus internal processing, so end-to-end latency grows with the number of switches:

$$T_{latency} \approx \sum_{k=1}^{h} \left( T_{frame} + T_{proc,k} + T_{queue,k} \right) + T_{prop}$$

where $h$ is the number of hops, $T_{proc,k}$ is switch processing delay, $T_{queue,k}$ is queuing delay, and $T_{prop}$ is cable propagation delay (about 5 ns per meter in copper).

### The TCP/IP Suite in Industrial Ethernet

| Layer | Protocol Examples | Industrial Use |
| --- | --- | --- |
| Application | Modbus TCP, CIP, PROFINET RPC, OPC UA, MQTT, HTTP, FTP | Control, configuration, data exchange |
| Transport | TCP, UDP | TCP for reliable/connection-oriented (explicit messaging); UDP for lightweight cyclic and multicast traffic |
| Network | IPv4, IPv6, ICMP, IGMP | Addressing, routing, multicast group management |
| Data Link | Ethernet MAC, ARP, VLAN, LLDP | Local delivery, discovery, segmentation |
| Physical | Copper, fiber | Signaling |

Some real-time protocols bypass the IP layer altogether (PROFINET RT/IRT use EtherType `0x8892`; EtherCAT uses `0x88A4`), whereas others use UDP/IP (EtherNet/IP I/O on UDP port 2222; Modbus TCP on TCP port 502).

#### Addressing Essentials

| Address | Scope | Notes |
| --- | --- | --- |
| **MAC address** | Layer 2, per interface | 48-bit, globally unique via the manufacturer prefix (OUI) |
| **IPv4 address** | Layer 3 | 32-bit; static assignment is common in automation; DHCP is used in some plants |
| **Subnet mask / CIDR** | Layer 3 | Defines network and host portion |
| **Default gateway** | Layer 3 | Router for off-subnet traffic |
| **Device name** | Application (PROFINET NameOfStation) | Used by PROFINET for identification |

**Example: Subnet planning for a machine cell**

```text
Plant network:      192.168.0.0/16
Line 1 (VLAN 10):   192.168.10.0/24   -> Gateway 192.168.10.1
  PLC:              192.168.10.10
  Remote I/O:       192.168.10.21 - 192.168.10.60
  Drives:           192.168.10.101 - 192.168.10.120
  HMI:              192.168.10.201
Line 2 (VLAN 20):   192.168.20.0/24   -> Gateway 192.168.20.1
```

The number of usable host addresses in a subnet with prefix length $p$ is:

$$N_{hosts} = 2^{(32-p)} - 2$$

For a /24 network this gives $2^{8} - 2 = 254$ hosts.

Private ranges (RFC 1918) commonly used inside plants are `10.0.0.0/8`, `172.16.0.0/12`, and `192.168.0.0/16`. Choose an addressing plan that leaves room for growth and aligns with segmentation boundaries.

### Achieving Determinism on Ethernet

Standard switched Ethernet is best effort. Several mechanisms are layered to obtain predictable timing.

| Mechanism | Description | Used By |
| --- | --- | --- |
| **Full-duplex switching** | Removes collisions | All modern industrial Ethernet |
| **IEEE 802.1Q VLAN priority (802.1p)** | 3-bit priority (PCP, values 0–7) selects the switch queue | PROFINET RT (priority 6 typical), general QoS |
| **DSCP (IP QoS)** | 6-bit marking in the IP header for differentiated services | EtherNet/IP (CIP QoS), OPC UA, general IP traffic |
| **Bandwidth reservation / scheduled phases** | Time-slotted communication cycles | PROFINET IRT, POWERLINK, SERCOS III |
| **On-the-fly frame processing** | A single frame passes through all devices, each reading and writing its data | EtherCAT |
| **Time synchronization (IEEE 1588 PTP)** | Distributed clocks with sub-microsecond accuracy | PROFINET IRT, CIP Sync, EtherCAT distributed clocks |
| **TSN (IEEE 802.1 Time-Sensitive Networking)** | Standardized time-aware scheduling, preemption, and redundancy | PROFINET over TSN, OPC UA over TSN, CIP over TSN (evolving) |

```mermaid
flowchart TD
    A[Standard switched Ethernet - best effort] --> B[Add prioritization: 802.1p / DSCP]
    B --> C[Add traffic shaping and segmentation: VLAN, rate limits]
    C --> D[Add scheduled communication: IRT, POWERLINK, TSN 802.1Qbv]
    D --> E[Add synchronized time: IEEE 1588 / 802.1AS]
    E --> F[Hard real-time motion control]
    B --> G[Soft real-time I/O: 1-10 ms]
    A --> H[Non-real-time: HMI, SCADA, engineering]
```

#### Latency and Jitter

- **Latency** is the delay from sending a frame to its reception.
- **Jitter** is the variation of that latency from cycle to cycle.

Control performance depends mostly on low, bounded jitter. Motion applications commonly require jitter well below 1 µs, while discrete I/O commonly tolerates jitter of the order of 100 µs to a few ms. These are typical guidelines rather than fixed limits.

### Time-Sensitive Networking (TSN) Overview

TSN is a set of IEEE 802.1 standards that add deterministic behavior to standard Ethernet.

| Standard | Function |
| --- | --- |
| **IEEE 802.1AS** | Time synchronization (profile of gPTP) |
| **IEEE 802.1Qbv** | Time-aware shaper: scheduled gates per queue |
| **IEEE 802.1Qbu / 802.3br** | Frame preemption, so express frames interrupt lower-priority frames |
| **IEEE 802.1CB** | Frame replication and elimination for seamless redundancy |
| **IEEE 802.1Qci** | Per-stream filtering and policing |
| **IEEE 802.1Qcc** | Stream reservation and network configuration |

[Inference] Multi-vendor interoperability of full TSN feature sets is still maturing in industrial products, so verify support in the specific controllers, switches, and devices selected.

### Industrial Ethernet Protocol Families

| Protocol | Governing Body | Approach to Real-Time | Typical Cycle |
| --- | --- | --- | --- |
| **PROFINET** | PI | RT on Layer 2 with priority; IRT with time slots; TSN option | ~1 ms (RT), ≤1 ms (IRT) |
| **EtherNet/IP** | ODVA | CIP over UDP/TCP/IP; CIP Sync and CIP Motion for synchronized applications | ~1–10 ms |
| **EtherCAT** | ETG | Processing on the fly, distributed clocks | ~100 µs and below |
| **Modbus TCP** | Modbus Organization | Client/server over TCP (no real-time mechanism) | Tens of ms |
| **POWERLINK** | EPSG (B&R-origin) | Time-slotted polling (managing node) | ~100 µs–ms |
| **SERCOS III** | SERCOS International | Ring, cyclic time-slot scheme for drives | ~31.25 µs–ms |
| **CC-Link IE** | CLPA | Token passing (Control/Field), TSN variant | ~ms |
| **OPC UA** | OPC Foundation | Client/server and PubSub; real-time with TSN | Not hard real-time by default |

These protocols are detailed individually in dedicated topics; the differences that matter at the network-design level are whether they need special hardware (EtherCAT, IRT, POWERLINK, SERCOS III) or run on standard switches (Modbus TCP, EtherNet/IP, PROFINET RT).

### Network Topologies

| Topology | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| **Star** | Devices connect to a central switch | Simple, isolates faults, easy diagnostics | Switch is a single point of failure; more cabling |
| **Line (daisy chain)** | Devices with integrated 2-port switches connected in series | Minimal cabling, common in machines | Latency accumulates; downstream devices lose connectivity if an upstream device fails |
| **Ring** | Line closed on itself, with a ring manager | Single-fault tolerance, moderate cost | Needs a redundancy protocol (MRP, DLR, RSTP, HSR) |
| **Tree** | Hierarchical stars | Scales across plants | Uplink congestion and single points of failure at higher levels |
| **Mesh** | Multiple interconnections | High resilience | Complex, requires loop-prevention protocols |
| **Dual network (PRP)** | Two independent parallel networks | Zero-recovery-time redundancy | Doubles infrastructure |

```mermaid
flowchart TD
    subgraph Star
        SW1[Switch] --- A1[PLC]
        SW1 --- A2[I/O]
        SW1 --- A3[Drive]
    end
    subgraph Ring
        R1[Switch/Device 1] --- R2[Device 2]
        R2 --- R3[Device 3]
        R3 --- R4[Device 4]
        R4 --- R1
    end
    subgraph Line
        L1[PLC] --- L2[Device 1]
        L2 --- L3[Device 2]
        L3 --- L4[Device 3]
    end
```

### Redundancy Protocols

| Protocol | Standard | Recovery Time (typical) | Notes |
| --- | --- | --- | --- |
| **STP / RSTP** | IEEE 802.1D / 802.1w | Seconds (STP) to sub-second or seconds (RSTP), size-dependent | Standard loop prevention; slower than industrial ring protocols |
| **MRP** | IEC 62439-2 | About 200 ms (standard), shorter configurations exist | Used widely with PROFINET |
| **DLR** | ODVA | Low milliseconds for small rings | Used with EtherNet/IP; requires DLR-capable devices |
| **HSR** | IEC 62439-3 | Zero recovery time | Ring; each frame sent in both directions |
| **PRP** | IEC 62439-3 | Zero recovery time | Two independent LANs; devices attach to both |
| **Link aggregation (LACP)** | IEEE 802.1AX | Sub-second link failover | Increases bandwidth and adds link redundancy |

Recovery times are typical values that depend on ring size, hardware, and configuration; a control application must tolerate them (for example, connection watchdog time must exceed the reconfiguration time).

A simple rule for watchdog sizing is:

$$T_{watchdog} > T_{recovery} + T_{margin}$$

**Example:** With MRP recovery of 200 ms, a watchdog of 3 × 100 ms = 300 ms would survive a single ring reconfiguration, whereas a watchdog of 3 × 20 ms = 60 ms would drop the connection.

### VLANs and Network Segmentation

A **VLAN (IEEE 802.1Q)** logically separates a physical network into isolated broadcast domains.

| Purpose | Example |
| --- | --- |
| **Traffic isolation** | Separate control, safety, vision, and office traffic |
| **Broadcast containment** | Limit broadcast and multicast propagation |
| **Security** | Restrict access between zones |
| **Priority marking** | Carry the 802.1p priority within the tag |

**Port types:**

- **Access port:** Belongs to one VLAN, and the tag is added/removed by the switch (used for end devices).
- **Trunk port:** Carries multiple VLANs with tags between switches.

**Example: Switch VLAN configuration (generic, illustrative syntax)**

```text
vlan 10  name CELL1_CONTROL
vlan 20  name CELL1_VISION
vlan 99  name MANAGEMENT

interface port1   ; PLC
  switchport mode access
  switchport access vlan 10

interface port2   ; Camera
  switchport mode access
  switchport access vlan 20

interface uplink1 ; To distribution switch
  switchport mode trunk
  switchport trunk allowed vlan 10,20,99
```

Command syntax differs across vendors and models. When PROFINET RT is used, ensure that VLAN tag and priority information is preserved end to end, because RT frames rely on priority tagging.

#### Layer 2 vs. Layer 3

| Aspect | Layer 2 Switch | Layer 3 Switch / Router |
| --- | --- | --- |
| Forwarding basis | MAC address | IP address |
| Broadcast domain | One per VLAN | Separates broadcast domains |
| Inter-VLAN traffic | Not possible without a router | Routing between VLANs/subnets |
| Real-time protocols | Layer 2 protocols (PROFINET RT, EtherCAT) stay within one Layer 2 domain | Routed traffic suits IP-based protocols (EtherNet/IP with TTL settings, Modbus TCP, OPC UA) |

Layer 2 real-time protocols such as PROFINET RT are not routable, so controllers and their devices should share a Layer 2 domain. EtherNet/IP multicast I/O is IP-routable only if the infrastructure supports it, and CIP time-to-live for multicast may need adjustment [Inference: routing behavior depends on the device and switch configuration].

### Multicast and Broadcast Management

Some industrial protocols use multicast (for example, EtherNet/IP producer/consumer connections). Without controls, unmanaged switches flood multicast frames to every port.

| Mechanism | Function |
| --- | --- |
| **IGMP snooping** | Switch learns which ports have members of a multicast group and forwards only there |
| **IGMP querier** | Periodically polls for group membership (one per VLAN required for snooping to age correctly) |
| **Broadcast storm control** | Limits broadcast/multicast/unknown-unicast rates per port |
| **VLAN segmentation** | Confines multicast to the required domain |

Broadcasts (such as ARP requests) are needed for normal IP operation, but excessive broadcast traffic degrades performance, so keep broadcast domains modest in size.

### Quality of Service (QoS)

QoS assigns traffic to prioritized queues in switches.

| Marking | Layer | Field |
| --- | --- | --- |
| **802.1p PCP** | 2 | 3-bit priority in the VLAN tag (0–7) |
| **DSCP** | 3 | 6-bit field in the IP header (0–63) |

**Example: Prioritization scheme (illustrative)**

| Traffic | Priority (PCP) | Comment |
| --- | --- | --- |
| PROFINET IRT/RT class 1 | 6 | Cyclic real-time I/O |
| Time synchronization (PTP) | 7 or high | Highly sensitive to delay |
| EtherNet/IP I/O (DSCP high/scheduled) | 4–5 | Mapped by switch policy |
| Explicit messaging, SCADA | 3 | Moderate |
| Engineering/HTTP/FTP | 0–1 | Best effort |

Queue scheduling modes include strict priority (highest queue served first, which can starve lower queues) and weighted round robin (bandwidth shares). Vendor recommendations for the protocol in use take precedence.

### Physical Layer and Cabling

#### Copper Cable Categories

| Category | Bandwidth | Typical Use |
| --- | --- | --- |
| **Cat5e** | 100 MHz | 100 Mbit/s and 1 Gbit/s |
| **Cat6 / 6A** | 250 / 500 MHz | 1 Gbit/s and 10 Gbit/s |
| **Cat7 / 7A** | 600 / 1000 MHz | Shielded high-frequency links |

Industrial installations typically use shielded twisted pair (S/FTP, SF/UTP) with attention to shield termination. Common PROFINET and EtherNet/IP cable types are Type A (fixed installation), Type B (moderate flexing), and Type C (continuous flexing or drag chain), and their color coding (for example, green for PROFINET) helps identification.

#### Connectors

| Connector | Rating | Notes |
| --- | --- | --- |
| **RJ45** | IP20 (industrial variants add locking or protective housings) | Control cabinets; industrial RJ45 with latching and strain relief |
| **M12 D-coded** | IP65/67 | 4-pin, 100 Mbit/s field devices |
| **M12 X-coded** | IP65/67 | 8-pin, up to 10 Gbit/s |
| **M8** | IP65/67 | Compact sensors (Ethernet variants exist) |
| **Fiber (LC, SC, ST)** | Depends on housing | Backbones and EMI-critical links |

#### Copper vs. Fiber

| Feature | Copper | Fiber |
| --- | --- | --- |
| Distance | 100 m | Hundreds of meters to tens of kilometers |
| EMI immunity | Moderate (shield-dependent) | Immune |
| Galvanic isolation | Not inherent | Yes |
| Hazardous areas / lightning | Needs protection | Preferred |
| Cost and termination skill | Lower | Higher |

Choose fiber between buildings, along long runs, in high-EMI areas (near large drives and welders), and where ground-potential differences exist.

#### Installation Practices

- Respect the 100 m channel limit for copper, including patch cables.
- Maintain minimum bend radii specified by the cable manufacturer.
- Separate data cables from power and motor cables (maintain spacing or use metal separators according to the installation guidelines such as ISO/IEC 11801 and manufacturer or PI/ODVA cabling guides).
- Terminate shields according to the recommended practice (commonly at both ends via large-area contact, using equalizing conductors where potential differences exist).
- Use certified cables and connectors, and test with a cable certifier.
- Label ports, cables, and devices consistently.

### Power over Ethernet (PoE)

| Standard | Common Name | Max Power at Source (typical) |
| --- | --- | --- |
| IEEE 802.3af | PoE (Type 1) | 15.4 W |
| IEEE 802.3at | PoE+ (Type 2) | 30 W |
| IEEE 802.3bt | PoE++ (Types 3 and 4) | 60 W / 90–100 W |

PoE is used for IP cameras, wireless access points, and some sensors or HMI panels. Industrial controllers and I/O usually have separate 24 V DC supplies for reliability. Ethernet-APL uses a different two-wire power method (10BASE-T1L with power).

### Wireless Industrial Ethernet

| Technology | Notes |
| --- | --- |
| **Wi-Fi (IEEE 802.11)** | Mobile HMIs, AGVs, condition monitoring; determinism is limited and interference-sensitive |
| **Private 5G / cellular** | Wide-area and mobile assets; latency and reliability depend on the deployment [Inference] |
| **Bluetooth / 802.15.4-based** | Short-range sensor connectivity |

Use wireless for non-critical or supervisory data unless the protocol and network are explicitly validated for the required real-time performance. Safety-critical communication over wireless requires certified safety protocols and validation.

### Network Management and Diagnostics

| Tool/Protocol | Purpose |
| --- | --- |
| **SNMP** | Polling switch and device statistics (port state, errors, traffic counters); prefer SNMPv3 for authentication and encryption |
| **LLDP (IEEE 802.1AB)** | Neighbor discovery; used by PROFINET for topology detection |
| **Port mirroring (SPAN)** | Copies traffic to an analyzer port |
| **Syslog** | Centralized switch event logging |
| **NTP / PTP** | Time synchronization for logs and control |
| **Web/CLI management** | Switch configuration; secure with HTTPS/SSH |
| **Network monitoring systems** | Track availability, utilization, and alarms across the plant |

**Useful diagnostic checks:**

```text
ping <device-ip>                       # Reachability and round-trip time
arp -a                                 # IP-to-MAC mapping; detect duplicates
tracert / traceroute <ip>              # Routed path
Wireshark (mirror port or TAP)         # Frame-level analysis of PROFINET, CIP, Modbus TCP, etc.
```

Wireshark includes dissectors for common industrial protocols. Capture from a mirrored port or a network TAP rather than a device on the path, and avoid adding load to the mirrored port beyond its capacity.

### Network Performance Calculations

#### Bandwidth Utilization

$$U = \frac{\sum_{i=1}^{n} \frac{(P_i + O) \times 8}{T_{update,i}}}{R_{link}} \times 100\%$$

where $P_i$ is payload in bytes, $O$ is per-frame overhead in bytes (Ethernet header, FCS, preamble, gap, plus protocol headers), $T_{update,i}$ is the update interval in seconds, and $R_{link}$ is link rate in bit/s.

**Example:** 50 I/O devices, each exchanging 40 bytes of payload every 4 ms with 66 bytes of overhead, on a 100 Mbit/s link to the controller:

$$U = \frac{50 \times \frac{(40+66) \times 8}{0.004}}{100 \times 10^{6}} \times 100\% = \frac{50 \times 212{,}000}{10^{8}} \times 100\% = 10.6\%$$

Each device typically sends and receives, so account for both directions on the controller's link (full-duplex links carry each direction separately, so evaluate each direction individually). A frequent design guideline is to keep sustained utilization well below saturation, often below 30–50 percent on a link, to leave margin for bursts and diagnostics traffic [Inference: appropriate limits depend on the protocol and switch architecture].

#### Line Topology Delay

For a daisy chain of $N$ devices with internal switches:

$$T_{line} \approx N \times T_{switch} + T_{prop}$$

where $T_{switch}$ is the per-device forwarding delay (typically a few microseconds for store-and-forward at 100 Mbit/s, depending on frame length). Long chains increase latency and jitter, so vendors limit recommended line depth.

### Industrial Network Architecture

A common structure follows the **Purdue Model / ISA-95** layering.

| Level | Function | Typical Networks |
| --- | --- | --- |
| **Level 0** | Physical process (sensors, actuators) | IO-Link, AS-i, analog, fieldbus |
| **Level 1** | Basic control (PLCs, drives) | PROFINET, EtherNet/IP, EtherCAT, fieldbus |
| **Level 2** | Supervisory control (HMI, SCADA) | Industrial Ethernet, OPC UA |
| **Level 3** | Site operations (MES, historians) | Ethernet/IP-based enterprise-style networks |
| **Level 3.5** | Industrial DMZ | Firewalls, brokers, jump servers |
| **Level 4–5** | Enterprise and cloud | Corporate IT networks |

```mermaid
flowchart TD
    E[Enterprise IT - Levels 4/5] --> FW1[Firewall]
    FW1 --> DMZ[Industrial DMZ - Level 3.5]
    DMZ --> FW2[Firewall]
    FW2 --> OPS[Site Operations: MES, Historian - Level 3]
    OPS --> SUP[Supervisory: SCADA, HMI - Level 2]
    SUP --> SWC[Core / Distribution Switch]
    SWC --> C1[Cell 1 Switch - VLAN 10]
    SWC --> C2[Cell 2 Switch - VLAN 20]
    C1 --> PLC1[PLC 1]
    C1 --> IO1[Remote I/O]
    C2 --> PLC2[PLC 2]
    C2 --> DRV[Drives]
```

#### Cell/Area Zone Design

- Keep real-time traffic in **cell/area zones**, with each PLC and its I/O and drives inside a dedicated VLAN or physical switch domain.
- Connect cells to a distribution/core layer through routed or trunked uplinks with adequate bandwidth.
- Limit the number of devices per broadcast domain.
- Keep safety traffic prioritized and protected from interference.

### Cybersecurity Fundamentals

Industrial Ethernet exposes control systems to threats formerly limited by isolation. Guidance is provided by **IEC 62443** (industrial automation security) and NIST SP 800-82.

| Control | Practice |
| --- | --- |
| **Segmentation** | Zones and conduits; VLANs, firewalls, and DMZ between IT and OT |
| **Least privilege** | Role-based access to PLCs, HMIs, switches; separate engineering accounts |
| **Hardening** | Disable unused ports, services (Telnet, HTTP), and default credentials; enable port security where suitable |
| **Encrypted management** | SSH, HTTPS, SNMPv3 |
| **Patch and firmware management** | Controlled update process with testing |
| **Monitoring** | Passive network monitoring, logging, and anomaly detection; SIEM integration where available |
| **Protocol security** | Use CIP Security, PROFINET Security, OPC UA security modes where supported; legacy Modbus TCP lacks authentication or encryption |
| **Physical security** | Lock cabinets, disable unused switch ports, use port-based access control (IEEE 802.1X where supported) |
| **Backup and recovery** | Store PLC programs, switch configurations, and device parameters securely |

Firewall rules should allow only necessary protocol ports. Examples of commonly used ports (verify against vendor documentation): Modbus TCP 502; EtherNet/IP 44818 (explicit) and 2222 (implicit I/O); OPC UA 4840 (default discovery/endpoint, configurable); MQTT 1883 (plain) and 8883 (TLS); HTTPS 443.

### Example: Designing a Small Machine Network

**Requirements:** One PLC, 12 remote I/O blocks, 4 drives, 1 HMI, 1 vision camera, connection to plant network, PROFINET-based control.

**Design approach:**

1. **Topology:** Two rings are avoided for simplicity; a ring (MRP) of the PLC-side managed switch and I/O blocks provides single-fault tolerance for control devices.
2. **Segmentation:** Control VLAN for PLC, I/O, drives, and HMI; a separate VLAN or physical port for the vision camera (high bandwidth) to avoid interfering with control traffic.
3. **Uplink:** A firewall or router between the machine network and the plant network, permitting only required traffic (for example, OPC UA from SCADA to the PLC).
4. **Addressing:** Static IPs assigned by device name conventions; documented in a table.
5. **Timing:** PROFINET RT with 2 ms update time; watchdog factor 3 gives 6 ms, and MRP recovery would require a longer watchdog or a faster redundancy method if seamless behavior is needed.
6. **Verification:** Compute bandwidth, run vendor sizing tools, and test cable-break behavior.

**Example: Address plan table**

| Device | Name | IP Address | VLAN |
| --- | --- | --- | --- |
| PLC | plc-01 | 192.168.10.10 | 10 |
| Remote I/O 1–12 | rio-01 … rio-12 | 192.168.10.21–.32 | 10 |
| Drives 1–4 | drv-01 … drv-04 | 192.168.10.41–.44 | 10 |
| HMI | hmi-01 | 192.168.10.201 | 10 |
| Vision camera | cam-01 | 192.168.20.10 | 20 |
| Machine firewall (machine side) | fw-01 | 192.168.10.1 | 10 |

The plan above shows illustrative values only.

### Common Problems and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Intermittent device dropouts | Damaged cable or connector, EMI, loose M12, duplex mismatch | Inspect physical layer, replace patch cables, check port error counters |
| High latency or jitter | Congested links, unprioritized traffic, long daisy chains, misconfigured QoS | Analyze utilization, apply prioritization and segmentation, shorten line depth |
| Duplicate IP address | Static address conflict | Check ARP tables and switch MAC tables; locate the rogue device and correct addressing |
| Network storm/slowdown | Loop (unprotected redundant link), excessive broadcast, multicast flooding | Enable RSTP/MRP correctly, storm control, IGMP snooping, and review topology |
| Device works on the bench but not on site | VLAN/QoS mismatch, port security, firewall blocks | Compare configurations, capture traffic, check port settings |
| Controller cannot find devices (PROFINET) | Device name mismatch, VLAN blocking DCP (Layer 2 discovery), wrong subnet | Assign names via DCP, keep devices in the same Layer 2 domain |
| Multicast I/O lost after switch change | IGMP snooping/querier missing or misconfigured | Enable IGMP snooping and set a querier |
| Speed/duplex mismatch | Auto-negotiation disabled on one side | Use auto-negotiation on both sides or set identical fixed settings (per vendor guidance) |
| Ring recovery breaks control | Watchdog shorter than the ring recovery time | Increase watchdog time or use faster/seamless redundancy |
| Unexpected disconnects after adding IT devices | Unmanaged switches or shared uplinks | Segment IT and OT, replace unmanaged switches in control networks |

**Physical layer checklist:**

- Verify link LEDs (link and activity) and negotiated speed and duplex.
- Read switch port statistics (CRC errors, alignment errors, dropped frames, collisions). CRC errors point to cable or EMI problems.
- Use a cable tester for wiremap, length, and attenuation.
- Check shield continuity and grounding.

Behavior varies by vendor, firmware, and installation; consult manufacturer documentation.

### Best Practices Summary

- Use **managed industrial switches** in control networks; avoid unmanaged office switches for real-time traffic.
- Keep **real-time traffic segmented** from IT, vision, and engineering traffic.
- Design **redundancy** appropriate to the availability requirement, and validate recovery times against watchdog settings.
- Follow the **cabling and shielding guidelines** for the protocol and environment.
- Document **IP plan, device names, VLANs, and topology**.
- Reserve **spare capacity** (ports, addresses, bandwidth), commonly 20–30 percent.
- Apply **security by design** with zones and conduits, hardening, and monitoring.
- Choose **certified** components (PROFINET, ODVA/EtherNet/IP conformance, ETG) for interoperability.
- **Test** the design under fault conditions (cable break, power loss, controller failover) before commissioning.
- Keep **firmware and configuration backups** for switches and devices.

### Conclusion

Industrial Ethernet combines the openness and bandwidth of IEEE 802.3 and TCP/IP with the hardening, determinism mechanisms, redundancy, and application protocols needed for PLC-based control. Reliable systems result from understanding the layers involved: physical media and cabling, switched full-duplex operation, VLAN segmentation and QoS, multicast control, redundancy protocols, time synchronization and TSN, and cybersecurity zones. Performance and availability should always be verified with calculations, vendor tools, and fault testing, because timing and recovery figures vary by hardware, configuration, and network load.

**Related Topics**

- Managed switch configuration (VLAN, QoS, IGMP snooping, port security)
- Redundancy protocols in depth (MRP, DLR, RSTP, HSR, PRP)
- Time-Sensitive Networking (TSN) and IEEE 1588/802.1AS time synchronization
- PROFINET, EtherNet/IP, EtherCAT, and Modbus TCP protocol details
- Industrial cybersecurity (IEC 62443, zones and conduits, industrial DMZ)
- Ethernet-APL and Single Pair Ethernet
- Industrial wireless (Wi-Fi, private 5G) design
- Network monitoring and packet analysis with Wireshark
- IP addressing, subnetting, and routing for automation networks
- OPC UA and MQTT for IT-OT integration
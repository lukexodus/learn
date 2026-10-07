## Hubs, Switches, and Bridging


### Overview

Hubs, bridges, and switches are the Layer 1 and Layer 2 devices that interconnect Ethernet segments in industrial networks. A **hub** (multiport repeater) regenerates signals at the physical layer and forwards every bit to all other ports, creating a single shared collision domain. A **bridge** connects two or more LAN segments at the data-link layer, filtering and forwarding frames by destination MAC address. A **switch** is a multiport bridge implemented in hardware, forwarding frames between full-duplex ports at wire speed. Modern industrial networks are built almost exclusively from managed switches, and understanding their forwarding logic, redundancy mechanisms, VLAN and QoS features, and real-time behavior is fundamental to deterministic plant-floor communication.

A brief refresher on two foundational terms: a **collision domain** is the set of devices whose transmissions can collide on a shared medium, and a **broadcast domain** is the set of devices that receive a frame addressed to the broadcast MAC address `FF:FF:FF:FF:FF:FF`.

**Key Points**

- Hubs operate at Layer 1, extend one collision domain, and are obsolete for industrial use because of shared bandwidth, non-determinism, and security exposure.
- Bridges and switches operate at Layer 2, separate collision domains per port, and learn MAC addresses dynamically.
- Switches forward using store-and-forward, cut-through, or fragment-free modes, trading latency against error filtering.
- VLANs (IEEE 802.1Q) split a physical switch into multiple broadcast domains; priority tagging (802.1p) supports traffic differentiation.
- Loop prevention and redundancy rely on STP/RSTP/MSTP (IEEE 802.1D/w/s), or industrial ring protocols such as MRP, plus seamless redundancy HSR and PRP (IEC 62439).
- Quoted latencies, table sizes, and recovery times are typical or specification-level values; verify against device datasheets and current standards.

### Hubs (Repeaters)

- A hub receives a signal on one port, regenerates it, and retransmits it on all other ports. It has no awareness of MAC addresses or frames.
- All attached devices share one collision domain and the aggregate bandwidth (for example, 100 Mbit/s divided among all ports).
- Half-duplex operation with **CSMA/CD** (Carrier Sense Multiple Access with Collision Detection) is required:
  1. A station senses the medium; if idle, it transmits.
  2. If a collision is detected, it sends a jam signal and stops.
  3. It waits a random delay from the **binary exponential backoff** algorithm and retries.

$$T_{\text{backoff}} = K \cdot T_{\text{slot}}, \qquad K \in \{0, 1, \ldots, 2^{\min(n,10)} - 1\}$$

where $n$ is the collision count for the frame and $T_{\text{slot}}$ is 512 bit times (51.2 µs at 10 Mbit/s, 5.12 µs at 100 Mbit/s). After 16 attempts the frame is discarded.

- **Collision domain diameter limits**: 100BASE-TX repeater rules allow at most one Class II (two for Class I rules, vendor-specific) repeater hops within a collision domain, which bounds the network diameter [Inference: confirm repeater class rules in IEEE 802.3 clause 29].
- **Why hubs are avoided in industry**: non-deterministic delay from collisions, bandwidth shared among all nodes, every frame visible to every port (eavesdropping), and a single faulty node that can disrupt the whole segment.
- A legitimate niche remains for passive network monitoring, where a hub-like tap mirrors all traffic, although dedicated network TAPs and switch port mirroring are preferred.

### Bridges

- A **transparent bridge** (IEEE 802.1D) connects LAN segments and builds a forwarding table without configuration.
- Each port is a separate collision domain; the bridge filters frames whose destination is on the same segment as the source.
- Early bridges were software-based with few ports; switches replaced them by implementing the same algorithm in ASIC hardware.
- **Bridge types**: transparent bridges (Ethernet), source-routing bridges (Token Ring, historical), and translational bridges (between dissimilar MAC types, for example Ethernet to Wi-Fi 802.11 via an access point acting as a bridge).
- **Wireless bridging**: industrial access points in bridge or client mode connect remote machines or AGVs (automated guided vehicles) to the wired LAN; Layer 2 bridging over wireless requires care with broadcast traffic and roaming behavior [Inference: behavior varies by vendor].

### Switch Operation

#### Forwarding Logic

A switch performs four core functions on each received frame:

1. **Learning**: record the source MAC address and ingress port (and VLAN) in the MAC address table (also called the CAM table, Content Addressable Memory).
2. **Forwarding**: if the destination MAC is in the table, send the frame only out that port.
3. **Flooding**: if the destination is unknown unicast, broadcast, or (without snooping) multicast, send the frame out all ports in the VLAN except the ingress port.
4. **Filtering**: drop the frame if the destination port equals the ingress port.

```mermaid
flowchart TD
    A["Frame received on port P in VLAN V"] --> B{"FCS valid (store-and-forward) and size OK?"}
    B -- "No" --> X["Discard and count error"]
    B -- "Yes" --> C["Learn: table[V, src MAC] = P, reset aging timer"]
    C --> D{"Destination is broadcast or multicast?"}
    D -- "Yes" --> E["Flood in VLAN V (or forward per IGMP snooping groups)"]
    D -- "No" --> F{"Destination MAC in table for VLAN V?"}
    F -- "No" --> G["Flood unknown unicast in VLAN V"]
    F -- "Yes" --> H{"Egress port equals P?"}
    H -- "Yes" --> I["Filter (drop)"]
    H -- "No" --> J["Queue on egress port by priority and transmit"]
```

#### MAC Address Table

- Entries map (VLAN, MAC) to a port and have an **aging time** (commonly about 300 s by default [Inference: vendor-dependent]); entries expire if no frames from that source are seen.
- Table capacity ranges from a few thousand entries in compact industrial switches to tens of thousands or more in larger managed switches [Inference: device-dependent]. If the table fills, new addresses cannot be learned and traffic to them is flooded, which degrades performance and exposes traffic.
- **Static entries** can be configured for critical devices to avoid flooding and to support security policies such as MAC binding.
- **MAC move events** occur when a MAC address appears on a different port, for example after device replacement or cabling change; frequent moves ("MAC flapping") indicate loops or duplicate addresses.

#### Forwarding Modes

| Mode | Behavior | Latency | Error handling |
| --- | --- | --- | --- |
| Store-and-forward | Receives the entire frame, verifies the FCS, then forwards | One frame time plus processing | Corrupted frames are discarded |
| Cut-through | Begins forwarding after reading the destination address (first 6 bytes) | Very low, nearly independent of frame size | Corrupted frames may be propagated |
| Fragment-free | Forwards after the first 64 bytes (filters runts and collision fragments) | Low, fixed | Filters collision fragments only |

$$T_{\text{store-and-forward}} \approx \frac{8 \cdot L_{\text{frame}}}{R} + T_{\text{proc}}, \qquad T_{\text{cut-through}} \approx \frac{8 \cdot 14}{R} + T_{\text{proc}}$$

where $L_{\text{frame}}$ is the frame length in bytes, $R$ is the link rate, and the cut-through figure assumes forwarding decisions after the 14-byte Ethernet header (destination address is available after 6 bytes, but many implementations wait for more header data for VLAN or lookup operations) [Inference: implementation-specific].

**Example: per-hop delay at 100 Mbit/s**

```plaintext
Maximum frame (1518 bytes + 8 preamble = 1526 bytes):
  Store-and-forward serialization = 1526 * 8 / 100e6 = 122.1 us
Minimum frame (64 bytes + 8 preamble = 72 bytes):
  Store-and-forward serialization = 72 * 8 / 100e6   = 5.76 us
Cut-through (14-byte header + 8 preamble = 22 bytes):
  Header reception time           = 22 * 8 / 100e6   = 1.76 us
  (plus internal processing, typically a few microseconds in total)
```

In a line topology of $H$ switches, store-and-forward adds roughly $H$ frame times to end-to-end latency for the largest frames, which is a significant budget item for fast cyclic I/O over long daisy chains.

#### Switch Architectures and Performance

- **Non-blocking (wire-speed) switching**: the switching fabric capacity is at least the sum of all port rates in both directions.

$$C_{\text{fabric}} \geq \sum_{i=1}^{N} 2 \cdot R_i$$

- **Forwarding rate** is specified in packets per second; the theoretical maximum for minimum-size frames on one link is:

$$\text{fps}_{\max} = \frac{R}{8 \cdot 84} \quad \Rightarrow \quad 148{,}810\ \text{fps (100 Mbit/s)},\quad 1{,}488{,}095\ \text{fps (1 Gbit/s)}$$

- **Memory architectures**: shared buffer, per-port output queues, or crosspoint; buffer size determines burst absorption and the risk of drops under congestion.
- **Head-of-line blocking**: in input-queued designs, a frame waiting for a busy output blocks frames behind it; output-queued or virtual output queue designs mitigate this.
- **Oversubscription** occurs when the sum of access bandwidth exceeds uplink bandwidth:

$$\text{Oversubscription ratio} = \frac{\sum R_{\text{access}}}{R_{\text{uplink}}}$$

#### Hub versus Switch Comparison

| Aspect | Hub | Switch |
| --- | --- | --- |
| OSI layer | 1 | 2 (and 3 for Layer 3 switches) |
| Collision domains | One for all ports | One per port (none in full duplex) |
| Broadcast domains | One | One per VLAN |
| Bandwidth | Shared | Dedicated per port |
| Duplex | Half | Full (typically) |
| Learning of MACs | No | Yes |
| Determinism | Poor (collisions) | Good (queueing only, bounded with QoS) |
| Security | All ports see all traffic | Traffic confined to destination port (unless flooded) |
| Industrial suitability | Not recommended | Standard |

### Flow Control

- **IEEE 802.3x PAUSE frames**: a receiver that is congested sends a PAUSE frame (MAC control, EtherType 0x8808, destination `01:80:C2:00:00:01`) to the sender, which stops transmission for a requested time.
- **Priority-based flow control (IEEE 802.1Qbb, PFC)** pauses individual priority classes, mostly in data-center settings.
- Link-level PAUSE can cause head-of-line blocking across unrelated traffic and is often disabled on industrial real-time ports [Inference: verify per vendor guidance].
- **Half-duplex back-pressure** (forced collisions) is a legacy mechanism.

### VLANs and Trunking

**VLAN (IEEE 802.1Q)** partitions one physical switch infrastructure into several logical Layer 2 networks, each a separate broadcast domain.

- **Access ports** carry one untagged VLAN; end devices are unaware of tagging.
- **Trunk ports** carry multiple VLANs with 802.1Q tags (4 bytes: TPID 0x8100, PCP 3 bits, DEI 1 bit, VID 12 bits).
- **Native VLAN**: frames on a trunk without a tag belong to the native VLAN; keep it unused for security.
- **Inter-VLAN communication** requires a Layer 3 device (router or Layer 3 switch).
- **Typical industrial VLAN plan**:

| VLAN | Purpose | Example |
| --- | --- | --- |
| 10 | Control (PLC to I/O, PROFINET/EtherNet/IP) | Real-time cyclic traffic |
| 20 | Motion / drives | Synchronized axes |
| 30 | Safety | Safety protocol traffic (PROFIsafe, CIP Safety) |
| 40 | Vision / high bandwidth | Cameras |
| 50 | Engineering / diagnostics | Laptops, HMIs |
| 99 | Management | Switch management interfaces |

- **VLAN trunking hygiene**: prune allowed VLANs per trunk, disable dynamic trunk negotiation protocols on access ports, and avoid using VLAN 1 for user traffic.
- **Private VLANs** and **port isolation** restrict communication between ports within the same VLAN (for example, isolating identical machines from each other).
- **Q-in-Q (802.1ad)** stacks a second tag and is used by service providers; it is rare on plant floors.

**Example: IOS-style VLAN configuration (conceptual)**

```plaintext
vlan 10
 name CONTROL
vlan 50
 name ENGINEERING
!
interface GigabitEthernet1/0/1
 description PLC-01
 switchport mode access
 switchport access vlan 10
!
interface GigabitEthernet1/0/24
 description Uplink to distribution
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30,50,99
 switchport trunk native vlan 999
```

Command syntax differs between vendors; the example illustrates the concepts only.

### Quality of Service

- **Classification** maps frames to traffic classes using the 802.1p PCP bits, DSCP (Differentiated Services Code Point) in the IP header, or port-based rules.
- **Queues**: switches provide typically 4 to 8 egress queues per port.
- **Scheduling**: strict priority (highest class always first, risk of starving lower classes), weighted round robin (WRR), or weighted fair queuing variants.
- **Default PCP mapping (IEEE 802.1Q-2014 recommendation for 8 classes)**: priority 7 (network control), 6 (voice or, in industrial use, real-time cyclic), 5 (video), and so on down to 0 (best effort) [Inference: PROFINET RT commonly uses PCP 6 and EtherNet/IP commonly uses DSCP marking; exact defaults follow the profile].
- **Worst-case delay with strict priority**: a high-priority frame that arrives just after a low-priority frame began transmission must wait for that frame to finish (non-preemptive), which is the **blocking time**:

$$T_{\text{block}} = \frac{8 \cdot L_{\max}}{R}$$

At 100 Mbit/s with $L_{\max} = 1538$ bytes (including preamble and IFG), $T_{\text{block}} \approx 123\ \mu\text{s}$ per hop.

- **Worst-case end-to-end latency (simplified)** for highest-priority traffic over $H$ hops:

$$T_{\text{e2e}} \leq \sum_{k=1}^{H} \left( T_{\text{ser},k} + T_{\text{proc},k} + T_{\text{block},k} + T_{\text{prop},k} \right)$$

where $T_{\text{ser}}$ is the serialization time of the high-priority frame itself, and competing high-priority frames add queueing delay that this simplified form omits [Inference: a full analysis requires accounting for all concurrent high-priority flows].

### Loop Prevention and Redundancy

A physical loop in a bridged network causes **broadcast storms**, MAC table instability, and multiple frame copies, because Ethernet frames have no time-to-live field. Switches therefore need a loop-free logical topology, while still allowing redundant physical paths.

#### Spanning Tree Protocol Family

| Protocol | Standard | Typical convergence | Notes |
| --- | --- | --- | --- |
| STP | IEEE 802.1D (original) | 30 to 50 s | Too slow for real-time industrial use |
| RSTP | IEEE 802.1w (now in 802.1D-2004) | Often under 1 s, milliseconds to a few seconds depending on topology | Proposal/agreement handshake, edge ports |
| MSTP | IEEE 802.1s (now in 802.1Q) | Similar to RSTP per instance | Multiple spanning-tree instances mapped to VLAN groups |

- **Root bridge election**: the bridge with the lowest **Bridge ID** (priority plus MAC address) becomes the root. Bridge priority is configurable in steps of 4096; set the root deliberately rather than leaving it to MAC address comparison.
- **Port roles in RSTP**: root port, designated port, alternate port, backup port, and disabled. **Port states**: discarding, learning, forwarding.
- **BPDUs (Bridge Protocol Data Units)** are sent to `01:80:C2:00:00:00` and carry root ID, path cost, and timers.
- **Edge ports (PortFast)**: ports connected to end devices transition directly to forwarding; enable **BPDU guard** to shut a port down if a BPDU arrives, which prevents accidental or malicious bridges.
- **Path cost** depends on link speed (for example, in the 802.1D-2004 short method, 100 Mbit/s = 19, 1 Gbit/s = 4; the long method scales to higher speeds [Inference: verify the cost method on the device]).
- **Design considerations**: limit the network diameter (RSTP recovery time grows in large rings), use **root guard** to protect the root position, and ensure consistent protocol versions and settings across switches.

```mermaid
flowchart TD
    ROOT["Root bridge (priority 4096)"] --> SW1["Switch 1"]
    ROOT --> SW2["Switch 2"]
    SW1 --> SW3["Switch 3"]
    SW2 --> SW3
    SW3 -. "Alternate port: discarding (loop blocked)" .-> SW2
    SW3 --> PLC["PLC (edge port with BPDU guard)"]
```

#### Industrial Ring Redundancy

| Protocol | Standard / origin | Topology | Typical recovery time |
| --- | --- | --- | --- |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | Single ring | Configurable profiles, commonly 200 ms, 30 ms, 10 ms, or 500 ms classes [Inference: verify against the PROFINET profile] |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Ring with duplicated frames in both directions | Zero (seamless) |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent parallel LANs | Zero (seamless) |
| DLR (Device Level Ring) | ODVA (EtherNet/IP) | Single ring | Typically a few milliseconds up to tens of ms |
| Vendor rings (for example, proprietary fast-ring protocols) | Vendor-specific | Ring | Often under 50 ms [Unverified: vendor claims should be validated] |
| Link aggregation / LACP | IEEE 802.1AX | Parallel links | Sub-second failover of member links |

**MRP operation (conceptual)**

1. One switch is configured as the **Media Redundancy Manager (MRM)**; all others are **Media Redundancy Clients (MRC)**.
2. The MRM blocks one of its two ring ports for data frames in the healthy state, so the ring is logically a line.
3. The MRM sends test frames around the ring in both directions. If they stop arriving, the MRM concludes a link failure, unblocks the secondary port, and clients flush their MAC tables (topology change frames).
4. After repair, the MRM re-blocks a port and the ring returns to normal, with a brief reconfiguration.

**HSR and PRP**

- **HSR**: each frame is duplicated and sent in both directions around a ring; the receiver accepts the first copy and discards the duplicate using a sequence number in an HSR tag. Devices need HSR-capable interfaces ("DANH": doubly attached node with HSR) or a RedBox for legacy devices.
- **PRP**: each device connects to two independent LANs (A and B) and sends each frame on both, with a **Redundancy Control Trailer (RCT)** appended; the receiver discards the duplicate. No switch support is needed beyond tolerating the trailer.
- These provide zero-recovery-time redundancy suited to substation automation and demanding motion applications, at the cost of doubled bandwidth use and dedicated hardware or devices.

**Link aggregation (IEEE 802.1AX, LACP)**: bundles several physical links into one logical link for bandwidth and failover. Frames are distributed per flow by hashing (source/destination MAC, IP, or ports), so a single flow does not exceed one member link's rate.

### Multicast Handling in Switches

- Without control, **multicast frames are flooded** like broadcasts, which can overload low-speed device ports, especially with EtherNet/IP implicit I/O or PROFINET multicast traffic.
- **IGMP snooping**: the switch listens to IGMP join/leave messages (IPv4) and forwards multicast only to ports with interested receivers. An **IGMP querier** (a router or a switch acting as querier) is required to keep group membership fresh.
- **MLD snooping** provides the same function for IPv6.
- **Static multicast MAC entries** or multicast filtering are used for Layer 2 multicast without IP, such as PROFINET real-time multicast groups or PTP [Inference: requirements depend on the protocol profile].
- **Storm control** limits the rate of broadcast, multicast, or unknown unicast traffic per port to protect against storms.

### Managed Versus Unmanaged Switches

| Feature | Unmanaged | Managed |
| --- | --- | --- |
| Configuration | None (plug and play) | CLI, web, SNMP, NETCONF/REST |
| VLAN, QoS, IGMP snooping | Typically no | Yes |
| Redundancy protocols | No | RSTP, MRP, and others |
| Diagnostics | LEDs only | Port counters, SNMP, LLDP, port mirroring, alarms |
| Security features | Minimal | Port security, 802.1X, ACLs, management authentication |
| Industrial protocol integration | No | PROFINET, EtherNet/IP, and Modbus diagnostics via device profiles |
| Typical use | Small, simple, non-critical networks | Plant networks, real-time and redundant designs |

**Industrial-grade switch considerations**

- Wide operating temperature (for example −40 °C to +75 °C), fanless design, DIN-rail mounting, and redundant 24 V DC power inputs with relay alarm contacts.
- EMC, vibration, and shock ratings, and certifications such as IEC 61850-3 (substations), EN 50155 (rail), or hazardous-area approvals where required [Inference: availability is product-specific].
- **PoE/PoE+ ports** for powered devices; check the total power budget.
- **Protocol conformance**: PROFINET conformance classes (A, B, C), EtherNet/IP with DLR support, and vendor tool integration (GSDML, EDS, or add-on profiles).

### Layer 2 Discovery and Monitoring Protocols

- **LLDP (IEEE 802.1AB)**: switches and devices advertise identity and port information to directly connected neighbors using EtherType 0x88CC and multicast `01:80:C2:00:00:0E`. PROFINET uses LLDP for topology detection, allowing automatic device replacement without name assignment.
- **SNMP**: network management, counters (IF-MIB), bridge tables (BRIDGE-MIB), and traps; SNMPv3 adds authentication and encryption, whereas v1/v2c use clear-text community strings.
- **Port mirroring (SPAN)**: copies traffic from one or more ports to a monitor port for analysis with tools such as Wireshark; heavy mirroring can drop copies when oversubscribed.
- **RMON, sFlow, NetFlow/IPFIX**: statistical and flow-based monitoring where supported.
- **Syslog and alarm contacts** provide event notification.

**Example: SNMP query for interface error counters**

```plaintext
$ snmpwalk -v3 -l authPriv -u monitor -a SHA -A <authpass> -x AES -X <privpass> 192.168.1.10 IF-MIB::ifInErrors
IF-MIB::ifInErrors.1 = Counter32: 0
IF-MIB::ifInErrors.2 = Counter32: 37
IF-MIB::ifInErrors.3 = Counter32: 0
```

A rising `ifInErrors` counter on one port points to a cable, connector, EMC, or duplex problem on that link. Replace the placeholders with real credentials; do not use clear-text community strings on production networks.

### Time-Sensitive Networking Overview

Standard switches provide priority queuing but cannot guarantee bounded latency under all traffic conditions. **Time-Sensitive Networking (TSN, IEEE 802.1)** adds mechanisms to standard Ethernet switches:

| Standard | Function |
| --- | --- |
| IEEE 802.1AS | Time synchronization (generalized PTP profile) |
| IEEE 802.1Qbv | Time-aware shaper: scheduled transmission windows per queue ("gates") |
| IEEE 802.1Qbu / 802.3br | Frame preemption: express frames interrupt preemptable frames |
| IEEE 802.1Qav | Credit-based shaper for audio/video-style streams |
| IEEE 802.1CB | Frame replication and elimination for reliability |
| IEEE 802.1Qci | Per-stream filtering and policing |
| IEEE 802.1Qcc | Stream reservation and configuration model |

- TSN reduces the blocking time with preemption (a low-priority frame is fragmented so that the express frame waits only for a short fragment) and with scheduled gates that keep the wire clear for time-critical traffic.
- Support in industrial controllers, devices, and configuration tools is still developing [Unverified: confirm the status per vendor and profile, for example IEC/IEEE 60802].

### Security Considerations for Switched Networks

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| MAC flooding (CAM overflow) | Attacker fills the MAC table with fake sources, forcing flooding | Port security (limit MACs per port), storm control |
| MAC spoofing | Forged source address | 802.1X authentication, static MAC binding, monitoring of MAC moves |
| ARP spoofing | Forged ARP replies redirect traffic | Dynamic ARP inspection, static ARP for critical nodes, segmentation |
| VLAN hopping | Double tagging or trunk negotiation abuse | Disable dynamic trunking, unused native VLAN, prune VLANs |
| Rogue switch or STP manipulation | Attacker sends BPDUs to become root | BPDU guard, root guard, edge port configuration |
| DHCP spoofing | Rogue DHCP server | DHCP snooping with trusted ports |
| Management plane attack | Default credentials, Telnet, SNMP v1/v2c | Disable unused services, SSH/HTTPS, SNMPv3, management VLAN, ACLs |
| Unused ports | Physical access to open ports | Disable unused ports, assign them to a quarantine VLAN |

- **IEEE 802.1X**: port-based network access control using EAP with a RADIUS server; industrial field devices often do not support a supplicant, so MAC authentication bypass or static assignments are used for those ports [Inference: depends on device capabilities].
- **IEC 62443** zones and conduits define the security architecture; VLANs and ACLs at Layer 3 switches or firewalls enforce conduit policies. VLAN separation alone is not a security boundary against a determined attacker.
- Keep switch firmware updated with signed images, and back up configurations.

### Example

**Example: Designing a redundant ring of industrial switches for a production line**

Requirements:

```plaintext
- 6 industrial managed switches in a ring in one production hall (100 Mbit/s and 1 Gbit/s ports)
- 48 I/O and drive devices at 100 Mbit/s, PROFINET RT with 4 ms cycle time
- PLC and engineering station connected to switch 1
- Uplink from switch 1 to the plant backbone (1 Gbit/s)
- Recovery from a single link failure within the PROFINET watchdog tolerance
```

Proposed design:

```plaintext
Topology      : single ring, switches SW1..SW6, ring links 1 Gbit/s
Redundancy    : MRP with SW1 as Media Redundancy Manager, recovery profile 200 ms
                (PROFINET watchdog configured for 3 missed cycles x 4 ms = 12 ms is too short,
                 so either increase the watchdog factor, choose a faster profile, or use
                 HSR or a vendor fast ring to avoid connection loss)
VLANs         : VLAN 10 control (PCP 6), VLAN 50 engineering, VLAN 99 management
Multicast     : IGMP snooping with querier on SW1 (for EtherNet/IP devices, if present)
Security      : unused ports disabled, BPDU guard on edge ports (if RSTP is used elsewhere),
                SNMPv3 and SSH only on the management VLAN
```

Worst-case store-and-forward delay check for a line-like path of 6 switches at 100 Mbit/s for a 100-byte PROFINET RT frame:

$$T_{\text{ser}} = \frac{(100 + 38) \cdot 8}{10^8} = 11.0\ \mu\text{s per hop}$$



$$T_{\text{path}} \approx 6 \cdot (11.0 + 5\ (\text{processing}) + 123\ (\text{blocking})) \approx 834\ \mu\text{s}$$

The estimate uses an assumed 5 µs processing time and a full-size low-priority frame blocking at every hop, so it is a conservative worst case that remains well below the 4 ms cycle time.

**Output**

```plaintext
Verification summary (illustrative)
  Worst-case forwarding latency    : about 0.83 ms   -> within 4 ms cycle         PASS
  MRP 200 ms recovery vs watchdog  : 200 ms > 12 ms  -> connection loss on failure FAIL (redesign)
  Options                          : watchdog factor >= 60 cycles (240 ms) if process tolerates,
                                     MRP 30 ms / 10 ms profile if supported, or HSR/PRP
  Oversubscription at SW1 uplink   : ring traffic aggregated onto 1 Gbit/s uplink    verify load
```

The figures are illustrative; real recovery times and supported profiles come from device documentation and the PROFINET configuration.

### Commissioning and Diagnostics Workflow

1. **Plan**: define topology, VLANs, IP scheme, redundancy protocol, QoS mapping, and management access.
2. **Stage configuration**: load a tested configuration template, set hostnames, management IP, credentials, and time source (NTP or PTP).
3. **Install and cable**: verify link speed and duplex, and label cables and ports.
4. **Validate Layer 2**: confirm VLAN membership, trunk allowed lists, STP/MRP role assignment, and root or manager placement.
5. **Test redundancy**: pull a ring link under load and measure the interruption (for example, with a continuous ping or a protocol analyzer); repeat for each link and for switch power loss.
6. **Verify QoS**: generate background traffic and confirm that real-time traffic keeps its priority and latency.
7. **Check multicast**: confirm IGMP snooping tables and that multicast stays off unrelated ports.
8. **Baseline**: record port counters, MAC tables, and topology (LLDP) for future comparison.
9. **Document and back up**: store configurations and as-built diagrams.

**Common diagnostic indicators**

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Sudden network-wide slowdown, high CPU on switches | Broadcast storm from a loop | Identify the loop through port utilization and MAC flapping logs; enable STP or storm control |
| MAC address flapping between ports | Loop, duplicate MAC, redundant path issue | Trace the MAC, fix topology, or remove duplicates |
| Devices unreachable after switch replacement | VLAN, port security, or STP changes | Compare configuration and MAC binding |
| Intermittent CRC errors on one port | Cable, connector, or EMC fault | Replace or re-terminate; check shielding |
| Real-time jitter under load | Missing QoS, large frames blocking | Enable priority queuing, limit bulk traffic, consider TSN |
| Multicast flooding on device ports | IGMP snooping disabled or no querier | Enable snooping and configure a querier |
| Ring does not recover within tolerance | Wrong redundancy profile or watchdog setting | Align MRP profile and application timeouts |

### Design Guidelines

- Use **managed switches** for any network carrying control traffic; reserve unmanaged switches for non-critical, isolated segments.
- Choose the **redundancy mechanism to match the application's tolerance** for interruption, and verify by testing, not only by datasheet.
- Set the **root bridge or ring manager explicitly**, and keep consistent protocol versions and timers across switches.
- Use **VLANs** for segmentation, but enforce security boundaries with firewalls or ACLs at Layer 3.
- Apply **QoS consistently** end to end, and restrict bulk traffic on control VLANs.
- Enable **IGMP snooping with a querier** wherever multicast is used, and apply storm control on access ports.
- Limit **line-topology depth** and ring size to meet the latency budget, and prefer star or ring-of-stars designs for larger installations.
- Disable **unused ports and unneeded services**, and use SSH, HTTPS, and SNMPv3.
- Plan **spare switch configurations** and a replacement procedure (configuration backup, automatic configuration restore features where available).
- Reserve **port and bandwidth headroom** (for example, 20%) for expansion.
- Monitor **port counters and topology** continuously, and alarm on link flaps, error growth, and topology changes.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using hubs or unmanaged daisy chains for control traffic | Collisions or unpredictable latency | Replace with managed full-duplex switches |
| Leaving STP root to default election | Suboptimal or unstable topology after switch changes | Set bridge priorities deliberately |
| Mixing redundancy protocols on the same ring | Loops or blocked paths | Use one protocol per ring, and isolate domains |
| Redundancy recovery longer than application watchdog | Connection loss and machine stops on failover | Match profiles and timeouts, or use seamless redundancy |
| No BPDU guard on edge ports | Rogue bridges alter topology | Enable BPDU guard and root guard |
| Flat network with one large broadcast domain | Broadcast overload and security exposure | Segment with VLANs and limit domain size |
| Ignoring multicast behavior | Flooded device ports, packet loss | IGMP snooping with querier |
| Default credentials and open management | Unauthorized reconfiguration | Harden management access |
| Overlooking MAC table limits in large networks | Flooding of unknown unicast traffic | Size tables, segment, or use larger switches |

### Limitations and Caveats

- Convergence times, table sizes, queue counts, and default timers vary by vendor, firmware version, and topology; confirm by testing and datasheets.
- Redundancy recovery and latency figures in this document are typical or illustrative and exclude application-layer behavior, queuing under load, and device processing variations.
- TSN, HSR/PRP, and some redundancy and security features depend on specific silicon and profile support; verify end-to-end availability before relying on them.
- VLANs, port security, and similar Layer 2 controls mitigate but do not eliminate attack vectors; they complement IEC 62443 measures and do not replace them.
- Behavior of cut-through switching, error propagation, and flow control differs across implementations.

**Key Points (Summary)**

- Hubs repeat signals in one shared collision domain and are obsolete in industry; switches learn MAC addresses, forward per port, and give each port its own collision domain.
- Forwarding modes (store-and-forward, cut-through, fragment-free) trade latency for error filtering, and per-hop delay accumulates in line topologies.
- VLANs, QoS, IGMP snooping, and storm control shape broadcast domains and traffic behavior.
- Loop prevention uses RSTP/MSTP, while industrial rings use MRP, DLR, and vendor rings; HSR and PRP provide zero-recovery-time redundancy.
- Redundancy recovery time must be matched to application watchdog settings and validated through failure tests.
- Managed, industrial-grade switches with hardened management, port security, and monitoring are the baseline for reliable and secure plant networks.

**Conclusion**

Switched Ethernet replaced hubs and shared media because dedicated full-duplex ports, MAC learning, and VLAN, QoS, and redundancy features provide predictable, segmentable, and resilient connectivity. Successful industrial designs combine careful topology choices, deliberate root or manager placement, consistent QoS and multicast configuration, redundancy mechanisms matched to application tolerances, and hardened management, verified through commissioning tests and continuous monitoring.

**Related Topics**

- Spanning Tree Protocol (RSTP/MSTP) design and tuning
- Media Redundancy Protocol (MRP), DLR, HSR, and PRP
- IEEE 802.1Q VLANs and inter-VLAN routing with Layer 3 switches
- IGMP snooping, multicast filtering, and PTP/TSN time distribution
- Time-Sensitive Networking (802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB)
- Layer 2 security: port security, 802.1X, DHCP snooping, dynamic ARP inspection
- Network monitoring with SNMP, LLDP, and port mirroring
- Industrial network topology design (line, star, ring, ring-of-rings)
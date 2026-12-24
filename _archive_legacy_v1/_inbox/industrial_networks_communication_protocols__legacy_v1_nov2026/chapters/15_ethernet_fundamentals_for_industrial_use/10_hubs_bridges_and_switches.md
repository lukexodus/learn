## Hubs, Bridges, and Switches


### Overview

Hubs, bridges, and switches are the three classic Ethernet connectivity devices. They differ in how they treat frames and how they divide a network into collision domains and broadcast domains.

- **Hub (multiport repeater):** a Layer 1 device that regenerates and retransmits every received signal out of all other ports. All attached stations share one collision domain and one pool of bandwidth.
- **Bridge:** a Layer 2 device that connects two or more LAN segments and forwards frames selectively, based on destination MAC address, using a learned forwarding table. Each port is its own collision domain.
- **Switch:** a multiport bridge implemented in dedicated hardware (ASIC/FPGA), with full-duplex operation, a high forwarding rate, and rich management features.

Industrial plants depend on this distinction because it affects determinism, fault containment, diagnostics, and redundancy. Hubs are obsolete in new designs, but legacy installations still contain them, and some industrial protocols deliberately build on hub-like pass-through behavior. Managed industrial switches are the standard building block of cell-level and plant-level networks.

**Key Points**

- Hubs share bandwidth and use half-duplex CSMA/CD (Carrier Sense Multiple Access with Collision Detection). Bridges and switches isolate collision domains.
- Switches learn MAC addresses by observing source addresses and forward frames only toward the port where the destination was learned.
- Switches do not separate broadcast domains. VLANs (IEEE 802.1Q) or Layer 3 devices do.
- Store-and-forward switching adds per-hop latency and queueing jitter that must be budgeted in real-time designs.
- Loops in a bridged network must be prevented or managed with Spanning Tree variants or ring redundancy protocols.

### Position in the Protocol Stack

| Device | OSI Layer | Forwarding Basis | Frame Awareness |
| --- | --- | --- | --- |
| Repeater / Hub | 1 (Physical) | Signal regeneration, no addressing | None (bits/symbols only) |
| Bridge | 2 (Data Link) | Destination MAC address and VLAN | Full (reads headers, validates FCS) |
| Switch | 2 (Data Link) | Destination MAC address and VLAN (optionally priority, ACL) | Full |
| Layer 3 switch / Router | 3 (Network) | Destination IP address | Full, plus IP headers |

### Collision Domains and Broadcast Domains

A **collision domain** is a set of stations whose simultaneous transmissions interfere with each other. A **broadcast domain** is the set of stations that receive a frame sent to the broadcast address (`ff:ff:ff:ff:ff:ff`).

| Device | Collision Domains | Broadcast Domains |
| --- | --- | --- |
| Hub with $N$ ports | 1 (shared by all ports) | 1 |
| Switch/bridge with $N$ ports | $N$ (one per port; none in full duplex) | 1 by default, or one per VLAN |
| Router / L3 interface | One per interface | One per interface |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="hs_t hs_d">
<title id="hs_t">Hub vs Switch Collision Domains (svg_diagram)</title>
<desc id="hs_d">Left: a hub with four stations forming one shared collision domain. Right: a switch with four stations where every link is its own collision domain.</desc>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hub vs Switch Collision Domains (svg_diagram)</text>
<line x1="380" y1="34" x2="380" y2="330" stroke="#cccccc" stroke-dasharray="4 4" />
<ellipse cx="185" cy="165" rx="170" ry="125" fill="none" stroke="#b22222" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="185" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b22222">Collision domain 1 (all ports)</text>
<line x1="65" y1="85" x2="185" y2="160" stroke="#555555" stroke-width="2" />
<line x1="305" y1="85" x2="185" y2="160" stroke="#555555" stroke-width="2" />
<line x1="65" y1="265" x2="185" y2="160" stroke="#555555" stroke-width="2" />
<line x1="305" y1="265" x2="185" y2="160" stroke="#555555" stroke-width="2" />
<rect x="140" y="140" width="90" height="40" fill="#f6d7a7" stroke="#555555" />
<text x="185" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Hub</text>
<rect x="30" y="70" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="65" y="89" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC</text>
<rect x="270" y="70" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="305" y="89" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI</text>
<rect x="30" y="250" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="65" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I/O</text>
<rect x="270" y="250" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="305" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Drive</text>
<text x="185" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Hub: 1 collision domain, shared bandwidth,</text>
<text x="185" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">half duplex, every frame repeated to all ports</text>
<line x1="445" y1="85" x2="570" y2="160" stroke="#1f5fbf" stroke-width="2.5" />
<line x1="685" y1="85" x2="570" y2="160" stroke="#2e8b57" stroke-width="2.5" />
<line x1="445" y1="265" x2="570" y2="160" stroke="#b8860b" stroke-width="2.5" />
<line x1="685" y1="265" x2="570" y2="160" stroke="#8a2be2" stroke-width="2.5" />
<text x="490" y="108" font-family="Arial, sans-serif" font-size="11" fill="#1f5fbf">CD 1</text>
<text x="640" y="108" font-family="Arial, sans-serif" font-size="11" fill="#2e8b57">CD 2</text>
<text x="490" y="226" font-family="Arial, sans-serif" font-size="11" fill="#b8860b">CD 3</text>
<text x="640" y="226" font-family="Arial, sans-serif" font-size="11" fill="#8a2be2">CD 4</text>
<rect x="520" y="140" width="100" height="40" fill="#bcd4f6" stroke="#555555" />
<text x="570" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Switch</text>
<rect x="410" y="70" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="445" y="89" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC</text>
<rect x="650" y="70" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="685" y="89" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI</text>
<rect x="410" y="250" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="445" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">I/O</text>
<rect x="650" y="250" width="70" height="30" fill="#cfe8cf" stroke="#555555" />
<text x="685" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Drive</text>
<text x="570" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Switch: 4 collision domains (CD), dedicated bandwidth,</text>
<text x="570" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">full duplex, 1 broadcast domain unless VLANs are used</text>
</svg>

### Hubs (Repeaters)

#### Operation

A hub receives a signal on one port, restores its amplitude and timing, and retransmits it on every other port. It does not read MAC addresses and does not buffer frames. Because all stations share the medium, they must use CSMA/CD:

1. **Carrier sense:** a station listens and transmits only if the medium is idle.
2. **Transmit and monitor:** while sending, it monitors for a collision.
3. **Collision handling:** on a collision, the station sends a jam signal, aborts, and waits a random delay chosen by truncated binary exponential backoff, with the wait drawn from $0 \ldots 2^k - 1$ slot times (the exponent is capped at 10, and the frame is dropped after 16 attempts).

Hubs are half duplex only. Multi-speed "dual-speed hubs" are really two repeaters connected by an internal bridge.

#### Collision Domain Constraints

For a collision to be detected, the sender must still be transmitting when the collision reaches it. The round-trip propagation and repeater delay must therefore stay below the slot time:

$$t_{RTT} < t_{slot} = 512\ \text{bit times (10/100 Mb/s)}$$

| Speed | Bit Time | Slot Time | Approximate Collision Domain Limits |
| --- | --- | --- | --- |
| 10 Mb/s | 100 ns | 51.2 µs | Up to 4 repeaters between any two stations (5 segments); roughly 2500 m total diameter across media types |
| 100 Mb/s | 10 ns | 5.12 µs | Class I repeater: 1 per domain; Class II repeater: up to 2 per domain; UTP diameter about 200 m |
| 1 Gb/s (half duplex) | 1 ns | 4.096 µs (4096 bit times, with carrier extension) | Defined by the standard but not deployed in practice |

Fast Ethernet repeaters are Class I or Class II. A Class I repeater translates between different signaling types (for example TX and T4) and has higher latency. A Class II repeater is faster but supports only one signaling type. [Unverified] Exact diameter limits depend on media mix and should be taken from the IEEE 802.3 repeater clauses and the vendor datasheet.

#### Performance Model

Bandwidth is shared. For $N$ active stations on a hub of rate $R$, average throughput per station is at most about $R/N$ before collision overhead.

A classical analytical approximation of CSMA/CD efficiency (maximum utilization under heavy load) is:

$$\eta \approx \frac{1}{1 + 6.44\,a}, \qquad a = \frac{t_{prop}}{t_{frame}}$$

where $t_{prop}$ is end-to-end propagation delay and $t_{frame}$ is the frame transmission time. Actual results depend on station count and traffic pattern.

**Example**

For a 10 Mb/s hub network with a maximum-diameter domain ($t_{prop} \approx 12.5$ µs [Inference: using about $2\times10^8$ m/s over 2500 m and ignoring repeater delay]) and minimum-size 64-byte frames ($t_{frame} = 51.2$ µs):

- $a = 12.5 / 51.2 \approx 0.244$
- $\eta \approx 1/(1 + 6.44 \times 0.244) \approx 0.39$

So small-frame traffic can use only about 39% of the raw rate in the worst-case geometry. This is typical of industrial polled traffic, which uses many small frames.

#### Industrial Relevance

- **Non-deterministic access:** collisions and backoff give unbounded access delay, so hubs are unsuitable for cyclic real-time I/O.
- **No isolation:** a faulty NIC (a "babbling idiot") or a broadcast storm affects every attached station.
- **Eavesdropping:** all traffic is visible on every port. This helped passive monitoring in the past but is now a security weakness. Passive network TAPs and switch port mirroring have replaced hubs for monitoring.
- **Protocol incompatibility:** protocols such as PROFINET require full-duplex links with auto-negotiation and LLDP, which hubs cannot provide.
- **Legacy and special cases:** old 10 Mb/s Ethernet installations may contain hubs. Some protocols built on deterministic slot or token mechanisms, such as Ethernet POWERLINK, have historically used hub-like pass-through topologies where the protocol itself prevents collisions. [Unverified] Current guidance varies by protocol version and vendor.
- **Migration:** replace hubs with managed switches, setting each port to a verified speed and duplex.

### Bridges

#### Transparent Bridging (IEEE 802.1D)

A transparent bridge is invisible to end stations. It operates in promiscuous mode on each port and builds a **Filtering Database (FDB)**, also called the MAC address table or CAM table, mapping MAC addresses to ports (and VLAN/Filtering ID). It performs four functions:

1. **Learning:** record the frame's source MAC address and arrival port in the FDB.
2. **Forwarding:** if the destination MAC is in the FDB on a different port, send the frame only there.
3. **Filtering:** if the destination is on the same port as the source, discard the frame.
4. **Flooding:** if the destination is unknown, broadcast, or an unregistered multicast, send the frame out all ports in the VLAN except the ingress port.

Dynamic FDB entries expire after an **aging time**, 300 s by default in IEEE 802.1D.

```mermaid
flowchart TD
    A["Frame received on ingress port"] --> B["Validate FCS and frame length"]
    B -->|"Invalid"| X["Discard frame"]
    B -->|"Valid"| C["Learn: store source MAC and ingress port in FDB"]
    C --> D{"Destination is a known unicast address?"}
    D -->|"No: unknown, broadcast or multicast"| E["Flood to all ports in VLAN except ingress"]
    D -->|"Yes"| F{"Egress port equals ingress port?"}
    F -->|"Yes"| G["Filter: discard frame"]
    F -->|"No"| H["Forward to egress port only"]
```

#### Forwarding Database Details

| Field | Description |
| --- | --- |
| MAC address | 48-bit unicast address (multicast groups may be installed statically or by IGMP/MLD snooping) |
| VLAN / FID | Filtering database identifier, so the same MAC can exist in different VLANs |
| Port | Egress port or port group (such as a link aggregation group) |
| Type | Dynamic (learned, ages out) or static (configured, does not age) |
| Age | Time since a frame from that source was last seen |

Industrial implications:

- **Table size:** commodity industrial switches typically hold from a few thousand to tens of thousands of entries. Large flat layer 2 domains with many virtual or embedded devices can approach the limit.
- **Unknown-unicast flooding:** when entries age out or a topology change flushes the table, traffic to quiet devices is flooded. Flooding can briefly raise load on slow links.
- **Device with long silent periods:** a device that only listens (for example a passive meter that replies rarely) may age out before the next query, causing flooding. Tune the aging time or install static entries where appropriate.
- **MAC flooding attack:** an attacker sending frames with many spoofed source addresses can fill the FDB so that the switch floods all traffic, making it behave like a hub. Mitigate with port security.

#### Loops and Spanning Tree

Because bridges flood broadcast and unknown frames, a physical loop causes frames to circulate indefinitely, producing a broadcast storm and FDB instability (MAC flapping). **Spanning Tree Protocol (STP)** prevents this by placing redundant ports in a non-forwarding state.

| Protocol | Standard | Characteristics |
| --- | --- | --- |
| STP | IEEE 802.1D-1998 | Port states: blocking, listening, learning, forwarding. Typical worst-case convergence is about 30 to 50 s. |
| RSTP | IEEE 802.1w, now in IEEE 802.1Q | States: discarding, learning, forwarding. Convergence is typically from sub-second to a few seconds. |
| MSTP | IEEE 802.1s, now in IEEE 802.1Q | One spanning tree per group of VLANs. |
| MRP | IEC 62439-2 | Ring protocol with defined recovery-time profiles (for example 500, 200, 30, and 10 ms). |
| PRP / HSR | IEC 62439-3 | Zero-recovery-time redundancy through frame duplication. |
| DLR | ODVA (EtherNet/IP) | Device Level Ring for single-ring topologies. [Unverified] Recovery time depends on the implementation and ring size. |

STP elects a **root bridge**, the bridge with the lowest Bridge ID, which is a 16-bit priority (default 32768) plus the bridge MAC address. Each non-root bridge selects a root port with the lowest path cost to the root. Each segment selects a designated port. RSTP adds alternate and backup port roles for fast failover.

STP timers (classic values): hello time 2 s, forward delay 15 s, max age 20 s. The worst-case classic STP convergence is approximately $t_{maxage} + 2 \times t_{fwd\ delay} = 20 + 30 = 50$ s. This is unacceptable for most control networks, so industrial designs use RSTP or a dedicated ring protocol.

#### Specialized Bridging in Industrial Networks

- **Wireless bridges:** link wired segments over IEEE 802.11 (for example AGV links, rotating machinery, or point-to-point links). They behave as bridges with added latency and variable jitter.
- **Transparent (bridge-mode) firewalls:** filter traffic between two segments without changing IP addressing, a common retrofit for protecting legacy cells.
- **Media converters:** often described as "bridges", but a pure media converter operates at Layer 1 and only changes the physical medium (for example copper to fiber).
- **Legacy bridges:** connect fieldbus or older 10BASE2/10BASE5 segments to modern twisted-pair or fiber networks.

### Switches

#### Architecture

A switch is a multiport bridge built to forward frames at wire speed. Typical building blocks are:

- **PHY/MAC ports** with auto-negotiation and auto MDI/MDI-X.
- **Switching fabric:** shared bus, shared memory, or crossbar.
- **Forwarding engine** with an FDB lookup (often hardware hash/TCAM).
- **Packet buffer memory** with per-port egress queues (commonly 4 to 8 priority queues).
- **CPU and management plane** for protocols (STP/RSTP, LLDP, SNMP), configuration, and diagnostics.

Full-duplex operation removes CSMA/CD and collisions altogether. Each link carries traffic in both directions simultaneously, limited only by queueing at the egress port.

**Head-of-line (HOL) blocking** occurs in input-queued designs when the first frame in a queue is blocked by a busy output port, delaying frames behind it that target free ports. Output-queued and virtual output queue (VOQ) designs avoid it.

#### Forwarding Modes

| Mode | When Forwarding Starts | Latency | Error Filtering |
| --- | --- | --- | --- |
| Store-and-forward | After the complete frame is received and the FCS is checked | Grows with frame length | Bad frames are discarded |
| Cut-through | After the destination MAC (and optionally VLAN tag) is read | Nearly constant | Bad frames can propagate (FCS cannot be checked before forwarding begins) |
| Fragment-free | After the first 64 bytes are received | Fixed, short | Filters runts and collision fragments only |

Cut-through cannot be used when the ingress and egress speeds differ, and it falls back to buffering when the egress port is busy. Latency figures vary by silicon, so check the datasheet.

#### Performance Metrics

**Wire-speed forwarding rate.** Each frame occupies its length plus 8 bytes of preamble/SFD and a 12-byte inter-frame gap. For a frame of $L$ bytes (including FCS) at line rate $R$ bits/s:

$$PPS_{max} = \frac{R}{8\,(L + 20)}$$

For minimum-size 64-byte frames:

| Line Rate | Maximum Frame Rate |
| --- | --- |
| 10 Mb/s | 14,881 pps |
| 100 Mb/s | 148,810 pps |
| 1 Gb/s | 1,488,095 pps |
| 10 Gb/s | 14,880,952 pps |

**Non-blocking fabric condition.** A switch is non-blocking when its fabric capacity can carry all ports at line rate in both directions:

$$C_{fabric} \ge 2 \sum_{i=1}^{N} R_i$$

**Example**

A switch with 24 × 1 Gb/s ports and 4 × 10 Gb/s uplinks needs $C_{fabric} \ge 2 \times (24 + 40) = 128$ Gb/s to be non-blocking. An 8-port 100 Mb/s hub offers 100 Mb/s of shared capacity in total, while an 8-port 100 Mb/s switch can carry up to $2 \times 8 \times 100 = 1600$ Mb/s of aggregate full-duplex traffic.

Other metrics:

- **Latency** per hop (typically microseconds)
- **Frame loss under congestion** (buffer size, per-queue allocation)
- **FDB capacity** and learning rate
- **Number of queues, scheduling modes** (strict priority, weighted round robin)
- **Boot and recovery time** after power loss

#### Latency and Determinism

For a frame crossing $N$ store-and-forward switches, the frame is serialized on $N + 1$ links:

$$t_{total} \approx (N + 1)\,t_{ser} + N\,t_{proc} + \sum_{k=1}^{N} t_{queue,k} + t_{prop}$$

with serialization time $t_{ser} = 8(L + 8)/R$ (frame plus preamble).

**Example**

A 128-byte cyclic frame crosses six 100 Mb/s industrial switches in a line. Assume $t_{proc} \approx 3$ µs per switch [Unverified: device-dependent].

- $t_{ser} = 8 \times 136 / 100\times10^6 = 10.88$ µs
- Without queueing: $7 \times 10.88 + 6 \times 3 \approx 94$ µs (plus roughly 0.5 µs of propagation per 100 m of cable)

Queueing dominates in the worst case. If a maximum-size frame has just started transmitting on an egress port, a newly arriving real-time frame must wait for it to finish:

$$t_{block} = \frac{8\,(1518 + 20)}{R} = 123.04\ \mu s \ \text{at 100 Mb/s}$$

Across six hops this could add up to about 738 µs of delay in the worst case, which is many times the unloaded latency. This is why real-time traffic needs prioritization (IEEE 802.1p), shaping or scheduling such as 802.1Qbv, and frame preemption (IEEE 802.1Qbu with IEEE 802.3br) where Time-Sensitive Networking is used. Faster links reduce the blocking time proportionally. At 1 Gb/s, $t_{block} \approx 12.3$ µs.

#### Management Classes

| Class | Typical Features | Industrial Use |
| --- | --- | --- |
| Unmanaged | Plug-and-play, fixed behavior, no diagnostics | Small stand-alone machines; limited visibility and no redundancy configuration |
| Smart / web-managed | Limited VLAN, QoS, mirroring | Small cells |
| Managed | Full VLAN, RSTP/ring protocols, IGMP snooping, SNMP, port security, LLDP, PTP support | Standard choice for plant networks |
| Layer 3 managed | Inter-VLAN routing, routing protocols, ACLs | Aggregation and cell/area routing |

#### Industrial Feature Set

- **VLANs (IEEE 802.1Q):** logical segmentation that splits broadcast domains. A tagged frame carries a 12-bit VLAN ID and a 3-bit Priority Code Point (PCP).
- **QoS (IEEE 802.1p / DSCP):** priority queues and scheduling. For example, PROFINET real-time traffic is typically sent at PCP 6. EtherNet/IP commonly uses DSCP markings for CIP traffic classes. [Unverified] Default values are specified by the protocol owner and may be configurable.
- **IGMP/MLD snooping and querier:** restricts multicast (used by EtherNet/IP implicit I/O and IEC 61850 GOOSE) to ports with interested receivers. Without it, multicast is flooded like broadcast.
- **Storm control:** limits broadcast, multicast, and unknown-unicast rates per port.
- **Port mirroring (SPAN):** copies traffic to a monitoring port for analyzers.
- **Port security:** limits learned MACs per port and defines the response to violations.
- **IEEE 802.1X:** port-based authentication.
- **LLDP (IEEE 802.1AB):** neighbor discovery, used by PROFINET and by topology tools.
- **SNMP, syslog, and relay alarm contact:** health and fault reporting to SCADA or an NMS.
- **Time synchronization:** transparent-clock or boundary-clock support for IEEE 1588 (PTP) so the switch corrects its own residence time.
- **Redundancy protocols:** RSTP, MRP, HSR/PRP, and vendor-specific rings.
- **Link aggregation (IEEE 802.1AX / LACP):** combines links for bandwidth and resilience.

#### Industrial-Grade Hardware

| Characteristic | Commercial / Office Switch | Industrial Switch |
| --- | --- | --- |
| Mounting | Rack or desktop | DIN rail, panel, or rack |
| Operating temperature | About 0 to 40 °C | Commonly −40 to +75 °C or wider (model-dependent) |
| Power | AC mains | Redundant 12/24/48 VDC (sometimes AC options), reverse-polarity protection |
| Cooling | Fans | Fanless, convection cooled |
| Environmental / EMC | Office-grade | Vibration/shock and EMC robustness (IEC 61000 series, IEC 60068 tests), optional conformal coating |
| Sector approvals | Generic | As required: rail (EN 50155), substation (IEC 61850-3, IEEE 1613), hazardous areas (ATEX/IECEx) |
| Ingress protection | IP20 | IP20 in cabinets, IP65/IP67 for on-machine models |
| Mean time between failures | Lower | Higher, designed for long lifecycles |

Always confirm exact ratings and approvals on the specific model's datasheet.

### Comparison

| Attribute | Hub | Bridge | Switch |
| --- | --- | --- | --- |
| OSI layer | 1 | 2 | 2 (some models also 3) |
| Forwarding decision | None (repeat to all ports) | Learned MAC table | Learned MAC table (hardware) |
| Collision domains | 1 | One per port | One per port (none when full duplex) |
| Broadcast domains | 1 | 1 (or per VLAN) | 1 (or per VLAN) |
| Duplex | Half | Half or full | Full (half for legacy ports) |
| Bandwidth | Shared | Per segment | Dedicated per port |
| Buffering | None | Yes | Yes (egress queues) |
| Error filtering | None | Yes (bad FCS discarded) | Yes (store-and-forward) |
| Typical port count | 4 to 24 | 2 to 4 | 4 to 100+ |
| Typical speed | 10/100 Mb/s | 10/100 Mb/s | 10 Mb/s to 400 Gb/s |
| Security / visibility | Everything visible on every port | Segment isolation | Isolation, port security, mirroring |
| Industrial use today | Legacy only | Wireless or specialized | Primary building block |

### Industrial Topologies and Switch Roles

- **Star:** all devices connect to a central switch. Simple and easy to troubleshoot, but the central switch is a single point of failure.
- **Line (daisy chain):** devices contain 2-port or 3-port embedded switches. Cabling is economical, and latency adds per device. Losing one node can isolate everything downstream.
- **Ring:** a line closed on itself and managed by RSTP, MRP, DLR, or a vendor protocol. It survives a single link failure with a defined recovery time.
- **Tree / hierarchical:** access switches at the cell, distribution switches at the area, and a core at the plant level.
- **Dual network (PRP) or HSR ring:** zero-recovery-time designs for protection and control in energy systems.

```mermaid
flowchart TD
    CORE["Plant core switch (L3)"] --> D1["Distribution switch: Area 1"]
    CORE --> D2["Distribution switch: Area 2"]
    D1 --> R1["Cell ring (MRP/RSTP)"]
    R1 --> S1["Cell switch A"]
    R1 --> S2["Cell switch B"]
    R1 --> S3["Cell switch C"]
    S1 --> PLC["PLC"]
    S2 --> IO["Remote I/O"]
    S3 --> DRV["Drive with embedded 2-port switch"]
    D2 --> SCADA["SCADA / historian servers"]
```

### Protocol-Specific Considerations

| Protocol / Technology | Switch Considerations |
| --- | --- |
| PROFINET RT | Requires full-duplex links with auto-negotiation, LLDP support, and prioritization; managed switches should be configured for PROFINET (for example, avoid fragmenting traffic classes). |
| PROFINET IRT | Needs IRT-capable switches (hardware scheduling), usually integrated in devices or specific switch models. Standard switches do not preserve the IRT schedule. |
| EtherNet/IP (CIP) | Uses multicast for implicit I/O, so IGMP snooping with a querier is important. DLR can provide ring redundancy. |
| Modbus TCP, OPC UA, SCADA | Tolerant of ordinary switching; port security and VLAN segmentation recommended. |
| EtherCAT | Uses pass-through slave devices rather than standard switches within the segment; use a switch or router only at defined boundary points. Standard switches in the cyclic path are generally avoided. |
| IEC 61850 GOOSE / Sampled Values | Layer 2 multicast with VLAN priority tagging; needs IGMP/multicast filtering or VLAN design and low latency. Redundancy by PRP/HSR. |
| IEEE 1588 / 802.1AS | Use transparent-clock or boundary-clock capable switches. A non-PTP-aware switch adds variable delay that degrades synchronization. |
| TSN | Requires TSN-capable bridges (for example 802.1Qbv scheduling, 802.1Qci policing, 802.1CB redundancy). |

### Configuration Examples

#### Linux Bridge (Software Switch)

**Example**

```bash
# Create a bridge, enable STP, and set the MAC aging time to 300 s (value in 1/100 s)
sudo ip link add name br0 type bridge
sudo ip link set br0 type bridge stp_state 1 ageing_time 30000

# Add two physical ports to the bridge
sudo ip link set eth0 master br0
sudo ip link set eth1 master br0
sudo ip link set br0 up

# Inspect the forwarding database and port state
bridge fdb show br br0
bridge link show
```

**Output**

Illustrative only; formats vary by iproute2 version.

```text
00:1b:1b:aa:bb:01 dev eth0 master br0
00:1b:1b:aa:bb:02 dev eth1 master br0
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 master br0 state forwarding priority 32 cost 5
3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 master br0 state forwarding priority 32 cost 5
```

A Linux bridge is useful for labs, gateways, and transparent inspection devices. It is generally not a substitute for a hardware switch where deterministic latency matters. [Unverified] Latency depends on kernel, CPU load, and NIC drivers.

#### Learning-Bridge Simulation (Python)

This script models the learn, forward, filter, flood, and aging logic of a four-port bridge.

```python
BROADCAST = "ff:ff:ff:ff:ff:ff"

class LearningSwitch:
    def __init__(self, ports, aging=300):
        self.ports = list(ports)
        self.aging = aging
        self.fdb = {}  # mac -> (port, last_seen)

    def forward(self, in_port, src, dst, now):
        # Age out stale entries
        self.fdb = {m: (p, t) for m, (p, t) in self.fdb.items()
                    if now - t <= self.aging}
        # Learn the source address
        self.fdb[src] = (in_port, now)
        entry = self.fdb.get(dst)
        # Flood broadcast and unknown unicast
        if dst == BROADCAST or entry is None:
            return [p for p in self.ports if p != in_port]
        out_port = entry[0]
        # Filter if the destination is on the ingress port, else forward
        return [] if out_port == in_port else [out_port]

sw = LearningSwitch([1, 2, 3, 4])
tests = [
    (1, "A", "B", 0),
    (2, "B", "A", 1),
    (3, "C", "A", 2),
    (1, "A", "B", 3),
    (4, "D", BROADCAST, 4),
    (1, "X", "A", 5),
    (1, "A", "B", 400),
]
for port, src, dst, t in tests:
    label = "BCAST" if dst == BROADCAST else dst
    print(f"t={t:>3}s port {port}: {src}->{label:<5} egress={sw.forward(port, src, dst, t)}")
```

**Output**

```text
t=  0s port 1: A->B     egress=[2, 3, 4]
t=  1s port 2: B->A     egress=[1]
t=  2s port 3: C->A     egress=[1]
t=  3s port 1: A->B     egress=[2]
t=  4s port 4: D->BCAST egress=[1, 2, 3]
t=  5s port 1: X->A     egress=[]
t=400s port 1: A->B     egress=[2, 3, 4]
```

The first frame is flooded because B is unknown. Later frames are forwarded to the single learned port. The frame from X to A is filtered because both X and A are reachable through port 1. After 400 s, all entries have aged out (aging is 300 s), so traffic to B floods again.

#### Managed Industrial Switch (Cisco IOS-style)

Command syntax is vendor- and platform-specific. Use the platform's configuration guide.

```text
vlan 110
 name CELL3-CONTROL
!
interface GigabitEthernet1/0/5
 description PLC-Cell3
 switchport mode access
 switchport access vlan 110
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 1.00
 storm-control multicast level 5.00
 switchport port-security
 switchport port-security maximum 2
 switchport port-security violation restrict
!
interface GigabitEthernet1/0/24
 description Uplink-to-distribution
 switchport mode trunk
 switchport trunk allowed vlan 110
!
show mac address-table dynamic vlan 110
```

Illustrative output:

```text
Vlan    Mac Address       Type        Ports
110     0000.0c12.3456    DYNAMIC     Gi1/0/5
110     00a0.4512.9abc    DYNAMIC     Gi1/0/24
```

Edge-port features such as PortFast should be applied only to ports connecting end devices, never to ports facing other switches, or temporary loops can form.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Late collisions, CRC errors, poor throughput on one link | Duplex mismatch (one side forced full duplex, the other auto-negotiating and falling back to half duplex) | Set both ends to auto-negotiation, or force both ends identically |
| Link up, but no communication | Wrong VLAN, trunk/access mismatch, or port security violation | Check VLAN membership, trunk allowed list, and port security status |
| Broadcast storm, very high CPU, MAC flapping | Layer 2 loop | Verify RSTP/ring configuration, check for unmanaged switches or patch cables closing a loop, and use BPDU guard on edge ports |
| Intermittent disconnection after a topology change | Topology-change FDB flush and flooding, or slow STP convergence | Use RSTP/ring protocol and tune timers; check edge port settings |
| Multicast I/O delivered to all ports, high load | IGMP snooping disabled, or no IGMP querier | Enable snooping and configure a querier on the VLAN |
| Latency or jitter spikes on cyclic traffic | Store-and-forward queueing behind large frames or bulk traffic | Use VLAN priority and queue scheduling, segment bulk traffic, or use TSN features |
| Device not found by topology tools | LLDP disabled or filtered | Enable LLDP on the ports |
| Traffic floods after silent periods | Short aging time relative to device activity | Increase the aging time or add static entries |
| Intermittent errors on copper links | Bad cable, connector, or EMC interference | Test the cable, check shield grounding, and examine interface error counters |
| Switch reboots or resets under temperature or vibration | Environmental limits exceeded or power instability | Check operating range, redundant power input, and mounting |

### Design Guidelines

1. Replace all hubs and use managed industrial switches in every new design.
2. Use full duplex with auto-negotiation wherever possible. Avoid mixing forced and auto-negotiated ends.
3. Keep Layer 2 domains small and segment by function with VLANs, for example controllers, safety, vision, and enterprise connectivity.
4. Choose a redundancy method that meets the application's recovery-time requirement, and test failover in the actual network. Do not rely on classic STP for control traffic.
5. Budget latency per hop for real-time traffic, including worst-case blocking by large frames, and use prioritization or TSN features if needed.
6. Enable IGMP snooping with a querier wherever multicast I/O is used.
7. Apply storm control, port security, and BPDU guard on edge ports. Disable unused ports. Use 802.1X where supported.
8. Select switches with the right environmental ratings, redundant power inputs, and approvals for the installation.
9. Use PTP-aware switches (transparent or boundary clock) on synchronized segments.
10. Enable monitoring (SNMP, syslog, relay alarm) and record port-to-device mappings. Retain configurations in backup and in a change-management process.
11. Standardize on a few switch models per plant to reduce spare-part and configuration complexity.
12. Align segmentation and access control with an industrial security framework such as IEC 62443 zones and conduits.

**Conclusion**

Hubs, bridges, and switches illustrate the move from shared-medium Ethernet to switched, full-duplex networks. Hubs repeat frames to all ports and force stations to share bandwidth and collision handling. Bridges introduced learned forwarding and collision isolation, and switches made that approach fast, scalable, and manageable. For industrial networks, correct switch selection and configuration (VLANs, QoS, multicast handling, loop prevention, redundancy, and security) directly determine determinism, availability, and diagnosability. Latency, queueing, and failover behavior must be verified on the real hardware, because results vary by device and configuration.

**Related Topics**

- CSMA/CD operation, binary exponential backoff, and Ethernet frame format
- Auto-negotiation, MDI/MDI-X, and duplex mismatch diagnosis
- VLANs (IEEE 802.1Q), QoS, and traffic classification (IEEE 802.1p, DSCP)
- Spanning Tree variants (STP, RSTP, MSTP) and ring protocols (MRP, DLR, HSR, PRP)
- IGMP/MLD snooping and multicast design for industrial I/O
- Layer 3 switching and industrial routing between cells and plant networks
- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB)
- IEEE 1588 PTP transparent and boundary clocks
- Switch security hardening (port security, 802.1X, DAI, BPDU guard) and IEC 62443
- Network TAPs, port mirroring, and passive traffic analysis
- Industrial switch selection, environmental standards, and lifecycle management
- Link aggregation (IEEE 802.1AX) and uplink design
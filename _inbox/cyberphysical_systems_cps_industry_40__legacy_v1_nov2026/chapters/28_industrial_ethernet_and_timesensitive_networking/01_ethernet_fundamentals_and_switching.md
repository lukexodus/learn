## Ethernet Fundamentals and Switching


### Overview

Ethernet (IEEE 802.3) is the dominant link-layer technology in Cyber-Physical Systems (CPS) and Industry 4.0. It carries enterprise IT traffic, controller-to-controller communication, real-time fieldbus replacements (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP, OPC UA), and increasingly the field level itself (Ethernet-APL, Single Pair Ethernet). Understanding how Ethernet frames are formed, how switches forward them, and how loops, broadcast domains, and VLANs are managed is the foundation for every industrial network design, including Time-Sensitive Networking (TSN).

This topic covers:

1. **Ethernet architecture**: IEEE 802 layering, MAC and PHY sublayers, frame formats, addressing.
2. **Medium access evolution**: from shared-medium CSMA/CD to full-duplex switched Ethernet.
3. **Physical layers**: speeds, media, and autonegotiation.
4. **Switching**: MAC learning, forwarding modes, switch architecture, and queuing.
5. **Loop prevention and redundancy**: Spanning Tree variants.
6. **Segmentation**: VLANs (IEEE 802.1Q), link aggregation, multicast control.
7. **Quality of service and flow control**: priorities, PAUSE, Priority Flow Control.
8. **Industrial considerations**: determinism, latency budgets, management, and security.

**Key Points**

- Modern Ethernet is full duplex and switched. Collisions and CSMA/CD no longer occur on switched full-duplex links, although the frame format and MAC addressing inherited from shared Ethernet remain.
- A switch builds a MAC address table by observing source addresses and forwards frames by destination address. Unknown unicast, multicast, and broadcast frames are flooded within the VLAN.
- Ethernet has no built-in loop protection at the frame level (there is no hop count in the Layer 2 header), so a loop requires a protocol such as RSTP or a ring protocol to prevent broadcast storms.
- Standard Ethernet is not deterministic by itself. Queuing delay, frame preemption limits, and best-effort traffic cause latency variation, which is why industrial extensions (priorities, TSN, vendor real-time protocols) exist.

---

### Ethernet Architecture

#### IEEE 802 Layering

Ethernet maps to the lower two layers of the OSI model:

| OSI layer | IEEE 802 sublayer | Function |
| --- | --- | --- |
| Data link | LLC (IEEE 802.2) | Optional multiplexing of upper-layer protocols (rarely used with Ethernet II framing) |
| Data link | MAC (IEEE 802.3 Clause 4, 802.1Q bridging) | Framing, addressing, medium access, error detection |
| Physical | PCS, PMA, PMD, MDI | Encoding, serialization, signaling, medium connection |

Between the MAC and the PHY sit the interface layers (MII, RMII, GMII, RGMII, SGMII, XGMII and others), which are the parallel or serial data paths between a MAC controller or switch ASIC and external PHY chips. These interfaces matter when designing embedded industrial devices that integrate a two-port switch.

#### Ethernet II and IEEE 802.3 Frame Format

The standard frame carried on the wire is:

| Field | Size | Description |
| --- | --- | --- |
| Preamble | 7 bytes | Alternating 1010... pattern for receiver clock synchronization |
| Start Frame Delimiter (SFD) | 1 byte | 10101011, marks the start of the frame |
| Destination MAC | 6 bytes | Receiver address |
| Source MAC | 6 bytes | Sender address |
| VLAN tag (optional) | 4 bytes | IEEE 802.1Q tag (TPID 0x8100 + TCI) |
| EtherType / Length | 2 bytes | Values 1536 (0x0600) and above are an EtherType; values at or below 1500 are a length |
| Payload | 46–1500 bytes | Upper-layer data, padded to the 46-byte minimum |
| Frame Check Sequence (FCS) | 4 bytes | CRC-32 over the frame |
| Inter-frame gap (IFG) | 12 bytes (96 bit times) | Idle time between frames |

The minimum frame (destination MAC through FCS) is 64 bytes, and the maximum untagged frame is 1518 bytes (1522 with one VLAN tag). Each frame also costs 8 bytes of preamble and SFD and a 12-byte IFG on the wire, so the minimum occupancy per frame is 84 bytes (672 bits) and the maximum is 1538 bytes (12,304 bits) for an untagged frame.

Common EtherTypes in industrial networks:

| EtherType | Protocol |
| --- | --- |
| 0x0800 | IPv4 |
| 0x0806 | ARP |
| 0x86DD | IPv6 |
| 0x8100 | IEEE 802.1Q VLAN tag (C-VLAN) |
| 0x88A8 | IEEE 802.1ad S-VLAN tag |
| 0x88CC | LLDP |
| 0x8892 | PROFINET real-time (RT/IRT) |
| 0x88A4 | EtherCAT |
| 0x88F7 | IEEE 1588 PTP over Ethernet (PTPv2 layer 2) |
| 0x88F8 | NC-SI (not typically relevant to the plant floor) |
| 0x88E3 | MRP (Media Redundancy Protocol) |
| 0x88F5 | MVRP |
| 0x88E1 | HomePlug (not typical for industrial Ethernet) |

[Unverified] Confirm registered EtherType values against the IEEE Registration Authority list before using them in an implementation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 220" width="900" height="220" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="15">Ethernet Frame with 802.1Q Tag (svg_diagram)</text>
<rect x="10" y="50" width="90" height="50" fill="#eeeeee" stroke="#555" />
<text x="55" y="72" text-anchor="middle">Preamble</text>
<text x="55" y="88" text-anchor="middle">7 B</text>
<rect x="100" y="50" width="45" height="50" fill="#eeeeee" stroke="#555" />
<text x="122" y="72" text-anchor="middle">SFD</text>
<text x="122" y="88" text-anchor="middle">1 B</text>
<rect x="145" y="50" width="110" height="50" fill="#bbdefb" stroke="#0d47a1" />
<text x="200" y="72" text-anchor="middle">Dest MAC</text>
<text x="200" y="88" text-anchor="middle">6 B</text>
<rect x="255" y="50" width="110" height="50" fill="#bbdefb" stroke="#0d47a1" />
<text x="310" y="72" text-anchor="middle">Source MAC</text>
<text x="310" y="88" text-anchor="middle">6 B</text>
<rect x="365" y="50" width="100" height="50" fill="#ffe0b2" stroke="#e65100" />
<text x="415" y="72" text-anchor="middle">802.1Q tag</text>
<text x="415" y="88" text-anchor="middle">4 B (optional)</text>
<rect x="465" y="50" width="80" height="50" fill="#bbdefb" stroke="#0d47a1" />
<text x="505" y="72" text-anchor="middle">EtherType</text>
<text x="505" y="88" text-anchor="middle">2 B</text>
<rect x="545" y="50" width="200" height="50" fill="#c8e6c9" stroke="#1b5e20" />
<text x="645" y="72" text-anchor="middle">Payload</text>
<text x="645" y="88" text-anchor="middle">46 to 1500 B</text>
<rect x="745" y="50" width="70" height="50" fill="#d1c4e9" stroke="#4527a0" />
<text x="780" y="72" text-anchor="middle">FCS</text>
<text x="780" y="88" text-anchor="middle">4 B</text>
<rect x="815" y="50" width="75" height="50" fill="#fafafa" stroke="#999" stroke-dasharray="4" />
<text x="852" y="72" text-anchor="middle">IFG</text>
<text x="852" y="88" text-anchor="middle">12 B</text>
<text x="415" y="135" text-anchor="middle" fill="#555">802.1Q tag = TPID 0x8100 (16 bit) + PCP (3 bit) + DEI (1 bit) + VID (12 bit)</text>
<line x1="145" y1="115" x2="745" y2="115" stroke="#333" />
<text x="445" y="170" text-anchor="middle" fill="#555">Frame size 64 to 1518 B (1522 B tagged), counted from Dest MAC through FCS</text>
</svg>

#### MAC Addressing

A MAC address is 48 bits (EUI-48), normally written as six hexadecimal octets.

- **Bit 0 of the first octet (I/G bit)**: 0 = unicast, 1 = group (multicast or broadcast).
- **Bit 1 of the first octet (U/L bit)**: 0 = universally administered (globally unique, assigned by the manufacturer's OUI), 1 = locally administered.
- **Broadcast**: FF:FF:FF:FF:FF:FF.
- **IPv4 multicast mapping**: 01:00:5E followed by the lower 23 bits of the IPv4 group address.
- **IPv6 multicast mapping**: 33:33 followed by the lower 32 bits of the group address.
- **Reserved bridge group addresses**: 01:80:C2:00:00:00 through 01:80:C2:00:00:0F are reserved for link-local control protocols and are not forwarded by standard bridges. Examples include 01:80:C2:00:00:00 (STP BPDUs), 01:80:C2:00:00:01 (PAUSE), 01:80:C2:00:00:02 (slow protocols such as LACP), and 01:80:C2:00:00:0E (LLDP nearest-bridge address).
- **PROFINET and other industrial multicast ranges**: protocol-specific (for example, PROFINET DCP uses 01:0E:CF:00:00:00 and PTCP/PTP-related ranges use 01:0E:CF or 01:1B:19 prefixes depending on the profile). [Unverified] Confirm exact multicast addresses in each protocol specification.

---

### Medium Access: From CSMA/CD to Full Duplex

Original 10BASE5/10BASE2 and hub-based 10/100BASE-T Ethernet shared a collision domain and used **CSMA/CD** (Carrier Sense Multiple Access with Collision Detection):

1. The station listens to the medium (carrier sense).
2. If idle for at least the inter-frame gap, it transmits.
3. While transmitting, it monitors for a collision. If detected, it sends a jam signal.
4. After a collision it waits a random time chosen by **truncated binary exponential backoff**: after the $n$-th collision it picks an integer $k$ uniformly from $[0, 2^{\min(n,10)} - 1]$ and waits $k$ slot times. After 16 attempts the frame is discarded.

The slot time is 512 bit times for 10 and 100 Mb/s (51.2 µs and 5.12 µs respectively) and is set so that a collision is always detected before the minimum frame has finished transmitting:

$$t_{slot} \ge 2\,t_{prop,max}$$

Modern industrial networks use **full-duplex switched links** with a dedicated transmit and receive path. No collisions occur, CSMA/CD is disabled, and the link can carry traffic at line rate in both directions simultaneously. Half-duplex links and hubs are generally avoided in industrial plants because they introduce non-deterministic access delay. A **duplex mismatch** (one end fixed at full duplex, the other autonegotiating down to half duplex) is a classic cause of late collisions and poor throughput.

**Key Points**

- Collision domains are per-port on a switch. Each switch port is its own collision domain (or has none at all in full duplex).
- Broadcast domains are per-VLAN (or per-Layer-3 interface). A switch does not stop broadcast frames.

---

### Physical Layers and Speeds

| Standard | Name | Rate | Medium | Typical reach |
| --- | --- | --- | --- | --- |
| 802.3i | 10BASE-T | 10 Mb/s | 2 pairs Cat 3+ | 100 m |
| 802.3u | 100BASE-TX | 100 Mb/s | 2 pairs Cat 5 | 100 m |
| 802.3u | 100BASE-FX | 100 Mb/s | Multimode fiber (1300 nm) | 2 km |
| 802.3ab | 1000BASE-T | 1 Gb/s | 4 pairs Cat 5e+ | 100 m |
| 802.3z | 1000BASE-SX / LX | 1 Gb/s | Multimode / single-mode fiber | 550 m (SX, 50 µm) / 5 km (LX) |
| 802.3an | 10GBASE-T | 10 Gb/s | 4 pairs Cat 6A | 100 m |
| 802.3ae | 10GBASE-SR / LR | 10 Gb/s | Fiber | Up to 300–400 m (SR) / 10 km (LR) |
| 802.3bz | 2.5GBASE-T / 5GBASE-T | 2.5 / 5 Gb/s | Cat 5e / Cat 6 | 100 m |
| 802.3cg | 10BASE-T1L / T1S | 10 Mb/s | Single pair | 1000 m / 15–25 m |
| 802.3bw / bp | 100BASE-T1 / 1000BASE-T1 | 100 Mb/s / 1 Gb/s | Single pair | 15 m (UTP) |

Reach values are typical and depend on cable category, transceiver, and fiber grade. [Unverified] Verify against the PHY datasheet and the standard.

#### Line Coding Summary

| PHY | Coding | Note |
| --- | --- | --- |
| 10BASE-T | Manchester | Clock embedded in each bit |
| 100BASE-TX | 4B/5B + MLT-3 | Reduces spectral content on copper |
| 100BASE-FX | 4B/5B + NRZI | Light on/off signaling |
| 1000BASE-T | PAM-5, 4 pairs bidirectional | Uses echo cancellation and forward error correction |
| 1000BASE-X | 8b/10b | Fiber and backplane |
| 10GBASE-R | 64b/66b | Fiber |

#### Autonegotiation and Auto-MDI/MDI-X

**Autonegotiation** (IEEE 802.3 Clause 28 for twisted pair, Clause 37 for 1000BASE-X) lets two link partners advertise their capabilities (speed, duplex, flow control) using fast link pulses and select the highest common mode. **Auto-MDI/MDI-X** automatically swaps transmit and receive pairs, so a straight cable can connect two switches.

Industrial practice:

- Leave autonegotiation enabled on both ends by default.
- If a device requires a fixed speed or duplex, set **both ends** the same way. Note that a port fixed at a speed and duplex does not advertise, and a partner that autonegotiates will detect the speed but assume half duplex, creating a mismatch. [Unverified] Behavior of auto-MDI/MDI-X with forced settings varies by vendor.
- Some PROFINET and other real-time devices fix 100 Mb/s full duplex to guarantee deterministic behavior and faster link-up after a restart. Fast startup requirements may require disabling slow autonegotiation. [Unverified] Check the device manual.

---

### Switching Fundamentals

#### Hub, Bridge, and Switch

| Device | Layer | Forwarding decision | Collision domains | Broadcast domains |
| --- | --- | --- | --- | --- |
| Repeater / hub | 1 | None (regenerates signal on all ports) | 1 | 1 |
| Bridge / Layer 2 switch | 2 | Destination MAC | One per port | 1 per VLAN |
| Router / Layer 3 switch | 3 | Destination IP | One per port | One per routed interface |

A **Layer 2 switch** (an IEEE 802.1Q VLAN-aware bridge) forwards frames based on the destination MAC address and the VLAN ID. A **Layer 3 switch** adds IP routing between VLANs at hardware speed.

#### The Forwarding Process

For each received frame, a bridge performs:

1. **Learning**: record the (source MAC, VLAN) pair and ingress port in the filtering database (FDB, also called the MAC address table or CAM table), with an aging timer (default commonly 300 s).
2. **Lookup**: search the FDB for (destination MAC, VLAN).
3. **Forwarding decision**:
   - **Known unicast**: forward out the single port associated with that address. If the port equals the ingress port, filter (drop) the frame.
   - **Unknown unicast, broadcast, or multicast without a registered group**: **flood** to all ports in the same VLAN except the ingress port.
   - **Reserved link-local group addresses**: consumed locally (for example, STP BPDUs, LLDP) and not forwarded.
4. **Egress processing**: apply tagging or untagging, queue selection, shaping, and transmission.

```mermaid
flowchart TD
    A["Frame received on port P in VLAN V"] --> B["Learn: FDB[src MAC, V] = P (refresh age timer)"]
    B --> C{"Dest MAC is reserved link-local group?"}
    C -- "Yes" --> D["Process locally (STP, LACP, LLDP, PAUSE)"]
    C -- "No" --> E{"Dest MAC is unicast and in FDB for V?"}
    E -- "Yes" --> F{"Egress port == P?"}
    F -- "Yes" --> G["Filter (drop)"]
    F -- "No" --> H["Forward to the single egress port"]
    E -- "No" --> I["Flood to all ports in V except P"]
```

**Example**

The following Python model implements the learning and forwarding behavior of a simplified VLAN-aware bridge. It ignores aging, spanning tree states, and capacity limits, and is for conceptual illustration only.

```python
from collections import defaultdict

class Bridge:
    def __init__(self, ports_by_vlan):
        # ports_by_vlan: {vlan_id: set(port_numbers)}
        self.ports_by_vlan = ports_by_vlan
        self.fdb = {}  # (mac, vlan) -> port

    def receive(self, in_port, vlan, src, dst):
        self.fdb[(src, vlan)] = in_port  # learning
        broadcast = dst == "ff:ff:ff:ff:ff:ff"
        if not broadcast and (dst, vlan) in self.fdb:
            out = self.fdb[(dst, vlan)]
            return [] if out == in_port else [out]
        # flood: all member ports of the VLAN except ingress
        return sorted(self.ports_by_vlan[vlan] - {in_port})

sw = Bridge({10: {1, 2, 3, 4}})
print(sw.receive(1, 10, "aa:aa", "bb:bb"))  # unknown unicast
print(sw.receive(2, 10, "bb:bb", "aa:aa"))  # aa:aa was learned on port 1
print(sw.receive(1, 10, "aa:aa", "bb:bb"))  # bb:bb was learned on port 2
print(sw.receive(3, 10, "cc:cc", "ff:ff:ff:ff:ff:ff"))  # broadcast
```

**Output**



```
[2, 3, 4]
[1]
[2]
[1, 2, 4]
```

#### Forwarding Modes

| Mode | Behavior | Latency | Error handling |
| --- | --- | --- | --- |
| Store-and-forward | Receives the entire frame, checks FCS, then forwards | Frame time + processing | Drops corrupted frames; allows speed conversion between ports |
| Cut-through | Starts forwarding after reading the destination address (and possibly VLAN tag) | Fixed, small, independent of frame length | May forward corrupted frames; requires equal ingress and egress speeds |
| Fragment-free | Waits for the first 64 bytes | Between the two | Filters runt frames from collisions |

Store-and-forward is the default in most managed industrial switches. Cut-through is used where very low and constant latency is needed (for example, some PROFINET IRT and motion-control designs). On the wire, the store-and-forward serialization delay of a frame of $L$ bytes on a link of rate $R$ is:

$$t_{ser} = \frac{8\,L}{R}$$

**Example**

A 1500-byte payload frame occupies 1518 bytes of frame plus 8 bytes of preamble/SFD (1526 bytes) when transmitted. At 100 Mb/s the frame serialization time is $\frac{8 \times 1526}{100 \times 10^6} \approx 122.1\ \mu s$ (about 123 µs with the IFG). At 1 Gb/s it is about 12.2 µs. This is the per-hop minimum delay a store-and-forward switch adds for a maximum-size frame.

#### Switch Architecture

- **Switching fabric**: shared memory, crossbar, or hybrid. A non-blocking fabric can forward at the aggregate line rate of all ports simultaneously.
- **Buffering**: output-queued, input-queued, or combined input/output queuing. Buffer sizing determines microburst absorption and tail-drop behavior.
- **Head-of-line (HOL) blocking**: in input-queued switches, a frame at the head of an input queue that is waiting for a busy output port blocks frames behind it that are destined for free outputs. Virtual output queues (VOQ) avoid this.
- **Hardware tables**: FDB (CAM/hash tables), VLAN tables, ACL tables, multicast tables. Capacity limits matter in large networks (a table overflow turns forwarding into flooding).
- **Forwarding rate**: expressed in packets per second. The theoretical maximum for minimum-size frames on a link of rate $R$ is:

$$PPS_{max} = \frac{R}{8 \times 84}$$

For 100 Mb/s this gives $\frac{100 \times 10^6}{672} \approx 148{,}810$ frames/s, and for 1 Gb/s about 1,488,095 frames/s.

#### Industrial Switch Types

| Type | Characteristics | Typical use |
| --- | --- | --- |
| Unmanaged | Plug-and-play, no configuration, no VLAN, no redundancy protocol | Simple, non-critical, small cells |
| Managed | VLANs, QoS, RSTP/ring protocols, SNMP, port mirroring, ACLs, security features | Most industrial networks |
| Layer 3 managed | Adds inter-VLAN routing, OSPF/static routes, VRRP | Cell/area distribution, plant core |
| Embedded (2- or 3-port) | Switch integrated in a field device, supports line topologies | PROFINET, EtherNet/IP, EtherCAT devices |
| PoE (IEEE 802.3af/at/bt) | Power delivered over data pairs | Cameras, access points, small devices |
| Rugged / DIN rail | Extended temperature, EMC and vibration approvals (IEC 61850-3, EN 50155, IEC 60068) | Plant floor, substations, rail |

---

### VLANs (IEEE 802.1Q)

A **Virtual LAN** partitions a physical switched network into multiple logical broadcast domains. This reduces broadcast traffic, separates functions (control, safety, engineering, video, guest), and supports IEC 62443 zone segmentation.

#### Tag Format

The 802.1Q tag adds 4 bytes after the source MAC:

| Field | Bits | Purpose |
| --- | --- | --- |
| TPID | 16 | 0x8100 for C-VLAN |
| PCP | 3 | Priority Code Point (0–7), used for class of service |
| DEI | 1 | Drop Eligible Indicator |
| VID | 12 | VLAN ID (0 = priority-tagged only, 1 = default, 4095 reserved; usable 1–4094) |

#### Port Modes

| Mode | Behavior |
| --- | --- |
| Access port | Belongs to one untagged VLAN. Frames leave untagged; untagged ingress frames are assigned the port VLAN ID (PVID) |
| Trunk port | Carries multiple VLANs with tags between switches. A native/untagged VLAN may be allowed (a possible security risk if not controlled) |
| Hybrid port | Mix of tagged and untagged VLAN memberships |

Design practices:

- Do not use VLAN 1 for production traffic and avoid using the same native VLAN across segments without need. [Unverified] Vendor defaults and recommendations vary.
- Prune VLANs on trunks to those needed (use VLAN registration protocols such as MVRP carefully, or static configuration).
- Place VLAN-to-subnet mapping in the IP plan (one subnet per VLAN is the norm).
- Inter-VLAN traffic must pass through a router or Layer 3 switch, where ACLs and firewalls can enforce policy.

**Example**

A typical segmentation for a manufacturing cell:

| VLAN | Purpose | Subnet |
| --- | --- | --- |
| 10 | Controller-to-I/O (PROFINET RT) | 192.168.10.0/24 |
| 20 | HMI and SCADA | 192.168.20.0/24 |
| 30 | Engineering workstations | 192.168.30.0/24 |
| 40 | Cameras and vision | 192.168.40.0/24 |
| 99 | Switch management | 192.168.99.0/24 |

Illustrative configuration in a generic CLI style (syntax differs between vendors):



```
vlan 10
 name PN_IO
vlan 20
 name HMI
!
interface ethernet 1/1
 switchport mode access
 switchport access vlan 10
!
interface ethernet 1/24
 switchport mode trunk
 switchport trunk allowed vlan 10,20,30,40,99
```

Other 802.1Q features worth knowing:

- **QinQ (802.1ad)**: stacks a service tag outside the customer tag. It is mainly used by carriers, and occasionally in large plant backbones to isolate tenants.
- **Private VLANs and port isolation**: restrict device-to-device communication inside the same subnet.
- **MSTP (802.1s)**: multiple spanning tree instances mapped to VLAN groups (see below).

---

### Loop Prevention and Redundancy

A Layer 2 loop makes frames circulate indefinitely, since the Ethernet header has no time-to-live. Broadcast frames multiply and cause a **broadcast storm** that can saturate links and switch CPUs within seconds. Loops can also corrupt MAC tables (MAC flapping).

#### Spanning Tree Protocols

| Protocol | Standard | Notes |
| --- | --- | --- |
| STP | IEEE 802.1D-1998 | Original; convergence of 30–50 s (listening and learning delays) |
| RSTP | IEEE 802.1D-2004 (now in 802.1Q) | Rapid transitions using proposal/agreement handshakes; convergence typically sub-second to a few seconds |
| MSTP | IEEE 802.1s (now in 802.1Q) | Multiple instances mapped to VLAN groups for load balancing across redundant paths |

How the tree is built:

1. **Root bridge election**: the bridge with the lowest Bridge ID (priority, then MAC) becomes root. Set the root priority explicitly to the intended core switch.
2. **Root port selection**: each non-root bridge selects the port with the lowest path cost to the root.
3. **Designated port selection**: on each segment, the bridge offering the lowest cost to the root forwards.
4. **Remaining ports** are blocked (discarding), providing the loop-free topology.

RSTP port roles: Root, Designated, Alternate, Backup, Disabled. RSTP port states: Discarding, Learning, Forwarding. **Edge ports** (PortFast) connect to end devices and transition immediately to forwarding. **BPDU guard** disables an edge port that receives BPDUs, protecting the topology from rogue switches.

Path cost examples (IEEE 802.1D-2004 short method, commonly used defaults): 10 Mb/s = 2,000,000; 100 Mb/s = 200,000; 1 Gb/s = 20,000; 10 Gb/s = 2,000. [Unverified] Some vendors use the long method (32-bit costs) by default.

#### Industrial Ring Protocols

Plain RSTP convergence on large rings is slower than many control applications tolerate. Industrial ring protocols provide faster and more predictable recovery for ring topologies:

| Protocol | Owner / standard | Typical recovery |
| --- | --- | --- |
| MRP | IEC 62439-2 | 10–500 ms depending on profile |
| DLR | ODVA (EtherNet/IP) | Order of tens of milliseconds [Unverified] |
| PRP / HSR | IEC 62439-3 | Zero recovery time (frame duplication) |
| Vendor rings (for example, proprietary fast rings) | Vendor-specific | Typically sub-50 ms to sub-20 ms [Unverified], interoperability not guaranteed |

Related protection features:

- **Loop guard / root guard**: prevent unexpected root changes or unidirectional link failures from creating loops.
- **Storm control**: rate-limit broadcast, multicast, and unknown unicast traffic per port.
- **Link-loss detection**: use link-state or Bidirectional Forwarding Detection (BFD, Layer 3) or Ethernet OAM (IEEE 802.3ah/802.1ag) for faster detection of silent failures.

---

### Link Aggregation (IEEE 802.1AX)

Link aggregation bundles multiple physical links into one logical link to increase bandwidth and provide link-level redundancy. The Link Aggregation Control Protocol (**LACP**) negotiates the bundle and detects member failures.

- Traffic is distributed per **flow**, not per frame, using a hash on MAC addresses, IP addresses, and/or L4 ports, to preserve frame ordering. A single flow therefore does not exceed the speed of one member link.
- Typical modes: LACP active/passive, or static (on) mode. Prefer LACP, because static mode cannot detect a misconfiguration at the partner.
- Member links must have identical speed, duplex, and VLAN configuration.
- Multi-chassis variants (MLAG, vPC, stacking) allow a bundle to terminate on two switches, but are vendor-specific.

---

### Multicast and Broadcast Control

Industrial protocols make heavy use of multicast (PROFINET DCP, EtherNet/IP implicit I/O, OPC UA PubSub, PTP). Without control, a multicast stream is flooded like broadcast to every port in the VLAN.

| Mechanism | Layer | Function |
| --- | --- | --- |
| IGMP snooping (v2/v3) | 2/3 | The switch listens to IGMP membership reports and forwards multicast only to ports with interested receivers |
| IGMP querier | 3 | Needed on the segment to trigger periodic reports when no multicast router is present |
| MLD snooping | 3 | The IPv6 equivalent |
| GMRP / MMRP | 2 | Layer 2 multicast registration (rare in practice) |
| Static multicast FDB entries | 2 | Explicit configuration, used for deterministic protocols |

Practical guidance: in EtherNet/IP networks, IGMP snooping with a querier is generally enabled so that implicit I/O multicasts do not reach every device. Broadcast domains in industrial networks are commonly kept to a few hundred nodes or fewer. [Inference] This is a design heuristic rather than a standard limit.

---

### Quality of Service and Flow Control

#### Traffic Classes and Priorities

The 3-bit **PCP** field in the 802.1Q tag gives eight priority levels (0 to 7). IEEE 802.1Q recommends a default mapping from PCP to traffic classes depending on how many hardware queues the port has. Layer 3 networks use the **DSCP** field (6 bits in the IP header) for differentiated services. Switches map DSCP or PCP to egress queues.

| PCP | Typical use (IEEE 802.1Q default naming) |
| --- | --- |
| 7 | Network control |
| 6 | Internetwork control / isochronous or voice-class traffic |
| 5 | Voice or time-critical data |
| 4 | Video or controlled load |
| 3 | Critical applications |
| 2 | Excellent effort |
| 0 | Best effort (default) |
| 1 | Background |

Industrial protocol conventions differ: PROFINET RT commonly uses priority 6 and PROFINET isochronous real-time uses reserved time slots rather than priority alone. EtherNet/IP uses DSCP values defined in ODVA guidance for explicit and implicit messages. [Unverified] Confirm values in the relevant specification.

#### Queue Scheduling

| Scheduler | Behavior | Industrial implication |
| --- | --- | --- |
| Strict priority | Higher queue always served first | Lowest latency for top class; can starve lower classes |
| Weighted round robin (WRR) / deficit round robin (DRR) | Queues served in proportion to weights | Fairness, but higher delay for time-critical class |
| Weighted fair queuing (WFQ) | Fair bandwidth sharing by weight | More complex |
| Credit-based shaper (802.1Qav) | Spreads out bursts of a stream | Used in audio/video bridging and TSN |
| Time-aware shaper (802.1Qbv) | Gate control by time | TSN scheduled traffic |

Even with strict priority, a high-priority frame can be delayed by a lower-priority frame already being transmitted (non-preemptive transmission). The worst-case blocking is one maximum-size frame:

$$t_{block} = \frac{8\,(1518 + 8 + 12)}{R}$$

which is about 123 µs at 100 Mb/s, and about 12.3 µs at 1 Gb/s. Frame preemption (IEEE 802.1Qbu and 802.3br) reduces this blocking and is covered in the context of TSN.

#### Latency Budget

A simple worst-case one-way latency through $n$ store-and-forward switches for a high-priority frame is:

$$t_{worst} = \sum_{i=1}^{n}\left(t_{ser,i} + t_{proc,i} + t_{block,i} + t_{queue,i}\right) + \sum t_{prop}$$

where $t_{queue}$ accounts for other high-priority frames queued ahead.

**Example**

For a 100-byte (on-wire) control frame through 5 switches at 100 Mb/s, with 3 µs processing per switch, one 1538-byte blocking frame per hop, no same-class queuing, and 50 m cable segments (about 5 ns/m, i.e. 0.25 µs):

```python
R = 100e6
t_ser = 100 * 8 / R            # 8 us
t_proc = 3e-6
t_block = 1538 * 8 / R         # 123.04 us
t_prop = 50 * 5e-9             # 0.25 us
n = 5
print(f"No interference: {n*(t_ser + t_proc + t_prop)*1e6:.1f} us")
print(f"Worst case     : {n*(t_ser + t_proc + t_block + t_prop)*1e6:.1f} us")
```

**Output**



```
No interference: 56.2 us
Worst case     : 671.4 us
```

**Conclusion**

Blocking by a maximum-size best-effort frame dominates the delay on a 100 Mb/s path. This is why a plain priority-based Ethernet network struggles to guarantee sub-millisecond cycle times across many hops, and why TSN adds preemption and time-aware scheduling. The numbers are a simplified model: real switches add internal fabric delay and may queue multiple frames of the same class.

#### Flow Control

- **IEEE 802.3x PAUSE**: a receiver sends a PAUSE frame (to 01:80:C2:00:00:01, with MAC control EtherType 0x8808) asking the link partner to stop transmitting for a specified time on the entire link. It can cause head-of-line blocking of unrelated traffic and is often disabled in real-time industrial networks.
- **Priority Flow Control (IEEE 802.1Qbb)**: per-priority pause, mainly used in data center lossless Ethernet.
- **Rate limiting and policing**: ingress policers and storm control protect against misbehaving devices.

---

### Switch Management and Monitoring

| Function | Protocol / feature | Use |
| --- | --- | --- |
| Topology discovery | LLDP (IEEE 802.1AB) | Neighbor identification; used by PROFINET for topology detection and by engineering tools |
| Monitoring | SNMP (v3 preferred), syslog, NETCONF/YANG, OPC UA, vendor APIs | Port counters, status, configuration |
| Traffic analysis | Port mirroring (SPAN), RSPAN, flow export (NetFlow/IPFIX/sFlow) | Troubleshooting and anomaly detection |
| Time synchronization | NTP, IEEE 1588 PTP | Logging, TSN, and coordination |
| Configuration | CLI over SSH, web HTTPS, TFTP/SFTP, centralized management | Backup and restore, templates |
| Cable diagnostics | TDR via PHY | Locating cable faults |

**Example**

Reading standard interface counters over SNMP with the `pysnmp`-independent command line tool `snmpwalk` (OIDs from IF-MIB; community or user credentials are placeholders):

```bash
# Interface descriptions
snmpwalk -v3 -l authPriv -u monitor -a SHA -A '<authpass>' -x AES -X '<privpass>' 192.168.99.10 1.3.6.1.2.1.2.2.1.2

# Input errors and discards per interface
snmpwalk -v3 -l authPriv -u monitor -a SHA -A '<authpass>' -x AES -X '<privpass>' 192.168.99.10 1.3.6.1.2.1.2.2.1.14
snmpwalk -v3 -l authPriv -u monitor -a SHA -A '<authpass>' -x AES -X '<privpass>' 192.168.99.10 1.3.6.1.2.1.2.2.1.13
```

Key counters to baseline: FCS/CRC errors, input/output discards, runts and giants, link state changes, broadcast and multicast rates, and queue drops.

Linux host-side inspection of an interface:

```bash
ip -s link show eth0
ethtool eth0           # speed, duplex, autoneg, link detected
ethtool -S eth0        # driver/PHY statistics (names vary by driver)
bridge fdb show        # Linux bridge forwarding database
bridge vlan show       # Linux bridge VLAN membership
```

Behavior and output formats vary by distribution, kernel, and driver version.

---

### Security at Layer 2

| Threat | Mitigation |
| --- | --- |
| Rogue device on an open port | Disable unused ports, port security (MAC limiting/sticky), IEEE 802.1X port authentication |
| MAC flooding (CAM table overflow) | Port security MAC limits, storm control |
| ARP spoofing / man-in-the-middle | Dynamic ARP Inspection with DHCP snooping, static ARP for critical devices |
| Rogue DHCP server | DHCP snooping with trusted ports |
| VLAN hopping (double tagging, switch spoofing) | Disable DTP-like negotiation, set explicit access/trunk modes, change native VLAN, prune VLANs |
| Rogue root bridge / STP manipulation | BPDU guard, root guard |
| Management plane compromise | Dedicated management VLAN, SSH/HTTPS only, SNMPv3, role-based access, disable unused services |
| Eavesdropping on the wire | MACsec (IEEE 802.1AE) for link-level encryption where supported; segment sensitive traffic |

Industrial context: segment networks into zones and conduits per IEC 62443. Apply defense in depth, and test security features against real-time protocol behavior since some features (for example, DHCP snooping or MAC limits) may interfere with devices that use fixed or multiple MAC addresses (for example, redundant or virtualized controllers).

---

### Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| No link | Cable fault, wrong cable category for speed, port disabled, PHY mismatch (fixed speed) | Check LEDs, `ethtool`, swap cable, TDR/cable test |
| Link up but slow, many late collisions | Duplex mismatch | Verify both ends have identical speed/duplex or autonegotiation |
| Rising CRC/FCS errors | EMI, damaged cable, overlong run, bad connector | Cable certifier, reroute away from drives, replace patch cords |
| Intermittent connectivity across a ring | Spanning tree or ring protocol reconvergence, link flapping | Examine logs for topology changes, stabilize links, review timers |
| Broadcast storm (high CPU, all LEDs flashing) | Layer 2 loop, faulty NIC, misconfigured protocol | Disconnect redundant links to isolate, enable storm control and loop protection, find loop with topology map |
| Devices unreachable after VLAN change | Missing VLAN on trunk, wrong PVID, tagged/untagged mismatch | Check VLAN membership on every hop, `show mac address-table` per VLAN |
| Multicast stream reaching all ports | IGMP snooping disabled or no querier | Enable snooping and querier, check group membership table |
| Unexpected flooding of unicast | MAC table overflow, asymmetric routing aging out entries | Check FDB size and aging, correct asymmetric paths |
| Jitter in real-time traffic | Best-effort bursts without QoS, low-priority blocking, oversubscribed uplink | Configure priorities, bandwidth planning, consider TSN features |

Common tools: protocol analyzers (Wireshark, with a TAP or mirror port), cable certifiers, SNMP monitoring, switch event logs, and traffic generators (for example, iPerf for throughput and latency testing).

---

### Design Guidelines for Industrial Ethernet

1. **Segment by function and risk.** Use VLANs and Layer 3 boundaries to keep control, safety-related, engineering, and enterprise traffic apart.
2. **Choose topology for the redundancy requirement.** Star or tree for simplicity and diagnostics, ring (MRP, DLR) or PRP/HSR where a single cable fault must not stop production.
3. **Size bandwidth with headroom.** Budget uplinks for the aggregate traffic of the cell plus monitoring and video, and avoid oversubscription on links shared by control traffic.
4. **Limit hop count for latency-critical paths** and calculate worst-case delay with blocking terms.
5. **Control multicast** with IGMP snooping and a querier, and verify behavior with the actual protocols in use.
6. **Harden the network**: disable unused ports and services, use authentication, secure management protocols, and keep firmware current under a change-management process.
7. **Standardize**: a single approved switch family, a naming scheme, an IP/VLAN plan, and configuration templates simplify spare parts and troubleshooting.
8. **Document and baseline**: store as-built topology, configurations, and healthy counters.
9. **Plan the migration to TSN** where deterministic convergence is expected: choose switches that support IEEE 802.1AS (time sync), 802.1Qbv (scheduled traffic), 802.1Qbu/802.3br (preemption), and 802.1CB (frame replication and elimination) if those features will be needed.

### Common Pitfalls

- Leaving all devices in the default VLAN with no segmentation.
- Mixing autonegotiation and fixed settings across a link, causing duplex mismatches.
- Letting an unmanaged switch be added to a managed redundant ring.
- Failing to set the spanning tree root bridge deliberately, so a random access switch becomes root.
- Enabling flow control (PAUSE) and creating unexpected head-of-line blocking.
- Assuming "Gigabit" means deterministic: bandwidth does not guarantee bounded latency.
- Overlooking switch table limits (MAC, VLAN, multicast) in large flat networks.
- Neglecting cable and connector quality, which appears as intermittent CRC errors rather than outright failure.
- Using more than one redundancy protocol on overlapping paths without a tested design.

**Conclusion**

Ethernet's frame format, MAC addressing, and learning-bridge forwarding model are simple and general, which is why they scale from office networks to machine control. Industrial use adds requirements that basic switching does not meet on its own: loop-free yet redundant topologies, segmentation, multicast control, bounded latency, and security. Mastery of the fundamentals (frame structure, FDB behavior, VLANs, spanning tree and ring protocols, QoS, and diagnostic counters) is the prerequisite for engineering reliable plant networks and for understanding how Time-Sensitive Networking extends standard Ethernet with synchronized time, scheduled transmission, frame preemption, and seamless redundancy.

**Related Topics**

- IEEE 802.1Q bridging details: VLAN stacking, MSTP, and FDB management
- IEEE 802.1AS (generalized Precision Time Protocol) and IEEE 1588 clock synchronization
- IEEE 802.1Qbv time-aware shaper and gate control lists
- IEEE 802.1Qbu / 802.3br frame preemption
- IEEE 802.1CB frame replication and elimination for reliability
- IEEE 802.1Qci per-stream filtering and policing
- PROFINET RT/IRT, EtherNet/IP CIP Sync, EtherCAT, and OPC UA PubSub over TSN
- MRP, DLR, PRP, and HSR redundancy design and commissioning
- IGMP snooping and multicast design for industrial protocols
- IEEE 802.1X, MACsec, and IEC 62443 network segmentation
- Network monitoring with SNMP, LLDP, and flow analysis
- Power over Ethernet (IEEE 802.3af/at/bt) in industrial deployments
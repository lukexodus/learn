## Quality of Service and Traffic Prioritization (802.1p, DSCP)


### Overview

Quality of Service (QoS) is the set of mechanisms that lets a network treat different traffic classes differently when resources such as link bandwidth, switch buffers, and forwarding capacity are contended. Standard Ethernet switching is best-effort: frames are queued first-in first-out, so a large file transfer or a broadcast storm can delay a time-critical control frame. Industrial networks carry mixed traffic (cyclic I/O, alarms, motion control, safety, time synchronization, HMI, historian, video, and IT traffic) and depend on bounded latency and jitter, so QoS is used to give the most critical classes precedence.

Two marking systems dominate. **IEEE 802.1p** carries a 3-bit Priority Code Point (PCP) in the Layer 2 VLAN tag. **DiffServ (RFC 2474, RFC 2475)** carries a 6-bit Differentiated Services Code Point (DSCP) in the Layer 3 IP header. Switches and routers classify frames using these markings (or ports, VLANs, and ACLs), place them in queues, and schedule those queues.

**Key Points**

- QoS does not create bandwidth. It decides who waits when a link is congested. On an uncongested link, QoS has no observable effect.
- Priority queuing reduces queueing delay for high classes but cannot remove the delay caused by a lower-priority frame already being transmitted (head-of-line blocking of up to one maximum-size frame).
- Markings are only meaningful within a trust domain. Every hop must agree on the marking-to-queue mapping, and untrusted edge ports must be re-marked or policed.
- 802.1p (Layer 2) is lost when frames cross a router unless the router maps it to DSCP. DSCP (Layer 3) survives routing but is not visible to a pure Layer 2 switch unless it is configured to inspect IP headers.
- QoS improves statistical behavior. It does not deliver hard determinism. Deterministic guarantees require time-aware mechanisms such as TSN (IEEE 802.1Qbv) or dedicated protocol scheduling (PROFINET IRT, EtherCAT).

---

### Why QoS Matters in Industrial Networks

#### Traffic Mix

| Traffic Class | Typical Characteristics | Sensitivity |
| --- | --- | --- |
| Motion control / IRT / TSN streams | Small frames, cycle 31.25 µs to 1 ms | Extreme latency and jitter |
| Cyclic I/O (EtherNet/IP implicit, PROFINET RT, EtherCAT, Sercos) | Small frames, cycle 1 to 100 ms | High latency and jitter, loss tolerance low |
| Functional safety (CIP Safety, PROFIsafe) | Small frames on top of the I/O transport | Loss and timing critical |
| Time synchronization (IEEE 1588 PTP) | Small, periodic | Very sensitive to queueing delay variation |
| Alarms and events | Sporadic, small | Moderate latency |
| Explicit messaging, HMI, SCADA polling | Request/response | Moderate |
| Video / voice | Continuous, delay sensitive | Moderate to high |
| Historian, file transfer, backups, firmware, patching | Bulk, TCP | Insensitive, but can starve others |
| Network management (SNMP, syslog) | Low volume | Low |

#### Sources of Delay

Delay on a store-and-forward switch hop is the sum of:

$$D_{hop} = D_{proc} + D_{queue} + D_{tx} + D_{prop}$$

- $D_{proc}$: forwarding lookup, typically microseconds.
- $D_{queue}$: waiting behind other frames, which is the component QoS controls.
- $D_{tx}$: serialization time, $D_{tx} = \frac{L_{bits}}{R}$.
- $D_{prop}$: signal propagation, about 5 µs per km on fiber or copper.

**Example:** Serialization of a maximum-size 1518-byte frame (plus 8 bytes preamble and 12 bytes interframe gap, 1538 bytes on the wire) at 100 Mbit/s:

$$D_{tx} = \frac{1538 \times 8}{100 \times 10^{6}} = 123.04\ \mu s$$

If a cyclic frame arrives just after such a bulk frame starts transmitting, it waits up to about 123 µs, even with strict priority. At 1 Gbit/s this drops to about 12.3 µs. Across 10 hops in a line topology, the worst-case blocking accumulates:

$$D_{block,total} \approx 10 \times 123\ \mu s = 1.23\ \text{ms at 100 Mbit/s}$$

This is why line topologies with many 100 Mbit/s hops are difficult for tight cycles, and why frame preemption (802.1Qbu) exists.

---

### Layer 2 Marking: IEEE 802.1Q VLAN Tag and 802.1p PCP

The 802.1Q tag inserts 4 bytes after the source MAC address:

| Field | Size | Description |
| --- | --- | --- |
| TPID | 16 bits | `0x8100` (C-tag) |
| PCP | 3 bits | Priority Code Point, values 0 to 7 |
| DEI | 1 bit | Drop Eligible Indicator (formerly CFI) |
| VID | 12 bits | VLAN identifier |

IEEE 802.1p was folded into 802.1Q (now 802.1Q-2022). The term "802.1p" colloquially means the PCP priority mechanism.

#### PCP Values and Traffic Types (IEEE 802.1Q Recommended Mapping)

| PCP | Acronym | Traffic Type (802.1Q Annex) |
| --- | --- | --- |
| 7 | NC | Network control |
| 6 | IC | Internetwork control (also used as "voice" in some older tables, see note) |
| 5 | VO | Voice (< 10 ms latency) |
| 4 | VI | Video (< 100 ms latency) |
| 3 | CA | Critical applications |
| 2 | EE | Excellent effort |
| 1 | BK | Background (lowest, treated as lower than best effort) |
| 0 | BE | Best effort (default) |

**Note:** PCP 1 is numerically higher than PCP 0 but is treated as a lower priority than PCP 0 in the default 802.1Q traffic-type mapping. The ordering 1 < 0 < 2 < 3 < 4 < 5 < 6 < 7 applies in the default priority-to-traffic-class mapping. Descriptions of PCP 6 and 7 vary between editions and vendors [Unverified: exact naming differs by document version].

#### Priority-Tagged Frames

A frame can carry a priority without belonging to a VLAN by setting VID = 0 (a priority tag). This lets endpoints such as PROFINET devices mark priority on a network where VLANs are not configured.

#### Mapping PCP to Egress Queues

A switch with $N$ egress queues maps eight priorities to $N$ traffic classes. The default 802.1Q table:

| Number of Queues | PCP to Queue Mapping (lowest queue to highest) |
| --- | --- |
| 1 | {0,1,2,3,4,5,6,7} |
| 2 | {0,1,2,3}, {4,5,6,7} |
| 3 | {0,1}, {2,3}, {4,5,6,7} |
| 4 | {1,2}, {0,3}, {4,5}, {6,7} |
| 8 | Each PCP has a dedicated queue |

Industrial switches commonly provide 4 or 8 queues per port.

#### Industrial Protocol Use of PCP

| Protocol | Default or Recommended PCP | Notes |
| --- | --- | --- |
| PROFINET RT (cyclic) | 6 | RT_CLASS_1 and 2 frames typically use priority 6 |
| PROFINET IRT | 6 (plus time-scheduled window) | Time-scheduled transmission takes precedence over PCP |
| PROFINET alarms, acyclic | 5 (high priority alarms) and lower for others | PROFINET specification defines the values [Unverified: verify against the current PROFINET spec] |
| IEC 61850 GOOSE and Sampled Values | 4 | IEC 61850-8-1 recommends priority 4 with a VLAN ID |
| IEEE 1588 / 802.1AS PTP | 7 or 6 (event messages) | Profile dependent |
| EtherCAT | Not VLAN-priority driven | Dedicated master and segment, not typically mixed |
| MRP (Media Redundancy Protocol) | High (network control) | Ring management frames must be prioritized to keep convergence times |

---

### Layer 3 Marking: DiffServ and DSCP

The IPv4 Type of Service byte (and IPv6 Traffic Class byte) is redefined by RFC 2474:



```
  0   1   2   3   4   5   6   7
+---+---+---+---+---+---+---+---+
|      DSCP (6 bits)    |  ECN  |
+---+---+---+---+---+---+---+---+
```

The 6-bit DSCP allows 64 codepoints. The older IP Precedence (RFC 791) used only the top 3 bits, and class-selector codepoints preserve backward compatibility.

#### Per-Hop Behaviors (PHB)

| PHB | DSCP Name | Binary | Decimal | Purpose |
| --- | --- | --- | --- | --- |
| Default (Best Effort) | DF / CS0 | `000000` | 0 | Standard forwarding |
| Class Selector | CS1 | `001000` | 8 | Scavenger / background (per RFC 4594) |
| Class Selector | CS2 | `010000` | 16 | OAM / network management |
| Class Selector | CS3 | `011000` | 24 | Signaling |
| Class Selector | CS4 | `100000` | 32 | Real-time interactive |
| Class Selector | CS5 | `101000` | 40 | Broadcast video |
| Class Selector | CS6 | `110000` | 48 | Network control (routing protocols) |
| Class Selector | CS7 | `111000` | 56 | Reserved |
| Expedited Forwarding (RFC 3246) | EF | `101110` | 46 | Low loss, low latency, low jitter |
| Assured Forwarding (RFC 2597) | AF11, AF12, AF13 | `001010`, `001100`, `001110` | 10, 12, 14 | Class 1, drop precedence low to high |
| Assured Forwarding | AF21, AF22, AF23 | `010010`, `010100`, `010110` | 18, 20, 22 | Class 2 |
| Assured Forwarding | AF31, AF32, AF33 | `011010`, `011100`, `011110` | 26, 28, 30 | Class 3 |
| Assured Forwarding | AF41, AF42, AF43 | `100010`, `100100`, `100110` | 34, 36, 38 | Class 4 |

AF codepoints follow the pattern:

$$DSCP_{AFxy} = 8x + 2y$$

where $x$ is the class (1 to 4) and $y$ is the drop precedence (1 to 3). **Example:** AF31 is $8 \times 3 + 2 \times 1 = 26$.

#### PHB Semantics

- **EF:** Traffic is served with a bounded, low queueing delay, typically through a strict-priority queue with a rate limiter (policer) so it cannot starve others.
- **AF:** Four independent classes, each with three drop precedences. Under congestion, higher drop-precedence packets are discarded first (through Weighted Random Early Detection, WRED).
- **CS:** Backward compatible with 3-bit IP precedence.
- **DF:** Default best-effort.

#### Industrial DSCP Use

| Protocol / Traffic | Common DSCP | Notes |
| --- | --- | --- |
| EtherNet/IP implicit (Class 1) I/O | DSCP 47 (Urgent), 43 (High), 31 (Scheduled), 27 (Low) selectable by CIP QoS Object | ODVA CIP specification defines defaults via the QoS Object (class `0x48`) [Unverified: confirm default values in the current ODVA volume] |
| EtherNet/IP explicit messaging | DSCP 27 (default in QoS Object), or as configured | Modifiable |
| CIP Safety | Follows the transport connection's QoS setting |  |
| PTP over UDP | CS6 or EF | Profile dependent |
| OPC UA | Application configurable, often AF31 or CS3 | OPC UA does not prescribe a DSCP |
| DNP3, IEC 60870-5-104, Modbus TCP | Site-defined, typically AF21 to AF31 | No protocol mandate |
| SNMP, syslog | CS2 | Management |
| Bulk transfer, updates | CS1 or DF | Scavenger class |

EtherNet/IP is the notable IP-based industrial protocol with formal DSCP control through the CIP QoS Object, where devices mark outgoing implicit I/O and explicit messaging with configurable DSCP values, and the 802.1p mapping can be enabled or disabled per device.

---

### Mapping Between 802.1p and DSCP

Since a frame may cross both Layer 2 and Layer 3 boundaries, a mapping is defined at each conversion point. A common design table:

| Traffic Class | 802.1p PCP | DSCP | Queue (8-queue port) |
| --- | --- | --- | --- |
| Network control (STP, MRP, routing) | 7 | CS7 or CS6 (56 / 48) | 7 (strict priority) |
| Time-critical cyclic control, PTP | 6 | EF (46) or CS5 | 6 (strict priority) |
| Safety and cyclic I/O | 5 | CS4 (32) or AF41 | 5 |
| Alarms and critical events | 4 | AF31 (26) | 4 |
| SCADA polling, explicit messaging | 3 | AF21 (18) | 3 |
| HMI, engineering | 2 | AF11 (10) | 2 |
| Best effort | 0 | DF (0) | 1 |
| Background, updates, backups | 1 | CS1 (8) | 0 |

This is an example design. It is not an industry standard, and actual assignments must match the protocols, vendor recommendations, and IT network policies in use. Cisco's, Rockwell's, Siemens', and ODVA's design guides each contain their own suggested tables.

**Default mapping heuristic:** A common conversion sets $DSCP \approx PCP \times 8$ (the class-selector relationship), and the reverse takes the top three DSCP bits as PCP:

$$PCP = \left\lfloor \frac{DSCP}{8} \right\rfloor$$

**Example:** DSCP 46 (EF) gives $\lfloor 46/8 \rfloor = 5$, so an EF-marked frame becomes PCP 5 by default. DSCP 26 (AF31) gives PCP 3.

---

### QoS Processing Pipeline in a Switch

```mermaid
flowchart LR
    A[Ingress Frame] --> B[Classification]
    B --> C[Trust Decision / Marking]
    C --> D[Policing and Metering]
    D --> E[Queue Mapping]
    E --> F[Congestion Management: Queues and Drop Policy]
    F --> G[Scheduling: SP / WRR / DWRR]
    G --> H[Shaping]
    H --> I[Egress Frame with Final Marking]
```

**Stages:**

1. **Classification:** Identify the traffic using port, VLAN, PCP, DSCP, EtherType, MAC or IP addresses, protocol, and TCP/UDP ports (through ACLs or class maps).
2. **Trust and marking:** Decide whether to accept incoming markings. On trusted ports (for example an uplink or an industrial controller), markings are preserved. On untrusted ports, markings are overwritten with a default or a value set by policy.
3. **Policing and metering:** Limit the rate of a class (single-rate or two-rate three-color markers, RFC 2697 and RFC 2698). Excess traffic is dropped or re-marked to a higher drop precedence.
4. **Queue mapping:** Map the final PCP/DSCP to one of the egress queues.
5. **Congestion management:** Queue depth limits and drop policies (tail drop, WRED).
6. **Scheduling:** Choose the next queue to transmit from.
7. **Shaping:** Smooth egress traffic to a configured rate to avoid bursts overwhelming downstream links.

---

### Queuing and Scheduling Algorithms

| Scheduler | Behavior | Strength | Risk |
| --- | --- | --- | --- |
| Strict Priority (SP) | A higher queue is always served first | Lowest latency for top class | Starves lower queues if the top class is overloaded |
| Weighted Round Robin (WRR) | Queues served in round-robin order, with the number of packets per round set by weight | Bandwidth sharing | Unfair with variable packet sizes |
| Deficit / Weighted Deficit Round Robin (DWRR / WDRR) | Round robin using byte credits (deficit counters) | Byte-accurate fairness | Higher delay than SP for the sensitive class |
| Weighted Fair Queuing (WFQ) | Approximates bitwise fair sharing by weight | Fine-grained fairness | Complexity |
| Combined SP + WRR/DWRR | SP for one or two critical queues, WRR for the rest | Common industrial choice | Requires policing of SP queues |
| Credit-Based Shaper (CBS, 802.1Qav) | Credit accumulates and depletes to limit burstiness for a class | Bounded latency for AVB/TSN streams | Requires stream reservation |
| Time-Aware Shaper (TAS, 802.1Qbv) | Gate control list opens and closes queues on a time schedule | Deterministic bounded latency | Needs synchronized time and a global schedule |

#### Strict Priority Example

Consider an egress port at 100 Mbit/s with queue 7 (control) and queue 0 (bulk). Bulk sends at full rate. A control frame of 100 bytes (wire size 120 bytes) arrives while a bulk frame is mid-transmission. The worst-case delay for the control frame is the remaining bulk frame serialization time (up to 123 µs) plus its own serialization:

$$D_{worst} \approx 123.04\ \mu s + \frac{120 \times 8}{100 \times 10^{6}} = 123.04 + 9.6 \approx 132.6\ \mu s$$

#### Weighted Sharing Example

Three queues with WRR weights 6:3:1 on a 100 Mbit/s port, all backlogged. Each class's guaranteed share:

$$B_i = R \cdot \frac{w_i}{\sum w}$$

which yields 60, 30, and 10 Mbit/s respectively. If a class is idle, its share is redistributed among the active classes.

#### Weighted Random Early Detection (WRED)

WRED drops packets probabilistically as the average queue length grows between a minimum threshold and a maximum threshold, with different thresholds per drop precedence. This signals TCP flows to slow down before tail drop occurs. It is beneficial for TCP-based bulk and supervisory traffic and irrelevant to UDP cyclic I/O, which does not react to drops.

---

### Trust Boundaries and Edge Policy

QoS markings are only useful if they cannot be abused. An unmanaged or compromised device that marks all its traffic as the highest priority can starve legitimate control traffic.

**Guidelines:**

- Define a **trust boundary** at the access layer. Trust markings only from known devices (PLCs, drives, managed I/O) and re-mark traffic from untrusted sources (laptops, IT equipment, guest ports) to best effort or scavenger.
- **Police** high-priority classes so a fault cannot flood the strict-priority queue.
- **Rate-limit or storm-control** broadcast and multicast on access ports.
- Ensure that a router or firewall at the OT/IT boundary either preserves, re-maps, or clears markings according to policy. IT networks may use different DSCP conventions, and unexpected markings can cause misclassification.

```mermaid
flowchart TD
    D1[PLC - trusted] -->|PCP/DSCP preserved| SW1{{Access Switch}}
    D2[Laptop - untrusted] -->|re-mark to DF / PCP 0| SW1
    D3[Drive - trusted] -->|PCP/DSCP preserved| SW1
    SW1 -->|trusted trunk| SW2{{Distribution Switch}}
    SW2 -->|map DSCP, filter unknown| FW{{Firewall / Router to IT}}
    FW --> IT[IT Network - own QoS policy]
```

---

### Configuration Examples

#### Cisco IOS-Style Switch (Modular QoS CLI Style)



```
! Enable QoS globally (platform dependent)
mls qos

! Classify EtherNet/IP implicit I/O and PTP
ip access-list extended ENIP-IO
 permit udp any any eq 2222
ip access-list extended PTP-EVT
 permit udp any any eq 319

class-map match-any CM-CONTROL
 match access-group name PTP-EVT
class-map match-any CM-IO
 match access-group name ENIP-IO
 match dscp 43 47

policy-map PM-ACCESS-IN
 class CM-CONTROL
  set dscp ef
 class CM-IO
  set dscp af41
 class class-default
  set dscp default

! Trusted port for a PLC, untrusted port for a laptop
interface GigabitEthernet1/0/1
 description PLC
 mls qos trust dscp
interface GigabitEthernet1/0/10
 description Engineering laptop
 service-policy input PM-ACCESS-IN
 no mls qos trust

! Egress: strict priority queue for the top class
interface GigabitEthernet1/0/24
 priority-queue out
```

Command names, queue models, and defaults differ significantly between Cisco IOS, IOS-XE, and industrial (IE) platforms. This example illustrates the concepts and is not directly portable to every device.

#### Linux Host: Marking and Queuing

```bash
# Mark outgoing OPC UA (TCP 4840) traffic as AF31 (DSCP 26)
sudo iptables -t mangle -A OUTPUT -p tcp --dport 4840 -j DSCP --set-dscp 26

# Mark PTP event messages as EF (DSCP 46)
sudo iptables -t mangle -A OUTPUT -p udp --dport 319 -j DSCP --set-dscp 46

# Map skb priority to 802.1p on a VLAN sub-interface (egress qos map)
sudo ip link add link eth0 name eth0.10 type vlan id 10 egress-qos-map 0:0 6:6
# skb priority 6 is transmitted with PCP 6

# Priority-aware queuing discipline with 4 bands
sudo tc qdisc add dev eth0 root handle 1: prio bands 4
```

**Python: Setting DSCP on a socket**

```python
import socket

DSCP_AF31 = 26
tos = DSCP_AF31 << 2          # DSCP occupies the upper 6 bits of the TOS byte

s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.IPPROTO_IP, socket.IP_TOS, tos)

# Linux only: set socket priority, which maps to 802.1p via the VLAN egress map
s.setsockopt(socket.SOL_SOCKET, socket.SO_PRIORITY, 5)

s.sendto(b"cyclic-data", ("192.168.10.20", 2222))
```

**Output:** Packets leave with the IP TOS byte `0x68` (DSCP 26 shifted left twice). A capture in Wireshark shows `Differentiated Services Codepoint: AF31 (26)` in the IP header. Actual behavior depends on the OS, network driver, and any intermediate device that re-marks the packet.

#### Verification with Wireshark

| Filter | Purpose |
| --- | --- |
| `ip.dsfield.dscp == 46` | Packets marked EF |
| `ip.dsfield.dscp >= 32` | High-priority DSCP classes |
| `vlan.priority == 6` | Frames with PCP 6 |
| `vlan.priority > 0` | Any prioritized tagged frame |
| `eth.type == 0x8892` | PROFINET frames |
| `ptp` | PTP messages |

---

### Interaction with Industrial Redundancy and Multicast

- **Ring redundancy (RSTP, MRP, HSR/PRP):** Control frames for redundancy protocols must be in a high-priority queue. If MRP test frames are delayed or dropped under congestion, a ring may falsely detect a break or delay its recovery.
- **Multicast:** Multicast streams (for example EtherNet/IP implicit I/O) use the same queues as their marking dictates. IGMP snooping confines the streams, and QoS then handles the remaining contention.
- **Bandwidth budgeting:** Aggregate the load of each priority class on the most contended links (usually uplinks and ring segments) and verify that the strict-priority classes, in total, remain well below link capacity.

**Example:** 50 I/O devices each producing a 100-byte frame every 2 ms (wire size 120 bytes) on a shared 100 Mbit/s uplink:

$$Load = 50 \times \frac{120 \times 8}{0.002} = 50 \times 480{,}000 = 24\ \text{Mbit/s}$$

This is 24% of link capacity, acceptable for a strict-priority class. At a 1 ms cycle, the same load reaches 48%, leaving little headroom and increasing queueing delay for the class itself.

---

### QoS Beyond Priority: TSN Mechanisms

Priority-based QoS gives statistical improvements. Time-Sensitive Networking (IEEE 802.1 TSN) adds mechanisms for bounded latency.

| Standard | Function |
| --- | --- |
| 802.1AS | Generalized Precise Time Protocol (gPTP) for network-wide time synchronization |
| 802.1Qbv | Time-Aware Shaper with gate control lists |
| 802.1Qbu / 802.3br | Frame preemption, so an express frame interrupts a preemptable frame |
| 802.1Qav | Credit-Based Shaper for reserved streams |
| 802.1Qci | Per-stream filtering and policing |
| 802.1CB | Frame Replication and Elimination for Reliability (FRER) |
| 802.1Qcc | Stream reservation and configuration model (centralized network configuration) |

Frame preemption reduces the blocking penalty. With preemption, the worst-case blocking is bounded by the minimum fragment size rather than the full frame. A preemptable frame is fragmented so an express frame waits for at most about 143 bytes on the wire (a 60-byte minimum fragment plus overhead) [Unverified: figure depends on the exact fragment and overhead accounting].

```mermaid
gantt
    title Time-Aware Shaper Cycle (Example 1 ms)
    dateFormat  X
    axisFormat %L
    section Gate Schedule
    Express / Cyclic window (queue 7) :a1, 0, 200
    Guard band                        :a2, 200, 220
    Best effort windows (queues 0-6)  :a3, 220, 1000
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Strict priority queuing with blocking">
<title>Strict Priority Egress Scheduling (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">Strict Priority Egress Scheduling (svg_diagram)</text>
<rect x="30" y="50" width="150" height="34" fill="#fadbd8" stroke="#c0392b" />
<text x="105" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Queue 7: Control (PCP 7)</text>
<rect x="30" y="96" width="150" height="34" fill="#fdebd0" stroke="#b9770e" />
<text x="105" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Queue 6: Cyclic I/O (PCP 6)</text>
<rect x="30" y="142" width="150" height="34" fill="#d5f5e3" stroke="#1e8449" />
<text x="105" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Queue 3: SCADA (PCP 3)</text>
<rect x="30" y="188" width="150" height="34" fill="#d6eaf8" stroke="#1f618d" />
<text x="105" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Queue 0: Bulk (PCP 0)</text>
<line x1="180" y1="67" x2="300" y2="135" stroke="#333" stroke-width="2" />
<line x1="180" y1="113" x2="300" y2="140" stroke="#333" stroke-width="2" />
<line x1="180" y1="159" x2="300" y2="145" stroke="#333" stroke-width="2" />
<line x1="180" y1="205" x2="300" y2="150" stroke="#333" stroke-width="2" />
<rect x="300" y="115" width="130" height="50" fill="#e8daef" stroke="#6c3483" />
<text x="365" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Scheduler</text>
<text x="365" y="153" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">highest non-empty first</text>
<line x1="430" y1="140" x2="540" y2="140" stroke="#333" stroke-width="3" />
<polygon points="540,133 556,140 540,147" fill="#333" />
<text x="500" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Egress link</text>
<text x="320" y="262" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Note: a frame already in transmission is never interrupted (without preemption)</text>
</svg>

---

### Design Methodology

1. **Inventory traffic.** List every flow with source, destination, protocol, packet size, rate, and latency and loss tolerance.
2. **Define classes.** Group flows into a small number of classes (4 to 6 is usually enough). More classes add complexity without benefit.
3. **Assign markings.** Choose PCP and DSCP values per class, aligned with protocol defaults (ODVA, PROFINET, IEC 61850) and IT policy.
4. **Define trust boundaries.** Decide which ports are trusted and where re-marking occurs.
5. **Map to queues and schedulers.** Use strict priority for the smallest, most critical classes (with policing) and weighted scheduling for the rest.
6. **Budget bandwidth and latency.** Compute the worst-case delay per class along the longest path, including per-hop blocking.
7. **Apply consistently.** Configure every switch and router on the path. A single hop with default QoS can undo the design.
8. **Validate under load.** Generate background congestion (for example with `iperf3`) while measuring cyclic I/O latency, jitter, and packet loss.
9. **Monitor.** Track queue drops, egress counters per queue, and policer statistics.

---

### Troubleshooting QoS

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Cyclic I/O timeouts only during bulk transfers | No QoS, or markings not mapped to a high queue | Per-queue counters, marking in capture at the receiver |
| Markings correct at source but absent at destination | A switch or router re-marks or clears them, or an untrusted port | Capture at each hop, trust configuration |
| PCP values lost after crossing a router | Routers strip the Layer 2 header | Map DSCP at the router and re-derive PCP on egress |
| No effect from QoS configuration | Link is not congested, or QoS is not enabled globally | Queue drop counters, global QoS state |
| Low-priority traffic starved | Strict-priority queue overloaded or unpoliced | Police the priority queue, review rate budget |
| High latency variation despite prioritization | Head-of-line blocking from large frames, many 100 Mbit/s hops | Increase link speed, limit frame size, consider frame preemption or TSN |
| VLAN priority not applied on host | Untagged traffic (no VLAN tag), so no PCP field exists | Use VLAN sub-interface or priority tagging (VID 0) |
| DSCP marks ignored by the switch | Switch classifies by PCP only, or trusts CoS not DSCP | Trust mode setting |
| Inconsistent behavior across vendors | Different default queue mappings and scheduler weights | Document and configure mappings explicitly on all devices |

#### Useful Measurement Commands

```bash
# Generate competing bulk load
iperf3 -c 192.168.10.30 -u -b 90M -t 60

# Latency and jitter measurement toward a device during load
ping -i 0.01 -c 1000 192.168.10.20
sudo tcpdump -i eth0 -vv -n 'ip[1] & 0xfc == 0xb8'   # matches EF (DSCP 46 = 0xB8 in the TOS byte)
```

---

### Best Practices Summary

1. Apply QoS end to end with a consistent marking and queue-mapping policy documented for every device.
2. Use a small number of well-defined classes. Reserve strict priority for the smallest, most critical classes and police them.
3. Set trust boundaries at the access layer. Do not trust markings from untrusted ports.
4. Use both 802.1p and DSCP where traffic crosses Layer 2 and Layer 3 boundaries, and configure the mapping explicitly.
5. Prioritize redundancy and network-control frames (MRP, RSTP, PTP) so protection mechanisms work under load.
6. Prefer higher link speeds (1 Gbit/s) on aggregation and ring links to reduce serialization and blocking delay.
7. Combine QoS with IGMP snooping, VLAN segmentation, and storm control. QoS alone does not prevent floods.
8. Validate with load testing and measure latency and jitter per class. Do not rely on configuration review alone.
9. Move to TSN mechanisms (802.1AS, 802.1Qbv) where bounded latency is required, as priority queuing offers no hard guarantees.
10. Verify protocol defaults with vendor documentation, since default markings and queue behavior vary by product and firmware.

**Conclusion**

Quality of Service in industrial networks arranges how frames compete for shared egress resources. 802.1p PCP provides a Layer 2 priority marking within VLAN tags, and DSCP provides a Layer 3 marking that survives routing. Effective designs classify traffic into a few well-defined classes, enforce trust boundaries, map markings consistently to egress queues, and use strict-priority scheduling with policing for the most critical traffic and weighted scheduling for the remainder. Priority queuing reduces but does not eliminate delay, because of head-of-line blocking and per-hop accumulation, so deterministic requirements call for TSN or protocol-specific scheduling. Defaults, queue counts, and command syntax differ across vendors and firmware versions and must be confirmed on the deployed equipment.

**Related Topics**

- Time-Sensitive Networking (802.1Qbv, 802.1Qbu, 802.1Qci)
- IEEE 1588 and 802.1AS Time Synchronization
- VLAN Design and 802.1Q Trunking
- IGMP Snooping and Multicast Traffic Engineering
- Storm Control and Broadcast Domain Design
- EtherNet/IP CIP QoS Object and Implicit I/O Configuration
- PROFINET RT and IRT Prioritization
- Ring Redundancy Protocols (RSTP, MRP, PRP, HSR) Timing
- Network Latency and Jitter Measurement
- Industrial Switch Buffer Architecture and Queue Tuning
## VLANs, Quality of Service, and Traffic Shaping


### Overview

Industrial Ethernet networks carry traffic with very different requirements on the same physical infrastructure: cyclic control data with tight latency and jitter limits, alarms and events, engineering and diagnostic sessions, video, historian uploads, and office IT traffic. Three complementary mechanisms keep these flows from interfering with each other:

1. **VLANs (IEEE 802.1Q)** partition a switched network into separate logical broadcast domains, which limits the blast radius of broadcast storms and misconfigurations and supports IEC 62443 zone segmentation.
2. **Quality of Service (QoS)** classifies, marks, queues, and schedules traffic so that time-critical frames are served ahead of bulk traffic when links are congested.
3. **Traffic shaping and policing** control the rate and burstiness of traffic, so that no single source can monopolize a link or overflow downstream buffers. Time-Sensitive Networking (TSN) extends these tools with credit-based shaping (IEEE 802.1Qav), time-aware shaping (IEEE 802.1Qbv), and per-stream filtering and policing (IEEE 802.1Qci).

**Key Points**

- A VLAN is a Layer 2 broadcast domain. Communication between VLANs requires a Layer 3 device (router or Layer 3 switch), which is also the natural enforcement point for access control lists (ACLs) and firewalls.
- QoS does not create bandwidth. It decides who waits when a queue builds up. If a link is not congested, QoS has little visible effect, and if it is persistently oversubscribed, QoS only decides which traffic suffers.
- Priority is carried at Layer 2 by the 3-bit **PCP** field of the 802.1Q tag and at Layer 3 by the 6-bit **DSCP** field of the IP header. Marking is only meaningful if every hop honors it, so a trust boundary must be defined.
- Policing drops or re-marks excess traffic. Shaping delays excess traffic by buffering it. Both are based on token-bucket style rate limiters.
- Behavior and defaults vary by switch vendor and firmware. Configuration examples in this document use generic syntax.

---

### VLAN Fundamentals

#### Purpose in Industrial Networks

| Goal | How VLANs help |
| --- | --- |
| Broadcast containment | Each VLAN is a separate broadcast domain, so ARP, DCP, and discovery floods stay local |
| Functional separation | Control, HMI/SCADA, engineering, video, voice, and guest traffic are isolated |
| Security zoning | VLANs map to IEC 62443 zones, with inter-zone traffic forced through a controlled conduit |
| Fault isolation | A loop or faulty NIC floods only its own VLAN |
| Operational flexibility | Devices can be moved logically without recabling |

VLANs are not a security boundary on their own. They reduce exposure, but strong isolation requires Layer 3 filtering, authentication, and hardened switch configuration.

#### The 802.1Q Tag

The 4-byte tag follows the source MAC address:

| Field | Bits | Description |
| --- | --- | --- |
| TPID | 16 | 0x8100 for a customer VLAN tag (0x88A8 for an 802.1ad service tag) |
| PCP | 3 | Priority Code Point, values 0 to 7 |
| DEI | 1 | Drop Eligible Indicator, marks frames that may be discarded first under congestion |
| VID | 12 | VLAN identifier, usable range 1 to 4094 (0 means priority-tagged with no VLAN, 4095 is reserved) |

Adding the tag grows the maximum frame from 1518 to 1522 bytes. Devices that do not support tags (some legacy field devices) must connect to access ports.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 200" width="800" height="200" font-family="Arial, sans-serif" font-size="12">
<text x="400" y="22" text-anchor="middle" font-weight="bold" font-size="15">802.1Q Tag Structure (svg_diagram)</text>
<rect x="40" y="50" width="320" height="60" fill="#ffe0b2" stroke="#e65100" />
<text x="200" y="76" text-anchor="middle" font-weight="bold">TPID</text>
<text x="200" y="94" text-anchor="middle">16 bits (0x8100)</text>
<rect x="360" y="50" width="120" height="60" fill="#bbdefb" stroke="#0d47a1" />
<text x="420" y="76" text-anchor="middle" font-weight="bold">PCP</text>
<text x="420" y="94" text-anchor="middle">3 bits</text>
<rect x="480" y="50" width="40" height="60" fill="#c8e6c9" stroke="#1b5e20" />
<text x="500" y="76" text-anchor="middle" font-weight="bold">DEI</text>
<text x="500" y="94" text-anchor="middle">1 bit</text>
<rect x="520" y="50" width="240" height="60" fill="#d1c4e9" stroke="#4527a0" />
<text x="640" y="76" text-anchor="middle" font-weight="bold">VID</text>
<text x="640" y="94" text-anchor="middle">12 bits (1 to 4094)</text>
<text x="400" y="150" text-anchor="middle" fill="#555">TCI (Tag Control Information) = PCP + DEI + VID = 16 bits</text>
<line x1="360" y1="125" x2="760" y2="125" stroke="#333" />
</svg>

#### Port Types and Frame Handling

| Port mode | Ingress behavior | Egress behavior |
| --- | --- | --- |
| Access | Untagged frames are assigned the port VLAN ID (PVID); tagged frames are usually dropped or accepted only for the PVID | Frames leave untagged |
| Trunk | Tagged frames are accepted for allowed VLANs; untagged frames use the native VLAN if enabled | Frames leave tagged, except the native VLAN if it is configured as untagged |
| Hybrid | Per-VLAN choice of tagged or untagged membership | Per-VLAN choice |

Design rules:

- Allow only the required VLANs on each trunk (VLAN pruning), because unneeded VLANs expand broadcast domains and attack surface.
- Do not use VLAN 1 for production traffic, and use an unused VLAN as the native VLAN or disable untagged traffic on trunks. [Unverified] Vendor defaults differ.
- Disable dynamic trunk negotiation on edge ports and set every port mode explicitly.
- Keep a dedicated management VLAN, separate from process traffic.

#### VLAN Types by Assignment Method

| Method | Description | Industrial note |
| --- | --- | --- |
| Port-based (static) | VLAN follows the switch port | Most common and most predictable |
| MAC-based | VLAN assigned by source MAC | Useful for roaming devices, but a spoofable identifier |
| Protocol-based | VLAN by EtherType | Rare |
| Dynamic via IEEE 802.1X | RADIUS returns the VLAN at authentication | Requires supplicants, which many field devices lack, so MAC authentication bypass is often used as a fallback |
| Voice/data auxiliary VLAN | Separate VLAN for IP phones | Mostly office areas |

#### VLAN Registration and Related Features

- **MVRP (IEEE 802.1ak, in 802.1Q)** can propagate VLAN membership dynamically. Many industrial designs prefer static configuration for predictability and security.
- **Private VLANs / port isolation** prevent devices in the same subnet from talking to each other directly (they can reach only an uplink or gateway), which limits lateral movement.
- **QinQ (IEEE 802.1ad)** stacks a service tag (S-tag) around the customer tag (C-tag). It is mostly a carrier technology but is occasionally used to carry multiple plant VLAN sets across a shared backbone.
- **MSTP (IEEE 802.1s)** maps groups of VLANs to spanning tree instances so that redundant links can be used for different VLAN sets.

#### Inter-VLAN Routing

Traffic between VLANs passes through a Layer 3 interface, typically a **switched virtual interface (SVI)** on a Layer 3 switch, or a router-on-a-stick sub-interface. Each VLAN maps to one IP subnet.

```mermaid
flowchart TD
    CORE["Layer 3 Core / Distribution Switch (SVIs, ACLs, firewall conduit)"]
    CORE -- "Trunk: VLANs 10, 20, 30, 99" --> CELL1["Cell Switch A"]
    CORE -- "Trunk: VLANs 10, 20, 40, 99" --> CELL2["Cell Switch B"]
    CELL1 -- "Access VLAN 10" --> PLC1["PLC + Remote I/O (VLAN 10 Control)"]
    CELL1 -- "Access VLAN 20" --> HMI1["HMI Panel (VLAN 20)"]
    CELL1 -- "Access VLAN 30" --> ENG1["Engineering Laptop (VLAN 30)"]
    CELL2 -- "Access VLAN 10" --> DRV["Drive Controller (VLAN 10 Control)"]
    CELL2 -- "Access VLAN 40" --> CAM["Vision Camera (VLAN 40)"]
```

#### Example VLAN Plan

| VLAN ID | Name | Subnet | Contents | Notes |
| --- | --- | --- | --- | --- |
| 10 | CONTROL | 10.10.10.0/24 | PLCs, remote I/O, drives | Highest priority; minimal routing out |
| 20 | HMI_SCADA | 10.10.20.0/24 | HMI panels, SCADA servers | Read/write to control through ACLs |
| 30 | ENGINEERING | 10.10.30.0/24 | Programming stations | Access controlled and logged |
| 40 | VISION_VIDEO | 10.10.40.0/24 | Cameras | Bandwidth-heavy; isolated from control |
| 50 | SAFETY | 10.10.50.0/24 | Safety controllers (PROFIsafe, CIP Safety) | Strictly limited membership |
| 90 | DMZ_LINK | 10.10.90.0/30 | Link to industrial DMZ firewall | Conduit to the IT zone |
| 99 | MGMT | 10.10.99.0/24 | Switch management | Only reachable from jump host |

Illustrative configuration in a generic CLI style (vendor syntax differs):



```
vlan 10
 name CONTROL
vlan 20
 name HMI_SCADA
vlan 99
 name MGMT
!
interface ethernet 1/1
 description PLC-01
 switchport mode access
 switchport access vlan 10
 spanning-tree edge
!
interface ethernet 1/24
 description UPLINK-TO-DIST
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 10,20,30,99
!
interface vlan 10
 ip address 10.10.10.1 255.255.255.0
 ip access-group CONTROL_IN in
```

#### Industrial Protocol Considerations for VLANs

- **PROFINET** RT and IRT use Layer 2 frames (EtherType 0x8892) and rely on VLAN priority 6 for RT class traffic. DCP discovery uses multicast, so IO controller and IO devices generally share one VLAN and subnet. PROFINET devices are normally configured on access ports, because many do not process tagged frames except where specified.
- **EtherNet/IP** uses IP unicast and multicast (implicit I/O over UDP port 2222) plus TCP port 44818 for explicit messaging, so it can be routed. Multicast is usually contained with IGMP snooping. Routing across VLANs requires a TTL setting above 1 in the producing devices and multicast routing support on the Layer 3 device.
- **EtherCAT** typically runs on its own isolated segment, because the master processes frames on the fly and the segment is usually not shared with other traffic.
- **OPC UA client/server** runs over TCP and routes freely, while OPC UA PubSub over UDP multicast needs the same multicast handling as EtherNet/IP.
- **Redundant PLCs and virtualized controllers** can present multiple or moving MAC addresses, which can conflict with port-security MAC limits.

---

### Quality of Service Fundamentals

#### The QoS Pipeline

QoS processing on a switch follows a sequence of stages:

```mermaid
flowchart LR
    A["Ingress: Trust decision"] --> B["Classification (PCP, DSCP, ACL, port, EtherType)"]
    B --> C["Marking / Remarking (PCP, DSCP, DEI)"]
    C --> D["Policing / Metering (token bucket)"]
    D --> E["Queue mapping (traffic class)"]
    E --> F["Congestion management (buffers, drop profiles)"]
    F --> G["Scheduling (strict priority, WRR, DRR, TSN shapers)"]
    G --> H["Egress shaping and transmission"]
```

1. **Trust and classification**: decide whether the incoming marking is believed, and map the frame to a traffic class by PCP, DSCP, ACL match (for example, source, destination, UDP port), or EtherType.
2. **Marking**: set or rewrite PCP, DSCP, and DEI so that downstream devices treat the traffic consistently.
3. **Metering and policing**: measure the rate against a profile and drop, re-mark, or pass nonconforming traffic.
4. **Queuing**: place the frame in one of the egress port's hardware queues (typically 4 or 8).
5. **Congestion management**: tail drop or weighted random early detection (WRED) when buffers fill.
6. **Scheduling and shaping**: select which queue transmits next and optionally limit its rate or timing.

#### Trust Boundaries

A **trust boundary** is the point in the network where markings start being believed. Untrusted edge ports should re-classify (or overwrite) markings with values set by switch policy, so that a misconfigured or malicious device cannot claim top priority. Typical industrial practice:

- Trust the markings of known infrastructure ports (uplinks between managed switches).
- On device-facing ports, classify by switch policy (port, ACL, protocol) and overwrite PCP and DSCP, unless the device is known to mark correctly (for example, a PROFINET IO controller).
- Re-mark at Layer 3 boundaries, because PCP exists only inside the 802.1Q tag and does not survive routing, while DSCP is preserved across routers.

#### Layer 2 Priority: PCP

IEEE 802.1Q defines how eight PCP values map onto a smaller number of traffic classes, depending on how many queues a port supports. A commonly cited default mapping for 8 queues keeps each priority in its own queue, while with fewer queues several priorities are merged.

| PCP | Traditional name (802.1Q) | Typical industrial use |
| --- | --- | --- |
| 7 | Network control | Routing protocol and spanning tree traffic |
| 6 | Internetwork control | PROFINET RT cyclic data, PTP, TSN scheduled streams (site policy) |
| 5 | Voice | Time-critical or low-latency data (site policy) |
| 4 | Video | Controlled load, video streaming (site policy) |
| 3 | Critical applications | Alarms, safety-related acyclic data (site policy) |
| 2 | Excellent effort | Transactional SCADA traffic |
| 0 | Best effort | Default, general traffic |
| 1 | Background | Bulk transfers, backups, firmware downloads |

Note the non-obvious ordering: PCP 1 (Background) ranks lower than PCP 0 (Best effort) in IEEE 802.1Q. The industrial assignments in the third column are conventions and must be confirmed in each protocol specification and the plant QoS policy.

#### Layer 3 Priority: DSCP

The IP header carries a 6-bit **Differentiated Services Code Point** in the upper bits of the former ToS byte. Standard per-hop behaviors (PHBs):

| PHB | DSCP (decimal) | DSCP (binary) | Intended behavior |
| --- | --- | --- | --- |
| Default (DF / CS0) | 0 | 000000 | Best effort |
| Class Selector CS1 to CS7 | 8, 16, 24, 32, 40, 48, 56 | xxx000 | Backward compatible with IP precedence |
| Expedited Forwarding (EF) | 46 | 101110 | Low loss, low latency, low jitter |
| Assured Forwarding AFxy | x = class 1 to 4, y = drop precedence 1 to 3 | xxxyy0 | Four classes with three drop precedences each |

AF code points: AF11 = 10, AF12 = 12, AF13 = 14, AF21 = 18, AF22 = 20, AF23 = 22, AF31 = 26, AF32 = 28, AF33 = 30, AF41 = 34, AF42 = 36, AF43 = 38. The numeric value is:

$$DSCP_{AF} = 8x + 2y$$

where $x$ is the class and $y$ is the drop precedence. The ToS byte value is the DSCP shifted left by two bits, so EF appears as 0xB8.

Industrial examples (site policy, confirm with the vendor and organization guidance):

- EtherNet/IP: ODVA guidance for CIP traffic recommends DSCP values by message type (for example, scheduled, high-priority, and explicit messaging traffic have distinct markings). [Unverified] Confirm exact values in the current ODVA EtherNet/IP QoS guidance.
- PROFINET RT is carried at Layer 2 with PCP 6, so DSCP does not apply unless the traffic is routed as RT_Class_UDP. [Unverified] Check the PROFINET specification.
- OPC UA PubSub over UDP can be marked with DSCP chosen by plant policy (for example, EF or an AF class for time-critical writers).

#### Mapping Between PCP and DSCP

When a frame crosses between a tagged Layer 2 domain and a routed Layer 3 domain, the Layer 3 switch maps between the two. A simple policy table:

| Traffic type | PCP | DSCP | Egress queue |
| --- | --- | --- | --- |
| Network control, PTP | 7 | CS7 or CS6 (56 or 48) | Q7 (strict priority) |
| Real-time control (cyclic I/O) | 6 | EF (46) or CS5 (40) | Q6 (strict priority or shaped) |
| Alarms, safety-related acyclic | 4 | AF41 (34) | Q4 |
| SCADA / transactional | 3 | AF31 (26) | Q3 |
| HMI, engineering | 2 | AF21 (18) | Q2 |
| Best effort | 0 | DF (0) | Q0 |
| Bulk, backup | 1 | CS1 (8) | Q1 |

#### Queue Scheduling Disciplines

| Scheduler | Behavior | Strength | Weakness |
| --- | --- | --- | --- |
| FIFO | Single queue | Simple | No differentiation |
| Strict priority (SP) | Highest non-empty queue is always served first | Lowest latency for the top class | Can starve lower queues if high-priority traffic is not limited |
| Weighted round robin (WRR) | Queues visited cyclically, each served by a packet count proportional to its weight | Fair share, simple | Unfair with variable packet sizes |
| Deficit round robin (DRR) | Byte-based credits ("deficit counter") per queue | Fairness regardless of packet size | Slightly more latency for small packets |
| Weighted fair queuing (WFQ) | Approximates bit-by-bit fair service per weight | Close to ideal fairness | More complex hardware |
| Hybrid (SP + WRR/DRR) | Strict priority for the top queue(s), weighted sharing for the rest | Practical industrial default | Requires limiting the SP queue |

Under DRR, a queue with weight $w_i$ and total weight $W = \sum_j w_j$ on a link of rate $R$ receives a guaranteed minimum bandwidth when all queues are backlogged:

$$B_i = R \cdot \frac{w_i}{W}$$

**Example**

A 100 Mb/s port with a hybrid scheduler: Q6 is strict priority, and Q4, Q2, and Q0 share the remaining capacity with weights 4, 2, and 1. If Q6 carries 10 Mb/s, 90 Mb/s remains for weighted sharing, giving:

$$B_4 = 90 \times \frac{4}{7} \approx 51.4\ \text{Mb/s},\quad B_2 = 90 \times \frac{2}{7} \approx 25.7\ \text{Mb/s},\quad B_0 = 90 \times \frac{1}{7} \approx 12.9\ \text{Mb/s}$$

These are minimum guaranteed shares under full backlog, and an idle queue's share is redistributed to the others.

#### Congestion Management and Buffers

- **Tail drop**: when a queue is full, newly arriving frames are discarded. Simple, but synchronizes TCP flows.
- **WRED**: starts dropping probabilistically as the average queue length grows, with different thresholds per drop precedence. This acts on TCP-based traffic, not on real-time UDP.
- **Buffer allocation**: static per-queue buffers give isolation, while shared pools give efficiency. Industrial switches often favor small, isolated buffers for the real-time queue to bound queuing delay.
- **Queue delay bound**: a queue of depth $Q$ bytes draining at rate $R$ adds at most:

$$t_{queue,max} = \frac{8\,Q}{R}$$

For example, a 64 kB queue on a 100 Mb/s link can add up to about 5.2 ms of delay, which is why deep buffers on the real-time class are undesirable.

#### Worst-Case Blocking and Latency

Even the highest priority frame can wait for one lower-priority frame that has already started transmission, because Ethernet transmission is non-preemptive. The blocking time of a maximum-size frame (1518 bytes + 8 preamble + 12 IFG = 1538 bytes) on a link of rate $R$ is:

$$t_{block} = \frac{8 \times 1538}{R}$$

| Link speed | Blocking time |
| --- | --- |
| 10 Mb/s | 1.23 ms |
| 100 Mb/s | 123 µs |
| 1 Gb/s | 12.3 µs |
| 10 Gb/s | 1.23 µs |

An upper bound for the latency of a high-priority frame through $n$ hops, with $m_i$ other high-priority frames possibly queued ahead at hop $i$ (each of size $L_{hp}$), is:

$$t_{worst} \le \sum_{i=1}^{n}\left(\frac{8\,L_{hp}}{R_i} + t_{proc,i} + t_{block,i} + m_i\,\frac{8\,L_{hp}}{R_i} + t_{prop,i}\right)$$

**Example**

The following script evaluates the model for a 100-byte (on-wire) control frame crossing 4 hops at 100 Mb/s with 3 µs processing per switch, 50 m links, and up to 3 competing high-priority frames at each hop. The values are illustrative.

```python
R = 100e6
L_HP = 100                       # bytes on wire, high-priority frame
L_MAX = 1538                     # bytes on wire, max-size best-effort frame
T_PROC = 3e-6                    # s per switch
T_PROP = 50 * 5e-9               # s per 50 m link
HOPS = 4

t_ser = 8 * L_HP / R
t_block = 8 * L_MAX / R

def worst(hops, competing):
    return hops * (t_ser + T_PROC + t_block + competing * t_ser + T_PROP)

best = HOPS * (t_ser + T_PROC + T_PROP)
print(f"Best case (idle network)     : {best*1e6:7.1f} us")
for m in (0, 1, 3):
    print(f"Worst case, {m} competing HP : {worst(HOPS, m)*1e6:7.1f} us")
```

**Output**



```
Best case (idle network)     :    45.0 us
Worst case, 0 competing HP :   537.1 us
Worst case, 1 competing HP :   569.1 us
Worst case, 3 competing HP :   633.1 us
```

**Conclusion**

At 100 Mb/s, the lower-priority blocking frame (123 µs per hop) dominates the worst case, outweighing the effect of competing high-priority frames. This is the central reason that priority-based QoS alone cannot guarantee microsecond-class latency across several hops and that TSN introduces frame preemption and scheduled transmission. Using faster links on shared paths reduces blocking proportionally.

---

### Policing and Shaping

#### Token Bucket Model

Most rate limiters use a **token bucket** characterized by a committed information rate (CIR, in bits per second) and a burst size (CBS, in bytes). Tokens accumulate at rate CIR up to a maximum of CBS. A frame of $L$ bytes conforms if at least $L$ tokens are available, which are then consumed.

The traffic that can pass over any interval $t$ is bounded by:

$$A(t) \le \sigma + \rho\,t$$

where $\rho$ is the token rate (CIR) and $\sigma$ is the bucket depth (burst tolerance). This **arrival curve** is the basis of network calculus delay bounds.

#### Policing Versus Shaping

| Aspect | Policing | Shaping |
| --- | --- | --- |
| Action on excess | Drop or re-mark immediately | Buffer and delay until conforming |
| Buffering | None (or minimal) | Requires queue memory |
| Effect on traffic | Can create bursts and losses | Smooths traffic and adds delay |
| Typical location | Ingress | Egress |
| Typical use | Protect the network from misbehaving sources, enforce service contracts | Match a downstream rate, smooth bursts to protect a slower link or a latency-sensitive queue |

#### Meters

| Meter | Standard | Description |
| --- | --- | --- |
| Single-rate two-color | Basic token bucket | Conform or exceed |
| srTCM (single rate three color marker) | RFC 2697 | CIR with CBS and EBS (excess burst); colors green, yellow, red |
| trTCM (two rate three color marker) | RFC 2698 | CIR/CBS and PIR/PBS (peak rate); green, yellow, red |
| MEF bandwidth profiles | MEF 10.x | Carrier Ethernet usage with CIR/EIR |

Color-aware actions: green frames pass unchanged, yellow frames are re-marked (for example, with higher drop precedence or DEI = 1), and red frames are dropped.

**Example**

The following Python model implements a token bucket with burst tolerance and shows how bursts are accepted or rejected (policing) or delayed (shaping). It is a conceptual model, not a switch implementation.

```python
class TokenBucket:
    def __init__(self, rate_bps, burst_bytes):
        self.rate = rate_bps / 8.0        # bytes per second
        self.cap = burst_bytes
        self.tokens = burst_bytes
        self.t = 0.0

    def _refill(self, now):
        self.tokens = min(self.cap, self.tokens + (now - self.t) * self.rate)
        self.t = now

    def police(self, now, size):
        self._refill(now)
        if self.tokens >= size:
            self.tokens -= size
            return "pass"
        return "drop"

    def shape(self, now, size):
        """Return the time at which the frame may be sent."""
        self._refill(now)
        if self.tokens >= size:
            self.tokens -= size
            return now
        wait = (size - self.tokens) / self.rate
        self.tokens = 0.0
        self.t = now + wait
        return now + wait

# 1 Mb/s committed rate, 3000-byte burst, frames of 1000 bytes arriving at 0 ms
arrivals = [(0.0, 1000)] * 6

p = TokenBucket(1_000_000, 3000)
print("Policing :", [p.police(t, s) for t, s in arrivals])

s = TokenBucket(1_000_000, 3000)
print("Shaping  :", [round(s.shape(t, sz) * 1000, 1) for t, sz in arrivals], "ms")
```

**Output**



```
Policing : ['pass', 'pass', 'pass', 'drop', 'drop', 'drop']
Shaping  : [0.0, 0.0, 0.0, 8.0, 16.0, 24.0] ms
```

**Conclusion**

Policing passes the burst that fits in the bucket (three frames) and discards the rest, while shaping sends the same three frames immediately and spaces the remaining frames at the committed rate of 125,000 bytes/s (1000 bytes every 8 ms). Shaping preserves the data at the cost of added delay and buffer memory.

#### Practical Rate-Limiting Uses in Industrial Networks

- **Storm control**: limit broadcast, multicast, and unknown-unicast traffic per port (for example, a small percentage of link rate) to contain loops or faulty NICs. Careful thresholds are needed because protocols such as PROFINET DCP and multicast I/O legitimately produce bursts.
- **Ingress policing of untrusted ports**: cap engineering or camera traffic so it cannot crowd out control traffic on shared uplinks.
- **Egress shaping toward slow links**: shape to the contracted rate when connecting to a WAN or wireless bridge with lower capacity than the switch port.
- **Control-plane policing**: protect the switch CPU from excessive ARP, SNMP, or BPDU traffic.

---

### Time-Sensitive Networking Shapers

TSN is a set of IEEE 802.1 and 802.3 standards that add bounded-latency capabilities to Ethernet. The shapers below extend the classical QoS toolbox. Each requires hardware support in switches and end stations.

| Standard | Name | Function |
| --- | --- | --- |
| IEEE 802.1AS | Generalized Precision Time Protocol (gPTP) | Network-wide time synchronization, prerequisite for time-aware scheduling |
| IEEE 802.1Qav | Credit-Based Shaper (CBS) | Spreads bursts of reserved streams according to an idle slope |
| IEEE 802.1Qbv | Time-Aware Shaper (TAS) | Opens and closes queue gates according to a cyclic schedule |
| IEEE 802.1Qbu / 802.3br | Frame preemption | Lets express frames interrupt preemptable frames at fragment boundaries |
| IEEE 802.1Qch | Cyclic Queuing and Forwarding (CQF) | Simple bounded-latency forwarding using two alternating queues |
| IEEE 802.1Qcr | Asynchronous Traffic Shaping (ATS) | Per-flow shaping without network-wide time synchronization |
| IEEE 802.1Qci | Per-Stream Filtering and Policing (PSFP) | Stream gates, meters, and filters for ingress protection |
| IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) | Seamless redundancy by duplicate transmission over disjoint paths |
| IEEE 802.1Qcc | Stream Reservation Protocol enhancements and configuration | Centralized or distributed configuration of TSN streams |

#### Credit-Based Shaper (IEEE 802.1Qav)

CBS gives each shaped class a credit counter. Credit increases at the **idle slope** while the class has frames waiting but is not transmitting, and decreases at the **send slope** while it transmits. A frame may start only when credit is zero or positive. The relationship is:

$$sendSlope = idleSlope - R$$

where $R$ is the port transmission rate. The class bandwidth fraction is:

$$\frac{idleSlope}{R}$$

With a reserved fraction $f = idleSlope/R$, the class is limited to $f$ of the link in the long run, which spreads its transmissions and reduces downstream burstiness. CBS was designed for audio/video bridging (AVB) and is used in TSN for lower-rate periodic streams with latency in the milliseconds range. It does not give the sub-100 µs bounds of time-aware scheduling.

#### Time-Aware Shaper (IEEE 802.1Qbv)

TAS associates each egress queue with a **gate**, which is either open (the queue may transmit) or closed. A **gate control list (GCL)** defines the gate states over a repeating **cycle** of length $T_{cycle}$, with entries of the form (gate states, time interval). Synchronized clocks across all devices (via IEEE 802.1AS) make the schedule consistent network-wide.

```mermaid
gantt
    dateFormat  X
    axisFormat  %L
    title Example 1 ms cycle on one egress port (time in microseconds)
    section Q7 critical stream
    Gate open       :a1, 0, 100
    section Q0 to Q6 other classes
    Gate closed     :b1, 0, 100
    Gate open       :b2, 150, 1000
    section Guard band
    Guard band      :c1, 100, 150
```

A typical GCL logic:

1. **Scheduled window**: only the high-priority queue's gate is open, and all other gates are closed, so scheduled frames meet no interference.
2. **Guard band**: before the scheduled window, lower-priority gates close early enough that no frame in progress can overrun into the scheduled window. The guard band must cover the transmission time of a maximum-size frame:

$$t_{guard} \ge \frac{8\,(L_{max} + 20)}{R}$$

3. **Best-effort window**: remaining gates open, and the other classes use the leftover time.

When frame preemption is enabled, the guard band shrinks to the time needed to finish a fragment, which is about the minimum fragment size of 64 bytes plus overhead (roughly 12 µs at 100 Mb/s for a 123-byte guard, [Unverified] depending on the preemption implementation).

**Example**

The script computes the guard band and the best-effort capacity left in a 1 ms cycle on a 1 Gb/s port with a 100 µs scheduled window, with and without preemption. The values are illustrative.

```python
R = 1e9
CYCLE = 1e-3
WINDOW = 100e-6
L_MAX_WIRE = 1538            # bytes incl. preamble and IFG
L_FRAG = 143                 # bytes: approximate fragment + overhead (illustrative)

guard_np = 8 * L_MAX_WIRE / R
guard_p = 8 * L_FRAG / R
for name, g in (("no preemption", guard_np), ("with preemption", guard_p)):
    be = CYCLE - WINDOW - g
    print(f"{name:16s} guard {g*1e6:5.1f} us, best-effort time {be*1e6:6.1f} us "
          f"({be/CYCLE*100:4.1f}% of cycle)")
```

**Output**



```
no preemption    guard  12.3 us, best-effort time  887.7 us (88.8% of cycle)
with preemption  guard   1.1 us, best-effort time  898.9 us (89.9% of cycle)
```

**Conclusion**

On a 1 Gb/s link the guard band is small, so the cost of the scheduled window is dominated by the window itself. On a 100 Mb/s link the same guard band is 123 µs, which would consume most of a short cycle, so preemption or a longer cycle is needed. The exact figures depend on switch implementation.

#### Frame Preemption (IEEE 802.1Qbu and 802.3br)

Frames are divided into **express** and **preemptable** classes. An express frame can interrupt a preemptable frame at a fragment boundary. The preempted frame resumes later and is reassembled at the receiver. Fragments (except the last) must be at least 60 bytes, and the remainder must be at least 64 bytes to be preempted [Unverified], so the minimum frame of a preemptable class is about 124 bytes. Both link partners must support and negotiate preemption (using LLDP-based verification) before it is enabled on a link. The blocking time seen by express traffic drops from a full frame time to roughly the time needed to finish the current fragment.

#### Cyclic Queuing and Forwarding (IEEE 802.1Qch)

CQF uses two queues that alternate between receiving and transmitting every cycle interval $T_{cqf}$ on synchronized clocks. Frames received during one interval are sent in the next. The end-to-end latency over $h$ hops is bounded by:

$$(h-1)\,T_{cqf} + d_{min} \le t \le (h+1)\,T_{cqf} + d_{max}$$

where $d_{min}$ and $d_{max}$ are the minimum and maximum per-hop delays other than queuing. CQF is simpler to configure than a full per-port GCL because the bound depends only on the hop count and the cycle length.

#### Asynchronous Traffic Shaping (IEEE 802.1Qcr)

ATS reshapes each flow at each hop using a token-bucket-like eligibility time computed per stream, without requiring network-wide time synchronization. It provides bounded latency for flows with known arrival curves and is intended for networks with mixed periodic and sporadic traffic or where scheduling every device is impractical.

#### Per-Stream Filtering and Policing (IEEE 802.1Qci)

PSFP protects the schedule from misbehaving talkers using three components: **stream filters** (match a stream by identifier), **stream gates** (time-based open/closed), and **flow meters** (rate/burst limit with color marking). Frames outside the contract are dropped, so a faulty device cannot disrupt scheduled traffic for others.

#### Comparing the Mechanisms

| Mechanism | Needs time sync | Latency bound | Configuration effort | Best for |
| --- | --- | --- | --- | --- |
| Strict priority only | No | Weak (blocking and queuing) | Low | Soft real-time, small networks |
| CBS (802.1Qav) | gPTP for stream timing (recommended) | Moderate (ms class) | Medium | Audio/video, relaxed periodic data |
| TAS (802.1Qbv) | Yes | Tight (µs class) | High (global schedule) | Motion control, isochronous I/O |
| CQF (802.1Qch) | Yes | Cycle-dependent | Low to medium | Uniform periodic traffic |
| ATS (802.1Qcr) | No | Per-flow bounds | Medium | Mixed periodic/sporadic, large networks |
| Preemption (802.1Qbu) | No | Reduces blocking | Low (per link) | Any express/best-effort mix |

---

### Industrial QoS Design Methodology

1. **Inventory traffic.** List every flow with source, destination, protocol, period, payload size, and latency/jitter tolerance. Classify flows into a small number of classes (for example, 4 to 6).
2. **Define classes and mappings.** Assign PCP, DSCP, and queue per class and document the mapping in a single plant-wide QoS policy.
3. **Define trust boundaries.** Trust infrastructure links; classify and re-mark at device-facing ports and at Layer 3 boundaries.
4. **Segment with VLANs.** Place classes with similar requirements in the same VLAN where it simplifies marking, and keep video, bulk, and engineering traffic separate from control.
5. **Budget bandwidth.** Compute worst-case load per link and per class, and keep real-time traffic well below link capacity (a common guideline is 30% to 50% utilization for the control class [Inference], not a standard limit).
6. **Calculate latency.** Use the blocking and queuing model per hop, or network calculus tools, and compare with the application's cycle time and watchdog.
7. **Select mechanisms.** Use strict priority with policing for soft real-time. Add preemption where blocking is the problem. Use TAS, CQF, or ATS where bounded microsecond-class latency is required.
8. **Police the edge.** Apply storm control and ingress rate limits to protect the shared core.
9. **Validate.** Measure latency and jitter with timestamping traffic generators under worst-case background load, and test failover paths since redundancy changes path length.
10. **Monitor and document.** Track queue drops, per-class counters, and utilization, and record configurations as part of change management.

#### Bandwidth Budget Example

The script estimates the per-link load of a cell with periodic control flows. Overhead per frame is 38 bytes (preamble + SFD 8, header 14, FCS 4, IFG 12), plus 4 bytes if tagged. Values are illustrative.

```python
OVERHEAD = 8 + 14 + 4 + 12 + 4    # tagged frame overhead, bytes

flows = [
    # name, payload bytes, period in ms, count
    ("Cyclic I/O", 60, 2.0, 24),
    ("Drive sync", 100, 1.0, 4),
    ("HMI polling", 200, 100.0, 6),
    ("Diagnostics", 400, 500.0, 24),
]

total = 0.0
for name, payload, period_ms, n in flows:
    frame_bits = (max(payload, 46) + OVERHEAD) * 8
    bps = frame_bits * (1000.0 / period_ms) * n
    total += bps
    print(f"{name:12s} {bps/1e6:6.3f} Mb/s")
print(f"Total        {total/1e6:6.3f} Mb/s  ({total/100e6*100:.1f}% of 100 Mb/s)")
```

**Output**



```
Cyclic I/O     6.480 Mb/s
Drive sync     3.456 Mb/s
HMI polling    0.101 Mb/s
Diagnostics    0.083 Mb/s
Total         10.120 Mb/s
```

The total of about 10.1 Mb/s is roughly 10% of a 100 Mb/s link (the script's last line reports the exact percentage). The per-class check is what matters: the cyclic and drive-sync classes are about 9.9 Mb/s combined, which fits comfortably within a 30% to 50% guideline, but a 24-device cell on a shared 100 Mb/s uplink with video added would need a separate analysis.

---

### Example Switch Configuration

An illustrative QoS configuration in a generic CLI style (command names are vendor-specific):



```
! Class maps by PCP / DSCP
class-map CONTROL   match pcp 6
class-map ALARMS    match pcp 4
class-map SCADA     match pcp 3
class-map BULK      match pcp 1

! Edge policy: overwrite markings on a camera port
policy-map CAMERA_IN
 class default
  set pcp 1
  set dscp cs1
  police cir 20000000 burst 64000 exceed-action drop

! Egress queue scheduling on an uplink
interface ethernet 1/24
 qos trust pcp
 queue 6 scheduler strict-priority
 queue 4 scheduler drr weight 4
 queue 3 scheduler drr weight 2
 queue 0 scheduler drr weight 1
 queue 1 scheduler drr weight 1
 storm-control broadcast level 1.0
 storm-control multicast level 5.0

! Edge port toward a camera
interface ethernet 1/10
 qos trust none
 service-policy input CAMERA_IN
```

Verification commands (names vary): show the PCP-to-queue map, per-queue counters and drops, policer conformance statistics, and the VLAN membership per port. A baseline of these counters under normal load should be recorded at commissioning.

Linux host-side examples for marking and shaping, applicable to edge gateways and test generators (behavior depends on kernel and driver versions):

```bash
# Create a VLAN sub-interface and map socket priority to PCP
ip link add link eth0 name eth0.10 type vlan id 10 egress-qos-map 0:0 6:6
# Mark traffic from an application with DSCP EF using nftables
nft add table inet mangle
nft add chain inet mangle output '{ type route hook output priority mangle; }'
nft add rule inet mangle output udp dport 4840 ip dscp set ef
# Token bucket filter shaping to 50 Mbit/s with a 32 kB burst
tc qdisc add dev eth0.10 root tbf rate 50mbit burst 32kb latency 5ms
# Inspect
tc -s qdisc show dev eth0.10
```

---

### Verification and Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| Control traffic jitter under load | Missing priority mapping, best-effort blocking, oversubscribed uplink | Check PCP/DSCP preservation at each hop, per-queue counters, add preemption or TSN shaping |
| Priority lost after routing | PCP does not cross Layer 3 boundaries | Map DSCP to PCP on the routed egress, verify trust settings |
| Real-time queue starving others | Strict priority without rate limiting | Police or shape the strict-priority class, use hybrid scheduling |
| Devices cannot communicate within a VLAN | VLAN missing on a trunk, wrong PVID, tagged/untagged mismatch | Verify VLAN membership and port modes on every hop |
| Devices cannot communicate across VLANs | Missing SVI, wrong gateway, ACL blocking | Check routing table, default gateways, ACL hit counters |
| Multicast reaches all ports | IGMP snooping disabled, no querier | Enable snooping and a querier per VLAN |
| Broadcast storms | Loop or faulty NIC | Enable storm control, loop protection, and locate the loop |
| Drops on the shaped class | Burst larger than bucket, shaper rate below demand | Increase burst allowance or rate, review the traffic profile |
| TSN schedule violations | Clock synchronization error, wrong GCL offsets, talker not aligned | Check gPTP offset and path delay, validate GCL entries, enable 802.1Qci counters |
| Mark values differ end-to-end | Intermediate device re-marks, untrusted port overwrites | Capture packets at several points and compare PCP/DSCP |

Measurement guidance: use hardware timestamping tools (a TAP or a test generator with nanosecond timestamps) for latency and jitter, because software timestamps on general-purpose hosts add noise. Test with realistic background load, including maximum-size frames of the lowest priority, because worst-case blocking is only visible under those conditions.

---

### Security Considerations

- Apply VLAN hardening: explicit port modes, a non-default native VLAN or none, VLAN pruning, disabled unused ports, and BPDU/root guard on edge ports.
- Defend against **VLAN hopping**: double tagging works against trunks whose native VLAN equals an attacker-accessible access VLAN, and switch spoofing works when dynamic trunking is left enabled.
- Do not let QoS become an attack surface. Untrusted ports must not be allowed to claim high priority, because a rogue device could starve control traffic.
- Policing and storm control are also denial-of-service mitigations.
- Map VLANs to IEC 62443 zones, and force inter-zone traffic through a firewall or Layer 3 conduit with logging.
- In TSN networks, use PSFP to limit damage from compromised or faulty talkers, and protect the gPTP time source because a manipulated clock can break scheduled traffic.

---

### Common Pitfalls

- Assuming QoS markings are honored end-to-end without verifying every hop and trust boundary.
- Giving too many flows the highest priority, which defeats prioritization and can starve other classes.
- Using strict priority for a class with uncontrolled rate.
- Forgetting that PCP exists only in tagged frames and that routing removes it.
- Leaving large, deep buffers on real-time queues, which adds latency instead of absorbing bursts.
- Treating VLANs as a complete security solution.
- Configuring storm-control thresholds so low that legitimate multicast bursts (for example, device discovery or I/O multicast) are dropped.
- Enabling 802.3x PAUSE on links that carry real-time traffic, which can cause head-of-line blocking.
- Deploying TAS schedules without verified time synchronization and without policing talkers.
- Forgetting the effect of redundancy: after a ring failure, traffic takes a longer path and the latency budget must still hold.

**Conclusion**

VLANs, QoS, and traffic shaping together turn a shared Ethernet infrastructure into a network that can carry control, safety-related, video, and enterprise traffic side by side. VLANs provide segmentation and broadcast containment, classification and queuing provide relative priority, and policing and shaping bound the load that each source can place on the network. Classical priority-based QoS reduces average delay but cannot eliminate blocking by non-preemptable frames, so deterministic applications add frame preemption, credit-based and time-aware shaping, cyclic queuing, asynchronous shaping, and per-stream policing from the TSN toolbox. A sound design starts from a traffic inventory, enforces trust boundaries, budgets bandwidth and latency per hop, and verifies the result with measurements under worst-case load.

**Related Topics**

- IEEE 802.1AS gPTP and clock synchronization accuracy
- IEEE 802.1Qbv gate control list synthesis and scheduling algorithms
- IEEE 802.1Qcc configuration models (fully centralized, distributed, hybrid)
- IEEE 802.1CB FRER and PRP/HSR seamless redundancy
- Network calculus for worst-case delay and backlog bounds
- PROFINET RT/IRT and TSN-based PROFINET, EtherNet/IP and CIP Sync, OPC UA PubSub over TSN
- IGMP snooping, MLD snooping, and multicast design for industrial protocols
- DSCP and PCP policy design, and Layer 3 QoS with WRED
- IEC 62443 zones and conduits, industrial DMZ design
- IEEE 802.1X, MACsec, and port-based network access control
- Switch buffer architecture and queue-depth sizing
- 5G and wireless TSN integration for mobile industrial devices
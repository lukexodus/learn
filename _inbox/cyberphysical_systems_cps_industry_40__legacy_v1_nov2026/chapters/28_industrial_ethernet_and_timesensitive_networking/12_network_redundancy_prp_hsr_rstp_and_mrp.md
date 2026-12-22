## Network Redundancy: PRP, HSR, RSTP, and MRP


### Overview

**Network redundancy** is the provision of alternative paths, equipment, or both, so that a single failure of a link or switch does not interrupt communication between control devices. In Cyber-Physical Systems (CPS) and Industry 4.0, a network outage can stop a production line, trip a protection function, or drive a motion axis into a fault state. Redundancy therefore has to be engineered against the *application's* tolerance for interruption, not only against the network's average availability.

The four protocols in this topic fall into two families:

| Family | Protocols | How a failure is handled | Frame loss on failure |
| --- | --- | --- | --- |
| **Reconfiguration-based** | RSTP, MRP | The network detects the fault, then unblocks a previously blocked path | Yes, during the recovery time |
| **Seamless (parallel transmission)** | PRP, HSR | Every frame is sent over two independent paths, and the receiver discards the duplicate | None for a single fault (recovery time is zero) |

The two families also differ in cost. Reconfiguration protocols use ordinary switch hardware and add no per-frame overhead, but they lose frames while recovering. Seamless protocols lose nothing, but they need special end nodes or edge devices and consume more bandwidth.

### Foundational Concepts

#### Failure Model and Terminology

- **Single-fault tolerance:** all four protocols are designed to survive one failure (a link, a port, or a switch/node). A second, overlapping failure may partition the network.
- **Failure detection time ($T_{detect}$):** the time from the fault to the moment the protocol recognizes it.
- **Reconfiguration time ($T_{reconf}$):** the time to activate the alternative path and update forwarding state, such as flushing MAC address tables.
- **Recovery time:** the interval during which frames can be lost, $T_{rec} = T_{detect} + T_{reconf}$.
- **Silent failure:** a failure that the application does not notice because redundancy masks it. This is a major operational risk with seamless protocols, because the network keeps working until the second fault occurs.

#### Matching Recovery Time to the Application

A redundancy scheme is suitable only when the recovery time is shorter than the application's tolerance for missing data:

$$T_{rec} < T_{tol}$$

For cyclic real-time communication, the tolerance is usually the connection's watchdog (supervision) interval, $T_{tol} = N_{wd} \cdot T_{cycle}$, where $N_{wd}$ is the number of consecutive missed cycles allowed.

**Example**

A cyclic I/O connection runs with a 4 ms cycle and tolerates 3 missed cycles, so $T_{tol} = 12\ \text{ms}$.

- An MRP ring configured for the 200 ms recovery class would exceed this budget, so the connection would be aborted and re-established after a failure.
- An MRP ring configured for a 10 ms class could fit in principle, if all devices support that class.
- PRP or HSR would be unaffected, with $T_{rec} = 0$.

#### Availability Mathematics

For two independent paths with individual unavailability $q$, the redundant pair is unavailable only when both fail:

$$U_{red} = q^2 \qquad A_{red} = 1 - q^2$$

For a ring of $N$ links, where each link has unavailability $q$, service is lost only when at least two links are down. For small $q$:

$$U_{ring} \approx \binom{N}{2} q^2$$

This ignores node failures and the recovery time of the protocol. [Inference: real rings are also exposed to common-cause failures such as power loss, cable damage in one duct, or a software defect shared by all switches, which these formulas do not capture.]

**Example**

- A single path with $q = 5\times10^{-4}$ has $8766 \times 5\times10^{-4} \approx 4.38$ hours of downtime per year.
- Two independent paths give $q^2 = 2.5\times10^{-7}$, which is about 7.9 seconds per year.
- A ring of 20 links with $q = 10^{-4}$ per link gives $\binom{20}{2}\cdot 10^{-8} = 1.9\times10^{-6}$, about 60 seconds per year, before adding recovery-time losses.

#### Node and Device Vocabulary

| Term | Meaning |
| --- | --- |
| **SAN** | Singly Attached Node: a standard Ethernet device with one port |
| **DANP** | Doubly Attached Node implementing PRP: two ports, one to each of two LANs |
| **DANH** | Doubly Attached Node implementing HSR: two ring ports with built-in forwarding |
| **LRE** | Link Redundancy Entity: the sublayer in a DANP/DANH that duplicates outgoing frames, discards duplicates on reception, and manages supervision |
| **RedBox** | Redundancy Box: connects one or more SANs to a PRP or HSR network on their behalf |
| **VDAN** | Virtual Doubly Attached Node: a SAN that appears as a DAN because it sits behind a RedBox |
| **QuadBox** | A four-port HSR device that couples two HSR rings |

### Standards Landscape

| Protocol | Standard | Layer | Topology | Typical recovery | Frame loss |
| --- | --- | --- | --- | --- | --- |
| RSTP | IEEE 802.1D-2004, incorporated in IEEE 802.1Q | 2 | Any meshed topology (ring is common) | Tens of ms to several seconds, implementation-dependent | Yes |
| MRP | IEC 62439-2 | 2 | Ring (and ring coupling) | 500, 200, 30, or 10 ms classes | Yes |
| PRP | IEC 62439-3 (Clause 4) | 2 | Two independent parallel LANs | 0 | No |
| HSR | IEC 62439-3 (Clause 5) | 2 | Ring of DANHs, rings of rings via QuadBoxes | 0 | No |

IEC 62439 is the "Industrial communication networks – High availability automation networks" series. Part 1 is general, Part 2 covers MRP, and Part 3 covers PRP and HSR. Further parts define other protocols such as the Cross-network Redundancy Protocol and the Beacon, Distributed, and Ring-based redundancy protocols. [Unverified: part numbers and edition years should be confirmed against the current IEC catalogue.]

### RSTP: Rapid Spanning Tree Protocol

#### Spanning Tree Refresher

A **spanning tree protocol** removes loops from a bridged Layer 2 network by logically blocking redundant ports, so that exactly one active path exists between any two bridges. Ethernet frames carry no hop limit, so a loop would circulate broadcast frames indefinitely and cause a broadcast storm. Blocked ports are the "spare" paths that become active when a failure occurs.

**RSTP** (IEEE 802.1D-2004, now part of IEEE 802.1Q) keeps the classic spanning tree's loop-free tree but replaces timer-driven transitions with a **handshake-driven** mechanism. This lets ports move to forwarding quickly on point-to-point full-duplex links.

#### Bridge Identifier and Root Election

Every bridge has an 8-byte Bridge ID. It consists of a 4-bit priority, a 12-bit system ID extension (a VLAN or MST instance identifier), and the 6-byte MAC address. Priority is configured in steps of 4096 (0 to 61440, default 32768). The bridge with the numerically **lowest** Bridge ID becomes the **root bridge**.

The root should be chosen deliberately, for example the most central, most reliable switch. Otherwise the oldest or lowest-MAC switch can become root by accident, and traffic then takes suboptimal paths.

#### Port Roles and States

| Role | Description | State when stable |
| --- | --- | --- |
| **Root** | Best path toward the root bridge (one per non-root bridge) | Forwarding |
| **Designated** | Best path away from the root for that segment | Forwarding |
| **Alternate** | Backup path to the root through another bridge | Discarding |
| **Backup** | Redundant connection to a segment the same bridge already serves (shared media) | Discarding |
| **Disabled** | Not participating | Discarding |

RSTP has three port states: **Discarding** (replaces the legacy Disabled, Blocking, and Listening states), **Learning**, and **Forwarding**.

```mermaid
stateDiagram-v2
    [*] --> Discarding
    Discarding --> Learning: Port selected as Root or Designated and sync or timer complete
    Learning --> Forwarding: MAC learning complete and agreement received
    Forwarding --> Discarding: Role change to Alternate or Backup or Disabled
    Learning --> Discarding: Role change to Alternate or Backup
```

#### Path Cost and Role Selection

The root path cost is the sum of port costs along the path to the root. The IEEE 802.1D-2004 recommended "long" path cost for a link of speed $R$ (in Mb/s) is:

$$C = \frac{2\times10^{7}}{R}$$

| Link speed | Long cost (802.1D-2004) | Short cost (legacy 802.1D-1998) |
| --- | --- | --- |
| 10 Mb/s | 2,000,000 | 100 |
| 100 Mb/s | 200,000 | 19 |
| 1 Gb/s | 20,000 | 4 |
| 10 Gb/s | 2,000 | 2 |

All bridges in a domain must use the same cost method, or paths can be selected inconsistently. Ties are broken in this order: lowest root path cost, lowest designated Bridge ID, lowest designated Port ID, lowest local Port ID.

**Example**

A five-switch ring (SW1 to SW5) runs at 1 Gb/s, so each link costs 20,000. SW1 has the lowest Bridge ID and is the root.

| Switch | Root path cost | Root port toward |
| --- | --- | --- |
| SW1 | 0 | (root) |
| SW2 | 20,000 | SW1 |
| SW3 | 40,000 | SW2 |
| SW5 | 20,000 | SW1 |
| SW4 | 40,000 | SW5 |

On the SW3–SW4 link, both ends advertise a root path cost of 40,000. The tie breaks on the lower Bridge ID. If SW3 has the lower ID, SW3's port is designated and forwarding, and SW4's port on that link becomes the **alternate** port and discards traffic. The ring is therefore cut logically at the SW3–SW4 link.

#### BPDUs

RSTP bridges exchange **Bridge Protocol Data Units (BPDUs)** sent to the reserved multicast address `01-80-C2-00-00-00` and encapsulated in LLC with SAP `0x42` rather than an EtherType. RSTP BPDUs use protocol version 2. Each designated port sends a BPDU every **Hello Time** (default 2 s), and the BPDU carries the sender's view of the root, its path cost, and flags for port role, proposal, agreement, learning, forwarding, and topology change.

#### Rapid Transition (Proposal/Agreement)

1. A port becoming designated sends a BPDU with the **Proposal** flag set.
2. The receiving bridge puts its non-edge designated ports into discarding (the **sync** operation). This guarantees that no loop can form when the new link starts forwarding.
3. The receiving bridge sets its port as root port and replies with an **Agreement** flag.
4. The proposing port moves to forwarding immediately.
5. The receiving bridge repeats the handshake on its own downstream ports, so the change propagates hop by hop.

The handshake is only available on **point-to-point (full-duplex) links**. Half-duplex or shared links fall back to the timer-driven Learning and Forwarding behavior, governed by the Forward Delay (default 15 s).

#### Failure Detection

| Fault type | Detection | Typical consequence |
| --- | --- | --- |
| Direct link failure (loss of carrier) | Immediate, from the physical layer | Alternate port can take over quickly |
| Indirect or unidirectional failure (for example, a media converter hides the fault) | Three missed BPDUs, $T_{detect}=3\,T_{hello}$ = 6 s with default Hello Time | Several seconds of interruption |

#### Edge Ports and Protection Features

- **Edge port (PortFast):** a port connected only to an end device. It moves to forwarding immediately and does not generate topology changes. If a BPDU arrives, the port loses its edge status.
- **BPDU guard:** shuts down an edge port that receives a BPDU, which prevents rogue switches.
- **Root guard:** prevents a port from becoming a root port, which stops an unauthorized switch from claiming the root role.
- **Loop guard:** guards against loops caused by loss of BPDUs on non-designated ports.

BPDU guard, root guard, and loop guard are widely implemented, but the exact names and behavior are vendor-specific.

#### Convergence Behavior and Limits

- RSTP convergence is not bounded by a standard-defined worst case. It depends on topology, implementation, link types, and the number of bridges that must complete the handshake. [Unverified: sub-second to roughly 1–2 s is commonly reported for small industrial rings in hardware implementations, and single-digit seconds in worse cases.]
- The protocol assumes a maximum **bridge diameter** (default 7, tied to Max Age of 20 s). Larger rings need timer tuning, and vendors specify their own maximum ring sizes.
- During reconfiguration, a topology change flushes MAC address tables, which causes temporary flooding of unicast traffic.
- RSTP is **not deterministic**, so it suits non-critical backbones, engineering, and supervisory traffic more than hard real-time cyclic control.

**Related variants:** MSTP (IEEE 802.1s) runs multiple spanning tree instances, so different VLANs can use different active topologies and links are used more efficiently.

#### Configuration Parameters

| Parameter | Purpose | Typical practice |
| --- | --- | --- |
| Bridge priority | Selects the root | Set the core switch lowest, a backup root second lowest |
| Port path cost | Influences role selection | Keep the default, or fix it consistently |
| Admin edge | Marks end-device ports | Enable on all end-device ports |
| Link type | Point-to-point or shared | Point-to-point on all full-duplex links |
| Hello Time, Max Age, Forward Delay | Timers | Keep defaults unless the ring is large |
| TxHoldCount | Limits BPDU rate per port | Default is normally adequate |
| BPDU guard / root guard | Protection | Enable on edge and downstream ports |

**Example (Linux bridge with the `mstpd` daemon)**

```bash
# Kernel STP alone implements only legacy 802.1D. RSTP needs a user-space daemon such as mstpd.
ip link add name br0 type bridge stp_state 1
ip link set eth0 master br0
ip link set eth1 master br0
ip link set eth2 master br0
ip link set br0 up

mstpctl setforcevers br0 rstp
mstpctl settreeprio br0 0 1           # priority = 1 x 4096 = 4096, preferred root
mstpctl setportadminedge br0 eth2 yes # eth2 faces an end device
mstpctl showbridge br0
mstpctl showport br0
```

[Unverified: `mstpctl` command syntax and the interaction with the kernel bridge differ between `mstpd` versions and distributions.]

### MRP: Media Redundancy Protocol

#### Principle

**MRP** (IEC 62439-2) is a ring-only redundancy protocol designed for industrial automation and used as the standard media redundancy mechanism of PROFINET. It is deliberately simpler than RSTP: one device, the **Media Redundancy Manager (MRM)**, supervises the ring and decides which port is blocked.

| Role | Function |
| --- | --- |
| **MRM** | Sends test frames around the ring, blocks one of its two ring ports for normal data while the ring is intact, and unblocks it when the ring opens |
| **MRC** (Media Redundancy Client) | Forwards frames on both ring ports, and reports link changes to the MRM |
| **MRA** (Media Redundancy Auto-Manager) | Negotiates the manager role automatically among candidates by priority. [Unverified: availability depends on the MRP edition] |
| **MIM / MIC** | Interconnection Manager / Client, used to couple two MRP rings or to join a ring to another network |

#### Operation

1. In normal operation, the MRM blocks data frames on its secondary ring port. The ring is logically a line, so no loop exists.
2. The MRM sends **MRP_Test** frames out of both ring ports at a configured interval. In a healthy ring each test frame arrives at the other port after passing through all clients. The test frames themselves are not blocked at the secondary port.
3. When a client detects a link failure, it sends an **MRP_LinkDown** frame (link change) toward the MRM through its remaining ring port. This gives faster detection than waiting for test frames to time out.
4. If test frames fail to return within the configured number of intervals, or a link-down message arrives, the MRM declares the ring open.
5. The MRM unblocks its secondary port and sends an **MRP_TopologyChange** frame. Clients flush their MAC address tables so frames follow the new path immediately.
6. When the failed link recovers, the MRM sees test frames again, blocks the secondary port, and sends another topology change.

```mermaid
sequenceDiagram
    participant MRM as MRM
    participant C1 as MRC 1
    participant C2 as MRC 2
    participant C3 as MRC 3
    Note over MRM: Primary port forwards, secondary port blocks data frames
    MRM->>C1: MRP_Test on primary ring port
    C1->>C2: Forwarded
    C2->>C3: Forwarded
    C3->>MRM: Arrives on secondary ring port
    Note over C2,C3: Link between MRC 2 and MRC 3 fails
    C2->>MRM: MRP_LinkDown via intact ring port
    C3->>MRM: MRP_LinkDown via intact ring port
    Note over MRM: Ring declared open
    MRM->>MRM: Unblock secondary port and flush MAC table
    MRM->>C1: MRP_TopologyChange
    MRM->>C3: MRP_TopologyChange
    Note over MRM,C3: Traffic flows through both halves of the former ring
```

MRP frames use EtherType `0x88E3`. They are sent to reserved multicast addresses in the `01-15-4E-00-00-xx` range. [Unverified: the exact assignment of addresses to frame types should be confirmed in IEC 62439-2.]

#### Recovery Time Classes

IEC 62439-2 defines maximum recovery times of **500 ms, 200 ms, 30 ms, and 10 ms**. The faster classes need shorter test intervals, hardware support, and generally smaller rings. [Unverified: the maximum ring size per class is commonly cited as up to 50 devices for the 200 ms class, and should be checked against the standard and device documentation.]

Conceptually, the recovery time is the sum of detection and reconfiguration:

$$T_{rec} \approx T_{detect} + T_{unblock} + T_{flush}$$

where, for failures detected by test frames, $T_{detect} \approx N_{miss}\cdot T_{test}$ (the number of missed test intervals times the interval). Link-change messages from clients usually shorten $T_{detect}$ to the propagation of one message.

#### Characteristics

- **Deterministic and bounded:** the recovery class is a design parameter, unlike RSTP.
- **Ring only:** a mesh or tree is not supported. Multiple rings are coupled using MRP Interconnection.
- **No spanning tree on ring ports:** RSTP must be disabled on MRP ring ports, and the two protocols must not be active on the same ring.
- **Frames are lost during recovery**, so applications must tolerate the recovery interval. PROFINET also offers planned-duplication mechanisms (such as MRPD, built on its IRT mechanisms) for bumpless redundancy, but those are PROFINET-specific and not part of MRP. [Unverified: confirm terminology in current PROFINET specifications.]

#### Configuration Parameters

| Parameter | Purpose |
| --- | --- |
| MRP domain (name/UUID) | Identifies the ring; all members must agree |
| Role | Manager, client, or auto-manager |
| Ring port 1 and ring port 2 | The two physical ports in the ring |
| Recovery profile | 500, 200, 30, or 10 ms |
| Interconnection role and ID | For coupling rings |

#### Failure Behavior

| Failure | Result |
| --- | --- |
| Link failure inside ring | MRM opens the ring, with frame loss until reconfiguration completes |
| Client node failure | Ring is cut at the node, the rest remains connected through the unblocked secondary port, and the failed node's own traffic is lost |
| MRM failure | The ring has no blocked port, but no loop forms because the former manager no longer forwards. With an auto-manager, another candidate may take over. [Unverified] |
| Two managers in one ring (misconfiguration) | Undefined behavior, with a risk of loops or storms |

### PRP: Parallel Redundancy Protocol

#### Principle

**PRP** (IEC 62439-3, Clause 4) provides **zero recovery time** by operating **two completely independent LANs**, called LAN A and LAN B, in parallel. Each DANP is attached to both LANs. The LRE in the sender duplicates every frame and transmits one copy on each LAN. The LRE in the receiver accepts the first copy to arrive and discards the second.

Because the LANs share no switches or cables, any single component failure leaves at least one intact path. There is no failover, no topology reconfiguration, and no protocol state to converge.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img">
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">PRP Dual-LAN Architecture with Duplicate Discard (svg_diagram)</text>
<text x="380" y="66" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1d4ed8">LAN A: copy with RCT (LanId 0xA)</text>
<text x="380" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#15803d">LAN B: copy with RCT (LanId 0xB)</text>
<path d="M85 140 V100 H210" fill="none" stroke="#1d4ed8" stroke-width="3" />
<path d="M310 100 H450" fill="none" stroke="#1d4ed8" stroke-width="3" />
<path d="M550 100 H675 V140" fill="none" stroke="#1d4ed8" stroke-width="3" />
<path d="M85 240 V280 H210" fill="none" stroke="#15803d" stroke-width="3" />
<path d="M310 280 H450" fill="none" stroke="#15803d" stroke-width="3" />
<path d="M550 280 H675 V240" fill="none" stroke="#15803d" stroke-width="3" />
<rect x="210" y="80" width="100" height="40" rx="4" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="260" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Switch A1</text>
<rect x="450" y="80" width="100" height="40" rx="4" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="500" y="105" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Switch A2</text>
<rect x="210" y="260" width="100" height="40" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="260" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Switch B1</text>
<rect x="450" y="260" width="100" height="40" rx="4" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="500" y="285" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Switch B2</text>
<rect x="30" y="140" width="110" height="100" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="85" y="172" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">DANP S</text>
<text x="85" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">LRE duplicates</text>
<text x="85" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">frame, adds RCT</text>
<rect x="620" y="140" width="110" height="100" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="675" y="172" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">DANP D</text>
<text x="675" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">LRE discards</text>
<text x="675" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">the duplicate</text>
<text x="95" y="132" font-family="sans-serif" font-size="11" fill="#1d4ed8">Port A</text>
<text x="95" y="262" font-family="sans-serif" font-size="11" fill="#15803d">Port B</text>
<text x="683" y="132" font-family="sans-serif" font-size="11" fill="#1d4ed8">Port A</text>
<text x="683" y="262" font-family="sans-serif" font-size="11" fill="#15803d">Port B</text>
<text x="380" y="186" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#111111">No cross-links between LAN A and LAN B</text>
<text x="380" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#111111">(independent failure domains)</text>
<text x="380" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Receiver delivers the first copy and drops the later one (same source MAC and sequence number)</text>
</svg>

#### Node Behavior

- Both ports of a DANP use the **same MAC address and the same IP address**. Upper layers see a single interface.
- The LRE appends the same sequence number to both copies. Only the LAN identifier differs.
- A **SAN** connects to either LAN A or LAN B and can communicate with all nodes reachable on that LAN. It is not protected against failure of its own LAN.
- A **RedBox** attaches SANs to both LANs and acts on their behalf, so the SANs appear as VDANs.
- Each LAN is built from ordinary switches. The LANs may use different topologies, although similar latency helps duplicate discard. [Inference: each LAN may itself run RSTP or MRP for added resilience, since the other LAN covers the recovery interval.]

#### Redundancy Control Trailer (RCT)

PRP-1 appends a 6-byte **Redundancy Control Trailer** to the Ethernet payload, immediately before the frame check sequence. The trailer is ignored by non-PRP devices, so SANs can receive PRP frames unmodified. [Unverified: confirm how standard-conformant SANs treat the extra bytes when frames are near the maximum size.]

| Field | Size | Content |
| --- | --- | --- |
| Sequence number | 16 bits | Incremented by the source for each frame sent |
| LanId | 4 bits | `0xA` for LAN A, `0xB` for LAN B |
| LSDU size | 12 bits | Size indicator, used to recognize a trailer in frames that were padded |
| PRP suffix | 16 bits | `0x88FB` |

**Example**

Two copies of a frame with sequence number `0x0102` and an illustrative LSDU size of `0x064` carry these trailers:

```text
LAN A copy trailer:  01 02 | A0 64 | 88 FB
LAN B copy trailer:  01 02 | B0 64 | 88 FB
```

The first two bytes are the sequence number. The next two bytes combine LanId (`A` or `B`) with the 12-bit LSDU size. The last two bytes are the suffix. [Unverified: whether the LSDU size counts the RCT itself should be confirmed in IEC 62439-3.]

The 6-byte trailer increases the maximum frame size. Switches and NICs must accept frames that are 6 bytes larger than a normal maximum, or the application must lower its payload size.

#### Duplicate Discard

The receiving LRE keeps a record of recently seen frames, keyed by source MAC address and sequence number. Two behaviors are common:

- **Duplicate Discard:** the first copy is passed up and its key is recorded. A later frame with the same key is dropped.
- **Duplicate Accept:** all copies are passed up and the application must tolerate duplicates. This is not normally used.

Timing constraints:

$$T_{entry} > \max\left|L_A - L_B\right|$$

The record lifetime (EntryForgetTime, default 400 ms in the standard) must exceed the largest latency difference between the two LANs. Otherwise a late duplicate could be accepted as a new frame.

The 16-bit sequence number wraps after 65,536 frames. To prevent an old record from matching a new frame, the source's frame rate must satisfy:

$$f_{max} < \frac{65536}{T_{entry}}$$

For $T_{entry}=0.4\ \text{s}$ this gives $f_{max} < 163{,}840$ frames per second per source.

#### Supervision

Each DANP periodically sends **PRP_Supervision frames** (EtherType `0x88FB`, multicast destination in the `01-15-4E-00-01-xx` range) on both LANs. The default LifeCheckInterval is 2 s. [Unverified: default values vary between editions.] Each node builds a **node table** listing every peer and the LANs on which it has been heard. A peer that is heard on only one LAN produces an alarm, and a peer that is not heard on either LAN is removed after NodeForgetTime (default 60 s).

This supervision is how silent failures are found. Without monitoring, a LAN can be down for months while the system appears healthy.

#### Failure Behavior

| Failure | Result |
| --- | --- |
| Link or switch failure in one LAN | No frame loss. Receivers get the copy from the other LAN |
| Port failure in a DANP | The node keeps communicating through its other port |
| One LAN completely lost | System keeps working. SANs on the failed LAN lose connectivity |
| Failures in both LANs affecting the same node pair | Communication lost for that pair |
| Common-mode failure (shared power, cabling, software) | Both LANs can fail together, which defeats the redundancy |

PRP's residual frame loss for independent LANs with per-LAN loss probabilities $p_A$ and $p_B$ is:

$$P_{loss} = p_A \cdot p_B$$

**Key Points**

- PRP duplicates frames end to end at the node level and requires no cooperation from the switches.
- Per-LAN utilization is the same as in a non-redundant network, plus 6 bytes per frame.
- The cost is a second complete infrastructure (cabling, switches, and ports), and the need for DANPs or RedBoxes.

### HSR: High-availability Seamless Redundancy

#### Principle

**HSR** (IEC 62439-3, Clause 5) obtains the same zero-recovery-time result as PRP, but within a single **ring**. Every node is a DANH with an internal switch-like function. A DANH sends each frame in **both directions around the ring**. A destination receives the first copy and discards the second. A failure of one link or one node leaves one direction intact.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">HSR Ring: Frame Duplication and Duplicate Discard (svg_diagram)</text>
<line x1="185" y1="90" x2="295" y2="90" stroke="#9ca3af" stroke-width="2" />
<line x1="405" y1="90" x2="515" y2="90" stroke="#9ca3af" stroke-width="2" />
<line x1="570" y1="112" x2="570" y2="228" stroke="#9ca3af" stroke-width="2" />
<line x1="515" y1="250" x2="405" y2="250" stroke="#9ca3af" stroke-width="2" />
<line x1="295" y1="250" x2="185" y2="250" stroke="#9ca3af" stroke-width="2" />
<line x1="130" y1="228" x2="130" y2="112" stroke="#9ca3af" stroke-width="2" />
<line x1="185" y1="82" x2="293" y2="82" stroke="#b91c1c" stroke-width="2.5" marker-end="url(#hsrRed)" />
<line x1="405" y1="82" x2="513" y2="82" stroke="#b91c1c" stroke-width="2.5" marker-end="url(#hsrRed)" />
<line x1="122" y1="112" x2="122" y2="226" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#hsrBlue)" />
<line x1="185" y1="258" x2="293" y2="258" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#hsrBlue)" />
<line x1="405" y1="258" x2="513" y2="258" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#hsrBlue)" />
<line x1="578" y1="228" x2="578" y2="114" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#hsrBlue)" />
<rect x="75" y="68" width="110" height="44" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="130" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">DANH 1 (source)</text>
<rect x="295" y="68" width="110" height="44" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="350" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DANH 2</text>
<rect x="515" y="68" width="110" height="44" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="570" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">DANH 3 (dest.)</text>
<rect x="515" y="228" width="110" height="44" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="570" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DANH 4</text>
<rect x="295" y="228" width="110" height="44" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="350" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DANH 5</text>
<rect x="75" y="228" width="110" height="44" rx="6" fill="#f3f4f6" stroke="#111111" stroke-width="2" />
<text x="130" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">DANH 6</text>
<text x="350" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Unicast: the destination consumes the frame</text>
<text x="350" y="180" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">and does not forward it further.</text>
<text x="350" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Multicast: nodes forward until the source removes it.</text>
<line x1="60" y1="296" x2="100" y2="296" stroke="#b91c1c" stroke-width="2.5" marker-end="url(#hsrRed)" />
<text x="110" y="300" font-family="sans-serif" font-size="12" fill="#111111">Copy 1: sent out of port A, clockwise (2 hops to DANH 3, arrives first)</text>
<line x1="60" y1="316" x2="100" y2="316" stroke="#1d4ed8" stroke-width="2.5" marker-end="url(#hsrBlue)" />
<text x="110" y="320" font-family="sans-serif" font-size="12" fill="#111111">Copy 2: sent out of port B, counter-clockwise (4 hops, discarded as duplicate)</text>
<text x="350" y="346" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">If one link or node fails, the copy on the other side still reaches the destination.</text>
</svg>

#### HSR Tag

The DANH inserts a 6-byte **HSR tag** after the source MAC address (after any VLAN tag, if present), in front of the original EtherType.

| Field | Size | Content |
| --- | --- | --- |
| HSR EtherType | 16 bits | `0x892F` |
| Path | 4 bits | Identifies the port or direction the copy was sent on |
| LSDU size | 12 bits | Size of the frame body |
| Sequence number | 16 bits | Incremented by the source per frame |

Unlike PRP, the tag changes the frame format, so a standard SAN cannot be connected to the ring directly. SANs attach through a **RedBox**.

#### Forwarding Rules in a DANH

A DANH forwards a frame received on one ring port out of the other ring port, except in these cases:

- The frame is a duplicate that the node has already forwarded (identified by source MAC and sequence number).
- The frame was originated by this node and has come full circle (the source removes its own frames).
- The frame is **unicast and addressed to this node**. The destination consumes it and does not forward it, which reduces ring load. The second copy that arrives from the other direction is recognized as a duplicate and dropped.

Multicast and broadcast frames circulate until each copy returns to the source, so every node receives each of them at least once.

#### Latency and Bandwidth

- For a destination $h$ hops away, the first copy follows the shorter path. In an intact ring of $N$ nodes the worst case is $h=\lfloor N/2\rfloor$ hops. With one link broken next to the source, the farthest node is $h=N-1$ hops away.
- With store-and-forward at each node, the delay for a path of $h$ hops is:

$$L_{SF} \approx h\,(t_{tx} + t_{proc} + t_{prop}) \qquad t_{tx}=\frac{S\cdot 8}{R}$$

where $S$ is the frame size on the wire, $R$ the link rate, $t_{proc}$ the node forwarding time, and $t_{prop}$ the cable delay (about 5 ns per meter).

- With **cut-through** forwarding, a node starts forwarding after reading the header, so the transmission time counts once:

$$L_{CT} \approx t_{tx} + h\,(t_{cut} + t_{prop})$$

- If non-preemptive lower-priority frames can block, add up to one maximum-size frame time per hop for the worst case:

$$L_{worst} \le L_{SF} + h \cdot t_{blk} \qquad t_{blk}=\frac{S_{max}\cdot 8}{R}$$

- Every ring link direction carries each multicast frame once, and a node's own traffic loads both of its ring links. [Inference: ring capacity is therefore limited by the busiest link, and high unicast traffic through a section loads that section heavily.]

#### Topologies and Coupling

- **Single ring** of DANHs, with SANs attached through RedBoxes (each SAN behaves as a VDAN).
- **Rings of rings:** QuadBoxes couple two HSR rings and filter traffic so it stays local where possible.
- **HSR–PRP coupling:** RedBoxes connect an HSR ring to the two LANs of a PRP network, so each side keeps its own redundancy.
- Ordinary switches cannot be placed in the ring, because only HSR-aware nodes handle the tag. Some deployments use switch silicon with built-in HSR support.

#### Failure Behavior

| Failure | Result |
| --- | --- |
| One link in the ring | No frame loss. The surviving direction delivers every frame |
| One node in the ring | No loss for traffic between the other nodes. The failed node's own traffic and its attached SANs are lost |
| Two failures in different places | The ring splits into two segments, which cannot communicate with each other |
| RedBox failure | SANs behind that RedBox lose connectivity, because a SAN has no second path |
| Silent failure | Detected only through supervision frames and node tables, as in PRP |

**Key Points**

- HSR reaches seamless redundancy without a second infrastructure, but all nodes must be HSR-capable.
- Every frame traverses the ring in both directions, so the traffic design must account for the load.
- Ring size is bounded by the latency requirement as well as by bandwidth.

### Seamless Redundancy Across Standards

PRP, HSR, and the TSN frame replication mechanism (IEEE 802.1CB, FRER) all rely on sequence numbers and duplicate elimination. They differ in where the sequence information is carried and in who performs the duplication.

| Mechanism | Sequence information | Size | Identifier | Where duplication occurs |
| --- | --- | --- | --- | --- |
| PRP | Trailer after payload | 6 bytes | Suffix `0x88FB` | End nodes (DANP) or RedBox |
| HSR | Tag after source MAC | 6 bytes | EtherType `0x892F` | Ring nodes (DANH) |
| IEEE 802.1CB FRER | R-TAG | 6 bytes | EtherType `0xF1C1` | Bridges or end stations, per configured stream |

FRER is stream-specific and works with TSN scheduling, so only selected streams are replicated. PRP and HSR typically replicate all traffic of a node. [Unverified: IEC/IEEE 60802 industrial TSN profile choices for redundancy options should be confirmed in the current edition.]

### Comparison

| Aspect | RSTP | MRP | PRP | HSR |
| --- | --- | --- | --- | --- |
| Recovery time | Variable, up to seconds | Bounded, 10 to 500 ms classes | 0 | 0 |
| Frame loss on single fault | Yes | Yes | No | No |
| Topology | Any | Ring | Two parallel LANs | Ring |
| Extra hardware | None | MRP-capable switches and devices | Two LANs, DANPs or RedBoxes | DANHs or RedBoxes, no standard switches in the ring |
| Per-frame overhead | None (control BPDUs only) | None | 6 bytes | 6 bytes |
| Bandwidth impact | Spare links idle | Spare link idle | Full traffic on each LAN | Traffic in both ring directions |
| Handling of standard end devices | Direct | Direct if device supports MRP, or connected via a switch | SAN on one LAN, or behind RedBox | Only via RedBox |
| Scalability | Limited by bridge diameter | Limited by ring size per class | Limited by LAN design | Limited by ring latency |
| Typical use | Backbones, non-critical, mixed IT/OT | PROFINET and other automation rings | Substations, critical control networks | Substations, drive and motion rings |
| Determinism | No | Yes (bounded) | Yes | Yes |

```mermaid
flowchart TD
    A["Need redundancy for an Ethernet segment"] --> B{"Zero frame loss on a single fault required?"}
    B -->|"Yes"| C{"Ring topology and HSR capable devices available?"}
    C -->|"Yes"| D["HSR"]
    C -->|"No, two parallel LANs are possible"| E["PRP"]
    B -->|"No"| F{"Acceptable recovery time"}
    F -->|"Below 500 ms, ring topology, devices support it"| G["MRP"]
    F -->|"Seconds, arbitrary meshed topology"| H["RSTP"]
```

### Verification and Monitoring

#### Linux Software HSR and PRP (for testing)

```bash
# HSR device over two ports; supervision 45 sets the last byte of the supervision multicast address
ip link add name hsr0 type hsr slave1 eth0 slave2 eth1 supervision 45 version 1 proto 0
# PRP device over two ports, each connected to its own LAN (proto 1 selects PRP)
ip link add name prp0 type hsr slave1 eth0 slave2 eth1 supervision 45 proto 1

ip link set eth0 up
ip link set eth1 up
ip link set hsr0 up
ip addr add 192.168.10.11/24 dev hsr0
```

[Unverified: the `proto` and `version` options depend on the kernel and iproute2 versions.] Software HSR/PRP on general-purpose NICs is suitable for labs and functional tests, not for hard real-time use. Production systems use hardware with offload support.

#### Capturing Protocol Traffic

```bash
tcpdump -i eth0 -e -nn ether proto 0x892f   # HSR-tagged frames
tcpdump -i eth0 -e -nn ether proto 0x88fb   # PRP supervision frames
tcpdump -i eth0 -e -nn ether proto 0x88e3   # MRP frames
tcpdump -i eth0 -e -nn ether dst 01:80:c2:00:00:00   # RSTP BPDUs
```

PRP data frames do not have a distinct EtherType, because the trailer follows the payload. Identify them by checking for the suffix `0x88FB` at the end of the frame. Wireshark includes dissectors for these protocols.

#### Redundancy Delay and Availability Calculator

```python
from math import comb

OVERHEAD = 14 + 4 + 4 + 20   # MAC header, VLAN tag, FCS, preamble + IFG
HSR_TAG = 6
SECONDS_PER_YEAR = 8766 * 3600   # 365.25 days

def downtime_s(unavailability):
    return unavailability * SECONDS_PER_YEAR

def hsr_worst_latency(n_nodes, payload, rate=100e6, t_proc=5e-6,
                      t_prop=0.5e-6, t_cut=2e-6, max_payload=1500):
    """Worst case: ring broken next to the source, frame travels n_nodes - 1 hops."""
    hops = n_nodes - 1
    t_tx = (payload + OVERHEAD + HSR_TAG) * 8 / rate
    t_blk = (max_payload + OVERHEAD + HSR_TAG) * 8 / rate
    store_forward = hops * (t_tx + t_proc + t_prop)
    blocked = store_forward + hops * t_blk
    cut_through = t_tx + hops * (t_cut + t_prop)
    return store_forward, blocked, cut_through

sf, blk, ct = hsr_worst_latency(n_nodes=20, payload=200)
print(f"HSR store-and-forward:         {sf * 1e6:.2f} us")
print(f"HSR with max-frame blocking:   {blk * 1e6:.2f} us")
print(f"HSR cut-through:               {ct * 1e6:.2f} us")

q = 5e-4
print(f"Single path:       {downtime_s(q) / 3600:.2f} h/year")
print(f"Two independent:   {downtime_s(q * q):.2f} s/year")

n_links, q_link = 20, 1e-4
u_ring = comb(n_links, 2) * q_link ** 2
print(f"Ring of {n_links} links: {downtime_s(u_ring):.1f} s/year (excl. recovery time)")

t_entry = 0.4
print(f"PRP max frame rate per source: {65536 / t_entry:.0f} frames/s")
```

**Output**

```text
HSR store-and-forward:         481.46 us
HSR with max-frame blocking:   2834.42 us
HSR cut-through:               67.34 us
Single path:       4.38 h/year
Two independent:   7.89 s/year
Ring of 20 links: 60.0 s/year (excl. recovery time)
PRP max frame rate per source: 163840 frames/s
```

The calculation assumes a 20-node ring at 100 Mb/s with 200-byte payloads. The blocked case is a deliberately pessimistic bound that assumes a maximum-size frame blocks the frame at every hop. It shows why worst-case latency analysis, not just the average, matters for protection-class traffic that must arrive within a few milliseconds. [Unverified: protection-class transfer-time limits, such as about 3 ms for trip messages under IEC 61850 performance classes, should be checked against the specific project requirements.]

### Operations and Security

| Concern | RSTP | MRP | PRP | HSR |
| --- | --- | --- | --- | --- |
| Rogue or misconfigured device | A new switch with low priority takes over as root. Use root guard and BPDU guard | A second manager or a wrongly configured client disrupts the ring. Restrict ring ports and review roles | A device that injects sequence numbers or supervision frames can disturb duplicate discard or node tables | A device in the ring forging tags or supervision frames affects all nodes |
| Silent degradation | Topology changes visible in logs and SNMP | Ring state reported by the MRM | Monitor node tables for peers heard on one LAN only | Monitor node tables for peers heard on one port only |
| Diagnostics | Port roles, TC counters | Ring state, recovery events | LAN A and B counters, error counters per LAN | Per-port counters, duplicate counts |
| Segmentation | VLANs or MSTP instances | One MRP domain per ring | Isolate LANs physically | Isolate rings, couple through RedBoxes or QuadBoxes |

**Key Points**

- Treat each redundancy protocol's control frames as a security-relevant interface and restrict who can send them (port security, physical access control, disabled unused ports).
- Alarm on every degraded state (single LAN in PRP, open ring in MRP or HSR, topology changes in RSTP), since the system continues to work after the first fault and the first fault is the early warning.

### Design Guidelines and Pitfalls

| Concern | Guideline |
| --- | --- |
| Requirements first | Determine the application's tolerated interruption $T_{tol}$ before choosing a protocol |
| Do not mix protocols on a link | Never run RSTP and MRP on the same ring ports. Keep a clear boundary and a documented coupling design |
| Root placement (RSTP) | Configure root and backup root deliberately. Enable edge ports on end-device ports |
| Ring size | Check the vendor-specified maximum ring size for the chosen MRP class and RSTP diameter |
| Independence (PRP) | Separate cable routes, switches, and power supplies for the two LANs. Common-mode failures cancel the benefit |
| Ring load (HSR) | Calculate worst-case latency and per-link load, including both directions and multicast traffic |
| Edge devices | Plan RedBoxes for SANs. A RedBox is a single point of failure for the SANs behind it |
| Monitoring | Alarm on loss of redundancy. Test failover and recovery during commissioning by physically disconnecting links |
| Frame size | Check that all switches and NICs accept the extra 6 bytes of the PRP trailer or HSR tag |
| Recovery validation | Measure the real recovery time with a hardware-timestamped capture and compare it to the application watchdog |
| Endpoint redundancy | Network redundancy does not protect against failure of a controller, power supply, or application. Plan those separately |
| Brownfield | Introduce redundancy in stages. Keep legacy segments behind RedBoxes or gateways until they are migrated |

**Key Points**

- RSTP and MRP are reconfiguration protocols: low cost, no frame overhead, but frames are lost during recovery. RSTP's recovery is unbounded by the standard, while MRP's is bounded by its recovery class.
- PRP and HSR are seamless protocols: no frame loss on a single fault, at the cost of duplicate traffic, a 6-byte per-frame overhead, and dedicated hardware.
- PRP needs two independent LANs and protects at the node level. HSR needs a ring of HSR-capable nodes and protects in a single infrastructure.
- Duplicate discard depends on correct timing. The record lifetime must exceed the latency difference between paths, and the sequence number must not wrap within that lifetime.
- Redundancy hides failures, so supervision and alarms are as important as the redundancy mechanism itself.

**Conclusion**

Network redundancy in industrial Ethernet is a trade-off among recovery time, cost, topology constraints, and operational complexity. RSTP offers flexible, standards-based loop prevention across meshed networks but without a bounded recovery time. MRP gives automation rings a bounded, device-supported recovery class. PRP and HSR remove recovery time entirely by sending every frame twice, which suits protection, motion, and other applications that cannot lose a single cycle. The correct choice follows from the application's tolerated interruption, the available topology, and the willingness to invest in dedicated hardware. A design is complete only when failures are monitored and recovery has been verified by measurement, because the first failure may otherwise go unnoticed until the second one causes an outage.

**Related Topics**

- IEEE 802.1CB FRER and its role in TSN stream redundancy
- IEEE 802.1Q MSTP and VLAN-to-instance mapping
- IEC 62439-2 MRP Interconnection and ring coupling
- PROFINET media redundancy, MRPD, and system redundancy
- Device Level Ring (DLR) for EtherNet/IP
- ITU-T G.8032 Ethernet Ring Protection Switching
- IEC 62439-3 RedBox and QuadBox design and HSR–PRP coupling
- Time synchronization over redundant networks (IEEE 1588 and IEEE 802.1AS)
- IEC 61850 station bus and process bus network design
- Link aggregation (IEEE 802.1AX) and its relation to redundancy
- Redundancy monitoring with SNMP, YANG, and OPC UA diagnostics
- Common-cause failure analysis for redundant industrial networks
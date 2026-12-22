## Network Redundancy (RSTP, MRP, DLR, PRP, HSR)


### Introduction and Industrial Context

A single broken cable, failed switch, or unplugged connector can stop a production line if the control network has only one path between devices. **Network redundancy** adds alternate paths or duplicate networks so that a single failure does not interrupt communication, or interrupts it only briefly.

Concepts this topic builds on:

- **Ethernet has no hop count at Layer 2.** A frame carries no Time To Live field. If a physical loop exists, broadcast, multicast, and unknown-unicast frames circulate forever and multiply, which is a **broadcast storm**. A storm can saturate every link and halt controllers within seconds.
- A **MAC address table** maps destination MAC addresses to switch ports. After a topology change, entries may point at a path that no longer exists, so they must be flushed or relearned.
- **Cyclic I/O connections** are supervised by a watchdog. If no data arrives within the tolerated silence (the update interval multiplied by a configurable factor), the connection faults. The tolerated silence is what ultimately determines whether a redundancy protocol is fast enough.

Redundancy is built from two ideas:

| Approach | How it works | Protocols in this topic |
| --- | --- | --- |
| **Path redundancy with loop prevention** | One physical loop exists, but a protocol blocks one link in normal operation and unblocks it after a failure. Frames can be lost during reconfiguration | RSTP, MRP, DLR |
| **Seamless redundancy** | Every frame is sent over two paths at once, and the receiver discards the duplicate. A single failure causes no frame loss and no recovery time | PRP, HSR |

> Features, recovery times, defaults, parameter names, and menu names vary by vendor, model, firmware, and standard edition. Confirm details in the manufacturer's documentation and the current standard for the exact equipment in use.

**Key Points**

- Choose the protocol by the outage the process can tolerate, not by habit. Compare the protocol's worst-case recovery time with the watchdog window of the fastest cyclic connection.
- RSTP suits meshed and backbone topologies. MRP and DLR are ring protocols tied to the PROFINET and EtherNet/IP ecosystems. PRP and HSR provide zero-recovery-time operation at the cost of extra infrastructure or per-node capability.
- A ring protocol without an active ring manager (MRP) or supervisor (DLR) is just a physical loop. Never close the last cable of a ring before every node is configured.
- Redundancy hides failures. Monitor ring and LAN status so that the first failure is repaired before a second one causes an outage.
- Redundant paths must not share a conduit, a power feed, or a single switch, or the redundancy is only apparent.

---

### Redundancy Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Single point of failure (SPOF) | Any component whose failure interrupts the service (a switch, a cable, a power supply, a single uplink) |
| Availability | The fraction of time a system is operational |
| MTBF | Mean time between failures |
| MTTR | Mean time to repair |
| Recovery time (convergence time) | Time from a failure until traffic flows again on an alternate path |
| Failover | Switching from a failed path or component to a standby |
| Ring | Topology in which every node has two neighbors and the last node connects back to the first |
| Media redundancy | Redundancy of the transmission path (cables and switches) |
| DANP / DANH | Doubly Attached Node implementing PRP / implementing HSR. It has two network ports and handles duplication itself |
| SAN | Singly Attached Node, a normal Ethernet device with one port |
| RedBox | Redundancy Box. A device that attaches singly attached devices to a PRP network or HSR ring and performs duplication on their behalf |
| Supervision frames | Periodic frames used by PRP and HSR nodes to announce themselves and detect failures |

#### Availability

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent redundant paths, each with availability $A$, the combined availability is:

$$A_{redundant} = 1 - (1 - A)^{2}$$

**Example**

A single network path has MTBF = 100,000 h and MTTR = 8 h.

- $A = 100000/100008 \approx 0.99992$, which is roughly 42 minutes of downtime per year.
- Two independent paths: $A_{redundant} \approx 0.9999999936$, which is roughly 0.2 seconds per year.

These figures assume independent failures, instant failover, and perfect detection. Real systems also lose time during failover (for the non-seamless protocols), share common-cause risks (power, conduits, firmware, configuration errors), and may not repair the first failure promptly. Treat the formula as an upper bound.

---

### Matching Recovery Time to Application Tolerance

A cyclic connection survives a network interruption only if the recovery time is shorter than its watchdog window:

$$T_{tolerance} = T_{cycle} \times k \qquad T_{recovery} < T_{tolerance}$$

Here $T_{cycle}$ is the update interval and $k$ is the watchdog or timeout multiplier.

| Ecosystem | Typical setting names |
| --- | --- |
| PROFINET | Send clock and reduction ratio set the update time. A watchdog factor multiplies it |
| EtherNet/IP | Requested Packet Interval (RPI) multiplied by a connection timeout multiplier |
| Safety protocols over Ethernet | Separate safety watchdog times, usually stricter than the standard I/O watchdog |

**Example**

| Update interval | Factor | Tolerance | Protocols that can meet it (illustrative recovery figures) |
| --- | --- | --- | --- |
| 8 ms | 3 | 24 ms | DLR, PRP, HSR |
| 32 ms | 10 | 320 ms | MRP (200 ms and faster profiles), DLR, PRP, HSR |
| 128 ms | 4 | 512 ms | MRP (500 ms profile and faster), DLR, PRP, HSR |

RSTP is excluded in all three rows because its recovery time can reach seconds in some conditions. [Inference: leave margin below the tolerance, because recovery time varies with ring size, device processing time, and link negotiation, and because a safety watchdog may be shorter than the I/O watchdog.]

---

### Comparison of Redundancy Protocols

| Characteristic | RSTP | MRP | DLR | PRP | HSR |
| --- | --- | --- | --- | --- | --- |
| Standard | IEEE 802.1w, now within IEEE 802.1D-2004 and IEEE 802.1Q | IEC 62439-2 | ODVA EtherNet/IP specification | IEC 62439-3, Clause 4 | IEC 62439-3, Clause 5 |
| Topology | Any meshed or ring topology | Single ring | Single ring | Two independent parallel networks | Ring |
| Method | Blocks redundant links, recomputes a tree | Manager blocks one ring port, test frames detect breaks | Supervisor blocks one port, beacon frames detect breaks | Every frame sent on both LANs, duplicates discarded | Every frame sent both ways around the ring, duplicates discarded |
| Recovery time | Hundreds of ms to seconds, varies widely | Profiles of 500, 200, 30, or 10 ms maximum | Typically a few ms (see the DLR section) | Zero | Zero |
| Frame loss at failure | Possible | Possible | Possible | None | None |
| Faults tolerated | Depends on topology | One ring fault | One ring fault | One failure per LAN | One ring fault |
| Hardware needs | Managed switches | MRP-capable devices and switches | DLR-capable devices (embedded switches) and switches | Dual-port PRP nodes or RedBoxes, two switch networks | HSR nodes or RedBoxes |
| Relative cost | Low | Low | Low | High (double infrastructure) | Moderate |
| Typical use | Plant backbones, general networks | PROFINET rings | EtherNet/IP rings | Substations, very critical processes | Substation rings, ring-based drive and control systems |
| Frame overhead | None | None | None | 6-byte trailer | 6-byte tag |

[Inference: the recovery figures are typical or specified values. Real recovery depends on topology, ring size, firmware, and configuration, so measure it during commissioning.]

---

### Rapid Spanning Tree Protocol (RSTP)

#### Purpose and Background

Spanning tree protocols let a switched network contain redundant physical links without creating a loop. The switches elect one **root bridge**, compute the best path from every switch to it, and put the redundant ports into a non-forwarding state. The result is a loop-free logical tree. When a link fails, a blocked port is unblocked.

| Protocol | Standard | Notes |
| --- | --- | --- |
| STP | IEEE 802.1D-1998 | Original. Recovery takes tens of seconds, too slow for control |
| RSTP | IEEE 802.1w, incorporated into 802.1D-2004 and 802.1Q | Much faster, backward compatible with STP |
| MSTP | IEEE 802.1s, incorporated into 802.1Q | Several spanning tree instances, each carrying a group of VLANs |
| Per-VLAN variants | Vendor specific (for example Rapid PVST+) | One RSTP instance per VLAN |

For classic STP, the worst-case convergence for an indirect failure is:

$$T_{STP} = T_{max\_age} + 2 \times T_{forward\_delay} = 20 + 2 \times 15 = 50\ \text{s}$$

RSTP replaces these timer-based transitions with a handshake between neighbors.

#### Bridge ID and Root Bridge Election

Each switch has a **bridge ID**, a 64-bit value: a 16-bit priority followed by the 48-bit MAC address. The switch with the numerically **lowest bridge ID** becomes the root bridge.

- Default priority is 32768. Priority is configured in steps of 4096, because 12 bits carry a system ID extension (for example the VLAN ID or MSTP instance).
- If priorities tie, the lowest MAC address wins. An unplanned election therefore often selects the oldest switch, which is rarely the best location for the root.

**Example**

| Switch | Priority | MAC | Bridge ID |
| --- | --- | --- | --- |
| SW-D | 4096 | 00:1A:2B:00:00:05 | 0x1000001A2B000005 |
| SW-B | 4096 | 00:1A:2B:00:00:09 | 0x1000001A2B000009 |
| SW-C | 32768 | 00:1A:2B:00:00:01 | 0x8000001A2B000001 |
| SW-A | 32768 | 00:1A:2B:00:00:03 | 0x8000001A2B000003 |

**Output**

SW-D is the root bridge. SW-B can be configured as the intended backup root with the next-lowest priority.

#### Path Cost

Each non-root switch selects the **root port**, the port with the lowest cumulative path cost to the root. Cost depends on link speed. Two cost methods exist, and a mismatch between vendors can cause suboptimal paths.

| Link speed | Short (802.1D-1998) | Long (802.1D-2004) |
| --- | --- | --- |
| 10 Mbit/s | 100 | 2,000,000 |
| 100 Mbit/s | 19 | 200,000 |
| 1 Gbit/s | 4 | 20,000 |
| 10 Gbit/s | 2 | 2,000 |

$$\text{long cost} = \frac{20{,}000{,}000}{\text{speed in Mbit/s}}$$

The root path cost is the sum of the link costs along the path. Ties are resolved in this order: lowest sender bridge ID, lowest sender port ID, then lowest receiving port ID.

#### Port Roles and States

| Role | Description |
| --- | --- |
| Root port | Best path toward the root bridge. Forwards |
| Designated port | Best path from a segment toward the root. Forwards |
| Alternate port | Backup path to the root through another switch. Discarding. Takes over if the root port fails |
| Backup port | Redundant connection to the same segment as a designated port on the same switch. Discarding |
| Disabled | Not participating |

| STP state | RSTP state |
| --- | --- |
| Disabled, Blocking, Listening | Discarding |
| Learning | Learning |
| Forwarding | Forwarding |

#### BPDUs and Timers

Switches exchange **Bridge Protocol Data Units (BPDUs)** sent to the reserved multicast address `01:80:C2:00:00:00`. In RSTP, every switch generates BPDUs on its designated ports each hello interval and uses them as a keepalive.

| Timer | Default | Role |
| --- | --- | --- |
| Hello time | 2 s | BPDU transmission interval |
| Forward delay | 15 s | Fallback timer when the rapid handshake cannot be used |
| Max age | 20 s | Used by classic STP to age out information. RSTP declares a neighbor lost after 3 missed hellos |

If a switch stops receiving BPDUs, RSTP detects the loss after $3 \times 2 = 6$ s by default. A direct link failure is detected immediately through link-down, so recovery is far faster than for an indirect failure.

#### Rapid Convergence Mechanisms

| Mechanism | Description |
| --- | --- |
| Proposal and agreement | A designated port in the discarding state sends a BPDU with the proposal flag. The downstream switch blocks its other non-edge designated ports (a "sync"), then replies with an agreement. The upstream port moves to forwarding at once, without waiting for timers |
| Edge ports | Ports facing end devices (not switches) go directly to forwarding and do not generate topology changes when they flap |
| Point-to-point links | The rapid handshake requires a full-duplex point-to-point link. Half-duplex or shared links fall back to timer-based behavior |
| Topology change handling | A non-edge port moving to forwarding triggers a topology change notification. Switches then flush their MAC tables, which temporarily floods unknown-unicast traffic |
| Backward compatibility | A port that receives a legacy STP BPDU falls back to STP behavior, which is slow |

```mermaid
sequenceDiagram
    participant U as Upstream switch - designated port discarding
    participant D as Downstream switch
    U->>D: BPDU with Proposal flag
    Note over D: Sync - block other non-edge designated ports
    D->>U: BPDU with Agreement flag
    Note over U: Port moves to forwarding immediately
    U->>D: Normal BPDUs continue
    Note over D: Repeats the handshake toward its own downstream neighbors
```

#### RSTP in a Ring

```mermaid
flowchart LR
    SW1["SW1 - root bridge"] --- SW2["SW2"]
    SW2 --- SW3["SW3"]
    SW3 -. "SW3 alternate port discarding" .- SW4["SW4"]
    SW4 --- SW1
```

In this four-switch ring, SW1 is the root. SW2 and SW4 each reach the root in one hop. SW3 is two hops from the root through either neighbor, so a tie-break selects its root port, and the port on the other side becomes the alternate port. If the link SW1 to SW2 fails, the alternate port on SW3 transitions to forwarding after the handshake.

**Practical limits in rings:**

- The handshake propagates hop by hop, so recovery time grows with the number of switches in the ring. [Inference: rings of many switches can take significantly longer than a few hundred milliseconds. Check the vendor's published ring size limits.]
- Different vendors implement RSTP with different timing, and mixed-vendor rings may converge more slowly than single-vendor ones.
- The topology change flush can briefly disturb unicast traffic and multicast group membership.

#### Protection Features (names vary by vendor)

| Feature | Purpose |
| --- | --- |
| Edge port (PortFast) | Skips the handshake on end-device ports and suppresses topology changes |
| BPDU guard | Disables an edge port that receives BPDUs, which stops an accidental switch or loop from joining |
| Root guard | Prevents a port from accepting a superior BPDU, so an unexpected switch cannot become the root |
| Loop guard | Avoids loops caused by unidirectional links or lost BPDUs |
| BPDU filter | Suppresses BPDUs on a port. Use with great care, since it can hide a loop |

**Caution:** unmanaged switches generally do not run spanning tree and often forward BPDUs unchanged. A loop created through an unmanaged switch is not detected, and it can bring the network down.

#### Conceptual RSTP Configuration (Cisco IOS Style)

Syntax differs across vendors. The example shows the logic only.



```
spanning-tree mode rapid-pvst
spanning-tree vlan 31 priority 4096
! on the intended backup root:
! spanning-tree vlan 31 priority 8192

interface GigabitEthernet1/0/5
 description PLC
 switchport mode access
 switchport access vlan 31
 spanning-tree portfast edge
 spanning-tree bpduguard enable

interface GigabitEthernet1/0/48
 description Downlink to access switch
 spanning-tree guard root
```

Verification commands in the same style:



```
show spanning-tree summary
show spanning-tree vlan 31
show spanning-tree interface GigabitEthernet1/0/48 detail
```

---

### Media Redundancy Protocol (MRP)

#### Purpose

MRP, defined in **IEC 62439-2**, is a ring redundancy protocol widely used with PROFINET. It provides defined maximum recovery times for a single ring and is much simpler than a general spanning tree, which allows deterministic recovery.

#### Roles

| Role | Description |
| --- | --- |
| **MRM** (Media Redundancy Manager) | One per ring. Blocks one of its ring ports in normal operation, sends test frames, and reconfigures the ring on a fault |
| **MRC** (Media Redundancy Client) | All other nodes. Forward frames normally and report link changes |
| **MRA** (Media Redundancy Automanager) | A node that can negotiate to become the manager automatically. Support varies by device |
| **MIM / MIC** (Interconnection Manager / Client) | Roles used to couple two MRP rings. Support depends on the edition of the standard and the device |

Each node in the ring has two **ring ports**. Devices connected to the ring through a non-ring port are not protected against a failure of that connection.

#### Operation

1. In normal operation the MRM blocks one ring port for ordinary traffic. The ring is physically closed but logically a line, so there is no loop.
2. The MRM sends **MRP_Test** frames from both ring ports at a regular test interval. In a healthy ring each frame circulates and returns on the opposite port.
3. When a link or node fails, the MRC next to the failure sends a **MRP_LinkChange** frame, and test frames stop returning.
4. The MRM concludes the ring is open, unblocks its blocked port, and sends an **MRP_TopologyChange** frame so every node flushes its MAC table.
5. Traffic now flows over the line formed by the remaining links.
6. When the fault is repaired, test frames return. The MRM blocks the port again and sends another topology change frame.

The worst-case time to detect a break without a link-change notification is roughly:

$$T_{detect} \approx N_{missed} \times T_{test}$$

where $N_{missed}$ is the number of missed test frames the MRM tolerates and $T_{test}$ is the test interval. Link-down notifications from clients usually make direct link failures faster than this. The selected recovery profile sets the test interval and count.

```mermaid
sequenceDiagram
    participant M as MRM
    participant C as MRC next to the fault
    Note over M: Normal - one ring port blocked, test frames circulate
    C->>M: MRP_LinkChange - link down
    Note over M: Test frames no longer return - ring open
    Note over M: Unblocks its blocked port
    M->>C: MRP_TopologyChange - flush MAC tables
    Note over M,C: Traffic flows over the remaining line topology
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" font-family="monospace">
<rect x="0" y="0" width="820" height="320" fill="#ffffff" />
<text x="410" y="24" font-size="16" text-anchor="middle" font-weight="bold" fill="#111111">MRP Ring: Normal and Fault States (svg_diagram)</text>
<text x="200" y="50" font-size="13" text-anchor="middle" fill="#111111">Normal: ring closed, MRM port blocked</text>
<text x="620" y="50" font-size="13" text-anchor="middle" fill="#111111">Fault: link broken, MRM port forwarding</text>
<rect x="60" y="70" width="90" height="40" fill="#ffd9b3" stroke="#111111" />
<rect x="250" y="70" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="250" y="200" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="60" y="200" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<text x="105" y="95" font-size="13" text-anchor="middle" fill="#111111">MRM</text>
<text x="295" y="95" font-size="13" text-anchor="middle" fill="#111111">MRC 1</text>
<text x="295" y="225" font-size="13" text-anchor="middle" fill="#111111">MRC 2</text>
<text x="105" y="225" font-size="13" text-anchor="middle" fill="#111111">MRC 3</text>
<line x1="150" y1="90" x2="250" y2="90" stroke="#e07000" stroke-width="3" stroke-dasharray="6,5" />
<text x="200" y="82" font-size="11" text-anchor="middle" fill="#111111">blocked</text>
<line x1="295" y1="110" x2="295" y2="200" stroke="#111111" stroke-width="2" />
<line x1="250" y1="220" x2="150" y2="220" stroke="#111111" stroke-width="2" />
<line x1="105" y1="200" x2="105" y2="110" stroke="#111111" stroke-width="2" />
<text x="200" y="270" font-size="12" text-anchor="middle" fill="#111111">Test frames circulate around the ring</text>
<rect x="480" y="70" width="90" height="40" fill="#ffd9b3" stroke="#111111" />
<rect x="670" y="70" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="670" y="200" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="480" y="200" width="90" height="40" fill="#cfe3ff" stroke="#111111" />
<text x="525" y="95" font-size="13" text-anchor="middle" fill="#111111">MRM</text>
<text x="715" y="95" font-size="13" text-anchor="middle" fill="#111111">MRC 1</text>
<text x="715" y="225" font-size="13" text-anchor="middle" fill="#111111">MRC 2</text>
<text x="525" y="225" font-size="13" text-anchor="middle" fill="#111111">MRC 3</text>
<line x1="570" y1="90" x2="670" y2="90" stroke="#111111" stroke-width="2" />
<line x1="715" y1="110" x2="715" y2="135" stroke="#111111" stroke-width="2" />
<line x1="715" y1="175" x2="715" y2="200" stroke="#111111" stroke-width="2" />
<line x1="705" y1="145" x2="725" y2="165" stroke="#cc0000" stroke-width="3" />
<line x1="725" y1="145" x2="705" y2="165" stroke="#cc0000" stroke-width="3" />
<text x="730" y="160" font-size="11" fill="#111111">link failure</text>
<line x1="670" y1="220" x2="570" y2="220" stroke="#111111" stroke-width="2" />
<line x1="525" y1="200" x2="525" y2="110" stroke="#111111" stroke-width="2" />
<text x="620" y="270" font-size="12" text-anchor="middle" fill="#111111">MRM opens its blocked port, ring becomes a line</text>
<text x="410" y="300" font-size="12" text-anchor="middle" fill="#111111">Dashed orange = blocked port. Red X = failed link.</text>
</svg>

#### Recovery Profiles

| Profile | Maximum recovery time |
| --- | --- |
| MRP 500 ms | 500 ms |
| MRP 200 ms | 200 ms |
| MRP 30 ms | 30 ms |
| MRP 10 ms | 10 ms |

The faster profiles place tighter limits on ring size and on device behavior, and not all devices support them. [Unverified: the standard defines maximum ring sizes per profile (commonly cited as around 50 devices). Confirm the limits and the profiles each device supports.]

#### Protocol Details

| Item | Value |
| --- | --- |
| EtherType | `0x88E3` |
| Frame types | MRP_Test, MRP_TopologyChange, MRP_LinkChange, MRP_LinkStatusPoll |
| Destination MAC addresses | Reserved multicast addresses in the `01:15:4E:00:00:xx` block. [Unverified: confirm the exact addresses in the standard] |
| Layer | Layer 2 only, so a ring cannot span a routed boundary |
| MRP domain | A name or identifier. All nodes of a ring must belong to the same domain, and the manager and clients must agree |

#### Typical Configuration Parameters

Menu names vary by engineering tool.

| Parameter | Setting |
| --- | --- |
| Media redundancy role | Manager on exactly one node (a PLC, an IO controller interface, or a switch). Client on all others |
| Ring port 1 and ring port 2 | The two physical ports that form the ring on each node |
| MRP domain | The same domain name on all nodes in the ring |
| Recovery profile | 500, 200, 30, or 10 ms (manager setting) |
| Diagnostic alarms | Enable ring-open and ring-closed alarms so the controller can report a fault |

#### Cautions

- Ring ports should not also run RSTP. Disable spanning tree on MRP ring ports unless the vendor documents a supported combination.
- A non-MRP device can be a ring node only if it supports MRP client behavior. Otherwise connect it to a ring switch as a spur.
- If VLANs are used, every VLAN needed on the ring must be allowed on both ring ports of every node.

---

### Device Level Ring (DLR)

#### Purpose

DLR is a ring protocol from ODVA for EtherNet/IP. It relies on **embedded two-port switches** inside end devices, so a ring of drives, I/O modules, and controllers can be wired in a line that closes back to the start, without external switches.

#### Node Types

| Node type | Description |
| --- | --- |
| **Active supervisor** | One per ring. Blocks one of its ring ports for ordinary traffic, sends beacon frames, and handles ring faults |
| **Backup supervisor** | Takes over if the active supervisor fails. The supervisor with the highest configured **precedence** becomes active |
| **Beacon-based ring node** | Reacts to beacon frames and link status, giving the fastest fault response |
| **Announce-based ring node** | Relies on slower announce frames. Gives slower recovery, so it can limit the ring's performance |

Devices that do not support DLR can be connected through a ring switch as spurs, but they are not protected against failure of that connection.

#### Operation

1. In normal operation the active supervisor sends **beacon frames** out both of its ring ports at a short interval. Each beacon travels around the ring and returns on the opposite port.
2. The supervisor blocks one ring port for non-DLR traffic, so the ring is a logical line without a loop. It still transmits and receives beacons on both ports.
3. When a link or node fails, beacons stop arriving on at least one port. The supervisor detects a fault when the **beacon timeout** expires.
4. The supervisor unblocks its blocked port and sends frames that make nodes flush their MAC tables.
5. Nodes report their neighbor status so the supervisor can locate the fault, and ring status is exposed to the controller.
6. After repair, the supervisor returns the ring to the normal state.

```mermaid
flowchart LR
    SUP["Active supervisor - sends beacons out both ring ports"] -->|"Beacon out port 1"| N1["Ring node 1"]
    N1 --> N2["Ring node 2"]
    N2 --> N3["Ring node 3"]
    N3 -->|"Beacon returns on port 2"| SUP
```

#### Typical Parameters and Behavior

| Parameter | Description |
| --- | --- |
| Supervisor enable | A device must be explicitly configured as a supervisor |
| Precedence | Value used to choose the active supervisor among several supervisor-capable nodes. Higher wins |
| Beacon interval | Time between beacons. Default commonly cited as 400 µs |
| Beacon timeout | Time without a beacon before a fault is declared. Default commonly cited as 1960 µs |
| Beacon VLAN | Optional VLAN identifier for beacon frames |

[Unverified: confirm the default beacon interval and timeout, the supported ranges, the maximum ring size (commonly cited as 50 nodes), and the typical recovery time figures (published as a few milliseconds for a full ring) in the current ODVA specification and device documentation.]

DLR frames use EtherType `0x80E1` and ODVA-assigned multicast addresses. [Unverified: confirm the exact EtherType and addresses in the specification.] The ring state is also exposed through a CIP object (the DLR object, class code `0x47`). [Unverified: confirm class code and attributes for each device.]

#### Connecting a DLR Ring to the Plant Network

| Method | Description |
| --- | --- |
| Single switch connection | The ring attaches to one switch. Simple, but that switch is a single point of failure for the uplink |
| Redundant gateways | Two switches connect the ring to the rest of the network, with a mechanism that keeps only one active path to avoid a loop. Support and configuration vary by vendor |
| Several rings on one switch | Each ring has its own supervisor and its own ring ports on the switch |

#### Cautions

- A closed ring with no active supervisor is a loop, and it can cause a broadcast storm.
- Spanning tree is normally disabled on the ring ports of a DLR ring. Follow the vendor's guidance for combining DLR with RSTP at the gateway.
- IGMP snooping tables may need time to relearn after a ring fault. Multicast I/O can resume later than unicast I/O. Verify during commissioning.
- Unmanaged switches and non-DLR devices must not be placed inside the ring.

---

### Parallel Redundancy Protocol (PRP)

#### Purpose

PRP, specified in **IEC 62439-3 Clause 4**, provides **zero recovery time** by building two completely independent networks, LAN A and LAN B, and sending every frame over both. The receiver uses the first copy and discards the second. A failure of any single component in one LAN is invisible to the application.

#### Architecture

| Element | Description |
| --- | --- |
| LAN A and LAN B | Two independent networks with no connection between them. They can use different topologies, and different switch models, though similar latency is recommended |
| DANP | A PRP node with two network interfaces, one per LAN. It uses the same MAC address and IP address on both ports |
| SAN | A normal one-port device attached to only one LAN. It communicates with other nodes on its own LAN only, unless attached through a RedBox |
| RedBox | Connects a SAN (or several) to both LANs. The attached devices appear as virtual DANPs to the rest of the network |

```mermaid
flowchart TB
    subgraph LANA["LAN A - independent network"]
        SWA1["Switch A1"] --- SWA2["Switch A2"]
    end
    subgraph LANB["LAN B - independent network"]
        SWB1["Switch B1"] --- SWB2["Switch B2"]
    end
    N1["DANP node 1"] --- SWA1
    N1 --- SWB1
    N2["DANP node 2"] --- SWA2
    N2 --- SWB2
    SAN["SAN device"] --- RB["RedBox"]
    RB --- SWA2
    RB --- SWB2
```

#### Operation

1. The sending node appends a **Redundancy Control Trailer (RCT)** to the frame, with a sequence number that increments for each frame sent to a destination. It sends one copy on LAN A and one on LAN B.
2. Each copy travels through its own LAN.
3. The receiving node accepts the **first** copy to arrive and delivers it to the application. It recognizes the second copy as a duplicate, using the source MAC address and sequence number, and discards it.
4. If one LAN fails, copies keep arriving on the other, so no frame is lost and no switchover occurs.
5. Nodes send periodic **supervision frames** and track which nodes are reachable on each LAN, so a failed LAN can be reported.

```mermaid
sequenceDiagram
    participant S as Source DANP
    participant A as LAN A
    participant B as LAN B
    participant D as Destination DANP
    S->>A: Frame with RCT, LanId A, sequence 100
    S->>B: Same frame with RCT, LanId B, sequence 100
    A->>D: Arrives first - delivered to the application
    B->>D: Arrives second - duplicate discarded
```

#### The Redundancy Control Trailer

The RCT is 6 bytes, placed at the end of the frame before the frame check sequence, so equipment that does not understand PRP can still forward and receive the frame.

| Field | Size | Description |
| --- | --- | --- |
| Sequence number | 16 bits | Identifies the frame for duplicate detection |
| LAN identifier | 4 bits | `0xA` for LAN A and `0xB` for LAN B |
| LSDU size | 12 bits | Link Service Data Unit size |
| Suffix | 16 bits | `0x88FB`, identifying a PRP trailer |

[Unverified: confirm in the standard whether the LSDU size field includes the 6-byte RCT.]

Short frames are padded to the minimum Ethernet size before the RCT is appended. The trailer adds 6 bytes, so a maximum-size frame grows beyond the usual limit. Some switches may drop frames larger than expected, so verify that all switches in both LANs accept the larger size.

#### Characteristics and Cautions

| Aspect | Notes |
| --- | --- |
| Recovery time | Zero for a single failure |
| Cost | High. Two full networks, two switches per access point, dual-port devices or RedBoxes |
| Bandwidth | Each LAN carries a full copy of the traffic. Capacity per LAN is the same as a non-redundant network |
| Device support | Needs PRP-capable devices or RedBoxes. Normal devices work on one LAN only |
| Separation | LAN A and LAN B must not be connected to each other. A cross-connection defeats the independence, and can create loops |
| Diversity | Use separate cable routes, power feeds, and switches for each LAN |
| Monitoring | A failure of one LAN does not disturb communication, so it can go unnoticed. Monitor supervision data and alarms |
| Editions | Early editions (often called PRP-0) used a different trailer format and are not interoperable with later editions (PRP-1). [Unverified: confirm the editions supported by each device] |

---

### High-availability Seamless Redundancy (HSR)

#### Purpose

HSR, specified in **IEC 62439-3 Clause 5**, achieves zero recovery time in a **ring** topology. Each node has two ring ports and contains an internal switch that forwards ring traffic. Every frame is sent in both directions around the ring, so a single break leaves one copy still arriving.

#### Architecture

| Element | Description |
| --- | --- |
| DANH | Doubly Attached Node for HSR. Two ring ports, an application port internally, and forwarding logic |
| RedBox | Connects singly attached devices to the ring |
| QuadBox | Couples two HSR rings (it has four ports toward the rings) |
| Coupling to PRP | Two RedBoxes can connect an HSR ring to the two LANs of a PRP network |

```mermaid
flowchart LR
    N1["DANH 1"] --- N2["DANH 2"]
    N2 --- N3["DANH 3"]
    N3 --- N4["DANH 4"]
    N4 --- RB["RedBox - SAN attached"]
    RB --- N1
```

#### Operation

1. The sending node inserts an **HSR tag** into the frame (after the source MAC address) with a sequence number, and sends one copy out of each ring port.
2. Each node that receives a frame from one ring port passes it to its application if it is the destination, and forwards it to the next ring port.
3. For a **unicast** frame, the destination node consumes the frame and does not forward it again. It receives the second copy from the other direction and discards it as a duplicate.
4. For **multicast and broadcast** frames, every node delivers the frame once and forwards it. The source node removes its own frames when they return around the ring.
5. If a link or node fails, one copy still reaches every reachable destination, so no frame is lost.
6. Supervision frames let nodes build a table of ring members and detect failures.

#### The HSR Tag

| Field | Size | Description |
| --- | --- | --- |
| EtherType | 16 bits | `0x892F`, identifying an HSR tag |
| Path identifier | 4 bits | Identifies the ring direction |
| LSDU size | 12 bits | Link Service Data Unit size |
| Sequence number | 16 bits | Duplicate detection |

The tag totals 6 bytes and is followed by the frame's original EtherType.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="monospace">
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="24" font-size="16" text-anchor="middle" font-weight="bold" fill="#111111">PRP Trailer and HSR Tag Layout (svg_diagram)</text>
<text x="20" y="50" font-size="13" fill="#111111">PRP frame: 6-byte trailer added after the payload</text>
<rect x="20" y="58" width="90" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="110" y="58" width="90" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="200" y="58" width="70" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="270" y="58" width="220" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="490" y="58" width="130" height="40" fill="#ffbf80" stroke="#111111" />
<rect x="620" y="58" width="70" height="40" fill="#e6e6e6" stroke="#111111" />
<text x="65" y="83" font-size="12" text-anchor="middle" fill="#111111">Dest MAC</text>
<text x="155" y="83" font-size="12" text-anchor="middle" fill="#111111">Src MAC</text>
<text x="235" y="83" font-size="12" text-anchor="middle" fill="#111111">EtherType</text>
<text x="380" y="83" font-size="12" text-anchor="middle" fill="#111111">Payload and padding</text>
<text x="555" y="83" font-size="12" text-anchor="middle" fill="#111111">RCT (6 B)</text>
<text x="655" y="83" font-size="12" text-anchor="middle" fill="#111111">FCS</text>
<text x="300" y="118" font-size="12" fill="#111111">RCT fields:</text>
<rect x="300" y="124" width="110" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="410" y="124" width="70" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="480" y="124" width="90" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="570" y="124" width="130" height="34" fill="#ffd9b3" stroke="#111111" />
<text x="355" y="146" font-size="12" text-anchor="middle" fill="#111111">Seq 16b</text>
<text x="445" y="146" font-size="12" text-anchor="middle" fill="#111111">LAN 4b</text>
<text x="525" y="146" font-size="12" text-anchor="middle" fill="#111111">Size 12b</text>
<text x="635" y="146" font-size="12" text-anchor="middle" fill="#111111">0x88FB 16b</text>
<text x="20" y="196" font-size="13" fill="#111111">HSR frame: 6-byte tag inserted after the source MAC</text>
<rect x="20" y="204" width="90" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="110" y="204" width="90" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="200" y="204" width="130" height="40" fill="#ffbf80" stroke="#111111" />
<rect x="330" y="204" width="70" height="40" fill="#e6e6e6" stroke="#111111" />
<rect x="400" y="204" width="220" height="40" fill="#cfe3ff" stroke="#111111" />
<rect x="620" y="204" width="70" height="40" fill="#e6e6e6" stroke="#111111" />
<text x="65" y="229" font-size="12" text-anchor="middle" fill="#111111">Dest MAC</text>
<text x="155" y="229" font-size="12" text-anchor="middle" fill="#111111">Src MAC</text>
<text x="265" y="229" font-size="12" text-anchor="middle" fill="#111111">HSR tag (6 B)</text>
<text x="365" y="229" font-size="12" text-anchor="middle" fill="#111111">EtherType</text>
<text x="510" y="229" font-size="12" text-anchor="middle" fill="#111111">Payload and padding</text>
<text x="655" y="229" font-size="12" text-anchor="middle" fill="#111111">FCS</text>
<text x="190" y="262" font-size="12" fill="#111111">Tag fields:</text>
<rect x="190" y="268" width="130" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="320" y="268" width="70" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="390" y="268" width="90" height="34" fill="#ffd9b3" stroke="#111111" />
<rect x="480" y="268" width="110" height="34" fill="#ffd9b3" stroke="#111111" />
<text x="255" y="290" font-size="12" text-anchor="middle" fill="#111111">0x892F 16b</text>
<text x="355" y="290" font-size="12" text-anchor="middle" fill="#111111">Path 4b</text>
<text x="435" y="290" font-size="12" text-anchor="middle" fill="#111111">Size 12b</text>
<text x="535" y="290" font-size="12" text-anchor="middle" fill="#111111">Seq 16b</text>
<text x="20" y="320" font-size="12" fill="#111111">Both add 6 bytes. Check that switches accept the larger frame size.</text>
</svg>

#### Latency and Load

In a ring of $N$ nodes, the farthest node is $\lfloor N/2 \rfloor$ hops away, so the first copy arrives after:

$$T_{max} \approx \left\lfloor \frac{N}{2} \right\rfloor \times (t_{ser} + t_{fwd})$$

where $t_{ser}$ is the serialization time per hop (if a node uses store-and-forward) and $t_{fwd}$ is any additional forwarding delay. Many HSR nodes forward with cut-through to reduce per-hop delay. [Inference: the delay per hop depends on the node hardware, so use the vendor's figures.]

HSR traffic also loads the ring differently from a switched star. A unicast frame crosses every link of the ring once (the two copies cover the two arcs between source and destination). A multicast or broadcast frame travels all the way around in both directions. Therefore each link can carry up to the aggregate traffic of all nodes:

$$\sum_{i=1}^{N} R_i \le \eta \times C_{link}$$

where $R_i$ is the traffic of node $i$, $C_{link}$ is the link rate, and $\eta$ is a planning utilization target. [Inference: a target below roughly 0.5 leaves room for bursts.] This is the main scaling limit of HSR.

| Aspect | Notes |
| --- | --- |
| Recovery time | Zero for a single failure |
| Cost | Moderate. No second network, but every node needs HSR capability or a RedBox |
| Ring size | Limited by latency and by the aggregate-load rule |
| Topology | Ring or coupled rings. Rings can be coupled with QuadBoxes or connected to PRP networks through RedBoxes |
| Standard devices | Must connect through a RedBox |
| Overhead | 6-byte tag may require switches and test tools that accept larger frames |

---

### Related Redundancy Techniques

| Technique | Purpose |
| --- | --- |
| Link aggregation (IEEE 802.1AX, LACP) | Combines several links into one logical link and survives the loss of a member link |
| First-hop redundancy (VRRP, HSRP) | Two routers share one virtual gateway address |
| Redundant power supplies | Two independent power feeds to a switch or device, with alarm contacts |
| Dual-homed devices | A device with two network connections to two switches |
| Controller redundancy | Two controllers in hot standby, with system redundancy features of the PLC platform |
| Redundant servers and historians | Application-level redundancy |

---

### Combining and Coupling Protocols

Large plants often combine protocols: a meshed backbone running RSTP or MSTP, with rings below it that run MRP or DLR.

```mermaid
flowchart TB
    subgraph CORE["Backbone - RSTP or MSTP"]
        C1["Core switch 1 - root"] --- C2["Core switch 2 - backup root"]
    end
    subgraph R1["Ring 1 - MRP"]
        A1["Ring switch A1"] --- A2["Ring switch A2"]
        A2 --- A3["Ring switch A3"]
        A3 --- A1
    end
    subgraph R2["Ring 2 - DLR"]
        B1["Drive 1"] --- B2["Drive 2"]
        B2 --- B3["Drive 3"]
        B3 --- B1
    end
    C1 --- A1
    C2 --- A2
    C1 --- B1
    C2 --- B3
```

**Guidelines for coupling**

- Each ring should have exactly one manager or active supervisor.
- A ring that connects to a backbone through two links creates a larger loop. Ensure that one protocol is clearly responsible for each loop, for example by letting RSTP run on the uplink ports while the ring protocol runs only on the ring ports.
- Never run two redundancy protocols on the same port unless the vendor documents the combination.
- Use ring coupling features (such as MRP interconnection, or the DLR redundant gateway function) where available, rather than building improvised loops.
- Verify that every VLAN needed is allowed on all redundant paths and on both ring ports.
- After a topology change, MAC tables and multicast group tables need to relearn. Test the behavior of unicast and multicast I/O during commissioning.

---

### Selecting a Protocol

```mermaid
flowchart TD
    A["Define the outage the process can tolerate"] --> B{"Zero frame loss required?"}
    B -- "Yes" --> C{"Can two independent networks be built?"}
    C -- "Yes" --> D["PRP"]
    C -- "No, ring topology fits" --> E["HSR"]
    B -- "No" --> F{"Recovery time below about 50 ms needed?"}
    F -- "Yes" --> G{"Which device ecosystem?"}
    G -- "PROFINET" --> H["MRP with a fast profile, or PROFINET seamless options where supported"]
    G -- "EtherNet/IP" --> I["DLR"]
    F -- "No" --> J{"Meshed or backbone topology?"}
    J -- "Yes" --> K["RSTP or MSTP"]
    J -- "No, simple ring" --> L["MRP or DLR to match the devices, RSTP otherwise"]
```

| Question | Guidance |
| --- | --- |
| What is the watchdog window of the fastest connection? | Pick a protocol whose worst-case recovery is well below it |
| What do the devices support? | Ring protocols are only useful when every node supports them. Check each device, including its embedded switch behavior |
| Which topology fits the plant? | Linear and ring layouts suit MRP, DLR, and HSR. Meshed layouts suit RSTP. Dual star layouts suit PRP |
| How much can be spent? | PRP doubles the infrastructure. Ring protocols reuse the wiring |
| Is zero-loss required for safety or process reasons? | PRP or HSR. Otherwise a fast ring protocol is usually enough |
| How many nodes per ring? | Observe each protocol's ring size limits and, for HSR, the load rule |
| Who maintains it? | Choose something the maintenance team can configure, monitor, and repair |

---

### Design Guidelines

- **Remove single points of failure deliberately.** Look at power supplies, uplinks, cable routes, and the switches that connect rings, not just the ring cabling.
- **Separate physical paths.** Run the two directions of a ring, or the two LANs of a PRP network, through different conduits where practical.
- **Keep the ring small.** Smaller rings recover faster and are easier to diagnose.
- **Use one manager or supervisor per ring**, and plan a backup supervisor where the protocol supports it.
- **Keep ring members homogeneous** where possible. Mixed vendors in one ring can have different timing.
- **Do not place unmanaged switches in rings.** They do not take part in the protocol and can create undetected loops or block ring frames.
- **Plan the root bridge** for RSTP and MSTP. Set low priorities on the intended root and backup root, and use root guard on ports facing downstream.
- **Mark end-device ports as edge ports** so that powering a device on or off does not cause topology changes.
- **Align link speeds** around a ring, and prefer full-duplex, fixed or auto-negotiated settings as the vendor recommends. A slow link in a ring limits recovery behavior and throughput.
- **Allow all required VLANs on every redundant path.** A VLAN missing from the backup path causes an outage only after a failure.
- **Plan multicast behavior.** IGMP snooping tables and the querier role must survive a topology change. Verify multicast I/O after a failover.
- **Provide alarm paths.** Use alarm contacts, SNMP traps, ring diagnostics, and controller status bits so that the first failure is noticed and repaired.
- **Document** topology, roles, parameters, and the identity of the ring managers.

---

### Commissioning Workflow

1. **Plan** the topology, protocol, roles, parameters, VLANs, and addresses before installing equipment.
2. **Keep the ring open.** Leave one ring cable unconnected, or the ring-closing link disabled, until every node is configured.
3. **Configure each node:** ring ports, role (manager or client, supervisor or node), domain, recovery profile, and VLANs.
4. **Disable conflicting protocols** on ring ports (for example, spanning tree on MRP or DLR ring ports) unless a combination is documented.
5. **Verify the open ring.** Check that all nodes communicate and that no ring faults other than the expected open link are reported.
6. **Close the ring.** Connect the last cable. Confirm the manager or supervisor reports a closed ring, and that exactly one port is blocked (for MRP and DLR).
7. **Test failover.** Remove a link, then a node's power, at several positions in the ring. Measure recovery time and confirm that cyclic connections stay up.
8. **Restore and test again.** Reconnect the link and check that the ring returns to the normal state without disturbing communication.
9. **Test multicast and unicast I/O** after failover.
10. **Check alarms.** Verify that the controller, HMI, and network monitoring report the fault and the recovery.
11. **Document and back up** the configuration of every switch and node, and record the measured recovery times.

---

### Measuring Recovery Time

| Method | Notes |
| --- | --- |
| Controller diagnostics | Connection fault counters and diagnostic buffers show whether cyclic connections dropped |
| Packet capture | Capture a cyclic stream at a node and measure the gap in arrival times during a failure |
| Dedicated traffic tester | Sends frames at a known rate (for example every 1 ms) and counts losses. Gives the best resolution |
| Ping | Resolution is limited (typically one second on common operating systems), so it only detects long outages |

**Example: finding the outage in a capture**

```python
timestamps_ms = [0, 10, 20, 30, 40, 50, 60, 150, 160, 170]
cycle_ms = 10

gaps = [b - a for a, b in zip(timestamps_ms, timestamps_ms[1:])]
max_gap = max(gaps)
i = gaps.index(max_gap)

print(f"Largest gap: {max_gap} ms after t={timestamps_ms[i]} ms")
print(f"Estimated outage: {max_gap - cycle_ms} ms")
```

**Output**



```
Largest gap: 90 ms after t=60 ms
Estimated outage: 80 ms
```

An outage of 80 ms exceeds a 24 ms watchdog window, so a connection with an 8 ms update interval and a factor of 3 would fault.

---

### Monitoring and Diagnostics

| Protocol | Useful information |
| --- | --- |
| RSTP | Root bridge identity, port roles and states, topology change counters and timestamps, BRIDGE-MIB traps for new root and topology change |
| MRP | Ring state (closed or open), manager status, ring-open and ring-closed alarms in the controller diagnostics |
| DLR | Ring state, supervisor status, fault location, beacon statistics, exposed through CIP and switch management |
| PRP | Per-LAN node tables, supervision frame statistics, counters for duplicates discarded and frames received on each LAN |
| HSR | Node tables, supervision frame statistics, duplicate counters, ring load |

Generally:

- Monitor **link and port counters** (errors, discards, link flaps).
- Send **SNMP traps and syslog** messages from switches to a central collector.
- Use **alarm contacts** on industrial switches where a hardwired signal to a PLC input is wanted.
- Track **time-stamped events** so that the root cause of a ring fault can be found after recovery.

---

### Code Examples

#### Python: Root Bridge Election

```python
bridges = {
    "SW-A": (32768, "00:1A:2B:00:00:03"),
    "SW-B": (4096,  "00:1A:2B:00:00:09"),
    "SW-C": (32768, "00:1A:2B:00:00:01"),
    "SW-D": (4096,  "00:1A:2B:00:00:05"),
}

def bridge_id(priority, mac):
    return (priority << 48) | int(mac.replace(":", ""), 16)

ordered = sorted(bridges.items(), key=lambda kv: bridge_id(*kv[1]))
for name, (prio, mac) in ordered:
    print(f"{name} priority={prio:>5} mac={mac} bridge_id=0x{bridge_id(prio, mac):016X}")
print("Root bridge:", ordered[0][0])
```

**Output**



```
SW-D priority= 4096 mac=00:1A:2B:00:00:05 bridge_id=0x1000001A2B000005
SW-B priority= 4096 mac=00:1A:2B:00:00:09 bridge_id=0x1000001A2B000009
SW-C priority=32768 mac=00:1A:2B:00:00:01 bridge_id=0x8000001A2B000001
SW-A priority=32768 mac=00:1A:2B:00:00:03 bridge_id=0x8000001A2B000003
Root bridge: SW-D
```

#### Python: RSTP Path Cost Comparison

```python
SHORT = {10: 100, 100: 19, 1000: 4, 10000: 2}

def path_cost(speed_mbps, long_mode=True):
    return 20_000_000 // speed_mbps if long_mode else SHORT[speed_mbps]

paths = {
    "via B (100M, 100M)": [100, 100],
    "via D (1G, 100M)": [1000, 100],
    "via direct 1G": [1000],
}

for name, links in paths.items():
    long_cost = sum(path_cost(s) for s in links)
    short_cost = sum(path_cost(s, False) for s in links)
    print(f"{name}: long={long_cost}, short={short_cost}")

best = min(paths, key=lambda n: sum(path_cost(s) for s in paths[n]))
print("Selected root port path:", best)
```

**Output**



```
via B (100M, 100M): long=400000, short=38
via D (1G, 100M): long=220000, short=23
via direct 1G: long=20000, short=4
Selected root port path: via direct 1G
```

#### Python: Availability of a Redundant Pair

```python
def availability(mtbf_h, mttr_h):
    return mtbf_h / (mtbf_h + mttr_h)

def parallel(a, n=2):
    return 1 - (1 - a) ** n

a = availability(100_000, 8)
r = parallel(a)

print(f"Single path availability: {a:.7f}")
print(f"Downtime per year: {(1 - a) * 8760 * 60:.1f} minutes")
print(f"Redundant pair availability: {r:.10f}")
print(f"Downtime per year: {(1 - r) * 8760 * 3600:.2f} seconds")
```

**Output**



```
Single path availability: 0.9999200
Downtime per year: 42.0 minutes
Redundant pair availability: 0.9999999936
Downtime per year: 0.20 seconds
```

The calculation assumes independent failures and instant failover.

#### Python: Which Protocols Fit the Watchdog Window

```python
options = {
    "RSTP": 2000,
    "MRP 500 ms": 500,
    "MRP 200 ms": 200,
    "MRP 30 ms": 30,
    "DLR": 3,
    "PRP": 0,
    "HSR": 0,
}

for cycle_ms, factor in [(8, 3), (32, 10), (128, 4)]:
    tolerance = cycle_ms * factor
    ok = [name for name, rec in options.items() if rec < tolerance]
    print(f"cycle={cycle_ms} ms factor={factor} tolerance={tolerance} ms -> {', '.join(ok)}")
```

**Output**



```
cycle=8 ms factor=3 tolerance=24 ms -> DLR, PRP, HSR
cycle=32 ms factor=10 tolerance=320 ms -> MRP 200 ms, MRP 30 ms, DLR, PRP, HSR
cycle=128 ms factor=4 tolerance=512 ms -> MRP 500 ms, MRP 200 ms, MRP 30 ms, DLR, PRP, HSR
```

The recovery values are illustrative worst-case figures. Replace them with measured or vendor-specified values and leave margin.

#### Python: Building and Parsing a PRP Redundancy Control Trailer

```python
import struct

def build_rct(seq, lan, lsdu_size):
    lan_nibble = 0xA if lan == "A" else 0xB
    word = (lan_nibble \<\< 12) | (lsdu_size & 0x0FFF)
    return struct.pack("!HHH", seq, word, 0x88FB)

def parse_rct(data):
    seq, word, suffix = struct.unpack("!HHH", data)
    lan = {0xA: "A", 0xB: "B"}.get(word \>\> 12, "?")
    return {"seq": seq, "lan": lan, "lsdu": word & 0x0FFF, "suffix": hex(suffix)}

for lan in ("A", "B"):
    rct = build_rct(seq=1, lan=lan, lsdu_size=100)
    print(rct.hex(), parse_rct(rct))
```

**Output**



```
0001a06488fb {'seq': 1, 'lan': 'A', 'lsdu': 100, 'suffix': '0x88fb'}
0001b06488fb {'seq': 1, 'lan': 'B', 'lsdu': 100, 'suffix': '0x88fb'}
```

#### Python: Duplicate Discard (PRP and HSR Principle)

```python
arrivals = [("A", 1), ("B", 1), ("A", 2), ("B", 2),
            ("B", 3), ("A", 4), ("B", 4), ("A", 5)]

seen = set()
delivered = []
for lan, seq in arrivals:
    if seq in seen:
        print(f"{lan} seq={seq}: discard duplicate")
    else:
        seen.add(seq)
        delivered.append(seq)
        print(f"{lan} seq={seq}: deliver")

print("Delivered sequence:", delivered)
```

**Output**



```
A seq=1: deliver
B seq=1: discard duplicate
A seq=2: deliver
B seq=2: discard duplicate
B seq=3: deliver
A seq=4: deliver
B seq=4: discard duplicate
A seq=5: deliver
```



```
Delivered sequence: [1, 2, 3, 4, 5]
```

Copy 3 was lost on LAN A, and copy 5 was lost on LAN B, yet the application received every frame. A real implementation keeps a table per source MAC address, handles sequence number wrap-around, and forgets entries after a time window.

#### Python: HSR Worst-case Latency and Frame Overhead

```python
def ser_us(frame_bytes, rate_mbps):
    return (frame_bytes + 20) * 8 / rate_mbps

per_hop = ser_us(128, 100)
print(f"Serialization per hop: {per_hop:.2f} us")
for n in (8, 20, 50):
    hops = n // 2
    print(f"N={n}: {hops} hops -> {hops * per_hop:.1f} us (store-and-forward, no processing delay)")

for name, size in {"untagged": 1518, "vlan_tagged": 1522}.items():
    print(f"{name}: {size} bytes -> {size + 6} bytes with PRP RCT or HSR tag")
```

**Output**



```
Serialization per hop: 11.84 us
N=8: 4 hops -> 47.4 us (store-and-forward, no processing delay)
N=20: 10 hops -> 118.4 us (store-and-forward, no processing delay)
N=50: 25 hops -> 296.0 us (store-and-forward, no processing delay)
untagged: 1518 bytes -> 1524 bytes with PRP RCT or HSR tag
vlan_tagged: 1522 bytes -> 1528 bytes with PRP RCT or HSR tag
```

#### Python: Electing the Active DLR Supervisor by Precedence

```python
supervisors = {
    "PLC-EN2TR": 200,
    "SW-1": 100,
    "SW-2": 50,
}

ranked = sorted(supervisors, key=supervisors.get, reverse=True)
print("Active supervisor:", ranked[0])
print("Backup supervisors, in order:", ", ".join(ranked[1:]))
```

**Output**



```
Active supervisor: PLC-EN2TR
Backup supervisors, in order: SW-1, SW-2
```

Give every supervisor-capable node a distinct precedence so the outcome is predictable. [Unverified: confirm the tie-break rule for equal precedence values in the specification.]

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Broadcast storm right after the last ring cable is connected | Ring closed with no manager or supervisor, wrong ring ports, or domain mismatch | Open the ring, configure roles and ring ports on every node, then close the ring |
| Manager reports the ring as open although all cables are connected | Wrong ring port selection, a non-participating device in the ring, or an MRP domain mismatch | Check ring ports and domain on each node, and look for unmanaged devices in the ring |
| I/O connections fault during a ring switchover | Recovery time longer than the watchdog window | Choose a faster profile or protocol, or increase the update time or watchdog factor |
| Recovery slower than the selected profile | Too many nodes, slow devices, link negotiation delay, or spanning tree running on ring ports | Reduce the ring size, check device specifications, disable spanning tree on ring ports, use fixed link settings where the vendor allows |
| Frequent topology changes or MAC table flushes (RSTP) | Edge ports not configured, flapping links, or an unstable root | Mark end-device ports as edge ports, repair flapping links, set explicit bridge priorities |
| Unexpected root bridge | A new switch with default priority and a low MAC address, or priorities left at default | Set priorities explicitly and enable root guard |
| Loop through an unmanaged switch | Unmanaged switch forwards BPDUs and has no loop protection | Replace it with a managed switch or remove the redundant connection |
| RSTP recovery takes seconds | Indirect failure detected by hello timeout, a legacy STP neighbor, or a half-duplex link | Check link type and duplex, remove legacy STP devices, and shorten the hello time where the vendor allows |
| DLR ring fault does not clear | Supervisor mismatch, a faulty node, or announce-based nodes slowing recovery | Check supervisor status and precedence, locate the fault node, and review node types |
| Multicast I/O resumes later than unicast after a failover | IGMP snooping tables and querier relearning | Check IGMP snooping behavior after topology changes, shorten the query interval where appropriate |
| PRP: one LAN failed without anyone noticing | Redundancy hides the failure | Monitor supervision frames and node tables, and alarm on loss of a LAN |
| PRP captures show every frame twice | Normal behavior, since every frame is sent on both LANs | Capture on one LAN, or use a tool that recognizes PRP trailers |
| PRP or HSR frames dropped | A switch or tool rejects frames larger than the usual maximum | Check maximum frame size support on all devices |
| HSR ring slow or overloaded | Aggregate traffic exceeds the ring capacity, or the ring is too large | Reduce traffic per ring, split the ring, or use faster links |
| Devices on a spur lose communication when a single switch fails | Spurs are not protected by the ring | Dual-home critical devices or use a PRP or HSR capable device |
| Cross-connected LAN A and LAN B | Patch error defeats PRP independence and can create a loop | Verify the physical separation and check MAC address tables on both LANs |

#### Diagnostic Approach

1. **Establish the state.** Read ring status or the spanning tree state on each switch, and identify the manager, supervisor, or root.
2. **Check physical layer counters.** Look for link flaps, CRC errors, and speed or duplex mismatches.
3. **Compare configuration across nodes.** Roles, ring ports, domain, VLANs, and priorities.
4. **Capture the redundancy frames.** Look for BPDUs, MRP test frames, DLR beacons, or supervision frames, and check that they arrive as expected.
5. **Reproduce the failure** in a controlled way during a maintenance window and measure the recovery.

**Wireshark display filters**

| Goal | Filter |
| --- | --- |
| Spanning tree BPDUs | `stp` |
| RSTP topology change flag | `stp.flags.tc == 1` |
| MRP frames | `mrp` |
| DLR frames | `dlr` |
| HSR frames | `hsr` |
| PRP frames | `prp` |
| Frames by EtherType | `eth.type == 0x88e3` (MRP), `eth.type == 0x892f` (HSR), `eth.type == 0x80e1` (DLR) |

Dissector availability and names depend on the Wireshark version.

---

### Best Practices

- Define the tolerable outage first, then select the protocol whose measured recovery time is well below it.
- Avoid single points of failure beyond the ring cable itself, including power, uplinks, and the switches that join rings.
- Use one manager or supervisor per ring, assign backup roles where supported, and give supervisors distinct precedence values.
- Never close a ring until every node is configured, and disable conflicting protocols on ring ports.
- Keep unmanaged switches and non-participating devices out of rings.
- Set explicit bridge priorities, mark end-device ports as edge ports, and enable BPDU guard and root guard where the design calls for them.
- Keep rings small and homogeneous, and observe vendor ring size limits.
- Use separate cable routes, power feeds, and switches for the two paths of a redundant design.
- For PRP, keep LAN A and LAN B strictly separate and verify that every switch accepts the larger frame size.
- For HSR, plan the aggregate traffic load of the ring and the ring size against the link rate.
- Allow every required VLAN on all redundant paths, and test multicast behavior after failover.
- Alarm on ring faults and LAN failures so that the first failure is repaired promptly.
- Test failover by pulling cables and powering down nodes, at several positions, and record the measured recovery times.
- Back up configurations of all switches and nodes, and keep them with the PLC project files.

---

**Conclusion**

Network redundancy keeps a control system running through cable breaks and switch failures. RSTP provides loop-free redundancy for general and meshed topologies, but its recovery time can reach seconds. MRP and DLR give ring topologies bounded recovery times in the PROFINET and EtherNet/IP ecosystems. PRP and HSR remove recovery time entirely by duplicating every frame, at the price of a second network or ring-capable nodes with higher load. Reliable designs match the recovery time to the watchdog window of the fastest connection, remove other single points of failure, configure rings with their managers before closing them, monitor for first failures, and verify behavior by deliberately failing links during commissioning.

**Related Topics**

- Managed and unmanaged switches
- VLANs and network segmentation
- Multicast and IGMP snooping
- Quality of Service
- MSTP and per-VLAN spanning tree
- MRP interconnection and ring coupling
- PROFINET system redundancy (S2, R1, R2) and MRPD
- EtherNet/IP DLR redundant gateways
- Link aggregation (LACP)
- VRRP and HSRP gateway redundancy
- IEC 62439 family (DRP, RRP)
- Time-Sensitive Networking frame replication (IEEE 802.1CB)
- Network monitoring with SNMP and syslog
- Network diagnostics with Wireshark
## Redundant Network Architectures

<syllabot_broad_topic/>

A Programmable Logic Controller (PLC) system is only as available as the network that connects its controllers, remote I/O, drives, HMIs, and supervisory systems. A redundant network architecture removes the network as a single point of failure by providing alternate paths, alternate devices, or duplicate transmission so that one failure does not interrupt the control function.

Availability is the fraction of time a function is delivered. For a repairable item it is $A = \text{MTBF}/(\text{MTBF}+\text{MTTR})$, where MTBF is the mean time between failures and MTTR is the mean time to restore. Network redundancy shortens the effective restoration time from hours (manual repair) to a **recovery time** measured in milliseconds to seconds, or to zero when frames are duplicated across independent paths.

The central design question is whether the network recovers before the applications notice. Each cyclic I/O connection has a watchdog (timeout). If the network is interrupted longer than the watchdog, the connection drops, outputs go to their configured fail state, and the process is disturbed even though the redundancy "worked". Protocol choice, topology, and configuration all follow from this constraint.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Single Point of Failure (SPOF) | A component, link, or shared resource whose failure alone interrupts communication |
| Recovery time ($T_{rec}$) | Interval between a fault and the restoration of normal frame delivery |
| Convergence | The process by which switches settle on a new loop-free forwarding topology after a change |
| Loop-free topology | A forwarding arrangement in which no frame can circulate indefinitely; Ethernet has no hop limit at Layer 2, so loops cause broadcast storms |
| Redundancy manager (ring manager) | The ring node that blocks one ring link in normal operation and unblocks it on a fault |
| Blocked (discarding) port | A port that does not forward user data, used to break a physical loop logically |
| Bridge protocol data unit (BPDU) | Control frame used by Spanning Tree protocols |
| Dual-attached node | An end device with two network ports connected to two different network points |
| Doubly Attached Node (DAN) | A device with two ports that implements PRP (DANP) or HSR (DANH) |
| Single Attached Node (SAN) | An ordinary one-port device on a PRP or HSR network |
| RedBox | A device that attaches non-redundant devices to a PRP or HSR network |
| I/O watchdog | The time after which a cyclic connection is declared lost, typically the update interval times a timeout multiplier |
| Gray failure | A degraded but not fully failed condition (for example, a link that is up but dropping frames), often invisible to link-state detection |
| Common-cause failure | One event that disables multiple redundant paths, such as a shared power feed or a shared conduit |
| N-1 capacity | The ability of the surviving network to carry all traffic after any single failure |

### Network Failure Modes

| Failure Mode | Typical Cause | Detected By | Notes |
| --- | --- | --- | --- |
| Cable break or connector fault | Vibration, strain, crushing, corrosion, poor termination | Loss of link signal | Fast to detect; the most common field fault |
| Port or transceiver failure | Component aging, surge damage | Loss of link signal | Often presents like a cable fault |
| Switch hardware failure | Power supply, component wear-out | Loss of link on neighbors | Isolates every device attached to it |
| Switch software crash or hang | Firmware defect, memory exhaustion | Hello, test, or beacon loss | The link may stay up, so link-state detection is not enough |
| Gray failure | EMI, marginal cable, duplex mismatch, failing optics | Error counters, test-frame loss | May not trigger a protocol until the quality is very poor |
| Power loss to a cabinet | Breaker trip, feed loss | Loss of link signal | A common-cause source if redundant paths share the feed |
| Configuration error | Loop, wrong VLAN, wrong port role | Symptoms (storm, isolation) | A frequent cause of large outages |
| Broadcast or multicast storm | Loop, faulty device, misconfigured multicast | Utilization and CPU alarms | Can disable the entire Layer 2 domain |
| Human error | Wrong cable pulled, port disabled | Operations records | Redundancy must tolerate maintenance actions |
| Cyber event | Spoofed control frames, flooding | Monitoring, port security | Redundancy protocols are themselves an attack surface |

**Key Points**

- Protocols that depend only on physical link-down will miss gray failures and failures of devices behind a transparent device. Use protocol-level heartbeats or test frames in addition.
- Redundant topology does nothing for a failure that sits in a shared element such as a single power feed, a single conduit, or a single configuration.
- A network that tolerates one failure is exposed during the repair window. The first failure should be alarmed and repaired promptly.

### Application Tolerance and Recovery Time

Cyclic connections between controllers and I/O have an update interval $T_{upd}$ and a watchdog:

$$T_{wd} = k \cdot T_{upd}$$

where $k$ is the timeout multiplier (commonly configurable, with defaults often between 3 and 4 in industrial Ethernet products, though this varies). The recovery time must be shorter than the smallest watchdog on the affected network:

$$T_{rec} < \min_i T_{wd,i}$$

The recovery time is the sum of four phases:

$$T_{rec} = T_{det} + T_{prop} + T_{reconf} + T_{conv}$$

where $T_{det}$ is fault detection, $T_{prop}$ is propagation of the notification, $T_{reconf}$ is the port state change, and $T_{conv}$ is the time for forwarding tables (MAC address tables) and multicast group state to settle. The worst-case number of consecutive lost updates on a connection is bounded by:

$$N_{lost} \le \left\lceil \frac{T_{rec}}{T_{upd}} \right\rceil$$

For heartbeat-based detection, $T_{det} \le n_{miss} \cdot T_{test}$, where $T_{test}$ is the test-frame interval and $n_{miss}$ is the number of consecutive missed frames that declares a failure.

**Illustrative tolerances** (order-of-magnitude [Inference]; confirm for each application):

| Traffic Type | Typical Tolerance to Interruption |
| --- | --- |
| Synchronized motion and isochronous drives | Microseconds to a few milliseconds; usually needs zero-loss redundancy or a dedicated network |
| PLC to remote I/O cyclic traffic | Tens to hundreds of milliseconds, set by the watchdog |
| Safety communication (a safety connection with its own watchdog) | Set by the safety watchdog; an interruption drives the safe state and causes a shutdown |
| PLC-to-PLC data exchange | Hundreds of milliseconds to seconds |
| SCADA and HMI polling | Seconds |
| Historian and reporting | Minutes if the source buffers data |

**Example: checking protocol recovery against the watchdog**

```python
import math

rpi_ms = 10
timeout_multiplier = 4
watchdog_ms = rpi_ms * timeout_multiplier

options = [
    ("RSTP, worst case (illustrative)", 2000),
    ("MRP 200 ms profile", 200),
    ("MRP 30 ms profile", 30),
    ("Millisecond-class ring (illustrative)", 3),
    ("PRP or HSR", 0),
]

print(f"I/O watchdog: {watchdog_ms} ms")
for name, t_rec in options:
    margin = watchdog_ms - t_rec
    lost = math.ceil(t_rec / rpi_ms)
    status = "PASS" if margin > 0 else "FAIL"
    print(f"{name}: recovery={t_rec} ms, max lost updates={lost}, margin={margin} ms -> {status}")
```

**Output**

```text
I/O watchdog: 40 ms
RSTP, worst case (illustrative): recovery=2000 ms, max lost updates=200, margin=-1960 ms -> FAIL
MRP 200 ms profile: recovery=200 ms, max lost updates=20, margin=-160 ms -> FAIL
MRP 30 ms profile: recovery=30 ms, max lost updates=3, margin=10 ms -> PASS
Millisecond-class ring (illustrative): recovery=3 ms, max lost updates=1, margin=37 ms -> PASS
PRP or HSR: recovery=0 ms, max lost updates=0, margin=40 ms -> PASS
```

The recovery values are illustrative. Real recovery times depend on the protocol, ring size, device models, firmware, and traffic, and must be measured on the installed network. A margin of 10 ms is thin, so a production design should leave more headroom.

**Latency after a path change.** After a ring break, some frames take the long way around. Per-hop delay for a store-and-forward switch is the serialization time plus processing time:

$$t_{hop} = \frac{S}{R} + t_{proc}$$

For a 128-byte frame ($S = 1024$ bits) at $R = 100$ Mbit/s, serialization is 10.24 µs. With an assumed 5 µs of switch processing [Inference], each hop costs 15.24 µs, and a worst-case path of 19 hops adds about 290 µs. A 1500-byte frame costs 120 µs of serialization per hop, so the same path adds about 2.4 ms. Applications with tight jitter budgets must be checked against the longest path, not only the shortest.

### Topology Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" role="img" aria-label="Redundant network topology patterns">
<title>Redundant Network Topology Patterns (svg_diagram)</title>
<rect width="900" height="310" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Redundant Network Topology Patterns (svg_diagram)</text>
<line x1="300" y1="40" x2="300" y2="300" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4,4" />
<line x1="600" y1="40" x2="600" y2="300" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4,4" />

<text x="150" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Single star (no redundancy)</text>

<line x1="150" y1="100" x2="150" y2="130" stroke="`#334155`" stroke-width="2" />

<line x1="150" y1="160" x2="60" y2="210" stroke="`#334155`" stroke-width="2" />

<line x1="150" y1="160" x2="150" y2="210" stroke="`#334155`" stroke-width="2" />

<line x1="150" y1="160" x2="240" y2="210" stroke="`#334155`" stroke-width="2" />

<rect x="110" y="70" width="80" height="30" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="150" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">PLC</text>

<rect x="110" y="130" width="80" height="30" rx="4" fill="`#fee2e2`" stroke="`#991b1b`" stroke-width="1.5" />

<text x="150" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">Switch</text>

<rect x="20" y="210" width="80" height="30" rx="4" fill="`#f3f4f6`" stroke="`#374151`" stroke-width="1.5" />

<text x="60" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">I/O 1</text>

<rect x="110" y="210" width="80" height="30" rx="4" fill="`#f3f4f6`" stroke="`#374151`" stroke-width="1.5" />

<text x="150" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">I/O 2</text>

<rect x="200" y="210" width="80" height="30" rx="4" fill="`#f3f4f6`" stroke="`#374151`" stroke-width="1.5" />

<text x="240" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">Drive</text>

<text x="150" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#991b1b`">Switch failure isolates every device</text>

<text x="150" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#991b1b`">Any cable fault isolates one device</text>

<text x="450" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Dual star (two switches)</text>

<line x1="435" y1="100" x2="390" y2="130" stroke="`#334155`" stroke-width="2" />

<line x1="465" y1="100" x2="510" y2="130" stroke="`#334155`" stroke-width="2" />

<line x1="430" y1="145" x2="470" y2="145" stroke="`#1e40af`" stroke-width="3" />

<line x1="390" y1="210" x2="390" y2="160" stroke="`#334155`" stroke-width="2" />

<line x1="390" y1="210" x2="510" y2="160" stroke="`#334155`" stroke-width="2" />

<line x1="510" y1="210" x2="510" y2="160" stroke="`#334155`" stroke-width="2" />

<line x1="510" y1="210" x2="390" y2="160" stroke="`#334155`" stroke-width="2" />

<rect x="410" y="70" width="80" height="30" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="450" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">PLC</text>

<rect x="350" y="130" width="80" height="30" rx="4" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="1.5" />

<text x="390" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">Switch A</text>

<rect x="470" y="130" width="80" height="30" rx="4" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="1.5" />

<text x="510" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">Switch B</text>

<rect x="350" y="210" width="80" height="30" rx="4" fill="`#f3f4f6`" stroke="`#374151`" stroke-width="1.5" />

<text x="390" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">I/O 1</text>

<rect x="470" y="210" width="80" height="30" rx="4" fill="`#f3f4f6`" stroke="`#374151`" stroke-width="1.5" />

<text x="510" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">I/O 2</text>

<text x="450" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#166534`">Survives one switch or one link failure</text>

<text x="450" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">Devices need two ports and a dual-attach scheme</text>

<text x="750" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Single ring (one link blocked)</text>

<line x1="735" y1="95" x2="765" y2="95" stroke="`#334155`" stroke-width="2" />

<line x1="800" y1="110" x2="800" y2="200" stroke="`#334155`" stroke-width="2" />

<line x1="765" y1="215" x2="735" y2="215" stroke="`#334155`" stroke-width="2" />

<line x1="700" y1="200" x2="700" y2="110" stroke="`#991b1b`" stroke-width="2" stroke-dasharray="6,4" />

<rect x="665" y="80" width="70" height="30" rx="4" fill="`#fef9c3`" stroke="`#854d0e`" stroke-width="1.5" />

<text x="700" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Manager</text>

<rect x="765" y="80" width="70" height="30" rx="4" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="1.5" />

<text x="800" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Client</text>

<rect x="765" y="200" width="70" height="30" rx="4" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="1.5" />

<text x="800" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Client</text>

<rect x="665" y="200" width="70" height="30" rx="4" fill="`#dbeafe`" stroke="`#1e40af`" stroke-width="1.5" />

<text x="700" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Client</text>

<text x="690" y="160" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="`#991b1b`">blocked</text>

<text x="750" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#166534`">Any single link or node failure is bypassed</text>

<text x="750" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#374151`">after the blocked link is opened</text>

</svg>

| Topology | Description | Single-Fault Tolerance | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Single star | All devices connect to one switch | None for the switch; none for each link | Simple, deterministic, easy to diagnose | Switch and every link are SPOFs |
| Line (daisy chain) | Devices connect in series through embedded switches | None | Minimal cabling | Any break isolates everything beyond it |
| Redundant star (dual star) | Each device or each switch uplinks to two switches | Yes, one switch or link | Predictable, easy to reason about | Needs dual-port devices or a protocol that manages the alternate path |
| Ring | A line closed on itself; one link logically blocked | Yes, one link or one node | Low cabling cost, fits machines and long linear plants | Recovery time depends on the protocol and ring size; a second fault splits the ring |
| Ring of rings (coupled rings) | Several rings joined by redundant coupling | Yes, one fault per ring and one coupling fault | Limits the failure domain of each ring | Coupling needs a protocol designed for interconnection |
| Partial or full mesh | Many cross-connections | Yes, often multiple faults | High path diversity and capacity | Complex, needs a loop-free protocol, harder to troubleshoot |
| Parallel networks (dual LAN) | Two physically independent networks, devices attached to both | Yes, an entire LAN can fail | Zero recovery time with PRP; independent failure domains | Doubles infrastructure; all critical devices must be dual-attached |
| Hierarchical (access, distribution, core) | Layered design with redundant uplinks at each layer | Yes, at each layer | Scales to large sites, clear failure domains | Needs consistent protocol design between layers |

### Protocol and Standards Landscape

| Mechanism | Standard or Origin | Layer and Scope | Typical Recovery Behavior | Principal Use |
| --- | --- | --- | --- | --- |
| Rapid Spanning Tree Protocol (RSTP) | IEEE 802.1D-2004 (originally 802.1w) | Layer 2, any topology | Tens of milliseconds to seconds, depends on topology and failure type | General-purpose loop-free redundancy; plant and enterprise networks |
| Multiple Spanning Tree Protocol (MSTP) | IEEE 802.1Q | Layer 2, per-VLAN-group trees | Similar to RSTP | Large networks with many VLANs |
| Media Redundancy Protocol (MRP) | IEC 62439-2 | Layer 2, ring | Profiles of 500, 200, 30, and 10 ms (ring size and device limits apply) | PROFINET and other industrial rings |
| Device Level Ring (DLR) | ODVA, EtherNet/IP | Layer 2, ring of embedded-switch devices | A few milliseconds is commonly cited [Inference] | EtherNet/IP device and machine-level rings |
| Ethernet Ring Protection Switching (ERPS) | ITU-T G.8032 | Layer 2, ring | Designed for fast protection; implementation-dependent | Carrier and industrial rings |
| Vendor-proprietary rings | Various | Layer 2, ring | Product-specific, often fast | Single-vendor networks |
| Link Aggregation (LACP) | IEEE 802.1AX | Layer 2, parallel links between two devices | Typically sub-second | Capacity and link-level redundancy |
| Parallel Redundancy Protocol (PRP) | IEC 62439-3 | Two independent LANs | Zero | Zero-loss redundancy for critical traffic |
| High-availability Seamless Redundancy (HSR) | IEC 62439-3 | Ring with duplicated frames | Zero | Zero-loss redundancy in ring topologies |
| Frame Replication and Elimination for Reliability (FRER) | IEEE 802.1CB | Per-stream replication over disjoint paths | Zero for covered streams | Time-Sensitive Networking (TSN) |
| Virtual Router Redundancy Protocol (VRRP) | RFC 5798 | Layer 3 gateway redundancy | Seconds by default; tunable | Default gateway redundancy |
| Bidirectional Forwarding Detection (BFD) | RFC 5880 | Fast failure detection for routing | Sub-second | Speeds up routing and gateway failover |

IEC 62439 is the series of standards for highly available automation networks. Part 1 covers general concepts and calculation methods. Part 2 specifies MRP, Part 3 specifies PRP and HSR, and other parts define additional protocols (for example, Cross-network Redundancy, Beacon Redundancy, Distributed Redundancy, and Ring-based Redundancy protocols). Which protocols a product supports, and which parts of each specification it implements, is vendor-specific. Industrial automation protocols add their own redundancy features, such as PROFINET media redundancy (MRP and the zero-recovery MRP for Planned Duplication) and EtherNet/IP DLR. Support for PRP in some EtherNet/IP products also exists. Confirm exact support, versions, and limits in the product documentation.

### Spanning Tree Protocols (RSTP and MSTP)

Spanning Tree builds a loop-free tree over any physical topology. Switches elect a **root bridge**, each non-root switch picks the best path to the root (its root port), and redundant links are put into a discarding state.

**Port roles and states (RSTP)**

| Role | Meaning |
| --- | --- |
| Root | Best path toward the root bridge |
| Designated | Best path away from the root on a segment |
| Alternate | Backup path to the root, held in discarding; takes over quickly if the root port fails |
| Backup | Redundant connection to the same segment |
| Edge | Port to an end device that cannot create a loop; forwards immediately |

RSTP port states are discarding, learning, and forwarding. Instead of timers, RSTP uses a proposal and agreement handshake between neighbors, which allows fast transitions on point-to-point links.

**Behavior and limits**

- A direct link failure that is signaled by loss of link is handled quickly. A failure that is not signaled (a hung switch behind a link that stays up) is detected only after missed hello BPDUs, which uses a timer on the order of seconds by default.
- Recovery time varies with the number of switches the handshake must cross and with the topology. Large rings built with RSTP generally recover more slowly than purpose-built ring protocols.
- A topology change makes switches flush forwarding tables, so some unicast traffic floods briefly until tables are relearned.
- RSTP has a limit on bridge diameter (the default design assumes a modest number of switches between any two points). Check the product limits.

**Placement and hardening**

- Set the root bridge deliberately (lowest priority value) on a stable core or distribution switch, and set a designated secondary root. Do not leave root selection to MAC address ordering.
- Enable edge-port behavior only on ports that connect to end devices.
- Use BPDU guard on edge ports so that a stray switch cannot inject spanning-tree control frames, and root guard on ports where a better root must never be accepted.
- Use loop protection features and storm control as a second layer against misconfiguration.

**Example: vendor-neutral RSTP configuration** (illustrative pseudo-syntax; real commands differ between vendors):

```text
! Vendor-neutral illustration, not a real command set
spanning-tree mode rapid
spanning-tree priority 4096            ! deliberate root on distribution switch A
spanning-tree forward-delay 15
spanning-tree max-age 20

interface access-port-1                ! PLC or I/O port
  spanning-tree edge enable
  spanning-tree bpdu-guard enable

interface uplink-1                     ! point-to-point uplink to peer switch
  spanning-tree link-type point-to-point
  spanning-tree root-guard disable

interface uplink-2
  spanning-tree link-type point-to-point
```

MSTP groups VLANs into instances, each with its own tree, which lets different VLANs use different links and so spreads load. It adds configuration complexity, so use it only when load distribution across redundant links is needed.

### Ring Protocols (MRP, DLR, and Related)

Ring protocols are optimized for a single ring. One node (the manager or supervisor) keeps a ring link logically blocked and watches for faults. This avoids the general-purpose handshake of spanning tree and recovers faster.

#### MRP (IEC 62439-2)

- One **Media Redundancy Manager (MRM)** and any number of **Media Redundancy Clients (MRCs)** form a ring.
- The MRM has two ring ports. In normal operation one port blocks user data. Test frames are sent out of both ring ports at a configured interval.
- If test frames stop returning (after a configured count of misses), or a client reports a link change, the MRM declares the ring open, unblocks the secondary port, and signals a topology change so that forwarding tables are flushed.
- When the fault clears, the MRM blocks the port again and flushes tables.
- Recovery behavior is set by a configured recovery profile (500, 200, 30, or 10 ms in the specification), and the maximum ring size depends on the profile and the devices. Verify the supported profiles in each product.
- MRP supports coupling of rings through an interconnection mechanism with interconnection managers and clients, which is how ring-of-rings designs are built.

```mermaid
stateDiagram-v2
    [*] --> RingClosed
    RingClosed: Ring closed with secondary port blocked and test frames circulating
    RingOpen: Ring open with secondary port forwarding
    RingClosed --> RingOpen: Test frames lost or link change notification received
    RingOpen --> RingClosed: Test frames return and secondary port is blocked again
```

```mermaid
sequenceDiagram
    participant M as Ring manager
    participant A as Client A
    participant B as Client B
    participant C as Client C
    M->>A: Test frames on both ring ports
    Note over A,B: Cable between A and B breaks
    A-->>M: Link change notification
    B-->>M: Link change notification
    M->>M: Declare ring open and unblock secondary port
    M->>A: Topology change and table flush
    M->>C: Topology change and table flush
    Note over M,C: Traffic now flows around the open ring in both directions
    A-->>M: Link restored
    M->>M: Block secondary port again and flush tables
```

#### DLR (ODVA)

- DLR is used in EtherNet/IP networks. Every ring node is a device with an embedded two-port switch, so the ring runs through the devices themselves with no separate ring switches.
- A **ring supervisor** sends beacon frames out of both ports and keeps one port blocked for normal traffic. Missing beacons indicate a break, and the supervisor opens the ring and notifies the nodes. Backup supervisors can take over if the active supervisor fails.
- The beacon interval and timeout are short (the defaults are on the order of a few hundred microseconds and about two milliseconds [Inference]), so recovery is typically in the low milliseconds. Verify the figures in the device documentation.
- Rings can include only DLR-capable devices. A standard unmanaged switch or a non-DLR device must not be placed in the ring.

#### Other ring mechanisms

- **ERPS (ITU-T G.8032)** uses a ring protection link that is blocked in normal operation and a protocol that signals failures around the ring.
- **Vendor-proprietary rings** often claim very fast recovery but work only within one vendor's equipment. Interoperability with other vendors' rings usually requires a standard coupling method.

#### Design rules for rings

- Keep rings to the vendor-specified maximum number of nodes. Large rings recover more slowly, add latency, and enlarge the failure domain.
- Use **ring of rings** or several smaller rings per machine or area instead of one very large ring.
- Run one redundancy protocol per ring. Mixing protocols on the same ports, or coupling rings with an undefined method, can create loops or unreliable recovery.
- Connect a ring to the higher level with two uplinks to two different switches, using the coupling method the protocol defines.
- A ring tolerates a single fault. A second fault, which can be a maintenance action done while the first fault is still present, splits it into isolated sections.

### Zero-Recovery-Time Redundancy (PRP, HSR, and FRER)

Protocols that recover by reconfiguring a topology always lose some frames. Zero-recovery protocols avoid this by sending every frame over two paths at the same time, so a single failure removes one copy and the other arrives unharmed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-label="PRP and HSR structures">
<title>PRP and HSR Structures (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">PRP and HSR Structures (svg_diagram)</text>
<line x1="450" y1="40" x2="450" y2="320" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4,4" />

<text x="225" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">PRP: two independent LANs</text>

<rect x="30" y="80" width="390" height="16" fill="`#1e40af`" />

<text x="40" y="93" font-family="Arial, sans-serif" font-size="11" fill="`#ffffff`">LAN A</text>

<rect x="30" y="220" width="390" height="16" fill="`#166534`" />

<text x="40" y="233" font-family="Arial, sans-serif" font-size="11" fill="`#ffffff`">LAN B</text>

<line x1="100" y1="130" x2="100" y2="96" stroke="`#334155`" stroke-width="2" />

<line x1="100" y1="166" x2="100" y2="220" stroke="`#334155`" stroke-width="2" />

<line x1="225" y1="130" x2="225" y2="96" stroke="`#334155`" stroke-width="2" />

<line x1="225" y1="166" x2="225" y2="220" stroke="`#334155`" stroke-width="2" />

<line x1="350" y1="130" x2="350" y2="96" stroke="`#334155`" stroke-width="2" />

<line x1="350" y1="166" x2="350" y2="220" stroke="`#334155`" stroke-width="2" />

<rect x="55" y="130" width="90" height="36" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="100" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">DANP</text>

<rect x="180" y="130" width="90" height="36" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="225" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">DANP</text>

<rect x="305" y="130" width="90" height="36" rx="4" fill="`#fef9c3`" stroke="`#854d0e`" stroke-width="1.5" />

<text x="350" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">RedBox</text>

<text x="225" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">The sender puts one copy of each frame on LAN A and one on LAN B.</text>

<text x="225" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">The receiver keeps the first copy and discards the second.</text>

<text x="225" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#166534`">No switchover, so a single failure loses no frames.</text>

<text x="675" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111827`">HSR: ring with duplicated frames</text>

<line x1="585" y1="101" x2="765" y2="101" stroke="`#334155`" stroke-width="2" />

<line x1="810" y1="117" x2="810" y2="195" stroke="`#334155`" stroke-width="2" />

<line x1="765" y1="211" x2="585" y2="211" stroke="`#334155`" stroke-width="2" />

<line x1="540" y1="195" x2="540" y2="117" stroke="`#334155`" stroke-width="2" />

<rect x="495" y="85" width="90" height="32" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="540" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">DANH 1</text>

<rect x="765" y="85" width="90" height="32" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="810" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">DANH 2</text>

<rect x="765" y="195" width="90" height="32" rx="4" fill="`#dcfce7`" stroke="`#166534`" stroke-width="1.5" />

<text x="810" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">DANH 3</text>

<rect x="495" y="195" width="90" height="32" rx="4" fill="`#fef9c3`" stroke="`#854d0e`" stroke-width="1.5" />

<text x="540" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111827`">RedBox</text>

<text x="675" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Each frame is sent in both</text>

<text x="675" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">directions around the ring.</text>

<text x="675" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Nodes have two ports and forward frames, so no ring switches are used.</text>

<text x="675" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111827`">Duplicates are discarded at the destination.</text>

<text x="675" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#166534`">A single break loses no frames.</text>

</svg>

#### PRP

- Two completely separate LANs (LAN A and LAN B) have no connection between them. Each critical device is a DANP with one port on each LAN.
- The sender adds a six-octet **Redundancy Control Trailer** to each frame, containing a sequence number and LAN identifier, and sends one copy on each LAN. The receiver delivers the first copy and drops the duplicate using the sequence number.
- Non-redundant devices (SANs) attach to one LAN directly, or through a RedBox that makes them appear dual-attached.
- Because there is no failover, the recovery time is zero. The LANs can use any topology, including rings running their own protocols.
- The cost is double infrastructure, double the cabling, and double the monitoring. A PRP network must be monitored actively, because it keeps working with one LAN down and can sit in a degraded, unprotected state unnoticed.
- Strong independence between the LANs is what delivers the benefit. Separate power feeds, separate cable routes, and separate configuration management reduce common-cause failure.

#### HSR

- Devices form a ring, and every device has two ports and forwards frames itself. There are no separate ring switches.
- The sender inserts a six-octet **HSR tag** and sends one copy in each direction. The destination keeps the first and discards the second. Recovery time is zero for a single break.
- Multicast and broadcast frames traverse the ring until they return to the sender, so ring load can approach the sum of all sources. Plan capacity accordingly.
- Rings are joined through coupling devices (often called QuadBoxes) or RedBoxes. Ring size and per-hop latency limit what is practical.
- Both PRP and HSR require devices or interface boxes that implement the protocol. Support is vendor-specific, so confirm that all critical devices and the coupling devices implement the same version of IEC 62439-3.

#### FRER (IEEE 802.1CB)

FRER, part of Time-Sensitive Networking, replicates selected traffic streams over disjoint paths and eliminates the duplicates at the destination. Unlike PRP and HSR, it works on identified streams rather than on all traffic, and it needs bridges that support the feature and a stream management system. The industrial profile work built on TSN is evolving, so verify the current standard status and product support before relying on it.

### Link Aggregation and Layer 3 Redundancy

**Link aggregation (LACP, IEEE 802.1AX)** bundles parallel links between two devices into one logical link, so that a cable failure shifts traffic to the remaining links. Link-down is detected immediately, and the LACP protocol itself uses a one-second (fast) or thirty-second (slow) exchange interval with a timeout of three intervals. Aggregation protects against link failures, not against failure of the switch at one end. To remove the switch as a SPOF, use a multi-chassis mechanism (vendor-specific: stacking, virtual switching, or multi-chassis link aggregation), which presents two physical switches as one logical device to the peer. Hashing distributes flows across links, so a single flow never exceeds the capacity of one link.

**Layer 3 redundancy** applies where traffic crosses subnets, for example between the control network and the site operations network.

- **Gateway redundancy** (VRRP, or vendor equivalents such as HSRP) lets two routers share a virtual gateway address. If the active router fails, the standby takes over. Default timers give a recovery of seconds and can be tuned lower at the cost of stability.
- **Routing protocols with fast detection** such as OSPF accelerated by BFD detect failures in tens to hundreds of milliseconds.
- **Equal-cost multipath (ECMP)** uses several paths at once and removes failed paths from the set.
- **Firewall pairs** run in active-standby or active-active high availability, with a dedicated link for state synchronization. The firewall pair at the boundary of the control zone is itself a single point of failure unless it is redundant.

### Attaching PLCs and Devices

How a controller or I/O device attaches to the network defines its redundancy options.

| Attachment Method | Description | Characteristics |
| --- | --- | --- |
| Single port | One connection to one switch | Cable and switch are SPOFs |
| Embedded two-port switch | Two ports with a built-in switch; devices chain or form a ring | Supports ring protocols (MRP, DLR); the device's switch is in the data path, so a powered-off device may break the ring unless it bypasses |
| Two independent interfaces on different networks | Each interface has its own address and network | Application must handle two paths; used for separate control and supervisory networks or for application-level redundancy |
| Dual-attach with bonding or active-standby | Two ports act as one interface; the standby takes over | Needs support in the device; failover time depends on the implementation |
| PRP or HSR dual attachment | Two ports transmit and receive duplicates | Zero recovery; requires protocol support |

**Key Points**

- The two ports of a controller that provides a ring (embedded switch) are not the same as two ports on separate networks. The first adds ring redundancy for devices connected in series. The second adds network redundancy only if the application and protocols are built for it.
- Redundant controller pairs (two PLCs that synchronize state so one can take over) need their own synchronization link. That link should be dual and independent, and the connections from each controller to the I/O network should go to different switches.
- Remote I/O stations are usually single-attached and therefore remain SPOFs even in a network with redundant switches. Their field wiring is also a SPOF.

**Example: finding single points of failure in a topology**

This script models a topology as a graph and reports switches and links whose failure partitions the network. It checks topology only, not shared power, shared conduits, or software.

```python
from collections import defaultdict, deque


def connected(nodes, edge_list):
    if not nodes:
        return True
    adj = defaultdict(set)
    for a, b in edge_list:
        adj[a].add(b)
        adj[b].add(a)
    start = next(iter(nodes))
    seen, queue = {start}, deque([start])
    while queue:
        n = queue.popleft()
        for m in adj[n]:
            if m not in seen:
                seen.add(m)
                queue.append(m)
    return seen == nodes


def analyze(name, edges):
    nodes = {n for e in edges for n in e}
    spof_nodes = sorted(
        n for n in nodes
        if not connected(nodes - {n}, [e for e in edges if n not in e])
    )
    spof_links = [
        f"{a}-{b}" for a, b in edges
        if not connected(nodes, [e for e in edges if e != (a, b)])
    ]
    print(name)
    print(f"  SPOF nodes: {', '.join(spof_nodes) or 'none'}")
    print(f"  SPOF links: {', '.join(spof_links) or 'none'}")


single_attached = [
    ("PLC", "SW_A"), ("SCADA", "SW_A"),
    ("SW_A", "SW_B"), ("SW_B", "SW_C"), ("SW_C", "SW_A"),
    ("SW_B", "IO1"), ("SW_C", "IO2"),
]

dual_attached = [
    ("PLC", "SW_A"), ("PLC", "SW_B"),
    ("SCADA", "SW_A"), ("SCADA", "SW_C"),
    ("SW_A", "SW_B"), ("SW_B", "SW_C"), ("SW_C", "SW_A"),
    ("IO1", "SW_B"), ("IO1", "SW_C"),
    ("IO2", "SW_C"), ("IO2", "SW_A"),
]

analyze("Single-attached ring", single_attached)
analyze("Dual-attached ring", dual_attached)
```

**Output**

```text
Single-attached ring
  SPOF nodes: SW_A, SW_B, SW_C
  SPOF links: PLC-SW_A, SCADA-SW_A, SW_B-IO1, SW_C-IO2
Dual-attached ring
  SPOF nodes: none
  SPOF links: none
```

The switch ring protects the three inter-switch links, but every end device is attached by a single link, so each switch and each access link is still a single point of failure for the devices behind it. Dual-attaching the end devices removes the topological SPOFs, provided the devices and protocols support it.

### Physical Layer, Power, and Environment

Many network outages trace to physical causes, and many redundant designs fail through shared physical resources.

- **Path diversity.** Route redundant links through different conduits, trays, and, where possible, different building paths. Two cables in one tray are one failure domain for a crush, fire, or flood.
- **Power diversity.** Feed redundant switches from independent power sources (separate circuits, separate power supplies, or separate UPS units). Use switches with dual power inputs where available. A redundant pair on a single feed has a common-cause SPOF.
- **Cable and connector quality.** Use industrial-grade cabling and connectors for the environment, strain relief, correct shielding and grounding, and professional termination. Fiber removes electromagnetic interference and ground potential differences over distance.
- **Environmental limits.** Respect temperature, humidity, vibration, and ingress ratings. Heat shortens component life and increases failure rates.
- **Labeling and documentation.** Label both ends of every cable and keep up-to-date drawings. A wrong cable pulled during a fault is a common way to turn one failure into two.
- **Grounding and EMC.** Follow the cabling guidelines of the industrial Ethernet profile in use, and separate network cables from power and drive cables.

### Layered Reference Architecture

A typical plant design combines several mechanisms, each placed where it fits.

```mermaid
flowchart TD
    subgraph SITE["Site operations and DMZ"]
        FWA["Firewall A"] <-->|"HA link"| FWB["Firewall B"]
        SCADA["SCADA and historian servers"]
    end
    subgraph DIST["Redundant distribution"]
        DS1["Distribution switch 1"] <-->|"Inter-switch link"| DS2["Distribution switch 2"]
    end
    subgraph RING1["Cell ring 1"]
        R1M["Ring manager"] --- R1A["Controller"] --- R1B["Remote I/O 1"] --- R1C["Drive 1"] --- R1M
    end
    subgraph RING2["Cell ring 2"]
        R2M["Ring manager"] --- R2A["Controller"] --- R2B["Remote I/O 2"] --- R2C["Drive 2"] --- R2M
    end
    FWA --- DS1
    FWB --- DS2
    SCADA --- DS1
    SCADA --- DS2
    R1M --- DS1
    R1C --- DS2
    R2M --- DS1
    R2C --- DS2
```

**Key Points**

- Each cell or machine has its own ring, which limits the failure domain and the ring size. Each ring has two uplinks to two different distribution switches.
- The distribution layer is a redundant pair. Gateway redundancy or routed uplinks handle the layer between zones.
- The firewall pair at the zone boundary is redundant, with a dedicated synchronization link.
- Critical traffic that cannot tolerate even a short interruption can use a dedicated PRP network or an HSR ring instead of the shared design.
- The control network and the supervisory network can have different redundancy levels, matched to their tolerance.

### Selecting an Architecture

```mermaid
flowchart TD
    A["Maximum tolerable network interruption"] --> B{"Zero frame loss required"}
    B -->|"Yes"| C{"Two separate LANs or a ring"}
    C -->|"Two LANs"| D["PRP"]
    C -->|"Ring"| E["HSR or planned duplication in the industrial protocol"]
    B -->|"No"| F{"Tolerable interruption under about 50 ms"}
    F -->|"Yes"| G["Fast ring such as MRP fast profile or DLR verified by test"]
    F -->|"No"| H{"Tolerable interruption under about 1 s"}
    H -->|"Yes"| I["MRP standard profile or ERPS or tuned RSTP"]
    H -->|"No"| J["RSTP or MSTP with LACP uplinks"]
```

The thresholds in the flowchart are illustrative [Inference]. The final choice depends on measured recovery times, the smallest watchdog on the network, and product support.

| Criterion | Redundant Star or RSTP | Single Ring (MRP or DLR) | PRP | HSR |
| --- | --- | --- | --- | --- |
| Recovery time | Tens of ms to seconds | Milliseconds to hundreds of ms | Zero | Zero |
| Infrastructure cost | Moderate | Low | High (two LANs) | Moderate (nodes forward) |
| Device requirements | Any Ethernet device | Ring-capable devices or ring switches | DANP or RedBox | DANH or RedBox |
| Topology freedom | High | Ring | Any per LAN | Ring |
| Capacity after fault | Depends on design | Concentrated on remaining ring links | Full on each LAN | Each ring link carries duplicated traffic |
| Operational complexity | Moderate | Low to moderate | Higher (two networks) | Moderate |
| Suited to | Plant backbones, mixed devices | Machines, cells, linear plants | Critical zero-loss traffic | Zero-loss rings, substations |

### Convergence, Multicast, and Time Synchronization

**Forwarding table flush.** After a topology change, switches must discard learned MAC address entries or unicast frames follow stale paths. Protocols signal this with topology change messages (Spanning Tree), flush frames (ring protocols), or explicit notifications. Products differ in how quickly and how completely they flush, which affects the effective recovery time.

**Multicast.** Industrial protocols often use multicast for I/O traffic, and switches control it with IGMP snooping. On redundant networks:

- Provide a querier, and make it redundant so that group membership survives the loss of one switch.
- After a topology change, group state must be rebuilt toward the new path. Slow multicast convergence can extend an outage even after the unicast path has recovered.
- Verify in testing that multicast I/O connections recover as fast as unicast ones.

**Time synchronization.** Precision Time Protocol (IEEE 1588) depends on predictable path delays. A ring reconfiguration changes the path and can disturb synchronization for a short time. Redundant grandmaster clocks and PTP-aware redundancy profiles are used where time accuracy is critical.

**Broadcast domain size.** Large Layer 2 domains increase the damage of a loop or storm. Segment with VLANs and routing, use storm control, and keep each redundant Layer 2 domain within the size the protocol supports.

### Capacity and N-1 Design

After a failure, traffic is rerouted, and links near the failure can carry much more than before. A redundant network must carry the full load after any single failure:

$$\text{Utilization}_{post} = \frac{L_{existing} + L_{rerouted}}{C} \le U_{max}$$

where $L_{existing}$ is the traffic already on a link, $L_{rerouted}$ is the traffic added by the failure, $C$ is the link capacity, and $U_{max}$ is the design limit (a conservative limit such as 50% is a common planning assumption [Inference]). In a ring, the links next to the manager and the break can carry all traffic from several cells. Check the worst-case failure position, not only the average. Also account for protocol overhead: PRP and HSR duplicate every frame, and ring and spanning-tree protocols add control traffic.

### Availability Analysis

The availability of a network path is the combination of its series elements (links, switches) and its redundancy structure. For an element with a mean time to repair of MTTR:

$$U_i = \frac{\text{MTTR}}{\text{MTBF}_i + \text{MTTR}}, \qquad U_{path} \approx \sum_i U_i$$

The sum is a rare-event approximation valid when each $U_i \ll 1$. For two independent redundant paths with a common-cause fraction $\beta$, the beta-factor model gives:

$$U_{red} \approx \left[(1-\beta)\,U_{path}\right]^2 + \beta\, U_{path}$$

The second term, the common-cause contribution, usually dominates once $\beta$ exceeds even a small value, which is why independent power, routes, and configuration matter more than adding a third element.

**Example: comparing topologies between a controller and a remote I/O node**

All figures are illustrative and not vendor data [Inference]. The model excludes the end devices themselves (identical in every case), assumes perfect failover detection, and counts only unavailability, not the brief interruption during each recovery.

```python
MIN_PER_YEAR = 525_600
MTTR_H = 8.0


def unavail(mtbf_h):
    return MTTR_H / (mtbf_h + MTTR_H)


u_sw = unavail(300_000)       # switch or ring device
u_ln = unavail(1_000_000)     # cable pair with connectors


def with_ccf(u_path, beta):
    return ((1 - beta) * u_path) ** 2 + beta * u_path


u_star = 2 * u_ln + u_sw              # controller - switch - I/O node
u_ring_path = 4 * u_ln + 3 * u_sw     # one way around an 8-device ring
u_lan = 2 * u_ln + u_sw               # one of two independent LANs

cases = [
    ("Single star", u_star),
    ("Ring, 8 devices, beta=0.05", with_ccf(u_ring_path, 0.05)),
    ("PRP, beta=0.05", with_ccf(u_lan, 0.05)),
    ("PRP, separated routes, beta=0.01", with_ccf(u_lan, 0.01)),
]

base = u_star * MIN_PER_YEAR
for name, u in cases:
    d = u * MIN_PER_YEAR
    print(f"{name}: U={u:.3e}, downtime={d:.3f} min/yr, improvement={base / d:.1f}x")
```

**Output**

```text
Single star: U=4.267e-05, downtime=22.425 min/yr, improvement=1.0x
Ring, 8 devices, beta=0.05: U=5.611e-06, downtime=2.949 min/yr, improvement=7.6x
PRP, beta=0.05: U=2.135e-06, downtime=1.122 min/yr, improvement=20.0x
PRP, separated routes, beta=0.01: U=4.284e-07, downtime=0.225 min/yr, improvement=99.6x
```

**Conclusions from the example**

- In the single star, the switch alone contributes about 14.0 of the 22.4 minutes per year, and the two links contribute the rest.
- Redundancy reduces downtime by large factors, but the gain is limited by the common-cause term, not by the independent double-fault term.
- Reducing $\beta$ from 0.05 to 0.01 through separate routes and power improves the PRP result about fivefold, which is more than most protocol choices change.
- Each ring or PRP failover also causes (or avoids) an interruption of $T_{rec}$ that this availability figure does not capture. A network with high availability can still trip connections if $T_{rec}$ exceeds the watchdog.

### Monitoring and Diagnostics

A redundant network that has lost its redundancy still looks healthy, so monitoring is part of the architecture.

| Signal | Why It Matters |
| --- | --- |
| Redundancy status (ring closed or open, manager state, active LAN) | Shows whether the system is protected right now |
| Topology change counters and timestamps | Reveals unexplained or repeated reconfigurations and flapping links |
| Port error counters (CRC, drops, collisions) and link flaps | Early warning of gray failures and cable or connector degradation |
| Link utilization and discard counters | Detects overload after a reroute |
| PRP and HSR duplicate and discard statistics, per-LAN link status | Shows that one LAN or direction has silently failed |
| Device and switch diagnostics (temperature, power input A and B status, supervisor state) | Predicts hardware failures and loss of power redundancy |
| LLDP neighbor data | Verifies that the physical topology matches the documented design |
| Configuration and firmware versions | Catches drift between devices that should match |
| Protocol diagnostic alarms from the controller (device lost, connection timeout) | Shows application-level impact of a network event |

Forward these as alarms to the SCADA or maintenance system, using SNMP traps, syslog, and industrial protocol diagnostics. A lost redundancy alarm (ring open, one LAN down, one power input down) should have a defined priority and response time, because it marks the beginning of the repair window.

### Commissioning and Testing

Test every failure mode on the installed network, under load, and measure the result. Do not accept vendor recovery figures without testing.

| Test | Method | Expected Result |
| --- | --- | --- |
| Link failure at several positions | Pull a cable at the start, middle, and end of the ring or path | Recovery within the specification; no connection timeouts |
| Switch or device power loss | Remove power from each type of node in turn | Traffic bypasses it; alarms raised; recovery within the specification |
| Manager or supervisor failure | Power off the ring manager or supervisor | A backup takes over, or the ring remains stable; behavior as designed |
| Restoration | Reconnect the cable or restore power | Ring or LAN returns to normal without a second interruption beyond the specification |
| Second fault | Create a second failure while the first is present | Behavior is understood and documented (isolation of a section, alarms) |
| One PRP LAN or one HSR direction down | Disable a LAN or break the ring | No frame loss; degraded-redundancy alarm raised |
| Loop and storm resistance | Connect a spare cable between two ports of the same switch in a lab or isolated test | Loop is blocked or detected; the network is not flooded |
| Maximum load | Repeat failure tests at peak traffic | Recovery within the specification at worst-case load |
| Multicast and time sync | Observe multicast I/O and PTP during failover | Multicast streams and time sync recover within tolerance |
| Application impact | Record key process values and connection diagnostics during each test | No connection loss, no output disturbance beyond the acceptance limit |

**Example: measuring recovery time from a test stream**

A traffic generator sends numbered frames at a fixed period through the network while a fault is created. The receiver logs arrival times. The largest gap reveals the outage.

```python
period_ms = 1.0
arrivals_ms = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 47, 48, 49, 50, 51, 52]

gaps = [
    (a, b, b - a)
    for a, b in zip(arrivals_ms, arrivals_ms[1:])
    if (b - a) > 1.5 * period_ms
]

for a, b, g in gaps:
    lost = round(g / period_ms) - 1
    print(f"Gap from {a} ms to {b} ms: {g} ms, about {lost} frames lost, outage ~ {g - period_ms} ms")

worst = max((g for _, _, g in gaps), default=0)
print(f"Worst-case measured recovery: {(worst - period_ms) if gaps else 0} ms")
```

**Output**

```text
Gap from 10 ms to 47 ms: 37 ms, about 36 frames lost, outage ~ 36.0 ms
Worst-case measured recovery: 36.0 ms
```

Repeat each test several times and at different fault positions, because recovery times vary. Record the worst case and compare it with the smallest watchdog. Use a hardware timestamping tool or a mirrored port with synchronized capture when millisecond precision matters.

### Configuration Parameters

Parameter names, ranges, and defaults differ between products. The following are the kinds of settings a redundant network design must define.

| Parameter | Purpose | Illustrative Setting |
| --- | --- | --- |
| Redundancy protocol and role per device | Which ring or tree role each node plays | One manager per ring; clients elsewhere |
| Recovery profile or timers | Trades recovery speed against tolerance of transients | The profile that meets the watchdog with margin |
| Root bridge and secondary root priorities | Deterministic tree | Lowest priority on core switch A, next lowest on B |
| Edge port and BPDU guard | Protects the tree from end-device mistakes | Enabled on all end-device ports |
| Ring ports | Which two ports form the ring | Fixed, documented ports |
| Test and heartbeat intervals and miss counts | Detection speed and stability | Short enough to meet $T_{det}$, long enough to avoid false alarms |
| Storm control thresholds | Limits damage from loops or faulty devices | Percentage thresholds for broadcast and multicast |
| IGMP snooping and querier | Multicast behavior | Querier on two switches with election |
| VLAN design | Segmentation and failure containment | Separate VLANs for control, safety, and supervisory traffic |
| I/O update interval and timeout multiplier | Sets the application watchdog | Chosen so that $T_{wd} > T_{rec}$ |
| Unused ports | Reduces risk of mistakes and attacks | Disabled |

### Maintenance and Change Management

- **Back up configurations** of every switch and ring device, and keep firmware versions consistent. A replacement device must be pre-configured with the same role and settings *before* it is connected. A factory-default switch inserted into a ring or tree can create a loop or an unintended root.
- **Treat maintenance as a fault.** Opening a ring to work on a device turns it into a line with no redundancy. Schedule the work, alarm the state, and do not work on two points at once.
- **One change at a time** during network changes, with a rollback plan, because redundancy protocols can amplify configuration mistakes.
- **Repair promptly.** The system is exposed to a second failure until the first is fixed. Keep spares of critical switches, transceivers, and cables on site, and set response targets in service agreements.
- **Test periodically.** Run failover tests on a schedule to detect latent faults, such as a failed second power supply, a disabled backup supervisor, or a degraded cable.
- **Keep documentation current.** Maintain topology drawings, port assignments, cable labels, and role assignments, and update them with every change.

### Security Considerations

Availability is one of the core security objectives for industrial systems (resource availability is one of the foundational requirements of the IEC 62443 series), and redundancy protocols create their own risks.

- **Control-frame injection.** An attacker or a faulty device on an edge port can send spanning-tree frames, ring test frames, or beacon frames, and so change the root bridge or force reconfigurations. Use BPDU guard, root guard, port security, and restrict ring and redundancy control frames to the ring ports.
- **Disruption by forced reconfiguration.** Repeated topology changes can degrade or interrupt service. Alarm on topology change rates.
- **Management plane.** Protect switch management with authentication, role-based access, encrypted protocols, and a separate management network. Restrict who can change redundancy settings.
- **Segmentation.** Use VLANs and firewalls to bound the effect of a compromised device. Redundant conduits between zones should enforce the same policy on both paths.
- **Unused ports and services.** Disable unused ports and unnecessary services, and log link changes.
- **Dual networks.** A PRP deployment doubles the attack surface unless both LANs are managed to the same standard.
- **Recovery.** Include network device configurations in backup and recovery plans, and test restoration.

### Common Pitfalls

- Treating a redundant switch pair as complete redundancy while end devices, I/O stations, power feeds, and field wiring remain single points of failure.
- Choosing a protocol whose recovery time exceeds the I/O watchdog, so connections drop during a "successful" failover.
- Relying on vendor recovery figures without testing at the plant's ring size, load, and fault positions.
- Using unmanaged switches in a redundant network, which provide no loop protection.
- Mixing redundancy protocols on the same ports or coupling rings without a defined method.
- Building very large rings or very large Layer 2 domains, which slow recovery and enlarge the failure domain.
- Leaving the spanning tree root to default election, so that a poorly placed or unstable switch becomes the root.
- Enabling edge-port behavior on uplinks, or omitting BPDU guard on edge ports.
- Running redundant paths through the same conduit, tray, or power feed.
- Ignoring gray failures because link status looks normal.
- Skipping alarms for lost redundancy, so a degraded network runs unnoticed until the second failure.
- Overlooking multicast recovery, so that unicast traffic returns while multicast I/O connections stay down.
- Replacing a failed switch with an unconfigured unit connected directly into the ring.
- Capacity planned for normal operation only, so a reroute overloads the surviving links.
- Treating redundancy as a substitute for safety design: a safety function has its own communication and integrity requirements, and an interruption in a safety connection normally causes a safe-state trip.

**Conclusion**

Redundant network architectures keep PLC communication running through cable faults, device failures, and maintenance actions by providing alternate paths or duplicate transmission. The architecture must be chosen against the application's tolerance: the network recovery time has to be shorter than the smallest watchdog on the network, or a successful failover still causes connection timeouts. General-purpose protocols such as RSTP suit backbones and mixed networks, ring protocols such as MRP and DLR give fast recovery at low cost on machine and cell networks, and PRP and HSR deliver zero recovery time at the price of duplicated infrastructure and protocol-capable devices. Quantitative analysis shows that common-cause failures, shared power, shared routes, and single-attached devices usually limit availability more than the choice of protocol. Effective designs therefore eliminate single points of failure in order of their contribution, keep failure domains small, provide capacity for the post-failure load, harden the protocols against misuse, monitor the redundancy state continuously, and verify every claim by testing on the installed system. Behavior, limits, and recovery times vary by vendor, product, firmware version, and configuration, so confirm each against current product documentation.

**Related Topics**

- Hot Standby and Warm Standby Controllers
- Media Redundancy Protocol and Device Level Ring Configuration
- Parallel Redundancy Protocol and High-availability Seamless Redundancy Deployment
- Rapid Spanning Tree Protocol Design and Hardening
- Redundant Power Supply and Uninterruptible Power Design
- Time-Sensitive Networking and Frame Replication
- Industrial Network Segmentation and Zone Design
- Multicast and IGMP Management for Industrial Protocols
- Network Monitoring and Diagnostics for Operational Technology
- Redundant I/O and Field Device Wiring
- Availability Modeling with Reliability Block Diagrams and Markov Chains
- Network Commissioning and Failover Test Procedures
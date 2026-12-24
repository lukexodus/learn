## IEEE 802.1 TSN Standards Overview


### Overview

**Time-Sensitive Networking (TSN)** is a collection of IEEE 802.1 (bridging) and IEEE 802.3 (Ethernet MAC/PHY) standards that add **bounded latency, low jitter, and high reliability** to standard switched Ethernet while allowing deterministic and best-effort traffic to share the same links. TSN evolved from the **Audio Video Bridging (AVB)** task group. The IEEE 802.1 AVB Task Group was renamed the **TSN Task Group** in 2012 as its scope expanded from audio/video streaming to industrial automation, automotive, aerospace, and energy applications.

Classical Ethernet with strict priority queuing cannot provide hard latency guarantees because transmission is non-preemptive, queues are unsynchronized, and misbehaving talkers can overload shared resources. TSN addresses these gaps with five groups of building blocks:

1. **Time synchronization**: a common sense of time across all bridges and end stations (IEEE 802.1AS).
2. **Bounded low latency**: shapers, schedulers, and preemption that control when frames are transmitted (802.1Qav, 802.1Qbv, 802.1Qbu/802.3br, 802.1Qch, 802.1Qcr).
3. **Ultra-reliability**: seamless redundancy, path control, and per-stream protection (802.1CB, 802.1Qca, 802.1Qci).
4. **Resource management**: stream reservation and network configuration (802.1Qat, 802.1Qcc, 802.1Qdd, YANG models).
5. **Profiles**: selections of options for specific domains (IEC/IEEE 60802 for industrial automation, IEEE 802.1BA for AV, IEEE P802.1DG for automotive, and others).

**Key Points**

- TSN is not a single protocol. It is a toolbox of standards that are selected, combined, and configured per application.
- Most TSN standards are amendments that were merged into the base **IEEE 802.1Q** standard (for example, 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1Qch, and 802.1Qcc are now clauses of 802.1Q-2018 or later revisions). Amendment letters remain in common use as feature names.
- TSN operates at Layer 2. Application protocols such as OPC UA PubSub, PROFINET, EtherNet/IP (CIP), and DDS run on top of it.
- Hard real-time guarantees require that **all** devices on the path support and are configured for the chosen mechanisms. A single non-TSN bridge on the path breaks the guarantee for the streams crossing it.
- Standard status, clause numbers, and feature maturity change between revisions. [Unverified] Verify against the current IEEE 802.1 publications and the IEC/IEEE 60802 draft or final text before implementing.

---

### Evolution and Standards Landscape

| Era | Group / name | Focus | Representative standards |
| --- | --- | --- | --- |
| Early 2000s | IEEE 802.1 AVB | Synchronized, low-latency audio/video over Ethernet | 802.1AS (gPTP), 802.1Qat (SRP), 802.1Qav (forwarding and queuing for time-sensitive streams) |
| 2012 onward | IEEE 802.1 TSN | Hard real-time for industrial, automotive, aerospace | 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB, 802.1Qcc, 802.1Qch, 802.1Qcr and others |
| Later | Profiles and extensions | Domain-specific selections, configuration models, security | IEC/IEEE 60802, IEEE 802.1DG, IEEE 802.1DF, 802.1ASdm, 802.1Qdj |

Related but distinct bodies and specifications:

| Body / specification | Role |
| --- | --- |
| IEEE 802.1 TSN Task Group | Develops the Layer 2 bridging mechanisms |
| IEEE 802.3 | Defines MAC and PHY features such as frame preemption (802.3br) and PHYs for industrial and automotive links |
| IEC/IEEE 60802 | Joint IEC SC65C/IEEE 802.1 profile "TSN Profile for Industrial Automation" |
| AVnu Alliance | Interoperability testing and certification for AV, automotive, and industrial TSN |
| OPC Foundation | OPC UA PubSub and OPC UA FX (Field eXchange) over TSN |
| ODVA, PI (PROFIBUS and PROFINET International), CC-Link Partner Association | Adapting EtherNet/IP, PROFINET, and CC-Link IE to TSN |
| IETF DetNet | Layer 3 deterministic networking, complementary to TSN at Layer 2 |

---

### Architecture and Conceptual Model

A TSN network consists of **talkers** (stream sources), **listeners** (stream sinks), and **bridges** (TSN-capable switches) between them. A **stream** is a unidirectional flow of data from one talker to one or more listeners, identified by a stream ID and described by its traffic specification (maximum frame size, frames per interval, interval) and latency requirement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-weight="bold" font-size="15">TSN Toolbox Map (svg_diagram)</text>
<rect x="10" y="40" width="210" height="370" rx="8" fill="#e3f2fd" stroke="#0d47a1" />
<text x="115" y="62" text-anchor="middle" font-weight="bold" fill="#0d47a1">Time sync</text>
<rect x="25" y="80" width="180" height="46" rx="4" fill="#fff" stroke="#0d47a1" />
<text x="115" y="100" text-anchor="middle">802.1AS gPTP</text>
<text x="115" y="116" text-anchor="middle">(802.1AS-2020 rev.)</text>
<rect x="25" y="140" width="180" height="46" rx="4" fill="#fff" stroke="#0d47a1" />
<text x="115" y="160" text-anchor="middle">IEEE 1588 PTP</text>
<text x="115" y="176" text-anchor="middle">(profile basis)</text>
<rect x="235" y="40" width="210" height="370" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="340" y="62" text-anchor="middle" font-weight="bold" fill="#e65100">Bounded latency</text>
<rect x="250" y="80" width="180" height="40" rx="4" fill="#fff" stroke="#e65100" />
<text x="340" y="105" text-anchor="middle">802.1Qav credit-based shaper</text>
<rect x="250" y="130" width="180" height="40" rx="4" fill="#fff" stroke="#e65100" />
<text x="340" y="155" text-anchor="middle">802.1Qbv time-aware shaper</text>
<rect x="250" y="180" width="180" height="40" rx="4" fill="#fff" stroke="#e65100" />
<text x="340" y="205" text-anchor="middle">802.1Qbu + 802.3br preemption</text>
<rect x="250" y="230" width="180" height="40" rx="4" fill="#fff" stroke="#e65100" />
<text x="340" y="255" text-anchor="middle">802.1Qch cyclic queuing</text>
<rect x="250" y="280" width="180" height="40" rx="4" fill="#fff" stroke="#e65100" />
<text x="340" y="305" text-anchor="middle">802.1Qcr async shaping</text>
<rect x="460" y="40" width="210" height="370" rx="8" fill="#e8f5e9" stroke="#1b5e20" />
<text x="565" y="62" text-anchor="middle" font-weight="bold" fill="#1b5e20">Reliability</text>
<rect x="475" y="80" width="180" height="40" rx="4" fill="#fff" stroke="#1b5e20" />
<text x="565" y="105" text-anchor="middle">802.1CB FRER</text>
<rect x="475" y="130" width="180" height="40" rx="4" fill="#fff" stroke="#1b5e20" />
<text x="565" y="155" text-anchor="middle">802.1Qci PSFP</text>
<rect x="475" y="180" width="180" height="40" rx="4" fill="#fff" stroke="#1b5e20" />
<text x="565" y="205" text-anchor="middle">802.1Qca path control</text>
<rect x="475" y="230" width="180" height="40" rx="4" fill="#fff" stroke="#1b5e20" />
<text x="565" y="255" text-anchor="middle">802.1Qcw / 802.1Qdj (YANG, config)</text>
<rect x="685" y="40" width="205" height="370" rx="8" fill="#f3e5f5" stroke="#4a148c" />
<text x="787" y="62" text-anchor="middle" font-weight="bold" fill="#4a148c">Resource mgmt and config</text>
<rect x="700" y="80" width="175" height="40" rx="4" fill="#fff" stroke="#4a148c" />
<text x="787" y="105" text-anchor="middle">802.1Qat SRP</text>
<rect x="700" y="130" width="175" height="40" rx="4" fill="#fff" stroke="#4a148c" />
<text x="787" y="155" text-anchor="middle">802.1Qcc (CUC / CNC)</text>
<rect x="700" y="180" width="175" height="40" rx="4" fill="#fff" stroke="#4a148c" />
<text x="787" y="205" text-anchor="middle">802.1Qdd resource alloc.</text>
<rect x="700" y="230" width="175" height="40" rx="4" fill="#fff" stroke="#4a148c" />
<text x="787" y="255" text-anchor="middle">NETCONF / YANG / RESTCONF</text>
<rect x="700" y="280" width="175" height="40" rx="4" fill="#fff" stroke="#4a148c" />
<text x="787" y="305" text-anchor="middle">IEC/IEEE 60802 profile</text>
</svg>

---

### Time Synchronization

#### IEEE 802.1AS (gPTP)

**Generalized Precision Time Protocol (gPTP)** is a profile of IEEE 1588 tailored for bridged LANs. It uses only Layer 2 transport (EtherType 0x88F7, multicast destination 01:80:C2:00:00:0E), two-step operation, peer-to-peer delay measurement, and relays time hop by hop through bridges that act as **time-aware systems**.

Core elements:

- **Grandmaster (GM)**: the root time source, chosen by the Best Master Clock Algorithm (BMCA) using clock priority, class, and accuracy attributes.
- **Peer delay measurement**: each link measures its propagation delay using a Pdelay_Req / Pdelay_Resp exchange.
- **Residence time**: each bridge measures how long a Sync message spends inside it, and adds it to a correction field, so that downstream nodes can correct for bridge latency.
- **Neighbor rate ratio**: used to compensate for the frequency difference between adjacent oscillators.
- **Time domains**: IEEE 802.1AS-2020 supports multiple domains (for example, a global working clock domain and a universal time domain), plus redundancy through multiple grandmasters.

The time offset estimate at a slave from a two-way exchange follows the standard PTP relation:

$$offset = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad delay = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

where $t_1$ and $t_4$ are timestamps at the initiating device, and $t_2$ and $t_3$ are timestamps at the responding device. The formulas assume a symmetric path. Asymmetry between the forward and reverse delays directly becomes offset error.

**Example**

The script below simulates the offset computation for a link with a known true offset and small asymmetry, to illustrate how asymmetry maps into error. The numbers are illustrative.

```python
true_offset = 500e-9       # slave clock ahead of master by 500 ns
d_fwd = 1000e-9            # master -> slave delay
d_rev = 1100e-9            # slave -> master delay (asymmetric by 100 ns)

t1 = 0.0                              # master sends
t2 = t1 + d_fwd + true_offset         # slave receives (slave clock)
t3 = t2 + 10e-6                       # slave replies (slave clock)
t4 = (t3 - true_offset) + d_rev       # master receives (master clock)

offset = ((t2 - t1) - (t4 - t3)) / 2
delay = ((t2 - t1) + (t4 - t3)) / 2

print(f"estimated offset: {offset*1e9:7.1f} ns (true {true_offset*1e9:.1f} ns)")
print(f"estimated delay : {delay*1e9:7.1f} ns")
print(f"error           : {(offset-true_offset)*1e9:7.1f} ns")
```

**Output**



```
estimated offset:   450.0 ns (true 500.0 ns)
estimated delay :  1050.0 ns
error           :   -50.0 ns
```

**Conclusion**

The estimation error equals half the path asymmetry ($(d_{fwd} - d_{rev})/2 = -50$ ns). Hardware timestamping at the PHY/MAC boundary and calibrated PHY delays are therefore essential to reach the sub-microsecond synchronization that time-aware scheduling needs.

Typical accuracy targets are sub-microsecond across several hops for industrial profiles, and tighter for motion control. [Unverified] Achievable accuracy depends on oscillator quality, timestamp resolution, sync interval, and the number of hops.

---

### Bounded-Latency Mechanisms

#### IEEE 802.1Qav: Credit-Based Shaper (CBS)

CBS shapes reserved stream classes using a credit counter. Credit rises at the **idleSlope** while frames wait, falls at the **sendSlope** while transmitting, and a frame may start only when credit is non-negative.

$$sendSlope = idleSlope - R_{port}$$

CBS spreads bursts and protects lower-priority classes. It originated in AVB (traffic classes A and B with 2 ms and 50 ms nominal bounds over 7 hops). It gives millisecond-class bounds, not microsecond-class bounds, and works without a global schedule.

#### IEEE 802.1Qbv: Time-Aware Shaper (TAS)

TAS places a **gate** at each egress queue. A cyclic **gate control list (GCL)** specifies which gates are open during each time interval of a repeating cycle. All bridges follow GCLs derived from synchronized time, so scheduled frames can travel without queuing interference.

GCL entry structure (conceptual):

| Field | Meaning |
| --- | --- |
| Gate states | One bit per traffic class queue (1 = open) |
| Time interval | Duration of the entry in nanoseconds |
| Operation | SetGateStates (also HoldMAC and ReleaseMAC when preemption is used) |

Plus global parameters: base time (cycle start reference), cycle time, and cycle time extension.

The guard band needed to prevent a lower-priority frame from running into a scheduled window is, without preemption:

$$t_{guard} \ge \frac{8\,(L_{max}+20)}{R}$$

where $L_{max}$ is the largest frame size in bytes (1522 with a VLAN tag) and the 20 bytes cover preamble, SFD, and inter-frame gap. At 100 Mb/s this is about 123 µs, at 1 Gb/s about 12.3 µs. Newer revisions also describe mechanisms that avoid wasting guard-band time when the next frame fits before the window closes (implementation-dependent, called "frame-length aware" gating in some products). [Unverified]

```mermaid
gantt
    dateFormat  X
    axisFormat  %L
    title Time-aware shaper on one egress port (1 ms cycle, time in microseconds)
    section Scheduled (Q7)
    Scheduled window     :a1, 0, 120
    section Guard band
    Guard band           :crit, g1, 120, 250
    section Best effort (Q0 to Q6)
    Best-effort window   :b1, 250, 1000
```

Typical industrial use: motion-control cycles of 31.25 µs to 1 ms, with all scheduled streams assigned windows that align with controller and drive cycles.

#### IEEE 802.1Qbu and IEEE 802.3br: Frame Preemption

Traffic is divided into **express** and **preemptable** MAC service classes. An express frame can interrupt a preemptable frame at a fragment boundary, and the preempted frame is resumed afterward. Both link partners must support preemption and verify it (via LLDP capability exchange and a verify/response handshake) before enabling it on a link.

Constraints include a minimum fragment size, so a preemptable frame must be large enough to be split, and each fragment carries additional overhead. Preemption shortens the worst-case blocking from one maximum-size frame (about 123 µs at 100 Mb/s) to roughly the time needed to finish the current fragment, which is in the low microseconds at 1 Gb/s and about 12 to 20 µs at 100 Mb/s. [Unverified] Exact values depend on the configured minimum fragment size.

The blocking reduction is approximately:

$$t_{block,preempt} \approx \frac{8\,(L_{frag,min}+L_{ovh})}{R}$$

#### IEEE 802.1Qch: Cyclic Queuing and Forwarding (CQF)

CQF is a simple forwarding scheme with two queues per traffic class. During each interval of length $T$ one queue receives and the other transmits, and they swap at every boundary on synchronized time. The end-to-end delay over $h$ hops is bounded by:

$$(h-1)\,T + d_{min} \le t \le (h+1)\,T + d_{max}$$

CQF avoids per-hop GCL computation, but forces latency to be a multiple of the cycle interval, which makes it suitable for uniform periodic traffic.

#### IEEE 802.1Qcr: Asynchronous Traffic Shaping (ATS)

ATS reshapes each flow per hop using a per-stream token bucket-like **eligibility time**, with no network-wide time synchronization needed. It provides bounded latency for flows with known arrival curves and handles sporadic and periodic traffic together. It is built on the Urgency-Based Scheduler concept. Hardware support is less common than for TAS, and tools for computing bounds typically use network calculus.

#### Comparison of Latency Mechanisms

| Mechanism | Standard | Time sync required | Typical bound | Configuration effort |
| --- | --- | --- | --- | --- |
| Strict priority | 802.1Q base | No | None (blocking and queuing unbounded in theory) | Low |
| CBS | 802.1Qav | Recommended (gPTP for AV stream timing) | Milliseconds | Medium |
| TAS | 802.1Qbv | Yes | Microseconds, deterministic | High (global schedule) |
| Preemption | 802.1Qbu / 802.3br | No | Reduces blocking | Low (per link) |
| CQF | 802.1Qch | Yes | Multiple of cycle $T$ | Low to medium |
| ATS | 802.1Qcr | No | Per-flow computed bounds | Medium |

---

### Reliability Mechanisms

#### IEEE 802.1CB: Frame Replication and Elimination for Reliability (FRER)

FRER provides **seamless redundancy**. A talker or the first bridge adds a sequence number in an **R-TAG**, replicates the frame, and sends copies over disjoint paths. A bridge or end station near the listener eliminates duplicates using the sequence number and a recovery algorithm (vector or match recovery). If one path fails, no frame is lost and no reconvergence delay occurs.

Key functions:

| Function | Role |
| --- | --- |
| Sequence generation | Assigns sequence numbers to a stream |
| Stream splitting (replication) | Copies frames onto multiple member streams |
| Individual recovery | Per-path duplicate elimination |
| Sequence recovery | Eliminates duplicates across member streams |
| Stream identification | Maps frames to streams by MAC/VLAN, IP, or other fields |

FRER differs from RSTP or MRP (which reconfigure after a failure) and complements them. It resembles IEC 62439-3 PRP/HSR in goal but is stream-based and VLAN-agnostic.

The probability that a stream with $N$ disjoint paths fails, for independent path failure probability $p$, is:

$$P_{fail} = p^{N}$$

**Example**

The script estimates availability for a stream over 1, 2, and 3 disjoint paths with independent per-path availability of 0.999. It is a simplified model that ignores common-cause failures, endpoint failure, and recovery logic.

```python
a_path = 0.999
for n in (1, 2, 3):
    a = 1 - (1 - a_path) ** n
    down_s_year = (1 - a) * 365 * 24 * 3600
    print(f"{n} path(s): availability {a:.9f}, downtime {down_s_year:10.2f} s/year")
```

**Output**



```
1 path(s): availability 0.999000000, downtime   31536.00 s/year
2 path(s): availability 0.999999000, downtime      31.54 s/year
3 path(s): availability 0.999999999, downtime       0.03 s/year
```

**Conclusion**

Each additional disjoint path multiplies the unavailability by the single-path unavailability (here 0.001). Common-cause failures (shared conduit, shared power) limit real-world gains, so physical path diversity must be engineered together with FRER.

#### IEEE 802.1Qci: Per-Stream Filtering and Policing (PSFP)

PSFP enforces the traffic contract at ingress:

| Component | Function |
| --- | --- |
| Stream filter | Matches frames to a stream (and priority) and refers to a gate and meter |
| Stream gate | Time-scheduled open/closed gate (uses a gate control list synchronized to gPTP) |
| Flow meter | Rate and burst limit with color marking (green, yellow, red), dropping or marking violations |

PSFP isolates faults and attacks, so a babbling talker or a mis-scheduled sender cannot disturb other scheduled streams. It also supports counting of discarded frames per stream for diagnostics.

#### IEEE 802.1Qca: Path Control and Reservation (PCR)

Uses IS-IS extensions to compute and explicitly set paths for streams, including multiple disjoint paths for FRER. It gives deterministic path selection rather than relying on the spanning tree.

#### Related Reliability Features

- **IEEE 802.1Qcc stream and path configuration** supports the creation of redundant stream trees.
- **IEEE 802.1AB (LLDP)** and the TSN-specific TLVs support capability discovery, such as preemption verification.
- **Spanning tree and ring protocols (RSTP, MRP)** remain relevant for non-FRER traffic.

---

### Resource Management and Configuration

#### Stream Reservation: IEEE 802.1Qat (SRP)

The **Stream Reservation Protocol** is a distributed protocol (using the MRP family: MSRP, MVRP, MMRP) in which talkers advertise streams and listeners register, and each bridge admits the stream only if bandwidth and queue resources are available. SRP is the basis of AVB, and the original TSN fully distributed model.

#### IEEE 802.1Qcc: Enhancements for Stream Reservation and Configuration

802.1Qcc defines three configuration models:

| Model | Description | Typical use |
| --- | --- | --- |
| Fully distributed | Talkers and listeners signal requirements through the bridges (SRP-style); no central entity | AV networks, small plants |
| Centralized network / distributed user | A **Centralized Network Configuration (CNC)** computes schedules and configures bridges; end stations still signal via SRP | Hybrid environments |
| Fully centralized | A **Centralized User Configuration (CUC)** collects end-station requirements and the CNC configures bridges and the end stations through the CUC | Industrial automation (basis for IEC/IEEE 60802) |

Roles in the fully centralized model:

- **CUC (Centralized User Configuration)**: knows the applications and devices (for example, from engineering tools), translates their communication needs into stream requests, and configures end stations.
- **CNC (Centralized Network Configuration)**: knows the topology and bridge capabilities (discovered via LLDP and NETCONF/YANG), computes paths and schedules, and configures bridges.
- **Remote network management protocols**: typically NETCONF or RESTCONF with YANG models. CUC-CNC communication follows the UNI (User/Network Interface) described in 802.1Qcc.

```mermaid
sequenceDiagram
    participant ENG as Engineering Tool
    participant CUC as CUC
    participant CNC as CNC
    participant BR as TSN Bridges
    participant TAL as Talker
    participant LIS as Listener
    ENG->>CUC: Application and device communication requirements
    CUC->>CNC: Stream requests (talker, listeners, traffic spec, latency)
    CNC->>BR: Discover topology and capabilities (LLDP, NETCONF/YANG)
    CNC->>CNC: Compute paths and schedules (TAS, FRER, PSFP)
    CNC->>BR: Configure GCLs, stream gates, FRER tables (NETCONF)
    CNC->>CUC: Return stream configuration (VLAN, PCP, offsets, MAC)
    CUC->>TAL: Configure transmit schedule and stream parameters
    CUC->>LIS: Configure receive parameters
    TAL->>LIS: Scheduled TSN stream
```

#### IEEE 802.1Qdd: Resource Allocation Protocol (RAP)

A newer distributed protocol intended to replace SRP's MSRP for reserving resources in a TSN network, supporting the newer shapers such as TAS and ATS. [Unverified] Check the publication status of 802.1Qdd and its implementation availability.

#### YANG and Management Models

Many TSN features have YANG data models (for example, those for 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB, and 802.1AS). These are published as part of the standards or as IEEE 802.1Qcp (bridge YANG), 802.1Qcw (YANG for scheduled traffic, preemption, and per-stream filtering), and 802.1CBcv (FRER YANG). NETCONF over SSH is the typical transport, and RESTCONF is a second option. YANG module names and support depth vary by vendor.

---

### Stream Identification and Mapping

TSN switches must recognize which frames belong to which stream. 802.1CB defines **stream identification functions**:

| Function | Match fields |
| --- | --- |
| Null stream identification | Destination MAC address and VLAN ID |
| Source MAC and VLAN stream identification | Source MAC address and VLAN ID |
| Active destination MAC and VLAN | Rewrites destination address and VLAN, enabling stream-to-stream translation |
| IP stream identification | IP addresses, DSCP, protocol, and L4 ports |

Streams are mapped to traffic classes (queues) through PCP and priority regeneration tables, and to gate control windows through the GCL. Many industrial TSN deployments use a small number of traffic classes: scheduled (isochronous) traffic, cyclic non-scheduled traffic, alarms/events, network control, and best effort.

---

### Traffic Types in Industrial TSN Profiles

The IEC/IEEE 60802 industrial profile (draft or final status should be verified) groups traffic into classes roughly as follows. [Unverified] Exact names and counts vary between draft versions.

| Traffic type | Mechanism | Examples |
| --- | --- | --- |
| Isochronous (scheduled) | TAS with gPTP-synchronized cycles | Motion control, synchronized I/O |
| Cyclic, not isochronous | Shaped by CBS/ATS, high priority | Controller-to-device cyclic data |
| Alarms and events | High priority, low rate | Diagnostics, process alarms |
| Network control | Highest priority | gPTP, LLDP, MSRP, RSTP |
| Best effort | Lowest queues | Engineering, HMI, file transfer, video |

---

### Latency Analysis

#### Worst-Case Latency with TAS

With a properly aligned TAS schedule, the one-way latency of a scheduled frame through $n$ hops is deterministic:

$$t = \sum_{i=1}^{n}\left(t_{ser,i} + t_{proc,i} + t_{prop,i}\right) + t_{wait}$$

where $t_{wait}$ is the time spent waiting for the next gate-open window when the schedule is not aligned end-to-end. A fully aligned ("cut-through-like") schedule minimizes $t_{wait}$, while a per-hop independent window costs up to one cycle per hop in the worst case.

**Example**

The script compares an aligned schedule (frames pass each bridge immediately) with an unaligned one (each hop waits up to a full cycle). Values are illustrative: 100-byte frames (on wire), 1 Gb/s links, 1 µs bridge processing, 100 m cables, and a 250 µs cycle.

```python
R = 1e9
FRAME = 100                     # bytes on wire
T_SER = 8 * FRAME / R           # 0.8 us
T_PROC = 1e-6
T_PROP = 100 * 5e-9             # 0.5 us
CYCLE = 250e-6

for hops in (1, 3, 5, 7):
    aligned = hops * (T_SER + T_PROC + T_PROP)
    unaligned = aligned + hops * CYCLE   # worst case: wait one cycle per hop
    print(f"{hops} hops: aligned {aligned*1e6:7.2f} us, "
          f"unaligned worst case {unaligned*1e6:8.2f} us")
```

**Output**



```
1 hops: aligned    2.30 us, unaligned worst case   252.30 us
3 hops: aligned    6.90 us, unaligned worst case   756.90 us
5 hops: aligned   11.50 us, unaligned worst case  1261.50 us
7 hops: aligned   16.10 us, unaligned worst case  1771.50 us
```

**Conclusion**

Schedule alignment, rather than link speed, is the dominant factor in scheduled TSN latency. This is why scheduling algorithms in the CNC try to arrange windows along the path so each hop's gate opens just after the frame arrives, and why unsynchronized or poorly configured gates erase most of the benefit of TAS.

#### Schedule Feasibility Check

For a set of periodic streams sharing a link, a necessary (not sufficient) condition for a feasible TAS schedule on that link is that the sum of the transmission times in each cycle fits within the cycle, including guard bands:

$$\sum_{s}\frac{8\,(L_s+20)}{R} + t_{guard} \le T_{cycle}$$

**Example**

```python
R = 100e6
CYCLE = 1e-3
streams = [(60, 24), (100, 4)]   # (payload+headers bytes, count per cycle)
t_guard = 8 * (1522 + 20) / R    # without preemption

busy = sum(count * 8 * (size + 20) / R for size, count in streams)
print(f"scheduled time per cycle : {busy*1e6:7.1f} us")
print(f"guard band               : {t_guard*1e6:7.1f} us")
print(f"fits in {CYCLE*1e6:.0f} us cycle     : {busy + t_guard <= CYCLE}")
```

**Output**



```
scheduled time per cycle : 150.4 us
guard band               : 123.4 us
fits in 1000 us cycle     : True
```

**Conclusion**

At 100 Mb/s the guard band is nearly as large as the scheduled traffic, so preemption or a faster link would increase the usable best-effort time substantially. This feasibility test is necessary but not sufficient, because per-hop alignment, queue contention across links, and end-station jitter must also be checked by a scheduler or analysis tool.

---

### Profiles

#### IEC/IEEE 60802: TSN Profile for Industrial Automation

A joint profile that selects and constrains TSN features for factory automation and process automation. Its areas of focus include:

- gPTP with multiple time domains and redundant grandmasters.
- TAS (802.1Qbv), preemption (802.1Qbu / 802.3br) as options, and PSFP (802.1Qci) for protection.
- FRER (802.1CB) for seamless redundancy where required.
- Fully centralized configuration (802.1Qcc) with CUC/CNC and YANG-based management.
- Bridge and end-station capability requirements, minimum numbers of queues and GCL entries, and conformance classes.

[Unverified] Publication status and the exact set of mandatory features should be checked against the current draft or final standard text.

#### Other Profiles

| Profile | Domain | Notes |
| --- | --- | --- |
| IEEE 802.1BA | Audio/video bridging | AVB profile: gPTP, SRP, CBS |
| IEEE 802.1DG | Automotive in-vehicle Ethernet | TSN profile for automotive |
| IEEE 802.1DF | Service provider / carrier-grade TSN | Mobile fronthaul and aggregation |
| IEC 61850-9-3 / IEEE C37.238 | Power utility PTP profiles | Substation time synchronization |
| IEEE 802.1CM | Fronthaul | Time-sensitive networking for fronthaul |
| IEC 62439-3 PRP/HSR | Substation and industrial redundancy | Predates 802.1CB, similar goals |

---

### Industrial Protocol Integration

| Protocol | Integration with TSN |
| --- | --- |
| OPC UA PubSub | UDP or Ethernet (UADP) transport with TSN mapping; OPC UA FX (Field eXchange) specifies controller-to-controller and controller-to-device use cases over TSN |
| PROFINET | PROFINET over TSN replaces the proprietary IRT scheduling with 802.1Qbv; PROFINET RT-class traffic maps to TSN traffic classes |
| EtherNet/IP (CIP) | CIP over TSN is being specified by ODVA, using TSN streams for I/O messaging |
| CC-Link IE TSN | Mitsubishi/CLPA protocol with native TSN support |
| EtherCAT | Not TSN-based, but gateways and EtherCAT-over-TSN transport are used at the boundary |
| DDS | Data Distribution Service with TSN transport mappings (DDS-TSN) for robotics and automotive |

[Unverified] The maturity and certification status of each protocol's TSN integration varies; check the owning organization's current documents.

Host-side setup on Linux often uses the kernel's TSN support. Behavior varies by kernel version, NIC, and driver:

```bash
# Hardware timestamping capabilities of the NIC
ethtool -T eth0

# gPTP with linuxptp (IEEE 802.1AS profile configuration file)
ptp4l -i eth0 -f /etc/linuxptp/gPTP.cfg -m

# Synchronize the system clock to the PHC
phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Time-aware shaper on a multi-queue NIC using the taprio qdisc
# (4 traffic classes, gate schedule: queue 0 open 100us, then queues 1-3 open 900us)
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 4 \
    map 0 1 2 3 0 0 0 0 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 1@3 \
    base-time 1000000000 \
    sched-entry S 01 100000 \
    sched-entry S 0E 900000 \
    flags 0x2
```

On many systems the `flags 0x2` setting selects full hardware offload of the schedule if the NIC supports it. [Unverified] Flag meanings and offload support depend on the kernel and driver version.

---

### Network Design and Deployment

#### Design Workflow

1. **Collect stream requirements**: period, payload size, latency, jitter tolerance, redundancy needs, and talkers/listeners for each flow.
2. **Select the traffic class model** and mechanisms: TAS for isochronous, CBS or ATS for cyclic, PSFP at ingress, FRER where seamless redundancy is required.
3. **Plan time synchronization**: choose the grandmaster location and redundancy, number of hops, and sync interval. Verify PHY timestamp support on all devices.
4. **Plan topology and paths**: prefer short paths with few hops, and design disjoint paths for FRER (physical diversity).
5. **Compute schedules**: through a CNC or an offline tool. Check feasibility conditions and resource limits (GCL entries, queue counts, table sizes).
6. **Configure and validate**: apply configuration via NETCONF/YANG, then validate time offsets, GCL activity, and per-stream counters.
7. **Test failure scenarios**: link failure, grandmaster failure, talker misbehavior, and schedule violation, confirming that PSFP and FRER behave as designed.

#### Device Capability Checks

Not all switches and NICs implement the same subsets. Items to check in datasheets and conformance statements:

| Capability | Why it matters |
| --- | --- |
| Hardware timestamping at PHY/MAC | Accuracy of gPTP |
| Number of queues per port | Traffic class separation |
| Maximum GCL entries and cycle time resolution | Schedule complexity |
| Support for preemption and verification | Blocking reduction |
| PSFP table sizes (filters, gates, meters) | Number of protected streams |
| FRER table sizes and recovery algorithms | Number of redundant streams |
| YANG/NETCONF modules supported | Centralized configuration |
| Cut-through vs store-and-forward behavior with TSN | Latency |
| Interoperability testing (for example, AVnu or plugfest results) | Multi-vendor viability |

---

### Security Considerations

TSN adds new points of control and attack:

- **Time attacks**: a manipulated grandmaster or delayed Sync messages can shift schedules and break scheduled traffic. Protect the GM, use redundant GMs and multiple domains, and monitor offset.
- **Configuration attacks**: the CNC and CUC control the whole schedule. Secure NETCONF with SSH and certificates, role-based access, and audit logging.
- **Stream misuse**: use PSFP to police every ingress stream so a compromised talker cannot overrun its allocation.
- **Isolation**: combine VLANs, per-stream gates, and IEC 62443 zones and conduits.
- **Link-level encryption**: IEEE 802.1AE (MACsec) can protect frames but adds latency and key-management complexity. [Unverified] Its interaction with timestamping and scheduling needs evaluation per device.
- **Ongoing work**: IEEE 802.1 task groups continue to extend TSN security-related items, including time synchronization security in later gPTP revisions.

---

### Troubleshooting

| Symptom | Likely causes | Approach |
| --- | --- | --- |
| Large or drifting time offset | Missing hardware timestamps, non-gPTP bridge in path, asymmetric links, wrong domain | Check `ptp4l` or switch gPTP status, bridge capability, path delay values |
| Scheduled frames missing windows | GCL base time or cycle mismatch, clock offset, talker not aligned | Compare GCLs across hops, verify gate states and talker transmission offsets |
| Scheduled frames dropped at ingress | PSFP gate closed or meter exceeded | Check per-stream counters, align talker timing with stream gate windows |
| Best-effort throughput collapses | Guard bands and scheduled windows too large | Recompute schedule, enable preemption, increase link speed |
| Duplicate frames at listener | FRER elimination not configured or sequence recovery window too small | Check recovery function parameters and R-TAG handling |
| Frames lost after link failure | Redundancy not configured for that stream, disjoint paths not truly disjoint | Verify FRER stream splitting and path diversity |
| Preemption not active | Verify handshake failed, partner does not support it | Inspect LLDP TLVs and MAC merge status on both ends |
| CNC cannot configure a bridge | YANG module mismatch, NETCONF credentials, unsupported feature | Query bridge capabilities, check module revisions |
| Jitter increases when non-TSN traffic is added | Non-TSN bridge on path, queue sharing, missing PCP mapping | Audit every hop for TSN support and priority mapping |

Diagnostic tools: hardware-timestamping packet capture and analyzers (a TAP with nanosecond timestamps), `linuxptp` utilities (`pmc`), switch gPTP and GCL status, per-stream counters from 802.1Qci and 802.1CB, and TSN-aware test generators.

---

### Common Pitfalls

- Treating TSN as a drop-in replacement for QoS settings: it requires time synchronization, configuration management, and often new hardware.
- Mixing non-TSN devices on a scheduled path and expecting bounded latency.
- Using software timestamps for gPTP, which cannot reach sub-microsecond accuracy.
- Neglecting guard bands at 100 Mb/s, which can consume most of the cycle.
- Designing FRER with paths that share a physical conduit, power supply, or switch.
- Assuming profile features are all mandatory: IEC/IEEE 60802 and vendor products implement subsets.
- Ignoring the lifecycle impact: adding a device or changing a cycle time requires recalculating and redistributing schedules.
- Skipping PSFP, so a single faulty talker can corrupt the schedule for others.
- Confusing amendment names (for example, 802.1Qbv) with separate standards, even though they are now incorporated into 802.1Q.

**Conclusion**

The IEEE 802.1 TSN standards turn standard Ethernet into a deterministic, convergent network by combining synchronized time (802.1AS), bounded-latency forwarding (802.1Qav, 802.1Qbv, 802.1Qbu/802.3br, 802.1Qch, 802.1Qcr), reliability (802.1CB, 802.1Qci, 802.1Qca), and centralized or distributed configuration (802.1Qat, 802.1Qcc, 802.1Qdd with YANG models). Industrial adoption is organized around the IEC/IEEE 60802 profile and protocol-level integrations such as OPC UA FX, PROFINET, and CIP. Effective TSN design starts from stream requirements, picks only the mechanisms needed, verifies end-to-end device support, and validates timing and failure behavior with measurements. The complexity is manageable when schedules are produced by tools (CNC) and when ingress policing protects the network from faulty devices.

**Related Topics**

- IEEE 802.1AS-2020 multiple time domains and gPTP redundancy
- IEEE 802.1Qbv gate control list synthesis and scheduling algorithms (SMT, ILP, heuristics)
- Network calculus for TSN worst-case delay bounds
- IEEE 802.1Qcc CUC/CNC architectures and NETCONF/YANG engineering
- IEEE 802.1CB FRER design with PRP/HSR and MRP comparison
- IEC/IEEE 60802 conformance classes and certification
- OPC UA FX, PubSub over TSN, and PROFINET over TSN
- 5G URLLC and wireless TSN integration
- IETF DetNet and Layer 3 deterministic networking
- TSN in automotive zonal architectures (IEEE 802.1DG)
- IEEE 802.1AE MACsec and TSN security
- TSN testing, conformance, and interoperability (AVnu Alliance, plugfests)
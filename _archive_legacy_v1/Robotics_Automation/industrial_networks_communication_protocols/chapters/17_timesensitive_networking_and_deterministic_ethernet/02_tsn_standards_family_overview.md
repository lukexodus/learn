## TSN Standards Family Overview


### Overview

Time-Sensitive Networking (TSN) is a set of IEEE 802.1 (and one IEEE 802.3) standards that add deterministic, bounded-latency, low-jitter, and highly reliable delivery to standard Ethernet while keeping standard frame formats and coexistence with best-effort traffic. TSN evolved from the Audio Video Bridging (AVB) task group (2005 to 2012), which was renamed the Time-Sensitive Networking Task Group in 2012 when its scope widened from audio and video streaming to industrial, automotive, aerospace, and power-utility control.

TSN is not a single protocol. It is a toolbox of independent building blocks that are combined per use case. Most standards are amendments that have since been merged into the base standard IEEE 802.1Q (currently IEEE 802.1Q-2022), so a device claiming "802.1Qbv" support implements a clause of 802.1Q rather than a separate document.

**Key Points**

- TSN provides four groups of capability: time synchronization, bounded low latency, ultra-reliability, and resource management and configuration.
- The building blocks are independent. A product may implement a subset, so datasheet claims must list the exact standards and clauses supported.
- TSN operates at Layer 2, so it carries any upper-layer protocol (OPC UA PubSub, EtherNet/IP, PROFINET, DDS, SOME/IP, plain UDP) over standard Ethernet frames.
- End-to-end determinism requires every bridge and end station on the path to support the used mechanisms and to share a synchronized time base where time-triggered features are used.
- Application-specific profiles (IEC/IEEE 60802 for industrial automation, IEEE 802.1DG for automotive, IEC/IEEE 61850-9-3 for power utilities, IEEE 802.1BA for AV) select and constrain the toolbox.

---

### Capability Groups

| Group | Goal | Principal Standards |
| --- | --- | --- |
| Time synchronization | Common network-wide time base | IEEE 802.1AS (gPTP), IEEE 802.1AS-2020 |
| Bounded low latency | Deterministic forwarding delay | 802.1Qav, 802.1Qbv, 802.1Qbu with 802.3br, 802.1Qch, 802.1Qcr |
| Ultra-reliability | Loss and fault protection | 802.1CB (FRER), 802.1Qca (path control), 802.1Qci (policing) |
| Resource management | Reservation, configuration, discovery | 802.1Qat (SRP), 802.1Qcc, 802.1Qdj, 802.1CS, 802.1Qcp (YANG) |

```mermaid
flowchart TD
    TSN[TSN Toolbox] --> T[Time Synchronization]
    TSN --> L[Bounded Low Latency]
    TSN --> R[Reliability]
    TSN --> M[Resource Management]
    T --> T1[802.1AS gPTP]
    L --> L1[802.1Qav Credit-Based Shaper]
    L --> L2[802.1Qbv Time-Aware Shaper]
    L --> L3[802.1Qbu + 802.3br Frame Preemption]
    L --> L4[802.1Qch Cyclic Queuing and Forwarding]
    L --> L5[802.1Qcr Asynchronous Traffic Shaping]
    R --> R1[802.1CB FRER]
    R --> R2[802.1Qca Path Control and Reservation]
    R --> R3[802.1Qci Per-Stream Filtering and Policing]
    M --> M1[802.1Qat Stream Reservation Protocol]
    M --> M2[802.1Qcc Configuration Enhancements]
    M --> M3[802.1Qdj Configuration for Time-Sensitive Networking]
    M --> M4[802.1CS Link-Local Registration Protocol]
    M --> M5[YANG models: 802.1Qcp, 802.1Qcw, 802.1CBcv]
```

---

### Time Synchronization

#### IEEE 802.1AS: Generalized Precision Time Protocol (gPTP)

IEEE 802.1AS is a profile of IEEE 1588 (Precision Time Protocol) restricted to Layer 2 Ethernet, designed for fast start-up and simple deployment. IEEE 802.1AS-2020 (also called gPTP second edition) adds support for multiple time domains, hot standby of grandmaster clocks, and additional media.

| Property | IEEE 1588 Default Profile | IEEE 802.1AS (gPTP) |
| --- | --- | --- |
| Transport | UDP over IPv4 or IPv6 (also Layer 2 in other profiles) | Layer 2 only, EtherType `0x88F7`, multicast MAC `01:80:C2:00:00:0E` |
| Delay mechanism | End-to-end or peer-to-peer | Peer-to-peer only (measured per link) |
| Clock roles | Ordinary, boundary, transparent | Time-aware systems (end stations and bridges act as if boundary clocks with peer delay) |
| Grandmaster selection | Best Master Clock Algorithm | Best Master Clock Algorithm, with gPTP-specific attributes |
| Non-PTP bridges | Tolerated with accuracy loss | Not allowed in the gPTP domain |
| Typical accuracy | Tens of ns to µs | Sub-microsecond, commonly tens to hundreds of ns with hardware timestamps |

**Peer delay measurement.** Each link measures its own propagation delay using Pdelay_Req, Pdelay_Resp, and Pdelay_Resp_Follow_Up messages. With timestamps $t_1$ (request sent), $t_2$ (request received), $t_3$ (response sent), and $t_4$ (response received):

$$D_{link} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

The formula assumes symmetric link delay. Asymmetry $\Delta$ produces an offset error of $\Delta / 2$, which is why hardware timestamps at the PHY reference plane and cable-length compensation matter.

**Correction field and rate ratio.** Bridges add residence time and upstream link delay into the correction field of Sync/Follow_Up messages, and they compute a neighbor rate ratio so that time can be propagated accurately despite oscillator differences (tens of ppm).

$$T_{slave} = T_{origin} + \text{correctionField} + D_{link} \cdot r$$

where $r$ is the accumulated rate ratio. Message intervals are commonly 125 ms for Sync (log interval $-3$) and 1 s for Pdelay, and profiles may specify others.

**Why it matters.** Time-aware scheduling (802.1Qbv), cyclic queuing (802.1Qch), and application-level coordinated actions (multi-axis motion, sampled values) depend on gPTP. Without a shared time base, gate schedules in different bridges cannot align.

---

### Bounded Low Latency Mechanisms

#### IEEE 802.1Qav: Credit-Based Shaper (CBS)

CBS was defined for AVB streams (audio and video). Each shaped queue has a credit counter. Transmission is allowed only while credit is non-negative. Credit rises at the **idleSlope** while the queue waits or is blocked and falls at the **sendSlope** during transmission.

$$\text{sendSlope} = \text{idleSlope} - R_{port}$$



$$\text{idleSlope} = \text{reserved bandwidth of the class}$$

**Example:** On a 100 Mbit/s port with 20 Mbit/s reserved for a class, $\text{idleSlope} = 20$ Mbit/s and $\text{sendSlope} = 20 - 100 = -80$ Mbit/s. After sending a frame, credit goes negative, and the queue must wait for it to recover, which spaces frames and limits bursts so that lower classes are not starved and downstream bursts do not grow.

CBS bounds latency for reserved streams at a moderate level (typically class A around 2 ms over 7 hops, and class B around 50 ms over 7 hops, in the AVB definitions) and does not provide microsecond determinism. It requires no synchronized schedule.

#### IEEE 802.1Qbv: Time-Aware Shaper (TAS)

TAS places a **gate** on each egress queue. A repeating **Gate Control List (GCL)** defines, for each time interval in a cycle, which queue gates are open. Gate states are driven by a synchronized clock (from gPTP).

| Concept | Description |
| --- | --- |
| Gate | Open or closed per traffic class queue |
| GCL entry | Interval duration plus a bitmask of open gates |
| Cycle time | Length of the repeating schedule |
| Base time | Absolute start reference for the cycle |
| Guard band | Interval before a protected window during which no new frame may start transmission if it would overrun into the window |

```mermaid
gantt
    title Time-Aware Shaper Cycle Example (500 us cycle)
    dateFormat  X
    axisFormat %L
    section Gate: Queue 7 (scheduled control)
    Open (protected window)      :a1, 0, 100
    section Gate: Queues 0-6 (other traffic)
    Guard band (closed)          :a2, 100, 150
    Open for best effort         :a3, 150, 500
```

**Guard band sizing (without preemption).** The guard band must cover the longest frame that could be in transmission when the protected window starts:

$$T_{guard} = \frac{L_{max,wire} \times 8}{R} = \frac{1538 \times 8}{R}$$

At 100 Mbit/s this is 123 µs, so a 100 µs protected window in a 500 µs cycle wastes 25% of the cycle in guard time. With frame preemption (below), the guard band shrinks to the fragment-size scale. Alternatively, the schedule can be constructed so the preceding window carries only short frames.

**Determinism.** If the talker transmits inside its scheduled window and each bridge opens the corresponding gate at the right time, scheduled frames experience zero queueing interference, so the end-to-end latency is the sum of fixed per-hop delays:

$$L_{e2e} = \sum_{h=1}^{N} (D_{proc,h} + D_{tx,h} + D_{prop,h})$$

**Configuration burden.** Schedules must be computed across the network (a scheduling problem that is NP-hard in the general case) and installed consistently, which is the reason for the centralized configuration model in 802.1Qcc.

#### IEEE 802.1Qbu and IEEE 802.3br: Frame Preemption

Frame preemption (802.1Qbu for the bridge behavior, 802.3br Interspersing Express Traffic for the MAC and PHY mechanism) lets an **express** frame interrupt a **preemptable** frame in transmission. The preemptable frame is fragmented (mPackets), and the remainder is resumed after the express frame.

| Element | Description |
| --- | --- |
| Express MAC (eMAC) | Carries express (high-priority, time-critical) frames |
| Preemptable MAC (pMAC) | Carries preemptable frames, which may be fragmented |
| Verification | A handshake (verify and response frames) confirms the link partner supports preemption before it is enabled |
| Minimum fragment | Fragments must be at least 64 bytes and the remainder at least 64 bytes, so frames shorter than 124 bytes are not preempted |
| Fragment integrity | Each fragment carries its own CRC (32-bit for intermediate fragments as a modified value), and a frame counter detects lost fragments |

Blocking by a preemptable frame is reduced from a full frame time to approximately the time of the minimum fragment plus overhead. Using the commonly cited accounting of about 143 bytes:

$$D_{block,preempt} \approx \frac{143 \times 8}{R} \approx 11.4\ \mu s\ \text{at 100 Mbit/s} \quad (\text{versus } 123\ \mu s)$$

[Unverified: the exact byte accounting varies with overhead assumptions]. Preemption must be supported on both ends of each link, and it costs a small amount of overhead per fragment. It does not replace TAS. The two are complementary, since TAS schedules windows and preemption shortens the guard band.

#### IEEE 802.1Qch: Cyclic Queuing and Forwarding (CQF)

CQF uses two (or three) queues that alternate roles every cycle. In each cycle, frames received are held in one queue while frames received in the previous cycle are transmitted from the other queue. All bridges swap synchronously (using gPTP time), and the resulting delay is bounded and independent of the topology's flow count:

$$D_{min} = (h - 1) \cdot T + \Delta_{min}, \qquad D_{max} = (h + 1) \cdot T - \Delta_{min}$$

where $h$ is the hop count, $T$ the cycle interval, and $\Delta_{min}$ the minimum per-hop processing and propagation offset (as given in the standard's bounds). Jitter is therefore at most about $2T$. CQF is simple to configure, needing only a cycle time and per-cycle capacity rather than per-stream schedules, but its latency granularity equals the cycle time, so it suits streams with delay requirements of several cycle times.

#### IEEE 802.1Qcr: Asynchronous Traffic Shaping (ATS)

ATS provides bounded latency without requiring synchronized clocks. It uses per-stream (or per-group) shaping with a token-bucket-based **interleaved regulator** at the egress of each bridge, reshaping traffic to its committed rate and burst so that bursts do not accumulate across hops.

| Property | Description |
| --- | --- |
| Time base | None required for shaping (asynchronous) |
| Algorithm | Token bucket eligibility time per stream, based on Urgency-Based Scheduler concepts |
| Suitable for | Mixed periodic and sporadic traffic, event-triggered streams, and networks where global time distribution is difficult |
| Trade-off | Higher per-stream state in the bridge, and latency bounds are typically looser than TAS |

$$\text{eligibility time}_{k} = \max\left(\text{arrival}_{k},\ \text{eligibility}_{k-1} + \frac{L_{k-1}}{CIR}\right)\ \text{(simplified, with burst allowance)}$$

The formula is a simplified illustration of the committed information rate (CIR) regulator, and the standard defines the precise token-bucket rules.

---

### Reliability Mechanisms

#### IEEE 802.1CB: Frame Replication and Elimination for Reliability (FRER)

FRER sends duplicate copies of a stream over disjoint paths and eliminates duplicates at the receiver, so a single link or bridge failure causes no frame loss and no recovery delay.

| Function | Description |
| --- | --- |
| Stream identification | Maps frames to a stream using MAC, VLAN, IP tuple, or other fields |
| Sequence generation | Adds a sequence number in the R-TAG (EtherType `0xF1C1`) |
| Replication | Duplicates the frame onto multiple member streams |
| Sequence recovery | Tracks received sequence numbers in a history window |
| Elimination | Delivers the first copy and discards later duplicates |

The design is related to PRP and HSR (IEC 62439-3), which apply similar principles but with their own frame formats. FRER operates per stream and can be applied at selected bridges rather than only at end nodes.

$$P_{loss} \approx \prod_{i=1}^{k} p_i \quad (\text{independent paths } i = 1..k)$$

**Example:** Two independent paths each with a loss probability of $10^{-4}$ per frame give a residual loss probability of roughly $10^{-8}$ if failures are independent. Common-mode failures (a shared power supply or shared cable duct) reduce the benefit, so path disjointness must be verified.

FRER doubles bandwidth consumption for protected streams and requires topologies with at least two disjoint paths.

#### IEEE 802.1Qci: Per-Stream Filtering and Policing (PSFP)

PSFP protects the network from misbehaving talkers, faults, and malicious traffic. It has three cascaded components.

| Component | Function |
| --- | --- |
| Stream filter | Matches frames to a stream and priority, and can drop frames exceeding a maximum SDU size |
| Stream gate | Time-based gate that admits a stream only within its scheduled window (using gPTP time) |
| Flow meter | Two-rate, three-color policer (committed and excess rates) that drops or marks non-conforming frames |

PSFP enforces the traffic contract at ingress. A talker that transmits at the wrong time or with excess bursts is filtered before it can interfere with other scheduled streams.

#### IEEE 802.1Qca: Path Control and Reservation (PCR)

802.1Qca extends IS-IS (Intermediate System to Intermediate System) to provide explicit path control, bandwidth and stream reservation, redundancy trees, and data-plane path selection for bridged networks. It provides the control-plane basis for setting explicit forwarding paths, including the disjoint paths used by FRER.

---

### Resource Management and Configuration

#### IEEE 802.1Qat: Stream Reservation Protocol (SRP)

SRP (now Clause 35 of 802.1Q) is a distributed reservation mechanism from AVB. Talkers advertise streams, listeners register interest, and each bridge along the path checks that sufficient resources exist before admitting the stream. It uses the Multiple Registration Protocol (MRP) family, including MSRP (stream reservation), MVRP (VLAN registration), and MMRP (multicast registration). SRP suits dynamic environments such as AV, and it does not manage time-scheduled TAS windows.

#### IEEE 802.1Qcc: Stream Reservation Protocol Enhancements and Performance Improvements

802.1Qcc defines three configuration models.

| Model | Description | Typical Use |
| --- | --- | --- |
| Fully distributed | Talkers and listeners signal requirements through SRP, and bridges configure themselves | Simple, dynamic, AV-style networks |
| Centralized network / distributed user | A Centralized Network Configuration (CNC) computes and configures bridges, while end stations use distributed SRP-style signaling | Mixed |
| Fully centralized | A CNC configures the bridges and a Centralized User Configuration (CUC) collects the end-station requirements and configures the talkers and listeners | Industrial automation, preferred for time-scheduled traffic |

```mermaid
sequenceDiagram
    participant E as Engineering Tool / Application
    participant CUC as CUC (Centralized User Configuration)
    participant CNC as CNC (Centralized Network Configuration)
    participant B as Bridges
    participant T as Talker / Listener End Stations
    E->>CUC: Stream requirements (period, size, latency)
    CUC->>T: Discover end-station capabilities
    CUC->>CNC: Join request with stream requirements (via UNI)
    CNC->>B: Discover topology (LLDP) and capabilities (NETCONF / YANG)
    CNC->>CNC: Compute paths and schedules (Qbv GCLs, CBS, FRER, PSFP)
    CNC->>B: Configure bridges (NETCONF / RESTCONF, YANG)
    CNC-->>CUC: Join status and configured parameters (offsets, VLAN, MAC)
    CUC->>T: Configure transmit offsets and stream parameters
```

The **User/Network Interface (UNI)** between CUC and CNC carries stream requirements (interval, maximum frame size, latency bound, redundancy requirement) in one direction and configuration results in the other. The interface for the bridge management uses YANG data models accessed over NETCONF or RESTCONF, and the topology discovery uses LLDP.

#### IEEE 802.1Qdj: Configuration Enhancements for Time-Sensitive Networking

802.1Qdj (published as an amendment to 802.1Q) consolidates and extends the configuration work, adding support for the configuration of mechanisms such as ATS and additional details for the CNC and UNI. Because amendment status changes, verify the current publication state [Unverified: publication and merge status vary by date].

#### IEEE 802.1CS: Link-Local Registration Protocol (LRP)

LRP is a replacement for MRP that provides efficient database replication between neighbors, and it is intended to scale better than MRP for large numbers of registrations in networks using dynamic configuration.

#### YANG Data Models

| Standard | Content |
| --- | --- |
| IEEE 802.1Qcp | YANG model for bridges (802.1Q base) |
| IEEE 802.1Qcw | YANG models for scheduled traffic, frame preemption, and per-stream filtering and policing |
| IEEE 802.1CBcv | YANG for FRER |
| IEEE 802.1ASdn | YANG for gPTP |
| IEEE 802.1Qdj-related work | Additional models for the configuration and ATS |

YANG models allow vendor-neutral management through NETCONF (RFC 6241) and RESTCONF (RFC 8040).

---

### Other Relevant Standards

| Standard | Role |
| --- | --- |
| IEEE 802.1Q (base) | VLANs, priority code points, base bridging, and the merged TSN clauses |
| IEEE 802.1AB | LLDP, used for topology discovery |
| IEEE 802.1AX | Link aggregation |
| IEEE 802.3cg, 802.3bw, 802.3ch, 802.3bp, 802.3cy | Physical layers used with TSN: 10BASE-T1L/T1S, 100BASE-T1, multi-gig automotive (2.5 to 50 Gbit/s), and 1000BASE-T1 |
| IEEE 802.1Qcz | Congestion isolation |
| IEEE 802.1Qbz | Enhancements to bridging of 802.11 (Wi-Fi) |
| IEEE 802.1DF | TSN profile for service provider networks (fronthaul and transport) [Unverified: scope and status vary] |
| IEEE 802.1DP | TSN for aerospace onboard Ethernet communications (with SAE AS6675) [Unverified: naming and status] |

---

### Application Profiles

Profiles select the mandatory and optional TSN features, parameter ranges, and configuration approach for a given industry.

| Profile | Domain | Key Selections |
| --- | --- | --- |
| IEC/IEEE 60802 | Industrial automation | gPTP with multiple time domains (work domain and global domain), TAS and preemption, PSFP, FRER as needed, centralized configuration with CNC and CUC, YANG-based management, and defined traffic classes for cyclic, alarms, and best-effort [Unverified: draft or publication status should be checked] |
| IEEE 802.1DG | Automotive in-vehicle Ethernet | Deterministic subset for in-vehicle networks, TAS, PSFP, FRER, and static or offline configuration |
| IEC/IEEE 61850-9-3 | Power utility automation | PTP power profile (also called C37.238), sub-microsecond time distribution for substations |
| IEEE 802.1BA | Audio Video Bridging systems | gPTP, SRP, CBS, and the AV traffic classes |
| IEEE 802.1DP / SAE AS6675 | Aerospace | Deterministic onboard networks with redundancy |
| 3GPP Release 16 and later, with 802.1Qcc | 5G integration | TSN over 5G, with the 5G system acting as a virtual bridge |

---

### Combining the Mechanisms

A typical industrial deployment stacks several mechanisms, with each one addressing a specific limit of standard Ethernet.

| Limit of Standard Ethernet | TSN Mechanism |
| --- | --- |
| No common time | 802.1AS |
| Unbounded queueing delay | 802.1Qbv, 802.1Qch, 802.1Qcr, 802.1Qav |
| Head-of-line blocking by long frames | 802.1Qbu with 802.3br |
| Rogue or babbling talkers | 802.1Qci |
| Failover delay and frame loss | 802.1CB, 802.1Qca |
| No admission control or resource reservation | 802.1Qat, 802.1Qcc, 802.1Qdj |
| Complex or proprietary configuration | YANG models with NETCONF or RESTCONF |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="TSN standards layered by function">
<title>TSN Standards by Function (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">TSN Standards by Function (svg_diagram)</text>
<rect x="30" y="45" width="580" height="56" fill="#e8daef" stroke="#6c3483" />
<text x="320" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Configuration and Management</text>
<text x="320" y="86" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">802.1Qat SRP | 802.1Qcc CNC / CUC | 802.1Qdj | 802.1CS LRP | YANG (Qcp, Qcw, CBcv)</text>
<rect x="30" y="111" width="580" height="56" fill="#fadbd8" stroke="#c0392b" />
<text x="320" y="132" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Reliability and Protection</text>
<text x="320" y="152" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">802.1CB FRER | 802.1Qci PSFP | 802.1Qca Path Control</text>
<rect x="30" y="177" width="580" height="56" fill="#fdebd0" stroke="#b9770e" />
<text x="320" y="198" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Bounded Low Latency (Forwarding and Queuing)</text>
<text x="320" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">802.1Qav CBS | 802.1Qbv TAS | 802.1Qbu + 802.3br Preemption | 802.1Qch CQF | 802.1Qcr ATS</text>
<rect x="30" y="243" width="580" height="56" fill="#d5f5e3" stroke="#1e8449" />
<text x="320" y="264" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Time Synchronization</text>
<text x="320" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">802.1AS gPTP (hardware timestamps, peer delay, multiple domains)</text>
<rect x="30" y="309" width="580" height="40" fill="#d6eaf8" stroke="#1f618d" />
<text x="320" y="334" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Standard Ethernet MAC/PHY (802.3) and 802.1Q bridging, VLAN tags, priority code points</text>
</svg>

---

### Example: A Combined Deployment

Consider a packaging machine with 8 servo drives, a controller, and several I/O modules on a 1 Gbit/s TSN ring or line, with a 250 µs control cycle and sub-microsecond drive synchronization.

| Requirement | Selected Mechanism |
| --- | --- |
| Sub-microsecond synchronization | 802.1AS with hardware timestamping in all nodes |
| 250 µs cyclic control frames with bounded latency | 802.1Qbv scheduled window, with gate schedule computed by the CNC |
| Coexistence with engineering and diagnostics traffic | Best-effort queues open outside the protected window, with 802.1Qbu preemption to shrink the guard band |
| Protection against a faulty node flooding the network | 802.1Qci filters, gates, and meters on ingress ports |
| Fault tolerance for safety-relevant streams | 802.1CB FRER on two disjoint paths (or a ring where each direction carries a copy) |
| Commissioning and reconfiguration | 802.1Qcc fully centralized model with a CUC integrated in the engineering tool |

**Guard band comparison at 1 Gbit/s.**

$$T_{guard,no\ preempt} = \frac{1538 \times 8}{10^{9}} = 12.3\ \mu s, \qquad T_{guard,preempt} \approx \frac{143 \times 8}{10^{9}} = 1.14\ \mu s$$

In a 250 µs cycle, the guard band consumes about 4.9% without preemption and about 0.5% with preemption, leaving more of the cycle for best-effort traffic.

#### Illustrative Linux Configuration (TAS and CBS)

Linux supports TSN features through the `tc` qdiscs `taprio` (TAS) and `cbs`, together with `ethtool` for preemption on supporting NICs. The following is an illustration for a NIC and driver with the required hardware support.

```bash
# Time-aware shaper with taprio (4 traffic classes, 500 us cycle)
# Class 3 (high priority) gets a 100 us window at the start of each cycle.
sudo tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 4 \
    map 3 2 1 0 3 3 3 3 3 3 3 3 3 3 3 3 \
    queues 1@0 1@1 1@2 1@3 \
    base-time 1000000000 \
    sched-entry S 08 100000 \
    sched-entry S 07 400000 \
    flags 0x2          # full offload to hardware

# Credit-based shaper on queue 1 (example: 20 Mbit/s reserved on a 100 Mbit/s link)
sudo tc qdisc replace dev eth0 parent 100:2 cbs \
    idleslope 20000 sendslope -80000 hicredit 30 locredit -100 offload 1

# Frame preemption (requires driver and hardware support)
sudo ethtool --set-frame-preemption eth0 preemptible-queues-mask 0x7 \
     min-frag-size 124 tx-enabled on verify-enabled on

# gPTP with linuxptp (hardware timestamping, IEEE 802.1AS profile file)
sudo ptp4l -i eth0 -f gPTP.cfg -m
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Output:** The `sched-entry S 08 100000` line opens only gate 3 (mask `0x08`) for 100000 ns, followed by gates 0 to 2 (mask `0x07`) for 400000 ns, repeating every 500 µs from the base time. Parameter names, offload flags, and ethtool options differ by kernel version and NIC driver, so verify the exact syntax and capabilities on the target system [Unverified: version-dependent].

---

### Interoperability and Certification

| Topic | Note |
| --- | --- |
| Feature independence | Products implement subsets. Ask for a conformance statement listing each standard, clause, and the maximum limits (queues, GCL length, streams, FRER instances) |
| Time-aware hardware | Gate control lists need a hardware implementation for microsecond accuracy. Software-only implementations have larger jitter |
| Multi-vendor testing | Organizations such as the Avnu Alliance, the Industrial Internet Consortium testbeds, the OPC Foundation, the CLPA, ODVA, PROFIBUS and PROFINET International, and the OPC UA over TSN initiatives run plugfests and conformance programs |
| Profile compliance | Following IEC/IEEE 60802 (industrial) or IEEE 802.1DG (automotive) narrows the choices and improves interoperability |
| Firmware and configuration | Behavior can change with firmware version, so retest after updates |

---

### Limitations and Trade-offs

| Aspect | Consideration |
| --- | --- |
| End-to-end support | One non-TSN bridge in the path breaks the guarantees for time-scheduled streams |
| Scheduling complexity | Computing gate schedules for many streams is hard, and tools and CNC maturity vary |
| Utilization | Scheduled windows and guard bands reserve bandwidth, which lowers the efficiency for best-effort traffic |
| Frame size limits | Preemption does not fragment frames below 124 bytes, and minimum-size fragments add overhead |
| Time-domain robustness | gPTP grandmaster failover and multiple domains need careful planning |
| Wireless and non-Ethernet media | TSN mechanisms are defined for Ethernet, and wireless integration (802.11, 5G) is still developing |
| Security | Time synchronization and configuration channels are attack targets, and secure NETCONF or RESTCONF, authentication, and gPTP protection should be considered alongside IEC 62443 |
| Maturity | Standards are stable, but product support, profile completion, and tool ecosystems are evolving [Inference: availability differs by vendor and market] |

---

### Best Practices Summary

1. Start from the application's latency, jitter, synchronization, and reliability requirements, and choose only the TSN mechanisms needed.
2. Verify that every bridge and end station in the path supports each selected mechanism, with hardware timestamps and hardware gates where microsecond behavior is needed.
3. Use gPTP with hardware timestamping as the foundation for time-triggered features, and plan the grandmaster and its backup.
4. Combine TAS with preemption to reduce guard-band overhead, and confirm that both link partners have verified preemption.
5. Use CQF or ATS where per-stream schedule computation is impractical or when clocks cannot be distributed.
6. Apply PSFP at network ingress to contain faulty or malicious talkers.
7. Use FRER on disjoint physical paths for streams that cannot tolerate loss, and verify path independence.
8. Prefer the fully centralized configuration model (CNC and CUC with YANG and NETCONF or RESTCONF) for industrial deployments.
9. Follow the relevant application profile and demand a conformance statement from vendors.
10. Validate with worst-case load, failure injection, and long-duration latency measurements, and retest after firmware changes.

**Conclusion**

The TSN standards family adds synchronized time, scheduled and shaped forwarding, preemption, per-stream protection, seamless redundancy, and centralized resource management to standard Ethernet. The mechanisms are modular. 802.1AS supplies the time base, 802.1Qbv, 802.1Qbu, 802.1Qch, 802.1Qav, and 802.1Qcr bound latency, 802.1CB, 802.1Qci, and 802.1Qca provide reliability and protection, and 802.1Qat, 802.1Qcc, 802.1Qdj, and the YANG models manage reservations and configuration. Application profiles such as IEC/IEEE 60802 and IEEE 802.1DG select a coherent subset for each industry. The deterministic guarantees hold only when all devices on the path support and are correctly configured for the chosen mechanisms, so product conformance, schedule computation, and empirical validation remain essential. Amendment numbers, publication status, and product capabilities change over time and should be verified against current IEEE documents and vendor documentation.

**Related Topics**

- IEEE 802.1AS gPTP Operation and Grandmaster Redundancy
- Time-Aware Shaper Gate Control List Design
- Frame Preemption and Guard Band Optimization
- Cyclic Queuing and Forwarding versus Asynchronous Traffic Shaping
- Frame Replication and Elimination for Reliability (FRER) Path Design
- Per-Stream Filtering and Policing Configuration
- CNC and CUC Architecture, UNI, and YANG/NETCONF Configuration
- IEC/IEEE 60802 Industrial Automation Profile
- OPC UA PubSub over TSN
- TSN Test, Conformance, and Latency Measurement
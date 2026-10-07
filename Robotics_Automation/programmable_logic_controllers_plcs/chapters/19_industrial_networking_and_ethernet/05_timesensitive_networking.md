## Time-Sensitive Networking


### Overview

**Time-Sensitive Networking (TSN)** is a family of IEEE 802.1 (and related IEEE 802.3) standards that add deterministic, bounded-latency, low-jitter, and highly reliable delivery to standard switched Ethernet. TSN is developed by the IEEE 802.1 TSN Task Group (formerly the Audio/Video Bridging group, AVB) and extends the same Ethernet MAC, VLAN, and bridging concepts already used in industrial networks. The goal is **convergence**: real-time control traffic, motion data, safety traffic, video, and best-effort IT traffic share one physical network, with guarantees for the traffic that needs them.

In PLC-based automation, TSN is the enabling layer beneath emerging or evolving real-time protocols and profiles such as PROFINET over TSN, OPC UA PubSub over TSN (and OPC UA FX), and CIP over TSN. TSN itself is not an application protocol; it is a Layer 2 transport toolbox.

**Key Points**

- TSN provides **time synchronization**, **bounded latency** (scheduled traffic and preemption), **ultra-high reliability** (frame replication and elimination, path control), and **resource management** (stream reservation and configuration).
- TSN features are largely **independent, selectable building blocks**; a given product may support only a subset. Verify support per device.
- Deterministic behavior requires **all** bridges and end stations on the path to support the chosen mechanisms and to share a common time base where scheduling is used.
- TSN is a Layer 2 technology: it works with any higher-layer protocol (IP-based or Layer 2) mapped onto TSN streams.
- Standards evolve, and profiles (IEC/IEEE 60802 for industrial automation) define which features are mandatory. [Inference] Multi-vendor interoperability of complete TSN feature sets is still maturing, so verify current product and profile status.

### Motivation: Limits of Standard Ethernet

Standard switched Ethernet is best-effort. Even in full-duplex switching, real-time frames can suffer from:

| Source of Delay/Jitter | Description |
| --- | --- |
| **Queuing delay** | A frame waits behind other frames in the egress queue |
| **Head-of-line blocking by large frames** | A maximum-size frame already being transmitted delays a small real-time frame |
| **Bursts and congestion** | Simultaneous traffic from multiple ingress ports to one egress port |
| **Unsynchronized clocks** | Distributed applications cannot coordinate actions precisely |
| **Single-path failure** | Link or node failure causes recovery delay (seconds for RSTP, hundreds of ms for MRP) |

The worst-case blocking by a non-preemptable frame is its transmission time:

$$T_{block} = \frac{N_{bytes} \times 8}{R_{link}}$$

**Example:** A 1538-byte frame on the wire (1518-byte frame plus preamble and interframe gap) at 100 Mbit/s blocks an egress port for about $\frac{1538 \times 8}{100 \times 10^{6}} \approx 123\ \mu s$. At 1 Gbit/s the same frame takes about $12.3\ \mu s$. For a 31.25 µs or 125 µs control cycle, such blocking is significant, which is why TSN offers scheduling and frame preemption.

Legacy industrial Ethernet systems solved this with proprietary or protocol-specific mechanisms (PROFINET IRT time slots, EtherCAT on-the-fly processing, POWERLINK and SERCOS III cycles). TSN standardizes comparable functionality so multiple protocols can coexist on shared infrastructure.

### TSN Standards Landscape

TSN standards are commonly grouped by function.

| Function Group | Standard | Title / Purpose |
| --- | --- | --- |
| **Time synchronization** | IEEE 802.1AS (2011, 2020 revision) | Timing and synchronization (gPTP, a profile of IEEE 1588) |
|  | IEEE 1588 | Precision Time Protocol (PTP) |
| **Bounded low latency** | IEEE 802.1Qav | Credit-Based Shaper (CBS), from AVB |
|  | IEEE 802.1Qbv | Enhancements for scheduled traffic (Time-Aware Shaper, TAS) |
|  | IEEE 802.1Qbu + IEEE 802.3br | Frame preemption and interspersing express traffic |
|  | IEEE 802.1Qch | Cyclic Queuing and Forwarding (CQF) |
|  | IEEE 802.1Qcr | Asynchronous Traffic Shaping (ATS) |
| **Ultra-reliability** | IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) |
|  | IEEE 802.1Qca | Path Control and Reservation (PCR) |
|  | IEEE 802.1Qci | Per-Stream Filtering and Policing (PSFP) |
| **Resource management** | IEEE 802.1Qat | Stream Reservation Protocol (SRP) |
|  | IEEE 802.1Qcc | Stream reservation enhancements and network configuration (CUC/CNC model) |
|  | IEEE 802.1Qdd | Resource Allocation Protocol (RAP) |
|  | IEEE 802.1CS | Link-local Registration Protocol (LRP) |
| **Management models** | IEEE 802.1Qcp | YANG data models for bridges |
|  | IEEE 802.1Qdj | Configuration enhancements for TSN |
| **Profiles** | IEC/IEEE 60802 | TSN profile for industrial automation |
|  | IEEE 802.1BA | Audio/Video Bridging systems profile |
|  | IEEE/SAE 60802 and other domain profiles | Domain-specific selections of TSN features (industrial, automotive, aerospace) |

Standard numbers, revisions, and publication status change over time, so confirm the current status with IEEE before relying on a specific document.

```mermaid
flowchart TD
    A[TSN Toolbox] --> B[Time Synchronization: 802.1AS / gPTP]
    A --> C[Bounded Latency]
    A --> D[Reliability]
    A --> E[Resource Management]
    C --> C1[802.1Qbv Time-Aware Shaper]
    C --> C2[802.1Qbu / 802.3br Frame Preemption]
    C --> C3[802.1Qav Credit-Based Shaper]
    C --> C4[802.1Qch Cyclic Queuing and Forwarding]
    C --> C5[802.1Qcr Asynchronous Traffic Shaping]
    D --> D1[802.1CB FRER]
    D --> D2[802.1Qci Stream Filtering and Policing]
    D --> D3[802.1Qca Path Control]
    E --> E1[802.1Qcc Configuration Model: CUC and CNC]
    E --> E2[802.1Qat SRP]
    E --> E3[802.1Qdd RAP]
```

### Traffic Classes and Streams

TSN treats communication as **streams**: unidirectional flows from a **talker** (source) to one or more **listeners** (destinations), each with defined characteristics.

| Concept | Definition |
| --- | --- |
| **Talker** | End station that produces a stream (for example a PLC or sensor) |
| **Listener** | End station that consumes a stream |
| **Stream** | A unidirectional data flow identified by a stream ID (typically destination MAC plus VLAN ID) with traffic specification (frame size, interval, latency requirement) |
| **Bridge** | TSN-capable switch |
| **Traffic specification (TSpec)** | Maximum frame size, maximum frames per interval, interval |
| **Schedule (gate control list)** | Time-based open/close pattern for egress queues |

Typical traffic classes in an industrial network:

| Class | Characteristics | Example |
| --- | --- | --- |
| **Isochronous / scheduled** | Fixed period, tight jitter, very low latency | Motion control, synchronized I/O |
| **Cyclic (non-isochronous)** | Periodic but less strict timing | Process I/O, PLC-to-PLC exchange |
| **Alarms and events** | Sporadic, bounded latency | Diagnostics, safety alarms |
| **Network control** | PTP, LLDP, redundancy protocols | Infrastructure |
| **Best effort** | No guarantees | HTTP, FTP, engineering, video streams |

### Time Synchronization (IEEE 802.1AS / gPTP)

Scheduled TSN traffic requires all bridges and end stations to share a common notion of time. **IEEE 802.1AS**, generalized PTP (**gPTP**), is a profile of IEEE 1588 for Layer 2 networks, using a Layer 2 transport and peer-to-peer delay measurement.

| Element | Description |
| --- | --- |
| **Grandmaster (GM)** | The time source of a gPTP domain, selected by the Best Master Clock Algorithm (BMCA) |
| **Time-aware system** | Bridge or end station implementing 802.1AS |
| **Peer delay mechanism** | Each link measures its own propagation delay using Pdelay_Req/Resp exchanges |
| **Residence time** | Time a sync message spends inside a bridge, corrected for in the forwarded message |
| **Rate ratio** | Ratio of neighbor clock frequency to local clock frequency, used to correct drift |
| **Multiple domains (802.1AS-2020)** | Support for redundant grandmasters and multiple time domains for resilience |

The offset of a slave clock from its master is computed from timestamps. With the standard PTP exchange, the offset is:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$

and the mean path delay is:

$$\text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

where $t_1$ is the master transmit time, $t_2$ is the slave receive time, $t_3$ is the slave transmit time, and $t_4$ is the master receive time, assuming symmetric link delay. 802.1AS applies the peer-delay variant per link, with hardware timestamping at the PHY or MAC to achieve sub-microsecond accuracy (commonly cited targets are within roughly 1 µs across a network, and tighter in small ones; actual performance depends on hardware and topology).

```mermaid
sequenceDiagram
    participant GM as Grandmaster
    participant B1 as Bridge 1
    participant B2 as Bridge 2
    participant ES as End Station
    GM->>B1: Sync + Follow_Up (originTimestamp)
    Note over B1: Adds residence time and link delay correction
    B1->>B2: Sync + Follow_Up (corrected)
    B2->>ES: Sync + Follow_Up (corrected)
    ES-->>B2: Pdelay_Req / Pdelay_Resp (per-link delay)
    B2-->>B1: Pdelay_Req / Pdelay_Resp
```

**Practical requirements:**

- **Hardware timestamping** in PHYs or MACs is essential; software timestamping gives much worse accuracy.
- Every bridge along the path must be a time-aware system (transparent forwarding of PTP by non-aware bridges degrades accuracy).
- Provide a redundant grandmaster and a defined failover behavior.
- Note that the application clock (for example a controller's cycle) must be aligned to the synchronized network time.

### Time-Aware Shaper (IEEE 802.1Qbv)

The **Time-Aware Shaper (TAS)** controls egress queue transmission using time-triggered **gates**. Each port has up to eight traffic-class queues, and each queue has a gate that is open or closed. A **Gate Control List (GCL)** cycles through gate states based on synchronized time.

| Term | Meaning |
| --- | --- |
| **Cycle time** | Length of one repeating schedule window |
| **Gate Control List (GCL)** | Ordered list of entries (time interval, gate states) executed repeatedly |
| **Guard band** | Idle interval before a protected window so that a lower-priority frame in transmission finishes before the window opens |
| **Base time** | Absolute start time reference for the schedule |

```mermaid
flowchart LR
    subgraph Cycle[One schedule cycle, for example 500 us]
    W1[Window 1: Only queue 7 open - scheduled real-time] --> W2[Window 2: Queues 6-5 open - cyclic traffic] --> W3[Window 3: Queues 4-0 open - best effort] 
    end
    W3 --> W1
```

**Guard band sizing (without preemption):** the guard band must at least equal the transmission time of the largest non-scheduled frame that might start just before the protected window:

$$T_{guard} \geq \frac{N_{max} \times 8}{R_{link}}$$

For a 1538-byte frame at 100 Mbit/s, this is about 123 µs of idle link time before every scheduled window, which wastes bandwidth. With **frame preemption** enabled, the guard band shrinks to the time to transmit the smallest fragment plus overhead (of the order of 1 µs at 1 Gbit/s), so preemption and TAS are typically combined.

**Example: Simple two-window GCL**

| Entry | Duration | Open Gates (queue 7 to 0) | Purpose |
| --- | --- | --- | --- |
| 1 | 100 µs | `10000000` | Scheduled traffic only |
| 2 | 20 µs | `00000000` | Guard band (all closed) |
| 3 | 380 µs | `01111111` | All other traffic |

The cycle time is the sum, $100 + 20 + 380 = 500\ \mu s$. The sum of window durations must equal the cycle time.

**Design considerations:**

- The schedule is computed across the whole network so that stream frames pass each bridge in their assigned windows (the "coordinated" or "windowed" model). Incorrect offsets cause frames to miss their windows and wait an entire cycle.
- Time-triggered scheduling gives the tightest latency but requires precise synchronization and a central schedule computation.
- Scheduling complexity grows with network size and number of streams; scheduling is a known hard problem (NP-hard in general), and configuration tools use heuristics [Inference: specific solver behavior depends on the vendor's tool].

### Frame Preemption (IEEE 802.1Qbu and IEEE 802.3br)

**Frame preemption** lets a high-priority **express** frame interrupt transmission of a lower-priority **preemptable** frame. The interrupted frame is split into fragments (each with its own CRC-based fragment check), and the remainder resumes after the express frame completes.

| Aspect | Description |
| --- | --- |
| **MAC merge sublayer** | 802.3br adds a MAC Merge Sublayer with express MAC (eMAC) and preemptable MAC (pMAC) |
| **Fragmentation limits** | Minimum non-final fragment size is 60 bytes (of frame data) and the remainder must be at least 60 bytes, so tiny frames cannot be split |
| **Verification** | A verify handshake confirms that the link partner supports preemption before enabling it |
| **Effect** | Worst-case blocking by lower-priority traffic reduces from a full frame time to a fragment time |

Maximum blocking with preemption is roughly the transmission time of the minimum fragment plus overhead:

$$T_{block,preempt} \approx \frac{(N_{frag,min} + N_{overhead}) \times 8}{R_{link}}$$

With about 124 bytes of on-wire minimum non-preemptable segment (roughly 60-byte fragment plus headers and gap, approximate), the blocking is on the order of 1 µs at 1 Gbit/s and 10 µs at 100 Mbit/s. Exact values depend on the implementation.

**Requirements:** Both link partners must support it, and it applies per link (not end to end). Preemption is only supported on full-duplex point-to-point links.

### Credit-Based Shaper (IEEE 802.1Qav)

The **Credit-Based Shaper (CBS)**, originating in AVB, smooths traffic of a class by using a credit counter. Frames of the shaped class are transmitted only when credit is non-negative; credit accumulates at the **idle slope** while waiting and decreases at the **send slope** while transmitting. This prevents bursts and limits the bandwidth of the class.

| Parameter | Meaning |
| --- | --- |
| **Idle slope** | Rate at which credit accumulates (bandwidth reserved for the class) |
| **Send slope** | Rate at which credit decreases during transmission ($\text{sendSlope} = \text{idleSlope} - R_{link}$) |
| **HiCredit / LoCredit** | Upper and lower bounds of the credit counter |

CBS gives bounded but not minimal latency; it is common in audio/video and less critical (soft real-time) industrial streams. It does not require synchronized time, making it simpler than TAS.

### Cyclic Queuing and Forwarding (IEEE 802.1Qch)

**CQF** uses double buffering with alternating queues to give deterministic per-hop delay without per-stream scheduling. In each time interval, frames received are held and transmitted in the next interval, so the delay per hop is between one and two intervals, and the end-to-end latency is bounded by the hop count.

$$T_{e2e} \leq (h + 1) \times T_{interval}$$

where $h$ is the hop count and $T_{interval}$ is the cycle interval, and the minimum is approximately $(h - 1) \times T_{interval}$ [Inference: exact bounds depend on synchronization and link delay assumptions]. CQF simplifies configuration compared with full TAS scheduling but increases latency for a given interval length.

### Asynchronous Traffic Shaping (IEEE 802.1Qcr)

**ATS** provides bounded latency without network-wide time synchronization, using per-stream shaping (based on a token-bucket-like "urgency-based scheduler" model) at each bridge. It suits networks where time synchronization is impractical or where scheduled windows would be too rigid. Its guarantees are typically looser than TAS, and the latency bound depends on stream parameters and bridge implementation.

### Reliability: Frame Replication and Elimination (IEEE 802.1CB)

**FRER** provides seamless redundancy. The talker or a bridge replicates each frame in a stream and sends the copies over disjoint paths; a merge point (listener or bridge) eliminates duplicates.

| Function | Description |
| --- | --- |
| **Sequence generation** | Adds a sequence number in the R-TAG (Redundancy Tag) or via other encapsulation |
| **Stream splitting** | Replicates frames onto two or more member streams |
| **Sequence recovery** | Keeps only the first copy of each sequence number, discards later duplicates |
| **Individual recovery** | Recovery function per member stream |
| **Latent error detection** | Detects silent failure of one path, so the missing redundancy is noticed |

Recovery time after a single failure is effectively zero (no reconfiguration needed), unlike RSTP or MRP.

```mermaid
flowchart LR
    T[Talker] --> R[Replication point: add sequence number]
    R -- Path A --> B1[Bridge A1] --> B2[Bridge A2] --> E[Elimination point: keep first copy]
    R -- Path B --> B3[Bridge B1] --> B4[Bridge B2] --> E
    E --> L[Listener]
```

FRER is the TSN counterpart of PRP and HSR (IEC 62439-3), but operates per stream rather than per network, so only critical streams incur the bandwidth cost of duplication. Disjoint paths must be provided by the topology (for example a ring or dual network), and path selection may be configured with 802.1Qca.

### Per-Stream Filtering and Policing (IEEE 802.1Qci)

**PSFP** protects the network from misbehaving streams and supports fault containment.

| Component | Function |
| --- | --- |
| **Stream filter** | Matches frames to a stream (by stream ID, priority) |
| **Stream gate** | Time-based gate that admits frames only within their allowed window (the ingress counterpart to TAS) |
| **Flow meter** | Rate-limits using token-bucket metering (committed information rate and burst size) |

A talker that exceeds its declared traffic specification (a "babbling idiot") is dropped or marked, preventing it from consuming bandwidth reserved for other streams.

### Path Control and Reservation (IEEE 802.1Qca)

**PCR** uses IS-IS extensions to compute and control explicit paths through the network, including multiple disjoint paths for FRER and paths that avoid congested links. It complements resource reservation and is not required in simple topologies with fixed cabling.

### Resource Management and Configuration (IEEE 802.1Qcc)

TSN streams need admission control and schedule configuration. **IEEE 802.1Qcc** defines three configuration models.

| Model | Description |
| --- | --- |
| **Fully distributed** | Talkers and listeners signal requirements through SRP or RAP; bridges configure themselves; no central entity |
| **Centralized network / distributed user** | A **Centralized Network Configuration (CNC)** server computes and configures bridges, while end stations use distributed protocols (SRP) |
| **Fully centralized** | A **Centralized User Configuration (CUC)** collects end-station requirements and communicates with the CNC, which computes schedules and configures every bridge |

```mermaid
flowchart TD
    CUC[Centralized User Configuration - CUC] -- Stream requirements and end-station configuration --> CNC[Centralized Network Configuration - CNC]
    CNC -- Bridge configuration via NETCONF / YANG - schedule, gates, FRER --> SW1[TSN Bridge 1]
    CNC --> SW2[TSN Bridge 2]
    CNC --> SW3[TSN Bridge 3]
    CUC -- Configure talker and listener parameters --> TLK[Talker: PLC]
    CUC --> LST[Listener: Drive / I/O]
```

**Configuration protocols and data models:**

- **NETCONF or RESTCONF** with **YANG models** (IEEE 802.1Qcp, 802.1Qcw, 802.1CBcv and related) carry the schedule and bridge parameters.
- **LLDP** discovers topology and capabilities.
- **User/Network Interface (UNI)** in 802.1Qcc is the abstraction between CUC and CNC.
- In industrial profiles (IEC/IEEE 60802), a fully centralized model is generally targeted, since it supports pre-planned schedules for hard real-time traffic. [Inference] Vendor tools and CUC/CNC interoperability are still developing, so verify tool and device support.

**Configuration workflow (fully centralized):**

1. **Discover topology** (LLDP, engineering data).
2. **Collect stream requirements** from the automation engineering tool: talker, listener(s), frame size, period, maximum latency, redundancy needs.
3. **Compute schedule and paths** (gate control lists, offsets, FRER paths, filters).
4. **Verify feasibility**: bandwidth, latency bound, gate windows, guard bands.
5. **Deploy configuration** to bridges and end stations.
6. **Start streams** and monitor.
7. **Re-plan** when the topology or stream set changes.

### Worst-Case Latency Analysis

For a stream crossing $h$ bridges, an end-to-end latency bound is the sum of per-hop components:

$$T_{e2e} = \sum_{k=1}^{h} \left( T_{tx,k} + T_{proc,k} + T_{queue,k} + T_{block,k} + T_{prop,k} \right)$$

where $T_{tx}$ is the frame transmission time, $T_{proc}$ is bridge processing delay, $T_{queue}$ is queuing delay from other traffic of equal or higher priority, $T_{block}$ is blocking by lower-priority traffic (mitigated by preemption or guard bands), and $T_{prop}$ is propagation delay.

**Example:** A 128-byte scheduled frame (on-wire size 148 bytes) crossing 4 hops at 1 Gbit/s with a properly scheduled network (no queuing, no blocking):

- $T_{tx} = \frac{148 \times 8}{10^{9}} \approx 1.2\ \mu s$ per hop
- Assume $T_{proc} = 3\ \mu s$ per hop (store-and-forward switch fabric latency, illustrative)
- Assume $T_{prop} = 0.5\ \mu s$ per 100 m link (about 5 ns per meter in copper)

$$T_{e2e} \approx 4 \times (1.2 + 3.0 + 0.5) = 18.8\ \mu s$$

The figures are illustrative. In an unscheduled network, add worst-case queuing and blocking for each hop, and the bound may be one to two orders of magnitude larger.

### TSN Bandwidth and Utilization

Scheduled windows consume link time whether or not the frames are present, so plan the utilization:

$$U_{sched} = \frac{\sum_{i} T_{window,i}}{T_{cycle}} \times 100\%$$

**Example:** A 250 µs cycle with a 40 µs scheduled window, 10 µs of guard bands, and the remaining time open to other traffic gives $U_{sched} = 50/250 = 20\%$ of link time reserved for scheduled traffic and guard bands, leaving 80% for other classes.

Shorter cycles increase the fraction lost to guard bands and framing overhead, so the smallest cycle time is bounded by frame sizes and link speed. Gigabit links are often used for TSN backbones because they reduce transmission time and blocking.

### TSN in Industrial Protocols

| Protocol / Initiative | TSN Relationship |
| --- | --- |
| **PROFINET over TSN** | PI specification integrating TSN mechanisms (802.1AS, 802.1Qbv, 802.1Qbu/802.3br, 802.1CB) into PROFINET, planned as Conformance Class D in the PROFINET structure. It keeps the PROFINET application model (GSDML, IO-Controller/IO-Device, AR/CR) while using TSN for transport. |
| **OPC UA PubSub over TSN** | OPC Foundation specifies UADP-based PubSub mapped to TSN streams for cyclic, real-time controller-to-controller and controller-to-device communication. |
| **OPC UA FX (Field eXchange)** | OPC Foundation initiative with industry partners for a vendor-neutral controller-to-controller and controller-to-device communication framework using OPC UA over Ethernet with TSN. [Unverified] Product availability and specification scope should be checked against current OPC Foundation publications. |
| **CIP over TSN (EtherNet/IP)** | ODVA has published work on mapping CIP onto TSN, using TSN for time synchronization and deterministic delivery. [Inference] Rollout is gradual, so check product support. |
| **CC-Link IE TSN** | CLPA protocol built on TSN, with commercial products available for motion and control. |
| **EtherCAT** | Uses its own on-the-fly frame mechanism and distributed clocks; TSN can coexist on the same network for other traffic, and the ETG defines an approach for EtherCAT traffic over TSN networks (for example through the EtherCAT Automation Protocol for controller-to-controller communication). |
| **SERCOS, POWERLINK** | Legacy real-time Ethernet protocols; TSN provides a standardized alternative for new designs. |

Availability, conformance class names, and feature levels evolve; verify with the governing organization (PI, ODVA, OPC Foundation, CLPA, ETG).

### Standard Industrial Profile: IEC/IEEE 60802

IEC/IEEE 60802 defines a TSN profile for industrial automation to limit the large TSN feature space to a set that supports interoperable products. It addresses:

- Which TSN standards are mandatory or optional for bridges and end stations
- Traffic types and their mapping to queues and priorities
- Time synchronization requirements (including redundant time domains)
- Configuration model (fully centralized with CUC/CNC, YANG-based management)
- Redundancy options (FRER, ring protocols)
- Security-related requirements (aligned with IEC 62443 concepts)
- Conformance and interoperability testing considerations

[Inference] The standard was under development for several years, so confirm its publication status and current features before basing product requirements on it.

### Comparison: Legacy Real-Time Ethernet vs. TSN

| Aspect | Legacy Real-Time Ethernet (for example PROFINET IRT, EtherCAT, POWERLINK) | TSN-Based Networks |
| --- | --- | --- |
| **Standardization** | Protocol-specific, governed by an organization | IEEE 802 standards, protocol-neutral |
| **Coexistence with other protocols** | Limited; often dedicated network or reserved phase | Designed for converged traffic on one network |
| **Hardware** | Often proprietary ASICs or FPGAs | Standard MACs with TSN features; switch silicon increasingly supports TSN |
| **Configuration** | Protocol engineering tool | Centralized (CUC/CNC) or distributed configuration; tooling maturing |
| **Time synchronization** | Protocol-specific (for example PTCP, EtherCAT distributed clocks) | IEEE 802.1AS gPTP |
| **Redundancy** | Ring protocols (MRP), specific seamless methods | FRER, per-stream seamless redundancy |
| **Maturity in industry** | Very mature and widely deployed | Growing; interoperability and product breadth still expanding [Inference] |
| **Cycle times** | Down to about 31.25 µs (IRT) or 100 µs and below (EtherCAT) | Depends on implementation; typically sub-millisecond to microsecond ranges with scheduled traffic |

### PLC Integration Considerations

A PLC or controller participating in TSN needs:

| Element | Requirement |
| --- | --- |
| **Ethernet interface** | TSN-capable MAC/PHY with hardware timestamping, gate control support (for TAS), and, if needed, preemption |
| **Time integration** | Controller cycle synchronized to gPTP time (the controller's application clock is a slave to network time or acts as the grandmaster) |
| **Stream mapping** | Protocol (PROFINET, OPC UA PubSub, CIP) mapped to a TSN stream with defined VLAN ID, priority code point (PCP), and destination MAC |
| **Talker scheduling** | Frames sent in the assigned transmission window (launch-time / time-triggered transmit) |
| **Engineering tool support** | Tools that collect stream requirements and export them to the CUC/CNC, or that embed CNC functionality |
| **Diagnostics** | Visibility of time sync status, gate errors, missed windows, FRER counters |

**Example: Generic commissioning workflow for a TSN-based machine network**

1. **Select TSN-capable bridges and end stations** whose supported features (802.1AS, 802.1Qbv, 802.1Qbu, 802.1CB, 802.1Qci) match the design requirement.
2. **Define the topology** (line, ring, or redundant paths for FRER) and document it.
3. **Configure the gPTP domain**: grandmaster (and backup), domain number, and sync intervals.
4. **Enter stream requirements** in the engineering or CUC tool: for each stream specify talker, listener(s), payload size, cycle, maximum latency, and redundancy.
5. **Compute and deploy the schedule** through the CNC (gate control lists, priorities, FRER paths, PSFP filters).
6. **Verify synchronization** (offset to grandmaster within limits) before enabling scheduled traffic.
7. **Verify stream delivery**: measure latency and jitter, confirm zero missed windows, and check FRER counters.
8. **Fault-test**: disconnect a redundant link, power cycle a bridge, and move the grandmaster, confirming behavior.
9. **Document and back up** schedules, YANG configurations, and time domain parameters.

**Example: Gate Control List in YANG-style pseudo-configuration (illustrative)**

```text
! Illustrative, vendor-neutral notation, not real device syntax
port eth1
  tas admin-base-time    2026-01-01T00:00:00Z
  tas admin-cycle-time   500000 ns
  tas gate-control-list
    entry 1  interval 100000 ns  gate-states 0x80   ! queue 7 only (scheduled traffic)
    entry 2  interval 400000 ns  gate-states 0x7F   ! queues 0-6 (other traffic)
  tas gate-enabled       true
  preemption             enabled
  preemptable-queues     0-5
  express-queues         6-7
```

Real bridges expose these settings through vendor tools, NETCONF/YANG, or standardized management objects. Field names and semantics vary by product.

### Interaction With Other Network Features

| Feature | Consideration |
| --- | --- |
| **VLANs** | TSN streams are commonly identified by VLAN ID and PCP; the VLAN tag carries the priority. Configure stream VLANs consistently on all bridges. |
| **QoS** | TSN queues, shapers, and gates replace or extend simple strict-priority queuing; PCP-to-traffic-class mapping must be consistent. |
| **Redundancy protocols (RSTP, MRP, DLR)** | May coexist with TSN for non-scheduled traffic; FRER gives seamless redundancy for critical streams. Loops must still be prevented. |
| **Multicast (IGMP snooping)** | Listener registration is handled by stream configuration (SRP/RAP or CNC), but IP multicast for other traffic still uses IGMP. |
| **Security** | TSN does not itself provide confidentiality; combine with MACsec (IEEE 802.1AE) on links where required, and IEC 62443 zone/conduit design. Time synchronization is a security-sensitive service, since spoofed sync can disrupt schedules. |
| **Wireless** | Standard Wi-Fi does not provide TSN guarantees; Wi-Fi time-sensitive extensions and 5G TSN integration are in development. [Inference] Deterministic wireless remains an emerging area. |

### Design Guidelines and Best Practices

- **Start from requirements:** Latency, jitter, cycle time, payload, node count, and redundancy needs decide which TSN mechanisms are necessary. Many applications do not need the full toolbox.
- **Use only the necessary features:** For example, gPTP plus TAS and preemption for motion; CBS or ATS for soft real-time; FRER only for streams that need seamless redundancy.
- **Verify end-to-end feature support:** Every bridge on the path must support the selected mechanisms; a single non-TSN bridge breaks guarantees.
- **Prefer gigabit links** for TSN backbones and any link carrying large best-effort frames alongside scheduled traffic.
- **Keep hop counts low** for the tightest latency; latency and scheduling complexity increase with hop count.
- **Keep the time domain healthy:** Use hardware timestamping, plan grandmaster redundancy, and monitor offset and path delay.
- **Plan for change:** Adding streams may require recomputing schedules, so choose tooling that supports incremental updates.
- **Protect against misbehaving devices** with per-stream policing (802.1Qci) at the network edge.
- **Combine with security controls:** Segmentation, ACLs, MACsec where needed, and hardened management interfaces.
- **Validate with measurement:** Use hardware timestamping analyzers or TSN-aware test equipment to measure latency, jitter, and frame loss under load.
- **Maintain conformance:** Prefer components that have passed relevant conformance or interoperability testing (for example, from PI, ODVA, OPC Foundation, or the AVnu Alliance for TSN certification programs).

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Scheduled frames arrive one full cycle late | Talker not aligned to the schedule, or clock offset | Check gPTP offset, talker launch time, and schedule base time |
| Time synchronization unstable | Non-time-aware bridge in the path, no hardware timestamping, or asymmetric link delay | Ensure all devices are 802.1AS-capable; check path delay measurements and cabling |
| Frames dropped at a bridge | Stream exceeding its declared traffic specification (PSFP), or gate closed at arrival | Review stream parameters, filter/policer counters, and gate schedule |
| Latency higher than calculated | Guard bands too large, no preemption, queuing behind same-priority traffic, or extra hops | Enable preemption, adjust schedule, and re-run the latency analysis |
| Preemption not active | Verification handshake failed or link partner does not support 802.3br | Check the verify status on both ends; confirm full-duplex and matching capabilities |
| Duplicate frames seen at listener | FRER elimination not configured or sequence recovery window mismatch | Verify the recovery function at the merge point |
| Redundancy silently lost | One FRER path failed without detection | Enable latent error detection and monitor member-stream counters |
| Schedule cannot be computed | Over-subscribed link, infeasible latency requirement, or conflicting streams | Reduce load, relax latency, add capacity, or restructure the topology |
| Best-effort traffic starved | Scheduled windows too large or strict priority misconfiguration | Rebalance window sizes and check the shaper settings |
| Configuration rejected by the bridge | YANG/model version mismatch or unsupported feature | Check the bridge's supported models and capabilities |
| Streams work individually but fail together | Combined schedule conflicts, or non-uniform cycle times | Recompute the global schedule; align cycle times to a common base |

**Diagnostic tools and checks:**

- Bridge counters: gate errors, dropped frames per stream, policing statistics, FRER counters.
- gPTP status: offset from master, path delay, grandmaster identity, and sync interval.
- Wireshark with dissectors for gPTP (`ptp` over Ethernet), 802.1Q, and the R-TAG; capture with a hardware-timestamping tap for timing analysis.
- Dedicated TSN test equipment or software timestamping adapters supporting hardware timestamps.
- LLDP data to confirm the physical topology matches the plan.

Behavior varies by vendor, firmware, and installation; consult manufacturer documentation and the applicable IEEE and profile documents.

### Limitations and Open Issues

- **Complexity:** Many optional standards and parameters, and scheduling requires specialized tooling.
- **Interoperability:** Multi-vendor CUC/CNC and full feature-set interoperability are still maturing. [Inference]
- **Scalability of schedules:** Very large networks with many streams increase computation and reconfiguration effort.
- **Legacy coexistence:** Non-TSN devices need gateways or dedicated segments.
- **Cost:** TSN-capable silicon and software add cost, though this is decreasing as it spreads into mainstream switch chips.
- **Wireless:** Deterministic behavior over Wi-Fi and cellular is limited compared with wired TSN.

### Conclusion

Time-Sensitive Networking adds standardized time synchronization (IEEE 802.1AS), scheduled and preemptive traffic handling (802.1Qbv, 802.1Qbu/802.3br), traffic shaping (802.1Qav, 802.1Qch, 802.1Qcr), seamless redundancy (802.1CB), stream protection (802.1Qci), and resource configuration (802.1Qcc) to standard Ethernet, allowing deterministic control traffic to coexist with IT traffic on one infrastructure. For PLC systems, TSN underpins PROFINET over TSN, OPC UA PubSub/FX, CC-Link IE TSN, and CIP over TSN. Successful use depends on selecting only the mechanisms the application requires, ensuring every device on the path supports them, keeping a healthy synchronized time base, computing and verifying schedules with proper tooling, and validating latency and redundancy behavior by measurement and fault testing.

**Related Topics**

- IEEE 802.1AS gPTP and IEEE 1588 PTP in depth
- Time-Aware Shaper (802.1Qbv) schedule design
- Frame preemption (802.1Qbu / 802.3br)
- FRER (802.1CB) and comparison with PRP/HSR
- Centralized configuration: CUC, CNC, NETCONF, and YANG models
- IEC/IEEE 60802 industrial TSN profile
- PROFINET over TSN and Conformance Class D
- OPC UA PubSub and OPC UA FX
- MACsec (IEEE 802.1AE) and TSN security
- 5G and wireless integration with TSN
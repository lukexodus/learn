## Time Sensitive Networking


### Introduction

Time Sensitive Networking (TSN) is a family of IEEE 802.1 and IEEE 802.3 standards that add deterministic delivery to standard switched Ethernet. It provides:

- Bounded and predictable latency.
- Very low jitter (variation in latency).
- High reliability (loss avoidance).
- Coexistence of real-time control traffic and ordinary IT traffic on one physical network.

For PLC systems, TSN replaces separate fieldbuses and proprietary real-time Ethernet hardware with an interoperable, standards-based layer-2 infrastructure. Controllers, I/O, drives, HMIs, vision systems and IT traffic can share the same cables and switches.

Two background terms are used throughout:

- **Layer 2 bridge (switch):** a device that forwards Ethernet frames by MAC address, defined by IEEE 802.1Q.
- **VLAN tag:** a 4-byte field inserted in the Ethernet header. It carries a 3-bit Priority Code Point (PCP) and a 12-bit VLAN ID.

TSN is not a single protocol. It is a toolbox of independent mechanisms that are combined according to the application's requirements.

### Why Standard Ethernet Falls Short for Control

Conventional Ethernet is a best-effort network. Frames can be delayed or dropped, and no common notion of time exists between devices. The main sources of non-determinism are:

1. **Head-of-line blocking:** a low-priority frame that has already started transmitting cannot be interrupted, so a high-priority frame waits for it.
2. **Fan-in congestion:** several ingress ports send to one egress port simultaneously, so frames queue.
3. **No shared time base:** local clocks drift, so cyclic transmission cannot be coordinated across devices.
4. **Endpoint software jitter:** OS scheduling, interrupts and driver latency perturb transmit and receive instants.
5. **Slow failure recovery:** spanning-tree reconvergence can take tens of milliseconds to seconds, which is too slow for control loops.

The end-to-end latency of a frame crossing $h$ bridges is approximately:

$$L_{e2e} = \sum_{i=1}^{h+1}\left(t_{ser,i} + t_{prop,i}\right) + \sum_{j=1}^{h}\left(t_{proc,j} + t_{queue,j}\right)$$

where:

- $t_{ser}$ is serialization time, $t_{ser} = \frac{8N}{R}$, with $N$ the on-wire frame size in bytes and $R$ the link rate in bit/s.
- $t_{prop}$ is propagation delay, roughly 5 ns per meter of copper or fiber.
- $t_{proc}$ is bridge forwarding and processing delay.
- $t_{queue}$ is queuing delay.

Queuing delay is the unbounded term in standard Ethernet. Most TSN mechanisms exist to bound or eliminate it.

**Serialization times (on-wire size including 8-byte preamble/SFD and 12-byte inter-frame gap)**

| Frame | On-wire bytes | 100 Mbit/s | 1 Gbit/s | 10 Gbit/s |
| --- | --- | --- | --- | --- |
| Minimum frame (64 B) | 84 | 6.72 µs | 0.672 µs | 0.0672 µs |
| Typical cyclic frame (64 B payload + VLAN) | 106 | 8.48 µs | 0.848 µs | 0.0848 µs |
| Maximum tagged frame (1522 B) | 1542 | 123.36 µs | 12.336 µs | 1.2336 µs |

A maximum-size best-effort frame that has just started transmitting blocks the port for 123.36 µs at 100 Mbit/s. This is the central problem that scheduling and preemption address.

### TSN Standards Landscape

Most TSN amendments have been consolidated into the IEEE 802.1Q base standard in its 2018 and later revisions. The amendment names are still widely used in datasheets and specifications.

| Category | Standard | Mechanism |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS (gPTP) | Generalized Precision Time Protocol, a profile of IEEE 1588 for layer 2 |
| Bounded latency | IEEE 802.1Qav | Credit-Based Shaper (CBS) |
| Bounded latency | IEEE 802.1Qbv | Time-Aware Shaper (TAS), scheduled gates |
| Bounded latency | IEEE 802.1Qbu / IEEE 802.3br | Frame preemption (express and preemptable traffic) |
| Bounded latency | IEEE 802.1Qch | Cyclic Queuing and Forwarding (CQF) |
| Bounded latency | IEEE 802.1Qcr | Asynchronous Traffic Shaping (ATS) |
| Reliability | IEEE 802.1CB | Frame Replication and Elimination for Reliability (FRER) |
| Reliability | IEEE 802.1Qci | Per-Stream Filtering and Policing (PSFP) |
| Reliability | IEEE 802.1Qca | Path Control and Reservation |
| Resource management | IEEE 802.1Qat | Stream Reservation Protocol (SRP) |
| Resource management | IEEE 802.1Qcc | Stream reservation enhancements, centralized configuration models |
| Resource management | IEEE 802.1Qcp | YANG data model for bridges |
| Resource management | IEEE 802.1CS | Link-local Registration Protocol (LRP) |
| Profile | IEC/IEEE 60802 | TSN profile for industrial automation |

Later items such as IEEE 802.1Qdd (resource allocation protocol), IEEE 802.1ASdm (gPTP hot standby) and the final state of IEC/IEEE 60802 depend on the publication status of each document. [Unverified] Check the current IEEE and IEC status before basing a design on them.

**Mechanism selection guide**

| Requirement | Typical mechanisms |
| --- | --- |
| Isochronous motion control, cycle times of tens to hundreds of µs, µs-level jitter | 802.1AS + 802.1Qbv + 802.1Qbu + 802.1Qci |
| Periodic soft real-time control, ms-level cycle | Strict priority, CBS, or CQF |
| Mixed traffic with no common time base | ATS |
| High availability and zero-loss recovery | FRER over disjoint paths |
| Protection against faulty or babbling talkers | PSFP |
| Large-scale automated planning and commissioning | 802.1Qcc centralized model + YANG/NETCONF |

### System Architecture and Roles

TSN uses the following roles:

- **Talker:** the end station that originates a stream, for example a PLC publishing outputs.
- **Listener:** the end station that consumes a stream, for example a drive or I/O module.
- **Bridge:** a TSN-capable switch.
- **Stream:** a unidirectional flow from one Talker to one or more Listeners, identified by a Stream ID (MAC address plus a 16-bit unique ID).
- **CUC (Centralized User Configuration):** collects end-station capabilities and stream requirements, and configures end stations.
- **CNC (Centralized Network Configuration):** computes paths and schedules and configures the bridges.

```mermaid
flowchart TD
    ENG["Engineering Tool"] --> CUC["CUC: Centralized User Configuration"]
    CUC <-->|"User/Network Interface"| CNC["CNC: Centralized Network Configuration"]
    CNC -->|"NETCONF / YANG"| SW1["TSN Bridge 1"]
    CNC -->|"NETCONF / YANG"| SW2["TSN Bridge 2"]
    CUC -->|"Stream parameters"| PLC["PLC (Talker and Listener)"]
    CUC -->|"Stream parameters"| DRV["Drive (Talker and Listener)"]
    CUC -->|"Stream parameters"| IO["Remote I/O (Talker and Listener)"]
    PLC --- SW1
    SW1 --- SW2
    SW1 --- DRV
    SW2 --- IO
    GM["Grandmaster Clock (gPTP)"] -.->|"Time distribution"| SW1
    SW1 -.-> SW2
```

### Time Synchronization

**IEEE 802.1AS (gPTP)** gives every time-aware device a common time base. It is a layer-2 profile of IEEE 1588 Precision Time Protocol (PTP), a protocol that distributes a master clock's time using timestamped messages.

**Key characteristics**

- Uses layer-2 multicast (destination MAC `01-80-C2-00-00-0E`, EtherType `0x88F7`) and no IP or UDP.
- Uses the **peer-to-peer delay mechanism**: each link measures its own propagation delay, so path changes do not require re-measurement end to end.
- Every bridge is a **time-aware system**. It timestamps ingress and egress, computes **residence time** and adds it to the message's correction field. This corrects for bridge forwarding delay.
- The **Best Master Clock Algorithm (BMCA)** selects the grandmaster and builds the synchronization spanning tree.
- Time stamping should occur in hardware at the MAC or PHY, because software timestamps add microseconds of jitter.
- IEEE 802.1AS-2020 supports **multiple time domains**. Industrial profiles use this for a global time (universal, traceable to UTC/TAI) and a working clock (local to a production cell). gPTP frames are normally untagged.
- The standard's accuracy objective is on the order of 1 µs across a multi-hop network (commonly cited as 7 hops). Achieved accuracy depends on hardware timestamp quality, oscillators and topology.

**Link delay measurement**

With timestamps $t_1$ (Pdelay_Req sent), $t_2$ (received by responder), $t_3$ (Pdelay_Resp sent) and $t_4$ (received by initiator):

$$d_{link} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

**Time at a receiving node**

$$T_{node} = T_{preciseOrigin} + \text{correctionField} + d_{link}$$

The **neighbor rate ratio** compensates for the frequency difference between adjacent clocks. This keeps the correction accurate while a message is held in a bridge.

```mermaid
sequenceDiagram
    participant A as Initiator
    participant B as Responder
    A->>B: Pdelay_Req (t1 sent)
    Note over B: t2 received
    B->>A: Pdelay_Resp (carries t2, t3 sent)
    Note over A: t4 received
    B->>A: Pdelay_Resp_Follow_Up (carries t3)
    Note over A: link delay = ((t4 - t1) - (t3 - t2)) / 2
```

**Why synchronization matters for scheduling:** every gate window in a TSN schedule is defined against this shared time. A synchronization error of $\epsilon$ between two devices shifts their windows relative to each other by up to $\epsilon$. Schedule windows and guard times must therefore include margin of at least the worst-case synchronization error.

### Traffic Classification and Queues

Each frame carries a **Priority Code Point (PCP)** in its 802.1Q tag.



```
|  Dest MAC  |  Src MAC  | TPID 0x8100 | PCP(3) DEI(1) VID(12) | EtherType | Payload | FCS |
```

- A bridge maps PCP to one of up to eight **traffic classes**, each with its own egress queue.
- The mapping is configurable. Eight queues are the maximum in 802.1Q, and many industrial switch ASICs implement four to eight.
- Streams are identified by stream identification functions (see the stream identification section below), which can classify on more than PCP and VLAN. This permits per-stream handling.

**Illustrative PCP assignment [Inference: example only, not normative; real profiles define their own mapping]**

| PCP | Example use |
| --- | --- |
| 7 | Isochronous cyclic real-time (scheduled) |
| 6 | Cyclic real-time (non-isochronous) |
| 5 | Network control, alarms and events |
| 3-4 | Diagnostics, streaming, configuration |
| 0-2 | Best effort (IT traffic) and background |

#### Egress Pipeline of a TSN Bridge Port

```mermaid
flowchart LR
    IN["Ingress frame"] --> CL["Classification: stream ID / PCP to traffic class"]
    CL --> PF["Per-stream filtering and policing (802.1Qci)"]
    PF --> Q["Per-class queues"]
    Q --> SH["Shapers: CBS / ATS / strict priority"]
    SH --> GT["Transmission gates (802.1Qbv)"]
    GT --> TS["Transmission selection"]
    TS --> PR["Preemption: express MAC vs preemptable MAC (802.1Qbu)"]
    PR --> OUT["Egress"]
```

### Traffic Shaping and Scheduling

#### Strict Priority (baseline)

In plain strict priority, a higher class always transmits before a lower one. Worst-case latency for a high-priority frame at one hop is bounded by two terms:

- Blocking by one maximum-size lower-priority frame already in transmission.
- Interference from other high-priority traffic.

$$d_{hop,max} \approx \frac{L_{lp,max}}{R} + \frac{\sum B_{hp}}{R}$$

Here $L_{lp,max}$ is the largest lower-priority frame, $B_{hp}$ is the burst of the higher-priority streams, and $R$ is the link rate. This gives a bound, but a loose one that grows with the number of hops and streams.

#### Credit-Based Shaper (IEEE 802.1Qav)

CBS limits the bandwidth of a class using a credit counter. It is used primarily for audio/video-style and soft real-time streams, and it smooths bursts.

- Credit **increases** at `idleSlope` while frames wait.
- Credit **decreases** at `sendSlope` while a frame is transmitting.
- A frame may start only when credit is not negative.

$$\text{sendSlope} = \text{idleSlope} - R_{port}$$

CBS gives bounded latency when the reservation is respected, but its worst-case bound is looser than scheduled traffic. It does not require time synchronization.

#### Time-Aware Shaper (IEEE 802.1Qbv)

TAS provides the strongest determinism. Each egress queue has a **transmission gate** that is either open or closed. A **Gate Control List (GCL)** runs in a repeating **cycle** of length $T_{cycle}$, and each entry specifies a gate-state bitmask and a duration.

**Key concepts**

- **Gate states:** each bit of the bitmask corresponds to one traffic class (1 means open).
- **Cycle time:** the GCL repeats every $T_{cycle}$, anchored to a **base time** in the synchronized time domain.
- **Protected window:** while only the scheduled class's gate is open, no other class can transmit, so scheduled frames never queue behind other traffic.
- **Guard band:** a lower-priority frame that starts transmitting just before a protected window would overrun it. The guard band closes lower-priority gates early enough for any maximum-size frame to finish. Many switches calculate this implicitly, and others require an explicit GCL entry.

The required guard band without preemption is:

$$t_{guard} \ge \frac{8\cdot N_{max}}{R}$$

where $N_{max}$ is the maximum on-wire frame size (1542 bytes for a maximum tagged frame). At 100 Mbit/s this is 123.36 µs, and at 1 Gbit/s it is 12.336 µs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 310" width="100%" role="img" aria-label="Gate control timeline for a 250 microsecond cycle (svg_diagram)">
<title>Gate Control Timeline, 250 µs Cycle (svg_diagram)</title>
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif" fill="currentColor">Gate Control Timeline, 250 µs Cycle (svg_diagram)</text>
<text x="10" y="80" font-size="13" font-family="sans-serif" fill="currentColor">Q7 gate</text>
<text x="10" y="150" font-size="13" font-family="sans-serif" fill="currentColor">Q0-Q6 gate</text>
<text x="10" y="220" font-size="13" font-family="sans-serif" fill="currentColor">Guard band</text>
<rect x="100" y="55" width="700" height="50" fill="#cfd8dc" stroke="#78909c" />
<rect x="100" y="55" width="196" height="50" fill="#2e7d32" />
<text x="198" y="85" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#ffffff">Open 0-70 µs</text>
<rect x="100" y="125" width="700" height="50" fill="#cfd8dc" stroke="#78909c" />
<rect x="296" y="125" width="156.8" height="50" fill="#1565c0" />
<text x="374.4" y="155" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#ffffff">Open 70-126 µs</text>
<rect x="100" y="195" width="700" height="50" fill="#cfd8dc" stroke="#78909c" />
<rect x="452.8" y="195" width="347.2" height="50" fill="#c62828" />
<text x="626.4" y="225" text-anchor="middle" font-size="13" font-family="sans-serif" fill="#ffffff">All gates closed 126-250 µs</text>
<line x1="296" y1="50" x2="296" y2="255" stroke="#546e7a" stroke-dasharray="4 3" />
<line x1="452.8" y1="50" x2="452.8" y2="255" stroke="#546e7a" stroke-dasharray="4 3" />
<line x1="100" y1="262" x2="800" y2="262" stroke="currentColor" />
<line x1="100" y1="256" x2="100" y2="268" stroke="currentColor" />
<line x1="296" y1="256" x2="296" y2="268" stroke="currentColor" />
<line x1="452.8" y1="256" x2="452.8" y2="268" stroke="currentColor" />
<line x1="800" y1="256" x2="800" y2="268" stroke="currentColor" />
<text x="100" y="284" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="296" y="284" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">70</text>
<text x="452.8" y="284" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">126</text>
<text x="800" y="284" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">250</text>
<text x="450" y="302" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Time within cycle (µs); cycle repeats at 250 µs</text>
</svg>

#### Frame Preemption (IEEE 802.1Qbu and IEEE 802.3br)

Preemption lets an **express** frame interrupt a **preemptable** frame that is mid-transmission. The preemptable frame is sent in fragments and reassembled at the receiver.

- Each port has two MAC sublayers: an express MAC (eMAC) and a preemptable MAC (pMAC).
- Fragments are wrapped in **mPackets** with special start frame delimiters (SMD-S for starts, SMD-C for continuations) and a fragment counter.
- A **verification handshake** (verify and response frames) confirms the link partner supports preemption before it is enabled.
- A fragment cannot be shorter than 60 bytes, and the remaining part must also be at least 60 bytes. Frames shorter than about 124 bytes are therefore effectively non-preemptable.
- The **additional fragment size** setting controls the minimum fragment size.

Preemption shrinks the guard band from a maximum-frame time (123.36 µs at 100 Mbit/s) to roughly the time of a minimum non-preemptable residual, on the order of 10-12 µs at 100 Mbit/s. This substantially increases the bandwidth available for best-effort traffic. Preemption must be supported and enabled on both ends of each link.

#### Cyclic Queuing and Forwarding (IEEE 802.1Qch)

CQF uses time-synchronized double-buffering. In each interval of length $T$, a bridge receives into one queue while transmitting from the other, and the roles swap every interval.

For a path of $h$ hops, CQF bounds end-to-end latency (ignoring propagation and processing delays) by:

$$(h-1)\cdot T \le L \le (h+1)\cdot T$$

The latency bound depends only on hop count and the cycle interval, which makes CQF simple to plan. All frames of the scheduled class must fit within the interval's capacity.

#### Asynchronous Traffic Shaping (IEEE 802.1Qcr)

ATS shapes streams without requiring network-wide time synchronization. It uses a per-stream token bucket to compute an **eligibility time** for each frame, and an **urgency-based scheduler** that handles frames by class urgency. It is useful for mixed traffic with sporadic or unsynchronized flows, and the resulting worst-case bounds can be derived with network calculus. Its latency bounds are typically looser than TAS schedules.

### Stream Identification and Policing

**Stream identification (IEEE 802.1CB)** associates frames with a stream using fields in the frame. The common identification types are:

- **Null stream identification:** destination MAC plus VLAN.
- **Source MAC and VLAN stream identification.**
- **Active destination MAC and VLAN stream identification.**
- **IP stream identification:** addresses, ports, protocol.

**Per-Stream Filtering and Policing (IEEE 802.1Qci)** enforces that a stream behaves according to its contract, so that a faulty or malicious device cannot disturb other traffic. A policing chain consists of:

1. **Stream filter:** matches stream handle and priority, and enforces a maximum SDU size.
2. **Stream gate:** a time-based gate per stream. Frames arriving outside their allowed window are dropped. It can also assign an internal priority value.
3. **Flow meter:** a token-bucket policer (committed and excess rates and bursts) that marks or drops non-conforming frames.

PSFP counters report matching, passing and dropped frames, and are useful for diagnosing misbehaving devices.

### Reliability: Frame Replication and Elimination (IEEE 802.1CB)

FRER sends duplicate copies of each frame over disjoint paths and removes duplicates at the receiving side. A single link or bridge failure then causes no frame loss and no recovery delay.

**Functions**

- **Sequence generation and encoding:** adds a sequence number in the **R-TAG** (EtherType `0xF1C1`) to each frame.
- **Stream splitting:** replicates the stream onto two or more paths.
- **Individual recovery and sequence recovery:** removes duplicates using a recovery algorithm (vector or match) with a configurable history window.
- **Latent error detection:** monitors that paths still deliver duplicates, so a silent failure of one path is noticed before the second path fails.

FRER is conceptually similar to PRP and HSR (IEC 62439-3), the redundancy protocols that duplicate frames over two independent LANs or around a ring. FRER integrates with TSN schedules and operates per stream rather than per network.

### Configuration and Resource Management

TSN streams require coordinated configuration of every device on the path. IEEE 802.1Qcc defines three configuration models:

| Model | Description |
| --- | --- |
| Fully distributed | Talkers and Listeners signal requirements using SRP and bridges decide locally |
| Centralized network, distributed user | A CNC configures bridges, and end stations signal using SRP |
| Fully centralized | A CUC and a CNC configure everything. This is the usual choice for industrial automation |

**Fully centralized workflow**

1. The CUC discovers end stations and their capabilities, for example using LLDP or an information model such as OPC UA.
2. The engineering tool defines streams: Talker, Listeners, period, frame sizes and maximum latency.
3. The CUC submits a join request to the CNC through the User/Network Interface (UNI).
4. The CNC learns the topology and computes paths, schedules (GCL), and shaper and filter parameters.
5. The CNC configures bridges using NETCONF or RESTCONF with YANG models.
6. The CNC returns results (VLAN ID, PCP, transmit offsets, status) to the CUC.
7. The CUC configures the end stations, which start transmitting at their assigned offsets.

**Stream requirements typically include**

- **Data frame specification:** how frames are identified.
- **Traffic specification:** interval, maximum frames per interval, maximum frame size, and time-awareness (earliest and latest transmit offset).
- **User-to-network requirements:** maximum latency and the number of seamless (FRER) trees.

**YANG modules commonly encountered (names are version-dependent)**

| Module | Purpose |
| --- | --- |
| `ieee802-dot1q-sched` | Gate control lists and cycle parameters |
| `ieee802-dot1q-preemption` | Frame preemption |
| `ieee802-dot1q-psfp` | Stream filters, gates and meters |
| `ieee802-dot1cb-frer` | FRER |
| `ieee802-dot1as-gptp` | gPTP |

**Scheduling is a computational problem.** The CNC must choose paths and transmit offsets so that frames never overlap on a link and deadlines are met. This problem is generally NP-hard, so CNCs use heuristics, ILP or SMT solvers.

The common constraints are:

- **Link exclusivity**, for two frames $i$ and $j$ on the same link, with start times $t$ and durations $d$, modulo the hyperperiod:

$$t_i + d_i \le t_j \quad \text{or} \quad t_j + d_j \le t_i$$

- **Path ordering** across consecutive links:

$$t_{k+1} \ge t_{k} + t_{ser} + t_{prop} + t_{proc,max}$$

- **Deadline:** $t_{last} + t_{ser} - t_{first} \le L_{max}$.
- **Hyperperiod:** the least common multiple of all stream periods, which determines schedule size.

### IEC/IEEE 60802 Industrial Profile

IEC/IEEE 60802 selects and constrains TSN options for industrial automation. Its aim is multi-vendor interoperability. Its scope typically includes:

- **Time synchronization:** gPTP (802.1AS-2020) with multiple domains for global time and working clock.
- **Scheduled traffic:** 802.1Qbv with optional 802.1Qbu.
- **Stream protection:** 802.1Qci.
- **Redundancy:** 802.1CB.
- **Configuration:** a fully centralized model using 802.1Qcc and YANG/NETCONF.
- **Defined traffic types and conformance classes** for devices.

[Unverified] The publication state and exact feature set of the profile depend on the document version, so verify against the current release.

### Integration with Industrial Protocols

TSN is a transport layer. It does not replace the application-level industrial protocol.

| Protocol / Technology | Relationship to TSN |
| --- | --- |
| OPC UA PubSub (UADP over Ethernet) and OPC UA FX | Uses TSN as a deterministic transport for controller-to-controller and controller-to-device communication |
| PROFINET | PROFINET RT/IRT historically used proprietary scheduling hardware. PROFINET over TSN adapts the protocol to TSN mechanisms |
| CC-Link IE TSN | A protocol that combines CC-Link IE with TSN-based time-slot scheduling |
| EtherNet/IP (CIP) | ODVA has defined CIP extensions to use TSN. [Unverified] Details vary by specification release |
| EtherCAT | Not TSN-based. It can coexist through gateways or separate segments |
| Modbus TCP and IT traffic | Carried as best-effort or lower classes alongside real-time traffic |

PROFINET IRT is an example of a *proprietary time-slotted* real-time Ethernet. TSN's Qbv gives the same concept in a standardized form that standard switch ASICs implement.

### PLC and Controller Implementation

**Hardware requirements for a TSN-capable PLC or I/O device**

- An Ethernet MAC/PHY with **hardware timestamping** (IEEE 1588/802.1AS).
- A **launch-time or scheduled transmit** capability, such as time-based transmission, or full Qbv support.
- Multiple hardware TX queues.
- Optional frame preemption support.
- A real-time OS or real-time Linux with deterministic scheduling for the cyclic task.

Examples of platforms with TSN hardware include Intel I225/I226 NICs, NXP LS1028A, Microchip LAN966x and TI Sitara AM64x. [Unverified] Feature availability varies by silicon revision and driver.

**Task timing in the controller.** The time from input sampling to output application is:

$$T_{io} = t_{in} + L_{in} + t_{exec} + L_{out} + t_{apply}$$

where $t_{in}$ is the input sample time, $L_{in}$ and $L_{out}$ are the network latencies, $t_{exec}$ is the PLC program execution time, and $t_{apply}$ is the output apply time. TSN makes $L_{in}$ and $L_{out}$ small and predictable, and it allows the PLC task and the network schedule to be aligned to the same synchronized time.

**Example: Linux gPTP setup (linuxptp)**

```ini
# gPTP.cfg (abbreviated)
[global]
transportSpecific       0x1
network_transport       L2
ptp_dst_mac             01:80:C2:00:00:0E
delay_mechanism         P2P
time_stamping           hardware
```

```bash
# Run synchronization on the TSN interface
ptp4l -i eth0 -f gPTP.cfg -m
# Align the system clock with the NIC's PTP hardware clock
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Example: Time-aware scheduling with Linux `taprio`**

This configures the 250 µs cycle from the worked example below. Priority 7 maps to traffic class 0 (scheduled), and all other priorities map to traffic class 1.

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
  num_tc 2 \
  map 1 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 \
  queues 1@0 1@1 \
  base-time 1700000000000000000 \
  sched-entry S 01 70000 \
  sched-entry S 02 56000 \
  sched-entry S 00 124000 \
  flags 0x2 \
  clockid CLOCK_TAI
```

- `sched-entry S <mask> <ns>`: gate mask (bit 0 is traffic class 0) and interval in nanoseconds.
- `flags 0x2` requests full hardware offload. This requires driver and NIC support.
- The `base-time` is chosen as a multiple of the 250,000 ns cycle in this example. The PTP hardware clock and `CLOCK_TAI` must share the same time scale.

**Example: Credit-based shaper**

```bash
tc qdisc replace dev eth0 parent 100:1 cbs \
  idleslope 98688 sendslope -901312 \
  hicredit 153 locredit -1389 offload 1
```

Here $98688 - 1000000 = -901312$ kbit/s, which is the sendSlope relation for a 1 Gbit/s port. The CBS qdisc is attached under a multiqueue parent qdisc.

**Example: Precise application transmit time (`SO_TXTIME`)**

```c
struct sock_txtime cfg = { .clockid = CLOCK_TAI, .flags = SOF_TXTIME_REPORT_ERRORS };
setsockopt(fd, SOL_SOCKET, SO_TXTIME, &cfg, sizeof(cfg));
/* For each packet, pass a uint64_t launch time (ns, CLOCK_TAI) in a
   SCM_TXTIME control message. The ETF qdisc or hardware releases the frame
   at that time. */
```

**Example: Frame preemption control (ethtool, newer kernels)**

```bash
ethtool --set-mm eth0 pmac-enabled on tx-enabled on verify-enabled on
ethtool --show-mm eth0
```

The command syntax and availability depend on kernel and driver version. Behavior may vary by hardware and software version.

### Worked Design Example: 250 µs Isochronous Cycle

**Scenario:** one PLC controls 8 drives through one 100 Mbit/s TSN switch. Each drive receives one cyclic frame per cycle with a 64-byte payload. Best-effort IT traffic shares the link.

**Step 1: Frame time.** Overhead is 14 B Ethernet header, 4 B VLAN tag, 4 B FCS, 8 B preamble/SFD and 12 B inter-frame gap, which is 42 B. The on-wire size is $64 + 42 = 106$ B.

$$t_{ser} = \frac{106 \cdot 8}{100 \times 10^{6}} = 8.48\ \mu s$$

**Step 2: Scheduled window.**

$$8 \times 8.48 = 67.84\ \mu s \rightarrow 70\ \mu s \text{ (rounded up with margin)}$$

**Step 3: Guard band without preemption.** For a maximum-size best-effort frame at 100 Mbit/s the guard band is $\frac{1542 \cdot 8}{100 \times 10^{6}} = 123.36\ \mu s$, rounded to 124 µs.

**Step 4: Remaining best-effort window.**

$$250 - 70 - 124 = 56\ \mu s$$

**Output (GCL)**

| Entry | Interval | Gate mask | Purpose |
| --- | --- | --- | --- |
| 1 | 70 µs | `0x80` (Q7 only) | Scheduled cyclic frames |
| 2 | 56 µs | `0x7F` (Q0-Q6) | Best-effort transmission |
| 3 | 124 µs | `0x00` | Guard band, all gates closed |

The best-effort bandwidth share is only $\frac{56}{250} = 22.4\%$. With frame preemption enabled, the guard band can fall to roughly 10-12 µs, which returns most of the cycle to best-effort traffic. [Inference] This is an approximation. The exact guard time depends on implementation, the additional fragment size setting and hardware behavior.

**Step 5: Add synchronization margin.** If the worst-case clock error between the PLC, switch and drives is $\epsilon_{sync}$, each window boundary needs at least $\epsilon_{sync}$ of margin. For multi-hop paths, extend the schedule by the per-hop forwarding delay.

### Commissioning, Verification and Troubleshooting

**Verification checklist**

1. Confirm all devices have the same grandmaster and a small offset from it. Monitor offset and path delay.
2. Check each link's negotiated speed and duplex against the values used in schedule computation.
3. Verify the PCP/VLAN tagging at the talker and the PCP-to-class mapping in each bridge.
4. Confirm the GCL cycle and base time are identical in intent across devices.
5. Verify preemption verification status on each link where enabled.
6. Measure actual end-to-end latency and jitter with hardware timestamps or a TSN analyzer.
7. Check PSFP drop counters for filtered frames.

**Diagnostic commands (examples)**

```bash
pmc -u -b 0 'GET TIME_STATUS_NP'     # gPTP offset and master status
pmc -u -b 0 'GET PORT_DATA_SET'      # port state and peer delay
ethtool -T eth0                      # timestamping capabilities
tc -s qdisc show dev eth0            # shaper and gate statistics
```

**Common faults**

| Symptom | Likely cause | What to check |
| --- | --- | --- |
| Scheduled frames dropped or late | Clock offset larger than window margin | Sync status, margin sizing |
| Jitter even though schedule is configured | Talker transmits outside its assigned offset | Launch-time configuration, OS jitter |
| Frames land in the wrong queue | PCP or VLAN mismatch | Tagging and PCP mapping |
| Preemption not active | Verification failed or link partner unsupported | Verify status on both ends |
| Best-effort throughput very low | Large guard bands without preemption | GCL, enable preemption |
| Stream drops at the first bridge | PSFP gate or meter mismatch | PSFP counters and gate schedule |
| Time sync unstable after topology change | Multiple grandmaster-capable devices or non-TSN device in path | BMCA result, non-time-aware bridges |

### Security Considerations

- Base gPTP has limited authentication, so a rogue grandmaster or timing attack can disturb the whole schedule. Restrict grandmaster-capable ports and monitor BMCA decisions.
- TSN guarantees timing, not confidentiality. Combine with MACsec (IEEE 802.1AE) and port authentication (IEEE 802.1X) where required. Note that encryption adds latency and processing that must be included in the timing budget.
- Use PSFP to contain faulty, misconfigured or malicious talkers.
- Protect the CNC and CUC management interfaces (NETCONF over SSH or TLS, role-based access), because they control the whole schedule.
- Apply IEC 62443 zone and conduit principles to TSN network segments.

### Limitations and Design Trade-offs

- **Complexity:** schedules, time synchronization and configuration add engineering effort compared with fixed-function real-time Ethernet.
- **Scale and dynamics:** large networks with many streams make computing and updating schedules difficult, and changing a stream may require a schedule recomputation.
- **Guard band cost:** scheduled windows reduce available best-effort bandwidth unless preemption is used.
- **Interoperability:** feature sets, YANG support and conformance levels differ across vendors. Profile and conformance testing are important.
- **Endpoint determinism:** TSN bounds network delay, but a non-real-time OS in a controller can still introduce jitter that the network cannot remove.
- **Behavior and performance figures** (accuracy, latency, cycle times) depend on hardware, firmware, topology and configuration, and should be verified by measurement.

**Key Points**

- TSN is a toolbox of IEEE 802.1/802.3 standards that make Ethernet deterministic. It is not one protocol.
- Time synchronization (802.1AS) is the foundation for scheduled traffic.
- The Time-Aware Shaper (802.1Qbv) gives the tightest latency bounds. Frame preemption (802.1Qbu/802.3br) reduces guard band overhead.
- CBS, CQF and ATS offer alternatives that trade determinism, simplicity and synchronization requirements.
- PSFP (802.1Qci) protects the schedule from misbehaving devices. FRER (802.1CB) provides seamless redundancy.
- Industrial deployments typically use the fully centralized model (CUC and CNC) with YANG/NETCONF, as profiled in IEC/IEEE 60802.
- TSN is a transport layer, and PLC application protocols such as OPC UA, PROFINET and CC-Link IE TSN run on top of it.

**Conclusion**

TSN brings deterministic real-time communication to standard Ethernet. It lets PLC systems combine motion control, discrete I/O, safety, diagnostics and IT traffic on one converged network. Successful deployments depend on correct time synchronization, carefully computed schedules with realistic margins, deterministic endpoints and thorough commissioning.

**Related Topics**

- IEEE 802.1AS-2020 multi-domain time synchronization and hot standby
- Gate control list design and scheduling algorithms (ILP, SMT, heuristics)
- Network calculus for worst-case latency analysis
- OPC UA FX and OPC UA PubSub over TSN
- PROFINET over TSN and CC-Link IE TSN specifics
- IEC/IEEE 60802 conformance and testing
- FRER topologies for ring and dual-path networks
- NETCONF/YANG for TSN management and CNC implementation
- Real-time Linux and PREEMPT_RT tuning for TSN endpoints
- MACsec and security hardening for industrial TSN
- Industrial Ethernet redundancy protocols (PRP, HSR, MRP, RSTP)
- TSN test equipment and latency/jitter measurement
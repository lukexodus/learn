## Layer 2 Queuing and Scheduling


### Introduction and Scope

Layer 2 queuing and scheduling determine **which Ethernet frame leaves a switch port next** when more than one frame is waiting. A bridge or switch has no ability to transmit faster than the line rate of an egress port. When several ingress ports send toward one egress port, or a fast port feeds a slower one, frames accumulate in egress queues and a *scheduler* picks the transmission order.

This topic covers:

- **Classification and marking**: assigning frames to traffic classes (IEEE 802.1Q PCP, DSCP, EtherType, ACLs).
- **Queue management**: buffer allocation, drop policy, and delay bounds.
- **Scheduling algorithms**: strict priority, weighted round robin, deficit round robin, weighted fair queuing, and hybrids.
- **Shaping and policing**: token-bucket rate control.
- **Time-Sensitive Networking (TSN) extensions**: Credit-Based Shaper (802.1Qav), Time-Aware Shaper (802.1Qbv), frame preemption (802.1Qbu / 802.3br), Per-Stream Filtering and Policing (802.1Qci), and Asynchronous Traffic Shaping (802.1Qcr).
- **Industrial design, verification, and troubleshooting.**

Command examples use Cisco IOS-style and Linux `tc` syntax. Queue counts, defaults, scheduler types, and command syntax vary by vendor, platform, and software release, so verify against the documentation for the specific device.

### Industrial Context: Why Queuing Governs Determinism

Industrial Ethernet carries traffic with very different timing needs on the same wire. Standard Ethernet switching is "best effort", so without queue control the worst-case latency of a cyclic control frame is set by whatever other traffic happens to be ahead of it.

| Traffic type | Typical requirement | Sensitivity to queuing |
| --- | --- | --- |
| Motion control / synchronized drives | Cycle times of roughly 31.25 µs to 1 ms, jitter in the sub-microsecond to microsecond range | Extreme: a single maximum-size frame ahead of it can exceed the whole cycle at 100 Mbps |
| Cyclic I/O (PROFINET RT, EtherNet/IP implicit I/O) | Cycles of 1 to 100 ms, bounded jitter, watchdog timeouts of several missed cycles | High: sustained delay or loss triggers connection faults |
| Protection and substation messaging (IEC 61850 GOOSE, Sampled Values) | Millisecond-class delivery | High |
| Alarms and events | Tens to hundreds of ms | Moderate |
| SCADA polling, HMI, explicit messaging (Modbus/TCP, OPC UA client/server) | Hundreds of ms to seconds | Low to moderate |
| Video, voice, IT and engineering traffic, firmware transfers | Throughput-oriented | Low, but capable of causing congestion |

Several industrial network properties make queuing design especially important:

- **Fan-in patterns.** Many field devices send to one controller or one uplink, producing microbursts at a single egress port.
- **Speed mismatches.** 1 Gbps uplinks feeding 100 Mbps device ports, or the reverse, create congestion points.
- **Multi-hop line and ring topologies.** Latency and jitter accumulate per hop.
- **Mixed criticality on shared infrastructure.** Converged IT/OT networks put control traffic next to bulk transfers.
- **Availability priority.** A mis-tuned scheduler that starves a queue can stop a process.

### Foundational Concepts

#### Egress Queuing Pipeline

```mermaid
flowchart LR
    A["Ingress frame"] --> B["Classify: PCP, DSCP, EtherType, ACL, port default"]
    B --> C["Map to internal priority and traffic class"]
    C --> D["Optional policer or meter"]
    D --> E["Select egress port and egress queue"]
    E --> F["Queue admission: tail drop or WRED"]
    F --> G["Optional per-queue shaper or gate"]
    G --> H["Transmission selection / scheduler"]
    H --> I["MAC transmit"]
```

Implementations differ in where each stage sits, particularly the order of metering and queue admission, and in whether the classification result is carried through the switch as an internal tag.

#### Delay Components

The end-to-end delay of a frame crossing $n$ store-and-forward hops is:

$$D_{e2e} = \sum_{h=1}^{n}\left(D_{ser,h} + D_{prop,h} + D_{fwd,h} + D_{queue,h}\right)$$

where:

- $D_{ser} = \dfrac{L}{R}$ is the serialization time for a frame of $L$ bits on a link of rate $R$ bits per second.
- $D_{prop}$ is propagation delay, about 5 ns per meter on copper or fiber.
- $D_{fwd}$ is the switch's internal forwarding latency.
- $D_{queue}$ is the time spent waiting behind other frames.

Queuing delay is the only term that depends on other traffic, and it is the term that queuing and scheduling mechanisms control.

A maximum-size VLAN-tagged frame occupies $1522 + 20 = 1542$ bytes on the wire, counting 8 bytes of preamble/SFD and 12 bytes of inter-frame gap:

| Link rate | Time for 1542 wire bytes |
| --- | --- |
| 10 Mbps | 1233.6 µs |
| 100 Mbps | 123.36 µs |
| 1 Gbps | 12.336 µs |
| 10 Gbps | 1.2336 µs |

At 100 Mbps, one maximum-size best-effort frame already in transmission blocks even the highest-priority frame for up to about 123 µs, **per hop**, unless frame preemption is used.

#### Buffer Architectures

| Architecture | Description | Industrial implication |
| --- | --- | --- |
| Output-queued | Frames are written directly into egress queues | Best latency characteristics, but requires memory bandwidth of $N \times R$ |
| Shared-memory | One buffer pool is shared by all ports and queues, with per-queue limits | Common in managed switches; microbursts on one port can consume shared space and affect others |
| Input-queued with virtual output queues (VOQ) | Per-ingress queues are organized by destination to avoid head-of-line blocking | Common in larger crossbar designs |
| Cut-through vs store-and-forward | Cut-through begins forwarding after the header is read, while store-and-forward waits for the whole frame and FCS | Cut-through lowers $D_{fwd}$ but cannot validate the FCS first, and congestion still forces queuing |

#### Queue Depth and Delay

A queue with buffer limit $B$ bits draining at rate $R$ imposes a maximum queuing delay of:

$$D_{queue,max} = \frac{B}{R}$$

For example, a 128 KiB queue on a 1 Gbps port holds up to about $\dfrac{128 \times 1024 \times 8}{10^9} \approx 1.05$ ms of data. Deep queues reduce loss but increase worst-case latency, and real-time classes usually want shallow queues so that stale data is dropped rather than delayed.

**Microburst arithmetic.** If $N$ ingress ports, each running at rate $R$, simultaneously send a burst of $b$ bits to one egress port of rate $R$, the peak backlog is approximately:

$$B_{peak} \approx (N-1)\,b$$

For 10 devices each sending one 1542-byte (wire) frame at the same instant toward one 100 Mbps port, $B_{peak} \approx 9 \times 12336 = 111{,}024$ bits, and the last frame waits about $111{,}024 / 10^8 \approx 1.11$ ms.

### Classification and Marking

#### The 802.1Q VLAN Tag

IEEE 802.1Q inserts a 4-byte tag after the source MAC address:

| Field | Size | Purpose |
| --- | --- | --- |
| TPID | 16 bits | `0x8100` (C-VLAN) or `0x88A8` (S-VLAN, 802.1ad) |
| **PCP** (Priority Code Point) | 3 bits | Frame priority, values 0 to 7 |
| **DEI** (Drop Eligible Indicator) | 1 bit | Marks frames that may be discarded first during congestion (formerly CFI) |
| VID | 12 bits | VLAN identifier. VID 0 means "priority-tagged only", so the frame carries PCP but belongs to no explicit VLAN |

A VLAN tag with VID 0 is the mechanism that lets a device carry priority without joining a VLAN.

#### PCP Semantics

| PCP | Acronym | Traffic type (IEEE 802.1Q) |
| --- | --- | --- |
| 1 | BK | Background |
| 0 | BE | Best effort (default) |
| 2 | EE | Excellent effort |
| 3 | CA | Critical applications |
| 4 | VI | Video |
| 5 | VO | Voice |
| 6 | IC | Internetwork control |
| 7 | NC | Network control |

PCP 1 (Background) is numerically higher than PCP 0 (Best effort) but is treated as **lower** priority by the default mapping, which is a common source of confusion.

#### PCP to Traffic Class Mapping

A bridge port has a *traffic class table* that maps priority to one of up to eight queues (traffic classes, TC). The standard's recommended mappings by number of available queues include:

| Queues | Recommended mapping (PCP → TC) |
| --- | --- |
| 8 | 1→TC0, 0→TC1, 2→TC2, 3→TC3, 4→TC4, 5→TC5, 6→TC6, 7→TC7 |
| 4 | {1,2}→TC0, {0,3}→TC1, {4,5}→TC2, {6,7}→TC3 |
| 2 | {0,1,2,3}→TC0, {4,5,6,7}→TC1 |

The standard's recommended tables are a baseline only. Vendor defaults differ, and an inconsistent PCP-to-queue map between adjacent switches causes frames to be treated differently on each hop. Document and standardize the map across the whole network.

#### Classification Methods and Trust Boundaries

| Method | Layer | Typical use |
| --- | --- | --- |
| Trust CoS/PCP | L2 | Honor the PCP of tagged frames arriving from a trusted device or switch |
| Trust DSCP | L3 | Honor IP DSCP, useful for IP-based protocols such as Modbus/TCP and EtherNet/IP |
| Port default priority | L2 | Assign a fixed priority to all untagged frames from an access port |
| VLAN-based | L2 | Assign priority per VLAN (for example a "control" VLAN) |
| MAC / EtherType ACL | L2 | Classify non-IP industrial protocols such as PROFINET (`0x8892`) or GOOSE (`0x88B8`), which carry no DSCP |
| IP/TCP/UDP ACL | L3/L4 | Classify by protocol port (for example TCP 502 for Modbus/TCP) |
| Policy override | L2/L3 | Re-mark or reset priority to 0 on untrusted ports |

A **trust boundary** is the point in the network where markings stop being believed and are instead assigned by the network. An engineering laptop or an unmanaged device that can set arbitrary PCP or DSCP values could otherwise claim the highest class and starve control traffic. Industrial endpoints are often fully capable of marking correctly (for example a PLC configured through its QoS settings), but the switch should still restrict which ports may carry high-priority markings.

PCP exists only in the VLAN tag. Frames leaving an **untagged (access) egress port** lose their PCP, and a router boundary removes it entirely, so the priority must be mapped to DSCP at the routed hop if end-to-end treatment is required.

#### Industrial Protocol Marking

| Protocol | L2/L3 identification | Marking behavior |
| --- | --- | --- |
| PROFINET RT | EtherType `0x8892` | Cyclic RT data commonly uses PCP 6 [verify in the PROFINET specification or engineering tool] |
| EtherNet/IP (CIP) | UDP 2222 (implicit), TCP/UDP 44818 (explicit) | The CIP QoS Object sets DSCP per traffic type and can enable 802.1Q tagging. ODVA default DSCP values are commonly cited as Urgent 55, Scheduled 47, High 43, Low 31, Explicit 27 [verify against the current ODVA specification] |
| IEC 61850 GOOSE / Sampled Values | EtherType `0x88B8` / `0x88BA` | IEC 61850-8-1 recommends VLAN tagging, with default priority 4 |
| Modbus/TCP | TCP 502 | No native L2 marking, so classify by ACL or by port |
| OPC UA PubSub (UADP over Ethernet) | EtherType `0xB62C` | Priority configured per publisher/dataset, designed for TSN |
| IEEE 802.1AS (gPTP) | EtherType `0x88F7`, link-local multicast | Peer-to-peer messages are consumed at each hop and are not forwarded by bridges. Timestamping accuracy depends on hardware support, and queuing delay of these frames on a port still matters |
| MRP (ring redundancy) | EtherType `0x88E3` | Control frames should map to a high-priority class so that ring recovery is not delayed |
| EtherCAT, POWERLINK | `0x88A4`, `0x88AB` | Normally run on dedicated segments rather than shared, queued networks |

### Queue Management

#### Tail Drop, DEI, and Weighted Random Early Detection

- **Tail drop:** Frames are discarded when the queue is full. This is simple and deterministic.
- **Threshold-based drop:** Each queue has multiple thresholds, and frames with higher drop eligibility (DEI = 1, or lower-priority markings) are discarded earlier. This protects critical frames sharing a queue with less important ones.
- **WRED (Weighted Random Early Detection):** Frames are probabilistically dropped as the average queue depth rises, signaling TCP senders to slow down. WRED is well suited to TCP-heavy IT traffic and generally **not** appropriate for cyclic UDP or raw-Ethernet control frames, which do not react to loss and for which a random drop is a lost control update.

#### Practical Guidance

- Give real-time classes **small, dedicated** buffers so that the queue cannot hold stale data for long and a bulk class cannot consume their space.
- Allocate larger buffers to bulk classes to absorb bursts.
- Monitor per-queue drops and queue occupancy, not only per-port counters.

### Scheduling Algorithms

The scheduler (called a *transmission selection algorithm* in IEEE 802.1Q) chooses which non-empty queue transmits next.

#### Strict Priority (SP)

The highest-numbered non-empty queue always transmits first. Lower queues transmit only when every higher queue is empty.

- **Advantages:** Lowest latency and jitter for the top class, simple, and defined by IEEE 802.1Q as the default transmission selection algorithm.
- **Risks:** If the offered load of higher queues reaches the link rate, lower queues receive no bandwidth (**starvation**). A misbehaving or compromised high-priority sender can then deny service to everything below it.
- **Mitigation:** Police or shape each strict-priority class to a defined maximum rate.

#### Round Robin (RR) and Weighted Round Robin (WRR)

RR visits queues in turn and sends one frame from each non-empty queue. WRR sends $w_i$ frames from queue $i$ per round. The intended bandwidth share for queue $i$ is:

$$S_i = \frac{w_i}{\sum_j w_j} \times R$$

**Weakness:** WRR counts frames, not bytes. With equal weights, a queue sending 1500-byte frames and a queue sending 64-byte frames receive very unequal byte shares, roughly $\dfrac{1500}{1500+64} \approx 95.9\%$ versus $4.1\%$.

#### Deficit Round Robin (DRR) / Deficit Weighted Round Robin (DWRR)

DRR corrects frame-size unfairness using a byte-based *deficit counter* per queue:

```plaintext
for each queue i (visited in round-robin order):
    if queue i is empty:
        deficit[i] = 0
        continue
    deficit[i] += quantum[i]            # quantum[i] = weight[i] * base_quantum
    while queue i not empty and head_frame_size <= deficit[i]:
        transmit head frame
        deficit[i] -= frame_size
    if queue i is empty:
        deficit[i] = 0
```

The base quantum should be at least the maximum frame size so that every queue can send at least one frame per visit.

**Example**

Queues A (weight 3) and B (weight 1), base quantum 500 bytes, so quantum A = 1500 and B = 500. Both are continuously backlogged with 1000-byte frames:

| Round | Queue | Deficit before | After adding quantum | Frames sent | Deficit after |
| --- | --- | --- | --- | --- | --- |
| 1 | A | 0 | 1500 | 1 | 500 |
| 1 | B | 0 | 500 | 0 | 500 |
| 2 | A | 500 | 2000 | 2 | 0 |
| 2 | B | 500 | 1000 | 1 | 0 |

Over two rounds A sent 3 frames and B sent 1, which is exactly the configured 3:1 byte ratio, independent of frame size.

#### Weighted Fair Queuing (WFQ) and Shaped/Shared Round Robin

WFQ approximates bit-by-bit generalized processor sharing by computing per-frame virtual finish times. It gives tighter fairness and delay bounds than DRR but costs more computation, so it is less common in low-cost industrial switch silicon. Some industrial switches implement vendor variants, such as Cisco's *Shaped Round Robin* (SRR), in which queues are either **shared** (weighted, with unused bandwidth redistributed) or **shaped** (limited to a maximum share even if the link is idle).

#### Hybrid Schedulers

The most common industrial configuration combines both approaches: one or two strict-priority (expedite) queues for the most latency-critical classes, with the remaining queues weighted by DWRR or SRR.

| Scheduler | Latency control | Bandwidth guarantee | Starvation risk | Complexity |
| --- | --- | --- | --- | --- |
| Strict priority | Best for top class | None for lower classes | High | Low |
| WRR | Moderate | Frame-based, size-dependent | None | Low |
| DRR / DWRR | Moderate | Byte-accurate | None | Low-moderate |
| WFQ | Good | Tight | None | Higher |
| SP + DWRR hybrid | Best for top class, weighted for rest | Yes for weighted classes | Only for the SP class unless policed | Low-moderate |
| TSN (CBS, TAS) | Bounded and deterministic | Reserved or time-windowed | None by design | Higher, needs configuration and time sync |

#### Transmission Selection Algorithm Identifiers

IEEE 802.1Q identifies transmission selection algorithms by number: strict priority (0), credit-based shaper (1), enhanced transmission selection (2, from 802.1Qaz data-center bridging), and vendor-specific (255).

### Shaping and Policing

**Token bucket.** A token bucket with committed rate $\rho$ (bits per second) and burst size $\sigma$ (bits) limits traffic so that the amount sent in any interval of length $t$ satisfies:

$$b(t) \le \sigma + \rho\, t$$

| Mechanism | Action on excess traffic | Typical placement | Effect on latency |
| --- | --- | --- | --- |
| **Policing** | Drop or re-mark | Ingress | None added (excess is discarded) |
| **Shaping** | Delay (buffer) until tokens are available | Egress | Adds delay, smooths bursts |

Policing is the main protection against the strict-priority starvation risk. For example, a PROFINET cyclic class can be policed to a rate computed from the engineering data (devices × frame size × update rate), so that a faulty device cannot flood the highest queue.

#### Flow Control Interaction

- **IEEE 802.3x PAUSE** stops all traffic on a link, including high-priority frames, which creates head-of-line blocking and unpredictable latency. It is usually disabled on industrial control ports.
- **IEEE 802.1Qbb Priority Flow Control (PFC)** pauses individual priorities and is mainly a data-center mechanism, with limited industrial deployment.
- **Energy-Efficient Ethernet (EEE)** can add wake-up latency and is normally disabled on real-time links.

### Worst-Case Latency Analysis

For a non-preemptive strict-priority scheduler, a simplified conservative upper bound on the per-hop queuing-plus-transmission delay of class $i$ is:

$$D_i \le \frac{b_{H} + b_i + L_{lp,max}}{R - \rho_{H}}$$

where:

- $b_i$ is the burst size of class $i$ (bits).
- $b_H$ and $\rho_H$ are the aggregate burst and rate of all higher-priority classes.
- $L_{lp,max}$ is the largest lower-priority frame, which may already be in transmission and cannot be interrupted without preemption.
- $R$ is the link rate.

[Inference] This is a simplified form of the network-calculus result for priority scheduling. It assumes leaky-bucket-constrained sources and ignores burst growth across hops. A rigorous multi-hop proof requires full network calculus or formal timing analysis.

**Example**

A cyclic class at the top priority on a 100 Mbps link, with a burst of 4 frames of 120 wire bytes each ($b_i = 3840$ bits), no higher classes, and one 1542-byte lower-priority frame possibly in progress ($L_{lp,max} = 12336$ bits):

$$D \le \frac{3840 + 12336}{10^8} = 161.76\ \mu s \text{ per hop}$$

Over 4 hops with the same bound each, the path bound is about $647\ \mu s$. The blocking by the single lower-priority frame is $12336/3840 \approx 3.2\times$ larger than the real-time burst itself, which shows why preemption or time-aware gating matters on 100 Mbps links.

**Jitter** is the spread between best-case and worst-case delay. Without TSN, the worst-case jitter per hop is approximately the time of one maximum-size lower-priority frame, $L_{max}/R$, accumulated across hops.

### Time-Sensitive Networking Extensions

TSN is a set of IEEE 802.1 and 802.3 standards that add deterministic delivery to Ethernet bridging. Several have been merged into the base IEEE 802.1Q standard.

| Standard | Mechanism | Purpose |
| --- | --- | --- |
| 802.1AS | gPTP time synchronization | Common time base for scheduled mechanisms |
| 802.1Qav | Credit-Based Shaper (CBS) | Bandwidth reservation and bounded latency for streams |
| 802.1Qbv | Time-Aware Shaper (TAS) | Gate-controlled, time-scheduled transmission windows |
| 802.1Qbu / 802.3br | Frame preemption | Interrupt a low-priority frame for an express frame |
| 802.1Qci | Per-Stream Filtering and Policing (PSFP) | Stream-level policing, protection against misbehaving talkers |
| 802.1Qcr | Asynchronous Traffic Shaping (ATS) | Per-stream shaping without network-wide time sync |
| 802.1Qcc | Stream reservation and centralized configuration | CUC/CNC model for configuring schedules |

IEC/IEEE 60802 defines a TSN profile for industrial automation. [Unverified] Its publication status and the vendor products that fully implement it should be checked against current standards listings.

#### Credit-Based Shaper (IEEE 802.1Qav)

CBS spreads a reserved stream's frames over time using a credit counter per queue:

- Credit **increases** at `idleSlope` while frames are waiting and the port is not transmitting that queue.
- Credit **decreases** at `sendSlope` while the queue is transmitting.
- A frame may start only when credit is greater than or equal to zero.
- When the queue is empty and credit is positive, credit resets to zero.

$$\text{sendSlope} = \text{idleSlope} - \text{portTransmitRate}$$



$$\text{hiCredit} = \text{maxInterferenceSize} \times \frac{\text{idleSlope}}{\text{portTransmitRate}}$$



$$\text{loCredit} = \text{maxFrameSize} \times \frac{\text{sendSlope}}{\text{portTransmitRate}}$$

The reserved bandwidth fraction is $\text{idleSlope}/\text{portTransmitRate}$. The AVB Stream Reservation classes are Class A (default PCP 3, targeting 2 ms across 7 hops) and Class B (default PCP 2, targeting 50 ms across 7 hops).

CBS gives bounded latency with no time synchronization requirement, but its guarantees are coarser than TAS and it is sensitive to interference from other traffic.

#### Time-Aware Shaper (IEEE 802.1Qbv)

TAS attaches a **gate** to each traffic class queue. A repeating **Gate Control List (GCL)** defines, for each time interval in a cycle, which gates are open. A queue may transmit only while its gate is open, so high-priority windows can be made exclusive and free of interference.

IEEE 802.1AS (gPTP) is the PTP profile that distributes a common time reference hop by hop with hardware timestamping. TAS depends on it, because all bridges and talkers must agree on cycle boundaries.

Key parameters:

- **Base time:** the absolute start time of the schedule.
- **Cycle time** $T_{cycle}$: the repeat period of the GCL, commonly chosen as a divisor of the application cycle (for example 250 µs, 500 µs, 1 ms).
- **Gate entries:** (gate-state mask, interval) pairs whose intervals sum to $T_{cycle}$.
- **Guard band:** a protected interval before a critical window in which lower-priority gates are closed, so a frame that started late cannot overrun into the window. Without preemption, the guard band must be at least $L_{max}/R$:

$$T_{guard} \ge \frac{L_{max}}{R}$$

For 1542 wire bytes at 1 Gbps, $T_{guard} \ge 12.336\ \mu s$. Some implementations check frame length against remaining window time (an implicit guard band) instead of reserving an explicit interval. This is implementation dependent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>TAS Gate Schedule over One 500 µs Cycle (svg_diagram)</title>
<rect x="0" y="0" width="780" height="290" fill="#ffffff" stroke="#999999" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">TAS Gate Schedule over One 500 µs Cycle (svg_diagram)</text>

<text x="10" y="90" font-size="12" fill="`#111111`">Gate TC7 (critical)</text>

<text x="10" y="160" font-size="12" fill="`#111111`">Gates TC0 to TC6</text>

<rect x="130" y="60" width="120" height="50" fill="#2e8b3d" stroke="#111111" />
<text x="190" y="90" text-anchor="middle" font-size="12" fill="#ffffff">OPEN</text>
<rect x="250" y="60" width="464.4" height="50" fill="#d9d9d9" stroke="#111111" />
<text x="482" y="90" text-anchor="middle" font-size="12" fill="#111111">closed</text>
<rect x="714.4" y="60" width="15.6" height="50" fill="#d9d9d9" stroke="#111111" />
<rect x="130" y="130" width="120" height="50" fill="#d9d9d9" stroke="#111111" />
<text x="190" y="160" text-anchor="middle" font-size="12" fill="#111111">closed</text>
<rect x="250" y="130" width="464.4" height="50" fill="#2b5cab" stroke="#111111" />
<text x="482" y="160" text-anchor="middle" font-size="12" fill="#ffffff">OPEN (alarms, explicit, best effort)</text>
<rect x="714.4" y="130" width="15.6" height="50" fill="#b03030" stroke="#111111" />
<line x1="130" y1="200" x2="730" y2="200" stroke="#111111" stroke-width="1.5" />
<line x1="130" y1="195" x2="130" y2="205" stroke="#111111" />
<line x1="250" y1="195" x2="250" y2="205" stroke="#111111" />
<line x1="714.4" y1="195" x2="714.4" y2="205" stroke="#111111" />
<line x1="730" y1="195" x2="730" y2="205" stroke="#111111" />
<text x="130" y="222" text-anchor="middle" font-size="12" fill="#111111">0</text>
<text x="250" y="222" text-anchor="middle" font-size="12" fill="#111111">100 µs</text>
<text x="714" y="222" text-anchor="end" font-size="12" fill="#111111">487 µs</text>
<text x="732" y="222" text-anchor="start" font-size="12" fill="#111111">500 µs</text>

<text x="10" y="252" font-size="12" fill="`#111111`">Guard band (red, all gates closed): about 13 µs, which is at least the 12.34 µs frame time of 1542 B at 1 Gbps.</text>

<text x="10" y="272" font-size="12" fill="`#111111`">GCL entries: mask 0x02 for 100 µs, mask 0x01 for 387 µs, mask 0x00 for 13 µs (TC1 = critical, TC0 = other).</text>

</svg>

The transmission decision on a TAS-enabled port combines gating, shaping, and priority:

```mermaid
flowchart TD
    A["For each queue with a waiting frame"] --> B{"Gate open?"}
    B -- No --> X["Queue not eligible"]
    B -- Yes --> C{"Credit >= 0 if CBS enabled?"}
    C -- No --> X
    C -- Yes --> D{"Frame completes before gate closes, or preemption available?"}
    D -- No --> X
    D -- Yes --> E["Queue is a candidate"]
    E --> F["Select highest-priority candidate"]
    F --> G["Transmit frame"]
```

Practical TAS notes:

- Schedules must be **coordinated across hops**. A frame's end-to-end latency depends on how windows on consecutive switches line up, and computing a feasible network-wide schedule is a hard scheduling problem. Tools implementing the 802.1Qcc centralized model (a Centralized User Configuration entity and a Centralized Network Configuration entity) are normally used.
- Talkers should transmit just before their window opens, so the frame does not wait a full cycle.
- A time synchronization error larger than the guard band can cause frames to overlap windows. Monitor gPTP offset.

#### Frame Preemption (IEEE 802.1Qbu / 802.3br)

Frame preemption splits the MAC into an **express** MAC (eMAC) and a **preemptable** MAC (pMAC). An express frame can interrupt a preemptable frame mid-transmission. The interrupted frame is sent as **fragments** and reassembled by the receiver.

- The capability is negotiated between link partners (via LLDP additional Ethernet capabilities TLVs) and must be enabled on both ends.
- Fragment rules enforce minimum fragment sizes. In practice, frames shorter than about 124 bytes cannot be preempted.
- Blocking of an express frame drops from a full maximum-size frame time (about 12.3 µs at 1 Gbps, about 123 µs at 100 Mbps) to roughly one minimum fragment plus overhead, on the order of 1 µs and 10 µs respectively [approximate].
- Preemption can be combined with TAS to shrink the guard band, since a late-starting lower-priority frame can be interrupted.

#### Per-Stream Filtering and Policing (IEEE 802.1Qci)

PSFP applies per-stream *stream filters*, *stream gates*, and *flow meters* at ingress. It protects reserved classes from babbling or misconfigured talkers that would otherwise violate the assumptions behind a latency bound.

#### Asynchronous Traffic Shaping (IEEE 802.1Qcr)

ATS shapes traffic per stream using urgency-based scheduling and a per-stream token-bucket-style regulator, giving bounded latency without network-wide time synchronization. This is useful for networks where only part of the traffic is cyclic and fully scheduled.

#### Relationship to Classic Industrial Real-Time Schemes

PROFINET IRT uses a fixed time-sliced cycle (a reserved real-time phase followed by an open phase) implemented in dedicated hardware. TAS provides a comparable windowing capability using the generic 802.1Q framework, which is why PROFINET over TSN and similar efforts aim to combine existing application layers with standard TSN bridges. Interoperability depends on profile support and should be checked per device.

### Configuration Examples

#### Cisco-Style Priority and Shared Round Robin

This is a legacy, platform-dependent example (common on Cisco Catalyst/Industrial Ethernet access switches). Newer platforms use Modular QoS CLI (class maps and policy maps) instead.



```
! Enable QoS globally (on some platforms ports become untrusted and
! priority is reset to 0 until trust is configured)
mls qos

! Map CoS values to egress queues
mls qos srr-queue output cos-map queue 1 threshold 3 6 7
mls qos srr-queue output cos-map queue 2 threshold 3 4 5
mls qos srr-queue output cos-map queue 3 threshold 3 2 3
mls qos srr-queue output cos-map queue 4 threshold 3 0 1

! Trusted uplink between switches
interface GigabitEthernet1/0/48
 description UPLINK
 mls qos trust cos
 priority-queue out
 srr-queue bandwidth share 1 40 40 20

! Port toward a PLC: trust CoS, same egress scheduling
interface GigabitEthernet1/0/5
 description PLC-CELL1
 mls qos trust cos
 priority-queue out
 srr-queue bandwidth share 1 40 40 20
```

With `priority-queue out`, queue 1 becomes the expedite (strict-priority) queue and the first share weight is ignored. The remaining weights apply to queues 2 to 4. Always police or limit the expedite queue's input so that it cannot starve the others.

#### Linux End-Station or Software Bridge: TAS and CBS

On Linux, the `taprio` qdisc implements 802.1Qbv and the `cbs` qdisc implements 802.1Qav. Hardware offload depends on the NIC and driver.



```
# Time-aware shaper: TC1 (priorities 6 and 7) in a 100 us exclusive window,
# TC0 for everything else, 13 us guard band. Cycle = 500 us.
# base-time is an absolute CLOCK_TAI time (ns) aligned to the network schedule.
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 2 \
    map 0 0 0 0 0 0 1 1 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 \
    base-time 1000000000000 \
    sched-entry S 02 100000 \
    sched-entry S 01 387000 \
    sched-entry S 00 13000 \
    flags 0x2 \
    clockid CLOCK_TAI

# Credit-based shaper reserving 20 percent of a 1 Gbps link on queue 1.
# Values in kbit/s and bytes, derived from the CBS formulas for a 1542-byte frame.
tc qdisc replace dev eth0 parent 100:2 cbs \
    idleslope 200000 sendslope -800000 \
    hicredit 308 locredit -1234 offload 1
```

`flags 0x2` requests full hardware offload. Use `flags 0x1` for the software "txtime-assist" mode, and omit the flag for pure software scheduling, which has much weaker timing accuracy. Requirements and supported flags vary with kernel and driver version.

### Reference Design: Example Traffic Class Model

[Inference] The following is an illustrative design pattern, not a standard. Adjust it to site policy, protocol requirements, and the number of queues the hardware supports.

| PCP | Class | Example traffic | Queue (8-queue) | Scheduling | Control |
| --- | --- | --- | --- | --- | --- |
| 7 | Network control and synchronization | Ring-protocol control (MRP, RSTP), time sync | TC7 | Strict priority | Low volume, policed |
| 6 | Cyclic real-time | PROFINET RT, EtherNet/IP scheduled I/O, motion | TC6 | Strict priority or TAS window | Policed to an aggregate cap computed from the I/O list |
| 5 | Safety / interlocking | Safety-related cyclic data (as designed) | TC5 | DWRR (high weight) or SP | Policed |
| 4 | Protection / high-priority events | IEC 61850 GOOSE and SV, alarms | TC4 | DWRR | Policed |
| 3 | Control supervision | SCADA polling, OPC UA client/server, explicit messaging | TC3 | DWRR | Weighted share |
| 2 | Multimedia | IP cameras, voice | TC2 | DWRR | Shaped to protect other classes |
| 0 | Best effort | General IT, engineering | TC1 | DWRR | Default |
| 1 | Background | Backups, firmware transfers | TC0 | DWRR (lowest weight) | Shaped to a maximum |

For hardware with only four queues, a common reduction is: {PCP 6,7} → strict priority, {PCP 4,5} → high-weight DWRR, {PCP 2,3} → medium DWRR, {PCP 0,1} → low-weight DWRR.

### Automation: Latency and CBS Parameter Calculator

```python
ETH_OVERHEAD_BYTES = 20  # 8 preamble/SFD + 12 inter-frame gap


def wire_bits(frame_bytes: int) -> int:
    """Bits occupied on the wire by a frame of frame_bytes (DA..FCS)."""
    return (frame_bytes + ETH_OVERHEAD_BYTES) * 8


def serialization_us(frame_bytes: int, rate_bps: float) -> float:
    return wire_bits(frame_bytes) / rate_bps * 1e6


def sp_delay_bound_us(rate_bps, own_burst_bits, lp_max_frame_bits,
                      hp_burst_bits=0, hp_rate_bps=0):
    """Simplified conservative per-hop bound for non-preemptive strict priority."""
    residual = rate_bps - hp_rate_bps
    if residual <= 0:
        raise ValueError("Higher-priority load saturates the link")
    return (own_burst_bits + hp_burst_bits + lp_max_frame_bits) / residual * 1e6


def cbs_params(port_rate_bps, reserved_fraction, max_frame_bytes,
               max_interference_bytes):
    idle = reserved_fraction * port_rate_bps
    send = idle - port_rate_bps
    hi = wire_bits(max_interference_bytes) * (idle / port_rate_bps)
    lo = wire_bits(max_frame_bytes) * (send / port_rate_bps)
    return idle, send, hi, lo


if __name__ == "__main__":
    print(f"Serialization, 1522 B @ 100 Mbps : {serialization_us(1522, 100e6):.2f} us")
    print(f"Serialization, 1522 B @ 1 Gbps   : {serialization_us(1522, 1e9):.2f} us")

    burst = 4 * wire_bits(100)            # 4 cyclic frames of 100 B
    lp = wire_bits(1522)                  # one max-size lower-priority frame
    per_hop = sp_delay_bound_us(100e6, burst, lp)
    print(f"Per-hop bound (SP, 4 x 100 B burst)        : {per_hop:.2f} us")
    print(f"Path bound over 4 hops (no burst growth)   : {4 * per_hop:.2f} us")

    idle, send, hi, lo = cbs_params(1e9, 0.20, 1522, 1522)
    print(f"CBS idleSlope : {idle / 1e3:.0f} kbit/s")
    print(f"CBS sendSlope : {send / 1e3:.0f} kbit/s")
    print(f"CBS hiCredit  : {hi:.1f} bits ({hi / 8:.1f} B)")
    print(f"CBS loCredit  : {lo:.1f} bits ({lo / 8:.1f} B)")
```

**Output**



```
Serialization, 1522 B @ 100 Mbps : 123.36 us
Serialization, 1522 B @ 1 Gbps   : 12.34 us
Per-hop bound (SP, 4 x 100 B burst)        : 161.76 us
Path bound over 4 hops (no burst growth)   : 647.04 us
CBS idleSlope : 200000 kbit/s
CBS sendSlope : -800000 kbit/s
CBS hiCredit  : 2467.2 bits (308.4 B)
CBS loCredit  : -9868.8 bits (-1233.6 B)
```

### Verification and Monitoring



```
! Cisco-style
show mls qos
show mls qos interface GigabitEthernet1/0/5 statistics
show mls qos queue-set
show policy-map interface GigabitEthernet1/0/5

# Linux
tc -s qdisc show dev eth0
ethtool -S eth0
ethtool --show-mm eth0        # frame preemption state, where supported
```

**Output**



```
Switch# show mls qos interface GigabitEthernet1/0/5 statistics
  output queues enqueued:
   queue:    threshold1   threshold2   threshold3
  -----------------------------------------------
   queue 0:      482113            0            0
   queue 1:      120045            0            0
   queue 2:        9042            0            0
   queue 3:       77301           11           58
  output queues dropped:
   queue 3:            0            0           42
```

This output is illustrative. Counter names and layout vary by platform and release. Rising drops in a lower queue with a flat higher queue are the expected signature of congestion being absorbed by the intended class. Drops in the real-time queue indicate an undersized buffer, an unpoliced burst, or mis-mapped traffic.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Cyclic I/O jitter rises during large engineering transfers | Real-time and bulk traffic share one queue, or markings are not trusted or mapped | Verify classification, trust boundary, and PCP-to-queue map on every hop |
| PCP markings disappear at the receiving device | Egress port is untagged, or a trunk strips the tag | Use tagged or priority-tagged (VID 0) egress where the endpoint needs PCP, and trunk ports that preserve tags |
| All traffic becomes priority 0 after enabling QoS | On some platforms enabling QoS globally makes ports untrusted | Configure trust or classification before or immediately after enabling |
| Lower queues starve | A strict-priority class is overloaded or unpoliced | Police or shape the priority class and verify the rate against the I/O design |
| Drops in a queue at low average utilization | Microbursts or an undersized buffer | Check per-queue drops and occupancy, increase queue limit, or shape the sources |
| Inconsistent latency across the network | PCP-to-queue maps differ between switches | Standardize the map |
| Real-time traffic stalls when pause frames occur | 802.3x PAUSE blocking | Disable pause on control-network ports |
| TAS windows do not align or frames miss windows | gPTP offset too large, wrong base-time, or schedules not coordinated between hops | Check gPTP offset, base-time alignment, and per-hop schedule |
| Preemption shows as inactive | Link partner lacks support, or the capability was not enabled and negotiated on both ends | Check LLDP capability exchange and the driver's preemption state |
| Latency changes after a ring reconfiguration | The path after recovery has a different hop count | Re-evaluate worst-case bounds for every possible ring state |
| Occasional latency spikes on idle links | Energy-Efficient Ethernet wake-up, or cut-through/store-and-forward mode changes | Disable EEE on real-time links and verify forwarding mode |

### Limitations

- Queuing and scheduling manage **how congestion is shared**. They do not remove oversubscription, and a link that is permanently overloaded still drops frames.
- Guaranteed delay bounds require validated assumptions about traffic burst size and rate. Policing is what enforces those assumptions.
- Hardware imposes limits on queue count (often 4 or 8), buffer size, supported schedulers, and GCL length. Verify against the data sheet.
- Markings can be forged by any untrusted sender, so QoS is not a security control. Combine it with port access controls and a defined trust boundary.
- TSN feature support and interoperability differ by vendor and product generation. [Unverified] for any specific model not checked against its documentation.
- Simplified delay formulas are conservative estimates, not proofs, and exclude switch processing and clock-synchronization error.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Build a representative topology (for example three switches in a line, with a controller, several I/O devices, and a traffic generator on separate ports).
2. Define the traffic classes and generate cyclic traffic at the target rate using a raw-Ethernet generator that supports hardware timestamping, plus competing bulk traffic.
3. Measure one-way latency and jitter of the real-time class with and without competing load, using synchronized hardware timestamps (for example `linuxptp` with `ptp4l` and `phc2sys`).
4. Compare against the calculated per-hop bound and confirm that observed maxima stay below it.
5. Overload a strict-priority class deliberately and confirm that policing prevents starvation of lower classes.
6. Reconfigure PCP-to-queue maps inconsistently on one hop and confirm the effect on latency, to learn the failure signature.
7. Enable TAS, then CBS, then preemption, one at a time, and record the change in maximum latency and jitter.
8. Trigger ring reconfiguration and fail over a redundant controller while the traffic is running, and record worst-case behavior.

**Key Points**

- A scheduler decides transmission order only when frames compete. Its effect appears at congestion points such as fan-in ports and speed-mismatch links.
- Classification and trust boundaries come first. Correct markings are useless if the switch honors forged ones or the map differs between hops.
- Strict priority gives the best latency to the top class but must be policed to prevent starvation. DWRR/DRR gives byte-accurate sharing for the remaining classes.
- Without preemption, per-hop blocking by one maximum-size frame ($L_{max}/R$) dominates jitter, about 123 µs at 100 Mbps and 12.3 µs at 1 Gbps.
- TSN tools target different problems. TAS gives time-scheduled windows, CBS gives bandwidth reservation, preemption reduces blocking, and PSFP protects the schedule.
- Always verify per-queue counters and test failover, ring recovery, and overload conditions before production.

**Conclusion**

Layer 2 queuing and scheduling turn a best-effort Ethernet switch into a platform that can carry cyclic control, protection, supervisory, and IT traffic on one network. Reliable results come from a consistent classification and trust policy, queues sized for real-time classes, strict-priority classes bounded by policing, and weighted sharing for the rest. Where deterministic latency in the microsecond range is required, TSN mechanisms (time-aware shaping, preemption, and per-stream policing) add guarantees that priority queuing alone cannot provide, at the cost of time synchronization and schedule engineering.

**Related Topics**

- IEEE 802.1Q VLAN Tagging and Priority Code Point Handling
- IEEE 802.1AS Time Synchronization and Precision Time Protocol Profiles
- Time-Aware Shaper Schedule Design and CNC/CUC Configuration (IEEE 802.1Qcc)
- Frame Preemption (IEEE 802.1Qbu and 802.3br) Deployment
- Per-Stream Filtering and Policing (IEEE 802.1Qci)
- Asynchronous Traffic Shaping (IEEE 802.1Qcr)
- Frame Replication and Elimination for Reliability (IEEE 802.1CB)
- IEC/IEEE 60802 TSN Profile for Industrial Automation
- Storm Control and Broadcast/Multicast Containment
- Ring Redundancy Protocols (MRP, DLR, REP, RSTP) and Their Latency Impact
- Network Calculus for Worst-Case Delay Analysis
## Deterministic Networking


### Overview

**Deterministic Networking** is the set of architectures, protocols, and engineering practices that give identified data flows a *guaranteed* worst-case behavior across a shared network. The guarantees are:

- a bounded end-to-end latency
- bounded delay variation (jitter)
- an extremely low, bounded packet loss ratio
- optionally, bounded misordering and a bounded number of consecutive lost packets

Determinism is about the **worst case, not the average**. A network with a 50 µs average latency and a rare 8 ms outlier is fast but not deterministic. A control loop, a safety function, or a motion axis needs the guarantee that the outlier never exceeds the budget.

In Cyber-Physical Systems (CPS) and Industry 4.0, deterministic networking allows control traffic, vision data, engineering access, and enterprise IT traffic to share one converged Ethernet/IP infrastructure. Previously, each class typically required its own dedicated fieldbus or network.

### Defining Determinism

#### Performance Metrics

| Metric | Definition | Typical use |
| --- | --- | --- |
| Latency bound | Maximum one-way delay from Talker to Listener, $L_{max}$ | Control loop budget |
| Jitter | $J = L_{max} - L_{min}$ | Synchronized motion, audio/video |
| Packet loss ratio | Fraction of packets not delivered, after any protection | Reliability target |
| Consecutive loss tolerance | Maximum number of back-to-back lost packets the application survives | Safe-state entry criteria |
| Misordering depth | Maximum number of packets that can arrive out of order | Stream reassembly |
| Availability | $A = \frac{MTBF}{MTBF + MTTR}$ of the delivery service | Plant uptime targets |
| Recovery time | Time to restore service after a link or node failure | Redundancy design |

IEC 61784-2 defines a comparable set of performance indicators (for example delivery time, time synchronization accuracy, and redundancy recovery time) for real-time Ethernet communication profiles.

#### Determinism Classes

| Class | Guarantee | Example application |
| --- | --- | --- |
| Hard real-time | Deadline never missed by design | Isochronous motion control, safety interlocks |
| Firm real-time | Rare misses tolerated, late data discarded | PLC-to-PLC data exchange |
| Soft real-time | Statistical, best-effort QoS | Monitoring, HMI updates |

**Indicative requirements** (application- and standard-dependent): isochronous motion control commonly uses cycles from tens of microseconds to a few milliseconds with sub-microsecond jitter targets, and controller-to-controller exchange commonly uses single-digit to tens of milliseconds. [Unverified: exact values vary by use case definition and standard edition.]

### Sources of Non-Determinism

Standard switched Ethernet and IP are best-effort. The following mechanisms produce unbounded or unpredictable delay:

- **Queuing delay behind other flows.** Bursts from other talkers fill shared egress queues. Delay depends on traffic the flow does not control.
- **Non-preemptive blocking.** A frame already being transmitted cannot be interrupted. A maximum-size frame of 1542 B on the wire blocks an egress port for about $12.3\ \mu s$ at 1 Gb/s and about $123\ \mu s$ at 100 Mb/s.
- **Buffer overflow.** Congestion causes drops, which are indistinguishable from random loss for the application.
- **Topology reconfiguration.** Spanning-tree reconvergence after a failure can interrupt traffic for a duration that depends on the protocol and vendor. [Unverified: reconvergence times differ widely between implementations and settings.]
- **Multipath reordering.** Equal-cost multipath routing can send packets of one flow over different paths with different delays.
- **Clock drift.** Without a common time base, distributed schedules and timestamps diverge.
- **End-station jitter.** Operating system scheduling, interrupts, cache effects, and driver queues add delay before the frame reaches the wire.
- **Physical-layer errors.** Electromagnetic interference corrupts frames and forces a drop at the receiver's frame check.

### Technology Landscape

| Technology | Layer / scope | Determinism mechanism | Main domain |
| --- | --- | --- | --- |
| IEEE 802.1 TSN | Layer 2, single bridged LAN | Time-aware shaping, preemption, policing, frame replication | Factory floor, automotive, audio/video |
| IETF DetNet | Layer 3 and Layer 2.5 (MPLS), routed domains | Resource reservation, explicit paths, PREOF | Wide-area industrial, utilities, carrier networks |
| PROFINET IRT, SERCOS III, POWERLINK | Layer 2, proprietary profiles | Time-slotted cycles, specialized hardware | Established motion control |
| EtherCAT | Layer 2, on-the-fly processing | Summation-frame processing in each slave | Motion and I/O |
| AFDX (ARINC 664 Part 7) | Layer 2/3, avionics | Virtual links with bandwidth allocation gap and maximum frame size | Aircraft data networks |
| TTEthernet (SAE AS6802) | Layer 2 | Time-triggered, rate-constrained, and best-effort classes | Aerospace, automotive |
| 3GPP 5G with TSN integration | Wireless access | The 5G system acts as a logical TSN bridge | Wireless industrial control |
| IETF RAW | Wireless and hybrid paths | Path selection and replication over wireless links | Reliable and Available Wireless |

**TSN** is the IEEE 802.1 family of standards that adds time synchronization, scheduled transmission, preemption, per-stream policing, and seamless redundancy to Ethernet bridges. **DetNet** reuses the same concepts at the IP and MPLS layers so that determinism can extend across subnets and routers.

### Core Building Blocks

Every deterministic network, regardless of technology, combines the same six functions.

1. **Common time base.** IEEE 802.1AS (generalized Precision Time Protocol, gPTP), a profile of IEEE 1588, synchronizes clocks, typically to well under a microsecond. Schedules and one-way delay measurements depend on this accuracy.
2. **Flow identification.** The network recognizes each protected flow, for example by VLAN and MAC pair, IP 6-tuple, or MPLS label.
3. **Resource reservation and admission control.** Bandwidth and buffer space are reserved per flow before it starts. A flow that cannot be accommodated is rejected, not squeezed in.
4. **Traffic shaping and scheduling.** Queue disciplines and gate schedules isolate protected traffic from interference and bound queuing delay.
5. **Path control.** Protected flows follow engineered, explicit routes, so the delay analysis stays valid and routing protocols cannot reroute them unpredictably.
6. **Service protection.** Frames are replicated over disjoint paths and duplicates are eliminated at the receiver, so a single failure causes no loss.

A seventh function, **policing**, enforces that a flow does not exceed its declared traffic profile. Without it, one misbehaving talker invalidates the guarantees of every other flow.

### IETF DetNet Architecture

DetNet is defined by the IETF Deterministic Networking working group. The architecture is RFC 8655, the problem statement is RFC 8557, and the flow and service information model is RFC 9016. [Unverified: confirm current RFC numbers and status on the IETF datatracker before citing.]

#### Node Roles

| Role | Function |
| --- | --- |
| DetNet end system | Source or destination of a DetNet flow; may be DetNet-aware or DetNet-unaware |
| Edge node | Boundary between a DetNet domain and the outside. Classifies flows and adds or removes the DetNet encapsulation |
| Relay node | Performs service sub-layer functions such as packet replication, elimination, and ordering |
| Transit node | Performs only forwarding sub-layer functions (resource allocation and explicit-route forwarding) |

#### Two Sub-Layers

- **Service sub-layer.** Provides service protection through the Packet Replication Function (PRF), Packet Elimination Function (PEF), and Packet Ordering Function (POF). Together these are called **PREOF**.
- **Forwarding sub-layer.** Provides congestion protection through resource allocation and queuing, and provides **explicit routes** so the flow's path is fixed.

#### Three QoS Techniques

| Technique | Purpose | Mechanism |
| --- | --- | --- |
| Congestion protection | Bound queuing delay and eliminate congestion loss | Per-flow resource allocation, shaping, scheduling |
| Service protection | Mask failures and random loss | PREOF over disjoint paths |
| Explicit routes | Keep path stable and analyzable | Engineered LSPs or routes instead of dynamic routing |

#### Architecture Diagram

```mermaid
flowchart LR
    SRC["Source end system"] --> E1["Edge node A: classify flow, add S-Label"]
    E1 --> R1["Relay node 1: PRF replicates packets"]
    R1 -->|"Path 1 explicit route"| T1["Transit node T1"]
    R1 -->|"Path 2 explicit route"| T2["Transit node T2"]
    T1 --> R2["Relay node 2: PEF eliminates duplicates, POF reorders"]
    T2 --> R2
    R2 --> E2["Edge node B: remove DetNet encapsulation"]
    E2 --> DST["Destination end system"]
    CTRL["Controller plane: path computation, resource reservation"] -.-> E1
    CTRL -.-> R1
    CTRL -.-> R2
    CTRL -.-> T1
    CTRL -.-> T2
```

#### Controller Plane

DetNet assumes a centralized or hybrid controller plane. The controller receives flow requirements, computes explicit paths, performs admission control, and installs configuration in every node. The configuration is typically installed through NETCONF/RESTCONF with YANG data models. [Unverified: the status and numbering of the IETF DetNet YANG models should be checked against current IETF publications.]

### DetNet Data Plane

#### MPLS Data Plane

The MPLS data plane (RFC 8964) uses two label types:

- **S-Label** (service label): identifies the DetNet flow at the service sub-layer and is the context for PREOF.
- **F-Label** (forwarding label): carries the packet along the explicit LSP at the forwarding sub-layer.

A **DetNet control word (d-CW)** carries a sequence number used by PREOF. The d-CW begins with four zero bits, followed by reserved bits and a 16-bit sequence number. [Unverified: confirm the field widths against RFC 8964.]

#### IP Data Plane

In the IP data plane (RFC 8939), DetNet flows are identified by header fields: source and destination address, protocol, source and destination port, and DSCP. IP has no native sequence number field, so PREOF over pure IP flows needs additional sequencing. [Inference: this is the reason PREOF is mainly associated with the MPLS data plane.]

#### Interworking with TSN

IETF has defined data plane specifications for carrying DetNet flows over TSN subnetworks and for carrying TSN streams over DetNet MPLS networks. A DetNet edge node maps a DetNet flow to a TSN stream (VLAN, PCP, stream identification) at the subnetwork boundary. [Unverified: the specific RFC numbers for the TSN-over-MPLS and IP-over-TSN data planes should be verified.]

### Flow Information Model

RFC 9016 describes the information a DetNet flow request carries. The following attribute groups are standard in industrial stream configuration (and in the equivalent IEEE 802.1Qcc user/network interface):

| Attribute group | Typical parameters |
| --- | --- |
| Traffic specification | Interval, maximum packets per interval, maximum payload size |
| Endpoint identification | Source and destination addresses, flow identifiers |
| QoS requirements | Maximum latency, maximum packet loss ratio, maximum consecutive loss tolerance, maximum misordering depth |
| Service-protection request | Number of disjoint paths, whether PREOF is required |
| Path constraints | Required or excluded nodes and links |

**Key Points**

- The traffic specification is a *contract*. The network guarantees QoS only while the flow stays within it, and policing enforces that.
- The QoS requirements drive path selection, queue assignment, and the replication degree.

### Service Protection with PREOF

PREOF protects against loss caused by link failure, node failure, or random corruption, without a failover delay.

- **PRF (replication):** the relay node copies each packet and sends the copies over disjoint paths.
- **PEF (elimination):** the receiving relay node keeps the first copy of each sequence number and drops later duplicates.
- **POF (ordering):** the relay node buffers and releases packets in sequence order, up to a bounded delay, restoring order when paths have different latencies.

Sequence recovery uses either a **match recovery** algorithm (a history of recently seen sequence numbers) or a **vector recovery** algorithm (a sliding window bit vector), as in IEEE 802.1CB frame replication and elimination for reliability (FRER).

#### Residual Loss

If a flow is replicated over $n$ paths and each path independently loses a packet with probability $p_i$, the packet is lost only when every copy is lost:

$$P_{loss} = \prod_{i=1}^{n} p_i$$

**Example**

With two disjoint paths, each with $p = 10^{-6}$, the residual loss is $10^{-12}$. If $p = 10^{-3}$ on both paths, the residual loss is $10^{-6}$.

The independence assumption matters. Paths that share a switch, a power supply, a cable tray, or a software defect have correlated failures, and the real residual loss is higher. [Inference: shared-risk groups typically dominate the achieved reliability in practice.]

#### Cost of PREOF

- Bandwidth: $n$ times the flow's bandwidth is consumed on the network as a whole.
- Latency: the receiver delivers the first copy, so latency equals that of the fastest path. With ordering, it can increase to the slowest path's latency.
- State: relay nodes keep per-flow sequence history, which consumes memory.

### Bounded Latency Analysis

#### Network Calculus Refresher

**Network calculus** is a mathematical framework for computing worst-case delay and buffer bounds. Traffic is described by an **arrival curve** $\alpha(t)$, the maximum data a flow can send in any interval of length $t$. A node is described by a **service curve** $\beta(t)$, the minimum service it guarantees in any busy interval.

A token-bucket constrained flow, with burst $b$ (bits) and sustained rate $r$ (bits/s), has:

$$\alpha(t) = b + r\,t$$

A node with a guaranteed rate $R$ and a worst-case initial latency $T$ has a rate-latency service curve:

$$\beta(t) = R\,(t - T)^{+}$$

where $(x)^+ = \max(x, 0)$. For $r \le R$:

$$D_{max} = T + \frac{b}{R} \qquad B_{max} = b + r\,T$$

$D_{max}$ is the delay bound and $B_{max}$ is the backlog (buffer) bound.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" height="360" role="img">
<rect width="680" height="360" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Arrival and Service Curves for Delay and Backlog Bounds (svg_diagram)</text>
<line x1="80" y1="300" x2="620" y2="300" stroke="#111111" stroke-width="1.5" />
<line x1="80" y1="300" x2="80" y2="50" stroke="#111111" stroke-width="1.5" />
<text x="600" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">time t</text>
<text x="40" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 40 175)">data (bits)</text>
<line x1="80" y1="240" x2="580" y2="140" stroke="#1d4ed8" stroke-width="2.5" />
<line x1="160" y1="300" x2="580" y2="132" stroke="#15803d" stroke-width="2.5" />
<line x1="310" y1="240" x2="310" y2="300" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="240" x2="308" y2="240" stroke="#b91c1c" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="160" y1="298" x2="160" y2="226" stroke="#b91c1c" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="195" y="232" font-family="sans-serif" font-size="12" fill="#b91c1c">D</text>
<text x="150" y="268" text-anchor="end" font-family="sans-serif" font-size="12" fill="#b91c1c">B</text>
<text x="70" y="244" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">b</text>
<text x="80" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">0</text>
<text x="160" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">T</text>
<line x1="160" y1="296" x2="160" y2="304" stroke="#111111" />
<text x="340" y="160" font-family="sans-serif" font-size="12" fill="#1d4ed8">α(t) = b + r·t (arrival curve)</text>
<text x="400" y="222" font-family="sans-serif" font-size="12" fill="#15803d">β(t) = R·(t − T)⁺ (service curve)</text>
<rect x="330" y="50" width="285" height="52" fill="#f3f4f6" stroke="#9ca3af" />
<text x="340" y="70" font-family="sans-serif" font-size="12" fill="#111111">D = T + b/R (horizontal gap: delay bound)</text>
<text x="340" y="90" font-family="sans-serif" font-size="12" fill="#111111">B = b + r·T (vertical gap at t = T: backlog bound)</text>
</svg>

#### Concatenation

For a path of $n$ nodes with rate-latency curves $(R_i, T_i)$, the end-to-end service curve is also rate-latency, with:

$$R_{e2e} = \min_i R_i \qquad T_{e2e} = \sum_{i=1}^{n} T_i$$

The end-to-end delay bound is then:

$$D_{e2e} = \sum_{i=1}^{n} T_i + \frac{b}{\min_i R_i}$$

This is the "pay bursts only once" effect: the burst term $b/R$ appears once, not once per hop. Summing independent per-hop bounds is looser, because it counts the burst repeatedly and also has to account for burst growth, which is $b_{out} = b_{in} + r\,T$ per hop.

**Example**

A flow sends one 200 B payload (242 B on the wire) every 1 ms. The path has 5 hops at 1 Gb/s. At each hop, the flow's service latency is one maximum-size lower-priority frame of 1542 B ($12.336\ \mu s$) plus an assumed $2\ \mu s$ bridge processing time, so $T = 14.336\ \mu s$.

- $b = 1936$ bits, $r = 1.936$ Mb/s, $R = 1$ Gb/s
- Concatenated bound: $5 \times 14.336 + 1.936 = 73.62\ \mu s$
- Hop-by-hop sum with burst growth: $81.64\ \mu s$

Propagation delay (about $5\ \text{ns/m}$) and interference from other flows of the same priority are not included. Interference from other flows must be added to $T$ or $b$ by analyzing the aggregate.

#### Bounded Latency in the IETF

RFC 9320 documents the DetNet bounded-latency model, including how queuing mechanisms map to service curves and how latency is computed per mechanism. [Unverified: verify the RFC number and scope.]

### Queuing and Shaping Mechanisms

| Mechanism | Standard | Latency behavior | Needs time sync | Notes |
| --- | --- | --- | --- | --- |
| Strict priority | IEEE 802.1Q | Bounded if higher-priority load is bounded | No | Simple, but delay grows with accumulated bursts |
| Credit-based shaper (CBS) | IEEE 802.1Qav | Bounded per class, smoothing bursts | No | AVB classes; commonly cited targets are about 2 ms (Class A) and 50 ms (Class B) over 7 hops [Unverified] |
| Time-aware shaper (TAS) | IEEE 802.1Qbv | Lowest and tightest bound, near-zero queuing for scheduled flows | Yes | Requires schedule computation and gPTP |
| Frame preemption | IEEE 802.1Qbu, 802.3br | Reduces blocking by lower-priority frames | No | Reclaims guard-band time in TAS windows |
| Cyclic queuing and forwarding (CQF) | IEEE 802.1Qch | Latency within a cycle-based range | Yes | Simple, no per-flow schedule |
| Asynchronous traffic shaping (ATS) | IEEE 802.1Qcr | Bounded using per-flow reshaping | No | Avoids network-wide scheduling |
| Per-stream filtering and policing | IEEE 802.1Qci | Not a shaper; enforces the traffic contract | No | Protects other flows from babbling talkers |

#### CQF Bounds

In CQF, each bridge alternates between two queues each cycle of length $T_{cyc}$: one receives while the other transmits. For a path of $h$ hops, with minimum and maximum per-hop processing and propagation delays $D_{min}$ and $D_{max}$:

$$(h-1)\,T_{cyc} + D_{min} \;\le\; L \;\le\; (h+1)\,T_{cyc} + D_{max}$$

The jitter is therefore bounded by approximately $2\,T_{cyc}$. The hop-counting convention (bridges versus links) follows the definition in IEEE 802.1Qch. The cycle time must be long enough to carry all scheduled frames for that cycle on each link, which limits the cycle choice.

#### TAS Window Feasibility

For a link that carries a set $\mathcal{S}$ of scheduled streams in a cycle $T_c$, with $N_{gb}$ guard bands of length $t_{gb}$:

$$\sum_{i \in \mathcal{S}} t_{tx,i} + N_{gb}\,t_{gb} \le T_c$$

Without preemption, $t_{gb} \ge \frac{L_{max}\cdot 8}{R}$, where $L_{max}$ is the largest competing frame. With preemption, the guard band is reduced to the time of a small fragment.

### Scheduling and Configuration

Scheduling is the calculation of gate control lists, stream paths, and queue assignments so that every flow meets its latency and loss requirements. Under common formulations it is an NP-hard combinatorial problem, so practical tools use heuristics, ILP, or SMT solvers. [Inference: tool performance depends on network size and constraint structure.]

#### Configuration Models (IEEE 802.1Qcc)

- **Fully distributed:** end stations and bridges exchange stream requirements through a signaling protocol such as SRP. This suits dynamic AVB-style streams but not time-scheduled traffic.
- **Centralized network, distributed user:** a Centralized Network Configuration (CNC) entity computes schedules, while end stations signal their own requirements.
- **Fully centralized:** a Centralized User Configuration (CUC) collects stream requirements from end stations and engineering data, and the CNC configures bridges. Industrial profiles favor this model.

The CNC typically configures bridges using NETCONF with YANG models. The CUC and CNC correspond roughly to the DetNet controller plane. [Inference: product architectures differ in how they split these roles.]

#### Flow Provisioning Sequence

```mermaid
sequenceDiagram
    participant APP as Application or engineering tool
    participant CTL as Controller: CUC and CNC or DetNet controller
    participant NET as Bridges and routers
    participant DST as Listener
    APP->>CTL: Flow request: traffic spec, max latency, loss, protection
    CTL->>CTL: Path computation, admission control, schedule synthesis
    alt Flow can be admitted
        CTL->>NET: Install gate schedules, queues, labels, PREOF state
        NET-->>CTL: Configuration confirmed
        CTL-->>APP: Flow accepted with guaranteed bounds
        APP->>DST: Start cyclic transmission through protected path
    else Not enough resources
        CTL-->>APP: Flow rejected with reason
    end
```

### TSN and DetNet Interworking

TSN and DetNet are complementary:

| Aspect | IEEE 802.1 TSN | IETF DetNet |
| --- | --- | --- |
| Scope | Layer 2, one bridged domain | Layer 3 and MPLS, routed multi-domain |
| Flow identification | MAC, VLAN, stream identification | IP 6-tuple, MPLS labels |
| Time-scheduled transmission | Native (Qbv, Qch) | Relies on the underlying TSN subnetwork or resource-allocated queues |
| Redundancy | IEEE 802.1CB FRER | PREOF (same concept at the service sub-layer) |
| Configuration | CUC and CNC (802.1Qcc) | DetNet controller plane |

A typical industrial deployment has TSN inside each plant cell and DetNet between cells, sites, or into a carrier network. The DetNet edge node maps flows to TSN streams at each boundary.

#### 5G Integration

The 3GPP specifications from Release 16 onward integrate the 5G system with TSN by representing it as a logical TSN bridge. Translator functions at the device side and the network side (DS-TT and NW-TT) present bridge-like ports to the TSN network, and a TSN application function exchanges configuration with the 5G core. This allows wireless endpoints to participate in a TSN domain. The latency and reliability that the wireless link can guarantee depend on the radio configuration and deployment. [Unverified: achievable bounds are deployment-specific and should be validated by measurement.]

### Mapping to Industrial Protocols

| Protocol | Determinism approach | Relation to TSN/DetNet |
| --- | --- | --- |
| PROFINET RT/IRT | IRT uses time-slotted cycles; RT uses priority | PROFINET over TSN replaces IRT-specific scheduling with TSN mechanisms |
| EtherNet/IP (CIP) | CIP Sync plus QoS | TSN integration is in development |
| OPC UA PubSub | Application-level pub/sub; no network guarantee by itself | Gains determinism when carried as a protected TSN stream |
| EtherCAT | Frame processed on the fly by each slave | Separate approach; gateways connect it to TSN domains |
| Modbus/TCP | Best-effort | Not deterministic without separate segmentation |
| IEC 61850 GOOSE and Sampled Values | Layer 2 multicast with priority | TSN profiles for power utilities address this use |

### Implementation Example

#### Time Synchronization (Linux, linuxptp)

```bash
# gPTP (IEEE 802.1AS) on a TSN-capable NIC with hardware timestamping
ptp4l -i eth0 -f /usr/share/doc/linuxptp/configs/gPTP.cfg -m

# Discipline CLOCK_REALTIME from the NIC's PTP hardware clock
phc2sys -s eth0 -c CLOCK_REALTIME --transportSpecific=1 -w -m
```

**Output** (illustrative)

```text
ptp4l[912.304]: master offset          -9 s2 freq   +2210 path delay       498
ptp4l[913.304]: master offset          11 s2 freq   +2218 path delay       497
```

State `s2` indicates the servo is locked. The offset magnitude depends on hardware timestamp quality and network asymmetry.

#### Time-Aware Shaper with taprio

```bash
# 500 us cycle on 1 Gb/s: 100 us protected window for priority 6, rest for other traffic
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 2 \
    map 1 1 1 1 1 1 0 1 1 1 1 1 1 1 1 1 \
    queues 1@0 3@1 \
    base-time 1000000000 \
    sched-entry S 01 100000 \
    sched-entry S 02 400000 \
    flags 0x2 \
    clockid CLOCK_TAI
```

**Key Points**

- `flags 0x2` requests full hardware offload of the gate schedule. It needs NIC and driver support, and support varies by kernel version and hardware. [Unverified: check driver documentation.]
- Software-only taprio cannot guarantee gate-accurate transmission and should not be used for hard real-time traffic.
- All bridges on the path need schedules consistent with the same TAI time base.

#### Launch-Time Transmission from Applications

```c
#include <linux/net_tstamp.h>
#include <sys/socket.h>
#include <time.h>
#include <stdint.h>

/* Enable per-packet transmit time on the socket (deadline mode off) */
struct sock_txtime txcfg = { .clockid = CLOCK_TAI, .flags = 0 };
setsockopt(fd, SOL_SOCKET, SO_TXTIME, &txcfg, sizeof(txcfg));

/* Attach the desired launch time (ns, CLOCK_TAI) to each sendmsg() as ancillary data */
uint64_t txtime_ns = next_cycle_start_ns + offset_ns;
/* cmsg level SOL_SOCKET, type SCM_TXTIME, payload txtime_ns */
```

This is used with an `etf` qdisc (for example `tc qdisc replace dev eth0 parent 100:1 etf clockid CLOCK_TAI delta 200000 offload`), so the NIC releases each frame at its scheduled time. Kernel and driver behavior varies between versions. [Unverified]

#### Delay Bound and Protection Calculator

```python
LINK = 1e9                     # 1 Gb/s
MAX_FRAME_BITS = 1542 * 8      # largest competing frame on the wire
PROC = 2e-6                    # assumed bridge processing time per hop
HOPS = 5
B = (200 + 42) * 8             # burst: one 200 B payload plus 42 B overhead
R_FLOW = B / 1e-3              # one packet every 1 ms

T_hop = MAX_FRAME_BITS / LINK + PROC

# Concatenated service curve: the burst term appears once
d_concat = HOPS * T_hop + B / LINK

# Hop-by-hop sum, with burst growth b_out = b_in + r * T at each hop
b, d_sum = B, 0.0
for _ in range(HOPS):
    d_sum += T_hop + b / LINK
    b += R_FLOW * T_hop

print(f"Concatenated bound: {d_concat * 1e6:.2f} us")
print(f"Per-hop sum bound:  {d_sum * 1e6:.2f} us")

def residual_loss(path_loss_probs):
    """Loss probability after replication over independent disjoint paths."""
    out = 1.0
    for p in path_loss_probs:
        out *= p
    return out

for p in (1e-3, 1e-6):
    print(f"p={p:.0e}: residual loss over 2 paths = {residual_loss([p, p]):.0e}")
```

**Output**

```text
Concatenated bound: 73.62 us
Per-hop sum bound:  81.64 us
p=1e-03: residual loss over 2 paths = 1e-06
p=1e-06: residual loss over 2 paths = 1e-12
```

#### Verification with Captures

```bash
# Hardware-timestamped capture of the protected VLAN
tcpdump -i eth0 -j adapter_unsynced --time-stamp-precision=nano vlan 100

# Queue, gate, and drop counters
tc -s qdisc show dev eth0
```

Compare measured one-way delays against the computed bound. A measured maximum that approaches the bound indicates little margin. A measurement that exceeds it indicates a modeling error or a misconfiguration.

### Security

DetNet security is documented in RFC 9055. [Unverified: verify the RFC number.] The characteristic threats go beyond ordinary confidentiality and integrity, because an attacker can violate the guarantees without reading any data.

| Threat | Effect | Mitigation |
| --- | --- | --- |
| Delay attack | Packets arrive later than the bound | Authenticated paths, delay monitoring |
| Flow injection or excess traffic | Exhausts reserved resources of other flows | Per-stream policing (IEEE 802.1Qci), admission control |
| Time synchronization attack | Corrupts schedules and timestamps | Authenticated time distribution, redundant time sources, offset monitoring |
| Controller compromise | Attacker installs false schedules or paths | Strong authentication and authorization on NETCONF/RESTCONF, role separation |
| Flow modification or replay | Corrupted control data | MACsec, IPsec, or application-layer message authentication |
| Resource exhaustion on relay nodes | PREOF state memory depleted | Per-flow state limits, admission control |

**Key Points**

- Cryptographic processing adds latency and jitter. Include it in the latency budget, and prefer hardware acceleration for sub-millisecond cycles.
- Segmentation (VLANs, separate protected classes) limits the blast radius of a compromised device.

### Operations and Monitoring

DetNet defines an OAM framework for verifying and troubleshooting protected flows. [Unverified: verify the current RFC for the DetNet OAM framework.] Practical monitoring covers:

- per-flow packet and byte counters at ingress and egress
- sequence gaps and duplicates seen by PEF
- per-path health, so a degraded path is repaired before the second path fails
- one-way delay measured with synchronized timestamps
- queue occupancy and gate miss events on bridges
- gPTP offset and path delay on every node

### Design Guidelines and Pitfalls

| Concern | Guideline |
| --- | --- |
| Specify requirements first | State latency, jitter, loss, and consecutive-loss limits per flow before choosing mechanisms |
| Admission control | Reject flows the network cannot guarantee, and do not rely on overprovisioning alone |
| Policing | Enforce every traffic contract. One unpoliced talker can break all guarantees |
| Disjointness | Verify that replicated paths share no node, link, power source, or software component |
| End-station determinism | Use a real-time kernel, CPU isolation, preallocated buffers, and hardware launch-time support |
| Time quality | Monitor gPTP offset continuously. Define a safe behavior when synchronization degrades |
| Heterogeneous hardware | Confirm every device on the path supports the required features, not only the end stations |
| Margin | Keep headroom between computed bound and requirement, because analysis assumptions can be violated in the field |
| Brownfield migration | Keep legacy fieldbus segments isolated and connect them through gateways until they are migrated |
| Validation | Verify bounds by hardware-timestamped measurement during commissioning, not by application logs |

**Key Points**

- Deterministic networking guarantees the worst case, using resource reservation, shaping or scheduling, explicit paths, policing, and redundancy.
- TSN provides these functions at Layer 2 within a bridged LAN. DetNet extends the same concepts to Layer 3 and MPLS across routed domains.
- DetNet's architecture has a forwarding sub-layer (resource allocation, explicit routes) and a service sub-layer (PREOF).
- Network calculus turns a token-bucket traffic contract and per-hop service curves into a provable delay bound. Concatenation gives tighter bounds than summing per-hop bounds.
- Redundancy through replication reduces residual loss multiplicatively, but only for independent paths.
- A flow's guarantee holds only while the flow, the clocks, and the controller configuration stay within their assumptions, so policing, time monitoring, and security are part of determinism.

**Conclusion**

Deterministic networking turns a best-effort Ethernet/IP infrastructure into one that can carry hard real-time control, safety, and ordinary IT traffic together. The guarantee comes from a chain of engineered mechanisms: a common time base, per-flow reservation, scheduling and shaping, explicit routing, policing, and redundancy. The chain is only as strong as its weakest link. Successful deployments pair standards-based network mechanisms (IEEE 802.1 TSN and IETF DetNet) with deterministic end stations, rigorous latency analysis, security hardening, and measurement-based validation.

**Related Topics**

- IEEE 802.1AS gPTP clock hierarchy and synchronization accuracy
- IEEE 802.1Qbv schedule synthesis algorithms
- IEEE 802.1CB FRER and DetNet PREOF design
- IEEE 802.1Qcr asynchronous traffic shaping and interleaved regulators
- IEEE 802.1Qcc CUC/CNC interfaces and YANG data models
- IEC/IEEE 60802 TSN profile for industrial automation
- Network calculus: arrival curves, service curves, and tighter bounds
- DetNet MPLS data plane encapsulation and flow aggregation
- 5G-TSN integration and URLLC
- IETF RAW for reliable and available wireless
- AFDX and TTEthernet in avionics
- Real-time Linux networking: PREEMPT_RT, `taprio`, `etf`, and AF_XDP
## Deterministic Networking (DetNet) Overview


### Introduction

**Deterministic Networking (DetNet)** is an IETF architecture that gives packet flows on Layer 3 (IP) and Layer 2.5 (MPLS) networks **bounded end-to-end latency, bounded delay variation, extremely low packet loss, and high reliability**. It targets flows that carry time-critical, loss-intolerant traffic (industrial control loops, audio/video production, power-grid protection, vehicle networks) over networks that also carry ordinary best-effort traffic.

DetNet is standardized by the IETF DetNet Working Group. It is the routed-network counterpart to **IEEE 802.1 Time-Sensitive Networking (TSN)**, a family of Layer 2 Ethernet standards that provides time synchronization, traffic shaping/scheduling, and seamless redundancy inside a single bridged domain. DetNet and TSN are designed to interwork: TSN typically forms deterministic sub-networks, and DetNet extends determinism across routers and across multiple L2 domains.

**Key Points**

- "Deterministic" means *bounded and predictable*, not merely "fast". A flow with a guaranteed 2 ms worst-case latency is deterministic; a flow with 0.1 ms average latency and unbounded tail latency is not.
- DetNet operates within a **single administrative domain or a closed group of cooperating domains**. It is not designed for the open Internet.
- Its three core techniques are **resource allocation**, **service protection** (packet replication, elimination, and ordering), and **explicit routes**.
- DetNet is a *flow-oriented* architecture: flows are identified, admitted, and provisioned before they are forwarded with guarantees.

### Motivation and Problem Statement

Conventional IP networks are statistically multiplexed. Packets from many sources share queues, so queuing delay depends on instantaneous load from unrelated flows. Differentiated Services (DiffServ) improves relative treatment of traffic classes but does not give per-flow worst-case guarantees. Convergence events (routing changes, spanning tree recalculation) can also drop packets for tens or hundreds of milliseconds, which is unacceptable for a control loop with a 1 ms cycle.

Historically, time-critical applications used dedicated fieldbuses or proprietary networks (PROFIBUS, CAN, dedicated serial links, TDM circuits). Convergence onto standard IP/Ethernet infrastructure reduces cost and increases flexibility, but only if the network can offer comparable timing and loss guarantees. DetNet supplies those guarantees through engineering and control-plane reservation.

The DetNet problem statement identifies these root causes of non-determinism:

- **Congestion loss and queuing variability**: oversubscribed egress ports and unbounded burst accumulation.
- **Equipment failures and link errors**: single-path forwarding turns one failure into a loss burst.
- **Reconvergence delay**: dynamic routing protocols repair paths too slowly.
- **Uncontrolled interference**: non-critical traffic delaying critical traffic, for example a 1500-byte frame already being transmitted.

### Deterministic QoS Metrics

DetNet expresses a flow's requirements with a small set of quantifiable parameters.

| Metric | Meaning | Typical requirement style |
| --- | --- | --- |
| Maximum end-to-end latency | Upper bound on source-to-destination delay | e.g., 500 µs |
| Packet delay variation (PDV) | Spread between max and min delay | e.g., 50 µs |
| Packet loss ratio (PLR) | Fraction of packets lost | e.g., $10^{-6}$ to $10^{-12}$ |
| Maximum consecutive loss tolerance | Longest run of lost packets the application survives | e.g., 1 packet |
| Maximum misordering tolerance | Reordering the application can absorb | often 0 |

Packet delay variation is:

$$PDV = D_{max} - D_{min}$$

where $D_{max}$ and $D_{min}$ are the largest and smallest delays experienced by packets of the flow.

A simplified decomposition of worst-case end-to-end latency across $n$ hops is:

$$D_{e2e} \le \sum_{i=1}^{n}\left(D_{proc,i} + D_{reg,i} + D_{queue,i} + D_{out,i}\right) + \sum_{j=1}^{n-1} D_{link,j}$$

where each term is the worst-case processing, regulator (shaping), queuing, and output (transmission) delay at node $i$, plus the propagation delay of each link $j$. Bounding the queuing term is the hardest part and is the subject of the bounded-latency analysis below.

### DetNet, TSN, and Best-Effort IP Compared

| Aspect | Best-effort IP / DiffServ | IEEE 802.1 TSN | IETF DetNet |
| --- | --- | --- | --- |
| Layer | L3 | L2 (bridging) | L3 (IP) and L2.5 (MPLS) |
| Scope | Global | Single bridged domain | Routed domain(s), single admin control |
| Per-flow guarantee | No | Yes | Yes |
| Time synchronization | Not required | Central (IEEE 802.1AS / gPTP) for scheduled modes | Not required by the architecture; may be used by underlying mechanisms |
| Redundancy | Convergence-based | Frame Replication and Elimination for Reliability (IEEE 802.1CB, FRER) | Packet Replication, Elimination, Ordering (PREOF) |
| Path control | Routing protocol | Bridge/stream reservation (e.g., IEEE 802.1Qcc) | Explicit routes via controller/PCE |

**Refresher, IEEE 802.1CB FRER:** FRER duplicates frames onto disjoint paths, tags them with sequence numbers, and discards duplicates at the receiver, so one path failure causes no loss. DetNet's PREOF generalizes this idea to routed networks.

### Architecture

#### Node Roles

RFC 8655 defines the DetNet architecture in terms of the following elements:

- **End system**: the source (talker) or sink (listener) of a flow. It may be DetNet-aware, generating DetNet encapsulation itself, or DetNet-unaware, relying on the network edge to add it.
- **Edge node**: the DetNet domain boundary node. It classifies incoming application flows (**App-flows**), encapsulates them, and may act as a **service proxy**.
- **Relay node**: a node that performs service-layer functions, including PREOF, and forwards DetNet flows.
- **Transit node**: a node that only forwards DetNet flows using the forwarding sub-layer, without service-layer processing.

(svg_diagram) below shows a DetNet domain with a replicated flow:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" aria-label="DetNet domain topology">
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DetNet Domain Topology with PREOF (svg_diagram)</text>
<rect x="120" y="40" width="470" height="230" rx="10" fill="#f4f8ff" stroke="#3b6fb6" stroke-width="2" stroke-dasharray="8 5" />
<text x="130" y="58" font-family="Arial, sans-serif" font-size="12" fill="#3b6fb6">DetNet domain</text>
<rect x="10" y="120" width="100" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="60" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">End System A</text>
<text x="60" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(Talker)</text>
<rect x="130" y="120" width="110" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="185" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Edge Node 1</text>
<text x="185" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PRF: replicate</text>
<rect x="300" y="50" width="100" height="50" rx="6" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="350" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Transit Node</text>
<text x="350" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Path 1</text>
<rect x="300" y="190" width="100" height="50" rx="6" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="350" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Transit Node</text>
<text x="350" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Path 2</text>
<rect x="460" y="120" width="110" height="50" rx="6" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="515" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Edge Node 2</text>
<text x="515" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PEF + POF</text>
<rect x="630" y="120" width="100" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="680" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">End System B</text>
<text x="680" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(Listener)</text>
<line x1="110" y1="145" x2="130" y2="145" stroke="#333333" stroke-width="2" />
<line x1="240" y1="145" x2="300" y2="75" stroke="#333333" stroke-width="2" />
<line x1="240" y1="145" x2="300" y2="215" stroke="#333333" stroke-width="2" />
<line x1="400" y1="75" x2="460" y2="145" stroke="#333333" stroke-width="2" />
<line x1="400" y1="215" x2="460" y2="145" stroke="#333333" stroke-width="2" />
<line x1="570" y1="145" x2="630" y2="145" stroke="#333333" stroke-width="2" />
<text x="380" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Two disjoint explicit routes carry duplicate packets; duplicates are eliminated at Edge Node 2</text>
</svg>

#### Flow Model and Sub-layers

DetNet separates its data plane into two sub-layers (RFC 8655, RFC 8938):

- **DetNet service sub-layer**: provides service protection (PREOF) and identifies the DetNet flow to the service functions, for example with a service label (**S-label**) in MPLS.
- **DetNet forwarding sub-layer**: provides resource allocation and explicit-route forwarding (for example a forwarding label, **F-label**, in MPLS), including queuing, shaping, and scheduling appropriate to the reserved flow.

The terminology of flows at each level:

- **App-flow**: the original application's flow (for example, a UDP stream from a PLC).
- **DetNet flow**: the App-flow after DetNet encapsulation and identification within the domain.
- **s-flow / f-flow**: the flow as seen by the service and forwarding sub-layers respectively.

```mermaid
flowchart TD
    A["App-flow from Talker"] --> B["Edge Node: classify and encapsulate"]
    B --> C["Service Sub-layer: S-label, sequence number, PREOF"]
    C --> D["Forwarding Sub-layer: F-label or IP 6-tuple, explicit route, resource reservation"]
    D --> E["Underlying Layer: Ethernet, TSN sub-network, or other link technology"]
    E --> F["Relay or Transit Nodes"]
    F --> G["Edge Node: PEF, POF, decapsulate"]
    G --> H["App-flow to Listener"]
```

### Three Core Techniques

#### 1. Resource Allocation

Guarantees require reserved capacity. DetNet relies on **admission control** by a controller (or a signaling protocol) so that the sum of reserved flow demands never exceeds what each link and queue can serve. Reservations cover:

- **Bandwidth**, defined by a traffic specification (interval, packets per interval, maximum payload).
- **Buffer space** in each node, sized from worst-case backlog.
- **Scheduling and shaping behavior** (for example, credit-based shaping, asynchronous traffic shaping, cyclic queuing).

With correct allocation, **congestion loss is eliminated by design** for admitted DetNet flows, while unreserved capacity remains for best-effort traffic.

#### 2. Service Protection (PREOF)

PREOF stands for **Packet Replication, Elimination, and Ordering Functions**:

- **Packet Replication Function (PRF)**: duplicates each packet onto multiple paths (or multiple copies onto one path in special cases).
- **Packet Elimination Function (PEF)**: discards duplicates using the packet's sequence number, forwarding the first arrival.
- **Packet Ordering Function (POF)**: restores original order when packets from different paths arrive out of sequence, at the cost of extra buffering and latency.

Sequence recovery is modeled on IEEE 802.1CB algorithms:

- **Match recovery**: tracks the last accepted sequence number and rejects packets that do not advance it.
- **Vector recovery**: keeps a bit-vector history window of recently seen sequence numbers to tolerate reordering across paths.

If $m$ paths fail independently with per-path loss probability $p_k$, the residual loss probability of the replicated flow is:

$$P_{loss} = \prod_{k=1}^{m} p_k$$

For two paths each with $p = 10^{-3}$, the residual loss is $10^{-6}$ under the independence assumption. [Inference] Real-world paths that share components (a common power supply, fiber duct, or edge node) violate independence, so the observed improvement is usually smaller than the product formula predicts.

Because sequence numbers are the basis of elimination, the sequence number space and history-window sizing must be chosen so that the maximum path delay skew cannot cause a valid packet to be mistaken for a duplicate. With a 16-bit sequence number there are 65,536 values before wrap-around.

**Refresher, path disjointness:** two paths are node-disjoint if they share no intermediate node. Fully disjoint paths give the strongest protection, but topologies that offer them are often the limiting factor in real deployments.

#### 3. Explicit Routes

DetNet flows are pinned to **explicitly computed paths** rather than following the dynamic shortest path. Explicit routing:

- avoids the loss and delay of reconvergence after a topology change,
- makes per-hop resource reservation and latency analysis possible,
- enables disjoint paths for PREOF.

The control plane (see below) computes and installs these routes, typically as MPLS label-switched paths or as statically provisioned IP forwarding state.

### Data Plane

The DetNet data plane framework (RFC 8938) defines how the service and forwarding sub-layers map onto concrete encapsulations.

**IP data plane (RFC 8939).** DetNet flows are identified by an **IP 6-tuple**: source address, destination address, IP protocol (next header), source port, destination port, and DSCP. Forwarding uses the reserved per-flow state. The IP data plane has no dedicated sequence-number field, so service-layer PREOF is limited unless a sequencing mechanism is added by another encapsulation. [Unverified] Consult the current DetNet WG documents for the status of extensions covering PREOF for native IP flows.

**MPLS data plane (RFC 8964).** DetNet flows use an MPLS label stack:

- **F-label**: forwarding label used by the forwarding sub-layer.
- **S-label**: service label at the bottom of the stack, identifying the DetNet flow to the service sub-layer.
- **A-label**: an aggregation label, used when multiple DetNet flows are aggregated into a single forwarding-layer resource.
- **d-CW (DetNet Control Word)**: carries the sequence number for PREOF.

```text
 0                   1                   2                   3
 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
+-+-+-+-+-----------------------+-------------------------------+
|0 0 0 0|       Reserved        |        Sequence Number        |
+-+-+-+-+-----------------------+-------------------------------+
 4 bits         12 bits                    16 bits
```

Label stack order on the wire (top to bottom): `[F-label(s)] [A-label (optional)] [S-label] [d-CW] [Payload]`.

**Related data plane documents:**

| RFC | Subject |
| --- | --- |
| RFC 8938 | DetNet data plane framework |
| RFC 8939 | IP data plane |
| RFC 8964 | MPLS data plane |
| RFC 9023 | IP over IEEE 802.1 TSN |
| RFC 9024 | IEEE 802.1 TSN over MPLS |
| RFC 9025 | MPLS over UDP/IP |
| RFC 9037 | MPLS over IEEE 802.1 TSN |

### Bounded Latency Analysis

RFC 9320 describes how to compute worst-case latency bounds for DetNet flows. Its models rest on **network calculus**, which describes traffic with an *arrival curve* and node behavior with a *service curve*.

For a flow constrained by a token bucket with burst $b$ (bits) and sustained rate $r$ (bits/s):

$$\alpha(t) = b + r\,t$$

If a node offers a **rate-latency service curve** with guaranteed rate $R$ and latency term $T$:

$$\beta(t) = R\,(t - T)^{+}, \qquad r \le R$$

then the worst-case delay and backlog at that node satisfy:

$$D \le T + \frac{b}{R}, \qquad B \le b + r\,T$$

For a path of $n$ nodes with rate-latency service curves $(R_i, T_i)$, the concatenated service curve is again rate-latency, with:

$$R_{path} = \min_i R_i, \qquad T_{path} = \sum_{i=1}^{n} T_i$$

which gives the end-to-end delay bound:

$$D_{e2e} \le \sum_{i=1}^{n} T_i + \frac{b}{\min_i R_i}$$

This "pay bursts only once" property is why per-flow reservations that guarantee a service curve give tighter bounds than analyzing each hop with an inflated output burst.

Mechanisms used inside nodes to obtain a bounded service curve include:

- **Strict priority with a shaper** (limits the higher-priority load).
- **Credit-Based Shaper (CBS)**: shapes traffic classes to a reserved rate.
- **Asynchronous Traffic Shaping (ATS)**: per-flow regulation without network-wide time synchronization.
- **Cyclic Queuing and Forwarding (CQF)**: time-slotted queues where delay is bounded by the number of hops times the cycle time; requires time synchronization.

**Refresher, time synchronization:** IEEE 802.1AS (gPTP) distributes a common time reference with sub-microsecond accuracy, which time-aware mechanisms such as scheduled transmission gates and CQF depend on.

[Inference] Tighter bounds require detailed knowledge of every node's queuing implementation. Vendor implementations differ, so a computed bound is only as valid as the service-curve model supplied for each node.

### Controller Plane and Information Model

DetNet needs a control plane to compute paths, perform admission control, and provision nodes. The architecture allows a **centralized** controller (SDN-style, with a Path Computation Element), a **distributed** signaling approach, or a hybrid. Centralized control is the common assumption because global knowledge is needed for disjoint path computation and consistent resource accounting.

The **DetNet Flow and Service Information Model (RFC 9016)** describes the information exchanged between the user, the controller, and network nodes:

- **Flow specification**: flow identification and endpoints.
- **Traffic specification**: interval, maximum packets per interval, maximum payload size.
- **User-to-network requirements**: maximum latency, maximum latency variation, maximum loss, maximum consecutive loss tolerance, maximum misordering tolerance, and the number of seamless (replicated) trees.
- **Status and capability reporting**: feedback on whether the request was accepted.

Configuration is typically expressed with YANG data models and delivered by NETCONF or RESTCONF. [Unverified] The status of the OAM framework, YANG model, and controller plane framework documents evolves; check the IETF DetNet WG page for current RFC numbers.

### Interworking with TSN

DetNet nodes commonly sit at the boundary of TSN sub-networks:

- **IP over TSN (RFC 9023)** and **MPLS over TSN (RFC 9037)** carry DetNet flows across a TSN domain, mapping DetNet flow identifiers to TSN stream identification and reserving TSN resources through TSN configuration (for example, IEEE 802.1Qcc).
- **TSN over MPLS (RFC 9024)** carries TSN streams across an MPLS DetNet segment, useful for connecting remote TSN islands.
- The DetNet **service sub-layer** (PREOF) and TSN's **IEEE 802.1CB** (FRER) can protect different segments of the same end-to-end flow, with sequence numbers translated at the boundary.

### Use Cases

RFC 8578 catalogs use cases that motivate DetNet:

- **Industrial automation and process control**: closed-loop motion control with cycle times of 100 µs to a few ms and near-zero tolerance for consecutive losses.
- **Pro audio and video**: live production and distribution with strict jitter and synchronization requirements.
- **Electrical utilities**: teleprotection and substation communication with bounded latency.
- **Building automation**: safety and control systems sharing an IP backbone.
- **Cellular radio access networks**: fronthaul/midhaul transport with tight latency budgets.
- **Automotive and aerospace**: in-vehicle and on-board networks requiring redundancy and time-bounded delivery.

### Security Considerations

RFC 9055 covers DetNet-specific threats. Determinism creates new attack surfaces because a timing or reservation violation is itself a failure:

- **Delay attacks**: an attacker delays or replays packets to break the timing budget.
- **Resource exhaustion**: a compromised or misbehaving flow exceeds its reservation and steals shared buffer or bandwidth (mitigated by per-flow policing at the edge).
- **Flow spoofing**: injecting traffic that matches a reserved flow identifier.
- **Controller compromise**: unauthorized changes to reservations or paths.
- **Timing-source attacks**: manipulating time synchronization for mechanisms that depend on it.

Typical mitigations are authenticated and authorized control-plane interfaces, edge policing and filtering, physical or logical isolation of DetNet domains, and secure time distribution. Behavior of specific protections depends on the implementation and deployment.

### Deployment Considerations and Limitations

- **Scope limits**: guarantees hold only inside the engineered, admission-controlled domain.
- **Planning effort**: worst-case analysis requires accurate node models and traffic specifications; over-provisioning is common.
- **Utilization tradeoff**: reserving for worst case leaves capacity idle unless best-effort traffic fills the gaps.
- **Topology dependence**: PREOF protection needs disjoint paths in the physical topology.
- **Ecosystem maturity**: [Unverified] the level of commercial silicon and router support for each DetNet data plane variant varies by vendor and product line.

### Worked Example

**Example**

A motion-control flow sends one 200-byte payload every 1 ms across 5 hops. Every link reserves $R = 10$ Mb/s for the flow, and each hop's latency term (interference from one maximum-size frame, processing, and shaping) is $T_i = 50\ \mu s$.

- Burst: $b = 200 \times 8 = 1600$ bits
- Rate: $r = 1600 / 0.001 = 1.6$ Mb/s (payload only)
- Path latency term: $T_{path} = 5 \times 50\ \mu s = 250\ \mu s$

The following Python script computes the network-calculus bounds:

```python
def delay_bound(burst_bits, rate_bps, service_rates_bps, latencies_s):
    """Rate-latency concatenation: D <= sum(T_i) + b / min(R_i)."""
    R_path = min(service_rates_bps)
    T_path = sum(latencies_s)
    if rate_bps > R_path:
        raise ValueError("Flow rate exceeds reserved service rate")
    return T_path + burst_bits / R_path

def backlog_bound(burst_bits, rate_bps, latency_s):
    """Single node: B <= b + r * T."""
    return burst_bits + rate_bps * latency_s

payload_bytes = 200
interval_s = 1e-3
b = payload_bytes * 8
r = b / interval_s

rates = [10e6] * 5
lats = [50e-6] * 5

d = delay_bound(b, r, rates, lats)
bl = backlog_bound(b, r, lats[0])

print(f"Burst b            : {b} bits")
print(f"Rate r             : {r/1e6:.2f} Mb/s")
print(f"Delay bound        : {d*1e6:.1f} us")
print(f"First-hop backlog  : {bl:.1f} bits")
```

**Output**

```text
Burst b            : 1600 bits
Rate r             : 1.60 Mb/s
Delay bound        : 410.0 us
First-hop backlog  : 1680.0 bits
```

The bound is $250\ \mu s + 1600/(10 \times 10^{6})\ s = 250 + 160 = 410\ \mu s$. If the application's requirement is 500 µs, the reservation is admissible; if it were 300 µs, the controller would reject the flow or increase $R$.

An illustrative, non-normative flow request that a user might submit to a DetNet controller (field names follow the concepts of the information model, not a specific YANG schema):

```json
{
  "flow": {
    "id": "motion-ctrl-01",
    "source": "10.1.1.10",
    "destination": "10.2.2.20",
    "protocol": "udp",
    "dstPort": 5000,
    "dscp": 46
  },
  "trafficSpecification": {
    "intervalMicroseconds": 1000,
    "maxPacketsPerInterval": 1,
    "maxPayloadBytes": 200
  },
  "userToNetworkRequirements": {
    "maxLatencyMicroseconds": 500,
    "maxLatencyVariationMicroseconds": 100,
    "maxLoss": 1e-6,
    "maxConsecutiveLossTolerance": 1,
    "maxMisorderingTolerance": 0,
    "numSeamlessTrees": 2
  }
}
```

### Packet Life Cycle with PREOF

```mermaid
sequenceDiagram
    participant TX as Talker
    participant E1 as Edge Node 1 (PRF)
    participant P1 as Path 1
    participant P2 as Path 2
    participant E2 as Edge Node 2 (PEF/POF)
    participant RX as Listener
    TX->>E1: App-flow packet
    E1->>E1: Add S-label and sequence number
    E1->>P1: Copy A
    E1->>P2: Copy B
    P1->>E2: Copy A arrives first
    E2->>RX: Forward copy A
    P2->>E2: Copy B arrives later
    E2->>E2: Duplicate detected and discarded
```

**Conclusion**

DetNet extends deterministic behavior from Layer 2 TSN islands to routed IP and MPLS networks by combining reserved resources, explicit paths, and packet-level redundancy. Its guarantees are engineered rather than emergent: they depend on accurate traffic specifications, admission control, correct node service-curve models, and (for PREOF) genuinely disjoint paths.

**Related Topics**

- IEEE 802.1Qbv time-aware shaping and gate control lists
- IEEE 802.1CB Frame Replication and Elimination for Reliability
- IEEE 802.1AS gPTP time synchronization
- Cyclic Queuing and Forwarding (CQF) and Asynchronous Traffic Shaping (ATS)
- IEEE 802.1Qcc stream reservation and configuration models
- Network calculus and worst-case delay analysis
- DetNet YANG data models and OAM
- MPLS label stacks and LSP provisioning for DetNet
- DetNet over Segment Routing (in-progress work; [Unverified] check current IETF status)
- Deterministic wireless networking (IETF RAW) and 5G/TSN integration
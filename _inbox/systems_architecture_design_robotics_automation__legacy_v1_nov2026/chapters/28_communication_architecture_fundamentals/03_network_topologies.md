## Network Topologies


### Overview

A **network topology** describes how the nodes of a communication system (controllers, drives, sensors, grippers, cameras, compute units, mobile robots) are interconnected. It is described at two levels:

- **Physical topology**: the layout of cables, connectors, radios, and active devices (switches, hubs, couplers).
- **Logical topology**: the paths along which data actually flows, which depend on the protocol, forwarding rules, and middleware.

In robotics and automation, topology is a first-order architectural decision. It sets determinism and worst-case latency, fault tolerance and availability, cabling mass and cost (especially through rotating joints and cable chains), scalability, diagnosability, and the safety and security boundaries of the system.

**Key Points**

- Topology is modeled as a graph $G=(V,E)$, so it can be analyzed quantitatively (diameter, connectivity, bisection width, single points of failure).
- Physical and logical topologies often differ (EtherCAT is physically a line but logically a ring; switched Ethernet is physically a star but logically point-to-point).
- No topology wins on every axis. Real robot systems are hybrids: a redundant ring or star at cell level, a line or bus at axis level, and a wireless star or mesh at fleet level.
- Redundancy is added by topology (rings, dual stars) plus a protocol that handles the redundancy (MRP, DLR, PRP/HSR, RSTP, TSN FRER).
- Middleware adds a third layer: a ROS 2/DDS publish-subscribe graph or an MQTT broker overlay sits on top of whatever physical network exists.

---

### Foundational Concepts

#### Graph Model and Metrics

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Node degree $\deg(v)$ | Number of links attached to node $v$ | Ports/PHYs required per device; fan-out |
| Diameter $D$ | $\max_{u,v} d(u,v)$, the worst-case hop count | Bounds worst-case latency: $T_{max}\approx D\cdot t_{hop}$ |
| Average path length | Mean shortest-path hop count over all node pairs | Typical latency and load distribution |
| Bisection width | Minimum links removed to split the graph into two equal halves | Bandwidth between halves of the system |
| Edge connectivity $\lambda(G)$ | Minimum links whose removal disconnects the graph | Link-failure tolerance |
| Vertex connectivity $\kappa(G)$ | Minimum nodes whose removal disconnects the graph | Node/device-failure tolerance |
| Articulation point | A node whose removal disconnects the graph | Single point of failure (SPOF) |
| Algebraic connectivity $\lambda_2(L)$ | Second-smallest eigenvalue of the Laplacian $L=D-A$ | Connectedness robustness; consensus convergence rate |

Whitney's inequality relates the connectivity measures to the minimum degree $\delta(G)$:

$$\kappa(G)\le\lambda(G)\le\delta(G)$$

A graph is connected if and only if $\lambda_2>0$. For distributed multi-robot consensus dynamics $\dot{x}=-Lx$, the slowest mode decays with rate $\lambda_2$, so the convergence time constant is roughly $\tau\approx 1/\lambda_2$.

#### Physical vs. Logical Topology

| Technology | Physical topology | Logical topology |
| --- | --- | --- |
| Hub-based 10/100 Mbit/s Ethernet | Star | Shared bus (CSMA/CD) |
| Switched Ethernet | Star / tree | Point-to-point links with learned forwarding |
| EtherCAT | Line / tree / star via junctions | Ring (frame passes every device and returns via the last device's loopback) |
| Token Ring (legacy) | Star (via MAU) | Ring |
| CAN / CAN FD | Bus | Broadcast bus with priority arbitration |
| ROS 2 over DDS | Any IP network | Publish-subscribe graph with peer-to-peer data paths |
| MQTT | Star (clients to broker) | Topic-based hub-and-spoke |

#### Canonical Formulas for $n$ Nodes

| Topology | Links | Max degree | Diameter | Bisection width | Edge connectivity |
| --- | --- | --- | --- | --- | --- |
| Bus (logical) | 1 shared segment, $n$ drops | 1 tap per node | 1 (broadcast) | 1 (shared) | 1 |
| Line | $n-1$ | 2 | $n-1$ | 1 | 1 |
| Ring | $n$ | 2 | $\lfloor n/2\rfloor$ | 2 | 2 |
| Star (hub + $n-1$ leaves) | $n-1$ | $n-1$ (hub) | 2 | $\lfloor n/2\rfloor$ | 1 |
| Balanced binary tree ($n=2^{h+1}-1$) | $n-1$ | 3 | $2h$ | 1 | 1 |
| Full mesh | $\frac{n(n-1)}{2}$ | $n-1$ | 1 | $\lfloor n/2\rfloor\lceil n/2\rceil$ | $n-1$ |

---

### Canonical Topologies

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540" width="900" height="540" role="img" aria-label="Basic Network Topologies (svg_diagram)">
<title>Basic Network Topologies (svg_diagram)</title>
<rect width="900" height="540" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Basic Network Topologies (svg_diagram)</text>
<g transform="translate(0,30)" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">



```

<text x="150" y="28" font-weight="bold">Bus</text>
<g stroke="#555555" stroke-width="2" fill="none">
  <line x1="30" y1="110" x2="270" y2="110" />
  <line x1="60" y1="110" x2="60" y2="170" />
  <line x1="120" y1="110" x2="120" y2="170" />
  <line x1="180" y1="110" x2="180" y2="170" />
  <line x1="240" y1="110" x2="240" y2="170" />
  <line x1="30" y1="98" x2="30" y2="122" stroke-width="5" />
  <line x1="270" y1="98" x2="270" y2="122" stroke-width="5" />
</g>
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="60" cy="182" r="12" />
  <circle cx="120" cy="182" r="12" />
  <circle cx="180" cy="182" r="12" />
  <circle cx="240" cy="182" r="12" />
</g>
<text x="150" y="232">Shared medium, terminated ends</text>


<text x="450" y="28" font-weight="bold">Star</text>
<g stroke="#555555" stroke-width="2">
  <line x1="450" y1="140" x2="530" y2="140" />
  <line x1="450" y1="140" x2="490" y2="209" />
  <line x1="450" y1="140" x2="410" y2="209" />
  <line x1="450" y1="140" x2="370" y2="140" />
  <line x1="450" y1="140" x2="410" y2="71" />
  <line x1="450" y1="140" x2="490" y2="71" />
</g>
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="530" cy="140" r="12" />
  <circle cx="490" cy="209" r="12" />
  <circle cx="410" cy="209" r="12" />
  <circle cx="370" cy="140" r="12" />
  <circle cx="410" cy="71" r="12" />
  <circle cx="490" cy="71" r="12" />
</g>
<rect x="436" y="126" width="28" height="28" rx="4" fill="#e8a33d" stroke="#8a5a00" stroke-width="1.5" />
<text x="450" y="232">Central switch (single point of failure)</text>


<text x="750" y="28" font-weight="bold">Ring</text>
<polygon points="830,140 790,209 710,209 670,140 710,71 790,71" fill="none" stroke="#555555" stroke-width="2" />
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="830" cy="140" r="12" />
  <circle cx="790" cy="209" r="12" />
  <circle cx="710" cy="209" r="12" />
  <circle cx="670" cy="140" r="12" />
  <circle cx="710" cy="71" r="12" />
  <circle cx="790" cy="71" r="12" />
</g>
<text x="750" y="232">Survives one link failure</text>


<text x="150" y="288" font-weight="bold">Line (daisy chain)</text>
<line x1="35" y1="380" x2="275" y2="380" stroke="#555555" stroke-width="2" />
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="35" cy="380" r="12" />
  <circle cx="95" cy="380" r="12" />
  <circle cx="155" cy="380" r="12" />
  <circle cx="215" cy="380" r="12" />
  <circle cx="275" cy="380" r="12" />
</g>
<text x="150" y="482">Forwarding delay accumulates per device</text>


<text x="450" y="288" font-weight="bold">Tree</text>
<g stroke="#555555" stroke-width="2">
  <line x1="450" y1="320" x2="390" y2="385" />
  <line x1="450" y1="320" x2="510" y2="385" />
  <line x1="390" y1="385" x2="360" y2="450" />
  <line x1="390" y1="385" x2="420" y2="450" />
  <line x1="510" y1="385" x2="480" y2="450" />
  <line x1="510" y1="385" x2="540" y2="450" />
</g>
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="450" cy="320" r="12" />
  <circle cx="390" cy="385" r="12" />
  <circle cx="510" cy="385" r="12" />
  <circle cx="360" cy="450" r="12" />
  <circle cx="420" cy="450" r="12" />
  <circle cx="480" cy="450" r="12" />
  <circle cx="540" cy="450" r="12" />
</g>
<text x="450" y="482">Hierarchical aggregation, uplink bottleneck</text>


<text x="750" y="288" font-weight="bold">Full mesh</text>
<g stroke="#555555" stroke-width="1.5">
  <line x1="750" y1="315" x2="821" y2="367" />
  <line x1="750" y1="315" x2="794" y2="451" />
  <line x1="750" y1="315" x2="706" y2="451" />
  <line x1="750" y1="315" x2="679" y2="367" />
  <line x1="821" y1="367" x2="794" y2="451" />
  <line x1="821" y1="367" x2="706" y2="451" />
  <line x1="821" y1="367" x2="679" y2="367" />
  <line x1="794" y1="451" x2="706" y2="451" />
  <line x1="794" y1="451" x2="679" y2="367" />
  <line x1="706" y1="451" x2="679" y2="367" />
</g>
<g fill="#4a90d9" stroke="#1f4e79" stroke-width="1.5">
  <circle cx="750" cy="315" r="12" />
  <circle cx="821" cy="367" r="12" />
  <circle cx="794" cy="451" r="12" />
  <circle cx="706" cy="451" r="12" />
  <circle cx="679" cy="367" r="12" />
</g>
<text x="750" y="482">n(n-1)/2 links, n-1 ports per node</text>
```

</g>
</svg>

#### Point-to-Point

Two nodes connected by a dedicated link. This is the building block of every other topology.

- **Strengths**: no arbitration, deterministic latency, simple fault isolation, full duplex.
- **Weaknesses**: $\frac{n(n-1)}{2}$ links if every pair needs a connection.
- **Robotics use**: encoder-to-drive links (e.g., serial encoder protocols), camera-to-compute (GigE Vision, CoaXPress), servo-drive-to-motor feedback.

#### Bus

All nodes tap one shared medium and arbitrate access.

- **Strengths**: minimal cabling, easy to add nodes, natural broadcast.
- **Weaknesses**: a shared-medium fault (short, missing termination) takes down all nodes; bandwidth is shared; stub length and node count are limited by signal integrity.
- **CAN / CAN FD**: differential twisted pair, 120 Ω termination at both ends, non-destructive bitwise arbitration (lower identifier wins), so the highest-priority message has bounded latency. Common guidance: about 1 Mbit/s up to roughly 40 m, with a longer length at lower bit rates; stubs kept very short. Verify against the transceiver datasheet and the applicable standard (e.g., ISO 11898-2, CiA 303-1). CAN FD raises the data-phase bit rate (commonly up to roughly 5 Mbit/s in practice, 8 Mbit/s nominal maximum) and the payload to 64 bytes.
- **RS-485 multi-drop** (Modbus RTU, PROFIBUS DP physical layer): differential pair, 32 standard unit loads per segment, up to about 1200 m at low rates, with throughput dropping as length grows (10 Mbit/s only over very short runs). Requires termination and biasing.
- **Robotics use**: gripper and tool-changer electronics, battery management, power distribution, low-cost joint modules, legacy PLC I/O.

#### Line (Daisy Chain)

Each device has two ports and forwards traffic to its neighbor. The physical layout is a bus-like chain, but every link is point-to-point.

- **Strengths**: minimal cable runs (ideal along a robot arm or conveyor), no external switches, per-link signal regeneration, easy hardware-assisted real-time forwarding.
- **Weaknesses**: latency grows with each device; a failed device or cable isolates everything downstream; traffic aggregates on links nearest the controller; hot-swap needs special support.
- **EtherCAT**: a single frame passes through every device using hardware "processing on the fly" in the EtherCAT slave controller, so each device adds only a small forwarding delay (on the order of 1 µs or less, depending on PHY and hardware). The line is closed logically at the last device. Supports line, tree, and star (with junctions); a second master port closes the line into a ring for cable redundancy.
- **PROFINET, POWERLINK, CC-Link IE Field**: line topologies using integrated 2-port switches. PROFINET IRT requires the topology to be engineered so time slots can be scheduled.

Expected number of devices isolated by a single node failure at a uniformly random position in a line of $n$ nodes (master at one end):

$$E[\text{isolated}]=\frac{n-1}{2}$$

#### Ring

Each node connects to two neighbors, closing the chain.

- **Strengths**: one extra link over a line gives tolerance to any single link failure; bounded diameter $\lfloor n/2\rfloor$ for bidirectional rings.
- **Weaknesses**: Ethernet has no frame TTL, so an unmanaged ring forms a **broadcast storm**. A ring protocol must block one path or duplicate frames. Recovery time is non-zero for blocking-based protocols.
- **Robotics use**: SERCOS III (ring or line), PROFINET with MRP, EtherNet/IP with DLR, EtherCAT cable redundancy, HSR for zero-recovery rings.

#### Star

Every node connects to a central hub or switch.

- **Strengths**: fault isolation per link, easy diagnostics and port-level security, simple expansion, PoE power delivery to cameras, lidar, and access points, compatible with commodity switched Ethernet.
- **Weaknesses**: the central device is a SPOF unless duplicated; more cabling (a home run per device); switch latency and queuing add jitter without TSN or priority scheduling.
- **Robotics use**: cell-level Ethernet, vision systems, ROS 2 compute clusters, Wi-Fi/5G access points, MQTT brokers, USB hubs.

#### Tree

A hierarchy of stars (or a connected acyclic graph).

- **Strengths**: matches organizational layering (field, cell, plant), contains broadcast domains, scales by adding tiers.
- **Weaknesses**: uplinks are bottlenecks. The oversubscription ratio is aggregate downlink capacity over uplink capacity; for example, 24 × 1 Gbit/s ports with 2 × 10 Gbit/s uplinks gives $24/20=1.2{:}1$. Each tier adds latency, and a failure near the root partitions large subtrees.
- **USB** is a tree (limited tier depth, shared host-controller bandwidth), a frequent surprise on robots with several cameras on one root port.

#### Mesh

- **Full mesh**: every pair is directly linked. Diameter 1, maximum fault tolerance, but $\frac{n(n-1)}{2}$ links and $n-1$ ports per node. It is practical only for very small $n$ (e.g., redundant controller pairs, or a handful of safety controllers).
- **Partial mesh**: selected redundant links added to a ring or tree. It balances cost against resilience and requires loop-handling (RSTP, TSN FRER, or routing).
- **Wireless mesh**: multi-hop routing over radio links (IEEE 802.11s, Zigbee, Thread, ad hoc networks for swarms).

#### Hybrid and Hierarchical

Real systems combine topologies by layer. Hierarchical models (e.g., the Purdue model and IEC 62443 zones and conduits) place field buses at the bottom, cell networks in the middle, and plant/enterprise networks on top, with segmentation points between them.

A **zonal architecture** (zone controllers aggregating local buses, connected to central compute through an Ethernet backbone) is a star-of-stars hybrid. [Inference] It is increasingly applied to complex robots and vehicles as a way to reduce wiring harness complexity.

---

### Quantitative Analysis

#### Latency

Per-frame **serialization time** on a link of rate $R$ with frame length $L$ bits:

$$t_{ser}=\frac{L}{R}$$

For a 1500-byte frame, $t_{ser}=120\,\mu s$ at 100 Mbit/s and $12\,\mu s$ at 1 Gbit/s. Copper propagation adds roughly 5 ns per meter.

For a path crossing $k$ **store-and-forward** switches, each with fabric delay $t_{fab}$:

$$T_{SF}=(k+1)\,t_{ser}+k\,t_{fab}$$

For a path through $k$ **cut-through / on-the-fly** devices, each with forwarding delay $t_{fwd}$:

$$T_{CT}=t_{ser}+k\,t_{fwd}$$

Worst-case latency across the whole network scales with diameter:

$$T_{max}\approx D\cdot t_{hop}$$

This is why long store-and-forward daisy chains scale poorly, while hardware-assisted on-the-fly forwarding (EtherCAT) or a flat star keeps latency low.

#### Bandwidth Concentration

In a line with the controller at one end, the link at position $k$ carries traffic of all devices at positions $\ge k$:

$$B_k=\sum_{i\ge k} b_i$$

The link nearest the controller carries the aggregate, so it must be dimensioned for the full load. EtherCAT avoids this concentration because one frame carries all devices' data.

#### Availability

For components in **series** (each must work), and **parallel** (any one suffices):

$$A_{series}=\prod_{i=1}^{n}A_i \qquad A_{parallel}=1-\prod_{i=1}^{n}(1-A_i)$$

Examples:

- A line of $n=10$ elements, each with $A=0.9999$ (a worst-case view in which any element's failure breaks the chain): $A\approx 0.9999^{10}\approx 0.99900$, about 8.8 hours of downtime per year.
- A dual-redundant star with two independent switches of $A=0.9995$ each: $A=1-(0.0005)^2=0.99999975$, about 7.9 seconds of downtime per year (assuming independent failures and instantaneous failover, which real protocols only approximate).

Common-cause failures (shared power supply, shared cable duct, shared firmware bug) break the independence assumption, so physically separate paths matter as much as logical redundancy.

#### Algebraic Connectivity

Using the graph Laplacian $L=D-A$, closed forms for $n$ nodes are:

| Topology | $\lambda_2$ |
| --- | --- |
| Line | $2\left(1-\cos\frac{\pi}{n}\right)$ |
| Ring | $2\left(1-\cos\frac{2\pi}{n}\right)$ |
| Star | $1$ |
| Full mesh | $n$ |

Higher $\lambda_2$ means faster consensus and more robust connectivity. For $n=7$: line $\approx 0.198$ ($\tau\approx5.05$), ring $\approx 0.753$ ($\tau\approx1.33$), star $=1$, full mesh $=7$.

---

### Mapping to Robotics and Automation

| Layer | Typical topology | Representative technologies | Notes |
| --- | --- | --- | --- |
| Inside the joint/actuator | Point-to-point, bus | SPI, I²C, UART, serial encoder links | Short distances; limited by pin count and EMI |
| Along the arm / axis chain | Line, bus | EtherCAT, CAN/CAN FD, RS-485 | Cable count through rotating joints and cable chains drives the choice |
| Cell level | Star, ring, hybrid | PROFINET (+MRP), EtherNet/IP (+DLR), switched Ethernet, TSN | Redundancy and segmentation here |
| Plant level | Tree, star-of-stars, partial mesh | Managed Ethernet, OPC UA, MQTT | VLANs, QoS, firewalls between zones |
| Fleet / mobile | Wireless star, mesh | Wi-Fi, 5G, 802.11s, ad hoc | Roaming, dynamic topology |
| Software layer | Pub-sub graph, broker | ROS 2/DDS, MQTT, OPC UA PubSub | Logical overlay independent of cabling |

Behavior of specific products varies with vendor firmware and configuration, so verify details against the device manuals.

#### Redundancy Mechanisms

| Mechanism | Standard | Topology | Behavior |
| --- | --- | --- | --- |
| STP / RSTP | IEEE 802.1D / 802.1w (now in 802.1Q) | Any with loops | Blocks redundant ports; reconvergence often hundreds of ms to seconds depending on topology and implementation |
| MRP | IEC 62439-2 | Ring | A Media Redundancy Manager blocks one ring port; configurable recovery profiles (e.g., 500/200/30/10 ms) |
| DLR | ODVA (EtherNet/IP) | Ring | Ring supervisor with beacon frames; millisecond-range recovery [Unverified exact figure; depends on ring size and vendor] |
| PRP | IEC 62439-3 | Two independent parallel LANs | Frames duplicated on LAN A/B; receiver discards duplicates; zero recovery time |
| HSR | IEC 62439-3 | Ring | Frames sent both directions around the ring; duplicates dropped; zero recovery time |
| EtherCAT cable redundancy | EtherCAT Technology Group | Line closed into ring by a second master port | Designed so a single break does not interrupt process data; verify against the master stack in use |
| TSN FRER | IEEE 802.1CB | Any topology with disjoint paths | Replicates a stream over separate paths and eliminates duplicates at the receiver |
| Dual-homing / link aggregation | IEEE 802.1AX | Star | Parallel links or ports to the same or different switches |

Safety protocols (PROFIsafe, CIP Safety, FSoE) follow the **black channel** principle: the safety layer detects corruption, loss, and delay regardless of topology. Topology therefore affects the *availability* of a safe function, not its integrity.

---

### Logical Topologies in Middleware

#### ROS 2 / DDS

ROS 2 communicates through DDS (RTPS). By default, participants discover each other through multicast (SPDP) and then exchange endpoint information (SEDP), producing a **peer-to-peer logical mesh** whose discovery traffic grows roughly with $n(n-1)$ ordered participant pairs. Consequences:

- Discovery overhead and multicast traffic become significant at scale, particularly over Wi-Fi where multicast is slow or filtered.
- Mitigations include domain partitioning (`ROS_DOMAIN_ID`), restricting discovery range (e.g., `ROS_AUTOMATIC_DISCOVERY_RANGE` in newer distributions [version-dependent]), unicast peer lists, a **Discovery Server** (client-server discovery, as supported by Fast DDS), or a router-based middleware such as Zenoh.
- Data flows remain direct publisher-to-subscriber (or via shared memory on one host), so the *data* topology differs from the *discovery* topology.

#### micro-ROS

Microcontrollers run micro-ROS clients that connect over serial or UDP to a **micro-ROS agent**, which bridges into the DDS network. The result is a star (or tree) of MCUs around each agent, with the agent as a SPOF for its subtree.

#### MQTT and OPC UA PubSub

MQTT is hub-and-spoke through a broker. The broker is a SPOF unless clustered or bridged, and it adds a hop but simplifies fan-out and wide-area connectivity. OPC UA PubSub can run broker-less over UDP multicast (suited to TSN-based cell networks) or brokered over MQTT/AMQP.

Physical star, logical publish-subscribe graph:

```mermaid
flowchart LR
    subgraph PHYS["Physical topology: switched star"]
        SW["Ethernet Switch"]
        A["Planner Node"] --- SW
        B["Perception Node"] --- SW
        C["Motion Controller"] --- SW
    end
    subgraph LOGI["Logical topology: DDS publish-subscribe"]
        P2["Perception"] -->|"/points"| PL2["Planner"]
        PL2 -->|"/trajectory"| M2["Motion Controller"]
        M2 -->|"/joint_states"| PL2
    end
```

---

### Wireless and Fleet Topologies

- **Infrastructure mode (star of access points)**: mobile robots associate to APs whose backhaul is wired (a tree). Roaming handover can cause latency spikes; fast-transition mechanisms (802.11r/k/v) and overlapping coverage help, but actual behavior varies by hardware.
- **Mesh (IEEE 802.11s, Zigbee, Thread)**: multi-hop routing (HWMP is the default path selection protocol in 802.11s) removes dependence on a single AP but adds per-hop latency and airtime contention.
- **Ad hoc / swarm networks (MANET)**: topology changes continuously with robot motion. Routing protocols such as AODV, OLSR, and batman-adv rebuild routes; control algorithms may need connectivity-maintenance constraints (keeping $\lambda_2>0$ as robots move).
- **Private 5G**: a star centered on the radio access network with a core network behind it. URLLC (ultra-reliable low-latency communication) targets are design goals defined by 3GPP; achieved latency depends on deployment and configuration.
- **Centralized vs. decentralized fleet coordination**: a central fleet manager is a star (simple, global view, SPOF); peer-to-peer coordination is a mesh (resilient, harder to reason about).

---

### Hybrid Reference Architecture

```mermaid
flowchart TD
    MES["MES / Fleet Manager"] --- CORE["Core Switch"]
    CORE --- SWA["Cell Switch A"]
    CORE --- SWB["Cell Switch B"]
    SWA ---|"MRP / RSTP ring"| SWB
    SWA --- PLC["Cell Controller"]
    SWB --- PLC
    PLC ---|"EtherCAT line"| D1["Servo Drive 1"]
    D1 --- D2["Servo Drive 2"]
    D2 --- D3["Servo Drive 3"]
    D3 --- IO["I/O Coupler"]
    PLC ---|"CAN bus"| CAN1["Gripper Node"]
    CAN1 --- CAN2["Tool Changer Node"]
    PLC ---|"PoE star"| CAM["Vision Camera"]
    PLC -.-|"Wi-Fi or 5G"| AMR["Mobile Robot"]
```

| Segment | Topology | Rationale |
| --- | --- | --- |
| Plant to cell | Star / tree with dual uplinks | Segmentation, scalable aggregation |
| Cell switches | Redundant ring or dual-homed | Survive a single switch or link failure |
| Servo drives | EtherCAT line | Minimal cable through the arm, low and deterministic latency |
| Gripper / tool changer | CAN bus | Few nodes, simple wiring through rotating interfaces |
| Vision | PoE star | Home-run cable carries power and data |
| Mobile robots | Wireless star (AP/5G) | Mobility; roaming design required |

---

### Practical Examples

**Example 1: Graph Metrics for Candidate Topologies**

The script builds seven-node versions of each topology and computes the metrics defined earlier. It requires `networkx`, `numpy`, and `scipy`.

```python
import networkx as nx
import numpy as np

N = 7  # a balanced binary tree of height 2 also has 7 nodes

topologies = {
    "line":         nx.path_graph(N),
    "ring":         nx.cycle_graph(N),
    "star":         nx.star_graph(N - 1),     # 1 hub + (N-1) leaves
    "tree":         nx.balanced_tree(2, 2),   # 2^(h+1)-1 = 7 nodes
    "partial mesh": nx.circulant_graph(N, [1, 2]),
    "full mesh":    nx.complete_graph(N),
}

print(f"{'topology':<14}{'links':>6}{'diam':>6}{'avg_hops':>10}"
      f"{'edge_conn':>11}{'SPOF':>6}{'max_deg':>9}{'lambda2':>9}")

for name, g in topologies.items():
    links = g.number_of_edges()
    diam = nx.diameter(g)
    avg_hops = nx.average_shortest_path_length(g)
    edge_conn = nx.edge_connectivity(g)
    spof = len(list(nx.articulation_points(g)))
    max_deg = max(d for _, d in g.degree())
    eigs = np.linalg.eigvalsh(nx.laplacian_matrix(g).toarray().astype(float))
    lambda2 = sorted(eigs)[1]
    print(f"{name:<14}{links:>6}{diam:>6}{avg_hops:>10.3f}"
          f"{edge_conn:>11}{spof:>6}{max_deg:>9}{lambda2:>9.3f}")
```

**Output**



```
topology       links  diam  avg_hops  edge_conn  SPOF  max_deg  lambda2
line               6     6     2.667          1     5        2    0.198
ring               7     3     2.000          2     0        2    0.753
star               6     2     1.714          1     1        6    1.000
tree               6     4     2.286          1     3        3    0.268
partial mesh      14     2     1.333          4     0        4    3.198
full mesh         21     1     1.000          6     0        6    7.000
```

The values follow from the closed-form results above (e.g., line $\lambda_2=2(1-\cos(\pi/7))\approx0.198$). The `SPOF` column counts articulation points (nodes whose failure partitions the network). The ring and meshes have none, while the line has five and the star has one (the hub). The ring doubles edge connectivity over the line for just one extra link, and the full mesh costs 21 links for connectivity 6.

**Example 2: Latency Model Across Topologies**

The model compares one-way latency from a controller to its farthest device for 16 devices. Per-hop values are illustrative, so replace them with datasheet figures.

```python
def serialization_us(frame_bytes: int, rate_mbps: float) -> float:
    """Time to clock a frame onto one link, in microseconds (bits / Mbit/s)."""
    return frame_bytes * 8 / rate_mbps

def store_and_forward_us(switches: int, frame_bytes: int,
                         rate_mbps: float, fabric_us: float) -> float:
    """One-way latency across `switches` store-and-forward hops (propagation ignored)."""
    return (switches + 1) * serialization_us(frame_bytes, rate_mbps) + switches * fabric_us

def on_the_fly_us(devices: int, frame_bytes: int,
                  rate_mbps: float, fwd_us: float) -> float:
    """One-way latency through `devices` cut-through / on-the-fly forwarders."""
    return serialization_us(frame_bytes, rate_mbps) + devices * fwd_us

FRAME, RATE = 128, 100           # bytes, Mbit/s
FABRIC_US, FWD_US = 3.0, 1.0     # illustrative per-hop values

scenarios = {
    "star (1 switch)":              store_and_forward_us(1, FRAME, RATE, FABRIC_US),
    "tree (2 switches)":            store_and_forward_us(2, FRAME, RATE, FABRIC_US),
    "line, store-and-forward (15)": store_and_forward_us(15, FRAME, RATE, FABRIC_US),
    "line, on-the-fly (15)":        on_the_fly_us(15, FRAME, RATE, FWD_US),
}
for name, t in scenarios.items():
    print(f"{name:<30}{t:>8.2f} us")
```

**Output**



```
star (1 switch)                  23.48 us
tree (2 switches)                36.72 us
line, store-and-forward (15)    208.84 us
line, on-the-fly (15)            25.24 us
```

A daisy chain is only competitive when each device forwards on the fly in hardware. With store-and-forward bridging, every hop re-pays the full serialization time, so latency grows linearly with chain length.

**Example 3: Worst-Case CAN Bus Load**

The classical CAN 2.0A (11-bit identifier) worst-case frame length, including bit stuffing and intermission, for $s$ data bytes is:

$$C=\left(8s+47+\left\lfloor\frac{34+8s-1}{4}\right\rfloor\right)\tau_{bit}$$

```python
from math import floor

def can_frame_bits_worst(data_bytes: int) -> int:
    """Worst-case bits for a classical CAN 2.0A frame incl. stuffing and intermission."""
    return 8 * data_bytes + 47 + floor((34 + 8 * data_bytes - 1) / 4)

BITRATE = 1_000_000   # 1 Mbit/s
messages = [          # name, payload bytes, period in microseconds
    ("joint_cmd",   8, 1_000),
    ("joint_state", 8, 1_000),
    ("heartbeat",   2, 100_000),
]

util = 0.0
for name, size, period_us in messages:
    bits = can_frame_bits_worst(size)
    c_us = bits * 1e6 / BITRATE
    util += c_us / period_us
    print(f"{name:<12} {bits:>4} bits  {c_us:>7.1f} us  load {c_us / period_us:>7.3%}")
print(f"total bus utilisation: {util:.1%}")
```

**Output**



```
joint_cmd     135 bits    135.0 us  load 13.500%
joint_state   135 bits    135.0 us  load 13.500%
heartbeat      75 bits     75.0 us  load  0.075%
total bus utilisation: 27.1%
```

A bus topology shares one medium, so the sum of all periodic loads must stay well below saturation. Designers often keep load under a conservative margin (a rule of thumb, not a standard) and then run a formal worst-case response-time analysis for the lowest-priority messages.

---

### Selection Guide

| Criterion | Line | Ring | Star | Tree | Bus | Mesh |
| --- | --- | --- | --- | --- | --- | --- |
| Cabling effort | Lowest | Low | High (home runs) | Medium | Lowest | Highest |
| Latency determinism | High if hardware forwarding | High | High with TSN or scheduling | Medium (more tiers) | High on priority-arbitrated buses | Variable (routing) |
| Single-failure tolerance | None | Link and device-bypass tolerant with protocol | Hub is SPOF unless duplicated | Root and uplinks are SPOFs | Medium-fault is SPOF | Highest |
| Scalability | Limited by accumulated delay | Moderate | Good | Best | Poor (node count, length) | Poor (links grow as $n^2$) |
| Diagnostics | Position-based | Good with supervisor | Excellent (per-port) | Excellent | Poor (shared medium) | Complex |
| Hot-swap / expansion | Needs support | Needs support | Easy | Easy | Easy | Complex |

**Decision heuristics**

1. Cable routing through joints or cable chains dominates inside the robot, so prefer a line or bus there, with a ring closure if availability demands it.
2. When per-port isolation, PoE, security, or diagnostics matter, prefer a managed star or tree.
3. When downtime cost is high, add a second path (ring, dual-homed, PRP/HSR, or TSN FRER) and put the two paths on physically separate routes.
4. Avoid long store-and-forward chains; either use hardware on-the-fly forwarding or flatten the topology.
5. Keep hard real-time traffic on a dedicated segment or scheduled class (TSN Qbv, IRT, dedicated fieldbus) rather than sharing with best-effort IT traffic.
6. For mobile and swarm robots, design for topology change (roaming, routing convergence, connectivity maintenance) rather than assuming a static graph.

---

### Design Pitfalls

- **Unmanaged Layer-2 loops**: Ethernet frames have no TTL, and a redundant link without RSTP, MRP, or an equivalent protocol produces a broadcast storm.
- **Long CAN stubs and missing terminators**: cause reflections and intermittent errors that appear only under load or temperature change.
- **Oversubscribed uplinks**: a tree that works at commissioning can fail once cameras and lidars are added.
- **Hidden single points of failure**: a shared power supply, a shared switch, a discovery server, or an MQTT broker may defeat apparent link redundancy.
- **Common-cause failures**: both redundant paths in the same cable duct, or both switches on the same firmware version with the same bug.
- **Cumulative clock error**: time synchronization (IEEE 1588 PTP, 802.1AS) accumulates jitter over hops unless transparent or boundary clocks are used correctly.
- **Multicast over Wi-Fi**: DDS discovery traffic can saturate the low basic rate used for multicast frames.
- **Voltage drop in daisy-chained power**: long chains of 24 V devices can undervolt downstream nodes.

### Security and Operations

- **Segmentation**: use VLANs and firewalls between zones (IEC 62443 zones and conduits). A flat network lets one compromised device reach every other.
- **Port-level control**: managed stars allow port security, 802.1X, and per-port monitoring; buses such as CAN have no built-in authentication, so protect them through gateways and physical access control.
- **Topology discovery and replacement**: LLDP (IEEE 802.1AB) lets controllers learn neighbors; PROFINET uses it for topology-based device naming, which enables tool-free device replacement.
- **Monitoring**: track link state, error counters, ring-supervisor events, and CAN error frames. A topology change event is often the earliest sign of cable or connector degradation.

---

**Conclusion**

Network topology determines how a robotic or automated system behaves under load and under failure. The graph metrics (diameter, connectivity, bisection width, algebraic connectivity) translate directly into latency bounds, fault tolerance, and scalability. Practical architectures are hybrids: lines or buses at the axis level for cabling economy, redundant rings or stars at cell level for availability, trees for plant aggregation, and wireless stars or meshes for mobility. Middleware such as DDS or MQTT forms a logical overlay whose own topology (peer-to-peer discovery or broker-centered) must be designed deliberately. The most reliable approach is to model candidate topologies quantitatively, identify SPOFs, budget worst-case latency, and then choose the protocols that provide the redundancy and determinism the application requires.

**Related Topics**

- Real-time industrial Ethernet protocols (EtherCAT, PROFINET IRT, SERCOS III, POWERLINK)
- Time-Sensitive Networking (802.1AS, 802.1Qbv, 802.1CB, 802.1Qci)
- CAN/CAN FD scheduling and worst-case response-time analysis
- Network redundancy protocols (RSTP, MRP, DLR, PRP/HSR) and failover testing
- DDS QoS, discovery tuning, and ROS 2 middleware selection (including Zenoh)
- Wireless robotics networking: Wi-Fi roaming, private 5G, MANET routing
- Distributed consensus and connectivity maintenance in multi-robot systems
- Network segmentation and security (IEC 62443, zones and conduits)
- Zonal and centralized compute architectures for complex robots
- Network simulation and digital-twin validation of topologies
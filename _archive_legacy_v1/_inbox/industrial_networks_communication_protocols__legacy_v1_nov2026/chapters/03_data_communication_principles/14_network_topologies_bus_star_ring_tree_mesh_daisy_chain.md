## Network Topologies: Bus, Star, Ring, Tree, Mesh, Daisy Chain


### Introduction

A **network topology** describes how the nodes of a communication network are connected. It has two views:

- **Physical topology**: the actual layout of cables, connectors, switches and devices on the plant floor.
- **Logical topology**: the path that data and access rights follow, regardless of cabling. For example, a physical star of RS-485 repeaters can behave as a logical bus, and a PROFIBUS token ring runs as a logical ring on a physical bus.

Topology affects almost every engineering property of an industrial network:

- **Cabling cost and installation effort**: cable length, number of connectors, accessibility of cabinets.
- **Determinism and latency**: number of hops and shared segments between two nodes.
- **Availability**: the effect of a cable break, connector fault or node failure.
- **Scalability**: how easily nodes can be added or removed during operation.
- **Diagnostics**: how easily a fault can be localized.
- **Media access**: shared topologies (bus) need a media access method, whereas point-to-point topologies (star with switch) do not.

This reference covers the six classic topologies: bus, star, ring, tree, mesh and daisy chain. For each it gives the structure, key formulas, industrial implementations, failure behavior, strengths and limitations.

```mermaid
flowchart LR
    T["Network Topologies"] --> SH["Shared medium"]
    T --> PP["Point-to-point links"]
    SH --> BUS["Bus"]
    PP --> STAR["Star"]
    PP --> RING["Ring"]
    PP --> TREE["Tree - hierarchical star"]
    PP --> MESH["Mesh - full or partial"]
    PP --> DC["Daisy chain - line"]
```

### Foundational Concepts

#### Graph Model

A network can be modeled as a graph $G = (V, E)$, where vertices $V$ are nodes (devices, switches) and edges $E$ are links. The following metrics describe a topology.

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Node degree | Number of links attached to a node | Port count per device or switch |
| Diameter | Longest shortest path between any two nodes, in hops | Worst-case latency |
| Link count | $\lvert E \rvert$ | Cabling cost |
| Bisection width | Minimum links to cut to split the network into two equal halves | Bandwidth between halves |
| Connectivity | Minimum node or link failures that disconnect the network | Fault tolerance |
| Path diversity | Number of independent paths between two nodes | Redundancy, load balancing |

#### Link Count and Diameter for $N$ Nodes

| Topology | Links | Diameter (hops) | Typical node degree |
| --- | --- | --- | --- |
| Bus (shared) | 1 shared segment | 1 (shared medium) | 1 (drop) |
| Daisy chain (line) | $N-1$ | $N-1$ | 2 (1 at ends) |
| Ring | $N$ | $\lfloor N/2 \rfloor$ (bidirectional) or $N-1$ (unidirectional) | 2 |
| Star (single hub or switch) | $N$ | 2 (through the hub) | 1 per node, $N$ at hub |
| Tree (balanced, fan-out $k$, depth $d$) | $N-1$ | $2d$ | up to $k+1$ |
| Full mesh | $N(N-1)/2$ | 1 | $N-1$ |
| Partial mesh | between $N$ and $N(N-1)/2$ | design dependent | design dependent |

For a full mesh, the number of links grows as $O(N^2)$, which quickly becomes impractical. For $N = 10$ there are 45 links, and for $N = 50$ there are 1225.

#### Switched versus Shared Segments

- A **shared** segment (bus, hub, wireless channel) places all nodes in a single collision or arbitration domain. Bandwidth is divided among nodes, and a media access method (polling, token, CSMA/CD, CSMA/CR) is required.
- A **switched** segment (star or tree with switches) gives each link its own bandwidth in full-duplex mode, with no collisions. Latency is then determined by store-and-forward or cut-through delay per hop and by queueing at output ports.

#### Per-Hop Latency Model

For a switched network with $h$ hops, the one-way latency of a frame of $L$ bits at link rate $R$ is approximately:

$$T = h \cdot \left( \frac{L}{R} + t_{proc} \right) + \sum_{i=1}^{h} \frac{d_i}{v} + T_{queue}$$

where $t_{proc}$ is the switch or node forwarding delay, $d_i$ is the length of link $i$, $v$ is the signal propagation speed (about $2 \times 10^8$ m/s in copper or fiber) and $T_{queue}$ is the total queueing delay. For store-and-forward switching, each hop adds a full frame serialization time $L/R$. Cut-through switching reduces this to the time needed to read the header.

**Example**

Latency of a 100-byte frame crossing different hop counts on 100 Mbit/s links with 5 µs processing delay per hop, 50 m links and no queueing:

```python
V = 2e8  # propagation speed, m/s

def latency_us(hops, frame_bytes=100, rate=100e6, t_proc_us=5, link_m=50):
    ser = frame_bytes * 8 / rate * 1e6
    prop = link_m / V * 1e6
    return hops * (ser + t_proc_us + prop)

for h in (1, 3, 8, 20):
    print(f"{h:>2} hops: {latency_us(h):7.1f} us")
```

**Output**

```plaintext
 1 hops:    13.3 us
 3 hops:    39.8 us
 8 hops:   106.2 us
20 hops:   265.6 us
```

Latency grows linearly with the hop count. A topology with a long chain of devices therefore has a worse worst-case latency than a star or tree with the same node count.

### Bus Topology

#### Structure

In a **bus topology**, all nodes connect to a single shared cable (the **trunk** or **backbone**) through short connections called **drops** or **stubs**. All nodes see all transmissions, so a media access method must arbitrate use of the medium.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 220" width="760" height="220" role="img" aria-labelledby="busTitle">
<title id="busTitle">Bus Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Bus Topology (svg_diagram)</text>
<line x1="60" y1="110" x2="700" y2="110" stroke="currentColor" stroke-width="3" />
<rect x="40" y="96" width="14" height="28" fill="#ef4444" fill-opacity="0.6" stroke="currentColor" />
<rect x="706" y="96" width="14" height="28" fill="#ef4444" fill-opacity="0.6" stroke="currentColor" />
<text x="47" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Term.</text>
<text x="713" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Term.</text>
<line x1="150" y1="110" x2="150" y2="70" stroke="currentColor" stroke-width="2" />
<rect x="115" y="40" width="70" height="30" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="150" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node A</text>
<line x1="270" y1="110" x2="270" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="235" y="150" width="70" height="30" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="270" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node B</text>
<line x1="390" y1="110" x2="390" y2="70" stroke="currentColor" stroke-width="2" />
<rect x="355" y="40" width="70" height="30" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="390" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node C</text>
<line x1="510" y1="110" x2="510" y2="150" stroke="currentColor" stroke-width="2" />
<rect x="475" y="150" width="70" height="30" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="510" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node D</text>
<line x1="630" y1="110" x2="630" y2="70" stroke="currentColor" stroke-width="2" />
<rect x="595" y="40" width="70" height="30" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="630" y="60" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node E</text>
<text x="380" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Shared trunk with terminators at both ends, nodes attach through short drops</text>
</svg>

#### Characteristics

- **Shared bandwidth**: total capacity is divided among active nodes.
- **Termination**: both ends of a transmission line need a terminator that matches the cable's characteristic impedance (for example 120 Ω for RS-485 and CAN, 150 Ω for PROFIBUS cable, 50 Ω for 10BASE2 coax). Missing or doubled terminators cause reflections that corrupt data.
- **Passive tapping**: in many fieldbuses, nodes attach to the trunk without regenerating the signal, so a failed node's power loss need not interrupt the bus.
- **Stub length limits**: long drops cause reflections. Rules of thumb tie the maximum stub length to the bit rate (for CAN, stubs are typically kept to well under a few meters at high speeds, and shorter as the bit rate rises).
- **Segment limits**: the number of nodes and the total length per segment are limited by driver strength, cable attenuation and propagation delay. Repeaters extend a segment but add delay and another segment to terminate.

#### Industrial Implementations

| Technology | Bus characteristics |
| --- | --- |
| Modbus RTU on RS-485 | Up to 32 unit loads per segment (more with high-impedance transceivers), up to about 1200 m at low baud rates, two-wire half-duplex, 120 Ω termination |
| PROFIBUS-DP (RS-485) | Up to 32 stations per segment, up to 126 addresses with repeaters, segment length depends on baud rate (about 1200 m at 93.75 kbit/s down to about 100 m at 12 Mbit/s) |
| CAN / CANopen / DeviceNet | Two-wire differential bus with 120 Ω terminators. Maximum length trades off against bit rate (about 40 m at 1 Mbit/s, about 500 m at 125 kbit/s). |
| Foundation Fieldbus H1 | 31.25 kbit/s, up to 1900 m per segment, trunk and spur topology |
| 10BASE-T1S (IEEE 802.3cg) | Multidrop single-pair Ethernet bus, shared among up to 8 or more nodes depending on the PHY and segment definition |
| Legacy 10BASE2 / 10BASE5 | Coaxial shared Ethernet buses, now obsolete |

Figures are typical values from the relevant standards or manufacturer guidance. Verify limits against the specification and the cable and transceivers used.

#### Failure Behavior

- A **break in the trunk** splits the network into two terminated-incorrectly segments. Reflections can disrupt even the segments that remain physically connected.
- A **short circuit** or a faulty transceiver that holds the line can silence the whole bus.
- A **faulty node** that transmits continuously (a "babbling idiot") blocks all traffic unless a bus guardian or error confinement mechanism limits it. CAN controllers use error counters to move a faulty node to the bus-off state.
- Fault localization is difficult because all nodes are on the same wire. Tools include time domain reflectometry (TDR), bus analyzers and segmentation with repeaters or diagnostic modules.

#### Strengths and Weaknesses

- **Strengths**: least cable, simple wiring, cheap node hardware, easy to add a node by tapping the trunk, and no switches or hubs required.
- **Weaknesses**: shared bandwidth, a single fault can disable the whole segment, difficult fault localization, performance limited by length and node count, and the need for correct termination and shielding.

### Star Topology

#### Structure

In a **star topology**, every node connects through its own dedicated link to a **central device**, which may be a hub, a switch, a repeater, a controller or a gateway. All traffic between nodes passes through the center.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="starTitle">
<title id="starTitle">Star Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Star Topology (svg_diagram)</text>
<line x1="380" y1="160" x2="170" y2="80" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="160" x2="590" y2="80" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="160" x2="130" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="160" x2="630" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="160" x2="260" y2="265" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="160" x2="500" y2="265" stroke="currentColor" stroke-width="2" />
<rect x="335" y="140" width="90" height="40" rx="6" fill="#f59e0b" fill-opacity="0.5" stroke="currentColor" />
<text x="380" y="165" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Switch</text>
<rect x="125" y="62" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="170" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PLC</text>
<rect x="545" y="62" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="590" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">HMI</text>
<rect x="85" y="172" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="130" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drive</text>
<rect x="585" y="172" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="630" y="195" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">I/O</text>
<rect x="215" y="247" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="260" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Camera</text>
<rect x="455" y="247" width="90" height="36" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="500" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Sensor</text>
</svg>

#### Characteristics

- **Dedicated links**: a cable fault affects only one node.
- **Central dependency**: the central device is a single point of failure for the whole star.
- **Hub versus switch**: a hub repeats frames to all ports, so it forms one shared collision domain. A switch learns addresses and forwards frames only to the destination port, giving each full-duplex port its own bandwidth.
- **Port count limits growth**: adding nodes needs free ports or another switch (leading to a tree).
- **Easy diagnostics**: per-port link LEDs, counters and management interfaces localize faults quickly.
- **Cable length**: each link is limited by the medium, for example 100 m for twisted-pair Ethernet (100BASE-TX, 1000BASE-T), longer for fiber.

#### Switched Industrial Ethernet in a Star

A single industrial switch with $N$ ports provides $N$ independent full-duplex links. Maximum throughput through a non-blocking switch is the sum of port rates, bounded by the backplane capacity. The worst-case latency for a frame is its serialization time on the input link, the switching delay, and queueing and serialization on the output port. When several nodes send to one destination (for example many I/O devices reporting to one controller), the **output port of the controller becomes the bottleneck** and the queue grows, which is called **incast** congestion.

**Example**

Utilization of the controller's uplink in a star with 30 I/O devices, each sending a 60-byte payload (plus 70 bytes of overhead) every 4 ms, on a 100 Mbit/s link:

```python
devices = 30
frame_bytes = 60 + 70
cycle_s = 4e-3
rate = 100e6

bits_per_s = devices * frame_bytes * 8 / cycle_s
print(f"load on controller port: {bits_per_s/1e6:.2f} Mbit/s")
print(f"utilization            : {bits_per_s/rate*100:.1f} %")
```

**Output**

```plaintext
load on controller port: 7.80 Mbit/s
utilization            : 7.8 %
```

If all 30 devices happen to transmit at the same instant, the burst of 30 frames queues at the controller's port, so the last frame waits for about 29 serialization times of a 130-byte frame (roughly 300 µs at 100 Mbit/s). Phase offsetting transmissions, or a faster uplink, reduces this effect.

#### Industrial Implementations

| Technology | Star characteristics |
| --- | --- |
| Switched Ethernet (PROFINET, EtherNet/IP, Modbus/TCP, OPC UA) | Devices connect to managed industrial switches over copper or fiber |
| IO-Link | Each device has a dedicated point-to-point link to a master port (up to 20 m cable) |
| AS-Interface with star distribution | Typically a bus or tree on a flat cable, although star wiring is possible through passive distributors |
| RS-485 with star hubs or repeaters | Several segments joined through an active star coupler (each branch terminated separately) |
| Wireless (Wi-Fi, WirelessHART, Bluetooth) | Nodes connect to an access point or gateway in a star arrangement |
| Active star couplers in optical fieldbuses | Used in some PROFIBUS and Interbus installations |

#### Failure Behavior

- A **cable break or connector fault** isolates one node, and others are unaffected.
- A **switch failure** disconnects every node attached to it. Redundant designs duplicate the switch and network paths (for example dual homing, PRP).
- Switch **power loss** must be considered in cabinet power design. Redundant power inputs are common on industrial switches.
- Broadcast storms and loops (when additional links create cycles) can disable a switched star unless spanning tree or equivalent loop protection is configured.

#### Strengths and Weaknesses

- **Strengths**: simple fault isolation, easy to add or remove a node, no interference between nodes' links, full bandwidth per port with switches, and mature management and diagnostics.
- **Weaknesses**: needs more cable than a bus, the center is a single point of failure, port count and central device cost limit size, and cable runs to a central cabinet can be long.

### Ring Topology

#### Structure

In a **ring topology**, each node connects to exactly two neighbors, and the last node connects back to the first, forming a closed loop. Data travels around the ring from node to node. In a **unidirectional** ring all traffic goes the same way, and in a **bidirectional** (or dual) ring traffic may use either direction or both rings.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="ringTitle">
<title id="ringTitle">Ring Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Ring Topology (svg_diagram)</text>
<line x1="380" y1="70" x2="530" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="530" y1="120" x2="530" y2="210" stroke="currentColor" stroke-width="2" />
<line x1="530" y1="210" x2="380" y2="260" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="260" x2="230" y2="210" stroke="currentColor" stroke-width="2" />
<line x1="230" y1="210" x2="230" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="230" y1="120" x2="380" y2="70" stroke="currentColor" stroke-width="2" />
<rect x="345" y="50" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="380" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 1</text>
<rect x="495" y="103" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="530" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 2</text>
<rect x="495" y="193" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="530" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 3</text>
<rect x="345" y="243" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="380" y="265" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 4</text>
<rect x="195" y="193" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="230" y="215" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 5</text>
<rect x="195" y="103" width="70" height="34" rx="4" fill="#f59e0b" fill-opacity="0.5" stroke="currentColor" />
<text x="230" y="125" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node 6</text>
<text x="380" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Closed loop</text>
<text x="380" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">(Node 6 acts as redundancy manager)</text>
</svg>

#### Characteristics

- **Point-to-point links**: each link joins two nodes, so every node regenerates the signal (a repeater function). Link length, not total ring length, is limited by the medium.
- **Deterministic forwarding**: data passes through every node between source and destination, so latency depends on position and node delay.
- **Logical rings on physical buses**: token passing protocols such as PROFIBUS token passing among masters form a logical ring.
- **Mean hop count**: in a bidirectional ring of $N$ nodes, the average distance between two nodes is about $N/4$ hops and the worst case is $\lfloor N/2 \rfloor$. In a unidirectional ring, the average is about $N/2$ and the worst case is $N-1$.
- **Redundancy**: a single break leaves a line topology, so communication continues if the ring can reconfigure.

#### Ring Redundancy Protocols

A closed ring of Ethernet switches contains a loop, so a loop-prevention mechanism is required. Industrial ring protocols block one link in normal operation and unblock it when a failure is detected.

| Protocol | Standard / origin | Typical reconfiguration time | Notes |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1D / 802.1w | Hundreds of ms to seconds (depends on ring size and implementation) | General purpose, widely supported, often too slow for tight control loops |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | Typically up to 200 ms (profiles from 500 ms down to 10 ms) | Used in PROFINET. A redundancy manager (MRM) blocks one port, and clients (MRC) forward. |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Zero (seamless) | Frames are sent in both ring directions, and duplicates are discarded. Used in substations. |
| DLR (Device Level Ring) | ODVA, EtherNet/IP | Typically in the low tens of ms | A ring supervisor blocks one port and monitors with beacon frames |
| Vendor ring protocols | Various (for example Turbo Ring, HIPER-Ring, S-Ring) | Vendor specific, often tens of ms to a few hundred ms | Proprietary, only interoperable within one vendor's switches |
| EtherCAT ring/cable redundancy | Beckhoff, ETG | Seamless | A second master port closes the line into a ring |
| ERPS | ITU-T G.8032 | Typically below 50 ms in specification targets | Carrier Ethernet ring protection |

Reconfiguration times are typical or specification-target values. Actual times depend on ring size, link type, switch hardware and configuration, so verify them against the product documentation and test the specific installation.

```mermaid
sequenceDiagram
    participant RM as Redundancy Manager
    participant N1 as Node 1
    participant N2 as Node 2
    participant N3 as Node 3
    Note over RM: Normal operation - one ring port is blocked for user traffic
    RM->>N1: Test frames via port A
    N1->>N2: Forward test frames
    N2->>N3: Forward test frames
    N3->>RM: Test frames arrive on port B
    Note over N2,N3: Link between Node 2 and Node 3 fails
    N2->>RM: Link-down notification
    Note over RM: Test frames stop arriving - RM unblocks its port
    RM->>N3: Traffic now flows through both ends of the line
    Note over RM,N3: Ring becomes a line and communication resumes
```

#### Industrial Implementations

| Technology | Ring characteristics |
| --- | --- |
| PROFINET with MRP | Switches and devices with two ports form a ring with a media redundancy manager |
| EtherNet/IP with DLR | Devices with embedded two-port switches form a ring, and a supervisor manages it |
| EtherCAT | A line becomes a ring when the last slave returns through the second master port, providing cable redundancy |
| SERCOS III | Ring or line, a ring tolerates a single break with a second telegram direction |
| IEC 61850 substations | HSR or PRP, or RSTP rings of switches |
| POWERLINK | Ring with a redundancy-capable master, or standard line/tree wiring |
| Legacy token ring (IEEE 802.5), FDDI | Historic ring technologies, now largely obsolete |
| Interbus | Summation-frame ring with a master and slaves in a physical ring that returns on the same cable |

#### Reconfiguration Time Consequences

If the ring protocol takes $T_{rec}$ to restore connectivity after a break, any cyclic connection with watchdog time $T_{wd} < T_{rec}$ will fault and stop. Designers therefore require:

$$T_{rec} + T_{margin} < T_{wd} = k \cdot T_c$$

where $T_c$ is the cycle time and $k$ the number of tolerated lost cycles.

**Example**

```python
def ring_ok(recovery_ms, cycle_ms, k, margin_ms=5):
    watchdog = k * cycle_ms
    return recovery_ms + margin_ms < watchdog, watchdog

cases = [("MRP 200 ms", 200, 8, 4), ("MRP 200 ms", 200, 32, 4),
         ("MRP 30 ms", 30, 8, 4), ("RSTP 1000 ms", 1000, 32, 4)]
for name, rec, cycle, k in cases:
    ok, wd = ring_ok(rec, cycle, k)
    print(f"{name:>14}, cycle={cycle:>2} ms, k={k}: watchdog={wd:>3} ms -> {'OK' if ok else 'FAULT'}")
```

**Output**

```plaintext
    MRP 200 ms, cycle= 8 ms, k=4: watchdog= 32 ms -> FAULT
    MRP 200 ms, cycle=32 ms, k=4: watchdog=128 ms -> FAULT
     MRP 30 ms, cycle= 8 ms, k=4: watchdog= 32 ms -> OK
   RSTP 1000 ms, cycle=32 ms, k=4: watchdog=128 ms -> FAULT
```

Slow ring recovery can stop an application even though the network heals, so the ring protocol profile and the application watchdog must be selected together.

#### Failure Behavior

- A **single link or node failure** in a redundant ring leaves a working line. Traffic resumes after the reconfiguration time.
- **Two failures** split the ring into two isolated segments.
- In a ring without redundancy (for example unidirectional token ring, Interbus), a single break stops all communication unless a bypass relay or ring wrap-around exists.
- Node power loss can interrupt a ring unless the node has a bypass relay or the ring protocol handles it. Ethernet devices with embedded two-port switches usually lose forwarding when unpowered, so power distribution matters.

#### Strengths and Weaknesses

- **Strengths**: single-fault tolerance with modest extra cable (one extra link compared with a line), no central device, deterministic behavior, and good use in plants where cabling naturally follows a loop.
- **Weaknesses**: latency grows with the number of nodes, ring protocols add configuration and recovery time, a second failure partitions the network, adding or removing a node can interrupt the ring, and mixed-vendor ring protocols often do not interoperate.

### Tree Topology

#### Structure

A **tree topology** (hierarchical or extended star) combines stars in a hierarchy. A root node connects to second-level nodes, which connect to lower-level nodes. There is exactly one path between any two nodes, so there are no loops.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="treeTitle">
<title id="treeTitle">Tree Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Tree Topology (svg_diagram)</text>
<line x1="380" y1="80" x2="210" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="80" x2="550" y2="150" stroke="currentColor" stroke-width="2" />
<line x1="210" y1="170" x2="120" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="210" y1="170" x2="210" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="210" y1="170" x2="300" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="550" y1="170" x2="460" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="550" y1="170" x2="550" y2="240" stroke="currentColor" stroke-width="2" />
<line x1="550" y1="170" x2="640" y2="240" stroke="currentColor" stroke-width="2" />
<rect x="330" y="50" width="100" height="34" rx="6" fill="#f59e0b" fill-opacity="0.5" stroke="currentColor" />
<text x="380" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Core switch</text>
<rect x="160" y="150" width="100" height="34" rx="6" fill="#f59e0b" fill-opacity="0.35" stroke="currentColor" />
<text x="210" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Cell switch A</text>
<rect x="500" y="150" width="100" height="34" rx="6" fill="#f59e0b" fill-opacity="0.35" stroke="currentColor" />
<text x="550" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Cell switch B</text>
<rect x="85" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="120" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PLC 1</text>
<rect x="175" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="210" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drive 1</text>
<rect x="265" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="300" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">I/O 1</text>
<rect x="425" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="460" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">PLC 2</text>
<rect x="515" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="550" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drive 2</text>
<rect x="605" y="240" width="70" height="32" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="640" y="261" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">I/O 2</text>
</svg>

#### Characteristics

- **Hierarchy matches plant structure**: plant, area, cell and machine levels map naturally to core, distribution and access switches. This is the basis of the Purdue model and typical industrial zone designs.
- **Uplink concentration**: a switch near the root carries the traffic of everything below it, so uplinks need more bandwidth. The **oversubscription ratio** is the sum of downstream port rates divided by the uplink rate.
- **Node count**: for a balanced tree with fan-out $k$ and depth $d$, the number of leaf nodes is $k^d$ and total nodes (including switches) is $(k^{d+1}-1)/(k-1)$.
- **Single path**: removes loops, so no spanning tree is needed in a pure tree, but there is also no redundancy.
- **Latency**: worst-case hop count between two leaf nodes in different branches is $2d$, so deeper trees add latency for cross-branch traffic.

**Example**

Switch count and oversubscription in a 3-level tree with fan-out 4 (4 cell switches under the core, 4 devices-switches under each), 100 Mbit/s device links and 1 Gbit/s uplinks:

```python
k, d = 4, 3
leaf_nodes = k ** d
total = (k ** (d + 1) - 1) // (k - 1)
print("leaf nodes     :", leaf_nodes)
print("total nodes    :", total)
print("worst-case hops:", 2 * (d))

downstream_mbps = k * 100         # 4 devices per access switch at 100 Mbit/s
uplink_mbps = 1000
print(f"oversubscription at access uplink: {downstream_mbps/uplink_mbps:.2f}:1")

downstream_mbps = k * 1000        # 4 access switches per distribution, 1 Gbit/s each
uplink_mbps = 1000
print(f"oversubscription at distribution uplink: {downstream_mbps/uplink_mbps:.2f}:1")
```

**Output**

```plaintext
leaf nodes     : 64
total nodes    : 85
worst-case hops: 6
oversubscription at access uplink: 0.40:1
oversubscription at distribution uplink: 4.00:1
```

The access layer is comfortably under-subscribed, but the distribution layer is oversubscribed 4:1. If all 64 leaf devices were to send to a server at the root at full rate, the distribution uplinks would congest. In practice, process traffic rarely approaches this worst case, but cross-branch cyclic traffic should be analyzed explicitly.

#### Industrial Implementations

| Technology | Tree characteristics |
| --- | --- |
| Switched industrial Ethernet | Core, distribution and access switches arranged hierarchically, with ring or redundant uplinks added where needed |
| PROFIBUS-PA / FF H1 with couplers | A trunk from the controller side connects through segment couplers to spurs and field devices (trunk-and-spur / tree) |
| AS-Interface | Flat-cable bus with branches (tree-like), repeaters and extension plugs extend reach |
| CC-Link IE Field, EtherNet/IP | Switched star-of-stars with line or ring branches |
| PROFINET | Line, star and tree combinations, with devices having integrated two or three port switches |
| Wireless mesh and cluster-tree (IEEE 802.15.4, ZigBee) | Coordinator, routers and end devices in hierarchical clusters |
| Structured cabling (TIA-1005, ISO/IEC 11801-3) | Industrial premises cabling follows the tree layout (campus, building, floor) |

#### Failure Behavior

- A **leaf link failure** isolates one device.
- A **switch or uplink failure** isolates the entire subtree below it, so the impact grows towards the root.
- The root (**core**) is a critical single point of failure. Production networks add redundant cores, dual uplinks and ring or mesh redundancy at upper layers.
- Because there is exactly one path, redundancy must be added deliberately, which converts parts of the tree into rings or partial meshes.

#### Strengths and Weaknesses

- **Strengths**: scales to large installations, maps to plant structure, localizes faults and traffic within subtrees, supports segmentation (VLANs, zones and conduits), and is flexible to extend.
- **Weaknesses**: uplink bottlenecks, failures near the root have wide impact, deeper trees raise latency, and the many switches increase cost, configuration and management effort.

### Mesh Topology

#### Structure

In a **mesh topology**, nodes have multiple links to other nodes, giving multiple independent paths between endpoints. A **full mesh** connects every node to every other node. A **partial mesh** connects only selected pairs, which is far more common in practice.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="meshTitle">
<title id="meshTitle">Partial Mesh Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Partial Mesh Topology (svg_diagram)</text>
<line x1="150" y1="90" x2="380" y2="70" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="70" x2="610" y2="90" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="90" x2="150" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="610" y1="90" x2="610" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="230" x2="380" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="250" x2="610" y2="230" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="70" x2="380" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="150" y1="90" x2="380" y2="250" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<line x1="610" y1="90" x2="380" y2="250" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<rect x="115" y="72" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="150" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node A</text>
<rect x="345" y="52" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="380" y="74" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node B</text>
<rect x="575" y="72" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="610" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node C</text>
<rect x="115" y="212" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="150" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node D</text>
<rect x="345" y="232" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="380" y="254" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node E</text>
<rect x="575" y="212" width="70" height="34" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="610" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Node F</text>
<text x="380" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Solid links: base mesh. Dashed links: added paths for extra redundancy</text>
</svg>

#### Characteristics

- **Multiple paths**: when a link or node fails, traffic uses another path. The number of independent paths between two nodes is the **path diversity**.
- **Link count**: a full mesh needs $N(N-1)/2$ links and $N-1$ ports per node, so it is feasible only for small $N$ (for example a core of 3 to 6 switches).
- **Routing or path control is required**: data must be steered. In wired Ethernet this uses spanning tree variants, shortest path bridging (IEEE 802.1aq), IP routing (OSPF), or protocols such as ERPS and MRP for ring segments. In wireless meshes, nodes route for one another using mesh routing protocols.
- **Wired versus wireless mesh**: in a wireless mesh the links are radio links and path diversity exists because nodes can hear several neighbors. Link quality varies, so routing adapts continually.
- **Connectivity**: the network remains connected after any $f$ failures if its node (or link) connectivity exceeds $f$.

#### Redundancy Arithmetic

For a full mesh of $N$ nodes, each pair has $N-1$ node-disjoint paths (one direct, and $N-2$ via each other node). The network tolerates up to $N-2$ link failures at any given pair without disconnecting. Cost grows quadratically:

$$L_{full} = \frac{N(N-1)}{2}, \qquad P_{node} = N-1$$

**Example**

```python
def full_mesh(n):
    return n * (n - 1) // 2, n - 1

print(f"{'N':>3} {'links':>6} {'ports/node':>11}")
for n in (3, 4, 6, 10, 20, 50):
    links, ports = full_mesh(n)
    print(f"{n:>3} {links:>6} {ports:>11}")
```

**Output**

```plaintext
  N  links  ports/node
  3      3           2
  4      6           3
  6     15           5
 10     45           9
 20    190          19
 50   1225          49
```

Because of this quadratic growth, large networks use a **partial mesh**, typically a full or near-full mesh at the core and tree or ring connections at the edges.

#### Industrial Implementations

| Technology | Mesh characteristics |
| --- | --- |
| WirelessHART | Self-organizing mesh in which every field device can route for others, with a network manager assigning paths and TDMA slots |
| ISA100.11a | Mesh and star-mesh with backbone routers |
| ZigBee, Thread, 6TiSCH (IEEE 802.15.4) | Mesh routing among low-power nodes (RPL routing in 6TiSCH) |
| Wireless Wi-Fi mesh (IEEE 802.11s and vendor systems) | Used for AGV and mobile equipment coverage areas |
| Core switch meshes | Redundant interconnection of core or distribution switches (for example dual-homed uplinks, stacked or MLAG designs) |
| Dual-network designs (PRP, IEC 62439-3) | Two independent LANs give two disjoint paths, with duplicate frame elimination at each node |
| Substation and power utility networks | Mesh at the WAN level with MPLS or SDH |

#### Failure Behavior

- **Single failures** are usually invisible to the application if rerouting is fast, and **multiple failures** are tolerated up to the connectivity of the design.
- **Convergence time** after a failure depends on the protocol (milliseconds for hardware-based protection, seconds for routing protocol convergence). It must be compared against application watchdog times as for rings.
- **Loops** in a wired Layer 2 mesh cause broadcast storms unless prevented by a loop-avoidance protocol.
- **Wireless mesh latency** is not fixed, because the number of hops and retransmissions varies with interference. [Inference] Deterministic behavior in wireless meshes requires scheduled access (TDMA with channel hopping, as in WirelessHART) and still tolerates only limited latency variation.

#### Strengths and Weaknesses

- **Strengths**: highest redundancy and fault tolerance, load balancing across paths, no single point of failure when designed properly, and good coverage in wireless installations.
- **Weaknesses**: highest cost and cabling effort in wired form, complex configuration and routing, harder to predict latency, more difficult to test and troubleshoot, and an increased risk of loops or routing instabilities.

### Daisy Chain Topology

#### Structure

In a **daisy chain** (line topology), nodes are connected in series: node 1 to node 2, node 2 to node 3, and so on. It is a ring with the closing link omitted, and it is also a bus-like arrangement implemented with point-to-point links. Each node, except the two at the ends, has two neighbors and forwards traffic between them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 170" width="760" height="170" role="img" aria-labelledby="chainTitle">
<title id="chainTitle">Daisy Chain Topology (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Daisy Chain Topology (svg_diagram)</text>
<line x1="110" y1="90" x2="200" y2="90" stroke="currentColor" stroke-width="2" />
<line x1="270" y1="90" x2="360" y2="90" stroke="currentColor" stroke-width="2" />
<line x1="430" y1="90" x2="520" y2="90" stroke="currentColor" stroke-width="2" />
<line x1="590" y1="90" x2="670" y2="90" stroke="currentColor" stroke-width="2" />
<rect x="30" y="70" width="80" height="40" rx="4" fill="#f59e0b" fill-opacity="0.5" stroke="currentColor" />
<text x="70" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Controller</text>
<rect x="200" y="70" width="70" height="40" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="235" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Device 1</text>
<rect x="360" y="70" width="70" height="40" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="395" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Device 2</text>
<rect x="520" y="70" width="70" height="40" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="555" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Device 3</text>
<rect x="670" y="70" width="70" height="40" rx="4" fill="#3b82f6" fill-opacity="0.4" stroke="currentColor" />
<text x="705" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Device 4</text>
<text x="380" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Each device passes traffic to the next, so a break isolates all downstream devices</text>
</svg>

#### Characteristics

- **Minimal cabling**: $N$ links for $N$ devices connected to a controller, laid along the machine or conveyor. No switch or hub is needed when the devices contain integrated two-port (or three-port) switches or pass-through electronics.
- **Hop count grows with position**: the last device is $N$ hops away. Each hop adds forwarding delay (for example roughly 1 to 3 µs per hop for hardware-based pass-through in EtherCAT slaves, and larger for store-and-forward switches). Limits are protocol-specific (EtherCAT supports up to 65535 slaves in principle, practical networks have fewer, and PROFINET recommends limits on the number of cascaded switches, commonly around 10 for RT performance, and device-specific).
- **Shared bandwidth along the chain**: the link nearest the controller carries the traffic of all downstream devices, so bandwidth demand there is the sum of the downstream traffic.
- **Power dependency**: when a device loses power, its integrated switch normally stops forwarding, which isolates all downstream devices. Some devices have a bypass relay for this case.
- **Logical bus on physical line**: protocols such as RS-485 multi-drop (daisy-chained connectors) present a logical bus even though the cable runs device to device. For fieldbuses such as PROFIBUS and CAN, a daisy chain wiring with in-and-out connectors is electrically a bus, with the same termination and stub rules.
- **Connection to a ring**: closing the chain back to the controller (or a switch) converts it into a ring, which gives redundancy against a single break (MRP, DLR, HSR, EtherCAT cable redundancy).

**Example**

Bandwidth on each link of a chain where every device sends 100 kbit/s upstream (toward the controller), 10 devices:

```python
devices = 10
per_device_kbps = 100

for i in range(1, devices + 1):
    # Link i connects device i to device i-1 (or the controller). Traffic from devices i..N crosses it.
    downstream = devices - i + 1
    print(f"link {i:>2}: {downstream * per_device_kbps:>5} kbit/s")
```

**Output**

```plaintext
link  1:  1000 kbit/s
link  2:   900 kbit/s
link  3:   800 kbit/s
link  4:   700 kbit/s
link  5:   600 kbit/s
link  6:   500 kbit/s
link  7:   400 kbit/s
link  8:   300 kbit/s
link  9:   200 kbit/s
link 10:   100 kbit/s
```

The link nearest the controller carries the aggregate upstream traffic, so it limits the number of devices that can be chained at a given link rate.

#### Industrial Implementations

| Technology | Daisy chain characteristics |
| --- | --- |
| EtherCAT | Line topology is the standard layout. The frame passes through each slave, which reads and writes data on the fly. Branches via junction slaves are also possible. |
| PROFINET | Devices with two ports (integrated switch) form a line. Maximum cascading depth is limited for cycle times. |
| EtherNet/IP | Devices with embedded switches form a line, or a ring with DLR |
| Modbus RTU / RS-485 | Cable runs device to device with termination at the first and last device (electrically a bus) |
| PROFIBUS-DP and CAN | Daisy-chained with in/out connectors or T-connectors, electrically a bus |
| IO-Link, M12 Y-splitters | Limited chaining through port expanders or hubs |
| DMX512, SDI-12 and some sensor buses | Serial daisy chain of devices |
| USB (hub chains), Thunderbolt | IT interfaces that daisy chain with limits on depth |
| Serial communication (RS-232 passthrough) | Used with devices having two ports |

#### Failure Behavior

- A **cable break or device failure** in the chain isolates all devices downstream of the fault. Devices upstream remain reachable.
- **Fault localization** is straightforward: the last responding device marks the break. EtherCAT masters, for example, report the position of the fault in the line.
- **Hot-swapping** a device in the middle of the chain interrupts the downstream devices, unless the protocol or hardware provides a bypass.
- Closing the chain into a ring (see Ring Topology) adds protection against a single break.

#### Strengths and Weaknesses

- **Strengths**: least cabling for linear layouts (conveyors, packaging lines, production lines), no external switches, simple installation, and fast hardware forwarding in protocols designed for it.
- **Weaknesses**: a single failure disconnects every downstream device, latency and load increase along the chain, power loss in one device affects the others, devices cannot be changed while the system runs without interruption, and the chain length is limited by protocol timing.

### Hybrid Topologies

Real industrial networks combine several topologies, because no single one suits every layer of the plant.

| Layer | Typical topology | Reason |
| --- | --- | --- |
| Enterprise and plant backbone | Redundant partial mesh or ring of core switches | High availability, high bandwidth |
| Area and distribution | Tree with redundant uplinks | Maps to plant structure, segmentation |
| Cell or machine | Line (daisy chain), ring, or star around a cell switch | Short cable runs, deterministic behavior |
| Field level (fieldbus) | Bus or trunk-and-spur | Low cost, long distances at low speed |
| Point-to-point sensors | Star (IO-Link master ports) | Per-device isolation |
| Wireless coverage | Star (access point) or mesh | Mobile and hard-to-wire assets |

```mermaid
flowchart TB
    subgraph Core["Plant core - redundant partial mesh"]
        C1["Core switch 1"] --- C2["Core switch 2"]
    end
    subgraph Dist["Distribution - tree with dual uplinks"]
        D1["Distribution A"]
        D2["Distribution B"]
    end
    C1 --- D1
    C2 --- D1
    C1 --- D2
    C2 --- D2
    subgraph CellA["Cell A - ring"]
        A1["Cell switch"] --- A2["Drive"] --- A3["I/O"] --- A1
    end
    subgraph CellB["Cell B - line"]
        B1["PLC"] --- B2["Slave 1"] --- B3["Slave 2"]
    end
    D1 --- A1
    D2 --- B1
```

### Comparative Analysis

| Property | Bus | Star | Ring | Tree | Mesh | Daisy chain |
| --- | --- | --- | --- | --- | --- | --- |
| Cable amount | Lowest | High | Low to medium | Medium | Highest | Lowest (for linear layout) |
| Central device | None | Required | None | Several switches | Optional | None |
| Single-fault tolerance | None | Per-node isolation only, center is a single point of failure | Yes (redundant ring) | Subtree isolated | Yes, multiple faults possible | None (downstream isolated) |
| Fault localization | Difficult | Easy | Moderate | Easy | Complex | Easy |
| Adding a node | Easy (tap) | Needs free port | May interrupt ring | Easy (add branch) | Needs new links | Easy at the end, interrupts in the middle |
| Bandwidth | Shared | Dedicated per link | Shared along the ring (or full duplex per link) | Dedicated, uplinks aggregate | High, multi-path | Aggregates toward the controller |
| Latency | Low, bounded by access method | Low (1 to 2 hops) | Grows with position | Grows with depth | Variable with path | Grows with position |
| Determinism | Needs access control | High in switched star | High with defined path | High within one branch | Harder to guarantee | High (EtherCAT, PROFINET IRT) |
| Complexity | Low | Low to medium | Medium (ring protocol) | Medium | High | Low |
| Typical use | Fieldbus (CAN, Modbus RTU, PROFIBUS) | Switched Ethernet, IO-Link | Redundant PROFINET, EtherNet/IP DLR, substations | Plant networks | Core backbones, wireless mesh | EtherCAT lines, machine networks |

#### Failure Impact Summary

| Failure | Bus | Star | Ring (redundant) | Tree | Mesh | Daisy chain |
| --- | --- | --- | --- | --- | --- | --- |
| One cable broken | Segment split, reflections | One node lost | None after recovery time | One subtree or leaf lost | None after rerouting | All downstream nodes lost |
| One node fails | Usually none (passive tap), unless it blocks the bus | One node lost | None after recovery time | One node, or subtree if switch | None after rerouting | Downstream nodes lost if it stops forwarding |
| Central or root device fails | Not applicable | Whole star lost | Redundancy manager role may fail over | Whole tree below it | Not applicable | Not applicable (controller) |

### Selection Guidelines

| Requirement | Suitable topology | Reasoning |
| --- | --- | --- |
| Lowest cost, low data rate, long distance | Bus (RS-485, CAN) | Single cable, simple devices |
| High bandwidth, many devices, easy diagnostics | Star or tree with managed switches | Dedicated links, centralized monitoring |
| Linear machines and conveyors, minimal cable | Daisy chain (EtherCAT, PROFINET line) | Cabling follows the machine |
| Availability against a single cable fault | Ring (MRP, DLR, HSR) | Redundant path with a small cost increase |
| Zero-recovery-time redundancy | HSR or PRP (parallel paths) | Frames sent over both paths |
| Large plant with zones and segmentation | Tree with redundant uplinks | Hierarchy, VLANs, firewalls between zones |
| Core backbone with no single point of failure | Partial mesh or dual-homed core | Multiple disjoint paths |
| Mobile or hard-to-wire assets | Wireless star or mesh | No cabling, trade-off in determinism |
| Per-device isolation and simple replacement | Star (IO-Link, switch ports) | Dedicated link per device |

Design steps:

1. **Map the physical layout**: machines, cabinets, cable routes and distances.
2. **Define availability requirements**: acceptable downtime per failure, and which failures must be tolerated.
3. **Pick a topology per layer**: for example mesh or ring at the core, tree in distribution, line or ring at the machine.
4. **Check the limits**: cable length, node count per segment, hop count, cascading depth and uplink oversubscription.
5. **Match redundancy to application timing**: ring or mesh recovery time must be shorter than the watchdog time.
6. **Plan power and cabinets**: redundant power for switches, bypass behavior of chained devices.
7. **Document and test**: record the topology, verify failure behavior by pulling cables during commissioning.

### Common Pitfalls

- Missing or doubled terminators on bus segments, or stubs longer than the limit for the bit rate.
- Treating a daisy-chained RS-485 or CAN cable as a free topology, whereas it is electrically a bus with termination and stub rules.
- Connecting redundant links in a switched network without loop protection, causing broadcast storms.
- Choosing a ring protocol whose recovery time exceeds the application's watchdog time.
- Mixing ring protocols from different vendors and expecting interoperability.
- Chaining too many devices on a line, so that latency, uplink load or protocol cascading limits are exceeded.
- Unpowered chained devices that stop forwarding and silently isolate everything downstream.
- Underestimating uplink oversubscription in trees, especially for cross-branch cyclic traffic and incast to one controller.
- Using a single core switch or a single power supply as an unprotected single point of failure.
- Assuming wireless mesh behaves deterministically without scheduled access.
- Exceeding the 100 m twisted-pair link limit in star layouts instead of using fiber or a repeater.
- Forgetting that adding a node in the middle of a ring or line interrupts communication.

**Key Points**

- Topology has physical and logical views, and it determines cabling cost, latency, availability, scalability and diagnostics.
- **Bus**: one shared trunk with terminators. Cheapest and simple, but bandwidth is shared, one fault can silence the segment, and fault location is hard.
- **Star**: dedicated links to a central switch or hub. Easy diagnostics and full bandwidth per port with switches, but the center is a single point of failure.
- **Ring**: closed loop that tolerates a single fault with a ring protocol (MRP, DLR, HSR, RSTP). Recovery time must be shorter than the application watchdog.
- **Tree**: hierarchy of stars that maps to plant structure and supports segmentation, with uplink oversubscription and root failure as main risks.
- **Mesh**: multiple paths for the highest redundancy. Full mesh needs $N(N-1)/2$ links, so partial mesh is used in practice, and routing or loop control is required.
- **Daisy chain**: devices in series with minimal cabling. A break isolates all downstream devices, and latency and load grow along the chain. Closing it into a ring adds redundancy.
- Real plants combine topologies by layer, for example redundant core mesh, tree distribution, and ring or line at the machine level.
- Always verify length, node count, hop and recovery-time limits against the specific protocol and product documentation.

**Conclusion**

No topology is best in every situation. Buses and daisy chains minimize cable and suit linear installations but offer little fault tolerance. Stars and trees provide manageable, switched, high-bandwidth networks at the cost of more cabling and central points of failure. Rings add inexpensive single-fault redundancy, provided their recovery time fits the application's watchdog. Meshes provide the strongest resilience at the highest cost and complexity. Selecting a topology means matching cable layout, availability, latency and growth requirements to each option's strengths, and usually combining several topologies in layers across the plant.

**Related Topics**

- Spanning tree protocols (STP, RSTP, MSTP) and loop prevention
- MRP, DLR, HSR and PRP redundancy protocols (IEC 62439)
- EtherCAT topology rules, junction slaves and cable redundancy
- PROFINET topology planning and cascading depth
- RS-485, CAN and PROFIBUS physical layer: termination, stubs, grounding and shielding
- Purdue model and network zoning, segmentation with VLANs
- IEC 62443 zones and conduits
- WirelessHART, ISA100.11a and 6TiSCH mesh networking
- IEEE 802.1aq Shortest Path Bridging and ERPS (G.8032)
- Link aggregation and uplink dimensioning
- Time synchronization over multi-hop topologies (IEEE 1588 transparent and boundary clocks)
- Network availability calculations (MTBF, MTTR, availability of series and parallel paths)
- Time-Sensitive Networking in tree and ring topologies
## Forwarding Latency and Switch Performance Metrics


### Introduction and Scope

Forwarding latency and switch performance metrics describe **how fast, how much, and how consistently** an Ethernet switch moves frames from ingress to egress. A datasheet may quote a "switching capacity" in Gbps, a "forwarding rate" in Mpps, and a "latency" in microseconds, but these numbers are only meaningful when the measurement method, frame size, load, and forwarding mode are known.

This topic covers:

- **Frame timing fundamentals**: serialization time, preamble and inter-frame gap overhead, and line-rate arithmetic.
- **Forwarding architectures**: store-and-forward, cut-through, and fragment-free switching, and their latency implications.
- **Latency components and measurement definitions**: FIFO, LIFO, FILO, LILO, and the RFC 2544 and RFC 2889 methodology.
- **Throughput, frame loss, back-to-back burst, and jitter metrics.**
- **Switch fabric, MAC table, buffer, and ASIC resource limits.**
- **Cumulative latency across multi-hop industrial topologies**, including line and ring layouts.
- **Industrial application budgets**: motion control, PROFINET, EtherNet/IP, IEC 61850, and TSN.
- **Test tooling, datasheet interpretation, and troubleshooting.**

Formulas and examples are standards-based. Real device behavior, supported test modes, and published figures vary by vendor, platform, and firmware, so verify against measurements on the specific device.

### Industrial Context: Why Latency and Performance Metrics Matter

Industrial control traffic is small, periodic, and time-sensitive. The performance question is rarely "does the switch have enough bandwidth?" because a 100 Mbps link carrying a few hundred cyclic I/O frames is usually lightly loaded. The question is **how long the slowest frame can take, and how much that delay varies**.

| Application | Typical update period | Latency and jitter concern |
| --- | --- | --- |
| Synchronized motion control | 31.25 µs to 1 ms | Per-hop delay and jitter must be a small fraction of the cycle. Microseconds matter. |
| PROFINET RT / EtherNet/IP implicit I/O | 1 to 100 ms | Latency accumulates over hops, and watchdogs fault the connection after several missed updates. |
| IEC 61850 GOOSE (protection) | Event-driven, with a transfer time target of 3 ms or less for the most critical class in IEC 61850-5 | Total path delay, including every switch, must fit the budget. |
| IEC 61850 Sampled Values | 80 or 256 samples per cycle at 50/60 Hz, so about 4 kHz to 15 kHz stream rates | Steady rate with low jitter and no loss. |
| SCADA, HMI, historian | 100 ms to seconds | Throughput and loss matter more than microsecond latency. |
| Time synchronization (IEEE 1588 / 802.1AS) | 1 to 8 messages per second | Residence-time variation directly affects clock accuracy. |

Industrial topologies amplify per-hop effects. A line of 10 switches or a 50-node ring places traffic through many store-and-forward stages, so a small per-hop figure is multiplied by the hop count.

### Frame Timing Fundamentals

#### Ethernet Frame On The Wire

| Element | Size (bytes) | Notes |
| --- | --- | --- |
| Preamble | 7 | Receiver synchronization |
| Start Frame Delimiter (SFD) | 1 | Marks start of frame |
| Destination MAC | 6 |  |
| Source MAC | 6 |  |
| 802.1Q tag (optional) | 4 | VLAN ID and priority |
| EtherType / Length | 2 |  |
| Payload | 46 to 1500 | Padded to 46 bytes minimum |
| Frame Check Sequence (FCS) | 4 | CRC-32 |
| Inter-Frame Gap (IFG) | 12 | Minimum idle time after each frame |

The **frame size** convention used in RFC 2544 and in most performance tools counts from destination MAC through FCS: 64 bytes minimum (untagged), 1518 bytes maximum untagged, and 1522 bytes maximum with one VLAN tag. The **wire size** adds 20 bytes (8 preamble/SFD + 12 IFG):

$$L_{wire} = L_{frame} + 20$$

#### Serialization Delay

The time to clock a frame onto a link of rate $R$ (bits per second):

$$t_{ser} = \frac{8 \times L_{wire}}{R}$$

| Frame size (bytes) | Wire size (bytes) | 10 Mbps | 100 Mbps | 1 Gbps | 10 Gbps |
| --- | --- | --- | --- | --- | --- |
| 64 | 84 | 67.2 µs | 6.72 µs | 672 ns | 67.2 ns |
| 128 | 148 | 118.4 µs | 11.84 µs | 1.184 µs | 118.4 ns |
| 512 | 532 | 425.6 µs | 42.56 µs | 4.256 µs | 425.6 ns |
| 1518 | 1538 | 1230.4 µs | 123.04 µs | 12.304 µs | 1.2304 µs |
| 1522 (tagged) | 1542 | 1233.6 µs | 123.36 µs | 12.336 µs | 1.2336 µs |

When latency is measured from the last bit in to the first bit out, or from the first bit in to the first bit out, only the portion of serialization included in the definition is counted. Always check which reference points a quoted figure uses.

#### Maximum Frame Rate (Line Rate)

The theoretical maximum frame rate on a link is the line rate divided by the wire size in bits:

$$FPS_{max} = \frac{R}{8 \times (L_{frame} + 20)}$$

| Frame size (bytes) | 10 Mbps | 100 Mbps | 1 Gbps | 10 Gbps |
| --- | --- | --- | --- | --- |
| 64 | 14,881 | 148,810 | 1,488,095 | 14,880,952 |
| 128 | 8,446 | 84,459 | 844,595 | 8,445,946 |
| 512 | 2,350 | 23,496 | 234,962 | 2,349,624 |
| 1518 | 813 | 8,127 | 81,274 | 812,744 |

**Example**

A 1 Gbps port receiving 64-byte frames at line rate carries:

$$FPS = \frac{10^9}{8 \times 84} = 1{,}488{,}095\ \text{frames/s} \approx 1.488\ \text{Mpps}$$

The data rate seen by the application is lower than the line rate because of overhead. The efficiency (also called *goodput ratio* at Layer 2) is:

$$\eta = \frac{L_{frame}}{L_{frame} + 20}$$

For 64-byte frames, $\eta = 64/84 = 76.2\%$. For 1518-byte frames, $\eta = 1518/1538 = 98.7\%$.

### Switch Forwarding Architectures

#### Store-and-Forward

The switch receives the **entire frame**, verifies the FCS, then makes the forwarding decision and transmits. Frames with CRC errors, runts, and oversize frames are discarded and never propagated.

$$t_{SF} \approx t_{ser,in} + t_{proc} + t_{queue}$$

where $t_{ser,in}$ is the time to receive the whole frame at the ingress rate. The latency (LIFO: last bit in to first bit out) therefore grows with frame size.

#### Cut-Through

The switch begins forwarding as soon as the destination MAC address has been read, typically after the first 6 bytes of the frame plus preamble, without waiting for the FCS.

$$t_{CT} \approx t_{hdr} + t_{proc} + t_{queue}$$

where $t_{hdr}$ is the time to receive the header bytes needed for the lookup. The latency (FIFO: first bit in to first bit out) is nearly **independent of frame size**.

Constraints:

- A corrupted frame may already be partially transmitted before the error is detected. Some devices mark or truncate the outgoing frame on late FCS detection. Behavior varies.
- Cut-through requires that the egress port is idle and that the ingress and egress speeds allow it. If the egress port is busy, or if ingress is slower than egress (for example 100 Mbps to 1 Gbps), the switch must buffer, and the operation falls back to store-and-forward.
- The CRC cannot be validated first, so errors propagate one hop until a store-and-forward device drops them.

#### Fragment-Free (Modified Cut-Through)

The switch waits for the first 64 bytes (the minimum legal frame length) before forwarding, which filters out collision fragments (runts) while still avoiding a full-frame wait. This is mainly historical on half-duplex-era devices and is rare on modern full-duplex industrial switches.

#### Comparison

| Attribute | Store-and-forward | Cut-through | Fragment-free |
| --- | --- | --- | --- |
| Wait before forwarding | Whole frame | Destination MAC | 64 bytes |
| Latency vs. frame size | Increases linearly | Roughly constant | Roughly constant |
| Error filtering | Full FCS check | None before forwarding | Runts only |
| Speed conversion | Supported | Requires buffering, so reverts to store-and-forward | Same |
| Typical industrial use | Default for most managed switches | Motion control, high-speed or low-latency profiles | Rare |

#### Latency Versus Frame Size, Store-and-Forward

For a store-and-forward switch the minimum added delay at one hop is at least the time to receive the frame:

$$t_{SF,min} = \frac{8 \times L_{frame}}{R} \ (+\ \text{processing})$$

At 100 Mbps, a 64-byte frame needs $64 \times 8 / 10^8 = 5.12\ \mu s$ to be received, and a 1518-byte frame needs $121.44\ \mu s$. A cut-through device forwarding the same frames adds a processing latency that is usually a few microseconds or less, and the figure does not scale with frame size.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="100%" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Store-and-Forward versus Cut-Through Timeline (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#999999" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Store-and-Forward versus Cut-Through Timeline (svg_diagram)</text>

<text x="20" y="62" font-size="13" font-weight="bold" fill="`#111111`">Store-and-forward</text>

<text x="20" y="90" font-size="12" fill="`#111111`">Ingress</text>

<rect x="120" y="75" width="300" height="22" fill="`#2b5cab`" stroke="`#111111`" />

<text x="270" y="91" text-anchor="middle" font-size="11" fill="`#ffffff`">Frame received (all bits)</text>

<text x="20" y="130" font-size="12" fill="`#111111`">Lookup</text>

<rect x="420" y="115" width="40" height="22" fill="`#a87400`" stroke="`#111111`" />

<text x="440" y="131" text-anchor="middle" font-size="10" fill="`#ffffff`">proc</text>

<text x="20" y="170" font-size="12" fill="`#111111`">Egress</text>

<rect x="460" y="155" width="300" height="22" fill="`#2e8b3d`" stroke="`#111111`" />

<text x="610" y="171" text-anchor="middle" font-size="11" fill="`#ffffff`">Frame transmitted</text>

<line x1="120" y1="190" x2="120" y2="200" stroke="`#111111`" />

<line x1="460" y1="190" x2="460" y2="200" stroke="`#111111`" />

<line x1="120" y1="195" x2="460" y2="195" stroke="`#b03030`" stroke-width="2" />

<text x="290" y="212" text-anchor="middle" font-size="11" fill="`#b03030`">FIFO latency = frame time + processing</text>

<text x="20" y="245" font-size="13" font-weight="bold" fill="`#111111`">Cut-through</text>

<text x="20" y="273" font-size="12" fill="`#111111`">Ingress</text>

<rect x="120" y="258" width="300" height="22" fill="`#2b5cab`" stroke="`#111111`" />

<text x="270" y="274" text-anchor="middle" font-size="11" fill="`#ffffff`">Frame received (all bits)</text>

<text x="20" y="313" font-size="12" fill="`#111111`">Egress</text>

<rect x="190" y="298" width="300" height="22" fill="`#2e8b3d`" stroke="`#111111`" />

<text x="340" y="314" text-anchor="middle" font-size="11" fill="`#ffffff`">Frame transmitted (starts early)</text>

<line x1="120" y1="332" x2="190" y2="332" stroke="`#b03030`" stroke-width="2" />

<text x="155" y="348" text-anchor="middle" font-size="11" fill="`#b03030`">FIFO latency = header time + processing</text>

</svg>

### Latency Components

The delay a frame experiences crossing one switch decomposes into these terms:

| Component | Description | Depends on |
| --- | --- | --- |
| **Receive (serialization) delay** | Time to clock bits into the ingress MAC | Frame size and ingress rate |
| **PHY/MAC latency** | Delay in the physical layer and MAC, including PCS and encoding | Media type (copper PHYs typically add more than fiber or SGMII-attached links) |
| **Lookup and classification** | MAC table lookup, VLAN and ACL processing, priority mapping | ASIC pipeline, usually fixed |
| **Switch fabric traversal** | Movement across crossbar or shared memory | Architecture |
| **Queuing delay** | Waiting behind other frames at the egress port | Offered load and scheduling |
| **Egress serialization** | Time to clock out the frame | Frame size and egress rate |
| **Link propagation** | Signal travel time on the cable | Cable length |

Propagation delay is about **5 ns per meter** on copper or fiber (signal speed roughly $2 \times 10^8$ m/s):

$$t_{prop} = \frac{d}{v}, \quad v \approx 2 \times 10^{8}\ \text{m/s}$$

A 100 m cable adds about 500 ns.

#### Per-Hop Model

$$t_{hop} = t_{SF/CT} + t_{PHY} + t_{lookup} + t_{fabric} + t_{queue} + t_{prop}$$

**Residence time** (the time a frame spends inside a switch from ingress to egress) is the term of most interest for timing protocols and is covered below.

#### Queuing Delay Is the Variable Term

Everything above except $t_{queue}$ is approximately constant for a given frame size. The queuing term depends on competing traffic, and it dominates jitter. The worst case at a store-and-forward egress port without preemption is the wait for one maximum-size frame already in transmission, plus any other queued frames:

$$t_{queue,max} \approx \frac{8 \times (L_{max} + 20)}{R} + \sum_{k} \frac{8 \times (L_k + 20)}{R}$$

where the sum covers frames queued ahead. For a 100 Mbps link with a 1522-byte frame in flight, the blocking alone is up to $123.36\ \mu s$.

### Latency Measurement Definitions

Ambiguity in "latency" is the most common cause of misinterpretation of datasheets.

| Term | Definition | Notes |
| --- | --- | --- |
| **FIFO** (First-In First-Out) | First bit in to first bit out | Standard for cut-through devices. Independent of serialization on the ingress side. |
| **LIFO** (Last-In First-Out) | Last bit in to first bit out | RFC 1242 definition for store-and-forward devices. Excludes the full-frame receive time. |
| **LILO** (Last-In Last-Out) | Last bit in to last bit out | Includes egress serialization of the full frame. |
| **FILO** (First-In Last-Out) | First bit in to last bit out | Includes full receive time plus transmit time. |

RFC 1242 defines latency for store-and-forward devices as the time from the **last bit of the input frame to the first bit of the output frame** (LIFO), and for bit-forwarding devices as the time from the **first bit in to the first bit out** (FIFO). Some vendors quote a FIFO figure for cut-through and a LIFO figure for store-and-forward, so a direct numerical comparison across architectures is not valid without conversion.

Converting between definitions for a frame of wire time $t_{frame}$ at ingress:

$$t_{FIFO} = t_{LIFO} + t_{frame}$$



$$t_{LILO} = t_{LIFO} + t_{frame,egress}$$

**Example**

A store-and-forward switch has a LIFO latency of 5 µs for 64-byte frames. At 100 Mbps, the receive time of the 64-byte frame (excluding preamble and IFG) is $64 \times 8 / 10^8 = 5.12\ \mu s$. The equivalent FIFO latency is:

$$t_{FIFO} = 5 + 5.12 = 10.12\ \mu s$$

For 1518-byte frames at 100 Mbps, with the same 5 µs LIFO figure, $t_{FIFO} = 5 + 121.44 = 126.44\ \mu s$. The same hardware appears much slower under a FIFO definition, which is why the definition must be stated.

### Throughput, Loss, and Burst Metrics (RFC 2544 and RFC 2889)

#### RFC 2544 Benchmarks

RFC 2544 defines methodology for benchmarking network interconnect devices. The tests are run across a set of frame sizes: 64, 128, 256, 512, 1024, 1280, and 1518 bytes.

| Test | Measures | Method |
| --- | --- | --- |
| **Throughput** | Maximum rate with zero frame loss | Binary search on offered load until no frames are dropped |
| **Latency** | Delay through the device | Run at the throughput rate (typically for at least 120 seconds), timestamp tagged frames, repeat at least 20 times, and report the average |
| **Frame loss rate** | Loss as a function of offered load | Start at 100 percent of line rate and reduce in 10 percent steps until two consecutive trials show no loss |
| **Back-to-back frames** | Longest burst of line-rate frames absorbed without loss | Send bursts of increasing length and find the maximum lossless burst |
| **System recovery** | Time to recover after an overload | Reduce the load from 110 percent of throughput and measure recovery time |
| **Reset** | Time to resume forwarding after a reset | Measure after a hardware or software reset |

RFC 2544 was written for routers and general interconnect devices, and the test frame sizes are Ethernet-specific in practice. It remains the common basis for lab acceptance tests.

**Frame loss rate** is:

$$FLR = \frac{N_{in} - N_{out}}{N_{in}} \times 100\%$$

**Throughput** is the highest offered load (as a percentage of line rate or in frames per second) where $FLR = 0$.

**Back-to-back burst capacity** relates to buffer size. For a burst of $n$ frames of wire size $L_w$ arriving at line rate $R$ toward an egress port that is blocked or slower, the buffer needed is roughly $n \times L_{frame}$. A reported back-to-back figure of $n$ frames at 64 bytes gives a lower bound on usable buffer of $n \times 64$ bytes for that scenario. Treat it as a measured performance figure and not as the physical buffer size.

#### RFC 2889 Benchmarks for LAN Switches

RFC 2889 extends the methodology to Layer 2 switching with multi-port traffic patterns.

| Test | Measures |
| --- | --- |
| **Forwarding rate** | Frames per second forwarded, for fully meshed, partially meshed, and one-to-many or many-to-one patterns |
| **Address caching capacity** | Number of MAC addresses the device can learn without flooding or loss |
| **Address learning rate** | How fast new addresses are learned without loss |
| **Flooding and broadcast rate** | Forwarding rates for unknown unicast, broadcast, and multicast |
| **Congestion control** | Whether backpressure, head-of-line blocking, or pause frames affect uncongested flows |
| **Error filtering** | Whether error frames are filtered or forwarded |

RFC 2889 also covers maximum forwarding rate under many-to-one traffic, which in industrial networks resembles many field devices sending to one controller port.

#### RFC 2544 Frame Sizes Versus Industrial Traffic

Industrial control payloads are usually small. Cyclic PROFINET RT frames, EtherNet/IP implicit I/O packets, and Modbus/TCP transactions often fall within the 64 to 256 byte range, and small frames stress packet-per-second (lookup and fabric) limits more than bandwidth limits. A switch may sustain line rate at 1518 bytes yet fail to sustain line rate at 64 bytes if its lookup engine is limited.

### Jitter and Delay Variation

**Jitter** is the variation in delay between frames. Common definitions:

| Metric | Definition |
| --- | --- |
| **Peak-to-peak jitter** | $t_{max} - t_{min}$ over a measurement set |
| **Standard deviation** | $\sigma$ of the latency samples |
| **Inter-packet delay variation (IPDV, RFC 3393)** | Difference in one-way delay between successive packets |
| **Mean absolute deviation of consecutive delays (RFC 3550 estimator)** | Smoothed running estimate $J_i = J_{i-1} + \dfrac{|D_{i-1,i}| - J_{i-1}}{16}$ |

For a set of $N$ latency samples $t_i$:

$$\bar{t} = \frac{1}{N}\sum_{i=1}^{N} t_i, \qquad \sigma = \sqrt{\frac{1}{N-1}\sum_{i=1}^{N}(t_i - \bar{t})^2}$$

For hard real-time applications the **maximum** (worst case) latency matters more than the mean, since a deadline miss is caused by the tail, not the average. Report percentile values (99th, 99.99th) and the observed maximum along with the average.

Sources of switch-induced jitter:

- Queuing behind frames of other flows or classes.
- Store-and-forward dependence on frame length.
- Shared-buffer contention.
- Internal arbitration and clock-domain crossings.
- Speed changes between ingress and egress ports.
- Management CPU activity that stalls forwarding on poorly designed platforms.

### Switch Capacity Metrics

#### Aggregate Metrics

| Metric | Definition | Typical datasheet form |
| --- | --- | --- |
| **Port speed** | Rate of each interface | 10/100/1000 Mbps, 10 Gbps |
| **Switching capacity (fabric bandwidth)** | Total bandwidth the fabric can carry | Gbps, often quoted as the sum of all ports counted in both directions |
| **Forwarding rate (throughput)** | Frames per second the switch can process at the smallest frame size | Mpps, usually at 64 bytes |
| **Non-blocking** | The fabric can carry full line rate on all ports simultaneously | Condition: switching capacity $\ge$ sum of port speeds $\times 2$ (full duplex) |

For a switch with $n$ ports each at rate $R$, full-duplex wire-speed operation requires a fabric capacity of at least:

$$C_{fabric} \ge 2 \times n \times R$$

and a forwarding rate of at least:

$$PPS_{req} = n \times \frac{R}{8 \times (64 + 20)}$$

**Example**

An 8-port 1 Gbps switch must provide at least $2 \times 8 \times 1 = 16$ Gbps of fabric capacity, and a forwarding rate of $8 \times 1.488 = 11.9$ Mpps for 64-byte frames, to be non-blocking. A datasheet listing 16 Gbps and 11.9 Mpps is consistent with a wire-speed design. A datasheet listing only 8 Gbps would indicate that the figure counts one direction or that the switch is oversubscribed.

A common marketing convention counts both directions in the quoted switching capacity. When comparing, convert both to the same basis.

#### Oversubscription

$$\text{Oversubscription ratio} = \frac{\sum_{i \in access} R_i}{\sum_{j \in uplink} R_j}$$

A 24-port 100 Mbps access switch with two 1 Gbps uplinks has an access sum of 2.4 Gbps and an uplink sum of 2 Gbps, a ratio of $2.4 / 2 = 1.2 : 1$. This is fine when average utilization is low, as in typical cyclic I/O. It becomes a concern for bursty, converged, or fan-in traffic.

#### MAC Address Table

| Parameter | Description | Industrial notes |
| --- | --- | --- |
| **Table size** | Maximum learned entries (typically thousands to tens of thousands in managed industrial switches, and far larger in core switches) | Exceeding it causes flooding of unknown unicast frames, which wastes bandwidth and exposes traffic. |
| **Aging time** | Time before an idle entry is removed (commonly 300 seconds by default) | Devices that talk rarely may be flooded after aging. Some ring protocols flush the table on topology change. |
| **Learning rate** | New addresses per second | Matters after ring reconfiguration, when many addresses must be relearned. |
| **Hash collisions** | Hash-based tables may reject entries before reaching the nominal capacity | Datasheet capacity may be reached only under ideal distribution. [Inference] |

#### Buffer Memory

Buffer size affects loss under bursts and also adds worst-case queuing delay. The time to drain a full buffer of $B$ bytes at rate $R$ is:

$$t_{drain} = \frac{8B}{R}$$

For example, a 128 KB buffer on a 100 Mbps port can hold up to $128 \times 1024 \times 8 / 10^8 = 10.5\ \text{ms}$ of data, which is far larger than the cycle time of many control loops. Deep buffers protect against loss but allow stale data to accumulate. Real-time classes benefit from shallow, dedicated queues, as discussed in the queuing context of industrial design.

Buffer organization varies:

| Type | Behavior | Consideration |
| --- | --- | --- |
| Dedicated per-port | Fixed allocation | Predictable, but less efficient |
| Shared pool | Dynamic allocation across ports | Efficient, but one port's burst can reduce space available to others |
| Hybrid | Reserved minimum plus shared pool | Common compromise |

#### Other Resource Limits

- **VLAN table**: number of VLANs supported (commonly 4094 IDs, with hardware limits that may be lower).
- **ACL / TCAM entries**: limit the number of filter and classification rules, shared with QoS and security features.
- **Multicast groups**: IGMP snooping table size, important for EtherNet/IP implicit I/O, which uses multicast, and for GOOSE and Sampled Values.
- **Queue count**: number of hardware traffic classes (often 4 or 8).
- **Jumbo frame support**: maximum frame size beyond 1522 bytes, relevant for some IT workloads.

### Multi-Hop and Topology Effects

#### Cumulative Latency

For a path through $n$ switches with store-and-forward forwarding, ignoring queuing, the end-to-end delay of a frame of size $L$ is approximately:

$$t_{e2e} = \frac{8 L_{wire}}{R}\cdot(n+1) + \sum_{i=1}^{n} t_{proc,i} + \sum_{i=1}^{n+1} t_{prop,i}$$

The frame is serialized once per link, and there are $n+1$ links for $n$ switches. For cut-through the serialization term is paid essentially once, plus a small header time per hop.

**Example**

A line of 8 store-and-forward switches (so 9 links) at 100 Mbps, with a 100-byte cyclic frame (wire size 120 bytes), 3 µs processing per switch, and 50 m between nodes:

- Serialization: $9 \times \dfrac{8 \times 120}{10^8} = 9 \times 9.6 = 86.4\ \mu s$
- Processing: $8 \times 3 = 24\ \mu s$
- Propagation: $9 \times 50\ \text{m} \times 5\ \text{ns/m} = 2.25\ \mu s$
- Total, no queuing: $86.4 + 24 + 2.25 = 112.65\ \mu s$

Adding the worst-case blocking by one 1522-byte frame at each of the 8 switches adds up to $8 \times 123.36 \approx 987\ \mu s$, a nearly nine-fold increase. This is why the worst case and the mean are very different, and why preemption, priority queuing, or scheduled access matter on cascaded 100 Mbps links.

#### Ring Topologies

Ring protocols (MRP, DLR, RSTP, vendor rings) place nodes in a loop, and a frame to a distant node may traverse many hops. The worst-case path in a ring of $N$ nodes with one link blocked is $N-1$ hops. After a ring break, the path lengths change, so the latency bound must be re-evaluated for **every possible ring state**, not just the healthy state.

```mermaid
flowchart LR
    C["Controller"] --> S1["Switch 1"]
    S1 --> S2["Switch 2"]
    S2 --> S3["Switch 3"]
    S3 --> S4["Switch 4"]
    S4 --> S5["Switch 5"]
    S5 --> S6["Switch 6"]
    S6 -.->|"blocked or redundant link"| C
    S6 --> D["Remote I/O at the far end"]
```

In the healthy state the I/O at the far end of a six-switch ring traverses up to 7 hops. If a link close to the controller fails, the path can grow to the opposite direction around the ring, and the hop count may change substantially.

#### Latency Budget Method

A simple design procedure:

1. Define the **application deadline** (for example, update period multiplied by an allowed number of misses, or a protocol-specific bound).
2. List every element on the path: sender stack, NIC, each switch, each link, receiver stack.
3. Assign a **worst-case** value to each (not the average).
4. Sum them and compare against the deadline, with a safety margin.
5. Repeat for each failure state (ring break, redundant-path switchover).

$$t_{budget} \ge t_{sender} + \sum_{i=1}^{n}\left(t_{switch,i} + t_{queue,i}\right) + \sum t_{prop} + t_{receiver} + t_{margin}$$

### Latency and Time Synchronization

Precision timing protocols are sensitive to the delay a switch introduces.

- **IEEE 1588 end-to-end transparent clock**: the switch measures the **residence time** of each PTP event message and adds it to the message's correction field, so the variable delay inside the switch does not corrupt the time transfer.
- **IEEE 1588 peer-to-peer transparent clock, and IEEE 802.1AS (gPTP)**: also correct for residence time, and measure the delay of each link separately with peer delay messages.
- **Boundary clock**: terminates and regenerates PTP on each port, which re-synchronizes the clock at each hop.
- A switch **without** PTP support treats PTP as ordinary traffic, so its variable queuing delay and store-and-forward latency enter the timing error directly.

Residence time of a PTP event frame through a transparent clock is:

$$t_{residence} = t_{egress,ts} - t_{ingress,ts}$$

where both timestamps are taken at the MAC or PHY with hardware assistance. Timestamping accuracy depends on hardware. Software timestamps produce errors of tens of microseconds or more. [Inference] The achievable synchronization accuracy depends on the number of hops, oscillator quality, and PHY timestamp resolution.

### Industrial Latency and Performance Budgets

[Inference] The figures below are illustrative planning values and not guarantees. Verify against the product data sheets, protocol specifications, and measurements.

| Application | Illustrative requirement | Relevance to switch selection |
| --- | --- | --- |
| Motion control with a 1 ms or shorter cycle | Per-hop latency and jitter of a few microseconds or less. Often needs cut-through, TSN scheduling, or dedicated hardware. | Prefer cut-through or TSN-capable switches, limit hop count. |
| PROFINET RT (cycles 1 to 16 ms typical) | Total path delay well below the cycle, with a limited number of consecutive losses before a watchdog fault | Store-and-forward is generally adequate for moderate topologies, with priority queuing. |
| PROFINET IRT | Deterministic scheduled transmission with hardware support | Requires IRT-capable switches. Standard switches do not satisfy the timing. |
| EtherNet/IP implicit I/O (Requested Packet Interval of 2 to 100 ms or more) | Latency and multicast handling (IGMP snooping) | Check the multicast forwarding behavior and table size. |
| IEC 61850 GOOSE | Transfer time class targets in the low milliseconds, with the strictest at about 3 ms | Sum the per-hop worst cases across the substation network. |
| IEC 61850-9-2 Sampled Values | Continuous high-rate streams at 4 kHz or more, requiring no loss and bounded delay | Check burst absorption and multicast filtering (VLAN and group address). |
| SCADA and HMI | Hundreds of ms to seconds | Throughput and reliability are sufficient. |

### Measurement and Test Tooling

#### Hardware Test Equipment

| Tool type | Capability |
| --- | --- |
| **Network test systems** (Spirent, Keysight/Ixia, VIAVI, and similar) | RFC 2544/2889/2544-derived tests, nanosecond hardware timestamping, line-rate traffic generation |
| **Hardware-timestamping capture devices and TAPs** | Passive measurement of residence time between ports without perturbing traffic |
| **Industrial protocol analyzers** | Protocol-aware decoding for PROFINET, EtherNet/IP, and others |

#### Software Tools and Their Limits

| Tool | Use | Caution |
| --- | --- | --- |
| `iperf3` | Throughput and loss between hosts | Measures hosts and stack behavior as well as the switch. Not a precise forwarding-latency tool. |
| `ping` | Round-trip delay | Includes host stack variability, so resolution is milliseconds. Not suitable for microsecond switch latency. |
| `pktgen` (Linux kernel) / DPDK `pktgen` / TRex | High-rate packet generation | Capable of near-line-rate small-frame generation when properly configured |
| `tcpdump` / Wireshark with hardware timestamps | Capture and timing analysis | Needs NICs with hardware timestamping for useful accuracy |
| `linuxptp` (`ptp4l`, `phc2sys`) | Time synchronization of test hosts | Required for one-way delay measurement between separate hosts |
| `ethtool -T` | Reports a NIC's timestamping capability | Check before relying on a NIC for latency measurement |

#### Test Setup for Switch Latency

```mermaid
flowchart LR
    TG["Traffic generator / analyzer with hardware timestamps"] -->|Port A transmit| SW["Device under test"]
    SW -->|Port B receive| TG
    TG -.->|"Reference measurement"| TG
```

Procedure:

1. **Calibrate** by connecting the generator's transmit port directly to its receive port with the same cable and optics, and record the baseline delay. Subtract it from results.
2. Insert the device under test, with a known configuration (forwarding mode, VLAN, QoS, spanning tree state, MAC table pre-learned).
3. **Pre-learn addresses** so that the traffic is unicast and not flooded.
4. Run at the specified frame sizes and loads, for sufficient duration, with enough repetitions.
5. Record the minimum, average, maximum, and distribution of latency, along with loss and jitter.
6. Repeat under competing background traffic, and with priority-marked and unmarked frames, to find the loaded behavior.

#### Python: Wire-Rate and Latency Calculator

```python
ETH_OVERHEAD = 20  # 8 preamble/SFD + 12 inter-frame gap


def wire_bytes(frame_bytes: int) -> int:
    return frame_bytes + ETH_OVERHEAD


def max_fps(rate_bps: float, frame_bytes: int) -> float:
    """Theoretical maximum frames per second."""
    return rate_bps / (8 * wire_bytes(frame_bytes))


def serialization_us(rate_bps: float, frame_bytes: int, include_overhead=True) -> float:
    size = wire_bytes(frame_bytes) if include_overhead else frame_bytes
    return size * 8 / rate_bps * 1e6


def efficiency(frame_bytes: int) -> float:
    return frame_bytes / wire_bytes(frame_bytes)


def fifo_from_lifo(lifo_us: float, rate_bps: float, frame_bytes: int) -> float:
    """Convert a LIFO latency to FIFO by adding the frame receive time (no preamble/IFG)."""
    return lifo_us + serialization_us(rate_bps, frame_bytes, include_overhead=False)


def path_latency_us(n_switches: int, rate_bps: float, frame_bytes: int,
                    proc_us: float, cable_m: float, store_and_forward=True) -> float:
    """No-queuing end-to-end latency over n switches in a line."""
    links = n_switches + 1
    ser = serialization_us(rate_bps, frame_bytes)
    serial_total = ser * links if store_and_forward else ser + 0.5 * n_switches  # approx header time for cut-through
    prop_total = links * cable_m * 5e-3  # 5 ns/m -> 0.005 us/m
    return serial_total + n_switches * proc_us + prop_total


def worst_case_blocking_us(rate_bps: float, n_switches: int, max_frame: int = 1522) -> float:
    return n_switches * serialization_us(rate_bps, max_frame)


if __name__ == "__main__":
    for size in (64, 512, 1518):
        print(f"{size:>4} B @ 1 Gbps: {max_fps(1e9, size):>12,.0f} fps, "
              f"{serialization_us(1e9, size):7.3f} us, efficiency {efficiency(size)*100:5.1f}%")

    print(f"LIFO 5 us -> FIFO (64 B, 100 Mbps) = {fifo_from_lifo(5, 100e6, 64):.2f} us")
    print(f"LIFO 5 us -> FIFO (1518 B, 100 Mbps) = {fifo_from_lifo(5, 100e6, 1518):.2f} us")

    base = path_latency_us(8, 100e6, 100, 3.0, 50)
    block = worst_case_blocking_us(100e6, 8)
    print(f"8-switch line, no queuing   : {base:8.2f} us")
    print(f"Worst-case blocking added   : {block:8.2f} us")
    print(f"Worst-case total            : {base + block:8.2f} us")
```

**Output**



```
  64 B @ 1 Gbps:    1,488,095 fps,   0.672 us, efficiency  76.2%
 512 B @ 1 Gbps:      234,962 fps,   4.256 us, efficiency  96.2%
1518 B @ 1 Gbps:       81,274 fps,  12.304 us, efficiency  98.7%
LIFO 5 us -> FIFO (64 B, 100 Mbps) = 10.12 us
LIFO 5 us -> FIFO (1518 B, 100 Mbps) = 126.44 us
8-switch line, no queuing   :   112.65 us
Worst-case blocking added   :   986.88 us
Worst-case total            :  1099.53 us
```

### Interpreting Datasheets

| Datasheet statement | Questions to ask |
| --- | --- |
| "Latency: 3 µs" | FIFO, LIFO, LILO, or FILO? Which frame size? Which port speed and media (copper or fiber)? Store-and-forward or cut-through? Loaded or unloaded? |
| "Switching capacity: 16 Gbps" | Is this counted in one direction or both? Does the fabric support all ports at wire speed simultaneously? |
| "Forwarding rate: 11.9 Mpps" | At 64-byte frames? With what features enabled (ACLs, QoS, VLAN tagging)? |
| "MAC table: 8K" | Is this guaranteed for hash collisions? Is it shared with other tables (multicast, VLAN)? |
| "Jitter: < 1 µs" | How was it measured, over what duration, and under what background load? |
| "Ring recovery time: 20 ms" | For which ring size and protocol, and with what traffic present? |
| "Supports IEEE 1588" | Transparent clock or boundary clock? One-step or two-step? Hardware timestamping at the PHY or MAC? Accuracy figure? |

Quoted figures are typically best-case. Industrial design should rely on **measured** values, with the actual firmware version, feature set, and traffic mix.

### Factors That Change Performance

| Factor | Effect |
| --- | --- |
| Enabling additional features (ACLs, deep packet inspection, port mirroring, QoS marking) | May increase processing latency or reduce forwarding rate on platforms without hardware support for the feature |
| Port speed conversion (100 Mbps to 1 Gbps) | Forces store-and-forward, so latency depends on frame size |
| Copper versus fiber ports | PHY latency typically differs, with copper PHYs tending to add more |
| Energy-Efficient Ethernet | Wake-up latency when the link exits low-power idle |
| IEEE 802.3x pause frames | Stalls all traffic on a link, causing latency spikes and head-of-line blocking |
| Packet size distribution | Small frames stress packet rate. Large frames stress bandwidth and serialization time. |
| Broadcast and multicast load | Flooded traffic consumes bandwidth on all ports, and multicast without snooping behaves like broadcast |
| Firmware version | Forwarding and queuing behavior can change between releases |
| Temperature and power conditions | Industrial switches are rated across a range, and behavior at the limits should be verified |
| Control-plane activity (STP convergence, SNMP polling, logging) | May affect forwarding on low-end designs [Inference] |

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Higher latency than the datasheet figure | Different definition (FIFO versus LIFO), frame size, or loaded test conditions | Reproduce the datasheet test conditions, then compare |
| Latency increases with frame size | Store-and-forward behavior, or cut-through reverting due to a speed mismatch or busy egress | Confirm forwarding mode and the speeds of ingress and egress ports |
| Jitter during file transfers or backups | Queuing behind large frames, no priority separation | Apply priority classification and scheduling, and consider preemption or scheduled access |
| Throughput below line rate at 64-byte frames | Packet-per-second limit of the switch or the traffic source | Check forwarding rate in Mpps, and verify the generator can sustain it |
| Frame loss at less than full utilization | Microbursts exceeding buffer, many-to-one fan-in | Measure back-to-back burst capacity, review queue limits, and shape sources |
| Unexpected flooding and bandwidth waste | MAC table overflow or aging | Check MAC table utilization and aging settings |
| Latency spikes after ring topology change | Table flush, relearning, and new path lengths | Re-measure for each ring state and review relearning behavior |
| Clock offset drifts in a PTP network | Non-PTP-aware switch in the path, or software timestamping | Use transparent or boundary clocks with hardware timestamps on the entire path |
| Periodic latency spikes | Energy-Efficient Ethernet, management CPU load, or pause frames | Disable EEE on real-time ports, check CPU, and disable pause on control ports |
| Measured latency varies between test runs | Test equipment timestamping inconsistency, or MAC table not pre-learned | Calibrate back-to-back, and pre-learn addresses |

### Limitations

- A single latency number does not describe a switch. Latency depends on frame size, forwarding mode, load, port speed, enabled features, and the exact measurement definition.
- RFC 2544 and RFC 2889 define laboratory methodologies with steady, synthetic traffic. They do not reproduce bursty, mixed, or event-driven industrial traffic.
- Simplified formulas in this reference ignore effects such as clock-domain crossings, internal arbitration, and burst accumulation across hops. They are planning estimates and not proofs of worst-case bounds.
- Published specifications are often best-case values. [Unverified] for any specific device not measured in the target configuration.
- Hardware timestamping accuracy and test-equipment calibration limit the precision of measurements to the resolution of the instrument.
- Behavior may vary by vendor, platform, and software version.

### Lab Validation Plan

Test in an isolated lab with authorized equipment only.

1. Calibrate the test equipment back-to-back and record the baseline latency and timestamp resolution.
2. Pre-learn MAC addresses on the device under test, then measure the latency at 64, 128, 512, and 1518 bytes at a low load, and record the minimum, average, and maximum.
3. Run the RFC 2544 throughput test at each frame size and record the zero-loss rate in Mpps and as a percentage of line rate.
4. Run the frame loss test with offered load stepped from 100 percent downward.
5. Run the back-to-back burst test and estimate the effective burst absorption in frames and bytes.
6. Run an RFC 2889 many-to-one test with several ingress ports to one egress port, and observe loss and latency.
7. Repeat the latency measurement while background traffic loads the egress port, with real-time traffic marked at a higher priority, and compare to the unloaded values.
8. Insert 1522-byte frames into the egress path and measure the blocking delay seen by the small priority frames.
9. Chain several switches in a line, measure cumulative latency per hop count, and compare to the calculated model.
10. Test a ring, break a link, and measure the latency and loss before, during, and after reconfiguration, for each ring state.
11. If timing protocols are used, measure the synchronization accuracy through the switch chain, with and without background load.
12. Test the forwarding mode and speed-conversion behavior by sending 100 Mbps to 1 Gbps and back, and compare against same-speed paths.

**Key Points**

- Latency has several definitions (FIFO, LIFO, LILO, FILO). Always confirm which definition, frame size, and load a figure refers to before comparing devices.
- Store-and-forward latency grows with frame size, since the whole frame must be received first. Cut-through latency is nearly independent of frame size but cannot validate the FCS before forwarding.
- Serialization time of one maximum-size frame, about 123 µs at 100 Mbps and 12.3 µs at 1 Gbps, is the main source of per-hop jitter without preemption or scheduling.
- Line-rate frame arithmetic: $FPS = R / (8 \times (L + 20))$. At 1 Gbps, 64-byte frames give about 1.488 Mpps, and small frames stress packet processing more than bandwidth.
- A non-blocking switch needs fabric capacity of at least $2 \times n \times R$ and a forwarding rate that sustains line rate at 64 bytes on every port.
- Design from the worst case. The mean latency can differ from the worst case by an order of magnitude on cascaded 100 Mbps links, and ring topologies must be assessed in every failure state.
- RFC 2544 and RFC 2889 give a standard lab methodology for throughput, loss, latency, back-to-back burst, MAC capacity, and many-to-one forwarding.
- Time synchronization requires PTP-aware switches (transparent or boundary clock) with hardware timestamping, otherwise queuing and store-and-forward delay degrade accuracy.
- Validate with calibrated hardware-timestamped measurement on the real configuration, not only with datasheet values.

**Conclusion**

Forwarding latency and switch performance metrics let a designer translate application timing requirements into switch selection and topology decisions. The critical steps are to understand the forwarding architecture, use consistent measurement definitions, compute the serialization and queuing contributions at each hop, and evaluate the worst case across every hop and every ring state. Throughput, forwarding rate, MAC capacity, buffer behavior, and jitter each constrain a different part of the design, and datasheet figures are only reliable when their test conditions match the deployment. Standardized methods such as RFC 2544 and RFC 2889 provide a repeatable baseline, and measurement on the actual hardware, firmware, and traffic mix confirms that an industrial network will meet its deterministic requirements.

**Related Topics**

- Layer 2 Queuing and Scheduling
- Time-Sensitive Networking: Time-Aware Shaper and Frame Preemption
- IEEE 1588 and IEEE 802.1AS Time Synchronization
- Transparent Clocks, Boundary Clocks, and Residence Time Correction
- Ring Redundancy Protocols and Recovery Time (MRP, DLR, RSTP, HSR, PRP)
- Network Calculus and Worst-Case Delay Analysis
- RFC 2544, RFC 2889, and RFC 6349 Test Methodologies
- IGMP Snooping and Multicast Performance in Industrial Networks
- Storm Control and Broadcast Containment
- Industrial Switch Selection and Datasheet Evaluation
- Hardware Timestamping and Latency Measurement Techniques
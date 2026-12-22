## Network Redundancy: PRP and HSR


### Scope and Motivation

Industrial and robotic networks carry traffic whose tolerance for outages is tighter than classic Ethernet recovery can deliver. Examples are servo loops with 250 µs to 1 ms cycles, safety-rated I/O, and protection and sampled-value traffic in substations. Spanning-tree style protocols detect a failure and then reconfigure, so frames are lost during recovery. **Zero-recovery-time redundancy** takes another approach: every frame is sent over two disjoint paths at the same time, and the receiver keeps the first copy that arrives. When one path fails, no recovery step is needed because the other copy was already in flight.

Two protocols from IEC 62439-3 implement this idea at the Ethernet link layer:

- **PRP (Parallel Redundancy Protocol):** two fully independent LANs, with every end node attached to both.
- **HSR (High-availability Seamless Redundancy):** a ring (or coupled rings) in which every node has two ports and also acts as a bridge, so no separate switches are needed.

**Key Points**

- Both protocols operate below the network layer, so IP, PROFINET, EtherNet/IP, OPC UA, DDS/ROS 2, and similar protocols run on them unmodified.
- Both mask failures instead of repairing them. A masked failure still has to be detected and fixed through monitoring, or the network silently loses its redundancy.
- Behavior, defaults, and frame details vary by edition of IEC 62439-3 and by implementation. Verify against the standard edition and device documentation in use.

### Foundational Refreshers

**Ethernet bridging and RSTP.** A bridge learns MAC addresses and forwards frames per port. Loops are prevented by blocking redundant links, as in Rapid Spanning Tree Protocol (RSTP). Failures are healed by unblocking a link, which takes anywhere from tens of milliseconds to seconds, depending on topology and implementation.

**MRP (Media Redundancy Protocol, IEC 62439-2).** A ring protocol in which a manager node blocks one ring port and unblocks it on failure. Typical recovery classes are in the 10 to 500 ms range, so it is fast but not seamless.

**Time Sensitive Networking (TSN).** A family of IEEE 802.1 standards that adds deterministic latency to Ethernet, including scheduled traffic (IEEE 802.1Qbv) and time synchronization (IEEE 802.1AS, gPTP).

**FRER (IEEE 802.1CB, Frame Replication and Elimination for Reliability).** The TSN mechanism for per-stream redundancy. A sequence tag (R-TAG) is added to a stream's frames, the stream is replicated over disjoint paths, and duplicates are eliminated at a merge point.

**IEEE 1588 PTP.** A protocol for distributing time using timestamped message exchanges, covered in the time-synchronization section below.

### Standards Landscape

| Standard | Content |
| --- | --- |
| IEC 62439-1 | General concepts and calculation methods for industrial network redundancy |
| IEC 62439-2 | MRP (Media Redundancy Protocol) |
| IEC 62439-3 | PRP (Clause 4) and HSR (Clause 5) |
| IEC 62439-4, -5, -6, -7 | CRP, BRP, DRP, and RRP (other redundancy protocols in the family) |
| IEEE 802.1CB | FRER, with interworking provisions for PRP and HSR |
| IEC 61850 | Substation automation, a major deployment domain that references PRP and HSR |

**Version caveat.** The first edition of PRP (often called PRP-0 or PRP-1.0) and the later PRP (PRP-1) use different frame formats and are not interoperable. Modern equipment implements PRP-1. HSR also has protocol-version differences between editions. Confirm the version supported by every device before mixing vendors.

### Core Principle: Duplicate and Discard

Both protocols implement a **Link Redundancy Entity (LRE)** between the MAC layer and the upper layers. The LRE hides the two physical ports behind one logical interface with one MAC address and one IP address.

- **On transmit:** the LRE appends or inserts a small redundancy header carrying a per-source **sequence number** and sends one copy through each port.
- **On receive:** the LRE keys each frame by (source MAC, sequence number). The first copy is delivered upward and later copies are discarded.

Delivery latency with both paths healthy is $\min(d_A, d_B)$, where $d_A$ and $d_B$ are the one-way delays of the two paths. With one path failed, it is the delay of the surviving path. No frames are lost because no recovery step exists.

### Parallel Redundancy Protocol (PRP)

#### Architecture and Node Types

| Node | Description |
| --- | --- |
| **DANP** | Doubly Attached Node implementing PRP. Two ports, one on each LAN, with the same MAC address and IP address on both |
| **SAN** | Singly Attached Node. Connects to one LAN only, with no redundancy by itself |
| **RedBox** | Redundancy Box. Connects SANs (or a non-redundant segment) to both LANs and acts as a proxy |
| **VDANP** | Virtual DANP. A SAN that appears as a DANP because it sits behind a RedBox |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="12">
<title>PRP Dual-LAN Topology (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">PRP Dual-LAN Topology (svg_diagram)</text>
<rect x="20" y="60" width="760" height="30" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="400" y="80" text-anchor="middle" fill="#222222">LAN A (own switches and cabling, no link to LAN B)</text>
<rect x="20" y="290" width="760" height="30" rx="6" fill="#fde9d4" stroke="#8a5a1d" />
<text x="400" y="310" text-anchor="middle" fill="#222222">LAN B (own switches and cabling, no link to LAN A)</text>
<line x1="115" y1="90" x2="115" y2="150" stroke="#444444" stroke-width="2" />
<line x1="115" y1="230" x2="115" y2="290" stroke="#444444" stroke-width="2" />
<line x1="295" y1="90" x2="295" y2="150" stroke="#444444" stroke-width="2" />
<line x1="295" y1="230" x2="295" y2="290" stroke="#444444" stroke-width="2" />
<line x1="485" y1="90" x2="485" y2="150" stroke="#444444" stroke-width="2" />
<line x1="485" y1="230" x2="485" y2="290" stroke="#444444" stroke-width="2" />
<line x1="685" y1="90" x2="685" y2="150" stroke="#444444" stroke-width="2" />

<text x="123" y="125" font-size="10" fill="`#222222`">port A</text>

<text x="123" y="265" font-size="10" fill="`#222222`">port B</text>

<text x="303" y="125" font-size="10" fill="`#222222`">port A</text>

<text x="303" y="265" font-size="10" fill="`#222222`">port B</text>

<text x="493" y="125" font-size="10" fill="`#222222`">port A</text>

<text x="493" y="265" font-size="10" fill="`#222222`">port B</text>

<rect x="40" y="150" width="150" height="80" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="115" y="178" text-anchor="middle" font-weight="bold" fill="#222222">DANP 1</text>
<text x="115" y="196" text-anchor="middle" font-size="11" fill="#222222">one MAC, two ports</text>
<text x="115" y="212" text-anchor="middle" font-size="11" fill="#222222">sends on both LANs</text>
<rect x="220" y="150" width="150" height="80" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="295" y="178" text-anchor="middle" font-weight="bold" fill="#222222">DANP 2</text>
<text x="295" y="196" text-anchor="middle" font-size="11" fill="#222222">discards the</text>
<text x="295" y="212" text-anchor="middle" font-size="11" fill="#222222">second copy</text>
<rect x="400" y="150" width="170" height="80" rx="6" fill="#e4dcf5" stroke="#4a2e8a" />
<text x="485" y="178" text-anchor="middle" font-weight="bold" fill="#222222">RedBox</text>
<text x="485" y="196" text-anchor="middle" font-size="11" fill="#222222">proxy for SANs behind it</text>
<text x="485" y="212" text-anchor="middle" font-size="11" fill="#222222">(appear as VDANPs)</text>
<rect x="610" y="150" width="150" height="80" rx="6" fill="#fde2e2" stroke="#7a2e2e" />
<text x="685" y="178" text-anchor="middle" font-weight="bold" fill="#222222">SAN</text>
<text x="685" y="196" text-anchor="middle" font-size="11" fill="#222222">single port, LAN A only</text>
<text x="685" y="212" text-anchor="middle" font-size="11" fill="#222222">no redundancy alone</text>

<text x="400" y="355" text-anchor="middle" fill="`#222222`">Each frame is sent on both LANs with an RCT; the receiver delivers the first copy.</text>

</svg>

#### Frame Format: Redundancy Control Trailer (RCT)

PRP appends a 6-byte trailer after the payload (before the FCS). Because it is a trailer, bridges and SANs that do not understand PRP treat it as part of the payload or as padding and forward the frame unchanged.

| Field | Size | Meaning |
| --- | --- | --- |
| Sequence number | 16 bits | Per-source counter, incremented for each frame sent, wraps at 65536 |
| LanId | 4 bits | 0xA for frames sent on LAN A, 0xB for LAN B |
| LSDU size | 12 bits | Size of the payload plus RCT (including any padding), used to validate the trailer |
| PRP suffix | 16 bits | Constant 0x88FB |

Short frames are padded to the minimum Ethernet size before the RCT is appended, so the trailer always sits at the very end of the frame. A receiver identifies an RCT by checking the suffix, a LanId consistent with the receiving port, and an LSDU size consistent with the frame length. The size check reduces false positives from ordinary frames that happen to end in 0x88FB.

#### Transmit and Receive Processing

- **Transmit:** the LRE takes the next sequence number, appends the RCT with LanId A to the copy for port A and LanId B to the copy for port B, and sends both at (nearly) the same time.
- **Receive:** the LRE checks for a valid RCT. Frames without one come from SANs and are delivered directly. Frames with an RCT go through the duplicate-discard table, and the RCT is removed before delivery to upper layers.
- **LanId checking:** a frame whose LanId does not match its arrival port indicates a cabling error (crossed LANs) and is counted as an error.

```mermaid
flowchart TD
    RX["Frame received on port X (LAN A or LAN B)"] --> RCT{"Valid RCT present?"}
    RCT -- "no" --> SANF["Frame from a SAN: deliver to upper layer"]
    RCT -- "yes" --> LAN{"LanId matches port?"}
    LAN -- "no" --> ERR["Count wrong-LAN error, flag cabling fault"]
    LAN -- "yes" --> TBL{"Entry for source MAC and sequence number exists?"}
    TBL -- "yes" --> DUP["Duplicate: discard"]
    TBL -- "no" --> NEW["Create entry with forget timer, strip RCT, deliver"]
```

#### Timing Parameters and Constraints

Typical default values from the standard (verify against the edition in use):

| Parameter | Typical default | Purpose |
| --- | --- | --- |
| EntryForgetTime | 400 ms | How long a (source, sequence) entry is kept in the duplicate table |
| LifeCheckInterval | 2 s | Period of supervision frame transmission |
| NodeForgetTime | 60 s | Time after which a silent node is removed from the node table |

**Skew constraint.** If the delay difference between the two LANs exceeds the entry-forget time, a late copy arrives after its table entry has expired and is delivered as a new frame. The design rule is

$$|d_A - d_B| < T_{forget}$$

**Sequence wrap constraint.** A source at frame rate $f_{src}$ wraps its 16-bit counter every $2^{16}/f_{src}$ seconds. If the counter wraps within the forget window, a new frame can collide with a stale entry and be wrongly discarded. The design rule is

$$f_{src}\,T_{forget} \ll 2^{16}$$

With $T_{forget}=0.4\ \text{s}$, the hard limit is about 164 kframes/s per source. Keep a wide margin. Real sources in control networks send far below this, but a 1 Gb/s sender emitting minimum-size frames at line rate (about 1.49 Mframes/s) would violate it.

#### Supervision and Node Table

Each DANP periodically sends a **supervision frame** to a reserved multicast address (default 01-15-4E-00-01-00) on both LANs, with EtherType 0x88FB. The frame carries a TLV identifying the node type and its MAC address. Receivers build a node table recording, per source, when frames were last seen on each LAN. This is how a node learns that a peer has become reachable on only one LAN.

#### LAN Design Rules

- The two LANs must have **no connection** to each other. A bridge between them defeats the independence and can cause loops or duplicate storms.
- The LANs may have different topology, switch models, and even speed, as long as the skew constraint holds.
- Addressing is identical on both LANs. A DANP uses one MAC and one IP, so there is no per-LAN address management.
- Maximum frame size grows by 6 bytes. Every switch on both LANs must pass frames of at least 1524 bytes (1528 with a VLAN tag).
- Physical separation matters. Two LANs routed through the same cable duct or powered from the same supply share common-cause failures.

### High-availability Seamless Redundancy (HSR)

#### Architecture and Node Types

HSR nodes (**DANH**, Doubly Attached Node implementing HSR) have two ports and contain an embedded bridge function. Nodes are connected in a ring, so no external switches are needed within the ring.

- **Source behavior:** a DANH sends each frame out of **both** ring ports, tagged with an HSR tag and a sequence number.
- **Destination behavior:** the DANH delivers the first copy it receives and discards the second.
- **Failure behavior:** if a link breaks, one copy still reaches every node from the other direction. The ring becomes a line without any protocol reconfiguration.

| Node | Description |
| --- | --- |
| **DANH** | Ring node with two ports and embedded forwarding |
| **RedBox** | Connects a SAN or non-HSR segment to the ring and acts as a proxy (appears as a VDANH) |
| **QuadBox** | A four-port box that couples two HSR rings, or an HSR ring to a PRP network |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" font-family="sans-serif" font-size="12">
<title>HSR Ring Frame Duplication (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">HSR Ring Frame Duplication (svg_diagram)</text>
<polygon points="400,60 512.6,125 512.6,255 400,320 287.4,255 287.4,125" fill="none" stroke="#888888" stroke-width="3" />
<line x1="432.9" y1="79" x2="479.7" y2="106" stroke="#1d5a8a" stroke-width="3" marker-end="url(#arrA)" />
<line x1="512.6" y1="144" x2="512.6" y2="236" stroke="#1d5a8a" stroke-width="3" marker-end="url(#arrA)" />
<line x1="479.7" y1="274" x2="432.9" y2="301" stroke="#1d5a8a" stroke-width="3" marker-end="url(#arrA)" />
<line x1="367.1" y1="79" x2="320.3" y2="106" stroke="#b5651d" stroke-width="3" marker-end="url(#arrB)" />
<line x1="287.4" y1="144" x2="287.4" y2="236" stroke="#b5651d" stroke-width="3" marker-end="url(#arrB)" />
<line x1="320.3" y1="274" x2="367.1" y2="301" stroke="#b5651d" stroke-width="3" marker-end="url(#arrB)" />
<rect x="345" y="43" width="110" height="34" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="400" y="64" text-anchor="middle" fill="#222222">DANH S (source)</text>
<rect x="457.6" y="108" width="110" height="34" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="512.6" y="129" text-anchor="middle" fill="#222222">DANH 1</text>
<rect x="457.6" y="238" width="110" height="34" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="512.6" y="259" text-anchor="middle" fill="#222222">DANH 2</text>
<rect x="345" y="303" width="110" height="34" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="400" y="324" text-anchor="middle" fill="#222222">DANH D (dest)</text>
<rect x="232.4" y="238" width="110" height="34" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="287.4" y="259" text-anchor="middle" fill="#222222">DANH 3</text>
<rect x="232.4" y="108" width="110" height="34" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="287.4" y="129" text-anchor="middle" fill="#222222">DANH 4</text>

<text x="585" y="195" fill="`#1d5a8a`">Copy A: port A, clockwise</text>

<text x="215" y="195" text-anchor="end" fill="`#b5651d`">Copy B: port B, counter-clockwise</text>

<text x="400" y="192" text-anchor="middle" font-size="11" fill="`#222222`">ring of bridging nodes</text>

<text x="400" y="210" text-anchor="middle" font-size="11" fill="`#222222`">no external switches</text>

<text x="400" y="368" text-anchor="middle" fill="`#222222`">D keeps the first copy and discards the later one; a broken link leaves one copy intact.</text>

</svg>

#### Frame Format: HSR Tag

HSR inserts a 6-byte tag directly after the source MAC address, in place of the original EtherType, which moves behind the tag.

| Field | Size | Meaning |
| --- | --- | --- |
| HSR EtherType | 16 bits | Constant 0x892F |
| Path | 4 bits | Identifies the port or ring the copy was sent through (see the standard for the encoding when rings are coupled) |
| LSDU size | 12 bits | Size field used for validation (see the standard for the exact definition) |
| Sequence number | 16 bits | Per-source counter, incremented per frame sent |

The original EtherType and payload follow the tag. Because the tag is **inserted** into the header region, standard bridges and endpoints cannot interpret the frame. HSR traffic is confined to the ring, and a RedBox is needed to attach ordinary devices.

#### Forwarding Rules

A DANH applies these rules to a frame received on a ring port:

1. If the source MAC is its own, remove the frame from the ring.
2. If it is a unicast addressed to this node, deliver it once and do not forward it. The second copy arriving from the other direction is discarded as a duplicate.
3. If it is a multicast or broadcast, deliver it once (duplicates discarded) and forward it to the opposite port.
4. If it is a unicast addressed to another node, forward it to the opposite port without delivering it.

Implementations commonly also suppress forwarding of copies they have already forwarded. Where they do not, copies circulate until they return to their source, which roughly doubles ring load. Check the vendor documentation.

```mermaid
flowchart TD
    RX["Frame received on a ring port"] --> SRC{"Source MAC is this node?"}
    SRC -- "yes" --> REM["Remove from ring"]
    SRC -- "no" --> DST{"Destination address"}
    DST -- "unicast to this node" --> D1["Deliver first copy, discard later copy, do not forward"]
    DST -- "multicast or broadcast" --> D2["Deliver first copy once and forward to opposite port"]
    DST -- "unicast to other node" --> D3["Forward to opposite port without delivering"]
```

#### Supervision, RedBoxes, and Coupling

- **Supervision frames** are multicast frames (default address 01-15-4E-00-01-00, inner EtherType 0x88FB) sent periodically by every DANH in both directions. A RedBox sends them on behalf of the SANs it proxies and maintains a proxy node table.
- **RedBox:** attaches a SAN or a non-HSR switch to the ring. It tags outgoing frames, strips tags from incoming ones, and keeps SAN-to-SAN traffic from needlessly circulating.
- **Ring coupling:** two HSR rings can be coupled by a pair of RedBoxes, or a ring can be coupled to a PRP network by QuadBoxes. Using two coupling devices avoids introducing a single point of failure between the domains.

#### Latency Analysis

For a ring of $N$ nodes the farthest destination is $k=\lfloor N/2\rfloor$ hops away. With store-and-forward at each node,

$$t_{max} \approx k\,\frac{L}{R} + (k-1)\,t_{proc}$$

where $L$ is the on-wire frame size in bits (including preamble and inter-frame gap), $R$ is the link rate, and $t_{proc}$ is the per-node forwarding overhead. Cut-through forwarding reduces the per-hop term to roughly the time needed to receive the header fields used for the forwarding decision.

**Worked example** (illustrative, $N=20$ so $k=10$, $R=100\ \text{Mb/s}$, $t_{proc}=5\ \mu s$):

| Frame | On-wire size (with 6-byte tag, preamble, IFG) | $L/R$ | $t_{max}$ |
| --- | --- | --- | --- |
| Minimum frame | 90 bytes | 7.2 µs | about 117 µs |
| Maximum frame | 1544 bytes | 123.5 µs | about 1.28 ms |

At 1 Gb/s the same ring gives roughly 52 µs and 169 µs.

**Contention.** With non-preemptive strict priority, each hop can add up to one maximum-size lower-priority frame of blocking. At 100 Mb/s that is up to about 123.5 µs per hop, which can add on the order of 1 ms across 9 intermediate nodes.

**Capacity.** Each frame occupies one direction of (roughly) every ring link. In the balanced case the aggregate usable throughput is therefore bounded by a small multiple of the link rate (between $R$ and $2R$, depending on whether duplicate forwarding is suppressed), not by the number of nodes. A ring does not gain the spatial reuse that a switched network has.

**Example: ring latency estimator in Python**

```python
def hsr_ring_latency(n_nodes, frame_bytes, rate_bps, t_proc_s,
                     tag_bytes=6, cut_through=False, header_bytes=28,
                     blocking_frame_bytes=0):
    """
    Worst-case one-way latency across an HSR ring (illustrative model).
    frame_bytes: Ethernet frame size without preamble/IFG (e.g., 64..1518)
    header_bytes: bytes needed before a cut-through forwarding decision
                  (preamble, addresses, HSR tag); implementation-specific.
    blocking_frame_bytes: one lower-priority frame that may block each hop.
    """
    k = n_nodes // 2
    wire_bits = (frame_bytes + tag_bytes + 20) * 8      # +20: preamble and IFG
    t_frame = wire_bits / rate_bps
    t_head = header_bytes * 8 / rate_bps
    t_block = (blocking_frame_bytes + tag_bytes + 20) * 8 / rate_bps if blocking_frame_bytes else 0.0
    per_hop = (t_head if cut_through else t_frame) + t_proc_s + t_block
    # last link must always be fully received before delivery
    return (k - 1) * per_hop + t_frame + t_proc_s if k > 0 else 0.0

for size in (64, 1518):
    print(size, hsr_ring_latency(20, size, 100e6, 5e-6) * 1e6, "us")
```

**Expected behavior:** the output follows the table above to within a few microseconds (the code counts $t_{proc}$ at every node including the last, so it reads slightly higher). The model is a simplification and ignores queuing from other flows.

### PRP versus HSR and Other Mechanisms

| Property | PRP | HSR | RSTP | MRP | FRER (802.1CB) |
| --- | --- | --- | --- | --- | --- |
| Recovery time | Zero | Zero | Tens of ms to seconds | About 10 to 500 ms by class | Zero for protected streams |
| Topology | Two independent LANs, any topology each | Ring or coupled rings | Any | Ring | Any, with disjoint paths for each stream |
| Infrastructure | Duplicate switches and cabling | No switches inside the ring, nodes bridge | Standard switches | Ring-capable devices | TSN bridges and FRER-capable end systems or bridges |
| Scope of duplication | All frames at end nodes | All frames at end nodes | Not applicable | Not applicable | Configured streams only |
| Standard bridges usable | Yes (trailer is transparent) | No (tag is inserted) | Yes | Ring devices only | Needs FRER-aware bridges at replication and merge points |
| Traffic load | Each LAN carries all frames | Each frame loads the ring | Single path | Single path | Only protected streams are doubled |
| Main cost | Doubled network | Node cost and ring latency scaling | Recovery delay | Recovery delay | Configuration complexity |

```mermaid
flowchart TD
    START["Need seamless redundancy"] --> Q1{"Can two independent networks be built?"}
    Q1 -- "yes, large or meshed plant" --> PRP["PRP: dual LANs, standard switches"]
    Q1 -- "no, cost or cabling limits" --> Q2{"Ring topology and bounded node count?"}
    Q2 -- "yes" --> HSR["HSR: ring of bridging nodes"]
    Q2 -- "no" --> Q3{"Only selected streams need protection?"}
    Q3 -- "yes" --> FRER["TSN FRER on critical streams"]
    Q3 -- "no" --> OTHER["Re-evaluate topology or accept fast-recovery protocols"]
```

### Quantitative Dependability Analysis

**Availability.** If each of two independent paths has availability $a$, the redundant pair has

$$A = 1 - (1-a)^2$$

For $a=0.999$, a single path is unavailable about 8.76 hours per year, while the pair gives $A=0.999999$, about 31.5 seconds per year. The result assumes independent failures, so shared power, shared conduits, or common firmware faults reduce it.

**Why monitoring matters.** For two identical independent units with failure rate $\lambda$ and repair rate $\mu=1/\text{MTTR}$, the mean time to system failure (both down) is

$$MTTF_{sys} = \frac{3\lambda + \mu}{2\lambda^{2}}$$

With $\lambda = 0.1$ per year:

- MTTR of 1 day: about 18,265 years.
- MTTR of 1 year (failure masked and never noticed): about 65 years.

The redundancy layer hides the first failure from applications, so the repair time is set by how quickly operations staff learn about it. Treat detection time as part of MTTR.

**Example: LAN-loss simulation of PRP delivery in Python**

```python
import random, statistics

def simulate_prp(n=200_000, p_loss=0.01, seed=7):
    rng = random.Random(seed)
    lost, lat = 0, []
    for _ in range(n):
        # one-way delay in microseconds, None if the copy is lost
        a = None if rng.random() < p_loss else rng.gauss(120, 10)
        b = None if rng.random() < p_loss else rng.gauss(180, 40)
        got = [x for x in (a, b) if x is not None]
        if not got:
            lost += 1
        else:
            lat.append(min(got))
    return lost / n, statistics.mean(lat), max(lat)

print(simulate_prp())
```

**Expected behavior** (statistical): the residual loss fraction is near $p_{loss}^2 = 10^{-4}$, the mean latency tracks the faster LAN, and the maximum latency reflects the cases where only the slower LAN delivered the frame.

### Interaction with TSN, FRER, and Time Synchronization

**PRP over TSN LANs.** Each LAN can be a TSN network with its own gate schedule (IEEE 802.1Qbv). The two schedules should be built from the same cycle and compatible base times, so the delay difference $|d_A-d_B|$ stays well inside the duplicate-discard window.

**FRER interworking.** IEEE 802.1CB replicates and eliminates frames per stream using an R-TAG (EtherType 0xF1C1, 16-bit sequence number). It can be placed anywhere in the network rather than only at end nodes. The standard includes provisions for interworking with PRP and HSR networks (verify the clause and the supported combinations in the edition in use).

**PTP and gPTP.** Time synchronization has two specific pitfalls on redundant networks:

- **PRP:** the two LANs have different path delays. The duplicate-discard function must not merge PTP event messages from the two LANs, because each message's timestamps describe one specific path. Time-sync stacks therefore usually treat the two attachments as separate PTP ports or paths. The details depend on the profile (for example IEC/IEEE 61850-9-3) and edition [Unverified: profile- and edition-specific].
- **HSR:** ring nodes forward event messages with variable queuing delay. Time-aware rings therefore use nodes that act as transparent clocks, measuring residence time with hardware timestamps and correcting for it. Sync messages also arrive from both directions with different delays, so the follower needs a rule for which copy to use.

**Safety protocols.** PRP and HSR provide availability, not functional safety. Safety protocols (PROFIsafe, CIP Safety, FSoE and similar) run above the network with their own sequence counters and CRCs, so they do not depend on, and should not assume, duplicate removal below them.

### Implementation

#### Linux

The mainline `hsr` driver provides HSR and (in newer kernels) PRP as a virtual interface over two physical ports. HSR support has been in mainline for years, and PRP support was added in the 5.x series [Unverified: exact versions vary, check the kernel in use]. A typical setup:

```bash
# HSR ring interface over eth0 and eth1 (protocol version 1)
ip link add name hsr0 type hsr slave1 eth0 slave2 eth1 supervision 45 version 1
ip addr add 192.168.10.11/24 dev hsr0
ip link set hsr0 up

# PRP interface (kernel must support the proto option)
ip link add name prp0 type hsr slave1 eth0 slave2 eth1 supervision 45 proto 1
ip addr add 192.168.10.11/24 dev prp0
ip link set prp0 up

# Inspect
ip -d link show hsr0
```

The `supervision` value sets the last octet of the supervision multicast address (here 0x2D). Software forwarding is available in mainline, but throughput and latency are much better with hardware offload. Several industrial SoCs and switch ASICs (for example those based on TI PRU-ICSS, or Renesas RZ/N1) include HSR/PRP hardware support. Capabilities are device-specific.

#### Frame Parsing Examples

**PRP trailer detection in Python**

```python
import struct

PRP_SUFFIX = 0x88FB

def parse_rct(frame: bytes):
    """
    frame: Ethernet frame without FCS (as delivered by a driver).
    Returns (seq, lan_id, lsdu_size) or None if no plausible RCT.
    """
    if len(frame) < 14 + 6:
        return None
    seq, lan_size, suffix = struct.unpack("!HHH", frame[-6:])
    if suffix != PRP_SUFFIX:
        return None
    lan_id, lsdu = lan_size >> 12, lan_size & 0x0FFF
    if lan_id not in (0xA, 0xB):
        return None
    ethertype = struct.unpack("!H", frame[12:14])[0]
    header = 18 if ethertype == 0x8100 else 14          # VLAN-tagged frames
    if lsdu != len(frame) - header:                     # payload + padding + RCT
        return None
    return seq, lan_id, lsdu
```

**HSR tag parsing in Python**

```python
import struct

def parse_hsr_tag(frame: bytes):
    """Return dict with path, size field, sequence number, and inner EtherType."""
    if len(frame) < 20 or struct.unpack("!H", frame[12:14])[0] != 0x892F:
        return None
    ps, seq, inner = struct.unpack("!HHH", frame[14:20])
    return {"path": ps >> 12, "lsdu_size": ps & 0x0FFF,
            "seq": seq, "inner_ethertype": inner}
```

#### Duplicate Discard Table

**Example: expiring duplicate table in Python**

```python
import time
from collections import OrderedDict

class DuplicateDiscard:
    """(source MAC, sequence number) -> first-seen time, expired after forget_s."""
    def __init__(self, forget_s=0.4):
        self.forget_s = forget_s
        self.seen = OrderedDict()          # insertion order equals time order

    def _expire(self, now):
        while self.seen:
            _, t = next(iter(self.seen.items()))
            if now - t <= self.forget_s:
                break
            self.seen.popitem(last=False)

    def accept(self, src_mac, seq, now=None):
        now = time.monotonic() if now is None else now
        self._expire(now)
        key = (src_mac, seq)
        if key in self.seen:
            return False                   # duplicate: drop
        self.seen[key] = now
        return True                        # first copy: deliver
```

**Expected behavior:** the first call for a given pair returns `True`, any repeat within the forget time returns `False`, and the pair is accepted again after it expires. Production implementations run this in hardware or in the driver fast path with fixed-size hashed tables.

### Monitoring, Diagnostics, and Commissioning

**LRE counters.** The IEC 62439-3 management information (the LRE MIB, accessible through SNMP on conforming devices) defines per-interface counters. They include frames sent per port, unique frames received, duplicates received, wrong-LAN frames, and node tables with last-seen information. Exact object names vary by implementation.

**Interpreting counters.** Healthy dual-attached traffic shows roughly equal unique-plus-duplicate counts on both ports. A port whose duplicate count stays at zero while the other port's unique count grows is receiving nothing from its LAN, which signals a masked failure.

**Example: masked-failure detector in Python**

```python
def lan_health(rx_a, rx_b, dup_a, dup_b, min_frames=1000):
    """
    rx_*: frames received on each port during the window
    dup_*: of those, frames discarded as duplicates
    Returns a short diagnostic string.
    """
    if rx_a + rx_b < min_frames:
        return "insufficient traffic"
    if rx_b == 0 and rx_a > 0:
        return "LAN B silent: redundancy lost"
    if rx_a == 0 and rx_b > 0:
        return "LAN A silent: redundancy lost"
    ratio = min(rx_a, rx_b) / max(rx_a, rx_b)
    return "balanced" if ratio > 0.95 else f"imbalance {ratio:.2f}: investigate loss on weaker LAN"
```

**Commissioning checks.**

- Pull each cable and power down each switch in turn while a sequence-numbered traffic generator runs. Confirm zero frame loss at the application.
- Confirm that supervision frames show every expected node on both LANs (PRP) or in both directions (HSR).
- Verify that every switch passes frames of at least 1524 bytes.
- Measure the real LAN delay difference and compare it against the entry-forget time.
- Check that no cabling error exists between LANs (wrong-LAN counters stay at zero).
- Packet analyzers such as Wireshark typically include PRP trailer and HSR tag dissectors, which help to inspect captures [verify support in the version in use].

### Failure Scenarios

| Scenario | PRP | HSR |
| --- | --- | --- |
| Single link or cable break | One LAN loses a node, the other copy delivers, no frame loss | Ring becomes a line, the other-direction copy delivers, no frame loss |
| Single switch failure | That LAN degrades, the other LAN carries all traffic | No switches in the ring; a node failure breaks the ring at that node |
| Node (DANP/DANH) failure | Node is lost, nothing else is affected | Failed node breaks the ring and the ring becomes a line, other nodes continue |
| Two failures on the same path | Still covered by the other LAN | Second break isolates nodes between the breaks |
| One failure on each LAN | Nodes attached to both broken parts may lose connectivity | Not applicable |
| LANs bridged by mistake | Loops or storms possible, redundancy defeated | Not applicable |
| Excess skew between paths | Late copies delivered as new frames (duplicates) | Excess ring latency or delayed copies |
| Unmonitored first failure | Second failure causes outage | Second failure causes outage |

### Design Guidance for Robotics and Automation

- **Choose by topology.** PRP suits plant backbones, fleet servers, and large meshed networks where two independent infrastructures are affordable. HSR suits cells with daisy-chained devices (drives, remote I/O, robot controllers) where a ring is natural and external switches are undesirable.
- **Budget ring size by latency.** For HSR, compute worst-case latency using the formula above, including blocking by maximum-size frames, and compare it with the shortest control cycle on the ring.
- **Segregate time domains.** Decide how time synchronization runs over the redundant network (separate PTP ports per PRP LAN, transparent-clock behavior in HSR rings) and validate time error under failure conditions.
- **Protect only what needs it.** Both protocols double (PRP) or ring-load (HSR) all traffic. For networks where only a few streams are critical, per-stream FRER can be cheaper.
- **Mobile robots and wireless.** Duplicating traffic over two radio links (two access points or two technologies) gives link diversity, but wireless delay variation is large compared with the duplicate-discard window. Evaluate skew and the sequence-number constraints before relying on it [Inference: depends on radio technology and roaming behavior].
- **Security.** PRP and HSR provide no authentication. Supervision frames can be spoofed. Link-layer security such as MACsec is simple to combine with PRP, but per-hop decrypt and re-encrypt makes it costly in HSR rings [Inference: depends on hardware].
- **Maintenance.** Establish an operations process for alarms from LRE counters so that a masked failure is repaired before a second one occurs.

### Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| Bridging the two PRP LANs | Loops, storms, no independence | Physically and logically separate the LANs |
| Frame-size limit of 1518 on some switch | Maximum-size frames dropped | Raise MTU or max frame size on all devices |
| Excess LAN skew | Duplicates delivered upward | Keep $\lvert d_A-d_B\rvert \ll T_{forget}$, tune table timers |
| Mixing PRP-0 and PRP-1 or HSR versions | No interoperability | Verify version support per device |
| Silent single-LAN loss | Redundancy gone, no alarm | Poll LRE counters, alarm on one-sided traffic |
| Common-cause failures | Both paths fail together | Separate power, routes, and firmware where possible |
| Non-HSR device in a ring | Tagged frames not understood | Attach via RedBox |
| Large HSR rings | Latency exceeds control cycle | Split into coupled rings |
| Assuming redundancy equals safety | Safety claims unsupported | Use a certified safety protocol above the network |
| Duplicates delivered to applications | Repeated commands or samples | Ensure the LRE is in duplicate-discard mode, or handle sequence numbers above it |

### Design Checklist

1. Decide between PRP, HSR, and per-stream FRER from topology, cost, and latency budget.
2. Confirm the standard edition and protocol version supported by every device.
3. For PRP, build two physically independent LANs and verify the skew and sequence-number constraints.
4. For HSR, compute worst-case ring latency including blocking, and couple rings if it exceeds the cycle time.
5. Raise frame-size limits on every device that carries tagged or trailer frames.
6. Attach SANs only through RedBoxes (or accept their non-redundant status explicitly).
7. Define how PTP or gPTP operates over the redundant network and test time error under failure.
8. Enable and alarm on LRE counters and supervision-based node tables.
9. Test every single-failure case at commissioning and repeat after changes.
10. Plan repair processes so that detection time and MTTR stay short.

**Conclusion**

PRP and HSR achieve zero recovery time by duplicating every frame onto two paths and discarding the later copy, using a per-source sequence number carried in a 6-byte trailer (PRP) or tag (HSR). PRP builds the redundancy from two independent networks and works with standard switches, while HSR builds it into a ring of bridging nodes and removes the need for switches at the cost of ring-wide latency and load. Both mask failures instead of repairing them, so their dependability depends as much on monitoring and repair speed as on the protocol. Combined with TSN scheduling, time synchronization, and application-level safety protocols, they provide a network foundation for high-availability robotic and automation systems.

**Related Topics**

- IEC 62439-3 PRP and HSR interoperability and conformance testing
- IEEE 802.1CB FRER stream identification and sequence recovery
- HSR-PRP coupling with QuadBoxes and ring-of-rings design
- PTP and gPTP profiles for power utility automation (IEC/IEEE 61850-9-3)
- MRP, DLR, and other ring redundancy protocols for industrial Ethernet
- IEEE 802.1Qbv scheduling across redundant TSN LANs
- Redundant transmission in wireless industrial networks (Wi-Fi and 5G)
- Availability modeling with reliability block diagrams and Markov models
- SNMP LRE MIB monitoring and alarm integration
- Functional safety black-channel protocols over redundant networks
## Segmentation, Fragmentation, and Reassembly

### Overview

A layer's **PDU** (Protocol Data Unit) is the unit exchanged between its peer entities. It consists of **PCI** (Protocol Control Information, the header and trailer fields) plus the **SDU** (Service Data Unit, the user data received from the layer above). Every link, protocol and device has a maximum PDU size, usually called the **MTU** (Maximum Transmission Unit). When the SDU from the upper layer is larger than what the lower layer can carry in one PDU, it must be split and later rebuilt.

- **Segmentation**: an (N)-entity maps one (N)-SDU into several (N)-PDUs, each carrying part of the SDU. This is normally end-to-end between peer entities (TCP segments, CANopen SDO segments, DNP3 transport segments, OPC UA chunks).
- **Fragmentation**: splitting of a PDU that has already been formed, typically so it fits a smaller MTU on the path. In IPv4 an intermediate router can do this. The term is also used for MAC-layer splitting (IEEE 802.11, IEEE 802.3br) and adaptation layers (6LoWPAN).
- **Reassembly**: the reverse operation at the receiver. It collects the pieces, restores their order and presents the original SDU to the upper layer.

In the OSI Basic Reference Model (ISO/IEC 7498-1) these are formal layer functions. *Segmenting and reassembling* is one of three related mapping functions. *Blocking and deblocking* maps several SDUs into one PDU, and *concatenation and separation* maps several PDUs into one lower-layer SDU. Only the first splits data. The other two combine it, as in industrial Ethernet frames that carry multiple EtherCAT datagrams.

Terminology is not uniform across standards. TCP says "segment", IP says "fragment", DNP3 uses "fragment" for an application-layer message, OPC UA says "chunk", and CAN-based protocols say "segment" or "packet". The function matters more than the name.

**Key Points**

- Splitting is forced by a size limit somewhere on the path (frame size, buffer size, protocol length field).
- Each piece needs enough control information for the receiver to find its position and detect the last piece.
- Reassembly consumes buffers and timers at the receiver and turns one loss event into loss of the whole message.
- Industrial networks have very small limits (8-byte CAN frames, 127-byte IEEE 802.15.4 frames, 253-byte Modbus PDUs), so splitting is a routine design concern.

---

### Why Size Limits Exist

| Technology / protocol | Typical size limit |
| --- | --- |
| Classical CAN | 8 bytes of data per frame |
| CAN FD | Up to 64 bytes of data per frame |
| IEEE 802.15.4 | 127-byte PHY packet (roughly 100 bytes left for payload after MAC overhead) |
| Ethernet (IEEE 802.3) | 1500-byte payload (1518-byte frame, 1522 with an 802.1Q VLAN tag) |
| Jumbo frames | Commonly about 9000 bytes, vendor-specific and not universal in industrial gear |
| IEEE 802.11 | MSDU up to 2304 bytes |
| IPv4 | 65535-byte total length. Minimum link MTU 68 bytes. Hosts must be able to reassemble at least 576 bytes |
| IPv6 | Minimum link MTU 1280 bytes |
| Modbus | 253-byte PDU (256-byte serial ADU, 260-byte TCP ADU) |

Limits exist for several reasons:

- **Error rate**: on noisy media a long frame is more likely to be corrupted, and the whole frame is lost.
- **Buffers**: low-cost field devices have small RAM.
- **Fairness and latency**: a long non-preemptible frame blocks everything behind it on a shared medium.
- **Field widths**: length fields, offsets and counters are finite.

The serialization time of an Ethernet frame with $L$ payload bytes at line rate $R$ (bit/s), counting 38 bytes of preamble, header, FCS and inter-frame gap, is:

$$T_{\text{frame}} = \frac{8\,(L + 38)}{R}$$

For $L = 1500$ and $R = 100\ \text{Mbit/s}$, $T_{\text{frame}} \approx 123\ \mu s$. A time-critical frame that arrives just after a maximum-size frame has started must wait for it, which is why real-time Ethernet profiles limit non-real-time frame sizes or use preemption.

---

### Terminology and Layer Placement

| Mechanism | Layer | Performed by | Reassembled by | Identification of pieces |
| --- | --- | --- | --- | --- |
| TCP segmentation | Transport | Sending host | Receiving host | Byte sequence numbers |
| IPv4 fragmentation | Network | Source host or any router | Destination host | Identification, fragment offset, MF flag |
| IPv6 fragmentation | Network | Source host only | Destination host | Fragment header (offset, M flag, 32-bit ID) |
| 6LoWPAN fragmentation | Adaptation | Sender or mesh node | Destination (or each hop, depending on forwarding mode) | Datagram tag, size, offset |
| IEEE 802.11 fragmentation | MAC | Transmitting station | Receiving station | Sequence number, fragment number, More Fragments bit |
| IEEE 802.3br preemption | MAC | Transmitting port | Next-hop port (per hop) | Fragment count, express/preemptable framing |
| CANopen SDO segmentation | Application (CAN-based) | Client or server | Peer | Toggle bit, last-segment bit |
| ISO-TP (ISO 15765-2) | Transport (CAN) | Sender | Receiver | Frame type, 4-bit sequence number |
| DNP3 transport | Transport | Sender | Receiver | FIR, FIN, 6-bit sequence |
| OPC UA chunking | Secure channel | Sender | Receiver | Chunk type F/C/A, sequence number |
| Modbus request splitting | Application | Client application | Client application | Register address ranges |

**Where reassembly happens** matters for design. **End-to-end reassembly** (IP, TCP) keeps routers simple, and intermediate devices forward pieces independently. **Per-hop reassembly** (IEEE 802.3br) restores the frame at each link. In 6LoWPAN mesh networks, *mesh-under* forwarding passes link-layer fragments along without reassembly. *Route-over* forwarding reassembles the IPv6 packet at every IP hop.

---

### Core Mechanism

#### Information carried per piece

To reassemble, the receiver needs four items from every piece:

1. **Message identifier**: which original message the piece belongs to (IP Identification, 6LoWPAN datagram tag, OPC UA request ID, TCP connection 4-tuple).
2. **Position**: where the piece belongs (byte offset, sequence number, or fragment index).
3. **Completion indicator**: how the receiver knows it has everything (a "more fragments" flag, a total length, a "last" bit, or a "final" chunk type).
4. **Piece length**: usually implied by the lower-layer frame length.

| Position scheme | Examples | Properties |
| --- | --- | --- |
| Byte offset | IPv4/IPv6 fragment offset, 6LoWPAN FRAGN, TCP sequence number | Pieces can arrive in any order and can be reassembled directly into place. Duplicates are easy to detect. |
| Sequential counter | ISO-TP sequence number (mod 16), J1939 TP packet number, DNP3 transport SEQ (mod 64) | Compact. Assumes in-order delivery or detects a gap by comparing counters. Wraps around. |
| Alternating toggle bit | CANopen SDO segments | Detects only a repeated or missing segment in a strict request/acknowledge exchange. |
| Explicit first/middle/last markers | DNP3 FIR/FIN, OPC UA F/C/A chunks | Delimits the message without a total-length field. |

#### Reassembly requirements

A reassembly entity needs:

- a **context** per message in progress (buffer plus metadata),
- an **insertion rule** for each arriving piece,
- a **completion test** (all bytes present and the last piece seen),
- a **timer** that discards incomplete contexts,
- **resource limits** on the number and size of concurrent contexts,
- a policy for **duplicates, overlaps and out-of-range pieces**.

```mermaid
flowchart TD
    A["Piece arrives"] --> B{"Context exists for message key?"}
    B -->|no| C["Allocate context and start reassembly timer"]
    B -->|yes| D["Insert piece at its position"]
    C --> D
    D --> E{"Last piece seen and no holes?"}
    E -->|yes| F["Deliver SDU to upper layer and free context"]
    E -->|no| G{"Timer expired or resource limit hit?"}
    G -->|yes| H["Discard context, optionally report error"]
    G -->|no| I["Wait for next piece"]
```

**Segmentation capacity** and **overhead** follow from the per-piece payload capacity $S$ and per-piece header size $H$ for a message of $L$ bytes:

$$n = \left\lceil \frac{L}{S} \right\rceil, \qquad
\eta = \frac{L}{L + n\,H}$$

**Loss amplification.** If each piece is lost independently with probability $p$ and any lost piece destroys the whole message (no per-piece retransmission), the message-loss probability is:

$$P_{\text{msg}} = 1 - (1 - p)^{n}$$

For $p = 0.001$ and $n = 3$, $P_{\text{msg}} \approx 0.003$, about three times the single-frame loss rate.

**Key Points**

- Offset-based schemes tolerate reordering. Counter-based schemes usually assume ordering and treat a gap as an error.
- A reassembly timer is essential. Without it, lost pieces leak buffers forever.
- Per-piece retransmission (TCP, SDO acknowledgments) avoids loss amplification, while IP-level fragmentation has none.

---

### TCP Segmentation

TCP presents an ordered **byte stream**. The sender cuts the stream into segments and the receiver reassembles them by sequence number. Each side announces its **MSS** (Maximum Segment Size) in the SYN segment. The MSS is the largest TCP payload the sender of the option is prepared to receive in one segment:

$$\text{MSS} = \text{MTU} - H_{\text{IP}} - H_{\text{TCP}}$$

| Case | MSS |
| --- | --- |
| IPv4 over Ethernet (MTU 1500, 20 B IP, 20 B TCP) | 1460 bytes |
| IPv6 over Ethernet (40 B IP, 20 B TCP) | 1440 bytes |
| IPv4 with the 12-byte TCP timestamp option on each segment | 1448 bytes of payload |
| No MSS option received (IPv4 default) | 536 bytes |

Important behaviors:

- Segment boundaries are **not** preserved. Several small writes may be merged into one segment (Nagle's algorithm, and queued data), and one large write is split. A retransmission may also be repacketized differently from the original. Application protocols must therefore add their own framing, such as the length field in the Modbus TCP MBAP header.
- TCP normally sets the **DF** (Don't Fragment) bit and relies on Path MTU Discovery, so IP fragmentation of TCP traffic is rare.
- **Segmentation offload** (TSO/GSO on transmit, LRO/GRO on receive) lets the NIC or driver perform segmentation. Packet captures taken on the host may show "segments" larger than the MTU that never appear on the wire in that size.
- A lost segment is retransmitted individually, and data behind it is held until the hole is filled (head-of-line blocking), which adds latency and jitter that cyclic real-time traffic cannot tolerate.

---

### IP Fragmentation

#### IPv4 header fields

| Field | Size | Role in fragmentation |
| --- | --- | --- |
| Identification | 16 bits | Same value in all fragments of one datagram |
| Flags: DF | 1 bit | If set, routers must not fragment and must drop the packet, returning an ICMP error if it is too large |
| Flags: MF | 1 bit | 1 on all fragments except the last |
| Fragment Offset | 13 bits | Position of the fragment's data in the original payload, in **units of 8 bytes** |
| Total Length | 16 bits | Header plus data length of this fragment |

Every fragment except the last must carry a data length that is a multiple of 8 bytes, because the offset is in 8-byte units. The maximum data per fragment for a link with MTU $M$ and IP header length $H$ is:

$$D_{\max} = 8 \left\lfloor \frac{M - H}{8} \right\rfloor$$

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-labelledby="t3 d3">
<title id="t3">IPv4 Fragmentation of a 3980-byte Payload at MTU 1500 (svg_diagram)</title>
<desc id="d3">A 3980-byte payload is split into fragments of 1480, 1480 and 1020 data bytes. Each fragment receives its own 20-byte IP header with offsets 0, 185 and 370 and the MF flag set on the first two.</desc>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IPv4 Fragmentation of a 3980-byte Payload at MTU 1500 (svg_diagram)</text>
<text x="50" y="52" font-family="Arial, sans-serif" font-size="12" fill="#111111">Original payload (3980 bytes)</text>
<rect x="50" y="60" width="222" height="36" fill="#e8f1fb" stroke="#333333" />
<text x="161" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">bytes 0 - 1479</text>
<rect x="272" y="60" width="222" height="36" fill="#e6f4ea" stroke="#333333" />
<text x="383" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">bytes 1480 - 2959</text>
<rect x="494" y="60" width="153" height="36" fill="#fdf1e0" stroke="#333333" />
<text x="570" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">bytes 2960 - 3979</text>
<text x="50" y="112" font-family="Arial, sans-serif" font-size="11" fill="#555555">offset 0</text>
<text x="276" y="112" font-family="Arial, sans-serif" font-size="11" fill="#555555">offset 185</text>
<text x="498" y="112" font-family="Arial, sans-serif" font-size="11" fill="#555555">offset 370</text>
<line x1="161" y1="96" x2="205" y2="168" stroke="#333333" marker-end="url(#a3)" />
<line x1="383" y1="96" x2="491" y2="168" stroke="#333333" marker-end="url(#a3)" />
<line x1="570" y1="96" x2="742" y2="168" stroke="#333333" marker-end="url(#a3)" />
<rect x="50" y="170" width="44" height="36" fill="#eeeeee" stroke="#333333" />
<text x="72" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IP hdr</text>
<text x="72" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">20 B</text>
<rect x="94" y="170" width="222" height="36" fill="#e8f1fb" stroke="#333333" />
<text x="205" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">data 1480 B</text>
<rect x="336" y="170" width="44" height="36" fill="#eeeeee" stroke="#333333" />
<text x="358" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IP hdr</text>
<text x="358" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">20 B</text>
<rect x="380" y="170" width="222" height="36" fill="#e6f4ea" stroke="#333333" />
<text x="491" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">data 1480 B</text>
<rect x="622" y="170" width="44" height="36" fill="#eeeeee" stroke="#333333" />
<text x="644" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IP hdr</text>
<text x="644" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">20 B</text>
<rect x="666" y="170" width="153" height="36" fill="#fdf1e0" stroke="#333333" />
<text x="742" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">data 1020 B</text>
<text x="183" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fragment 1</text>
<text x="183" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">offset 0, MF=1, total 1500 B</text>
<text x="469" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fragment 2</text>
<text x="469" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">offset 185, MF=1, total 1500 B</text>
<text x="742" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fragment 3</text>
<text x="742" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">offset 370, MF=0, total 1040 B</text>
<text x="450" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Header boxes are not drawn to scale. Offsets are in 8-byte units.</text>
<text x="450" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">The receiver reassembles by (source, destination, protocol, Identification).</text>
</svg>

**Example**

A 4000-byte IPv4 datagram (20-byte header plus 3980 bytes of payload) must cross an Ethernet link with MTU 1500.

- $D_{\max} = 8\lfloor (1500 - 20)/8 \rfloor = 8 \times 185 = 1480$ bytes.
- $n = \lceil 3980 / 1480 \rceil = 3$ fragments.

| Fragment | Data bytes | Offset field (8-byte units) | MF | Total length |
| --- | --- | --- | --- | --- |
| 1 | 1480 | 0 | 1 | 1500 |
| 2 | 1480 | 185 | 1 | 1500 |
| 3 | 1020 | 370 | 0 | 1040 |

Total IP-layer bytes sent: $3980 + 3 \times 20 = 4040$, which is 40 bytes more than the original 4000.

**Refragmentation.** A router further along the path may need to fragment a fragment. If Fragment 1 meets a link with MTU 600, then $D_{\max} = 8\lfloor 580/8 \rfloor = 576$, so its 1480 bytes become 576 + 576 + 328. The new offsets are $0$, $72$ and $144$, and all three keep **MF = 1**, because the original datagram is not complete until Fragment 3 arrives. Offsets are always relative to the original datagram.

#### IPv6 fragmentation

IPv6 removes fragmentation from routers. **Only the source** may fragment, using a **Fragment extension header** (8 bytes) containing a 13-bit fragment offset (8-byte units), an M (more fragments) flag and a 32-bit Identification. A router that cannot forward a packet drops it and returns an ICMPv6 **Packet Too Big** message. Every link must support an MTU of at least 1280 bytes, and the reassembly timeout is 60 seconds (RFC 8200). IPv6 also forbids overlapping fragments, whereas IPv4 behavior in that case is implementation-dependent.

#### Path MTU Discovery

To avoid fragmentation, a sender discovers the smallest MTU along the path (the **PMTU**):

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Router (next link MTU 1400)
    participant D as Destination
    S->>R: Packet 1500 B, DF=1
    R-->>S: ICMP Fragmentation Needed (next-hop MTU 1400)
    Note over S: PMTU cache updated to 1400, MSS reduced
    S->>R: Packet 1400 B, DF=1
    R->>D: Packet 1400 B
```

- IPv4 uses the DF bit and the ICMP "Fragmentation Needed" message (Type 3, Code 4). IPv6 uses ICMPv6 Packet Too Big.
- If a firewall blocks these ICMP messages, large packets vanish silently (a **PMTU black hole**). Packetization-layer PMTU discovery (RFC 4821, RFC 8899) probes with actual data instead.
- Pure Layer 2 devices never send ICMP. An MTU mismatch inside one Layer 2 domain (for example, a trunk that does not accept the extra 4 bytes of a VLAN tag) gives silent drops with no feedback.

#### UDP and fragmentation

UDP does not segment. A UDP datagram can be up to 65507 bytes of payload over IPv4 (65535 − 20 − 8), and anything above the path MTU is fragmented by IP. Only the first fragment contains the UDP header, so devices that filter by port cannot classify later fragments without reassembly. For this reason, UDP-based industrial messages (for example, EtherNet/IP implicit I/O or PTP) are normally sized to fit in one frame.

#### Drawbacks of IP fragmentation

- **Loss amplification.** Loss of any fragment discards the whole datagram, as in the equation above. For $p = 0.002$ per fragment and $n = 8$, $P_{\text{msg}} = 1 - 0.998^{8} \approx 1.6\%$.
- **Overhead.** Each fragment repeats a 20-byte IPv4 header.
- **ID reuse.** With a 16-bit Identification field, at about 81,000 packets/s (1500-byte frames at 1 Gbit/s) the ID wraps in roughly 0.8 s. This is shorter than typical reassembly timeouts, so fragments of different datagrams can be mixed and silently corrupt data. Transport checksums are the last line of defense (RFC 4963).
- **Resource and security cost.** Reassembly buffers at hosts and middleboxes are a denial-of-service target (see Security below).
- **No selective retransmission.** The transport layer must resend the full datagram.

**Key Points**

- Prefer sizing application messages so that they never need IP fragmentation. Let TCP segment or let the application split data.
- Fragment size computations must respect the multiple-of-8 rule.
- Treat the reassembly timeout and ID reuse behavior as implementation-dependent. Linux, for example, defaults to a 30-second IPv4 reassembly timeout (`net.ipv4.ipfrag_time`), while RFC 1122 recommends 60 to 120 seconds.

---

### Link-Layer Fragmentation

#### IEEE 802.11 MAC

A station may split an MSU (up to 2304 bytes) into up to 16 fragments (4-bit fragment number) when the size exceeds the *fragmentation threshold*. Each fragment carries a sequence number and fragment number plus a *More Fragments* bit, and each is individually acknowledged. Fragmenting reduces the retransmission cost on lossy channels, at the price of extra header and acknowledgment overhead. It is commonly left disabled by default.

#### IEEE 802.15.4 and 6LoWPAN

IPv6 requires a minimum link MTU of 1280 bytes, but an IEEE 802.15.4 frame holds only about 100 bytes of payload. The 6LoWPAN adaptation layer (RFC 4944) bridges the gap:

| Header | Size | Fields |
| --- | --- | --- |
| FRAG1 (first fragment) | 4 bytes | Dispatch (`11000`), datagram_size (11 bits), datagram_tag (16 bits) |
| FRAGN (subsequent) | 5 bytes | Dispatch (`11100`), datagram_size, datagram_tag, datagram_offset (8 bits, units of 8 bytes) |

The maximum reassembly time is 60 seconds. With **mesh-under** forwarding, nodes forward individual fragments without reassembling. This reduces latency but multiplies the effect of any single loss. With **route-over** forwarding, each IP hop reassembles and re-fragments.

#### IEEE 802.3br / 802.1Qbu frame preemption

Time-Sensitive Networking provides *frame preemption*. A preemptable frame (best-effort traffic) can be interrupted at a switch port so that an express frame (time-critical traffic) is transmitted immediately. The preemptable frame is split into mPackets with a fragment count and an mCRC, and is reassembled **at the next hop only**. This differs from IP fragmentation in that it is a hop-local MAC mechanism, invisible to the layers above. Minimum fragment sizes apply, so check the standard for the exact limits.

---

### Segmentation in Industrial Protocols

| Protocol | Limit forcing the split | Mechanism | Who reassembles |
| --- | --- | --- | --- |
| Modbus (serial and TCP) | 253-byte PDU | No protocol fragmentation. The application splits large register ranges into multiple requests | Client application |
| Classical CAN and CAN FD | 8-byte (CAN) or 64-byte (CAN FD) data field | Higher-layer protocols: CANopen SDO segmented/block transfer, ISO-TP, J1939 transport protocol, DeviceNet fragmentation | Receiving node's higher-layer entity |
| PROFIBUS | One telegram per service (SD2 data unit up to about 246 bytes) | No fragmentation. Larger transfers use several services (verify against the standard edition) | Application |
| PROFINET IO | Cyclic: one Ethernet frame (up to about 1440 bytes of IO data per RT frame, verify edition). Acyclic: DCE/RPC over UDP | Cyclic data is never fragmented. Acyclic record data can use RPC-level fragmentation [Unverified: limits and usage depend on the specification edition] | RPC layer |
| EtherNet/IP and CIP | Connection size (511 bytes in a standard Forward_Open, up to 65535 with Large_Forward_Open) | Large connection sizes for connected messaging. Fragmented services at application level (for example, Logix Read Tag Fragmented). DeviceNet defines a CIP fragmentation protocol for 8-byte CAN frames | Application / CIP |
| EtherCAT | One Ethernet frame (about 1498 bytes of EtherCAT payload) | Master spreads process data over multiple datagrams or frames. Mailbox protocols: CoE segmented SDO, FoE packets, EoE fragments of Ethernet frames | Master and slave mailbox handlers |
| OPC UA (UA TCP) | Negotiated buffer sizes (minimum 8192 bytes) | Message chunking: chunk types F (final), C (intermediate), A (abort) | Secure channel layer |
| DNP3 | 250 bytes of user data per link frame | Transport function: FIR, FIN and 6-bit SEQ | Receiver transport function |
| IEC 60870-5-104 | APDU of at most 253 bytes after the length byte (ASDU up to 249 bytes) | No fragmentation. Information is split across ASDUs by the application. TCP segments underneath | Application |
| IEC 61850 GOOSE / Sampled Values | One Ethernet frame | None. Data sets must fit in a frame | Not applicable |
| IPv6 over 802.15.4 | 127-byte PHY frame | 6LoWPAN FRAG1 / FRAGN | Adaptation layer |

#### Modbus: application-level splitting

A Modbus PDU is limited to 253 bytes. The maximum counts per request follow from that limit:

- **Read Holding Registers** (function `0x03`): at most 125 registers. The response PDU is 1 (function) + 1 (byte count) + 250 = 252 bytes.
- **Write Multiple Registers** (function `0x10`): at most 123 registers. The request PDU is 1 + 2 + 2 + 1 + 2N bytes, which must be at most 253, so $N \le 123$.
- **Read Coils** (function `0x01`): at most 2000 coils (250 bytes).

To read 300 registers, a client issues $\lceil 300/125 \rceil = 3$ requests, for example 125 + 125 + 50 registers. Because the reads happen at different instants, the combined result is **not an atomic snapshot**, and the application must handle values that change between requests.

#### CANopen SDO segmented transfer

CANopen SDO (Service Data Object) transfers use a client-server relationship between an SDO client and the object dictionary of a server. Each transfer is addressed by index and sub-index. All SDO frames carry 8 data bytes. Three modes exist:

- **Expedited**: up to 4 data bytes in a single request/response pair.
- **Segmented**: each segment carries up to 7 data bytes and has a *toggle bit* that alternates, plus a *last segment* flag. Each segment is acknowledged by the server.
- **Block transfer**: a block of up to 127 segments is sent before one acknowledgment, with an optional CRC. This trades latency for throughput.

```mermaid
sequenceDiagram
    participant C as SDO Client
    participant S as SDO Server (node 5)
    C->>S: Initiate download (size = 20 B)
    S-->>C: Initiate download response
    C->>S: Segment 1 (7 B, toggle 0)
    S-->>C: Segment response (toggle 0)
    C->>S: Segment 2 (7 B, toggle 1)
    S-->>C: Segment response (toggle 1)
    C->>S: Segment 3 (6 B, toggle 0, last)
    S-->>C: Segment response (toggle 0)
```

**Example**

A client writes a 20-byte string to index `0x2000`, sub-index `1` of node 5. The request COB-ID is `0x605` and the response COB-ID is `0x585`.

| # | Direction | COB-ID | Data bytes (hex) | Meaning |
| --- | --- | --- | --- | --- |
| 1 | Client → Server | `0x605` | `21 00 20 01 14 00 00 00` | Initiate download request, size indicated, size = 20 |
| 2 | Server → Client | `0x585` | `60 00 20 01 00 00 00 00` | Initiate download response |
| 3 | Client → Server | `0x605` | `00` + 7 data bytes | Segment 1, toggle 0, not last |
| 4 | Server → Client | `0x585` | `20 00 00 00 00 00 00 00` | Segment response, toggle 0 |
| 5 | Client → Server | `0x605` | `10` + 7 data bytes | Segment 2, toggle 1 |
| 6 | Server → Client | `0x585` | `30 00 00 00 00 00 00 00` | Segment response, toggle 1 |
| 7 | Client → Server | `0x605` | `03` + 6 data bytes + 1 unused byte | Segment 3, toggle 0, 1 unused byte, last |
| 8 | Server → Client | `0x585` | `20 00 00 00 00 00 00 00` | Segment response, toggle 0 |

The transfer needs 8 frames. At 500 kbit/s a classical CAN frame with 8 data bytes is about 111 bits without bit stuffing (about 222 µs). The total is therefore about $8 \times 222\ \mu s \approx 1.8$ ms, excluding stuffing bits and node processing delay. In general, $n$ segments need $2(n+1)$ frames, so SDO segmentation is stop-and-wait with a payload efficiency of about 3.5 bytes per frame.

#### ISO-TP (ISO 15765-2) over CAN

ISO-TP provides a transport protocol over CAN that is faster than SDO segmentation because it uses flow control instead of per-segment acknowledgment. The first nibble of the first data byte identifies the frame type:

| Frame type | PCI nibble | Content (classical CAN) |
| --- | --- | --- |
| Single Frame (SF) | `0` | Up to 7 data bytes, 4-bit length |
| First Frame (FF) | `1` | 12-bit total length, 6 data bytes |
| Consecutive Frame (CF) | `2` | 4-bit sequence number (mod 16, first CF uses 1), 7 data bytes |
| Flow Control (FC) | `3` | Flow status (continue / wait / overflow), block size (BS), minimum separation time (STmin) |

**Example**: a 20-byte message needs FF (6 bytes) + CF1 (7 bytes) + CF2 (7 bytes) = 3 data frames, plus an FC frame from the receiver. On the wire: FF `10 14 d0..d5`, FC `30 00 00` (continue, no further flow control, no separation delay), CF1 `21 d6..d12`, CF2 `22 d13..d19`. The receiver can throttle the sender through BS and STmin, which protects small devices from overrun. The 2016 edition of the standard also defines an escape sequence for lengths above 4095 bytes.

**SAE J1939** (heavy vehicles and engines, also used in mobile machinery) uses its own transport protocol: connection management (RTS/CTS or broadcast announce) and data transfer packets carrying 7 bytes each, with a maximum of 255 packets, so messages up to $255 \times 7 = 1785$ bytes. An extended transport protocol handles larger messages.

#### DNP3 transport function

DNP3 is layered explicitly. The application layer produces a **fragment** (default maximum typically 2048 bytes, configurable). The **transport function** splits it into **segments**, each with a 1-byte header (FIR flag in bit 6, FIN flag in bit 7, 6-bit sequence number). The link layer then carries at most 250 bytes of user data per frame. One byte of that is the transport header, so each segment carries up to 249 bytes of application data. Each link frame has a 10-byte header with CRC, and every 16 bytes of data are followed by a 2-byte CRC.

**Example**: a 2048-byte application fragment gives $\lceil 2048/249 \rceil = 9$ segments (eight segments of 249 bytes and one of 56 bytes).

- A full link frame is $10 + 250 + 16 \times 2 = 292$ bytes.
- The last frame carries 57 bytes of user data in four blocks (16, 16, 16, 9), so it is $10 + 57 + 4 \times 2 = 75$ bytes.
- The total on the link is $8 \times 292 + 75 = 2411$ bytes for 2048 bytes of application data, an overhead of about 15%.

#### OPC UA chunking

During UA TCP connection setup, the client's Hello and the server's Acknowledge messages exchange receive and send buffer sizes, a maximum message size and a maximum chunk count (0 means no limit). A message larger than the negotiated buffer is split into **chunks**. Every chunk has a header with a message type, a **chunk type** (`F` final, `C` intermediate, `A` abort) and a size. Chunks of one message share a request ID and carry increasing sequence numbers. The sender can cancel a partially sent message with an abort chunk. Services that return large result sets (Browse, HistoryRead) also use application-level *continuation points* to page results.

#### EtherCAT

An EtherCAT frame has a 2-byte header followed by datagrams (10-byte header, data, 2-byte working counter). Several datagrams are concatenated into one frame. If the process image is larger than one frame, the master uses several frames per cycle (application-level splitting). Acyclic **mailbox** protocols use fragmentation internally:

- **CoE** (CANopen over EtherCAT) uses segmented SDO transfers when the data exceeds the mailbox size.
- **FoE** (File over EtherCAT) transfers files as numbered packets.
- **EoE** (Ethernet over EtherCAT) carries standard Ethernet frames as mailbox fragments with a fragment number and a last-fragment flag.

---

### Reassembly in Detail

#### Hole-list algorithm

The classic method (RFC 815) maintains a list of missing byte ranges ("holes") per datagram. Each arriving fragment with data range $[a, b)$ removes the overlap from holes, possibly splitting one hole into two. The last fragment (MF = 0) fixes the total length. When the hole list is empty, the datagram is complete. This handles out-of-order arrival, duplicates and varying fragment boundaries (which occur after refragmentation).

#### Resource management

- Limit **concurrent contexts** and **total reassembly memory**. A flood of first fragments otherwise exhausts buffers.
- Use a **timer** per context (tens of seconds for IP, shorter for industrial protocols where stale data is useless).
- On timeout for IPv4, a receiver that has seen the first fragment may send an ICMP Time Exceeded message (reassembly time exceeded).
- Reassembly buffer memory scales as $M \approx N_{\text{ctx}} \times L_{\max}$. Small devices often support very few simultaneous reassemblies, or none, and must not be sent fragmented traffic.

#### Security

| Attack or issue | Mechanism |
| --- | --- |
| Oversize reassembly ("Ping of Death") | Fragments whose final offset plus length exceeds 65535, overflowing a buffer in vulnerable stacks |
| Overlapping fragments (Teardrop) | Fragments with inconsistent overlap trigger a crash or let an attacker alter what a filter saw |
| Tiny fragments | Splitting a TCP header across fragments to evade packet filters (RFC 1858 mitigations) |
| Fragment flooding | Exhausting reassembly memory with incomplete datagrams |
| Evasion of intrusion detection | Different reassembly policies in the monitor and the target host |

Defenses include rejecting overlapping fragments, enforcing a minimum first-fragment size, rate limiting, normalizing traffic at a firewall (reassemble and re-fragment), and blocking fragments entirely where not required. Industrial gateways should do this for fragmented traffic entering control networks. Details depend on the device and firmware.

#### Integrity after reassembly

Individual pieces may be checked by a link-layer FCS or CRC, but only an end-to-end check over the reassembled message detects mis-assembly, such as mixed fragments from ID reuse. UDP and TCP checksums, application CRCs, and safety-layer CRCs serve this purpose. For safety-related communication, the safety layer applies its own integrity and sequence checks to the delivered message and does not rely on the transport to reassemble correctly.

---

### Implementation Example

The Python program below models IPv4-style fragmentation, refragmentation and reassembly with a hole report, followed by TCP-style segmentation. It is an educational model, not a stack implementation, and it assumes pieces tile the payload without overlapping.

**Example**

```python
"""Educational model of fragmentation, refragmentation and reassembly."""
from dataclasses import dataclass

IP_HDR = 20


@dataclass(frozen=True)
class Fragment:
    ident: int
    offset8: int          # fragment offset in 8-byte units
    mf: bool              # More Fragments flag
    data: bytes

    @property
    def total_len(self) -> int:
        return IP_HDR + len(self.data)


def fragment(ident: int, payload: bytes, mtu: int) -> list[Fragment]:
    max_data = (mtu - IP_HDR) // 8 * 8          # multiple of 8 bytes
    if max_data <= 0:
        raise ValueError("MTU too small")
    out, pos = [], 0
    while pos < len(payload):
        chunk = payload[pos:pos + max_data]
        last = pos + len(chunk) >= len(payload)
        out.append(Fragment(ident, pos // 8, not last, chunk))
        pos += len(chunk)
    return out


def refragment(frag: Fragment, mtu: int) -> list[Fragment]:
    """A router splits an existing fragment; offsets stay relative to the original."""
    max_data = (mtu - IP_HDR) // 8 * 8
    out, pos = [], 0
    while pos < len(frag.data):
        chunk = frag.data[pos:pos + max_data]
        last = pos + len(chunk) >= len(frag.data)
        out.append(Fragment(frag.ident, frag.offset8 + pos // 8,
                            frag.mf or not last, chunk))
        pos += len(chunk)
    return out


class Reassembler:
    def __init__(self) -> None:
        self.parts: dict[int, bytes] = {}   # start byte -> data
        self.total = None                   # known once the MF=0 fragment arrives

    def add(self, f: Fragment):
        start = f.offset8 * 8
        self.parts[start] = f.data          # duplicates simply overwrite
        if not f.mf:
            self.total = start + len(f.data)
        return self._try_complete()

    def _try_complete(self):
        if self.total is None:
            return None
        pos, out = 0, bytearray()
        while pos < self.total:
            data = self.parts.get(pos)
            if data is None:
                return None                 # hole at this position
            out += data
            pos += len(data)
        return bytes(out) if pos == self.total else None

    def holes(self):
        gaps, pos = [], 0
        for start in sorted(self.parts):
            if start > pos:
                gaps.append((pos, start))
            pos = max(pos, start + len(self.parts[start]))
        if self.total is not None and pos < self.total:
            gaps.append((pos, self.total))
        return gaps


def segment_stream(data: bytes, mss: int, isn: int = 1000):
    """TCP-style: cut a byte stream into segments identified by sequence number."""
    return [(isn + i, data[i:i + mss]) for i in range(0, len(data), mss)]


# ---- IP-style fragmentation ----------------------------------------------
payload = bytes(i % 251 for i in range(3980))
frags = fragment(ident=0x1A2B, payload=payload, mtu=1500)
print("Fragmentation at MTU 1500:")
for f in frags:
    print(f"  offset={f.offset8:4d} (byte {f.offset8 * 8:5d})  MF={int(f.mf)}  total_len={f.total_len}")

sub = refragment(frags[0], mtu=600)
print("Refragmentation of the first fragment at MTU 600:")
for f in sub:
    print(f"  offset={f.offset8:4d}  MF={int(f.mf)}  data={len(f.data)}")

# ---- Reassembly with fully reversed arrival order -------------------------
arrived = sub + frags[1:]
r = Reassembler()
result = None
print("Receiver, reversed arrival order:")
for f in reversed(arrived):
    result = r.add(f)
    status = "complete" if result is not None else f"holes={r.holes()}"
    print(f"  arrive offset={f.offset8:4d} MF={int(f.mf)} -> {status}")
print("Payload intact:", result == payload)

# ---- Loss of one fragment --------------------------------------------------
r2 = Reassembler()
for f in frags:
    if f.offset8 == 185:
        continue                            # fragment lost in the network
    r2.add(f)
print("One fragment lost -> holes:", r2.holes(),
      "-> datagram discarded after reassembly timeout")

# ---- TCP-style segmentation -------------------------------------------------
stream = b"x" * 4000
segs = segment_stream(stream, mss=1460)
print("TCP segments (seq, length):", [(seq, len(d)) for seq, d in segs])
rebuilt = b"".join(d for _, d in sorted(reversed(segs)))
print("Stream rebuilt from out-of-order segments:", rebuilt == stream)
```

**Output**

```text
Fragmentation at MTU 1500:
  offset=   0 (byte     0)  MF=1  total_len=1500
  offset= 185 (byte  1480)  MF=1  total_len=1500
  offset= 370 (byte  2960)  MF=0  total_len=1040
Refragmentation of the first fragment at MTU 600:
  offset=   0  MF=1  data=576
  offset=  72  MF=1  data=576
  offset= 144  MF=1  data=328
Receiver, reversed arrival order:
  arrive offset= 370 MF=0 -> holes=[(0, 2960)]
  arrive offset= 185 MF=1 -> holes=[(0, 1480)]
  arrive offset= 144 MF=1 -> holes=[(0, 1152)]
  arrive offset=  72 MF=1 -> holes=[(0, 576)]
  arrive offset=   0 MF=1 -> complete
Payload intact: True
One fragment lost -> holes: [(1480, 2960)] -> datagram discarded after reassembly timeout
TCP segments (seq, length): [(1000, 1460), (2460, 1460), (3920, 1080)]
Stream rebuilt from out-of-order segments: True
```

**Key Points (code)**

- Refragmented pieces keep MF = 1 because they are not the end of the original datagram, and their offsets remain relative to the original payload.
- The receiver can only tell that the datagram is complete after the MF = 0 fragment arrives and every byte range is filled.
- The lost-fragment case leaves a hole that never closes, so only a timer can free the buffer.
- Real stacks use hole lists (not a start-keyed dictionary) so that differing fragment boundaries and overlaps are handled correctly.

---

### Design Guidelines

1. **Keep messages within one frame where determinism matters.** Cyclic real-time data (PROFINET RT, EtherCAT process data, GOOSE) should fit in a single frame, because splitting adds latency and a larger loss probability.
2. **Size datagrams from the path MTU, not from convenience.** For UDP over Ethernet, keep payloads below $1500 - 20 - 8 = 1472$ bytes (IPv4) so that no fragmentation is needed. Allow for VLAN tags and tunnels (such as VPN overhead) that reduce the usable MTU.
3. **Prefer transport-level segmentation (TCP) or application-level splitting over IP fragmentation** for bulk transfers such as firmware, recipes and logs.
4. **Treat split transfers as non-atomic.** Multi-request Modbus reads can mix values from different instants. Use a snapshot mechanism or a version counter in the application if consistency matters.
5. **Account for latency.** A stop-and-wait scheme (CANopen SDO) takes about $2(n+1)$ frame times for $n$ segments, plus processing delays. Block or flow-controlled schemes (SDO block transfer, ISO-TP) reduce the acknowledgment overhead.
6. **Configure MTU consistently** across switches, routers, VLAN trunks and end devices. Verify that ICMP "Fragmentation Needed" and "Packet Too Big" messages are not blocked.
7. **Set reassembly limits and timeouts** appropriate to the application. For cyclic data, a stale message is worthless, so a short timeout is better than a long one.
8. **Test with maximum-size messages** and with induced loss. Many field problems appear only when a large parameter set or firmware image exceeds a size boundary.

Behavior details such as default timeouts, buffer counts, maximum transfer sizes and error responses differ between vendors and standard editions, so verify them in the device documentation and the applicable standard.

---

### Common Pitfalls

- **Assuming TCP preserves message boundaries.** It does not, so the application must add framing.
- **Computing fragment size without the multiple-of-8 rule.** A 1480-byte data size works for MTU 1500, but for MTU 1000 the correct value is 976, not 980.
- **Blocking ICMP.** Firewall rules that drop ICMP Fragmentation Needed or Packet Too Big messages create PMTU black holes in which small packets work and large ones hang.
- **Mismatched MTU inside a Layer 2 domain.** Switches drop oversized frames silently and send no ICMP.
- **Relying on IP fragmentation for UDP-based real-time traffic.** Loss amplification and port-filtering problems make it fragile.
- **Forgetting the toggle bit or sequence-number wraparound.** CANopen SDO segments alternate a toggle bit, ISO-TP sequence numbers wrap at 15 to 0, and DNP3 transport sequence numbers wrap modulo 64. A missed wrap is a common stack bug.
- **Ignoring the last-segment padding.** Unused bytes in the last CAN frame must be handled (the SDO `n` field, the ISO-TP length field), or garbage is appended to the data.
- **Letting incomplete contexts accumulate.** A missing timer or limit leads to memory exhaustion in long-running field devices.

---

### Practice Problems

1. **IPv4 fragmentation.** A datagram with 2000 bytes of payload and a 20-byte header crosses a link with MTU 1000. Give the number of fragments, their data sizes, offsets and MF flags.

   *Answer:* $D_{\max} = 8\lfloor 980/8 \rfloor = 976$. Fragments: 976, 976 and 48 bytes. Offsets $0$, $122$, $244$ (since $976/8 = 122$). MF = 1, 1, 0. Total lengths 996, 996, 68. Total IP-layer bytes: $2000 + 3 \times 20 = 2060$.
2. **MSS.** Compute the TCP MSS for IPv6 over Ethernet, and the usable payload for IPv4 when the 12-byte timestamp option is used.

   *Answer:* IPv6: $1500 - 40 - 20 = 1440$ bytes. IPv4 with timestamps: $1500 - 20 - 20 - 12 = 1448$ bytes.
3. **Modbus.** How many requests are needed to read 400 holding registers, and what is the size of a full response ADU over Modbus TCP?

   *Answer:* $\lceil 400/125 \rceil = 4$ requests (125, 125, 125, 25). A full response ADU is $7 + 1 + 1 + 250 = 259$ bytes, within the 260-byte limit.
4. **ISO-TP.** How many frames does a 100-byte message need over classical CAN, and roughly how long does it take at 500 kbit/s (about 111 bits per 8-byte frame, no stuffing)?

   *Answer:* FF carries 6 bytes, leaving 94 bytes, so $\lceil 94/7 \rceil = 14$ CFs. That is 15 data frames plus at least one FC frame, or 16 frames of about 111 bits each. $16 \times 111 / 500\,000 \approx 3.6$ ms.
5. **Loss amplification.** Each fragment is lost with probability 0.002 and a datagram has 8 fragments. What is the datagram loss probability compared with an unfragmented datagram?

   *Answer:* $1 - 0.998^{8} \approx 0.0159$ (about 1.6%), compared with 0.2% for a single frame, roughly eight times higher.
6. **DNP3.** How many transport segments does a 1000-byte application fragment need, and how are the FIR and FIN bits set?

   *Answer:* $\lceil 1000/249 \rceil = 5$ segments (four of 249 bytes and one of 4 bytes). The first has FIR = 1, the last has FIN = 1, and all use consecutive sequence numbers modulo 64.
7. **CANopen SDO.** How many CAN frames are needed to download a 30-byte object with segmented SDO transfer?

   *Answer:* Initiate request and response = 2 frames. $\lceil 30/7 \rceil = 5$ segments, each with an acknowledgment = 10 frames. Total 12 frames. Toggle bits go 0, 1, 0, 1, 0, and the last segment carries 2 bytes with the *last* flag set.

---

**Conclusion**

Segmentation, fragmentation and reassembly bridge the gap between application message sizes and the small, fixed limits of industrial media and protocols. Segmentation is an end-to-end function (TCP, CANopen SDO, ISO-TP, DNP3, OPC UA chunks), fragmentation adapts an existing PDU to a smaller MTU on the path (IP, 6LoWPAN, IEEE 802.11, IEEE 802.3br), and reassembly rebuilds the original SDU using identifiers, offsets or counters, completion indicators and timers. Splitting costs extra headers, extra latency and a higher probability of losing the whole message, so robust industrial designs size messages to fit a single frame for real-time data, use transport-level segmentation or application-level splitting for bulk data, and configure MTU, ICMP and reassembly resources deliberately.

**Related Topics**

- MTU, MSS and Path MTU Discovery (including PLPMTUD and DPLPMTUD)
- TCP flow control, windowing, congestion control and retransmission
- Segmentation and large-receive offload in network interfaces
- ISO-TP, SAE J1939 transport protocol and CANopen SDO block transfer
- 6LoWPAN, IEEE 802.15.4 and industrial wireless stacks
- Time-Sensitive Networking: frame preemption (IEEE 802.1Qbu, 802.3br) and traffic shaping
- Application-layer framing and length-prefixed message formats
- Blocking, concatenation and multiplexing of PDUs (including EtherCAT datagram concatenation)
- Fragmentation-related attacks, firewall normalization and intrusion detection
- Real-time determinism, latency budgets and jitter in cyclic communication
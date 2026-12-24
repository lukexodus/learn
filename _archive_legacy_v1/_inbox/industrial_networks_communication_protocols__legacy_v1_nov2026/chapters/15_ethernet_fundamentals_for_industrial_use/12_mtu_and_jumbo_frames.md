## MTU and Jumbo Frames

### Overview

The Maximum Transmission Unit (MTU) is the largest packet a link can carry in a single frame without fragmentation. For standard Ethernet it is 1500 bytes of payload. Jumbo frames are Ethernet frames whose payload exceeds 1500 bytes, typically up to about 9000 bytes. They are not part of the IEEE 802.3 standard, so every vendor and device decides independently whether and how to support them.

Industrial networks mostly carry small, cyclic frames: I/O data, safety telegrams, time-sync messages, and short SCADA polls. For these, jumbo frames bring no benefit and can hurt determinism. They are relevant on the supporting side of the plant: machine-vision streaming, historian replication, backups, virtualization and storage networks, and large file transfers. Correct MTU handling is also essential wherever tags, tunnels, or redundancy trailers enlarge frames beyond their nominal size.

**Key Points**

- MTU is a Layer 3 concept: it counts the IP packet and excludes the Ethernet header, VLAN tag, and FCS. The maximum frame size is a Layer 2 concept: it counts the destination MAC through the FCS.
- Switches and bridges never fragment. A frame larger than a port's maximum frame size is dropped as oversize.
- Routers fragment IPv4 packets only when the Don't Fragment (DF) bit is clear. IPv6 routers never fragment.
- Jumbo frames raise bulk-transfer efficiency only modestly (about 94.9% to 99.1% on TCP at 1 Gb/s) but reduce packets per second and per-packet CPU work.
- A large frame in an egress queue blocks a real-time frame for its full serialization time unless frame preemption is used. A 9000-byte frame occupies about 72 µs at 1 Gb/s versus about 12 µs for a 1500-byte frame.
- Every device in the Layer 2 domain must agree on the maximum frame size. A single device that silently drops oversize frames produces failures that look like random application hangs.

### Terminology

| Term | Definition |
| --- | --- |
| MTU (Maximum Transmission Unit) | Largest Layer 3 packet an interface sends without fragmentation. Standard Ethernet: 1500 bytes |
| MRU (Maximum Receive Unit) | Largest unit an interface accepts. Normally equal to the MTU, but some drivers and hardware differ |
| Maximum frame size | Largest MAC frame from destination address through FCS. 1518 bytes untagged, 1522 bytes with an 802.1Q tag |
| MSS (Maximum Segment Size) | Largest TCP payload per segment, announced in the SYN. $MSS = MTU - H_{IP} - H_{TCP}$ |
| Path MTU (PMTU) | The smallest MTU along the route between two hosts |
| Jumbo frame | A frame with payload above 1500 bytes. Common sizes: MTU 9000 (frame about 9018 bytes) |
| Baby giant | A slightly oversize frame (roughly 1519 to 1600 bytes) caused by tags, trailers, or encapsulation |
| Giant / oversize | A frame larger than the receiving port's configured maximum. Counted as an error and dropped |
| Runt | A frame shorter than the 64-byte minimum |

### Ethernet Frame Layout and Where MTU Fits

The MAC frame consists of a destination address (6 bytes), source address (6 bytes), an optional 802.1Q VLAN tag (4 bytes), an EtherType or Length field (2 bytes), the payload (46 to 1500 bytes, padded if shorter), and a 4-byte Frame Check Sequence (FCS). On the wire, each frame is also preceded by an 8-byte preamble and start-of-frame delimiter and followed by a 12-byte inter-frame gap (IFG).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 270" width="780" height="270" role="img" aria-labelledby="mtu_t mtu_d">
<title id="mtu_t">Ethernet Frame and MTU (svg_diagram)</title>
<desc id="mtu_d">Fields of an Ethernet frame on the wire with brackets showing the MTU (payload), the MAC frame size, and the total wire occupancy including preamble and inter-frame gap.</desc>
<rect x="0" y="0" width="780" height="270" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ethernet Frame and MTU (svg_diagram)</text>
<rect x="20" y="50" width="80" height="44" fill="#eeeeee" stroke="#555555" />
<text x="60" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Preamble+SFD</text>
<text x="60" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">8 B</text>
<rect x="100" y="50" width="66" height="44" fill="#cfe8cf" stroke="#555555" />
<text x="133" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dest MAC</text>
<text x="133" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">6 B</text>
<rect x="166" y="50" width="66" height="44" fill="#cfe8cf" stroke="#555555" />
<text x="199" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Src MAC</text>
<text x="199" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">6 B</text>
<rect x="232" y="50" width="50" height="44" fill="#f6d7a7" stroke="#555555" stroke-dasharray="4 3" />
<text x="257" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">VLAN</text>
<text x="257" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">4 B opt.</text>
<rect x="282" y="50" width="40" height="44" fill="#cfe8cf" stroke="#555555" />
<text x="302" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Type</text>
<text x="302" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">2 B</text>
<rect x="322" y="50" width="300" height="44" fill="#bcd4f6" stroke="#555555" />
<text x="472" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Payload (IP packet, L3 PDU)</text>
<text x="472" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">46 to 1500 B (standard)</text>
<rect x="622" y="50" width="50" height="44" fill="#cfe8cf" stroke="#555555" />
<text x="647" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">FCS</text>
<text x="647" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">4 B</text>
<rect x="672" y="50" width="88" height="44" fill="#eeeeee" stroke="#555555" />
<text x="716" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IFG</text>
<text x="716" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">12 B</text>
<polyline points="322,104 322,114 622,114 622,104" fill="none" stroke="#1f5fbf" stroke-width="1.5" />
<text x="472" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f5fbf">MTU = maximum payload: 1500 B standard, about 9000 B jumbo</text>
<polyline points="100,148 100,158 672,158 672,148" fill="none" stroke="#2e8b57" stroke-width="1.5" />
<text x="386" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2e8b57">MAC frame size (Dest MAC to FCS): 64 to 1518 B untagged, 1522 B tagged</text>
<polyline points="20,192 20,202 760,202 760,192" fill="none" stroke="#b22222" stroke-width="1.5" />
<text x="390" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b22222">Wire occupancy per frame = MAC frame + 20 B (preamble/SFD + IFG)</text>
<text x="390" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Overhead outside the MTU: 14 B header + 4 B FCS (+ 4 B per VLAN tag) + 20 B on-wire framing</text>
</svg>

#### Why the Standard Maximum Is 1500

- The Type/Length field is interpreted as a length when its value is 1500 (0x05DC) or less, and as an EtherType when it is 1536 (0x0600) or more. Values from 1501 to 1535 are undefined. This keeps the classic payload limit at 1500 for frames using a length field.
- [Inference] The limit originated from 10 Mb/s shared-medium design trade-offs such as buffer memory cost and access fairness, and it was retained at every higher speed so that bridges can connect segments of different speeds without fragmenting.
- Because Layer 2 devices cannot fragment, the whole bridged domain must support the largest frame any member sends.

#### Frame Size Classes

| Class | Payload | MAC Frame Size | Defined By |
| --- | --- | --- | --- |
| Basic frame | 46 to 1500 B | 64 to 1518 B | IEEE 802.3 |
| VLAN-tagged frame | 42 to 1500 B | 64 to 1522 B | IEEE 802.3ac and 802.1Q |
| Envelope frame | Larger payload (the standard allows up to 2000 B of total frame size) | Up to 2000 B | IEEE 802.3as. Meant for protocol encapsulation (tags, security headers), not for general jumbo traffic |
| Baby giant | About 1500 plus encapsulation | About 1519 to 1600 B | Vendor term for frames enlarged by tags, trailers, or tunnels |
| Jumbo frame | Over 1500 B, typically up to 9000 B | About 9018 B, vendors support up to 9216 B or more | Not standardized. De facto practice |

### Jumbo Frames in Detail

#### Why 9000 Became the De Facto Size

- A 9000-byte MTU fits an 8 KB application block (such as NFS or database pages) plus headers in one frame.
- [Inference] The sizes are also kept well below roughly 11 to 12 KB because published analyses of the Ethernet CRC-32 report that its guaranteed error-detection strength (Hamming distance 4) holds up to about 91,607 bits (about 11,450 bytes) and degrades beyond that.
- Vendors usually support maximum frame sizes of 9216 bytes or more on switches, so that 9000-byte MTU frames plus headers, VLAN tags, and encapsulations still fit.

#### Benefits and Costs

| Aspect | Effect of Jumbo Frames |
| --- | --- |
| Header overhead | Lower. Fewer headers per byte of data |
| Packet rate | Much lower. About 6 times fewer frames per second for the same throughput |
| CPU and interrupts | Fewer interrupts and per-packet operations. [Inference] The gain is smaller on modern NICs with TCP segmentation offload (TSO), generic receive offload (GRO), and interrupt moderation |
| Serialization time | Longer per frame, so higher per-hop blocking for other traffic |
| Latency and jitter | Worse for time-critical traffic sharing the same egress queue |
| Error cost | A single bit error discards a larger frame, and a retransmission resends more data |
| Switch buffering | Each frame uses more buffer memory, so shallow-buffer switches absorb fewer frames during bursts. [Inference] Exact behavior depends on the buffer architecture |
| Compatibility | Requires uniform configuration end to end. Mixed MTUs cause drops or fragmentation |

#### Efficiency Model

Let $M$ be the MTU in bytes, $H_{IP}$ and $H_{TCP}$ the network- and transport-layer header sizes, and $O$ the per-frame overhead outside the MTU (14 header + 4 FCS + 20 preamble/SFD/IFG = 38 bytes untagged, 42 tagged). TCP goodput efficiency is:

$$\eta = \frac{M - H_{IP} - H_{TCP}}{M + O}$$

The maximum frame rate on a link of rate $R$ bits/s is:

$$PPS = \frac{R}{8\,(M + O)}$$

The serialization time of one frame (including preamble and IFG) is:

$$t_{ser} = \frac{8\,(M + O)}{R}$$

**Example**

Comparison for TCP over IPv4 (20-byte IP header, 20-byte TCP header, no options), untagged frames, at 1 Gb/s.

| MTU | TCP Payload (MSS) | Wire Bytes per Frame | Efficiency | Frames per Second at 1 Gb/s | Serialization at 100 Mb/s |
| --- | --- | --- | --- | --- | --- |
| 576 | 536 | 614 | 87.30% | 203,583 | 49.12 µs |
| 1280 | 1240 | 1318 | 94.08% | 94,841 | 105.44 µs |
| 1500 | 1460 | 1538 | 94.93% | 81,274 | 123.04 µs |
| 4000 | 3960 | 4038 | 98.07% | 30,956 | 323.04 µs |
| 9000 | 8960 | 9038 | 99.14% | 13,830 | 723.04 µs |

Moving a 10 GB file over a 1 Gb/s link:

- At MTU 1500: goodput is about $0.9493 \times 125\ \text{MB/s} \approx 118.7$ MB/s, so the transfer takes about 84.3 s.
- At MTU 9000: goodput is about $0.9914 \times 125\ \text{MB/s} \approx 123.9$ MB/s, so it takes about 80.7 s.

The throughput gain is about 4%. The larger benefit is the roughly 6-fold reduction in frames per second, which matters for CPU-limited hosts and for 10 Gb/s and faster links. TCP options such as timestamps (12 bytes per segment) reduce the payload slightly in both cases.

**Python verification**

```python
OVERHEAD_L1 = 20   # preamble + SFD (8) + inter-frame gap (12)
OVERHEAD_L2 = 18   # Ethernet header (14) + FCS (4)

def efficiency(mtu, vlan=False, l3=20, l4=20):
    overhead = OVERHEAD_L1 + OVERHEAD_L2 + (4 if vlan else 0)
    payload = mtu - l3 - l4
    wire = mtu + overhead
    return payload, wire, payload / wire

def pps(rate_bps, wire_bytes):
    return rate_bps / (8 * wire_bytes)

def ser_us(rate_bps, wire_bytes):
    return 8 * wire_bytes / rate_bps * 1e6

for mtu in (576, 1280, 1500, 4000, 9000):
    payload, wire, eff = efficiency(mtu)
    print(f"MTU {mtu:>5}  payload {payload:>5}  wire {wire:>5}  "
          f"eff {eff*100:6.2f}%  pps@1G {pps(1e9, wire):>9,.0f}  "
          f"t@100M {ser_us(100e6, wire):7.2f} us")
```

**Output**

```text
MTU   576  payload   536  wire   614  eff  87.30%  pps@1G   203,583  t@100M   49.12 us
MTU  1280  payload  1240  wire  1318  eff  94.08%  pps@1G    94,841  t@100M  105.44 us
MTU  1500  payload  1460  wire  1538  eff  94.93%  pps@1G    81,274  t@100M  123.04 us
MTU  4000  payload  3960  wire  4038  eff  98.07%  pps@1G    30,956  t@100M  323.04 us
MTU  9000  payload  8960  wire  9038  eff  99.14%  pps@1G    13,830  t@100M  723.04 us
```

#### Error Cost

For a bit error probability $p_b$ and a frame of $L$ bytes, the frame error probability is:

$$P_f = 1 - (1 - p_b)^{8L} \approx 8\,L\,p_b \quad (\text{for small } 8Lp_b)$$

**Example**

On a degraded link with $p_b = 10^{-7}$ (for example, from EMC interference or a damaged cable), $P_f \approx 1.2 \times 10^{-3}$ for a 1518-byte frame and $P_f \approx 7.2 \times 10^{-3}$ for a 9018-byte frame. Each loss also triggers a retransmission of a larger segment. Jumbo frames therefore amplify the penalty of poor cabling, and a clean physical layer is a prerequisite.

### Industrial Impact: Latency, Blocking, and Determinism

#### Head-of-Line Blocking

A switch egress port transmits one frame at a time. Standard Ethernet transmission is non-preemptive, so a real-time frame that arrives just after a large frame started must wait for it to finish. The worst-case wait per hop is the serialization time of the largest frame that can be in the queue ahead of it:

$$t_{block} = \frac{8\,(L_{max} + 20)}{R}$$

where $L_{max}$ is the largest MAC frame (in bytes, destination MAC through FCS) allowed on the port. Over $N$ hops with strict-priority queuing and no preemption, an upper bound is $N \cdot t_{block}$.

| Largest Frame on Egress | Wire Bytes | 100 Mb/s | 1 Gb/s | 10 Gb/s |
| --- | --- | --- | --- | --- |
| Minimum (64 B) | 84 | 6.72 µs | 0.672 µs | 0.067 µs |
| Standard maximum (1518 B) | 1538 | 123.04 µs | 12.30 µs | 1.23 µs |
| Tagged maximum (1522 B) | 1542 | 123.36 µs | 12.34 µs | 1.23 µs |
| Jumbo (9018 B) | 9038 | 723.04 µs | 72.30 µs | 7.23 µs |

**Example**

A cyclic real-time frame crosses six 1 Gb/s switches in a line.

- With bulk traffic at standard frame size, worst-case blocking is up to $6 \times 12.30 = 73.8$ µs.
- If the same queue also carries jumbo frames, worst-case blocking is up to $6 \times 72.30 = 433.8$ µs, which already exceeds a 250 µs cycle.

These are upper bounds. In practice, all hops are rarely blocked at the same time, but the jitter they permit is what matters for a worst-case design. Many industrial real-time protocols assume bounded latency with only standard-size frames in the network.

#### Time-Aware Scheduling (IEEE 802.1Qbv)

IEEE 802.1Qbv defines time-aware gates per traffic class. To keep a scheduled window clear, a gate for lower-priority traffic must close early enough that a frame already started finishes before the window opens. This lead time is called the guard band, and it must cover the largest frame the queue can send.

- Guard band at 1 Gb/s with a 1518-byte frame: about 12.3 µs, or about 4.9% of a 250 µs cycle.
- Guard band with a 9018-byte frame: about 72.3 µs, or about 28.9% of the cycle.

This reduces the usable bandwidth for the scheduled and best-effort classes. IEEE 802.1Q provides a per-traffic-class maximum SDU size so that bridges can limit frames in selected queues. Setting a small maximum on lower-priority queues also limits blocking, though it may drop larger frames. [Inference] Support and defaults are implementation-specific.

#### Frame Preemption (IEEE 802.1Qbu / 802.3br)

Frame preemption lets an express frame interrupt a preemptable frame mid-transmission. The interrupted frame is sent in fragments and reassembled at the next hop. This cuts blocking to the order of a small fragment (on the order of a microsecond at 1 Gb/s [Inference]) regardless of the size of the preemptable frame. It must be supported and enabled on both ends of each link. Where preemption is available on every hop, jumbo frames and real-time traffic can coexist better. Where it is not, they should be separated.

#### Practical Rules

1. Keep real-time, safety, motion, and time-sync traffic on VLANs and queues limited to standard-size frames.
2. Put jumbo traffic on separate VLANs, separate physical links, or separate dedicated NICs and ports (for example, camera NICs).
3. Do not share a 100 Mb/s uplink between jumbo bulk transfers and cyclic control traffic.
4. If jumbo and real-time traffic must share a link, use priority queuing with preemption or scheduling, and verify worst-case latency by measurement.

### Industrial Protocol Frame Sizes

| Protocol / Application | Typical Frame Characteristics | Jumbo Relevance |
| --- | --- | --- |
| PROFINET RT and IRT | Cyclic data of about 40 to 1440 bytes. Frames within standard Ethernet limits | None. Requires standard frames and bounded latency |
| EtherCAT | One standard Ethernet frame per cycle (EtherType 0x88A4), within 1518 bytes | None. Large frames would lengthen the cycle |
| EtherNet/IP (CIP) | Implicit I/O on UDP port 2222. The standard Forward Open connection size field is limited to 511 bytes. Large Forward Open allows bigger sizes [Unverified: device-dependent] | None for I/O. Keep datagrams below the MTU to avoid IP fragmentation |
| Modbus TCP | Application data unit of at most 260 bytes | None |
| OPC UA client/server | TCP with negotiated buffer sizes (minimum 8192 bytes). TCP segments to the MSS | Minor benefit for large browse or history transfers |
| OPC UA PubSub (UADP over UDP) | NetworkMessage size should fit in the path MTU to avoid fragmentation | None |
| IEC 61850 GOOSE and Sampled Values | Small frames. Sampled Values are typically on the order of 120 to 160 bytes [Unverified: depends on configuration] | None |
| IEEE 1588 / 802.1AS PTP | Small control frames, typically under 200 bytes | None. Large frames degrade timing accuracy |
| LLDP, DCP, MRP, LACP, STP | Small control frames | None |
| Machine vision (GigE Vision GVSP) | Streaming packet sizes commonly set to 8 to 9 KB when jumbo frames are available | Strong benefit. Use a dedicated NIC or VLAN |
| Historians, backups, VM migration, file transfer | Bulk TCP | Moderate benefit |
| iSCSI, NFS, SMB (plant storage) | Block or file transfers | Commonly deployed with jumbo frames |

### Per-Frame Overheads and Encapsulation

Anything added to a frame reduces the usable MTU or enlarges the MAC frame. Account for all of the following when selecting an MTU and a switch maximum frame size.

| Item | Added Bytes | Effect |
| --- | --- | --- |
| IEEE 802.1Q VLAN tag | 4 | MAC frame up to 1522 |
| IEEE 802.1ad (QinQ, two tags) | 8 | MAC frame up to 1526 |
| IEEE 802.1AE MACsec | About 24 to 32 (SecTAG 8 to 16 plus 16-byte ICV) | MAC frame grows by this amount |
| PRP Redundancy Control Trailer | 6 | Trailer appended to the frame. A maximum-size standard frame exceeds 1518 |
| HSR tag | 6 | Tag inserted into the frame. A maximum-size standard frame exceeds 1518 |
| IPv4 header | 20 (up to 60 with options) | Reduces MSS |
| IPv6 header | 40 | Reduces MSS |
| UDP header | 8 | Max UDP payload 1472 (IPv4) or 1452 (IPv6) at MTU 1500 |
| TCP header | 20 (up to 60 with options) | MSS 1460 (IPv4) or 1440 (IPv6) at MTU 1500 |
| GRE over IPv4 | 24 | Tunnel MTU about 1476 |
| VXLAN | 50 | Needs the underlay MTU at least 50 bytes larger |
| PPPoE | 8 | MTU 1492 |
| IPsec ESP (tunnel mode) | Roughly 50 to 73, depending on cipher and padding [Unverified] | Remote-access VPN MTUs are often set near 1400 |
| WireGuard | 60 (IPv4 outer) or 80 (IPv6 outer) | Default interface MTU 1420 |

For PRP and HSR (IEC 62439-3), bridges and nodes must tolerate frames slightly above 1518 bytes, or the application payload must be limited. [Inference] Verify the device datasheet and the standard for the maximum frame size handled in redundancy mode.

### IP Fragmentation and Path MTU Discovery

#### Fragmentation Rules

|  | IPv4 | IPv6 |
| --- | --- | --- |
| Who fragments | The sender or any router, if the DF bit is clear | Only the sender (Fragment extension header) |
| DF bit | Present in the header. Many hosts set it for TCP | Not applicable. Routers never fragment |
| Minimum link MTU | 68 bytes. Hosts must reassemble at least 576 bytes | 1280 bytes (RFC 8200) |
| Too-large packet signal | ICMP Type 3, Code 4 (Fragmentation Needed) with the next-hop MTU | ICMPv6 Type 2 (Packet Too Big) |

Fragment payload sizes are multiples of 8 bytes, except for the last fragment, because the IPv4 fragment offset field counts in 8-byte units. Only the first fragment contains the UDP or TCP header, so firewalls and access lists that match on ports can mishandle later fragments.

**Example**

A UDP datagram carrying 4000 bytes of application data is sent over a path with MTU 1500.

- IP payload = 4000 + 8 (UDP header) = 4008 bytes.
- Maximum payload per fragment = $\lfloor (1500 - 20)/8 \rfloor \times 8 = 1480$ bytes.
- Fragments: 1480 + 1480 + 1048 = 4008 bytes, so 3 packets.

If each frame is lost independently with probability $p$, the datagram is lost when any of its $k$ fragments is lost:

$$P_{datagram} = 1 - (1 - p)^{k}$$

With $p = 10^{-3}$ and $k = 3$, $P_{datagram} \approx 3.0 \times 10^{-3}$, about three times the loss rate of an unfragmented datagram. Fragmented datagrams also consume reassembly buffers until the reassembly timeout expires (Linux default `net.ipv4.ipfrag_time` is 30 s). For cyclic UDP I/O, any fragmentation is undesirable.

**Python verification**

```python
def fragments(udp_payload, mtu, ip_hdr=20):
    ip_payload = udp_payload + 8                 # add UDP header
    max_frag = (mtu - ip_hdr) // 8 * 8           # fragment data in 8-byte units
    sizes, remaining = [], ip_payload
    while remaining > 0:
        n = min(max_frag, remaining)
        sizes.append(n)
        remaining -= n
    return sizes

for mtu in (1500, 9000):
    f = fragments(4000, mtu)
    print(f"MTU {mtu}: fragment IP payload sizes {f} -> {len(f)} packet(s)")
```

**Output**

```text
MTU 1500: fragment IP payload sizes [1480, 1480, 1048] -> 3 packet(s)
MTU 9000: fragment IP payload sizes [4008] -> 1 packet(s)
```

#### Path MTU Discovery (PMTUD)

PMTUD (RFC 1191 for IPv4, RFC 8201 for IPv6) lets a sender learn the path MTU. It sends packets at its own interface MTU, marks IPv4 packets with DF, and reduces its packet size when a router returns an ICMP error containing the next-hop MTU.

```mermaid
flowchart TD
    A["Sender builds IP packet"] --> B{"Packet size greater than egress interface MTU?"}
    B -->|"No"| C["Send as one frame"]
    B -->|"Yes"| D{"IP version and DF bit"}
    D -->|"IPv4 with DF clear"| E["Sender or router fragments the packet"]
    D -->|"IPv4 with DF set"| F["Router drops packet and returns ICMP Fragmentation Needed with next-hop MTU"]
    D -->|"IPv6"| G["Router never fragments: drops packet and returns ICMPv6 Packet Too Big"]
    F --> H["Sender lowers path MTU estimate and resends smaller packets"]
    G --> H
    F -. "ICMP blocked by a firewall" .-> I["PMTUD black hole: large packets vanish silently"]
    G -. "ICMPv6 blocked by a firewall" .-> I
```

**PMTUD black holes.** Firewalls and OT security appliances that drop all ICMP also drop the Fragmentation Needed and Packet Too Big messages. The TCP handshake (small packets) succeeds, then bulk data stalls. Mitigations:

- Allow ICMP Type 3 Code 4 and ICMPv6 Type 2 through firewalls.
- Enable packetization-layer PMTUD (RFC 4821, and DPLPMTUD in RFC 8899), for example on Linux with `net.ipv4.tcp_mtu_probing=1`.
- Clamp the TCP MSS on routers, firewalls, and VPN gateways.
- Set a conservative MTU on tunnel interfaces.

**MSS clamping** (Linux router or firewall example):

```bash
sudo iptables -t mangle -A FORWARD -p tcp --tcp-flags SYN,RST SYN -j TCPMSS --clamp-mss-to-pmtu
```

Layer 2 devices cannot send ICMP errors, so an MTU mismatch inside a bridged domain is silent. Frames larger than a port's maximum are simply discarded, and the sender never learns why.

### Mixed-MTU Failure Modes

| Scenario | What Happens |
| --- | --- |
| Host set to MTU 9000, switch port maximum frame 1518 or 1522 | Large frames are dropped as giants. Small packets (ARP, ping, TCP handshake) work, then bulk transfers hang or stall |
| One host with MTU 9000, peer with MTU 1500 on the same L2 segment | TCP is saved by MSS negotiation. UDP or ICMP datagrams larger than the smaller MTU are dropped silently |
| Jumbo network, routed to a standard-MTU network | Relies on PMTUD or fragmentation at the router. Fails if ICMP is blocked or DF is set without PMTUD support |
| VLAN tag added by a switch to a maximum-size frame | The frame becomes 1522 bytes. Switches or NICs limited to 1518 drop it |
| PRP, HSR, or MACsec on a full-size frame | The frame exceeds 1518 bytes. Receivers that do not tolerate baby giants drop it |
| VPN tunnel with default MTU 1500 | Encapsulated packets exceed the underlay MTU. Fragmentation or black-hole failures on large transfers |
| Jumbo configured on only some switches in a path | Intermittent failures that depend on the route taken by each flow |
| MTU change applied on a switch port | [Unverified] Some platforms require a reload or interface reset. Behavior varies by vendor and model |

Vendor meaning of "MTU" differs. Some platforms count only the payload (for example, 9000), while others count the whole frame including header and FCS (for example, 9216 frames). Configure switch maximum frame sizes with headroom above host MTU plus all headers and encapsulations. A common practice is to set switches to their maximum supported frame size and hosts to the exact MTU.

### Deployment Decision Framework

```mermaid
flowchart TD
    A["Candidate segment for jumbo frames"] --> B{"Carries real-time cyclic, scheduled or time-sync traffic?"}
    B -->|"Yes"| X["Keep standard MTU 1500 on this VLAN and these queues"]
    B -->|"No"| C{"Bulk throughput workload such as vision streams, backup, storage or replication?"}
    C -->|"No"| X
    C -->|"Yes"| D{"Every NIC, switch, firewall and VPN endpoint in the path supports the target size?"}
    D -->|"No"| X
    D -->|"Yes"| E{"Isolated from real-time traffic by VLAN, separate links or frame preemption?"}
    E -->|"No"| F["Isolate first, or keep standard MTU"]
    E -->|"Yes"| G["Enable jumbo consistently, validate with DF pings and throughput tests, monitor counters"]
```

#### Recommended Policy by Zone

| Zone | Typical Traffic | MTU Policy |
| --- | --- | --- |
| Field and cell level | Cyclic I/O, drives, safety, motion | Standard 1500. Make sure switch limits tolerate tags and redundancy overhead |
| Time-synchronized or TSN segments | PTP, scheduled streams | Standard. Limit the maximum SDU of non-critical queues |
| Supervisory (SCADA, HMI) | Polling, alarms, OPC UA | Standard |
| Machine-vision VLAN or dedicated NIC | High-rate camera streams | Jumbo (for example 9000) with end-to-end validation |
| Server, virtualization, and storage VLANs | Backup, VM migration, iSCSI, NFS | Jumbo where all components support it |
| Historian replication and data center links | Bulk replication | Jumbo, or standard with TSO/GRO enabled, depending on testing |
| Remote access and VPN | Tunneled traffic | Reduced MTU (about 1400 or per tunnel overhead) with MSS clamping |
| IT/OT boundary | Firewalls and DMZ | Standard unless proven otherwise. Allow PMTUD ICMP |

### Configuration Examples

#### Linux: Set and Verify MTU

**Example**

```bash
# Show the current MTU
ip link show dev eth1

# Set MTU temporarily
sudo ip link set dev eth1 mtu 9000

# Show detailed error counters (second -s adds detail, including length errors)
ip -s -s link show dev eth1

# Check offload features that interact with MTU
ethtool -k eth1 | grep -E 'segmentation|receive-offload'

# Allow TCP to probe for a working MTU after a black hole is detected
sudo sysctl -w net.ipv4.tcp_mtu_probing=1
```

**Output**

Illustrative only; formats vary by iproute2 version and driver.

```text
3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 9000 qdisc mq state UP mode DEFAULT group default qlen 1000
```

#### Linux: Persistent MTU

```bash
# NetworkManager
sudo nmcli connection modify "Wired connection 2" 802-3-ethernet.mtu 9000
sudo nmcli connection up "Wired connection 2"
```

```yaml
# Netplan (/etc/netplan/60-vision.yaml)
network:
  version: 2
  ethernets:
    eth1:
      mtu: 9000
      addresses: [10.20.30.5/24]
```

A Linux bridge or VLAN interface takes its effective MTU from its member ports, so set the MTU on the physical NICs before the bridge or VLAN device.

#### Windows

The adapter driver setting is often a frame size (for example, 9014 includes the 14-byte Ethernet header), while `netsh` and `Get-NetIPInterface` show the IP MTU. Names and values depend on the driver.

```powershell
# Show the IP MTU per interface
Get-NetIPInterface -AddressFamily IPv4 | Select-Object InterfaceAlias, NlMtu

# Set the driver jumbo packet value (standard registry keyword, driver-dependent values)
Set-NetAdapterAdvancedProperty -Name "Ethernet 2" -RegistryKeyword "*JumboPacket" -RegistryValue 9014

# Alternatively, set the IP-layer MTU
netsh interface ipv4 set subinterface "Ethernet 2" mtu=9000 store=persistent
```

#### Managed Switch (IOS-XE-style)

Syntax, limits, and reload requirements are platform-specific. Consult the platform's configuration guide.

```text
system mtu 9198
!
interface GigabitEthernet1/0/10
 description Vision-camera-uplink
 switchport mode access
 switchport access vlan 130
!
show system mtu
```

Illustrative output:

```text
System MTU size is 9198 bytes
System Jumbo MTU size is 9198 bytes
```

#### Test Path MTU with DF Pings

An ICMP echo with a payload of $MTU - 28$ bytes (20-byte IP header plus 8-byte ICMP header) exactly fills one packet at the tested MTU.

```bash
# Linux: 1472 for MTU 1500, 8972 for MTU 9000
ping -M do -s 1472 -c 3 10.20.30.6
ping -M do -s 8972 -c 3 10.20.30.6

# Linux: discover the path MTU hop by hop
tracepath 10.20.30.6
```

```text
# Windows
ping -f -l 1472 10.20.30.6
ping -f -l 8972 10.20.30.6
```

Illustrative results:

```text
# Success
8980 bytes from 10.20.30.6: icmp_seq=1 ttl=64 time=0.412 ms

# Local MTU too small
ping: local error: message too long, mtu=1500

# A router reports a smaller MTU on the path
From 10.20.30.1 icmp_seq=1 Frag needed and DF set (mtu = 1400)

# A Layer 2 device or firewall silently drops the packet
3 packets transmitted, 0 received, 100% packet loss
```

Interpretation: an ICMP error message identifies the failing hop and its MTU. A silent timeout of large DF packets (while small ones succeed) points to a switch port limit or a firewall dropping the ICMP error.

#### Throughput Verification

```bash
# TCP test with an explicit MSS (8960 for MTU 9000 with IPv4)
iperf3 -c 10.20.30.6 -M 8960

# UDP test with payload sized to one jumbo frame (8972 = 9000 - 20 - 8)
iperf3 -c 10.20.30.6 -u -b 0 -l 8972
```

### Observation and Analysis

#### Wireshark Display Filters

```text
frame.len > 1518                              # frames above the standard size
ip.flags.mf == 1 || ip.frag_offset > 0        # IPv4 fragments
icmp.type == 3 && icmp.code == 4              # ICMP Fragmentation Needed
icmpv6.type == 2                              # ICMPv6 Packet Too Big
tcp.flags.syn == 1 && tcp.options.mss         # SYN packets announcing MSS
tcp.analysis.retransmission                   # retransmissions after drops
```

The capture host's NIC offloads can make captured frame lengths differ from the wire (for example, large coalesced receive segments). To verify what is actually on the wire, capture on a mirror port or a network TAP rather than on the endpoint.

#### Counters to Monitor

- Switch port counters for giants, oversize, jabber, and CRC errors. Names differ by vendor.
- Host counters: `rx_length_errors`, `rx_over_errors`, `rx_crc_errors`, and fragmentation statistics (`netstat -s` or `nstat` under IP "ReasmReqds", "ReasmFails", "FragFails").
- Ratio of retransmitted TCP segments to total segments. Large-transfer stalls correlate with MTU drops.

### Validation Procedure

1. **Inventory:** list the maximum frame size or MTU supported by every NIC, switch, router, firewall, VPN gateway, and virtual switch in the path.
2. **Set switches first,** with a maximum frame size higher than the planned host MTU plus tags and encapsulation, then set hosts.
3. **Path test:** run DF pings at $MTU - 28$ bytes between each host pair and in both directions. Repeat after any topology change or failover.
4. **Throughput test:** run TCP and UDP tests with iperf3 at several MTUs. Compare goodput, CPU usage, and retransmissions.
5. **Real-time impact test:** measure cycle jitter and latency of the cyclic traffic with and without bulk jumbo traffic on the same infrastructure. Test at maximum load.
6. **Failover test:** switch redundant paths (ring, PRP, HSR) and confirm that the MTU still holds on alternate paths and that trailers and tags fit.
7. **VPN and firewall test:** confirm that PMTUD works through the firewall or that MSS clamping is in place.
8. **Document** the MTU plan per VLAN and zone, include it in configuration baselines, and recheck after firmware or driver updates that may reset the MTU.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Ping works, large file transfers or HTTPS pages hang | MTU mismatch or PMTUD black hole | Test with DF pings, allow ICMP Type 3 Code 4 and ICMPv6 Type 2, clamp MSS |
| Giant or oversize counters increase on a switch port | A host sends frames above the port maximum (jumbo on host, standard on switch, or tags and trailers added) | Raise the switch frame size or lower the host MTU |
| Cyclic I/O jitter appears when a bulk transfer starts | Jumbo or large frames sharing the egress queue with real-time frames | Separate VLANs or queues, reduce the maximum frame size for the bulk class, or use preemption |
| Redundancy (PRP, HSR) or MACsec links drop full-size frames | Added bytes push frames beyond the port limit | Raise the switch maximum frame size, or limit payload |
| Intermittent failures that depend on which path or switch is used | Inconsistent MTU across switches | Audit every device in all possible paths, including backup paths |
| UDP-based application data is lost only above a certain size | Datagrams fragmented or dropped at an MTU boundary | Reduce application datagram size to fit the path MTU, or fix the MTU |
| VPN users can browse but cannot transfer large files | Tunnel overhead reduces the effective MTU | Lower the tunnel MTU (for example 1400) and clamp MSS |
| Camera streams show dropped or incomplete frames | NIC, driver, or switch does not support the configured packet size | Match the camera packet size to the smallest MTU in the path, and check the NIC receive buffers |
| MTU setting reverts after reboot or driver update | Setting was not persistent | Use persistent configuration (NetworkManager, Netplan, `store=persistent`, driver property) and audit after updates |
| Throughput does not improve after enabling jumbo frames | Bottleneck elsewhere (disk, CPU, TCP window, offloads already active) | Measure per-component limits, and consider reverting to standard MTU |

### Design Guidelines

1. Treat 1500 as the default everywhere. Enable jumbo frames only on isolated segments with a measured benefit.
2. Never mix jumbo bulk traffic and cyclic real-time traffic in the same egress queue without preemption or scheduling, and verify by measurement.
3. Set a single, documented MTU per VLAN, and make the whole Layer 2 domain consistent.
4. Configure switch maximum frame sizes with headroom for VLAN tags, QinQ, MACsec, PRP trailers, and HSR tags.
5. Select industrial switches and embedded devices after checking maximum supported frame size, because some embedded MACs and low-cost PHY/MAC combinations accept only 1518 or 1522 bytes. [Inference]
6. Allow PMTUD-related ICMP through every firewall and OT security gateway, and clamp MSS on tunnels.
7. Keep cyclic application datagrams below the path MTU so that fragmentation never occurs.
8. Reduce MTU on tunnels and VPN interfaces by the exact encapsulation overhead.
9. Use jumbo frames on vision, storage, and backup networks with dedicated NICs or VLANs, and monitor error counters.
10. Ensure a clean physical layer (cabling, shielding, grounding) before enabling jumbo frames, because larger frames amplify the cost of bit errors.
11. Include MTU in change management, acceptance tests, and firmware-upgrade checklists.
12. Verify behavior on the actual hardware. Frame-size limits, buffer behavior, and offload interactions vary by vendor, model, and firmware.

**Conclusion**

MTU defines the largest packet a link carries without fragmentation, while the switch maximum frame size must accommodate that packet plus Ethernet headers, VLAN tags, and any encapsulation. Jumbo frames raise bulk-transfer efficiency modestly and cut per-packet CPU load substantially, but they lengthen per-hop blocking by a factor of about six at 1 Gb/s, consume more buffer space, and magnify the cost of errors. In industrial networks, standard-size frames remain the right choice for real-time, safety, and time-synchronized traffic. Jumbo frames belong on isolated bulk-data segments such as machine vision, storage, and backup networks, with consistent end-to-end configuration, PMTUD-compatible firewalls, and DF-ping validation. Most MTU problems come from inconsistent configuration, hidden encapsulation overhead, or blocked ICMP, so a documented MTU plan and systematic verification are as important as the setting itself.

**Related Topics**

- IP fragmentation and reassembly behavior (IPv4 and IPv6)
- Path MTU Discovery, PLPMTUD, and DPLPMTUD (RFC 1191, RFC 8201, RFC 4821, RFC 8899)
- TCP MSS negotiation, segmentation offload (TSO, GSO, GRO), and interrupt moderation
- Time-Sensitive Networking: IEEE 802.1Qbv scheduling, 802.1Qbu/802.3br preemption, and per-queue maximum SDU
- Head-of-line blocking, queueing, and QoS (IEEE 802.1p, DSCP)
- PRP and HSR frame formats (IEC 62439-3) and MACsec (IEEE 802.1AE) overhead
- VPN and tunnel MTU design (IPsec, GRE, WireGuard, VXLAN)
- GigE Vision and machine-vision network design
- Storage and virtualization networking (iSCSI, NFS, VM migration) with jumbo frames
- Ethernet CRC-32 error detection and bit error rate in industrial environments
- Switch buffer architecture and congestion behavior
- Network baseline configuration and audit automation
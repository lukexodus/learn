## Encapsulation, Headers, and Protocol Data Units

### Overview and Purpose

Network communication is organized into layers. In the **OSI reference model** (ISO/IEC 7498-1) there are seven: Physical, Data Link, Network, Transport, Session, Presentation, and Application. The **TCP/IP model** groups them into four: Link, Internet, Transport, and Application. Each layer provides a service to the layer above and uses the service of the layer below. Peer layers on two systems cooperate through a protocol, which is a set of rules and message formats.

**Encapsulation** is the mechanism that makes this possible. As data moves down the stack on the sender, each layer wraps what it receives with its own control information, usually a **header** and sometimes a **trailer**. On the receiver, each layer removes (decapsulates) its own control information and delivers the remainder upward.

Understanding encapsulation is essential in industrial networks for several reasons:

- It explains **overhead**: why a 2-byte process value can occupy 90 bytes on an Ethernet wire.
- It explains **addressing and routability**: which header carries which address, and why protocols without an IP header cannot cross routers.
- It enables **protocol analysis**: reading a packet capture means walking the headers layer by layer.
- It underlies **segmentation, MTU, and fragmentation** behavior that affects latency and reliability.
- It determines what **firewalls and security tools** can inspect.

**Key Points**

- Encapsulation adds control information at each layer on transmission, and decapsulation removes it on reception.
- A header's job is to tell the peer layer how to handle the data (who it is for, what it contains, how long it is, whether it arrived intact).
- The structure and naming of the data unit changes at each layer: frame, packet, segment, datagram, message.

### Formal Terminology

The OSI model defines the following terms for layer N, and they are used throughout protocol standards.

| Term | Definition |
| --- | --- |
| **SDU** (Service Data Unit) | The data that layer N receives from layer N+1 and must deliver to the peer N+1 entity unchanged |
| **PCI** (Protocol Control Information) | The information layer N adds for its peer entity: a header, a trailer, or both |
| **PDU** (Protocol Data Unit) | The unit exchanged between peer layer-N entities, consisting of PCI plus user data |
| **ICI** (Interface Control Information) | Information passed between adjacent layers on the same system (such as the destination address and requested service). It is not transmitted |
| **IDU** (Interface Data Unit) | The unit crossing the interface between layers, consisting of ICI plus an SDU |
| **SAP** (Service Access Point) | The point where layer N+1 uses a layer-N service, such as a TCP or UDP port or an EtherType value |

When a layer does not segment or combine data, the relationship between consecutive layers is:

$$PDU_N = PCI_N + SDU_N$$



$$SDU_{N-1} = PDU_N$$

The second equation says that the PDU produced by layer N becomes the SDU handed to layer N−1, which then adds its own PCI. For a full stack:

$$L_{frame} = L_{data} + \sum_{N} L_{PCI,N}$$

where $L_{PCI,N}$ is the combined header and trailer length at layer N.

#### Naming Conventions

PDU names are conventions rather than strict rules, and some protocols use their own terms.

| Layer (TCP/IP) | Common PDU name | Notes |
| --- | --- | --- |
| Application | Message, data, APDU | Industrial standards often say *telegram*, *PDU*, or *ADU* |
| Transport | Segment (TCP), datagram (UDP) | A TCP byte stream is divided into segments |
| Internet | Packet (IP datagram) | Fragments are pieces of a packet |
| Link | Frame | Ethernet frames, CAN frames, serial frames |
| Physical | Bit or symbol | Signals on the medium |

**Terminology caution:** the Modbus specification uses *PDU* and *ADU* with its own meaning. The Modbus **PDU** is the protocol-independent part (function code plus data). The Modbus **ADU** (Application Data Unit) is the PDU plus the addressing and error-checking fields of a particular transport (the MBAP header for TCP, or the address and CRC for serial). This is similar in spirit to OSI PCI plus SDU but is not the same definition.

### The Encapsulation Process

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-label="Encapsulation of a Modbus TCP request (svg_diagram)">
<title>Encapsulation of a Modbus TCP request (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Encapsulation of a Modbus TCP Request (svg_diagram)</text>
<text x="85" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Layer</text>
<text x="390" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">PDU structure</text>
<text x="700" y="56" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">PDU name</text>
<text x="12" y="97" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">7 Application</text>
<rect x="360" y="70" width="200" height="44" rx="4" fill="#dbeafe" stroke="#334155" />
<text x="460" y="97" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Application data</text>
<text x="625" y="97" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Message / Data</text>
<text x="12" y="157" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">4 Transport</text>
<rect x="300" y="130" width="60" height="44" rx="4" fill="#dcfce7" stroke="#334155" />
<text x="330" y="157" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">TCP hdr</text>
<rect x="360" y="130" width="200" height="44" rx="4" fill="#dbeafe" stroke="#334155" />
<text x="460" y="157" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Application data</text>
<text x="625" y="157" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Segment</text>
<text x="12" y="217" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">3 Internet</text>
<rect x="240" y="190" width="60" height="44" rx="4" fill="#fef3c7" stroke="#334155" />
<text x="270" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">IP hdr</text>
<rect x="300" y="190" width="60" height="44" rx="4" fill="#dcfce7" stroke="#334155" />
<text x="330" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">TCP hdr</text>
<rect x="360" y="190" width="200" height="44" rx="4" fill="#dbeafe" stroke="#334155" />
<text x="460" y="217" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Application data</text>
<text x="625" y="217" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Packet</text>
<text x="12" y="277" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">2 Link</text>
<rect x="170" y="250" width="70" height="44" rx="4" fill="#fee2e2" stroke="#334155" />
<text x="205" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">Eth hdr</text>
<rect x="240" y="250" width="60" height="44" rx="4" fill="#fef3c7" stroke="#334155" />
<text x="270" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">IP hdr</text>
<rect x="300" y="250" width="60" height="44" rx="4" fill="#dcfce7" stroke="#334155" />
<text x="330" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">TCP hdr</text>
<rect x="360" y="250" width="200" height="44" rx="4" fill="#dbeafe" stroke="#334155" />
<text x="460" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Application data</text>
<rect x="560" y="250" width="50" height="44" rx="4" fill="#fee2e2" stroke="#334155" />
<text x="585" y="277" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#0f172a">FCS</text>
<text x="625" y="277" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Frame</text>
<text x="12" y="337" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">1 Physical</text>
<rect x="170" y="310" width="440" height="44" rx="4" fill="#f1f5f9" stroke="#334155" />
<text x="390" y="337" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Bit stream on the medium (preamble + frame, then interframe gap)</text>
<text x="625" y="337" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Bits</text>
<text x="390" y="388" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Each layer prepends a header to the PDU it receives as its SDU; Ethernet also appends a trailer (FCS)</text>
</svg>

```mermaid
flowchart TD
    subgraph TX["Sender: encapsulation"]
        A1["Application builds message"] --> A2["Transport adds TCP/UDP header"]
        A2 --> A3["Internet adds IP header"]
        A3 --> A4["Link adds Ethernet header and FCS trailer"]
        A4 --> A5["Physical transmits bits"]
    end
    A5 --> M(("Medium"))
    M --> B5
    subgraph RX["Receiver: decapsulation"]
        B5["Physical receives bits"] --> B4["Link checks FCS, removes Ethernet header"]
        B4 --> B3["Internet checks header checksum, removes IP header"]
        B3 --> B2["Transport checks checksum, removes TCP/UDP header"]
        B2 --> B1["Application receives message"]
    end
```

#### Transmission Steps

1. The application passes its data to the transport layer, together with the destination (IP address and port).
2. The transport layer adds its header (ports, sequence numbers or length, checksum) and may split the data into segments.
3. The Internet layer adds an IP header (source and destination IP address, protocol number, TTL, header checksum).
4. The Link layer determines the next-hop MAC address, adds the Ethernet header (MAC addresses, EtherType), and appends the FCS trailer.
5. The Physical layer transmits the frame, preceded by a preamble and followed by an interframe gap.

#### Reception Steps

1. The Physical layer recovers the bit stream and detects the frame boundaries.
2. The Link layer verifies the FCS, discards the frame if the check fails, checks the destination MAC address, and reads the EtherType to choose the next handler.
3. The Internet layer verifies the header checksum, checks the destination IP address, reassembles fragments if needed, and reads the Protocol field to choose the transport handler.
4. The Transport layer verifies its checksum and uses the destination port to select the application socket.
5. The application receives the original message.

**Key Points**

- Each layer reads only its own header. A switch examines Ethernet fields, a router examines IP fields, and an end device examines everything.
- The header of a layer is opaque payload to the layers below it.
- A trailer is control information placed after the data. Ethernet's FCS is the most common example, and Modbus RTU's CRC plays the same role.

### Anatomy of a Header

Although every protocol defines its own format, headers are built from a small set of recurring field types.

| Field type | Purpose | Examples |
| --- | --- | --- |
| **Addressing** | Identify sender and receiver at that layer | MAC address, IP address, port number, Modbus unit ID, CAN identifier |
| **Demultiplexing key** | Tell the receiver which upper-layer protocol or service gets the payload | EtherType, IPv4 Protocol field, IPv6 Next Header, TCP/UDP destination port |
| **Length** | Delimit the data unit | IPv4 Total Length, UDP Length, MBAP Length, CAN DLC |
| **Sequencing and identification** | Order data and match replies | TCP sequence number, Modbus transaction ID, IPv4 Identification |
| **Control flags** | Signal state or options | TCP SYN, ACK, FIN, RST. IPv4 DF and MF |
| **Error detection** | Detect corruption | IPv4 header checksum, TCP/UDP checksum, Ethernet FCS, Modbus CRC |
| **Hop and priority** | Limit lifetime, mark importance | IPv4 TTL, IPv6 Hop Limit, DSCP, VLAN PCP |
| **Options and extensions** | Optional features | TCP options (MSS, window scale), IPv4 options |

Protocol designers choose how much of this to include. Fieldbus protocols minimize headers (a short address and a CRC), while general-purpose protocols carry more fields in order to support routing, reliability, and flexibility.

### Common Headers in an Industrial Ethernet Stack

#### Ethernet II Frame

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble + SFD | 8 | Synchronization pattern (not part of the frame proper) |
| Destination MAC | 6 | Receiver hardware address |
| Source MAC | 6 | Sender hardware address |
| 802.1Q tag (optional) | 4 | TPID 0x8100, then PCP (3 bits), DEI (1 bit), VLAN ID (12 bits) |
| EtherType | 2 | Upper-layer protocol identifier |
| Payload | 46 to 1500 | Padded to 46 bytes if shorter |
| FCS | 4 | CRC-32 |
| Interframe gap | 12 (equivalent) | Idle time on the wire between frames |

The minimum frame is 64 bytes and the maximum untagged frame is 1518 bytes (1522 with a VLAN tag). The standard MTU is 1500 bytes. When the payload is shorter than 46 bytes, the sender inserts padding, and the receiver relies on the upper-layer length field to discard it.

Frequently seen EtherType values:

| EtherType | Protocol |
| --- | --- |
| 0x0800 | IPv4 |
| 0x0806 | ARP |
| 0x86DD | IPv6 |
| 0x8100 | IEEE 802.1Q VLAN tag |
| 0x8892 | PROFINET RT |
| 0x88A4 | EtherCAT |
| 0x88AB | Ethernet POWERLINK |
| 0x88B8 / 0x88BA | IEC 61850 GOOSE / Sampled Values |
| 0x88CC | LLDP |
| 0x88CD | SERCOS III |
| 0x88F7 | IEEE 1588 PTP over Ethernet |

#### IPv4 Header

The minimum header is 20 bytes. The Internet header length (IHL) gives the size in 32-bit words.

| Field | Size | Description |
| --- | --- | --- |
| Version | 4 bits | 4 |
| IHL | 4 bits | Header length in 32-bit words (minimum 5) |
| DSCP | 6 bits | Differentiated services code point (QoS marking) |
| ECN | 2 bits | Explicit congestion notification |
| Total Length | 16 bits | Header plus data, in bytes |
| Identification | 16 bits | Groups the fragments of one packet |
| Flags | 3 bits | Reserved, DF (Don't Fragment), MF (More Fragments) |
| Fragment Offset | 13 bits | Position of this fragment in 8-byte units |
| TTL | 8 bits | Decremented by each router |
| Protocol | 8 bits | Upper-layer protocol (1 ICMP, 2 IGMP, 6 TCP, 17 UDP, 50 ESP, 89 OSPF) |
| Header Checksum | 16 bits | Covers the header only |
| Source / Destination | 32 bits each | IPv4 addresses |
| Options | Variable | Rarely used |

#### IPv6 Header

IPv6 uses a fixed 40-byte base header. Optional features are placed in separate extension headers chained through the Next Header field. Routers do not fragment IPv6 packets, and there is no header checksum.

| Field | Size | Description |
| --- | --- | --- |
| Version | 4 bits | 6 |
| Traffic Class | 8 bits | DSCP and ECN |
| Flow Label | 20 bits | Identifies a flow |
| Payload Length | 16 bits | Bytes after the base header |
| Next Header | 8 bits | Upper-layer protocol or first extension header |
| Hop Limit | 8 bits | Equivalent of TTL |
| Source / Destination | 128 bits each | IPv6 addresses |

#### UDP Header (8 bytes)

| Field | Size | Description |
| --- | --- | --- |
| Source Port | 16 bits | Sender's port |
| Destination Port | 16 bits | Receiver's port |
| Length | 16 bits | Header plus data |
| Checksum | 16 bits | Covers a pseudo-header, the UDP header, and the data. Optional in IPv4 (zero means unused), mandatory in IPv6 |

#### TCP Header (20 bytes minimum)

| Field | Size | Description |
| --- | --- | --- |
| Source / Destination Port | 16 bits each | Endpoints |
| Sequence Number | 32 bits | Position of the first data byte in the stream |
| Acknowledgment Number | 32 bits | Next byte expected |
| Data Offset | 4 bits | Header length in 32-bit words |
| Flags | 9 bits | NS, CWR, ECE, URG, ACK, PSH, RST, SYN, FIN |
| Window Size | 16 bits | Receive window advertised to the peer |
| Checksum | 16 bits | Covers a pseudo-header, the TCP header, and the data |
| Urgent Pointer | 16 bits | Rarely used |
| Options | Variable | MSS, window scale, SACK, timestamps |

**Key Points**

- The TCP and UDP checksums include a **pseudo-header** (source IP, destination IP, protocol, length) so that misdelivered packets are detected. This is why NAT devices must also recompute transport checksums when they rewrite addresses.
- TCP does not preserve message boundaries. It delivers a byte stream, so application protocols carry their own length fields.
- The IPv4 Protocol field, the IPv6 Next Header field, and the EtherType serve the same purpose at different layers: selecting the next protocol.

### Demultiplexing

Demultiplexing is how the receiver uses header fields to select the correct handler at each layer. Each header field acts as a selector.

```mermaid
flowchart TD
    F["Frame received, FCS valid"] --> E{"EtherType"}
    E -- "0x0800" --> I4["IPv4 header"]
    E -- "0x86DD" --> I6["IPv6 header"]
    E -- "0x8892" --> PN["PROFINET RT (no IP)"]
    E -- "0x88B8" --> GO["IEC 61850 GOOSE (no IP)"]
    E -- "0x0806" --> AR["ARP"]
    I4 --> P{"Protocol"}
    P -- "6" --> T["TCP header"]
    P -- "17" --> U["UDP header"]
    P -- "1" --> IC["ICMP"]
    T --> PT{"Destination port"}
    PT -- "502" --> MB["Modbus TCP"]
    PT -- "44818" --> EN["EtherNet/IP"]
    PT -- "4840" --> OP["OPC UA"]
    U --> PU{"Destination port"}
    PU -- "2222" --> IO["EtherNet/IP implicit I/O"]
    PU -- "47808" --> BA["BACnet/IP"]
```

A **connection** (a TCP session, for example) is identified by the 5-tuple of protocol, source IP, source port, destination IP, and destination port. Several simultaneous sessions to the same device and port remain distinct because the client's source port differs.

### Segmentation, MTU, and Fragmentation

Each link has a maximum frame payload (the **MTU**, maximum transmission unit). A layer that receives more data than fits must divide it. Two mechanisms matter:

| Mechanism | Layer | Description |
| --- | --- | --- |
| **Segmentation** | Transport (TCP) | The sender divides the byte stream into segments no larger than the MSS. The receiver reassembles them in order |
| **Fragmentation** | Internet (IP) | A packet larger than the link MTU is divided into fragments, each with its own IP header. Only the final destination reassembles |

The **maximum segment size** for TCP over IPv4, with no IP or TCP options, is:

$$MSS = MTU - L_{IP} - L_{TCP} = 1500 - 20 - 20 = 1460\ \text{bytes}$$

Common TCP options such as timestamps reduce the usable payload (a 12-byte timestamp option reduces it to 1448 bytes). The maximum unfragmented UDP payload over IPv4 on Ethernet is $1500 - 20 - 8 = 1472$ bytes.

The number of segments needed for $L$ bytes of application data is:

$$k = \left\lceil \frac{L}{MSS} \right\rceil$$

and each segment repeats the TCP, IP, and Ethernet overhead.

#### IP Fragmentation Rules

- Every fragment except the last must carry a multiple of 8 bytes of data, because the Fragment Offset field counts 8-byte units.
- All fragments of a packet share the same Identification, source, destination, and Protocol values.
- MF is 1 on all fragments except the last.
- If DF is set and the packet exceeds the MTU, a router drops it and returns an ICMP "Fragmentation Needed" message. This is the basis of Path MTU Discovery.
- IPv6 routers never fragment. Only the source may fragment, using a Fragment extension header.

**Example: fragmenting a 4000-byte IP payload over a 1500-byte MTU**

```python
def fragment(ip_payload_len, mtu, ihl=20):
    max_data = (mtu - ihl) // 8 * 8          # data per fragment, multiple of 8
    off, rem, out = 0, ip_payload_len, []
    while rem > 0:
        size = min(max_data, rem)
        rem -= size
        out.append((off // 8, size, 1 if rem else 0, size + ihl))
        off += size
    return out

print("Fragments (offset, data, MF, packet size):")
for f in fragment(4000, 1500):
    print(f)
```

**Output**



```
Fragments (offset, data, MF, packet size):
(0, 1480, 1, 1500)
(185, 1480, 1, 1500)
(370, 1040, 0, 1060)
```

Three packets are sent instead of one, with 60 bytes of additional IP headers in total. If any fragment is lost, the receiver discards the whole packet after a reassembly timeout, which makes fragmentation costly on lossy or busy links.

**Key Points**

- Industrial devices commonly use small messages and avoid fragmentation. Large transfers (firmware, recipes, file transfers) are usually carried over TCP, which segments to the MSS.
- Tunnels and VLAN tags reduce the effective MTU, and a mismatch is a classic cause of "small messages work, large ones fail".

### Byte-Level Walkthrough: Modbus TCP Request

The following builds a complete Ethernet frame for a Modbus TCP "Read Holding Registers" request (unit 1, start address 0, quantity 2), computes every checksum, and then decapsulates the frame to verify it.

**Example**

```python
import struct
import zlib


def inet_checksum(data: bytes) -> int:
    """Internet checksum (RFC 1071): one's complement of the one's complement sum."""
    if len(data) % 2:
        data += b"\x00"
    total = sum(struct.unpack(f">{len(data) // 2}H", data))
    while total >> 16:
        total = (total & 0xFFFF) + (total >> 16)
    return ~total & 0xFFFF


def mac(text):
    return bytes.fromhex(text.replace(":", ""))


def ip(text):
    return bytes(int(p) for p in text.split("."))


# ---- Layer 7: Modbus TCP ADU (MBAP + PDU) ----
pdu = struct.pack(">BHH", 0x03, 0, 2)
app = struct.pack(">HHHB", 1, 0, len(pdu) + 1, 1) + pdu

# ---- Layer 4: TCP segment ----
src_ip, dst_ip = ip("192.168.1.100"), ip("192.168.1.10")
tcp_hdr = struct.pack(">HHLLHHHH", 49852, 502, 1000, 2000,
                      (5 << 12) | 0x018, 64240, 0, 0)
segment = tcp_hdr + app
pseudo = src_ip + dst_ip + struct.pack(">BBH", 0, 6, len(segment))
tcp_csum = inet_checksum(pseudo + segment)
segment = segment[:16] + struct.pack(">H", tcp_csum) + segment[18:]

# ---- Layer 3: IPv4 packet ----
ip_hdr = struct.pack(">BBHHHBBH4s4s", 0x45, 0, 20 + len(segment), 0x1234,
                     0x4000, 64, 6, 0, src_ip, dst_ip)
ip_csum = inet_checksum(ip_hdr)
ip_hdr = ip_hdr[:10] + struct.pack(">H", ip_csum) + ip_hdr[12:]
packet = ip_hdr + segment

# ---- Layer 2: Ethernet II frame ----
eth_hdr = mac("00:11:22:33:44:55") + mac("00:1a:2b:3c:4d:5e") + struct.pack(">H", 0x0800)
body = eth_hdr + packet
fcs = struct.pack("<I", zlib.crc32(body) & 0xFFFFFFFF)
frame = body + fcs

print("L7 ADU     :", len(app), "bytes |", app.hex(" "))
print("L4 header  :", len(tcp_hdr), "bytes | checksum", hex(tcp_csum))
print("L3 header  :", len(ip_hdr), "bytes | checksum", hex(ip_csum))
print("L2 header  :", len(eth_hdr), "bytes |", eth_hdr.hex(" "))
print("FCS        :", fcs.hex(" "))
print("Frame      :", len(body), "bytes without FCS,", len(frame), "with FCS")
print("Wire bytes :", len(frame) + 8 + 12)
print(frame.hex(" "))

# ---- Decapsulation ----
rx = frame[:-4]
assert zlib.crc32(rx) & 0xFFFFFFFF == struct.unpack("<I", frame[-4:])[0]
dst, srcm, et = struct.unpack(">6s6sH", rx[:14])
print("\nEtherType  :", hex(et))
pk = rx[14:]
vihl, _, tlen, ident, ff, ttl, proto, _, s, d = struct.unpack(">BBHHHBBH4s4s", pk[:20])
print("IP         : version", vihl >> 4, "IHL", vihl & 0xF, "total len", tlen, "TTL", ttl, "proto", proto)
print("IP csum ok :", inet_checksum(pk[:20]) == 0)
seg = pk[(vihl & 0xF) * 4:tlen]
sp, dp, sq, ak, off_fl, win, cs, urg = struct.unpack(">HHLLHHHH", seg[:20])
print("TCP        : ports", sp, "->", dp, "seq", sq, "ack", ak,
      "hdr len", (off_fl >> 12) * 4, "flags", hex(off_fl & 0x1FF))
ps = s + d + struct.pack(">BBH", 0, proto, len(seg))
print("TCP csum ok:", inet_checksum(ps + seg) == 0)
adu = seg[(off_fl >> 12) * 4:]
tid, pid, ln, uid = struct.unpack(">HHHB", adu[:7])
fc, addr, qty = struct.unpack(">BHH", adu[7:12])
print("Modbus     : tid", tid, "pid", pid, "len", ln, "unit", uid, "fc", fc, "addr", addr, "qty", qty)
```

**Output**



```
L7 ADU     : 12 bytes | 00 01 00 00 00 06 01 03 00 00 00 02
L4 header  : 20 bytes | checksum 0x5f9a
L3 header  : 20 bytes | checksum 0xa4d1
L2 header  : 14 bytes | 00 11 22 33 44 55 00 1a 2b 3c 4d 5e 08 00
FCS        : 33 ff 07 1f
Frame      : 66 bytes without FCS, 70 with FCS
Wire bytes : 90
00 11 22 33 44 55 00 1a 2b 3c 4d 5e 08 00 45 00 00 34 12 34 40 00 40 06 a4 d1 c0 a8 01 64 c0 a8 01 0a c2 bc 01 f6 00 00 03 e8 00 00 07 d0 50 18 fa f0 5f 9a 00 00 00 01 00 00 00 06 01 03 00 00 00 02 33 ff 07 1f

EtherType  : 0x800
IP         : version 4 IHL 5 total len 52 TTL 64 proto 6
IP csum ok : True
TCP        : ports 49852 -> 502 seq 1000 ack 2000 hdr len 20 flags 0x18
TCP csum ok: True
Modbus     : tid 1 pid 0 len 6 unit 1 fc 3 addr 0 qty 2
```

The values used for addresses, ports, sequence numbers, and the IP Identification field are arbitrary example values. The byte-order dump above is annotated in the table below.

| Offset | Bytes | Field | Layer |
| --- | --- | --- | --- |
| 0 | `00 11 22 33 44 55` | Destination MAC | 2 |
| 6 | `00 1a 2b 3c 4d 5e` | Source MAC | 2 |
| 12 | `08 00` | EtherType (IPv4) | 2 |
| 14 | `45 00` | Version/IHL, DSCP/ECN | 3 |
| 16 | `00 34` | Total Length = 52 | 3 |
| 18 | `12 34` | Identification | 3 |
| 20 | `40 00` | Flags (DF set), Fragment Offset 0 | 3 |
| 22 | `40` | TTL = 64 | 3 |
| 23 | `06` | Protocol = TCP | 3 |
| 24 | `a4 d1` | Header Checksum | 3 |
| 26 | `c0 a8 01 64` | Source IP 192.168.1.100 | 3 |
| 30 | `c0 a8 01 0a` | Destination IP 192.168.1.10 | 3 |
| 34 | `c2 bc` | Source Port 49852 | 4 |
| 36 | `01 f6` | Destination Port 502 | 4 |
| 38 | `00 00 03 e8` | Sequence Number 1000 | 4 |
| 42 | `00 00 07 d0` | Acknowledgment Number 2000 | 4 |
| 46 | `50 18` | Data Offset 5 (20 bytes), flags PSH+ACK | 4 |
| 48 | `fa f0` | Window 64240 | 4 |
| 50 | `5f 9a` | TCP Checksum | 4 |
| 52 | `00 00` | Urgent Pointer | 4 |
| 54 | `00 01` | MBAP Transaction ID | 7 |
| 56 | `00 00` | MBAP Protocol ID | 7 |
| 58 | `00 06` | MBAP Length (unit ID + PDU) | 7 |
| 60 | `01` | Unit ID | 7 |
| 61 | `03 00 00 00 02` | PDU: function 0x03, start 0, quantity 2 | 7 |
| 66 | `33 ff 07 1f` | FCS (CRC-32, transmitted low byte first) | 2 |

### Checksums and Error Detection in Headers

Each layer that defines a checksum covers a different scope.

| Mechanism | Scope | Notes |
| --- | --- | --- |
| Ethernet FCS (CRC-32) | Entire frame from destination MAC to the end of the payload | Verified at every hop. A bad frame is dropped silently |
| IPv4 header checksum | IP header only | Recomputed by every router because TTL changes. IPv6 has no header checksum |
| UDP / TCP checksum | Pseudo-header, transport header, and data | Verified end to end only |
| Modbus RTU CRC-16 | Address and PDU | Serial link-level check |
| CAN CRC-15 | Frame fields from start of frame through data | Computed by the controller hardware |

The Internet checksum is the one's complement of the one's complement sum of all 16-bit words:

$$C = \sim\left(\sum_{i} w_i\right)_{\text{with end-around carry}}$$

The receiver sums the same words including the checksum field. A valid result is all ones, so the complemented result is zero.

**Worked example: the IPv4 header checksum from the walkthrough.** The header words, with the checksum field set to zero, are `4500 0034 1234 4000 4006 0000 c0a8 0164 c0a8 010a`. Adding them with end-around carry:

| Step | Running sum |
| --- | --- |
| `4500 + 0034 + 1234 + 4000 + 4006 + 0000` | `D76E` |
| `+ C0A8` (carry folded) | `9817` |
| `+ 0164` | `997B` |
| `+ C0A8` (carry folded) | `5A24` |
| `+ 010A` | `5B2E` |

The complement of `5B2E` is `A4D1`, which matches the header checksum in the output.

**Key Points**

- Checksums and CRCs detect accidental corruption. They provide no protection against deliberate tampering, because an attacker can recompute them.
- Different scopes mean different failure behavior: a corrupted frame is dropped at the first switch, while an end-to-end transport checksum catches errors that occur inside a device (such as a faulty buffer).
- Functional safety protocols add their own CRCs, sequence counters, and timeouts above the application layer, because lower-layer checks are not considered sufficient for safety integrity levels.

### Overhead and Efficiency

The share of the wire occupied by useful data is:

$$\eta = \frac{L_{data}}{L_{wire}}$$

where $L_{wire}$ includes all headers, the FCS, the preamble (8 bytes), and the interframe gap (12 bytes). For a TCP/IPv4/Ethernet frame carrying $n$ bytes of application data (with $n \ge 6$, so that no padding is needed):

$$L_{wire} = n + 20_{TCP} + 20_{IP} + 14_{Eth} + 4_{FCS} + 8 + 12 = n + 78$$

| Application data (bytes) | Wire bytes | $\eta$ |
| --- | --- | --- |
| 12 (a Modbus TCP read request) | 90 | 13.3% |
| 64 | 142 | 45.1% |
| 256 | 334 | 76.6% |
| 1460 (full MSS) | 1538 | 94.9% |

The serialization time of a frame on a link of rate $R$ is:

$$t_{ser} = \frac{8 \times L_{wire}}{R}$$

For the 90-byte request at 100 Mbit/s, $t_{ser} = 720 / (100 \times 10^{6}) = 7.2\ \mu s$.

Small payloads are dominated by overhead. This is why industrial real-time protocols reduce or aggregate headers:

| Approach | Illustration (assumptions stated, verify against the protocol specification) |
| --- | --- |
| Skip the IP and TCP/UDP headers | PROFINET RT frame with 40 bytes of I/O data, VLAN tagged: 14 + 4 + 2 (FrameID) + 40 + 4 (APDU status) + 4 (FCS) = 68 bytes, 88 bytes on the wire, $\eta \approx 45\%$ |
| Aggregate many devices into one frame | EtherCAT frame with one datagram carrying 1000 bytes of process data: 14 + 2 + 10 + 1000 + 2 (working counter) + 4 = 1032 bytes, 1052 on the wire, $\eta \approx 95\%$ |
| Pack many values into one message | Modbus function 0x03 can read up to 125 registers in one request, spreading the 12 to 14 bytes of Modbus overhead across the data |

**Key Points**

- Overhead affects both bandwidth and, because each frame occupies the medium for a fixed minimum time, update latency.
- Batching related values into one message is generally more efficient than polling each value separately.
- Ethernet's 64-byte minimum frame means very small messages are padded, so the wire cost has a floor.

### Industrial Protocol Data Units

Industrial protocols define their own PDUs. The following summarizes their layouts. Field details should be checked against the relevant specification and device documentation.

| Protocol | Frame structure |
| --- | --- |
| **Modbus TCP** | MBAP header (Transaction ID 2, Protocol ID 2, Length 2, Unit ID 1) followed by PDU (function code 1 plus data). Maximum PDU is 253 bytes |
| **Modbus RTU** | Address (1), PDU, CRC-16 (2). Maximum frame is 256 bytes. A silent interval of 3.5 character times separates frames |
| **PROFIBUS DP (SD2 frame)** | Start delimiter 0x68, length (2 copies), start delimiter again, destination address, source address, function code, data unit, FCS, end delimiter 0x16 |
| **CAN (classic, 11-bit ID)** | Start of frame, 11-bit identifier, control bits, DLC (4), 0 to 8 data bytes, CRC (15), acknowledge slot, end of frame. Overhead is 44 bits, plus a 3-bit interframe space |
| **CANopen** | The CAN identifier is the COB-ID, which combines a 4-bit function code and a 7-bit node ID (for example, a first transmit PDO uses 0x180 + node ID) |
| **EtherNet/IP encapsulation** | 24-byte header: Command (2), Length (2), Session Handle (4), Status (4), Sender Context (8), Options (4), followed by command-specific data. Implicit I/O in UDP uses Common Packet Format items |
| **PROFINET RT** | Ethernet header (EtherType 0x8892, optional VLAN tag), FrameID (2), cyclic data, APDU status (4: cycle counter 2, data status 1, transfer status 1) |
| **EtherCAT** | Ethernet header (EtherType 0x88A4), EtherCAT header (2: 11-bit length, reserved bit, 4-bit type), one or more datagrams (10-byte header, data, 2-byte working counter) |
| **IEC 61850 GOOSE** | Ethernet header (EtherType 0x88B8), APPID (2), Length (2), Reserved (2 + 2), then the encoded GOOSE PDU |

Two patterns emerge. **Fieldbus frames** (Modbus RTU, PROFIBUS, CAN) carry a very small header and a CRC and rely on the physical segment for addressing. **Ethernet-based frames** carry a standard Ethernet header and add either IP and a transport header (Modbus TCP, EtherNet/IP) or a short protocol-specific header placed directly after the EtherType (PROFINET RT, EtherCAT, GOOSE).

### Header Changes at Each Hop

Encapsulation is not static as a packet crosses a network. Layer 2 information is local to each link, and only some Layer 3 fields change.

```mermaid
sequenceDiagram
    participant H as SCADA host 10.1.1.50
    participant R as Router
    participant P as PLC 192.168.20.10
    H->>R: Eth dst=router MAC, src=host MAC | IP TTL=64, src=10.1.1.50, dst=192.168.20.10 | TCP | Modbus
    Note over R: Remove Ethernet header and FCS.<br/>Look up route. Decrement TTL, recompute IP checksum.<br/>Add new Ethernet header (src=router MAC, dst=PLC MAC) and new FCS.
    R->>P: Eth dst=PLC MAC, src=router MAC | IP TTL=63, same addresses | TCP | Modbus
```

| Field | Changed by a switch? | Changed by a router? | Changed by NAT? |
| --- | --- | --- | --- |
| Ethernet MAC addresses | No | Yes, rewritten per hop | No (router rewrites per hop) |
| Ethernet FCS | Recomputed only if frame is modified (for example, a VLAN tag is added) | Yes, recomputed | Yes |
| IP TTL and header checksum | No | Yes | Yes |
| IP addresses | No | No | Yes (rewritten) |
| TCP/UDP ports | No | No | Possibly (port translation) |
| TCP/UDP checksum | No | No | Yes (recomputed to match new addresses or ports) |
| Application data | No | No | No (unless an application gateway rewrites it) |

Protocols that use only a Layer 2 header (PROFINET RT, EtherCAT native mode, GOOSE) have no IP header for a router to forward on, so they do not cross routers.

### Nested Encapsulation and Tunneling

A protocol can carry another complete protocol's PDU as its payload. The inner PDU becomes the SDU of the outer protocol.

| Mechanism | Added overhead | Purpose |
| --- | --- | --- |
| IEEE 802.1Q VLAN tag | 4 bytes | Segmentation and priority at Layer 2 |
| IEEE 802.1ad (QinQ) | 4 more bytes per additional tag | Service provider VLAN stacking |
| IP-in-IP | 20 bytes (outer IPv4 header) | Simple tunneling |
| GRE | 4 bytes plus a 20-byte outer IPv4 header (basic form) | General tunneling |
| IPsec (ESP, tunnel mode) | Outer IP header plus SPI, sequence number, padding, and integrity check value | Authenticated and encrypted site-to-site or remote access. Exact overhead depends on the cipher and mode |
| TLS | A 5-byte record header plus authentication data, which varies by version and cipher suite | Protects application data (OPC UA, MQTT, HTTPS, Modbus/TCP Security) |
| PPPoE | 8 bytes | DSL and some serial or access links |

Tunnels reduce the effective MTU of the inner traffic. A Modbus TCP session through an IPsec tunnel may need a smaller MSS than 1460 to avoid fragmentation, and exact numbers depend on the configuration.

Encapsulation can also be intentionally non-IP: a protocol such as EtherCAT may carry another protocol's mailbox data (for example, CANopen over EtherCAT), which is an application-layer encapsulation inside the EtherCAT payload.

### Practical Analysis with Packet Captures

A packet analyzer decodes the headers in order, from the outermost to the innermost. A capture of the Modbus TCP request produces a decode in this form:



```
Frame 1: 66 bytes on wire
Ethernet II, Src: 00:1a:2b:3c:4d:5e, Dst: 00:11:22:33:44:55
Internet Protocol Version 4, Src: 192.168.1.100, Dst: 192.168.1.10
Transmission Control Protocol, Src Port: 49852, Dst Port: 502, Seq: 1000, Ack: 2000, Len: 12
Modbus/TCP
    Transaction Identifier: 1
    Protocol Identifier: 0
    Length: 6
    Unit Identifier: 1
Modbus
    Function Code: Read Holding Registers (3)
```

Useful display filters:

| Filter | Purpose |
| --- | --- |
| `eth.type == 0x8892` | PROFINET RT frames (non-IP) |
| `vlan` or `vlan.id == 10` | Tagged frames and a specific VLAN |
| `ip.flags.df == 1` | Packets with Don't Fragment set |
| `ip.flags.mf == 1 || ip.frag_offset > 0` | IP fragments |
| `ip.checksum.status == "Bad"` | IPv4 header checksum failures |
| `tcp.checksum.status == "Bad"` | TCP checksum failures |
| `tcp.options.mss_val` | MSS advertised in SYN segments |
| `frame.len > 1514` | Frames larger than a standard untagged MTU |
| `modbus` / `enip` / `cip` | Application-layer protocol decodes |

Practical points when reading captures:

- **The FCS is normally not captured.** Capture tools usually show 66 bytes for the example frame, not 70, because the network adapter removes the FCS.
- **"Bad checksum" on outgoing packets is often an artifact.** With checksum offload, the operating system leaves the checksum unfilled for the network adapter to compute, so a capture on the sending host sees an incorrect value. Capture on a mirror port or another host to confirm.
- **Short frames may show trailing zeros.** These are Ethernet padding for payloads below 46 bytes, not application data. The IP Total Length field shows the real length.
- **TCP segments are not messages.** One Modbus response may span two segments, or two responses may share one, so analyzers reassemble the stream.

#### Typical Faults Related to Encapsulation

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Small requests succeed, large transfers stall | MTU mismatch, DF set, and ICMP "Fragmentation Needed" blocked | Path MTU, tunnel overhead, MSS clamping |
| Frames discarded after enabling VLAN trunking | Device or switch does not accept the 1522-byte tagged frame | Port MTU and VLAN settings |
| Real-time protocol works only inside one cell | Protocol maps directly onto Ethernet with no IP header | Layer 2 topology, gateway or routable variant |
| Application parse errors | Wrong length field, wrong unit ID, or byte-order mismatch | MBAP Length, function code, register order |
| Intermittent CRC or FCS errors | Layer 1 faults such as noise, duplex mismatch, bad cables | Interface counters, cabling, shielding |
| Device ignores frames | Wrong EtherType, VLAN, or destination MAC | Header fields in capture |
| Duplicate or reordered data | TCP retransmission, or UDP multicast on redundant paths | Sequence numbers, redundancy protocol settings |

### Security Considerations

- **Header-based filtering:** Switch ACLs, router ACLs, and firewalls match on header fields (MAC, VLAN, IP, protocol, port). These controls are only as strong as the trust placed in those fields, since senders can forge them.
- **Spoofing:** MAC addresses, IP addresses, and TCP sequence numbers can be forged. Defenses include port security, 802.1X, anti-spoofing filters, and authenticated protocols.
- **Deep packet inspection:** Industrial firewalls can parse application PDUs, for example allowing only specific Modbus function codes or blocking write functions to certain registers.
- **Tunnels hide inner headers:** Encrypted tunnels prevent inspection of the inner PDUs by intermediate devices, so inspection must happen at the tunnel endpoints.
- **Length-field validation:** Parsers that trust an attacker-controlled length or offset field are a recurring source of vulnerabilities. Robust implementations validate all lengths against the received frame size.
- **VLAN tag attacks:** Double tagging can allow traffic to cross VLAN boundaries on misconfigured trunks. Avoid using the native VLAN for user traffic and explicitly set trunk allowed lists.
- **Checksums are not authentication:** TCP and IP checksums and Ethernet CRCs only detect accidental corruption. Integrity against an active attacker requires cryptographic protection such as MACsec, IPsec, or TLS.

### Design Guidelines

1. **Document the full header stack per link.** List the medium, EtherType, VLAN, IP addressing, transport port, and application protocol for each connection.
2. **Choose message sizes deliberately.** Group related values into one message to improve efficiency, and keep real-time messages below the MTU to avoid fragmentation.
3. **Account for tunnel and VLAN overhead.** Reduce MTU or clamp MSS where tunnels or tagging are used.
4. **Use the protocol's layer coverage in design.** Protocols without an IP header remain within one Layer 2 domain, so plan bridges, gateways, or routable variants where needed.
5. **Validate with captures.** Check headers, lengths, and checksums at both ends, and capture at a mirror port to avoid offload artifacts.
6. **Mark traffic at the appropriate header.** Use VLAN priority (PCP) for Layer 2 and DSCP for IP, and verify that switches and routers preserve the markings.
7. **Parse defensively.** Validate every length, offset, and count field in custom protocol parsers.
8. **Protect across layers.** Combine header-based segmentation (VLANs, ACLs, firewalls) with cryptographic protection where the protocol supports it.

**Conclusion**

Encapsulation is the mechanism by which layered protocols cooperate: each layer wraps the PDU it receives as an SDU with its own protocol control information, and the receiver removes that information layer by layer. Headers carry the addressing, demultiplexing keys, lengths, sequence numbers, flags, and error-detection codes that each layer needs, while trailers such as the Ethernet FCS or Modbus CRC cover frame integrity. The sum of these headers determines overhead and efficiency, MTU and segmentation behavior, which devices can forward a frame, and what security tools can inspect. Industrial protocols reflect different trade-offs: fieldbus frames minimize headers for small devices, Ethernet-based protocols either keep IP and TCP for routability or map directly onto Ethernet for determinism, and aggregation techniques raise efficiency for cyclic data. Reading a capture layer by layer, with attention to lengths, checksums, and header changes at each hop, is the practical skill that follows from understanding encapsulation.

**Related Topics**

- OSI Seven Layer Model
- TCP/IP Model
- Reduced Three Layer Fieldbus Model
- Ethernet Frame Structure and MAC Addressing
- IPv4 Addressing, Subnetting, and CIDR
- TCP Connection Management and Flow Control
- UDP, Multicast, and IGMP in Industrial Networks
- MTU, MSS, and Path MTU Discovery
- VLANs and Priority Tagging (IEEE 802.1Q and 802.1p)
- Industrial Ethernet Frame Formats (PROFINET, EtherNet/IP, EtherCAT)
- Checksums, CRC, and Error Detection Codes
- Packet Capture and Protocol Analysis with Wireshark
- Tunneling, VPNs, and Industrial Remote Access
- Functional Safety Communication and the Black Channel Principle
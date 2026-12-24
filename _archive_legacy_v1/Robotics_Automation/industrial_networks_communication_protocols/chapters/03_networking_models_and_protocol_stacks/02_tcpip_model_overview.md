## TCP/IP Model Overview


### Overview

The **TCP/IP model** (also called the **Internet protocol suite** or the **DoD model**) is the layered architecture on which the Internet and, increasingly, industrial networks are built. It was developed in the 1970s under DARPA-funded research and formalized in the IETF's RFC series, most notably RFC 1122 and RFC 1123 (host requirements) and RFC 1812 (router requirements). Unlike the seven-layer OSI Reference Model, which was designed top-down as a theoretical framework, TCP/IP grew bottom-up from working protocols, so its layering is pragmatic and its specification is the running code and the RFCs that describe it.

In industrial automation, the TCP/IP model is the foundation beneath **Modbus TCP**, **EtherNet/IP**, **PROFINET** (non-real-time services and the RT/IRT configuration path), **OPC UA**, **MQTT**, **HTTP/HTTPS** (web servers on devices), **SNMP**, and **NTP/PTP-adjacent** services. Understanding which layer a fault, a security control, or a protocol feature belongs to is the core diagnostic skill this model provides.

**Key Points**

- TCP/IP is a **four-layer** model in its classic (RFC 1122) form: Link, Internet, Transport, Application. Many textbooks present a **five-layer** variant that splits the Link layer into Physical and Data Link.
- Each layer offers services to the layer above and uses services of the layer below, communicating with its **peer** layer on the remote host through headers added during **encapsulation**.
- The Internet layer (IP) is the "narrow waist" of the architecture: many link technologies run beneath it and many transport and application protocols run above it, which is why the same IP network can carry office traffic and control traffic.
- The model describes protocol structure, not timing guarantees. Standard TCP/IP provides **no inherent determinism**; real-time industrial behavior requires additional mechanisms (see the Industrial Considerations section).

### Layer Structure

#### Four-Layer Model (RFC 1122 Style)

| Layer | Also Called | Responsibility | Representative Protocols |
| --- | --- | --- | --- |
| **Application** | Process/Application | Application semantics, session behavior, data formats | HTTP, HTTPS, MQTT, OPC UA, Modbus TCP, EtherNet/IP (CIP), DNS, DHCP, NTP, SNMP, FTP, SSH, Telnet |
| **Transport** | Host-to-Host | End-to-end delivery between processes; multiplexing by port | TCP, UDP, SCTP |
| **Internet** | Network | Logical addressing, routing across networks, fragmentation | IPv4, IPv6, ICMP, ICMPv6, IGMP, IPsec |
| **Link** | Network Access / Network Interface | Delivery on a single local network segment; framing, physical signaling | Ethernet (IEEE 802.3), Wi-Fi (IEEE 802.11), ARP, PPP, VLAN tagging (IEEE 802.1Q) |

#### Five-Layer Teaching Variant

| Layer | Name | Data Unit |
| --- | --- | --- |
| 5 | Application | Message / data |
| 4 | Transport | Segment (TCP) or datagram (UDP) |
| 3 | Network (Internet) | Packet |
| 2 | Data Link | Frame |
| 1 | Physical | Bit / symbol |

The five-layer form is convenient because industrial troubleshooting frequently distinguishes cabling and signaling faults (Layer 1) from switching and VLAN faults (Layer 2).

(svg_diagram) TCP/IP Model Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" font-family="sans-serif" font-size="13">
<title>(svg_diagram) TCP/IP Model Layers</title>
<text x="350" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) TCP/IP Model Layers</text>
<rect x="40" y="40" width="300" height="54" fill="#e8f0fe" stroke="#1a73e8" />
<text x="190" y="63" text-anchor="middle" font-weight="bold">Application</text>
<text x="190" y="82" text-anchor="middle" font-size="11">HTTP, MQTT, OPC UA, Modbus TCP, CIP</text>
<rect x="40" y="100" width="300" height="54" fill="#e6f4ea" stroke="#188038" />
<text x="190" y="123" text-anchor="middle" font-weight="bold">Transport</text>
<text x="190" y="142" text-anchor="middle" font-size="11">TCP, UDP (ports)</text>
<rect x="40" y="160" width="300" height="54" fill="#fef7e0" stroke="#f9ab00" />
<text x="190" y="183" text-anchor="middle" font-weight="bold">Internet</text>
<text x="190" y="202" text-anchor="middle" font-size="11">IPv4, IPv6, ICMP (IP addresses)</text>
<rect x="40" y="220" width="300" height="54" fill="#fce8e6" stroke="#d93025" />
<text x="190" y="243" text-anchor="middle" font-weight="bold">Link</text>
<text x="190" y="262" text-anchor="middle" font-size="11">Ethernet, Wi-Fi, ARP (MAC addresses)</text>
<text x="380" y="72" font-size="12">Data / message</text>
<text x="380" y="132" font-size="12">Segment / datagram</text>
<text x="380" y="192" font-size="12">Packet</text>
<text x="380" y="252" font-size="12">Frame, then bits</text>
<text x="350" y="305" text-anchor="middle" font-size="12">Each layer adds its own header on transmit and removes it on receive.</text>
</svg>

### Comparison With the OSI Model

| OSI Layer | TCP/IP (Four-Layer) | TCP/IP (Five-Layer) |
| --- | --- | --- |
| 7 Application | Application | Application |
| 6 Presentation | Application | Application |
| 5 Session | Application | Application |
| 4 Transport | Transport | Transport |
| 3 Network | Internet | Network |
| 2 Data Link | Link | Data Link |
| 1 Physical | Link | Physical |

**Key Points**

- OSI layers 5 to 7 (Session, Presentation, Application) collapse into the single TCP/IP Application layer, meaning the application protocol itself handles session setup, data encoding, and semantics.
- The mapping is approximate. Some protocols do not fit neatly (for example, TLS sits between Transport and Application and is variously placed at OSI layer 5 or 6).
- OSI remains the common vocabulary for discussing "Layer 2 switches" and "Layer 3 routing," so engineers routinely mix both models in conversation.

```mermaid
flowchart LR
    subgraph OSI["OSI Model"]
        O7["7 Application"]
        O6["6 Presentation"]
        O5["5 Session"]
        O4["4 Transport"]
        O3["3 Network"]
        O2["2 Data Link"]
        O1["1 Physical"]
    end

    subgraph TCPIP["TCP/IP Model"]
        T4["Application"]
        T3["Transport"]
        T2["Internet"]
        T1["Link"]
    end

    O7 --> T4
    O6 --> T4
    O5 --> T4
    O4 --> T3
    O3 --> T2
    O2 --> T1
    O1 --> T1
```

### Encapsulation and Decapsulation

As data descends the stack on the sending host, each layer wraps the data from the layer above with its own header (and, at the Link layer, a trailer). The receiving host reverses the process.

| Step | Layer | Unit Produced | Adds |
| --- | --- | --- | --- |
| 1 | Application | Message | Application header/payload (for example, a Modbus PDU) |
| 2 | Transport | TCP segment or UDP datagram | Source and destination ports, sequencing/checksum fields |
| 3 | Internet | IP packet | Source and destination IP addresses, TTL, protocol number |
| 4 | Link | Ethernet frame | Source and destination MAC addresses, EtherType, FCS trailer |

**Example: A Modbus TCP request encapsulated on Ethernet**

Reading two holding registers starting at address 0 from unit ID 1:



```
Ethernet II header (14 bytes)
  Dst MAC | Src MAC | EtherType 0x0800 (IPv4)
IPv4 header (20 bytes, no options)
  Version/IHL | ... | Protocol 6 (TCP) | Src IP | Dst IP
TCP header (20 bytes, no options)
  Src port (ephemeral) | Dst port 502 | Seq | Ack | Flags | ...
Modbus TCP ADU
  MBAP header (7 bytes):
    Transaction ID (2) | Protocol ID 0x0000 (2) | Length (2) | Unit ID (1)
  PDU (5 bytes):
    Function code 0x03 | Start address 0x0000 | Quantity 0x0002
Ethernet FCS (4 bytes)
```

The Modbus payload here is 12 bytes (7-byte MBAP header plus 5-byte PDU), carried in a frame whose Ethernet, IP, and TCP headers add 54 bytes before the FCS, so the small application message is wrapped in substantial overhead. The Ethernet minimum frame size of 64 bytes (including FCS) means such a short request is typically padded at the Link layer. [Confirmed] Ethernet requires a minimum payload of 46 bytes, padded if necessary.

```python
import struct

def build_modbus_tcp_read_holding(txn_id, unit_id, start_addr, quantity):
    pdu = struct.pack(">BHH", 0x03, start_addr, quantity)
    mbap = struct.pack(">HHHB", txn_id, 0x0000, len(pdu) + 1, unit_id)
    return mbap + pdu

adu = build_modbus_tcp_read_holding(txn_id=1, unit_id=1, start_addr=0, quantity=2)
print(f"ADU length: {len(adu)} bytes")
print(f"ADU bytes:  {adu.hex(' ').upper()}")
```

**Output**



```
ADU length: 12 bytes
ADU bytes:  00 01 00 00 00 06 01 03 00 00 00 02
```

The MBAP `Length` field value is 6: the count of bytes that follow it (Unit ID plus the 5-byte PDU).

```mermaid
flowchart TD
    subgraph TX["Sender"]
        A1["Application: message"] --> A2["Transport: + TCP header (segment)"]
        A2 --> A3["Internet: + IP header (packet)"]
        A3 --> A4["Link: + Ethernet header and FCS (frame)"]
    end
    A4 -->|bits on the wire| B4
    subgraph RX["Receiver"]
        B4["Link: strip Ethernet header and FCS"] --> B3["Internet: strip IP header"]
        B3 --> B2["Transport: strip TCP header"]
        B2 --> B1["Application: message delivered"]
    end
```

### Link Layer

The Link layer moves frames between devices on the **same local network**. It defines framing, physical addressing, and how the medium is accessed.

#### Ethernet Frame (Ethernet II)

| Field | Size | Purpose |
| --- | --- | --- |
| Destination MAC | 6 bytes | Receiver hardware address |
| Source MAC | 6 bytes | Sender hardware address |
| 802.1Q tag (optional) | 4 bytes | VLAN ID and priority (PCP) |
| EtherType | 2 bytes | Identifies upper-layer protocol (for example, `0x0800` IPv4, `0x86DD` IPv6, `0x0806` ARP) |
| Payload | 46 to 1500 bytes | Upper-layer data (MTU 1500 bytes) |
| FCS | 4 bytes | CRC-32 for error detection |

The maximum frame length on standard Ethernet is 1518 bytes (1522 with a VLAN tag), which corresponds to the 1500-byte MTU.

#### ARP (Address Resolution Protocol)

ARP (RFC 826) maps an IPv4 address to a MAC address on the local segment. A host broadcasts "who has this IP?" and the owner replies with its MAC address. Hosts cache replies for a limited time.



```
Host A (192.168.10.10) wants to reach 192.168.10.20:
  1. A broadcasts ARP Request: "Who has 192.168.10.20? Tell 192.168.10.10"
  2. Host B unicasts ARP Reply: "192.168.10.20 is at 00:0E:8C:AA:BB:20"
  3. A caches the mapping and sends the IP packet inside an Ethernet frame to that MAC
```

**Key Points**

- ARP operates within a single broadcast domain; it is not routed.
- ARP has no built-in authentication, which makes **ARP spoofing** a known local-network attack. [Confirmed] This is a widely documented property of the protocol; mitigations include Dynamic ARP Inspection on managed switches and static ARP entries for critical devices.
- In IPv6, **Neighbor Discovery Protocol (NDP)**, carried over ICMPv6, replaces ARP.

### Internet Layer

The Internet layer provides **logical addressing** and **routing** so packets can traverse multiple networks. It is connectionless and offers **best-effort** delivery: packets may be lost, duplicated, delayed, or reordered, and IP itself does not report or correct this.

#### IPv4 Header

| Field | Size | Purpose |
| --- | --- | --- |
| Version | 4 bits | 4 |
| IHL | 4 bits | Header length in 32-bit words (minimum 5) |
| DSCP / ECN | 8 bits | Traffic class and congestion notification (QoS marking) |
| Total Length | 16 bits | Header plus data, in bytes |
| Identification | 16 bits | Groups fragments of one datagram |
| Flags | 3 bits | Includes Don't Fragment (DF) and More Fragments (MF) |
| Fragment Offset | 13 bits | Position of this fragment |
| TTL | 8 bits | Hop limit, decremented by each router |
| Protocol | 8 bits | Upper-layer protocol number (1 ICMP, 6 TCP, 17 UDP) |
| Header Checksum | 16 bits | Header-only integrity check |
| Source Address | 32 bits | Sender IPv4 address |
| Destination Address | 32 bits | Receiver IPv4 address |
| Options | variable | Rarely used |

#### IPv4 Addressing and Subnetting

An IPv4 address is 32 bits, written as four decimal octets. A **subnet mask** (or **CIDR prefix length**) divides the address into a network part and a host part.

For a prefix length $p$, the number of usable host addresses in a conventional subnet is

$$N_{hosts} = 2^{\,32-p} - 2$$

where the two excluded addresses are the network address and the broadcast address.

| CIDR | Subnet Mask | Usable Hosts |
| --- | --- | --- |
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /27 | 255.255.255.224 | 30 |
| /28 | 255.255.255.240 | 14 |
| /29 | 255.255.255.248 | 6 |
| /30 | 255.255.255.252 | 2 |

Private address ranges reserved by RFC 1918, widely used inside plants and control networks:

| Block | Range | Prefix |
| --- | --- | --- |
| Class A private | 10.0.0.0 to 10.255.255.255 | 10.0.0.0/8 |
| Class B private | 172.16.0.0 to 172.31.255.255 | 172.16.0.0/12 |
| Class C private | 192.168.0.0 to 192.168.255.255 | 192.168.0.0/16 |

```python
import ipaddress

net = ipaddress.ip_network("192.168.10.0/26")
print(f"network:    {net.network_address}")
print(f"netmask:    {net.netmask}")
print(f"broadcast:  {net.broadcast_address}")
print(f"usable:     {net.num_addresses - 2}")
hosts = list(net.hosts())
print(f"first host: {hosts[0]}")
print(f"last host:  {hosts[-1]}")

a = ipaddress.ip_address("192.168.10.70")
print(f"{a} in {net}? {a in net}")
```

**Output**



```
network:    192.168.10.0
netmask:    255.255.255.192
broadcast:  192.168.10.63
usable:     62
first host: 192.168.10.1
last host:  192.168.10.62
192.168.10.70 in 192.168.10.0/26? False
```

#### Routing Decision

A host decides whether a destination is local by applying its subnet mask. If the destination is on the same subnet, the host resolves the destination MAC with ARP and sends directly. If not, it sends the packet to its **default gateway** (a router).

```python
import ipaddress

def next_hop(src_ip, mask_prefix, dst_ip, gateway):
    net = ipaddress.ip_network(f"{src_ip}/{mask_prefix}", strict=False)
    if ipaddress.ip_address(dst_ip) in net:
        return f"direct (ARP for {dst_ip})"
    return f"via gateway {gateway} (ARP for {gateway})"

print(next_hop("192.168.10.10", 24, "192.168.10.20", "192.168.10.1"))
print(next_hop("192.168.10.10", 24, "10.5.0.7", "192.168.10.1"))
```

**Output**



```
direct (ARP for 192.168.10.20)
via gateway 192.168.10.1 (ARP for 192.168.10.1)
```

#### Fragmentation and MTU

If a packet exceeds the MTU of an outgoing link, IPv4 routers may fragment it unless the DF flag is set, in which case they drop it and return an ICMP "Fragmentation Needed" message. Path MTU Discovery uses that message to find the smallest MTU along a path. IPv6 does not allow router fragmentation; only the source host may fragment. Fragmentation adds latency and loss sensitivity, so industrial designs generally keep control messages well under the MTU. [Inference] Small, frequent control messages generally benefit more from staying unfragmented than large, infrequent transfers do, though the practical impact depends on the network.

#### ICMP

ICMP (RFC 792) carries diagnostic and error messages between hosts and routers.

| Type | Meaning | Common Use |
| --- | --- | --- |
| 0 | Echo Reply | `ping` response |
| 3 | Destination Unreachable | Port/host/network unreachable, fragmentation needed |
| 8 | Echo Request | `ping` |
| 11 | Time Exceeded | `traceroute` (TTL expiry) |

#### IPv6 Overview

IPv6 (RFC 8200) uses 128-bit addresses, a simplified fixed 40-byte base header, no header checksum, no router fragmentation, and extension headers for optional features. Addresses are written as eight groups of four hexadecimal digits, with consecutive all-zero groups compressible once using `::`. Link-local addresses (`fe80::/10`) are automatically configured on every IPv6 interface. Adoption in industrial networks varies by vendor support. [Unverified] Support for IPv6 in a given PLC, drive, or gateway depends on the specific model and firmware version.

### Transport Layer

The Transport layer provides **end-to-end communication between processes** on different hosts. It uses **port numbers** (16 bits, range 0 to 65,535) to multiplex many conversations over one IP address. A conversation is identified by the five-tuple: protocol, source IP, source port, destination IP, destination port.

| Port Range | Name | Use |
| --- | --- | --- |
| 0 to 1023 | Well-known (system) | Assigned services (for example, HTTP 80, HTTPS 443, SSH 22) |
| 1024 to 49151 | Registered | Vendor and application services |
| 49152 to 65535 | Dynamic / ephemeral | Client-side temporary ports (this is the IANA-suggested range; operating systems may use different ranges) |

#### TCP (Transmission Control Protocol)

TCP (RFC 9293, which consolidates and obsoletes RFC 793) provides a **reliable, ordered, connection-oriented byte stream**.

| Feature | Description |
| --- | --- |
| Connection establishment | Three-way handshake (SYN, SYN-ACK, ACK) |
| Reliability | Sequence numbers, acknowledgments, retransmission on timeout |
| Ordering | Receiver reorders segments using sequence numbers |
| Flow control | Receiver advertises a window size to limit sender rate |
| Congestion control | Sender adapts rate to network conditions (for example, slow start, congestion avoidance) |
| Connection termination | FIN/ACK exchange, or RST for abrupt close |
| Stream semantics | No message boundaries; the application must frame its own messages |

The **no message boundary** property matters in industrial code: a single `send()` of a Modbus request is not guaranteed to arrive in a single `recv()`, and multiple messages may arrive concatenated. Applications must read using the protocol's own length fields (for example, the MBAP `Length` field).

```mermaid
sequenceDiagram
    participant C as Client (SCADA)
    participant S as Server (PLC, port 502)
    C->>S: SYN (seq = x)
    S->>C: SYN-ACK (seq = y, ack = x+1)
    C->>S: ACK (ack = y+1)
    Note over C,S: Connection established
    C->>S: Modbus request (TCP payload)
    S->>C: ACK + Modbus response
    C->>S: FIN
    S->>C: ACK + FIN
    C->>S: ACK
    Note over C,S: Connection closed
```

**Example: Reading exactly N bytes from a TCP stream**

```python
import socket

def recv_exact(sock, n):
    buf = bytearray()
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("peer closed connection mid-message")
        buf.extend(chunk)
    return bytes(buf)

def read_modbus_tcp_response(sock):
    header = recv_exact(sock, 7)                 # MBAP header
    length = int.from_bytes(header[4:6], "big")  # bytes after this field, includes unit ID
    pdu = recv_exact(sock, length - 1)           # unit ID already consumed inside header
    return header, pdu
```

This pattern reads the fixed-size header first, uses its length field to determine how many further bytes to read, and tolerates the stream being split or coalesced arbitrarily.

#### TCP Timing and Determinism Concerns

TCP's reliability mechanisms trade timing predictability for delivery guarantees. A lost segment triggers retransmission after a timeout, which can add delay of many milliseconds to seconds depending on the implementation and configuration. Nagle's algorithm and delayed acknowledgments can also add latency for small messages. Industrial stacks commonly disable Nagle's algorithm on control connections:

```python
import socket

s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)   # disable Nagle's algorithm
s.settimeout(2.0)                                         # bound blocking time
```

[Unverified] The magnitude of latency added by Nagle's algorithm or delayed ACK interaction varies by operating system and traffic pattern and should be measured on the actual system.

#### UDP (User Datagram Protocol)

UDP (RFC 768) provides a **connectionless, unreliable, message-oriented** service with minimal overhead: an 8-byte header (source port, destination port, length, checksum). It offers no retransmission, ordering, or congestion control, but it preserves message boundaries and supports **broadcast and multicast**.

| Property | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented | Connectionless |
| Reliability | Guaranteed delivery, retransmission | Best effort, no retransmission |
| Ordering | Ordered | Not ordered |
| Message boundaries | None (byte stream) | Preserved (datagrams) |
| Header size | 20 bytes minimum | 8 bytes |
| Multicast/broadcast | No | Yes |
| Typical industrial use | Configuration, diagnostics, Modbus TCP, OPC UA, MQTT | Cyclic I/O, discovery, time sync, real-time data (EtherNet/IP implicit messaging, PROFINET DCP, SNMP) |

**Key Points**

- Cyclic control data that is refreshed every few milliseconds typically prefers UDP, because a late retransmitted value is worse than simply waiting for the next cycle's fresh value.
- Applications built on UDP must implement any reliability, ordering, or duplicate detection they need themselves.
- EtherNet/IP uses TCP port 44818 for explicit (configuration/diagnostic) messaging and UDP port 2222 for implicit (cyclic I/O) messaging. [Confirmed] These are the IANA-registered and ODVA-specified ports.

```python
import socket

# Minimal UDP sender and receiver on the local host
rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
rx.bind(("127.0.0.1", 0))
port = rx.getsockname()[1]
rx.settimeout(1.0)

tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
tx.sendto(b"\x01\x02\x03\x04", ("127.0.0.1", port))

data, addr = rx.recvfrom(1024)
print(f"received {len(data)} bytes: {data.hex(' ').upper()}")
```

**Output**



```
received 4 bytes: 01 02 03 04
```

#### Other Transport Protocols

- **SCTP** (RFC 9260): message-oriented reliable transport with multi-homing, used in telecom signaling; rare in factory automation.
- **QUIC** (RFC 9000): UDP-based encrypted transport used by HTTP/3; not common in field-level industrial devices. [Inference] Adoption in industrial contexts is likely to grow first at the IT/OT boundary (cloud gateways and dashboards) rather than at the device level.

### Application Layer

The Application layer holds the protocols that carry application semantics. In the TCP/IP model it also absorbs functions OSI assigns to the Session and Presentation layers.

| Protocol | Transport | Default Port | Industrial Role |
| --- | --- | --- | --- |
| Modbus TCP | TCP | 502 | Register-based read/write between SCADA/HMI and PLCs, meters, drives |
| EtherNet/IP (explicit) | TCP | 44818 | CIP configuration and diagnostics |
| EtherNet/IP (implicit I/O) | UDP | 2222 | Cyclic I/O data |
| OPC UA (binary) | TCP | 4840 | Vendor-neutral data access, information models |
| MQTT | TCP | 1883 (8883 with TLS) | Lightweight publish/subscribe to brokers and cloud |
| HTTP / HTTPS | TCP | 80 / 443 | Device web interfaces, REST APIs |
| SNMP | UDP | 161 (queries), 162 (traps) | Network device monitoring |
| DNS | UDP/TCP | 53 | Name resolution |
| DHCP | UDP | 67 (server), 68 (client) | Automatic IP configuration |
| NTP | UDP | 123 | Clock synchronization |
| SSH | TCP | 22 | Secure remote administration |
| Syslog | UDP/TCP | 514 | Log forwarding |
| BACnet/IP | UDP | 47808 | Building automation |
| PROFINET DCP | Layer 2 (EtherType 0x8892) | n/a | Discovery/configuration; not carried over IP |

PROFINET's real-time cyclic traffic (RT) is carried directly in Ethernet frames using EtherType `0x8892`, bypassing IP and the Transport layer to reduce latency and jitter. It illustrates that industrial protocols do not always traverse the full TCP/IP stack. [Confirmed] PROFINET RT and IRT frames use EtherType 0x8892; non-real-time PROFINET services can use standard UDP/IP.

**Example: A minimal Modbus TCP client**

```python
import socket
import struct

def modbus_read_holding(host, unit_id, start, count, port=502, timeout=2.0):
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        pdu = struct.pack(">BHH", 0x03, start, count)
        mbap = struct.pack(">HHHB", 1, 0, len(pdu) + 1, unit_id)
        s.sendall(mbap + pdu)

        def recv_exact(n):
            buf = bytearray()
            while len(buf) < n:
                chunk = s.recv(n - len(buf))
                if not chunk:
                    raise ConnectionError("connection closed")
                buf.extend(chunk)
            return bytes(buf)

        header = recv_exact(7)
        length = int.from_bytes(header[4:6], "big")
        body = recv_exact(length - 1)
        if body[0] & 0x80:
            raise RuntimeError(f"Modbus exception code {body[1]:#04x}")
        byte_count = body[1]
        regs = struct.unpack(f">{byte_count // 2}H", body[2:2 + byte_count])
        return list(regs)

# Example usage (requires a reachable Modbus TCP server):
# print(modbus_read_holding("192.168.10.20", unit_id=1, start=0, count=2))
```

**Output**



```
[123, 456]
```

The output above is illustrative and depends entirely on the responding device's register contents. The function returns a list of unsigned 16-bit register values.

### Addressing Summary Across Layers

| Layer | Identifier | Scope | Example |
| --- | --- | --- | --- |
| Application | Resource name / object ID | Process-level | `plc-line1.plant.local`, OPC UA NodeId |
| Transport | Port number | Process on a host | TCP 502 |
| Internet | IP address | Host on an internetwork | 192.168.10.20 |
| Link | MAC address | Interface on a local segment | 00:0E:8C:AA:BB:20 |

A message reaches a specific process by resolving a name to an IP address (DNS or static configuration), the IP address to a next-hop MAC address (ARP or NDP), and delivering to the destination port.

### Supporting Services

#### DHCP

DHCP (RFC 2131) automatically assigns IP address, subnet mask, gateway, and DNS servers using a four-step exchange: Discover, Offer, Request, Acknowledge (DORA). Industrial networks often use **static addressing** or **DHCP reservations** for controllers and field devices so addresses remain stable, and some fieldbus environments assign device identity and addresses through their own discovery protocols (for example, PROFINET DCP).

#### DNS

DNS (RFC 1034 and RFC 1035) resolves hostnames to IP addresses. Control networks commonly avoid depending on DNS for real-time control paths, since a DNS outage would otherwise degrade communication between devices that could simply use fixed IP addresses. [Inference] Reducing runtime dependencies on shared IT services in the control path generally improves availability, though the trade-off is more manual address management.

#### NAT and Firewalls

**Network Address Translation** rewrites addresses (and often ports) as packets cross a boundary, letting private RFC 1918 networks reach outside networks. **Firewalls** filter traffic by address, port, protocol, and connection state. In industrial practice, firewalls implement segmentation between zones (see the Purdue-model and IEC 62443 zone-and-conduit concepts).

### Industrial Considerations

Standard TCP/IP was designed for best-effort data transfer, not for hard real-time control. Industrial adaptations address this gap in several ways.

| Concern | Challenge in Standard TCP/IP | Common Industrial Approach |
| --- | --- | --- |
| **Determinism** | Variable queuing delay and retransmission timing | Dedicated control VLANs, QoS prioritization, cyclic UDP, Layer 2 real-time protocols (PROFINET RT/IRT, EtherCAT), Time-Sensitive Networking (IEEE 802.1) |
| **Latency and jitter** | Shared media, congestion, buffering | Switched full-duplex Ethernet, traffic classification via DSCP or 802.1p priority |
| **Redundancy** | Convergence times of spanning tree can be long | Ring protocols (MRP, DLR, HSR, PRP) with fast recovery |
| **Multicast** | Cyclic producer-consumer traffic replicated to many consumers | IGMP snooping to prevent multicast flooding |
| **Time synchronization** | NTP accuracy is typically insufficient for motion or sequence-of-events | IEEE 1588 PTP hardware timestamping |
| **Security** | Many industrial protocols lack authentication and encryption | Segmentation, firewalls, TLS-based variants (OPC UA security, MQTT over TLS, CIP Security), IEC 62443 practices |
| **Long device lifecycles** | Devices run legacy stacks for decades | Network isolation, gateways, and compensating controls |

**Key Points**

- **Modbus TCP** has no authentication or encryption in its base specification; anyone who can reach TCP port 502 can typically read and write registers. [Confirmed] This is a documented property of the base protocol.
- **Multicast** in EtherNet/IP implicit messaging can flood a network if switches lack IGMP snooping or multicast filtering.
- Priority marking works only if every hop honors it. A single unmanaged switch in the path removes the benefit.

### Diagnostics and Troubleshooting by Layer

A layer-by-layer approach isolates faults efficiently. Working from the bottom up avoids chasing application symptoms caused by a cable fault.

| Layer | Typical Faults | Tools and Checks |
| --- | --- | --- |
| **Link (physical)** | Bad cable, connector, duplex or speed mismatch, EMI, port down | Link LEDs, cable tester, switch port counters (CRC errors, collisions, drops) |
| **Link (data link)** | VLAN mismatch, MAC table issues, loops and broadcast storms, ARP problems | `arp -a`, switch MAC table, spanning tree status, packet capture |
| **Internet** | Wrong IP, wrong subnet mask, missing default gateway, routing errors, duplicate IP | `ip addr`, `ip route`, `ping`, `traceroute` |
| **Transport** | Port blocked by firewall, service not listening, connection refused or timeout, retransmissions | `ss -tan`, `nc -zv host port`, packet capture (look for SYN with no reply, RST) |
| **Application** | Wrong unit ID, wrong register address, exception responses, misinterpreted data type | Protocol analyzer with dissectors, vendor diagnostic tools |

**Example: A bottom-up connectivity check**

```bash
# 1. Link/Internet: is the interface up and addressed correctly?
ip addr show eth0

# 2. Internet: is the target reachable, and via which route?
ip route get 192.168.10.20
ping -c 3 192.168.10.20

# 3. Link: was the MAC resolved?
ip neigh show 192.168.10.20

# 4. Transport: is the Modbus TCP port open?
nc -zv 192.168.10.20 502

# 5. Capture the exchange for inspection
sudo tcpdump -i eth0 -nn host 192.168.10.20 and port 502 -w modbus.pcap
```

Wireshark can open `modbus.pcap` and decode the Modbus dissector fields, TCP retransmissions, and connection state. Interpreting `nc -zv` output: a success message means the port accepted a TCP connection; "Connection refused" means the host answered but nothing listens on that port; a timeout typically means packets are being dropped, commonly by a firewall or a routing fault. [Unverified] Exact message wording varies by `nc` implementation.

```mermaid
flowchart TD
    S["Communication fault"] --> L1{"Link up and no CRC errors?"}
    L1 -- No --> F1["Check cable, port, duplex, EMI"]
    L1 -- Yes --> L2{"Correct VLAN and ARP resolves?"}
    L2 -- No --> F2["Check VLAN config, MAC table, loops"]
    L2 -- Yes --> L3{"IP, mask, gateway correct and ping works?"}
    L3 -- No --> F3["Check addressing and routing"]
    L3 -- Yes --> L4{"TCP/UDP port reachable?"}
    L4 -- No --> F4["Check firewall, service state, port number"]
    L4 -- Yes --> L5{"Application response valid?"}
    L5 -- No --> F5["Check unit ID, addresses, data types, exceptions"]
    L5 -- Yes --> OK["Path healthy: investigate application logic"]
```

### Security Across the Layers

| Layer | Threat Examples | Representative Controls |
| --- | --- | --- |
| Link | MAC flooding, ARP spoofing, VLAN hopping, rogue devices | Port security, Dynamic ARP Inspection, IEEE 802.1X, disabling unused ports, VLAN hardening |
| Internet | IP spoofing, unauthorized routing, reconnaissance | Access control lists, firewalls, ingress/egress filtering, IPsec where supported |
| Transport | SYN floods, port scanning, unauthorized connections | Stateful firewalls, rate limiting, closing unused services |
| Application | Unauthenticated commands, malformed messages, credential theft | Protocol-level security (OPC UA security modes, TLS, CIP Security), authentication, input validation, least privilege |

The layered structure supports **defense in depth**: controls at each layer compensate for the weaknesses of others. Because many legacy industrial protocols carry no built-in security, network-level segmentation and access control frequently supply the primary protection.

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "TCP is always better because it is reliable" | Reliability costs timing predictability; cyclic real-time data often prefers UDP or Layer 2 protocols |
| "An IP address identifies a device" | It identifies an interface at a point in a network; a device may have several, and addresses can change |
| "Ping works, so the application must work" | ICMP reachability proves only Internet-layer connectivity, not that the application port is open or the service is healthy |
| "One `send()` equals one `recv()` over TCP" | TCP is a byte stream with no message boundaries; applications must frame messages |
| "Industrial Ethernet is ordinary Ethernet" | It uses the same physical and frame formats but often adds prioritization, timing, and redundancy mechanisms |
| "Private IP addresses are secure" | RFC 1918 addressing does not provide security; reachability and access control do |

### Conclusion

The TCP/IP model organizes network communication into Link, Internet, Transport, and Application layers, with each layer adding its own header through encapsulation and communicating with its peer on the remote system. The Link layer delivers frames on a local segment, the Internet layer routes packets between networks, the Transport layer connects processes through ports with either reliable (TCP) or lightweight (UDP) semantics, and the Application layer carries protocol-specific meaning such as Modbus, CIP, OPC UA, or MQTT. In industrial settings the same model applies, but designers layer on segmentation, prioritization, redundancy, time synchronization, and security to compensate for the best-effort nature of standard IP networking. A layer-aware mental model makes both design and fault isolation systematic.

**Related Topics**

- OSI Reference Model layer functions and mapping to TCP/IP
- Ethernet frame structure, switching, VLANs (IEEE 802.1Q), and spanning tree
- IPv4 subnetting, CIDR, VLSM, and routing fundamentals
- IPv6 addressing, Neighbor Discovery, and dual-stack operation
- TCP mechanics: handshake, windowing, congestion control, and retransmission timers
- UDP multicast and IGMP snooping for producer-consumer industrial traffic
- Modbus TCP, EtherNet/IP, and OPC UA protocol structure
- Quality of Service: DSCP, 802.1p priority, and queue scheduling
- Time-Sensitive Networking (IEEE 802.1) and deterministic Ethernet
- Network segmentation and IEC 62443 zones and conduits
- Packet capture and analysis with Wireshark and tcpdump
- Network redundancy protocols (RSTP, MRP, DLR, PRP, HSR)
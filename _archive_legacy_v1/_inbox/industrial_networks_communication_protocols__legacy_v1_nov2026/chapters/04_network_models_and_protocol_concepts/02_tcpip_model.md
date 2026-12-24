## TCP/IP Model


### Overview and Purpose

The **TCP/IP model** (also called the **Internet protocol suite** or the **DoD model**) is a layered architecture describing how data moves across interconnected networks. Unlike the OSI reference model, which was designed as a conceptual framework before its protocols existed, the TCP/IP model was derived from working protocol implementations developed for ARPANET and standardized through the **IETF** (Internet Engineering Task Force) via the **RFC** (Request for Comments) series.

Key foundational documents include:

| Document | Subject |
| --- | --- |
| RFC 1122 | Requirements for Internet Hosts: Communication Layers (defines the four-layer model) |
| RFC 1123 | Requirements for Internet Hosts: Application and Support |
| RFC 791 | Internet Protocol (IPv4) |
| RFC 8200 | Internet Protocol, Version 6 (IPv6) |
| RFC 793 / RFC 9293 | Transmission Control Protocol (RFC 9293 is the current consolidated specification) |
| RFC 768 | User Datagram Protocol |
| RFC 826 | Address Resolution Protocol |
| RFC 792 | Internet Control Message Protocol (ICMPv4) |

In industrial networks, the TCP/IP model is the practical foundation for nearly all **industrial Ethernet** protocols that use IP, including Modbus TCP, EtherNet/IP, OPC UA, MQTT, IEC 60870-5-104, DNP3 over IP, and BACnet/IP. It also underpins plant-wide IT/OT integration, remote access, historian connectivity, and cloud gateways.

**Key Points**

- TCP/IP is an implemented protocol suite first and a model second. Layers are defined by the protocols that occupy them.
- Its design philosophy is end-to-end: the network core forwards packets with minimal intelligence, and endpoints handle reliability and application behavior.
- Industrial systems adopt TCP/IP for interoperability and cost, but must add measures for determinism, redundancy, and security that the base suite does not provide.

### Layered Architecture

RFC 1122 defines four layers. Many textbooks split the lowest layer into Physical and Data Link, producing a five-layer teaching model. Both views are in common use.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-label="TCP/IP Model layers (svg_diagram)">
<title>TCP/IP Model layers (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">TCP/IP Model Layers (svg_diagram)</text>
<text x="130" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Layer</text>
<text x="315" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">PDU</text>
<text x="575" y="58" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Protocols and industrial examples</text>
<rect x="20" y="70" width="220" height="70" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="250" y="70" width="130" height="70" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="390" y="70" width="370" height="70" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="35" y="110" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">4 Application</text>
<text x="315" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Message / Data</text>
<text x="402" y="102" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">HTTP, DNS, NTP, SNMP, MQTT, OPC UA,</text>
<text x="402" y="120" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Modbus TCP, CIP, DNP3, IEC 104</text>
<rect x="20" y="150" width="220" height="70" rx="6" fill="#dcfce7" stroke="#334155" />
<rect x="250" y="150" width="130" height="70" rx="6" fill="#dcfce7" stroke="#334155" />
<rect x="390" y="150" width="370" height="70" rx="6" fill="#dcfce7" stroke="#334155" />
<text x="35" y="190" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">3 Transport</text>
<text x="315" y="182" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Segment (TCP)</text>
<text x="315" y="200" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Datagram (UDP)</text>
<text x="402" y="190" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">TCP, UDP, SCTP, QUIC (over UDP)</text>
<rect x="20" y="230" width="220" height="70" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="250" y="230" width="130" height="70" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="390" y="230" width="370" height="70" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="35" y="270" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">2 Internet</text>
<text x="315" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Packet</text>
<text x="402" y="262" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">IPv4, IPv6, ICMP, IGMP, IPsec,</text>
<text x="402" y="280" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">routing (OSPF, BGP)</text>
<rect x="20" y="310" width="220" height="70" rx="6" fill="#fee2e2" stroke="#334155" />
<rect x="250" y="310" width="130" height="70" rx="6" fill="#fee2e2" stroke="#334155" />
<rect x="390" y="310" width="370" height="70" rx="6" fill="#fee2e2" stroke="#334155" />
<text x="35" y="350" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">1 Link (Network Access)</text>
<text x="315" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Frame / Bit</text>
<text x="402" y="342" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Ethernet, Wi-Fi, ARP, PPP, VLAN,</text>
<text x="402" y="360" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">RS-485 serial links, 10BASE-T1L</text>
<text x="390" y="406" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Each layer encapsulates the PDU of the layer above</text>
</svg>

#### Mapping to OSI

| TCP/IP layer | OSI layers | Primary function |
| --- | --- | --- |
| Application | 7 (Application), 6 (Presentation), 5 (Session) | Application semantics, data encoding, session handling |
| Transport | 4 (Transport) | End-to-end delivery between processes |
| Internet | 3 (Network) | Logical addressing and routing across networks |
| Link | 2 (Data Link), 1 (Physical) | Delivery over a single network segment |

**Key Points**

- The TCP/IP model has no separate Session or Presentation layers. Those functions are implemented inside application protocols or libraries (for example, TLS and OPC UA SecureChannel).
- The mapping is approximate. Some protocols (ARP, TLS, MPLS, VPN tunnels) do not fit a single layer cleanly, and authors classify them differently.

### Layer 1: Link Layer

**Function:** The Link layer moves packets between devices on the same physical network (a link or broadcast domain). It covers framing, physical addressing, media access, and the transmission medium. RFC 1122 treats it as the interface to whatever network technology is in use, which is why IP runs over Ethernet, Wi-Fi, serial lines, cellular links, and others.

#### Ethernet Frame (Ethernet II)

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Preamble + SFD | 8 | Synchronization (not part of the frame proper) |
| Destination MAC | 6 | Receiver hardware address |
| Source MAC | 6 | Sender hardware address |
| 802.1Q tag (optional) | 4 | VLAN ID and priority (PCP) |
| EtherType | 2 | Upper-layer protocol (0x0800 IPv4, 0x86DD IPv6, 0x0806 ARP) |
| Payload | 46 to 1500 | Packet (padded to 46 bytes minimum) |
| FCS | 4 | CRC-32 error detection |

The standard Ethernet **MTU** (maximum transmission unit) is 1500 bytes of payload. The minimum frame is 64 bytes and the maximum untagged frame is 1518 bytes.

#### Address Resolution

**ARP** (Address Resolution Protocol) maps an IPv4 address to a MAC address on the local segment. IPv6 uses **Neighbor Discovery** (ICMPv6) for the same purpose.

```mermaid
sequenceDiagram
    participant A as Host A 192.168.1.100
    participant S as Ethernet segment
    participant B as PLC 192.168.1.10
    A->>S: ARP Request (broadcast): Who has 192.168.1.10?
    S->>B: Delivered to all hosts
    B->>A: ARP Reply (unicast): 192.168.1.10 is at 00:11:22:33:44:55
    Note over A: Caches mapping in ARP table
    A->>B: IP packet in Ethernet frame to 00:11:22:33:44:55
```

#### Industrial Link Layer Considerations

- **VLANs (IEEE 802.1Q)** segment traffic into separate broadcast domains per cell, function, or security zone.
- **Priority tagging (IEEE 802.1p)** marks frames for queuing preference.
- **Redundancy:** RSTP (relatively slow convergence), MRP (IEC 62439-2), DLR (ODVA), PRP and HSR (IEC 62439-3).
- **Time-Sensitive Networking (TSN)** adds time synchronization (802.1AS), scheduled traffic (802.1Qbv), and frame preemption (802.1Qbu/802.3br).
- **Physical media:** Cat5e/Cat6 copper, fiber, M12 connectors, and Single Pair Ethernet (IEEE 802.3cg, 10BASE-T1L) for field devices.
- **Serial links:** Point-to-point serial lines can carry IP using PPP or SLIP, though this is increasingly rare.

**Key Points**

- ARP is broadcast-based and unauthenticated, so it is a known spoofing target. Dynamic ARP Inspection and port security mitigate this on managed switches.
- The Link layer has local significance only. MAC addresses are rewritten at every router hop.

### Layer 2: Internet Layer

**Function:** The Internet layer provides logical addressing and best-effort, connectionless packet delivery across multiple networks. IP does not guarantee delivery, ordering, or duplicate suppression.

#### IPv4

##### Header Structure

| Field | Size | Purpose |
| --- | --- | --- |
| Version | 4 bits | 4 |
| IHL | 4 bits | Header length in 32-bit words (minimum 5) |
| DSCP / ECN | 6 + 2 bits | Quality of service marking and congestion notification |
| Total Length | 16 bits | Header plus data in bytes |
| Identification | 16 bits | Fragment grouping |
| Flags / Fragment Offset | 3 + 13 bits | Fragmentation control (DF, MF) |
| TTL | 8 bits | Hop limit, decremented by each router |
| Protocol | 8 bits | Upper-layer protocol (1 ICMP, 2 IGMP, 6 TCP, 17 UDP, 50 ESP, 89 OSPF) |
| Header Checksum | 16 bits | Header integrity only |
| Source Address | 32 bits | Sender |
| Destination Address | 32 bits | Receiver |
| Options | variable | Rarely used |

The minimum IPv4 header is 20 bytes.

##### Addressing and Subnetting

An IPv4 address is 32 bits, written in dotted decimal. A **subnet mask** or **CIDR prefix length** separates the network portion from the host portion.

For a prefix length $n$, the number of addresses in the subnet is:

$$N_{addresses} = 2^{32 - n}$$

and the number of usable host addresses (excluding the network and broadcast addresses, for $n \le 30$) is:

$$N_{hosts} = 2^{32 - n} - 2$$

| CIDR | Subnet mask | Usable hosts | Typical industrial use |
| --- | --- | --- | --- |
| /24 | 255.255.255.0 | 254 | Machine cell or small plant area |
| /25 | 255.255.255.128 | 126 | Subdivided cell network |
| /26 | 255.255.255.192 | 62 | Production line |
| /28 | 255.255.255.240 | 14 | Small I/O or drive group |
| /30 | 255.255.255.252 | 2 | Point-to-point router links |

**Private address ranges (RFC 1918):**

| Range | CIDR | Typical use |
| --- | --- | --- |
| 10.0.0.0 to 10.255.255.255 | 10.0.0.0/8 | Large plants and enterprises |
| 172.16.0.0 to 172.31.255.255 | 172.16.0.0/12 | Medium networks |
| 192.168.0.0 to 192.168.255.255 | 192.168.0.0/16 | Machine and small networks |

**Example**

```python
import ipaddress

net = ipaddress.ip_network("192.168.10.0/26")
print("Network    :", net.network_address)
print("Netmask    :", net.netmask)
print("Broadcast  :", net.broadcast_address)
print("Hosts      :", net.num_addresses - 2)
print("First host :", next(net.hosts()))
print("Last host  :", list(net.hosts())[-1])

plc = ipaddress.ip_address("192.168.10.20")
print("PLC in net :", plc in net)
```

**Output**



```
Network    : 192.168.10.0
Netmask    : 255.255.255.192
Broadcast  : 192.168.10.63
Hosts      : 62
First host : 192.168.10.1
Last host  : 192.168.10.62
PLC in net : True
```

#### IPv6

IPv6 uses 128-bit addresses and a simplified fixed 40-byte header. Routers do not fragment packets, so the source performs Path MTU Discovery. Routing and address resolution use ICMPv6 (Neighbor Discovery, Router Advertisement). Address autoconfiguration (SLAAC) is available.

| Feature | IPv4 | IPv6 |
| --- | --- | --- |
| Address size | 32 bits | 128 bits |
| Header | 20 bytes minimum, variable | 40 bytes, fixed |
| Broadcast | Yes | No (multicast and anycast used) |
| Address resolution | ARP | Neighbor Discovery (ICMPv6) |
| Fragmentation | Source and routers | Source only |
| IPsec | Optional | Supported in the architecture (not mandatory to use) |

Industrial adoption of IPv6 is growing but IPv4 remains dominant in plant floor networks. Many embedded devices support only IPv4 [Inference: support varies widely by vendor and firmware, so consult device documentation].

#### Routing

A router selects the next hop by **longest-prefix match** against its routing table. Routes are configured statically or learned through protocols such as OSPF, BGP, and RIP. Industrial cell routers commonly use static routes, and larger plants use OSPF.

```mermaid
flowchart LR
    H1["Engineering PC 10.1.1.50/24"] --> R1["Router R1"]
    R1 -- "10.0.0.0/30" --> R2["Router R2"]
    R2 --> PLC["PLC 192.168.20.10/24"]
    R1 -. "Routing table: 192.168.20.0/24 via 10.0.0.2" .-> R2
```

#### ICMP and IGMP

| Protocol | Function | Examples |
| --- | --- | --- |
| ICMP (RFC 792) | Diagnostics and error reporting | Echo Request/Reply (ping), Destination Unreachable, Time Exceeded (traceroute) |
| IGMP (RFC 3376 for IGMPv3) | Multicast group membership | Host joins a multicast group; switches use IGMP snooping to limit flooding |

#### Industrial Relevance

- **NAT:** Machine builders often use 1:1 NAT so identical machine networks can be replicated without IP conflicts.
- **Multicast:** EtherNet/IP implicit I/O commonly uses IP multicast. An IGMP querier and IGMP snooping prevent multicast from flooding every port.
- **QoS:** DSCP values mark time-critical IP traffic for prioritization.
- **Security:** IPsec provides authentication and encryption at this layer, and firewalls and ACLs enforce zone conduits.
- **Non-IP real-time protocols:** PROFINET RT, EtherCAT (native), and IEC 61850 GOOSE do not use IP, so they sit beside the TCP/IP stack on the same Ethernet link and are not routable by standard routers.

**Key Points**

- IP is connectionless and unreliable by design. Reliability is the responsibility of the Transport layer or the application.
- Each router hop adds latency and jitter, which matters for time-critical industrial traffic.
- Routers separate broadcast domains and are natural enforcement points for security zones.

### Layer 3: Transport Layer

**Function:** The Transport layer provides end-to-end communication between processes on different hosts. A **port number** (16 bits, 0 to 65535) identifies the application endpoint, and a **socket** is the combination of IP address and port. A connection is uniquely identified by the 5-tuple: protocol, source IP, source port, destination IP, destination port.

**Port ranges (IANA):**

| Range | Name |
| --- | --- |
| 0 to 1023 | System (well-known) ports |
| 1024 to 49151 | Registered ports |
| 49152 to 65535 | Dynamic (ephemeral) ports |

#### TCP (Transmission Control Protocol)

TCP provides a reliable, ordered, connection-oriented byte stream.

##### TCP Header

| Field | Size | Purpose |
| --- | --- | --- |
| Source Port / Destination Port | 16 bits each | Process endpoints |
| Sequence Number | 32 bits | Position of first data byte in the stream |
| Acknowledgment Number | 32 bits | Next byte expected |
| Data Offset | 4 bits | Header length (minimum 5 words) |
| Flags | 9 bits | NS, CWR, ECE, URG, ACK, PSH, RST, SYN, FIN |
| Window Size | 16 bits | Receive buffer space advertised (flow control) |
| Checksum | 16 bits | Header, data, and pseudo-header integrity |
| Urgent Pointer | 16 bits | Rarely used |
| Options | variable | MSS, window scale, SACK, timestamps |

The minimum TCP header is 20 bytes.

##### Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as Client (SCADA)
    participant S as Server (PLC port 502)
    C->>S: SYN (seq=x)
    S->>C: SYN-ACK (seq=y, ack=x+1)
    C->>S: ACK (ack=y+1)
    Note over C,S: Connection established
    C->>S: Data (Modbus request)
    S->>C: ACK + Data (Modbus response)
    C->>S: FIN
    S->>C: ACK
    S->>C: FIN
    C->>S: ACK
    Note over C,S: Connection closed
```

##### TCP Mechanisms

| Mechanism | Description |
| --- | --- |
| Three-way handshake | SYN, SYN-ACK, ACK establish sequence numbers |
| Acknowledgment and retransmission | Lost segments are retransmitted after a timeout or after duplicate ACKs |
| Flow control | The receiver's advertised window limits unacknowledged data in flight |
| Congestion control | Algorithms such as slow start and congestion avoidance (for example, CUBIC, Reno) adapt the sending rate |
| Segmentation | Data is split to fit the **MSS** (maximum segment size) |
| Keepalive | Optional probes detect dead peers (default idle time is often long, such as hours) |

The MSS is derived from the path MTU. For standard Ethernet with minimum-size IPv4 and TCP headers:

$$MSS = MTU - 20_{IP} - 20_{TCP} = 1500 - 40 = 1460\ \text{bytes}$$

##### Throughput Limit from the Window

For a window size $W$ (bytes) and round-trip time $RTT$ (seconds), the maximum TCP throughput without loss is bounded by:

$$Throughput_{max} \le \frac{W}{RTT}$$

For a 64 KiB window ($W = 65535$ bytes) and a 50 ms round-trip time:

$$Throughput_{max} \le \frac{65535 \times 8}{0.050} \approx 10.5\ \text{Mbit/s}$$

This explains why remote-site telemetry over high-latency links needs window scaling (RFC 7323) or protocols designed for such conditions.

#### UDP (User Datagram Protocol)

UDP provides a connectionless, unreliable datagram service with an 8-byte header (source port, destination port, length, checksum). It adds no handshake, retransmission, ordering, or congestion control.

| Feature | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented | Connectionless |
| Reliability | ACKs and retransmission | None |
| Ordering | Guaranteed | Not guaranteed |
| Header | 20 bytes minimum | 8 bytes |
| Flow/congestion control | Yes | No |
| Multicast/broadcast | No | Yes |
| Industrial examples | Modbus TCP, EtherNet/IP explicit, OPC UA binary, MQTT, IEC 60870-5-104 | EtherNet/IP implicit I/O, PROFINET RPC, BACnet/IP, OPC UA PubSub, NTP, SNMP |

**Why cyclic I/O uses UDP:** Retransmitting an old process value is wasteful, since the next cycle supersedes it. UDP also supports multicast, which allows one producer to feed several consumers.

#### Well-Known Industrial Ports

| Port | Protocol |
| --- | --- |
| TCP 502 | Modbus TCP |
| TCP 802 | Modbus/TCP Security (TLS) |
| TCP 102 | ISO-on-TCP (RFC 1006): Siemens S7comm, IEC 61850 MMS |
| TCP/UDP 44818 | EtherNet/IP explicit messaging |
| UDP 2222 | EtherNet/IP implicit I/O |
| TCP 4840 | OPC UA binary (opc.tcp) |
| TCP 1883 / 8883 | MQTT / MQTT over TLS |
| TCP/UDP 20000 | DNP3 |
| TCP 2404 | IEC 60870-5-104 |
| UDP 47808 | BACnet/IP |
| UDP 161 / 162 | SNMP / SNMP traps |
| UDP 123 | NTP |
| UDP 319 / 320 | IEEE 1588 PTP over IP |

#### Practical Considerations for Industrial Use

- **Nagle's algorithm and delayed ACKs** can add noticeable latency to small request/response exchanges. Industrial clients often set `TCP_NODELAY`. Effects depend on the operating system and stack.
- **Connection limits:** Embedded devices commonly support only a limited number of simultaneous TCP connections [Inference: the limit varies by device and firmware, so consult the datasheet].
- **Timeouts:** Default TCP retransmission timers are usually far longer than process timing requirements, so applications add their own watchdogs.
- **Half-open connections:** After a cable pull or power loss, TCP may not notice for a long time unless keepalives or application heartbeats are used.

**Key Points**

- TCP trades latency and jitter for reliability. UDP trades reliability for low overhead and multicast.
- A PLC that stops answering on TCP 502 may be blocked by a firewall, out of connections, or have its service disabled.
- Port numbers are conventions. Devices can be configured to use other ports.

### Layer 4: Application Layer

**Function:** The Application layer contains the protocols that applications use directly. It also absorbs the OSI Session and Presentation functions: dialog management, data encoding, serialization, compression, and encryption.

#### Core Infrastructure Protocols

| Protocol | Transport | Function |
| --- | --- | --- |
| DHCP | UDP 67/68 | Automatic IP configuration |
| DNS | UDP/TCP 53 | Name to IP address resolution |
| NTP / SNTP | UDP 123 | Clock synchronization (millisecond-level accuracy typical on LANs) |
| SNMP | UDP 161/162 | Device monitoring and management |
| HTTP / HTTPS | TCP 80 / 443 | Web interfaces, REST APIs |
| SSH | TCP 22 | Secure remote administration |
| Syslog | UDP 514 (and TCP/TLS variants) | Event logging |
| FTP / SFTP | TCP 21 / 22 | File transfer |
| TLS | Above TCP | Encryption and authentication for other protocols |

#### Industrial Application Protocols

| Protocol | Style | Notes |
| --- | --- | --- |
| Modbus TCP | Client/server (master/slave) | Function codes over TCP 502 with an MBAP header |
| EtherNet/IP (CIP) | Client/server and producer/consumer | Explicit messaging over TCP, implicit I/O over UDP |
| OPC UA | Client/server and publish/subscribe | Information model, security, sessions |
| MQTT / Sparkplug B | Publish/subscribe via broker | IIoT and cloud integration |
| IEC 60870-5-104 | Master/outstation | Utility telemetry and SCADA |
| DNP3 | Master/outstation | Utility and water SCADA |
| IEC 61850 MMS | Client/server | Substation automation |
| BACnet/IP | Client/server | Building automation |
| PROFINET (non-RT portion) | Client/server | DCE/RPC over UDP for configuration and acyclic data |

#### Data Representation Example

Application protocols define how values are encoded. Modbus sends each 16-bit register most-significant byte first, but does not standardize how a 32-bit value spans two registers, so devices differ.

**Example**

```python
import struct

value = 123.45
raw = struct.pack(">f", value)           # IEEE 754 float32, big-endian
print("Bytes (ABCD):", raw.hex(" "))

regs = struct.unpack(">HH", raw)
print("Registers    :", [hex(r) for r in regs])

abcd = struct.unpack(">f", struct.pack(">HH", regs[0], regs[1]))[0]
cdab = struct.unpack(">f", struct.pack(">HH", regs[1], regs[0]))[0]
print("ABCD decode  :", abcd)
print("CDAB decode  :", cdab)
```

**Output**



```
Bytes (ABCD): 42 f6 e6 66
Registers    : ['0x42f6', '0xe666']
ABCD decode  : 123.44999694824219
CDAB decode  : (a large negative number on the order of -1e23)
```

**Key Points**

- Application-layer protocols define semantics, data models, and often their own session and security behavior.
- Many legacy industrial protocols carry no authentication or encryption at this layer, so protection must come from lower-layer and perimeter controls.
- Gateways that translate protocols (for example, Modbus to OPC UA) operate here and must map types, units, scaling, and quality information.

### Encapsulation and Decapsulation

As data descends the stack, each layer prepends its own header (Ethernet also appends a trailer). On receipt, each layer strips its header and passes the payload upward.

$$PDU_N = PCI_N + SDU_N$$

Here $PCI$ is protocol control information (headers or trailers) and the $SDU$ is the data received from the layer above.

```mermaid
flowchart TD
    A["Application: Modbus PDU + MBAP header (12 bytes)"] --> B["Transport: TCP header 20 bytes + data"]
    B --> C["Internet: IPv4 header 20 bytes + segment"]
    C --> D["Link: Ethernet header 14 bytes + packet + FCS 4 bytes"]
    D --> E["Physical: bits on the wire"]
```

#### Worked Example: Overhead of a Modbus TCP Read

A "Read Holding Registers" request for 2 registers (12 bytes of application data: 7-byte MBAP header plus 5-byte PDU) carries the following overhead:

| Layer | Header/trailer bytes |
| --- | --- |
| Ethernet header + FCS | 14 + 4 = 18 |
| IPv4 | 20 |
| TCP | 20 |
| Application (MBAP + PDU) | 12 |
| **Total frame** | **70** |

With 8 bytes of preamble and a 12-byte interframe gap, the wire occupancy is 90 bytes. At 100 Mbit/s, the serialization time is:

$$t_{ser} = \frac{8 \times 90}{100 \times 10^{6}} = 7.2\ \mu s$$

The application payload ratio is $12 / 90 \approx 13\%$, so header overhead dominates small industrial messages.

#### Encapsulation in Code

**Example**

```python
import socket
import struct


def build_modbus_read(tid, unit, start, qty):
    """Application layer: MBAP header + Read Holding Registers PDU."""
    pdu = struct.pack(">BHH", 0x03, start, qty)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    return mbap + pdu


def recv_exact(sock, n):
    """Transport layer: TCP is a byte stream, so read exactly n bytes."""
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("Peer closed the connection")
        buf += chunk
    return buf


def read_registers(host, port=502, unit=1, start=0, qty=2, timeout=2.0):
    request = build_modbus_read(1, unit, start, qty)
    # Link and Internet layers are handled by the operating system.
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        s.sendall(request)
        mbap = recv_exact(s, 7)
        _, _, length, _ = struct.unpack(">HHHB", mbap)
        pdu = recv_exact(s, length - 1)
    if pdu[0] & 0x80:
        raise RuntimeError(f"Modbus exception {pdu[1]:#04x}")
    count = pdu[1]
    return struct.unpack(f">{count // 2}H", pdu[2:2 + count])


if __name__ == "__main__":
    print("Request:", build_modbus_read(1, 1, 0, 2).hex(" "))
```

**Output**



```
Request: 00 01 00 00 00 06 01 03 00 00 00 02
```

### Socket Programming Basics

A socket is the programming interface between an application and the Transport layer. The operating system implements the lower layers.

**Example: TCP echo server and client**

```python
import socket
import threading
import time


def server(port=5020):
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as srv:
        srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        srv.bind(("127.0.0.1", port))
        srv.listen(1)
        conn, addr = srv.accept()
        with conn:
            data = conn.recv(1024)
            conn.sendall(b"ACK:" + data)


def client(port=5020):
    with socket.create_connection(("127.0.0.1", port), timeout=2) as c:
        c.sendall(b"temp=21.5")
        print("Reply:", c.recv(1024).decode())


t = threading.Thread(target=server, daemon=True)
t.start()
time.sleep(0.2)   # allow the server to start listening
client()
```

**Output**



```
Reply: ACK:temp=21.5
```

**Example: UDP datagram exchange**

```python
import socket

rx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
rx.bind(("127.0.0.1", 5021))
rx.settimeout(2)

tx = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
tx.sendto(b"cyclic-data", ("127.0.0.1", 5021))

data, addr = rx.recvfrom(1024)
print("Received:", data.decode(), "from", addr[0])
rx.close()
tx.close()
```

**Output**



```
Received: cyclic-data from 127.0.0.1
```

Note that TCP preserves no message boundaries, so a single `recv()` may return part of a message or several messages joined together. Protocols therefore use length fields (such as the MBAP Length) to frame messages.

### TCP/IP Model vs. OSI Model

| Aspect | TCP/IP model | OSI model |
| --- | --- | --- |
| Layers | 4 (or 5 in teaching variants) | 7 |
| Origin | Derived from deployed protocols (IETF RFCs) | Designed as a reference framework (ISO/IEC 7498-1) |
| Session/Presentation | Absorbed into Application | Separate layers |
| Strictness | Pragmatic, layer violations common | Formal service definitions per layer |
| Routing/addressing | Internet layer | Network layer |
| Role today | Basis of real implementations | Vocabulary for teaching, troubleshooting, and fieldbus standards |

### Industrial Use of the TCP/IP Stack

#### Protocol Stack Placement

| Protocol | Application | Transport | Internet | Link |
| --- | --- | --- | --- | --- |
| Modbus TCP | Modbus + MBAP | TCP 502 | IPv4 | Ethernet |
| EtherNet/IP explicit | CIP | TCP 44818 | IPv4 | Ethernet |
| EtherNet/IP implicit | CIP I/O | UDP 2222 (often multicast) | IPv4 | Ethernet |
| OPC UA Client/Server | UA services + SecureChannel | TCP 4840 | IPv4/IPv6 | Ethernet |
| OPC UA PubSub (UDP) | UADP | UDP | IPv4/IPv6 multicast | Ethernet |
| MQTT | MQTT | TCP 1883/8883 | IPv4/IPv6 | Ethernet/Wi-Fi/cellular |
| IEC 60870-5-104 | APCI/ASDU | TCP 2404 | IPv4 | Ethernet |
| BACnet/IP | BVLC + BACnet | UDP 47808 | IPv4 | Ethernet |

#### Protocols That Bypass IP

| Protocol | Link-layer mapping | Routable? |
| --- | --- | --- |
| PROFINET RT / IRT | EtherType 0x8892 | No |
| EtherCAT (native) | EtherType 0x88A4 | No (UDP encapsulation variant exists) |
| IEC 61850 GOOSE / SV | EtherType 0x88B8 / 0x88BA | No (R-GOOSE and R-SV in IEC 61850-90-5 are routable) |
| Ethernet POWERLINK | EtherType 0x88AB | No |
| SERCOS III | EtherType 0x88CD | No |

These protocols skip the Internet and Transport layers to reduce latency and jitter, at the cost of confinement to a single Layer 2 domain.

#### Real-Time Limitations and Mitigations

Standard TCP/IP over Ethernet is not deterministic because of queuing delay, retransmissions, and shared buffers. Common mitigations are:

- Full-duplex switched Ethernet (no CSMA/CD collisions in practice).
- VLAN priority tagging (IEEE 802.1p) and DSCP marking.
- IGMP snooping with a querier for multicast control.
- Bandwidth and traffic shaping at switches.
- Time-Sensitive Networking for scheduled, bounded-latency delivery.
- Dedicated real-time protocols below the IP layer.

Typical TCP polling cycles fall in the tens to hundreds of milliseconds, while specialized real-time Ethernet reaches sub-millisecond cycles. Actual figures depend on hardware, configuration, and load, so verify against vendor documentation.

### Security Across the TCP/IP Layers

| Layer | Threats | Controls |
| --- | --- | --- |
| Link | MAC flooding, ARP spoofing, VLAN hopping, rogue devices | Port security, IEEE 802.1X, MACsec (IEEE 802.1AE), Dynamic ARP Inspection, VLAN segmentation, storm control |
| Internet | IP spoofing, unauthorized routing, reconnaissance, ICMP abuse | ACLs, firewalls, IPsec, segmentation, anti-spoofing filters |
| Transport | Port scanning, SYN floods, connection exhaustion | Stateful firewalls, port allow-lists, SYN cookies, rate limiting |
| Application | Unauthorized commands, malformed messages, eavesdropping, replay | TLS/DTLS, OPC UA SecureChannel, MQTT over TLS, Modbus/TCP Security, CIP Security, role-based access, deep packet inspection with function-code allow-listing |

**IEC 62443** organizes industrial security around **zones** (assets with common security requirements) and **conduits** (controlled communication paths between zones). Conduits are typically enforced with Internet- and Transport-layer firewalls and, where needed, application-layer inspection.

**Key Points**

- Modbus TCP, DNP3 (without Secure Authentication), and classic EtherNet/IP carry no built-in authentication or encryption. Network segmentation and firewalls are the primary protection.
- Defense in depth applies controls at several layers rather than relying on one.
- The Purdue Model is a hierarchy of plant functions (Levels 0 to 5), not a communication layering model, although it is commonly drawn alongside TCP/IP network and security diagrams.

### Troubleshooting with the TCP/IP Model

A **bottom-up** approach verifies each layer before the next, because a lower-layer fault breaks everything above it.

```mermaid
flowchart TD
    S["Symptom: cannot reach device"] --> L1{"Link: cable, link LED, VLAN, duplex OK?"}
    L1 -- No --> F1["Fix cabling, switch port, VLAN, speed and duplex"]
    L1 -- Yes --> L2{"Internet: IP, mask, gateway correct and ping works?"}
    L2 -- No --> F2["Fix addressing, routes, ICMP and firewall rules"]
    L2 -- Yes --> L3{"Transport: port reachable?"}
    L3 -- No --> F3["Check service state, firewall, connection limit"]
    L3 -- Yes --> L4{"Application: valid request and response?"}
    L4 -- No --> F4["Check unit ID, addresses, function codes, security, encoding"]
    L4 -- Yes --> OK["Issue is in application logic or configuration"]
```

**Example: Diagnostic commands**

```bash
# Link layer: interface state and ARP cache
ip link show
ip neigh show

# Internet layer: addressing, reachability, and path
ip addr show
ping -c 4 192.168.1.10
traceroute 192.168.1.10          # or: tracepath 192.168.1.10
ip route show

# Transport layer: port reachability and socket state
nc -vz 192.168.1.10 502
ss -tan state established '( dport = :502 )'

# Application layer: capture and inspect traffic
tcpdump -i eth0 -nn 'tcp port 502'
```

Command names, options, and output vary by operating system and tool version.

**Useful Wireshark display filters:**

| Filter | Purpose |
| --- | --- |
| `arp` | ARP requests and replies |
| `icmp` | Ping and ICMP errors |
| `tcp.flags.syn == 1 && tcp.flags.ack == 0` | New TCP connection attempts |
| `tcp.analysis.retransmission` | TCP retransmissions |
| `tcp.analysis.zero_window` | Receiver buffer exhaustion |
| `tcp.port == 502` / `modbus` | Modbus TCP traffic |
| `enip` / `cip` | EtherNet/IP and CIP |
| `udp.port == 2222` | EtherNet/IP implicit I/O |
| `igmp` | Multicast group membership |

**Typical symptoms by layer:**

| Symptom | Likely layer |
| --- | --- |
| No link light, CRC/FCS errors, duplex mismatch, broadcast storm | Link |
| Duplicate IP, wrong subnet mask or gateway, ping fails across subnets, TTL expired | Internet |
| Connection refused, timeout, resets (RST), connection limit reached, retransmissions | Transport |
| Modbus exception 0x02 (Illegal Data Address), session or certificate errors, wrong scaling or word order | Application |

### Practical Design Guidelines

1. **Plan an IP addressing scheme.** Allocate a subnet per cell or function, document it, and reserve ranges for device classes. Prefer static addresses or DHCP reservations for controllers and I/O.
2. **Segment with VLANs and routers.** Keep broadcast domains small, and place firewalls at zone boundaries.
3. **Match transport to traffic type.** Use TCP for configuration and request/response exchanges, and UDP (often multicast) for cyclic data.
4. **Control multicast.** Enable IGMP snooping with a querier wherever multicast I/O is used.
5. **Size timeouts and watchdogs deliberately.** Do not rely on TCP defaults to detect lost devices.
6. **Synchronize time.** Use NTP, or PTP (IEEE 1588) where sub-millisecond accuracy is needed, so logs and event sequences align.
7. **Secure each layer.** Apply 802.1X and port security, ACLs and firewalls, TLS where the protocol supports it, and disable unused services.
8. **Measure.** Validate throughput and latency by packet capture rather than assuming nominal link speed.

**Conclusion**

The TCP/IP model organizes network communication into Link, Internet, Transport, and Application layers, each defined by the protocols that implement it. Ethernet and ARP deliver frames within a segment, IP routes packets across networks, TCP and UDP deliver data between processes, and application protocols provide the semantics that industrial systems use, such as Modbus TCP, EtherNet/IP, OPC UA, and MQTT. Its end-to-end, best-effort design gives industrial networks broad interoperability but leaves determinism, redundancy, and security to be added through VLANs, QoS, TSN, real-time Layer 2 protocols, and layered defenses. Understanding which layer each protocol occupies explains its routability, latency, security posture, and integration requirements.

**Related Topics**

- OSI Seven Layer Model
- Encapsulation, Segmentation, and Multiplexing
- IPv4 Addressing, Subnetting, and CIDR
- IPv6 Addressing and Transition Mechanisms
- TCP Congestion Control and Flow Control
- UDP, Multicast, and IGMP in Industrial Networks
- Industrial Ethernet Protocols (Modbus TCP, EtherNet/IP, PROFINET, EtherCAT)
- Time-Sensitive Networking (TSN) Standards
- Network Redundancy Protocols (RSTP, MRP, DLR, PRP, HSR)
- OPC UA and MQTT Architecture
- IEC 62443 Zones and Conduits
- Packet Capture and Protocol Analysis with Wireshark
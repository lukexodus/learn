## OSI and TCP/IP Models


### Overview

A **network reference model** is a layered abstraction that divides the work of communication into well-defined functional layers. Each layer offers services to the layer above it, relies on services from the layer below it, and communicates with the matching layer on the remote device through a defined protocol. Layering lets engineers reason about, design, test, and troubleshoot complex networks one piece at a time.

Two models dominate networking practice:

| Model | Origin | Layers | Primary Use |
| --- | --- | --- | --- |
| **OSI (Open Systems Interconnection) reference model** | ISO/IEC 7498-1 (also ITU-T X.200) | 7 | Teaching, troubleshooting vocabulary, protocol classification |
| **TCP/IP model** (Internet protocol suite, also called the DoD model) | Developed through ARPANET research, documented in IETF RFCs (for example RFC 1122 and RFC 1123) | 4 (sometimes taught as 5) | The model that real Internet and Ethernet-based industrial protocols implement |

For PLC and industrial automation work, these models explain how a controller's I/O data, a SCADA poll, an engineering software download, and a cloud telemetry message travel through the same physical cabling while using very different protocols. Industrial protocols such as EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, and OPC UA each occupy different positions in these stacks.

**Refresher: Ethernet.** Ethernet (IEEE 802.3) is a family of wired networking technologies that defines the physical medium and the frame format used to carry data between devices on a local network. Most modern industrial networks use it as their physical and data link foundation.

**Refresher: protocol.** A protocol is a formal set of rules that defines message formats, sequencing, error handling, and timing for communication between two or more devices.

**Key Points**

- The OSI model is a conceptual reference. The TCP/IP model describes the protocols actually deployed.
- Layers are numbered from the bottom (Layer 1, physical) to the top (Layer 7, application). Troubleshooting commonly proceeds from Layer 1 upward.
- Many industrial protocols do not map cleanly onto a single layer. Real-time protocols such as PROFINET RT and EtherCAT bypass parts of the TCP/IP stack to achieve deterministic timing.
- Behavior of specific products and protocol implementations varies by vendor, firmware, and configuration. Verify against the relevant documentation.

### Why Layered Models Matter

| Benefit | Explanation |
| --- | --- |
| Modularity | A layer can be replaced (for example copper Ethernet swapped for fiber) without redesigning the layers above |
| Interoperability | Devices from different vendors communicate because each layer follows published standards |
| Divide-and-conquer troubleshooting | A fault can be isolated to a layer: cable, addressing, routing, session, or application |
| Common vocabulary | Terms such as "Layer 2 switch" and "Layer 3 routing" are understood universally |
| Protocol design clarity | Each protocol has a bounded responsibility, which limits complexity |
| Standardization | Standards bodies can develop and revise layers independently |

### The OSI Reference Model

#### Seven-Layer Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" role="img" aria-labelledby="osi_title">
<title id="osi_title">OSI Seven-Layer Model with Industrial Examples (svg_diagram)</title>
<rect x="0" y="0" width="900" height="560" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">OSI Seven-Layer Model with Industrial Examples (svg_diagram)</text>
<text x="60" y="56" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Layer</text>
<text x="330" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Name and function</text>
<text x="690" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#333333">Industrial examples</text>
<rect x="40" y="66" width="80" height="58" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="80" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0d3c75">7</text>
<rect x="120" y="66" width="420" height="58" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="330" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d3c75">Application</text>
<text x="330" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0d3c75">Network services for applications</text>
<rect x="540" y="66" width="320" height="58" fill="#ffffff" stroke="#1565c0" stroke-width="1.5" />
<text x="700" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">OPC UA, Modbus, CIP, HTTP, MQTT</text>
<rect x="40" y="124" width="80" height="58" fill="#e8eaf6" stroke="#3949ab" stroke-width="1.5" />
<text x="80" y="159" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a237e">6</text>
<rect x="120" y="124" width="420" height="58" fill="#e8eaf6" stroke="#3949ab" stroke-width="1.5" />
<text x="330" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a237e">Presentation</text>
<text x="330" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a237e">Data format, encoding, encryption</text>
<rect x="540" y="124" width="320" height="58" fill="#ffffff" stroke="#3949ab" stroke-width="1.5" />
<text x="700" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TLS, data type encoding, XML, JSON</text>
<rect x="40" y="182" width="80" height="58" fill="#ede7f6" stroke="#5e35b1" stroke-width="1.5" />
<text x="80" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#311b92">5</text>
<rect x="120" y="182" width="420" height="58" fill="#ede7f6" stroke="#5e35b1" stroke-width="1.5" />
<text x="330" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#311b92">Session</text>
<text x="330" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#311b92">Dialog setup, control, teardown</text>
<rect x="540" y="182" width="320" height="58" fill="#ffffff" stroke="#5e35b1" stroke-width="1.5" />
<text x="700" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CIP connections, OPC UA sessions</text>
<rect x="40" y="240" width="80" height="58" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="80" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1b4d1f">4</text>
<rect x="120" y="240" width="420" height="58" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="330" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b4d1f">Transport</text>
<text x="330" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b4d1f">End-to-end delivery, ports, reliability</text>
<rect x="540" y="240" width="320" height="58" fill="#ffffff" stroke="#2e7d32" stroke-width="1.5" />
<text x="700" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TCP, UDP</text>
<rect x="40" y="298" width="80" height="58" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="80" y="333" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#5a4300">3</text>
<rect x="120" y="298" width="420" height="58" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="330" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a4300">Network</text>
<text x="330" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a4300">Logical addressing and routing</text>
<rect x="540" y="298" width="320" height="58" fill="#ffffff" stroke="#f9a825" stroke-width="1.5" />
<text x="700" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">IPv4, IPv6, ICMP, IGMP</text>
<rect x="40" y="356" width="80" height="58" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="80" y="391" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#5a2d00">2</text>
<rect x="120" y="356" width="420" height="58" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="330" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a2d00">Data Link</text>
<text x="330" y="399" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d00">Frames, MAC addressing, local delivery</text>
<rect x="540" y="356" width="320" height="58" fill="#ffffff" stroke="#ef6c00" stroke-width="1.5" />
<text x="700" y="390" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Ethernet MAC, VLAN, PROFINET RT, EtherCAT</text>
<rect x="40" y="414" width="80" height="58" fill="#ffccbc" stroke="#d84315" stroke-width="1.5" />
<text x="80" y="449" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#5a1a00">1</text>
<rect x="120" y="414" width="420" height="58" fill="#ffccbc" stroke="#d84315" stroke-width="1.5" />
<text x="330" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a1a00">Physical</text>
<text x="330" y="457" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a1a00">Bits on the medium: signals, cables, connectors</text>
<rect x="540" y="414" width="320" height="58" fill="#ffffff" stroke="#d84315" stroke-width="1.5" />
<text x="700" y="448" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">100BASE-TX, 1000BASE-T, fiber, M12 connectors</text>
<text x="450" y="505" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Data units: Layer 7 to 5 = data, Layer 4 = segment or datagram,</text>
<text x="450" y="523" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Layer 3 = packet, Layer 2 = frame, Layer 1 = bits</text>
</svg>

| Layer | Name | Primary Function | Protocol Data Unit (PDU) | Addressing | Typical Devices |
| --- | --- | --- | --- | --- | --- |
| 7 | Application | Interface between network services and the application process | Data | Service or resource names | Gateways, application servers |
| 6 | Presentation | Data representation, serialization, compression, encryption | Data | None | Software libraries |
| 5 | Session | Establishing, maintaining, and terminating dialogs | Data | None | Software libraries |
| 4 | Transport | End-to-end delivery, segmentation, flow control, reliability, multiplexing by port | Segment (TCP) or datagram (UDP) | Port numbers | Firewalls (stateful), load balancers |
| 3 | Network | Logical addressing, routing between networks, fragmentation | Packet | IP address | Routers, Layer 3 switches |
| 2 | Data Link | Framing, physical (MAC) addressing, error detection, medium access | Frame | MAC address | Switches, bridges, network interface cards |
| 1 | Physical | Transmission of raw bits, voltage levels, connectors, media | Bit | None | Cables, hubs, repeaters, transceivers, media converters |

A common memory aid for the layers from 7 down to 1 is "All People Seem To Need Data Processing". From 1 up to 7 it is "Please Do Not Throw Sausage Pizza Away".

#### Layer 1: Physical

The Physical layer transmits unstructured bit streams over a medium. It defines electrical, optical, and mechanical characteristics.

| Topic | Details |
| --- | --- |
| Media | Twisted pair copper, multimode and single-mode fiber, wireless radio |
| Signaling | Line coding, voltage levels, optical wavelengths |
| Connectors | RJ45, M12 (D-coded and X-coded variants), SC, LC |
| Topology support | Point to point, bus, star, ring (physical layout) |
| Industrial concerns | Shielding, grounding, noise immunity, ingress protection, temperature range, vibration |
| Common standards | IEEE 802.3 physical specifications (for example 100BASE-TX, 1000BASE-T, 100BASE-FX), TIA/EIA-568 cabling, RS-485 for serial fieldbuses |

**Troubleshooting at Layer 1:** link light off, wrong cable category, excessive length (copper Ethernet segments are specified to a maximum of 100 m for the standard twisted pair variants), damaged connectors, electromagnetic interference, grounding loops, and duplex or speed mismatches caused by failed autonegotiation.

#### Layer 2: Data Link

The Data Link layer provides node-to-node delivery within one network segment. IEEE splits it into two sublayers:

| Sublayer | Role |
| --- | --- |
| LLC (Logical Link Control, IEEE 802.2) | Interface to the network layer, protocol multiplexing |
| MAC (Media Access Control) | Medium access, framing, MAC addressing |

**Refresher: MAC address.** A Media Access Control address is a 48-bit hardware identifier written as six hexadecimal bytes (for example `00:1B:1B:AA:BB:CC`). The first three bytes form the Organizationally Unique Identifier (OUI) assigned to the manufacturer.

**Ethernet II frame structure**

| Field | Size (bytes) | Purpose |
| --- | --- | --- |
| Preamble and Start Frame Delimiter | 8 | Receiver synchronization (not counted in the frame size) |
| Destination MAC | 6 | Target hardware address |
| Source MAC | 6 | Sender hardware address |
| EtherType (or length) | 2 | Identifies the payload protocol (for example `0x0800` for IPv4, `0x86DD` for IPv6, `0x0806` for ARP, `0x8892` for PROFINET, `0x88A4` for EtherCAT) |
| Payload | 46 to 1500 | Upper-layer data (padded if shorter than 46) |
| Frame Check Sequence (FCS) | 4 | CRC-32 error detection |

The minimum Ethernet frame size is 64 bytes and the standard maximum is 1518 bytes (1522 with one 802.1Q VLAN tag), both counted from the destination MAC through the FCS.

**802.1Q VLAN tag.** A Virtual LAN tag inserts 4 bytes after the source MAC address. It carries a 12-bit VLAN ID (values 1 to 4094 are usable) and a 3-bit Priority Code Point (PCP) used for Quality of Service (802.1p).

Key Layer 2 functions:

- **Switching:** a switch learns source MAC addresses and builds a MAC address table, then forwards frames only to the port where the destination was learned. Unknown unicast, broadcast, and multicast frames are flooded.
- **Collision handling:** half-duplex Ethernet used CSMA/CD (Carrier Sense Multiple Access with Collision Detection). Modern full-duplex switched Ethernet has no collisions.
- **Redundancy protocols:** Spanning Tree (STP, RSTP) prevents loops. Industrial rings often use MRP (Media Redundancy Protocol), DLR (Device Level Ring), or HSR/PRP for faster recovery. Support depends on the device and protocol family.
- **Segmentation:** VLANs divide one physical switch into several logical Layer 2 domains.

#### Layer 3: Network

The Network layer moves packets between different networks using logical addresses and routing.

**IPv4 addressing basics**

An IPv4 address is 32 bits, written as four decimal octets (for example `192.168.10.25`). A subnet mask (or CIDR prefix length) separates the network portion from the host portion.

For a prefix length of $n$ bits, the number of usable host addresses in a subnet is:

$$N_{hosts} = 2^{(32-n)} - 2$$

The two subtracted addresses are the network address (all host bits 0) and the broadcast address (all host bits 1).

**Example:** For `192.168.10.0/24`: $N_{hosts} = 2^{8} - 2 = 254$. The usable range is `192.168.10.1` to `192.168.10.254`, with broadcast address `192.168.10.255`.

**Example:** For `10.0.5.64/26`: $N_{hosts} = 2^{6} - 2 = 62$. The subnet mask is `255.255.255.192`, the usable range is `10.0.5.65` to `10.0.5.126`, and the broadcast address is `10.0.5.127`.

| Prefix | Subnet Mask | Usable Hosts |
| --- | --- | --- |
| /30 | 255.255.255.252 | 2 |
| /29 | 255.255.255.248 | 6 |
| /28 | 255.255.255.240 | 14 |
| /27 | 255.255.255.224 | 30 |
| /26 | 255.255.255.192 | 62 |
| /25 | 255.255.255.128 | 126 |
| /24 | 255.255.255.0 | 254 |
| /23 | 255.255.254.0 | 510 |
| /16 | 255.255.0.0 | 65534 |

**Private IPv4 ranges (RFC 1918)**

| Range | CIDR |
| --- | --- |
| 10.0.0.0 to 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 to 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 to 192.168.255.255 | 192.168.0.0/16 |

Private ranges are not routed on the public Internet and are the usual choice for control networks.

**IPv4 header (minimum 20 bytes) key fields**

| Field | Purpose |
| --- | --- |
| Version | Set to 4 |
| IHL | Header length |
| DSCP/ECN | Quality of service marking and congestion notification |
| Total Length | Header plus data length |
| Identification, Flags, Fragment Offset | Fragmentation control |
| TTL | Hop limit, decremented by each router, prevents endless loops |
| Protocol | Upper-layer protocol (6 = TCP, 17 = UDP, 1 = ICMP, 2 = IGMP) |
| Header Checksum | Header error detection |
| Source and Destination Address | 32-bit addresses |

**IPv6** uses 128-bit addresses (for example `2001:db8::1`), a simplified fixed 40-byte header, and no in-network fragmentation by routers. Adoption in control networks is growing but IPv4 remains dominant in plant floors [Inference: varies by industry and region].

**Related Layer 3 protocols**

| Protocol | Function |
| --- | --- |
| ICMP | Diagnostics and error reporting (ping, traceroute use it) |
| ARP | Resolves an IPv4 address to a MAC address on the local segment (often placed between Layer 2 and 3) |
| IGMP | Group membership management for IP multicast, used by EtherNet/IP implicit I/O and some other multicast applications |
| Routing protocols (OSPF, BGP, static routes) | Exchange or configure paths between networks |

**Routing decision:** a host compares the destination address to its own subnet. If it is local, the host resolves the destination MAC with ARP and sends the frame directly. If it is remote, the host sends the frame to its **default gateway** (a router), which forwards the packet toward the destination.

#### Layer 4: Transport

The Transport layer provides process-to-process communication using port numbers. The two main protocols are TCP and UDP.

| Feature | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (three-way handshake) | Connectionless |
| Reliability | Acknowledgments, retransmission, ordering | None built in (the application handles it if needed) |
| Flow control | Sliding window | None |
| Congestion control | Yes | None |
| Header size | 20 bytes minimum | 8 bytes |
| Overhead and latency | Higher | Lower |
| Delivery model | Byte stream | Message datagrams |
| Multicast and broadcast | Not supported | Supported |
| Typical industrial use | Engineering downloads, Modbus TCP, EtherNet/IP explicit messaging, OPC UA binary, HTTP, FTP | EtherNet/IP implicit I/O, discovery, time protocols, SNMP, syslog |

**Port number ranges**

| Range | Name |
| --- | --- |
| 0 to 1023 | Well-known (system) ports |
| 1024 to 49151 | Registered ports |
| 49152 to 65535 | Dynamic (ephemeral) ports |

**Common industrial and supporting ports**

| Port | Transport | Service |
| --- | --- | --- |
| 502 | TCP | Modbus TCP |
| 44818 | TCP and UDP | EtherNet/IP explicit messaging (CIP) |
| 2222 | UDP | EtherNet/IP implicit I/O messaging |
| 4840 | TCP | OPC UA binary |
| 102 | TCP | ISO-on-TCP (RFC 1006), used by Siemens S7 communication |
| 34962 to 34964 | UDP | PROFINET (connection and RPC-related traffic) |
| 20000 | TCP | DNP3 |
| 1883 | TCP | MQTT |
| 8883 | TCP | MQTT over TLS |
| 80 and 443 | TCP | HTTP and HTTPS |
| 161 and 162 | UDP | SNMP |
| 123 | UDP | NTP |
| 53 | UDP and TCP | DNS |
| 22 | TCP | SSH |
| 67 and 68 | UDP | DHCP |

Port assignments come from registries such as the IANA Service Name and Transport Protocol Port Number Registry, and vendors may use additional ports. Confirm against current vendor documentation, particularly when writing firewall rules.

**TCP three-way handshake**

```mermaid
sequenceDiagram
    participant C as Client (HMI)
    participant S as Server (PLC)
    C->>S: SYN (seq = x)
    S->>C: SYN-ACK (seq = y, ack = x+1)
    C->>S: ACK (ack = y+1)
    Note over C,S: Connection established
    C->>S: Data (Modbus request)
    S->>C: ACK + Data (Modbus response)
    C->>S: FIN
    S->>C: FIN-ACK
    C->>S: ACK
```

**Key TCP concepts**

- **Sequence and acknowledgment numbers** track delivered bytes so lost segments can be retransmitted.
- **Window size** limits how much unacknowledged data the sender may transmit.
- **Maximum Segment Size (MSS)** is typically derived from the interface MTU. For standard Ethernet with a 1500-byte MTU, a typical MSS is $1500 - 20 - 20 = 1460$ bytes.
- **Retransmission timeouts** can cause large delays when packets are lost, which is why UDP is often preferred for cyclic real-time data.

**Refresher: MTU.** The Maximum Transmission Unit is the largest payload a link layer can carry in one frame. For standard Ethernet it is 1500 bytes.

#### Layers 5 to 7: Session, Presentation, Application

In the OSI model these three layers are separate. In practice, TCP/IP implementations merge them into one Application layer, and the functions are carried out inside application protocols and libraries.

| Layer | Function | Industrial Illustration |
| --- | --- | --- |
| Session (5) | Opening, maintaining, resynchronizing, and closing a dialog | CIP connection management, OPC UA secure channels and sessions, Modbus TCP connection handling by the application |
| Presentation (6) | Data encoding, byte order, character sets, serialization, compression, encryption | Big-endian versus little-endian register interpretation, OPC UA data type encoding, TLS record encryption, JSON or XML serialization |
| Application (7) | Protocol that the application uses directly | Modbus function codes, CIP services, OPC UA services, MQTT publish and subscribe, HTTP/REST, SNMP, FTP |

**Application-layer examples in PLC systems**

| Protocol | Typical Role |
| --- | --- |
| Modbus (TCP, RTU) | Simple register read and write between controllers, drives, meters, and SCADA |
| EtherNet/IP and CIP | Cyclic I/O, explicit messaging, and device configuration (ODVA standard) |
| PROFINET (RT and IRT) | Cyclic I/O and diagnostics (PI standard) |
| OPC UA | Platform-independent information modeling and secure data exchange |
| MQTT | Lightweight publish/subscribe transport for IIoT and cloud connectivity |
| HTTP/HTTPS and REST | Web diagnostics, configuration interfaces, and APIs |
| SNMP | Network device monitoring |
| FTP and SFTP | File transfer for recipes, logs, and firmware |
| DNS, DHCP, NTP | Name resolution, address assignment, and time synchronization |

### The TCP/IP Model

The TCP/IP model groups functionality into fewer layers and is defined by the protocols that make up the Internet protocol suite.

#### Four-Layer Structure

| TCP/IP Layer | Function | Example Protocols | PDU |
| --- | --- | --- | --- |
| **Application** | All application, presentation, and session functions | HTTP, FTP, DNS, DHCP, MQTT, Modbus TCP, CIP, OPC UA, SNMP | Message or data |
| **Transport** | Process-to-process delivery | TCP, UDP | Segment or datagram |
| **Internet** | Addressing and routing across networks | IPv4, IPv6, ICMP, IGMP, IPsec | Packet |
| **Network Access** (also Link) | Physical transmission and local delivery | Ethernet, Wi-Fi, PPP, ARP (commonly placed at the boundary) | Frame and bits |

Some textbooks split the Network Access layer into **Data Link** and **Physical** layers and call the result the **five-layer TCP/IP (hybrid) model**. This variant is widely used for teaching because it preserves the Layer 1 and Layer 2 distinction.

#### OSI to TCP/IP Mapping

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" role="img" aria-labelledby="map_title">
<title id="map_title">OSI to TCP/IP Layer Mapping (svg_diagram)</title>
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">OSI to TCP/IP Layer Mapping (svg_diagram)</text>
<text x="170" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">OSI model</text>
<text x="560" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">TCP/IP model</text>
<text x="760" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Examples</text>
<rect x="40" y="70" width="260" height="46" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="170" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0d3c75">7 Application</text>
<rect x="40" y="116" width="260" height="46" fill="#e8eaf6" stroke="#3949ab" stroke-width="1.5" />
<text x="170" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a237e">6 Presentation</text>
<rect x="40" y="162" width="260" height="46" fill="#ede7f6" stroke="#5e35b1" stroke-width="1.5" />
<text x="170" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#311b92">5 Session</text>
<rect x="400" y="70" width="320" height="138" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="560" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d3c75">Application</text>
<text x="560" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0d3c75">Modbus TCP, CIP, OPC UA, HTTP, MQTT</text>
<line x1="300" y1="93" x2="400" y2="120" stroke="#555555" stroke-width="1.2" />
<line x1="300" y1="139" x2="400" y2="139" stroke="#555555" stroke-width="1.2" />
<line x1="300" y1="185" x2="400" y2="158" stroke="#555555" stroke-width="1.2" />
<rect x="40" y="208" width="260" height="46" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="170" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1b4d1f">4 Transport</text>
<rect x="400" y="208" width="320" height="46" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="560" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b4d1f">Transport</text>
<text x="560" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b4d1f">TCP, UDP</text>
<line x1="300" y1="231" x2="400" y2="231" stroke="#555555" stroke-width="1.2" />
<rect x="40" y="254" width="260" height="46" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="170" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#5a4300">3 Network</text>
<rect x="400" y="254" width="320" height="46" fill="#fff8e1" stroke="#f9a825" stroke-width="2" />
<text x="560" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a4300">Internet</text>
<text x="560" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a4300">IPv4, IPv6, ICMP, IGMP</text>
<line x1="300" y1="277" x2="400" y2="277" stroke="#555555" stroke-width="1.2" />
<rect x="40" y="300" width="260" height="46" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="170" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#5a2d00">2 Data Link</text>
<rect x="40" y="346" width="260" height="46" fill="#ffccbc" stroke="#d84315" stroke-width="1.5" />
<text x="170" y="374" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#5a1a00">1 Physical</text>
<rect x="400" y="300" width="320" height="92" fill="#ffe0b2" stroke="#ef6c00" stroke-width="2" />
<text x="560" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a2d00">Network Access (Link)</text>
<text x="560" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#5a2d00">Ethernet, Wi-Fi, fiber, copper</text>
<line x1="300" y1="323" x2="400" y2="335" stroke="#555555" stroke-width="1.2" />
<line x1="300" y1="369" x2="400" y2="357" stroke="#555555" stroke-width="1.2" />
<text x="430" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Four-layer TCP/IP merges OSI layers 5 to 7 and OSI layers 1 and 2.</text>
<text x="430" y="450" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">The five-layer variant keeps Data Link and Physical separate.</text>
</svg>

| OSI Layers | TCP/IP (4-Layer) | TCP/IP (5-Layer Hybrid) |
| --- | --- | --- |
| 7 Application, 6 Presentation, 5 Session | Application | Application |
| 4 Transport | Transport | Transport |
| 3 Network | Internet | Network |
| 2 Data Link | Network Access | Data Link |
| 1 Physical | Network Access | Physical |

#### OSI versus TCP/IP Comparison

| Aspect | OSI Model | TCP/IP Model |
| --- | --- | --- |
| Layers | 7 | 4 (or 5) |
| Nature | Generic reference model, protocol independent | Protocol suite model, designed around specific protocols |
| Development approach | Model first, protocols later | Protocols first, model derived |
| Session and presentation | Separate layers | Folded into the Application layer |
| Strictness | Strict layer boundaries | Looser, with layer-crossing designs common |
| Connection-oriented and connectionless | Both at the network and transport layers | Connectionless at the Internet layer, both options at the Transport layer |
| Practical usage | Teaching, vocabulary, troubleshooting | Real-world Internet and industrial Ethernet implementations |
| Standards body | ISO/IEC and ITU-T | IETF |

### Encapsulation and Decapsulation

**Encapsulation** is the process by which each layer wraps the data from the layer above with its own header (and sometimes a trailer). **Decapsulation** is the reverse process at the receiver.

```mermaid
flowchart TD
    A["Application data: Modbus request PDU"] --> B["Transport: add TCP header to form a segment, destination port 502"]
    B --> C["Internet: add IP header to form a packet, destination IP address"]
    C --> D["Data Link: add Ethernet header and FCS trailer to form a frame, destination MAC"]
    D --> E["Physical: transmit as a bit stream"]
    E --> F["Receiver: decapsulates in reverse order, frame to packet to segment to data"]
```

**Example: Modbus TCP read of holding registers**

A SCADA station reads 10 holding registers from a PLC. The nesting of the headers is:

| Layer | Header or Content | Size (bytes) |
| --- | --- | --- |
| Ethernet header | Destination MAC, source MAC, EtherType | 14 |
| IPv4 header | Source and destination IP, protocol = 6 (TCP) | 20 |
| TCP header | Source port, destination port 502, flags, sequence numbers | 20 |
| MBAP header (Modbus Application Protocol header) | Transaction ID, protocol ID, length, unit ID | 7 |
| Modbus PDU | Function code `0x03`, start address (2 bytes), quantity (2 bytes) | 5 |
| Ethernet FCS | CRC-32 | 4 |

Total frame size for the request:

$$L_{frame} = 14 + 20 + 20 + 7 + 5 + 4 = 70\ \text{bytes}$$

The Ethernet minimum is 64 bytes, and 70 bytes exceeds it, so no padding is required. Only 5 of the 70 bytes are the actual Modbus request data, which illustrates the protocol overhead of layered communication.

#### Protocol Overhead and Efficiency

The payload efficiency of a transmission is:

$$\eta = \frac{L_{payload}}{L_{frame} + L_{preamble} + L_{IFG}}$$

where $L_{preamble}$ is 8 bytes (preamble plus start frame delimiter) and $L_{IFG}$ is the 12-byte Inter-Frame Gap required between Ethernet frames.

**Example:** For the 5-byte Modbus PDU above, $\eta = \dfrac{5}{70 + 8 + 12} = \dfrac{5}{90} \approx 0.056$, or about 5.6 percent. Small control messages are dominated by overhead. This is one reason industrial real-time protocols pack many I/O points into a single frame.

#### Transmission Time

The serialization delay of a frame on a link of bit rate $R$ is:

$$t_{ser} = \frac{8 L}{R}$$

where $L$ is the frame length in bytes (including preamble and gap if modeling the wire time).

**Example:** A 1518-byte frame on a 100 Mbit/s link:

$$t_{ser} = \frac{8 \times 1518}{100 \times 10^{6}} = 121.4\ \mu\text{s}$$

On a 1 Gbit/s link the same frame takes about $12.1\ \mu\text{s}$. This is why switch hops, frame sizes, and link speed influence achievable cycle times on industrial networks.

### Addressing at Each Layer

| Layer | Address Type | Scope | Example |
| --- | --- | --- | --- |
| Layer 2 | MAC address | Local segment (broadcast domain) | `00:1B:1B:AA:BB:CC` |
| Layer 3 | IP address | Network-wide, routable | `192.168.10.25` |
| Layer 4 | Port number | Application endpoint on a host | `502` |
| Layer 7 | Names and identifiers | Service-specific | Hostname `plc01.plant.local`, OPC UA NodeId, Modbus unit ID |

A complete communication endpoint is the combination of IP address, transport protocol, and port. This combination is called a **socket**.

#### ARP Resolution Example

```mermaid
sequenceDiagram
    participant H as HMI 192.168.10.10
    participant N as Network (broadcast domain)
    participant P as PLC 192.168.10.20
    H->>N: ARP request (broadcast): Who has 192.168.10.20?
    N->>P: Frame delivered to all ports
    P->>H: ARP reply (unicast): 192.168.10.20 is at MAC 00:1B:1B:AA:BB:CC
    Note over H: Cache IP to MAC mapping
    H->>P: Modbus TCP frame sent to learned MAC
```

ARP replies are cached for a limited time, and stale or duplicate entries can cause intermittent connectivity problems. Duplicate IP addresses on a control network are a classic cause of seemingly random communication faults.

### Industrial Protocols Across the Layers

Industrial Ethernet protocols differ in how much of the standard stack they use.

| Protocol | Layers Used | Notes |
| --- | --- | --- |
| Modbus TCP | Ethernet, IP, TCP (port 502), application PDU | Fully standard stack, non-deterministic |
| EtherNet/IP explicit messaging | Ethernet, IP, TCP (port 44818), CIP | Uses standard TCP for configuration and messaging |
| EtherNet/IP implicit I/O | Ethernet, IP, UDP (port 2222), CIP | Uses UDP, often with multicast, for cyclic I/O |
| PROFINET RT | Ethernet with its own EtherType (`0x8892`), bypasses IP and TCP for cyclic data | Layer 2 real-time frames, non-routable for cyclic data |
| PROFINET IRT | Ethernet with hardware-supported time-scheduled communication | Requires special hardware for isochronous operation |
| PROFINET non-real-time services | Standard UDP and IP for discovery, configuration, and acyclic communication | Uses the normal stack alongside real-time frames |
| EtherCAT | Ethernet frames with EtherType `0x88A4` processed on the fly by slave hardware | Layer 2 protocol, can optionally be tunneled over UDP for some uses |
| POWERLINK | Ethernet-based, uses its own EtherType and time-slot scheduling | Deterministic scheduling at Layer 2 |
| OPC UA client-server | Ethernet, IP, TCP (port 4840 by default), UA secure conversation | Application layer with built-in security and session model |
| OPC UA PubSub | UDP multicast or MQTT or AMQP transport options, and integration with TSN for deterministic exchange | Publisher and subscriber model, scales to many consumers |
| MQTT | Ethernet, IP, TCP (1883 or 8883 for TLS) | Broker-based publish and subscribe |
| DNP3 | Ethernet, IP, TCP or UDP (port 20000), also serial | Common in utilities and water systems |

**Key Points**

- Standard TCP/IP traffic is routable across subnets. Layer 2 real-time protocols such as PROFINET RT cyclic frames and EtherCAT are not routable by ordinary IP routers.
- Mixed traffic on a shared network needs prioritization (802.1p, DSCP) or segmentation (VLANs) so that best-effort traffic does not delay real-time frames. Time-Sensitive Networking (TSN, IEEE 802.1 standards) adds scheduled and prioritized forwarding mechanisms [Inference: device and vendor support is still evolving, so verify per product].
- Deterministic behavior comes from design choices (hardware, scheduling, and switch configuration), not just from the protocol name.

### Network Devices and the Layers They Operate On

| Device | Layer | Forwarding Basis | Industrial Role |
| --- | --- | --- | --- |
| Repeater or hub | 1 | Electrical regeneration, all ports | Rarely used today because of collisions |
| Media converter | 1 | Signal conversion (copper to fiber) | Extending distance, isolating noise |
| Unmanaged switch | 2 | MAC address table | Simple star networks |
| Managed switch | 2 (some also 3) | MAC table plus VLAN, QoS, redundancy, port mirroring, SNMP | Control networks with segmentation and diagnostics |
| Layer 3 switch | 2 and 3 | MAC and IP routing at hardware speed | Inter-VLAN routing between cells and zones |
| Router | 3 | IP routing table | Connecting subnets, plant to enterprise boundary |
| Firewall | 3 to 7 | Rules on addresses, ports, and application inspection | Separating IT and OT zones, restricting access to PLCs |
| Gateway or protocol converter | Up to 7 | Translates between protocols | Bridging Modbus RTU to Ethernet, or fieldbus to OPC UA |
| Wireless access point | 1 and 2 | Wireless frames bridged to wired Ethernet | Mobile HMIs, AGVs, remote I/O |

### Collision Domains and Broadcast Domains

| Domain | Definition | Segmented By |
| --- | --- | --- |
| **Collision domain** | A set of devices that can collide on shared media | Switches (each full-duplex port is its own collision domain) |
| **Broadcast domain** | A set of devices that receive each other's Layer 2 broadcast frames | Routers and VLANs |

Large flat broadcast domains on control networks create excessive broadcast and multicast traffic, which can disrupt devices with limited processing capacity. Common practice is to segment machine cells into separate VLANs or subnets.

### Putting the Models to Work: Troubleshooting

Layered troubleshooting works bottom-up (or top-down, or divide-and-conquer) and eliminates whole classes of faults at each step.

| Layer | Symptom | Typical Checks | Tools |
| --- | --- | --- | --- |
| 1 Physical | No link light, intermittent link drops, CRC errors | Cable, connector, port, power, cable length, EMI, fiber cleanliness | Cable tester, optical power meter, link LEDs |
| 2 Data Link | Link up but no communication on the segment, high error counters, broadcast storms | VLAN membership, duplex and speed mismatch, loops, MAC table, port statistics | Switch diagnostics, port mirroring, Wireshark |
| 3 Network | Cannot reach devices on another subnet, duplicate IP | IP address, subnet mask, default gateway, routes, ARP table, ICMP reachability | `ping`, `tracert` or `traceroute`, `arp -a`, `ipconfig` or `ip addr` |
| 4 Transport | Connection refused or time out, slow transfer | Port open on device, firewall rules, TCP connection state, retransmissions | `netstat` or `ss`, `telnet` or `nc` to a port, Wireshark |
| 5 to 7 | Connection established but wrong or no data, authentication errors | Protocol configuration, register map, unit ID, byte or word order, certificates, credentials | Protocol-specific clients, vendor diagnostic tools, Wireshark dissectors |

**Example: Diagnosing an HMI that cannot read PLC data over Modbus TCP**

1. **Layer 1:** Check the link LEDs on the HMI and the PLC ports. Confirm the cable is seated and the port shows link.
2. **Layer 2:** Confirm both devices are in the same VLAN and that the switch port counters show no CRC errors.
3. **Layer 3:** Verify the HMI and PLC are in the same subnet (or that the gateway is correct), and run `ping 192.168.10.20`. A reply confirms basic IP reachability.
4. **Layer 4:** Test whether TCP port 502 accepts connections (for example `nc -vz 192.168.10.20 502`). A refusal means the service is disabled, a firewall blocks the port, or the wrong port is configured.
5. **Layer 7:** If the connection opens, verify the unit ID, function code, register address offset (zero-based versus one-based addressing), and data type interpretation.

**Output (example outcome):** The ping succeeds, the port opens, and the HMI shows values that are off by one register. The fault lies at Layer 7: the HMI is using one-based addressing while the PLC map is zero-based.

**Useful commands**



```
ping 192.168.10.20              # Layer 3 reachability
arp -a                          # View ARP cache (Layer 2 to 3 mapping)
tracert 192.168.10.20           # Windows route tracing
traceroute 192.168.10.20        # Linux or macOS route tracing
netstat -an                     # Active connections and listening ports
nc -vz 192.168.10.20 502        # Test a TCP port (where netcat is available)
```

Command names and options vary by operating system and version.

### Quality of Service and Determinism

Layered models help explain where priority and timing are applied.

| Mechanism | Layer | Description |
| --- | --- | --- |
| 802.1p Priority Code Point | 2 | 3-bit priority in the VLAN tag, used by switches for queue selection |
| DSCP (Differentiated Services Code Point) | 3 | 6-bit field in the IP header used for traffic class marking |
| Port-based and protocol-based queuing | 2 to 4 | Switch policy mapping traffic to queues |
| Rate limiting and storm control | 2 | Limits broadcast, multicast, or unknown unicast traffic |
| IGMP snooping | 2 and 3 | Restricts multicast traffic to ports with interested receivers |
| TSN time-aware scheduling (IEEE 802.1Qbv) | 2 | Gate-controlled transmission windows for time-critical frames |

The delay of a frame crossing a switched path can be approximated by:

$$t_{path} \approx \sum_{k=1}^{H} \left( t_{ser,k} + t_{proc,k} + t_{queue,k} \right) + t_{prop}$$

where $H$ is the number of hops, $t_{ser,k}$ is the serialization delay on hop $k$, $t_{proc,k}$ is the switch processing delay, $t_{queue,k}$ is the queuing delay (which depends on competing traffic), and $t_{prop}$ is the signal propagation delay (roughly 5 µs per kilometer in fiber and slightly more in copper) [Inference: exact figures depend on the media and device].

Deterministic networks work by controlling $t_{queue,k}$, because queuing is the only term that varies with load.

### Security Across the Layers

Security controls exist at several layers, and a layered (defense-in-depth) approach combines them.

| Layer | Threat Examples | Controls |
| --- | --- | --- |
| 1 | Unauthorized physical access, tapping | Locked cabinets, port locks, disabling unused ports |
| 2 | MAC flooding, ARP spoofing, rogue devices, VLAN hopping | Port security, 802.1X authentication, dynamic ARP inspection, VLAN hygiene |
| 3 | IP spoofing, unauthorized routing, reconnaissance | Access control lists, firewalls, network segmentation, IPsec |
| 4 | Port scanning, SYN flooding | Stateful firewalls, rate limiting, disabling unused services |
| 5 to 7 | Unauthenticated protocol commands, data manipulation, credential theft | Application-level authentication, TLS, signed and encrypted OPC UA, role-based access, patching |

Many legacy industrial protocols (including classic Modbus TCP and basic EtherNet/IP) lack built-in authentication and encryption, so protection depends on network design and perimeter controls. The IEC 62443 series addresses security for industrial automation and control systems, and its zone and conduit concept maps naturally onto layered segmentation.

### Worked Example: Following a Message End to End

A supervisory computer at `192.168.20.5` requests data from a PLC at `192.168.10.20`. The two subnets are joined by a router with interfaces `192.168.20.1` and `192.168.10.1`.

```mermaid
sequenceDiagram
    participant S as SCADA 192.168.20.5
    participant R as Router 192.168.20.1 / 192.168.10.1
    participant P as PLC 192.168.10.20
    S->>S: Destination is on another subnet, use default gateway
    S->>R: ARP for 192.168.20.1 (if not cached)
    S->>R: Frame to router MAC, packet to 192.168.10.20, TCP port 502
    R->>R: Decapsulate, consult routing table, decrement TTL
    R->>P: ARP for 192.168.10.20 (if not cached)
    R->>P: New frame with router MAC as source, PLC MAC as destination
    P->>P: Decapsulate frame, packet, segment, Modbus request
    P->>R: Response follows the reverse path
    R->>S: Response delivered
```

| Item | At the Source | After the Router |
| --- | --- | --- |
| Source IP | 192.168.20.5 | 192.168.20.5 (unchanged) |
| Destination IP | 192.168.10.20 | 192.168.10.20 (unchanged) |
| Source MAC | SCADA NIC | Router interface on the PLC subnet |
| Destination MAC | Router interface on the SCADA subnet | PLC NIC |
| TTL | n | n minus 1 |

**Output:** IP addresses stay constant end to end, while MAC addresses change at every Layer 3 hop. This is the key distinction between Layer 2 and Layer 3 addressing.

### Common Pitfalls and Gotchas

1. **Treating OSI and TCP/IP as competing facts.** OSI is a conceptual vocabulary, and TCP/IP is the deployed protocol suite. Real protocols often span or skip layers.
2. **Assuming every industrial protocol is routable.** PROFINET RT cyclic data and EtherCAT frames travel at Layer 2 and do not pass through standard IP routers.
3. **Confusing MAC and IP addressing roles.** MAC addresses change at each router hop, and IP addresses do not.
4. **Subnet mask mismatches.** Two devices that use different masks can reach each other in one direction but not the other, producing confusing partial connectivity.
5. **Duplicate IP addresses.** These cause intermittent drops and are common when devices are replaced or reset to default addresses.
6. **Unmanaged switches in multicast-heavy networks.** Without IGMP snooping, multicast I/O traffic floods every port and can overload low-capacity devices.
7. **Duplex and speed mismatches.** Autonegotiation failures against a fixed-setting port cause CRC errors and slow communication. Verify both ends of a link.
8. **Gateway and routing omissions.** A device without a correct default gateway can talk locally but not across subnets.
9. **Firewall rules written for the wrong transport.** EtherNet/IP uses both TCP and UDP, and a rule that opens only one of them breaks part of the communication. Confirm required ports and protocols against vendor documentation.
10. **Ignoring data representation at Layer 6.** Byte order, word order, and register offset conventions cause plausible but wrong values even when the network is healthy.
11. **Overloading broadcast domains.** Very large flat networks create broadcast load and widen the failure and attack scope.
12. **Mixing real-time and best-effort traffic without QoS.** Large file transfers or video streams can delay time-critical frames on a shared link.
13. **Believing a successful ping proves the application works.** Ping verifies only Layer 3 reachability, and it says nothing about ports, protocols, or application data.
14. **Memorizing layers without practicing with packet captures.** Capturing traffic with an analyzer such as Wireshark and identifying each header builds the practical skill the models are meant to support.

All behavior described in this reference is generalized. Port assignments, protocol details, and device capabilities vary by vendor, firmware version, and configuration, so confirm specifics against current standards (such as ISO/IEC 7498-1, IEEE 802.3, and the relevant IETF RFCs) and vendor documentation before relying on them.

**Conclusion**

The OSI and TCP/IP models provide the shared structure for understanding how industrial devices communicate. OSI supplies a seven-layer vocabulary for describing functions from the physical medium to the application, while TCP/IP supplies the four-layer protocol suite that carries real traffic. Encapsulation explains how data from a PLC register read becomes a frame on the wire. Addressing at each layer (MAC, IP, port) explains how it finds its destination, and the placement of industrial protocols within the layers explains why some traffic is routable, some is deterministic, and some needs special network design. Applied systematically, the layered view turns troubleshooting, segmentation, security planning, and protocol selection into structured, repeatable engineering tasks.

**Related Topics**

- Ethernet fundamentals, frame formats, and switching behavior
- IPv4 addressing, subnetting, and VLSM design for control networks
- IPv6 in industrial environments
- TCP and UDP behavior, ports, and socket concepts
- VLANs, 802.1Q tagging, and network segmentation
- Quality of Service, DSCP, and 802.1p prioritization
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- Industrial Ethernet protocols (EtherNet/IP, PROFINET, EtherCAT, Modbus TCP, POWERLINK)
- OPC UA, MQTT, and IIoT data exchange
- Network redundancy protocols (RSTP, MRP, DLR, HSR, PRP)
- Packet capture and analysis with Wireshark
- Industrial network security, firewalls, and IEC 62443 zones and conduits
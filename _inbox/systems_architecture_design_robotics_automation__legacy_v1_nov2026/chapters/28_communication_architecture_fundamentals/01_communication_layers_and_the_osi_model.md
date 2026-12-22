## Communication Layers and the OSI Model


### Introduction

A **communication architecture** divides the problem of moving data between systems into **layers**. Each layer provides a defined service to the layer above, uses the service of the layer below, and hides its internal mechanisms behind an interface. The **OSI Reference Model** (Open Systems Interconnection, standardized as ISO/IEC 7498-1 and ITU-T X.200) is the best-known conceptual framework for this layering. It defines seven layers and a common vocabulary for describing where a function belongs.

In robotics and automation, layered thinking is practical and unavoidable. A single robot cell may combine a real-time fieldbus to drives (EtherCAT), an industrial Ethernet link to a PLC (PROFINET, EtherNet/IP), a DDS-based middleware between software nodes (ROS 2), a wireless link to a fleet manager (Wi-Fi, 5G), and a cloud connection (MQTT over TLS). Each uses different technologies, yet each can be analyzed with the same layered vocabulary.

**Key Points**

- The OSI model is a **reference model**, not a protocol stack that most systems implement literally. The TCP/IP model is the stack actually deployed on the Internet and in most industrial Ethernet networks.
- Layering gives **modularity** (replace one layer without changing others), **interoperability** (standard interfaces), and **diagnosability** (isolate faults to a layer).
- Layering has costs: header overhead, added latency, and *layer violations* (shortcuts across layers) that real-time systems often adopt deliberately.
- Many robotics and fieldbus protocols do not map cleanly onto seven layers. Mappings in this material are conceptual, and individual standards may assign functions differently.

---

### Principles of Layered Architecture

| Concept | Definition |
| --- | --- |
| **Protocol** | Rules governing communication between *peer* entities at the same layer on different systems |
| **Service** | The capability a layer offers to the layer directly above it, on the same system |
| **Interface (service access point)** | The boundary through which a layer's service is accessed |
| **Protocol data unit (PDU)** | The unit of data exchanged by peer entities at a given layer |
| **Service data unit (SDU)** | The data a layer receives from the layer above to be carried |
| **Protocol control information (PCI)** | Header (and sometimes trailer) information a layer adds for its own protocol |
| **Encapsulation** | Wrapping an upper-layer PDU as the payload of a lower-layer PDU |
| **Decapsulation** | Removing a layer's header and passing the payload upward |

The relationship between these terms is:

$$\text{PDU}_{N} = \text{PCI}_{N} + \text{SDU}_{N}, \qquad \text{SDU}_{N-1} = \text{PDU}_{N}$$

Each layer communicates *logically* with its peer, while the actual data travels down the stack on the sender, across the physical medium, and up the stack on the receiver.

**Benefits and costs of layering**

| Benefit | Cost or risk |
| --- | --- |
| Independent evolution of layers (swap Wi-Fi for Ethernet without changing the application) | Header overhead on every message |
| Reuse of well-tested protocols | Added processing latency per layer |
| Clear fault isolation | Redundant functions in several layers (for example error checking) |
| Vendor interoperability through standard interfaces | Abstractions can hide information the application needs (such as link quality) |
| Simplified teaching and design discussion | Strict layering can block cross-layer optimization |

---

### The Seven Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-size="15" font-weight="bold">OSI Reference Model Layers (svg_diagram)</text>
<rect x="40" y="40" width="430" height="42" fill="#e8f0fe" stroke="#3c5a99" />
<text x="55" y="66" font-weight="bold">7 Application</text>
<text x="200" y="66">Network services to applications</text>
<rect x="40" y="86" width="430" height="42" fill="#e8f0fe" stroke="#3c5a99" />
<text x="55" y="112" font-weight="bold">6 Presentation</text>
<text x="200" y="112">Data representation, encoding</text>
<rect x="40" y="132" width="430" height="42" fill="#e8f0fe" stroke="#3c5a99" />
<text x="55" y="158" font-weight="bold">5 Session</text>
<text x="200" y="158">Dialog control, synchronization</text>
<rect x="40" y="178" width="430" height="42" fill="#e6f4ea" stroke="#2e7d32" />
<text x="55" y="204" font-weight="bold">4 Transport</text>
<text x="200" y="204">End-to-end delivery, reliability</text>
<rect x="40" y="224" width="430" height="42" fill="#e6f4ea" stroke="#2e7d32" />
<text x="55" y="250" font-weight="bold">3 Network</text>
<text x="200" y="250">Addressing, routing</text>
<rect x="40" y="270" width="430" height="42" fill="#fff4e5" stroke="#b26a00" />
<text x="55" y="296" font-weight="bold">2 Data Link</text>
<text x="200" y="296">Framing, local delivery, MAC</text>
<rect x="40" y="316" width="430" height="42" fill="#fff4e5" stroke="#b26a00" />
<text x="55" y="342" font-weight="bold">1 Physical</text>
<text x="200" y="342">Bits on the medium</text>
<text x="560" y="66" text-anchor="middle" font-weight="bold">Host (upper)</text>
<line x1="500" y1="40" x2="500" y2="174" stroke="#3c5a99" stroke-width="3" />
<text x="560" y="204" text-anchor="middle" font-weight="bold">Transport</text>
<text x="560" y="296" text-anchor="middle" font-weight="bold">Media (lower)</text>
<line x1="500" y1="224" x2="500" y2="358" stroke="#b26a00" stroke-width="3" />
<text x="350" y="395" text-anchor="middle">Data: PDU names are Data, Segment, Packet, Frame, Bits</text>
</svg>

| # | Layer | Primary function | PDU name | Addressing | Example protocols and technologies |
| --- | --- | --- | --- | --- | --- |
| 7 | **Application** | Interface to network services for application processes | Data / message | Service or resource names | HTTP, MQTT, CoAP, OPC UA, DNS, SSH, ROS 2 services |
| 6 | **Presentation** | Syntax, encoding, serialization, compression, encryption | Data | None (format-level) | CDR (DDS), JSON, Protobuf, ASN.1, TLS record encryption (conceptually) |
| 5 | **Session** | Establish, manage, and terminate dialogs, checkpointing | Data | Session identifiers | RPC session handling, TLS session resumption (conceptually), DDS participant sessions |
| 4 | **Transport** | End-to-end delivery between processes, segmentation, reliability, flow and congestion control | Segment (TCP) / Datagram (UDP) | Port numbers | TCP, UDP, SCTP, QUIC |
| 3 | **Network** | Logical addressing, routing across networks, fragmentation | Packet | IP addresses | IPv4, IPv6, ICMP, IPsec, OSPF, BGP |
| 2 | **Data Link** | Framing, physical addressing, medium access, local error detection | Frame | MAC addresses | Ethernet (IEEE 802.3), Wi-Fi (802.11), CAN, PPP, VLAN (802.1Q), TSN (802.1 family) |
| 1 | **Physical** | Transmission of raw bits over a medium: signaling, connectors, cabling, modulation | Bit / symbol | None | 100BASE-TX, 1000BASE-T, RS-485, optical fiber, radio PHY |

#### Layer 1: Physical

The physical layer defines electrical, optical, or radio characteristics: voltage levels, line coding, modulation, timing, connectors, pinouts, cable types, and maximum distances. It moves bits and has no concept of frames or addresses.

Robotics considerations:

- **Electromagnetic compatibility.** Motors, drives, and welders generate noise. Shielded twisted pair, correct grounding, and galvanic isolation (for example in RS-485 and CAN transceivers) matter more here than in office networks.
- **Cable and connector durability.** Robot arms flex cables continuously, so industrial-rated flexible cables and M12 connectors are common.
- **Topology.** Line, ring, star, and daisy-chain constraints are set at this layer, with consequences for redundancy and maintenance.
- **Power.** Power over Ethernet and single-pair Ethernet with power delivery combine data and power on one cable for sensors.

For a channel of bandwidth $B$ and signal-to-noise ratio $S/N$, the theoretical error-free capacity is given by the Shannon-Hartley theorem:

$$C = B \log_2\left(1 + \frac{S}{N}\right)$$

Real systems operate below $C$. The formula explains why noisy factory environments reduce achievable rates for a fixed bandwidth.

#### Layer 2: Data Link

The data link layer groups bits into **frames**, provides **local delivery** between nodes on the same link or broadcast domain, and detects (sometimes corrects) transmission errors. It is often described through two sublayers:

| Sublayer | Role |
| --- | --- |
| **Logical Link Control (LLC)** | Multiplexing of network protocols over the link, optional flow control |
| **Medium Access Control (MAC)** | Addressing and arbitration of access to the shared medium |

**Ethernet frame (IEEE 802.3, with an optional 802.1Q VLAN tag)**

```plaintext
| Preamble+SFD | Dst MAC | Src MAC | [802.1Q tag] | EtherType | Payload (46-1500 B) | FCS |
|    8 bytes   |  6 B    |  6 B    |    (4 B)     |    2 B    |                     | 4 B |
```

- The **frame check sequence (FCS)** is a 32-bit cyclic redundancy check (CRC-32) used to detect corrupted frames, which are silently discarded.
- The **EtherType** field identifies the upper-layer protocol (for example `0x0800` for IPv4, `0x86DD` for IPv6, `0x88A4` for EtherCAT, `0x8892` for PROFINET).
- The **802.1Q tag** carries a VLAN ID and a 3-bit priority code point used for traffic prioritization.

**Medium access methods**

| Method | Mechanism | Determinism | Example |
| --- | --- | --- | --- |
| **CSMA/CD** | Listen, transmit, detect collision, back off | Non-deterministic | Legacy shared-medium Ethernet |
| **CSMA/CA** | Avoid collisions with random back-off and optional handshakes | Non-deterministic | Wi-Fi |
| **Bitwise arbitration** | Dominant bits win; lower identifier has higher priority | Deterministic priority | CAN |
| **Master/slave polling** | Master schedules every transmission | Deterministic | Modbus RTU, EtherCAT (summation-frame processing) |
| **Time-division (scheduled)** | Fixed time slots | Deterministic | TSN time-aware shaper (IEEE 802.1Qbv), PROFINET IRT |
| **Token passing** | Right to transmit circulates | Bounded | PROFIBUS (between masters) |

Modern switched full-duplex Ethernet has no collisions, since each link is point-to-point, so CSMA/CD is effectively unused, but the frame format persists.

**Switching and learning.** An Ethernet **switch** forwards frames by destination MAC address using a learned forwarding table. A frame with an unknown or broadcast destination is flooded to all ports in the VLAN. Redundant physical loops require a loop-prevention protocol (Spanning Tree variants), or ring-redundancy protocols (MRP, PRP, HSR) in industrial networks.

**Transmission time.** The serialization time of a frame of $L$ bits on a link of rate $R$ is

$$t_{\text{ser}} = \frac{L}{R}$$

**Example:** a maximum-size standard Ethernet frame is 1518 bytes plus 8 bytes of preamble and 12 bytes of inter-frame gap (1538 byte-times on the wire). At 100 Mbit/s:

$$t_{\text{ser}} = \frac{1538 \times 8}{100 \times 10^{6}} \approx 123\ \mu\text{s}$$

At 1 Gbit/s the same frame takes about 12.3 microseconds. A time-critical frame that arrives just as a maximum-size frame begins transmission must wait up to $t_{\text{ser}}$ unless frame preemption (IEEE 802.1Qbu/802.3br) is available. This blocking time is a key component of worst-case latency on shared links.

#### Layer 3: Network

The network layer provides **logical addressing** and **routing** between different networks. It decides the next hop for each packet.

**IPv4 header (minimum 20 bytes)**

```plaintext
| Ver | IHL | DSCP/ECN | Total Length |
| Identification | Flags | Fragment Offset |
| TTL | Protocol | Header Checksum |
| Source Address (32 bits) |
| Destination Address (32 bits) |
| Options (optional) |
```

| Concept | Description |
| --- | --- |
| **IP address** | 32-bit (IPv4) or 128-bit (IPv6) identifier, structured as network prefix and host part |
| **Subnet / prefix** | A contiguous address range written in CIDR notation (for example `192.168.10.0/24`) |
| **Default gateway** | Router used for destinations outside the local subnet |
| **Routing table** | Maps destination prefixes to next hops, longest-prefix match |
| **TTL / hop limit** | Decremented per router to stop routing loops |
| **ICMP** | Diagnostics and error reporting (`ping`, "destination unreachable") |
| **DSCP** | Differentiated-services code point for traffic classes |
| **Multicast** | One-to-many delivery to a group address (IPv4 `224.0.0.0/4`), important for discovery and data distribution in DDS |
| **NAT** | Address translation at boundaries, which complicates peer-to-peer and discovery protocols |

**Subnet arithmetic.** A `/n` IPv4 prefix leaves $32 - n$ host bits, giving $2^{32-n}$ addresses, of which $2^{32-n} - 2$ are usable hosts in a conventional subnet (network and broadcast addresses excluded).

$$N_{\text{hosts}} = 2^{32 - n} - 2$$

**Example:** `192.168.10.0/24` gives $2^{8} - 2 = 254$ usable hosts. A `/28` gives $2^{4} - 2 = 14$.

**Robot network design.** A common pattern is to use separate subnets (or VLANs) for control traffic, sensor data, and management, with a router or firewall enforcing policy between them. Many hard-real-time industrial protocols (EtherCAT, PROFINET RT) operate at layer 2 and are **not routable** across IP networks. Some other fieldbus-over-IP protocols (EtherNet/IP explicit messaging, Modbus TCP, OPC UA) use IP and are routable.

#### Layer 4: Transport

The transport layer provides **process-to-process** communication using **port numbers**, plus optional reliability, ordering, flow control, and congestion control.

| Property | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (three-way handshake) | Connectionless |
| Reliability | Acknowledgments and retransmission | None (application handles loss) |
| Ordering | In-order byte stream | No ordering guarantee |
| Flow control | Receiver window | None |
| Congestion control | Yes | None (application responsibility) |
| Message boundaries | Not preserved (byte stream) | Preserved (datagrams) |
| Overhead | 20-byte minimum header | 8-byte header |
| Multicast | No | Yes |
| Typical robotics use | Configuration, file transfer, web services, MQTT, OPC UA binary, gRPC | Real-time streams, sensor data, DDS/RTPS discovery and data, EtherNet/IP implicit I/O |

Other transports include **SCTP** (message-oriented, multi-streaming, multi-homing) and **QUIC** (runs over UDP, built-in encryption, multiplexed streams without head-of-line blocking across streams).

**Why UDP is common for real-time data.** TCP's retransmission and in-order delivery create **head-of-line blocking**: one lost segment delays all later data until retransmission succeeds. For a 100 Hz pose stream, a late sample is usually worth less than a fresh one, so dropping the old sample and using the new one is better. UDP-based protocols let the application choose its own reliability policy, such as best-effort sensor streams and selectively reliable commands.

**TCP throughput bound.** For a single TCP connection, throughput is limited by the window size $W$ and round-trip time $\text{RTT}$:

$$\text{Throughput} \le \frac{W}{\text{RTT}}$$

A 64 KiB window over a 50 ms RTT limits throughput to about $65536 \times 8 / 0.05 \approx 10.5$ Mbit/s, regardless of link capacity (window scaling raises the window in modern stacks). Loss further reduces throughput, because congestion control reacts to it.

**Port ranges.** Ports 0-1023 are well-known (system), 1024-49151 registered, and 49152-65535 dynamic or ephemeral. Industrial and robotics protocols use assigned ports (Modbus TCP 502, OPC UA 4840, MQTT 1883 and 8883 for TLS, EtherNet/IP 44818 and 2222), while DDS/RTPS derives port numbers from the domain ID and participant ID according to a standard formula.

#### Layer 5: Session

The session layer manages **dialogs** between applications: establishing, maintaining, synchronizing (checkpointing), and terminating a conversation, and in the original model controlling whether communication is half-duplex or full-duplex.

In practice the TCP/IP stack has no distinct session layer. Session functions appear inside application protocols or middleware:

| Function | Where it appears |
| --- | --- |
| Connection lifecycle and keepalive | MQTT (CONNECT, keep-alive interval, clean-session flag), OPC UA secure channel and session services |
| Authentication and resumption | TLS session tickets, OPC UA session activation |
| Participant lifecycle and liveliness | DDS participant discovery and liveliness QoS |
| Checkpointing and recovery | Message acknowledgment schemes, durable subscriptions |
| Remote procedure call state | gRPC streams, ROS 2 service/action goal state |

#### Layer 6: Presentation

The presentation layer concerns **representation of data**: byte order, character encoding, data structure serialization, compression, and (in the original model) encryption.

| Concern | Examples |
| --- | --- |
| **Serialization format** | CDR (DDS and ROS 2), Protocol Buffers, FlatBuffers, Cap'n Proto, MessagePack, JSON, XML, ASN.1 BER/DER |
| **Byte order (endianness)** | Network byte order is big-endian, many CPUs are little-endian, and CDR carries an endianness flag |
| **Character encoding** | ASCII, UTF-8, UTF-16 |
| **Compression** | gzip, zstd, image codecs such as JPEG and PNG, video codecs |
| **Schema definition** | `.msg` files, IDL, `.proto`, OPC UA information models |

**Endianness example.** The 32-bit integer `0x12345678` appears in memory as bytes `12 34 56 78` in big-endian order and `78 56 34 12` in little-endian order. Two systems exchanging binary data must agree on, or negotiate, one order, or a bug will silently produce wrong values.

```c
#include <stdint.h>
#include <arpa/inet.h>

uint32_t to_wire(uint32_t host_value)   { return htonl(host_value); }   // host to network (big-endian)
uint32_t from_wire(uint32_t wire_value) { return ntohl(wire_value); }   // network to host
```

Floating-point values require agreement on the representation too. IEEE 754 is nearly universal, but byte order still matters.

**Trade-offs in serialization choice**

| Format | Encoding | Strengths | Weaknesses |
| --- | --- | --- | --- |
| JSON | Text | Human readable, ubiquitous | Larger, slower to parse, no native binary type |
| Protobuf | Binary, tagged fields | Compact, schema evolution friendly | Needs schema and code generation |
| FlatBuffers / Cap'n Proto | Binary, zero-copy-oriented layout | Access without a full parse step | Layout constraints, more complex APIs |
| CDR | Binary, aligned | Native to DDS, efficient | Tied to type definitions, evolution handled by extensions |
| ASN.1 (BER/DER/PER) | Binary | Mature, compact (PER) | Complexity, tool dependence |

**Encryption note.** In the original model, encryption is a presentation-layer function. In practice, TLS is commonly described as operating between transport and application, and IPsec at the network layer. Layer assignment for security protocols is therefore a modeling choice and not a fixed rule.

#### Layer 7: Application

The application layer provides **services directly used by application software**: resource access, messaging patterns, naming, and domain-specific semantics. It is the layer where robotics semantics usually live.

| Protocol | Pattern | Typical robotics use |
| --- | --- | --- |
| **HTTP/HTTPS, REST** | Request-response | Configuration APIs, cloud services, web dashboards |
| **WebSocket** | Persistent bidirectional channel | Browser-based teleoperation and visualization (rosbridge-style) |
| **MQTT** | Publish-subscribe through a broker | Telemetry, fleet-to-cloud links, constrained devices |
| **AMQP** | Brokered messaging with queues | Enterprise integration |
| **CoAP** | Constrained REST over UDP | Low-power sensors |
| **OPC UA** | Client-server and pub-sub with an information model | Interoperability between machines, PLCs, and MES |
| **DDS/RTPS** | Data-centric pub-sub with QoS, brokerless discovery | ROS 2 data plane, real-time distributed systems |
| **gRPC** | RPC with streaming over HTTP/2 | Service interfaces between components |
| **Modbus** | Master-slave register access | Legacy devices and instruments |
| **EtherCAT (CoE, FoE)** | Mailbox protocols for configuration and file transfer | Drive configuration |
| **DNS, NTP/PTP, DHCP** | Infrastructure services | Name resolution, clock synchronization, address assignment |

---

### Encapsulation in Operation

When an application sends a message, each layer adds its own header, and the link layer typically adds a trailer as well.

```mermaid
flowchart TD
    subgraph SENDER[Sender]
        A7[Application: message data] --> A4[Transport: add TCP/UDP header -> segment or datagram]
        A4 --> A3[Network: add IP header -> packet]
        A3 --> A2[Data link: add Ethernet header and FCS trailer -> frame]
        A2 --> A1[Physical: encode as bits and transmit]
    end
    A1 -->|medium| B1
    subgraph RECEIVER[Receiver]
        B1[Physical: receive bits] --> B2[Data link: check FCS, strip header and trailer]
        B2 --> B3[Network: check destination, strip IP header]
        B3 --> B4[Transport: demultiplex by port, strip header]
        B4 --> B7[Application: deliver message]
    end
```

#### Overhead Calculation

Consider an application payload of 100 bytes sent over UDP/IPv4/Ethernet (no VLAN tag, no IP options):

| Layer | Header or trailer | Bytes |
| --- | --- | --- |
| Application payload | (data) | 100 |
| UDP | 8-byte header | 8 |
| IPv4 | 20-byte header | 20 |
| Ethernet | 14-byte header + 4-byte FCS | 18 |
| Physical (preamble + SFD + inter-frame gap) | 8 + 12 | 20 |
| **Total on the wire** |  | **166** |

The payload efficiency is

$$\eta = \frac{\text{payload}}{\text{bytes on the wire}} = \frac{100}{166} \approx 60\%$$

Because Ethernet requires a minimum payload of 46 bytes (padding is added to shorter frames), very small messages pay a still higher relative overhead. For a 4-byte setpoint sent over UDP/IPv4, the Ethernet payload is $4 + 8 + 20 = 32$ bytes, which is padded to 46, so the wire cost is $46 + 18 + 20 = 84$ bytes and the efficiency is $4/84 \approx 4.8\%$.

This is the reason protocols such as EtherCAT pack many devices' process data into a single frame, and why DDS and MQTT offer batching features.

**Maximum transmission unit (MTU).** Standard Ethernet allows a 1500-byte payload. A larger IP packet must be **fragmented** (or the sender uses path-MTU discovery to avoid it). Fragmentation is costly for real-time data, because loss of any fragment loses the whole datagram. Large ROS 2 messages (images, point clouds) over UDP are fragmented by the middleware, and tuning is often needed.

---

### Latency Components

End-to-end latency between two applications is the sum of several contributions:

$$L = t_{\text{app,tx}} + t_{\text{stack,tx}} + t_{\text{ser}} + t_{\text{prop}} + t_{\text{switch}} + t_{\text{queue}} + t_{\text{stack,rx}} + t_{\text{app,rx}}$$

| Component | Meaning | Typical dependency |
| --- | --- | --- |
| $t_{\text{app}}$ | Application processing, serialization, scheduling | Language, middleware, thread priority |
| $t_{\text{stack}}$ | Operating-system network stack, drivers, interrupts | Kernel configuration, real-time patches, bypass techniques |
| $t_{\text{ser}}$ | Serialization onto the wire: $L_{\text{bits}} / R$ | Frame size and link rate |
| $t_{\text{prop}}$ | Signal propagation: distance divided by propagation speed | About $5\ \mu\text{s}$ per kilometer in copper or fiber (roughly two-thirds the speed of light) |
| $t_{\text{switch}}$ | Switch forwarding (store-and-forward waits for the whole frame) | Switch architecture, number of hops |
| $t_{\text{queue}}$ | Waiting behind other traffic | Load, priorities, shaping |

**Example:** two nodes connected through three store-and-forward switches at 100 Mbit/s, with 100-byte-payload frames (166 wire bytes as computed above). Each hop adds a serialization delay of $166 \times 8 / 10^8 = 13.3\ \mu\text{s}$. With four links (sender to switch 1, switch 1 to 2, switch 2 to 3, switch 3 to receiver), serialization contributes about $4 \times 13.3 = 53\ \mu\text{s}$, plus propagation (negligible over short cables), plus internal switch latency and queueing. The unpredictable part is $t_{\text{queue}}$ under load, which is why real-time Ethernet mechanisms (priority queues, TSN scheduling) focus on bounding it.

---

### The TCP/IP Model and Mapping to OSI

The TCP/IP model groups the OSI layers into four (or sometimes five) layers and is the architecture on which the Internet and industrial IP networks are built.

| OSI layers | TCP/IP layer | Examples |
| --- | --- | --- |
| 7 Application, 6 Presentation, 5 Session | **Application** | HTTP, MQTT, DDS/RTPS, OPC UA, TLS (placement debated), DNS |
| 4 Transport | **Transport** | TCP, UDP, SCTP, QUIC |
| 3 Network | **Internet** | IPv4, IPv6, ICMP, IPsec |
| 2 Data Link, 1 Physical | **Link** (Network access) | Ethernet, Wi-Fi, CAN, PPP |

The five-layer hybrid model (physical, data link, network, transport, application) is common in textbooks and splits the TCP/IP link layer back into two.

| Aspect | OSI model | TCP/IP model |
| --- | --- | --- |
| Origin | Designed as a reference model first, protocols second | Protocols first, model derived |
| Layers | 7 | 4 (or 5) |
| Session and presentation | Distinct layers | Folded into application |
| Role today | Teaching, vocabulary, troubleshooting | Practical implementation |
| Strict layering | Emphasized | Looser, with pragmatic shortcuts |

---

### Mapping Robotics and Industrial Protocols onto the Layers

Real protocols span or skip layers. The mapping below is conceptual.

| Protocol / system | L1-L2 | L3 | L4 | L5-L7 | Notes |
| --- | --- | --- | --- | --- | --- |
| **ROS 2 over DDS/RTPS (UDP)** | Ethernet or Wi-Fi | IP (unicast and multicast) | UDP | RTPS (reliability, discovery) and CDR (presentation) | Brokerless discovery relies on multicast in many configurations |
| **MQTT over TLS** | Ethernet, Wi-Fi, cellular | IP | TCP | TLS, MQTT | Brokered, suitable for WAN and constrained devices |
| **OPC UA (binary)** | Ethernet | IP | TCP | OPC UA secure channel, session, and services | Also supports a pub-sub model over UDP or MQTT |
| **Modbus TCP** | Ethernet | IP | TCP (port 502) | Modbus application protocol | Simple register read and write |
| **EtherNet/IP (CIP)** | Ethernet | IP | TCP (explicit), UDP (implicit I/O) | CIP | Common Industrial Protocol over standard Ethernet |
| **PROFINET RT** | Ethernet (EtherType `0x8892`) | Bypasses IP for cyclic data | (none for RT) | PROFINET application services | Configuration services use UDP/IP, real-time cyclic frames use layer 2 |
| **EtherCAT** | Ethernet (EtherType `0x88A4`), processed on the fly by slaves | Not used for process data | Not used | EtherCAT mailbox and CoE | Single frame passes through all devices, hardware-processed |
| **CAN / CANopen** | CAN physical and data link | (none) | (none, or defined in higher-layer protocol) | CANopen (PDOs, SDOs) | Message-based with identifier priority |
| **Modbus RTU** | RS-485 | (none) | (none) | Modbus | Serial master-slave |
| **TSN (IEEE 802.1)** | Enhances layer 2 | (none) | (none) | (none) | Time synchronization, scheduled traffic, preemption, redundancy |
| **gRPC** | Any | IP | TCP | TLS, HTTP/2, Protobuf | Request-response and streaming |
| **Wi-Fi / 5G links** | 802.11 / cellular radio | IP | TCP or UDP | Any | Variable latency and loss, mobility handoffs |

```mermaid
flowchart LR
    subgraph CELL[Robot cell network]
        DR[Servo drives] <-->|EtherCAT: layer 2, hardware processed| MC[Motion controller]
        MC <-->|PROFINET RT or EtherNet/IP| PLC[Cell PLC]
        MC <-->|ROS 2 DDS over UDP/IP| PC[Planning and perception computer]
    end
    PC <-->|MQTT or OPC UA over TCP/IP, TLS| GW[Edge gateway / firewall]
    GW <-->|HTTPS, MQTT over WAN| CLOUD[Fleet manager and cloud]
```

**Observation.** The deterministic, safety- and motion-critical traffic sits low in the stack (layer 2), while flexible, high-level coordination uses IP, UDP/TCP, and rich middleware. The boundary between these domains is typically a gateway, router, or firewall that enforces separation.

---

### Cross-Layer Concerns

Several requirements cannot be satisfied by a single layer.

| Concern | Layers involved | Mechanisms |
| --- | --- | --- |
| **Time synchronization** | 2 (hardware timestamping), 3-4 (transport of sync messages), 7 (application clocks) | IEEE 1588 PTP, IEEE 802.1AS (gPTP), NTP |
| **Determinism and real-time** | 1-2 (scheduling, preemption), 3 (QoS marking), 4 (transport choice), 7 (middleware QoS), OS | TSN, priority queues, DDS QoS, CPU isolation |
| **Quality of service** | 2 (802.1p priority), 3 (DSCP), 7 (DDS QoS policies) | Mapping application priority down to link priority |
| **Security** | All layers | Physical access control, 802.1X port authentication and MACsec (L2), IPsec and firewalls (L3), TLS/DTLS (between L4 and L7), application authentication and authorization (L7), DDS-Security, OPC UA security |
| **Redundancy** | 1-3 | Ring redundancy (MRP), parallel redundancy (PRP, HSR), dual NICs, routing failover |
| **Network management** | 2-7 | SNMP, LLDP, NETCONF/YANG, diagnostics |
| **Error control** | 2 (CRC), 3 (header checksum), 4 (checksums, retransmission), 7 (application checks, sequence numbers) | End-to-end checks remain necessary because lower-layer checks protect only one hop |

The **end-to-end argument** observes that functions such as reliable delivery and integrity are only completely correct when implemented at the endpoints, since lower layers cannot know the application's requirements. Lower layers may provide them as performance optimizations, but the endpoints still need to verify. This is a guiding principle for deciding which layer should own a function.

**Safety protocols.** Functional-safety communication (for example PROFIsafe, CIP Safety, FSoE) is built using a **black channel** approach: the safety protocol adds its own sequence numbers, timestamps or watchdogs, and strong CRCs inside the application data, so that it detects any error introduced by the standard communication layers beneath it. Those layers are not assumed to be safe.

---

### Layered Troubleshooting

The OSI vocabulary gives a structured diagnostic method. A common approach is **bottom-up** (verify the physical layer first) or **divide and conquer** (start at a middle layer, such as pinging, and move up or down depending on the result).

| Layer | Symptom | Checks and tools |
| --- | --- | --- |
| **1 Physical** | No link light, intermittent link, CRC errors under motion | Cable and connector inspection, link LEDs, `ethtool eth0` (speed, duplex, link detected), cable tester, check shielding and grounding |
| **2 Data link** | Link up but no communication on the local segment, duplicate MACs, VLAN mismatch | `ip link`, `ip neigh` (ARP and neighbor table), `arp -a`, `bridge fdb`, switch port counters, VLAN configuration, LLDP neighbors, `tcpdump -e` |
| **3 Network** | Cannot reach another subnet, wrong gateway, asymmetric routes | `ip addr`, `ip route`, `ping`, `traceroute`, `mtr`, firewall rules, MTU tests (`ping -M do -s 1472`) |
| **4 Transport** | Connection refused or timeout, blocked ports, retransmissions | `ss -tulpn`, `nc`, `nmap` (on authorized networks), `tcpdump`, `iperf3`, firewall and NAT checks |
| **5-6 Session / Presentation** | Handshake failures, certificate errors, garbled data, endianness or schema mismatch | TLS inspection (`openssl s_client`), certificate validity and clock accuracy, schema versions, packet capture decoding |
| **7 Application** | Wrong data, authorization failure, discovery failure, QoS mismatch | Application logs, `ros2 topic info -v` (QoS), middleware diagnostics, protocol-specific clients |

**Packet capture** is the most powerful cross-layer tool. Wireshark and `tcpdump` decode many industrial and robotics protocols (including RTPS, EtherCAT, PROFINET, EtherNet/IP, Modbus, MQTT, and OPC UA).

```bash
# Capture RTPS/DDS traffic on one interface (UDP ports depend on the DDS domain ID)
sudo tcpdump -i eth0 -w capture.pcap 'udp and (portrange 7400-7500)'

# Show interface speed, duplex, and error counters (physical and link layer clues)
ethtool eth0
ethtool -S eth0 | grep -Ei 'err|drop|crc'

# Test the path MTU toward a peer (IPv4 payload 1472 + 28 header bytes = 1500)
ping -M do -s 1472 192.168.10.20
```

Capture on a switched network requires a **mirror (SPAN) port** or a network tap to see traffic between other hosts. Capturing on a busy interface can itself lose packets, and timestamps from software capture are less accurate than hardware timestamps.

**Common cross-layer failure patterns in robotics**

| Pattern | Cause | Diagnostic hint |
| --- | --- | --- |
| ROS 2 nodes on two machines do not discover each other | Multicast blocked or different subnet or domain ID | Check domain ID, multicast reachability, firewall, switch IGMP snooping |
| Large messages dropped, small ones fine | MTU mismatch or fragmentation loss | Test path MTU, consider middleware fragmentation and buffer settings |
| Periodic latency spikes | Bursty background traffic filling a switch queue, or OS scheduling | Capture with hardware timestamps, check QoS and priority configuration |
| Works wired, fails over Wi-Fi | Packet loss or roaming, multicast handling by access points | Measure loss and jitter, check Wi-Fi multicast rate and roaming behavior |
| Connection works for minutes then stalls | NAT or firewall timeout, missing keepalive | Review idle timeouts and application keepalive settings |
| Intermittent CRC errors when the arm moves | Cable fatigue or EMI | Inspect cable, shield, and connector, and replace with a flex-rated cable |

---

### Design Guidance for Robotic Systems

| Guideline | Rationale |
| --- | --- |
| **Partition by timing criticality.** Put hard-real-time traffic on dedicated networks or on scheduled/prioritized layer-2 paths, and keep best-effort traffic separate | Prevents bulk traffic from delaying control traffic |
| **Choose the transport to match the data.** Best-effort UDP for fresh sensor streams, reliable delivery for commands and configuration | Avoids head-of-line blocking and stale retransmissions |
| **Keep control loops off the wide-area network.** Use WAN links for supervisory and non-time-critical data | Latency and loss on WAN links are unbounded |
| **Define a clear schema and versioning policy at the presentation layer** | Prevents silent incompatibility between components |
| **Segment networks and enforce policy at boundaries** (VLANs, routers, firewalls) | Limits fault propagation and attack surface |
| **Authenticate and encrypt where the threat model requires it**, accounting for latency and CPU cost | Security failures in networked robots can have physical consequences |
| **Monitor link health, loss, and latency continuously** | Detect degradation before it causes faults |
| **Design for failure**: timeouts, watchdogs, safe stop on communication loss | A robot must reach a safe state when a link fails |
| **Use hardware timestamping and a common time base** where timing analysis matters | Software timestamps include stack and scheduling noise |
| **Document the layer assignment of every function** (who retransmits, who authenticates, who orders) | Avoids duplicated or missing functions |

**Common pitfalls**

- Assuming TCP reliability implies timeliness. A reliable transport can deliver late, and a late command may be worse than a lost one.
- Treating the OSI model as a literal specification and forcing protocols into seven layers.
- Ignoring header and framing overhead for small, high-rate messages.
- Relying on lower-layer error detection alone instead of end-to-end integrity checks.
- Routing hard-real-time layer-2 protocols through general-purpose switches and VLANs without verifying their timing behavior.
- Mixing time sources, so that logs and sensor data from different machines cannot be correlated.
- Overlooking that Wi-Fi and cellular links violate the assumptions of wired-LAN designs (variable latency, loss, mobility).
- Leaving default discovery and multicast settings in place on shared or large networks.

---

**Conclusion**

The OSI model decomposes communication into seven layers (physical, data link, network, transport, session, presentation, application), each with a defined function, interface, and protocol data unit. While the TCP/IP stack merges the upper three layers and is what systems actually implement, the OSI vocabulary remains the standard way to locate functions, explain protocol behavior, and troubleshoot faults. In robotics and automation, the layered view clarifies why motion-critical fieldbuses live at layer 2 with hardware-level scheduling, why middleware such as DDS builds discovery, reliability, and data representation on UDP/IP, and why encapsulation overhead, serialization time, and queueing determine achievable latency. Sound communication architecture assigns each function to the appropriate layer, accounts for cross-layer concerns such as time, security, and safety, and verifies behavior with packet-level measurement on the real network.

**Related Topics**

- TCP/IP stack internals, congestion control, and socket programming
- Time-Sensitive Networking (IEEE 802.1) and deterministic Ethernet
- Industrial Ethernet protocols: EtherCAT, PROFINET, EtherNet/IP, and Modbus TCP
- DDS and RTPS: discovery, QoS policies, and transport options
- Time synchronization with IEEE 1588 PTP and gPTP
- Network security for robots: TLS, MACsec, DDS-Security, and OPC UA security
- Wireless networking for mobile robots: Wi-Fi roaming, 5G, and private cellular
- Functional-safety communication and the black channel principle
## OSI Reference Model Layers in Industrial Context


### Overview

The **OSI (Open Systems Interconnection) Reference Model**, defined in ISO/IEC 7498-1 (and ITU-T X.200), divides network communication into **seven layers**. Each layer offers services to the layer above it, uses services from the layer below it, and communicates with its peer layer on the remote system through a **protocol**. The model is a conceptual framework, not an implementation: real protocol suites (TCP/IP, fieldbuses) map onto it only approximately.

In industrial networks the OSI model is useful for three reasons:

- It gives a **common vocabulary** for comparing very different technologies (for example, Modbus RTU, PROFIBUS, PROFINET, EtherNet/IP, OPC UA, MQTT).
- It supports **systematic troubleshooting**, by isolating a fault to a layer (cabling, addressing, transport, application semantics).
- It clarifies **where each function lives**, such as determinism (layers 1-2 and scheduling), routing (layer 3), reliability (layer 4), and data semantics (layers 6-7).

Many fieldbuses implement only a subset of the layers. The IEC 61158 and IEC 61784 fieldbus standards follow a **collapsed three-layer profile** (physical, data link, application), with layers 3-6 typically empty or merged. This is a key difference from IT networks and is examined in detail below.

**Key Points**

- The OSI model has seven layers: Physical (1), Data Link (2), Network (3), Transport (4), Session (5), Presentation (6), Application (7).
- Industrial protocols frequently **collapse or skip layers** to reduce latency, memory use, and cost.
- Real-time industrial Ethernet variants (PROFINET RT, EtherCAT, POWERLINK, SERCOS III) often **bypass layers 3-4** for their real-time channels and operate directly at layer 2.
- OSI is a **reference**, not a specification: mapping a given protocol to layers involves judgment, and published mappings differ between sources. [Mappings shown here are common conventions, not normative.]
- Layer boundaries matter for **security** (for example, layer 3 segmentation, layer 7 application filtering) and for **diagnostics** (cable testers at layer 1, protocol analyzers at layers 2-7).

### Key Terminology

| Term | Definition |
| --- | --- |
| PDU (Protocol Data Unit) | The unit of data at a given layer (bit, frame, packet, segment, data) |
| SDU (Service Data Unit) | Data received from the layer above, to be encapsulated |
| Encapsulation | Wrapping an upper-layer PDU with a header (and sometimes trailer) at each lower layer |
| Peer-to-peer communication | Logical exchange between the same layer on two different nodes |
| Service Access Point (SAP) | Interface point where a layer offers services to the layer above |
| MTU | Maximum Transmission Unit; largest PDU a link can carry |
| Collapsed architecture | A stack that omits or merges OSI layers (typical of fieldbuses) |
| Cut-through / store-and-forward | Switch forwarding modes affecting latency |
| Determinism | Ability to guarantee a bounded delivery time |
| Gateway | A device that translates between different protocol stacks, often up to layer 7 |

### The Seven Layers at a Glance

```mermaid
flowchart TD
    L7[Layer 7: Application<br/>Services for applications, industrial object models]
    L6[Layer 6: Presentation<br/>Data encoding, syntax, encryption]
    L5[Layer 5: Session<br/>Dialog and connection management]
    L4[Layer 4: Transport<br/>End-to-end delivery, ports, reliability]
    L3[Layer 3: Network<br/>Logical addressing, routing]
    L2[Layer 2: Data Link<br/>Framing, MAC addressing, medium access, error detection]
    L1[Layer 1: Physical<br/>Signals, media, connectors]
    L7 --> L6 --> L5 --> L4 --> L3 --> L2 --> L1
```

| Layer | Name | PDU | Core Function | Typical Industrial Devices / Protocols |
| --- | --- | --- | --- | --- |
| 7 | Application | Data / message | Services and data models used by applications | Modbus, CIP, OPC UA, MQTT, PROFINET IO services, CANopen SDO/PDO, HART commands |
| 6 | Presentation | Data | Encoding, serialization, encryption | Data types, endianness, OPC UA binary/JSON encoding, TLS (often placed here or at 4-5) |
| 5 | Session | Data | Dialog control, session setup, synchronization | OPC UA sessions, CIP connections (Forward_Open), MQTT sessions (arguably) |
| 4 | Transport | Segment / datagram | End-to-end delivery, multiplexing by port, reliability | TCP, UDP, (fieldbuses: usually absent) |
| 3 | Network | Packet | Logical addressing, routing | IP, ICMP, routers, L3 switches, firewalls |
| 2 | Data Link | Frame | Framing, MAC addressing, medium access, error detection | Ethernet MAC, CAN data link, PROFIBUS FDL, HDLC-like framing, Modbus RTU frame, switches |
| 1 | Physical | Bit / symbol | Electrical, optical, and mechanical signaling | RS-485, RS-232, CAN PHY, Ethernet PHY (copper, fiber), M12 connectors, IO-Link PHY |

### Layer 1: Physical Layer

#### Function

The physical layer defines how bits are transmitted as signals over a medium: voltage levels, encoding, timing, connectors, pin assignments, cable types, and topology limits. It does not interpret the bits.

#### Industrial Considerations

Industrial physical layers must tolerate conditions absent in office networks:

- **Electromagnetic interference** from drives, welders, and switchgear.
- **Vibration, temperature extremes, moisture, dust, and chemicals.**
- **Long distances** (fieldbus segments of hundreds of meters to kilometers).
- **Hazardous areas**, requiring intrinsic safety in some process plants.
- **Power over the bus** (PROFIBUS PA, FOUNDATION Fieldbus H1, IO-Link, Single Pair Ethernet with PoDL).

#### Common Industrial Physical Layers

| Technology | Medium and Signaling | Notes |
| --- | --- | --- |
| RS-232 | Single-ended serial, point-to-point | Short distances; legacy devices, configuration ports |
| RS-485 | Differential, multidrop, twisted pair | Basis of Modbus RTU, PROFIBUS DP; termination and biasing required |
| RS-422 | Differential, point-to-multipoint | Full-duplex, 4-wire |
| CAN (ISO 11898) | Differential, dominant/recessive bits | Wired-AND bus behavior enables bitwise arbitration |
| PROFIBUS PA / FF H1 (IEC 61158-2) | Manchester-encoded 31.25 kbit/s, bus-powered | Intrinsically safe options for hazardous areas |
| Ethernet 10/100/1000BASE-T | Twisted pair, up to 100 m per segment | Industrial variants use M12 connectors and ruggedized cable |
| Ethernet fiber (100BASE-FX, 1000BASE-SX/LX) | Optical fiber | Immunity to EMI, galvanic isolation, long distance |
| Single Pair Ethernet (IEEE 802.3cg 10BASE-T1L/T1S, 802.3bw 100BASE-T1) | One twisted pair, optional power | 10BASE-T1L targets long reach (up to 1000 m) for field devices; verify details against the standard |
| IO-Link | 3-wire point-to-point, 24 V | Sensor/actuator level |
| WirelessHART / ISA100.11a / IEEE 802.15.4 | 2.4 GHz radio | Wireless field devices |

#### Key Quantities

Signal propagation delay over a cable of length $\ell$ with velocity factor $v_f$ is:

$$t_{prop} = \frac{\ell}{v_f \cdot c}$$

where $c \approx 3 \times 10^8$ m/s. For typical copper twisted pair, $v_f \approx 0.6 \text{ to } 0.7$ (approximately 5 ns/m), so a 100 m link adds roughly 0.5 µs of propagation delay. This becomes significant in tightly synchronized motion systems.

The theoretical maximum channel capacity is given by the Shannon-Hartley theorem:

$$C = B \log_2\left(1 + \frac{S}{N}\right)$$

where $B$ is bandwidth in Hz and $S/N$ is the signal-to-noise ratio. Real links operate well below this limit.

#### Troubleshooting at Layer 1

- Cable and connector faults (breaks, shorts, wrong pinout, water ingress).
- Missing or wrong **termination** on RS-485 and CAN buses.
- **Grounding and shielding** faults causing noise.
- Excessive cable length or too many nodes.
- Tools: multimeter, oscilloscope, cable tester (TDR), fiber power meter, bus diagnostic modules.

**Example**

An RS-485 Modbus RTU trunk with intermittent CRC errors: an oscilloscope shows ringing on the differential signal, indicating a reflection due to a missing 120 Ω termination resistor at the far end. Adding the termination corrects the fault without any protocol change.

### Layer 2: Data Link Layer

#### Function

The data link layer provides reliable-as-configured **node-to-node transfer** over a single link or segment. Its functions include:

- **Framing**: delimiting the start and end of frames.
- **Physical (MAC) addressing**: identifying nodes on the same segment.
- **Media access control (MAC sublayer)**: arbitrating a shared medium (see master-slave, token passing, CSMA/CD, CSMA/CA, TDMA).
- **Error detection** (CRC, parity, checksum) and, in some protocols, error recovery.
- **Flow control** and **logical link control (LLC sublayer)**.
- **Priority and VLAN tagging** (IEEE 802.1Q) in Ethernet.

Layer 2 is the most important layer for **determinism** in industrial networks, since medium access and frame scheduling are decided here.

#### Ethernet Frame (IEEE 802.3 with 802.1Q Tag)

```plaintext
| Preamble+SFD | Dest MAC | Src MAC | 802.1Q Tag (optional) | EtherType | Payload | FCS |
|    8 bytes   | 6 bytes  | 6 bytes |        4 bytes        |  2 bytes  | 46-1500 | 4   |
```

- The **EtherType** field identifies the upper-layer protocol (for example, 0x0800 for IPv4, 0x8892 for PROFINET real-time, 0x88A4 for EtherCAT, 0x88AB for POWERLINK, 0x88CD for SERCOS III, 0x88F7 for PTP). [Verify values against the IEEE registration authority list.]
- The **FCS** is a 32-bit CRC. The generator polynomial for CRC-32 used by Ethernet is:

$$G(x) = x^{32} + x^{26} + x^{23} + x^{22} + x^{16} + x^{12} + x^{11} + x^{10} + x^8 + x^7 + x^5 + x^4 + x^2 + x + 1$$

- Minimum frame size (64 bytes including headers and FCS) and maximum standard payload (1500 bytes) define frame size boundaries.

#### Other Industrial Data Link Layers

| Protocol | Layer 2 Characteristics |
| --- | --- |
| Modbus RTU | Address byte, function code, data, CRC-16; frame delimited by silent intervals (3.5 character times) |
| CAN | 11-bit or 29-bit identifier, up to 8 data bytes (64 bytes in CAN FD), CRC-15/17/21, bit stuffing, non-destructive bitwise arbitration |
| PROFIBUS (FDL) | Token passing between masters, master-slave to slaves, SD/SC/ED delimiters, FCS |
| HDLC-based links | Flags, address, control, CRC; used in some serial protocols |
| IO-Link | Master-controlled M-sequences with checksums |
| WirelessHART / ISA100.11a | TDMA with channel hopping, MAC integrated with security |

#### Switching and Bridging

Ethernet **switches** operate at layer 2. They learn source MAC addresses into a **forwarding table** (MAC address table) and forward frames only to the relevant port. Industrial managed switches add:

- **VLANs** (IEEE 802.1Q) for traffic separation.
- **QoS** (IEEE 802.1p priority) for real-time traffic.
- **Redundancy protocols** (RSTP, MRP, PRP, HSR).
- **Time synchronization** (IEEE 1588 PTP, IEEE 802.1AS).
- **Time-Sensitive Networking** features (IEEE 802.1Qbv scheduled traffic, 802.1Qbu frame preemption, 802.1CB frame replication).
- **LLDP** (IEEE 802.1AB) for neighbor discovery, used by PROFINET for topology detection.
- **IGMP snooping** for multicast control.

Switch latency depends on forwarding mode:

| Mode | Behavior | Latency |
| --- | --- | --- |
| Store-and-forward | Receives the entire frame, verifies FCS, then forwards | Frame length dependent; adds $\approx t_{frame}$ per hop |
| Cut-through | Forwards after reading the destination address | Low, roughly constant, but may forward corrupted frames |

For store-and-forward, the per-hop serialization delay for a frame of $L$ bytes at link rate $R$ is:

$$t_{ser} = \frac{8L}{R}$$

For example, a 1500-byte frame at 100 Mbit/s takes $t_{ser} = 120$ µs per hop, which shows why long chains of switches add noticeable latency.

#### Troubleshooting at Layer 2

- Duplicate MAC addresses, MAC table overflow, and loops (broadcast storms).
- Speed/duplex mismatches causing late collisions or CRC errors.
- VLAN misconfiguration and trunk mismatch.
- Spanning tree or ring protocol misbehavior.
- Tools: managed switch counters (FCS errors, drops), port mirroring with Wireshark, protocol analyzers.

**Example**

A PROFINET IO device intermittently loses its connection. Switch counters show rising FCS errors on the port. The cause is a damaged M12 connector introducing bit errors; frames fail the CRC and are discarded, so cyclic data is lost until the watchdog trips. Replacing the cable resolves it.

### Layer 3: Network Layer

#### Function

The network layer provides **logical addressing** and **routing** across multiple links and networks. It allows communication between nodes that are not on the same layer-2 segment.

In IT and industrial Ethernet networks, this is typically **IP** (IPv4 and IPv6). Fieldbuses generally have **no network layer**: nodes are addressed directly by data-link address on a single segment.

#### IPv4 Essentials for Industrial Networks

- A 32-bit address is split into a network portion and a host portion by the **subnet mask** (or CIDR prefix length).
- **Private address ranges** (RFC 1918) are commonly used in plant networks: 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16.
- The number of usable hosts in a subnet with prefix length $p$ is:

$$N_{hosts} = 2^{(32 - p)} - 2$$

For a /24 subnet, $N_{hosts} = 2^{8} - 2 = 254$.

- **Default gateway**: the router address a device uses to reach other subnets.
- **ARP** (resolving IP to MAC) is technically a layer 2/3 boundary protocol.
- **ICMP** provides diagnostics (ping, unreachable messages).
- **Multicast** (IGMP) is used for producer-consumer distribution (EtherNet/IP implicit I/O, OPC UA PubSub).
- **NAT** is used at IT/OT boundaries or for machine builders replicating identical machine networks (1:1 NAT); it can complicate protocols that embed addresses in payloads. [Behavior depends on protocol and NAT implementation.]

#### Routing and Layer 3 Devices

| Device | Role |
| --- | --- |
| Router | Forwards packets between IP subnets according to routing tables |
| Layer 3 switch | Switching plus IP routing in hardware, commonly used between VLANs |
| Firewall | Filters traffic between zones by IP, port, and sometimes application protocol |
| Gateway / protocol converter | Translates between stacks (may operate up to layer 7) |

#### Routing Consequences for Industrial Protocols

- **Layer-2-only real-time protocols** (PROFINET RT frames, EtherCAT, POWERLINK, SERCOS III) are **not routable**: they operate only within one broadcast domain. Only their IP-based parts (PROFINET acyclic RPC, configuration) can cross routers.
- **EtherNet/IP** implicit I/O over UDP multicast is routable, but multicast packets often use a **TTL of 1** by default, so they do not cross routers unless the TTL is raised. [Defaults vary; check device documentation.]
- **Modbus TCP, OPC UA, MQTT** are routable and commonly cross plant zones.
- **Routing adds latency and jitter**, so control-level cyclic traffic is usually kept within a single layer-2 domain, while supervisory traffic crosses routers.

#### Industrial Network Architecture Context

The **Purdue Enterprise Reference Architecture** (used in ISA-95 and ISA/IEC 62443 discussions) places layer-3 boundaries between hierarchical levels:

```mermaid
flowchart TD
    E[Level 4-5: Enterprise / Business Network]
    DMZ[Industrial DMZ]
    S[Level 3: Site Operations<br/>MES, Historian]
    A[Level 2: Area Supervisory<br/>SCADA, HMI]
    C[Level 1: Basic Control<br/>PLC, DCS controllers]
    F[Level 0: Process / Field devices<br/>Sensors, actuators, drives]
    E --- DMZ
    DMZ --- S
    S --- A
    A --- C
    C --- F
```

Firewalls and routers at these boundaries enforce the **zones and conduits** concept of ISA/IEC 62443.

#### Troubleshooting at Layer 3

- IP address conflicts and wrong subnet masks or gateways.
- Missing routes, asymmetric routing, or a misconfigured default gateway.
- Firewall rules blocking required ports.
- Multicast TTL and IGMP configuration issues.
- Tools: ping, traceroute, ARP table inspection, routing table inspection.

**Example**

A SCADA server on 192.168.10.0/24 cannot reach a PLC on 192.168.20.0/24. The ping fails at the first hop: the PLC's default gateway was left blank, so replies to the SCADA server's subnet are never routed back. Setting the gateway to the router's interface address on 192.168.20.0/24 fixes it.

### Layer 4: Transport Layer

#### Function

The transport layer provides **end-to-end communication between application processes**. It handles multiplexing through **port numbers**, segmentation, and (optionally) reliability, ordering, and flow and congestion control.

#### TCP vs. UDP

| Feature | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented (three-way handshake) | Connectionless |
| Reliability | Acknowledgment, retransmission | None (application must handle loss) |
| Ordering | Guaranteed in-order delivery | Not guaranteed |
| Flow/congestion control | Yes | No |
| Overhead | Higher (20-byte minimum header) | Lower (8-byte header) |
| Latency behavior | Retransmission adds unpredictable delay | Low, predictable |
| Multicast/broadcast | No | Yes |
| Typical industrial use | Modbus TCP, OPC UA binary, HTTP/HTTPS, MQTT, EtherNet/IP explicit messaging | EtherNet/IP implicit I/O, PROFINET acyclic (over RPC/UDP), SNMP, NTP, OPC UA PubSub, DDS/RTPS |

TCP retransmission timeouts and congestion control make it a poor fit for hard real-time cyclic data, which is why cyclic I/O typically uses UDP (or bypasses layers 3-4 entirely).

#### Common Industrial Port Numbers

| Protocol | Port | Transport |
| --- | --- | --- |
| Modbus TCP | 502 | TCP |
| EtherNet/IP explicit messaging | 44818 | TCP and UDP |
| EtherNet/IP implicit I/O | 2222 | UDP |
| OPC UA (binary, default) | 4840 | TCP |
| MQTT | 1883 (plain), 8883 (TLS) | TCP |
| PROFINET RPC / DCE | 34962-34964 (UDP), plus dynamic RPC ports | UDP |
| S7comm (Siemens) | 102 | TCP |
| DNP3 | 20000 | TCP and UDP |
| IEC 60870-5-104 | 2404 | TCP |
| BACnet/IP | 47808 | UDP |
| SNMP | 161, 162 | UDP |
| HTTPS | 443 | TCP |

[Port assignments follow IANA registrations and vendor conventions; confirm for the specific product and version.]

#### Segmentation and MSS

TCP segments data to fit the path MTU. With an Ethernet MTU of 1500 bytes, IPv4 header of 20 bytes, and TCP header of 20 bytes, the **maximum segment size** is:

$$MSS = MTU - 20 - 20 = 1460 \text{ bytes}$$

#### Industrial Impact

- **TCP connection limits** on small devices restrict the number of simultaneous clients (some PLC or sensor stacks allow only a handful of connections). [Limits vary by device.]
- **Nagle's algorithm and delayed ACK** interactions can add tens to hundreds of milliseconds of latency on small request-response exchanges unless disabled (TCP_NODELAY). [Behavior depends on the operating system and stack.]
- **Keep-alive** settings determine how fast a dead peer is detected.
- Fieldbuses generally have **no transport layer**; segmentation and reliability are handled within the data link or application layer.

#### Troubleshooting at Layer 4

- Blocked or wrong port numbers, firewall filtering.
- TCP resets and retransmissions (visible in packet captures).
- Connection exhaustion on devices.
- Tools: netstat, port scanners (used cautiously in OT), Wireshark TCP analysis.

**Example**

An HMI polling a Modbus TCP server frequently shows 200 ms response times, although the network is idle. A capture reveals Nagle plus delayed ACK interaction on small writes; enabling TCP_NODELAY on the client reduces response times to a few milliseconds.

### Layer 5: Session Layer

#### Function

The session layer establishes, manages, and terminates **dialogs (sessions)** between applications, including synchronization checkpoints and dialog control (half-duplex/full-duplex). In TCP/IP-based systems this layer is not a distinct protocol layer; its functions are performed by the application or by the transport layer.

#### Industrial Interpretation

The session concept appears as:

| Mechanism | Description |
| --- | --- |
| **OPC UA sessions** | Created over a secure channel; carry authentication, subscriptions, and timeouts; session state persists across brief connection interruptions until the session timeout expires |
| **CIP connections** | Forward_Open establishes a connection with connection IDs, RPI, and timeout; Forward_Close terminates it |
| **PROFINET Application Relations (AR)** | Established between an IO controller and an IO device, containing communication relations (CRs) for cyclic and acyclic data |
| **MQTT sessions** | Client sessions with persistent state (subscriptions, queued QoS 1/2 messages) controlled by the Clean Session or Clean Start flag |
| **Modbus TCP** | Uses a TCP connection but has no session semantics beyond the transaction identifier |
| **Engineering tool sessions** | Login, locking, and access rights when connecting to a controller |

These are usually implemented inside the application layer; the mapping to OSI layer 5 is a convention.

#### Connection Supervision

Session-oriented industrial protocols typically define **timeouts and keep-alive** behavior:

$$T_{timeout} = m \cdot T_{update}$$

where $m$ is a multiplier applied to the update or keep-alive interval, giving the time after which the session is considered lost and resources are released. [The multiplier is protocol- and configuration-dependent.]

#### Troubleshooting at Layer 5

- Session timeouts and unexpected session closure.
- Stale or leaked sessions consuming device resources.
- Authentication or certificate failures at session setup (OPC UA).
- Connection ownership conflicts (for example, exclusive owner connections in CIP).

**Example**

A PROFINET IO device shows "AR not established" diagnostics after a controller restart. The controller must re-establish the Application Relation (connect request, parameterization, application ready) before cyclic exchange resumes. The device rejects cyclic frames until this sequence completes.

### Layer 6: Presentation Layer

#### Function

The presentation layer ensures that data sent by one system can be **interpreted** by another. Functions include:

- **Data representation**: data types, byte order (endianness), character encoding.
- **Serialization and encoding**: converting data structures to a byte stream.
- **Compression**.
- **Encryption and decryption** (often placed here conceptually, although TLS is commonly associated with layers 4-6).

#### Industrial Interpretation

| Concern | Examples |
| --- | --- |
| **Byte order** | Modbus uses big-endian for 16-bit registers (with vendor-specific word order for 32-bit values); CANopen and CAN-based protocols are typically little-endian; EtherNet/IP/CIP uses little-endian; PROFINET uses big-endian (network byte order) for many fields |
| **Data types** | INT, DINT, REAL (IEEE 754 single precision), BOOL, STRING, structures and arrays |
| **Encoding** | OPC UA Binary, OPC UA JSON, XML, ASN.1 (used by SNMP and MMS), Protobuf, CBOR, Sparkplug B payloads (Protobuf) |
| **Character sets** | ASCII, UTF-8 (OPC UA strings, MQTT topics) |
| **Security encoding** | TLS records (MQTT over TLS, OPC UA HTTPS), OPC UA message security (signing/encryption at the secure channel level) |

#### Endianness Illustration

A 32-bit floating-point value 123.456 (IEEE 754 single precision, hexadecimal 0x42F6E979) is transmitted as different byte sequences depending on the convention:

```plaintext
Big-endian (network order):            42 F6 E9 79
Little-endian:                         79 E9 F6 42
Modbus 32-bit, "word swapped":         E9 79 42 F6   (registers: [E979][42F6])
Modbus 32-bit, "byte and word swapped": 79 E9 F6 42  (registers: [79E9][F642])
```

Modbus does not define the ordering of multi-register values, so integrators must confirm the **word order** for each device. Errors here produce plausible but wrong values, one of the most common integration mistakes. [Word order is device-specific; consult the device manual.]

#### IEEE 754 Single-Precision Format

$$value = (-1)^{s} \times 2^{(e - 127)} \times \left(1 + \frac{m}{2^{23}}\right)$$

where $s$ is the sign bit, $e$ is the 8-bit biased exponent, and $m$ is the 23-bit mantissa (for normalized numbers).

#### Troubleshooting at Layer 6

- Incorrect byte or word order, scaling, or signedness.
- Mismatched data type definitions (for example, INT vs. UINT).
- Character encoding issues in strings.
- Certificate and cipher suite mismatches in TLS or OPC UA security policies.
- Tools: protocol analyzers with decoders, device documentation, test values (for example, reading a known constant).

**Example**

A temperature transmitter shows 2.4e-38 instead of 23.5 °C on the SCADA screen. The SCADA driver interprets the two Modbus registers with the wrong word order. Changing the driver setting to swap words yields the correct 23.5 value.

### Layer 7: Application Layer

#### Function

The application layer provides the **services and semantics** that industrial applications use: reading and writing variables, invoking methods, subscribing to data, transferring files, and browsing device models. It is where most industrial protocol differences appear.

#### Categories of Application-Layer Protocols

| Category | Examples | Characteristics |
| --- | --- | --- |
| **Simple register-oriented** | Modbus RTU/TCP | Read/write coils and registers by address; no data semantics |
| **Fieldbus application layers** | PROFIBUS DP-V0/V1, FOUNDATION Fieldbus FMS/function blocks, CANopen (CiA 301), DeviceNet | Cyclic and acyclic services, device profiles |
| **Object-oriented industrial protocols** | CIP (EtherNet/IP, DeviceNet, ControlNet, CompoNet), PROFINET IO | Object model (classes, instances, attributes), device profiles, connection management |
| **Motion and drive profiles** | CiA 402 (CANopen drives), PROFIdrive, SERCOS IDNs, CIP Motion | Standardized state machines and control words |
| **Information models and interoperability standards** | OPC UA (with companion specifications such as PackML, Euromap, MTConnect mapping, PLCopen) | Rich data modeling, security, discovery |
| **Utility and SCADA protocols** | DNP3, IEC 60870-5-101/104, IEC 61850 (MMS, GOOSE, Sampled Values) | Event reporting, time-stamped data |
| **Building and process protocols** | BACnet, HART, WirelessHART | Domain-specific object models |
| **IIoT messaging** | MQTT (+ Sparkplug B), AMQP, DDS | Publish-subscribe, brokers, topic namespaces |
| **IT-oriented services** | HTTP/HTTPS, FTP/SFTP, SNMP, NTP, DHCP, DNS, syslog | Web interfaces, configuration, monitoring, time |

#### Example Application-Layer Mapping: CIP Object Model

CIP structures each device as a set of **objects**, each with **classes, instances, and attributes**, addressed by a logical path:

```plaintext
Identity Object:  Class 0x01, Instance 0x01
   Attribute 1: Vendor ID
   Attribute 2: Device Type
   Attribute 7: Product Name
Assembly Object:  Class 0x04, Instance 0x64 (input assembly), Instance 0x65 (output assembly)
```

An explicit message "Get_Attribute_Single" targeting Class 0x01, Instance 0x01, Attribute 0x07 returns the Product Name. Cyclic I/O exchanges the **assembly** data contents.

#### OPC UA as an Application-Layer Standard

OPC UA integrates layers 5-7 functions: **address space** (information model of nodes with NodeIds), **services** (Read, Write, Call, Browse, Subscribe/MonitoredItem), **security** (application authentication, signing, encryption via security policies and certificates), and **transport mappings** (UA TCP binary on port 4840, HTTPS, WebSockets, and PubSub over UDP, MQTT, or AMQP). Its information modeling allows semantic description of devices beyond raw registers.

#### Application-Layer Security

Because layer 7 defines what operations are possible, **authorization** and **access control** are largely enforced here:

- OPC UA: user authentication (username, certificate, token), role-based permissions per node, audit events.
- MQTT: topic-level ACLs at the broker.
- CIP Security: TLS/DTLS-based security for EtherNet/IP.
- Legacy protocols such as Modbus and many fieldbuses have **no authentication or encryption**, so any node with network access can issue write commands. This is a major reason for network segmentation and industrial firewalls with deep packet inspection (function-code filtering). [Some vendors offer secure variants such as Modbus/TCP Security over TLS.]

#### Troubleshooting at Layer 7

- Wrong addresses, object paths, or node IDs.
- Unsupported function codes or services (error responses or exception codes).
- Device profile or firmware incompatibilities.
- Data mapping and scaling errors.
- Permission or authentication failures.
- Tools: protocol-specific clients (Modbus test tools, OPC UA clients such as UaExpert, CIP tools), Wireshark dissectors, engineering software diagnostics.

**Example**

A Modbus TCP client receives exception code 02 (Illegal Data Address) when reading holding register 40001 from a device. The register map uses zero-based addressing in the protocol frame, so the client must request address 0 rather than 1; the documentation's "4xxxx" notation is a convention rather than a frame value. Correcting the offset returns valid data.

### Encapsulation and Data Flow

Each layer adds its own header (and, at layer 2, a trailer). A Modbus TCP request traveling over Ethernet illustrates the process:

```mermaid
flowchart TD
    A[Application data: Function 0x03, Start 0x0000, Qty 0x0002] --> B[Modbus TCP MBAP header added<br/>Transaction ID, Protocol ID, Length, Unit ID]
    B --> C[TCP header added<br/>Source port, Destination port 502, Seq, Ack, Flags]
    C --> D[IP header added<br/>Source IP, Destination IP, Protocol = 6 TCP]
    D --> E[Ethernet header and FCS added<br/>Dest MAC, Src MAC, EtherType 0x0800]
    E --> F[Bits on the wire, Physical layer]
```

```plaintext
Ethernet Frame
+-----------------------------------------------------------------------------+
| Eth Hdr | IP Hdr | TCP Hdr | MBAP Hdr | Modbus PDU (Function + Data) | FCS  |
+-----------------------------------------------------------------------------+
   L2         L3        L4     \______________ L7 (Application) _____________/
```

The receiver removes the headers layer by layer (**decapsulation**), passing each SDU upward until the application receives the Modbus PDU.

### OSI Mapping of Industrial Protocols

The table shows a commonly used mapping. [Mappings are conventional; sources differ on where session and presentation functions belong.]

| Protocol | L1 Physical | L2 Data Link | L3 Network | L4 Transport | L5-L6 | L7 Application |
| --- | --- | --- | --- | --- | --- | --- |
| Modbus RTU | RS-232/RS-485 | Modbus serial line framing (address, CRC) | none | none | none | Modbus function codes |
| Modbus TCP | Ethernet | Ethernet | IP | TCP (port 502) | none | Modbus PDU + MBAP |
| PROFIBUS DP | RS-485 or fiber | FDL (token + master-slave) | none | none | none (or in DP-V1 services) | DP-V0/V1/V2 |
| PROFIBUS PA | IEC 61158-2 (MBP) | FDL | none | none | none | PA profile |
| CANopen | ISO 11898 CAN | CAN (ISO 11898-1) | none | none | none | CiA 301 (NMT, PDO, SDO), profiles |
| DeviceNet | CAN (with DeviceNet-specific PHY and power) | CAN | none | none | connection mgmt | CIP |
| EtherNet/IP | Ethernet | Ethernet | IP | TCP/UDP (44818, 2222) | CIP connections | CIP |
| PROFINET RT | Ethernet | Ethernet (EtherType 0x8892) | none for RT frames (IP for acyclic/config) | none for RT (UDP for RPC) | AR/CR | PROFINET IO |
| PROFINET IRT | Ethernet (with hardware scheduling) | Ethernet with time-slotted schedule | none | none | AR/CR | PROFINET IO |
| EtherCAT | Ethernet | Ethernet (EtherType 0x88A4) with on-the-fly processing | none (optional UDP tunneling) | none | mailbox | CoE, FoE, EoE, SoE |
| POWERLINK | Ethernet | Ethernet with slot scheduling | none for cyclic | none | none | CANopen-based |
| OPC UA | Ethernet (or others) | Ethernet | IP | TCP (4840), or UDP for PubSub | Session, secure channel, encoding | OPC UA services + information model |
| MQTT | Ethernet | Ethernet | IP | TCP (1883/8883) | Session via CONNECT | MQTT |
| HART (wired) | 4-20 mA + FSK | HART data link | none | none | none | HART commands |
| IO-Link | 3-wire 24 V | IO-Link M-sequences | none | none | none | Process data, ISDU, events |

### The Collapsed Fieldbus Stack

IEC 61158 defines the fieldbus reference model with **three layers**: Physical, Data Link, and Application, plus a **user layer** above. Layers 3-6 are omitted intentionally.

```mermaid
flowchart LR
    subgraph OSI Model
    O7[7 Application]
    O6[6 Presentation]
    O5[5 Session]
    O4[4 Transport]
    O3[3 Network]
    O2[2 Data Link]
    O1[1 Physical]
    end
    subgraph Fieldbus Model
    F7[Application Layer<br/>plus User Layer]
    F2[Data Link Layer]
    F1[Physical Layer]
    end
    O7 --> F7
    O6 --> F7
    O5 --> F7
    O4 --> F7
    O3 -.omitted.-> F7
    O2 --> F2
    O1 --> F1
```

**Reasons for collapsing layers:**

- **Latency**: fewer layers reduce processing time and header overhead.
- **Resource constraints**: field devices have limited CPU and memory.
- **Single-segment scope**: routing is unnecessary on a single fieldbus segment.
- **Deterministic operation**: direct medium-access scheduling at layer 2 gives predictable timing.
- **Frame efficiency**: small process data payloads (a few bytes) would be dominated by TCP/IP header overhead.

The header overhead ratio for a small payload illustrates the point. For a 4-byte process value carried in Modbus TCP over Ethernet, the headers are at least 14 (Ethernet) + 20 (IP) + 20 (TCP) + 7 (MBAP) + 1 (function code) + 3 (addressing/data length fields) bytes, before the FCS. The efficiency is:

$$\eta = \frac{P}{P + H}$$

where $P$ is payload bytes and $H$ is total header/trailer bytes; for $P = 4$ and $H \approx 69$, $\eta \approx 5.5\%$. Layer-2 protocols with minimal overhead achieve much higher efficiency for small payloads. [Figures are illustrative; exact overhead depends on the message and stack.]

### Deterministic Communication and the Layer Model

Determinism is achieved by combining features at different layers:

| Layer | Contribution to Determinism |
| --- | --- |
| 1 | Fixed signaling rates, low-jitter PHYs, defined propagation delays |
| 2 | Medium access control (polling, token, TDMA slots), frame priorities (802.1p), time-aware shaping (802.1Qbv), frame preemption (802.1Qbu), scheduled transmission (PROFINET IRT) |
| 3-4 | Avoided in real-time paths, or kept lightweight (UDP with static routing/multicast control) |
| 7 | Cyclic connection configuration, watchdogs, update-time settings |

Time synchronization (IEEE 1588 PTP, IEEE 802.1AS) coordinates clocks across devices and is treated as a cross-layer service, sitting partly at layer 2 (timestamping in hardware) and partly at layer 7 (clock distribution).

### Security Across the Layers

| Layer | Threats | Typical Controls |
| --- | --- | --- |
| 1 | Cable tapping, physical access, jamming (wireless) | Locked cabinets, port locks, fiber, physical access control |
| 2 | MAC flooding, ARP spoofing, rogue devices, VLAN hopping | Port security, 802.1X, DHCP snooping, dynamic ARP inspection, disabling unused ports, MACsec (IEEE 802.1AE) |
| 3 | IP spoofing, unauthorized routing, scanning | Firewalls, ACLs, segmentation per ISA/IEC 62443 zones and conduits, VPNs (IPsec) |
| 4 | Port scanning, SYN floods, session hijacking | Stateful firewalls, rate limiting, TLS/DTLS |
| 5-6 | Session hijack, replay, weak encryption | Session tokens, TLS, OPC UA security policies, certificate management |
| 7 | Unauthorized commands, malformed messages, malware payloads | Authentication and authorization, deep packet inspection, application whitelisting, secure protocol variants, patching |

Defense in depth (a core ISA/IEC 62443 principle) applies controls at several layers simultaneously rather than relying on one.

### Layered Troubleshooting Method

A structured approach moves from the bottom up (or divides the stack in half):

```mermaid
flowchart TD
    S[Symptom: No communication] --> P1{L1: Link LED on?<br/>Cable and power OK?}
    P1 -- No --> F1[Fix cable, connector, power, termination]
    P1 -- Yes --> P2{L2: Frames seen?<br/>FCS errors? Correct VLAN?}
    P2 -- No --> F2[Fix duplex/speed, VLAN, switch config, loops]
    P2 -- Yes --> P3{L3: IP, mask, gateway correct?<br/>Ping works?}
    P3 -- No --> F3[Fix addressing, routing, firewall]
    P3 -- Yes --> P4{L4: Port open?<br/>TCP established?}
    P4 -- No --> F4[Fix port, firewall rule, connection limits]
    P4 -- Yes --> P5{L5-7: Session established?<br/>Correct addresses and data types?}
    P5 -- No --> F5[Fix session/authentication, addressing, encoding]
    P5 -- Yes --> OK[Investigate application logic and timing]
```

| Layer | Quick Checks | Tools |
| --- | --- | --- |
| 1 | Link/activity LEDs, cable continuity, termination, shielding, power supply | Multimeter, cable tester, oscilloscope, fiber meter |
| 2 | Switch port counters, MAC table, VLANs, duplex, loops | Managed switch interface, Wireshark, PROFINET/EtherNet/IP diagnostic tools |
| 3 | IP configuration, ARP, routing, firewall | ping, traceroute, arp, route table |
| 4 | Open ports, connection state, retransmissions | netstat, Wireshark, port checks |
| 5-6 | Session state, security handshake, encoding | Protocol analyzers, OPC UA client logs, certificate viewers |
| 7 | Addresses, function codes, data mapping, device state | Protocol clients, engineering software, vendor diagnostics |

### Common Pitfalls

- **Assuming all industrial protocols have all seven layers**, when fieldbuses collapse layers and real-time Ethernet bypasses layers 3-4.
- **Trying to route layer-2 real-time protocols** (PROFINET RT, EtherCAT, POWERLINK) across IP routers; they are confined to a single broadcast domain (or require tunneling/gateways).
- **Treating OSI as a strict implementation blueprint** and forcing protocols into layers where they do not naturally fit; layer assignments for session and presentation are especially arbitrary.
- **Ignoring layer 1 basics** (termination, grounding, cable quality), which causes a large share of real-world faults that appear to be protocol problems.
- **Endianness and word order mistakes** in Modbus integration.
- **Overlooking that unmanaged switches** provide no VLAN, QoS, or IGMP snooping, harming multicast and real-time performance.
- **Placing time-critical and bulk IT traffic** in the same VLAN and priority class.
- **Assuming TCP guarantees timely delivery**: it guarantees ordered, reliable delivery, not bounded latency.
- **Relying on layer-3 isolation alone** for security, when many attacks exploit layer-7 protocol weaknesses through allowed ports.
- **Exposing legacy protocols** with no authentication (Modbus, S7comm without protection, DNP3 without Secure Authentication) beyond a trusted zone.
- **Confusing the OSI model with the TCP/IP model**: the TCP/IP model has four (or five) layers, merging OSI layers 5-7 into a single application layer.

### OSI vs. TCP/IP Model

| OSI Layer | TCP/IP Model Layer | Notes |
| --- | --- | --- |
| 7 Application | Application | TCP/IP merges layers 5-7 |
| 6 Presentation | Application |  |
| 5 Session | Application |  |
| 4 Transport | Transport | TCP, UDP |
| 3 Network | Internet | IP, ICMP |
| 2 Data Link | Link (Network Access) | Ethernet, Wi-Fi |
| 1 Physical | Link (Network Access) | Some texts show a separate physical layer (five-layer model) |

**Conclusion**

The OSI model gives industrial engineers a structured way to reason about communication systems: physical media and signaling at layer 1, medium access, framing, and determinism at layer 2, addressing and routing at layer 3, end-to-end delivery at layer 4, and sessions, encoding, and application services at layers 5-7. Industrial networks bend the model deliberately: fieldbuses collapse it into three layers for speed and simplicity, real-time Ethernet variants bypass the network and transport layers, and IIoT technologies build fully layered IP-based stacks. Understanding which functions live at which layer, and which layers a given protocol actually implements, is essential for design, integration, security zoning, and troubleshooting.

**Related Topics**

- TCP/IP model and its mapping to industrial protocols
- IEC 61158 and IEC 61784 fieldbus standards and communication profiles
- Ethernet fundamentals: frame format, auto-negotiation, full-duplex operation, and VLAN tagging
- IP addressing, subnetting, and routing design for plant networks
- Industrial Ethernet real-time classes: RT vs. IRT, and Time-Sensitive Networking
- Purdue Model, ISA-95 levels, and ISA/IEC 62443 zones and conduits
- Protocol analysis with Wireshark for Modbus, CIP, PROFINET, and OPC UA
- Endianness, data types, and register mapping in device integration
- OPC UA architecture: information model, services, and security
- Industrial network security: segmentation, firewalls, and deep packet inspection
- Physical layer design: cabling, shielding, grounding, and termination
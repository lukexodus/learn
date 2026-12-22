## OSI Seven Layer Model


### Overview and Purpose

The **OSI (Open Systems Interconnection) Reference Model** is a conceptual framework that divides network communication into seven functional layers. Each layer has a defined responsibility, offers services to the layer above, and consumes services from the layer below. It is formally specified in **ISO/IEC 7498-1** and is technically aligned with **ITU-T X.200**.

In industrial networks, the model is mainly a **common vocabulary and analysis tool**:

- It lets engineers describe where a protocol operates (for example, "Modbus RTU defines Layers 1, 2 and 7").
- It supports modular design, so media, addressing, transport, and application semantics can be selected and replaced independently.
- It structures troubleshooting, security design, and interoperability analysis.
- It is the basis for the fieldbus standards in **IEC 61158**, whose service and protocol specifications are organized around OSI layers.

Real industrial protocols rarely map cleanly onto all seven layers. Many fieldbuses implement only Layers 1, 2 and 7. The model describes and compares them rather than mandating a specific stack.

**Key Points**

- OSI is a **reference model**, not a protocol suite. The original OSI protocol suite (CLNP, TP4, FTAM, and others) was largely displaced by TCP/IP, but the model's terminology remains the standard teaching and diagnostic language.
- Layers 1–4 handle moving data between systems. Layers 5–7 handle dialog, representation, and application meaning.
- Industrial systems add requirements the model does not address directly: determinism, bounded latency, redundancy, and functional safety.

### Historical Context and Standards

| Item | Description |
| --- | --- |
| ISO 7498 (1984) | First publication of the OSI Basic Reference Model |
| ISO/IEC 7498-1:1994 / ITU-T X.200 | Current joint edition of the Basic Reference Model |
| ISO/IEC 7498-2 | Security architecture for OSI |
| IEC 61158 series | Fieldbus specifications; parts -2 (PhL), -3/-4 (DLL services/protocol), -5/-6 (AL services/protocol) |
| IEC 61784 | Communication profile families that select specific IEC 61158 types and other standards |
| IEEE 802 | LAN/MAN standards covering the Physical layer and the MAC portion of the Data Link layer |
| ISO 9506 (MMS) | Manufacturing Message Specification, an OSI Layer 7 protocol still used in IEC 61850 substations |

### Core Concepts of Layered Architecture

#### Entities, Services, and Protocols

- **(N)-entity:** An active element within layer N on one system.
- **Peer entities:** Corresponding layer-N entities on two communicating systems.
- **(N)-protocol:** The rules and formats by which peer entities exchange information.
- **(N)-service:** The capability the (N)-layer offers to the (N+1)-layer.
- **(N)-SAP (Service Access Point):** The interface point where an (N+1)-entity accesses an (N)-service. Examples include a TCP port or an Ethernet EtherType.

A protocol is a horizontal relationship between peers. A service is a vertical relationship between adjacent layers.

#### Protocol Data Units and Encapsulation

Each layer adds control information (the **PCI**, Protocol Control Information, such as headers or trailers) to the data it receives from above (the **SDU**, Service Data Unit). The result is that layer's **PDU**.

$$PDU_N = PCI_N + SDU_N$$



$$SDU_N = PDU_{N+1}$$

On reception, each layer removes its own PCI (decapsulation) and passes the SDU upward.

Related mechanisms include:

- **Segmentation and reassembly:** Splitting a large SDU into multiple PDUs.
- **Multiplexing:** Several (N+1)-connections sharing one (N)-connection.
- **Connection-oriented vs. connectionless:** Connection-oriented service has setup, transfer, and release phases (TCP). Connectionless service sends independent units (UDP, raw Ethernet).

#### Service Primitives

OSI defines four abstract primitive types for specifying services. Many IEC 61158 service specifications use them directly.

| Primitive | Direction | Meaning |
| --- | --- | --- |
| Request | User → Provider | User asks the provider to perform a service |
| Indication | Provider → remote user | Provider informs the remote user that something was requested |
| Response | Remote user → Provider | Remote user answers the indication |
| Confirm | Provider → originating user | Provider informs the originator of the outcome |

An unconfirmed service uses only request and indication. A confirmed service uses all four.

```mermaid
sequenceDiagram
    participant UA as Upper-layer user A
    participant PA as Layer N provider A
    participant PB as Layer N provider B
    participant UB as Upper-layer user B
    UA->>PA: Request
    PA->>PB: Peer PDU
    PB->>UB: Indication
    UB->>PB: Response
    PB->>PA: Peer PDU
    PA->>UA: Confirm
```

**Key Points**

- PDU = PCI + SDU, and one layer's PDU is the next lower layer's SDU.
- Services are vertical, and protocols are horizontal between peers.
- Request/indication/response/confirm is the formal grammar for specifying confirmed services, as seen in fieldbus standards.

### The Seven Layers at a Glance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 515" width="780" height="515" role="img" aria-label="OSI Seven Layer Model (svg_diagram)">
<title>OSI Seven Layer Model (svg_diagram)</title>
<rect x="0" y="0" width="780" height="515" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">OSI Seven Layer Model (svg_diagram)</text>
<text x="130" y="60" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Layer</text>
<text x="315" y="60" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">PDU</text>
<text x="575" y="60" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#334155">Industrial examples</text>
<rect x="20" y="70" width="220" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="250" y="70" width="130" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="390" y="70" width="370" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="35" y="102" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">7 Application</text>
<text x="315" y="102" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Data</text>
<text x="402" y="102" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Modbus function codes, CIP, OPC UA services, MQTT, MMS</text>
<rect x="20" y="130" width="220" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="250" y="130" width="130" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="390" y="130" width="370" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="35" y="162" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">6 Presentation</text>
<text x="315" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Data</text>
<text x="402" y="162" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">ASN.1 BER (MMS), OPC UA binary encoding, JSON, TLS</text>
<rect x="20" y="190" width="220" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="250" y="190" width="130" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<rect x="390" y="190" width="370" height="52" rx="6" fill="#dbeafe" stroke="#334155" />
<text x="35" y="222" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">5 Session</text>
<text x="315" y="222" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Data</text>
<text x="402" y="222" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">CIP connections, OPC UA sessions, MMS association</text>
<rect x="20" y="250" width="220" height="52" rx="6" fill="#dcfce7" stroke="#334155" />
<rect x="250" y="250" width="130" height="52" rx="6" fill="#dcfce7" stroke="#334155" />
<rect x="390" y="250" width="370" height="52" rx="6" fill="#dcfce7" stroke="#334155" />
<text x="35" y="282" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">4 Transport</text>
<text x="315" y="282" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Segment / Datagram</text>
<text x="402" y="282" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">TCP 502, TCP 44818, UDP 2222, TCP 4840</text>
<rect x="20" y="310" width="220" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="250" y="310" width="130" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="390" y="310" width="370" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="35" y="342" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">3 Network</text>
<text x="315" y="342" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Packet</text>
<text x="402" y="342" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">IPv4, IPv6, ICMP, IGMP, routing</text>
<rect x="20" y="370" width="220" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="250" y="370" width="130" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="390" y="370" width="370" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="35" y="402" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">2 Data Link</text>
<text x="315" y="402" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Frame</text>
<text x="402" y="402" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Ethernet, VLAN, PROFINET RT, EtherCAT, CAN, PROFIBUS</text>
<rect x="20" y="430" width="220" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="250" y="430" width="130" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<rect x="390" y="430" width="370" height="52" rx="6" fill="#fef3c7" stroke="#334155" />
<text x="35" y="462" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">1 Physical</text>
<text x="315" y="462" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Bit</text>
<text x="402" y="462" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">RS-485, Cat5e, M12, fiber, 4-20 mA, 10BASE-T1L</text>
<text x="390" y="503" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#334155">Layers 5-7: application services | Layers 1-4: data transport</text>
</svg>

| Layer | Name | PDU | Primary function | Typical devices |
| --- | --- | --- | --- | --- |
| 7 | Application | Data | Services directly used by applications | PLC, HMI, SCADA server, gateway |
| 6 | Presentation | Data | Encoding, syntax, encryption, compression | PLC, OPC UA server, gateway |
| 5 | Session | Data | Dialog control, connection/association management | PLC, OPC UA client/server |
| 4 | Transport | Segment / Datagram | End-to-end delivery, ports, reliability | Hosts, stateful firewalls |
| 3 | Network | Packet | Logical addressing, routing | Routers, Layer 3 switches, firewalls |
| 2 | Data Link | Frame | Framing, MAC addressing, media access, error detection | Switches, bridges, I/O modules |
| 1 | Physical | Bit / Symbol | Signaling, media, connectors | Cables, hubs, repeaters, media converters |

### Layer 1: Physical Layer

**Function:** The Physical layer defines the electrical, optical, radio, and mechanical characteristics needed to transmit raw bits. These include voltage or current levels, bit encoding, timing, connectors, pinouts, cable types, and topology.

**Industrial implementations:**

| Technology | Characteristics (typical values; verify against the standard and device datasheet) |
| --- | --- |
| RS-232 | Point-to-point, single-ended, short distance (about 15 m) |
| RS-422 | Differential, one driver, multiple receivers, full duplex |
| RS-485 (TIA/EIA-485) | Differential multidrop, up to 32 unit loads by the base standard, about 1200 m at low rates, up to about 10 Mbit/s at short range |
| PROFIBUS DP | RS-485 or fiber, 9.6 kbit/s to 12 Mbit/s |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | IEC 61158-2 MBP signaling (Manchester), 31.25 kbit/s, supports bus power and intrinsic safety |
| CAN (ISO 11898-2) | Differential bus, up to 1 Mbit/s (about 40 m at 1 Mbit/s, longer at lower rates) |
| HART | FSK superimposed on 4–20 mA, 1200 Hz for logic 1 and 2200 Hz for logic 0, 1200 bit/s |
| IO-Link (IEC 61131-9) | Three-wire point-to-point, COM1 4.8, COM2 38.4, COM3 230.4 kbaud |
| Industrial Ethernet | 10BASE-T, 100BASE-TX, 1000BASE-T, fiber (100BASE-FX, 1000BASE-SX/LX), M12 D-coded or X-coded connectors |
| 10BASE-T1L (IEEE 802.3cg) | Single Pair Ethernet, 10 Mbit/s, up to about 1000 m, basis of Ethernet-APL for process automation |
| Wireless | IEEE 802.15.4 (WirelessHART, ISA100.11a), IEEE 802.11 |

**Industrial design concerns:**

- **EMI immunity:** Shielded twisted pair, proper shield grounding, separation from power cabling, and fiber in high-noise areas.
- **Termination and biasing:** RS-485 and CAN buses require termination at both ends (commonly 120 Ω). RS-485 also needs bias resistors so that idle lines have a defined state.
- **Galvanic isolation:** Prevents ground loops and protects ports.
- **Environmental protection:** IP67 connectors, temperature ratings, vibration resistance.
- **Hazardous areas:** Intrinsic safety (Ex i) limits energy on field wiring.
- **Power delivery:** PoE, PoDL (Power over Data Lines), and bus power in fieldbus and APL.

**Key Points**

- Layer 1 faults cause most intermittent field problems: loose connectors, missing termination, wrong baud rate, damaged shields.
- A repeater or hub only regenerates signals. It does not interpret frames.

### Layer 2: Data Link Layer

**Function:** The Data Link layer provides reliable transfer of frames between directly connected nodes. It handles framing, physical (MAC or station) addressing, error detection, and media access control.

In IEEE 802 it is divided into two sublayers:

- **LLC (Logical Link Control, IEEE 802.2):** Multiplexes network-layer protocols.
- **MAC (Medium Access Control):** Addressing, framing, and access to the shared medium.

**Media access methods in industrial systems:**

| Method | Used by |
| --- | --- |
| Master/slave polling | Modbus serial, HART, PROFIBUS DP (between master and slave) |
| Token passing | PROFIBUS FDL among masters |
| CSMA/CR (bitwise arbitration) | CAN, CANopen, DeviceNet |
| Full-duplex switched Ethernet | PROFINET, EtherNet/IP, Modbus TCP (no CSMA/CD collisions in practice) |
| Summation frame, on-the-fly processing | EtherCAT |
| TDMA | WirelessHART, SERCOS III (communication cycle with time slots) |
| Time-aware scheduling | IEEE 802.1Qbv (TSN) |

**Error detection:**

- Ethernet: 32-bit CRC (FCS).
- Modbus RTU: 16-bit CRC. Modbus ASCII: LRC.
- CAN: 15-bit CRC.

**Layer 2 services used in industrial Ethernet:**

- **VLANs (IEEE 802.1Q) and priority (802.1p):** Traffic segmentation and prioritization. PROFINET RT uses VLAN priority tagging.
- **Spanning tree (RSTP):** Loop prevention with relatively slow convergence.
- **Media redundancy:** MRP (IEC 62439-2), DLR (ODVA Device Level Ring), PRP and HSR (IEC 62439-3, zero-recovery-time redundancy).
- **Discovery:** LLDP (EtherType 0x88CC) and PROFINET DCP.
- **Time-Sensitive Networking (TSN):** IEEE 802.1AS (time synchronization), 802.1Qbv (scheduled traffic), 802.1Qbu with 802.3br (frame preemption), 802.1CB (seamless redundancy), 802.1Qci (per-stream filtering).

**EtherType values commonly seen in industrial Ethernet:**

| EtherType | Protocol |
| --- | --- |
| 0x0800 | IPv4 |
| 0x86DD | IPv6 |
| 0x8100 | IEEE 802.1Q VLAN tag |
| 0x8892 | PROFINET RT |
| 0x88A4 | EtherCAT |
| 0x88AB | Ethernet POWERLINK |
| 0x88B8 | IEC 61850 GOOSE |
| 0x88BA | IEC 61850 Sampled Values |
| 0x88CC | LLDP |
| 0x88CD | SERCOS III |
| 0x88F7 | IEEE 1588 PTP (Layer 2 transport) |

**Key Points**

- A switch operates at Layer 2 and forwards frames by learned MAC address. A hub operates at Layer 1.
- Many real-time industrial protocols operate directly on Layer 2, bypassing IP and TCP/UDP to reduce latency and jitter. As a consequence they are generally not routable.
- On serial fieldbuses, the station address (for example, Modbus unit address 1–247) functions as a Layer 2 address.

### Layer 3: Network Layer

**Function:** The Network layer provides logical addressing and routing between different networks. It is responsible for path selection, packet forwarding, fragmentation, and error reporting.

**Industrial relevance:**

- **IPv4/IPv6 addressing** of PLCs, drives, and gateways. Industrial IPv4 plans typically give each machine cell its own subnet.
- **Routing between cells and levels:** Layer 3 switches and routers connect machine networks to plant networks.
- **NAT:** Machine builders often use 1:1 NAT so identical machine networks can be replicated at a plant without address conflicts.
- **Multicast:** EtherNet/IP implicit I/O commonly uses IP multicast. IGMP snooping and IGMP querier configuration are needed to prevent multicast flooding.
- **QoS:** DSCP markings prioritize time-critical IP traffic.
- **ICMP:** Used for diagnostics (`ping`) and path discovery.

**Non-routable industrial traffic:** Fieldbus protocols that define only Layers 1, 2 and 7 have no Network layer. PROFINET RT, EtherCAT (native mode), and IEC 61850 GOOSE and SV are carried directly in Ethernet frames and cannot cross a router. Routable variants exist, such as R-GOOSE (IEC 61850-90-5), and EtherCAT can be tunneled over UDP/IP. Behavior varies by implementation.

**Key Points**

- Routers separate broadcast domains and are natural enforcement points for security zones.
- Layer 3 hops add latency and jitter, and routers also stop Layer 2 real-time protocols.

### Layer 4: Transport Layer

**Function:** The Transport layer provides end-to-end communication between applications on different hosts. It uses ports to multiplex multiple conversations and, depending on the protocol, provides reliability, ordering, flow control, and congestion control.

| Feature | TCP | UDP |
| --- | --- | --- |
| Connection | Connection-oriented | Connectionless |
| Reliability | Acknowledgments, retransmission | None |
| Ordering | Guaranteed | Not guaranteed |
| Overhead | 20-byte minimum header | 8-byte header |
| Typical industrial use | Modbus TCP, EtherNet/IP explicit messaging, OPC UA binary, MQTT, IEC 60870-5-104 | EtherNet/IP implicit I/O, PROFINET RPC, BACnet/IP, DNP3 over UDP, OPC UA PubSub |

**Well-known industrial ports:**

| Port | Protocol |
| --- | --- |
| TCP 502 | Modbus TCP |
| TCP 802 | Modbus/TCP Security (TLS) |
| TCP 102 | ISO-on-TCP (RFC 1006): Siemens S7comm, IEC 61850 MMS |
| TCP/UDP 44818 | EtherNet/IP explicit messaging and encapsulation |
| UDP 2222 | EtherNet/IP implicit (I/O) messaging |
| UDP 34964 | PROFINET connection management (DCE/RPC) |
| TCP 4840 | OPC UA binary (opc.tcp) |
| TCP 1883 / 8883 | MQTT / MQTT over TLS |
| TCP/UDP 20000 | DNP3 |
| TCP 2404 | IEC 60870-5-104 |
| UDP 47808 | BACnet/IP |

**Practical considerations:**

- **Small-message latency:** TCP's Nagle algorithm and delayed acknowledgments can add tens to hundreds of milliseconds to small request/response exchanges. Industrial clients often set `TCP_NODELAY`. Exact effects depend on the operating system and stack.
- **Connection limits:** Embedded devices often support only a small number of concurrent TCP connections [Inference: the specific limit varies by device and firmware, so consult the datasheet].
- **Timeouts and keepalives:** TCP timeouts rarely match process timing needs, so applications usually add their own watchdogs.
- **Cyclic I/O uses UDP:** Retransmitting stale cyclic data wastes bandwidth, because the next cycle supersedes it.

### Layer 5: Session Layer

**Function:** The Session layer establishes, manages, and terminates dialogs between applications. In the OSI model it provides dialog control (half-duplex or full-duplex), token management, and synchronization points for recovery.

**Industrial examples:**

- **CIP connections (EtherNet/IP):** Connection Manager services such as Forward_Open and Forward_Close establish connections with a requested packet interval (RPI) and timeout multiplier.
- **OPC UA Session:** CreateSession and ActivateSession create an authenticated session on top of a SecureChannel. Subscriptions and monitored items live within it.
- **MMS association (IEC 61850):** The Initiate service establishes an application association. Full OSI stacks include ISO 8327 session protocol, while modern implementations use TPKT/COTP over TCP.
- **S7 communication:** COTP connection setup precedes the S7 PDU exchange.
- **MQTT sessions:** Client identifier, clean-session or persistent-session settings, keep-alive, and Last Will messages.
- **Modbus TCP:** Largely stateless at the application level. A Transaction Identifier matches responses to requests, but there is no application-layer session.

**Key Points**

- Session functions in the TCP/IP world are usually absorbed into application protocols, which is why Layers 5–7 are often treated as a single "application" group.
- Watchdog and heartbeat timeouts are session-like functions that determine how quickly a controller detects a lost connection.

### Layer 6: Presentation Layer

**Function:** The Presentation layer handles the syntax of exchanged data: encoding and decoding, data type representation, character sets, serialization, and optionally compression and encryption. It ensures that two systems with different internal representations interpret data identically.

**Industrial examples:**

| Mechanism | Description |
| --- | --- |
| ASN.1 BER | Encoding for IEC 61850 MMS and SNMP |
| OPC UA Binary / JSON / XML | Encodings of the OPC UA information model |
| CIP data types | Little-endian encoding with a defined type system |
| Modbus data model | 16-bit registers transmitted big-endian, with no standard for 32-bit values |
| TLS record layer | Encryption and integrity. Its placement across Layers 5–6 (or above Layer 4) is debated and varies by author |

#### Example: Endianness and Word Order

Modbus transmits each 16-bit register most-significant byte first. It does not define how a 32-bit float spans two registers, so devices differ.

**Example**

```python
import struct

value = 123.45
raw = struct.pack(">f", value)           # IEEE 754 float32, big-endian
print("Bytes (ABCD):", raw.hex(" "))

regs = struct.unpack(">HH", raw)         # split into two 16-bit registers
print("Registers    :", [hex(r) for r in regs])

# Correct decode when the device sends the high word first (ABCD)
abcd = struct.unpack(">f", struct.pack(">HH", regs[0], regs[1]))[0]
# Decode assuming the wrong word order (CDAB)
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

The residual in `123.44999694824219` is normal float32 rounding. The wrong word order produces a value that is obviously invalid, which is a useful commissioning check.

### Layer 7: Application Layer

**Function:** The Application layer provides the services that application processes use directly: reading and writing data, subscribing to changes, invoking methods, alarming, file transfer, and device configuration. It defines the semantics of what is communicated.

**Industrial application-layer protocols and services:**

| Protocol | Key application services |
| --- | --- |
| Modbus | Function codes: 0x01 Read Coils, 0x02 Read Discrete Inputs, 0x03 Read Holding Registers, 0x04 Read Input Registers, 0x05 Write Single Coil, 0x06 Write Single Register, 0x0F Write Multiple Coils, 0x10 Write Multiple Registers. Exception responses set the high bit of the function code (FC + 0x80) |
| CIP (EtherNet/IP, DeviceNet, ControlNet) | Object model (classes, instances, attributes) with services such as Get_Attribute_Single and Set_Attribute_Single |
| OPC UA | Browse, Read, Write, Call, Subscribe/MonitoredItems, HistoryRead, and an extensible information model |
| MQTT / Sparkplug B | Publish/subscribe with topic namespace, QoS 0/1/2, retained messages |
| PROFINET IO | Cyclic IO data exchange, acyclic record data read/write, alarms, device identification |
| IEC 61850 | MMS client/server services, plus GOOSE and SV publish/subscribe |
| DNP3 / IEC 60870-5-104 | Telemetry, control, event reporting, time synchronization in utilities |
| BACnet | Building automation objects and services (ReadProperty, SubscribeCOV) |
| HART | Universal, common-practice, and device-specific commands |
| SNMP / NTP / PTP / syslog | Network management, time synchronization, logging |

**Key Points**

- Interoperability at Layer 7 requires agreement on both the services and the data model. Matching Layers 1–4 alone is insufficient.
- Gateways translating between protocols (for example, Modbus RTU to OPC UA) operate at Layer 7 and must map data types, units, scaling, and quality information.

### Encapsulation Walkthrough: Modbus TCP Request

The following traces a "Read Holding Registers" request (2 registers starting at address 0, unit ID 1) through every layer.

```mermaid
flowchart TD
    A["Layer 7: Modbus PDU = FC 0x03 + start address + quantity"] --> B["Layer 7: Modbus TCP ADU = MBAP header + PDU"]
    B --> C["Layer 4: TCP segment = TCP header + ADU, dst port 502"]
    C --> D["Layer 3: IPv4 packet = IP header + TCP segment"]
    D --> E["Layer 2: Ethernet frame = Eth header + IP packet + FCS"]
    E --> F["Layer 1: Bits on 100BASE-TX line"]
```

#### Byte-Level Breakdown

| Layer | Field | Size (bytes) | Example value |
| --- | --- | --- | --- |
| 2 | Destination MAC | 6 | 00:11:22:33:44:55 |
| 2 | Source MAC | 6 | 00:1A:2B:3C:4D:5E |
| 2 | EtherType | 2 | 0x0800 (IPv4) |
| 3 | IPv4 header (no options) | 20 | Protocol = 6 (TCP), Total Length = 52 |
| 4 | TCP header (no options) | 20 | Dst port 502 (0x01F6) |
| 7 | MBAP: Transaction ID | 2 | 0x0001 |
| 7 | MBAP: Protocol ID | 2 | 0x0000 |
| 7 | MBAP: Length | 2 | 0x0006 (Unit ID + PDU = 1 + 5) |
| 7 | MBAP: Unit ID | 1 | 0x01 |
| 7 | PDU: Function code | 1 | 0x03 |
| 7 | PDU: Starting address | 2 | 0x0000 |
| 7 | PDU: Quantity | 2 | 0x0002 |
| 2 | FCS (trailer) | 4 | CRC-32 |

Totals: 14 + 20 + 20 + 7 + 5 = **66 bytes** before the FCS, or **70 bytes** with the FCS. This exceeds the 64-byte Ethernet minimum, so no padding is added. Capture tools typically show 66 bytes because the NIC strips the FCS.

#### Wireshark-Style Decode



```
Frame 1: 66 bytes on wire
Ethernet II, Src: 00:1a:2b:3c:4d:5e, Dst: 00:11:22:33:44:55
Internet Protocol Version 4, Src: 192.168.1.100, Dst: 192.168.1.10
Transmission Control Protocol, Src Port: 49852, Dst Port: 502
Modbus/TCP
    Transaction Identifier: 1
    Protocol Identifier: 0
    Length: 6
    Unit Identifier: 1
Modbus
    Function Code: Read Holding Registers (3)
    Reference Number: 0
    Word Count: 2
```

#### Python Implementation Mapping to Layers

**Example**

```python
import socket
import struct


def build_read_holding_request(transaction_id, unit_id, start_addr, quantity):
    """Layer 7: build the Modbus PDU and wrap it in the MBAP header."""
    function_code = 0x03
    pdu = struct.pack(">BHH", function_code, start_addr, quantity)   # 5 bytes
    length = len(pdu) + 1                                            # + Unit ID
    mbap = struct.pack(">HHHB", transaction_id, 0x0000, length, unit_id)
    return mbap + pdu


def recv_exact(sock, n):
    """Layer 4: TCP is a byte stream, so read exactly n bytes."""
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("Peer closed the connection")
        buf += chunk
    return buf


def read_holding_registers(host, unit_id=1, start=0, qty=2,
                           port=502, tid=1, timeout=2.0):
    request = build_read_holding_request(tid, unit_id, start, qty)

    # Layers 1-3 (Ethernet, IP) are handled by the operating system.
    # Layer 4: TCP connection to port 502.
    with socket.create_connection((host, port), timeout=timeout) as s:
        s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        s.sendall(request)

        header = recv_exact(s, 7)                       # MBAP
        rtid, pid, length, uid = struct.unpack(">HHHB", header)
        body = recv_exact(s, length - 1)                # PDU

    if rtid != tid or pid != 0:
        raise ValueError("Unexpected MBAP header in response")

    fc = body[0]
    if fc & 0x80:                                       # exception response
        raise RuntimeError(f"Modbus exception code {body[1]:#04x}")

    byte_count = body[1]
    return struct.unpack(f">{byte_count // 2}H", body[2:2 + byte_count])


if __name__ == "__main__":
    req = build_read_holding_request(1, 1, 0, 2)
    print("Request ADU:", req.hex(" "))
    # regs = read_holding_registers("192.168.1.10")   # requires a reachable device
    # print("Registers:", regs)
```

**Output**



```
Request ADU: 00 01 00 00 00 06 01 03 00 00 00 02
```

An illustrative response from a device holding the values 10 and 20 would be `00 01 00 00 00 07 01 03 04 00 0a 00 14`, where Length = 7 (Unit ID + FC + byte count + 4 data bytes). Actual device behavior, such as handling of the Unit ID or response timing, varies by vendor.

### Timing and Overhead Calculations

#### Serialization Time and Efficiency (Ethernet)

Serialization time for a frame of $L_{frame}$ bytes (including FCS) on a link of rate $R$ bits/s, with 8 bytes of preamble/SFD and 12 bytes of interframe gap:

$$t_{ser} = \frac{8 \times (L_{frame} + 8 + 12)}{R}$$

For the 70-byte Modbus TCP request at 100 Mbit/s:

$$t_{ser} = \frac{8 \times (70 + 20)}{100 \times 10^{6}} = \frac{720}{10^{8}} = 7.2\ \mu s$$

The ratio of application bytes (7-byte MBAP + 5-byte PDU = 12) to wire bytes (90 including preamble and gap) is:

$$\eta = \frac{12}{90} \approx 0.133$$

Header overhead dominates small industrial messages, which is a reason cyclic I/O protocols pack many process values into one frame.

#### Modbus RTU Polling Time (Serial)

A Modbus RTU character normally uses 11 bits (start, 8 data, parity, stop), so at baud rate $B$:

$$t_{char} = \frac{11}{B}$$

At 19200 baud, $t_{char} = 11/19200 \approx 572.9\ \mu s$. The frame delimiter is a silent interval of at least 3.5 character times, about 2.005 ms. At baud rates above 19200 the specification fixes it at 1.75 ms.

For a Read Holding Registers transaction of 2 registers:

- Request: 8 bytes (address, FC, start, quantity, CRC) → $8 \times 572.9\ \mu s \approx 4.58$ ms
- Response: 9 bytes (address, FC, byte count, 4 data bytes, CRC) → $9 \times 572.9\ \mu s \approx 5.16$ ms
- Two 3.5-character gaps ≈ 4.01 ms
- Assumed slave turnaround: 5 ms (an assumption, which varies by device)

$$T_{transaction} \approx 4.58 + 5.16 + 4.01 + 5 \approx 18.75\ \text{ms}$$



$$T_{scan} = N \times T_{transaction} = 10 \times 18.75 \approx 187.5\ \text{ms}$$

A 10-slave RTU network at 19200 baud therefore refreshes each slave in roughly 190 ms. This is why a design needs timing analysis rather than reliance on nominal speed.

**Key Points**

- Per-message overhead and protocol turnaround, not raw bit rate, often limit industrial update times.
- Real-time Ethernet protocols reduce overhead by bypassing upper layers and by aggregating data (for example, EtherCAT's summation frame).

### Industrial Protocol Stack Mapping

| Protocol | Layer 1 | Layer 2 | Layer 3 / 4 | Layers 5–7 |
| --- | --- | --- | --- | --- |
| Modbus RTU / ASCII | RS-232 / RS-485 | Modbus serial line (addressing, CRC/LRC, framing) | None | Modbus application protocol |
| Modbus TCP | Ethernet | Ethernet II | IP / TCP 502 | Modbus with MBAP header |
| PROFIBUS DP | RS-485 / fiber | FDL (token + master/slave) | None | DP-V0/V1/V2 services |
| PROFIBUS PA | MBP (IEC 61158-2) | FDL | None | DP-V1 and PA profile |
| PROFINET IO (RT) | Ethernet | Ethernet, EtherType 0x8892, VLAN priority | None for cyclic RT; UDP/IP for RPC and acyclic | PROFINET IO services |
| EtherNet/IP | Ethernet | Ethernet II | IP / TCP 44818, UDP 2222 | CIP |
| EtherCAT | Ethernet PHY | EtherType 0x88A4, processed on the fly | None (UDP variant exists) | CoE, FoE, EoE mailbox protocols |
| CANopen | ISO 11898-2 | ISO 11898-1 (CAN frame, arbitration) | None | CiA 301 (SDO, PDO, NMT) |
| DeviceNet | CAN physical | CAN | None | CIP |
| HART | 4–20 mA + FSK | HART frame (master/slave) | None | HART commands |
| IO-Link | 3-wire | IO-Link frame | None | Process data, ISDU |
| OPC UA | Any | Any | TCP 4840 (UA TCP), or UDP/MQTT/AMQP for PubSub | UA Secure Conversation, Session, Services |
| MQTT | Any | Any | TCP 1883 / 8883 | MQTT |
| IEC 61850 GOOSE / SV | Ethernet | EtherType 0x88B8 / 0x88BA, multicast | None | GOOSE / SV encoding |
| IEC 61850 MMS | Ethernet | Ethernet | TCP 102 (ISO-on-TCP) | MMS (ISO 9506) |
| DNP3 | Serial or Ethernet | DNP3 data link layer (serial) | TCP/UDP 20000 | DNP3 transport function + application layer |
| BACnet/IP | Ethernet | Ethernet | UDP 47808 | BVLC + BACnet |

#### The Collapsed Three-Layer Fieldbus Model

Fieldbus systems optimized for cyclic control of small data amounts typically implement only:

- **Layer 1 (Physical)**
- **Layer 2 (Data Link)**
- **Layer 7 (Application)**

Layers 3–6 are omitted or folded into Layer 2 and Layer 7. This reduces processing overhead and latency and simplifies low-cost devices. IEC 61158 follows this approach for many fieldbus types. DNP3 and IEC 60870-5 define a similar reduced stack known as the **Enhanced Performance Architecture (EPA)**, in which a transport function is added between the link and application layers.

**Key Points**

- Absence of Layers 3 and 4 means a protocol cannot be routed and is confined to one Layer 2 domain or bus segment.
- Gateways connect such segments to IP networks by terminating the fieldbus stack and re-originating data on the other side.

### OSI vs. TCP/IP

| Aspect | OSI model | TCP/IP model |
| --- | --- | --- |
| Layers | 7 | 4 (Link, Internet, Transport, Application) or 5 when Physical is separated |
| Origin | ISO / ITU-T, formal standards process | IETF, evolved from ARPANET implementations |
| Nature | Reference model that preceded its protocols | Protocol suite from which the model was derived |
| Session and Presentation | Separate layers | Absorbed into the Application layer |
| Strictness | Formal service definitions per layer | Pragmatic, with layer violations common |
| Modern role | Teaching, troubleshooting, and fieldbus standards vocabulary | Dominant implementation basis |

| OSI layer | TCP/IP layer |
| --- | --- |
| 7, 6, 5 | Application |
| 4 | Transport |
| 3 | Internet |
| 2, 1 | Network Access / Link |

### Real-Time Ethernet and Layer Bypass

Standard Ethernet with TCP/IP is not deterministic because of queuing delays, retransmissions, and shared buffers. Industrial Ethernet systems address this at different layers:

| Approach | Layer modified | Examples |
| --- | --- | --- |
| Direct Layer 2 mapping with priority | 2 | PROFINET RT (EtherType 0x8892 with VLAN priority) |
| Dedicated time slots | 2 | PROFINET IRT, SERCOS III, Ethernet POWERLINK |
| On-the-fly frame processing | 2 | EtherCAT |
| Standard stack with prioritization | 3–4 | EtherNet/IP implicit I/O with DSCP, Modbus TCP |
| Time-aware scheduling | 2 | TSN (IEEE 802.1Qbv, 802.1AS) |

Cycle times vary widely by technology, device capability, and configuration. Cycle times from hundreds of microseconds down to tens of microseconds are achievable with specialized hardware, while standard TCP-based polling is typically in the tens to hundreds of milliseconds. Verify figures against vendor documentation.

**Key Points**

- Bypassing Layers 3–4 trades routability for determinism.
- TSN adds deterministic scheduling and redundancy to standard Ethernet at Layer 2, so multiple protocols can share one network.

### Layer-by-Layer Security

| Layer | Threats | Controls |
| --- | --- | --- |
| 1 | Cable tapping, jamming, unauthorized port access | Locked cabinets, port blockers, fiber media, shielded cabling |
| 2 | MAC flooding, ARP spoofing, VLAN hopping, rogue devices | Port security, IEEE 802.1X, MACsec (IEEE 802.1AE), Dynamic ARP Inspection, VLAN segmentation, storm control |
| 3 | IP spoofing, unauthorized routing, reconnaissance | ACLs, firewalls, IPsec, network segmentation |
| 4 | Port scanning, connection exhaustion, unauthorized sessions | Stateful firewalls, port allow-lists, rate limiting |
| 5–6 | Eavesdropping, tampering, replay | TLS/DTLS, OPC UA SecureChannel (Sign or SignAndEncrypt), certificate management |
| 7 | Unauthorized commands, malformed messages, malicious writes | Authentication and authorization, role-based access, function-code allow-listing via deep packet inspection, CIP Security, Modbus/TCP Security |

**IEC 62443** structures industrial security around **zones** (groups of assets with common security requirements) and **conduits** (controlled communication paths between zones). Conduits are typically enforced with Layer 3/4 firewalls and, where needed, Layer 7 inspection.

The **Purdue Model** (Levels 0–5) is a separate hierarchical architecture of plant functions (field devices, control, supervision, operations, enterprise). It is not a communication layering model like OSI, although the two are often used together when drawing network and security diagrams.

Many legacy industrial protocols (Modbus, DNP3 without Secure Authentication, PROFIBUS) provide no authentication or encryption at the application layer. Protection must come from lower-layer and perimeter controls.

### Layered Troubleshooting

A **bottom-up** approach starts at Layer 1 and works upward, because a fault at a lower layer makes every higher layer fail.

```mermaid
flowchart TD
    S["Symptom: device not responding"] --> L1{"L1: link LED on and cabling or termination OK?"}
    L1 -- No --> F1["Fix cabling, connectors, termination, power, baud rate"]
    L1 -- Yes --> L2{"L2: MAC visible, no CRC errors, correct VLAN?"}
    L2 -- No --> F2["Check switch ports, VLAN, duplex, MAC table, ring protocol state"]
    L2 -- Yes --> L3{"L3: IP, mask, gateway correct and ping succeeds?"}
    L3 -- No --> F3["Fix addressing, routing, firewall ICMP rules"]
    L3 -- Yes --> L4{"L4: TCP or UDP port reachable?"}
    L4 -- No --> F4["Check firewall, service state, connection limits"]
    L4 -- Yes --> L7{"L5 to L7: valid request and response?"}
    L7 -- No --> F5["Check unit ID, addresses, function codes, security policy, encoding"]
    L7 -- Yes --> OK["Issue lies in application logic or configuration"]
```

**Example**

```bash
# Layer 3: reachability
ping -c 4 192.168.1.10

# Layer 2: ARP resolution (confirms the device answers on the local segment)
arp -n | grep 192.168.1.10

# Layer 4: is the Modbus TCP port open?
nc -vz 192.168.1.10 502

# Capture traffic for analysis
tcpdump -i eth0 -nn 'tcp port 502'
```

Command options and output vary by operating system and tool version.

**Useful Wireshark display filters:**

| Filter | Purpose |
| --- | --- |
| `eth.type == 0x8892` | PROFINET RT frames |
| `pn_rt` | PROFINET RT dissector |
| `ecat` | EtherCAT frames |
| `goose` | IEC 61850 GOOSE |
| `tcp.port == 502` | Modbus TCP traffic |
| `modbus` | Modbus dissector |
| `enip` / `cip` | EtherNet/IP and CIP |
| `tcp.analysis.retransmission` | TCP retransmissions |

**Typical symptoms by layer:**

| Symptom | Likely layer |
| --- | --- |
| No link light, intermittent serial CRC errors | 1 |
| CRC/FCS errors, duplex mismatch, excessive collisions or drops, broadcast storm | 2 |
| Ping fails across subnets, wrong gateway, duplicate IP | 3 |
| Connection refused or timed out, firewall block, connection limit reached | 4 |
| Session timeouts, certificate or security-policy errors | 5–6 |
| Exception code 0x02 (Illegal Data Address), wrong scaling, swapped words | 6–7 |

### Limitations and Common Misconceptions

- **Strict layering is rare in practice.** Real protocols span several layers, and cross-layer optimization is common in industrial systems.
- **Some technologies resist classification.** TLS, VPN tunnels, MPLS ("Layer 2.5"), and OPC UA's secure channel are placed differently by different authors.
- **"Layer 8" informally refers to the user or organization.** It is not part of the model.
- **Industrial concerns are outside the model.** OSI does not address determinism, functional safety (IEC 61508, PROFIsafe, CIP Safety with a "black channel" approach), or redundancy semantics.
- **Layer numbers are used loosely in product marketing.** "Layer 2 switch" and "Layer 3 switch" are conventions that describe forwarding capability.

### Practical Design Guidelines

1. **Select protocols by the layers they cover.** A protocol that skips Layers 3–4 cannot cross a router, so plan gateways or tunnels accordingly.
2. **Segment at Layer 2 and Layer 3.** Use VLANs and subnets per cell or function, and place firewalls at zone conduits.
3. **Separate real-time and best-effort traffic.** Use priority tagging or TSN, and configure IGMP snooping where multicast is used.
4. **Document the full stack per link.** For each connection, record the physical medium, data link protocol, addressing, ports, and application protocol.
5. **Validate timing analytically and by measurement.** Calculate serialization, polling, and turnaround times, then verify with captures.
6. **Plan data representation.** Agree on endianness, word order, scaling, units, and data types between devices at integration time.
7. **Apply defense in depth across layers.** Do not rely on a single control, particularly for protocols lacking native security.

**Conclusion**

The OSI Seven Layer Model gives industrial engineers a precise vocabulary for describing, designing, securing, and troubleshooting communication systems. Physical media and signaling sit at Layer 1, framing and media access at Layer 2, addressing and routing at Layer 3, end-to-end delivery at Layer 4, and dialog, representation, and application semantics at Layers 5–7. Industrial protocols frequently implement only a subset of these layers, such as the Layer 1/2/7 fieldbus stack, or bypass layers entirely for deterministic performance. Understanding which layers a given protocol implements explains its routability, latency, security posture, and integration requirements.

**Related Topics**

- TCP/IP Reference Model and Protocol Suite
- Encapsulation, Segmentation, and Multiplexing
- IEC 61158 Fieldbus Data Link and Application Layer Types
- Master/Slave, Producer/Consumer, and Publish/Subscribe Communication Models
- Industrial Ethernet Protocols (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP)
- Time-Sensitive Networking (TSN) Standards
- Network Redundancy Protocols (RSTP, MRP, DLR, PRP, HSR)
- OPC UA Architecture and Security
- IEC 62443 Zones and Conduits
- The Purdue Enterprise Reference Architecture
- Packet Capture and Protocol Analysis with Wireshark
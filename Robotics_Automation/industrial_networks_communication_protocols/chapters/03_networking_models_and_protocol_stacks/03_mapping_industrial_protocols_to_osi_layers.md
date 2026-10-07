## Mapping Industrial Protocols to OSI Layers


### Overview

The **OSI (Open Systems Interconnection) reference model** is a seven-layer conceptual framework (Physical, Data Link, Network, Transport, Session, Presentation, Application) that partitions network functionality into layers with well-defined responsibilities. Industrial protocols were developed by different vendors, standards bodies, and consortia, and very few implement all seven layers. Most industrial protocols follow one of three patterns:

1. **Collapsed stack (3-layer "Enhanced Performance Architecture")**: Only Layers 1, 2, and 7 are implemented, with Layers 3-6 omitted to reduce latency and overhead (e.g., Modbus RTU, PROFIBUS, CAN, DeviceNet).
2. **Ethernet/IP-based stack**: Standard Ethernet (Layers 1-2), IP (Layer 3), TCP/UDP (Layer 4) with an industrial application layer on top (e.g., Modbus TCP, EtherNet/IP, OPC UA, MQTT).
3. **Ethernet with modified Layer 2**: Standard Ethernet PHY with real-time-optimized Layer 2 handling that bypasses or supplements the IP stack (e.g., PROFINET RT/IRT, EtherCAT, POWERLINK, SERCOS III).

**Key Points**

- The OSI model is a reference, not an implementation blueprint. Many protocol specifications map only approximately to OSI layers, and documents from different standards bodies may assign the same function to different layers. Treat any mapping as an analytical aid.
- Removing layers reduces protocol overhead and latency, which is why fieldbus protocols favor the 3-layer collapsed model.
- The TCP/IP model (Link, Internet, Transport, Application) is more commonly used to describe Ethernet-based industrial protocols, with OSI Layers 5-7 collapsed into a single Application layer.

### The OSI Layers in an Industrial Context

| Layer | Name | Core Function | Typical Industrial Concerns |
| --- | --- | --- | --- |
| 7 | Application | Services exposed to application processes | Read/write registers, object dictionaries, device profiles, alarms |
| 6 | Presentation | Data representation, encoding, encryption | Byte ordering, data type encoding, serialization (e.g., CDR, XML, JSON, binary) |
| 5 | Session | Dialog control, connection management | Session establishment, keep-alive, subscriptions |
| 4 | Transport | End-to-end delivery, segmentation, reliability | TCP vs. UDP selection, ports, flow control |
| 3 | Network | Logical addressing and routing | IP addressing, routing between subnets, multicast |
| 2 | Data Link | Framing, MAC addressing, media access, error detection | Master/slave polling, token passing, CSMA/CD, TDMA, CRC |
| 1 | Physical | Signaling, media, connectors | RS-485, RS-232, 100BASE-TX, fiber, M12 connectors, 4-20 mA loops |

### Master Mapping Table

The table below is a commonly used approximation. Exact layer assignments vary by specification and by author.

| Protocol | L1 Physical | L2 Data Link | L3 Network | L4 Transport | L5-L7 (Session/Presentation/Application) |
| --- | --- | --- | --- | --- | --- |
| **Modbus RTU** | RS-232 / RS-485 | Master/slave framing, CRC-16 | - | - | Modbus application protocol (function codes) |
| **Modbus TCP** | Ethernet | Ethernet | IP | TCP (port 502) | Modbus application protocol + MBAP header |
| **PROFIBUS DP/PA** | RS-485 / MBP (IEC 61158-2) | FDL (token passing + master/slave) | - | - | DP-V0/V1/V2 services, PA profiles |
| **DeviceNet** | CAN physical (ISO 11898) | CAN (CSMA/BA), CAN ID arbitration | - | - | CIP application layer |
| **CANopen** | CAN physical | CAN data link | - | - | CANopen application layer, object dictionary, PDO/SDO |
| **HART** | 4-20 mA analog with FSK overlay | Master/slave, byte framing | - | - | HART commands, device descriptions |
| **Foundation Fieldbus H1** | IEC 61158-2 (31.25 kbit/s) | Link Active Scheduler | - | - | Fieldbus Message Specification, function blocks |
| **EtherNet/IP** | Ethernet | Ethernet | IP | TCP (explicit, port 44818) / UDP (implicit I/O, port 2222) | CIP (Common Industrial Protocol) |
| **PROFINET RT** | Ethernet | Ethernet (EtherType 0x8892) | - (RT frames bypass IP) | - | PROFINET RT services; DCP, RPC use UDP/IP for non-RT |
| **PROFINET IRT** | Ethernet (with hardware support) | Time-scheduled Ethernet (TDMA) | - | - | PROFINET IRT services |
| **EtherCAT** | Ethernet | EtherCAT "on-the-fly" processing (EtherType 0x88A4) | - | - | CoE, SoE, FoE, EoE mailbox protocols |
| **POWERLINK** | Ethernet | Ethernet with polling/slot scheme (EtherType 0x88AB) | - | - | CANopen-based application layer |
| **SERCOS III** | Ethernet | Time-slotted cyclic frames | - | - | SERCOS application services and IDNs |
| **OPC UA** | Any (typically Ethernet) | Ethernet | IP | TCP (opc.tcp) or HTTPS/WebSockets | Session, Secure Channel, services, information model |
| **MQTT** | Ethernet / cellular | Ethernet / cellular link | IP | TCP (1883, 8883 for TLS) | MQTT publish/subscribe |
| **BACnet/IP** | Ethernet | Ethernet | IP | UDP (47808) | BACnet application layer |
| **DNP3** | Serial / Ethernet | DNP3 data link (frames, CRC) | - / IP | - / TCP or UDP (20000) | DNP3 application layer (with pseudo-transport function) |
| **IEC 61850 (MMS/GOOSE)** | Ethernet | Ethernet (GOOSE EtherType 0x88B8) | IP (MMS only) | TCP (MMS only) | MMS, GOOSE, Sampled Values |
| **IEC 60870-5-104** | Ethernet | Ethernet | IP | TCP (2404) | 104 APCI/ASDU |
| **AS-Interface** | Two-wire unshielded cable | Master/slave polling, APM modulation | - | - | AS-i profiles and messaging |
| **IO-Link** | 3-wire point-to-point | Master/device cyclic and on-request data | - | - | Process data, ISDU, events |

### Architecture Patterns

#### Pattern 1: Collapsed 3-Layer Stack

Serial and CAN-based fieldbuses omit Layers 3-6. Layer 7 talks directly to Layer 2. This reduces per-message overhead and simplifies implementations on resource-limited devices.

```mermaid
flowchart TB
    subgraph OSI["OSI 7-Layer Reference"]
        direction TB
        O7["7 Application"]
        O6["6 Presentation"]
        O5["5 Session"]
        O4["4 Transport"]
        O3["3 Network"]
        O2["2 Data Link"]
        O1["1 Physical"]
        O7 --- O6 --- O5 --- O4 --- O3 --- O2 --- O1
    end
    subgraph EPA["Collapsed Fieldbus Stack (e.g., Modbus RTU, PROFIBUS DP)"]
        direction TB
        F7["7 Application"]
        F2["2 Data Link"]
        F1["1 Physical"]
        F7 --- F2 --- F1
    end
    O7 -.-> F7
    O2 -.-> F2
    O1 -.-> F1
```

#### Pattern 2: Ethernet/IP Stack

Protocols such as Modbus TCP, EtherNet/IP, and OPC UA reuse commodity Ethernet, IP, and TCP/UDP. Layers 5-7 functionality is embedded in the application protocol.

```mermaid
flowchart TB
    A["Application Layer<br/>(Modbus, CIP, OPC UA, MQTT)"]
    T["Transport Layer<br/>(TCP / UDP)"]
    N["Network Layer<br/>(IPv4 / IPv6)"]
    D["Data Link Layer<br/>(Ethernet MAC, IEEE 802.3)"]
    P["Physical Layer<br/>(100BASE-TX, 1000BASE-T, Fiber)"]
    A --> T --> N --> D --> P
```

#### Pattern 3: Real-Time Ethernet

Real-time Ethernet variants keep the Ethernet physical layer but replace or bypass the standard Layer 2 media access and Layer 3/4 processing for time-critical traffic.

```mermaid
flowchart LR
    subgraph RT["Real-Time Path"]
        RA["Application (I/O data)"] --> RL2["Real-time Layer 2<br/>(EtherType-based, scheduled)"] --> RP["Ethernet PHY"]
    end
    subgraph NRT["Non-Real-Time Path"]
        NA["Application (config, diagnostics)"] --> NT["UDP / TCP"] --> NI["IP"] --> NL2["Ethernet MAC"] --> NP["Ethernet PHY"]
    end
```

### Layer-by-Layer Mapping Detail

#### Layer 1: Physical

Industrial physical layers must tolerate electrical noise, long cable runs, and harsh environments.

- **RS-485**: Differential signaling, multi-drop, up to 32 unit loads per segment without repeaters (more with modern low-load transceivers), typical maximum length 1200 m at low data rates. Used by Modbus RTU and PROFIBUS DP.
- **RS-232**: Single-ended, point-to-point, short distances (~15 m).
- **CAN (ISO 11898-2)**: Differential, dominant/recessive bit levels, up to 1 Mbit/s at short lengths.
- **IEC 61158-2 (MBP)**: Manchester Bus Powered, 31.25 kbit/s, used for intrinsically safe process automation (PROFIBUS PA, Foundation Fieldbus H1).
- **Industrial Ethernet**: IEEE 802.3 100BASE-TX / 1000BASE-T with industrial connectors (M12, RJ45 with IP67 housings), plus fiber options for long distances and immunity to EMI.
- **4-20 mA + HART**: Analog current loop with a superimposed Frequency Shift Keying (FSK) digital signal.

#### Layer 2: Data Link

Layer 2 in industrial systems performs framing, error detection, and, critically, **medium access control**, which determines determinism.

| Access Method | Protocols | Determinism |
| --- | --- | --- |
| Master/slave polling | Modbus RTU, AS-Interface, IO-Link | Deterministic given master cycle |
| Token passing | PROFIBUS (between masters) | Bounded token rotation time |
| CSMA/BA (bitwise arbitration) | CAN, DeviceNet, CANopen | Deterministic for highest-priority IDs |
| CSMA/CD (legacy) | Shared-medium Ethernet | Non-deterministic |
| Full-duplex switched | Modern Ethernet | Deterministic when combined with prioritization |
| Time-slotted (TDMA) | PROFINET IRT, SERCOS III, POWERLINK | Hard real-time |
| Summation frame / on-the-fly | EtherCAT | Hard real-time |

**Error detection** commonly uses CRC: Modbus RTU uses CRC-16 (polynomial $x^{16} + x^{15} + x^2 + 1$), CAN uses a 15-bit CRC, and Ethernet uses a 32-bit CRC (FCS).

#### Layer 3: Network

Layer 3 is present only in IP-based protocols. Fieldbus protocols usually omit it because single-segment networks do not require routing.

- **IP addressing** provides routing across plant, site, and enterprise networks.
- **Multicast** (e.g., IGMP-managed) is used for producer/consumer models in EtherNet/IP implicit messaging.
- Layer 2 real-time protocols (PROFINET RT, EtherCAT, POWERLINK, GOOSE) are typically **not routable** without gateways or tunneling because they do not use IP.

#### Layer 4: Transport

| Protocol | Transport | Rationale |
| --- | --- | --- |
| Modbus TCP | TCP 502 | Reliable request/response |
| EtherNet/IP explicit | TCP 44818 | Reliable configuration and diagnostics |
| EtherNet/IP implicit I/O | UDP 2222 | Low-latency cyclic I/O, unicast or multicast |
| OPC UA | TCP (binary, opc.tcp) or HTTPS/WSS | Reliable session-oriented transport |
| MQTT | TCP 1883 / 8883 (TLS) | Ordered, reliable delivery |
| BACnet/IP | UDP 47808 | Lightweight broadcast-friendly transport |
| IEC 60870-5-104 | TCP 2404 | Reliable telecontrol |

#### Layers 5-7: Session, Presentation, Application

Most industrial protocols merge these layers.

- **Session**: OPC UA defines Secure Channels and Sessions; MQTT defines persistent sessions and keep-alive; EtherNet/IP uses CIP connections established through Forward Open requests.
- **Presentation**: Data encoding (e.g., OPC UA binary encoding, CIP data types, Modbus 16-bit registers with implementation-defined byte/word order for multi-register values), and security (TLS, OPC UA message signing/encryption).
- **Application**: Device services and data models. Examples: Modbus function codes, CIP object model, PROFINET GSDML device descriptions, EtherCAT CoE object dictionary, OPC UA information model.

### Detailed Protocol Mappings

#### Modbus RTU

- **L1**: RS-485 or RS-232.
- **L2**: Frame delimited by 3.5-character silent intervals; slave address (1 byte), function code, data, CRC-16.
- **L7**: Function codes (e.g., `0x03` Read Holding Registers, `0x06` Write Single Register, `0x10` Write Multiple Registers).

**Example**: Read 2 holding registers starting at address 0 from slave 1



```
Request:  01 03 00 00 00 02 C4 0B
|  |  |___|  |___|  |___|
|  |  addr   qty    CRC-16
|  function code (0x03)
          slave address
```

#### Modbus TCP

Modbus TCP replaces the serial framing and CRC with the TCP/IP stack and adds the **MBAP (Modbus Application Protocol) header**.



```
Transaction ID (2) | Protocol ID (2) = 0 | Length (2) | Unit ID (1) | PDU (function code + data)
```

**Example**: Same read request encoded for TCP



```
00 01 00 00 00 06 01 03 00 00 00 02
|___| |___| |___| |  |  |___| |___|
 TID  PID   Len  UID FC  addr   qty
```

The CRC is omitted because TCP and Ethernet already provide checksums and frame check sequences.

#### PROFIBUS DP

- **L1**: RS-485 (9.6 kbit/s to 12 Mbit/s) or fiber.
- **L2**: Fieldbus Data Link (FDL) with hybrid token passing between masters and master/slave polling of slaves.
- **L7**: DP-V0 (cyclic I/O), DP-V1 (acyclic, alarms), DP-V2 (isochronous, slave-to-slave). Layers 3-6 are absent.

#### CAN-Based Protocols (CANopen, DeviceNet)

- **L1/L2**: CAN 2.0A/B, 11-bit or 29-bit identifier, bitwise arbitration.
- **CANopen L7**: Object Dictionary, PDO (Process Data Objects, real-time), SDO (Service Data Objects, configuration), NMT (Network Management), SYNC, EMCY.
- **DeviceNet L7**: CIP over CAN, with the predefined master/slave connection set.

#### EtherNet/IP and CIP

CIP (Common Industrial Protocol) is media-independent: the same object model and services are carried over Ethernet (EtherNet/IP), CAN (DeviceNet), and other networks (ControlNet).

| CIP Function | Transport |
| --- | --- |
| Explicit messaging (configuration, diagnostics) | TCP 44818 (encapsulation) |
| Implicit messaging (cyclic I/O) | UDP 2222 |
| Device discovery (ListIdentity) | UDP 44818 |

#### PROFINET

PROFINET carries several traffic classes over the same Ethernet wire:

| Class | Mechanism | Typical Cycle |
| --- | --- | --- |
| NRT (Non-Real-Time) | Standard TCP/UDP/IP (DCP uses Layer 2; RPC uses UDP) | Milliseconds to seconds |
| RT (Real-Time) | Ethernet frames with EtherType 0x8892 and VLAN priority tagging, bypassing IP/TCP/UDP | ~1-10 ms |
| IRT (Isochronous Real-Time) | Time-scheduled communication with dedicated bandwidth reservation, requires hardware ASIC support | <1 ms, low jitter |

#### EtherCAT

EtherCAT processes frames **on the fly**: each slave reads its addressed data and inserts its own data into the frame as it passes through, so a single frame can service the entire segment.

- **L2**: EtherType 0x88A4 (with an optional UDP encapsulation for crossing IP networks).
- **L7**: Mailbox protocols include CoE (CANopen over EtherCAT), SoE (SERCOS over EtherCAT), FoE (File over EtherCAT), and EoE (Ethernet over EtherCAT).

#### OPC UA

OPC UA is a platform-independent, service-oriented architecture spanning multiple OSI layers in its own stack.

| OPC UA Stack Element | Approximate OSI Layer |
| --- | --- |
| Transport (UA TCP, HTTPS, WebSockets) | 4 |
| Secure Channel (signing, encryption, key negotiation) | 5-6 |
| Session and Subscriptions | 5 |
| Encoding (UA Binary, JSON, XML) | 6 |
| Services and Information Model | 7 |

OPC UA PubSub additionally supports UDP multicast and Ethernet Layer 2 (with TSN) transports, alongside broker-based MQTT and AMQP.

#### MQTT (Industrial IoT)

- **L4**: TCP (optionally TLS on 8883).
- **L5-L7**: Broker-mediated publish/subscribe with topic hierarchy, QoS levels 0/1/2, retained messages, and Last Will and Testament.
- **Sparkplug B** adds a defined topic namespace and payload encoding (Protobuf) on top of MQTT to provide industrial semantics.

### Example: Building a Protocol-to-Layer Lookup

The following Python snippet models a mapping as data, which is useful for documentation generators, network inventory tools, or educational tooling.

```python
from dataclasses import dataclass, field
from typing import Optional

@dataclass
class ProtocolMapping:
    name: str
    l1: str
    l2: str
    l3: Optional[str] = None
    l4: Optional[str] = None
    application: str = ""
    routable: bool = False
    notes: list[str] = field(default_factory=list)

MAPPINGS = [
    ProtocolMapping(
        name="Modbus RTU",
        l1="RS-485",
        l2="Master/slave framing + CRC-16",
        application="Modbus function codes",
    ),
    ProtocolMapping(
        name="Modbus TCP",
        l1="Ethernet",
        l2="Ethernet",
        l3="IP",
        l4="TCP/502",
        application="Modbus PDU + MBAP",
        routable=True,
    ),
    ProtocolMapping(
        name="PROFINET RT",
        l1="Ethernet",
        l2="Ethernet (EtherType 0x8892)",
        application="PROFINET RT services",
        routable=False,
        notes=["RT frames bypass IP; DCP and RPC use other mechanisms"],
    ),
    ProtocolMapping(
        name="EtherNet/IP",
        l1="Ethernet",
        l2="Ethernet",
        l3="IP",
        l4="TCP/44818 + UDP/2222",
        application="CIP",
        routable=True,
    ),
]

def stack_summary(m: ProtocolMapping) -> str:
    layers = [
        ("L7", m.application),
        ("L4", m.l4),
        ("L3", m.l3),
        ("L2", m.l2),
        ("L1", m.l1),
    ]
    return " | ".join(f"{k}: {v}" for k, v in layers if v)

if __name__ == "__main__":
    for m in MAPPINGS:
        print(f"{m.name:14s} -> {stack_summary(m)} (routable={m.routable})")
```

**Output**



```
Modbus RTU     -> L7: Modbus function codes | L2: Master/slave framing + CRC-16 | L1: RS-485 (routable=False)
Modbus TCP     -> L7: Modbus PDU + MBAP | L4: TCP/502 | L3: IP | L2: Ethernet | L1: Ethernet (routable=True)
PROFINET RT    -> L7: PROFINET RT services | L2: Ethernet (EtherType 0x8892) | L1: Ethernet (routable=False)
EtherNet/IP    -> L7: CIP | L4: TCP/44818 + UDP/2222 | L3: IP | L2: Ethernet | L1: Ethernet (routable=True)
```

### Illustration: Frame Encapsulation Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="monospace" font-size="12">
<title>Frame Encapsulation Comparison (svg_diagram)</title>
<text x="360" y="20" text-anchor="middle" font-weight="bold">Frame Encapsulation Comparison (svg_diagram)</text>
<text x="10" y="50" font-weight="bold">Modbus RTU</text>
<rect x="10" y="58" width="90" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="55" y="80" text-anchor="middle">Address</text>
<rect x="100" y="58" width="90" height="34" fill="#dcfce7" stroke="#14532d" />
<text x="145" y="80" text-anchor="middle">Function</text>
<rect x="190" y="58" width="170" height="34" fill="#fef9c3" stroke="#713f12" />
<text x="275" y="80" text-anchor="middle">Data</text>
<rect x="360" y="58" width="90" height="34" fill="#fee2e2" stroke="#7f1d1d" />
<text x="405" y="80" text-anchor="middle">CRC-16</text>
<text x="10" y="130" font-weight="bold">Modbus TCP</text>
<rect x="10" y="138" width="80" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="50" y="160" text-anchor="middle">Eth Hdr</text>
<rect x="90" y="138" width="60" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="120" y="160" text-anchor="middle">IP</text>
<rect x="150" y="138" width="60" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="180" y="160" text-anchor="middle">TCP</text>
<rect x="210" y="138" width="80" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="250" y="160" text-anchor="middle">MBAP</text>
<rect x="290" y="138" width="90" height="34" fill="#dcfce7" stroke="#14532d" />
<text x="335" y="160" text-anchor="middle">Function</text>
<rect x="380" y="138" width="130" height="34" fill="#fef9c3" stroke="#713f12" />
<text x="445" y="160" text-anchor="middle">Data</text>
<rect x="510" y="138" width="70" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="545" y="160" text-anchor="middle">FCS</text>
<text x="10" y="210" font-weight="bold">PROFINET RT</text>
<rect x="10" y="218" width="80" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="50" y="240" text-anchor="middle">Eth Hdr</text>
<rect x="90" y="218" width="80" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="130" y="240" text-anchor="middle">VLAN Tag</text>
<rect x="170" y="218" width="90" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="215" y="240" text-anchor="middle">0x8892</text>
<rect x="260" y="218" width="80" height="34" fill="#dbeafe" stroke="#1e3a8a" />
<text x="300" y="240" text-anchor="middle">FrameID</text>
<rect x="340" y="218" width="170" height="34" fill="#fef9c3" stroke="#713f12" />
<text x="425" y="240" text-anchor="middle">Cyclic I/O Data</text>
<rect x="510" y="218" width="70" height="34" fill="#e5e7eb" stroke="#374151" />
<text x="545" y="240" text-anchor="middle">FCS</text>
</svg>

### Practical Considerations

#### Routability and Segmentation

- **Routable** (IP-based): Modbus TCP, EtherNet/IP, OPC UA, MQTT, BACnet/IP, IEC 104. These can traverse routers and firewalls, making them suitable for cross-subnet and IT/OT integration, with the accompanying security exposure.
- **Layer 2 only**: PROFINET RT/IRT, EtherCAT (native), POWERLINK, SERCOS III, IEC 61850 GOOSE. These are confined to a broadcast domain and require gateways, VLAN design, or tunneling for wider reach.

#### Security by Layer

| Layer | Typical Controls | Notes |
| --- | --- | --- |
| 1 | Physical access control, port locking, shielded cabling | Fieldbus segments are often unauthenticated by design |
| 2 | VLANs, port security (MAC filtering), 802.1X, MACsec | Layer 2 industrial protocols rely on segmentation |
| 3 | Firewalls, ACLs, IPsec, segmentation per IEC 62443 zones and conduits | Applies only to IP-based protocols |
| 4 | TLS, DTLS | Modbus TCP has no native security; a Modbus/TCP Security variant exists that wraps it in TLS |
| 7 | OPC UA security policies, role-based access, signing and encryption | OPC UA includes built-in application-layer security |

#### Determinism vs. Interoperability Trade-off

Protocols that stay close to the wire (collapsed stack, real-time Layer 2) achieve low latency and jitter but reduce interoperability with IT infrastructure. IP-based protocols gain routing, security tooling, and cloud connectivity at the cost of added latency. Time-Sensitive Networking (TSN, IEEE 802.1) extends standard Ethernet at Layer 2 with time synchronization, scheduled traffic, and frame preemption, allowing real-time and best-effort traffic to coexist.

#### Common Mapping Pitfalls

- Assuming every industrial protocol has a Layer 3 or Layer 4 component. Many do not.
- Treating "Layer 7" as a single uniform concept. Application layers range from simple register access (Modbus) to full information models (OPC UA).
- Assuming Ethernet-based means routable. Real-time Ethernet protocols frequently are not.
- Assigning fixed layer numbers to session and presentation functions. These are typically embedded in the application protocol and assignments are a matter of interpretation. [Inference] Different authors may legitimately place the same function at different layers.

### Wireshark Verification

Protocol layering can be verified empirically with packet captures. Useful display filters:



```
modbus                 # Modbus TCP (port 502)
enip || cip            # EtherNet/IP and CIP
pn_rt || pn_dcp        # PROFINET RT and discovery
ecat                   # EtherCAT
opcua                  # OPC UA binary
mqtt                   # MQTT
s7comm                 # Siemens S7 communication
eth.type == 0x8892     # PROFINET frames by EtherType
eth.type == 0x88a4     # EtherCAT frames by EtherType
eth.type == 0x88b8     # GOOSE frames by EtherType
```

The "Packet Details" pane displays the protocol tree in encapsulation order, which reflects the practical layer mapping for each captured frame. Dissector behavior and available filter names may vary by Wireshark version.

### Conclusion

Mapping industrial protocols to OSI layers clarifies where each protocol implements framing, addressing, reliability, session management, and data semantics. The three dominant patterns are collapsed fieldbus stacks (L1, L2, L7), IP-based stacks (full Ethernet/IP/TCP-UDP/application), and real-time Ethernet (modified Layer 2 with an optional parallel IP path). Understanding these patterns informs design decisions about determinism, routability, security boundaries, and integration between OT and IT networks.

**Related Topics**

- TCP/IP model versus OSI model in industrial networks
- Time-Sensitive Networking (IEEE 802.1 TSN) and its Layer 2 mechanisms
- Encapsulation and frame formats for Modbus, CIP, and PROFINET
- Industrial Ethernet switching, VLANs, and QoS (IEEE 802.1Q/802.1p)
- IEC 62443 zones, conduits, and Purdue Model network segmentation
- Protocol gateways and translators between fieldbus and Ethernet-based protocols
- OPC UA PubSub over UDP, MQTT, and TSN
- Deterministic media access methods (token passing, TDMA, CSMA/BA)
- Wireshark dissection of industrial protocols
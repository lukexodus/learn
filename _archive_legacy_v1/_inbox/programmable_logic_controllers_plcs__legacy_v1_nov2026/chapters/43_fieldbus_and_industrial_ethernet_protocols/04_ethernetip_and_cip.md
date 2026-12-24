## EtherNet/IP and CIP


### Overview and Scope

**EtherNet/IP** (EtherNet/Industrial Protocol) is an industrial application-layer network that carries the **Common Industrial Protocol (CIP)** over standard IEEE 802.3 Ethernet and the TCP/IP suite. The "IP" stands for *Industrial Protocol*, not *Internet Protocol*. Because it uses unmodified Ethernet, IP, TCP and UDP, EtherNet/IP devices share infrastructure with ordinary IT equipment: switches, cabling, routers and diagnostic tools.

**CIP** is the media-independent object-oriented protocol that defines what devices say to each other: objects, services, data types, connection management and device profiles. EtherNet/IP is one *network adaptation* of CIP. The CIP family includes:

| Network | Medium | Role of CIP |
| --- | --- | --- |
| EtherNet/IP | Ethernet (TCP/UDP/IP) | CIP over Ethernet |
| DeviceNet | CAN | CIP over CAN |
| ControlNet | Coax/fiber, time-slotted | CIP over CTDMA |
| CompoNet | Dedicated bit-level bus | CIP over CompoNet |

The same object model on every network lets a message be routed from one CIP network to another through bridging devices without changing the application-level data.

**Governance.** ODVA (Open DeviceNet Vendors Association) owns, publishes and maintains the specifications and runs the conformance program. The CIP Networks Library is organized into volumes, including:

- Volume 1: CIP Common Specification
- Volume 2: EtherNet/IP Adaptation of CIP
- Volume 5: CIP Safety
- Volume 6: CIP Motion
- Volume 8: CIP Security

Vendors register a **Vendor ID** with ODVA. Rockwell Automation/Allen-Bradley is Vendor ID 1.

**Key Points**

- EtherNet/IP = CIP + encapsulation over TCP/UDP + standard Ethernet.
- Two message classes: **explicit** (request/reply, TCP, configuration and diagnostics) and **implicit** (cyclic I/O, UDP, producer/consumer).
- Everything is modeled as **objects** with **classes, instances, attributes and services**, addressed by an **EPATH**.
- Cyclic I/O is established by a **Forward_Open** service sent to the **Connection Manager** object.
- IANA-registered ports: **TCP/UDP 44818** (encapsulation, explicit), **UDP 2222** (implicit I/O), **TCP/UDP 2221** (CIP Security with TLS/DTLS).
- Extensions on the same stack include CIP Sync (time), CIP Motion, CIP Safety, CIP Security, DLR (ring redundancy) and CIP QoS.

### Architecture and Protocol Stack

EtherNet/IP spans layers 5 through 7 of the OSI model and reuses everything below as-is.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img">
<title>EtherNet/IP Protocol Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" stroke="#888888" />
<text x="380" y="30" font-family="sans-serif" font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">EtherNet/IP Protocol Stack (svg_diagram)</text>
<text x="95" y="58" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">OSI Layer</text>
<text x="465" y="58" font-family="sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">EtherNet/IP Implementation</text>
<rect x="20" y="70" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="100" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">7 Application</text>
<rect x="190" y="70" width="550" height="50" fill="#cfe8ff" stroke="#555555" />
<text x="465" y="100" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#111111">CIP Objects and Device Profiles (Identity, Assembly, Parameter, Drive...)</text>
<rect x="20" y="128" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="153" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">5-6 Session /</text>
<text x="95" y="169" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Presentation</text>
<rect x="190" y="128" width="550" height="50" fill="#d8f0d0" stroke="#555555" />
<text x="465" y="158" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#111111">CIP Services, Message Router, Connection Manager, EPATH</text>
<rect x="20" y="186" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="216" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">4 Transport</text>
<rect x="190" y="186" width="270" height="50" fill="#ffe9b8" stroke="#555555" />
<text x="325" y="208" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">TCP 44818</text>
<text x="325" y="225" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">Encapsulation: explicit messaging</text>
<rect x="470" y="186" width="270" height="50" fill="#ffd6b8" stroke="#555555" />
<text x="605" y="208" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">UDP 2222: implicit I/O</text>
<text x="605" y="225" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#111111">UDP 44818: discovery</text>
<rect x="20" y="244" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="274" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">3 Network</text>
<rect x="190" y="244" width="550" height="50" fill="#e6d8f5" stroke="#555555" />
<text x="465" y="274" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#111111">IPv4, ICMP, ARP, IGMP (multicast group management)</text>
<rect x="20" y="302" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="332" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">2 Data Link</text>
<rect x="190" y="302" width="550" height="50" fill="#f5d8d8" stroke="#555555" />
<text x="465" y="332" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#111111">IEEE 802.3 MAC, 802.1Q VLAN, DLR (EtherType 0x80E1)</text>
<rect x="20" y="360" width="150" height="50" fill="#eeeeee" stroke="#555555" />
<text x="95" y="390" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#111111">1 Physical</text>
<rect x="190" y="360" width="550" height="50" fill="#dddddd" stroke="#555555" />
<text x="465" y="390" font-family="sans-serif" font-size="14" text-anchor="middle" fill="#111111">100BASE-TX, 1000BASE-T, fiber, M12 / RJ45 industrial connectors</text>
</svg>

The same stack as a Mermaid flow:

```mermaid
flowchart TD
    A["CIP Application Objects and Device Profiles"] --> B["CIP Services, Message Router, Connection Manager"]
    B --> C["Encapsulation Protocol"]
    C --> D["TCP 44818 - explicit messaging"]
    C --> E["UDP 2222 - implicit I/O"]
    C --> F["UDP 44818 - ListIdentity discovery"]
    D --> G["IPv4"]
    E --> G
    F --> G
    G --> H["Ethernet IEEE 802.3"]
```

#### Well-Known Ports

| Port | Transport | Purpose |
| --- | --- | --- |
| 44818 (0xAF12) | TCP | Encapsulation sessions, explicit messaging, connected explicit (Class 3) |
| 44818 | UDP | Discovery (ListIdentity), unconnected encapsulation |
| 2222 (0x08AE) | UDP | Implicit (I/O) messaging |
| 2221 | TCP / UDP | CIP Security: TLS (TCP) and DTLS (UDP) |

#### Comparison with Other Industrial Ethernet Protocols

| Protocol | Underlying transport | Typical I/O mechanism |
| --- | --- | --- |
| EtherNet/IP | TCP/UDP/IP (UDP 2222 for I/O) | Producer/consumer over UDP, unicast or multicast |
| Modbus TCP | TCP 502 | Client/server polling |
| PROFINET RT | Raw Ethernet (EtherType 0x8892) | Cyclic frames, non-IP real-time channel |
| EtherCAT | Raw Ethernet (EtherType 0x88A4) | Processing-on-the-fly with a master frame |

EtherNet/IP is a "soft real-time" system because it relies on standard Ethernet and UDP/IP. Determinism comes from network design (managed switches, QoS, segmentation), and from CIP Sync/CIP Motion where hard timing is needed.

### CIP Object Model

CIP models every device as a collection of **objects**. Each object belongs to a **class** and has one or more **instances**. Each instance exposes **attributes** (data) and supports **services** (operations).

#### Addressing

Any piece of data is addressed by a logical hierarchy:

$$\text{Class ID} \rightarrow \text{Instance ID} \rightarrow \text{Attribute ID} \; (\rightarrow \text{Member ID})$$

Instance **0** of a class addresses the class itself (class-level attributes such as Revision and Max Instance). Instances **1 and up** are the real object instances.

#### Common Object Classes

| Class Code | Object | Purpose |
| --- | --- | --- |
| 0x01 | Identity | Vendor, device type, product code, revision, serial number, name |
| 0x02 | Message Router | Routes explicit messages to target objects |
| 0x04 | Assembly | Groups attributes from other objects into one I/O data block |
| 0x05 | Connection | Represents a communication link endpoint |
| 0x06 | Connection Manager | Opens/closes connections (Forward_Open, Forward_Close, Unconnected_Send) |
| 0x0F | Parameter | Self-describing configurable parameters |
| 0x29 | Control Supervisor | Drive/motor state machine (profile object) |
| 0x2A | AC/DC Drive | Drive profile object |
| 0x47 | Device Level Ring (DLR) | Ring redundancy |
| 0x48 | Quality of Service (QoS) | DSCP/802.1Q marking configuration |
| 0xF4 | Port | Describes CIP ports of the device |
| 0xF5 | TCP/IP Interface | IP configuration, multicast, TTL |
| 0xF6 | Ethernet Link | Speed, duplex, MAC address, counters |

An EtherNet/IP device must at minimum implement Identity, Message Router, Connection Manager, Assembly (for I/O devices), TCP/IP Interface and Ethernet Link. Exact mandatory sets depend on the device profile.

#### Identity Object (Class 0x01), Instance 1

| Attribute | Name | Type |
| --- | --- | --- |
| 1 | Vendor ID | UINT |
| 2 | Device Type | UINT |
| 3 | Product Code | UINT |
| 4 | Revision | Struct (USINT major, USINT minor) |
| 5 | Status | WORD |
| 6 | Serial Number | UDINT |
| 7 | Product Name | SHORT_STRING |

Common Device Type values: 0x02 AC Drive, 0x07 General Purpose Discrete I/O, 0x0C Communications Adapter, 0x0E Programmable Logic Controller, 0x2B Generic Device (keyable), 0x2C Managed Switch.

#### Common Services

| Code | Service |
| --- | --- |
| 0x01 | Get_Attributes_All |
| 0x02 | Set_Attributes_All |
| 0x03 | Get_Attribute_List |
| 0x04 | Set_Attribute_List |
| 0x05 | Reset |
| 0x06 | Start |
| 0x07 | Stop |
| 0x08 | Create |
| 0x09 | Delete |
| 0x0A | Multiple_Service_Packet |
| 0x0E | Get_Attribute_Single |
| 0x10 | Set_Attribute_Single |
| 0x15 | Restore |
| 0x16 | Save |

Connection Manager services (class 0x06): **Forward_Open 0x54**, **Large_Forward_Open 0x5B**, **Forward_Close 0x4E**, **Unconnected_Send 0x52**, Get_Connection_Data 0x56, Search_Connection_Data 0x57, Get_Connection_Owner 0x5A.

A reply service code is the request service code with bit 7 set: `reply = request OR 0x80`. For example, Get_Attribute_Single (0x0E) replies with 0x8E.

#### CIP Data Types

All multi-byte CIP values are transmitted **little-endian**.

| Type | Size | Notes |
| --- | --- | --- |
| BOOL | 1 byte | 0 or 1 |
| SINT / USINT | 1 byte | Signed / unsigned |
| INT / UINT | 2 bytes |  |
| DINT / UDINT | 4 bytes |  |
| LINT / ULINT | 8 bytes |  |
| REAL | 4 bytes | IEEE 754 single |
| LREAL | 8 bytes | IEEE 754 double |
| BYTE / WORD / DWORD / LWORD | 1/2/4/8 bytes | Bit strings |
| SHORT_STRING | 1 + n bytes | One length byte then characters |
| STRING | 2 + n bytes | UINT length then characters |

#### EPATH Encoding

An **EPATH** is a sequence of segments that identifies a target, such as a class/instance/attribute, a connection point, or a route through ports. Each segment starts with a type byte whose top three bits select the segment type:

| Bits 7-5 | Segment Type |
| --- | --- |
| 000 | Port segment |
| 001 | Logical segment |
| 010 | Network segment |
| 011 | Symbolic segment |
| 100 | Data segment |
| 101 | Data type (constructed) |
| 110 | Data type (elementary) |

For logical segments, bits 4-2 select the logical type and bits 1-0 select the format:

| Logical Type (bits 4-2) | Meaning | Format (bits 1-0) | Meaning |
| --- | --- | --- | --- |
| 000 | Class ID | 00 | 8-bit value |
| 001 | Instance ID | 01 | 16-bit value (preceded by a pad byte) |
| 010 | Member ID | 10 | 32-bit value |
| 011 | Connection Point |  |  |
| 100 | Attribute ID |  |  |
| 101 | Special (e.g., electronic key) |  |  |

Resulting byte codes for 8-bit values: Class **0x20**, Instance **0x24**, Attribute **0x30**, Connection Point **0x2C**. For 16-bit values: Class 0x21, Instance 0x25.

**Example**

Path to *Identity object, instance 1, attribute 7 (Product Name)*:



```
20 01   24 01   30 07
Class=1  Inst=1  Attr=7      (3 words = path size 03)
```

Path to *Assembly object, instance 100 (0x64)* as a connection point:



```
20 04   24 64
```

#### Electronic Key Segment

An electronic key segment (`34 04 ...`) carries Vendor ID, Device Type, Product Code, Major Revision (bit 7 = compatibility flag) and Minor Revision. It is placed in a Forward_Open connection path so the target can verify it is the expected device. Keying modes in engineering tools are typically *Exact Match*, *Compatible Module* and *Disable Keying*. Disabling keying removes a safety net against module substitution errors.

### Encapsulation Protocol

CIP messages are wrapped for transport over TCP/UDP in a 24-byte **encapsulation header** followed by command-specific data. Over TCP the stream has no message boundaries, so a receiver reads the 24-byte header first and then reads exactly `Length` more bytes.

| Offset | Field | Type | Description |
| --- | --- | --- | --- |
| 0 | Command | UINT | Encapsulation command |
| 2 | Length | UINT | Number of bytes after the header |
| 4 | Session Handle | UDINT | Assigned by the target on RegisterSession |
| 8 | Status | UDINT | 0 = success |
| 12 | Sender Context | 8 bytes | Echoed unchanged by the target |
| 20 | Options | UDINT | Must be 0 |

#### Encapsulation Commands

| Code | Command | Use |
| --- | --- | --- |
| 0x0000 | NOP | Keep-alive, no reply |
| 0x0004 | ListServices | Discover supported encapsulation services |
| 0x0063 | ListIdentity | Discovery; returns Identity data (TCP, UDP unicast or broadcast) |
| 0x0064 | ListInterfaces | Optional, list non-CIP interfaces |
| 0x0065 | RegisterSession | Open an encapsulation session |
| 0x0066 | UnRegisterSession | Close a session (no reply) |
| 0x006F | SendRRData | Send unconnected (Request/Reply) CIP data |
| 0x0070 | SendUnitData | Send connected data (Class 3 explicit) |

#### Encapsulation Status Codes

| Status | Meaning |
| --- | --- |
| 0x0000 | Success |
| 0x0001 | Invalid or unsupported command |
| 0x0002 | Insufficient memory on receiver |
| 0x0003 | Poorly formed or incorrect data |
| 0x0064 | Invalid session handle |
| 0x0065 | Invalid length |
| 0x0069 | Unsupported encapsulation protocol revision |

#### Common Packet Format (CPF)

Data inside SendRRData, SendUnitData and the UDP I/O packets is organized as a list of typed items:



```
[Item Count: UINT]
  [Item Type ID: UINT][Item Length: UINT][Item Data ...]
  [Item Type ID: UINT][Item Length: UINT][Item Data ...]
```

| Type ID | Item |
| --- | --- |
| 0x0000 | Null Address (unconnected messages) |
| 0x000C | ListIdentity response |
| 0x00A1 | Connected Address (connection ID) |
| 0x00B1 | Connected Data |
| 0x00B2 | Unconnected Data |
| 0x0100 | ListServices response |
| 0x8000 | Sockaddr Info, O to T |
| 0x8001 | Sockaddr Info, T to O |
| 0x8002 | Sequenced Address (connection ID + sequence number) |

SendRRData and SendUnitData data begins with an **Interface Handle** (UDINT, 0 for CIP) and a **Timeout** (UINT), then the CPF.

#### Discovery with ListIdentity

A scanner can broadcast a ListIdentity request (command 0x0063, zero length) to UDP 44818. Each device replies with a CPF item 0x000C containing: protocol version, a socket address structure, Vendor ID, Device Type, Product Code, Revision, Status, Serial Number, Product Name and State. The socket address fields (`sin_family`, `sin_port`, `sin_addr`) are in **big-endian** network byte order, an exception to the little-endian rule used elsewhere in CIP.

### Explicit and Implicit Messaging

| Aspect | Explicit messaging | Implicit (I/O) messaging |
| --- | --- | --- |
| Purpose | Configuration, diagnostics, on-demand reads/writes | Cyclic real-time process data |
| Transport | TCP 44818 (or UDP 44818 for some unconnected) | UDP 2222 |
| Model | Client/server, request/reply | Producer/consumer |
| Connection | Unconnected (UCMM) or connected (Class 3) | Always connected (Class 0 or 1) |
| Overhead | Full path in each request (unless connected) | Connection ID only; data has no addressing |
| Addressing | Class/Instance/Attribute | Assembly instances defined at Forward_Open |
| Timing | Event-driven | Fixed **RPI** (Requested Packet Interval) |

#### Explicit Message Format

A CIP request:



```
[Service: USINT][Request Path Size: USINT (words)][Request Path: EPATH][Request Data ...]
```

A CIP response:



```
[Reply Service: USINT][Reserved: USINT][General Status: USINT]
[Additional Status Size: USINT (words)][Additional Status: UINT[]][Response Data ...]
```

#### CIP General Status Codes

| Code | Meaning | Code | Meaning |
| --- | --- | --- | --- |
| 0x00 | Success | 0x10 | Device state conflict |
| 0x01 | Connection failure | 0x11 | Reply data too large |
| 0x02 | Resource unavailable | 0x13 | Not enough data |
| 0x03 | Invalid parameter value | 0x14 | Attribute not supported |
| 0x04 | Path segment error | 0x15 | Too much data |
| 0x05 | Path destination unknown | 0x16 | Object does not exist |
| 0x08 | Service not supported | 0x1E | Embedded service error |
| 0x09 | Invalid attribute value | 0x1F | Vendor-specific error |
| 0x0C | Object state conflict | 0x20 | Invalid parameter |
| 0x0E | Attribute not settable | 0x25 | Key failure in path |
| 0x0F | Privilege violation | 0x26 | Path size invalid |

#### Unconnected vs. Connected Explicit Messaging

- **Unconnected (UCMM)**: Each request carries the full path and is sent in SendRRData with a Null Address item and an Unconnected Data item (0x00B2). It is convenient but costs more per message.
- **Connected explicit (Class 3)**: A Forward_Open with transport Class 3 sets up a dedicated connection. Subsequent requests use SendUnitData with a Connected Address item (0x00A1, connection ID) and a Connected Data item (0x00B1, sequence count + CIP message). This lowers overhead and is used by controllers for repeated reads and writes.

#### Routing with Unconnected_Send

Unconnected_Send (service 0x52 to Connection Manager, class 0x06, instance 1) wraps an embedded CIP request together with a **route path**, so a gateway such as an Ethernet communication module can forward it across a backplane or to another CIP network. A route path of `01 00` means "port 1 (backplane), link address 0 (slot 0)".

#### Multiple_Service_Packet

Service 0x0A bundles several CIP requests into one message to the Message Router (class 0x02, instance 1). This reduces round trips and is heavily used by HMI and SCADA drivers.

### Implicit I/O Connections

#### Producer/Consumer Model

In producer/consumer, data is identified by a **connection ID**, not by the destination address of a polling request. A producer transmits its data at a defined rate, and one or more consumers accept it. A single multicast packet can feed several consumers simultaneously, which is more efficient than client/server polling.

The two directions of a connection are named from the originator's point of view:

- **O to T**: Originator to Target (typically controller outputs)
- **T to O**: Target to Originator (typically device inputs)

#### Transport Classes

| Class | Behavior | Typical use in EtherNet/IP |
| --- | --- | --- |
| 0 | Producer/consumer, no sequence count, no acknowledgement | Implicit I/O (no sequence count in data) |
| 1 | Class 0 plus a 16-bit sequence count in the data | Implicit I/O (most common) |
| 3 | Acknowledged, connection-oriented client/server | Connected explicit messaging |

#### Connection Types

| Type | Description |
| --- | --- |
| Exclusive Owner | One originator owns outputs and receives inputs; also supplies configuration |
| Input Only | Originator receives inputs; outputs are not controlled. It uses a heartbeat assembly instance defined by the device |
| Listen Only | Piggybacks on an existing multicast T to O connection owned by another originator; closes if the owner connection closes |
| Redundant Owner | Multiple originators are allowed to own the same connection for controller redundancy |

Input Only and Listen Only heartbeat/listen-only assembly instance numbers are device-specific and documented in the device's EDS file.

#### Connection Establishment

```mermaid
sequenceDiagram
    participant O as Originator (Scanner or PLC)
    participant T as Target (Adapter or I-O device)
    O->>T: TCP connect to port 44818
    O->>T: RegisterSession (0x0065)
    T-->>O: Reply with Session Handle
    O->>T: SendRRData carrying Forward_Open (0x54)
    T-->>O: Forward_Open reply (connection IDs, API values)
    loop Every RPI
        O-)T: UDP 2222 output data (O to T)
        T-)O: UDP 2222 input data (T to O, unicast or multicast)
    end
    O->>T: SendRRData carrying Forward_Close (0x4E)
    T-->>O: Forward_Close reply
    O->>T: UnRegisterSession (0x0066)
```

#### Forward_Open Request Fields

| Field | Type | Description |
| --- | --- | --- |
| Priority / Time_tick | BYTE | Bits 0-3: tick time exponent (tick = $2^n$ ms); bit 4: priority |
| Time-out_ticks | USINT | Number of ticks for the Forward_Open request itself |
| O to T Network Connection ID | UDINT | Connection ID for originator-produced data |
| T to O Network Connection ID | UDINT | Connection ID for target-produced data |
| Connection Serial Number | UINT | Chosen by originator |
| Originator Vendor ID | UINT |  |
| Originator Serial Number | UDINT | Together with the two fields above, uniquely identifies a connection |
| Connection Timeout Multiplier | USINT | Code 0-7, see formula below |
| Reserved | 3 bytes | Zero |
| O to T RPI | UDINT | Microseconds |
| O to T Network Connection Parameters | WORD | See table below |
| T to O RPI | UDINT | Microseconds |
| T to O Network Connection Parameters | WORD | See table below |
| Transport Type / Trigger | BYTE | Direction, production trigger and transport class |
| Connection Path Size | USINT | In 16-bit words |
| Connection Path | EPATH | Configuration, output and input assembly paths, optional key and routing |

Large_Forward_Open (0x5B) uses the same layout but widens each network connection parameters field to a DWORD, which allows connection sizes beyond 511 bytes.

**Network Connection Parameters (WORD)**

| Bits | Field | Values |
| --- | --- | --- |
| 0-8 | Connection size (bytes) | Maximum 511 in standard Forward_Open; includes the sequence count and any Run/Idle header |
| 9 | Fixed / variable | 0 = fixed, 1 = variable |
| 10-11 | Priority | 00 low, 01 high, 10 scheduled, 11 urgent |
| 13-14 | Connection type | 00 null, 01 multicast, 10 point-to-point |
| 15 | Redundant owner | 0 or 1 |

**Transport Type / Trigger (BYTE)**

| Bits | Field |
| --- | --- |
| 7 | Direction: 0 client, 1 server |
| 6-4 | Production trigger: 0 cyclic, 1 change of state, 2 application object |
| 3-0 | Transport class (0, 1, 2 or 3) |

A value of `0x01` (client, cyclic, Class 1) is common for I/O connections.

#### Connection Timeout

The connection watchdog is derived from the RPI and the timeout multiplier code $m$:

$$T_{timeout} = RPI \times 2^{\,m+2}$$

| Multiplier code $m$ | Factor |
| --- | --- |
| 0 | ×4 |
| 1 | ×8 |
| 2 | ×16 |
| 3 | ×32 |
| 4 | ×64 |
| 5 | ×128 |
| 6 | ×256 |
| 7 | ×512 |

If no valid packet arrives within $T_{timeout}$, the consumer closes the connection and the application typically faults or applies fail-safe outputs.

#### Forward_Open Example (Byte Level)

**Example**

An illustrative Forward_Open to a generic I/O adapter. The assembly instances (configuration 0x66, output 0x96, input 0x64) and all sizes are example values. Real values come from the device's EDS or manual.



```
54 02 20 06 24 01            Service 0x54, path size 2 words, path: Class 6, Instance 1
07 0E                        Priority/Time_tick, Timeout_ticks
00 00 00 00                  O->T Connection ID (target assigns)
34 12 00 00                  T->O Connection ID (proposed)
01 00                        Connection Serial Number
34 12                        Originator Vendor ID (example value)
EF BE AD DE                  Originator Serial Number
01                           Timeout multiplier code 1 (x8)
00 00 00                     Reserved
10 27 00 00                  O->T RPI = 10000 us (10 ms)
16 40                        O->T params: 0x4016 = point-to-point, 22 bytes (16 data + 4 Run/Idle + 2 seq)
10 27 00 00                  T->O RPI = 10000 us
12 20                        T->O params: 0x2012 = multicast, 18 bytes (16 data + 2 seq)
01                           Transport: client, cyclic, Class 1
04                           Connection path size: 4 words
20 04 24 66 2C 96 2C 64      Assembly class, config inst 0x66, O->T point 0x96, T->O point 0x64
```

With these values the connection timeout is $10\text{ ms} \times 8 = 80\text{ ms}$.

#### Forward_Open Reply

On success the reply carries service `0xD4` (0x54 OR 0x80), general status 0, then the O to T and T to O connection IDs assigned for the connection, the connection serial number, originator vendor ID and serial number, and the **Actual Packet Intervals (API)** in microseconds for each direction. The API may differ from the requested RPI if the target cannot honor it exactly. The reply also carries an application reply size and optional application reply data.

#### Forward_Open Failure Codes

A failure returns general status 0x01 with a 16-bit extended status:

| Extended Status | Meaning |
| --- | --- |
| 0x0100 | Connection in use or duplicate Forward_Open |
| 0x0103 | Transport class and trigger combination not supported |
| 0x0106 | Ownership conflict |
| 0x0107 | Target connection not found |
| 0x0108 | Invalid network connection parameter |
| 0x0109 | Invalid connection size |
| 0x0111 | RPI not supported |
| 0x0113 | Out of connections |
| 0x0114 | Vendor ID or product code mismatch (electronic keying) |
| 0x0115 | Device type mismatch (electronic keying) |
| 0x0116 | Revision mismatch (electronic keying) |
| 0x0117 | Invalid produced or consumed application path |
| 0x0118 | Invalid or inconsistent configuration application path |
| 0x0203 | Connection timed out |
| 0x0204 | Unconnected request timed out |
| 0x0302 | Network bandwidth not available |
| 0x0315 | Invalid segment type in path |

#### I/O Packet Format on UDP 2222

A Class 1 I/O packet is a CPF with two items:



```
[Item Count = 2]
[Type 0x8002 Sequenced Address][Length = 8][Connection ID: UDINT][Sequence Number: UDINT]
[Type 0x00B1 Connected Data   ][Length = n][CIP Sequence Count: UINT][I/O Data ...]
```

For O to T data, a 4-byte **Run/Idle header** often precedes the I/O data. Bit 0 indicates Run (1) or Idle (0). When the controller is in Program mode the originator sends Idle, and outputs go to their configured idle state. T to O data is commonly sent without a header (modeless).

**Bandwidth per connection.** On-wire bytes for one Class 1 packet carrying $N$ bytes of I/O data (including any Run/Idle header) are: preamble/SFD 8, Ethernet header 14, IP 20, UDP 8, CPF item count 2, sequenced address item 12, connected data item header 4, sequence count 2, data $N$, FCS 4, inter-frame gap 12:

$$B_{packet} = 86 + N \;\text{bytes}$$



$$B_{conn} = \frac{8\,(86 + N)}{RPI} \;\text{bits/s} \quad (RPI \text{ in seconds})$$

**Example**

$N = 20$ bytes at $RPI = 10\text{ ms}$:

$$B_{conn} = \frac{8 \times 106}{0.010} = 84{,}800 \;\text{bits/s}$$

That is about 0.085% of a 100 Mbit/s link per direction. The aggregate packet rate on a controller port is:

$$PPS = \sum_{i=1}^{k} \frac{2}{RPI_i}$$

(each connection produces one packet per direction per RPI). Devices usually specify a maximum packets-per-second rating, and this limit is often reached before link bandwidth is.

### Multicast, IGMP and the TCP/IP Interface Object

When a T to O connection is configured as multicast, the target produces to a multicast group so multiple consumers (for example, Listen Only originators) can receive the same data.

- **IGMP**: Consumers join the multicast group using IGMP. Managed switches should enable **IGMP snooping** with an **IGMP querier** active on the VLAN. Otherwise multicast traffic floods all ports.
- **TTL**: The TCP/IP Interface object (class 0xF5) attribute 8 holds the multicast TTL, with a default of 1. A TTL of 1 means multicast I/O packets are not forwarded by a router. Increase it only when I/O must cross Layer 3 boundaries.
- **Multicast address allocation**: TCP/IP Interface attribute 9 (Mcast Config) carries the allocation control, number of addresses and start address. The default algorithm derives a block of addresses from the 239.192.1.0 base using the host portion of the device's IP address. [Unverified: the exact formula and block size should be confirmed against the specification for the device revision in use.]

#### TCP/IP Interface Object (0xF5) Attributes

| Attribute | Name | Notes |
| --- | --- | --- |
| 1 | Status | DWORD |
| 2 | Configuration Capability | DWORD |
| 3 | Configuration Control | Bits 0-3: 0 static, 1 BOOTP, 2 DHCP |
| 4 | Physical Link Object | Path to the Ethernet Link instance |
| 5 | Interface Configuration | IP, mask, gateway, name servers, domain |
| 6 | Host Name | STRING |
| 8 | TTL Value | Multicast TTL (default 1) |
| 9 | Mcast Config | Multicast allocation |
| 10 | Select ACD | Enable address conflict detection |
| 13 | Encapsulation Inactivity Timeout | Seconds; default 120 |

#### Ethernet Link Object (0xF6) Attributes

Attribute 1 holds interface speed (Mbps), attribute 2 interface flags (link status, duplex, auto-negotiation), attribute 3 the MAC address, attribute 4 interface counters and attribute 5 media counters. Counters such as alignment errors, FCS errors and collisions are often the first diagnostic indication of cabling or duplex problems.

### Device Profiles, EDS Files and Configuration

#### Device Profiles

A **device profile** defines the required objects, assemblies and behaviors for a device type so that devices from different vendors are interchangeable. Examples include AC Drives, Generic Discrete I/O and Communications Adapters. Vendors can add vendor-specific objects and assembly instances (ODVA divides identifier ranges between open/profile-defined and vendor-specific use).

#### Assembly Object

The Assembly object (0x04) exposes a packed byte array of selected attributes. For I/O, instance numbers represent input data, output data and configuration data blocks. Attribute 3 of an Assembly instance is its Data attribute. The originator reaches assemblies in a Forward_Open via connection points.

#### Electronic Data Sheet (EDS)

An **EDS** is a plain-text file describing a device so tools can configure it without custom code. Key sections:

| Section | Content |
| --- | --- |
| `[File]` | File description, creation date, revision |
| `[Device]` | Vendor ID, device type, product code, revision, product name |
| `[Device Classification]` | Network class (e.g., EtherNet/IP) |
| `[ParamClass]` / `[Params]` | Parameter definitions (name, type, min/max/default, units) |
| `[Assembly]` | Assembly instance layouts and sizes |
| `[Connection Manager]` | Supported I/O connections (trigger, sizes, RPI limits, paths) |
| `[Port]` / `[Capacity]` | Port and connection capacity data |

**Example**

An illustrative `[Device]` section (all values are placeholders):



```
[Device]
    VendCode    = 1234;
    VendName    = "Example Vendor";
    ProdType    = 12;
    ProdTypeStr = "Communications Adapter";
    ProdCode    = 42;
    MajRev      = 1;
    MinRev      = 1;
    ProdName    = "Example EIP Adapter";
```

In EDS syntax, `$` begins a comment. Engineering tools use the `[Device]` identity fields to generate the electronic key for the Forward_Open.

### Accessing Controller Tags (Rockwell Logix Extension)

Rockwell Logix 5000 controllers expose tags by name through vendor-specific CIP services layered on the standard messaging. These are a Rockwell extension to CIP, not part of the open ODVA object set, and exact support varies by controller family and firmware.

| Code | Service |
| --- | --- |
| 0x4C | Read Tag |
| 0x4D | Write Tag |
| 0x4E | Read-Modify-Write Tag |
| 0x52 | Read Tag Fragmented |
| 0x53 | Write Tag Fragmented |
| 0x55 | Get Instance Attribute List (symbol browsing) |

Tags are addressed with an **ANSI extended symbolic segment** (`0x91`, length byte, ASCII name, padded to an even length). Common Logix data type codes returned in replies: 0xC1 BOOL, 0xC2 SINT, 0xC3 INT, 0xC4 DINT, 0xC5 LINT, 0xCA REAL, 0xCB LREAL.

**Example**

Read Tag request for a DINT tag named `MyDINT`, element count 1:



```
4C 04 91 06 4D 79 44 49 4E 54 01 00
```

Service 0x4C, path size 4 words, symbolic segment of 6 characters, then the element count. A successful reply for a DINT value of 1000 (0x000003E8):



```
CC 00 00 00 C4 00 E8 03 00 00
```

Reply service 0xCC, reserved, general status 0, additional status size 0, type code 0x00C4 (DINT), then the four data bytes.

**Produced/consumed tags** between Logix controllers use implicit Class 1 connections on the same producer/consumer principle: the producer controller multicasts or unicasts a tag, and consumer controllers open a connection to receive it.

### Practical Example: Reading Identity with Raw Sockets

The following Python script registers an encapsulation session, then reads Identity attributes using Get_Attribute_Single via SendRRData. It uses only the standard library.

```python
import socket
import struct

PLC_IP = "192.168.1.10"   # replace with the target device
PORT = 44818
HDR = "<HHII8sI"          # command, length, session, status, context, options (24 bytes)


def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("socket closed")
        buf += chunk
    return buf


def enip_header(command, length, session=0):
    return struct.pack(HDR, command, length, session, 0, b"\x00" * 8, 0)


def register_session(sock):
    data = struct.pack("<HH", 1, 0)  # protocol version 1, options 0
    sock.sendall(enip_header(0x0065, len(data)) + data)
    _, length, session, status, _, _ = struct.unpack(HDR, recv_exact(sock, 24))
    recv_exact(sock, length)
    if status != 0:
        raise RuntimeError(f"RegisterSession failed: 0x{status:04X}")
    return session


def parse_rr_reply(body):
    item_count = struct.unpack_from("<H", body, 6)[0]
    offset = 8
    cip = None
    for _ in range(item_count):
        item_type, item_len = struct.unpack_from("<HH", body, offset)
        offset += 4
        if item_type == 0x00B2:  # Unconnected Data Item
            cip = body[offset:offset + item_len]
        offset += item_len
    service, _, status, addl_words = cip[0], cip[1], cip[2], cip[3]
    return service, status, cip[4 + 2 * addl_words:]


def get_attribute_single(sock, session, class_id, instance, attribute):
    # 8-bit logical segments only: valid when each ID is <= 255
    path = bytes([0x20, class_id, 0x24, instance, 0x30, attribute])
    cip = bytes([0x0E, len(path) // 2]) + path
    cpf = struct.pack("<IHH", 0, 10, 2)            # interface handle, timeout, item count
    cpf += struct.pack("<HH", 0x0000, 0)           # Null Address Item
    cpf += struct.pack("<HH", 0x00B2, len(cip)) + cip  # Unconnected Data Item
    sock.sendall(enip_header(0x006F, len(cpf), session) + cpf)
    _, length, _, status, _, _ = struct.unpack(HDR, recv_exact(sock, 24))
    body = recv_exact(sock, length)
    if status != 0:
        raise RuntimeError(f"Encapsulation status 0x{status:04X}")
    _, cip_status, data = parse_rr_reply(body)
    if cip_status != 0:
        raise RuntimeError(f"CIP general status 0x{cip_status:02X}")
    return data


with socket.create_connection((PLC_IP, PORT), timeout=3) as s:
    sess = register_session(s)
    vendor = struct.unpack("<H", get_attribute_single(s, sess, 0x01, 1, 1))[0]
    major, minor = get_attribute_single(s, sess, 0x01, 1, 4)
    serial = struct.unpack("<I", get_attribute_single(s, sess, 0x01, 1, 6))[0]
    raw = get_attribute_single(s, sess, 0x01, 1, 7)
    name = raw[1:1 + raw[0]].decode("ascii", errors="replace")
    print(f"Vendor ID    : {vendor}")
    print(f"Revision     : {major}.{minor}")
    print(f"Serial Number: 0x{serial:08X}")
    print(f"Product Name : {name}")
    s.sendall(enip_header(0x0066, 0, sess))  # UnRegisterSession
```

**Output**

Illustrative only. Actual values depend on the device and firmware:



```
Vendor ID    : 1
Revision     : 33.11
Serial Number: 0x00A1B2C3
Product Name : Example Controller
```

The same raw bytes for the first two exchanges, as seen on the wire:



```
RegisterSession request (28 bytes):
65 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00

SendRRData request, Get_Attribute_Single Identity.VendorID (session 0x0A0B0C0D):
6F 00 18 00 0D 0C 0B 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 0A 00 02 00 00 00 00 00 B2 00 08 00 0E 03 20 01 24 01 30 01

SendRRData reply (Vendor ID = 1):
6F 00 16 00 0D 0C 0B 0A 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 02 00 00 00 00 00 B2 00 06 00 8E 00 00 00 01 00
```

A higher-level library can be used instead of hand-built frames. With the open-source `pycomm3` package (API details may vary between versions):

```python
from pycomm3 import LogixDriver

with LogixDriver("192.168.1.10/0") as plc:   # IP address / backplane slot
    print(plc.read("MyDINT"))
    plc.write(("MyDINT", 42))
```

### CIP Extensions on EtherNet/IP

#### Device Level Ring (DLR)

DLR provides single-fault-tolerant ring topologies using devices with embedded two-port switches. A **ring supervisor** (with optional backup supervisors) sends beacon frames around the ring, using EtherType 0x80E1. When a link or node fails, the supervisor detects the missing beacons and reconfigures the ring so traffic flows around the break. Recovery times in the low-millisecond range are commonly cited. [Unverified: actual recovery time depends on beacon interval, node count and device implementation.] Ring-participant devices expose the DLR object (class 0x47) for status.

#### CIP Sync

CIP Sync distributes time across devices using **IEEE 1588-2008 (PTPv2)** over UDP (ports 319 and 320). Devices with synchronized clocks can timestamp inputs and schedule outputs, enabling sequence-of-events recording and coordinated motion without relying on network arrival time.

#### CIP Motion

CIP Motion carries drive control and feedback over EtherNet/IP using CIP Sync for synchronization. Controllers send motion commands and receive position/velocity data in cyclic connections, supporting multi-axis coordination on standard Ethernet.

#### CIP Safety

CIP Safety enables safety-rated communication over the same network as standard control, using a **black channel** approach: the safety layer does not trust the underlying network and adds its own protection. Its mechanisms include:

- CRCs
- time stamps and time expectation (timeouts)
- connection IDs and sequence checks
- a **Safety Network Number (SNN)**, which uniquely identifies the safety subnet and prevents misrouted connections

Safety devices are certified by independent bodies to SIL 3 / PL e capability as applicable. Application validation remains the integrator's responsibility.

#### CIP Security

CIP Security adds device authentication, message integrity and confidentiality:

- **TLS** (over TCP 2221) protects explicit messaging and **DTLS** (over UDP 2221) protects implicit I/O.
- Devices can authenticate with **X.509 certificates** or **pre-shared keys**.
- Integrity-only operation is possible when encryption overhead is a concern.
- Security-enabled devices still support non-secure traffic unless configured to refuse it, so policy must be explicit.

#### Quality of Service (QoS)

The CIP QoS object (class 0x48) lets devices mark traffic with DSCP values (and optionally 802.1Q priority). Commonly cited default DSCP values are: Urgent 55, Scheduled 47, High 43, Low 31 and Explicit messaging 27. Switches must be configured to honor these markings for QoS to have effect.

#### Other Features

- **Address Conflict Detection (ACD)**: Devices probe for duplicate IP addresses at startup and when the address changes (TCP/IP Interface attribute 10).
- **Quick Connect**: A device option that shortens connection startup, relevant for tool changers and other rapidly reconnecting equipment (TCP/IP Interface attribute 12).

### Network Design Guidelines

**RPI selection.** Pick the slowest RPI that meets the process requirement. Faster RPIs raise packet rates on both devices and switches. As a rough estimate, worst-case input-to-output latency through a controller scales with:

$$t_{worst} \approx RPI_{in} + T_{task} + T_{prog} + RPI_{out}$$

where $T_{task}$ is the controller task period and $T_{prog}$ the program execution time. [Inference: actual latency depends on controller architecture, task scheduling and communication module behavior.]

**Topology and switching.**

- Use managed industrial switches with IGMP snooping and a querier for multicast I/O.
- Keep I/O traffic on dedicated VLANs or physically separate segments from enterprise and video traffic.
- Use DLR or a vendor-supported redundancy scheme where availability requires it.
- Avoid daisy-chaining through devices that lack proper switch capabilities, and watch the packet-per-second limits of device embedded switches.

**IP addressing.**

- Use static addressing or DHCP reservations for controllers and I/O devices. Devices that change address cause Forward_Open failures.
- Enable ACD where available.
- Keep a documented address plan keyed to MAC addresses and device names.

**Security hardening.**

- Segment control networks from IT networks using firewalls or a DMZ.
- Restrict TCP/UDP 44818 and UDP 2222 to known peers.
- Disable unused services (web servers, FTP) on devices.
- Where supported, enable CIP Security and manage certificates deliberately.
- Remember that standard EtherNet/IP has no built-in authentication, so anyone with network access can send CIP requests. Behavior may vary by device and firmware.

### Troubleshooting

#### Capture Filters and Tools

Wireshark includes EtherNet/IP and CIP dissectors. Useful display filters:



```
enip                       # all encapsulation traffic
cip                        # CIP-level decode
enip.command == 0x006f     # SendRRData only
udp.port == 2222           # implicit I/O
tcp.port == 44818          # explicit messaging
```

Capture from a mirrored switch port or a network tap, since scanners and adapters do not see each other's unicast traffic otherwise.

#### Common Faults

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Forward_Open fails with 0x0114 / 0x0115 / 0x0116 | Electronic keying mismatch | Compare module definition with actual Identity attributes |
| Forward_Open fails with 0x0111 | RPI faster than target supports | Check EDS minimum RPI |
| Forward_Open fails with 0x0113 or 0x0100 | Target out of connections, stale connection from earlier session | Check connection capacity, wait for timeout or cycle target |
| Connection times out in run mode | Packet loss, congested switch, too short timeout multiplier | Check Ethernet Link counters, switch statistics, RPI and multiplier |
| I/O works then stops after minutes | IGMP querier missing or snooping expiring | Verify querier on VLAN, check multicast group membership |
| Multicast I/O does not cross a router | Multicast TTL of 1 | Raise TTL or use unicast connection type |
| Intermittent errors, high FCS counts | Cabling, duplex mismatch, EMI | Check auto-negotiation, replace cabling, inspect connectors |
| Device not found in scan | Wrong subnet, VLAN mismatch, firewall | Confirm ListIdentity broadcast reaches the device |
| Duplicate IP warnings | Two devices with same address | Use ACD logs, check DHCP/BOOTP assignments |

### Conclusion

EtherNet/IP and CIP combine an object-oriented application model, a lightweight encapsulation layer and standard Ethernet transport. Explicit messaging (TCP 44818) is used for configuration and diagnostics. Implicit messaging (UDP 2222) delivers cyclic I/O under the producer/consumer model, with connections created through the Connection Manager's Forward_Open service. Understanding EPATH addressing, the encapsulation header, the CPF, Forward_Open parameters and the key CIP objects (Identity, Assembly, TCP/IP Interface, Ethernet Link) makes it possible to read packet captures, diagnose connection faults and design robust networks. The extensions (DLR, CIP Sync, CIP Motion, CIP Safety, CIP Security, QoS) address redundancy, timing, safety and security on the same infrastructure.

**Related Topics**

- CIP Safety: safety validators, SNN assignment and safety network design
- CIP Security: certificate management, TLS/DTLS configuration and device hardening
- Device Level Ring (DLR): supervisor configuration, failover testing and diagnostics
- CIP Sync and IEEE 1588 PTP: grandmaster selection, boundary and transparent clocks
- CIP Motion: axis profiles, connection structure and drive integration
- Managed switch configuration for industrial networks: IGMP snooping, VLANs, QoS and port mirroring
- Electronic Data Sheet authoring and device profile development
- Logix 5000 messaging: MSG instruction, produced/consumed tags, connection budgeting
- Packet analysis with Wireshark for EtherNet/IP and CIP
- ODVA conformance testing and vendor ID registration
- Comparison and gateway integration with PROFINET, Modbus TCP and OPC UA
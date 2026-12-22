## EtherNet/IP and CIP


### 1. Overview

**CIP (Common Industrial Protocol)** is an object-oriented application-layer protocol for industrial automation. It is managed by **ODVA**. **EtherNet/IP** (the "IP" stands for *Industrial Protocol*) is the adaptation of CIP onto standard IEEE 802.3 Ethernet and the TCP/IP suite. Both are standardized in the **IEC 61158 Type 2** and **IEC 61784-2 Communication Profile Family 2** series, and EtherNet/IP is also published as IEC 61784-2 CPF 2/2.

CIP defines three things independently of the network underneath:

- **A data model:** every device is a collection of *objects* with *attributes* and *services*.
- **A messaging model:** *explicit messaging* for configuration and diagnostics, and *implicit messaging* for cyclic I/O. Implicit messaging uses a producer/consumer model, not master/slave polling.
- **A connection model:** *connections* are opened with the Connection Manager (`Forward_Open`) and carry a defined production rate, size, timeout, and transport behavior.

EtherNet/IP carries CIP over TCP (explicit messaging) and UDP (implicit I/O) on ordinary Ethernet hardware. It does not need special switch silicon for baseline operation. Determinism relies on managed switches, QoS, correct multicast handling, and sensible traffic engineering. Optional extensions add time synchronization (CIP Sync), motion (CIP Motion), functional safety (CIP Safety), and cybersecurity (CIP Security).

**Key Points**

- EtherNet/IP is *CIP on Ethernet*. The same object model and services also exist on DeviceNet (CAN), ControlNet (CTDMA), and CompoNet.
- The encapsulation layer on **TCP/UDP port 44818** wraps CIP for transport. Implicit I/O runs on **UDP port 2222** and does not use an encapsulation header.
- Devices are addressed logically by **Class ID / Instance ID / Attribute ID**, encoded as an **EPATH**.
- Cyclic I/O is exchanged through **Assembly objects** over **Class 0/1 connections** opened by `Forward_Open`.
- CIP is **little-endian** on the wire. The only common exception is the socket address inside the encapsulation `ListIdentity` reply, which is network byte order (big-endian).
- The **Requested Packet Interval (RPI)** and a **timeout multiplier** define how quickly a lost connection is detected. This sets the robot cell's reaction time to network loss.
- Classic EtherNet/IP has no authentication. Any host that can reach TCP 44818 can issue services such as `Reset`, so segmentation and CIP Security matter.

### 2. Standards, Governance, and the CIP Family

| Item | Description |
| --- | --- |
| **ODVA** | Trade organization that owns the specifications: *The CIP Networks Library*, including Volume 1 (CIP Common) and Volume 2 (EtherNet/IP Adaptation of CIP). |
| **Vendor ID** | A 16-bit identifier assigned by ODVA to each vendor. It appears in the Identity Object and in Forward_Open as the originator vendor. |
| **Conformance** | Products can be tested against the ODVA conformance test tool and carry a conformance mark. Interoperability still depends on correct configuration, EDS, and firmware. |
| **CIP family** | DeviceNet (CAN-based), ControlNet (CTDMA-based), EtherNet/IP (Ethernet/TCP/IP), CompoNet. Each shares objects, services, and device profiles. |
| **Extensions** | CIP Sync (IEEE 1588), CIP Motion, CIP Safety, CIP Security, DLR and QoS network-level objects. |

Raw SVG of the layered architecture follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>CIP Family and EtherNet/IP Protocol Stack (svg_diagram)</title>
<rect width="780" height="360" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">CIP Family and EtherNet/IP Protocol Stack (svg_diagram)</text>
<rect x="20" y="42" width="170" height="38" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="105" y="65" text-anchor="middle" fill="#111111" font-weight="bold">CIP Safety</text>
<rect x="210" y="42" width="170" height="38" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="295" y="65" text-anchor="middle" fill="#111111" font-weight="bold">CIP Motion</text>
<rect x="400" y="42" width="170" height="38" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="485" y="65" text-anchor="middle" fill="#111111" font-weight="bold">CIP Sync (IEEE 1588)</text>
<rect x="590" y="42" width="170" height="38" rx="5" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="675" y="65" text-anchor="middle" fill="#111111" font-weight="bold">CIP Security</text>
<rect x="20" y="96" width="740" height="52" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="390" y="118" text-anchor="middle" fill="#111111" font-weight="bold">CIP (Common Industrial Protocol)</text>
<text x="390" y="136" text-anchor="middle" fill="#111111">Object model, services, messaging, connection management, device profiles, EPATH</text>
<rect x="20" y="164" width="170" height="150" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="105" y="224" text-anchor="middle" fill="#111111" font-weight="bold">DeviceNet</text>
<text x="105" y="242" text-anchor="middle" fill="#111111">CAN, 125 to 500 kbit/s</text>
<rect x="210" y="164" width="170" height="150" rx="6" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="295" y="224" text-anchor="middle" fill="#111111" font-weight="bold">ControlNet</text>
<text x="295" y="242" text-anchor="middle" fill="#111111">CTDMA, 5 Mbit/s</text>
<rect x="400" y="164" width="360" height="34" rx="5" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="580" y="185" text-anchor="middle" fill="#111111" font-weight="bold">EtherNet/IP encapsulation (TCP/UDP 44818)</text>
<rect x="400" y="206" width="360" height="34" rx="5" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="580" y="227" text-anchor="middle" fill="#111111">TCP (explicit) | UDP (I/O on 2222, discovery on 44818)</text>
<rect x="400" y="248" width="360" height="30" rx="5" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="580" y="268" text-anchor="middle" fill="#111111">IP, ICMP, IGMP, ARP, DHCP</text>
<rect x="400" y="284" width="360" height="30" rx="5" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="580" y="304" text-anchor="middle" fill="#111111">IEEE 802.3 Ethernet (copper, fiber), optional DLR ring</text>
<text x="20" y="340" fill="#111111">The same CIP objects and services run on every network. Only the network adaptation differs.</text>
</svg>

### 3. Protocol Architecture and Ports

| Port / Transport | Purpose |
| --- | --- |
| **TCP 44818** | Encapsulation sessions: explicit messaging (unconnected and Class 3 connected), `RegisterSession`, `Forward_Open`, tag access |
| **UDP 44818** | Encapsulation over UDP: `ListIdentity` broadcast discovery, unconnected requests |
| **UDP 2222** | Implicit I/O (Class 0/1) data packets, unicast or multicast |
| **TCP/UDP 2221** | CIP Security: TLS (explicit) and DTLS (implicit) |
| **UDP 319 / 320** | IEEE 1588 PTP event and general messages (CIP Sync) |
| **EtherType 0x80E1** | Device Level Ring (DLR) beacon and announce frames (Layer 2) |

Roles in a connection:

- **Originator (scanner/client):** the node that opens the connection (a PLC, a cell controller, or a robot controller in scanner mode).
- **Target (adapter/server):** the node that owns the objects and accepts the connection (a remote I/O block, a drive, or a robot controller in adapter mode).
- A device can be an originator for some connections and a target for others.

### 4. Encapsulation Protocol

#### 4.1 Encapsulation Header

Every message on TCP 44818 or UDP 44818 starts with a fixed 24-byte header (little-endian):

| Field | Size | Notes |
| --- | --- | --- |
| Command | 2 B | See table below |
| Length | 2 B | Length of the command-specific data that follows |
| Session Handle | 4 B | Assigned by the target in the `RegisterSession` reply |
| Status | 4 B | `0` = success |
| Sender Context | 8 B | Echoed back by the target. Used by the originator to match replies |
| Options | 4 B | Must be `0` |

| Command | Code | Purpose |
| --- | --- | --- |
| NOP | `0x0000` | No reply is sent (TCP only) |
| ListServices | `0x0004` | Discover supported encapsulation services |
| ListIdentity | `0x0063` | Discover devices and read identity (broadcast on UDP) |
| ListInterfaces | `0x0064` | Optional |
| RegisterSession | `0x0065` | Open a session. Data: protocol version (`1`), option flags (`0`) |
| UnRegisterSession | `0x0066` | Close a session (no reply) |
| SendRRData | `0x006F` | Request/reply for **unconnected** messaging |
| SendUnitData | `0x0070` | Data for **connected** messaging (Class 3 over TCP) |

#### 4.2 Common Packet Format (CPF)

`SendRRData` and `SendUnitData` carry an interface handle (4 B, `0` for CIP), a timeout (2 B), and then a **Common Packet Format** structure: an item count (2 B) followed by items. Each item has a 2-byte type ID, a 2-byte length, and data.

| Item type | ID | Content |
| --- | --- | --- |
| Null Address | `0x0000` | Length 0. Used with unconnected messages |
| ListIdentity response | `0x000C` | Identity data (see below) |
| Connected Address | `0x00A1` | 4-byte connection ID |
| Connected Data | `0x00B1` | 2-byte sequence count followed by a CIP message |
| Unconnected Data | `0x00B2` | A CIP message |
| Sockaddr Info O→T / T→O | `0x8000` / `0x8001` | Optional IP/port for the connection's data |
| Sequenced Address | `0x8002` | Connection ID (4 B) and sequence number (4 B). Used by I/O data |

A `ListIdentity` response item contains: encapsulation protocol version, a 16-byte socket address (family, port, IPv4 address in **big-endian**, 8 zero bytes), Vendor ID, Device Type, Product Code, Revision (major, minor), Status, Serial Number, Product Name (`SHORT_STRING`), and State.

#### 4.3 Example: Building Encapsulation Frames

The script builds a `RegisterSession` command and a `SendRRData` command that carries an unconnected `Get_Attribute_Single` request for the Identity Object's Product Name attribute (class `0x01`, instance `1`, attribute `7`). It then parses a canned reply.

```python
import struct

def encap(cmd, session, data=b""):
    # command, length, session handle, status, sender context (8 B), options
    return struct.pack("<HHII8sI", cmd, len(data), session, 0, b"\x00" * 8, 0) + data

def register_session():
    return encap(0x0065, 0, struct.pack("<HH", 1, 0))    # protocol version 1, options 0

def send_rr_data(session, cip, timeout_s=10):
    # CPF: 2 items - Null Address (0x0000) and Unconnected Data (0x00B2)
    cpf = struct.pack("<HHHHH", 2, 0x0000, 0, 0x00B2, len(cip)) + cip
    return encap(0x006F, session, struct.pack("<IH", 0, timeout_s) + cpf)

# CIP request: service 0x0E, path size 3 words, class 0x01, instance 1, attribute 7
req = bytes([0x0E, 0x03, 0x20, 0x01, 0x24, 0x01, 0x30, 0x07])

print(register_session().hex(" "))
print(send_rr_data(1, req).hex(" "))

def parse_reply(cip):
    svc, status, extra = cip[0], cip[2], cip[3]           # reply service, general status, add'l status size
    return svc & 0x7F, status, cip[4 + 2 * extra:]

reply = bytes([0x8E, 0x00, 0x00, 0x00, 0x09]) + b"1756-EN2T"   # canned reply: SHORT_STRING
svc, status, data = parse_reply(reply)
print(f"service=0x{svc:02x} status={status} product={data[1:1 + data[0]].decode()}")
```

**Output**



```
65 00 04 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00
6f 00 18 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0a 00 02 00 00 00 00 00 b2 00 08 00 0e 03 20 01 24 01 30 07
service=0x0e status=0 product=1756-EN2T
```

A real client would send the first frame on a TCP connection to port 44818, read the session handle from the reply header, and substitute it into later frames. The product name in the canned reply is only an illustration.

### 5. CIP Object Model

#### 5.1 Addressing

A CIP device is addressed as follows:

- **Class:** a type of object (for example, the Identity Object). Class IDs `0x01` to `0x63` and `0xF0` to `0x2FF` are open (ODVA-defined), and `0x64` to `0xC7` and `0x300` to `0x4FF` are vendor-specific. [Verify range boundaries against the current specification edition.]
- **Instance:** one occurrence of a class. **Instance 0** addresses the *class itself* (class-level attributes such as Revision, Max Instance, and Number of Instances).
- **Attribute:** a data item of an instance, identified by an attribute ID.
- **Service:** an operation (read, write, reset, and so on) identified by a service code.
- **Member:** optional index into an array-type attribute.

#### 5.2 Selected Standard Objects

| Class ID | Object | Role |
| --- | --- | --- |
| `0x01` | **Identity** | Vendor ID, device type, product code, revision, status, serial number, product name |
| `0x02` | **Message Router** | Dispatches explicit requests to the target object |
| `0x04` | **Assembly** | Groups attributes from other objects into one block of I/O data |
| `0x05` | **Connection** | Run-time state of a connection |
| `0x06` | **Connection Manager** | Opens, closes, and routes connections (`Forward_Open`, `Forward_Close`, `Unconnected_Send`) |
| `0x0F` | **Parameter** | Standardized parameter access and description |
| `0x39` / `0x3A` | **Safety Supervisor / Safety Validator** | CIP Safety device state and connection validation |
| `0x42` | **Motion Device Axis** | CIP Motion axis behavior |
| `0x43` | **Time Sync** | IEEE 1588 state for CIP Sync |
| `0x47` | **Device Level Ring (DLR)** | Ring node/supervisor configuration and status |
| `0x48` | **Quality of Service (QoS)** | DSCP and 802.1Q tagging configuration |
| `0xF4` | **Port** | Describes the communication ports of the device |
| `0xF5` | **TCP/IP Interface** | IP address, mask, gateway, DNS, multicast configuration, TTL |
| `0xF6` | **Ethernet Link** | Speed, duplex, MAC, interface counters, port control |

The **Identity Object** (instance 1) has these attributes:

| Attr | Name | Type |
| --- | --- | --- |
| 1 | Vendor ID | UINT |
| 2 | Device Type | UINT |
| 3 | Product Code | UINT |
| 4 | Revision | STRUCT of USINT major, USINT minor |
| 5 | Status | WORD |
| 6 | Serial Number | UDINT |
| 7 | Product Name | SHORT_STRING |
| 8 | State | USINT |

#### 5.3 Common Services

| Code | Service | Notes |
| --- | --- | --- |
| `0x01` | Get_Attributes_All | Returns all attributes in a defined order |
| `0x02` | Set_Attributes_All |  |
| `0x05` | Reset | Often used with the Identity Object (reset type in data) |
| `0x06` / `0x07` | Start / Stop |  |
| `0x08` / `0x09` | Create / Delete |  |
| `0x0A` | Multiple_Service_Packet | Batches several requests in one message |
| `0x0E` | Get_Attribute_Single |  |
| `0x10` | Set_Attribute_Single |  |
| `0x15` / `0x16` | Restore / Save |  |
| `0x4E` | Forward_Close | Connection Manager |
| `0x52` | Unconnected_Send | Connection Manager. Used to route a request through intermediate devices |
| `0x54` | Forward_Open | Connection Manager |
| `0x5B` | Large_Forward_Open | Connection Manager, 32-bit connection parameters for large data |

Object-specific services use the range from `0x4B` upward. Vendor-specific services also exist (for example, tag read/write services of some PLC families).

#### 5.4 Data Types

CIP data types include `BOOL`, `SINT`, `INT`, `DINT`, `LINT`, `USINT`, `UINT`, `UDINT`, `ULINT`, `REAL`, `LREAL`, `BYTE`, `WORD`, `DWORD`, `LWORD`, `STRING`, and `SHORT_STRING`. Type codes used in some services are `0xC1` (BOOL), `0xC2` (SINT), `0xC3` (INT), `0xC4` (DINT), `0xC5` (LINT), `0xCA` (REAL), and `0xCB` (LREAL). All multi-byte values are **little-endian**. Structures are packed per the object definition, so alignment padding depends on the specific object or vendor definition.

#### 5.5 EPATH Encoding

Requests are routed by an **EPATH**, a sequence of *segments*. The top 3 bits of the first byte of each segment give the segment type:

| Bits 7-5 | Segment type |
| --- | --- |
| `000` | Port segment (route through a port to a link address) |
| `001` | Logical segment (class, instance, attribute, member, connection point, special) |
| `010` | Network segment (for example, production inhibit time) |
| `011` | Symbolic segment |
| `100` | Data segment (for example, ANSI extended symbol `0x91` for tag names) |

For logical segments, bits 4-2 give the logical type (`000` class, `001` instance, `010` member, `011` connection point, `100` attribute) and bits 1-0 give the format (`00` = 8-bit, `01` = 16-bit, `10` = 32-bit value).

| Bytes | Meaning |
| --- | --- |
| `20 01` | Class `0x01` (8-bit) |
| `21 01 F0` | Class `0x01F0` (16-bit, padded, little-endian) |
| `24 01` | Instance `1` |
| `30 07` | Attribute `7` |
| `2C 64` | Connection point `0x64` (an Assembly instance) |
| `01 02` | Port segment: port 1, link address 2 (for example, backplane slot 2) |
| `34 ...` | Electronic key segment (vendor, product type, product code, revision) |

The path size field in a request counts **16-bit words**, so a path of 6 bytes has path size `3`.

### 6. Message Router Request and Response

**Request format**

| Field | Size |
| --- | --- |
| Service code | 1 B |
| Request path size (words) | 1 B |
| Request path (EPATH) | variable |
| Request data | variable |

**Response format**

| Field | Size | Notes |
| --- | --- | --- |
| Reply service | 1 B | Request service OR `0x80` (for example, `0x8E`) |
| Reserved | 1 B |  |
| General status | 1 B | `0x00` = success |
| Additional status size (words) | 1 B |  |
| Additional status | variable | For example, extended status of `Forward_Open` |
| Response data | variable |  |

**Selected general status codes**

| Code | Meaning |
| --- | --- |
| `0x00` | Success |
| `0x01` | Connection failure (see extended status) |
| `0x02` | Resource unavailable |
| `0x03` | Invalid parameter value |
| `0x04` | Path segment error |
| `0x05` | Path destination unknown |
| `0x08` | Service not supported |
| `0x09` | Invalid attribute value |
| `0x0E` | Attribute not settable |
| `0x0F` | Privilege violation |
| `0x10` | Device state conflict |
| `0x14` | Attribute not supported |
| `0x16` | Object does not exist |
| `0x1F` | Vendor-specific error |

### 7. Messaging Types

#### 7.1 Explicit and Implicit Messaging

| Aspect | Explicit messaging | Implicit (I/O) messaging |
| --- | --- | --- |
| Purpose | Configuration, diagnostics, parameter access, program/tag access | Cyclic real-time data exchange |
| Content | Full CIP request with path and service on every message | Only data. The meaning is fixed when the connection is opened |
| Transport | TCP 44818 (also UDP 44818 for unconnected) | UDP 2222 |
| Model | Request/reply | Producer/consumer. A producer sends at the RPI, and one or more consumers listen |
| Overhead | Higher | Minimal |

#### 7.2 Unconnected and Connected Explicit

- **Unconnected messaging (UCMM)** needs no prior connection. A request is sent with `SendRRData` and a Null Address item. Each request carries its full path and consumes target resources only for the duration of the transaction. It suits infrequent or one-off operations.
- **Connected explicit (Class 3)** uses a Class 3 connection established with `Forward_Open` over TCP. Messages are sent with `SendUnitData` and use a connection ID and a sequence count. It reduces per-message overhead and detects connection loss, so it fits repeated polling or program upload.
- **Unconnected_Send** (Connection Manager service `0x52`) wraps a request with a *route path* so that it can be forwarded through intermediate devices, for example from an Ethernet module across a chassis backplane to a CPU in slot 2.

#### 7.3 Transport Classes and Triggers

The **Transport Class and Trigger** byte of a `Forward_Open` is encoded as follows: bit 7 = direction (`0` client, `1` server), bits 6-4 = production trigger (`0` cyclic, `1` change-of-state, `2` application object), bits 3-0 = transport class.

| Class | Typical use | Behavior |
| --- | --- | --- |
| Class 0 | Implicit I/O, CIP Safety | UDP. No sequence count in the data. Used when the application handles ordering |
| Class 1 | Standard implicit I/O | UDP. A 16-bit sequence count in the data detects duplicate packets |
| Class 3 | Connected explicit | TCP. Acknowledged request/reply with a sequence count |

Commonly observed values are `0x01` (client, cyclic, Class 1) for an I/O connection and `0xA3` (server, application trigger, Class 3) for connected explicit messaging. Confirm required values in the target's documentation or EDS.

**Production triggers**

- **Cyclic:** send every RPI.
- **Change-of-state (COS):** send on data change, with the RPI acting as a heartbeat or a minimum production period. A *production inhibit time* can limit the maximum rate.
- **Application object:** the application decides when to produce.

```mermaid
flowchart TD
    A[Need to exchange data] --> B{Time-critical cyclic data?}
    B -- Yes --> C[Implicit I/O - Class 0 or 1 over UDP 2222]
    B -- No --> D{Repeated request and reply?}
    D -- Yes --> E[Connected explicit - Class 3 over TCP 44818]
    D -- No --> F[Unconnected explicit via UCMM - SendRRData over TCP 44818]
    C --> G{Safety function?}
    G -- Yes --> H[CIP Safety connection]
    G -- No --> I[Standard I/O connection]
```

### 8. Connection Management

#### 8.1 Connection Lifecycle

```mermaid
sequenceDiagram
    participant O as Originator (Scanner or PLC)
    participant T as Target (Adapter or Robot controller)
    O->>T: TCP connect to port 44818
    O->>T: RegisterSession (0x0065)
    T-->>O: Reply with session handle
    O->>T: SendRRData - Forward_Open to Connection Manager
    T-->>O: Forward_Open reply with connection IDs and API
    Note over O,T: Class 1 implicit connection is active
    O->>T: UDP 2222 O-to-T data (seq count, Run/Idle header, outputs)
    T->>O: UDP 2222 T-to-O data (seq count, inputs)
    O->>T: SendRRData - Forward_Close
    T-->>O: Forward_Close reply
    O->>T: UnRegisterSession (0x0066)
```

#### 8.2 Forward_Open Request

The request is sent to the Connection Manager (class `0x06`, instance `1`, EPATH `20 06 24 01`).

| Field | Size | Notes |
| --- | --- | --- |
| Priority / Time_tick | 1 B | Tick time base for the unconnected request timeout |
| Time-out_ticks | 1 B | Number of ticks |
| O→T Network Connection ID | 4 B | The consumer picks it. The target replies with the value it assigns |
| T→O Network Connection ID | 4 B | Chosen by the originator, since the originator consumes T→O |
| Connection Serial Number | 2 B | Unique per originator |
| Originator Vendor ID | 2 B |  |
| Originator Serial Number | 4 B |  |
| Connection Timeout Multiplier | 1 B | See table below |
| Reserved | 3 B |  |
| O→T RPI | 4 B | Microseconds |
| O→T Network Connection Parameters | 2 B (4 B in Large_Forward_Open) | See below |
| T→O RPI | 4 B | Microseconds |
| T→O Network Connection Parameters | 2 B (4 B in Large_Forward_Open) |  |
| Transport Class and Trigger | 1 B |  |
| Connection Path Size | 1 B | Words |
| Connection Path | variable | Electronic key, configuration, and connection point segments |

**Network connection parameters (16-bit form)**

| Bits | Field |
| --- | --- |
| 8-0 | Connection size (bytes) |
| 9 | `0` fixed, `1` variable size |
| 11-10 | Priority: `0` low, `1` high, `2` scheduled, `3` urgent |
| 14-13 | Connection type: `0` null, `1` multicast, `2` point-to-point |
| 15 | Redundant owner |

In the 32-bit `Large_Forward_Open` form, the size occupies the low 16 bits and the other flags move to the upper half-word. Use it when a connection needs more than 511 bytes.

**Connection timeout multiplier**

| Value | Multiplier |
| --- | --- |
| 0 | ×4 |
| 1 | ×8 |
| 2 | ×16 |
| 3 | ×32 |
| 4 | ×64 |
| 5 | ×128 |
| 6 | ×256 |
| 7 | ×512 |

The consumer declares the connection lost when no valid packet arrives for

$$T_{timeout} = RPI \cdot 2^{(m+2)}$$

where $m$ is the multiplier value. For an RPI of 5 ms and $m=2$, the timeout is $5 \cdot 16 = 80$ ms.

**Connection path.** A typical I/O connection path is: *class Assembly (`20 04`)*, *configuration instance (`24 xx`)*, *O→T connection point (`2C xx`)*, *T→O connection point (`2C yy`)*. The first connection point is consumed by the target, and the second is produced by the target. An optional electronic key segment (`34 ...`) makes the target verify vendor, product type, product code, and revision.

**Connection size.** In common stacks the size in the connection parameters includes the application data plus the 16-bit sequence count (Class 1) and, in the O→T direction, the 4-byte Run/Idle header. Confirm in the target's manual or EDS, because implementations differ.

**Forward_Open reply** (reply service `0xD4`): O→T and T→O connection IDs, connection serial number, originator vendor ID and serial number, **O→T API** and **T→O API** (Actual Packet Interval, which can differ from the requested RPI if the target cannot support it exactly), and an application reply. A failed open returns general status `0x01` with an extended status code.

#### 8.3 Connection Types

| Type | Behavior |
| --- | --- |
| **Exclusive Owner** | Only one originator controls the outputs. It has full read/write of the assembly data and configuration |
| **Input Only** | Receives inputs without controlling outputs. It still needs a valid connection point. Often uses a *heartbeat* O→T assembly of zero length |
| **Listen Only** | Listens to the multicast stream of another connection. It depends on an existing owner. If the owner closes, the Listen Only connection typically closes too |
| **Redundant Owner** | Multiple controllers can own the connection, enabling controller redundancy (flag in connection parameters) |

Heartbeat assembly instance numbers for Input Only and Listen Only are vendor conventions, for example `0xFE` and `0xFF`. Check the EDS.

#### 8.4 Example: Building a Forward_Open

```python
import struct

CM_PATH   = bytes([0x20, 0x06, 0x24, 0x01])                  # Connection Manager, instance 1
CONN_PATH = bytes([0x20, 0x04, 0x24, 0x66, 0x2C, 0x96, 0x2C, 0x64])
# Assembly class; config instance 0x66; O->T connection point 0x96; T->O connection point 0x64

def forward_open(rpi_us=20000, o2t_bytes=8, t2o_bytes=8):
    o2t_size = o2t_bytes + 4 + 2        # data + Run/Idle header + sequence count
    t2o_size = t2o_bytes + 2            # data + sequence count
    o2t_params = 0x4800 | o2t_size      # point-to-point, scheduled priority, fixed size
    t2o_params = 0x4800 | t2o_size
    body = struct.pack(
        "<BBIIHHIB3sIHIHBB",
        0x0A, 0x0E,                     # priority/time tick, timeout ticks
        0x00000000, 0x00001001,         # O->T ID (target assigns), T->O ID (originator chosen)
        0x1234, 0x0FFF, 0x12345678,     # connection serial, originator vendor ID, originator serial
        0x01, b"\x00\x00\x00",          # timeout multiplier (x8), reserved
        rpi_us, o2t_params,
        rpi_us, t2o_params,
        0x01,                           # transport class/trigger: client, cyclic, Class 1
        len(CONN_PATH) // 2)            # path size in words
    return bytes([0x54, len(CM_PATH) // 2]) + CM_PATH + body + CONN_PATH

def decode(p):
    return dict(size=p & 0x1FF, variable=bool(p & 0x200),
                priority=["low", "high", "scheduled", "urgent"][(p >> 10) & 3],
                type=["null", "multicast", "point-to-point", "reserved"][(p >> 13) & 3])

fo = forward_open()
print(fo.hex(" "))
print("length:", len(fo), "bytes")
print(decode(0x480E))
```

**Output**



```
54 02 20 06 24 01 0a 0e 00 00 00 00 01 10 00 00 34 12 ff 0f 78 56 34 12 01 00 00 00 20 4e 00 00 0e 48 20 4e 00 00 0a 48 01 04 20 04 24 66 2c 96 2c 64
length: 50 bytes
{'size': 14, 'variable': False, 'priority': 'scheduled', 'type': 'point-to-point'}
```

The vendor ID and assembly instance numbers are placeholders. This message would be sent inside a `SendRRData` command (or inside an `Unconnected_Send` if routing is needed).

### 9. Implicit I/O Data and the Assembly Object

#### 9.1 I/O Packet Format

I/O packets on UDP 2222 are **CPF structures without an encapsulation header**:

| Item | Content |
| --- | --- |
| Item count | `2` |
| Sequenced Address Item (`0x8002`, length 8) | Connection ID (4 B), sequence number (4 B, an encapsulation-level counter) |
| Connected Data Item (`0x00B1`) | 16-bit sequence count (Class 1), optional **32-bit Run/Idle header** (O→T), then application data |

The **Run/Idle header** bit 0 tells the target whether the originator is in Run (`1`) or Idle (`0`). When the controller is in program mode, the output data is typically ignored or the outputs go to a configured idle state. Target behavior is device-specific.

#### 9.2 Assembly Object (Class 0x04)

An Assembly Object packs attributes from several objects into one block so that it can be transferred in one packet.

| Attr | Name | Notes |
| --- | --- | --- |
| 3 | Data | Byte array of the assembly |
| 4 | Size | Number of bytes |

- **Input assembly:** data the target produces (T→O).
- **Output assembly:** data the target consumes (O→T).
- **Configuration assembly:** data the originator sends once in the `Forward_Open` data segment.
- Instance numbers `0x64` to `0xC7` are vendor-specific. The device's EDS and manual define layouts.
- All bytes of an assembly are delivered in one UDP packet, so the data in one assembly is consistent for the receiver.

#### 9.3 Multicast and Point-to-Point

- **Multicast T→O** lets several consumers (for example a PLC and a monitoring node) receive the same stream. The target derives a block of multicast addresses from its IP address using the algorithm configured in the **TCP/IP Interface Object** (class `0xF5`, attribute 9, multicast configuration). The default start address lies in the `239.192.1.0` range.
- **Multicast TTL** (TCP/IP Interface attribute 8) defaults to `1`. Multicast packets therefore do not cross routers unless the TTL is raised. [Behavior depends on device firmware.]
- **Point-to-point T→O** (unicast) sends data only to the originator. It avoids IGMP dependence and multicast flooding, at the cost of no additional consumers.
- O→T data is typically unicast to the target's UDP port 2222.

### 10. Device Profiles and EDS Files

**Device profiles** define a minimum set of objects, assemblies, and behaviors for a device type, which helps interchangeability. The Identity Object's *Device Type* attribute reports the profile.

| Device Type | Profile |
| --- | --- |
| `0x00` | Generic Device |
| `0x02` | AC Drive |
| `0x07` | General Purpose Discrete I/O |
| `0x0C` | Communications Adapter |
| `0x0E` | Programmable Logic Controller |
| `0x22` | Encoder |
| `0x23` | Safety Discrete I/O Device |
| `0x25` | CIP Motion Drive |
| `0x2C` | Managed Switch |

Robots and other complex machines usually use the *Generic Device* or *Communications Adapter* type with vendor-defined assemblies.

**EDS (Electronic Data Sheet)** is an ASCII file in an INI-like syntax that describes a device to configuration tools. It contains identity data, parameters, assemblies, supported connections, and port and capacity information. Tools use it to build the `Forward_Open` correctly, show the I/O layout, and validate connection parameters. Many devices also support reading an EDS from the device itself via the File Object.



```
[File]
 DescText = "Example Robot Controller EtherNet/IP Adapter";
 CreateDate = 01-15-2025;
 ModDate = 01-15-2025;
 Revision = 1.1;

[Device]
 VendCode = 4095;
 VendName = "Example Robotics";
 ProdType = 12;
 ProdTypeStr = "Communications Adapter";
 ProdCode = 100;
 MajRev = 1;
 MinRev = 1;
 ProdName = "RC-100 EtherNet/IP Adapter";
 Catalog = "RC-100";

[Device Classification]
 Class1 = EtherNetIP;
```

Further sections such as `[Params]`, `[Assembly]`, `[Connection Manager]`, `[Port]`, and `[Capacity]` use positional fields defined in the CIP specification, so they are omitted here. Always use the vendor-supplied EDS rather than writing one by hand.

### 11. Network Infrastructure

#### 11.1 Interface Objects

- **TCP/IP Interface Object (`0xF5`):** configuration control (static, BOOTP, DHCP), IP address, subnet mask, gateway, name servers, hostname, TTL, and multicast configuration.
- **Ethernet Link Object (`0xF6`):** interface speed, duplex, MAC address, interface and media counters (for example alignment errors, FCS errors, collisions), and port enable/disable. These counters are the first diagnostic stop for cabling issues.

#### 11.2 Multicast Management

- Enable **IGMP snooping** on switches and make sure an **IGMP querier** exists in each VLAN. Without snooping, switches flood multicast frames to all ports, which can saturate low-speed device ports.
- Unmanaged switches flood multicast. Use them only with unicast connections or small networks.
- Keep the multicast address block, TTL, and VLAN design consistent across originators and targets.

#### 11.3 Quality of Service

The **QoS Object (`0x48`)** configures DSCP markings per traffic class. The commonly documented defaults are:

| Traffic | Default DSCP |
| --- | --- |
| PTP event messages | 59 |
| PTP general messages | 47 |
| CIP urgent | 55 |
| CIP scheduled | 47 |
| CIP high | 43 |
| CIP low | 31 |
| Explicit messaging | 27 |

IEEE 802.1Q priority tagging is optional and disabled by default in the QoS Object. Switches must be configured to honor the DSCP or 802.1p priorities, or the markings have no effect.

#### 11.4 Topologies and Redundancy

| Mechanism | Description |
| --- | --- |
| **Star** | Devices connect to switches. This is the most common IT-style topology |
| **Line** | Devices with two-port embedded switches are daisy-chained. Cabling is minimal, but loss of a device or cable splits the line, and the first links carry the traffic of all downstream devices |
| **DLR (Device Level Ring)** | A ring of two-port devices. A **ring supervisor** blocks one port and sends *beacon* frames (EtherType `0x80E1`) in both directions. On a break, it unblocks the port and the ring becomes a line. Recovery is typically a few milliseconds to tens of milliseconds depending on configuration [vendor-reported; depends on beacon interval, timeout, and ring size] |
| **RSTP** | Standard IEEE 802.1D/w spanning tree on managed switches. Recovery is typically slower than DLR |
| **PRP / HSR** | IEC 62439-3 parallel/ring redundancy for zero-recovery-time applications. It needs devices or redundancy boxes that support it |

DLR nodes need two Ethernet ports with embedded switching. A DLR network can have a single active supervisor, with backup supervisors prepared for takeover. Behavior varies by vendor.

#### 11.5 Cabling

- Copper: shielded Cat 5e or better, up to 100 m per segment. Field devices commonly use M12 D-coded connectors, and cabinet devices use RJ45.
- Fiber is used for long distances and EMC-hostile areas.
- Fast Ethernet (100 Mbit/s full duplex) is the typical baseline. Gigabit is used for controllers, uplinks, and high-volume nodes.
- Auto-negotiation is standard. Many users force port settings only when a specific device requires it.

### 12. Timing and Bandwidth

#### 12.1 RPI and Update Time

- The **RPI** is the rate requested by the originator for each direction. The **API** is the rate the target actually uses.
- Each direction has its own RPI, so inputs and outputs can run at different rates.
- Typical RPIs are 2 to 100 ms for discrete and analog I/O, and shorter for motion and high-speed applications. The minimum depends on the target and controller hardware.

#### 12.2 Wire Time of an I/O Packet

For $n$ bytes of application data in a Class 1 packet with a 2-byte sequence count, the CPF part is $2 + 12 + 4 + 2 + n$ bytes. Adding the UDP header (8), IP header (20), Ethernet header (14), FCS (4), preamble/SFD (8), and inter-frame gap (12), the wire time at $R$ Mbit/s is

$$T_{frame}(n) = \frac{8\,(86 + n)}{R}\ \mu s$$

An O→T packet with the 4-byte Run/Idle header adds 4 bytes to $n$.

```python
def io_frame_us(app_bytes, rate_mbps=100.0, run_idle=False, seq=True):
    cpf = 2 + 12 + 4 + (2 if seq else 0) + (4 if run_idle else 0) + app_bytes
    ip_packet = 20 + 8 + cpf                       # IP + UDP + CPF
    wire = 8 + 14 + max(ip_packet, 46) + 4 + 12    # preamble, Ethernet header, payload, FCS, IFG
    return 8 * wire / rate_mbps

devices, rpi_us = 40, 5000
t_o2t = io_frame_us(16, run_idle=True)
t_t2o = io_frame_us(16)
print(f"O->T frame: {t_o2t:.2f} us, T->O frame: {t_t2o:.2f} us")
print(f"Controller TX load: {devices * t_o2t / rpi_us * 100:.2f} %")
print(f"Controller RX load: {devices * t_t2o / rpi_us * 100:.2f} %")
```

**Output**



```
O->T frame: 8.48 us, T->O frame: 8.16 us
Controller TX load: 6.78 %
Controller RX load: 6.53 %
```

The calculation covers cyclic I/O only. It ignores explicit messaging, ARP, IGMP, multicast replication to additional consumers, and any switch store-and-forward effects. A line-topology uplink carries the sum of all downstream devices, so check the most heavily loaded link.

#### 12.3 End-to-End Latency Estimate

A conservative engineering estimate of the worst-case input-to-output loop through a PLC is

$$T_{worst} \approx RPI_{T\to O} + T_{scan} + RPI_{O\to T} + T_{device}$$

where $T_{scan}$ is the controller's program scan (or task period) and $T_{device}$ is the output update time inside the target. With 5 ms RPIs, a 10 ms scan, and about 1 ms of device latency, the estimate is about 21 ms. [Inference: real worst cases can be larger due to scan alignment and asynchronous sampling. Measure it on the real system.]

### 13. CIP Sync and CIP Motion

#### 13.1 CIP Sync

**CIP Sync** applies **IEEE 1588 PTP (version 2)** to EtherNet/IP. One grandmaster clock distributes time, and devices (ordinary clocks, boundary clocks, or transparent clocks in switches) correct their local clocks. The **Time Sync Object (`0x43`)** exposes PTP state and configuration. PTP uses UDP ports 319 (event) and 320 (general). Hardware time stamping in the device PHY or MAC gives the best accuracy, and software time stamping is less accurate. Typical achievable accuracy is sub-microsecond with full hardware support [vendor-reported].

CIP Sync enables:

- **Time-stamped inputs and scheduled outputs** (events recorded or applied at a specific system time).
- **Sequence-of-events** recording across many nodes.
- **Synchronized motion** through CIP Motion.

#### 13.2 CIP Motion

**CIP Motion** is a profile for coordinated motion control over EtherNet/IP. It uses:

- The **Motion Device Axis Object (`0x42`)** to model an axis (position, velocity, and torque loops, command and feedback data).
- Cyclic **controller-to-device** and **device-to-controller** connections carrying command, feedback, and status data, each with time stamps from the CIP Sync time base.
- Drives that interpolate between controller update points, so the drive loops run faster than the network update period.

Update periods are typically in the sub-millisecond to millisecond range [vendor-dependent]. The network design requirements (PTP support in every switch on the path, prioritized traffic, limited hop count) are strict, and vendors publish verified architectures.

### 14. CIP Safety

**CIP Safety** is a **black-channel** safety protocol: the standard EtherNet/IP network is treated as untrusted, and all safety integrity measures are added at the end nodes (safety originator and safety target). It supports applications up to **SIL 3** (IEC 61508) and **PL e / Category 4** (ISO 13849) when implemented in certified products.

| Measure | Purpose |
| --- | --- |
| Time stamp / sequence information | Detects delay, repetition, loss, and reordering |
| Multiple CRCs (data, time stamp, complement data) | Detects corruption |
| Unique Node Identifier (UNID) | Based on a **Safety Network Number (SNN)** plus node address. Detects misrouted messages and misconfiguration |
| Time Coordination | The consumer and producer exchange messages to verify that the age of the data is within limits |
| Timeout monitoring | A **Network Time Expectation (NTE)** and **connection reaction time limit** define the maximum acceptable delay before the target enters the safe state |

Safety objects include the **Safety Supervisor (`0x39`)** and **Safety Validator (`0x3A`)**. Safety data packets use Class 0/1 connections, and a safety data payload is limited (up to 250 bytes in the long format). Configuration is protected by a configuration ownership and password/CRC mechanism, and the safety configuration must be locked and validated before release.

For robotics, CIP Safety lets a robot controller or safety PLC exchange emergency stop, safeguarding, enabling device, and safe-speed signals with safety I/O and safety-rated drives on the same cable system as standard traffic. Validate safety response times, including worst-case RPI, timeout multiplier, and network delay, for every safety function.

### 15. CIP Security

Classic EtherNet/IP offers no authentication or encryption. **CIP Security** adds profiles that devices can implement:

| Profile | Function |
| --- | --- |
| **EtherNet/IP Confidentiality** | Encrypts and authenticates connections using **TLS** (explicit, TCP 2221) and **DTLS** (implicit, UDP 2221) |
| **CIP Authorization** | Role-based access to services and objects |
| **User authentication** | Verifies human or application identity |
| **Resource-constrained devices** | Lightweight mechanisms (such as pull-model credential enrollment) for devices with small memory |

Credentials can be pre-shared keys or X.509 certificates. Dedicated CIP Security objects manage security state, certificates, and enrollment. Support depends on device and controller firmware, and enabling it can add connection setup time and CPU load.

**Defense in depth for EtherNet/IP cells** (aligned with IEC 62443):

- Place each robot cell behind a firewall or industrial DMZ. Allow only the required flows, for example TCP/UDP 44818 and UDP 2222 between specific hosts.
- Use VLANs to separate control, safety, motion, vision, and IT/OT traffic.
- Disable unused services (web servers, FTP, SNMP write) and change default credentials.
- Never expose port 44818 to the Internet. Internet scanners routinely find exposed devices.
- Restrict engineering access and use device write-protection, mode switches, or CIP Security authorization when available.

### 16. Programming Interfaces and Stacks

#### 16.1 Software Options

| Stack | Role | Notes |
| --- | --- | --- |
| **OpENer** | Open-source EtherNet/IP **adapter** stack in C | Used to build devices and gateways, including embedded Linux and RTOS targets |
| **EIPScanner** | Open-source C++ **scanner** library | Opens implicit and explicit connections |
| **libplctag** | Open-source C library | Reads/writes tags in Logix-family and similar controllers over EtherNet/IP |
| **pycomm3** | Python library | Tag access and generic CIP messaging for Logix-family controllers |
| Commercial stacks | Adapter and scanner stacks from several vendors | Provide conformance-tested implementations |

#### 16.2 Example: Reading a Logix-Style Tag (Vendor-Specific Service)

Some PLC families, notably the Logix family, expose symbolic tag access through vendor-specific services. They are not part of the open CIP standard and behavior varies by controller and firmware. A *Read Tag* request (service `0x4C`) for a tag named `Speed` with one element is



```
4c 04 91 05 53 70 65 65 64 00 01 00
```

- `4c`: Read Tag service
- `04`: path size in words
- `91 05 "Speed" 00`: ANSI extended symbol segment with length 5, padded to an even byte count
- `01 00`: element count

A successful reply starts with `cc 00 00 00` (reply service `0xCC`, status 0), followed by a 2-byte data type (for example `c4 00` for DINT) and the value.

For Python scripting, the pycomm3 library can wrap this exchange. The API follows pycomm3 1.x and can differ between versions.

```python
from pycomm3 import LogixDriver, CIPDriver

with LogixDriver("192.168.1.10") as plc:        # connects, reads controller info and tag list
    result = plc.read("Speed")                  # returns a tag object with value, type, error
    print(result)

with CIPDriver("192.168.1.20") as dev:          # generic CIP access (open standard)
    resp = dev.generic_message(
        service=0x0E, class_code=0x01, instance=1, attribute=7,
        connected=False, unconnected_send=False, route_path=False)
    print(resp)
```

#### 16.3 Example: Adapter Skeleton (OpENer Style)

The skeleton shows the typical pattern for a robot controller or gateway acting as an adapter: create assemblies, register an exclusive-owner connection point, and exchange data in callbacks. Function names follow the OpENer sample application. They can change between versions, so verify them against the headers of the version you build.

```c
#include "opener_api.h"
#include "appcontype.h"

#define OUTPUT_ASSEMBLY  150    /* PLC -> robot (O->T) */
#define INPUT_ASSEMBLY   100    /* robot -> PLC (T->O) */
#define CONFIG_ASSEMBLY  102

static EipUint8 g_out[8];       /* commands from the PLC */
static EipUint8 g_in[8];        /* status to the PLC     */
static EipUint8 g_cfg[10];

EipStatus ApplicationInitialization(void) {
    CreateAssemblyObject(OUTPUT_ASSEMBLY, g_out, sizeof(g_out));
    CreateAssemblyObject(INPUT_ASSEMBLY,  g_in,  sizeof(g_in));
    CreateAssemblyObject(CONFIG_ASSEMBLY, g_cfg, sizeof(g_cfg));
    /* instance, O->T consumed assembly, T->O produced assembly, configuration assembly */
    ConfigureExclusiveOwnerConnectionPoint(0, OUTPUT_ASSEMBLY, INPUT_ASSEMBLY, CONFIG_ASSEMBLY);
    return kEipStatusOk;
}

/* Called after a new O->T assembly was received. */
EipStatus AfterAssemblyDataReceived(CipInstance *instance) {
    if (instance->instance_number == OUTPUT_ASSEMBLY) {
        /* parse g_out: enable, start, program number, speed override ... */
    }
    return kEipStatusOk;
}

/* Called right before a T->O assembly is produced. */
EipBool8 BeforeAssemblyDataSend(CipInstance *instance) {
    if (instance->instance_number == INPUT_ASSEMBLY) {
        /* fill g_in: ready, running, fault, program, fault code ... */
    }
    return true;    /* data has changed / is valid for sending */
}

void IoConnectionEvent(unsigned int o2t, unsigned int t2o, IoConnectionEvent event) {
    /* On connection timeout or close: stop motion or hold safely per cell design. */
}
```

### 17. Robotics Integration

#### 17.1 Roles

- **Cell PLC as scanner, robot controller as adapter:** the most common pattern. The PLC opens an exclusive-owner connection to the robot and exchanges an assembly pair.
- **Robot controller as scanner:** the robot opens connections to remote I/O blocks, grippers, or vision devices. Many robot controllers offer this as an option.
- **Both:** the robot is an adapter toward the PLC and a scanner toward its peripherals.

Most major robot manufacturers offer EtherNet/IP adapter and/or scanner options. The assembly layout, instance numbers, and size limits are vendor-defined, and are provided in the EDS and manual.

#### 17.2 Example I/O Map (Illustrative)

**Output assembly 150 (PLC → robot), 8 bytes**

| Byte | Content |
| --- | --- |
| 0 bit 0 | Enable / drives on request |
| 0 bit 1 | Start (edge) |
| 0 bit 2 | Hold / stop request |
| 0 bit 3 | Fault reset |
| 0 bit 7 | Heartbeat toggle |
| 1 | Program or job number |
| 2-3 | Speed override (UINT, percent) |
| 4-7 | Command data (DINT, for example pallet index) |

**Input assembly 100 (robot → PLC), 8 bytes**

| Byte | Content |
| --- | --- |
| 0 bit 0 | Ready |
| 0 bit 1 | Running |
| 0 bit 2 | Fault active |
| 0 bit 3 | Safety stop active |
| 0 bit 4 | At home position |
| 0 bit 7 | Heartbeat echo |
| 1 | Active program number |
| 2-3 | Fault code (UINT) |
| 4-7 | Status data (DINT) |

#### 17.3 Design Practices

- **Handshaking:** because I/O is cyclic, a command bit may be seen several times. Use a request/acknowledge handshake or a toggling bit with an echo, and set command data in the same assembly as the strobe so the target sees them together.
- **Heartbeat and watchdog:** exchange a toggling heartbeat in both directions and monitor it in the application, in addition to the connection timeout. The connection timeout detects network loss. The heartbeat detects a frozen application.
- **Connection loss reaction:** define what the robot does when the connection times out (controlled stop, hold, or continue the current motion). For safety functions, use CIP Safety or hard-wired safety, not standard I/O.
- **Run/Idle:** decide how the robot reacts when the PLC goes to program mode. Many targets freeze or clear outputs, so confirm and test.
- **Alignment and endianness:** pack data into 16- or 32-bit aligned fields, and use little-endian byte order.
- **Atomicity:** each assembly arrives as one packet, but the application on the target must also copy it atomically.
- **Add-on profiles:** many PLC engineering tools provide vendor modules that import the EDS and create tags automatically.

### 18. Comparison with Other Industrial Ethernet Protocols

| Aspect | EtherNet/IP | PROFINET (RT / IRT) | EtherCAT |
| --- | --- | --- | --- |
| Governing body | ODVA | PI (PROFIBUS & PROFINET International) | ETG (EtherCAT Technology Group) |
| Application model | CIP objects, producer/consumer connections | IO-Controller / IO-Device with slot/subslot model | Master/slave process image with on-the-fly frame processing |
| Real-time mechanism | Standard UDP/IP I/O, switch QoS and multicast control; CIP Sync/Motion for synchronization | Layer 2 frames (RT), scheduled time slots (IRT) | A single summation frame processed in hardware by every slave |
| Special slave hardware | Not required for standard I/O | IRT needs special ASICs | Slave controller (ESC) required |
| Standard switches | Yes (managed recommended) | RT yes, IRT needs IRT-capable switching | No switches, slaves forward frames |
| Routability | I/O is IP/UDP and can be routed with multicast routing; explicit messaging is routable | RT frames are Layer 2 and not routable | Layer 2, not routable |
| Typical cycle | ms range; sub-ms with capable hardware | ms range (RT), down to the µs range (IRT) | Down to the µs range |
| Safety | CIP Safety | PROFIsafe | FSoE |

The comparison is qualitative. Actual performance depends on the devices, topology, and configuration.

### 19. Troubleshooting

#### 19.1 Selected Forward_Open Extended Status Codes

When general status is `0x01`, the additional status word identifies the cause.

| Extended status | Meaning |
| --- | --- |
| `0x0100` | Connection in use or duplicate Forward_Open |
| `0x0103` | Transport class and trigger combination not supported |
| `0x0106` | Ownership conflict (another originator owns the connection point) |
| `0x0108` | Invalid network connection parameter (type, priority, fixed/variable) |
| `0x0109` | Invalid connection size (assembly size mismatch) |
| `0x0111` | RPI not supported |
| `0x0113` | Out of connections |
| `0x0114` / `0x0115` / `0x0116` | Electronic key mismatch: vendor ID or product code / device type / revision |
| `0x0117` | Invalid produced or consumed application path |
| `0x0118` | Invalid or inconsistent configuration application path |
| `0x0203` | Connection timed out |
| `0x0204` | Unconnected request timed out |
| `0x0311` / `0x0312` | Invalid port ID / invalid node address in the route path |

See the CIP Connection Manager specification for the full list.

#### 19.2 Symptoms and Checks

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Device not found | Wrong subnet, duplicate IP, VLAN or firewall block, cable | Ping, `ListIdentity` broadcast, ARP table, port counters |
| `Forward_Open` rejected | Size/path mismatch, electronic key mismatch, ownership conflict, no free connections | Extended status code, EDS version, assembly sizes (including the 4-byte Run/Idle header and 2-byte sequence count) |
| Connection drops randomly | RPI too fast, timeout multiplier too small, congestion, EMC, duplex mismatch | Ethernet Link counters, switch port statistics, packet capture, increase the multiplier |
| Network slows down when a device is added | Multicast flooding, missing IGMP snooping/querier | Check switch IGMP settings, prefer unicast T→O for small consumers |
| Multicast data does not arrive across routers | TTL = 1 | TCP/IP Interface attribute 8, multicast routing |
| High jitter | No QoS, shared traffic with IT or video, store-and-forward chain | DSCP/802.1p configuration, dedicated VLAN or segment |
| Outputs not updating | Controller in program (Idle) mode, inhibited connection, wrong connection point | Run/Idle state, controller mode, connection status |
| Ring recovery causes faults | DLR recovery longer than connection timeout | Compare RPI × multiplier against recovery time, adjust the multiplier |
| Wrong values | Endianness, byte alignment, scaling | Compare raw assembly bytes against the vendor map |

#### 19.3 Tools

- **Wireshark** dissects the protocols. Useful filters include `enip`, `cip`, `cipcm` (Connection Manager), `cipio` (I/O data), `tcp.port == 44818`, and `udp.port == 2222`. Capture on a mirror port or network tap to see the cyclic traffic.
- Controller diagnostics and the engineering tool's connection status screens.
- The device web pages, when enabled.
- `Get_Attribute_Single` on the Ethernet Link Object for interface and media counters.

### 20. Design Guidelines and Commissioning Checklist

**Network design**

- Use managed, industrial-grade switches with IGMP snooping and querier, QoS (DSCP/802.1p), VLANs, and port statistics.
- Keep the cell's control network separate from IT traffic. Connect to IT through a firewall or gateway.
- Plan IP addressing in advance (static addresses or DHCP reservations, no duplicates).
- Choose RPI values that match process needs. The fastest RPI everywhere wastes bandwidth and controller capacity.
- Use unicast T→O when only one consumer exists.
- For line topologies, limit the number of devices and check the loading on first links.
- Use DLR or RSTP for availability, and verify that recovery time is shorter than the connection timeout.

**Commissioning checklist**

1. Verify cabling, link speed and duplex, and shielding. Check Ethernet Link counters for errors.
2. Assign IP addresses and confirm uniqueness. Discover devices with `ListIdentity`.
3. Import the correct EDS or add-on profile and match the firmware revision (electronic keying).
4. Configure connections (RPI, connection type, timeout multiplier) and I/O mapping.
5. Bring up connections and confirm the API equals the RPI for each device.
6. Verify the data layout with a controlled test (toggle each bit, vary each integer).
7. Test fault behavior: cable pull, device power loss, controller stop, controller mode change.
8. Measure load and latency under production traffic, including peak engineering and vision traffic.
9. Validate safety functions end to end, including worst-case reaction times.
10. Apply security hardening, back up the configuration, and archive the EDS files and firmware versions.

### 21. Conclusion

**Conclusion**

CIP provides a network-independent object model, service set, and connection mechanism, and EtherNet/IP maps it onto standard Ethernet, TCP, and UDP. Explicit messaging over TCP 44818 handles configuration and diagnostics. Implicit messaging over UDP 2222 delivers cyclic assembly data through producer/consumer connections opened by `Forward_Open`. Because it builds on commodity Ethernet, EtherNet/IP integrates easily with IT infrastructure, but deterministic behavior depends on correct switch configuration, multicast control, QoS, and sensible RPI and timeout settings. Extensions add time synchronization (CIP Sync), coordinated motion (CIP Motion), functional safety (CIP Safety), and encrypted, authenticated communication (CIP Security). For robotics and automation, the practical work lies in defining assemblies and handshakes, choosing connection parameters that match the cell's reaction requirements, protecting the network, and validating timing and failure behavior by measurement, since real behavior varies with the vendor's devices and firmware.

**Related Topics**

- CIP Safety protocol internals: Safety Network Numbers, time coordination, CRC schemes, and safety response time calculation
- CIP Motion and CIP Sync: IEEE 1588 profiles, boundary and transparent clocks, and motion update timing
- CIP Security: TLS/DTLS profiles, certificate management, and device enrollment
- Device Level Ring (DLR), PRP/HSR, and RSTP redundancy design
- EDS authoring, add-on profiles, and Forward_Open path/key construction
- Multicast engineering: IGMP snooping, queriers, and TTL planning
- Logix-style tag services and symbolic access over CIP
- Open-source stacks (OpENer, EIPScanner, libplctag, pycomm3) and conformance testing
- Comparison of EtherNet/IP, PROFINET, EtherCAT, and POWERLINK for robot cells
- OPC UA and OPC UA over TSN integration with CIP-based plants
- IEC 62443 zone and conduit design for EtherNet/IP networks
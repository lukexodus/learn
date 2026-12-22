## EtherNet/IP and CIP


### Introduction

**EtherNet/IP** (the "IP" stands for *Industrial Protocol*) is an Industrial Ethernet network standardized and maintained by **ODVA**. It carries the **Common Industrial Protocol (CIP)**, an object-oriented, media-independent application protocol, over standard Ethernet, TCP/IP, and UDP/IP. CIP defines what devices expose (objects, attributes, services, data types, device profiles) and how they exchange data (explicit request/response messaging and implicit cyclic I/O messaging). EtherNet/IP defines how CIP messages are carried on Ethernet.

CIP is the same application layer used by DeviceNet (CAN-based), ControlNet (scheduled token-like medium access), and CompoNet. Because only the network adaptation layer differs, a drive, an I/O block, or a robot controller presents the same object model whichever network it sits on.

**Key Points**

- EtherNet/IP = CIP + the **encapsulation protocol** (TCP port 44818 for explicit messaging) + **UDP port 2222** for implicit I/O + a set of required network objects (TCP/IP Interface, Ethernet Link).
- CIP uses a **producer/consumer** model for I/O. A produced packet carries a connection ID rather than a destination address, so one producer can feed many consumers through IP multicast.
- Devices are described by an **EDS** (Electronic Data Sheet) file and identified by Vendor ID, Device Type, Product Code, and Revision (the Identity Object).
- Determinism comes from the Requested Packet Interval (RPI), prioritization (DSCP, VLAN), and switch configuration. Standard EtherNet/IP I/O is not hard real-time, but CIP Sync (IEEE 1588) and CIP Motion extend it for coordinated motion.
- The classic protocol has no authentication or encryption. **CIP Security** (TLS/DTLS based) adds both and must be designed in with segmentation.

---

### Standards and Protocol Family

| Item | Description |
| --- | --- |
| Governing body | ODVA (publishes *The CIP Networks Library*) |
| International standards | IEC 61158 Type 2, IEC 61784 communication profile family CPF 2 |
| Library volumes (selected) | Volume 1: CIP Common Specification. Volume 2: EtherNet/IP Adaptation of CIP. Volume 5: CIP Safety. Volume 8: CIP Security [Unverified: volume numbering may change between library editions] |
| Transport | TCP 44818 (explicit), UDP 44818 (discovery), UDP 2222 (implicit I/O), TCP/UDP 2221 (CIP Security variants) |
| Related CIP networks | DeviceNet (CAN), ControlNet (CTDMA), CompoNet (time-slot, I/O level) |
| Conformance | ODVA Conformance Test tool and certification, plus plugfests |

---

### CIP Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 370" width="760" height="370" role="img">
<title>CIP Layered Architecture (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">CIP Layered Architecture (svg_diagram)</text>
<rect x="40" y="45" width="680" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="70" text-anchor="middle" font-size="12" fill="currentColor">Application objects and device profiles: Identity, Assembly, drives, I/O, safety, motion</text>
<rect x="40" y="95" width="680" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="120" text-anchor="middle" font-size="12" fill="currentColor">Object model and services: class, instance, attribute, EPATH, data types, status codes</text>
<rect x="40" y="145" width="680" height="40" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="170" text-anchor="middle" font-size="12" fill="currentColor">Connection management and routing: Forward_Open, Unconnected_Send, Message Router, transport classes</text>
<text x="380" y="205" text-anchor="middle" font-size="11" fill="currentColor">Media independent above this line. Network adaptation below is media specific.</text>
<rect x="40" y="215" width="155" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="117" y="240" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">EtherNet/IP</text>
<text x="117" y="262" text-anchor="middle" font-size="11" fill="currentColor">Encapsulation protocol</text>
<text x="117" y="280" text-anchor="middle" font-size="11" fill="currentColor">TCP 44818 explicit</text>
<text x="117" y="298" text-anchor="middle" font-size="11" fill="currentColor">UDP 2222 implicit I/O</text>
<text x="117" y="316" text-anchor="middle" font-size="11" fill="currentColor">IP and Ethernet 802.3</text>
<rect x="215" y="215" width="155" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="292" y="240" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">DeviceNet</text>
<text x="292" y="262" text-anchor="middle" font-size="11" fill="currentColor">CAN physical layer</text>
<text x="292" y="280" text-anchor="middle" font-size="11" fill="currentColor">125, 250, 500 kbit/s</text>
<text x="292" y="298" text-anchor="middle" font-size="11" fill="currentColor">Power and data cable</text>
<rect x="390" y="215" width="155" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="467" y="240" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">ControlNet</text>
<text x="467" y="262" text-anchor="middle" font-size="11" fill="currentColor">CTDMA scheduling</text>
<text x="467" y="280" text-anchor="middle" font-size="11" fill="currentColor">5 Mbit/s</text>
<text x="467" y="298" text-anchor="middle" font-size="11" fill="currentColor">Coax or fiber</text>
<rect x="565" y="215" width="155" height="110" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="642" y="240" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">CompoNet</text>
<text x="642" y="262" text-anchor="middle" font-size="11" fill="currentColor">Time-slot protocol</text>
<text x="642" y="280" text-anchor="middle" font-size="11" fill="currentColor">Up to 4 Mbit/s</text>
<text x="642" y="298" text-anchor="middle" font-size="11" fill="currentColor">Flat cable, I/O level</text>
<text x="380" y="352" text-anchor="middle" font-size="11" fill="currentColor">EtherNet/IP is CIP carried over standard Ethernet, TCP/IP, and UDP/IP.</text>
</svg>

---

### CIP Object Model

CIP models every device as a collection of **objects**. An object is a **class** (a type) with one or more **instances**, each instance having **attributes** (data) and supporting **services** (operations). Every addressable item is reached with a **Class ID / Instance ID / Attribute ID** triple:

- **Instance 0** of a class holds class-level attributes (revision, number of instances, maximum instance, and so on).
- Class IDs are 16 bits. The range `0x01`–`0x63` and `0x00F0`–`0x02FF` is reserved for ODVA-defined objects, and vendor-specific classes use other ranges defined by the specification.

#### Frequently Used Objects

| Class ID | Object | Role |
| --- | --- | --- |
| `0x01` | Identity | Vendor ID, device type, product code, revision, status, serial number, product name. Mandatory in every device |
| `0x02` | Message Router | Routes explicit requests to the target object. Mandatory |
| `0x04` | Assembly | Groups attributes from many objects into one block of bytes for I/O exchange and configuration |
| `0x06` | Connection Manager | Handles Forward_Open, Forward_Close, Unconnected_Send |
| `0x47` | Device Level Ring (DLR) | Ring redundancy status and configuration |
| `0x48` | Quality of Service (QoS) | DSCP and 802.1Q priority settings |
| `0xF4` | Port | Describes the CIP ports of the device (for routing) |
| `0xF5` | TCP/IP Interface | IP address, mask, gateway, DNS, host name, multicast configuration, address conflict detection |
| `0xF6` | Ethernet Link | Speed, duplex, MAC address, counters, interface state |
| `0x39` / `0x3A` | Safety Supervisor / Safety Validator | CIP Safety state and message validation |
| `0x42` | Motion Device Axis | CIP Motion axis model |
| `0x43` | Time Sync | CIP Sync (IEEE 1588) status |

Class IDs for the secure-communication objects (CIP Security, EtherNet/IP Security, Certificate Management) are defined in the CIP Security specification.

#### Identity Object (Class `0x01`) Attributes

| Attr | Name | Type |
| --- | --- | --- |
| 1 | Vendor ID | UINT (for example 1 = Rockwell Automation) |
| 2 | Device Type | UINT (profile, for example `0x02` AC drive, `0x0C` communications adapter, `0x0E` PLC, `0x2B` generic device) |
| 3 | Product Code | UINT |
| 4 | Revision | USINT major, USINT minor |
| 5 | Status | WORD (owned, configured, major and minor fault bits, extended device status) |
| 6 | Serial Number | UDINT |
| 7 | Product Name | SHORT_STRING (length byte plus ASCII) |

The four identity fields Vendor ID, Device Type, Product Code, and Revision are the basis of **electronic keying** (see Connection Management).

#### Common Services

A service code in a reply is the request code with bit 7 set (`request | 0x80`).

| Code | Service | Typical Target |
| --- | --- | --- |
| `0x01` | Get_Attributes_All | Identity (returns all attributes in one block) |
| `0x02` | Set_Attributes_All | Configuration objects |
| `0x05` | Reset | Identity (type 0 = power cycle emulation, type 1 = factory defaults and reset) |
| `0x0A` | Multiple_Service_Packet | Message Router (bundles several requests) |
| `0x0E` | Get_Attribute_Single | Any attribute |
| `0x10` | Set_Attribute_Single | Any settable attribute |
| `0x4B` | Forward_Close alternative: none | See `0x4E` |
| `0x4E` | Forward_Close | Connection Manager |
| `0x52` | Unconnected_Send | Connection Manager |
| `0x54` | Forward_Open | Connection Manager |
| `0x5B` | Large_Forward_Open | Connection Manager (connection sizes above 511 bytes) |
| `0x4C` / `0x4D` | Read Tag / Write Tag | Logix controllers (vendor-specific data table access, class `0x6B`) |

Service `0x52` also appears as "Read Tag Fragmented" in Logix controllers. The target class decides the meaning.

#### Reply Format and General Status Codes

A CIP reply is: reply service, reserved byte, general status (1 byte), additional status size in 16-bit words (1 byte), additional status words, then service data.

| Status | Meaning |
| --- | --- |
| `0x00` | Success |
| `0x01` | Connection failure (details in extended status) |
| `0x04` | Path segment error (path could not be parsed) |
| `0x05` | Path destination unknown (class or instance not present) |
| `0x08` | Service not supported |
| `0x0E` | Attribute not settable |
| `0x10` | Device state conflict |
| `0x14` | Attribute not supported |
| `0x15` | Too much data |
| `0x16` | Object does not exist |
| `0x13` | Not enough data |
| `0x26` | Path size invalid |

Check the CIP Common Specification for the complete table [Unverified: this is a working subset].

---

### Data Types and EPATH

#### Elementary Data Types

| Type | Code | Size | Notes |
| --- | --- | --- | --- |
| BOOL | `0xC1` | 1 byte |  |
| SINT / INT / DINT / LINT | `0xC2` / `0xC3` / `0xC4` / `0xC5` | 1 / 2 / 4 / 8 B | Signed, little-endian |
| USINT / UINT / UDINT / ULINT | `0xC6` / `0xC7` / `0xC8` / `0xC9` | 1 / 2 / 4 / 8 B | Unsigned, little-endian |
| REAL / LREAL | `0xCA` / `0xCB` | 4 / 8 B | IEEE 754 |
| STRING | `0xD0` | 2-byte length + characters |  |
| BYTE / WORD / DWORD / LWORD | `0xD1`–`0xD4` | 1 / 2 / 4 / 8 B | Bit strings |
| SHORT_STRING | `0xDA` | 1-byte length + characters |  |

CIP data is **little-endian**. This matters when I/O data is exchanged with controllers or devices that use another byte order internally.

#### EPATH (Encoded Path)

A path is a sequence of **segments**. The request header holds the path size in 16-bit words.

| Segment | Encoding | Meaning |
| --- | --- | --- |
| Logical class (8-bit / 16-bit) | `0x20 cc` / `0x21 00 cc cc` | Class ID |
| Logical instance | `0x24 ii` / `0x25 00 ii ii` | Instance ID |
| Logical attribute | `0x30 aa` / `0x31 00 aa aa` | Attribute ID |
| Logical connection point | `0x2C pp` / `0x2D 00 pp pp` | Assembly instance used as a connection point |
| Electronic key (format 4) | `0x34 0x04` + vendor, device type, product code, major (bit 7 = compatibility), minor | Keying in Forward_Open paths |
| Symbolic (ANSI extended) | `0x91 len name [pad]` | Tag name (Logix tags), padded to an even length |
| Port | `0x01 ll` | Port 1, link address ll (for example backplane slot) |

**Example**

Reading the Identity Object, instance 1, attribute 1 (Vendor ID):

```plaintext
0E 03 20 01 24 01 30 01
|  |  |-------------------- path: class 0x01, instance 0x01, attribute 0x01
|  +-- path size: 3 words
+----- service 0x0E: Get_Attribute_Single
```

---

### EtherNet/IP Encapsulation Protocol

Explicit messages travel inside **encapsulation** frames over TCP port 44818. Discovery uses UDP port 44818. All header fields are little-endian.

| Field | Size | Meaning |
| --- | --- | --- |
| Command | 2 B | Encapsulation command |
| Length | 2 B | Bytes following the header |
| Session Handle | 4 B | Assigned by the target in RegisterSession |
| Status | 4 B | 0 on success |
| Sender Context | 8 B | Echoed back, free for the client to match replies |
| Options | 4 B | 0 |

| Command | Code | Purpose |
| --- | --- | --- |
| NOP | `0x0000` | No reply, keep-alive |
| ListServices | `0x0004` | Which encapsulation services are supported |
| ListIdentity | `0x0063` | Discovery (UDP broadcast or TCP). Reply holds identity data |
| ListInterfaces | `0x0064` | Optional |
| RegisterSession | `0x0065` | Opens a session. Data: protocol version 1, option flags 0 |
| UnRegisterSession | `0x0066` | Closes the session (no reply) |
| SendRRData | `0x006F` | Unconnected request/response (UCMM) |
| SendUnitData | `0x0070` | Connected explicit messages (Class 3) |

| Encapsulation Status | Meaning |
| --- | --- |
| `0x0000` | Success |
| `0x0001` | Invalid or unsupported command |
| `0x0002` | Insufficient memory |
| `0x0003` | Poorly formed or incorrect data |
| `0x0064` | Invalid session handle |
| `0x0065` | Invalid length |
| `0x0069` | Unsupported protocol revision |

#### Common Packet Format (CPF)

The data of SendRRData, SendUnitData, and implicit I/O packets uses the CPF: an item count (2 B) followed by items, each with type (2 B), length (2 B), and data.

| Item Type | Code | Use |
| --- | --- | --- |
| Null address | `0x0000` | Unconnected messages |
| ListIdentity response | `0x000C` | Discovery reply |
| Connected address | `0x00A1` | Connection ID for connected explicit messages |
| Connected data | `0x00B1` | Sequence count plus payload |
| Unconnected data | `0x00B2` | CIP request or reply |
| Sockaddr info (O→T / T→O) | `0x8000` / `0x8001` | IP address and port for I/O of a connection |
| Sequenced address | `0x8002` | Connection ID plus 32-bit sequence number for implicit I/O |

SendRRData data layout: interface handle (4 B, 0), timeout (2 B), then the CPF with a null address item and an unconnected data item holding the CIP request.

---

### Messaging Types

| Type | Transport | Typical Use | Properties |
| --- | --- | --- | --- |
| **Unconnected explicit (UCMM)** | TCP 44818, SendRRData | Configuration, diagnostics, Forward_Open itself, occasional tag access | Self-contained request and reply, full path in every message, higher overhead |
| **Connected explicit (Class 3)** | TCP 44818, SendUnitData | Repeated tag reads and writes, HMI polling | Path resolved once at Forward_Open, a connection ID plus a sequence count identifies each message |
| **Implicit I/O (Class 1)** | UDP 2222 | Cyclic process data between scanner and adapter | Producer/consumer, multicast or unicast, no application-level acknowledgement, sequence count for ordering |
| **Implicit I/O (Class 0)** | UDP 2222 | Rare, no sequence count | Used for some specific profiles |

**Transport classes** describe how a connection endpoint behaves: Class 0 and 1 are produce-only without application acknowledgement (Class 1 adds a 16-bit sequence count), and Class 2 and 3 are acknowledged request/response endpoints (Class 3 is the common one for connected explicit messaging).

```mermaid
flowchart TD
    A["Need to exchange data with a CIP device"] --> B{"Cyclic, time-driven process data?"}
    B -->|"Yes"| C["Implicit I/O: Forward_Open a Class 1 connection, data flows on UDP 2222"]
    B -->|"No"| D{"Repeated access to the same target?"}
    D -->|"Yes"| E["Connected explicit: Forward_Open a Class 3 connection, SendUnitData on TCP 44818"]
    D -->|"No"| F["Unconnected explicit: SendRRData on TCP 44818"]
    F --> G{"Target behind a gateway or chassis?"}
    G -->|"Yes"| H["Wrap in Unconnected_Send with a route path"]
    G -->|"No"| I["Send directly to the Message Router"]
```

#### Routing Through Gateways

An EtherNet/IP scanner can reach devices on other CIP networks or a chassis backplane through **Unconnected_Send** (service `0x52`, Connection Manager class `0x06`, instance 1). The request carries priority/tick and timeout fields, the embedded message request with its size, a pad byte when the size is odd, a route path size, a reserved byte, and the **route path**. The route path is made of port segments. For example `01 00` means "port 1 (backplane), link address 0 (slot 0)" and `01 03` selects slot 3.

---

### Connection Management

#### Lifecycle

```mermaid
sequenceDiagram
    participant S as Scanner (originator)
    participant A as Adapter (target)
    S->>A: TCP connect to port 44818
    S->>A: RegisterSession
    A-->>S: Session handle
    S->>A: SendRRData with Forward_Open (service 0x54, class 0x06)
    A-->>S: Success: connection IDs and actual packet intervals
    loop Every RPI
        S->>A: UDP 2222 O to T packet (outputs, run or idle)
        A->>S: UDP 2222 T to O packet (inputs, to unicast or multicast address)
    end
    Note over S,A: Connection times out if no packet arrives within the connection timeout
    S->>A: SendRRData with Forward_Close (service 0x4E)
    A-->>S: Success
    S->>A: UnRegisterSession
```

The two directions are named from the originator's view: **O→T** (originator to target, outputs) and **T→O** (target to originator, inputs).

#### Forward_Open Request (service `0x54`, class `0x06`, instance 1)

| Field | Size | Notes |
| --- | --- | --- |
| Priority / time tick | 1 B | Time tick exponent in bits 3–0 (tick = 2^n ms) |
| Timeout ticks | 1 B | Time to wait for the open reply, in ticks |
| O→T network connection ID | 4 B | 0 if the target assigns it |
| T→O network connection ID | 4 B | Proposed by the originator |
| Connection serial number | 2 B | Unique per originator connection |
| Originator vendor ID | 2 B |  |
| Originator serial number | 4 B | Together with the two fields above, identifies the connection |
| Connection timeout multiplier | 1 B | 0 to 7 |
| Reserved | 3 B |  |
| O→T RPI | 4 B | Microseconds |
| O→T network connection parameters | 2 B | See below (4 B in Large_Forward_Open) |
| T→O RPI | 4 B | Microseconds |
| T→O network connection parameters | 2 B |  |
| Transport type / trigger | 1 B | Direction bit 7, production trigger bits 6–4, transport class bits 3–0. Common values: `0x01` Class 1 cyclic, `0xA3` Class 3 server |
| Connection path size | 1 B | Words |
| Connection path | n B | Optional electronic key, then configuration instance and connection points |

**Network connection parameters** (16 bit): bit 15 redundant owner, bits 14–13 connection type (0 null, 1 multicast, 2 point-to-point), bits 11–10 priority (0 low, 1 high, 2 scheduled, 3 urgent), bit 9 size type (0 fixed, 1 variable), bits 8–0 connection size in bytes. The size **includes** the 16-bit sequence count and, for O→T, the 32-bit run/idle header. The 9-bit size field caps a standard connection at 511 bytes. **Large_Forward_Open** (`0x5B`) widens the parameters to 32 bits with a 16-bit size field.

For 8 bytes of output data:

$$S_{O\to T} = 8 + 4 + 2 = 14 \quad\Rightarrow\quad \text{params} = (2 \ll 13) \mid 14 = \texttt{0x400E}$$

For 8 bytes of multicast input data:

$$S_{T\to O} = 8 + 2 = 10 \quad\Rightarrow\quad \text{params} = (1 \ll 13) \mid 10 = \texttt{0x200A}$$

**Connection path for I/O**: `[key] 20 04 24 <cfg> 2C <out> 2C <in>`, meaning Assembly class, configuration assembly instance, O→T connection point (the output assembly the target consumes), and T→O connection point (the input assembly the target produces). Heartbeat instances used for Input Only and Listen Only connections are device-specific and listed in the EDS.

#### Timeouts

The target (and the originator) declare the connection lost after

$$T_{timeout} = RPI \cdot 2^{\,m+2}, \qquad m \in \{0,\dots,7\}$$

so the multiplier gives 4, 8, 16, 32, 64, 128, 256, or 512 missed intervals. With RPI = 10 ms and $m = 1$, the timeout is $10 \cdot 8 = 80$ ms. When an O→T connection times out, the adapter must drive its outputs to the configured safe or hold state.

The Forward_Open time tick and ticks combine as $T_{open} = 2^{n}\,\text{ms} \cdot N_{ticks}$. This bounds how long the originator waits for an open reply.

#### Electronic Keying

Format 4 key segments let the originator demand that the target matches Vendor ID, Device Type, Product Code, and revision. Modes seen in engineering tools:

- **Exact Match**: all identity fields and the major and minor revision must match.
- **Compatible Module**: the major revision must be equal or higher, subject to the compatibility bit semantics the device supports.
- **Disable Keying**: no check (use only when substituting devices deliberately).

#### Frequent Forward_Open Failures (general status `0x01`, extended status)

| Extended Status | Meaning | First Checks |
| --- | --- | --- |
| `0x0100` | Connection in use or duplicate Forward_Open | Stale connection, serial number reuse |
| `0x0103` | Transport class or trigger combination not supported | Transport byte against EDS |
| `0x0106` | Ownership conflict | Another scanner owns the exclusive-owner connection |
| `0x0108` | Invalid network connection parameter | Type, priority, or fixed/variable bits |
| `0x0109` | Invalid connection size | Size must include sequence count and run/idle header |
| `0x0111` | RPI not supported | Faster than the device allows, check EDS range |
| `0x0113` | Out of connections | Device connection capacity exhausted |
| `0x0114` / `0x0115` / `0x0116` | Vendor/product code, device type, or revision mismatch | Electronic keying versus the actual device |
| `0x0117` | Invalid produced or consumed application path | Connection point instance numbers |
| `0x0118` | Invalid or inconsistent configuration application path | Configuration assembly instance and size |
| `0x0203` | Connection timed out | Network or load problem during the open |
| `0x0204` | Unconnected request timed out | Target not responding, routing problem |
| `0x0315` | Invalid segment type in path | Malformed connection path |

Verify against the specification when decoding a capture [Unverified: working subset].

#### Forward_Close (service `0x4E`)

Fields: priority/tick, timeout ticks, connection serial number, originator vendor ID, originator serial number, path size, reserved, and the connection path to the same target. Always close connections cleanly. Orphaned connections consume the limited connection slots of a device until they time out.

---

### Implicit I/O Messaging

#### Packet Format

An I/O packet is a UDP datagram to port 2222 containing a CPF with two items:

| Item | Content |
| --- | --- |
| Sequenced address item (`0x8002`) | Connection ID (4 B) and 32-bit encapsulation sequence number (4 B) |
| Connected data item (`0x00B1`) | 16-bit CIP sequence count, optional 32-bit run/idle header (O→T only), application data |

The **run/idle header** has bit 0 set to *Run* when the scanner controller is in run mode and clear when it is in program (idle) mode. An adapter receiving *Idle* must treat outputs according to its idle policy (typically a configured safe state). Consumers detect stale or duplicate packets by comparing 16-bit sequence counts modulo $2^{16}$:

$$\Delta = (s_{new} - s_{last}) \bmod 2^{16}, \qquad \text{accept if } 0 < \Delta < 2^{15}$$

[Inference: this is the usual modular comparison, confirm rollover rules in the specification].

#### Production Triggers

| Trigger | Behavior |
| --- | --- |
| Cyclic | Packet every RPI |
| Change of State (COS) | Packet on data change, plus a heartbeat at the production inhibit or timeout interval |
| Application object | Producer decides (used for some specialized connections) |

#### Multicast and Unicast

- T→O data can be **multicast** (several consumers, for example Listen Only connections) or **point-to-point (unicast)** (one consumer, avoids flooding).
- The multicast address block is configured through the TCP/IP Interface Object (multicast configuration attribute), with a default block starting at `239.192.1.0` [Unverified: verify allocation algorithm in the EtherNet/IP adaptation volume]. The default **TTL of 1** keeps multicast from crossing routers.
- Without **IGMP snooping** (and an IGMP querier), a switch floods multicast to every port, which can saturate low-bandwidth device ports.

#### Packet Size and Bandwidth

For a T→O packet with $D$ bytes of application data (no run/idle header), the on-wire size including preamble, FCS, and inter-frame gap is

$$L_{wire} = 14 + 20 + 8 + (20 + D) + 4 + 8 + 12 = 86 + D \ \text{bytes}$$

where the term $(20 + D)$ is the CPF: item count 2, sequenced address item 12, connected data item header 4, sequence count 2, plus data. An O→T packet adds 4 bytes for the run/idle header. Bandwidth per connection and direction:

$$U = \frac{8\,L_{wire}}{R \cdot RPI}$$

**Example**

$D = 32$ bytes gives $L_{wire} = 118$ bytes $= 944$ bits. At RPI = 5 ms and $R = 100$ Mbit/s, $U = 944 / (10^{8} \cdot 0.005) \approx 0.19\%$ per connection. A scanner with 100 such connections receives about $18.9$ Mbit/s, roughly 19% of a 100 Mbit/s link, before explicit traffic and other overhead. A common planning rule keeps the sustained I/O load well below the link capacity, for instance under 30–50% [Inference: rule of thumb, not a guarantee].

The scanner's total load is bounded by the sum over all connections:

$$\sum_{i} \frac{8\,L_{wire,i}}{RPI_i} \le \alpha\,R, \qquad \alpha \approx 0.3\ \text{to}\ 0.5$$

#### RPI Versus Actual Packet Interval

The originator requests an RPI, and the target replies with an **Actual Packet Interval (API)** that may be slower if the device cannot meet the request. Use the returned API for timeout and jitter planning. Setting an RPI below what the controller task and the network can sustain does not improve control quality and raises load.

---

### Network Services and Required Objects

#### TCP/IP Interface Object (Class `0xF5`)

| Attr | Name | Notes |
| --- | --- | --- |
| 1 | Status | Configuration validity, ACD status |
| 2 | Configuration Capability | Static, BOOTP, DHCP support |
| 3 | Configuration Control | Active method (static, BOOTP, DHCP) |
| 4 | Physical Link Object | Path to the Ethernet Link Object |
| 5 | Interface Configuration | IP address, mask, gateway, DNS 1 and 2, domain name |
| 6 | Host Name |  |
| 8 | TTL Value | Multicast time-to-live, default 1 |
| 9 | Mcast Config | Multicast allocation control, start address, count |
| 10 | Select ACD | Enables address conflict detection |
| 11 | Last Conflict Detected | Diagnostic record of an address conflict |

**Address Conflict Detection (ACD)** (RFC 5227 style probing) prevents a device from using an IP address already in use. A device that detects a conflict disables its interface or retries per the specification, and the Network Status LED indicates a duplicate address.

#### Ethernet Link Object (Class `0xF6`)

Attributes include interface speed (1), interface flags (2), physical (MAC) address (3), interface counters (4), media counters (5), interface control (6), interface type (7), interface state (8), admin state (9), and interface label (10). The media counters (alignment errors, FCS errors, collisions, and so on) are a first diagnostic stop for cabling problems.

#### Quality of Service

The QoS Object (class `0x48`) configures DSCP marking per message class. The commonly cited defaults are:

| Traffic | Default DSCP |
| --- | --- |
| Urgent | 55 |
| Scheduled | 47 |
| High | 43 |
| Low | 31 |
| Explicit messaging | 27 |

802.1Q priority tagging can be enabled separately. Managed switches must trust and honor DSCP or priority for this to matter.

#### Device Level Ring (DLR)

DLR gives a ring of dual-port EtherNet/IP devices fault tolerance with one **ring supervisor** that blocks one port in normal operation, sends **beacon** frames (EtherType `0x80E1`), and unblocks the port after a link failure. Typical recovery lies in the low milliseconds range but depends on ring size and device implementation [Unverified]. Devices with embedded two-port switches can be wired in a line or ring without external switches. A ring needs at least one supervisor, and redundant supervisors are supported.

---

### Device Description: EDS

The **Electronic Data Sheet** is an INI-style text file with sections that engineering tools use to configure connections and parameters:

| Section | Content |
| --- | --- |
| `[File]` | Description, creation and modification dates, EDS file revision |
| `[Device]` | Vendor code and name, product type, product code, major and minor revision, product name, catalog number |
| `[Device Classification]` | Network class, for example EtherNetIP |
| `[Params]` | Configurable parameters with data type, range, default, units |
| `[Assembly]` | Assembly instances with member sizes and layout |
| `[Connection Manager]` | Supported connection types, transport and trigger, RPI limits, connection point paths |
| `[Port]` | Port description (Ethernet), path to the Port Object |
| `[Capacity]` | Maximum connections, packets per second |

Abbreviated, illustrative header:

```plaintext
[File]
        DescText = "Example Robot I/O";
        CreateDate = 10-04-2026;
        CreateTime = 09:00:00;
        Revision = 1.1;

[Device]
        VendCode = 1234;
        VendName = "Example Robotics";
        ProdType = 7;
        ProdTypeStr = "Generic Discrete I/O";
        ProdCode = 42;
        MajRev = 1;
        MinRev = 1;
        ProdName = "EX-IO 8DI8DO";
        Catalog = "EX-IO-8";
```

Treat the EDS as a versioned interface. Tie it to firmware, and bump the revision whenever assembly layouts, parameters, or connection points change. The `[Connection Manager]` entries are dense, positional records, so generate them from a device model instead of editing them by hand.

---

### Extensions

| Extension | Purpose | Notes |
| --- | --- | --- |
| **CIP Sync** | Clock synchronization using IEEE 1588-2008 (PTPv2) | Time Sync Object, hardware timestamping gives sub-microsecond to microsecond-level accuracy depending on implementation [Unverified] |
| **CIP Motion** | Coordinated multi-axis motion over EtherNet/IP | Uses Class 1 connections with time-stamped data and CIP Sync, update periods typically sub-millisecond to a few milliseconds [Unverified] |
| **CIP Safety** | Functional safety over the same network (black channel) | Safety Validator and Supervisor objects, safety CRCs, time coordination, safety network numbers, certified endpoints (SIL 3, PL e capable) |
| **CIP Security** | Authentication, integrity, and confidentiality | TLS for explicit and DTLS for implicit messaging, X.509 certificates, secure ports (2221), profiles of increasing capability [Unverified: check supported profiles per device] |
| **Integration of Modbus devices** | Gateway objects expose Modbus devices as CIP | Used in mixed installations |

---

### Code Examples

#### Explicit Messaging Client in Python (Raw Sockets)

The script opens an encapsulation session, sends a Get_Attributes_All to the Identity Object, and decodes the reply. It also includes a UDP List Identity scanner. Tests run without hardware.

```python
import socket
import struct

ENIP_PORT = 44818
CMD_LIST_IDENTITY = 0x0063
CMD_REGISTER_SESSION = 0x0065
CMD_UNREGISTER_SESSION = 0x0066
CMD_SEND_RR_DATA = 0x006F
ITEM_NULL_ADDRESS = 0x0000
ITEM_LIST_IDENTITY = 0x000C
ITEM_UNCONNECTED_DATA = 0x00B2
HEADER = struct.Struct("<HHII8sI")  # command, length, session, status, context, options


def encap(command, session=0, data=b"", context=b"pyenip00"):
    return HEADER.pack(command, len(data), session, 0, context, 0) + data


def parse_encap(frame):
    if len(frame) < HEADER.size:
        raise ValueError("short encapsulation header")
    command, length, session, status, _ctx, _opt = HEADER.unpack_from(frame)
    if len(frame) < HEADER.size + length:
        raise ValueError("truncated encapsulation data")
    return command, session, status, frame[HEADER.size:HEADER.size + length]


def logical_segment(kind, value):
    """kind: 0x20 class, 0x24 instance, 0x30 attribute. 16-bit form is kind | 0x01."""
    if value <= 0xFF:
        return bytes([kind, value])
    return bytes([kind | 0x01, 0x00]) + struct.pack("<H", value)


def epath(class_id, instance_id, attribute_id=None):
    path = logical_segment(0x20, class_id) + logical_segment(0x24, instance_id)
    if attribute_id is not None:
        path += logical_segment(0x30, attribute_id)
    return path


def cip_request(service, path, data=b""):
    if len(path) % 2:
        raise ValueError("EPATH must be a whole number of 16-bit words")
    return bytes([service, len(path) // 2]) + path + data


def rr_data(cip):
    """SendRRData payload: interface handle, timeout, CPF with null address and unconnected data."""
    return (struct.pack("<IHH", 0, 10, 2)
            + struct.pack("<HH", ITEM_NULL_ADDRESS, 0)
            + struct.pack("<HH", ITEM_UNCONNECTED_DATA, len(cip)) + cip)


def cpf_items(data):
    _handle, _timeout, count = struct.unpack_from("<IHH", data, 0)
    pos, items = 8, []
    for _ in range(count):
        item_type, length = struct.unpack_from("<HH", data, pos)
        items.append((item_type, data[pos + 4:pos + 4 + length]))
        pos += 4 + length
    return items


def parse_cip_reply(cip):
    service, _reserved, status, extra_words = struct.unpack_from("<BBBB", cip, 0)
    extra = cip[4:4 + 2 * extra_words]
    return service, status, extra, cip[4 + 2 * extra_words:]


def decode_identity(payload):
    vendor, dev_type, code, major, minor, status, serial = struct.unpack_from("<HHHBBHI", payload, 0)
    name_len = payload[14]
    return {
        "vendor_id": vendor, "device_type": dev_type, "product_code": code,
        "revision": f"{major}.{minor}", "status": status, "serial": serial,
        "name": payload[15:15 + name_len].decode("ascii", "replace"),
    }


class EnipClient:
    def __init__(self, host, timeout=2.0):
        self.sock = socket.create_connection((host, ENIP_PORT), timeout=timeout)
        self.session = 0

    def _recv_exact(self, n):
        buf = b""
        while len(buf) < n:
            chunk = self.sock.recv(n - len(buf))
            if not chunk:
                raise ConnectionError("peer closed the connection")
            buf += chunk
        return buf

    def _transact(self, command, data):
        self.sock.sendall(encap(command, self.session, data))
        header = self._recv_exact(HEADER.size)
        length = struct.unpack_from("<H", header, 2)[0]
        _cmd, session, status, body = parse_encap(header + self._recv_exact(length))
        if status != 0:
            raise RuntimeError(f"encapsulation status 0x{status:04X}")
        return session, body

    def register_session(self):
        self.session, _ = self._transact(CMD_REGISTER_SESSION, struct.pack("<HH", 1, 0))

    def request(self, service, path, data=b""):
        _, body = self._transact(CMD_SEND_RR_DATA, rr_data(cip_request(service, path, data)))
        for item_type, payload in cpf_items(body):
            if item_type == ITEM_UNCONNECTED_DATA:
                reply_service, status, extra, data_out = parse_cip_reply(payload)
                if reply_service != (service | 0x80):
                    raise RuntimeError(f"unexpected reply service 0x{reply_service:02X}")
                return status, extra, data_out
        raise RuntimeError("no unconnected data item in reply")

    def close(self):
        try:
            self.sock.sendall(encap(CMD_UNREGISTER_SESSION, self.session))
        finally:
            self.sock.close()


def parse_list_identity(frame):
    _cmd, _session, status, data = parse_encap(frame)
    if status != 0:
        return None
    (count,) = struct.unpack_from("<H", data, 0)
    pos = 2
    for _ in range(count):
        item_type, length = struct.unpack_from("<HH", data, pos)
        item = data[pos + 4:pos + 4 + length]
        pos += 4 + length
        if item_type != ITEM_LIST_IDENTITY:
            continue
        _family, port, addr = struct.unpack_from("!HH4s", item, 2)   # socket address is big-endian
        vendor, dev_type, code, major, minor, st, serial = struct.unpack_from("<HHHBBHI", item, 18)
        name_len = item[32]
        return {
            "ip": socket.inet_ntoa(addr), "port": port, "vendor_id": vendor,
            "device_type": dev_type, "product_code": code, "revision": f"{major}.{minor}",
            "serial": serial, "name": item[33:33 + name_len].decode("ascii", "replace"),
        }
    return None


def list_identity(broadcast="255.255.255.255", wait=2.0):
    import time
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)
    s.settimeout(0.3)
    s.sendto(encap(CMD_LIST_IDENTITY), (broadcast, ENIP_PORT))
    found, deadline = {}, time.monotonic() + wait
    while time.monotonic() < deadline:
        try:
            frame, _src = s.recvfrom(1500)
        except socket.timeout:
            continue
        try:
            info = parse_list_identity(frame)
        except (ValueError, struct.error):
            continue
        if info:
            found[info["ip"]] = info
    s.close()
    return found


# ---- tests (run with pytest, no hardware required) ----
def test_epath_and_request_bytes():
    assert epath(1, 1, 1).hex() == "200124013001"
    assert epath(0x300, 1).hex() == "210000032401"
    assert cip_request(0x0E, epath(1, 1, 1)).hex() == "0e03200124013001"


def test_encapsulation_header():
    frame = encap(CMD_REGISTER_SESSION, 0, struct.pack("<HH", 1, 0))
    assert len(frame) == 28 and frame[:4].hex() == "65000400"
    cmd, session, status, body = parse_encap(frame)
    assert (cmd, session, status, body) == (CMD_REGISTER_SESSION, 0, 0, b"\x01\x00\x00\x00")


def test_rr_data_roundtrip():
    cip = cip_request(0x01, epath(1, 1))
    assert cpf_items(rr_data(cip)) == [(ITEM_NULL_ADDRESS, b""), (ITEM_UNCONNECTED_DATA, cip)]


def test_identity_decode():
    payload = struct.pack("<HHHBBHI", 1, 0x0C, 0x2A, 2, 7, 0x0030, 0xAABBCCDD) + bytes([5]) + b"EX-IO"
    info = decode_identity(payload)
    assert info["vendor_id"] == 1 and info["revision"] == "2.7" and info["name"] == "EX-IO"


def test_cip_error_reply_parsing():
    reply = bytes([0x8E, 0x00, 0x14, 0x00])   # attribute not supported, no additional status
    assert parse_cip_reply(reply) == (0x8E, 0x14, b"", b"")


def test_list_identity_parse():
    sockaddr = struct.pack("!HH4s8x", 2, ENIP_PORT, bytes([192, 168, 0, 10]))
    item = (struct.pack("<H", 1) + sockaddr + struct.pack("<HHHBBHI", 1, 0x0C, 0x2A, 2, 7, 0, 99)
            + bytes([5]) + b"EX-IO" + bytes([3]))
    data = struct.pack("<H", 1) + struct.pack("<HH", ITEM_LIST_IDENTITY, len(item)) + item
    info = parse_list_identity(encap(CMD_LIST_IDENTITY, 0, data))
    assert info["ip"] == "192.168.0.10" and info["name"] == "EX-IO" and info["serial"] == 99


if __name__ == "__main__":
    import sys
    client = EnipClient(sys.argv[1])
    try:
        client.register_session()
        status, extra, payload = client.request(0x01, epath(0x01, 1))   # Get_Attributes_All
        if status == 0:
            print(decode_identity(payload))
        else:
            print(f"CIP general status 0x{status:02X}, extended status {extra.hex()}")
    finally:
        client.close()
```

**Output** (example, depends on the device):

```plaintext
{'vendor_id': 1234, 'device_type': 7, 'product_code': 42, 'revision': '1.1', 'status': 48, 'serial': 3735928559, 'name': 'EX-IO 8DI8DO'}
```

Some devices return an extra trailing state byte after the product name in Get_Attributes_All. The decoder above ignores it. Some low-end stacks do not implement Get_Attributes_All, in which case read attributes one at a time with service `0x0E`.

#### Forward_Open Builder and Implicit Packet Parser

The builder produces a standard Forward_Open for an exclusive-owner Class 1 connection, and the parser decodes I/O datagrams received on UDP 2222. Sending the Forward_Open uses the same `rr_data` wrapper as above, with the Connection Manager path `20 06 24 01`.

```python
import struct

CONN_TYPE_MULTICAST, CONN_TYPE_P2P = 1, 2
PRIO_LOW, PRIO_HIGH, PRIO_SCHEDULED, PRIO_URGENT = 0, 1, 2, 3


def net_params(conn_type, priority, variable, size):
    if not 0 <= size <= 0x1FF:
        raise ValueError("size must fit in 9 bits (use Large_Forward_Open otherwise)")
    return (conn_type << 13) | (priority << 10) | (int(variable) << 9) | size


def electronic_key(vendor, dev_type, code, major, minor, compatible=False):
    return (bytes([0x34, 0x04]) + struct.pack("<HHH", vendor, dev_type, code)
            + bytes([major | (0x80 if compatible else 0x00), minor]))


def connection_timeout_us(rpi_us, multiplier):
    return rpi_us * (1 << (multiplier + 2))


def build_forward_open(o2t_data, t2o_data, rpi_us, config, out_point, in_point, *,
                       t2o_multicast=True, vendor=0x1234, orig_serial=0xDEADBEEF,
                       conn_serial=1, timeout_mult=1, t2o_id=0x10000001, key=None):
    o2t_size = o2t_data + 4 + 2        # run/idle header + sequence count
    t2o_size = t2o_data + 2            # sequence count
    path = key or b""
    path += bytes([0x20, 0x04, 0x24, config, 0x2C, out_point, 0x2C, in_point])
    t2o_type = CONN_TYPE_MULTICAST if t2o_multicast else CONN_TYPE_P2P
    body = bytes([0x0A, 0xF0])                                    # priority/tick, timeout ticks
    body += struct.pack("<II", 0, t2o_id)                         # O->T ID assigned by target
    body += struct.pack("<HHI", conn_serial, vendor, orig_serial)
    body += bytes([timeout_mult, 0, 0, 0])
    body += struct.pack("<IH", rpi_us, net_params(CONN_TYPE_P2P, PRIO_LOW, False, o2t_size))
    body += struct.pack("<IH", rpi_us, net_params(t2o_type, PRIO_LOW, False, t2o_size))
    body += bytes([0x01, len(path) // 2]) + path                  # Class 1 cyclic client, path
    return bytes([0x54, 2, 0x20, 0x06, 0x24, 0x01]) + body        # service, path size, Connection Manager


def build_implicit(conn_id, enc_seq, cip_seq, data, run_idle=None):
    payload = struct.pack("<H", cip_seq)
    if run_idle is not None:
        payload += struct.pack("<I", run_idle)
    payload += data
    return (struct.pack("<H", 2)
            + struct.pack("<HHII", 0x8002, 8, conn_id, enc_seq)
            + struct.pack("<HH", 0x00B1, len(payload)) + payload)


def parse_implicit(datagram, has_run_idle):
    (count,) = struct.unpack_from("<H", datagram, 0)
    pos, items = 2, {}
    for _ in range(count):
        item_type, length = struct.unpack_from("<HH", datagram, pos)
        items[item_type] = datagram[pos + 4:pos + 4 + length]
        pos += 4 + length
    conn_id, enc_seq = struct.unpack("<II", items[0x8002])
    data = items[0x00B1]
    (cip_seq,) = struct.unpack_from("<H", data, 0)
    run, offset = None, 2
    if has_run_idle:
        run = bool(struct.unpack_from("<I", data, 2)[0] & 1)
        offset = 6
    return {"connection_id": conn_id, "encap_seq": enc_seq, "cip_seq": cip_seq,
            "run": run, "data": data[offset:]}


def seq_is_newer(new, last):
    return 0 < ((new - last) & 0xFFFF) < 0x8000


def test_forward_open_layout():
    fo = build_forward_open(8, 8, 10_000, 0x97, 0x96, 0x64)
    assert len(fo) == 50
    assert fo[:6].hex() == "540220062401"
    assert struct.unpack_from("<IH", fo, 28) == (10_000, 0x400E)    # O->T point-to-point, size 14
    assert struct.unpack_from("<IH", fo, 34) == (10_000, 0x200A)    # T->O multicast, size 10
    assert fo[-8:].hex() == "200424972c962c64"


def test_forward_open_with_key():
    key = electronic_key(1234, 0x07, 42, 1, 1, compatible=True)
    assert len(key) == 10 and key[:2].hex() == "3404" and key[8] == 0x81
    assert len(build_forward_open(8, 8, 10_000, 0x97, 0x96, 0x64, key=key)) == 60


def test_timeout_and_sequence_logic():
    assert connection_timeout_us(10_000, 1) == 80_000
    assert seq_is_newer(5, 4) and not seq_is_newer(4, 5)
    assert seq_is_newer(0, 0xFFFF)                                   # rollover


def test_implicit_roundtrip():
    pkt = build_implicit(0x1234, 7, 3, bytes(range(8)))
    assert len(pkt) == 20 + 8                                        # CPF = 20 + D
    parsed = parse_implicit(pkt, has_run_idle=False)
    assert parsed["connection_id"] == 0x1234 and parsed["cip_seq"] == 3
    assert parsed["data"] == bytes(range(8))
    out = parse_implicit(build_implicit(0x55, 1, 1, b"\xAA\xBB", run_idle=1), has_run_idle=True)
    assert out["run"] is True and out["data"] == b"\xAA\xBB"
```

The 10 ms RPI, the vendor ID, and the assembly instance numbers are placeholders. Take the real values from the target's EDS.

#### Tag Access on a Logix Controller with pycomm3

```python
from pycomm3 import LogixDriver

with LogixDriver("192.168.0.10/1") as plc:        # IP address and chassis slot of the controller
    status = plc.read("Robot_Status")
    if status.error is None:
        print(status.tag, status.value, status.type)
    plc.write(("Cell_Start", True))
```

Behavior depends on the pycomm3 version and the controller family. Tag-based access suits HMI and gateway tasks. For deterministic exchange between a controller and a robot, use implicit I/O connections instead of polling tags.

#### Adapter Device Using an Open-Source Stack (Structural Template)

The OpENer stack (open-source EtherNet/IP adapter) follows a callback pattern. Function and macro names differ between versions and ports [Unverified], so treat this as a structural outline.

```c
#include "opener_api.h"      /* CreateAssemblyObject, ConfigureExclusiveOwnerConnectionPoint, ... */

#define OUTPUT_ASSEMBLY 150  /* consumed by the device (scanner outputs, O to T) */
#define INPUT_ASSEMBLY  100  /* produced by the device (scanner inputs, T to O)  */
#define CONFIG_ASSEMBLY 151

static uint8_t g_out[8];     /* from scanner */
static uint8_t g_in[8];      /* to scanner   */
static uint8_t g_cfg[10];

EipStatus ApplicationInitialization(void) {
    CreateAssemblyObject(OUTPUT_ASSEMBLY, g_out, sizeof(g_out));
    CreateAssemblyObject(INPUT_ASSEMBLY,  g_in,  sizeof(g_in));
    CreateAssemblyObject(CONFIG_ASSEMBLY, g_cfg, sizeof(g_cfg));
    ConfigureExclusiveOwnerConnectionPoint(0, OUTPUT_ASSEMBLY, INPUT_ASSEMBLY, CONFIG_ASSEMBLY);
    return kEipStatusOk;
}

/* Called when new O to T data was written into an assembly */
EipStatus AfterAssemblyDataReceived(CipInstance *instance) {
    /* copy g_out to the application, then apply outputs */
    return kEipStatusOk;
}

/* Called before T to O data is sent */
EipBool8 BeforeAssemblyDataSend(CipInstance *instance) {
    /* refresh g_in from the application, return true if data changed */
    return true;
}

void RunIdleChanged(EipUint32 run_idle_value) {
    /* bit 0 clear = scanner idle: move outputs to the idle state */
}
```

An adapter's IO must also honour the **connection timeout** callback (outputs to safe state), identity data, EDS consistency, and network objects (TCP/IP Interface, Ethernet Link) so that the device passes ODVA conformance testing.

---

### Robotics and Automation Integration

#### Typical Cell Architecture

```mermaid
flowchart LR
    PLC["Cell PLC<br/>EtherNet/IP scanner"] -->|"Class 1 I/O, UDP 2222"| ROB["Robot controller<br/>EtherNet/IP adapter"]
    PLC -->|"Class 1 I/O"| IOB["Remote I/O blocks"]
    PLC -->|"Class 1 I/O"| DRV["Drives and servo axes"]
    PLC <-->|"CIP Safety"| SAF["Safety I/O, E-stop, light curtains"]
    HMI["HMI or SCADA"] -->|"Class 3 explicit or tag reads"| PLC
    GW["Edge gateway<br/>OPC UA or MQTT"] -->|"Explicit messaging"| PLC
```

#### Assembly Design for a Robot Adapter (Illustrative)

| Assembly | Direction | Bytes | Content |
| --- | --- | --- | --- |
| Output assembly 150 | PLC → robot | 0–1 | Control word (start, stop, reset, hold, program select strobe) |
|  |  | 2–3 | Requested program or job number (UINT) |
|  |  | 4–5 | PLC heartbeat counter (UINT) |
|  |  | 6–7 | Reserved |
| Input assembly 100 | Robot → PLC | 0–1 | Status word (ready, running, fault, in home, in position) |
|  |  | 2–3 | Active program number |
|  |  | 4–5 | Fault code |
|  |  | 6–7 | Robot heartbeat counter |

Design rules for robot and cell I/O:

- **Fix the layout and version it**. Add a layout revision in the Identity Object revision or a configuration parameter so mismatches are caught at connection time.
- **Handshake with edge or toggle bits** instead of level-triggered commands, so a repeated packet cannot re-trigger a motion.
- **Use heartbeat counters** in both directions for application-level liveness. The transport-level connection timeout, run/idle, and application watchdog catch different failure modes.
- **Respect run/idle**. When the PLC goes to program mode, the robot adapter must hold or stop in a defined way.
- **Mind the byte order**. CIP uses little-endian, but a robot controller may represent 32-bit values with a different word order. Test with known values.
- **Keep safety out of standard assemblies**. Emergency stops and safe torque off use CIP Safety (or hard-wired safety), never the standard I/O connection.
- Many industrial robot controllers offer an EtherNet/IP adapter and sometimes scanner option. Capabilities, maximum assembly sizes, and minimum RPI differ by model and software option, so check the vendor documentation [Unverified].

---

### Software Engineering Practices

- **Layer the code**: encapsulation framing, CIP service layer, connection manager, and application mapping should be separate modules. The application should see typed process-image structures, not raw byte offsets scattered through the code.
- **Generate layouts from one model**: derive the assembly structs, the EDS `[Assembly]` section, and the PLC data types from a single description, and verify them in CI so a size or offset change cannot slip through.
- **Fuzz and property-test the parsers**: EPATH, CPF, and encapsulation parsers handle attacker-controlled bytes. Use length checks on every field, bounded loops, and fuzzing. EtherNet/IP stacks have historically been affected by parsing vulnerabilities, so keep dependencies updated.
- **Never block the cyclic path**: process I/O in a real-time task and queue explicit requests (tags, parameters) in a lower-priority task.
- **Handle connection loss explicitly**: define behavior on Forward_Open failure, timeout, run/idle change, and reconnection. Back off between reconnect attempts so a flapping network does not exhaust the target's connection slots.
- **Close connections cleanly** (Forward_Close, UnRegisterSession), and use unique connection serial numbers.
- **Collect health metrics**: connection state, actual packet interval, missed packets, sequence gaps, Ethernet Link media counters, and Identity status per device.
- **Test levels**: parser unit tests with captured frames, adapter and scanner interoperability tests against an open-source stack or a vendor simulator, hardware-in-the-loop tests with real devices, and fault injection (cable pull, switch reboot, multicast storm, packet loss).
- **Use the right tools**: Wireshark's `enip`, `cip`, and `cipio` dissectors decode these protocols. Useful capture filters are `tcp port 44818` and `udp port 2222`, and a useful display filter is `enip.command == 0x006f` for SendRRData. Capture from a mirror port or TAP.
- **Pin versions**: firmware, EDS, controller project, and device add-on profile form one deliverable and should be validated together.

---

### Security

- Classic EtherNet/IP has **no authentication, integrity protection, or encryption**. Anyone who reaches TCP 44818 can read attributes, write parameters, or send Reset and Forward_Open requests. UDP 2222 packets can be spoofed to inject data into an existing connection if the attacker learns the connection ID and sequence numbers.
- Apply **segmentation** (IEC 62443 zones and conduits): put the cell network behind a firewall, allow TCP/UDP 44818 and UDP 2222 only between required endpoints, and place an industrial DMZ between control and IT.
- Use **managed switches** with port security, disabled unused ports, and IGMP snooping with a querier, which also limits multicast exposure.
- **CIP Security** adds TLS (explicit) and DTLS (implicit), with certificate or pre-shared key based authentication and device-level user and permission models. Check device and scanner support before relying on it, and plan certificate provisioning and renewal [Unverified: feature coverage varies].
- Disable unused services (web servers, SNMP write, FTP), change default credentials, keep a firmware inventory, and monitor the network passively for new CIP devices and unexpected writes or resets.
- Do not expose EtherNet/IP ports to the internet. Use VPN or a secure gateway with protocol-aware filtering where remote access is required.

---

### Comparison With Other Industrial Ethernet Protocols

| Property | EtherNet/IP | PROFINET (RT) | EtherCAT | Modbus TCP |
| --- | --- | --- | --- | --- |
| Transport | TCP and UDP over IP | Layer-2 frames (EtherType `0x8892`) | One frame processed on the fly by slave hardware | TCP port 502 |
| I/O model | Producer/consumer, multicast or unicast | Provider/consumer between controller and device | Master-driven shared frame | Request/response polling |
| Typical I/O interval | Milliseconds (RPI), tighter with CIP Sync and Motion | About 1 ms and up | 31.25 µs and up | Tens of ms and up |
| Routable | Yes (UDP/IP, multicast needs routing support) | No (Layer 2) | Not for real-time traffic | Yes |
| Device description | EDS | GSDML | ESI | None |
| Safety | CIP Safety | PROFIsafe | Safety over EtherCAT | None |

Intervals are typical ranges and depend on node count, hardware, and configuration [Unverified].

---

### Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Device not discovered | Wrong subnet or VLAN, broadcast filtered, device in BOOTP/DHCP mode without server | List Identity from the same segment, IP configuration attributes, switch settings |
| Forward_Open rejected | Keying mismatch, wrong assembly instances or sizes, RPI too fast, ownership conflict | Extended status code, EDS values, size including 2-byte sequence count and 4-byte run/idle header |
| Connection drops periodically | Network congestion, multicast flooding, switch queueing, timeout multiplier too low, controller task overload | Port counters, IGMP snooping and querier, raise multiplier or RPI, review controller scan time |
| Inputs frozen but connection looks fine | Sequence count not changing, producer application not updating data, COS trigger with no changes | Capture UDP 2222, compare CIP sequence counts |
| Outputs not applied | Scanner in idle mode, wrong byte order, wrong assembly mapping | Run/idle bit, byte-level comparison with the EDS layout |
| High switch CPU or device overload | Unmanaged switch flooding multicast, too many connections or fast RPIs | Use unicast T→O where possible, managed switches, load calculation |
| Duplicate IP address | Static address collision, ACD triggered | Network Status LED, TCP/IP Interface attribute 11, address plan |
| Intermittent errors on a ring | Ring supervisor misconfigured, link flaps, mixed ring devices | DLR object status, Ethernet Link counters, supervisor settings |
| Explicit messages timeout through a gateway | Wrong route path, Unconnected_Send timeout too short, gateway overload | Port segments in the path, increase timeout ticks, check backplane slots |
| Tag read returns a path error | Symbolic path wrong, tag not exported or program-scoped name missing | Check tag scope and spelling, use the controller's tag browser |

**Status LEDs** (common convention; verify per device):

| LED | State | Meaning |
| --- | --- | --- |
| Network Status | Off | No power or no IP address |
|  | Flashing green | IP address assigned, no connections |
|  | Solid green | At least one connection established |
|  | Flashing red | Connection timeout |
|  | Solid red | Duplicate IP address (or fatal fault) |
| Module Status | Flashing green | Standby, not configured |
|  | Solid green | Operational |
|  | Flashing red | Recoverable fault |
|  | Solid red | Unrecoverable fault |

---

**Key Points**

- CIP is an object-oriented application protocol (class, instance, attribute, service) addressed by EPATH and shared by EtherNet/IP, DeviceNet, ControlNet, and CompoNet.
- EtherNet/IP carries explicit messages in encapsulation frames over TCP 44818, and cyclic implicit I/O as UDP 2222 datagrams with a connection ID, a sequence count, and (for outputs) a run/idle header.
- A connection is opened with Forward_Open. The connection size includes the sequence count and run/idle header, the electronic key protects against wrong devices, and the timeout multiplier defines how many missed packets are tolerated.
- Bandwidth planning uses the on-wire packet size, RPI, and link rate. Multicast needs IGMP snooping, and unicast T→O connections reduce flooding.
- Required network objects (TCP/IP Interface, Ethernet Link) provide addressing, ACD, counters, and diagnostics, and QoS, DLR, CIP Sync, CIP Motion, CIP Safety, and CIP Security extend the base protocol.
- The EDS file, the assembly layouts, and the firmware form one versioned interface, and robot cells should handle run/idle, heartbeats, and safe output states explicitly.
- Classic EtherNet/IP is unauthenticated, so segmentation, managed switches, and CIP Security are needed for protection.

**Conclusion**

EtherNet/IP combines standard Ethernet infrastructure with CIP's object model, which gives engineers one consistent way to identify, configure, monitor, and exchange data with controllers, drives, I/O, and robots. Its producer/consumer I/O, connection management, and rich diagnostics make it effective for factory and robot-cell integration, while extensions such as CIP Sync, Motion, Safety, and Security cover synchronization, coordinated motion, functional safety, and protection. Reliable systems come from disciplined engineering: stable assembly layouts tied to EDS and firmware versions, correct connection sizing and timeouts, load-aware switch configuration, explicit failure behavior, protocol-aware testing, and network segmentation.

**Related Topics**

- CIP object model internals and custom object design
- EDS authoring, validation, and device add-on profiles
- Forward_Open, Large_Forward_Open, and connection path engineering
- Class 1 connection types: exclusive owner, input only, and listen only
- CIP Sync and IEEE 1588 time synchronization design
- CIP Motion and coordinated multi-axis control
- CIP Safety network design and safety validator configuration
- CIP Security: certificates, profiles, and secure connection setup
- DLR ring design and redundancy strategies
- IGMP snooping, VLAN, and QoS design for EtherNet/IP networks
- Logix tag-based messaging, Unconnected_Send routing, and gateway design
- Building EtherNet/IP adapters with open-source stacks and ODVA conformance testing
- Gateways between EtherNet/IP, OPC UA, and MQTT for Industry 4.0 integration
- Wireshark analysis and fault injection for EtherNet/IP networks
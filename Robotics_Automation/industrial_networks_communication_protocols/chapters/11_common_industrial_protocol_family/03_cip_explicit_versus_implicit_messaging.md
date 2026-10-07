## CIP Explicit versus Implicit Messaging


### Overview

The Common Industrial Protocol (CIP) supports two fundamentally different messaging paradigms that coexist on the same network and are handled by the same device object model:

- **Explicit messaging**: a request/response (client/server) exchange in which every message carries a complete description of what is being asked (service code, object path, and data). It is used for configuration, diagnostics, and non-time-critical data access.
- **Implicit messaging**: a producer/consumer exchange of pre-defined data blocks over an established connection. The meaning of the data is implied by the connection, which was configured beforehand. It is used for cyclic, time-critical I/O and control data.

Both types are network-independent at the CIP layer and are mapped onto specific transports by each network adaptation (EtherNet/IP, DeviceNet, ControlNet, CompoNet). This reference covers the concepts, message formats, connection establishment, transport mappings, timing, performance trade-offs, security and safety implications, troubleshooting, and practical code examples.

### Foundational Concepts

#### The Producer/Consumer Model

CIP identifies data by a **Connection ID (CID)** rather than by source and destination node addresses. A producer transmits once; any consumer configured for that CID accepts the data. Implicit messaging exploits this fully (multicast, one-to-many delivery). Explicit messaging uses the same connection machinery in a point-to-point request/response pattern.

#### Connected versus Unconnected Messaging

| Aspect | Unconnected | Connected |
| --- | --- | --- |
| Setup | None; each message is self-contained | Forward_Open establishes the connection first |
| Addressing | Full routing and object path in every message | Connection ID identifies the data path |
| Resources | Allocated per message by the Unconnected Message Manager (UCMM) | Pre-allocated at connection time |
| Supervision | No timeout monitoring | Connection timeout monitoring |
| Typical use | Occasional configuration and diagnostics | Repeated or time-critical exchanges |

Explicit messages may be **unconnected** or **connected**. Implicit messages are **always connected**.

### Comparison Summary

| Characteristic | Explicit Messaging | Implicit Messaging |
| --- | --- | --- |
| Communication pattern | Request/response (client/server) | Producer/consumer |
| Also called | Client/server, message instance, configuration messaging | I/O messaging, cyclic messaging |
| Message content | Service code, path, and data in each message | Only the data; meaning fixed at connection setup |
| Protocol overhead | Higher | Lower |
| Connection requirement | Connected or unconnected | Connected only |
| Typical timing | Non-deterministic, on demand | Cyclic or event-driven at the configured RPI |
| Delivery pattern | Point-to-point | Point-to-point or multicast |
| Typical transport (EtherNet/IP) | TCP port 44818 (also UDP 44818 for some encapsulation commands) | UDP port 2222 |
| Typical data | Parameters, diagnostics, identity, tags, firmware, files | Process data, control words, status words, I/O images |
| Data selection | Any attribute of any object via path | Fixed assembly or connection point |
| Response | Always expected (success or error status) | Data stream; no per-message service reply |
| Typical use case | Engineering tools, HMIs, MSG instructions | PLC scanner to adapter I/O |

### Explicit Messaging in Detail

#### Message Structure

An explicit request contains four fields:

```plaintext
| Service Code (1 B) | Request Path Size (1 B, 16-bit words) | Request Path (EPATH) | Request Data (variable) |
```

An explicit response contains:

```plaintext
| Reply Service (1 B) = Service | 0x80 | Reserved (1 B) | General Status (1 B) | Additional Status Size (1 B, words) | Additional Status | Response Data |
```

The high bit of the service code is set in the reply. A nonzero General Status indicates an error and typically means the response data field is absent or replaced by error detail.

#### Addressing

The target of an explicit message is expressed as a path of logical segments:

$$Path = \{Class,\ Instance,\ Attribute,\ [Member]\}$$

For routed messages, the request also carries a **route path** made of port segments, which lists each hop to reach the target across links and networks:

$$Full\ Path = Route\ Path\ (port\ segments) + Target\ Path\ (logical\ segments)$$

#### Common Services Used in Explicit Messaging

| Code | Service | Purpose |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Read a full attribute structure |
| 0x03 | Get_Attribute_List | Read selected attributes |
| 0x05 | Reset | Reset object or device |
| 0x0A | Multiple_Service_Packet | Batch multiple requests in a single message |
| 0x0E | Get_Attribute_Single | Read one attribute |
| 0x10 | Set_Attribute_Single | Write one attribute |
| 0x52 | Unconnected_Send | Deliver an unconnected request through routing hops |
| 0x54 | Forward_Open | Open a connection |
| 0x4E | Forward_Close | Close a connection |

#### Unconnected Explicit Messaging (UCMM)

An unconnected message is transmitted with all the information needed for delivery and processing. In routed scenarios, it is wrapped in an **Unconnected_Send** service addressed to the Connection Manager (class 0x06, instance 1), which contains:

- Priority and time tick and time-out ticks
- The embedded message request
- The route path

Each intermediate router unwraps, forwards, and tracks the request until the reply returns.

#### Connected Explicit Messaging

A connected explicit message uses a **Class 3** transport connection established by Forward_Open. Once open, requests are sent on the connection with a smaller header (connection ID and sequence count) and the target validates timeout supervision. This lowers per-message overhead for repeated explicit access and gives a deterministic teardown when the connection is lost.

#### Explicit Message Flow

```mermaid
sequenceDiagram
    participant C as Client (Originator)
    participant S as Server (Target)
    C->>S: Request [Service 0x0E, Path 20 01 24 01 30 07]
    S->>S: Message Router dispatches to Identity Object
    S-->>C: Response [Reply 0x8E, Status 0x00, Data: Product Name]
    C->>S: Request [Service 0x10, Set_Attribute_Single]
    S-->>C: Response [Reply 0x90, Status 0x00 or error]
```

#### Example: Explicit Request and Response Bytes

Read the Identity Object Vendor ID (class 0x01, instance 1, attribute 1):

| Field | Bytes |
| --- | --- |
| Service | `0E` |
| Path Size | `03` |
| Path | `20 01 24 01 30 01` |

Request: `0E 03 20 01 24 01 30 01`

Successful response for Vendor ID 1:

| Field | Bytes |
| --- | --- |
| Reply Service | `8E` |
| Reserved | `00` |
| General Status | `00` |
| Additional Status Size | `00` |
| Data (UINT, little-endian) | `01 00` |

### Implicit Messaging in Detail

#### Concept

Implicit messages carry only the raw data. The receiver knows how to interpret it because the **connection** was configured with:

- The **connection path** (which assembly or connection point produces or consumes the data)
- The **connection size** (number of bytes)
- The **production trigger** (cyclic, change of state, or application-triggered)
- The **Requested Packet Interval (RPI)**
- The **transport class**

Because the service code and path are not repeated, the per-packet overhead is minimal, which is why implicit messaging is used for real-time I/O.

#### Data Container: the Assembly Object

Implicit I/O data is normally mapped through **Assembly Object** (class 0x04) instances. Each instance groups data from multiple sources into a single byte array (attribute 3):

| Assembly Type | Direction | Description |
| --- | --- | --- |
| Output (consumed) assembly | Originator to Target (O→T) | Controls the device (outputs, commands, setpoints) |
| Input (produced) assembly | Target to Originator (T→O) | Reports device state (inputs, status, measurements) |
| Configuration assembly | Delivered in Forward_Open | One-time configuration data at connection start |

#### Connection Parameters for Implicit I/O

| Parameter | Description |
| --- | --- |
| O→T RPI / T→O RPI | Requested Packet Interval in microseconds for each direction |
| Connection type | Point-to-point or multicast (per direction) |
| Priority | Low, high, scheduled, or urgent (network-dependent mapping) |
| Fixed or variable size | Whether the data size can change |
| Connection size | Data length in bytes |
| Production trigger | Cyclic, change of state, or application object triggered |
| Transport class | 0, 1, 2, or 3 |
| Connection timeout multiplier | Selects timeout as a multiple of the RPI |

#### Connection Timeout

The timeout multiplier field selects from a fixed set:

$$Multiplier \in \{4, 8, 16, 32, 64, 128, 256, 512\}$$



$$T_{timeout} = RPI \times Multiplier$$

If the consumer receives no valid packet within $T_{timeout}$, the connection is considered lost, outputs move to their configured fault state, and a connection timeout is reported.

#### Actual Packet Interval

The target may adjust the requested interval. The Forward_Open reply returns the **Actual Packet Interval (API)** for each direction. The API can differ from the RPI, and diagnostics should always compare both values.

#### Production Triggers

| Trigger | Behavior | Typical Use |
| --- | --- | --- |
| Cyclic | Producer sends every RPI regardless of data change | Analog data, motion, deterministic control loops |
| Change of State (COS) | Producer sends when data changes and at a heartbeat rate (the RPI or an inhibit-limited rate) | Discrete I/O where reducing traffic matters |
| Application Object Triggered | Producer sends when the application decides | Event-driven or irregular data |

#### Transport Classes

| Class | Description | Typical Use |
| --- | --- | --- |
| 0 | Unidirectional, no acknowledgement, no sequence count | Multicast or simple producer-only on some networks |
| 1 | Class 0 with a 16-bit sequence count prefixed to data | Standard EtherNet/IP I/O connections |
| 2 | Client/server with acknowledgement | Legacy connected messaging |
| 3 | Class 2 with support for explicit messaging | Connected explicit messaging |

The sequence count in Class 1 lets the consumer detect duplicated or reordered packets, which matters on UDP.

#### Implicit Connection Establishment

```mermaid
sequenceDiagram
    participant O as Originator (Scanner)
    participant T as Target (Adapter)
    O->>T: Forward_Open (explicit, TCP or UCMM)
    Note over O,T: Path, RPIs, connection size, trigger, transport class, key
    T->>T: Verify electronic key, path, size; allocate resources
    T-->>O: Forward_Open reply (connection IDs, API)
    loop Every RPI
        O->>T: O to T data (UDP, Class 1, consumed assembly)
        T->>O: T to O data (UDP, Class 1, produced assembly)
    end
    O->>T: Forward_Close (explicit)
    T-->>O: Forward_Close reply
```

The connection is *set up* with an explicit message (Forward_Open). Once established, the data flows implicitly. This relationship between the two messaging types is central to understanding CIP.

**Key Points**

- Implicit messaging always begins with an explicit exchange (Forward_Open).
- Both directions of an I/O connection can have different RPIs and different multicast/point-to-point settings.
- The scanner (originator) is responsible for opening and monitoring the connection; the adapter (target) validates and accepts it.

### Transport Mapping on EtherNet/IP

EtherNet/IP encapsulates CIP in TCP and UDP using the **Encapsulation Protocol** and the **Common Packet Format (CPF)**.

| Aspect | Explicit | Implicit |
| --- | --- | --- |
| Transport | TCP (session-based); UDP possible for a subset such as ListIdentity | UDP |
| Port | 44818 | 2222 |
| Encapsulation command | RegisterSession (0x0065), SendRRData (0x006F) for unconnected, SendUnitData (0x0070) for connected | None (raw UDP with CPF items) |
| CPF address item | Null Address Item (0x0000) for unconnected, Connected Address Item (0x00A1) for connected | Sequenced Address Item (0x8002) |
| CPF data item | Unconnected Data Item (0x00B2) or Connected Data Item (0x00B1) | Connected Data Item (0x00B1) |
| Delivery | Unicast | Unicast or multicast |

#### Encapsulation Header (24 bytes)

| Field | Size | Description |
| --- | --- | --- |
| Command | UINT | Encapsulation command code |
| Length | UINT | Length of data following the header |
| Session Handle | UDINT | Assigned by the target in RegisterSession |
| Status | UDINT | Error status (0 = success) |
| Sender Context | 8 bytes | Echoed by the target |
| Options | UDINT | Must be 0 |

#### CPF Structure for Implicit I/O Packet

```plaintext
Item Count (UINT)  = 2
Item 1: Type ID 0x8002 (Sequenced Address Item), Length 8
        Connection ID (UDINT), Sequence Number (UDINT)
Item 2: Type ID 0x00B1 (Connected Data Item), Length N
        [Class 1: 16-bit Sequence Count] + I/O data
        [Optional: 32-bit Run/Idle header for O→T data]
```

The **Run/Idle header** is a 32-bit field commonly prefixed to originator-to-target data on EtherNet/IP I/O connections. Bit 0 indicates Run (1) or Idle (0) mode, which allows the scanner to signal the adapter that outputs should be held in program (idle) state. Whether it is present depends on the connection configuration and the direction.

#### Multicast Considerations

Multicast implicit traffic uses IP multicast addresses that are derived from the device's IP address and the connection parameters, following the address allocation algorithm in the EtherNet/IP specification. Switches should support **IGMP snooping** with a querier (or static multicast filtering); otherwise, multicast is flooded to all ports and can saturate low-speed links or affect unrelated devices.

The IP **Time-To-Live (TTL)** for multicast I/O defaults to 1 on many devices, which confines it to the local subnet. The TTL value is configurable through the TCP/IP Interface Object.

### Transport Mapping on Other CIP Networks

| Network | Explicit Messaging | Implicit (I/O) Messaging |
| --- | --- | --- |
| DeviceNet | Explicit Message Connection (Group 2 messages, predefined master/slave connection set); fragmented if longer than 8 bytes | Polled, Bit-Strobed, Change-of-State, and Cyclic I/O connections |
| ControlNet | Unscheduled messages (in the unscheduled portion of the network update time, NUT) | Scheduled messages (guaranteed bandwidth in the scheduled portion of the NUT) |
| CompoNet | Explicit message service in a reserved slot | Cyclic I/O slots through a repeating data frame |
| EtherNet/IP | TCP (or UCMM over UDP) | UDP with multicast support |

**Key Points**

- ControlNet distinguishes scheduled (implicit) and unscheduled (explicit) traffic at the data link layer, giving deterministic implicit timing by construction.
- DeviceNet explicit messaging must be fragmented to fit the 8-byte CAN data field; a fragmentation protocol handles this transparently.
- On EtherNet/IP, determinism depends on network engineering (switch queuing, QoS, bandwidth management) because the underlying Ethernet is not itself time-scheduled.

### Timing and Performance

#### Requested Packet Interval Selection

The RPI defines how often each direction of an implicit connection produces data. Typical guidance:

| Application | Typical RPI Range (guidance only) |
| --- | --- |
| Discrete I/O | 10 to 50 ms |
| Analog I/O | 5 to 20 ms |
| Drives with speed control | 5 to 20 ms |
| Motion (CIP Motion, with CIP Sync) | 0.5 to 8 ms (application and hardware dependent) |
| Safety I/O (CIP Safety) | Connection-specific, defined by the safety reaction time budget |

These figures are typical engineering starting points, not specification limits. Actual values depend on device capability, CPU load, and network load.

#### Bandwidth Estimation

For a connection of payload $P$ bytes at RPI $T$ seconds, the on-wire rate is approximately:

$$B = \frac{(P + H) \times 8}{T}\ \text{bits per second}$$

where $H$ is the per-packet overhead. For EtherNet/IP UDP implicit traffic, $H$ combines the Ethernet header and frame check sequence, the IP header, the UDP header, and the CPF items (encapsulation is not used for implicit I/O). As an approximation, the fixed overhead is on the order of 60 to 70 bytes (14 Ethernet + 4 FCS + 20 IP + 8 UDP + CPF and sequence fields), excluding preamble and interframe gap. [Inference: approximate; exact overhead depends on connection options such as Run/Idle header and sequence count]

Aggregate network utilization:

$$U = \frac{\sum_{i} B_i}{C_{link}} \times 100\%$$

where $C_{link}$ is the link rate. A common engineering practice is to keep sustained implicit utilization well below the link capacity to leave headroom for explicit traffic and bursts. [Inference: design practice rather than a specification requirement]

**Worked example**: 100 connections, each producing 32 bytes at 10 ms RPI in each direction:

- Per-packet on-wire size ≈ 32 + 66 ≈ 98 bytes → 784 bits
- Packets per second per connection per direction = 100
- Bandwidth per connection per direction ≈ 78.4 kbit/s
- Total for 100 connections both directions ≈ 15.7 Mbit/s

On a 100 Mbit/s link this is roughly 16% utilization at the scanner port, before considering explicit traffic. Multicast fan-out and the scanner's switch port are usually the aggregation point.

#### Jitter and Determinism

| Source | Effect |
| --- | --- |
| Switch queuing and congestion | Variable latency and jitter on Ethernet |
| Scanner scan time | Data update may be quantized to the controller task period, so a fast RPI does not guarantee fast application-level updates |
| Producer task scheduling | The produced data snapshot is taken at the production instant; application logic may update at a different rate |
| Large explicit transactions | Can compete with implicit traffic if QoS is not configured |

The effective end-to-end latency for an I/O update is the sum of sensor sampling, device processing, network transit at the RPI (worst case up to one RPI wait), scanner processing, and controller task execution.

### Explicit Messaging Use Cases

| Use Case | Typical Services |
| --- | --- |
| Reading device identity | Get_Attribute_Single or Get_Attributes_All on Identity Object |
| Reading or writing parameters | Parameter Object or object-specific attributes with Get/Set_Attribute_Single |
| Reading controller tags | Vendor-specific services (for example, Read_Tag 0x4C, Write_Tag 0x4D on Logix controllers) |
| Diagnostics | Reading counters from Ethernet Link Object (class 0xF6), Connection Manager Object |
| Firmware and file transfer | File Object or vendor-specific mechanisms |
| Controller-to-controller message instructions | MSG instructions using connected or unconnected explicit messaging |
| Network browsing | ListIdentity (encapsulation command 0x0063), then Identity Object reads |

### Implicit Messaging Use Cases

| Use Case | Notes |
| --- | --- |
| Remote discrete and analog I/O | Standard scanner-to-adapter exclusive-owner connections |
| Drive control | Control word and reference in output assembly, status word and feedback in input assembly (for example, ODVA AC Drive profile assemblies 20/70 or 21/71, 100/101 vendor-specific) |
| Producer/consumer tags between controllers | Multicast or unicast tag sharing |
| CIP Motion | Cyclic motion data with time stamps derived from CIP Sync |
| CIP Safety | Safety data exchanged over implicit connections with additional safety protocol data (CRC, time stamps, consumer/producer numbers) |

#### Connection Ownership Models

| Model | Description |
| --- | --- |
| Exclusive Owner | One originator controls outputs and receives inputs; only one is permitted |
| Input Only | An originator consumes inputs without controlling outputs; it sends heartbeat data with no output content |
| Listen Only | An originator listens to multicast inputs produced for another connection; requires an existing owner connection |

Multiple Input Only and Listen Only connections may exist, subject to device capacity. The Forward_Open extended status returns 0x0106 (ownership conflict) when a second exclusive owner attempts to connect.

### Practical Examples

#### Example 1: Explicit Read with pycomm3

```python
from pycomm3 import CIPDriver, Services

with CIPDriver("192.168.1.10") as drv:
    resp = drv.generic_message(
        service=Services.get_attribute_single,
        class_code=0x01,
        instance=1,
        attribute=7,        # Product Name
        connected=False,    # unconnected (UCMM) explicit message
    )
    if resp:
        print("Product Name:", resp.value)
    else:
        print("Error:", resp.error)
```

Library parameter names and return types vary by version; consult the current pycomm3 documentation.

#### Example 2: Raw Explicit Message over TCP (Socket Sketch)

```python
import socket, struct

def encap(command, session, data=b""):
    return struct.pack("<HHII8sI", command, len(data), session, 0, b"\x00"*8, 0) + data

sock = socket.create_connection(("192.168.1.10", 44818), timeout=3)

# RegisterSession: protocol version 1, options 0
sock.send(encap(0x0065, 0, struct.pack("<HH", 1, 0)))
hdr = sock.recv(24)
session = struct.unpack("<I", hdr[4:8])[0]

# CIP request: Get_Attribute_Single, Identity, instance 1, attribute 1
cip = bytes([0x0E, 0x03, 0x20, 0x01, 0x24, 0x01, 0x30, 0x01])

# SendRRData: interface handle 0, timeout 5 s, two CPF items
cpf = struct.pack("<IHH", 0, 5, 2)
cpf += struct.pack("<HH", 0x0000, 0)                  # Null Address Item
cpf += struct.pack("<HH", 0x00B2, len(cip)) + cip     # Unconnected Data Item
sock.send(encap(0x006F, session, cpf))

resp = sock.recv(512)
print(resp.hex(" "))
sock.close()
```

The sketch omits error handling and the reply parser. The CIP reply begins after the encapsulation header (24 bytes), interface handle (4), timeout (2), item count (2), and two item headers (4 + 4 bytes) for a typical response.

#### Example 3: Forward_Open Request Layout (Large Structure Overview)

```plaintext
Service               : 0x54 (Forward_Open)
Path                  : 20 06 24 01   (Connection Manager, instance 1)
Priority/Time tick    : 1 byte
Timeout ticks         : 1 byte
O->T Connection ID    : UDINT (proposed by originator; may be overridden by target)
T->O Connection ID    : UDINT
Connection Serial No. : UINT
Originator Vendor ID  : UINT
Originator Serial No. : UDINT
Timeout Multiplier    : USINT
Reserved              : 3 bytes
O->T RPI              : UDINT (microseconds)
O->T Net Conn Params  : WORD  (type, priority, fixed/variable, size)
T->O RPI              : UDINT (microseconds)
T->O Net Conn Params  : WORD
Transport Class/Trigger : BYTE
Connection Path Size  : USINT (words)
Connection Path       : e.g., 20 04 24 64 2C 96 2C 64  (config, output, input)
```

The connection path, RPI, and parameters determine everything the implicit messages will mean for the life of the connection.

#### Example 4: Decoding an Implicit I/O Packet

A captured UDP payload on port 2222 (values illustrative):

```plaintext
02 00                     Item Count = 2
02 80 08 00               Type 0x8002 Sequenced Address Item, length 8
  4A 12 00 00             Connection ID
  0F 00 00 00             Encapsulation sequence number
B1 00 0A 00               Type 0x00B1 Connected Data Item, length 10
  0F 00                   Class 1 sequence count
  01 00 00 00             Run/Idle header (Run bit = 1)
  FF 03                   I/O data (16-bit output word)
  00 00                   I/O data (additional word)
```

The receiver maps the data bytes according to the connection's configured assembly layout. Nothing in the packet says what `FF 03` means; the connection path does.

#### Example 5: Wireshark Display Filters

```plaintext
enip.command == 0x6f            (SendRRData: unconnected explicit)
enip.command == 0x70            (SendUnitData: connected explicit)
cip.service == 0x54             (Forward_Open)
cip.service == 0x4e             (Forward_Close)
udp.port == 2222                (implicit I/O)
cip.genstat != 0                (any CIP error reply)
cip.cm.ext_status != 0          (Forward_Open failures, name varies by version)
```

Field names vary by Wireshark version; confirm in the Packet Details pane.

### Choosing Between Explicit and Implicit Messaging

```mermaid
flowchart TD
    A[Data exchange requirement] --> B{Cyclic or time-critical?}
    B -- Yes --> C{Same data layout every cycle?}
    C -- Yes --> D[Implicit messaging: I/O connection via Assembly]
    C -- No --> E[Redesign as fixed assembly, or use explicit for variable data]
    B -- No --> F{Frequency of access}
    F -- Occasional --> G[Unconnected explicit messaging]
    F -- Repeated --> H[Connected explicit messaging, Class 3]
    D --> I[Configure RPI, trigger, ownership, multicast]
    G --> J[Handle status codes and timeouts in application]
    H --> J
```

| Decision Factor | Favors Explicit | Favors Implicit |
| --- | --- | --- |
| Timing requirement | Non-real-time | Real-time, cyclic |
| Data volume | Small, occasional | Continuous streams of fixed blocks |
| Data flexibility | Arbitrary attributes | Fixed layout |
| Fan-out | One client | Many consumers (multicast) |
| Loss detection | Per-request timeout | Connection timeout monitoring |
| Overhead sensitivity | Tolerant | Sensitive |

### Interaction with CIP Safety, CIP Sync, and CIP Security

| Extension | Relationship to Messaging Types |
| --- | --- |
| CIP Safety | Safety data flows in implicit connections with an added safety layer (time expectation, CRC, sequence data); safety configuration (SNN, CFUN) uses explicit messaging under protected procedures |
| CIP Sync | Time synchronization uses IEEE 1588 messages on their own multicast groups; time-stamped data may then be carried in implicit connections |
| CIP Motion | Uses implicit connections carrying time-stamped motion data |
| CIP Security | Adds TLS to explicit (TCP) and DTLS to implicit (UDP) traffic to protect confidentiality, integrity, and authentication; exact profiles depend on the implementation |

### Troubleshooting

#### Explicit Messaging Problems

| Symptom | Likely Causes |
| --- | --- |
| No reply, timeout | Wrong IP or route path, firewall, session not registered, target busy |
| Status 0x05 | Path destination unknown (class or instance absent) |
| Status 0x08 | Service not supported for the object |
| Status 0x14 | Attribute not supported |
| Status 0x0F | Privilege violation; access restricted or CIP Security policy |
| Status 0x02 | Resource unavailable; target out of connection or buffer resources |
| Encapsulation status nonzero | Invalid session handle or unsupported command |

#### Implicit Messaging Problems

| Symptom | Likely Causes |
| --- | --- |
| Forward_Open rejected, extended status 0x0100 | Connection in use or duplicate forward open |
| 0x0106 | Ownership conflict (another exclusive owner) |
| 0x0111 | RPI not supported (too fast) |
| 0x0114, 0x0115, 0x0116 | Electronic key mismatch (vendor/product code, device type, revision) |
| 0x0117 or 0x0118 | Invalid consumed or produced application path (wrong assembly instance) |
| 0x0119 | Non-listen-only connection not opened |
| 0x0203 | Connection timed out |
| 0x0315 | Invalid segment type in connection path |
| Connection opens, then times out intermittently | Network congestion, multicast flooding, packet loss, RPI too aggressive, timeout multiplier too low |
| Data received but scrambled | Assembly size or layout mismatch, endianness error, wrong assembly instance |
| One consumer receives, another does not | IGMP snooping misconfiguration, TTL of 1 across routers, multicast filter, or firewall |

Extended status codes are cited from commonly published lists and vary in reporting by vendor; verify against the specification Volume 1 (Connection Manager) and the target device documentation.

#### Diagnostic Counters

| Object | Counter Source |
| --- | --- |
| Connection Manager (class 0x06) | Open requests, format rejects, resource rejects, other rejects, close requests, timeouts |
| Ethernet Link (class 0xF6) | Interface and media counters (CRC errors, collisions, dropped frames) |
| Vendor-specific diagnostic objects | Connection status, packet counts, late packets |

**Key Points**

- Always determine first whether a fault occurs in connection setup (explicit Forward_Open) or during cyclic data exchange (implicit).
- Compare the RPI with the API returned in the Forward_Open reply.
- Confirm timeouts by computing $RPI \times Multiplier$; short RPIs with a small multiplier are sensitive to jitter.
- Capture both TCP 44818 and UDP 2222 traffic; capturing only one hides half of the story.

### Design Guidelines

**Key Points**

- Use implicit messaging for anything cyclic or time-critical; use explicit messaging for configuration, diagnostics, and occasional data.
- Avoid using explicit messaging to poll data at high rates when an implicit connection would serve; it consumes more bandwidth and does not provide connection supervision.
- Keep implicit assemblies compact and fixed in layout; group data that changes together.
- Choose the RPI from the process need, not from the fastest value a device allows; excessive RPI wastes bandwidth and controller resources.
- Set the timeout multiplier to tolerate the expected jitter while meeting the fault reaction requirement.
- Use managed switches with IGMP snooping, and consider VLANs and QoS (DSCP marking through the QoS Object) to protect implicit traffic from bulk explicit and non-CIP traffic.
- Use electronic keying policies consistent with the site's change management process.
- Restrict explicit write access to devices (network segmentation, CIP Security, or device-level protections), because explicit messages can modify any writable attribute.
- Define fail-safe output states for the loss of an implicit connection.

### Conclusion

Explicit and implicit messaging are complementary halves of CIP. Explicit messaging provides flexible, self-describing request/response access to any attribute of any object, suited to configuration, diagnostics, and occasional transfers. Implicit messaging provides efficient, connection-supervised, cyclic delivery of pre-mapped data blocks using the producer/consumer model, suited to real-time I/O and control. The two are linked: an explicit Forward_Open establishes the connection that later carries implicit data. Selecting the right type for each data flow, sizing RPIs and timeouts, engineering the network for multicast and quality of service, and interpreting connection status codes are the core skills for building and troubleshooting CIP systems.

**Related Topics**

- Forward_Open, Large_Forward_Open, and Connection Manager extended status codes
- Assembly Object design and I/O data mapping
- EtherNet/IP encapsulation protocol, CPF items, and ListIdentity discovery
- Producer/consumer tags between controllers
- IGMP snooping, multicast addressing, and QoS for EtherNet/IP
- CIP Safety connections and safety validator behavior
- CIP Sync (IEEE 1588) and CIP Motion timing
- CIP Security (TLS and DTLS) for explicit and implicit traffic
- DeviceNet connection sets and ControlNet scheduling (NUT)
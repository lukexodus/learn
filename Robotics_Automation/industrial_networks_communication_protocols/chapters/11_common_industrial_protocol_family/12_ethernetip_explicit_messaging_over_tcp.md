## EtherNet/IP Explicit Messaging over TCP


### Introduction

Explicit messaging is the request/response mechanism EtherNet/IP uses for configuration, diagnostics, parameter access, and other non-cyclic interactions with a device. Each message carries a complete description of what is being asked: a **service code** (the operation) and a **path** (the target class, instance, and attribute). The receiver executes the service on the addressed object and returns a response. Explicit messages are normally carried over a **TCP** connection to **port 44818**, using the EtherNet/IP encapsulation protocol.

**Refresher: Common Industrial Protocol (CIP).** CIP is an object-oriented, media-independent application protocol that defines objects (classes, instances, attributes), services, and device profiles. It distinguishes explicit messaging (request/response) from implicit messaging (cyclic producer/consumer I/O).

**Refresher: Encapsulation Protocol.** The EtherNet/IP encapsulation protocol wraps CIP messages in a fixed 24-byte header (command, length, session handle, status, sender context, options), all little-endian, so they can be exchanged over TCP or UDP sockets.

**Refresher: Common Packet Format (CPF).** CPF organizes the data portion of an encapsulated message as a 16-bit item count followed by type/length/data items, such as an address item and a data item.

### Key Points

- Explicit messaging uses **TCP port 44818** and requires a registered **encapsulation session**
- Two delivery modes exist: **unconnected** (SendRRData, 0x006F) and **connected** (SendUnitData, 0x0070, over a Class 3 connection)
- A CIP request consists of **service code + request path + request data**; the response echoes the service with bit 7 set, plus general status, extended status, and response data
- Addressing is hierarchical: **Class ID / Instance ID / Attribute ID** (and optionally member or element)
- **Unconnected_Send** (service 0x52) routes a request through a Connection Manager to targets behind a backplane or another network
- Explicit messaging is **not time-critical**: TCP introduces acknowledgment and retransmission delays, so it must not be used for real-time control data
- Standard EtherNet/IP has no authentication or encryption on this channel; **CIP Security** (TLS) adds both

### Architecture Overview

```mermaid
flowchart TB
    subgraph CLIENT["Client - Originator"]
        C1["Application / MSG instruction"]
        C2["CIP Request: Service + Path + Data"]
        C3["CPF Items"]
        C4["Encapsulation Header 24 B"]
    end
    subgraph NET["TCP 44818"]
        N1["Session-oriented byte stream"]
    end
    subgraph SERVER["Server - Target"]
        S1["Encapsulation Layer"]
        S2["Message Router"]
        S3["CIP Object: Class / Instance / Attribute"]
    end
    C1 --> C2 --> C3 --> C4 --> N1 --> S1 --> S2 --> S3
```

### Session Establishment

Before any CIP data is exchanged, the client opens a TCP connection and registers an encapsulation session.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP handshake to port 44818
    C->>S: RegisterSession (0x0065), version 1
    S-->>C: Reply, Session Handle assigned
    C->>S: SendRRData (0x006F) with CIP request
    S-->>C: SendRRData reply with CIP response
    C->>S: UnRegisterSession (0x0066)
    C->>S: TCP close
```

Key session behaviors:

| Aspect | Behavior |
| --- | --- |
| Session Handle | 32-bit value assigned by the target; must be placed in every subsequent header on that TCP connection |
| Scope | A session is tied to its TCP connection; closing the socket ends the session |
| Multiple sessions | A client may open more than one; targets limit the number supported (device-dependent) |
| Idle handling | Targets may close idle sessions; timeout values are vendor-specific |
| Errors | Invalid handle returns encapsulation status 0x0064 |

### Encapsulation Commands Used for Explicit Messaging

| Code | Command | Role in Explicit Messaging |
| --- | --- | --- |
| 0x0065 | RegisterSession | Opens a session |
| 0x0066 | UnRegisterSession | Closes a session (no reply) |
| 0x006F | SendRRData | Carries an unconnected CIP request and its reply |
| 0x0070 | SendUnitData | Carries connected CIP messages (no encapsulation-level reply) |
| 0x0000 | NOP | No reply; usable as a keepalive |
| 0x0063 | ListIdentity | Discovery and identity read (also valid over TCP) |
| 0x0004 | ListServices | Reports supported encapsulation services |

### Unconnected vs. Connected Explicit Messaging

| Characteristic | Unconnected (UCMM) | Connected (Class 3) |
| --- | --- | --- |
| Encapsulation command | SendRRData (0x006F) | SendUnitData (0x0070) |
| Setup | None beyond the session | Requires Forward_Open (Class 3 transport) |
| CPF address item | Null Address (0x0000) | Connected Address (0x00A1), carries connection ID |
| CPF data item | Unconnected Data (0x00B2) | Connected Data (0x00B1), begins with 16-bit sequence count |
| Overhead per message | Higher (full path each time; more processing at target) | Lower after setup; target pre-allocates resources |
| Timeout supervision | Per-request timeout | Connection timeout via RPI and multiplier |
| Best for | Occasional reads/writes, discovery, Forward_Open itself | Repeated explicit exchanges, such as a controller MSG instruction to the same device |
| Resource use | No connection consumed | Consumes a connection slot on the target |

#### Unconnected Message Data Layout (SendRRData)

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Encapsulation Header | 24 | Command 0x006F, session handle |
| Interface Handle | 4 | 0 for CIP |
| Timeout | 2 | Seconds; 0 means rely on CIP-level timeouts |
| CPF Item Count | 2 | Normally 2 |
| Null Address Item | 4 | Type 0x0000, length 0 |
| Unconnected Data Item Header | 4 | Type 0x00B2, length of CIP message |
| CIP Message | variable | Request or response |

#### Connected Message Data Layout (SendUnitData)

| Field | Size (bytes) | Description |
| --- | --- | --- |
| Encapsulation Header | 24 | Command 0x0070, session handle |
| Interface Handle | 4 | 0 |
| Timeout | 2 | 0 |
| CPF Item Count | 2 | 2 |
| Connected Address Item | 8 | Type 0x00A1, length 4, connection ID |
| Connected Data Item Header | 4 | Type 0x00B1, length |
| CIP Sequence Count | 2 | Increments per request; echoed in the reply |
| CIP Message | variable | Request or response |

### CIP Request and Response Structure

#### Request

| Field | Size | Description |
| --- | --- | --- |
| Service Code | 1 byte | Operation to perform |
| Request Path Size | 1 byte | Number of 16-bit words in the path |
| Request Path | variable | Logical or symbolic segments identifying the target |
| Request Data | variable | Service-specific parameters |

#### Response

| Field | Size | Description |
| --- | --- | --- |
| Reply Service | 1 byte | Request service code with bit 7 set (`service OR 0x80`) |
| Reserved | 1 byte | 0 |
| General Status | 1 byte | 0x00 means success |
| Additional Status Size | 1 byte | Number of 16-bit words of extended status |
| Additional Status | variable | Extended error information |
| Response Data | variable | Service-specific results |

$$\text{Reply Service} = \text{Request Service} \mid \texttt{0x80}$$

### Path Encoding

Paths are sequences of **segments**. The most common are logical segments, where the first byte encodes the segment type and format.

| Segment | Encoding | Example | Meaning |
| --- | --- | --- | --- |
| 8-bit Class ID | `20 <id>` | `20 01` | Class 0x01 (Identity) |
| 16-bit Class ID | `21 00 <lo> <hi>` | `21 00 F5 00` | Class 0x00F5 |
| 8-bit Instance ID | `24 <id>` | `24 01` | Instance 1 |
| 16-bit Instance ID | `25 00 <lo> <hi>` | `25 00 2C 01` | Instance 0x012C |
| 8-bit Attribute ID | `30 <id>` | `30 07` | Attribute 7 |
| 8-bit Connection Point | `2C <id>` | `2C 65` | Assembly instance 0x65 |
| ANSI Extended Symbol | `91 <len> <chars> [pad]` | `91 05 "Speed"` | Symbolic tag name (used by Logix-family controllers) |

Padding to a 16-bit boundary is applied where required, and the path size byte counts words, not bytes.

### Common Services

| Code | Service | Description |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Returns all attributes of an object instance in a defined order |
| 0x02 | Set_Attributes_All | Writes all settable attributes |
| 0x05 | Reset | Resets an object or device (parameter meaning varies by object) |
| 0x0E | Get_Attribute_Single | Reads one attribute |
| 0x10 | Set_Attribute_Single | Writes one attribute |
| 0x03 | Get_Attribute_List | Reads a list of attributes |
| 0x04 | Set_Attribute_List | Writes a list of attributes |
| 0x4B | Get_Member (object-specific range varies) | Object-specific; consult the relevant object definition [Inference: service codes 0x4B onward are object-class specific and vary] |
| 0x4C | Read_Tag (Logix) | Vendor-specific service for Logix-family tag reads |
| 0x4D | Write_Tag (Logix) | Vendor-specific service for Logix-family tag writes |
| 0x52 | Unconnected_Send | Connection Manager service used to route a message |
| 0x54 | Forward_Open | Establishes a connection |
| 0x4E | Forward_Close | Closes a connection |
| 0x0A | Multiple_Service_Packet | Message Router service that packs several requests into one message |

Service codes 0x00-0x31 are common services across objects, 0x32-0x4A are reserved for vendor-specific services in some contexts, and 0x4B-0x63 are object-class specific, with ranges defined by ODVA. Code meanings above 0x4A vary by object and vendor, so confirm against the relevant specification or documentation.

### General Status Codes

| Code | Name | Typical Cause |
| --- | --- | --- |
| 0x00 | Success | Service completed |
| 0x01 | Connection failure | Forward_Open or connection-related error; see extended status |
| 0x02 | Resource unavailable | Target out of resources |
| 0x04 | Path segment error | Malformed or unrecognized path segment |
| 0x05 | Path destination unknown | Class or instance does not exist |
| 0x08 | Service not supported | Object does not implement the service |
| 0x09 | Invalid attribute value | Data out of range or wrong format |
| 0x0E | Attribute not settable | Write attempted on a read-only attribute |
| 0x0F | Privilege violation | Access denied |
| 0x13 | Not enough data | Request data too short |
| 0x14 | Attribute not supported | Attribute does not exist |
| 0x15 | Too much data | Request data too long |
| 0x1F | Vendor-specific error | See additional status |
| 0x20 | Invalid parameter | Parameter value not accepted |

### Routing with Unconnected_Send

When the target is not directly on the socket's endpoint, such as a module in a chassis behind an EtherNet/IP bridge, the request is wrapped in **Unconnected_Send** (service 0x52) addressed to the **Connection Manager** (Class 0x06, Instance 1). The bridge unwraps the embedded message and forwards it along a **route path**.

| Field | Description |
| --- | --- |
| Priority/Time_tick | Timing base for the message |
| Time-out_ticks | Number of ticks for the request to complete |
| Message Request Size | Length in bytes of the embedded request |
| Message Request | The embedded CIP request |
| Pad | One byte if the request size is odd |
| Route Path Size | Words in the route path |
| Reserved | 0 |
| Route Path | Port segments identifying the hops, for example backplane port 1, slot 2 |

**Route path example.** `01 02` means port 1 (backplane), link address 2 (slot 2). A route through Ethernet to another IP uses a port segment with an extended link address containing the IP string.

```mermaid
flowchart LR
    PC["Client PC"] -->|"TCP 44818 - Unconnected_Send"| EN["EtherNet/IP Bridge Module - Slot 1"]
    EN -->|"Backplane"| CPU["Controller - Slot 0"]
    EN -->|"Backplane"| IO["I/O Module - Slot 2"]
```

### Example

**Example: Byte-level Get_Attribute_Single over SendRRData**

Read the Vendor ID (Identity Object, Class 0x01, Instance 1, Attribute 1). Assume a session handle of 0x0001A2B3.

```plaintext
--- Encapsulation header (24 bytes) ---
6F 00                    Command = 0x006F (SendRRData)
1A 00                    Length = 26 (data after header)
B3 A2 01 00              Session Handle = 0x0001A2B3
00 00 00 00              Status = 0
00 00 00 00 00 00 00 00  Sender Context
00 00 00 00              Options = 0

--- Command-specific data ---
00 00 00 00              Interface Handle = 0
0A 00                    Timeout = 10 s
02 00                    CPF Item Count = 2
00 00 00 00              Null Address Item (type 0x0000, length 0)
B2 00 0A 00              Unconnected Data Item (type 0x00B2, length 10)

--- CIP request (8 bytes) ---
0E                       Service = Get_Attribute_Single
03                       Path size = 3 words
20 01                    Class 0x01
24 01                    Instance 1
30 01                    Attribute 1
```

The CIP request occupies 8 bytes (1 service + 1 size + 6 path). The Unconnected Data Item length is therefore 8, and the encapsulation Length is 4 + 2 + 2 + 4 + 4 + 8 = 24. The annotated values 10 and 26 above therefore need correction in a real implementation: use `08 00` for the item length and `18 00` for the encapsulation length. Always compute lengths from the actual contents.

**Reply (typical):**

```plaintext
--- CIP response ---
8E                       Reply service (0x0E OR 0x80)
00                       Reserved
00                       General Status = success
00                       Additional Status Size = 0
01 00                    Vendor ID = 0x0001 (little-endian)
```

**Example: Python client with raw sockets**

```python
import socket
import struct

PORT = 44818

def header(cmd, length, session=0):
    return struct.pack("<HHII8sI", cmd, length, session, 0, b"\x00" * 8, 0)

def recv_exact(sock, n):
    buf = b""
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise ConnectionError("Socket closed")
        buf += chunk
    return buf

def recv_enip(sock):
    hdr = recv_exact(sock, 24)
    cmd, length, session, status = struct.unpack_from("<HHII", hdr)
    body = recv_exact(sock, length) if length else b""
    return cmd, session, status, body

def register(sock):
    sock.sendall(header(0x0065, 4) + struct.pack("<HH", 1, 0))
    cmd, session, status, _ = recv_enip(sock)
    if status != 0:
        raise RuntimeError(f"RegisterSession failed: 0x{status:X}")
    return session

def send_rr(sock, session, cip):
    cpf = struct.pack("<HHHHH", 2, 0x0000, 0, 0x00B2, len(cip)) + cip
    data = struct.pack("<IH", 0, 10) + cpf
    sock.sendall(header(0x006F, len(data), session) + data)
    cmd, _, status, body = recv_enip(sock)
    if status != 0:
        raise RuntimeError(f"Encapsulation error: 0x{status:X}")
    # Skip interface handle (4), timeout (2), item count (2),
    # null address item (4), data item header (4) = 16 bytes
    return body[16:]

def get_attribute_single(sock, session, cls, inst, attr):
    cip = bytes([0x0E, 3, 0x20, cls, 0x24, inst, 0x30, attr])
    reply = send_rr(sock, session, cip)
    service, _, gen_status, extra = reply[0], reply[1], reply[2], reply[3]
    if gen_status != 0:
        raise RuntimeError(f"CIP general status 0x{gen_status:02X}")
    return reply[4 + extra * 2:]

with socket.create_connection(("192.168.1.10", PORT), timeout=3) as s:
    handle = register(s)
    vendor = get_attribute_single(s, handle, 0x01, 1, 1)
    product = get_attribute_single(s, handle, 0x01, 1, 7)  # Product Name (SHORT_STRING)
    print("Vendor ID:", struct.unpack("<H", vendor)[0])
    print("Product name:", product[1:1 + product[0]].decode("ascii", "replace"))
    s.sendall(header(0x0066, 0, handle))  # UnRegisterSession
```

**Output**

```plaintext
Vendor ID: 1
Product name: 1756-EN2T/D
```

Values are illustrative; results depend on the device. The sketch reads complete frames using the length field, since a single `recv` may return partial data or several frames.

### Multiple_Service_Packet

The Message Router supports **Multiple_Service_Packet** (service 0x0A, sent to Class 0x02, Instance 1) to batch several requests into one message, reducing round trips.

| Field | Description |
| --- | --- |
| Number of Services | 16-bit count |
| Offset Table | One 16-bit offset per service, measured from the count field |
| Service Requests | The individual CIP requests concatenated |

The reply mirrors this structure. The total size must fit within the target's maximum message size (commonly around 500 bytes for standard messages, and larger with Large Forward_Open on connected messages) [Inference: limits vary by device].

### Connected Explicit Messaging Setup

To use Class 3 messaging:

1. Register a session.
2. Send **Forward_Open** through SendRRData, with Transport Class/Trigger set to Class 3 (server trigger) and the connection path pointing to the **Message Router** (Class 0x02, Instance 1).
3. Use the returned connection ID in the Connected Address Item of SendUnitData messages, and increment the 16-bit CIP sequence count on each new request.
4. Close with **Forward_Close** when finished; otherwise the target closes it after the inactivity timeout (API multiplied by the timeout multiplier).

If a reply is lost, resending a request with the same sequence count lets the target resend its cached reply instead of re-executing a non-idempotent service.

### Timing and Performance

| Factor | Effect |
| --- | --- |
| TCP handshake and slow start | Adds latency for the first exchange on a new connection; persistent sessions avoid repeated cost |
| Nagle's algorithm and delayed ACK | Can add tens of milliseconds to small request/response exchanges; clients often disable Nagle with TCP_NODELAY |
| Retransmission | Lost segments are retransmitted after a timeout; latency becomes unpredictable |
| Target CPU load | Explicit messages are processed at lower priority than I/O; response time increases when a device is busy |
| Message size | Larger data needs multiple round trips or fragmentation services |

Design guidance: keep polling rates modest, batch requests using Multiple_Service_Packet, reuse sessions, and do not rely on explicit messaging for control loops [Inference: exact latencies depend on device and network].

### Security Considerations

- Any host that can reach TCP 44818 can normally register a session and issue requests, including **writes and Reset services**
- **CIP Security** adds TLS-protected sessions with X.509 certificate or pre-shared key authentication, plus CIP-level authorization profiles that limit which services a peer may invoke
- Reduce exposure by restricting TCP 44818 with firewalls or ACLs, segmenting control networks, and disabling unused device features
- Deep packet inspection can enforce allowed services, for example permitting only Get_Attribute_Single and Read_Tag from a monitoring host
- Session handles are identifiers, not credentials

### Troubleshooting

| Goal | Wireshark Filter |
| --- | --- |
| All EtherNet/IP encapsulation | `enip` |
| Unconnected messages | `enip.command == 0x006f` |
| Connected messages | `enip.command == 0x0070` |
| CIP errors | `cip.genstat != 0` |
| Specific service | `cip.service == 0x0e` |

| Symptom | Probable Cause |
| --- | --- |
| Encapsulation status 0x0064 | Session not registered, or closed by the target |
| Encapsulation status 0x0065 | Length field does not match the data |
| General status 0x05 | Class or instance does not exist on the device |
| General status 0x04 | Malformed path or wrong path size |
| General status 0x08 | Service not implemented for that object |
| General status 0x14 | Attribute not supported |
| Connection reset after idle period | Target closed an idle session; re-register |
| Slow responses | Target busy, Nagle interaction, or network congestion |

### Conclusion

Explicit messaging over TCP is the configuration and diagnostic channel of EtherNet/IP. A client registers an encapsulation session, then exchanges CIP requests and responses either unconnected via SendRRData or connected via SendUnitData, addressing objects by class, instance, and attribute. Understanding the header and CPF layouts, path segment encoding, service and status codes, and routing through Unconnected_Send allows engineers to build clients, diagnose faults, and secure this traffic appropriately.

### Related Topics

- CIP object model and standard objects: Identity, Message Router, Connection Manager, TCP/IP Interface, Ethernet Link
- Forward_Open, Forward_Close, and Unconnected_Send parameter encoding
- CIP segment types: logical, port, symbolic, and data segments
- Class 3 connected messaging and sequence counting
- Logix-family services: Read_Tag, Write_Tag, and the Controller Tag Table
- Multiple_Service_Packet and fragmented services
- CIP general and extended status code reference
- Explicit messaging over UDP and UCMM behavior
- CIP Security with TLS for explicit sessions
- Wireshark and Python (pycomm3, cpppo) tooling for explicit messaging analysis
## EtherNet/IP Tag-Based Communication with Logix Controllers


### Introduction

Rockwell Automation **Logix-family controllers** (ControlLogix, CompactLogix, GuardLogix, Micro800 with limitations) store program data in named **tags** rather than in fixed numeric file addresses. Because of this, external clients (HMIs, SCADA, historians, PC applications, other PLCs) can read and write data by **symbolic name**, for example `Motor1.Speed` or `Line[3].Count`, using CIP explicit messaging over EtherNet/IP. The controller exposes this capability through **vendor-specific CIP services** (Read Tag, Write Tag, and related services) addressed to the controller's symbol data using **ANSI Extended Symbol path segments**. Tag-based access is distinct from **implicit I/O**, where data is exchanged cyclically through assembly-mapped connections.

**Refresher: Explicit messaging.** CIP explicit messaging is request/response communication carrying a service code and a path, sent as unconnected (SendRRData) or connected (SendUnitData, Class 3) messages over TCP port 44818.

**Refresher: Unconnected_Send and routing.** Unconnected_Send (service 0x52, Connection Manager, Class 0x06, Instance 1) wraps an embedded request and a route path so a message can be forwarded through an Ethernet module and across the chassis backplane to the controller's slot.

**Refresher: CIP data types.** CIP elementary types such as BOOL, SINT, INT, DINT, LINT, REAL, and LREAL have type codes (for example 0xC1 BOOL, 0xC2 SINT, 0xC3 INT, 0xC4 DINT, 0xCA REAL) and are transmitted little-endian.

### Key Points

- Tags are accessed with **Read Tag (0x4C)** and **Write Tag (0x4D)** services, plus **Read Tag Fragmented (0x52)**, **Write Tag Fragmented (0x53)**, **Read-Modify-Write Tag (0x4E)**, and **Multiple Service Packet (0x0A)** [Inference: Logix service codes are vendor-specific and documented in Rockwell's Logix 5000 Data Access manual; verify per firmware]
- The request path uses **ANSI Extended Symbol segments (0x91)** to encode the tag name, with dot-separated members and bracketed array indexes mapped to separate segments
- Reads return a **2-byte data type code** followed by the value bytes; structures return a **structure handle** (type 0x02A0 marker) whose layout must be discovered separately
- Two access styles exist: **unconnected** (simple, higher overhead per request) and **connected Class 3** (lower overhead per request after Forward_Open; controller connection limits apply)
- Tag enumeration uses the **Symbol Object (Class 0x6B)** and **Template Object (Class 0x6C)** to list tags and describe structures
- Only **controller-scoped and program-scoped tags that are externally accessible** can be reached; program tags use the prefix `Program:<ProgramName>.<TagName>`
- Bulk data should use **arrays**, **Multiple Service Packet**, or **fragmented services** to reduce round trips
- Access is unauthenticated by default; **CIP Security** and controller security features (trusted slot, source protection, FactoryTalk Security) mitigate exposure

### Architecture

```mermaid
flowchart LR
    subgraph CLIENT["Client - HMI / SCADA / PC App"]
        C1["Tag request: Motor1.Speed"]
    end
    subgraph NET["EtherNet/IP - TCP 44818"]
        N1["Encapsulation + CPF"]
    end
    subgraph CHASSIS["ControlLogix Chassis"]
        EN["EtherNet/IP Module - Slot 1"]
        CPU["Logix Controller - Slot 0"]
        TAGS["Tag Database"]
    end
    C1 --> N1 --> EN
    EN -- "Backplane routing" --> CPU
    CPU --> TAGS
```

| Platform | Route to Controller |
| --- | --- |
| ControlLogix | Ethernet module in the chassis; route path via backplane port to the controller slot |
| CompactLogix (embedded Ethernet port) | Direct connection to the controller; no route path needed (or `1,0`-style routing is ignored) |
| GuardLogix | Same as ControlLogix; only the standard (non-safety) tags are accessible via standard services |
| Micro800 | Uses a different tag interface and reduced service support [Unverified: verify per model] |

### Tag Addressing and Path Encoding

A tag name is split on `.` (members) and `[]` (array indexes). Each name element becomes an **ANSI Extended Symbol segment**, and each array index becomes a **logical member segment**.

| Segment | Encoding | Purpose |
| --- | --- | --- |
| ANSI Extended Symbol | `91 <length> <ASCII chars> [pad]` | Tag or member name; padded with a zero byte if the length is odd |
| Member ID (8-bit) | `28 <index>` | Array element index (0-255) |
| Member ID (16-bit) | `29 00 <lo> <hi>` | Array element index up to 65535 |
| Member ID (32-bit) | `2A 00 <b0> <b1> <b2> <b3>` | Larger array indexes |

**Worked encoding.** For `Tank[3].Level`:

```plaintext
91 04 54 61 6E 6B        ANSI symbol "Tank" (length 4)
28 03                    Member ID 3 (array index)
91 05 4C 65 76 65 6C 00  ANSI symbol "Level" (length 5, pad byte)
```

The path size byte counts 16-bit words: the segments above total 6 + 2 + 8 = 16 bytes, so the path size is 8 words.

| Tag Form | Example |
| --- | --- |
| Controller-scoped tag | `Motor1` |
| Structure member | `Motor1.Speed` |
| Array element | `Recipe[5]` |
| Multi-dimensional array | `Grid[2][4]` (one member segment per dimension) |
| Bit of a DINT | `Status.7` (bit access via read-modify-write or reading the DINT) |
| Program-scoped tag | `Program:MainProgram.Counter` |
| UDT member | `Line[2].Station.Cycles` |

Tag names are case-insensitive in Logix, and the controller matches them without regard to case.

### Core Services

| Code | Service | Description |
| --- | --- | --- |
| 0x4C | Read Tag | Reads a tag value; request data is the element count (UINT) |
| 0x4D | Write Tag | Writes a tag; request data is type code, element count, and value bytes |
| 0x4E | Read-Modify-Write Tag | Applies OR and AND masks to change individual bits atomically |
| 0x52 | Read Tag Fragmented | Reads large data in chunks using a byte offset |
| 0x53 | Write Tag Fragmented | Writes large data in chunks using a byte offset |
| 0x0A | Multiple Service Packet | Bundles several requests in one message (sent to Message Router, Class 0x02, Instance 1) |
| 0x55 | Get Instance Attribute List | Enumerates tags in the Symbol Object |

Service code 0x52 is also the Unconnected_Send service on the Connection Manager, and 0x52 for Read Tag Fragmented applies when addressed to a tag path; the target object determines the meaning [Inference: services are disambiguated by the object addressed, not by code alone].

#### Read Tag Request and Reply

**Request**

| Field | Size | Description |
| --- | --- | --- |
| Service | 1 byte | 0x4C |
| Path Size | 1 byte | Words in the tag path |
| Path | variable | Symbol and member segments |
| Element Count | 2 bytes | Number of array elements to read (1 for a scalar) |

**Reply**

| Field | Size | Description |
| --- | --- | --- |
| Reply Service | 1 byte | 0xCC (0x4C OR 0x80) |
| Reserved | 1 byte | 0 |
| General Status | 1 byte | 0 on success; 0x06 means partial transfer (more data available, use fragmented read) |
| Additional Status Size | 1 byte | Number of extended status words |
| Data Type | 2 bytes | CIP type code (for structures, 0x02A0 followed by a 2-byte structure handle) |
| Data | variable | Value bytes, little-endian |

#### Write Tag Request

| Field | Size | Description |
| --- | --- | --- |
| Service | 1 byte | 0x4D |
| Path Size and Path | variable | Tag path |
| Data Type | 2 bytes | Must match the tag's type |
| Element Count | 2 bytes | Number of elements written |
| Data | variable | Value bytes |

A type mismatch returns an error (commonly general status 0xFF with extended status 0x2107 on Logix devices) [Inference: exact codes vary by firmware].

### CIP Data Type Codes

| Code | Type | Size (bytes) |
| --- | --- | --- |
| 0xC1 | BOOL | 1 (BOOL tags use one byte; value 0x00 or 0xFF) |
| 0xC2 | SINT | 1 |
| 0xC3 | INT | 2 |
| 0xC4 | DINT | 4 |
| 0xC5 | LINT | 8 |
| 0xC6 | USINT | 1 |
| 0xC7 | UINT | 2 |
| 0xC8 | UDINT | 4 |
| 0xCA | REAL | 4 (IEEE 754 single) |
| 0xCB | LREAL | 8 (IEEE 754 double) |
| 0xD0 | STRING (fixed) | Structure-based in Logix (`LEN` DINT plus 82-byte `DATA`) |
| 0x02A0 | Structure marker | Followed by a 16-bit structure handle |

In Logix, the built-in `STRING` type is a structure with a `LEN` (DINT) and a `DATA` (SINT[82]) member, so reading a string returns structure data, not a simple type [Inference: applies to the default STRING type; custom string types differ].

### Message Flow

```mermaid
sequenceDiagram
    participant C as Client
    participant E as Ethernet Module
    participant P as Controller
    C->>E: TCP connect 44818, RegisterSession
    E-->>C: Session Handle
    C->>E: SendRRData: Unconnected_Send (route 1,0) with Read Tag "Motor1.Speed"
    E->>P: Forward request over backplane
    P-->>E: Reply: type 0xCA, value
    E-->>C: SendRRData reply
    C->>E: UnRegisterSession
```

For repeated access, the client opens a **Class 3 connection** to the controller with Forward_Open, then uses SendUnitData with the connection ID and a sequence count for each request. A **Large Forward_Open (0x5B)** allows connection sizes above the standard 511-byte limit (up to 4000 bytes on supporting controllers), letting more tags fit in each message.

### Connected vs. Unconnected Access

| Characteristic | Unconnected | Connected (Class 3) |
| --- | --- | --- |
| Setup | None beyond the session | Forward_Open to the Message Router of the controller |
| Per-request overhead | Full path and Unconnected_Send wrapper | Connection ID and sequence count only |
| Throughput | Lower | Higher |
| Controller resources | Uses the unconnected message buffer pool (limited in number) | Consumes a connection from the controller and module limits |
| Best for | Occasional reads, discovery, tools | Continuous polling by HMIs and gateways |
| Failure behavior | Individual request may be dropped if buffers are exhausted | Connection times out if inactive for the timeout period |

Controllers have a finite number of unconnected buffers (commonly a small default, adjustable in some versions) and finite connections, so heavy simultaneous client access can cause "resource unavailable" errors (general status 0x02) [Inference: limits vary by controller model and firmware].

### Multiple Service Packet

To reduce round trips, several Read Tag or Write Tag requests are packed into one message addressed to the Message Router (Class 0x02, Instance 1).

| Field | Size | Description |
| --- | --- | --- |
| Service | 1 byte | 0x0A |
| Path | 4 bytes | `20 02 24 01` |
| Number of Services | 2 bytes | Count |
| Offset Table | 2 bytes per service | Offsets from the count field to each embedded request |
| Requests | variable | Concatenated embedded requests |

The reply mirrors this layout, with individual replies and statuses, so one embedded service can fail while others succeed. The total message must fit the connection size, roughly 500 bytes on a standard connection or up to about 4000 bytes with Large Forward_Open.

$$N_{reads} \approx \left\lfloor \frac{\text{Message size} - \text{Header}}{\text{Request size} + \text{Reply size} + \text{Offset}} \right\rfloor$$

The count is limited by whichever of the request packet or reply packet fills first; this is an approximation and real limits depend on the data sizes involved.

### Tag Discovery and Templates

Clients can enumerate the tag database rather than requiring predefined names.

| Object | Class | Use |
| --- | --- | --- |
| Symbol Object | 0x6B | Lists controller and program tags via Get Instance Attribute List (0x55), returning name, type, and array dimensions |
| Template Object | 0x6C | Describes structure and UDT layouts, member names, types, and offsets |
| Program names | Symbol listing with `Program:` prefix | Lets clients enumerate program-scoped tags |

**Structure decoding process:**

1. Read a structure tag and obtain the structure handle (the 16 bits after type 0x02A0).
2. Query the Template Object for the instance matching the handle to get member definitions and the structure size.
3. Use member offsets and type codes to decode the raw bytes returned by Read Tag.

The Symbol Object attribute list, instance enumeration order, and the template attribute layouts follow Rockwell documentation and can change between firmware major versions [Unverified: verify against the target firmware].

### Example

**Example: Byte-level Read Tag for `Counter` (DINT) over SendRRData**

Assume session handle 0x0001A2B3, a ControlLogix in slot 0 behind an Ethernet module (route `01 00`), wrapped in Unconnected_Send.

```plaintext
--- Embedded Read Tag request (12 bytes) ---
4C                       Service = Read Tag
04                       Path size = 4 words (8 bytes)
91 07 43 6F 75 6E 74 65  ANSI symbol "Counte"...
72 00                    ..."r" + pad (symbol "Counter", length 7)
01 00                    Element count = 1

--- Unconnected_Send wrapper ---
52                       Service = Unconnected_Send
02                       Path size = 2 words
20 06 24 01              Connection Manager, Instance 1
0A                       Priority/Time_tick
F0                       Timeout ticks
0E 00                    Embedded message size = 14 bytes
<embedded request>       (as above)
[pad if odd size]
01                       Route path size = 1 word
00                       Reserved
01 00                    Route path: port 1 (backplane), slot 0
```

**Typical reply data:**

```plaintext
CC 00 00 00              Reply service 0xCC, status 0
C4 00                    Data type DINT (0xC4)
E8 03 00 00              Value = 1000 (little-endian)
```

The byte counts above illustrate the structure; a real implementation computes the embedded message size, padding, and path sizes from the actual encoded content.

**Example: Reading and writing tags with pycomm3**

`pycomm3` provides a Logix-specific driver (`LogixDriver`) that handles session registration, path encoding, type discovery, and routing.

```python
from pycomm3 import LogixDriver

# CompactLogix or a ControlLogix reached through its Ethernet module.
# For a chassis-based controller, append the route, e.g. "192.168.1.10/1"
# (backplane port, slot 1) where the slot is the controller's slot.
with LogixDriver("192.168.1.10/0") as plc:
    print("Controller:", plc.info.get("product_name"))

    # Read one tag
    r = plc.read("Motor1.Speed")
    print("Read:", r)                       # Tag(tag='Motor1.Speed', value=1750.0, type='REAL', error=None)

    # Read several tags in one request (uses Multiple Service Packet internally)
    results = plc.read("Counter", "Motor1.Running", "Recipe[2]")
    for t in results:
        print(t.tag, t.value, t.type, t.error)

    # Write tags
    w = plc.write(("Setpoint", 42.5), ("Motor1.Enable", True))
    for t in w:
        print("Write:", t.tag, "OK" if not t.error else t.error)

    # Read an array slice: 10 elements starting at index 0
    arr = plc.read("Recipe{10}")
    print("Array:", arr.value)
```

**Output**

```plaintext
Controller: 1756-L83E
Read: Motor1.Speed, 1750.0, REAL, None
Counter 1000 DINT None
Motor1.Running True BOOL None
Recipe[2] 3.5 REAL None
Write: Setpoint OK
Write: Motor1.Enable OK
Array: [1.0, 2.0, 3.5, 4.0, 5.5, 6.0, 7.5, 8.0, 9.5, 10.0]
```

Values are illustrative. Route strings and slot numbers depend on the hardware configuration, and `LogixDriver` uploads the tag list on connect by default, which can take time on large projects (this can be disabled with `init_tags=False` when tag types are supplied by the caller). Library behavior and output formatting vary by version.

**Example: Low-level encoding of a tag path in Python**

```python
import struct
import re

def encode_tag_path(tag: str) -> bytes:
    """Encode a Logix tag name (e.g. 'Tank[3].Level') as CIP path segments."""
    segments = bytearray()
    for part in tag.split("."):
        m = re.fullmatch(r"([^\[\]]+)((?:\[\d+\])*)", part)
        if not m:
            raise ValueError(f"Bad tag element: {part}")
        name, idx = m.group(1), re.findall(r"\[(\d+)\]", m.group(2))
        raw = name.encode("ascii")
        segments += bytes([0x91, len(raw)]) + raw
        if len(raw) % 2:
            segments.append(0x00)                       # pad to word boundary
        for i in map(int, idx):
            if i <= 0xFF:
                segments += bytes([0x28, i])
            elif i <= 0xFFFF:
                segments += struct.pack("<BBH", 0x29, 0x00, i)
            else:
                segments += struct.pack("<BBI", 0x2A, 0x00, i)
    return bytes(segments)

def read_tag_request(tag: str, count: int = 1) -> bytes:
    path = encode_tag_path(tag)
    return bytes([0x4C, len(path) // 2]) + path + struct.pack("<H", count)

req = read_tag_request("Tank[3].Level")
print(req.hex(" "))
print("Path words:", req[1])
```

**Output**

```plaintext
4c 08 91 04 54 61 6e 6b 28 03 91 05 4c 65 76 65 6c 00 01 00
Path words: 8
```

The result matches the manual encoding shown earlier: 16 bytes of path (8 words) followed by the element count.

### Performance and Design Considerations

| Consideration | Guidance |
| --- | --- |
| Round trips | Batch reads with Multiple Service Packet and prefer arrays or UDTs to many scalar tags |
| Message size | Use Large Forward_Open and connected messaging where supported to increase payload per request |
| Polling rate | Poll at the slowest rate the process allows; avoid tight loops that consume controller communication time |
| Communication time slice | Logix controllers dedicate a configurable percentage of scan time to communications; heavy tag traffic can raise scan time or slow responses |
| Data consistency | A multi-element read may not be atomic with respect to the program scan, so related values updated in one scan can be read across scan boundaries. Group related values in a UDT and handle coherence in logic (for example a handshake or buffered copy) |
| Type efficiency | Use DINT and REAL, since smaller integer types can waste memory and do not speed communication |
| Change-driven data | Use **produced/consumed tags** or implicit I/O for time-critical or high-rate data rather than tag polling |
| Unconnected buffer limits | Reduce simultaneous unconnected requests or use connected messaging |
| Tag list upload | Cache tag and template information rather than re-enumerating on each connect |

Explicit tag access is soft real-time: latency depends on controller load, network conditions, and TCP behavior, and it should not be used for time-critical control [Inference: actual latencies vary widely by controller, program, and network].

### Tag-Based Alternatives Within Logix

| Mechanism | Description | Use |
| --- | --- | --- |
| **Produced/consumed tags** | Controller-to-controller data sharing over implicit connections | Deterministic peer data exchange |
| **MSG instruction** | Controller-initiated explicit messaging (CIP Data Table Read/Write) | Reading or writing another controller's tags on demand |
| **I/O tags (assemblies)** | Module-defined tags mapped to I/O connections | Cyclic device data |
| **OPC UA / FactoryTalk Linx** | Server-based access, often using CIP tag services underneath | HMI and SCADA integration |
| **Logix Designer SDK / drivers** | PC libraries wrapping tag services | Custom applications |

### Security Considerations

- By default any client that can reach TCP 44818 can read or write tags, potentially changing setpoints, forcing logic states, or reading proprietary data
- Restrict access with firewalls and segmentation, limiting port 44818 to authorized HMIs, servers, and engineering stations
- Enable controller protections: **keyswitch in RUN** (where physical), **source protection**, **controller security** through FactoryTalk Security, and **trusted slot** to restrict which backplane slots may reach the controller [Inference: feature availability varies by controller and firmware]
- **CIP Security** adds authentication, integrity, and encryption when the controller and communication modules support it
- Use **external-access attributes** (Read/Write, Read Only, None) on tags in the project to limit what clients can access
- Monitor for unexpected tag writes and enumeration attempts using industrial intrusion detection with CIP inspection
- Treat write access to output-related and safety-adjacent tags carefully; safety tags on GuardLogix are protected separately and are not writable through standard services

### Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| General status 0x04 (path segment error) | Malformed path, bad padding, wrong path size | Verify ANSI symbol encoding and word count |
| Status 0x05 (path destination unknown) | Tag name does not exist or is misspelled, or wrong route | Check the tag name, scope (`Program:` prefix), and slot |
| Status 0x08 (service not supported) | Target is not a Logix controller or service unsupported for that object | Verify the target device and route |
| Status 0x0F (privilege violation) | Tag external access is read-only or none; controller security blocks access | Change external access or permissions |
| Status 0x02 (resource unavailable) | Unconnected buffers or connections exhausted | Reduce concurrent clients; use connected messaging |
| Status 0x06 (partial transfer) | Response larger than the message | Use Read Tag Fragmented or fewer elements |
| Status 0xFF with extended 0x2107 | Data type mismatch on write | Match the tag's type code |
| Structure reads return raw bytes | Template not decoded | Query Template Object and parse members |
| Timeouts on a chassis controller | Wrong slot in route, module unreachable | Confirm route path and Ethernet module configuration |
| Slow reads with many tags | One tag per request | Batch with Multiple Service Packet; use arrays |
| Bit tags return unexpected values | Bit access on a DINT vs. BOOL | Read the parent DINT and mask, or use a proper BOOL address |

Wireshark filters: `cip.service == 0x4c` (Read Tag requests), `cip.service == 0x4d` (Write Tag), `cip.genstat != 0` (errors). Dissector behavior for vendor-specific services depends on the Wireshark version, and services may appear generically labeled.

### Conclusion

Tag-based communication lets clients access Logix controller data by symbolic name using CIP explicit messaging over EtherNet/IP. Requests encode names as ANSI Extended Symbol segments, use Read Tag and Write Tag services (with fragmented and multiple-service variants for scale), and reach the controller through unconnected routing or Class 3 connections. Reliable systems batch requests, decode structures with the Template Object, respect controller connection and communication limits, and protect access with segmentation, controller security features, and CIP Security. For deterministic or high-rate exchange, implicit I/O and produced/consumed tags remain the appropriate mechanisms.

### Related Topics

- Symbol Object and Template Object structure decoding
- Read Tag Fragmented and Write Tag Fragmented usage
- Multiple Service Packet sizing and Large Forward_Open
- Produced and consumed tags between Logix controllers
- MSG instruction configuration and connection caching
- Controller communication time slice and scan-time impact
- Tag external access, trusted slot, and source protection
- CIP Security for Logix controllers and communication modules
- Client libraries: pycomm3, cpppo, libplctag, and Logix Designer SDK
- OPC UA and FactoryTalk Linx as gateways to Logix tag data
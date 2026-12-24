## CIP Connection Management


### Overview

CIP Connection Management is the set of objects, services, and procedures that establish, maintain, monitor, and release communication paths between CIP devices. A **connection** is a logical relationship between two or more application objects, identified by **Connection IDs (CIDs)**, that pre-allocates resources in each participating device and enables supervised, efficient data exchange. Connection Management underpins both connected explicit messaging (Class 3) and implicit I/O messaging (Class 0/1), and it is the mechanism by which electronic keying, timeout supervision, ownership, and routing are enforced.

The central components are:

| Component | Class Code | Role |
| --- | --- | --- |
| Connection Manager Object | 0x06 | Processes Forward_Open, Forward_Close, and Unconnected_Send requests; allocates Connection Object instances |
| Connection Object | 0x05 | Represents one endpoint of a connection; holds state, IDs, timing, and produced/consumed paths |
| Message Router Object | 0x02 | Delivers explicit requests to the Connection Manager and other objects |
| Unconnected Message Manager (UCMM) | Network-specific | Sends and receives unconnected messages; delivers them to the Message Router |
| Assembly Object | 0x04 | Typical application-object endpoint for I/O connections |
| Identity Object | 0x01 | Supplies the identity values used for electronic key validation |

Exact behavior of some fields differs across network adaptations (EtherNet/IP, DeviceNet, ControlNet, CompoNet). This reference emphasizes the network-independent model and EtherNet/IP mappings, and it notes differences where they matter.

### Connection Concepts

#### Connection Types

| Type | Description | Setup |
| --- | --- | --- |
| Unconnected | Self-contained message carrying full routing and object path; processed by the UCMM | None |
| Connected explicit (Class 3) | Request/response over an established connection with a compact header | Forward_Open |
| Connected implicit I/O (Class 0/1) | Producer/consumer data with meaning fixed at setup | Forward_Open |

#### Originator and Target

| Role | Description |
| --- | --- |
| **Originator** | The device that initiates the Forward_Open (for example, a PLC scanner or engineering tool) |
| **Target** | The device that receives the Forward_Open and accepts or rejects the connection (for example, an I/O adapter) |
| **Router** | An intermediate device that forwards a Forward_Open toward the target using port segments in the path |

Originator and target are roles for connection establishment and are independent of who produces data. For an I/O connection, data flows in two directions: **O→T** (originator to target) and **T→O** (target to originator).

#### Connection Identifiers

Each direction of a connection has a CID that tags packets on the wire.

| Field | Chosen By | Notes |
| --- | --- | --- |
| O→T Connection ID | Target (may accept the proposal from the originator) | In EtherNet/IP the target typically assigns the O→T CID it will consume |
| T→O Connection ID | Originator proposes; target may override for multicast | Multicast T→O CIDs are commonly assigned by the target |
| Connection Serial Number | Originator | Unique per originator; part of the connection triad |
| Originator Vendor ID | Originator | Part of the connection triad |
| Originator Serial Number | Originator | Part of the connection triad |

The **connection triad** (Connection Serial Number, Originator Vendor ID, Originator Serial Number) uniquely identifies a connection in the target. It is used by Forward_Close to name the connection to close and by the target to detect duplicate Forward_Open requests.

#### Connection Object States

```mermaid
stateDiagram-v2
    [*] --> NonExistent
    NonExistent --> Configuring: Forward_Open received
    Configuring --> Established: Parameters valid, resources allocated
    Configuring --> NonExistent: Rejected
    Established --> TimedOut: Inactivity or watchdog timer expires
    Established --> Deferred: Application-specific pause (some network types)
    Deferred --> Established: Resume
    TimedOut --> NonExistent: Cleanup or Forward_Close
    Established --> NonExistent: Forward_Close or Delete
```

State names follow the general Connection Object model (Non-existent, Configuring, Waiting for Connection ID, Established, Timed Out, Deferred Delete, Closing). Which states are used depends on the connection instance type and network adaptation. [Unverified: state naming differs between DeviceNet, ControlNet, and EtherNet/IP descriptions]

### Connection Manager Object (Class 0x06)

The Connection Manager has a single instance (instance 1) in typical devices. It is addressed as class 0x06, instance 1, and its services are reached through explicit messaging.

#### Services

| Code | Service | Description |
| --- | --- | --- |
| 0x52 | Unconnected_Send | Wraps an unconnected request with a route path so it can be forwarded across hops |
| 0x54 | Forward_Open | Opens a connection (connection parameters up to 511 bytes in the standard format) |
| 0x5B | Large_Forward_Open | Opens a connection with larger connection sizes (up to 65535 bytes) |
| 0x4E | Forward_Close | Closes a connection identified by its triad |
| 0x5A | Get_Connection_Owner | Determines the owner of a multicast or redundant-owner connection |
| 0x56 | Get_Connection_Data | Reads details about a connection |
| 0x57 | Search_Connection_Data | Searches for a connection by triad |
| 0x59 | Concurrent_Forward_Open / related | Not universally implemented; consult the specification |

Service code assignments are reproduced from commonly published tables; verify against Volume 1 of the specification for the edition in use. [Unverified: 0x57 and 0x59 details]

#### Attributes (Diagnostic Counters)

| Attr ID | Name | Type | Meaning |
| --- | --- | --- | --- |
| 1 | Open Requests | UINT | Number of Forward_Open requests received |
| 2 | Open Format Rejects | UINT | Rejected due to bad format |
| 3 | Open Resource Rejects | UINT | Rejected due to insufficient resources |
| 4 | Open Other Rejects | UINT | Rejected for other reasons (key, path, RPI, and so on) |
| 5 | Close Requests | UINT | Forward_Close requests received |
| 6 | Close Format Rejects | UINT | Close rejected due to format |
| 7 | Close Other Rejects | UINT | Close rejected for other reasons |
| 8 | Connection Timeouts | UINT | Total connections that timed out |
| 9 | Connection Entry List | STRUCT | Table of connection entries |
| 11 | CPU Utilization | UINT | Optional |
| 12 | Max Buffer Size | UDINT | Optional |
| 13 | Buffer Size Remaining | UDINT | Optional |

Attribute availability varies by device. These counters are the first diagnostic to read when connections fail intermittently, because they reveal whether rejects are format, resource, or other causes.

### Forward_Open in Detail

#### Request Structure (Standard Forward_Open, 0x54)

| Field | Type | Description |
| --- | --- | --- |
| Priority / Time_tick | BYTE | Encodes the time tick used to compute timeouts |
| Time-out_ticks | USINT | Number of ticks for the request timeout |
| O→T Network Connection ID | UDINT | Proposed CID for originator-to-target |
| T→O Network Connection ID | UDINT | Proposed CID for target-to-originator |
| Connection Serial Number | UINT | Originator-assigned |
| Originator Vendor ID | UINT | Originator's ODVA Vendor ID |
| Originator Serial Number | UDINT | Originator's device serial number |
| Connection Timeout Multiplier | USINT | Index selecting the timeout multiplier |
| Reserved | 3 bytes | Zero |
| O→T RPI | UDINT | Microseconds |
| O→T Network Connection Parameters | WORD | Type, priority, size format, size |
| T→O RPI | UDINT | Microseconds |
| T→O Network Connection Parameters | WORD | Type, priority, size format, size |
| Transport Class / Trigger | BYTE | Direction, production trigger, transport class |
| Connection Path Size | USINT | In 16-bit words |
| Connection Path | EPATH | Electronic key and application paths |

The **Large_Forward_Open** replaces the 16-bit network connection parameters with 32-bit fields to allow connection sizes above 511 bytes.

#### Network Connection Parameters Word (16-bit format)

| Bits | Field | Values |
| --- | --- | --- |
| 15 | Redundant Owner | 0 = exclusive, 1 = redundant |
| 14-13 | Connection Type | 00 = Null, 01 = Multicast, 10 = Point-to-Point, 11 = Reserved |
| 12 | Reserved | 0 |
| 11-10 | Priority | 00 = Low, 01 = High, 10 = Scheduled, 11 = Urgent |
| 9 | Fixed / Variable | 0 = Fixed, 1 = Variable |
| 8-0 | Connection Size | Bytes (maximum 511) |

The size field counts the data bytes of the connection including any sequence count and Run/Idle header bytes that the network layer prepends inside the connected data item. The exact accounting rule (whether the 16-bit sequence count and 32-bit header are included) depends on the connection and the vendor tool; verify against device documentation. [Unverified: accounting of header bytes varies among tools]

#### Transport Class and Trigger Byte

| Bits | Field | Values |
| --- | --- | --- |
| 7 | Direction | 0 = Client, 1 = Server |
| 6-4 | Production Trigger | 0 = Cyclic, 1 = Change of State, 2 = Application Object Triggered |
| 3-0 | Transport Class | 0, 1, 2, 3 |

A typical scanner-to-adapter exclusive-owner I/O connection uses byte `0x01` for Class 1 cyclic on the client side in some tools, or `0x81` for the server direction encoded in the target's perspective. The value the originator sends is defined by the specification and by the tool; the typical EDS entry for an EtherNet/IP I/O connection uses trigger and transport `0x01` (cyclic, Class 1) for the originator.

#### Connection Timeout Multiplier Encoding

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

The connection timeout is computed per direction:

$$T_{timeout} = RPI \times Multiplier$$

For example, an RPI of 10 ms with multiplier index 2 (×16) yields a 160 ms timeout. If the consumer receives no valid packet within the timeout, the connection transitions to Timed Out and the application object's fault action executes.

#### Connection Path Structure

The connection path in an I/O Forward_Open typically has these components in order:

1. **Electronic key segment** (optional but strongly recommended).
2. **Application path**: configuration assembly, then consuming (O→T) and producing (T→O) connection points.
3. **Data segment** (optional): configuration data delivered at connection start.

Example connection path:

```plaintext
34 04 <VendorID:2> <DeviceType:2> <ProductCode:2> <Compat/Major:1> <Minor:1>   Electronic Key Segment
20 04                                                                          Class: Assembly
24 66                                                                          Instance 0x66: configuration assembly
2C 96                                                                          Connection point 0x96: consumed (output) assembly
2C 64                                                                          Connection point 0x64: produced (input) assembly
80 <size> <config data ...>                                                    Optional data segment (simple data)
```

The electronic key segment begins with `34 04` (key segment type, format 4). The Major Revision byte contains the **Compatibility bit** (bit 7) plus the major revision in bits 6-0.

#### Electronic Keying

| Key Mode | Behavior |
| --- | --- |
| Exact Match | Vendor ID, Device Type, Product Code, Major Revision, and Minor Revision must all match the target |
| Compatible Module | Vendor ID, Device Type, Product Code must match, the Major Revision must be compatible, and the target's Minor Revision must be at least the requested value |
| Disable Keying | The target does not validate the key (all key fields zero, or tool option); risk of mis-configuration |

In the key segment, **a value of zero in a field means "wildcard"** for the target's check on that field, so a fully zero key segment disables checking. The Compatibility bit set indicates the originator accepts any compatible major revision the target declares.

$$Key\ Valid = (V_{req} \in \{0, V_{tgt}\}) \land (DT_{req} \in \{0, DT_{tgt}\}) \land (PC_{req} \in \{0, PC_{tgt}\}) \land RevRule$$

Keying protects against replacing a module with a different product whose assembly layout differs, which would otherwise yield silently scrambled I/O data.

### Forward_Open Reply

#### Successful Reply Fields

| Field | Type | Description |
| --- | --- | --- |
| O→T Connection ID | UDINT | CID the originator must use when sending |
| T→O Connection ID | UDINT | CID the target will use when producing |
| Connection Serial Number | UINT | Echo of request |
| Originator Vendor ID | UINT | Echo |
| Originator Serial Number | UDINT | Echo |
| O→T API | UDINT | Actual Packet Interval, microseconds |
| T→O API | UDINT | Actual Packet Interval, microseconds |
| Application Reply Size | USINT | Words of application reply data |
| Reserved | USINT | Zero |
| Application Reply | Bytes | Optional, application-specific |

The **Actual Packet Interval (API)** may differ from the RPI. A target might round the RPI to its internal scheduling granularity or, for Change of State connections, report the heartbeat interval. Engineers should always record both values.

#### Unsuccessful Reply Fields

| Field | Description |
| --- | --- |
| General Status | Usually 0x01 (Connection failure) |
| Additional Status Size | 1 word (extended status) or more |
| Extended Status | 16-bit code identifying the reason |
| Connection Serial Number, Vendor ID, Originator Serial | Echo |
| Remaining Path Size | Path words not yet consumed (useful for locating a failing hop) |

#### Common Extended Status Codes (General Status 0x01)

| Code | Meaning |
| --- | --- |
| 0x0100 | Connection in use or duplicate Forward_Open |
| 0x0103 | Transport class and trigger combination not supported |
| 0x0106 | Ownership conflict |
| 0x0107 | Target connection not found (Forward_Close for unknown connection) |
| 0x0108 | Invalid network connection parameter |
| 0x0109 | Invalid connection size |
| 0x0110 | Target for connection not configured |
| 0x0111 | RPI not supported |
| 0x0113 | Out of connections (no free connection instances) |
| 0x0114 | Vendor ID or product code mismatch |
| 0x0115 | Device type mismatch |
| 0x0116 | Revision mismatch |
| 0x0117 | Invalid produced or consumed application path |
| 0x0118 | Invalid or inconsistent configuration application path |
| 0x0119 | Non-listen-only connection not opened |
| 0x011A | Target object out of connections |
| 0x011B | RPI is smaller than the production inhibit time |
| 0x0203 | Connection timed out |
| 0x0204 | Unconnected request timed out |
| 0x0205 | Parameter error in unconnected request service |
| 0x0206 | Message too large for Unconnected_Send |
| 0x0207 | Unconnected acknowledge without reply |
| 0x0301 | No buffer memory available |
| 0x0302 | Network bandwidth not available for data |
| 0x0303 | No consumed connection ID filter available |
| 0x0304 | Not configured to send scheduled priority data |
| 0x0305 | Schedule signature mismatch |
| 0x0311 | Port not available (routing) |
| 0x0312 | Link address not valid (routing) |
| 0x0315 | Invalid segment type or segment value in path |
| 0x0316 | Forward_Close service connection path mismatch |
| 0x0317 | Scheduling not specified |
| 0x0318 | Link address to self invalid |
| 0x0319 | Secondary resources unavailable |
| 0x031A | Rack connection already established |
| 0x031B | Module connection already established |
| 0x031C | Miscellaneous |
| 0x031D | Redundant connection mismatch |
| 0x031E | No more user-configurable link resources available in the producing module |
| 0x031F | No user-configurable link consumer resources configured in the producing module |
| 0x0800 | Network link offline |
| 0x0810 | No target application data available |
| 0x0811 | No originator application data available |
| 0x0812 | Node address has changed since the network was scheduled |
| 0x0813 | Not configured for off-subnet multicast |
| 0x0814 | Invalid produce/consume data format |

Extended status codes are drawn from commonly published lists and some vendors add proprietary codes in the 0x0xxx or 0x8xxx ranges. Verify against Volume 1 and the device manual. [Unverified: certain code descriptions vary slightly between editions]

### Connection Establishment Sequence

```mermaid
sequenceDiagram
    participant O as Originator
    participant R as Router (optional)
    participant T as Target
    O->>R: Forward_Open (via Unconnected_Send if routed)
    R->>T: Forward_Open (unwrapped, next hop)
    T->>T: Validate key, paths, sizes, RPI, ownership
    T->>T: Allocate Connection Object(s), buffers, CIDs
    alt Accepted
        T-->>R: Success reply (CIDs, APIs)
        R-->>O: Success reply
        loop Each RPI
            O->>T: O to T packets
            T->>O: T to O packets
        end
    else Rejected
        T-->>O: Failure reply (General 0x01, Extended Status)
    end
    O->>T: Forward_Close (connection triad, path)
    T-->>O: Forward_Close success reply
```

#### Target Processing Steps

1. Parse the request and check format (size fields, path size).
2. Detect duplicate: compare the connection triad against existing connections. A matching triad usually yields a reject with extended status 0x0100.
3. Validate the **electronic key**.
4. Resolve the **application path** to specific objects and verify that the assemblies exist, have suitable direction, and match the requested size.
5. Verify **ownership rules** (exclusive owner, input-only, listen-only).
6. Check the **RPI** against device limits and the production inhibit time.
7. Allocate a **Connection Object instance**, buffers, CIDs, and timers.
8. For multicast T→O, allocate or join a multicast address.
9. Return the reply with the CIDs and APIs.

### Unconnected_Send and Routing

For unconnected explicit messages that must cross multiple hops (for example, from an Ethernet workstation through a chassis backplane to a ControlNet or DeviceNet device), the request is wrapped in **Unconnected_Send** (0x52) addressed to the Connection Manager.

| Field | Description |
| --- | --- |
| Priority/Time_tick | Timing base |
| Time-out_ticks | Overall timeout for the transaction |
| Message Request Size | Length of embedded request |
| Message Request | The embedded service, path, and data |
| Pad | Present if the embedded request length is odd |
| Route Path Size | Words in the route path |
| Reserved | Zero |
| Route Path | Sequence of port segments |

The transaction timeout is:

$$T_{transaction} = 2^{Time\_tick} \times Time\text{-}out\_ticks\ \ \text{milliseconds}$$

where `Time_tick` refers to the 4-bit tick exponent encoded in the Priority/Time_tick byte.

Each router along the path consumes one port segment, forwards the message out the specified port to the specified link address, and remembers enough state to route the reply back. When a *connected* path is required across hops, the same route is carried in the Forward_Open connection path, and each router creates a **connection pair** so subsequent connected messages are forwarded by CID without carrying the route again.

#### Port Segment Examples

| Bytes | Meaning |
| --- | --- |
| `01 03` | Port 1 (backplane), link address 3 (slot 3) |
| `02 05` | Port 2, link address 5 |
| `11 0C 31 39 32 2E 31 36 38 2E 31 2E 32 30 00` | Port 1 with extended link address (length 0x0C is the ASCII IP address length, followed by the string "192.168.1.20", padded); the port segment's extended-link-address bit is set |

The last row illustrates the extended link address format used for IP-addressed hops. The exact encoding (extended-link bit, length byte, padding) should be checked in the specification.

### Ownership Models and Multicast Behavior

| Model | Outputs Controlled | Inputs Received | Sends O→T Data | Notes |
| --- | --- | --- | --- | --- |
| Exclusive Owner | Yes | Yes | Yes (real output data) | Only one allowed per output assembly |
| Input Only | No | Yes | Heartbeat only (zero-length or heartbeat assembly) | Uses a dedicated heartbeat assembly instance as consumed connection point |
| Listen Only | No | Yes (shares existing multicast) | None | Requires an owner multicast T→O connection to exist; closes when the owner connection closes |
| Redundant Owner | Yes (one active) | Yes | Yes | Multiple originators may open the same connection; the target arbitrates (feature support varies) |

Key behaviors:

- A Listen Only connection depends on an existing multicast connection; if the owner closes, the Listen Only connection times out or is closed by the target.
- Input Only and Listen Only use standard **heartbeat assembly** connection points that carry no output data.
- When the owner connection times out, the target moves outputs to their fault or idle state; the multicast T→O production may cease or continue depending on device behavior.

### Timing and Supervision

#### Production and Inactivity Timers

| Timer | Location | Purpose |
| --- | --- | --- |
| Transmission trigger timer | Producer | Fires production at each RPI for cyclic connections; for Change of State, sets the heartbeat interval |
| Inactivity/Watchdog timer | Consumer | Reset on each valid received packet; expiry causes Timed Out state |
| Production inhibit timer | Producer | Minimum time between COS productions to limit bandwidth |
| Forward_Open request timer | Originator | Bounds wait for a reply |

For a Change of State connection, the producer sends on data change and at least once per heartbeat. The inhibit time $T_{inh}$ must satisfy:

$$RPI \ge T_{inh}$$

otherwise the target may return extended status 0x011B.

#### Worst-Case Detection Time

The time to detect a lost connection at the consumer is bounded by:

$$T_{detect} \le RPI \times Multiplier$$

and the total fault reaction time also includes output fault action execution and network transit delays. Design the multiplier to tolerate transient jitter but keep detection within the process safety and quality requirements.

#### Timeout Reaction

When a connection times out:

1. The Connection Object enters **Timed Out**.
2. The consuming application object executes its **fault action** (hold last state, go to a configured fault value, or go to zero, depending on the device configuration).
3. The Connection Manager increments the Connection Timeouts counter (attribute 8).
4. The target releases the connection resources (immediately or after a cleanup delay).
5. The originator, upon detecting loss (its own consumer watchdog on T→O data), may attempt to re-open the connection.

### Connection Closure

#### Forward_Close (0x4E)

| Field | Description |
| --- | --- |
| Priority / Time_tick, Time-out_ticks | Timing |
| Connection Serial Number | Triad component |
| Originator Vendor ID | Triad component |
| Originator Serial Number | Triad component |
| Connection Path Size | Words |
| Reserved | Zero |
| Connection Path | Route path to the target (not the application path) |

The Forward_Close path is the **route path** used to reach the target, in contrast to the Forward_Open connection path, which addresses application objects. A mismatch yields extended status 0x0316.

Closing behavior:

- Graceful closure releases resources on every hop.
- For multicast producers, the target may keep producing if Listen Only or other consumers remain, depending on device policy.
- After a lost link, a target may retain stale connection entries until the timeout expires; attempting to re-open with the same triad before then can return 0x0100. Use a fresh Connection Serial Number for each open attempt, or issue a Forward_Close for the stale connection first.

### Network-Specific Mappings

| Aspect | EtherNet/IP | DeviceNet | ControlNet |
| --- | --- | --- | --- |
| Forward_Open delivery | TCP (SendRRData) or UDP UCMM | Explicit message connection or UCMM (Group 3 messages) | Unscheduled messaging |
| Predefined connection set | No | Yes (Group 2 predefined master/slave set: Explicit, Polled, Bit-Strobe, COS/Cyclic) | No |
| I/O transport | UDP port 2222 | CAN frames with CIDs derived from MAC ID and message group | Scheduled slots in the NUT |
| Bandwidth reservation | None at protocol level (network engineering) | Bus bandwidth managed by design | Scheduled bandwidth allocated in the schedule (see status 0x0302 and 0x0305) |
| Multicast | IP multicast | Native (CAN broadcast) | Native (broadcast medium) |

For DeviceNet, the **Predefined Master/Slave Connection Set** allows I/O to start with an Allocate service (Group 2 Only) instead of Forward_Open, which reduces device complexity. UCMM-capable devices support Forward_Open as well. ControlNet connections require the connection to fit in the **network schedule**, which is why schedule signature and bandwidth errors appear.

### Practical Examples

#### Example 1: Building a Forward_Open Payload in Python

```python
import struct

def forward_open(cfg_inst, out_pt, in_pt, rpi_us, o2t_size, t2o_size,
                 conn_serial, vendor_id, orig_serial,
                 timeout_mult_idx=2, key=None):
    # Connection path
    path = b""
    if key:  # (vendor, dev_type, prod_code, major, minor)
        v, dt, pc, maj, mn = key
        path += bytes([0x34, 0x04]) + struct.pack("<HHHBB", v, dt, pc, maj | 0x80, mn)
    path += bytes([0x20, 0x04, 0x24, cfg_inst, 0x2C, out_pt, 0x2C, in_pt])

    # Network connection parameters: point-to-point (10), low priority (00), fixed (0)
    def net_params(size):
        return (0b10 << 13) | (0b00 << 10) | (0 << 9) | (size & 0x1FF)

    body = struct.pack("<BB", 0x0A, 0x0E)             # priority/time_tick, timeout ticks
    body += struct.pack("<II", 0x00000000, 0x00000000)  # O2T / T2O CIDs (target assigns)
    body += struct.pack("<HHI", conn_serial, vendor_id, orig_serial)
    body += struct.pack("<B3x", timeout_mult_idx)
    body += struct.pack("<IH", rpi_us, net_params(o2t_size))
    body += struct.pack("<IH", rpi_us, net_params(t2o_size))
    body += struct.pack("<BB", 0x01, len(path) // 2)   # trigger/class, path size
    body += path

    request_path = bytes([0x20, 0x06, 0x24, 0x01])      # Connection Manager, instance 1
    return bytes([0x54, len(request_path) // 2]) + request_path + body

pkt = forward_open(cfg_inst=0x66, out_pt=0x96, in_pt=0x64,
                   rpi_us=10000, o2t_size=6, t2o_size=4,
                   conn_serial=0x1234, vendor_id=0x0001, orig_serial=0xCAFEBABE,
                   key=(1, 12, 42, 1, 1))
print(pkt.hex(" "))
```

This sketch illustrates the field layout. Details such as the time tick value, Run/Idle header inclusion in the size, and the exact transport trigger byte should be adjusted for the target device and validated against its EDS. Treat the values as illustrative. [Unverified: sample constants]

#### Example 2: Interpreting a Failed Forward_Open Reply

Reply bytes (illustrative):

```plaintext
D4 00 01 01 15 01 ...
```

| Field | Value | Meaning |
| --- | --- | --- |
| Reply service | `D4` | 0x54 + 0x80 |
| Reserved | `00` |  |
| General Status | `01` | Connection failure |
| Additional Status Size | `01` | One word follows |
| Extended Status | `15 01` → 0x0115 | Device type mismatch |

Corrective action: verify the Device Type in the electronic key against the target's Identity Object attribute 2, or choose a Compatible or Disable Keying option per site policy.

#### Example 3: Reading Connection Manager Counters

```python
from pycomm3 import CIPDriver, Services
import struct

names = ["Open Requests", "Open Format Rejects", "Open Resource Rejects",
         "Open Other Rejects", "Close Requests", "Close Format Rejects",
         "Close Other Rejects", "Connection Timeouts"]

with CIPDriver("192.168.1.10") as drv:
    for attr, name in enumerate(names, start=1):
        r = drv.generic_message(service=Services.get_attribute_single,
                                class_code=0x06, instance=1, attribute=attr,
                                connected=False)
        if r:
            print(f"{name}: {struct.unpack('<H', r.value[:2])[0]}")
        else:
            print(f"{name}: error {r.error}")
```

Return value typing in the library depends on the version; the sketch assumes raw bytes and should be adapted. Counters that increment during operation, especially Connection Timeouts and Open Other Rejects, are strong hints about the fault category.

#### Example 4: Forward_Close Path Reminder

To close a connection opened through a backplane slot 2 route:

| Field | Bytes |
| --- | --- |
| Service | `4E` |
| Request path (Connection Manager) | `02 20 06 24 01` (path size 02 words, then segments) |
| Triad and timing | tick, timeout ticks, serial, vendor, originator serial |
| Connection path size | `01` |
| Reserved | `00` |
| Connection path (route) | `01 02` (port 1, slot 2) |

#### Example 5: Wireshark Filters for Connection Analysis

```plaintext
cip.service == 0x54                 Forward_Open request
cip.service == 0xd4                 Forward_Open reply
cip.service == 0x5b                 Large_Forward_Open
cip.service == 0x4e                 Forward_Close
cip.genstat == 0x01                 Connection failure replies
enip.command == 0x6f                SendRRData (unconnected wrapper)
enip.command == 0x70                SendUnitData (connected explicit)
udp.port == 2222                    Implicit I/O after connection is up
```

Field names differ by Wireshark version; verify in Packet Details.

### Resource Planning and Capacity

Devices have finite connection capacity, which is documented in the EDS `[Capacity]` section and the manual.

| Resource | Typical Constraint |
| --- | --- |
| Total CIP connections | Per-device limit (for example, tens to hundreds for controllers, single digits to dozens for simple adapters) |
| I/O connections | Subset of the total, limited by packets per second |
| Explicit (Class 3) connections | Consumed by engineering tools, HMIs, and MSG instructions |
| Packets per second | Aggregate limit across all implicit connections |
| Multicast groups | Limited by switch and device support |

Aggregate packet rate for a device:

$$PPS = \sum_i \frac{1}{RPI_i}\ (\text{per direction, per connection})$$

Compare this against the device's specified packets-per-second capacity. Exceeding it causes extended status 0x0113 or 0x0111, or late and dropped packets during operation. [Inference: exact limits are device specific and must be taken from vendor documentation]

**Key Points**

- Count explicit connections opened by SCADA, HMIs, historians, and engineering tools, since they consume the same connection pool as I/O.
- Set unused polling clients to close their connections rather than hold them open indefinitely.
- Use Large_Forward_Open only where the target supports it; otherwise the target returns a service not supported or invalid size status.

### Security and Safety Considerations

| Topic | Consideration |
| --- | --- |
| CIP Security | On EtherNet/IP, secure connections use TLS for TCP and DTLS for UDP; connection establishment is preceded by authentication, and authorization policies may cause privilege violation (0x0F) responses |
| CIP Safety | Safety connections are opened via a standard Forward_Open whose path targets a Safety Validator (class 0x4A); the safety layer adds its own timing expectations, CRCs, and configuration ownership (SCID/SNN) handling |
| Unauthorized connections | An unprotected device accepts Forward_Open from any originator; use segmentation, allow-lists, and CIP Security to limit exposure |
| Denial of service | Exhausting a device's connection pool with repeated Forward_Open requests can block legitimate connections; monitor Connection Manager reject counters |
| Ownership hijack | A second originator taking a connection after the owner times out can change outputs; enforce network access control and device-level protections |

Safety-specific behaviors (for example, the Safety Validator reaction to a connection fault, timeout, and reset procedures) are governed by the CIP Safety specification and the device's safety manual and are not covered by the general connection rules alone.

### Troubleshooting Methodology

```mermaid
flowchart TD
    A[I/O connection fault] --> B{Forward_Open succeeds?}
    B -- No --> C{Extended status?}
    C -- 0x0114/0x0115/0x0116 --> C1[Fix electronic key or device replacement]
    C -- 0x0117/0x0118 --> C2[Check assembly instances and sizes in EDS]
    C -- 0x0106 --> C3[Find existing owner; close its connection]
    C -- 0x0111 --> C4[Increase RPI or reduce load]
    C -- 0x0113/0x0301 --> C5[Free connections or buffers]
    C -- 0x0100 --> C6[Wait for stale entry to clear or use new serial]
    C -- 0x0311/0x0312/0x0315 --> C7[Correct route path and ports]
    B -- Yes --> D{Connection later times out?}
    D -- Yes --> E[Check jitter, multicast/IGMP, cabling, switch load, RPI vs multiplier]
    D -- No --> F{Data correct?}
    F -- No --> G[Check assembly layout, endianness, size, Run/Idle header]
    F -- Yes --> H[Operating normally]
```

#### Symptom Table

| Symptom | Probable Causes | Actions |
| --- | --- | --- |
| Rejected with 0x0100 after a restart | Stale connection in target from previous session | Wait for timeout; power-cycle target; use a new connection serial number |
| Rejected with 0x0106 | Another originator holds exclusive ownership | Identify the owner (Get_Connection_Owner or vendor tool); use Input Only/Listen Only where appropriate |
| Rejected with 0x0111 | RPI too fast, or below production inhibit time | Raise RPI; check EDS limits |
| Rejected with 0x0113 or 0x0301 | Connection or buffer exhaustion | Reduce clients; check attributes 12 and 13 |
| Rejected with 0x0203 | No reply from a hop or target in the transaction timeout | Verify routing, increase timeout ticks, check load |
| Connection drops periodically | Jitter exceeding RPI times multiplier; packet loss; multicast flooding | Increase multiplier; review QoS; enable IGMP snooping; inspect switch counters |
| Some consumers miss multicast data | IGMP snooping without a querier, TTL of 1 across a router, firewall | Configure a querier, adjust TTL in the TCP/IP Interface Object, use unicast |
| Outputs freeze or go to fault | Consumer watchdog expired | Compare API and RPI, check controller task overrun and scanner load |
| Works on bench, fails after device replacement | Keying too strict or firmware changed assembly layout | Review keying mode, compare identity attributes, confirm EDS version |

**Key Points**

- Start every diagnosis by capturing the Forward_Open exchange and reading the General and Extended Status.
- Correlate Connection Manager counters before and after the fault to see which reject category is increasing.
- Compare RPI, API, and the timeout multiplier when diagnosing intermittent timeouts; a small multiplier with a fast RPI is fragile.
- When investigating multicast, capture at both the originator and the target switch ports.

### Design Guidelines

**Key Points**

- Prefer **Compatible Module** keying for maintainability, and use **Exact Match** where regulatory or validation requirements demand strict identity.
- Use a unique, incrementing Connection Serial Number per open attempt to avoid stale triad collisions.
- Choose RPI according to process requirements, and set the timeout multiplier so detection time meets the fault reaction budget without producing nuisance trips.
- Budget connections and packets per second for every device, including engineering tools and supervisory clients.
- Close explicit connections when finished; do not hold idle Class 3 connections open.
- Define explicit fault actions for every output on connection loss.
- Keep route paths short; each hop adds latency and consumes routing resources.
- Segment networks and, where supported, use CIP Security to control who may open connections.
- Record connection parameters (RPI, API, size, trigger, keying, ownership) in commissioning documentation.

### Conclusion

CIP Connection Management provides the controlled lifecycle for every connected exchange in a CIP system. The Connection Manager Object receives Forward_Open, Large_Forward_Open, Forward_Close, and Unconnected_Send requests; validates electronic keys, paths, sizes, ownership, and RPI; allocates Connection Objects with CIDs and supervision timers; and reports success or a precise extended status on failure. Timeout supervision derived from the RPI and timeout multiplier lets both ends detect loss and execute defined fault actions. Ownership models such as Exclusive Owner, Input Only, and Listen Only shape how multiple originators share a device, while routing through port segments allows connections to span heterogeneous networks. Mastery of the Forward_Open parameters, extended status codes, and Connection Manager counters is the most effective route to commissioning and troubleshooting CIP networks.

**Related Topics**

- Large_Forward_Open and connection sizes above 511 bytes
- Assembly Object design and heartbeat assemblies for Input Only and Listen Only
- EtherNet/IP encapsulation, SendRRData, SendUnitData, and CPF items
- Multicast addressing, IGMP snooping, and QoS for I/O connections
- DeviceNet Predefined Master/Slave Connection Set and Allocate service
- ControlNet scheduling, NUT, and schedule signature
- CIP Safety connection establishment and Safety Validator behavior
- CIP Security TLS/DTLS and connection authorization
- Electronic Data Sheet Connection Manager and Capacity sections
## Application Layer Services


### Overview

The application layer (AL, OSI layer 7) of a fieldbus gives user applications a standard way to exchange process data, read and write device parameters, report events, transfer files and manage connections. It hides the underlying data link, bus arbitration and physical layer. A controller that reads "temperature" from a transmitter calls an AL service, and the AL turns that call into frames that the data link layer carries.

Fieldbus networks usually skip the middle OSI layers (3 to 6) to save latency and device resources, so the AL sits directly on the data link layer (or on UDP/TCP for Ethernet-based variants) and covers presentation tasks such as data encoding as well. In the IEC 61158 series:

- **Part 5 (61158-5-n)** defines the application layer *services* for protocol Type *n*.
- **Part 6 (61158-6-n)** defines the application layer *protocol* (PDU formats, state machines, encoding).

Details, service names and parameter ranges differ by protocol, edition and vendor implementation, so figures below are typical or illustrative unless stated otherwise.

### Terminology Refresher

- **Fieldbus Application Layer (FAL):** the IEC 61158 name for the application layer as a whole, including its services and protocol machines.
- **Application Process (AP):** the part of a device that performs the automation function. It is the user of the AL, for example a function block or a device firmware task.
- **Application Entity (AE):** the communication-facing part of an AP, made up of Application Service Elements (ASEs) and relationship end points.
- **Application Service Element (ASE):** a group of related services that act on a specific type of object. A *Variable ASE* offers read and write, and an *Event ASE* offers alarm reporting.
- **Application Relationship (AR):** a logical communication channel between two or more APs, with fixed characteristics such as direction, timing and reliability. Each endpoint is an **Application Relationship End Point (AREP)**.
- **Service primitives:** *request*, *indication*, *response* and *confirm*, the four abstract interactions used to define a service. A **confirmed** service uses all four, and an **unconfirmed** service uses only request and indication.
- **Object Dictionary (OD):** a table that lists the objects a device exposes (variables, data types, events), each with an index and attributes.
- **Process data:** time-critical data exchanged cyclically, such as I/O values. **Service data:** data exchanged on demand, such as parameters, diagnostics and configuration.

### Position in the Communication Stack

The following diagram shows the FAL structure and where it connects to the underlying layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img">
<title>Fieldbus Application Layer Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fieldbus Application Layer Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="64" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Application Process (AP) / User layer</text>
<text x="380" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Function blocks, device profiles, control program, parameter database</text>
<line x1="380" y1="108" x2="380" y2="130" stroke="#444444" stroke-width="2" />
<polygon points="374,124 386,124 380,134" fill="#444444" />
<rect x="40" y="134" width="680" height="170" rx="8" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="2" />
<text x="380" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Fieldbus Application Layer (FAL): Application Entity</text>
<rect x="60" y="172" width="150" height="56" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="135" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Variable ASE</text>
<text x="135" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Read, Write</text>
<rect x="225" y="172" width="150" height="56" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="300" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Event ASE</text>
<text x="300" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Alarm, Acknowledge</text>
<rect x="390" y="172" width="150" height="56" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="465" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Domain ASE</text>
<text x="465" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Upload, Download</text>
<rect x="555" y="172" width="145" height="56" rx="6" fill="#ffffff" stroke="#1e7a3c" stroke-width="1.5" />
<text x="627" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Management ASE</text>
<text x="627" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Identify, Status</text>
<rect x="60" y="242" width="640" height="48" rx="6" fill="#fff4e5" stroke="#b86e00" stroke-width="1.5" />
<text x="380" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Application Relationship ASE: AREPs and ARs</text>
<text x="380" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Client/server | publisher/subscriber | report distribution | source/sink</text>
<line x1="380" y1="304" x2="380" y2="326" stroke="#444444" stroke-width="2" />
<polygon points="374,320 386,320 380,330" fill="#444444" />
<rect x="40" y="330" width="680" height="52" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="2" />
<text x="380" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Data Link Layer (or UDP/TCP for Ethernet mappings)</text>
<text x="380" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Framing, addressing, medium access, error detection</text>
</svg>

### Application Relationships and Communication Models

An AR defines the rules for a conversation, and each AR type matches a communication model.

| AR model | Pattern | Typical service types | Typical use |
| --- | --- | --- | --- |
| Client/server | One-to-one. A client sends a request, and a server answers. | Confirmed (read, write, start, stop) | Parameter access, diagnostics, configuration |
| Publisher/subscriber (producer/consumer) | One-to-many. A producer sends data once and any number of consumers receive it. | Unconfirmed, usually cyclic | Process variables, I/O data shared by several controllers |
| Report distribution (push) | One-to-many. A source sends event or alarm reports to a group. | Unconfirmed or confirmed | Alarms, trend data |
| Source/sink (broadcast) | One-to-all. Data is pushed with no receiver state. | Unconfirmed | Time distribution, global commands |

**Connection-oriented versus connectionless.** Some ARs must be established before use (an *initiate* handshake, a *Forward_Open* in CIP, a connection request in PROFINET). Others are pre-defined at configuration time or are connectionless. Connected ARs can carry watchdog timers, sequence counters and reserved resources, which makes failures detectable.

**Cyclic versus acyclic.**

- **Cyclic exchange** repeats at a configured interval and carries process data. It needs no per-message request overhead when it is a producer/consumer exchange.
- **Acyclic exchange** is triggered by an event or by the application, and carries parameters, diagnostics and alarms. It shares bandwidth with cyclic traffic, usually in a window reserved for it by the data link layer.

**Implicit versus explicit messaging** (CIP terminology): *implicit* messages carry only data, and the meaning of the data is fixed when the connection is set up. *Explicit* messages carry service and address information in every message, so they are self-describing but add overhead.

The following sequence diagrams show the two main service patterns.

```mermaid
sequenceDiagram
    participant C as Client AP
    participant CE as Client AL
    participant SE as Server AL
    participant S as Server AP
    C->>CE: Read.request (object id)
    CE->>SE: Read request PDU
    SE->>S: Read.indication
    S->>SE: Read.response (value)
    SE->>CE: Read response PDU
    CE->>C: Read.confirm (value or error)
```

```mermaid
sequenceDiagram
    participant P as Producer AP
    participant PL as Producer AL
    participant N as Network
    participant C1 as Consumer 1 AL
    participant C2 as Consumer 2 AL
    P->>PL: Publish.request (value)
    PL->>N: Cyclic data PDU (multicast)
    N->>C1: Data PDU
    N->>C2: Data PDU
    C1->>C1: Publish.indication to AP
    C2->>C2: Publish.indication to AP
    Note over C1,C2: No confirmation. Loss is detected by a watchdog.
```

### Service Categories

Fieldbus application layers define services in groups. Names vary across technologies, but the functional groups recur.

| Category | Purpose | Representative services |
| --- | --- | --- |
| Context management | Establish, maintain and release a relationship | Initiate, Conclude, Abort, Connection open and close |
| Variable access | Read and write named or indexed variables | Read, Write, Information Report, Get Attributes |
| Event management | Report and acknowledge alarms and events | Event Notification, Acknowledge, Alarm Summary |
| Domain management | Move large data blocks (firmware, configuration, recipes) | Initiate Download, Download Segment, Upload Segment |
| Program invocation | Control programs running in a device | Create, Start, Stop, Resume, Reset |
| Object dictionary access | Discover what a device offers | Get OD, Identify, Get Object Description |
| Time services | Distribute and synchronize time | Time Distribution, clock synchronization |
| Network and device management | Configure addresses and states | Set Address, Reset, Get Status, Identify |

### Heritage: MMS and the Variable Access Model

Many fieldbus FALs descend from or resemble the **Manufacturing Message Specification (ISO 9506, MMS)**, which defined a *Virtual Manufacturing Device (VMD)* containing named variables, domains, programs, events and journals. Fieldbus Message Specification (FMS) in PROFIBUS and FOUNDATION Fieldbus follows this model in simplified form. Each object is described in an **Object Dictionary** (an index plus type, size and access rights), and confirmed services access it by index or name.

### Addressing and Object Models Across Families

The same logical idea (find a value in a device) is expressed differently in each technology.

| Technology | Addressing scheme | Example address |
| --- | --- | --- |
| CIP (DeviceNet, ControlNet, EtherNet/IP) | Class / instance / attribute | Identity object (class 0x01), instance 1, attribute 7 |
| PROFIBUS DP-V1 | Slot / index | Slot 1, index 47 |
| PROFINET IO | API / slot / subslot / index | Read record data for slot 1, subslot 1, index 0xAFF0 |
| CANopen | Object dictionary index / sub-index | 0x1000:00 (device type) |
| FOUNDATION Fieldbus | Object dictionary index within a VFD | Block parameter index |
| Modbus | Register or coil address | Holding register 40001 (address 0) |
| HART | Command number, plus device address | Command 0 (identify), command 1 (primary variable) |

### Representative Application Layers in Detail

#### CIP Object Model and Services (CPF 2)

CIP represents every device as a collection of **objects**. Each object belongs to a **class**, has one or more **instances**, and each instance has **attributes** and exposes **services**.

**Common services (service codes):**

| Code | Service |
| --- | --- |
| 0x01 | Get_Attributes_All |
| 0x02 | Set_Attributes_All |
| 0x05 | Reset |
| 0x0E | Get_Attribute_Single |
| 0x10 | Set_Attribute_Single |
| 0x4E | Forward_Close |
| 0x52 | Unconnected_Send |
| 0x54 | Forward_Open |

**Standard objects (class codes):** Identity (0x01), Message Router (0x02), DeviceNet (0x03), Assembly (0x04), Connection (0x05), Connection Manager (0x06).

**Connection management.** A *Forward_Open* request through the Connection Manager sets up an I/O (implicit) connection. It carries the requested packet interval (RPI) for each direction, the connection type, the transport class and the connection path. A reply carries the connection identifiers.

**Connection timeout.** The consumer drops a connection when no data arrives within the timeout. It is computed from the RPI and a *timeout multiplier* $m$ (values 0 to 7 select multipliers of 4 up to 512):

$$T_{timeout} = RPI \times 2^{m+2}$$

For $RPI = 10\ \text{ms}$ and $m = 2$:

$$T_{timeout} = 10 \times 2^{4} = 160\ \text{ms}$$

**Example: explicit message to read the product name.** The request is *Get_Attribute_Single* for class 0x01, instance 1, attribute 7:

| Bytes | Meaning |
| --- | --- |
| `0E` | Service: Get_Attribute_Single |
| `03` | Request path size in 16-bit words |
| `20 01` | Class segment (8-bit format), class 0x01 |
| `24 01` | Instance segment (8-bit format), instance 1 |
| `30 07` | Attribute segment (8-bit format), attribute 7 |

A successful reply for a product name of "Demo" has the form `8E 00 00 00 04 44 65 6D 6F`. The reply service code has bit 7 set (`0x0E | 0x80 = 0x8E`), followed by a reserved byte, the general status (`00` is success), the additional status size, and the data. A SHORT_STRING data item is a length byte followed by the characters.

```python
def cip_path(cls, inst, attr):
    return bytes([0x20, cls, 0x24, inst, 0x30, attr])

def cip_get_attribute_single(cls, inst, attr):
    path = cip_path(cls, inst, attr)
    return bytes([0x0E, len(path) // 2]) + path

def parse_reply(msg):
    svc, _rsv, status, ext_size = msg[0], msg[1], msg[2], msg[3]
    ok = bool(svc & 0x80) and status == 0
    data = msg[4 + 2 * ext_size:]
    return ok, data

req = cip_get_attribute_single(0x01, 1, 7)
print(req.hex(" "))
reply = bytes.fromhex("8E00000004 44656D6F".replace(" ", ""))
ok, data = parse_reply(reply)
name = data[1:1 + data[0]].decode("ascii")
print(ok, name)
```

**Output**

```text
0e 03 20 01 24 01 30 07
True Demo
```

#### PROFIBUS DP-V1 Acyclic Services (CPF 3)

PROFIBUS DP uses fast cyclic exchange of I/O data (with the master polling each slave). **DP-V1** adds acyclic services on top of the same data link, so parameters and diagnostics can be accessed while cyclic traffic continues.

- **MSAC_C1:** acyclic services between the class 1 master (the one running the cyclic exchange) and a slave, with *Read* and *Write* by slot and index, and *Alarm* with *Alarm Acknowledge*.
- **MSAC_C2:** acyclic services for a class 2 master (an engineering or diagnostic tool) with *Initiate*, *Abort*, *Read*, *Write* and *Data Transport*.
- **Alarms:** a slave raises an alarm through the cyclic diagnostic mechanism, and the master retrieves details and acknowledges with an acyclic service.

Data is addressed by *slot number* and *index* and read or written as a record of up to a device-specific length. Behavior and limits are vendor and profile dependent.

#### PROFINET IO Acyclic Services (CPF 3)

PROFINET IO uses an *Application Relationship* between an IO Controller and an IO Device, with *Communication Relationships* inside it. Cyclic RT data runs on Ethernet frames, and acyclic **Record Data** read and write services (carried over DCE/RPC on UDP) access parameters by API, slot, subslot and index. Alarm and diagnosis use their own channel.

#### CANopen SDO and PDO (CAN-based)

CANopen (EN 50325-4) is a widely used CAN application layer that illustrates the process-data and service-data split clearly:

- **PDO (Process Data Object):** a short real-time message of up to 8 bytes mapped to specific dictionary entries. It is produced on events, on SYNC or cyclically, and consumed without a handshake.
- **SDO (Service Data Object):** a confirmed client/server transfer to read or write any dictionary entry. A request uses the COB-ID `0x600 + node ID` and the response uses `0x580 + node ID`.

**Example: upload the device type (object 0x1000, sub-index 0) from node 5.**

| Direction | COB-ID | Data bytes | Meaning |
| --- | --- | --- | --- |
| Request | `0x605` | `40 00 10 00 00 00 00 00` | Upload request: command `0x40`, index `0x1000` (little-endian), sub-index 0 |
| Response | `0x585` | `43 00 10 00 91 01 0F 00` | Expedited upload, 4 data bytes: `0x43`, same index, value `0x000F0191` |

The command byte in an expedited upload response encodes how many data bytes are valid: `0x4F` for 1 byte, `0x4B` for 2 bytes and `0x43` for 4 bytes. An error returns an abort frame whose command byte is `0x80`, followed by a 32-bit abort code. Values larger than 4 bytes use a segmented transfer with toggle bits.

#### FOUNDATION Fieldbus (CPF 1)

FOUNDATION Fieldbus H1 provides a **user application layer** built on function blocks, plus the **Fieldbus Message Specification (FMS)** and **Fieldbus Access Sublayer (FAS)**. The FAS defines **Virtual Communication Relationships (VCRs)** of three types:

| VCR type | Model | Used for |
| --- | --- | --- |
| Client/server | Confirmed one-to-one | Read and write of parameters, configuration, downloads |
| Report distribution | Queued, unconfirmed or confirmed | Alarms and event notifications |
| Publisher/subscriber | Buffered one-to-many | Cyclic transfer of function-block outputs and inputs |

FMS services include *Read*, *Write*, *Information Report*, *Event Notification*, *Get OD*, and context services (*Initiate*, *Abort*). Function blocks (analog input, PID, analog output) exchange their linked parameters through publisher/subscriber VCRs on the schedule held by the link-active scheduler.

#### HART Command Set (CPF 9)

HART is a master/slave protocol whose application layer is a **command set** rather than a general object model. Commands are numbered, and each has a defined request and response format.

| Class | Examples |
| --- | --- |
| Universal | Command 0 (read unique identifier), command 1 (read primary variable), command 3 (read dynamic variables and loop current) |
| Common practice | Optional, widely supported commands (for example, set damping) |
| Device specific | Vendor-defined, described in a Device Description file |

Response messages carry two status bytes (a communication error or response code, and a device status), which let the master detect problems with every exchange.

#### Modbus Application Protocol

Modbus defines a simple **protocol data unit (PDU)** of a function code and data, independent of the underlying transport (serial RTU or ASCII, or TCP). Over TCP the PDU is prefixed with the **MBAP header**.

| Function code | Service |
| --- | --- |
| `0x01` | Read Coils |
| `0x02` | Read Discrete Inputs |
| `0x03` | Read Holding Registers |
| `0x04` | Read Input Registers |
| `0x05` | Write Single Coil |
| `0x06` | Write Single Register |
| `0x0F` | Write Multiple Coils |
| `0x10` | Write Multiple Registers |

An exception response sets the high bit of the function code (`FC | 0x80`) and carries one exception code, for example `01` (illegal function), `02` (illegal data address) or `03` (illegal data value).

**MBAP header fields (Modbus TCP):** transaction identifier (2 bytes), protocol identifier (2 bytes, 0 for Modbus), length (2 bytes, the number of following bytes), and unit identifier (1 byte).

**Example: read two holding registers from address 0 of unit 1.**

```python
import struct

def build_read_holding(tid, unit, start, qty):
    pdu = struct.pack(">BHH", 0x03, start, qty)
    mbap = struct.pack(">HHHB", tid, 0, len(pdu) + 1, unit)
    return mbap + pdu

def parse_response(adu):
    tid, _pid, _length, _unit = struct.unpack(">HHHB", adu[:7])
    fc = adu[7]
    if fc & 0x80:
        return {"tid": tid, "error": True,
                "function": fc & 0x7F, "exception": adu[8]}
    if fc == 0x03:
        count = adu[8]
        regs = struct.unpack(">" + "H" * (count // 2), adu[9:9 + count])
        return {"tid": tid, "error": False, "registers": list(regs)}
    raise ValueError(f"unsupported function 0x{fc:02X}")

req = build_read_holding(1, 1, 0, 2)
print(req.hex(" "))

ok = bytes.fromhex("000100000007010304" "00FA01F4")
print(parse_response(ok))

exc = bytes.fromhex("000200000003018302")
print(parse_response(exc))
```

**Output**

```text
00 01 00 00 00 06 01 03 00 00 00 02
{'tid': 1, 'error': False, 'registers': [250, 500]}
{'tid': 2, 'error': True, 'function': 3, 'exception': 2}
```

The length field is 6 in the request because it counts the unit identifier (1 byte) plus the 5-byte PDU. In the successful response, the byte count is 4 for two 16-bit registers, giving the values 250 (`0x00FA`) and 500 (`0x01F4`).

### Data Encoding and Byte Order

The AL is also responsible for how values are represented on the wire. Mismatches here cause subtle faults.

| Technology | Byte order of multi-byte values (typical) |
| --- | --- |
| CIP, CANopen | Little-endian |
| PROFIBUS, PROFINET, Modbus | Big-endian (network order) |
| FOUNDATION Fieldbus | Big-endian |
| HART | Big-endian, with IEEE 754 floats for process values |

Other encoding questions include data type definitions (BOOLEAN, INTEGER8 to INTEGER64, FLOAT32, STRING, structured types), alignment, status bytes attached to values (for example, FF and PROFIBUS PA carry a *quality* byte with each process value), and scaling and engineering units. Modbus does not define a standard for 32-bit values or floats, so word order is vendor specific and must be verified per device.

### Timing, Reliability and Error Handling

- **Time-outs and retries:** a confirmed service starts a timer when the request is sent. If no response arrives, the AL retries a limited number of times and then reports an error to the AP. The time-out must exceed the worst-case response time, which includes bus delays, queuing and the responder's processing time.
- **Watchdogs on cyclic exchanges:** consumers monitor the arrival of cyclic data. Missing updates beyond a configured number of cycles put the consumer into a safe state (for example, outputs set to defined substitute values).
- **Status and quality information:** a good AL separates *communication errors* (no response) from *application errors* (a response saying the request failed).
- **Negative responses:** services return standard error classes and codes (object does not exist, access denied, type mismatch, service not supported). Handling them correctly is part of robust integration.
- **Sequencing and duplicate suppression:** the AL or DLL numbers requests so a repeated request is not executed twice.

### Practical Integration Guidelines

1. **Identify the AR types required.** Use publisher/subscriber or cyclic I/O for process data, and client/server for configuration and diagnostics.
2. **Size the cyclic data carefully.** Keep the cyclic payload small and move rarely changing data to acyclic services.
3. **Use the device description file.** The DD, GSD/GSDML, EDS, ESI or XDD file tells the engineering tool which objects, services and data types a device supports.
4. **Verify access rights.** Many parameters are read-only or writable only in certain device states.
5. **Check byte order and word order** whenever mapping values between devices of different families.
6. **Handle alarms and diagnostics separately** from process data. Acknowledge them explicitly where the protocol requires it.
7. **Budget acyclic bandwidth.** Heavy acyclic traffic (for example, mass parameter reads) can lengthen cycle times on bus-based networks.

### Common Pitfalls

- **Treating Modbus registers as typed:** Modbus carries only 16-bit words, so scaling, signedness and multi-register types must be agreed out of band.
- **Mixing up zero-based and one-based addressing:** documentation often lists "40001" while the PDU carries address 0.
- **Ignoring the timeout multiplier:** a connection with a small RPI and a small multiplier drops during brief congestion.
- **Assuming service support:** optional services may be absent in a device, and the device returns a "service not supported" error.
- **Overloading acyclic services:** continuous polling of parameters through acyclic reads can starve other traffic.
- **Byte-order errors:** reading a little-endian value as big-endian gives a plausible but wrong number.
- **Unbounded retries:** automatic retries without limits or back-off can multiply load during a fault.

**Key Points**

- The fieldbus application layer exposes services such as read, write, event reporting, domain transfer, program control and management, defined in IEC 61158 Part 5 (services) and Part 6 (protocol).
- Application relationships (client/server, publisher/subscriber, report distribution, source/sink) set the communication model, and each is built from AREPs.
- Confirmed services use request, indication, response and confirm. Unconfirmed services use only request and indication.
- Process data is exchanged cyclically with little overhead, and service data is exchanged acyclically on demand.
- Each family uses its own addressing: class/instance/attribute (CIP), slot/index (PROFIBUS, PROFINET), index/sub-index (CANopen), and register or function code (Modbus).
- Connection time-outs ($T_{timeout} = RPI \times 2^{m+2}$ in CIP) and watchdogs detect failed producers.
- Byte order, data types and quality information are part of the AL and are frequent sources of integration faults.

**Related Topics**

- IEC 61158-5 and 61158-6 service and protocol definitions
- Fieldbus Message Specification and MMS object models
- CIP connection management and I/O assemblies
- PROFIBUS DP-V1 and PROFINET IO record data
- CANopen object dictionary, PDO mapping and SDO transfer
- FOUNDATION Fieldbus function blocks and VCR configuration
- Device description technologies (EDDL, FDI, GSDML, EDS, ESI)
- OPC UA information models and field-level mappings
- Alarm management and diagnostic services
- Functional safety layers on top of the application layer
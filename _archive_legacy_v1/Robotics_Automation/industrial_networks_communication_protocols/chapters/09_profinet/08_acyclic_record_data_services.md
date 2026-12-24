## Acyclic Record Data Services


### Overview

PROFINET IO separates traffic into **cyclic** exchange of process data and **acyclic** exchange of data that is needed only on demand. Acyclic **record data services** let an IO-Controller or IO-Supervisor read and write named data records inside an IO-Device: parameters, diagnosis, identification and maintenance (I&M) data, and profile-specific structures. They run over **DCE/RPC on UDP/IP**, not over the Layer 2 real-time channel, and therefore use the device's IP address. The services are defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI).

**Key Points**

- Record data is addressed by the tuple **API, Slot, Subslot, Index**, together with the **AR UUID** of the Application Relationship over which the request is made.
- The main services are **Read**, **Write**, and the multi-record variants **Read Implicit**, **Write Multiple**, and **Read Query** [Unverified] support for the optional variants is device-dependent.
- Record data is transported over **DCE/RPC (connectionless, UDP)**. The IO-Device listens on a UDP port assigned dynamically or through the endpoint mapper (well known port 34964 is commonly used for the device's RPC endpoint) [Unverified] verify against the specification and device documentation.
- Acyclic access is non-deterministic. Response times depend on the device's processing load and the network, and should not be used for control-relevant data.
- Both the controller (during startup and runtime) and a supervisor (through an IOSAR or an implicit access) can use these services.

### Position in the Protocol Stack

```mermaid
flowchart TD
    A[Application: parameters, diagnosis, I&M, profile records] --> B[PROFINET IO record services: Read, Write, Control, Connect, Release]
    B --> C[DCE/RPC connectionless protocol]
    C --> D[UDP]
    D --> E[IP]
    E --> F[Ethernet Layer 2]
```

| Aspect | Cyclic RT data | Acyclic record data |
| --- | --- | --- |
| Transport | Layer 2, Ethertype `0x8892` | DCE/RPC over UDP/IP |
| Timing | Fixed update time, watchdog | On demand, no guaranteed time |
| Addressing | Frame ID and fixed offsets | API, slot, subslot, index |
| Typical content | Process inputs and outputs | Parameters, diagnosis, identification |
| Requires IP address | No | Yes |

### RPC Services Used by PROFINET IO

PROFINET IO defines a small set of RPC operations on the device interface (and a smaller one on the controller interface).

| Operation | Direction | Purpose |
| --- | --- | --- |
| **Connect** | Controller or supervisor to device | Establish an AR with IO CRs, Alarm CR, and expected configuration |
| **Release** | Either direction | Terminate an AR |
| **Read** | Controller or supervisor to device | Read a record |
| **Write** | Controller or supervisor to device | Write a record |
| **Control** | Both directions | Parameter End, Application Ready, and related handshakes |
| **Read Implicit** | Any authorised station to device | Read a record without an established AR (for example I&M or diagnosis for tools) |

[Unverified] The exact names of operations and their numbering (opnum values) should be confirmed against the specification edition in use.

### Addressing and Index Ranges

Each record is identified by an **index**, whose meaning depends on its range and on the scope of the addressed object.

| Index range | Use |
| --- | --- |
| `0x0000` to `0x7FFF` | Manufacturer-specific records, defined by the device vendor |
| `0x8000` to `0x8FFF` | Standardised records with **subslot** scope |
| `0x9000` to `0x9FFF` | Standardised records with **slot** scope [Unverified] |
| `0xA000` to `0xAFFF` | Standardised records with **API** scope [Unverified] |
| `0xB000` to `0xBFFF` | Standardised records with **device** scope [Unverified] |
| `0xC000` to `0xEFFF` | Profile-specific records (defined by application profiles) |
| `0xF000` to `0xFFFF` | Standardised records with device or API scope (for example diagnosis) [Unverified] |

[Unverified] The scope boundaries above are summarised from commonly cited conventions and differ between sources and editions. Use the current PI specification tables for the exact partitioning.

#### Commonly Used Standard Records

| Index | Content | Scope |
| --- | --- | --- |
| `0x8000` | Expected identification data | Subslot |
| `0x8001` | Real identification data | Subslot |
| `0x800A` | Diagnosis (channel, extended channel, qualified channel) | Subslot |
| `0x8028` | Input data record (read current input values) | Subslot |
| `0x8029` | Output data record (read current output values) | Subslot |
| `0x8030` | I&M0 filter data | Subslot [Unverified] |
| `0xAFF0` | I&M0 | Subslot |
| `0xAFF1` | I&M1 (tag function, tag location) | Subslot |
| `0xAFF2` | I&M2 (installation date) | Subslot |
| `0xAFF3` | I&M3 (descriptor) | Subslot |
| `0xAFF4` | I&M4 (signature) | Subslot |
| `0xF000` | RealIdentificationData for API [Unverified] | API |
| `0xF00A` | Diagnosis for the whole device [Unverified] | Device |
| `0xF80C` | Diagnosis, maintenance, and qualified data for device [Unverified] | Device |

[Unverified] Index values in the table are commonly documented but should be checked against the specification before use in a device or tool implementation.

### Request and Response Structure

A record data request is carried in the RPC payload as a set of **blocks**. Each block begins with a header containing a **Block Type**, **Block Length**, and **Block Version High and Low**.

#### Read Request

| Block | Content |
| --- | --- |
| **IODReadReqHeader** | Sequence number, AR UUID, API, Slot, Subslot, Index, Record Data Length (maximum bytes expected), Target AR UUID |
| **RS block (optional)** | Additional selectors for certain read types |

#### Read Response

| Block | Content |
| --- | --- |
| **IODReadResHeader** | Same addressing fields as the request, the actual record data length, and additional value fields |
| **Record Data** | The requested bytes, whose structure depends on the index |

#### Write Request

| Block | Content |
| --- | --- |
| **IODWriteReqHeader** | Sequence number, AR UUID, API, Slot, Subslot, Index, Record Data Length |
| **Record Data** | Bytes to write |

#### Write Response

| Block | Content |
| --- | --- |
| **IODWriteResHeader** | Echo of addressing fields, actual data length written, and additional value fields |

Every response also carries a **PNIO status** made up of `ErrorCode`, `ErrorDecode`, `ErrorCode1`, and `ErrorCode2`. A status of zero indicates success.

### Read and Write Sequence

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: RPC Request: Write (AR UUID, API 0, Slot 3, Subslot 1, Index 0x0010, data)
    D->>D: Validate address, index, length, state
    D-->>C: RPC Response: Write result (PNIO status OK, length written)
    C->>D: RPC Request: Read (AR UUID, API 0, Slot 3, Subslot 1, Index 0x0010, max length)
    D-->>C: RPC Response: Read result (PNIO status OK, record data)
```

### Use During Connection Establishment

Record writes are part of the startup sequence. After the Connect response, the controller writes the parameters for every submodule that requires them, then signals the end of parameterisation.

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: Connect Request
    D-->>C: Connect Response (Module Diff Block)
    loop For each submodule needing parameters
        C->>D: Write Request (parameter record)
        D-->>C: Write Response
    end
    C->>D: Control Request (Parameter End)
    D-->>C: Control Response
    D->>C: Control Request (Application Ready)
    C-->>D: Control Response
    Note over C,D: Cyclic data exchange begins
```

**Key Points**

- Parameter records are described in the GSDML file (as record data objects with index, length, and data items). Engineering tools generate the write requests from the project.
- Parameter writes belong to the parameterisation phase. Devices may reject writes at other times or in other states.
- After a **plug** or **return of submodule** alarm, the controller repeats the parameter write sequence for the affected submodule.

### Runtime Usage

| Use case | Typical records | Notes |
| --- | --- | --- |
| **Read diagnosis** | Diagnosis indices (for example `0x800A`, `0xF00A`) | After an alarm, and after each connection establishment |
| **Read or write I&M data** | `0xAFF0` to `0xAFF4` | Asset management, tag assignment by tools |
| **Change parameters at runtime** | Vendor or profile indices | Recipe changes, tool commissioning, drive parameters |
| **Read live input or output values** | `0x8028`, `0x8029` | Diagnostics and commissioning, not for control loops |
| **Read port and interface data** | Interface and port submodule records | Link state, peer information, statistics |
| **Profile parameter access** | Profile-defined indices (for example the PROFIdrive parameter channel) | Uses profile records over the same services |

### Read Implicit

**Read Implicit** allows a station to read a record without an established AR, for example an engineering tool reading I&M0 or diagnosis data from a device that is connected to another controller.

- The request is directed to the device's RPC endpoint with the **implicit AR** (an all-zero AR UUID in many implementations) [Unverified].
- Devices support it for a defined set of standard records, and they may reject other indices.
- It is subject to device resource limits, since it consumes an RPC session without a full AR.

### Multiple Records: Write Multiple and Read Query

| Service | Purpose |
| --- | --- |
| **Write Multiple** | Sends several record writes in a single request, reducing round trips during parameterisation and speeding up startup |
| **Read Query** | Reads several records with one request using a query structure, or reads a subset selected by filters [Unverified] |

[Unverified] Both are optional, and support is declared in the device's GSDML file or discovered from device capabilities.

### Fragmentation and Size Limits

- A UDP datagram must fit in the network's MTU unless IP fragmentation is used. PROFINET RPC supports **RPC-level fragmentation** so that larger records can be transferred over several fragments with acknowledgement.
- The requester states the maximum record length it can accept in the Read request, and the device truncates or returns an error if the data is longer.
- Maximum record size is device-specific. Large records (for example full diagnosis dumps) may need fragmentation.

**Example**

A device returns a diagnosis record of 3000 bytes. With a typical Ethernet MTU of 1500 bytes, the IP payload available for UDP is at most 1480 bytes, and the RPC header and PROFINET block headers further reduce the room for record data. The transfer therefore uses several RPC fragments, each acknowledged by the receiver before the next is sent [Inference] the exact fragment size depends on the implementation.

### Error Handling

Errors are reported in the PNIO status of the response.

| Field | Meaning |
| --- | --- |
| **ErrorCode** | Class of error, for example `0xDE` for a Read error and `0xDF` for a Write error [Unverified] |
| **ErrorDecode** | Decoding table to use, such as PNIORW for record read and write |
| **ErrorCode1** | Error class: application, access, resource, and similar categories |
| **ErrorCode2** | Specific reason within the class |

**Frequently observed causes**

| Situation | Typical reason |
| --- | --- |
| Invalid index or address | Index not implemented, or slot and subslot not plugged |
| Access denied | Write to a read-only record, or write not permitted in the current state |
| Invalid length | Record data length differs from the expected size |
| Invalid parameter value | Value outside the permitted range, rejected by the device |
| Resource busy | Device is processing another request, retry later |
| State conflict | For example, parameter write attempted while the device is in an unsuitable state |
| Timeout | No response within the RPC timeout, network or device overload |

[Unverified] Exact numeric error code combinations are documented in the specification tables and vary between services. Use the engineering tool or a protocol analyser to decode them.

### Example: Reading I&M0 (Pseudo-Code)

```python
# Conceptual illustration only. Not tied to a specific library.
def read_im0(rpc, ar_uuid, api=0, slot=0, subslot=1):
    request = build_read_request(
        ar_uuid=ar_uuid,
        api=api, slot=slot, subslot=subslot,
        index=0xAFF0,
        max_length=256,
    )
    response = rpc.call(opnum="Read", payload=request)
    status = parse_pnio_status(response)
    if status != 0:
        raise RecordError(status)
    return parse_im0(response.record_data)

info = read_im0(rpc, ar_uuid, slot=0, subslot=1)
print(info)
```

**Output (illustrative)**

```plaintext
Vendor ID: 0x002A
Order ID: "IO-8DI-8DO"
Serial number: "SN0012345"
Hardware revision: 1
Software revision: V1.2.3
Profile ID: 0x0000
Supported I&M records: I&M1 to I&M3
```

### Example: Writing a Parameter Record

Suppose a device defines vendor record index `0x0010` on slot 3, subslot 1, containing 4 bytes: a filter time (16 bit) and a mode (8 bit) plus one reserved byte.

$$L_{record} = 2 + 1 + 1 = 4\ \text{bytes}$$

```plaintext
Write Request:
  API 0, Slot 3, Subslot 1, Index 0x0010, Length 4
  Data: 00 64 02 00   (filter time = 100, mode = 2, reserved = 0)

Write Response:
  PNIO status: OK, Length written: 4
```

**Note:** Byte order in PROFINET records follows the definitions of each record. Standard PROFINET blocks use network byte order (big endian) for multi-byte fields, but vendor-specific records may use a different convention, so consult the GSDML and the device manual.

### Timing Considerations

Acyclic access time is the sum of network round trip, RPC processing, and device-internal handling, and it is not bounded by the standard.

$$T_{acyclic} = T_{network} + T_{RPC} + T_{device}$$

For a large record with $n$ RPC fragments, each acknowledged before the next is sent, the network part grows approximately with the number of fragments:

$$T_{network} \approx n \cdot RTT$$

**Example:** With $n = 3$ and a round trip time $RTT = 2\ ms$, the transfer needs about $6\ ms$ of network time, before device processing. [Inference] Many devices process acyclic requests at low priority, so values in the range of tens of milliseconds are common and can vary widely under load.

**Key Points**

- Do not use acyclic services for time-critical control data.
- Limit polling rates. Frequent reads of large records consume device CPU and can impair cyclic performance in devices with limited resources.
- Use alarms to detect changes, and read records only when needed.

### Security Considerations

- Record data services can change device parameters, so unauthenticated write access is a risk. Protection depends on network segmentation and on device features such as access restrictions or write protection [Unverified] PI security classes define additional measures, with availability depending on specification version.
- Read Implicit and supervisor access should be limited to trusted engineering stations.
- Restrict UDP access to the device RPC port at zone boundaries, following IEC 62443 practice.

### Troubleshooting

| Symptom | Probable cause | Action |
| --- | --- | --- |
| Write rejected with invalid index | Index not supported, or wrong slot and subslot | Check GSDML record definitions and the plugged configuration |
| Write rejected during startup | Sent in wrong phase, or parameters out of range | Verify sequence and value limits in the GSDML |
| Read returns shorter data than expected | Maximum length in the request too small, or device returns less | Increase the requested length, and check record definition |
| Timeouts on reads or writes | Network problems, device overloaded, firewall blocking UDP | Check connectivity, RPC port, and device load |
| Read works with one tool but not another | Different AR context (implicit versus explicit) or access rights | Compare how each tool addresses the device |
| Parameters lost after power cycle | Device does not store the record permanently | The controller must rewrite parameters at each startup, or the device needs a stored-parameter option |
| Sporadic failures under heavy load | Acyclic requests starved by cyclic processing | Reduce polling, use larger intervals, and check device limits |

**Tools**

- **Wireshark** with the PROFINET dissector (filters such as `pn_io`) shows RPC requests, responses, and PNIO status.
- **Engineering tool online access** reads and writes records directly and decodes standard records.
- **Vendor configuration tools** (often FDT/DTM or web based) present device parameters using record access.

**Behaviour may vary** by device firmware, controller platform, and specification edition. Consult the device manual, GSDML file, and PI documents.

### Common Pitfalls

- **Using acyclic services for real-time needs:** timing is not guaranteed, so use cyclic data or IRT for time-critical values.
- **Assuming standard byte order for vendor records:** the record definition, not the protocol, decides the encoding.
- **Not checking PNIO status:** a write that returned an error must not be treated as applied.
- **Parameter loss after restart:** relying on runtime writes without storing them in the controller project or device.
- **Excessive polling:** frequent reads of large diagnosis or I&M records load the device.
- **Firewalls blocking UDP:** engineering tools then reach devices by DCP but cannot read records.
- **Index confusion between scopes:** the same numeric index has different meaning depending on whether the address targets a subslot, slot, API, or device.

### Conclusion

Acyclic record data services provide the on-demand channel of PROFINET IO. Built on DCE/RPC over UDP/IP, they let controllers and supervisors read and write records addressed by API, slot, subslot, and index, covering parameterisation at startup, diagnosis retrieval after alarms, identification and maintenance data, and profile-specific parameter access. Their flexibility comes at the price of non-deterministic timing, so they complement rather than replace cyclic communication, and they call for careful error handling, rate limiting, and access control.

**Related Topics**

- DCE/RPC in PROFINET: Connect, Release, Control, Read, and Write
- GSDML record data object definitions
- Identification and Maintenance (I&M) records
- Diagnosis records and alarm handling
- Read Implicit and supervisor access
- PROFIdrive parameter channel over record data
- PROFINET security classes and IEC 62443
- Wireshark analysis of PROFINET RPC traffic
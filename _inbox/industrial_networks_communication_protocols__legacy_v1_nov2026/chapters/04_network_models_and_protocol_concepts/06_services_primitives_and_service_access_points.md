## Services, Primitives, and Service Access Points

### Overview

A layered communication architecture divides a network stack into layers. Each layer **offers a service** to the layer above and **uses the service** of the layer below. Three abstractions describe how adjacent layers interact:

- **Service**: the set of operations a layer makes available to its users. It defines *what* the layer does, not *how*.
- **Service primitive**: an abstract, implementation-independent interaction event across a layer boundary (for example `DATA.request`).
- **Service Access Point (SAP)**: the conceptual interface point where a service user accesses a service provider. Each SAP has an address, so the provider can tell users apart.

Industrial networks (fieldbuses such as PROFIBUS, Industrial Ethernet such as PROFINET, EtherNet/IP and EtherCAT, and device protocols such as Modbus and CANopen) are specified with this vocabulary. Standards like IEC 61158 separate *service definitions* from *protocol specifications* so that different implementations can interoperate and be conformance-tested.

**Key Points**

- A service is a contract between adjacent layers. A protocol is the rule set between *peer* entities in the same layer. A service is realized by a protocol plus the services of the layer below.
- Four primitive types exist: **request**, **indication**, **response**, **confirm**.
- A SAP is where a service is accessed, and its address selects which user or function is addressed. Real-world analogues are EtherType values, LLC SAPs, TCP/UDP ports, PROFIBUS SAPs and CAN COB-IDs.
- Primitives are abstract. Implementations realize them as function calls, messages, queue entries, mailbox writes or sockets.

---

### Layered Service Model

#### Terminology

| Term | Definition |
| --- | --- |
| **Entity** | An active element within a layer (a protocol-machine instance) that implements part of a layer's functionality. |
| **Peer entities** | Entities in the same layer on different systems that communicate using a protocol. |
| **(N)-layer** | The layer under discussion. The layer above is (N+1) and the layer below is (N-1). |
| **Service provider** | The (N)-layer as seen by (N+1)-entities. |
| **Service user** | The (N+1)-entity that invokes an (N)-service. |
| **(N)-SAP** | The point where an (N+1)-entity accesses (N)-services. |
| **(N)-protocol** | The rules and PDU formats that (N)-peer entities use to provide the (N)-service. |

#### Service versus protocol versus interface

| Aspect | Service | Protocol | Interface |
| --- | --- | --- | --- |
| Scope | Vertical (between adjacent layers) | Horizontal (between peers) | Vertical (concrete realization of a service boundary) |
| Describes | What the layer provides | How peers cooperate to provide it | How a service is physically invoked (API, registers, queues) |
| Visibility | Visible to the layer above | Hidden from the layer above | Implementation-specific |
| Changeable independently? | Stable contract | Yes, if the service is preserved | Yes, if semantics are preserved |

Because the protocol is hidden behind the service, a layer's protocol can be replaced without changing the layers above it, provided the offered service stays the same. For example, replacing a copper physical layer with fiber does not require changing the application.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" role="img" aria-labelledby="t1 d1">
<title id="t1">Service, Protocol and SAP Relationship (svg_diagram)</title>
<desc id="d1">Two protocol stacks. Vertical arrows through SAPs are service primitives. Dashed horizontal arrows are virtual peer protocols. Only the lowest layer touches the physical medium.</desc>
<rect width="900" height="450" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Service, Protocol and SAP Relationship (svg_diagram)</text>
<rect x="140" y="60" width="220" height="50" rx="6" fill="#e8f1fb" stroke="#333333" />
<text x="250" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N+1)-entity A (service user)</text>
<rect x="140" y="160" width="220" height="50" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="250" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N)-entity A (service provider)</text>
<rect x="140" y="260" width="220" height="50" rx="6" fill="#fdf1e0" stroke="#333333" />
<text x="250" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N-1)-entity A</text>
<rect x="540" y="60" width="220" height="50" rx="6" fill="#e8f1fb" stroke="#333333" />
<text x="650" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N+1)-entity B (service user)</text>
<rect x="540" y="160" width="220" height="50" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="650" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N)-entity B (service provider)</text>
<rect x="540" y="260" width="220" height="50" rx="6" fill="#fdf1e0" stroke="#333333" />
<text x="650" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">(N-1)-entity B</text>
<line x1="90" y1="135" x2="243" y2="135" stroke="#999999" stroke-dasharray="2,3" />
<text x="20" y="139" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N)-SAP</text>
<circle cx="250" cy="135" r="7" fill="#ffffff" stroke="#333333" />
<line x1="232" y1="112" x2="232" y2="158" stroke="#333333" marker-end="url(#arr)" />
<line x1="268" y1="158" x2="268" y2="112" stroke="#333333" marker-end="url(#arr)" />
<text x="226" y="128" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">req / rsp</text>
<text x="274" y="128" font-family="Arial, sans-serif" font-size="11" fill="#111111">ind / cnf</text>
<line x1="657" y1="135" x2="805" y2="135" stroke="#999999" stroke-dasharray="2,3" />
<text x="812" y="139" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N)-SAP</text>
<circle cx="650" cy="135" r="7" fill="#ffffff" stroke="#333333" />
<line x1="632" y1="112" x2="632" y2="158" stroke="#333333" marker-end="url(#arr)" />
<line x1="668" y1="158" x2="668" y2="112" stroke="#333333" marker-end="url(#arr)" />
<line x1="90" y1="235" x2="243" y2="235" stroke="#999999" stroke-dasharray="2,3" />
<text x="20" y="239" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N-1)-SAP</text>
<circle cx="250" cy="235" r="7" fill="#ffffff" stroke="#333333" />
<line x1="232" y1="212" x2="232" y2="258" stroke="#333333" marker-end="url(#arr)" />
<line x1="268" y1="258" x2="268" y2="212" stroke="#333333" marker-end="url(#arr)" />
<line x1="657" y1="235" x2="805" y2="235" stroke="#999999" stroke-dasharray="2,3" />
<text x="812" y="239" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N-1)-SAP</text>
<circle cx="650" cy="235" r="7" fill="#ffffff" stroke="#333333" />
<line x1="632" y1="212" x2="632" y2="258" stroke="#333333" marker-end="url(#arr)" />
<line x1="668" y1="258" x2="668" y2="212" stroke="#333333" marker-end="url(#arr)" />
<line x1="362" y1="85" x2="538" y2="85" stroke="#333333" stroke-dasharray="6,4" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="450" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N+1)-protocol</text>
<line x1="362" y1="185" x2="538" y2="185" stroke="#333333" stroke-dasharray="6,4" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="450" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N)-protocol</text>
<text x="450" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">peer PDU exchange</text>
<line x1="362" y1="285" x2="538" y2="285" stroke="#333333" stroke-dasharray="6,4" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="450" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(N-1)-protocol</text>
<line x1="250" y1="310" x2="250" y2="360" stroke="#333333" marker-end="url(#arr)" />
<line x1="650" y1="310" x2="650" y2="360" stroke="#333333" marker-end="url(#arr)" />
<rect x="140" y="360" width="620" height="36" rx="4" fill="#eeeeee" stroke="#333333" />
<text x="450" y="383" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Physical transmission medium</text>
<text x="450" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Solid arrows: service primitives across a SAP. Dashed arrows: virtual peer-to-peer protocols.</text>
</svg>

Each dashed line is *virtual*. The (N)-peers never exchange data directly. Their PDUs travel down through the (N-1) service, across the medium, and back up on the other side.

---

### Service Access Points

#### Definition and role

A **SAP** is the logical boundary where an (N+1)-entity gains access to an (N)-service. It provides:

1. **Identification**: a SAP address names the user, or the service function, that a PDU is intended for.
2. **Multiplexing and demultiplexing**: several (N+1)-entities can share one (N)-entity. The SAP address selects the correct upper user on reception.
3. **Isolation**: the upper layer sees only the service interface, not the provider's internals.
4. **Policy attachment point**: QoS, priority and access control can be bound per SAP.

A SAP address is only meaningful **within the scope of the provider's addressing domain**. A complete peer address is typically `(system address, SAP selector)`. Examples are MAC address plus LSAP, or IP address plus port.

#### Addressing structure

```text
(N)-address of a service user  =  (N-1)-address of the provider's system   +   (N)-SAP selector
        example (Modbus TCP):       IP 192.168.10.20                         +   TCP port 502
        example (PROFIBUS FDL):     station address 12                       +   SAP 61
        example (Ethernet/LLC):     MAC 00:1B:1B:xx:xx:xx                    +   DSAP / SSAP
```

#### SAP analogues in industrial and general networking

| Layer / protocol | SAP-like selector | Examples |
| --- | --- | --- |
| IEEE 802.2 LLC | DSAP / SSAP (8-bit fields, 7 usable address bits) | `0xAA` = SNAP, `0x42` = spanning tree |
| Ethernet II | EtherType | `0x0800` IPv4, `0x8892` PROFINET, `0x88A4` EtherCAT, `0x88B8` GOOSE, `0x88BA` Sampled Values, `0x88AB` POWERLINK |
| TCP / UDP | Port number | Modbus TCP 502, OPC UA 4840, EtherNet/IP explicit 44818 (TCP and UDP), EtherNet/IP implicit I/O UDP 2222, MMS and S7comm TCP 102 |
| ISO transport over TCP | TSAP selector (carried in connection request) | MMS stacks for IEC 61850 client/server |
| PROFIBUS FDL | SAP number carried via address extension | DP slave service SAPs (below) |
| CAN / CANopen | COB-ID (11-bit identifier) | SDO request `0x600 + node-ID`, SDO response `0x580 + node-ID` |
| CIP object model | Class / Instance / Attribute path | Identity Object = Class `0x01` |

#### PROFIBUS FDL SAP example

PROFIBUS Type 3 (IEC 61158 / EN 50170) uses SAPs to separate cyclic data exchange from management services. In the Data Link layer frames, bit 7 of the DA/SA address bytes is an *extension* flag meaning a DSAP/SSAP byte follows at the start of the data unit. Cyclic `Data_Exchange` uses the default SAP, so no SAP bytes are needed. The commonly documented DP service SAPs are:

| SAP | Function |
| --- | --- |
| 54 | Master-to-master communication |
| 55 | Set_Slave_Add |
| 56 | Read inputs (RD_Inp) |
| 57 | Read outputs (RD_Outp) |
| 58 | Global_Control |
| 59 | Get_Cfg |
| 60 | Slave_Diag |
| 61 | Set_Prm |
| 62 | Chk_Cfg |

SAP numbers and primitive names should be verified against the standard edition in use.

#### SAP versus socket

A socket is one *implementation* of a SAP. The tuple `(local IP, local port)` is the TCP SAP address. `bind()` associates an upper user with a SAP address and `connect()`/`accept()` establish a connection between two SAPs. Other implementations include handles, queue pairs, shared-memory mailboxes (EtherCAT mailbox), and driver entry points.

**Key Points**

- A SAP is conceptual. One physical interface can expose many SAPs.
- A PDU addressed to an unbound SAP must be discarded or answered with an error. This behavior varies by protocol.
- Addressing is hierarchical: the lower layer locates the *system*, and the SAP selects the *user or function* inside it.

---

### Service Primitives

#### The four primitive types

| Primitive | Direction | Meaning |
| --- | --- | --- |
| **request** | (N+1)-user → (N)-provider | The user invokes a service or initiates an action. |
| **indication** | (N)-provider → (N+1)-user | The provider notifies the user that an event occurred, typically that a remote peer issued a request. |
| **response** | (N+1)-user → (N)-provider | The user answers a prior indication. |
| **confirm** | (N)-provider → (N+1)-user | The provider reports the outcome of a prior request. |

Primitives are named `SERVICE_NAME.type`, such as `CONNECT.request` or `READ.confirm`. Standards in the OSI family define them in this style (ISO/IEC 10731 describes the conventions), and IEC 61158 service definitions follow it.

#### Service types by primitive sequence

| Service type | Primitives | Typical use |
| --- | --- | --- |
| **Confirmed** | request → indication → response → confirm | Parameter read/write, connection setup |
| **Unconfirmed** (non-confirmed) | request → indication | Cyclic data push, multicast notifications, time sync |
| **Provider-initiated** | indication only (no preceding request) | Link failure notification, disconnect due to error |
| **Provider-confirmed** | request → confirm (confirm generated by the *local provider*) | Local acceptance or queuing result |

#### Time-sequence diagrams

```mermaid
sequenceDiagram
    participant UA as User A (layer N+1)
    participant PA as Provider A (layer N)
    participant PB as Provider B (layer N)
    participant UB as User B (layer N+1)
    UA->>PA: SERVICE.request at SAP-A
    PA->>PB: (N)-PDU carried by (N-1) service
    PB->>UB: SERVICE.indication at SAP-B
    UB->>PB: SERVICE.response at SAP-B
    PB->>PA: (N)-PDU carried by (N-1) service
    PA->>UA: SERVICE.confirm at SAP-A
```

```mermaid
sequenceDiagram
    participant UA as User A
    participant PA as Provider A
    participant PB as Provider B
    participant UB as User B
    Note over UA,UB: Unconfirmed service
    UA->>PA: PUSH.request
    PA->>PB: (N)-PDU
    PB->>UB: PUSH.indication
    Note over UA,UB: Provider-initiated service
    PA-->>UA: ABORT.indication
    PB-->>UB: ABORT.indication
```

#### Service primitive parameter tables

Service definitions list parameters per primitive using a standard notation:

- **M**: mandatory
- **U**: user option
- **C**: conditional
- **S**: selection (mutually exclusive alternatives)
- **(=)**: value equals the value in the preceding primitive
- **-**: not present

An illustrative confirmed `READ` service:

| Parameter | .request | .indication | .response | .confirm |
| --- | --- | --- | --- | --- |
| Argument | M | M(=) | - | - |
| Called SAP / address | M | M(=) | - | - |
| Calling SAP / address | U | M | - | - |
| Result(+) | - | - | S | S(=) |
| Value | - | - | M | M(=) |
| Result(-) | - | - | S | S(=) |
| Error code | - | - | M | M(=) |
| Priority / QoS | U | C(=) | - | - |

#### Local versus end-to-end semantics of `confirm`

The meaning of a `confirm` primitive depends on the service definition:

- **Peer-confirmed**: the confirm is produced after the *remote user* issued a response (the table above).
- **Provider-confirmed**: the confirm means only that the *local provider* accepted the request, for example that it was queued for transmission. It does not prove delivery or processing at the remote side.

Treating a provider-confirm as proof of remote execution is a common design error. In safety-related and control applications, confirmation level and acknowledgment semantics must be taken from the specific service definition.

**Key Points**

- Request and response are issued by the user. Indication and confirm are issued by the provider.
- Primitives describe *logical* interactions. They do not prescribe a programming interface.
- Parameters such as called/calling address, priority and timeout are carried in the primitive and mapped into PDU header fields by the protocol.

---

### Service Classification

#### Connection-oriented versus connectionless

| Property | Connection-oriented | Connectionless |
| --- | --- | --- |
| Phases | Establish → transfer → release | Single-shot data transfer |
| State | Provider keeps connection state at both ends | Stateless per datagram |
| Typical primitives | `CONNECT.*`, `DATA.*`, `DISCONNECT.*` | `UNITDATA.request` / `UNITDATA.indication` |
| Ordering | Usually preserved | Not guaranteed |
| Industrial examples | TCP-based Modbus TCP and MMS associations, CIP connections, PROFINET Application Relationships | UDP, raw Ethernet frames (GOOSE, EtherCAT), CAN broadcast frames |

#### Connection lifecycle state machine

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> WAIT_CONFIRM: CONNECT.request
    IDLE --> WAIT_RESPONSE: CONNECT.indication
    WAIT_CONFIRM --> DATA_TRANSFER: CONNECT.confirm
    WAIT_CONFIRM --> IDLE: DISCONNECT.indication
    WAIT_RESPONSE --> DATA_TRANSFER: CONNECT.response
    WAIT_RESPONSE --> IDLE: DISCONNECT.request
    DATA_TRANSFER --> DATA_TRANSFER: DATA.request or DATA.indication
    DATA_TRANSFER --> IDLE: DISCONNECT.request or DISCONNECT.indication
```

#### Other service attributes

| Attribute | Variants | Industrial relevance |
| --- | --- | --- |
| Reliability | Acknowledged / unacknowledged | Parameter writes need acknowledgment. Cyclic I/O often does not, because the next cycle supersedes a lost frame. |
| Timing | Cyclic / acyclic | Cyclic services have a fixed period and bounded jitter. Acyclic services are event or demand driven. |
| Communication model | Client-server / producer-consumer / publisher-subscriber | Determines whether primitives are request-response or push-style. |
| Priority | High / low (or traffic classes) | PROFIBUS FDL defines service classes. Ethernet uses IEEE 802.1Q priority bits for traffic classes. |
| Data transparency | Byte stream / message-oriented | TCP is a stream and needs message framing. Fieldbus frames are message-oriented. |

---

### SDU, PCI, and PDU

#### Data units in a layered exchange

Passing data through a SAP involves three related data units:

- **(N)-SDU (Service Data Unit)**: the user data from the (N+1)-entity, transferred transparently by the (N)-service.
- **(N)-PCI (Protocol Control Information)**: header and trailer fields the (N)-entity adds for peer coordination (addresses, sequence numbers, checksums, length).
- **(N)-PDU (Protocol Data Unit)**: the unit exchanged between (N)-peers.

$$\text{(N)-PDU} = \text{(N)-PCI} + \text{(N)-SDU}$$

The PDU then becomes the SDU of the (N-1) service:

$$\text{(N-1)-SDU} = \text{(N)-PDU}$$

The primitive's **Interface Control Information (ICI)**, such as destination SAP address and priority, is local to the interface and is not necessarily transmitted verbatim. The protocol maps it into PCI fields.

If an SDU exceeds the maximum the lower service can carry, the (N)-entity may *segment* it into multiple PDUs and *reassemble* on the receiving side. This is transparent to the (N+1)-user.

#### Protocol overhead and payload efficiency

$$\eta = \frac{L_{\text{SDU}}}{L_{\text{SDU}} + L_{\text{PCI,total}}}$$

**Example**

A Modbus TCP client reads 10 holding registers (function code `0x03`) from a server over Ethernet.

Response size per layer:

| Layer | PCI | Size (bytes) | Cumulative (bytes) |
| --- | --- | --- | --- |
| Application data (10 registers × 2 B) | - | 20 | 20 |
| Modbus PDU: function code (1) + byte count (1) | 2 | - | 22 |
| MBAP header (transaction ID, protocol ID, length, unit ID) | 7 | - | 29 |
| TCP header (no options) | 20 | - | 49 |
| IPv4 header (no options) | 20 | - | 69 |
| Ethernet II header (14) + FCS (4) | 18 | - | 87 |

$$\eta = \frac{20}{87} \approx 0.23$$

The request frame is 5 B Modbus PDU + 7 B MBAP + 58 B lower layers = 70 B. At 100 Mbit/s the serialization times are about $\frac{70 \times 8}{10^8} = 5.6\ \mu s$ for the request and $\frac{87 \times 8}{10^8} = 6.96\ \mu s$ for the response. Preamble and inter-frame gap are excluded.

**Conclusion (example)**: only about 23% of the response frame is process data. Small request-response services pay a large fixed overhead. This is one reason industrial real-time Ethernet variants map cyclic data directly onto Ethernet frames with minimal headers.

#### Confirmed-service latency

$$T_{\text{confirmed}} = T_{\text{tx,req}} + T_{\text{prop}} + T_{\text{proc,remote}} + T_{\text{tx,rsp}} + T_{\text{prop}} + T_{\text{proc,local}}$$

In industrial systems, $T_{\text{proc}}$ (stack and application processing, queuing, scan-cycle alignment) usually dominates $T_{\text{tx}}$ and $T_{\text{prop}}$. A confirmed service cannot complete faster than one network round trip plus remote processing.

---

### Service Definitions in Industrial Standards

#### The service/protocol split in IEC 61158

The IEC 61158 fieldbus standard family is organized by layer and by function. Each protocol *Type* (for example Type 3 = PROFIBUS, Type 10 = PROFINET, Type 12 = EtherCAT) has:

- a **Data Link layer service definition** (primitives offered to the application layer),
- a **Data Link layer protocol specification** (PDUs, state machines),
- an **Application layer service definition** (Fieldbus Application Layer services, FAL),
- an **Application layer protocol specification**.

The FAL models communication as **Application Relationships (AR)** between **Application Entities (AE)**, with services grouped into **Application Service Elements (ASE)**. The FAL services themselves are specified with request / indication / response / confirm primitives.

#### Mapping across industrial protocols

| Protocol | Service model | Primitive realization | SAP / selector |
| --- | --- | --- | --- |
| **PROFIBUS FDL** | SDA (acknowledged send), SRD (send and request data with reply), SDN (send without acknowledge) | FDL service primitives such as `FDL_DATA_ACK` and `FDL_DATA_REPLY` (verify names against the standard edition) | DSAP / SSAP |
| **Modbus** | Client-server request-response | Function code in request PDU, same code (or code with bit 7 set for exception) in response | Function code plus TCP port 502 / serial station address |
| **MMS (ISO 9506)** | Confirmed services (Read, Write, GetNameList), unconfirmed services (InformationReport) | `Read.request`, `Read.indication`, `Read.response`, `Read.confirm` mapped to Confirmed-Request / Confirmed-Response / Unconfirmed PDUs | TSAP selectors; TCP 102 |
| **CIP / EtherNet/IP** | Explicit messaging (confirmed) and implicit I/O messaging (unconfirmed, cyclic) | Message Router request: service code + class/instance/attribute path. Reply echoes the service code with bit 7 set and adds a general status. | Class / Instance / Attribute; TCP 44818, UDP 2222 |
| **CANopen** | SDO (confirmed client-server), PDO (unconfirmed producer-consumer) | SDO upload/download request-response by index and sub-index | COB-ID, object dictionary index / sub-index |
| **PROFINET IO** | Cyclic RT data (unconfirmed), acyclic record read/write (confirmed via DCE/RPC), alarms | Provider/consumer exchange; acyclic request/response | EtherType `0x8892` (RT), UDP for RPC |
| **IEC 61850** | MMS client-server (confirmed), GOOSE and Sampled Values (publisher-subscriber, repeated multicast) | MMS primitives, or multicast Ethernet frames with no application confirmation | EtherType `0x88B8` / `0x88BA`, APPID |
| **OPC UA** | Service sets (Read, Write, Call, Subscribe, ...) as Request/Response message pairs | Each request message maps to the request/indication pair and each response to response/confirm | Endpoint URL, NodeId addressing |
| **EtherCAT** | Cyclic process data via on-the-fly frame processing, mailbox for acyclic services | Datagram commands (read, write, read-write) with working counter | EtherType `0x88A4`, mailbox protocol types |

#### Worked example: CIP explicit message as primitives

A configuration tool reads a device Identity Object attribute with `Get_Attribute_Single` (service code `0x0E`).

| Step | Primitive | Content |
| --- | --- | --- |
| 1 | `GetAttributeSingle.request` | Service `0x0E`, path = Class `0x01`, Instance `1`, Attribute `1` (Vendor ID) |
| 2 | Encapsulated and sent over TCP port 44818 | CIP request carried inside an EtherNet/IP encapsulation |
| 3 | `GetAttributeSingle.indication` at the target | Same service and path delivered to the Identity Object |
| 4 | `GetAttributeSingle.response` | General status `0x00` (success), data = 2-byte vendor ID |
| 5 | `GetAttributeSingle.confirm` at the originator | Reply service code `0x8E` (`0x0E` with bit 7 set), status and data returned |

#### Worked example: PROFIBUS SRD exchange

A DP master polls a slave using a Send and Request Data with reply (SRD) action:

1. The master user issues a data-reply `request` for slave address 12 with output data. The default SAP is used for cyclic exchange.
2. The slave's FDL entity receives the request frame and signals an `indication` to the slave application. The slave's response data (inputs) was pre-loaded using a reply-update primitive, so no application delay occurs on the bus.
3. The slave FDL entity answers immediately with a response frame containing the input data.
4. The master FDL issues a `confirm` carrying the status and the returned data.

Behavior and timing details depend on the bus parameters (slot time, station delay times) configured for the bus.

---

### Implementation Example

The following Python program models a layer-N provider with SAP binding, four primitive types and a protocol exchange between two peer providers. A direct in-memory call stands in for the lower-layer service.

**Example**

```python
"""Toy confirmed-service model: request / indication / response / confirm."""
from dataclasses import dataclass, field
from typing import Callable, Dict, Optional
import itertools


@dataclass
class Primitive:
    service: str
    kind: str                       # request | indication | response | confirm
    params: dict = field(default_factory=dict)


class ServiceProvider:
    """Layer-N entity: offers services to layer N+1 through SAPs."""

    def __init__(self, name: str):
        self.name = name
        self.saps: Dict[int, Callable[[Primitive], None]] = {}
        self.peer: Optional["ServiceProvider"] = None
        self._invoke_ids = itertools.count(1)
        self._pending: Dict[int, int] = {}      # invoke_id -> local SAP

    # ---- service interface (upper boundary) -------------------------------
    def bind_sap(self, sap: int, user_callback: Callable[[Primitive], None]) -> None:
        if sap in self.saps:
            raise ValueError(f"SAP {sap} already bound")
        self.saps[sap] = user_callback

    def request(self, local_sap: int, remote_sap: int, service: str, **params) -> int:
        invoke_id = next(self._invoke_ids)
        self._pending[invoke_id] = local_sap
        pdu = {"type": "REQ", "service": service, "invoke_id": invoke_id,
               "src_sap": local_sap, "dst_sap": remote_sap, "sdu": params}
        self.peer._from_medium(pdu)             # (N)-protocol: PDU to the peer
        return invoke_id

    def response(self, local_sap: int, indication: Primitive, **result) -> None:
        p = indication.params
        pdu = {"type": "RSP", "service": indication.service,
               "invoke_id": p["invoke_id"], "src_sap": local_sap,
               "dst_sap": p["calling_sap"], "sdu": result}
        self.peer._from_medium(pdu)

    # ---- protocol side (lower boundary, stands in for the (N-1) service) --
    def _from_medium(self, pdu: dict) -> None:
        user = self.saps.get(pdu["dst_sap"])
        if user is None:
            print(f"[{self.name}] PDU for unbound SAP {pdu['dst_sap']} dropped")
            return
        if pdu["type"] == "REQ":
            user(Primitive(pdu["service"], "indication",
                           {"invoke_id": pdu["invoke_id"],
                            "calling_sap": pdu["src_sap"], **pdu["sdu"]}))
        else:
            self._pending.pop(pdu["invoke_id"], None)
            user(Primitive(pdu["service"], "confirm",
                           {"invoke_id": pdu["invoke_id"], **pdu["sdu"]}))


# ---- demonstration ---------------------------------------------------------
def server_user(prim: Primitive) -> None:
    print(f"  SERVER USER <- {prim.service}.{prim.kind} {prim.params}")
    if prim.kind == "indication":
        regs = [100 + i for i in range(prim.params["quantity"])]
        server.response(20, prim, registers=regs)


def client_user(prim: Primitive) -> None:
    print(f"  CLIENT USER <- {prim.service}.{prim.kind} {prim.params}")


client = ServiceProvider("CLIENT-L7")
server = ServiceProvider("SERVER-L7")
client.peer, server.peer = server, client
client.bind_sap(10, client_user)
server.bind_sap(20, server_user)

print("CLIENT USER -> READ.request to SAP 20")
client.request(10, 20, "READ", start=0, quantity=3)

print("CLIENT USER -> READ.request to SAP 99 (unbound)")
client.request(10, 99, "READ", start=0, quantity=1)
```

**Output**

```text
CLIENT USER -> READ.request to SAP 20
  SERVER USER <- READ.indication {'invoke_id': 1, 'calling_sap': 10, 'start': 0, 'quantity': 3}
  CLIENT USER <- READ.confirm {'invoke_id': 1, 'registers': [100, 101, 102]}
CLIENT USER -> READ.request to SAP 99 (unbound)
[SERVER-L7] PDU for unbound SAP 99 dropped
```

**Key Points (code)**

- `bind_sap` registers a user at a SAP address. `_from_medium` demultiplexes PDUs to the right user by SAP.
- The second request shows the unbound-SAP case. The pending entry for invoke ID 2 would remain forever, so a real implementation needs a **timeout** or a negative `confirm` (`Result(-)`) to close it.
- The user never sees PDUs. It sees only primitives and parameters.

---

### Design Considerations and Pitfalls

- **Confusing service with protocol.** Specifying a service as a PDU format conflates the interface with the mechanism, which makes later protocol changes needlessly breaking.
- **Assuming confirm implies remote execution.** Check whether the service is peer-confirmed or provider-confirmed.
- **Missing timeouts.** Confirmed services require a service-level timer and a defined negative-confirm path, otherwise requests can be pending forever on link loss.
- **Invoke ID management.** Concurrent confirmed requests over one association need unique invoke IDs (Modbus TCP uses the transaction ID, MMS uses an invoke ID) to correlate confirms with requests.
- **SAP exhaustion and binding conflicts.** SAP numbers are finite (7 usable bits in LLC, 8-bit selectors in PROFIBUS). Static assignment standards reserve ranges.
- **Cyclic versus acyclic interference.** A confirmed acyclic service competing with cyclic traffic can break determinism unless the protocol reserves bandwidth or priority for it.
- **Behavior variance.** Queuing, retry counts, timeout defaults and error mapping differ between stacks and standard editions. Verify against the specification and the vendor's conformance statement.

---

### Practice Problems

1. **Classification.** For each interaction, name the service type: (a) a PLC publishing a cyclic output image via EtherCAT, (b) an engineering tool writing a parameter with CIP `Set_Attribute_Single`, (c) a link-loss notification raised by the data link layer, (d) a Modbus TCP `Write Single Register`.

   *Answer:* (a) unconfirmed, (b) confirmed, (c) provider-initiated, (d) confirmed.
2. **Overhead.** Compute payload efficiency of a Modbus TCP `Write Single Register` request carrying a 2-byte value, over Ethernet with TCP/IPv4 (no options).

   *Answer:* Modbus PDU 5 B (function code 1, address 2, value 2) + MBAP 7 B = 12 B. Adding TCP 20 + IP 20 + Ethernet 18 gives 70 B. Efficiency for the 2-byte value is $\frac{2}{70} \approx 0.029$ (about 2.9%).
3. **SAP behavior.** A PROFIBUS slave receives an acknowledged data request for a SAP that is not activated. What should the service model expect?

   *Answer:* The slave's FDL entity cannot deliver an indication to a user at that SAP, so the request is refused, and the originator's `confirm` reports a negative result (for example "service/SAP not activated"). Exact status codes depend on the standard edition.

---

**Conclusion**

Services, primitives and SAPs give industrial communication standards a precise, implementation-independent vocabulary. A **service** defines what a layer offers, **primitives** define the four interaction types (request, indication, response, confirm) across a layer boundary, and **SAPs** identify the access points where multiple users share a provider. The same concepts underlie LLC SAPs, TCP ports, PROFIBUS SAPs, CIP object paths, CANopen COB-IDs and OPC UA service sets. Knowing which service type (confirmed, unconfirmed, provider-initiated, provider-confirmed) a function uses tells you what guarantees you actually have.

**Related Topics**

- OSI reference model layers and the TCP/IP model
- Protocol Data Units, encapsulation, segmentation and reassembly
- Connection-oriented and connectionless communication
- Client-server, producer-consumer and publisher-subscriber communication models
- IEC 61158 / IEC 61784 communication profile families
- Application Relationships and Communication Relationships in PROFINET and CIP
- Service timeouts, retry strategies and error handling
- Cyclic versus acyclic communication and real-time scheduling
- Protocol state machines and formal specification (SDL, UML state charts)
- Conformance and interoperability testing
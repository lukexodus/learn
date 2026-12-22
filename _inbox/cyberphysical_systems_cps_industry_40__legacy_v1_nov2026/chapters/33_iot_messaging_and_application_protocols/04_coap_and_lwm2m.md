## CoAP and LwM2M


### Overview

**CoAP** (Constrained Application Protocol, IETF RFC 7252) is a compact, binary, RESTful application protocol designed for constrained nodes (microcontrollers with kilobytes of RAM) and constrained networks (low-power, lossy links such as 6LoWPAN, Thread, and NB-IoT). It maps closely to HTTP semantics (methods, response codes, URIs, content types) but runs over **UDP** by default and keeps its header to 4 bytes.

**LwM2M** (Lightweight Machine to Machine, defined by the OMA SpecWorks standards body, formerly the Open Mobile Alliance) is a **device management and service enablement protocol** built on top of CoAP. It adds a standardized object model, a client/server lifecycle (bootstrap, registration, update), and defined interfaces for reading, writing, observing, and executing resources on a device, as well as firmware update and connectivity monitoring.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, the pair addresses the field tier where MQTT and AMQP are often too heavy or where a request/response and device-management model is wanted: battery-powered sensors, smart meters, trackers, and cellular IoT devices that must be provisioned, monitored, and updated over their lifetime.

**Key Points**

- CoAP provides a REST-style request/response model over UDP with optional reliability, observation, and block-wise transfer.
- CoAP is **not** a publish/subscribe broker protocol by default. It uses a client/server model with an *observe* extension (RFC 7641) for push-style notifications. A separate draft and extension work covers publish/subscribe brokers.
- LwM2M standardizes **what** a device exposes (objects, instances, resources identified by numeric paths) and **how** a server manages it.
- Security for CoAP is layered below it: **DTLS** for UDP, **TLS** for TCP, and **OSCORE** (RFC 8613) for object-level end-to-end protection.
- Details such as defaults, supported features, and version behavior vary by implementation. Verify against the specification versions and libraries you deploy.

### CoAP Design Goals and Position

| Concern | HTTP/1.1 over TCP | CoAP over UDP |
| --- | --- | --- |
| Header size | Text, typically hundreds of bytes | 4-byte binary base header |
| Transport | TCP | UDP (also TCP, TLS, WebSockets per RFC 8323) |
| Reliability | TCP | Optional, built into the CoAP message layer |
| Multicast | Not supported | Supported (group communication) |
| Asynchronous notification | Polling, WebSockets, SSE | Observe option |
| Footprint | Larger | Small, suited to class 1 constrained devices |
| Interop with web | Native | HTTP-CoAP proxies translate between them |

CoAP follows the **REST** architectural style: resources are identified by URIs (`coap://host/sensors/temp`), manipulated with a small set of methods, and represented in a negotiated content format.

### CoAP Architecture

CoAP is described as two sub-layers.

- **Messaging layer:** handles UDP's unreliability through message types and IDs (retransmission, deduplication).
- **Request/Response layer:** carries methods, response codes, and tokens that match responses to requests.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>CoAP Layering and Deployment Topology (svg_diagram)</title>
<rect width="760" height="330" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">CoAP Layering and Deployment Topology (svg_diagram)</text>
<rect x="20" y="60" width="200" height="40" fill="#e8f5e9" stroke="#2e7d32" />
<text x="120" y="85" text-anchor="middle" font-weight="bold" fill="#1b5e20">Application / LwM2M</text>
<rect x="20" y="100" width="200" height="40" fill="#e3f2fd" stroke="#1565c0" />
<text x="120" y="125" text-anchor="middle" font-weight="bold" fill="#0d47a1">Request / Response layer</text>
<rect x="20" y="140" width="200" height="40" fill="#e3f2fd" stroke="#1565c0" />
<text x="120" y="165" text-anchor="middle" font-weight="bold" fill="#0d47a1">Messaging layer (CON/NON/ACK/RST)</text>
<rect x="20" y="180" width="200" height="40" fill="#fff3e0" stroke="#e65100" />
<text x="120" y="205" text-anchor="middle" font-weight="bold" fill="#bf360c">DTLS (optional)</text>
<rect x="20" y="220" width="200" height="40" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="120" y="245" text-anchor="middle" font-weight="bold" fill="#4a148c">UDP / IPv6 / 6LoWPAN</text>
<rect x="320" y="80" width="130" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="385" y="104" text-anchor="middle" font-weight="bold" fill="#0d47a1">Constrained Node</text>
<text x="385" y="122" text-anchor="middle" fill="#263238">CoAP server/client</text>
<rect x="320" y="180" width="130" height="56" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="385" y="204" text-anchor="middle" font-weight="bold" fill="#bf360c">Border Router /</text>
<text x="385" y="222" text-anchor="middle" fill="#263238">CoAP-HTTP Proxy</text>
<rect x="560" y="80" width="170" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="104" text-anchor="middle" font-weight="bold" fill="#1b5e20">CoAP / LwM2M Server</text>
<text x="645" y="122" text-anchor="middle" fill="#263238">Cloud or plant platform</text>
<rect x="560" y="180" width="170" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="204" text-anchor="middle" font-weight="bold" fill="#1b5e20">Web / HTTP Client</text>
<text x="645" y="222" text-anchor="middle" fill="#263238">Dashboards, APIs</text>
<line x1="385" y1="136" x2="385" y2="178" stroke="#37474f" stroke-width="1.5" marker-end="url(#coapArrow)" />
<line x1="452" y1="208" x2="558" y2="208" stroke="#37474f" stroke-width="1.5" marker-end="url(#coapArrow)" />
<line x1="452" y1="108" x2="558" y2="108" stroke="#37474f" stroke-width="1.5" marker-end="url(#coapArrow)" />
<text x="380" y="300" text-anchor="middle" fill="#37474f">Constrained nodes speak CoAP over UDP; border routers and proxies bridge to IP and HTTP networks.</text>
</svg>

### CoAP Message Format

Every CoAP message begins with a 4-byte header, followed by an optional token, options, and an optional payload.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 200" width="760" height="200" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>CoAP Message Layout (svg_diagram)</title>
<rect width="760" height="200" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">CoAP Message Layout (svg_diagram)</text>
<rect x="20" y="50" width="60" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="50" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Ver</text>
<text x="50" y="94" text-anchor="middle" fill="#263238">2 bits</text>
<rect x="80" y="50" width="60" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="110" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Type</text>
<text x="110" y="94" text-anchor="middle" fill="#263238">2 bits</text>
<rect x="140" y="50" width="60" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="170" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">TKL</text>
<text x="170" y="94" text-anchor="middle" fill="#263238">4 bits</text>
<rect x="200" y="50" width="90" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="245" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Code</text>
<text x="245" y="94" text-anchor="middle" fill="#263238">class.detail</text>
<rect x="290" y="50" width="110" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="345" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Message ID</text>
<text x="345" y="94" text-anchor="middle" fill="#263238">16 bits</text>
<rect x="400" y="50" width="100" height="60" fill="#fff3e0" stroke="#e65100" />
<text x="450" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">Token</text>
<text x="450" y="94" text-anchor="middle" fill="#263238">0-8 bytes</text>
<rect x="500" y="50" width="130" height="60" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="565" y="76" text-anchor="middle" font-weight="bold" fill="#4a148c">Options</text>
<text x="565" y="94" text-anchor="middle" fill="#263238">delta-encoded TLV</text>
<rect x="630" y="50" width="110" height="60" fill="#e8f5e9" stroke="#2e7d32" />
<text x="685" y="70" text-anchor="middle" font-weight="bold" fill="#1b5e20">0xFF + Payload</text>
<text x="685" y="94" text-anchor="middle" fill="#263238">(optional)</text>
<line x1="20" y1="130" x2="400" y2="130" stroke="#1565c0" stroke-width="2" />
<text x="210" y="148" text-anchor="middle" fill="#0d47a1">4-byte fixed header</text>
<text x="380" y="180" text-anchor="middle" fill="#37474f">The 0xFF marker separates options from payload and is omitted when there is no payload.</text>
</svg>

| Field | Size | Meaning |
| --- | --- | --- |
| Version | 2 bits | Always 1 |
| Type | 2 bits | 0 = Confirmable (CON), 1 = Non-confirmable (NON), 2 = Acknowledgement (ACK), 3 = Reset (RST) |
| Token Length (TKL) | 4 bits | 0 to 8 (9 to 15 are reserved) |
| Code | 8 bits | 3-bit class and 5-bit detail, written `c.dd` |
| Message ID | 16 bits | Detects duplicates and matches ACK/RST to CON/NON |
| Token | 0 to 8 bytes | Matches a response to its request, independently of Message ID |

Because the minimum message is 4 bytes, a small request can fit in a single IEEE 802.15.4 frame without fragmentation. A rough size estimate for a GET with a URI path is:

$$S = 4 + L_{tok} + L_{opt} + (1 + L_{pay})$$

where $L_{tok}$ is the token length, $L_{opt}$ the encoded options length, and the final term is the payload marker plus payload (omit it when there is no payload).

### Message Types and Reliability

CoAP provides an optional reliability mechanism in its messaging layer.

| Type | Behavior |
| --- | --- |
| **CON** (Confirmable) | Retransmitted with exponential backoff until an ACK (or RST) arrives or attempts run out |
| **NON** (Non-confirmable) | Fire and forget, no acknowledgment |
| **ACK** | Acknowledges a CON; may carry a piggybacked response |
| **RST** | Indicates a message could not be processed (for example, unknown CON) |

**Retransmission.** The default parameters in RFC 7252 are `ACK_TIMEOUT` = 2 s, `ACK_RANDOM_FACTOR` = 1.5, and `MAX_RETRANSMIT` = 4. The initial timeout is chosen randomly between `ACK_TIMEOUT` and `ACK_TIMEOUT × ACK_RANDOM_FACTOR`, and doubles after each retransmission:

$$T_n = T_0 \cdot 2^{n}, \qquad T_0 \in [2,\ 3]\ \text{s}$$

With the defaults, the worst-case time before a CON transmission is abandoned is about 93 seconds (the specification's `MAX_TRANSMIT_SPAN`). Tune these values for the link, because a long-latency satellite or NB-IoT link can produce spurious retransmissions at defaults.

**Congestion control.** CoAP limits a client to `NSTART` = 1 outstanding interaction per destination by default and a mean data rate limit of `PROBING_RATE` = 1 byte/s toward an unresponsive peer. Implementations must respect these to avoid overloading constrained networks.

#### Interaction Patterns

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    Note over C,S: 1. Piggybacked response
    C->>S: CON GET /temp (MID 0x7d34, Token 0x71)
    S-->>C: ACK 2.05 Content (MID 0x7d34, Token 0x71, payload 22.5)
    Note over C,S: 2. Separate response
    C->>S: CON GET /slow (MID 0x7d35, Token 0x72)
    S-->>C: ACK (empty, MID 0x7d35)
    S->>C: CON 2.05 Content (MID 0x9a01, Token 0x72)
    C-->>S: ACK (empty, MID 0x9a01)
    Note over C,S: 3. Non-confirmable
    C->>S: NON GET /temp (MID 0x7d36, Token 0x73)
    S-->>C: NON 2.05 Content (MID 0x9a02, Token 0x73)
```

- **Piggybacked:** the server answers immediately inside the ACK.
- **Separate:** the server ACKs at once (stopping retransmission), then sends the real response later as its own CON, which the client acknowledges.
- **Non-confirmable:** no reliability, suited to frequent, replaceable readings.

### Methods and Response Codes

| Method Code | Name | Semantics |
| --- | --- | --- |
| 0.01 | GET | Retrieve a resource representation (safe, idempotent) |
| 0.02 | POST | Process the request, often creating a resource (not idempotent) |
| 0.03 | PUT | Create or replace (idempotent) |
| 0.04 | DELETE | Remove (idempotent) |
| 0.05, 0.06, 0.07 | FETCH, PATCH, iPATCH | Added by RFC 8132 for partial access and updates |

| Class | Meaning | Common Codes |
| --- | --- | --- |
| 2.xx | Success | 2.01 Created, 2.02 Deleted, 2.03 Valid, 2.04 Changed, 2.05 Content |
| 4.xx | Client error | 4.00 Bad Request, 4.01 Unauthorized, 4.04 Not Found, 4.05 Method Not Allowed, 4.06 Not Acceptable |
| 5.xx | Server error | 5.00 Internal Server Error, 5.03 Service Unavailable, 5.04 Gateway Timeout |

The code is written `class.detail`, so `4.04` corresponds to the HTTP concept of 404.

### CoAP Options

Options carry metadata and are encoded as delta-compressed TLVs, so repeated or sequential options cost few bytes.

| Number | Option | Purpose |
| --- | --- | --- |
| 3 | Uri-Host | Target host |
| 4 | ETag | Resource version identifier for caching and conditional requests |
| 6 | Observe | Register for, or carry, notifications (RFC 7641) |
| 7 | Uri-Port | Target port |
| 11 | Uri-Path | One path segment (repeatable) |
| 12 | Content-Format | Representation format of the payload |
| 14 | Max-Age | Cache freshness lifetime in seconds |
| 15 | Uri-Query | One query argument (repeatable) |
| 17 | Accept | Content format the client prefers |
| 23 | Block2 | Block-wise transfer of response bodies (RFC 7959) |
| 27 | Block1 | Block-wise transfer of request bodies (RFC 7959) |

A URI such as `coap://sensor.local/factory/line1/temp?unit=c` becomes Uri-Host, three Uri-Path options, and one Uri-Query option.

**Content-Format identifiers** (IANA registry) commonly used: 0 `text/plain`, 40 `application/link-format`, 41 `application/xml`, 42 `application/octet-stream`, 50 `application/json`, 60 `application/cbor`. LwM2M adds 11542 and 11543 (LwM2M TLV and JSON in earlier versions), plus SenML formats (110 SenML JSON, 112 SenML CBOR) in later versions.

### Observe (RFC 7641)

The **Observe** option lets a client register interest in a resource, after which the server pushes a notification whenever the state changes, which avoids polling.

1. The client sends GET with `Observe: 0` (register).
2. The server responds with the current state and an Observe sequence number.
3. On each change, the server sends a notification (a 2.05 response with the same token and an increasing Observe value).
4. The client cancels with GET `Observe: 1` or by answering a notification with RST.

Notifications may be sent as CON (the server learns the client is still alive) or NON (cheaper). Servers should periodically use CON to detect departed observers. The Observe sequence number lets the client discard re-ordered notifications.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CON GET /temp Observe=0 Token 0xAB
    S-->>C: ACK 2.05 Observe=12 payload 22.5
    Note over S: Temperature changes
    S->>C: NON 2.05 Observe=13 Token 0xAB payload 23.1
    Note over S: Temperature changes
    S->>C: CON 2.05 Observe=14 Token 0xAB payload 24.0
    C-->>S: ACK
    C->>S: CON GET /temp Observe=1 Token 0xAB
    S-->>C: ACK 2.05 payload 24.0
```

### Block-Wise Transfer (RFC 7959)

UDP datagrams over constrained links are small (often 1280-byte minimum IPv6 MTU, and less on 802.15.4), so larger bodies such as firmware images are split into blocks.

- **Block2:** response body split into blocks, requested one by one by the client.
- **Block1:** request body (for example a PUT or POST payload) split into blocks and sent in sequence.
- Each block option encodes the block number `NUM`, a *More* flag `M`, and a size exponent `SZX`, giving block sizes from 16 to 1024 bytes:

$$\text{block size} = 2^{SZX + 4}, \qquad SZX \in \{0, \dots, 6\}$$

A 100 KiB firmware image in 512-byte blocks (`SZX` = 5) needs $\lceil 102400 / 512 \rceil = 200$ block exchanges. Larger blocks reduce round trips but risk IP fragmentation on constrained links.

### Resource Discovery

CoAP servers publish a description of their resources at the well-known path `/.well-known/core` in **CoRE Link Format** (RFC 6690).



```
Request:  GET coap://device.local/.well-known/core?rt=temperature
Response: </sensors/temp>;rt="temperature";if="sensor";ct=50;obs,
          </sensors/humidity>;rt="humidity";if="sensor";ct=50
```

| Link Attribute | Meaning |
| --- | --- |
| `rt` | Resource type |
| `if` | Interface description |
| `ct` | Content formats supported |
| `sz` | Maximum size estimate |
| `obs` | Resource supports observation |

Discovery can be unicast or sent to the **all-CoAP-nodes multicast address** (`224.0.1.187` for IPv4, `ff0x::fd` for IPv6), with each server answering. Multicast responses should be randomly delayed to avoid response storms. A **Resource Directory** (RFC 9176) provides a central registry where constrained devices register their links, so clients can look up resources without multicast.

### Caching and Proxying

- **Max-Age** defines freshness. **ETag** supports revalidation, where a server answers 2.03 Valid when the cached representation is still current.
- A **forward proxy** (explicit target in the Proxy-Uri option) or **reverse proxy** can cache responses so that many consumers do not wake a sleeping battery device repeatedly.
- **HTTP-CoAP cross-proxies** translate between the two protocols, so web applications can use the constrained network without CoAP awareness. Mapping details, such as response code translation, are defined in RFC 7252 and may differ in practice between products.

### CoAP Security

| Mode | Mechanism | Notes |
| --- | --- | --- |
| `coap://` | None | Only for isolated or lab networks |
| `coaps://` | **DTLS** (RFC 6347 for DTLS 1.2; DTLS 1.3 is RFC 9147) | Hop-by-hop transport security over UDP, default port 5684 |
| `coaps+tcp://` | TLS | For CoAP over TCP |
| **OSCORE** (RFC 8613) | Object security at the CoAP layer | Protects message fields end to end through proxies, with a replay window and low overhead |
| **EDHOC** (RFC 9528) | Lightweight authenticated key exchange | Establishes OSCORE keys with small messages |

DTLS credential modes include **PSK** (pre-shared key), **raw public keys**, and **X.509 certificates**. PSK is common on very constrained devices but requires careful key distribution. Because DTLS secures only one hop, a proxy or cache sees the plaintext, which is why OSCORE is preferred when intermediaries are untrusted. Standard DTLS mitigations include cookie exchange to resist amplification and spoofing, but UDP-based services remain targets for reflection attacks, so rate limiting and response-size limits matter.

### CoAP Transports and Related Standards

- **CoAP over TCP, TLS, and WebSockets (RFC 8323):** for networks where UDP is blocked or NAT timeouts are short. These transports drop the CON/ACK and Message ID machinery, since TCP provides reliability, and add signaling messages (CSM, Ping, Pong, Release, Abort).
- **Group communication (RFC 7390, and newer security work):** one request to many devices over multicast, such as dimming all lamps in a zone.
- **CoAP pub/sub broker drafts:** work exists to give CoAP a broker-based publish/subscribe model [Unverified: the draft status and adoption should be checked, as these extensions have not been as widely deployed as MQTT].
- **SenML (RFC 8428):** a compact JSON/CBOR format for sensor measurements, frequently used as a CoAP payload.
- **CoRAL, CoMI/YANG, and CORECONF:** emerging data and management layers over CoAP [Unverified: maturity differs by specification].

### LwM2M Architecture

LwM2M defines three logical entities.

| Entity | Role |
| --- | --- |
| **LwM2M Client** | Runs on the device; exposes objects and resources; initiates registration |
| **LwM2M Server** | Manages devices: reads, writes, executes, observes; typically a cloud or plant device-management platform |
| **LwM2M Bootstrap Server** | Provisions the client with initial server accounts and security credentials |

Optional LwM2M Gateway functionality (from version 1.2) allows a client to proxy non-LwM2M end devices behind it.

#### Versions

| Version | Notable Additions |
| --- | --- |
| 1.0 | Core model, four interfaces, CoAP over UDP and SMS bindings, DTLS |
| 1.1 | Queue mode improvements, TCP/TLS transport, SenML CBOR/JSON, Send operation, Composite operations, Non-IP data delivery bindings, stronger security options including X.509 certificates |
| 1.2 | Gateway functionality, MQTT and HTTP bindings, OSCORE support, additional operations |

Support for each version differs between clients and servers. Many products declare which versions they implement, so version negotiation is performed at registration through the `lwm2m` query parameter.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>LwM2M Interfaces and Entities (svg_diagram)</title>
<rect width="760" height="330" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">LwM2M Interfaces and Entities (svg_diagram)</text>
<rect x="20" y="90" width="180" height="150" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="110" y="118" text-anchor="middle" font-weight="bold" fill="#0d47a1">LwM2M Client</text>
<text x="110" y="144" text-anchor="middle" fill="#263238">Object 0: Security</text>
<text x="110" y="162" text-anchor="middle" fill="#263238">Object 1: Server</text>
<text x="110" y="180" text-anchor="middle" fill="#263238">Object 3: Device</text>
<text x="110" y="198" text-anchor="middle" fill="#263238">Object 5: Firmware</text>
<text x="110" y="216" text-anchor="middle" fill="#263238">Objects 3303 ...</text>
<rect x="290" y="40" width="190" height="60" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="385" y="66" text-anchor="middle" font-weight="bold" fill="#bf360c">Bootstrap Server</text>
<text x="385" y="84" text-anchor="middle" fill="#263238">Provisions credentials</text>
<rect x="290" y="150" width="190" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="385" y="176" text-anchor="middle" font-weight="bold" fill="#1b5e20">LwM2M Server</text>
<text x="385" y="198" text-anchor="middle" fill="#263238">Device management</text>
<text x="385" y="216" text-anchor="middle" fill="#263238">and data collection</text>
<rect x="570" y="150" width="170" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="655" y="176" text-anchor="middle" font-weight="bold" fill="#4a148c">Application Backend</text>
<text x="655" y="198" text-anchor="middle" fill="#263238">Dashboards, analytics,</text>
<text x="655" y="216" text-anchor="middle" fill="#263238">digital twin</text>
<line x1="200" y1="110" x2="288" y2="72" stroke="#37474f" stroke-width="1.5" marker-end="url(#lwArrow)" />
<line x1="200" y1="190" x2="288" y2="190" stroke="#37474f" stroke-width="1.5" marker-end="url(#lwArrow)" />
<line x1="482" y1="195" x2="568" y2="195" stroke="#37474f" stroke-width="1.5" marker-end="url(#lwArrow)" />
<text x="235" y="82" text-anchor="middle" font-size="10" fill="#37474f">Bootstrap</text>
<text x="240" y="182" text-anchor="middle" font-size="10" fill="#37474f">Register / Update</text>
<text x="525" y="187" text-anchor="middle" font-size="10" fill="#37474f">APIs</text>
<text x="380" y="290" text-anchor="middle" fill="#37474f">Four interface groups: Bootstrap, Registration, Device Management and Service Enablement, Information Reporting.</text>
</svg>

### LwM2M Object Model

All data on an LwM2M client is organized in a three-level hierarchy:

$$\text{path} = /\text{ObjectID}/\text{InstanceID}/\text{ResourceID}[/\text{ResourceInstanceID}]$$

| Level | Meaning | Example |
| --- | --- | --- |
| **Object** | A type of entity, defined by an Object ID | `3303` Temperature |
| **Object Instance** | One occurrence of that object | `3303/0` (first temperature sensor) |
| **Resource** | One attribute, with a type and allowed operations | `3303/0/5700` (Sensor Value) |
| **Resource Instance** | One element of a multiple-instance resource | `3/0/6/0` (first power source) |

Resources have a **type** (string, integer, float, boolean, opaque, time, objlnk, and others), an **operation permission** (R, W, RW, E for execute), and are either **mandatory/optional** and **single/multiple instance**.

**Standard objects** (OMA-defined):

| ID | Name | Purpose |
| --- | --- | --- |
| 0 | LwM2M Security | Server URI, security mode, keys (not readable by regular servers) |
| 1 | LwM2M Server | Lifetime, binding, default observation attributes, registration update trigger |
| 2 | Access Control | Per-server access rights to objects |
| 3 | Device | Manufacturer, model, serial number, firmware version, battery, reboot, factory reset |
| 4 | Connectivity Monitoring | Signal strength, link quality, IP address, cell ID |
| 5 | Firmware Update | Package URI, update state, result, trigger update |
| 6 | Location | Latitude, longitude, altitude, timestamp |
| 7 | Connectivity Statistics | Data volume, packet counts |

**IPSO Smart Objects** (maintained in the OMA LwM2M Object and Resource Registry) cover common sensors and actuators, for example 3300 Generic Sensor, 3301 Illuminance, 3303 Temperature, 3304 Humidity, 3311 Light Control, 3312 Power Control, 3342 On/Off Switch, and 3347 Push Button. Vendors and other standards bodies (for example the Open Connectivity Foundation and the Broadband Forum) register additional objects. Registry entries evolve, so confirm Object IDs and resource definitions in the current registry.

**Example (Temperature object 3303):**

| Resource ID | Name | Type | Access | Meaning |
| --- | --- | --- | --- | --- |
| 5700 | Sensor Value | Float | R | Last or current measured value |
| 5701 | Sensor Units | String | R | Units, for example `Cel` |
| 5601 | Min Measured Value | Float | R | Minimum since last reset |
| 5602 | Max Measured Value | Float | R | Maximum since last reset |
| 5605 | Reset Min and Max Measured Values | None | E | Resets the extremes |

### LwM2M Interfaces and Operations

| Interface | Direction | Operations |
| --- | --- | --- |
| **Bootstrap** | Bootstrap Server and Client | Bootstrap-Request, Bootstrap-Write, Bootstrap-Delete, Bootstrap-Discover, Bootstrap-Finish (also Bootstrap-Read and Bootstrap-Pack in later versions) |
| **Client Registration** | Client to Server | Register, Update, De-register |
| **Device Management and Service Enablement** | Server to Client | Read, Write, Write-Attributes, Discover, Execute, Create, Delete (and Read-Composite, Write-Composite in 1.1+) |
| **Information Reporting** | Server and Client | Observe, Cancel-Observation, Notify (and Send, Observe-Composite in 1.1+) |

#### Mapping to CoAP

| LwM2M Operation | CoAP Method and Convention |
| --- | --- |
| Read | GET `/3303/0/5700` |
| Discover | GET with `Accept: application/link-format` |
| Write | PUT (replace) or POST (partial update) |
| Write-Attributes | PUT with query parameters (`pmin`, `pmax`, `gt`, `lt`, `st`) |
| Execute | POST to a resource path |
| Create | POST to an object path |
| Delete | DELETE |
| Observe | GET with Observe option 0 |
| Cancel Observation | GET with Observe option 1, or RST |
| Notify | Observe notification from the client |
| Send (1.1+) | Client-initiated POST to `/dp` with SenML payload |
| Register | POST `/rd?ep=...&lt=...&lwm2m=...&b=U` |
| Update | POST `/rd/<location>` |
| De-register | DELETE `/rd/<location>` |

### Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Factory
    Factory --> Bootstrapping: Client has bootstrap account
    Factory --> Registering: Pre-provisioned server account
    Bootstrapping --> Registering: Bootstrap-Finish received
    Registering --> Registered: 2.01 Created with Location
    Registered --> Registered: Update before lifetime expires
    Registered --> Registering: Lifetime expired or Update failed
    Registered --> Deregistered: De-register
    Registered --> Bootstrapping: Server unreachable or credentials invalid
    Deregistered --> [*]
```

#### Bootstrap

Bootstrapping delivers the **Server** and **Security** object instances a client needs before it can register with its management server. The 1.x specifications describe several modes:

1. **Factory bootstrap:** credentials burned in during manufacturing.
2. **Smartcard bootstrap:** credentials read from a secure element or UICC.
3. **Client-initiated bootstrap:** the client contacts a Bootstrap Server (a default URI or from provisioning) and sends Bootstrap-Request.
4. **Server-initiated bootstrap** (1.1+): the Bootstrap Server pushes configuration to a known client.

The Bootstrap Server writes Security (object 0) and Server (object 1) instances, optionally deletes old ones, and ends with Bootstrap-Finish.

#### Registration

```mermaid
sequenceDiagram
    participant C as LwM2M Client
    participant S as LwM2M Server
    C->>S: POST /rd?ep=press7-gw&lt=300&lwm2m=1.1&b=U  payload: </1/0>,</3/0>,</3303/0>
    S-->>C: 2.01 Created, Location-Path /rd/5a3f
    S->>C: GET /3/0 (Read Device object)
    C-->>S: 2.05 Content (TLV or SenML CBOR)
    S->>C: GET /3303/0/5700 Observe=0
    C-->>S: 2.05 Content Observe=1 value 22.5
    C->>S: 2.05 Notify Observe=2 value 22.9
    C->>S: POST /rd/5a3f (Update)
    S-->>C: 2.04 Changed
    C->>S: DELETE /rd/5a3f (De-register)
    S-->>C: 2.02 Deleted
```

Registration parameters:

| Parameter | Meaning |
| --- | --- |
| `ep` | Endpoint client name (unique identifier) |
| `lt` | Lifetime in seconds; the client must update before it expires, or the server treats it as unregistered |
| `lwm2m` | LwM2M version supported |
| `b` | Binding mode: `U` UDP, `T` TCP, `S` SMS, `N` non-IP, with `Q` for queue mode in 1.0 |
| `Q` | Queue mode flag |
| `sms` | MSISDN for SMS wake-up |

The payload of the Register request is a CoRE Link Format list of supported objects and instances.

**Registration lifetime and update overhead.** With lifetime $L$ seconds and a single update per period, the number of registration updates per day is:

$$U = \frac{86400}{L}$$

A lifetime of 300 s yields 288 updates per day, while 86400 s yields 1. Long lifetimes save battery and airtime but delay failure detection, because the server does not know the device is gone until the lifetime expires. NAT mappings for UDP can expire sooner than the lifetime, so devices behind NAT often update more frequently or use queue mode [Inference: the right value depends on the operator's NAT timeout and the application's tolerance for stale registrations].

#### Queue Mode

Battery-powered devices that sleep most of the time use **Queue Mode**. The client wakes, registers or updates, may receive pending requests the server has queued, and then sleeps again. The server must hold requests until the client reports it is awake (for example, through an Update, or an SMS or NIDD trigger). This pattern reduces energy use but makes server-initiated commands asynchronous.

### Information Reporting and Observation Attributes

The server controls notification behavior using **Write-Attributes** on resources or objects:

| Attribute | Meaning |
| --- | --- |
| `pmin` | Minimum period between notifications (seconds) |
| `pmax` | Maximum period; a notification is sent even if nothing changed |
| `gt` | Notify when the value crosses above this threshold |
| `lt` | Notify when the value crosses below this threshold |
| `st` | Step: notify only when the value changes by at least this amount |
| `epmin`, `epmax` | Evaluation-period variants (1.1+) |

For a reading with a deadband of $\delta$ (the `st` value), the client notifies only when:

$$|x_{t} - x_{last}| \ge \delta$$

subject to the `pmin` and `pmax` timers. This produces report-by-exception behavior and limits network traffic.

### Data Formats

| Format | Content-Format ID | Notes |
| --- | --- | --- |
| Plain text | 0 | Single resource values |
| Opaque | 42 | Binary single resource |
| CBOR | 60 | Single value in 1.1+ |
| SenML JSON | 110 | Composite and multi-resource payloads (1.1+) |
| SenML CBOR | 112 | Compact multi-resource payload (1.1+) |
| LwM2M TLV | 11542 | Compact binary tree of resources (1.0 default) |
| LwM2M JSON | 11543 | Legacy JSON format (1.0) |

**Example: SenML JSON for a Send operation**

```json
[
  {"bn": "/3303/0/", "bt": 1790000000, "n": "5700", "v": 22.5},
  {"n": "5701", "vs": "Cel"}
]
```

SenML uses compact keys: `bn` base name, `bt` base time, `n` name, `v` numeric value, `vs` string value, `vb` boolean value.

### Firmware Update (Object 5)

The Firmware Update object coordinates over-the-air updates.

| Resource | ID | Meaning |
| --- | --- | --- |
| Package | 0 | Push the firmware image directly (Write, usually block-wise) |
| Package URI | 1 | Pull the image from a URI (CoAP, HTTP, or HTTPS) |
| Update | 2 | Execute to apply the downloaded image |
| State | 3 | Idle, Downloading, Downloaded, Updating |
| Update Result | 5 | Success or specific error codes |
| Supported Delivery Method | 9 | Push, pull, or both |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Downloading: Write Package URI or Package
    Downloading --> Downloaded: Image complete and verified
    Downloading --> Idle: Download failed
    Downloaded --> Updating: Execute Update
    Updating --> Idle: Reboot, result recorded
    Downloaded --> Idle: Write empty Package URI to cancel
```

Firmware images should be signed and verified on the device before activation. LwM2M defines the orchestration, not the image format or signature scheme, so the integrity mechanism is device and vendor specific. Later versions add Software Management (object 9) and the multi-component Advanced Firmware Update patterns.

### LwM2M Security

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Transport | DTLS 1.2 or later (UDP), TLS 1.2 or later (TCP) | Mandatory in the specification for production |
| Credential modes | PSK, Raw Public Key, X.509 Certificate, plus No Security (testing only) | Mode set in Security object resource 2 |
| Bootstrap security | PSK or certificate, with the bootstrap server as trust anchor | Includes the `Bootstrap-Server` flag in object 0 |
| Authorization | **Access Control** object (2) per object instance and server | Limits what each server may do |
| Object security | OSCORE (1.2) | End-to-end protection through intermediaries |
| Device identity | PSK identity or certificate subject | Unique per device |

**Hardening checklist**

- Use unique per-device credentials and never ship a shared default key.
- Prefer certificates or hardware-protected key storage (secure element, TPM, or a UICC) over keys in plain flash.
- Restrict write and execute rights through Access Control, particularly for Firmware Update, Reboot, and Factory Reset.
- Verify firmware signatures on-device and protect against rollback.
- Rate-limit unauthenticated UDP and use DTLS cookies to limit amplification.
- Monitor registration anomalies (rapid re-registration, endpoint name collisions).

### Practical Examples

#### Example: CoAP Server and Client (Python, `aiocoap`)

This sketch uses the `aiocoap` library. APIs vary by version.

```python
# server.py
import asyncio
import json
import aiocoap
import aiocoap.resource as resource
from aiocoap import Message, Code

class Temperature(resource.ObservableResource):
    def __init__(self):
        super().__init__()
        self.value = 22.5

    def update(self, new_value):
        self.value = new_value
        self.updated_state()                 # notify observers

    async def render_get(self, request):
        payload = json.dumps({"v": self.value, "u": "Cel"}).encode()
        return Message(code=Code.CONTENT, payload=payload, content_format=50)

    async def render_put(self, request):
        self.update(float(json.loads(request.payload)["v"]))
        return Message(code=Code.CHANGED)

async def main():
    root = resource.Site()
    root.add_resource(['.well-known', 'core'],
                      resource.WKCResource(root.get_resources_as_linkheader))
    temp = Temperature()
    root.add_resource(['sensors', 'temp'], temp)
    await aiocoap.Context.create_server_context(root)
    t = 0
    while True:
        await asyncio.sleep(5)
        t += 1
        temp.update(22.5 + t * 0.1)

asyncio.run(main())
```

```python
# client.py
import asyncio
from aiocoap import Context, Message, Code

async def main():
    ctx = await Context.create_client_context()

    # Simple GET
    req = Message(code=Code.GET, uri="coap://localhost/sensors/temp")
    resp = await ctx.request(req).response
    print("GET:", resp.code, resp.payload.decode())

    # Observe: receive notifications
    req = Message(code=Code.GET, uri="coap://localhost/sensors/temp", observe=0)
    pr = ctx.request(req)
    first = await pr.response
    print("First:", first.payload.decode())
    async for notification in pr.observation:
        print("Notify:", notification.payload.decode())

asyncio.run(main())
```

**Output**

Illustrative console output (values and timing will vary):



```
GET: 2.05 Content {"v": 22.5, "u": "Cel"}
First: {"v": 22.5, "u": "Cel"}
Notify: {"v": 22.6, "u": "Cel"}
Notify: {"v": 22.7, "u": "Cel"}
```

#### Example: Command-Line CoAP (libcoap)

```bash
# Discover resources
coap-client -m get coap://device.local/.well-known/core

# Read, then write
coap-client -m get coap://device.local/sensors/temp
coap-client -m put -t 50 -e '{"v":23.0}' coap://device.local/sensors/temp

# Observe for 60 seconds
coap-client -m get -s 60 coap://device.local/sensors/temp

# DTLS with a pre-shared key
coap-client -m get -k 'secretPSK' -u 'press7-id' coaps://device.local/sensors/temp
```

Command names, flags, and defaults differ between libcoap versions.

#### Example: LwM2M Client Object Definition (Wakaama-Style C Sketch)

This outlines how an embedded client exposes a Temperature object. Real libraries (Eclipse Wakaama, Eclipse Leshan Client, Zephyr's LwM2M engine, AVSystem Anjay) have different APIs.

```c
/* Resource IDs for object 3303 */
#define RES_SENSOR_VALUE 5700
#define RES_SENSOR_UNITS 5701

static uint8_t temp_read(lwm2m_context_t *ctx, uint16_t instance_id,
                         int *num_data, lwm2m_data_t **data_array,
                         lwm2m_object_t *obj) {
    if (*num_data == 0) {                  /* read whole instance */
        *data_array = lwm2m_data_new(2);
        *num_data = 2;
        (*data_array)[0].id = RES_SENSOR_VALUE;
        (*data_array)[1].id = RES_SENSOR_UNITS;
    }
    for (int i = 0; i < *num_data; i++) {
        switch ((*data_array)[i].id) {
        case RES_SENSOR_VALUE:
            lwm2m_data_encode_float(read_temperature_celsius(), &(*data_array)[i]);
            break;
        case RES_SENSOR_UNITS:
            lwm2m_data_encode_string("Cel", &(*data_array)[i]);
            break;
        default:
            return COAP_404_NOT_FOUND;
        }
    }
    return COAP_205_CONTENT;
}
```

#### Example: Running an LwM2M Server and Interacting with It (Eclipse Leshan)

```bash
# Start the Leshan demo server (listens on 5683 UDP and 5684 DTLS, web UI on 8080)
java -jar leshan-server-demo.jar

# Start the Leshan demo client against it
java -jar leshan-client-demo.jar -u localhost -n press7-gw
```

Leshan's web UI lets an operator browse the registered client's objects, read `3303/0/5700`, write attributes, and start an observation. Leshan also exposes a REST API for integration. Option names and ports are version-dependent.

#### Example: Registration Request (Wire View)



```
CON POST coap://lwm2m.example.com:5684/rd
  Uri-Path: rd
  Content-Format: 40 (application/link-format)
  Uri-Query: ep=press7-gw
  Uri-Query: lt=300
  Uri-Query: lwm2m=1.1
  Uri-Query: b=U
  Payload: </>;rt="oma.lwm2m";ct=112, </1/0>, </3/0>, </3303/0>

2.01 Created
  Location-Path: rd
  Location-Path: 5a3f
```

### CoAP and LwM2M Compared with MQTT and HTTP

| Aspect | CoAP | LwM2M | MQTT | HTTP/REST |
| --- | --- | --- | --- | --- |
| Model | Request/response, observe | Managed object model over CoAP | Publish/subscribe via broker | Request/response |
| Transport | UDP (also TCP, WebSockets) | CoAP bindings (UDP, TCP, SMS, non-IP, MQTT, HTTP in 1.2) | TCP, WebSockets | TCP |
| Intermediary | Optional proxy | Server (and bootstrap server) | Required broker | Optional proxy |
| Device management | Not defined | Built in (firmware, config, monitoring) | Not defined | Not defined |
| Semantic layer | Generic resources | Standard object registry | None (topics are free-form) | None |
| Sleepy devices | Good (no connection) | Queue mode, registration lifetime | Persistent connection or session | Poor |
| Typical use | Constrained sensor APIs | Cellular and constrained fleet management | Telemetry streams | Web integration |

CoAP and LwM2M are well suited to cellular IoT (NB-IoT, LTE-M), where UDP and DTLS Connection IDs avoid frequent costly handshakes, but this choice, and any energy numbers for a specific deployment, should be validated by measurement.

### Industry 4.0 Integration Patterns

- **Field-to-platform management:** LwM2M manages a fleet of battery sensors, handling credentials, firmware, and configuration.
- **Gateway aggregation:** an edge gateway exposes legacy devices as LwM2M objects (LwM2M Gateway in 1.2) or CoAP resources, then forwards over a single secured uplink.
- **Protocol bridging:** an LwM2M server republishes received Notify and Send data into an MQTT broker or message bus for plant-wide consumption, mapping object paths to topics.
- **Digital twin synchronization:** observed resources update a twin, while Write and Execute operations (for example `Power Control` object 3312) apply commands from the twin back to the device.
- **Information models:** LwM2M objects can be aligned with Asset Administration Shell submodels or OPC UA companion types through a mapping layer [Inference: this is a common design approach, and no single standard mapping is universal].

### Common Pitfalls

- **Treating CoAP as pub/sub:** plain CoAP has no broker, and Observe is a per-client subscription to a single resource.
- **Default retransmission timers on slow links:** long round trips cause premature retransmissions and duplicate processing.
- **Ignoring NAT timeouts:** a registration lifetime longer than the NAT binding lifetime makes the server unable to reach the client. Use Update messages, DTLS Connection ID, or queue mode.
- **Unbounded observations:** each observation consumes server and client state. Cancel stale ones and use `pmin`/`pmax`.
- **Ignoring block-wise limits:** large payloads over UDP can fragment and fail. Use Block1 and Block2.
- **Reusing Message IDs or tokens predictably:** weak tokens allow response spoofing. Use unpredictable tokens.
- **Shipping `No Security` mode or shared PSKs:** a compromised key exposes the whole fleet.
- **Allowing every server access to all objects:** configure Access Control, especially for Firmware Update and Reboot.
- **Assuming all LwM2M features exist:** clients may implement only a subset of operations or versions. Check the Register `lwm2m` version and discover supported objects.
- **Hard-coding object IDs from memory:** use the current OMA registry.
- **Ignoring DTLS handshake cost on sleepy devices:** frequent full handshakes drain batteries, so use session resumption or Connection ID where supported.
- **Large registration payloads:** listing hundreds of instances inflates the Register message. Use compact object lists.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| CON request never answered | Packet loss, firewall or NAT blocking UDP, server down | Retransmission logs, port 5683/5684 reachability, packet capture |
| 4.04 Not Found | Wrong path or resource not exposed | `/.well-known/core`, URI segments |
| 4.05 Method Not Allowed | Operation not permitted on resource (for example Write to a read-only resource) | Resource access mode in the object definition |
| 4.01 Unauthorized | Missing credentials or Access Control denial | Security object, ACL instance, DTLS identity |
| DTLS handshake fails | Mismatched credentials, cipher suites, or clock (certificates) | Server logs, PSK identity, certificate validity |
| LwM2M client registers then disappears | Lifetime expired, NAT binding closed, Update failing | `lt` value, Update interval, keepalive strategy |
| No notifications received | Observation not active, `pmin`/`pmax` too long, device asleep | Observation list, attributes, queue mode state |
| Firmware download stalls | Block size too large for path, lost blocks, Package URI unreachable | Block2 exchange, URI reachability, MTU |
| Wrong value decoding | Content-Format mismatch (TLV versus SenML) | Content-Format option, negotiated version |

Useful tools include Wireshark (CoAP and DTLS dissectors; decrypted traffic or lab keys needed), `libcoap` and `aiocoap` clients, Eclipse Leshan and Wakaama test servers and clients, and the OMA LwM2M interoperability test events and test suites.

**Conclusion**

CoAP gives constrained devices a compact, REST-style protocol over UDP, with optional reliability, observation for push notifications, block-wise transfer for larger bodies, and multicast discovery through CoRE Link Format. LwM2M builds on CoAP to supply what fleets of field devices need beyond data transport: a standardized object model, secure bootstrapping, registration with lifetimes and queue mode, controlled observation, and standardized firmware update and monitoring. Together they suit battery-powered and cellular-connected assets in Industry 4.0, while brokered protocols such as MQTT and AMQP often handle the higher tiers, with gateways or the LwM2M server bridging between them. Reliable deployments depend on strong per-device security (DTLS, OSCORE, Access Control), timer tuning for the actual network, careful use of observation and block-wise transfer, and verification of which specification versions and features each client and server implements.

**Related Topics**

- OSCORE and EDHOC for end-to-end constrained-device security
- DTLS 1.3 and Connection ID for cellular IoT
- SenML, CBOR, and compact data modeling for constrained payloads
- CoAP Resource Directory and group communication
- LwM2M object design and OMA Object Registry authoring
- Firmware update architectures (SUIT manifests, RFC 9019)
- NB-IoT and LTE-M power saving (PSM and eDRX) with CoAP and LwM2M
- Eclipse Leshan, Wakaama, and Anjay client/server implementations
- Bridging LwM2M to MQTT, OPC UA, and digital twin platforms
- Comparing CoAP, MQTT, AMQP, and OPC UA PubSub for industrial IoT
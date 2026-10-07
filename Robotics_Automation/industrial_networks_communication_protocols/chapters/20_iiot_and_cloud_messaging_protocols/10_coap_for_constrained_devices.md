## CoAP for Constrained Devices


### Overview and Positioning

The **Constrained Application Protocol (CoAP)**, defined in RFC 7252 by the IETF CoRE (Constrained RESTful Environments) working group, is a specialized RESTful application protocol for **constrained nodes** (low-power microcontrollers with small RAM/flash) and **constrained networks** (lossy, low-bandwidth links such as IEEE 802.15.4, LoRaWAN, and NB-IoT). It keeps the REST model of HTTP (resources identified by URIs, manipulated with GET, POST, PUT, DELETE) but replaces the verbose text encoding and TCP dependency with a compact binary format carried over UDP.

CoAP is commonly used for:

- Wireless sensor and actuator networks in building automation, process plants, and smart metering
- Device management of cellular IoT endpoints (for example, through OMA LwM2M)
- Mesh networks such as Thread, where CoAP carries management and application traffic
- Edge-to-gateway telemetry where an MQTT-style TCP session is too costly to maintain

**Key Points**

- **Compact:** a 4-byte fixed header; the smallest useful request fits in well under 20 bytes.
- **UDP-based with optional reliability:** Confirmable (CON) messages are retransmitted with exponential backoff; Non-confirmable (NON) messages are fire-and-forget.
- **RESTful and proxy-friendly:** URIs, methods, response codes, Content-Format, caching (Max-Age, ETag), and a standardized HTTP mapping (RFC 8075).
- **Built-in discovery:** `/.well-known/core` (CoRE Link Format, RFC 6690) and Resource Directories.
- **Push and large-transfer extensions:** Observe (RFC 7641) for server-initiated notifications and Block-wise transfer (RFC 7959) for payloads larger than one datagram.
- **Security by layering:** DTLS (`coaps://`), or end-to-end object security with OSCORE (RFC 8613).
- **Multicast capable:** group requests over IP multicast, which TCP-based protocols cannot do.

### Constrained Node Classes

RFC 7228 classifies constrained devices, which drives implementation choices.

| Class | Approximate RAM | Approximate flash | Typical implications |
| --- | --- | --- | --- |
| **Class 0** | much less than 10 KiB | much less than 100 KiB | Usually cannot run a full IP stack with security; often sits behind a gateway |
| **Class 1** | about 10 KiB | about 100 KiB | Can run CoAP over UDP with lightweight security; cannot afford full HTTP/TLS stacks |
| **Class 2** | about 50 KiB | about 250 KiB | Can run CoAP with DTLS or OSCORE and a fuller feature set; still benefits from CoAP over HTTP |

Constrained **networks** add their own limits: small frames (IEEE 802.15.4 has a 127-byte PHY payload), high packet loss, asymmetric links, duty-cycle regulations, and devices that sleep most of the time.

### Standards Family

| Specification | Purpose |
| --- | --- |
| **RFC 7252** | Core CoAP: messaging, request/response, options, codes, DTLS binding |
| **RFC 7641** | Observe: resource state subscription and notifications |
| **RFC 7959** | Block-wise transfers (Block1/Block2 options) |
| **RFC 8323** | CoAP over TCP, TLS, and WebSockets, with signaling messages |
| **RFC 6690** | CoRE Link Format for resource discovery |
| **RFC 9176** | CoRE Resource Directory (registration and lookup) |
| **RFC 8075** | HTTP-CoAP mapping for cross-protocol proxies |
| **RFC 8132** | PATCH, iPATCH, and FETCH methods |
| **RFC 9175** | Echo and Request-Tag options; freshness and request-binding security |
| **RFC 8974** | Extended token length |
| **RFC 7967** | No-Response option |
| **RFC 8516** | 4.29 Too Many Requests response code |
| **RFC 8613** | OSCORE: end-to-end protection of CoAP messages |
| **RFC 9528** | EDHOC: lightweight authenticated key exchange (often used to derive OSCORE contexts) |
| **RFC 9146** | DTLS Connection ID |
| **RFC 9200** | ACE: authentication and authorization framework for constrained environments |
| **RFC 8428 / RFC 8949** | SenML sensor data format and CBOR binary encoding |
| **RFC 8824** | SCHC compression of CoAP headers for LPWAN |
| **RFC 7390** | Group communication for CoAP (experimental) |
| **RFC 9177** | Quick (non-confirmable) block-wise transfer |
| **RFC 7228** | Constrained node terminology |

Several of these RFCs update RFC 7252, so verify current revisions and errata when implementing.

### Architecture and Protocol Stack

CoAP is often described as two sub-layers:

- **Messaging layer:** deals with UDP unreliability and duplication using message types (CON, NON, ACK, RST) and Message IDs.
- **Request/response layer:** carries methods and response codes, matching responses to requests using **Tokens**.

```mermaid
flowchart LR
    subgraph Constrained["Constrained network: 6LoWPAN, Thread, NB-IoT, LoRaWAN with SCHC"]
        S1["Sensor node: CoAP server"]
        S2["Actuator node: CoAP server"]
        S3["Sleepy node: CoAP client"]
    end
    BR["Border router: IPv6 routing"]
    PX["CoAP proxy, cache, Resource Directory"]
    GW["Edge gateway: CoAP to MQTT, HTTP, OPC UA"]
    CL["Cloud platform: LwM2M server, broker, analytics"]
    S1 --> BR
    S2 --> BR
    S3 --> BR
    BR --> PX
    PX --> GW
    GW --> CL
    CL -.->|"commands, configuration"| GW
    GW -.->|"coap and coaps requests"| S2
```

A typical protocol stack on a constrained node:

| Layer | Examples |
| --- | --- |
| Application | CoAP resources, LwM2M objects, application CBOR/SenML payloads |
| Security | DTLS 1.2 or 1.3 (`coaps`), or OSCORE at the CoAP layer |
| Transport | UDP (default), TCP/TLS/WebSocket (RFC 8323) |
| Network | IPv6 (6LoWPAN adaptation, RFC 4944 and RFC 6282), IPv4 |
| Link/PHY | IEEE 802.15.4, BLE (IPSP), LoRaWAN (with SCHC), NB-IoT/LTE-M, Wi-Fi HaLow, PLC |

Both roles, client and server, can exist on the same node, which is what makes CoAP suitable for machine-to-machine communication without a broker.

### URIs and Transport Bindings

| URI scheme | Transport | Default port |
| --- | --- | --- |
| `coap://` | UDP | 5683 |
| `coaps://` | DTLS over UDP | 5684 |
| `coap+tcp://` | TCP | 5683 |
| `coaps+tcp://` | TLS over TCP | 5684 |
| `coap+ws://` / `coaps+ws://` | WebSocket / secure WebSocket | 80 / 443 |

A URI such as `coap://[fd00::1]:5683/sensors/temp?unit=c` is decomposed into options: the destination host and port come from the socket address (Uri-Host and Uri-Port are omitted when they match), **each path segment becomes one Uri-Path option**, and **each query argument becomes one Uri-Query option**.

Multicast addresses: IPv4 `224.0.1.187` and IPv6 `ff0x::fd` (All CoAP Nodes).

### Message Model

#### Message Types

| Type | Value | Meaning |
| --- | --- | --- |
| **CON** (Confirmable) | 0 | Must be acknowledged; retransmitted until ACK or RST arrives or the retry limit is hit |
| **NON** (Non-confirmable) | 1 | No acknowledgment; used for loss-tolerant telemetry and multicast |
| **ACK** | 2 | Acknowledges a CON; may carry a piggybacked response |
| **RST** | 3 | Reset: the receiver cannot process the message (for example, an unknown CON or an unwanted notification) |

An **empty message** (Code 0.00, no token, no options, no payload) is used as an empty ACK, as an RST, or as a **CoAP ping** (an empty CON that elicits an RST).

#### Message Format (UDP)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="CoAP over UDP message layout (svg_diagram)">
<title>CoAP over UDP Message Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">CoAP over UDP: Message Layout (svg_diagram)</text>
<text x="60" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">bit 0</text>
<text x="100" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">2</text>
<text x="140" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">4</text>
<text x="220" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">8</text>
<text x="380" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">16</text>
<text x="700" y="50" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">31</text>
<rect x="60" y="58" width="40" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="80" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Ver</text>
<rect x="100" y="58" width="40" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="120" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">T</text>
<rect x="140" y="58" width="80" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="180" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">TKL</text>
<rect x="220" y="58" width="160" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="300" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Code (class.detail)</text>
<rect x="380" y="58" width="320" height="50" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="540" y="88" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Message ID (16 bits)</text>
<rect x="60" y="108" width="640" height="40" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="380" y="133" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Token (0 to 8 bytes, length given by TKL)</text>
<rect x="60" y="148" width="640" height="44" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="380" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Options (0 or more): Delta (4 bits), Length (4 bits), [ext. Delta], [ext. Length], Value</text>
<rect x="60" y="192" width="100" height="44" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="110" y="219" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">0xFF marker</text>
<rect x="160" y="192" width="540" height="44" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="430" y="219" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Payload (optional; the rest of the datagram)</text>
<text x="60" y="262" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Ver = 1. Type T: 0 CON, 1 NON, 2 ACK, 3 RST. TKL values 9 to 15 are reserved (message format error).</text>
<text x="60" y="280" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Code = 3-bit class + 5-bit detail: 0.xx request, 2.xx success, 4.xx client error, 5.xx server error.</text>
<text x="60" y="298" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Message ID matches ACK/RST to CON/NON and detects duplicates; Token matches responses to requests.</text>
<text x="60" y="316" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">The fixed header is 4 bytes; the payload marker is present only when a payload follows.</text>
</svg>

**Message ID** identifies a message exchange at the messaging layer (ACK/RST matching and duplicate detection). **Token** identifies a request/response pair at the request/response layer and persists across separate responses and Observe notifications. A payload marker followed by a zero-length payload is a format error.

#### Options

Options are encoded as a **delta from the previous option number**, which keeps ascending-sorted options compact.

- First byte: Option Delta (4 bits) and Option Length (4 bits).
- A nibble of 13 means one extension byte follows (value is nibble-extension plus 13). A nibble of 14 means two extension bytes follow (value plus 269). A nibble of 15 is reserved; `0xFF` as a whole byte is the payload marker.
- Order on the wire: extended delta bytes, extended length bytes, then the option value.

Option number properties are encoded in the number itself:

- **Odd number:** Critical (an unrecognized critical option causes a 4.02 Bad Option for requests, or rejection of a response).
- **Second bit set:** Unsafe-to-forward (a proxy that does not understand it must not forward).
- **Bits pattern `0x1c` in the low five bits:** NoCacheKey (excluded from the cache key).

| Number | Option | Notes |
| --- | --- | --- |
| 1 | If-Match | Conditional on an ETag match (prevents lost updates) |
| 3 | Uri-Host | Only when it differs from the destination address |
| 4 | ETag | Resource state identifier for validation |
| 5 | If-None-Match | Conditional create |
| 6 | Observe | RFC 7641; 0 = register, 1 = deregister; 24-bit sequence number in notifications |
| 7 | Uri-Port | Only when it differs from the destination port |
| 8 | Location-Path | Path of a created resource |
| 9 | OSCORE | RFC 8613 |
| 11 | Uri-Path | One per path segment |
| 12 | Content-Format | Numeric media type and encoding identifier |
| 14 | Max-Age | Freshness lifetime in seconds (default 60) |
| 15 | Uri-Query | One per query argument |
| 17 | Accept | Preferred response Content-Format |
| 20 | Location-Query | Query of a created resource |
| 23 | Block2 | Response payload blocks |
| 27 | Block1 | Request payload blocks |
| 28 | Size2 | Total response size indication |
| 35 | Proxy-Uri | Absolute URI for a forward proxy |
| 39 | Proxy-Scheme | Scheme for proxy use, with Uri-Host/Path/Query |
| 60 | Size1 | Total request size indication |
| 252 | Echo | RFC 9175; freshness and address validation |
| 258 | No-Response | RFC 7967; suppress classes of responses |
| 292 | Request-Tag | RFC 9175; identifies fragments of a block-wise request |

#### Methods

| Code | Method | Safe | Idempotent | Purpose |
| --- | --- | --- | --- | --- |
| 0.01 | GET | Yes | Yes | Retrieve a representation |
| 0.02 | POST | No | No | Process or create (server-defined semantics) |
| 0.03 | PUT | No | Yes | Create or replace |
| 0.04 | DELETE | No | Yes | Delete |
| 0.05 | FETCH | Yes | Yes | Retrieve a selected part using a request body (RFC 8132) |
| 0.06 | PATCH | No | No | Partial modification (RFC 8132) |
| 0.07 | iPATCH | No | Yes | Idempotent partial modification (RFC 8132) |

#### Response Codes

| Code | Name | HTTP analogue |
| --- | --- | --- |
| 2.01 | Created | 201 |
| 2.02 | Deleted | 204 |
| 2.03 | Valid | 304 |
| 2.04 | Changed | 200 or 204 |
| 2.05 | Content | 200 |
| 2.31 | Continue (block-wise) | no direct analogue |
| 4.00 | Bad Request | 400 |
| 4.01 | Unauthorized | 401 |
| 4.02 | Bad Option | 400 |
| 4.03 | Forbidden | 403 |
| 4.04 | Not Found | 404 |
| 4.05 | Method Not Allowed | 405 |
| 4.06 | Not Acceptable | 406 |
| 4.08 | Request Entity Incomplete | no direct analogue |
| 4.12 | Precondition Failed | 412 |
| 4.13 | Request Entity Too Large | 413 |
| 4.15 | Unsupported Content-Format | 415 |
| 4.29 | Too Many Requests | 429 |
| 5.00 | Internal Server Error | 500 |
| 5.01 | Not Implemented | 501 |
| 5.03 | Service Unavailable | 503 |
| 5.04 | Gateway Timeout | 504 |

#### Content-Formats

| ID | Media type |
| --- | --- |
| 0 | `text/plain; charset=utf-8` |
| 40 | `application/link-format` |
| 41 | `application/xml` |
| 42 | `application/octet-stream` |
| 50 | `application/json` |
| 60 | `application/cbor` |
| 110 | `application/senml+json` |
| 112 | `application/senml+cbor` |

For constrained devices, **CBOR** (RFC 8949) and **SenML+CBOR** (RFC 8428) are the usual payload encodings: they are binary, self-describing, and substantially smaller than JSON.

### Byte-Level Example

**Example**

A client sends a CON GET for `/temperature` and receives a piggybacked 2.05 Content response.

Request (17 bytes):

| Bytes | Meaning |
| --- | --- |
| `41` | Ver = 1, Type = 0 (CON), TKL = 1 |
| `01` | Code 0.01 (GET) |
| `7D 34` | Message ID 0x7D34 |
| `71` | Token 0x71 |
| `BB` | Option delta 11 (Uri-Path), length 11 |
| `74 65 6D 70 65 72 61 74 75 72 65` | ASCII `temperature` |

Response (13 bytes):

| Bytes | Meaning |
| --- | --- |
| `61` | Ver = 1, Type = 2 (ACK), TKL = 1 |
| `45` | Code 2.05 (class 2, detail 5) |
| `7D 34` | Same Message ID (ACK matching) |
| `71` | Same Token (response matching) |
| `C0` | Option delta 12 (Content-Format), length 0 (value 0 = `text/plain`) |
| `FF` | Payload marker |
| `32 32 2E 35 20 43` | ASCII `22.5 C` |

An Observe registration for the same resource adds an Observe option with value 0 (delta 6, zero length) before Uri-Path:



```
41 01 7D 35 71 60 5B 74 65 6D 70 65 72 61 74 75 72 65
                ^^ ^^
|  Uri-Path, delta 5 (11 - 6), length 11
                Observe, delta 6, length 0 (value 0 = register)
```

### Reliability and Message Exchange Patterns

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    Note over C,S: 1. Piggybacked response
    C->>S: CON GET /temperature (MID 0x7d34, Token 0x71)
    S->>C: ACK 2.05 Content (MID 0x7d34, Token 0x71, payload 22.5)
    Note over C,S: 2. Separate response
    C->>S: CON GET /slow (MID 0x7d35, Token 0x72)
    S->>C: ACK empty (MID 0x7d35)
    Note over S: Server prepares the result
    S->>C: CON 2.05 Content (MID 0x9a01, Token 0x72)
    C->>S: ACK empty (MID 0x9a01)
    Note over C,S: 3. Lost request and retransmission
    C-xS: CON GET /temperature (MID 0x7d36) lost
    Note over C: Timeout T0 expires, retransmit with the same MID
    C->>S: CON GET /temperature (MID 0x7d36)
    S->>C: ACK 2.05 Content (MID 0x7d36)
    Note over C,S: 4. Non-confirmable request and response
    C->>S: NON GET /temperature (MID 0x7d37, Token 0x73)
    S->>C: NON 2.05 Content (MID 0x5c10, Token 0x73)
```

**Piggybacked response:** the response rides inside the ACK. This is the common case and the cheapest.

**Separate response:** if the server cannot answer quickly, it sends an empty ACK (so the client stops retransmitting), then later sends a CON or NON response carrying the same Token.

**Duplicate detection:** if the server's ACK is lost, the client retransmits with the **same Message ID**. The server must recognize the duplicate, not execute the request twice, and resend the stored response. Duplicate state has to be kept for `EXCHANGE_LIFETIME` (see the table below).

#### Retransmission Model

Transmission parameters defined by RFC 7252 (default values):

| Parameter | Default | Meaning |
| --- | --- | --- |
| `ACK_TIMEOUT` | 2 s | Base retransmission timeout |
| `ACK_RANDOM_FACTOR` | 1.5 | Randomization range for the initial timeout |
| `MAX_RETRANSMIT` | 4 | Maximum retransmissions of a CON |
| `NSTART` | 1 | Maximum simultaneous outstanding interactions per peer |
| `DEFAULT_LEISURE` | 5 s | Spread for multicast response delays |
| `PROBING_RATE` | 1 byte/s | Average data rate toward a silent peer |

Let $T_A$ = `ACK_TIMEOUT`, $\rho$ = `ACK_RANDOM_FACTOR`, and $N$ = `MAX_RETRANSMIT`. The initial timeout is drawn uniformly:

$$T_0 \in [\,T_A,\; T_A\rho\,]$$

After each timeout the wait doubles, so the $k$-th wait is $T_0 \cdot 2^{k}$. Derived timing values:

$$\text{MAX\_TRANSMIT\_SPAN} = T_A\,(2^{N}-1)\,\rho = 2 \cdot 15 \cdot 1.5 = 45\ \text{s}$$



$$\text{MAX\_TRANSMIT\_WAIT} = T_A\,(2^{N+1}-1)\,\rho = 2 \cdot 31 \cdot 1.5 = 93\ \text{s}$$

With `MAX_LATENCY` = 100 s and `PROCESSING_DELAY` = `ACK_TIMEOUT` = 2 s:

$$\text{EXCHANGE\_LIFETIME} = \text{MAX\_TRANSMIT\_SPAN} + 2\cdot\text{MAX\_LATENCY} + \text{PROCESSING\_DELAY} = 247\ \text{s}$$

Worked retransmission schedule for a CON that is never acknowledged:

| Event | $T_0 = 2$ s (minimum) | $T_0 = 3$ s (maximum) |
| --- | --- | --- |
| Initial transmission | 0 s | 0 s |
| 1st retransmission | 2 s | 3 s |
| 2nd retransmission | 6 s | 9 s |
| 3rd retransmission | 14 s | 21 s |
| 4th retransmission | 30 s | 45 s |
| Give up (transmission failure) | 62 s | 93 s |

The NON message lifetime is `NON_LIFETIME` = `MAX_TRANSMIT_SPAN` + `MAX_LATENCY` = 145 s with defaults. Constrained deployments often tune these constants (especially `ACK_TIMEOUT`) to the link RTT, but parameter changes must stay conservative enough not to cause congestion. Behavior and defaults may vary by stack, and some stacks use non-default values in their profiles.

#### Congestion Control

CoAP's congestion control is deliberately simple:

- **`NSTART` = 1:** a client keeps only one outstanding CON/request to a given server at a time.
- **Exponential backoff** on retransmissions.
- **Rate limiting** toward unresponsive peers (`PROBING_RATE`).
- **Leisure delays** for multicast responses, so that many responders do not collide.

Advanced algorithms (such as CoCoA, which estimates RTT to adapt timeouts) exist as IETF work; check their current status before depending on them.

### Resource Discovery

#### Well-Known Core

Every CoAP server can expose `/.well-known/core`, returning the list of resources in **CoRE Link Format** (RFC 6690), which is a constrained form of HTTP `Link` headers with resource attributes:

| Attribute | Meaning |
| --- | --- |
| `rt` | Resource type (semantic label) |
| `if` | Interface description |
| `ct` | Supported content-format(s) |
| `sz` | Maximum expected size |
| `obs` | Resource can be observed |
| `title` | Human-readable title |

**Example**



```
GET coap://[fd00::1]/.well-known/core
```

**Output**



```
</temperature>;rt="temperature-c";if="sensor";ct=0;obs,
</setpoint>;rt="setpoint";if="parameter";ct=0,
</valve/1>;rt="valve";if="actuator";ct=60,
</fw>;rt="firmware";sz=262144
```

Server-side filtering is possible with queries: `GET /.well-known/core?rt=temperature-c` returns only matching links. Multicast discovery (a NON GET sent to `ff02::fd`) lets a client find all CoAP nodes on a link; responders delay their replies by a random leisure interval.

#### Resource Directory

A **Resource Directory (RD)** (RFC 9176) stores links registered by endpoints, which is important for sleepy devices and for networks where multicast is unavailable.

**Example**



```
POST coap://rd.example.com/.well-known/rd?ep=node1&lt=86400&d=plant-a
Content-Format: 40 (application/link-format)

</temperature>;rt="temperature-c";obs
```

**Output**



```
2.01 Created
Location-Path: rd/4521
```

- The endpoint refreshes the registration before the lifetime (`lt`) expires (the default lifetime is 90000 s in RFC 9176).
- Clients look up resources through the lookup interface, for example `GET /.well-known/rd-lookup/res?rt=temperature-c`.

### Observe

The **Observe** extension (RFC 7641) lets a client subscribe to a resource with one request and receive a stream of notifications, avoiding polling.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: CON GET /temperature Observe=0 Token 0x71
    S->>C: ACK 2.05 Content Observe=12 Token 0x71 payload 22.5
    Note over S: Resource state changes
    S->>C: NON 2.05 Content Observe=13 Token 0x71 payload 22.9
    S->>C: NON 2.05 Content Observe=14 Token 0x71 payload 23.4
    Note over S: At least one CON notification is sent roughly every 24 hours
    S->>C: CON 2.05 Content Observe=15 Token 0x71 payload 23.1
    C->>S: ACK empty
    C->>S: CON GET /temperature Observe=1 Token 0x71
    S->>C: ACK 2.05 Content Token 0x71 payload 23.1
```

Mechanics:

- **Register:** GET with Observe = 0. The server adds the client (endpoint plus Token) to the resource's observer list.
- **Notifications:** each is a normal response carrying the registration Token and an Observe option with a 24-bit sequence number.
- **Deregister:** GET with Observe = 1 and the same Token; or the client answers a notification with RST; or a CON notification goes unanswered until the server gives up.
- **Freshness:** `Max-Age` tells the client how long the last notification is considered fresh. If it expires without a new notification, the client may re-register.
- **Liveness check:** a server should send a CON notification at least every 24 hours to verify the client is still interested.
- **Congestion:** only the latest state matters, so a server should not queue stale notifications behind an unacknowledged CON (this is consistent with `NSTART`).

Ordering of notifications that may arrive out of order: let $V_1$, $V_2$ be the 24-bit sequence numbers and $T_1$, $T_2$ their reception times. A notification 2 is newer than notification 1 if

$$(V_1 < V_2 \wedge V_2 - V_1 < 2^{23}) \;\vee\; (V_1 > V_2 \wedge V_1 - V_2 > 2^{23}) \;\vee\; (T_2 > T_1 + 128\ \text{s})$$

Observe over UDP through NATs depends on the NAT binding staying alive, so sparse notifications may require keepalives (for example, periodic CON notifications, a DTLS Connection ID with a suitable refresh, or CoAP ping). Notification attributes such as minimum and maximum reporting periods or value thresholds are not part of core Observe; they come from higher-level specifications (for example, LwM2M's `pmin`, `pmax`, `gt`, `lt`, and `st`).

### Block-Wise Transfer

A CoAP message must fit into a single datagram, so larger representations (firmware images, configuration blobs, log files) are split using **Block1** (request payload) and **Block2** (response payload).

The option value encodes three fields: block number `NUM`, the more-blocks flag `M`, and size exponent `SZX`.

$$B = 2^{SZX+4},\quad SZX \in \{0,\dots,6\} \Rightarrow B \in \{16, 32, 64, 128, 256, 512, 1024\}\ \text{bytes}$$



$$\text{byte offset} = NUM \cdot B, \qquad \text{number of blocks} = \left\lceil \frac{L}{B} \right\rceil$$

For a 200-byte representation and $SZX=2$ ($B = 64$): $\lceil 200/64 \rceil = 4$ blocks. SZX = 7 is reserved (used as BERT, bulk transfer, in CoAP over reliable transports).

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    Note over C,S: Block2 download of a 200 byte resource with 64 byte blocks
    C->>S: CON GET /fw/info
    S->>C: ACK 2.05 Block2 NUM=0 M=1 SZX=2 Size2=200
    C->>S: CON GET /fw/info Block2 NUM=1 SZX=2
    S->>C: ACK 2.05 Block2 NUM=1 M=1 SZX=2
    C->>S: CON GET /fw/info Block2 NUM=2 SZX=2
    S->>C: ACK 2.05 Block2 NUM=2 M=1 SZX=2
    C->>S: CON GET /fw/info Block2 NUM=3 SZX=2
    S->>C: ACK 2.05 Block2 NUM=3 M=0 SZX=2
    Note over C,S: Block1 upload of a 200 byte configuration with 64 byte blocks
    C->>S: CON PUT /config Block1 NUM=0 M=1 SZX=2
    S->>C: ACK 2.31 Continue Block1 NUM=0 M=1 SZX=2
    C->>S: CON PUT /config Block1 NUM=1 M=1 SZX=2
    S->>C: ACK 2.31 Continue Block1 NUM=1 M=1 SZX=2
    C->>S: CON PUT /config Block1 NUM=2 M=1 SZX=2
    S->>C: ACK 2.31 Continue Block1 NUM=2 M=1 SZX=2
    C->>S: CON PUT /config Block1 NUM=3 M=0 SZX=2
    S->>C: ACK 2.04 Changed Block1 NUM=3 M=0 SZX=2
```

Practical rules:

- Each block request is independent, so servers can stay **stateless** for Block2 GETs, which suits constrained servers.
- A server may answer with a smaller SZX than requested; the client continues with the server's size.
- Use **ETag** to detect a resource that changed mid-transfer, and **Request-Tag** (RFC 9175) to keep different block-wise request bodies from being mixed up.
- Error cases: 4.08 (missing or out-of-order blocks), 4.13 (too large), 4.02 (bad option).
- Sequential CON blocks cost roughly one round trip each, so an idealized transfer time is about $\lceil L/B \rceil \cdot RTT$. For 2,000 bytes at $B=64$ and $RTT = 100$ ms, that is $32 \cdot 0.1 = 3.2$ s [Inference: assumes no loss and no additional delays].

### Caching and Proxying

- **Freshness:** a response is fresh for `Max-Age` seconds (default 60 s).
- **Validation:** a client sends an ETag option; if unchanged, the server returns **2.03 Valid** (no payload), saving bandwidth.
- **Cache key:** method, URI, and request options, except those flagged NoCacheKey.
- **Forward proxy:** the client sends Proxy-Uri (or Proxy-Scheme plus Uri options) to the proxy, which fetches and caches.
- **Reverse proxy:** appears as the origin server; it can front sleepy devices so that their data stays available while they are asleep.
- **Cross-protocol proxy:** HTTP-CoAP mapping (RFC 8075) lets web clients read CoAP resources, translating methods, codes, and Content-Formats.

### CoAP over TCP, TLS, and WebSockets

RFC 8323 defines CoAP for environments where UDP is blocked (firewalls, NAT timeouts) or where a reliable stream already exists.

Differences from UDP:

- **No Type and no Message ID.** Reliability is provided by the transport.
- **A Length field** in the header (because streams have no datagram boundaries), with extended-length bytes for larger messages.
- **Signaling messages** (Code class 7):

| Code | Message | Purpose |
| --- | --- | --- |
| 7.01 | CSM (Capabilities and Settings) | Announces Max-Message-Size and Block-Wise-Transfer support |
| 7.02 | Ping | Liveness check (peer answers Pong) |
| 7.03 | Pong | Response to Ping |
| 7.04 | Release | Orderly connection shutdown |
| 7.05 | Abort | Fatal error, connection closing |

- **BERT** (Block-wise Extension for Reliable Transports): block sizes that are multiples of 1024 bytes.
- **Observe notifications** are ordered by the stream, so the reordering logic is simpler.

TCP suits gateway-to-cloud legs and firewall traversal, while UDP remains preferable on the constrained last hop because TCP state, handshakes, and head-of-line blocking are costly on lossy low-power links.

### Security

#### Security Modes

| Mode | Mechanism |
| --- | --- |
| **NoSec** | No protection; acceptable only on physically isolated, trusted networks |
| **PreSharedKey** | DTLS with pre-shared keys (mandatory cipher suite in RFC 7252: `TLS_PSK_WITH_AES_128_CCM_8`) |
| **RawPublicKey** | DTLS with raw public keys (mandatory suite: `TLS_ECDHE_ECDSA_WITH_AES_128_CCM_8`) |
| **Certificate** | DTLS with X.509 certificates |

The RFC 7252 mandatory suites are dated, and RFC 7925 gives TLS/DTLS profiles for IoT; current deployments should follow up-to-date profile guidance. DTLS 1.3 is specified in RFC 9147.

#### DTLS Considerations

- **Handshake cost:** multi-flight, which can be significant on duty-cycled radios; use **session resumption** and, where supported, the **DTLS Connection ID** (RFC 9146), which lets a session survive IP address or port changes (NAT rebinding, cellular re-attach).
- **Record overhead:** with AES-CCM-8 in DTLS 1.2, about 29 bytes per record (13-byte record header, 8-byte explicit nonce, 8-byte tag).
- **Hop-by-hop protection only:** DTLS terminates at each proxy, so proxies see cleartext.

#### OSCORE (Object Security for Constrained RESTful Environments)

OSCORE protects CoAP messages **end-to-end at the application layer** using COSE with AEAD, independent of the transport (UDP, TCP, or even multiple hops through proxies).

- The sensitive parts of the message (method/code, most options, payload) are **encrypted and integrity-protected** into a COSE object carried as the payload; an **OSCORE option** (number 9) carries the compressed COSE header (sender sequence number and key ID).
- **Security context:** master secret, sender ID, recipient ID, optional ID context, and replay window. Keys derive with HKDF.
- **Overhead:** typically on the order of 10 to 20 bytes per message [Inference; depends on key ID and sequence number lengths], usually smaller than a DTLS record.
- **Benefit for sleepy devices:** no handshake state and no connection to maintain [Inference: generally lighter than DTLS for intermittent exchanges].
- **Critical pitfall:** the sender sequence number is used to form the AEAD nonce. It must be **persisted in non-volatile storage** (or recovered with the procedures in RFC 8613) so that a reboot never reuses a nonce under the same key.
- **Key establishment:** pre-provisioned or derived with **EDHOC** (RFC 9528); authorization via ACE (RFC 9200).

#### Other Security Issues

- **Amplification and spoofing:** UDP responses larger than requests enable reflection attacks. Mitigations include the **Echo** option (RFC 9175) to verify the source address and freshness, and limiting unauthenticated response size.
- **Token randomization:** without a security layer, tokens should be unpredictable (at least 32 bits of randomness is the RFC 7252 guidance) to resist off-path response spoofing.
- **Multicast:** responses to group requests should be rate-limited; secure group communication needs dedicated mechanisms (for example, Group OSCORE drafts, verify their status).
- **Rate limiting:** servers can return 4.29 Too Many Requests.

Security adds CPU, memory, and latency cost. Measure on the target hardware rather than assuming.

### Payload Design for Constrained Links

**Example**

A temperature reading as JSON versus CBOR versus SenML+CBOR:

| Encoding | Content | Approximate size |
| --- | --- | --- |
| Plain text | `22.5` | 4 bytes |
| JSON | `{"n":"temp","v":22.5,"u":"Cel"}` | 31 bytes |
| SenML+CBOR | map with base name, name, unit, value (integer keys) | about 20 bytes [Inference: depends on field choices] |

The size difference matters because each byte consumes airtime: the time on air is $t_{air} = 8L / R$. For a 100-byte frame at 250 kbit/s (IEEE 802.15.4, 2.4 GHz), $t_{air} = 800 / 250000 = 3.2$ ms [Inference: ignores CSMA backoff, link-layer ACKs, and preamble]. Keeping messages within a single frame avoids 6LoWPAN fragmentation, which multiplies loss probability because one lost fragment loses the whole datagram.

As a rule of thumb, a 127-byte IEEE 802.15.4 frame leaves roughly 80 to 100 bytes for IPv6, UDP, and CoAP after MAC headers and link-layer security, and block sizes of 32 or 64 bytes are commonly used on such links [Inference; depends on addressing and compression].

### Group Communication and Multicast

- Requests sent to a multicast group address **must be NON**; there can be many responses.
- Responders wait a random interval (bounded by leisure) before replying to avoid collisions.
- Safe, idempotent methods (GET) are appropriate; unsafe group actions (for example, PUT to actuators) require careful design since there is no per-recipient reliability.
- RFC 7390 defines group communication (experimental). Multicast reliability over lossy wireless is weak, and network-level multicast (MPL in Thread and RPL networks) varies.

### Sleepy Devices and Power

Devices that sleep cannot receive unsolicited requests. Common patterns:

| Pattern | How it works |
| --- | --- |
| **Device as client** | The node wakes, POSTs or PUTs its data to a server, then sleeps. |
| **Proxy or mirror** | A cache or intermediary serves the last known value while the device sleeps. |
| **Resource Directory** | The device registers and refreshes; clients discover and use the registration. |
| **LwM2M Queue Mode** | The device signals that it may be offline; the server queues commands until the device checks in. |
| **Cellular power modes** | PSM and eDRX on NB-IoT/LTE-M define when the device is reachable. |
| **Synchronized wakeups** | Mesh networks such as Thread use scheduled or polled parent mechanisms for sleepy end devices. |

Energy considerations:

- Use **NON** for telemetry where occasional loss is acceptable, and **CON** for commands and alarms.
- Avoid unnecessary handshakes (DTLS resumption, OSCORE).
- Batch readings into one SenML payload.
- Bound retransmissions to the application's tolerance.

### LPWAN and Header Compression

For very low bandwidth links (LoRaWAN, Sigfox-class, NB-IoT with tight budgets), **SCHC** (Static Context Header Compression, RFC 8724, with CoAP rules in RFC 8824) compresses IPv6, UDP, and CoAP headers to a few bytes by using shared static contexts. Options and Token can be elided when they match a known rule, which can reduce a CoAP request to a rule ID plus variable values. Support depends on the radio network stack and the LPWAN vendor.

### Ecosystem: LwM2M and Other Profiles

| Ecosystem | Role of CoAP |
| --- | --- |
| **OMA LwM2M** | Device management and service enablement. Objects, instances, and resources map to URI paths like `/3/0/0` (Device object); defines Bootstrap, Registration, Device Management, and Information Reporting interfaces. Uses CoAP with DTLS or OSCORE, Observe, and block-wise. |
| **Thread** | Uses CoAP for network management and commissioning functions [Inference: details vary by Thread version]. |
| **OCF (Open Connectivity Foundation)** | RESTful resource model over CoAP with CBOR payloads. |
| **Resource directory and ACE deployments** | IETF CoRE and ACE profiles for constrained authorization. |

Public-cloud IoT hubs generally expose MQTT or HTTPS, so a CoAP protocol adapter or LwM2M server (for example, Eclipse Hono's CoAP adapter or Eclipse Leshan) usually sits between devices and the platform [Inference: verify current native CoAP support for any specific cloud service].

### Practical Examples

#### Example: Command-Line Clients

The option names below are for libcoap's `coap-client` and aiocoap's `aiocoap-client`. Options and behavior may vary by version.

```bash
# Discover resources
coap-client -m get coap://[fd00::1]/.well-known/core

# Read a resource
coap-client -m get coap://[fd00::1]/temperature

# Observe for 60 seconds
coap-client -m get -s 60 coap://[fd00::1]/temperature

# Update a setpoint
coap-client -m put -e "72.0" coap://[fd00::1]/setpoint

# Secured request with a pre-shared key (DTLS)
coap-client -m get -u plant-client -k 0123456789abcdef coaps://[fd00::1]/temperature

# Equivalent aiocoap commands
aiocoap-client coap://[fd00::1]/temperature
aiocoap-client --observe coap://[fd00::1]/temperature
aiocoap-client -m PUT --payload "72.0" coap://[fd00::1]/setpoint
```

#### Example: Python Server and Client (aiocoap)

The API follows the `aiocoap` package and may change between releases.

```python
# server.py
import asyncio
import random

import aiocoap
import aiocoap.resource as resource
from aiocoap import Code, Message


class Temperature(resource.ObservableResource):
    """Observable sensor resource: notifies observers when the value changes."""

    def __init__(self):
        super().__init__()
        self.value = 22.5

    async def run(self):
        while True:
            await asyncio.sleep(5)
            self.value = round(self.value + random.uniform(-0.3, 0.3), 1)
            self.updated_state()          # triggers Observe notifications

    async def render_get(self, request):
        return Message(payload=str(self.value).encode(), content_format=0)


class Setpoint(resource.Resource):
    """Writable parameter resource."""

    def __init__(self):
        super().__init__()
        self.value = b"70.0"

    async def render_get(self, request):
        return Message(payload=self.value, content_format=0)

    async def render_put(self, request):
        self.value = request.payload
        return Message(code=Code.CHANGED)


async def main():
    root = resource.Site()
    root.add_resource(
        [".well-known", "core"],
        resource.WKCResource(root.get_resources_as_linkheader),
    )
    temperature = Temperature()
    root.add_resource(["temperature"], temperature)
    root.add_resource(["setpoint"], Setpoint())

    await aiocoap.Context.create_server_context(root, bind=("::", 5683))
    asyncio.create_task(temperature.run())
    await asyncio.get_running_loop().create_future()   # run forever


asyncio.run(main())
```

```python
# client.py
import asyncio

import aiocoap
from aiocoap import Code, Message


async def main():
    ctx = await aiocoap.Context.create_client_context()

    # One-shot GET
    response = await ctx.request(
        Message(code=Code.GET, uri="coap://localhost/temperature")
    ).response
    print("GET:", response.code, response.payload.decode())

    # PUT
    response = await ctx.request(
        Message(code=Code.PUT, uri="coap://localhost/setpoint", payload=b"73.5")
    ).response
    print("PUT:", response.code)

    # Observe
    request = ctx.request(
        Message(code=Code.GET, uri="coap://localhost/temperature", observe=0)
    )
    first = await request.response
    print("Initial:", first.payload.decode())
    count = 0
    async for notification in request.observation:
        print("Notification:", notification.payload.decode())
        count += 1
        if count >= 3:
            request.observation.cancel()
            break


asyncio.run(main())
```

**Output**

```text
GET: 2.05 Content 22.5
PUT: 2.04 Changed
Initial: 22.5
Notification: 22.8
Notification: 22.6
Notification: 22.9
```

#### Example: Minimal C Encoder and Parser

This self-contained sketch shows the wire format without a library. It lacks full bounds checking, so use a vetted library for production firmware.

```c
#include <stdint.h>
#include <stddef.h>
#include <string.h>

#define COAP_VER 1
enum { COAP_CON = 0, COAP_NON = 1, COAP_ACK = 2, COAP_RST = 3 };
#define COAP_CODE(cls, det) ((uint8_t)(((cls) \<\< 5) | (det)))
#define COAP_GET COAP_CODE(0, 1)
#define OPT_URI_PATH 11

/* Write one option; *prev tracks the previous option number (delta coding). */
static size_t put_option(uint8_t *buf, uint16_t *prev, uint16_t num,
                         const uint8_t *val, uint16_t len)
{
    uint16_t delta = num - *prev;
    uint8_t *p = buf + 1;
    uint8_t d_nib, l_nib;

    if (delta < 13)       { d_nib = (uint8_t)delta; }
    else if (delta < 269) { d_nib = 13; *p++ = (uint8_t)(delta - 13); }
    else                  { d_nib = 14; *p++ = (uint8_t)((delta - 269) \>\> 8);
                                        *p++ = (uint8_t)((delta - 269) & 0xFF); }

    if (len < 13)         { l_nib = (uint8_t)len; }
    else if (len < 269)   { l_nib = 13; *p++ = (uint8_t)(len - 13); }
    else                  { l_nib = 14; *p++ = (uint8_t)((len - 269) >> 8);
                                        *p++ = (uint8_t)((len - 269) & 0xFF); }

    buf[0] = (uint8_t)((d_nib \<\< 4) | l_nib);
    memcpy(p, val, len);
    *prev = num;
    return (size_t)(p - buf) + len;
}

/* Build a CON GET for a path given as segments, e.g. {"sensors","temp"}. */
size_t coap_build_get(uint8_t *out, uint16_t mid,
                      const uint8_t *token, uint8_t tkl,
                      const char *const *segs, size_t nseg)
{
    size_t n = 0;
    uint16_t prev = 0;

    out[n++] = (uint8_t)((COAP_VER << 6) | (COAP_CON << 4) | (tkl & 0x0F));
    out[n++] = COAP_GET;
    out[n++] = (uint8_t)(mid \>\> 8);
    out[n++] = (uint8_t)(mid & 0xFF);
    memcpy(&out[n], token, tkl);
    n += tkl;

    for (size_t i = 0; i < nseg; i++)
        n += put_option(&out[n], &prev, OPT_URI_PATH,
                        (const uint8_t *)segs[i], (uint16_t)strlen(segs[i]));
    return n;
}

typedef struct {
    uint8_t type, tkl, code;
    uint16_t mid;
    const uint8_t *token;
    const uint8_t *payload;
    size_t payload_len;
} coap_msg_t;

/* Parse header, walk options, locate payload. Returns 0 on success. */
int coap_parse(const uint8_t *b, size_t len, coap_msg_t *m)
{
    if (len < 4 || (b[0] >> 6) != COAP_VER) return -1;
    m->type = (b[0] >> 4) & 0x03;
    m->tkl  = b[0] & 0x0F;
    if (m->tkl > 8 || len < 4u + m->tkl) return -1;   /* TKL 9..15 reserved */
    m->code = b[1];
    m->mid  = (uint16_t)((b[2] << 8) | b[3]);
    m->token = &b[4];
    m->payload = NULL;
    m->payload_len = 0;

    size_t i = 4 + m->tkl;
    uint16_t opt_num = 0;

    while (i < len && b[i] != 0xFF) {
        uint16_t delta = b[i] >> 4, olen = b[i] & 0x0F;
        i++;
        if (delta == 15 || olen == 15) return -1;
        if (delta == 13)      { if (i >= len) return -1;     delta = b[i++] + 13; }
        else if (delta == 14) { if (i + 1 >= len) return -1; delta = (uint16_t)(((b[i] << 8) | b[i + 1]) + 269); i += 2; }
        if (olen == 13)       { if (i >= len) return -1;     olen = b[i++] + 13; }
        else if (olen == 14)  { if (i + 1 >= len) return -1; olen = (uint16_t)(((b[i] << 8) | b[i + 1]) + 269); i += 2; }
        if (i + olen > len) return -1;

        opt_num += delta;
        /* Option number opt_num has its value at &b[i], length olen.
           Reject unknown critical options (odd numbers) in a real server. */
        i += olen;
    }
    if (i < len) {                       /* b[i] == 0xFF payload marker */
        if (i + 1 >= len) return -1;     /* marker with empty payload is an error */
        m->payload = &b[i + 1];
        m->payload_len = len - i - 1;
    }
    return 0;
}
```

Calling `coap_build_get` with token `{0x71}`, MID `0x7D34`, and segment `{"temperature"}` produces the 17-byte request from the byte-level example.

### Example: Industrial Sensor Network Design

A wireless monitoring network in a process plant uses Thread/6LoWPAN nodes reporting through a border router to an edge gateway.

| Resource | Methods | Message type | Content-Format | Design notes |
| --- | --- | --- | --- | --- |
| `/sensors/tt101/temp` | GET, Observe | NON notifications plus a periodic CON | 112 (SenML+CBOR) | Max-Age set slightly above the reporting period so stale data is detectable |
| `/actuators/valve1/pos` | GET, PUT | CON | 60 (CBOR) | PUT with If-Match and ETag to prevent conflicting writers; secured with DTLS or OSCORE |
| `/config` | FETCH, iPATCH | CON | 60 (CBOR) | Partial retrieval and idempotent updates keep payloads small |
| `/alarm` (gateway resource) | POST from device | CON | 112 | The device is the client, so it can sleep; confirmed delivery, retransmission bounded by policy |
| `/fw` | PUT (Block1) | CON | 42 (octet-stream) | SZX = 2 (64-byte blocks) on the wireless segment; hash and manifest verification in the update layer |
| `/.well-known/core` | GET | CON or multicast NON | 40 | Plus registration at a Resource Directory |

Rationale:

- Telemetry tolerates loss, so NON with Observe avoids the overhead of acknowledgments, plus a periodic CON for liveness and NAT binding.
- Alarms and actuator commands must be confirmed, so CON is used.
- Security (DTLS or OSCORE) is enabled for actuator and configuration resources, and never NoSec on a shared network.
- The gateway translates to MQTT or OPC UA toward upstream systems.

### Interworking with Other Protocols

Refreshers: **MQTT** is a broker-based publish-subscribe protocol over TCP; **MQTT-SN** is its UDP-oriented variant for sensor networks; **HTTP** is the web's TCP-based request/response protocol; **OPC UA** is the industrial client/server and pub/sub framework with a rich information model.

| Aspect | CoAP | HTTP/1.1 | MQTT | MQTT-SN | OPC UA |
| --- | --- | --- | --- | --- | --- |
| Transport | UDP (also TCP/TLS/WS) | TCP | TCP | UDP, others | TCP (binary), PubSub over UDP/broker |
| Model | REST, client/server, Observe push | REST, client/server | Broker pub/sub | Broker pub/sub via gateway | Client/server with an information model, plus PubSub |
| Minimum overhead | 4-byte header | Hundreds of bytes typical | 2-byte fixed header | Small | Larger |
| Reliability | CON/ACK at messaging layer | TCP | TCP plus QoS 0/1/2 | QoS levels | TCP-based sessions |
| Multicast | Yes | No | No | Limited by design | Limited (PubSub) |
| Discovery | `/.well-known/core`, RD, multicast | Out of band | Broker address configured | Gateway advertisement | Discovery services |
| Best fit | Constrained devices, LLNs, device management | Web and cloud APIs | Telemetry through a broker | Very constrained nodes | Plant-level semantic interoperability |

Common integration patterns:

- **CoAP to HTTP cross-proxy** (RFC 8075) exposes constrained devices to web clients.
- **CoAP to MQTT bridge:** the gateway subscribes (Observe) to CoAP resources and republishes to broker topics such as `plant/line1/tt101`, flattening resource paths into topic hierarchies.
- **CoAP to OPC UA gateway:** map resources to OPC UA nodes and variables; note that the two information models differ and mapping is application-specific.
- **LwM2M server** in the cloud for fleet device management over cellular links.

### Implementations

| Stack | Language and target |
| --- | --- |
| libcoap | C; POSIX and embedded; DTLS via OpenSSL, GnuTLS, mbedTLS, or TinyDTLS |
| nanocoap (RIOT) | C; RIOT OS |
| Zephyr CoAP | C; Zephyr RTOS |
| Contiki-NG CoAP (Erbium) | C; Contiki-NG |
| Eclipse Californium | Java; clients, servers, and DTLS |
| aiocoap | Python (asyncio) |
| go-coap | Go |
| Eclipse Wakaama, Anjay | C; LwM2M clients |
| Eclipse Leshan | Java; LwM2M server and client |

This list is representative, not exhaustive, and maintenance status and feature coverage (Observe, block-wise, OSCORE, TCP) should be verified for the chosen version.

### Troubleshooting

| Symptom | Likely causes |
| --- | --- |
| No response at all | Wrong port or scheme (`coap` versus `coaps`); firewall blocking UDP 5683/5684; NAT binding expired; server bound to the wrong interface or address family |
| Discovery by multicast returns nothing | Multicast not forwarded by the network; wrong scope (`ff02::fd` link-local only); responders delayed by leisure; device asleep |
| Repeated 4.02 Bad Option | Unsupported critical option (for example, OSCORE or Block-wise not implemented); option ordering errors in a hand-built encoder |
| 4.15 Unsupported Content-Format | Accept or Content-Format mismatch; server only provides CBOR |
| 4.13 or fragmented-IP loss | Payload exceeds the path MTU; use Block-wise and smaller SZX |
| Block-wise download corrupted | Resource changed mid-transfer (no ETag check); out-of-order handling; 4.08 on Block1 |
| Duplicate command execution | Non-idempotent POST with lost ACK and no server-side duplicate detection; Message ID cache too small |
| Observe stops after idle time | NAT or firewall dropped the UDP mapping; no CON keepalive; observer removed after a failed CON |
| DTLS handshake failures | Mismatched cipher suites, PSK identity/key, or certificate validation; MTU issues with handshake flights; clock problems in certificate checks |
| OSCORE 4.01 or decryption failure | Sequence number or replay-window desynchronization after a reboot; wrong sender/recipient IDs |
| Excess battery drain | Overly frequent CON, long retransmission runs on a bad link, frequent handshakes, unbatched messages |

Useful tools include Wireshark (CoAP dissector), `coap-client` and `aiocoap-client`, and simulators such as Cooja (Contiki-NG) for mesh behavior.

### Design Best Practices

1. Choose the message type by data class: NON for loss-tolerant telemetry, CON for commands, alarms, and configuration.
2. Keep every message within a single link-layer frame where possible; use CBOR or SenML+CBOR and short resource paths.
3. Use Observe instead of polling, and set `Max-Age` to reflect the expected update rate.
4. Use Block-wise only when needed, with block sizes matched to the link, and validate with ETag.
5. Make handlers idempotent where possible (PUT and iPATCH over POST and PATCH), and keep duplicate-detection state for the duration required.
6. Randomize tokens, bound retransmissions, and respect `NSTART`.
7. Secure by default (DTLS with Connection ID, or OSCORE plus EDHOC), and protect non-volatile counters used for nonce generation.
8. Put sleepy devices behind a proxy, Resource Directory, or LwM2M Queue Mode.
9. Register resources with a Resource Directory and expose accurate link attributes.
10. Test failure paths: packet loss, duplicate delivery, NAT rebinding, device reboot, and a server reboot with stale observers.

**Conclusion**

CoAP brings the REST architecture to constrained devices and lossy networks through a compact binary format, optional reliability over UDP, and extensions for push notifications, large transfers, discovery, and multicast. Its design makes it a natural fit for sensor and actuator networks, device management, and any link where a TCP/HTTP stack or a persistent broker connection is too costly. Correct deployments rely on choosing message types deliberately, tuning timing to the link, bounding state on the device, securing traffic with DTLS or OSCORE, and bridging cleanly to broker, web, and industrial backends through gateways.

**Related Topics**

- OSCORE, EDHOC, and ACE authorization for constrained devices
- DTLS 1.3 and the Connection ID for NAT traversal and sleepy nodes
- CoRE Resource Directory design and lookup interfaces
- OMA LwM2M objects, registration, queue mode, and bootstrapping
- CoAP over TCP, TLS, and WebSockets (RFC 8323) and BERT
- Quick Block-wise transfer (RFC 9177) and firmware update architectures (SUIT)
- SCHC header compression for LPWAN
- 6LoWPAN, RPL, and Thread networking with CoAP
- SenML, CBOR, and CoRAL data modeling
- Group communication and secure multicast for CoAP
- CoAP-to-MQTT, HTTP, and OPC UA gateway design
- CoAP congestion control extensions and performance benchmarking
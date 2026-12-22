## HTTP, REST, and WebSockets


### Overview

**HTTP** (Hypertext Transfer Protocol) is the request/response application protocol of the web. **REST** (Representational State Transfer) is an architectural style, defined by Roy Fielding in his 2000 doctoral dissertation, for designing networked applications on top of HTTP. **WebSockets** (RFC 6455) provide a persistent, full-duplex channel between client and server that starts as an HTTP request and then switches to a framed, bidirectional protocol.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, these three technologies form the *integration and presentation tier*. Machines, gateways, and brokers expose or consume data over HTTP APIs. MES, ERP, historians, cloud platforms, and digital twins integrate through REST interfaces. Browser dashboards, HMIs, and alarm consoles receive live updates over WebSockets. Constrained field devices usually prefer CoAP or MQTT, but the web stack is the common language of IT/OT convergence.

**Key Points**

- HTTP is stateless and request/response: the client always initiates, and the server answers.
- REST is a set of constraints (client/server, stateless, cacheable, uniform interface, layered system, optional code on demand), not a protocol or a standard. An API is "RESTful" to the degree it follows them.
- WebSockets add server push and low-latency bidirectional messaging, which plain HTTP request/response cannot provide without polling workarounds.
- Alternatives for server push exist: long polling, Server-Sent Events (SSE), and HTTP/2 or HTTP/3 streaming. Choose by direction of traffic, proxy compatibility, and client support.
- Defaults, header handling, and limits vary by server, proxy, and library, so verify against the products you deploy.

### Positioning in an Industrial Stack

| Tier | Typical Protocols | Role of HTTP, REST, WebSockets |
| --- | --- | --- |
| Field and device | Fieldbus, OPC UA, Modbus, CoAP | Rarely used directly on constrained nodes; embedded devices with enough resources may host small REST endpoints |
| Edge and gateway | MQTT, OPC UA, CoAP | Gateways expose configuration and status as REST, and forward data upstream |
| Plant integration | AMQP, MQTT, Kafka | REST for synchronous queries and commands between services |
| Enterprise and cloud | REST, GraphQL, gRPC | Primary integration style between MES, ERP, analytics, and cloud services |
| Presentation | HTTP, WebSockets, SSE | Dashboards and HMIs subscribe to live data |

### HTTP Fundamentals

#### Request/Response Model

An HTTP exchange consists of a **request** (method, target, headers, optional body) and a **response** (status code, headers, optional body). HTTP is **stateless**: each request carries everything the server needs, so servers can be scaled horizontally and intermediaries can cache or route freely. State such as sessions is layered on top using tokens or cookies.



```
GET /api/v1/machines/press7/status HTTP/1.1
Host: plant.example.com
Accept: application/json
Authorization: Bearer eyJhbGciOi...
```



```
HTTP/1.1 200 OK
Content-Type: application/json
Cache-Control: max-age=5
ETag: "a1b2c3"

{"machine":"press7","state":"RUNNING","temperature":71.4,"unit":"C"}
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>HTTP Request/Response Path in an Industrial Deployment (svg_diagram)</title>
<rect width="760" height="300" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">HTTP Request/Response Path in an Industrial Deployment (svg_diagram)</text>
<rect x="20" y="90" width="130" height="64" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="85" y="116" text-anchor="middle" font-weight="bold" fill="#0d47a1">Client</text>
<text x="85" y="134" text-anchor="middle" fill="#263238">Dashboard / MES</text>
<rect x="210" y="90" width="130" height="64" rx="6" fill="#fff3e0" stroke="#e65100" />
<text x="275" y="116" text-anchor="middle" font-weight="bold" fill="#bf360c">Reverse Proxy</text>
<text x="275" y="134" text-anchor="middle" fill="#263238">TLS, cache, auth</text>
<rect x="400" y="90" width="130" height="64" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="465" y="116" text-anchor="middle" font-weight="bold" fill="#4a148c">API Service</text>
<text x="465" y="134" text-anchor="middle" fill="#263238">REST handlers</text>
<rect x="590" y="90" width="140" height="64" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="660" y="116" text-anchor="middle" font-weight="bold" fill="#1b5e20">Data Sources</text>
<text x="660" y="134" text-anchor="middle" fill="#263238">Historian, DB, OPC UA</text>
<line x1="150" y1="112" x2="208" y2="112" stroke="#37474f" stroke-width="1.5" marker-end="url(#httpArrow)" />
<line x1="340" y1="112" x2="398" y2="112" stroke="#37474f" stroke-width="1.5" marker-end="url(#httpArrow)" />
<line x1="530" y1="112" x2="588" y2="112" stroke="#37474f" stroke-width="1.5" marker-end="url(#httpArrow)" />
<line x1="208" y1="138" x2="152" y2="138" stroke="#37474f" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#httpArrow)" />
<line x1="398" y1="138" x2="342" y2="138" stroke="#37474f" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#httpArrow)" />
<line x1="588" y1="138" x2="532" y2="138" stroke="#37474f" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#httpArrow)" />
<text x="180" y="82" text-anchor="middle" font-size="10" fill="#37474f">request</text>
<text x="180" y="168" text-anchor="middle" font-size="10" fill="#37474f">response</text>
<text x="380" y="240" text-anchor="middle" fill="#37474f">Solid arrows are requests; dashed arrows are responses. Intermediaries may cache or terminate TLS.</text>
</svg>

#### Methods

| Method | Semantics | Safe | Idempotent | Typical Industrial Use |
| --- | --- | --- | --- | --- |
| GET | Retrieve a representation | Yes | Yes | Read machine state, fetch history |
| HEAD | GET without a body | Yes | Yes | Check existence or ETag |
| POST | Process or create; not idempotent by default | No | No | Create a work order, submit a command |
| PUT | Create or fully replace | No | Yes | Replace a configuration document |
| PATCH | Partial update | No | Not guaranteed | Change one setpoint |
| DELETE | Remove | No | Yes | Remove a subscription or job |
| OPTIONS | Describe communication options | Yes | Yes | CORS preflight |

**Safe** means the method does not change server state. **Idempotent** means repeating the request has the same effect as sending it once. This matters for retries: a client can safely retry a timed-out PUT, but retrying a POST can duplicate an action unless the API uses an **idempotency key**.

#### Status Codes

| Class | Meaning | Common Codes |
| --- | --- | --- |
| 1xx | Informational | 101 Switching Protocols (used by WebSocket upgrade) |
| 2xx | Success | 200 OK, 201 Created, 202 Accepted, 204 No Content |
| 3xx | Redirection | 301 Moved Permanently, 304 Not Modified, 307/308 redirects that preserve the method |
| 4xx | Client error | 400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found, 409 Conflict, 412 Precondition Failed, 415 Unsupported Media Type, 422 Unprocessable Content, 429 Too Many Requests |
| 5xx | Server error | 500 Internal Server Error, 502 Bad Gateway, 503 Service Unavailable, 504 Gateway Timeout |

Use **202 Accepted** for long-running operations (for example, starting a batch), returning a status resource the client can poll.

#### Headers

| Header | Purpose |
| --- | --- |
| `Content-Type`, `Accept` | Declare and negotiate representation formats |
| `Authorization` | Credentials (for example `Bearer` tokens) |
| `Cache-Control`, `ETag`, `Last-Modified`, `If-None-Match`, `If-Match` | Caching and conditional requests |
| `Content-Length`, `Transfer-Encoding` | Body framing |
| `Retry-After` | Tells a client when to retry (with 429 or 503) |
| `Location` | URI of a created resource or a redirect target |
| `Idempotency-Key` | Client-supplied key for safe POST retries (widely used convention, standardization has been in progress) |
| `Origin`, `Access-Control-*` | Cross-origin resource sharing (CORS) |
| `Upgrade`, `Connection` | Protocol switch requests (WebSocket handshake in HTTP/1.1) |

#### Protocol Versions

| Version | Transport | Key Characteristics |
| --- | --- | --- |
| HTTP/1.1 (RFC 9112) | TCP | Text-based, persistent connections, one in-flight request per connection (pipelining is rarely used), head-of-line blocking at the request level |
| HTTP/2 (RFC 9113) | TCP | Binary framing, multiplexed streams on one connection, HPACK header compression, no WebSocket `Upgrade` mechanism (WebSockets over HTTP/2 use extended CONNECT, RFC 8441) |
| HTTP/3 (RFC 9114) | QUIC over UDP | Streams are independent so packet loss on one does not block others, faster connection setup, connection migration across networks |

HTTP/3 can help on lossy or mobile links such as cellular gateways, but benefits depend on network conditions and implementation support [Inference: gains are most visible on high-latency or lossy paths and may be small on stable plant LANs].

#### Cost of a Request

A rough lower bound on the time for a fresh HTTPS request over HTTP/1.1 with TLS 1.3 is:

$$T_{first} \approx RTT_{TCP} + RTT_{TLS} + RTT_{req} = 3 \cdot RTT$$

TLS 1.3 needs one round trip for the handshake, and TCP needs one for connection setup, before the request itself travels. A reused (keep-alive) connection costs only $1 \cdot RTT$ plus server processing time. With a 100 ms round trip, a cold request takes at least 300 ms and a warm one at least 100 ms. This is why **connection reuse** and **HTTP/2 multiplexing** matter for chatty telemetry clients. Session resumption and 0-RTT can shorten the cold path, subject to their own security trade-offs.

### REST Architectural Style

#### The Constraints

| Constraint | Meaning | Benefit |
| --- | --- | --- |
| **Client/server** | Separate concerns of UI and data storage | Independent evolution |
| **Stateless** | Each request is self-contained; no server-side session needed | Horizontal scaling, simpler failure recovery |
| **Cacheable** | Responses declare whether they can be reused | Lower latency and load |
| **Uniform interface** | Resource identification, manipulation through representations, self-descriptive messages, hypermedia as the engine of application state (HATEOAS) | Decoupling, generality |
| **Layered system** | Intermediaries (proxies, gateways, load balancers) are transparent | Security and scalability layers |
| **Code on demand** (optional) | Server sends executable code | Flexibility (rarely used in APIs) |

#### Resources and Representations

A **resource** is any addressable concept (a machine, a sensor, a work order, a measurement series). It is identified by a **URI**. A client works with a **representation** of the resource (JSON, XML, CBOR) that the server returns and accepts. The same resource can have several representations selected by content negotiation.

#### Resource Modeling for CPS

Model nouns, not verbs. The method conveys the action.

| Intent | Poor (RPC style) | Better (resource style) |
| --- | --- | --- |
| Read a machine | `GET /getMachine?id=press7` | `GET /machines/press7` |
| Start a job | `POST /startJob` | `POST /jobs` (body describes the job) |
| Change a setpoint | `POST /setTemperature` | `PUT /machines/press7/setpoints/temperature` |
| Query telemetry | `GET /getData?from=...` | `GET /machines/press7/telemetry?from=...&to=...` |
| Stop a machine | `POST /stopMachine` | `POST /machines/press7/commands` with `{"action":"stop"}` |

Actions that do not map cleanly to CRUD (stop, reset, calibrate) are commonly modeled as a **command resource** that is created by POST and has its own status, which also gives an audit trail and an asynchronous completion model.

#### Richardson Maturity Model

| Level | Description |
| --- | --- |
| 0 | One endpoint, HTTP as a tunnel (RPC style) |
| 1 | Individual resources with their own URIs |
| 2 | Proper use of HTTP methods and status codes |
| 3 | Hypermedia controls: responses contain links to related actions and resources |

Most practical industrial APIs are at level 2. Level 3 adds discoverability but requires clients to follow links, and adoption is uneven.

### Designing a REST API

#### URI Conventions



```
GET    /api/v1/machines                         # collection
GET    /api/v1/machines/press7                  # single resource
GET    /api/v1/machines/press7/telemetry        # sub-resource
POST   /api/v1/machines/press7/commands         # create a command
GET    /api/v1/commands/8f2a                    # command status
PATCH  /api/v1/machines/press7                  # partial update
DELETE /api/v1/subscriptions/42                 # remove
```

- Use plural nouns for collections, lowercase, and hyphens or underscores consistently.
- Keep the hierarchy shallow (two or three levels).
- Use query parameters for filtering, sorting, and pagination.
- Include an explicit **version** (`/v1/`, or a media type or header) so breaking changes do not break deployed clients, which in industrial settings may not be updated for years.

#### Pagination, Filtering, and Time Series

| Technique | Example | Notes |
| --- | --- | --- |
| Offset pagination | `?limit=100&offset=200` | Simple but unstable under inserts, and slower for deep pages |
| Cursor pagination | `?limit=100&cursor=eyJ0cyI6...` | Stable and efficient; preferred for large or live datasets |
| Time-range filters | `?from=2026-10-01T00:00:00Z&to=2026-10-02T00:00:00Z` | Use ISO 8601 in UTC |
| Downsampling | `?interval=1m&agg=avg` | Reduces payload for charts |
| Field selection | `?fields=ts,value` | Shrinks responses |

Return pagination metadata (a `next` cursor or a `Link` header) so clients do not construct URLs by hand.

#### Error Handling

Use a consistent, machine-readable error body. **Problem Details** (RFC 9457, which obsoletes RFC 7807) defines the media type `application/problem+json`.

```json
{
  "type": "https://api.example.com/problems/setpoint-out-of-range",
  "title": "Setpoint out of range",
  "status": 422,
  "detail": "Requested 250 C exceeds the machine maximum of 200 C.",
  "instance": "/api/v1/machines/press7/setpoints/temperature"
}
```

#### Caching and Concurrency Control

- **Caching:** `Cache-Control: max-age=5` suits slowly changing status; `no-store` suits sensitive data. Use `ETag` plus `If-None-Match` so unchanged resources return `304 Not Modified` with no body.
- **Optimistic concurrency:** a client reads a resource with `ETag: "v7"`, then sends `PUT` with `If-Match: "v7"`. If another writer changed it, the server returns `412 Precondition Failed`. This prevents lost updates when several operators or services edit the same configuration.

#### Idempotency for Commands

Network timeouts leave the client unsure whether a POST was applied. For commands that must not run twice (start a batch, open a valve), the client sends a unique `Idempotency-Key`. The server stores the key with the result and returns the stored result on a repeat. Physical commands should also be validated against machine state and safety interlocks on the device side, since an HTTP layer cannot guarantee physical safety.

#### Long-Running Operations

```mermaid
sequenceDiagram
    participant C as Client
    participant S as API Server
    participant M as Machine Controller
    C->>S: POST /machines/press7/commands (Idempotency-Key K1)
    S-->>C: 202 Accepted, Location /commands/8f2a
    S->>M: Dispatch command
    C->>S: GET /commands/8f2a
    S-->>C: 200 status RUNNING
    M-->>S: Completion
    C->>S: GET /commands/8f2a
    S-->>C: 200 status COMPLETED
    C->>S: POST /machines/press7/commands (Idempotency-Key K1, retry)
    S-->>C: 200 same stored result, no duplicate command
```

### Webhooks and Push Alternatives to Polling

| Technique | Direction | How It Works | Fit |
| --- | --- | --- | --- |
| **Polling** | Client to server | Repeated GET at an interval | Simple, wasteful, adds latency up to the interval |
| **Long polling** | Client to server | Server holds the request open until data or timeout | Works through most proxies; each event costs a new request |
| **Webhooks** | Server to server | Server POSTs to a registered callback URL when an event occurs | Event notification between backend services |
| **Server-Sent Events (SSE)** | Server to client | One long-lived HTTP response with `text/event-stream` and automatic reconnection | One-way live feeds to browsers |
| **WebSockets** | Both | Upgraded persistent full-duplex channel | Interactive dashboards, bidirectional control |

Polling load is easy to estimate. With $C$ clients polling every $T$ seconds, the server handles:

$$R = \frac{C}{T} \ \text{requests per second}$$

For $C = 2000$ dashboards at $T = 2$ s, that is 1000 requests per second even when nothing changes, and the worst-case staleness equals $T$. A push channel replaces this with traffic proportional to actual changes.

**Webhook practice:** sign payloads (for example with an HMAC and timestamp header), retry with backoff on non-2xx responses, make receivers idempotent by event ID, and respond quickly, then process asynchronously.

### WebSockets

#### Why WebSockets

HTTP requires the client to start every exchange. WebSockets (RFC 6455) keep a single TCP connection open after an initial HTTP handshake, over which both sides send **messages** at any time with only a few bytes of framing overhead. This suits live telemetry, alarm streams, collaborative HMI screens, and low-latency command and acknowledgment loops.

#### Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GET /ws HTTP/1.1, Upgrade websocket, Sec-WebSocket-Key
    S-->>C: 101 Switching Protocols, Sec-WebSocket-Accept
    Note over C,S: Connection is now a WebSocket
    C->>S: Text frame subscribe machine press7
    S-->>C: Text frame telemetry update
    S-->>C: Text frame telemetry update
    C->>S: Ping
    S-->>C: Pong
    C->>S: Close frame code 1000
    S-->>C: Close frame code 1000
```

**Handshake example**



```
GET /ws/telemetry HTTP/1.1
Host: plant.example.com
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==
Sec-WebSocket-Version: 13
Sec-WebSocket-Protocol: telemetry.v1
Origin: https://dashboard.example.com
```



```
HTTP/1.1 101 Switching Protocols
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Accept: s3pPLMBiTxaQ9kYGzzhZRbK+xOo=
Sec-WebSocket-Protocol: telemetry.v1
```

The server computes `Sec-WebSocket-Accept` by concatenating the client key with a fixed GUID defined in the RFC, hashing with SHA-1, and Base64-encoding the digest. This proves the server understood the upgrade, and it does **not** provide authentication or encryption.

#### Frame Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>WebSocket Frame Layout (svg_diagram)</title>
<rect width="760" height="210" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">WebSocket Frame Layout (svg_diagram)</text>
<rect x="20" y="50" width="70" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="55" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">FIN</text>
<text x="55" y="94" text-anchor="middle" fill="#263238">1 bit</text>
<rect x="90" y="50" width="80" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="130" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">RSV1-3</text>
<text x="130" y="94" text-anchor="middle" fill="#263238">3 bits</text>
<rect x="170" y="50" width="80" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="210" y="76" text-anchor="middle" font-weight="bold" fill="#0d47a1">Opcode</text>
<text x="210" y="94" text-anchor="middle" fill="#263238">4 bits</text>
<rect x="250" y="50" width="70" height="60" fill="#fff3e0" stroke="#e65100" />
<text x="285" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">MASK</text>
<text x="285" y="94" text-anchor="middle" fill="#263238">1 bit</text>
<rect x="320" y="50" width="110" height="60" fill="#fff3e0" stroke="#e65100" />
<text x="375" y="76" text-anchor="middle" font-weight="bold" fill="#bf360c">Payload len</text>
<text x="375" y="94" text-anchor="middle" fill="#263238">7 / +16 / +64 bits</text>
<rect x="430" y="50" width="120" height="60" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="490" y="76" text-anchor="middle" font-weight="bold" fill="#4a148c">Masking key</text>
<text x="490" y="94" text-anchor="middle" fill="#263238">32 bits, client only</text>
<rect x="550" y="50" width="190" height="60" fill="#e8f5e9" stroke="#2e7d32" />
<text x="645" y="76" text-anchor="middle" font-weight="bold" fill="#1b5e20">Payload data</text>
<text x="645" y="94" text-anchor="middle" fill="#263238">text or binary</text>
<text x="380" y="150" text-anchor="middle" fill="#37474f">Client-to-server frames must be masked; server-to-client frames are not masked.</text>
<text x="380" y="172" text-anchor="middle" fill="#37474f">Minimum frame header is 2 bytes (server) or 6 bytes (client) for short payloads.</text>
</svg>

| Opcode | Meaning |
| --- | --- |
| 0x0 | Continuation frame (fragmented message) |
| 0x1 | Text frame (UTF-8) |
| 0x2 | Binary frame |
| 0x8 | Close |
| 0x9 | Ping |
| 0xA | Pong |

Payload length uses 7 bits for values up to 125, a 16-bit extension for up to 65,535, and a 64-bit extension beyond that. The header size for an unfragmented frame is therefore:

$$H_{server} = 2 + E, \qquad H_{client} = 2 + E + 4$$

where $E$ is 0, 2, or 8 bytes of extended length. A 100-byte telemetry message costs 2 bytes of overhead from server to client, compared with hundreds of bytes of HTTP headers per polled request.

#### Close Codes

| Code | Meaning |
| --- | --- |
| 1000 | Normal closure |
| 1001 | Going away (server shutdown, page navigation) |
| 1002 | Protocol error |
| 1003 | Unsupported data type |
| 1008 | Policy violation (for example authorization failure) |
| 1009 | Message too big |
| 1011 | Internal server error |
| 1012 / 1013 | Service restart / try again later (registered extensions) |

#### Subprotocols and Message Design

WebSockets define only the transport. Applications negotiate a **subprotocol** through `Sec-WebSocket-Protocol` and define their own message format. Established options include **STOMP** over WebSocket (a text-oriented messaging protocol), **MQTT over WebSockets** (the `mqtt` subprotocol, widely used for browser dashboards reading from a broker), **WAMP**, and **JSON-RPC**. Custom protocols should include:

- a **message type** field and a **schema version**,
- a **sequence number or timestamp** so clients can detect gaps,
- a **subscribe/unsubscribe** vocabulary with explicit topics,
- **acknowledgments** for commands, because WebSockets do not themselves confirm application-level delivery,
- an **error** message type.

#### Keep-Alive, Reconnection, and Back Pressure

- **Ping/Pong:** a Ping frame must be answered with a Pong. Servers send periodic Pings to detect dead peers and to keep NAT and proxy idle timers from expiring (many proxies close idle connections after tens of seconds to minutes, which varies).
- **Reconnection:** browsers do not reconnect automatically (unlike SSE). Clients should reconnect with **exponential backoff and jitter** to avoid reconnect storms after a server restart. A typical delay for attempt $n$ is:

$$d_n = \min\left(d_{max},\ d_0 \cdot 2^{n}\right) + U(0, j)$$

where $d_0$ is the base delay, $d_{max}$ the cap, and $U(0, j)$ a random jitter.

- **Resynchronization:** WebSockets lose messages sent while disconnected. After reconnecting, a client should fetch current state through a REST call (a snapshot), then resume the stream, using sequence numbers to avoid gaps or duplicates.
- **Back pressure:** a fast publisher can overrun a slow client. Servers should bound per-connection send buffers, drop or coalesce stale updates (latest-value-wins for telemetry), and close connections that fall too far behind. In browsers, `WebSocket.bufferedAmount` exposes the unsent byte count.

#### Scaling WebSockets

Each connection holds server memory and a file descriptor, and state is attached to a specific server. Scaling considerations:

| Concern | Approach |
| --- | --- |
| Connection count | Event-driven servers (async I/O), tuned file-descriptor limits |
| Load balancing | Sticky routing or a stateless design, with a layer 4 or layer 7 balancer that supports the `Upgrade` header and long timeouts |
| Fan-out across nodes | A shared pub/sub backplane (a broker or Redis-style channel) so a message produced on one node reaches clients on all nodes |
| Authentication refresh | Re-validate tokens periodically, because a connection can outlive a token |
| Idle timeouts | Align proxy, load balancer, and application ping intervals |

A rough memory budget is $M = N \cdot (b_{conn} + b_{buf})$ for $N$ connections, with per-connection kernel and application buffers $b_{conn}$ and $b_{buf}$. Actual figures depend heavily on the runtime and are best measured under load.

### Server-Sent Events

SSE delivers a one-way stream from server to browser over a normal HTTP response with `Content-Type: text/event-stream`. It reconnects automatically and resumes using the `Last-Event-ID` header.



```
GET /api/v1/alarms/stream HTTP/1.1
Accept: text/event-stream
```



```
HTTP/1.1 200 OK
Content-Type: text/event-stream
Cache-Control: no-cache

id: 1041
event: alarm
data: {"machine":"press7","code":"OVERTEMP","value":94.2}

id: 1042
event: alarm
data: {"machine":"press3","code":"LOW_PRESSURE","value":1.1}
```

| Aspect | SSE | WebSockets |
| --- | --- | --- |
| Direction | Server to client only | Bidirectional |
| Transport | Plain HTTP (works well with HTTP/2 multiplexing) | Upgraded connection |
| Data | UTF-8 text | Text and binary |
| Reconnect | Built into the browser API | Application responsibility |
| Typical fit | Alarm feeds, live status, notifications | Interactive control, high-rate binary streams |

When clients only need to *receive* updates, SSE is often simpler than WebSockets, and commands can go back through ordinary REST calls.

### Security

| Concern | Practice |
| --- | --- |
| **Transport** | HTTPS (TLS 1.2 or 1.3) everywhere, and `wss://` for WebSockets. Use HSTS for browser-facing hosts. Mutual TLS suits machine-to-machine and gateway clients |
| **Authentication** | OAuth 2.0 / OpenID Connect tokens for users and services, API keys only for low-risk identification, client certificates for devices. Avoid credentials in URLs, because URLs appear in logs |
| **Authorization** | Enforce per-resource, per-action checks on the server (role- or attribute-based). Check authorization on every WebSocket message or subscription, not only at connect time |
| **WebSocket origin** | Validate the `Origin` header on the handshake to prevent **cross-site WebSocket hijacking**. WebSockets are not governed by the browser's same-origin policy in the way fetch requests are |
| **WebSocket auth** | Browsers cannot set arbitrary headers on the WebSocket constructor. Common patterns are a short-lived, single-use ticket obtained through REST and passed in the query string or as the first message, or cookie-based auth with CSRF protections |
| **Input validation** | Validate schemas, sizes, and ranges. Enforce maximum message and frame sizes |
| **Rate limiting** | Per client and per endpoint, returning `429` with `Retry-After`; apply message-rate limits on WebSocket connections |
| **CORS** | Allow only specific origins, methods, and headers, and never combine wildcard origins with credentials |
| **Injection and SSRF** | Parameterize queries, and validate webhook callback URLs so the server cannot be steered to internal addresses |
| **Command safety** | Treat write endpoints as control-plane access to physical equipment: authenticate strongly, authorize narrowly, validate against machine state, require confirmation or two-step flows for dangerous actions, and log every command for audit |
| **Secrets and logging** | Redact tokens and personal data in logs. Rotate keys and certificates |
| **Network segmentation** | Place APIs in a DMZ between IT and OT zones (for example in the style of IEC 62443 zones and conduits) rather than exposing control networks directly |

### Documenting and Testing APIs

- **OpenAPI** (formerly Swagger) describes REST APIs in a machine-readable YAML/JSON contract, which drives documentation, client and server code generation, mocking, and contract tests.
- **AsyncAPI** plays the same role for event-driven interfaces, including WebSocket and MQTT channels.
- **JSON Schema** validates payloads.

A minimal OpenAPI fragment:

```yaml
openapi: 3.0.3
info:
  title: Plant Machine API
  version: 1.0.0
paths:
  /machines/{machineId}/telemetry:
    get:
      summary: Read telemetry for a machine
      parameters:
        - name: machineId
          in: path
          required: true
          schema: { type: string }
        - name: from
          in: query
          schema: { type: string, format: date-time }
        - name: limit
          in: query
          schema: { type: integer, default: 100, maximum: 1000 }
      responses:
        "200":
          description: A page of telemetry points
          content:
            application/json:
              schema:
                type: object
                properties:
                  items:
                    type: array
                    items:
                      type: object
                      properties:
                        ts:    { type: string, format: date-time }
                        value: { type: number }
                        unit:  { type: string }
                  next: { type: string, nullable: true }
        "404":
          description: Machine not found
```

### Practical Examples

#### Example: REST API Server (Python, FastAPI)

This sketch uses FastAPI with an in-memory store for clarity. Library APIs vary by version.

```python
import uuid
from datetime import datetime, timezone
from typing import Optional
from fastapi import FastAPI, Header, HTTPException, Response, status
from pydantic import BaseModel, Field

app = FastAPI(title="Plant Machine API", version="1.0.0")

MACHINES = {"press7": {"state": "RUNNING", "setpoint": 72.0, "version": 1}}
COMMANDS: dict[str, dict] = {}
IDEMPOTENT: dict[str, str] = {}      # Idempotency-Key -> command id

class Setpoint(BaseModel):
    value: float = Field(..., ge=0, le=200)

class Command(BaseModel):
    action: str = Field(..., pattern="^(start|stop|reset)$")

@app.get("/api/v1/machines/{machine_id}")
def get_machine(machine_id: str, response: Response):
    m = MACHINES.get(machine_id)
    if not m:
        raise HTTPException(status_code=404, detail="Machine not found")
    response.headers["ETag"] = f'"{m["version"]}"'
    response.headers["Cache-Control"] = "max-age=5"
    return {"id": machine_id, "state": m["state"], "setpoint": m["setpoint"]}

@app.put("/api/v1/machines/{machine_id}/setpoint")
def put_setpoint(machine_id: str, body: Setpoint,
                 if_match: Optional[str] = Header(default=None)):
    m = MACHINES.get(machine_id)
    if not m:
        raise HTTPException(status_code=404, detail="Machine not found")
    if if_match is not None and if_match != f'"{m["version"]}"':
        raise HTTPException(status_code=412, detail="Resource changed, re-read it")
    m["setpoint"] = body.value
    m["version"] += 1
    return {"id": machine_id, "setpoint": m["setpoint"]}

@app.post("/api/v1/machines/{machine_id}/commands", status_code=202)
def post_command(machine_id: str, body: Command, response: Response,
                 idempotency_key: Optional[str] = Header(default=None)):
    if machine_id not in MACHINES:
        raise HTTPException(status_code=404, detail="Machine not found")
    if idempotency_key and idempotency_key in IDEMPOTENT:
        cid = IDEMPOTENT[idempotency_key]            # repeat: return stored result
    else:
        cid = uuid.uuid4().hex[:8]
        COMMANDS[cid] = {"machine": machine_id, "action": body.action,
                         "status": "PENDING",
                         "created": datetime.now(timezone.utc).isoformat()}
        if idempotency_key:
            IDEMPOTENT[idempotency_key] = cid
        # In production: validate against safety interlocks, then dispatch to the controller.
    response.headers["Location"] = f"/api/v1/commands/{cid}"
    return {"id": cid, "status": COMMANDS[cid]["status"]}

@app.get("/api/v1/commands/{command_id}")
def get_command(command_id: str):
    c = COMMANDS.get(command_id)
    if not c:
        raise HTTPException(status_code=404, detail="Command not found")
    return c
```

#### Example: REST Client Calls (curl)

```bash
# Read with conditional caching
curl -i https://plant.example.com/api/v1/machines/press7 \
  -H "Authorization: Bearer $TOKEN" -H "Accept: application/json"

curl -i https://plant.example.com/api/v1/machines/press7 \
  -H "Authorization: Bearer $TOKEN" -H 'If-None-Match: "3"'     # may return 304

# Optimistic concurrency update
curl -i -X PUT https://plant.example.com/api/v1/machines/press7/setpoint \
  -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" \
  -H 'If-Match: "3"' -d '{"value": 75.0}'

# Idempotent command submission
curl -i -X POST https://plant.example.com/api/v1/machines/press7/commands \
  -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" \
  -H "Idempotency-Key: 0c7b8e3a-5f1d-4e4c-9a1b-2d6f0f7a1e11" \
  -d '{"action": "stop"}'
```

**Output**

An illustrative response to the command submission (identifiers and header order will vary):



```
HTTP/1.1 202 Accepted
Location: /api/v1/commands/8f2a1c4d
Content-Type: application/json

{"id":"8f2a1c4d","status":"PENDING"}
```

#### Example: Resilient REST Client with Retries (Python)

```python
import time
import uuid
import requests

BASE = "https://plant.example.com/api/v1"
session = requests.Session()
session.headers.update({"Authorization": "Bearer TOKEN"})

def post_command(machine, action, retries=4):
    key = str(uuid.uuid4())              # same key across retries makes POST safe to repeat
    for attempt in range(retries):
        try:
            r = session.post(f"{BASE}/machines/{machine}/commands",
                             json={"action": action},
                             headers={"Idempotency-Key": key}, timeout=(3, 10))
            if r.status_code == 429 or r.status_code >= 500:
                delay = float(r.headers.get("Retry-After", 2 ** attempt))
                time.sleep(delay)
                continue
            r.raise_for_status()
            return r.json()
        except (requests.ConnectionError, requests.Timeout):
            time.sleep(2 ** attempt)
    raise RuntimeError("command not confirmed; check command status before retrying manually")

result = post_command("press7", "stop")
print(result)
```

#### Example: WebSocket Telemetry Server (Python, `websockets`)

This sketch uses the `websockets` library (recent versions pass only the connection object to the handler). It sends a snapshot on subscription, then streams updates with sequence numbers. APIs vary by version.

```python
import asyncio
import json
import random
import time
import websockets

subscribers: dict[str, set] = {}     # machine -> connections
seq = 0

async def handler(ws):
    try:
        async for raw in ws:
            msg = json.loads(raw)
            if msg.get("type") == "subscribe":
                machine = msg["machine"]
                subscribers.setdefault(machine, set()).add(ws)
                await ws.send(json.dumps({"type": "snapshot", "machine": machine,
                                          "seq": seq, "value": 71.4}))
            elif msg.get("type") == "unsubscribe":
                subscribers.get(msg["machine"], set()).discard(ws)
            else:
                await ws.send(json.dumps({"type": "error", "detail": "unknown message type"}))
    finally:
        for conns in subscribers.values():
            conns.discard(ws)

async def producer():
    global seq
    while True:
        await asyncio.sleep(1)
        seq += 1
        update = json.dumps({"type": "telemetry", "machine": "press7", "seq": seq,
                             "ts": int(time.time() * 1000),
                             "value": round(71 + random.random(), 2)})
        for ws in list(subscribers.get("press7", ())):
            try:
                await ws.send(update)
            except websockets.ConnectionClosed:
                subscribers["press7"].discard(ws)

async def main():
    async with websockets.serve(handler, "0.0.0.0", 8765, ping_interval=20, ping_timeout=20,
                                max_size=64 * 1024):
        await producer()

asyncio.run(main())
```

#### Example: WebSocket Browser Client with Reconnect (JavaScript)

```javascript
class TelemetryClient {
  constructor(url, machine, onUpdate) {
    this.url = url; this.machine = machine; this.onUpdate = onUpdate;
    this.attempt = 0; this.lastSeq = null;
    this.connect();
  }

  connect() {
    this.ws = new WebSocket(this.url);
    this.ws.onopen = () => {
      this.attempt = 0;
      this.ws.send(JSON.stringify({ type: "subscribe", machine: this.machine }));
    };
    this.ws.onmessage = (event) => {
      const msg = JSON.parse(event.data);
      if (msg.type === "snapshot") { this.lastSeq = msg.seq; this.onUpdate(msg); return; }
      if (msg.type === "telemetry") {
        if (this.lastSeq !== null && msg.seq !== this.lastSeq + 1) {
          // gap detected: resynchronize by resubscribing for a fresh snapshot
          this.ws.send(JSON.stringify({ type: "subscribe", machine: this.machine }));
          return;
        }
        this.lastSeq = msg.seq;
        this.onUpdate(msg);
      }
    };
    this.ws.onclose = () => {
      const delay = Math.min(30000, 500 * 2 ** this.attempt++) + Math.random() * 500;
      setTimeout(() => this.connect(), delay);       // exponential backoff with jitter
    };
    this.ws.onerror = () => this.ws.close();
  }
}

new TelemetryClient("wss://plant.example.com/ws/telemetry", "press7",
                    (m) => console.log(m.machine, m.value));
```

#### Example: Reverse Proxy Configuration for WebSockets (nginx)

Directive names and defaults differ between versions. This sketch shows the essentials for TLS termination, upgrade handling, and long-lived connections.

```nginx
map $http_upgrade $connection_upgrade {
    default upgrade;
    ''      close;
}

server {
    listen 443 ssl http2;
    server_name plant.example.com;
    ssl_certificate     /etc/nginx/certs/server.crt;
    ssl_certificate_key /etc/nginx/certs/server.key;

    location /api/ {
        proxy_pass http://api_backend;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        limit_req zone=api burst=20 nodelay;
    }

    location /ws/ {
        proxy_pass http://ws_backend;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;
        proxy_set_header Host $host;
        proxy_read_timeout 300s;      # must exceed the application ping interval
        proxy_send_timeout 300s;
    }
}
```

### Comparison with Other Industrial Protocols

| Aspect | HTTP/REST | WebSockets | MQTT | CoAP | gRPC |
| --- | --- | --- | --- | --- | --- |
| Model | Request/response | Full-duplex messages | Publish/subscribe | Request/response, observe | RPC with streaming |
| Transport | TCP (HTTP/3 on QUIC) | TCP | TCP | UDP (also TCP) | HTTP/2 |
| Payload | Any (usually JSON) | Any (app-defined) | Opaque binary | Binary, CBOR typical | Protobuf |
| Server push | Not native (SSE, webhooks) | Native | Native via broker | Observe | Streaming |
| Overhead | Higher (headers) | Low after handshake | Very low | Very low | Low |
| Browser support | Native | Native | Via WebSockets | Via proxy | Via gRPC-Web |
| Best fit | Integration APIs, queries, commands | Live dashboards, interactive control | Device telemetry at scale | Constrained devices | Internal microservice calls |

These are complements. A typical plant uses MQTT or OPC UA from the field, a REST API for queries and commands, and WebSockets or SSE to push live updates to operator screens.

### Integration Patterns for Industry 4.0

- **API gateway:** a single entry point that handles TLS, authentication, rate limiting, routing, and versioning in front of many services.
- **Backend for Frontend (BFF):** a service shaped to a specific UI that aggregates REST calls and exposes one WebSocket for live updates.
- **Snapshot plus stream:** the client loads current state through REST and then applies a WebSocket or SSE stream of deltas, using sequence numbers to stay consistent.
- **Command and status resources:** control actions become POSTed command resources that are asynchronously executed and observable, which provides an audit trail.
- **Digital twin APIs:** twins expose state, history, and commands as REST resources, with change events pushed over WebSockets or webhooks.
- **Protocol bridging:** a gateway translates MQTT or OPC UA data into REST resources and WebSocket streams for web clients, and translates writes the other way.
- **Edge REST endpoints:** gateways expose local configuration and health APIs, bound to management networks only.

### Common Pitfalls

- **Using GET for state-changing actions:** caches, prefetchers, and crawlers may repeat GET requests.
- **Retrying non-idempotent POSTs blindly:** this duplicates commands. Use idempotency keys or check command status first.
- **Chatty polling:** short polling intervals across many clients create load with no data change. Use conditional requests, SSE, or WebSockets.
- **No API versioning:** a breaking change strands long-lived field and plant clients.
- **Returning 200 with an error body:** this hides failures from clients, caches, and monitoring. Use accurate status codes.
- **Unbounded responses:** return paginated, size-limited results.
- **Treating WebSocket as reliable delivery:** messages sent during a disconnect are lost. Add sequence numbers, snapshots, and acknowledgments.
- **Missing `Origin` checks on WebSocket handshakes:** this enables cross-site WebSocket hijacking.
- **Authorizing only at connection time:** tokens expire and permissions change while a connection stays open.
- **Idle timeouts shorter than the ping interval:** proxies and load balancers close the connection silently.
- **Reconnect storms:** clients that retry immediately after an outage overwhelm the recovering server. Use backoff with jitter.
- **No back-pressure handling:** slow consumers cause unbounded server memory growth.
- **Tokens in URLs:** query strings are logged by proxies and servers. Prefer short-lived, single-use tickets for WebSocket authentication.
- **Exposing control endpoints to the internet:** keep write APIs behind segmentation, strong authentication, and audit logging.
- **Large binary payloads over JSON:** base64 inflates size by about one third. Use binary frames or object storage references.
- **Assuming time zones:** use ISO 8601 UTC timestamps and avoid local time in telemetry APIs.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| WebSocket handshake fails with 400 or 426 | Missing `Upgrade` headers, wrong version, or proxy stripping them | Proxy `Upgrade`/`Connection` settings, HTTP version between proxy and backend |
| Handshake returns 403 | `Origin` rejected or authentication failure | Allowed origins, ticket or cookie validity |
| WebSocket drops every 60 seconds | Proxy or load balancer idle timeout | Timeouts versus ping interval, enable pings |
| Dashboard shows stale values after reconnect | No resync after reconnect | Snapshot fetch, sequence-gap handling |
| 401 versus 403 confusion | Authentication versus authorization | Token validity (401) versus permissions (403) |
| 412 on PUT | `If-Match` ETag outdated | Re-read the resource, merge, retry |
| 429 responses | Rate limit reached | `Retry-After`, client request pattern, backoff |
| CORS errors in browser | Missing or mismatched `Access-Control-*` headers | Allowed origin, methods, headers, preflight `OPTIONS` handling |
| 502/504 from proxy | Backend down or slow | Backend health, proxy timeouts |
| Duplicate commands executed | Retried POST without idempotency | Idempotency key handling, command logs |
| High latency on first request | Cold TCP and TLS handshakes | Connection reuse, HTTP/2, session resumption |
| Memory growth on server | Unbounded WebSocket buffers or leaked connections | Per-connection buffer limits, close handling |

Useful tools include browser developer tools (Network tab with WS frame inspection), `curl -v`, Wireshark (with decrypted TLS in lab setups), Postman or Bruno for API exercise, `websocat` or `wscat` for WebSocket testing, and API-level metrics for latency, error rates, and open connection counts.

**Conclusion**

HTTP supplies the universal request/response foundation, REST supplies the design discipline for resource-oriented, cacheable, stateless interfaces, and WebSockets supply the low-latency bidirectional channel that plain HTTP cannot offer. In Industry 4.0 systems they sit at the integration and presentation tier: REST APIs expose machines, jobs, and history to MES, ERP, and analytics, while WebSockets or SSE keep operator screens current. A sound design models resources and command lifecycles carefully, uses precise status codes, conditional requests, and idempotency keys, pairs a REST snapshot with a sequenced stream for live data, secures every layer with TLS, strong authentication, per-action authorization, and origin checks, and plans for reconnection, back pressure, and idle timeouts. These web technologies complement, rather than replace, MQTT, AMQP, OPC UA, and CoAP at lower tiers.

**Related Topics**

- HTTP/2 and HTTP/3 (QUIC) performance tuning for industrial networks
- OpenAPI and AsyncAPI specification and contract testing
- OAuth 2.0, OpenID Connect, and mutual TLS for machine-to-machine access
- GraphQL and gRPC as alternatives to REST for plant integration
- Server-Sent Events and WebTransport for live data delivery
- MQTT over WebSockets for browser dashboards
- API gateways, rate limiting, and zero-trust access to OT networks
- Webhook design: signing, retries, and idempotent receivers
- Digital twin API design and Asset Administration Shell REST interfaces
- IEC 62443 zones, conduits, and DMZ architecture for exposing control-adjacent APIs
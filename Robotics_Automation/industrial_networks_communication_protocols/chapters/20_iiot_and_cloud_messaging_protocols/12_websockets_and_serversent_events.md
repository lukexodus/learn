## WebSockets and Server-Sent Events


### Overview and Positioning

**WebSocket** (RFC 6455, with the browser API defined in the WHATWG HTML Living Standard) provides a persistent, **full-duplex** message channel between a client and a server over a single TCP connection that begins life as an HTTP request. **Server-Sent Events (SSE)** (the `EventSource` API and `text/event-stream` format, defined in the WHATWG HTML Living Standard) provides a persistent, **one-way** (server-to-client) stream of text events over an ordinary HTTP response.

Both technologies solve the same underlying problem: HTTP request/response is poor at delivering changing data promptly. In industrial and IIoT systems they appear mostly at the **edge-to-browser and edge-to-cloud boundary**:

- Live dashboards and web HMIs showing tag values, trends, and alarm banners
- Operator notification feeds (alarm raised, acknowledged, cleared)
- Remote diagnostics consoles and log tailing
- Browser-based MQTT access (MQTT over WebSocket) and OPC UA gateways
- Device-to-cloud channels that must traverse corporate firewalls and proxies permitting only HTTP(S)
- Command and control channels where a browser or service needs bidirectional low-latency interaction
- Progress streams for long-running operations (firmware update, batch job)

Neither technology is a deterministic control-network protocol. Both run over TCP and usually TLS, so latency and jitter are not bounded, and neither should carry hard real-time or safety-rated functions.

**Key Points**

- **WebSocket** is bidirectional, supports text and binary frames, and carries its own framing. It needs an application-level sub-protocol and message contract.
- **SSE** is unidirectional (server to client), text-only, and inherits HTTP features such as standard authentication headers (from non-browser clients), caching directives, compression, and HTTP/2 multiplexing. The browser provides **automatic reconnection and resumption** through `Last-Event-ID`.
- Both keep connections open, so servers must be designed for **many concurrent idle connections**, bounded buffers, and backpressure.
- Both bypass the per-request overhead of HTTP polling: after setup, each message costs a few bytes of framing instead of hundreds of bytes of headers.
- Neither provides delivery guarantees, ordering across reconnects, or message replay by itself. Those must be added by the application layer (sequence numbers, acknowledgments, replay buffers).
- A common industrial pattern is **hybrid**: REST for queries, configuration, and commands; SSE or WebSocket for live updates; a publish-subscribe broker behind the gateway.

### Standards and Specifications

| Specification | Purpose |
| --- | --- |
| **RFC 6455** | The WebSocket Protocol: opening handshake, framing, closing, security model |
| **RFC 7692** | `permessage-deflate` compression extension for WebSocket |
| **RFC 8441** | Bootstrapping WebSockets with HTTP/2 (Extended CONNECT) |
| **RFC 9220** | Bootstrapping WebSockets with HTTP/3 |
| **WHATWG HTML Living Standard** | `WebSocket` API, `EventSource` API, and the `text/event-stream` format (Server-sent events section) |
| **WHATWG WebSocket Stream / WebSocketStream** | Stream-based WebSocket API with backpressure [Unverified: browser support was still evolving; verify before relying on it] |
| **RFC 9110** | HTTP semantics (upgrade, headers, status codes, content negotiation) |
| **RFC 9112 / 9113 / 9114** | HTTP/1.1, HTTP/2, HTTP/3 |
| **RFC 8446** | TLS 1.3 |
| **RFC 6265 / Fetch Standard** | Cookies and CORS behavior relevant to `EventSource` and WebSocket handshakes |
| **IANA WebSocket Subprotocol Name Registry** | Registered sub-protocol identifiers (for example `mqtt`, `mqttv3.1`, `wamp.2.json`, `graphql-transport-ws`) |
| **OASIS MQTT 3.1.1 / 5.0** | Defines MQTT, with WebSocket as a permitted transport (sub-protocol `mqtt`) |
| **RFC 7230 (obsoleted by RFC 9112)** | Earlier HTTP/1.1 syntax, cited in older WebSocket literature |

Revisions and browser support change over time, so verify the current status of each specification.

### Why Not Just Poll

Polling delivers data at most once per period and wastes bandwidth when nothing has changed. With polling period $T$ and one-way latency $L$, the average age of received data and its worst case are

$$\bar{A}_{poll} = \frac{T}{2} + L, \qquad A_{max} = T + L$$

A pushed update has an age of roughly $L$ plus processing time. For $T = 1\ \text{s}$ and $L = 50\ \text{ms}$, polled data is on average 0.55 s old and up to 1.05 s old, while pushed data is about 0.05 s old. A value that changes and reverts between two polls is missed entirely by polling but delivered by push.

| Technique | Mechanism | Drawbacks |
| --- | --- | --- |
| **Short polling** | Client repeats `GET` on a timer | Wasted requests, stale data, header overhead |
| **Long polling** | Server holds a request open until data or timeout | One request per event, reconnect gaps, extra latency under load |
| **SSE** | One long-lived `GET`, server writes events | One-way only |
| **WebSocket** | Upgraded connection with framed messages | Custom protocol layer required; more proxy and security considerations |
| **HTTP/2 or gRPC streaming** | Multiplexed streams over one connection | Not directly usable from `fetch`/`EventSource` for server push in browsers (gRPC needs gRPC-Web) |
| **Pub-sub protocols (MQTT, AMQP)** | Broker distributes messages | Usually requires a broker, and browsers need a WebSocket transport to reach it |

### WebSocket Protocol

#### Opening Handshake

A WebSocket connection starts as an HTTP/1.1 `GET` with an `Upgrade` request. The server proves it understood the protocol by hashing the client's random key with a fixed GUID.

**Example**

Client request:

```http
GET /api/v1/stream HTTP/1.1
Host: gw.plant.example
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ==
Sec-WebSocket-Version: 13
Sec-WebSocket-Protocol: plant.v1.json, plant.v1.cbor
Origin: https://hmi.plant.example
```

**Output**

Server response:

```http
HTTP/1.1 101 Switching Protocols
Upgrade: websocket
Connection: Upgrade
Sec-WebSocket-Accept: s3pPLMBiTxaQ9kYGzzhZRbK+xOo=
Sec-WebSocket-Protocol: plant.v1.json
```

The accept value is computed as

$$\text{Sec-WebSocket-Accept} = \text{Base64}\big(\text{SHA-1}(\text{Sec-WebSocket-Key} \,\|\, \text{"258EAFA5-E914-47DA-95CA-C5AB0DC85B11"})\big)$$

This is a handshake sanity check, not authentication or encryption. Key handshake elements:

| Header | Role |
| --- | --- |
| `Upgrade: websocket`, `Connection: Upgrade` | Request the protocol switch |
| `Sec-WebSocket-Key` / `Sec-WebSocket-Accept` | Proves the server understands WebSocket (prevents accidental upgrades by non-WebSocket servers) |
| `Sec-WebSocket-Version: 13` | The only version in practical use |
| `Sec-WebSocket-Protocol` | Client lists application sub-protocols; server selects one |
| `Sec-WebSocket-Extensions` | Negotiates extensions such as `permessage-deflate` |
| `Origin` | Sent by browsers; servers should validate it |

Any other status than `101` means the upgrade failed. URI schemes are `ws://` (default port 80) and `wss://` (default port 443, WebSocket over TLS). **Use `wss://` in all real deployments.**

Over HTTP/2 and HTTP/3, WebSocket is bootstrapped with an **Extended CONNECT** request (`:protocol = websocket`) and each WebSocket runs as one stream of the multiplexed connection. There is no `Sec-WebSocket-Key`/`Accept` exchange in that mode. Support varies by server and intermediary.

#### Frame Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-label="WebSocket Frame Layout (svg_diagram)">
<title>WebSocket Frame Layout (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">WebSocket Frame Layout (svg_diagram)</text>
<text x="60" y="48" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">bit 0</text>
<text x="240" y="48" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">8</text>
<text x="440" y="48" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">16</text>
<text x="700" y="48" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">31</text>
<rect x="60" y="56" width="30" height="46" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="75" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">FIN</text>
<rect x="90" y="56" width="90" height="46" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="135" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">RSV1-3</text>
<rect x="180" y="56" width="120" height="46" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="240" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Opcode (4)</text>
<rect x="300" y="56" width="50" height="46" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="325" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">MASK</text>
<rect x="350" y="56" width="350" height="46" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="525" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Payload length (7 bits)</text>
<rect x="60" y="102" width="640" height="40" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="380" y="127" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Extended payload length: 16 bits (if 126) or 64 bits (if 127)</text>
<rect x="60" y="142" width="640" height="40" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="380" y="167" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Masking key (32 bits, present only when MASK = 1; required for client-to-server frames)</text>
<rect x="60" y="182" width="640" height="44" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="380" y="209" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Payload data (extension data + application data)</text>
<text x="60" y="254" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Opcodes: 0x0 continuation, 0x1 text, 0x2 binary, 0x8 close, 0x9 ping, 0xA pong.</text>
<text x="60" y="272" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Length byte 0-125 is the length itself; 126 means a 16-bit length follows; 127 means a 64-bit length follows.</text>
<text x="60" y="290" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">FIN = 1 marks the final fragment of a message; control frames (close, ping, pong) must not be fragmented.</text>
<text x="60" y="308" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Control frames carry at most 125 bytes of payload. Text payloads must be valid UTF-8.</text>
<text x="60" y="326" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Header overhead: 2 bytes (payload up to 125 B), 4 bytes (up to 64 KiB), 10 bytes (larger); plus 4 when masked.</text>
</svg>

Frame header overhead is 2 to 14 bytes: 2 bytes for payloads up to 125 bytes, 4 bytes for payloads up to 65,535 bytes, 10 bytes above that, plus a 4-byte masking key for frames sent by clients. Compared with roughly 700 bytes of HTTP headers for a typical request/response pair, the saving per small message is large.

**Masking:** every client-to-server frame is XOR-masked with a random 32-bit key:

$$\text{transformed}_i = \text{original}_i \oplus \text{key}_{\,i \bmod 4}$$

Masking is **not encryption**. Its purpose is to prevent a malicious script from crafting bytes that a poorly implemented intermediary proxy might mistake for HTTP (cache poisoning). Server-to-client frames are not masked, and a server must close the connection if it receives an unmasked client frame.

#### Message Types and Fragmentation

| Opcode | Type | Notes |
| --- | --- | --- |
| `0x1` | Text | UTF-8; typical for JSON |
| `0x2` | Binary | Raw bytes; typical for CBOR, Protobuf, MQTT |
| `0x0` | Continuation | Subsequent fragment of a fragmented message |
| `0x8` | Close | Carries a 2-byte status code and optional reason |
| `0x9` | Ping | Liveness probe |
| `0xA` | Pong | Reply to ping; may also be sent unsolicited |

A message can be split into several frames. Fragments of one message are sent in order, and **control frames may be interleaved** between fragments. Large messages should be fragmented or avoided, because a single huge message blocks small urgent ones on the same connection (head-of-line blocking).

#### Close Handshake and Status Codes

Either side sends a `Close` frame, the peer answers with a `Close`, and the TCP connection is then closed (normally by the server).

| Code | Meaning |
| --- | --- |
| 1000 | Normal closure |
| 1001 | Going away (server shutdown, page navigation) |
| 1002 | Protocol error |
| 1003 | Unsupported data type |
| 1005 | No status received (reserved; never sent on the wire) |
| 1006 | Abnormal closure, no close frame (reserved; reported locally by APIs) |
| 1007 | Invalid payload data (for example, non-UTF-8 text) |
| 1008 | Policy violation |
| 1009 | Message too big |
| 1010 | Missing mandatory extension |
| 1011 | Internal server error |
| 1012 / 1013 | Service restart / try again later (registered in the IANA registry) |
| 1015 | TLS handshake failure (reserved) |
| 4000-4999 | Private use; define application codes such as 4401 unauthenticated, 4403 forbidden |

#### Connection Lifecycle

```mermaid
sequenceDiagram
    participant C as Client (Browser or Service)
    participant P as Reverse Proxy
    participant S as Edge Gateway
    C->>P: TLS handshake
    C->>P: GET /stream Upgrade websocket Sec-WebSocket-Key
    P->>S: Forward upgrade request
    S-->>P: 101 Switching Protocols Sec-WebSocket-Accept
    P-->>C: 101 Switching Protocols
    Note over C,S: Full-duplex frames, no more HTTP
    C->>S: Text frame subscribe tags TT-101 PT-302
    S-->>C: Text frame subscribed
    S-->>C: Text frame reading TT-101 72.4
    S-->>C: Text frame reading PT-302 412.0
    C->>S: Ping frame
    S-->>C: Pong frame
    C->>S: Close frame code 1000
    S-->>C: Close frame code 1000
    Note over C,S: TCP connection closed
```

### Server-Sent Events

#### Model

SSE uses a normal HTTP `GET` whose response has `Content-Type: text/event-stream` and is never "finished" until the server or client closes it. The server writes UTF-8 text in a simple line-based format, and the browser's `EventSource` object parses it, dispatches events, and reconnects automatically.

**Example**

Request:

```http
GET /api/v1/stream/tags?tags=TT-101,PT-302 HTTP/1.1
Host: gw.plant.example
Accept: text/event-stream
Cache-Control: no-cache
Last-Event-ID: 1041
```

**Output**

Response:

```http
HTTP/1.1 200 OK
Content-Type: text/event-stream
Cache-Control: no-cache
Connection: keep-alive
X-Accel-Buffering: no

retry: 5000

: heartbeat comment

id: 1042
event: reading
data: {"tag":"TT-101","value":72.4,"unit":"Cel","quality":"Good","timestamp":"2026-10-01T08:15:30.250Z"}

id: 1043
event: alarm
data: {"id":"AL-88","tag":"PT-302","state":"active","severity":3}
data:
```

The trailing example above shows that an event is terminated by a blank line. Multi-line data is sent with multiple `data:` lines, which the client joins with newline characters.

#### Event Stream Grammar

| Field | Meaning |
| --- | --- |
| `data:` | Event payload line. Multiple consecutive lines are joined with `\n`. |
| `event:` | Event type name. If omitted, the type is `message`. |
| `id:` | Sets the stream's "last event ID". The browser echoes it in `Last-Event-ID` on reconnect. |
| `retry:` | Suggested reconnection delay in milliseconds. |
| `:` (comment) | Line beginning with a colon is ignored by the client; used as a **keep-alive heartbeat**. |

Rules: lines end in `\n`, `\r`, or `\r\n`; a blank line dispatches the accumulated event; the stream is always UTF-8; an `id` containing a null character is ignored; and an `id:` field with an empty value resets the last-event-ID.

#### Browser `EventSource` Behavior

| Aspect | Behavior |
| --- | --- |
| Reconnection | Automatic after network failure or server close, using `retry` (implementation default is a few seconds) |
| Resumption | Sends `Last-Event-ID` header on reconnect if an ID was received |
| HTTP status | `200` with `text/event-stream` opens the stream. `204 No Content` tells the client to **stop reconnecting**. Other non-2xx statuses and wrong content types **fail the connection permanently** (readyState `CLOSED`) |
| Methods | `GET` only |
| Headers | Custom request headers **cannot be set** with the native `EventSource` API, so bearer tokens cannot be sent in an `Authorization` header |
| Credentials | `new EventSource(url, { withCredentials: true })` sends cookies on cross-origin requests |
| CORS | Cross-origin streams require appropriate CORS response headers |
| Data type | Text only; binary payloads must be Base64-encoded |
| States | `CONNECTING (0)`, `OPEN (1)`, `CLOSED (2)` |

Because the native API cannot set an `Authorization` header, deployments use a same-site **session cookie**, a short-lived single-use **stream ticket** in the URL, or a `fetch()`-based SSE client library that can set headers. Tokens placed in URLs can leak into logs, so keep them short-lived and single-use.

#### HTTP/1.1 Connection Limit

Browsers limit concurrent HTTP/1.1 connections per origin (commonly six). Each open `EventSource` consumes one, so several tabs can exhaust the limit and block other requests. Over **HTTP/2 or HTTP/3**, streams are multiplexed on one connection, and the limit is governed by the negotiated maximum concurrent streams (often 100 or more), which removes this problem. Serve SSE over HTTP/2 or HTTP/3 where possible [Inference: exact limits vary by browser and server configuration].

### Comparison of WebSocket and SSE

| Aspect | WebSocket | Server-Sent Events |
| --- | --- | --- |
| Direction | Full-duplex | Server to client only |
| Transport | Upgraded TCP (or HTTP/2, HTTP/3 stream) | Plain HTTP response stream |
| Data types | Text and binary | Text (UTF-8) only |
| Message framing | Built in, length-prefixed | Line-based text, blank-line delimited |
| Auto-reconnect | No (application must implement) | Yes (built into `EventSource`) |
| Resume after disconnect | Application-defined | Built in via `id` and `Last-Event-ID` (server must implement replay) |
| Custom request headers (browser) | Not settable in the standard browser API | Not settable with native `EventSource` |
| Per-message overhead | 2-14 bytes | Text field names add tens of bytes |
| Compression | `permessage-deflate` (negotiated) | Standard HTTP response compression (may be defeated by buffering) |
| Proxy and firewall friendliness | Usually good over `wss` (port 443), but some intermediaries mishandle upgrades | Excellent, looks like a normal long response |
| Load balancing | Sticky connections; long-lived | Sticky connections; long-lived |
| Backpressure in browser API | Limited (`bufferedAmount`), better with stream API | None on the receive side |
| Best fit | Interactive control, bidirectional messaging, binary protocols, MQTT over WS | Dashboards, notifications, progress streams, one-way telemetry feeds |
| Complexity | Higher (sub-protocol, heartbeats, reconnect, auth) | Lower |

```mermaid
flowchart TD
    A["Need server-to-client live updates"] --> B{"Does the client also need to send frequent messages on the same channel?"}
    B -- "Yes" --> C{"Binary payloads or an existing WebSocket protocol such as MQTT?"}
    C -- "Yes" --> W["Use WebSocket"]
    C -- "No" --> D{"Commands are infrequent?"}
    D -- "Yes" --> E["Use SSE for updates and REST for commands"]
    D -- "No" --> W
    B -- "No" --> F{"Text or JSON payloads acceptable?"}
    F -- "Yes" --> G["Use SSE"]
    F -- "No" --> W
    G --> H{"Browser cannot send Authorization header?"}
    H -- "Yes" --> I["Use cookie auth, stream ticket, or fetch-based SSE client"]
    H -- "No" --> J["Standard EventSource"]
```

### Architecture for Industrial Dashboards

A typical design places a **real-time gateway** between clients and the plant data sources. Field devices and control systems are read by the gateway through their native protocols. The gateway maintains a last-value cache and fans changes out to subscribed browsers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" aria-label="Real-time Push Architecture (svg_diagram)">
<title>Real-time Push Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="15" font-weight="bold" fill="#111111">Real-time Push Architecture (svg_diagram)</text>
<rect x="20" y="60" width="130" height="220" rx="8" fill="#fce4ec" stroke="#c2185b" stroke-width="1.5" />
<text x="85" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Plant Sources</text>
<text x="85" y="130" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">PLCs</text>
<text x="85" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">OPC UA servers</text>
<text x="85" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Modbus devices</text>
<text x="85" y="220" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">MQTT broker</text>
<rect x="190" y="60" width="200" height="220" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="290" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Real-time Gateway</text>
<rect x="205" y="100" width="170" height="36" rx="4" fill="#ffffff" stroke="#6a1b9a" />
<text x="290" y="123" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Southbound adapters</text>
<rect x="205" y="146" width="170" height="36" rx="4" fill="#ffffff" stroke="#6a1b9a" />
<text x="290" y="169" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Last-value cache + event log</text>
<rect x="205" y="192" width="170" height="36" rx="4" fill="#ffffff" stroke="#6a1b9a" />
<text x="290" y="215" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Subscription manager</text>
<rect x="205" y="238" width="170" height="30" rx="4" fill="#ffffff" stroke="#6a1b9a" />
<text x="290" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">SSE / WebSocket endpoints</text>
<rect x="430" y="60" width="130" height="220" rx="8" fill="#fff8e1" stroke="#f5a623" stroke-width="1.5" />
<text x="495" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Reverse Proxy</text>
<text x="495" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">TLS termination</text>
<text x="495" y="172" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Origin checks</text>
<text x="495" y="194" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Idle timeouts</text>
<text x="495" y="216" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Connection limits</text>
<rect x="600" y="60" width="140" height="220" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="670" y="84" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#111111">Clients</text>
<text x="670" y="130" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Web HMI</text>
<text x="670" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Mobile app</text>
<text x="670" y="190" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Alarm console</text>
<text x="670" y="220" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Service consumers</text>
<line x1="150" y1="170" x2="190" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="390" y1="170" x2="430" y2="170" stroke="#333333" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="560" y1="170" x2="600" y2="170" stroke="#333333" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<rect x="20" y="305" width="720" height="60" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="380" y="328" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Device load depends on the gateway scan rate, not on the number of browsers connected.</text>
<text x="380" y="346" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#111111">Initial state comes from a REST snapshot or cache replay; changes arrive over the push channel.</text>
</svg>

Design principles:

- **Snapshot then stream:** fetch current state (REST call, or an initial message on the stream), then apply streamed deltas. Without a snapshot, a client that connects between changes has no value for slow-changing tags.
- **Subscribe by interest:** let clients subscribe to tag lists, asset subtrees, or alarm filters rather than receiving everything.
- **Sequence numbers:** attach a monotonically increasing ID per stream so clients detect gaps and servers can resume.
- **Conflation:** for state-like data, send only the latest value when a client falls behind, instead of queueing stale values.
- **Cap per-client buffers:** drop, conflate, or disconnect slow consumers so one slow browser cannot exhaust server memory.
- **Decouple from devices:** fan out from a cache; never translate each client subscription into a device read.

### Message Design

#### Envelope

Because WebSocket provides only framing, define an explicit envelope with a type, correlation, and version.

```json
{
  "type": "reading",
  "seq": 10452,
  "ts": "2026-10-01T08:15:30.250Z",
  "data": {
    "tag": "TT-101",
    "value": 72.4,
    "unit": "Cel",
    "quality": "Good"
  }
}
```

Client-to-server requests that expect a reply carry a client-generated `id`, and the matching response echoes it:

```json
{ "type": "subscribe", "id": "c-17", "tags": ["TT-101", "PT-302"], "minIntervalMs": 250 }
{ "type": "subscribed", "id": "c-17", "snapshot": [ { "tag": "TT-101", "value": 72.4, "quality": "Good" } ] }
{ "type": "error", "id": "c-17", "code": "forbidden", "detail": "No read access to PT-302" }
```

#### Encoding Choices

| Encoding | Frame type | Notes |
| --- | --- | --- |
| JSON | Text | Easy to debug; larger; watch 64-bit integer and `NaN` pitfalls (strings or `null`) |
| CBOR / MessagePack | Binary | Compact; good for constrained or high-rate links |
| Protocol Buffers | Binary | Compact and schema-driven; needs generated code |
| MQTT packets | Binary | Used when speaking MQTT over WebSocket |

Industrial values should always carry source timestamp, unit, and quality, not just a number. Use RFC 3339 UTC timestamps.

#### Keeping Streams Small

| Technique | Effect |
| --- | --- |
| Send **deltas** (only changed tags) | Lower bandwidth |
| **Deadband / minimum interval** on the server | Suppresses noise-level changes |
| **Batching** (one frame with several readings every 100 ms) | Amortizes per-message overhead |
| Columnar or tuple formats for regular sampling | Smaller than per-reading objects |
| `permessage-deflate` | Helps repetitive JSON; costs CPU and memory per connection |
| Field-name shortening | Small gain; hurts readability |

Bandwidth for $N$ clients receiving $f$ messages per second of size $S$ bytes (including framing) is

$$B = N \cdot f \cdot S \cdot 8 \ \text{bit/s}$$

**Example**

For $N = 200$ operator screens, $f = 4$ updates/s each carrying a 600-byte batch plus 4 bytes of framing:

$$B = 200 \cdot 4 \cdot 604 \cdot 8 = 3{,}865{,}600\ \text{bit/s} \approx 3.9\ \text{Mbit/s}$$

This is per-gateway egress, and it scales linearly with clients. Filtering by subscription, conflation, and compression reduce it.

### Reliability and Session Management

#### Heartbeats and Dead-Peer Detection

TCP can keep a half-open connection alive for a long time after the peer has vanished (cable pulled, NAT entry dropped, device powered off). Idle connections are also dropped by proxies and NAT devices, often after 30 to 120 seconds [Inference: timeouts vary widely by device and configuration].

| Mechanism | Applies to | Notes |
| --- | --- | --- |
| **WebSocket Ping/Pong** | WebSocket | Protocol-level; browsers answer pings automatically but the standard browser API cannot send them, so browser clients need application-level heartbeats |
| **Application heartbeat message** | WebSocket | Small JSON or binary frame sent every 15 to 30 s; detects dead peers from the browser side |
| **SSE comment line** (`: keepalive`) | SSE | Sent by the server every 15 to 30 s; invisible to application code |
| **TCP keepalive** | Both | OS-level; intervals often too long to be useful by default |
| **Idle-timeout alignment** | Both | Proxy idle timeout must exceed the heartbeat interval (for example, heartbeat 20 s with a 60 s proxy timeout) |

A liveness rule: declare the peer dead if no traffic (data or heartbeat) is received within $k \cdot T_{hb}$, where $T_{hb}$ is the heartbeat interval and $k$ is typically 2 to 3.

#### Reconnection with Exponential Backoff and Jitter

After a disconnect, all clients retrying simultaneously can overload a recovering server. Use exponential backoff with **full jitter**:

$$t_n = U\!\left(0,\ \min\left(t_{max},\ t_0 \cdot 2^{n}\right)\right)$$

where $n$ is the retry number, $t_0$ the base delay (for example, 500 ms), $t_{max}$ the cap (for example, 30 s), and $U(a,b)$ a uniform random draw. Reset $n$ after a connection has been stable for some period. The native `EventSource` reconnects with a fixed delay (`retry`), so servers that need jitter can vary the `retry:` value they send per client.

#### Resumption and Replay

Neither protocol guarantees delivery across a reconnect. To avoid gaps:

1. Assign each event a monotonically increasing ID (per stream or per subscription).
2. Keep a bounded **replay buffer** (ring buffer) of recent events on the server.
3. On reconnect, the client sends the last ID it processed (`Last-Event-ID` header for SSE; a `resume` message or query parameter for WebSocket).
4. The server replays missing events; if the requested ID has already fallen out of the buffer, it sends a **reset** signal and the client reloads a full snapshot.

For state-like data (tag values), "snapshot on reconnect" is usually simpler than replay. For event-like data (alarms, audit events), replay or a persistent log is required.

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GET /stream (SSE) Last-Event-ID none
    S-->>C: id 100 reading
    S-->>C: id 101 alarm
    Note over C,S: Network drops, client last processed id is 101
    S--xC: id 102 lost in transit
    S--xC: id 103 lost in transit
    Note over C: EventSource waits retry interval then reconnects
    C->>S: GET /stream Last-Event-ID 101
    S->>S: Look up ids after 101 in replay buffer
    alt ids still in buffer
        S-->>C: id 102 replayed
        S-->>C: id 103 replayed
        S-->>C: id 104 live
    else ids no longer in buffer
        S-->>C: event reset with new snapshot
        S-->>C: id 200 live
    end
```

#### Delivery Semantics

| Level | Meaning | How to achieve |
| --- | --- | --- |
| **At-most-once** | Messages may be lost, never repeated | Plain send with no acknowledgment (default) |
| **At-least-once** | No loss, possible duplicates | Sequence numbers, acknowledgments, replay on reconnect |
| **Effectively-once** | At-least-once plus idempotent handling | Deduplicate on event ID or (`tag`, `timestamp`) |

Alarms and commands should be at-least-once with deduplication. High-rate telemetry is usually fine at-most-once with periodic snapshots.

#### Backpressure and Slow Consumers

A server that writes faster than a client reads fills kernel and application buffers.

- **Server side:** check the send buffer or queue length per connection; conflate state updates, drop the oldest, or close the connection with code 1008 or 1013 when a limit is exceeded.
- **Browser WebSocket API:** `socket.bufferedAmount` reports queued outgoing bytes. Stop sending when it exceeds a threshold.
- **Receive side:** browsers offer no backpressure for `onmessage` or `EventSource`, so the server must regulate its own rate.

### Security

Long-lived connections have their own attack surface. Apply defense in depth.

#### Transport and Authentication

- Use **`wss://` and HTTPS** exclusively, with TLS 1.2 or higher (preferably TLS 1.3). Plain `ws://` exposes data and credentials and is frequently blocked or tampered with by intermediaries.
- **Origin validation:** browsers always send `Origin` on WebSocket handshakes, and servers must check it against an allow-list. Without this check, **Cross-Site WebSocket Hijacking (CSWSH)** lets a malicious web page use a victim's logged-in browser (and its cookies) to open an authenticated socket. The same-origin policy does **not** protect WebSocket handshakes.
- If authentication uses cookies, also use `SameSite` cookie attributes and/or a CSRF-style token in the handshake or first message.
- **Browser limitation:** the standard `WebSocket` API cannot set arbitrary headers. Common approaches are:

| Approach | Notes |
| --- | --- |
| Session cookie (same site) | Simple; requires Origin check and SameSite |
| **Short-lived, single-use ticket** obtained from an authenticated REST call and passed as a query parameter | Avoids long-lived tokens in URLs; ticket expires in seconds |
| Token in the first message after connect | Server closes the socket (for example, code 4401) if not authenticated within a few seconds |
| Sub-protocol header carrying a token | Hacky and leaks into logs; avoid unless required |
| Non-browser clients | Can send `Authorization` or use mutual TLS normally |

- Do not put long-lived bearer tokens in URLs; query strings end up in proxy and server logs.
- **Re-authorize on token expiry:** a socket can outlive the access token that opened it. Track token expiry, require refresh messages, or close the connection at expiry. Also re-check permissions when they change.

#### Authorization and Input Handling

- Enforce authorization **per subscription and per message**, not only at connect time (for example, client may read site A but not site B; may read but not write tags).
- Default-deny writes; separate read-only streams from control channels where possible.
- Validate every incoming message against a schema; cap message size (for example, 64 KiB), nesting depth, and field lengths. Reject unknown message types.
- Rate-limit messages per connection and subscription requests per client, and cap subscriptions per connection.
- Treat all data pushed into a web page as untrusted for rendering: escape output to avoid cross-site scripting.
- Never pass received strings directly into shell commands, queries, or device writes.

#### Resource-Exhaustion Defenses

| Risk | Mitigation |
| --- | --- |
| Connection floods | Per-IP and per-identity connection limits; authenticate before allocating large buffers |
| Slowloris-style idle connections | Handshake timeout; authentication deadline; idle timeout |
| Oversized messages / decompression bombs | Maximum message size; limits on `permessage-deflate` window size and decompressed size |
| Memory growth from slow readers | Bounded per-connection queues; disconnect policy |
| Subscription explosion | Maximum subscriptions per connection; wildcard restrictions |
| Reconnect storms | Jitter on clients; server-side rate limiting and `Retry-After` on handshake rejection |

#### Compression Caveat

Compressing secrets together with attacker-influenced data can leak information through length changes (the CRIME/BREACH family of attacks). Avoid enabling compression for streams that mix secret tokens with attacker-controlled content [Inference: practical risk depends on the application's data flow].

#### Industrial Security Context

- Place streaming endpoints behind an **API gateway or reverse proxy in an industrial DMZ**; do not expose control-network hosts directly to the internet. Apply IEC 62443 zone-and-conduit thinking.
- Where data must flow out of a zone only, consider a one-way gateway or data diode and feed the streaming endpoint from the replicated side.
- Keep the controller's own limits, interlocks, and key switches as the final authority. A WebSocket command channel must never be the only protection for a safety-relevant action.
- Log connection events (connect, authenticate, subscribe, close with code) and all control messages with user identity for audit, without logging secrets.
- Certificates need automated rotation, and device clocks must be correct for validation.

### Proxies, Load Balancers, and Deployment

| Concern | Guidance |
| --- | --- |
| **Upgrade support** | The reverse proxy must forward `Upgrade` and `Connection` headers (HTTP/1.1) or support Extended CONNECT (HTTP/2, HTTP/3). Verify it with a real test. |
| **Idle timeouts** | Default proxy and load balancer timeouts (often 60 s) close quiet connections. Raise them or send heartbeats more often than the timeout. |
| **Response buffering (SSE)** | Proxies that buffer responses delay or batch events. Disable buffering for the stream route, for example with the `X-Accel-Buffering: no` response header for nginx, or equivalent settings. |
| **Compression (SSE)** | Response compression can hold data until a buffer fills. Flush after each event or disable compression for the stream. |
| **Sticky sessions** | Needed only if server-side per-connection state is not shared; prefer stateless handlers backed by a shared event log or bus. |
| **Horizontal scaling** | Each instance holds a subset of connections. A shared broker or bus (Redis pub/sub, NATS, Kafka, MQTT) distributes events to all instances so any client sees any event. |
| **Connection limits** | Tune file-descriptor limits, worker/event-loop settings, and memory per connection. Use an asynchronous/event-driven server for tens of thousands of idle connections. |
| **Rolling deploys** | Draining closes sockets and triggers a reconnect wave. Send close code 1001 or 1012, stagger restarts, and rely on client jitter. |
| **Observability** | Track active connections, connect/disconnect rate, messages per second, bytes per second, send-queue depth, close codes, and replay hits and misses. |
| **HTTP/2 for SSE** | Strongly recommended to avoid the per-origin connection cap of HTTP/1.1. |
| **Timeouts on the server** | Set handshake, authentication, write, and idle deadlines so zombie connections are reclaimed. |

Memory per connection is roughly

$$M_{total} \approx N_{conn} \cdot (M_{socket} + M_{tls} + M_{app} + Q_{max})$$

where $Q_{max}$ is the per-connection outgoing queue limit. Bound $Q_{max}$ explicitly, otherwise slow clients dominate memory. [Inference: per-connection overhead varies widely by language runtime and library; measure it on the target platform.]

### Practical Examples

#### Example: Browser WebSocket Client with Reconnect

```javascript
class TagStream {
  constructor(url, tags, onReading) {
    this.url = url;
    this.tags = tags;
    this.onReading = onReading;
    this.attempt = 0;
    this.lastSeq = 0;
    this.closedByUser = false;
    this.connect();
  }

  connect() {
    // A short-lived, single-use ticket is fetched from an authenticated REST endpoint.
    fetch("/api/v1/stream-ticket", { method: "POST", credentials: "include" })
      .then(r => r.json())
      .then(({ ticket }) => this.open(ticket))
      .catch(() => this.scheduleReconnect());
  }

  open(ticket) {
    const ws = new WebSocket(`${this.url}?ticket=${encodeURIComponent(ticket)}`, "plant.v1.json");
    this.ws = ws;

    ws.onopen = () => {
      this.attempt = 0;
      ws.send(JSON.stringify({
        type: "subscribe", id: "s1", tags: this.tags, resumeFromSeq: this.lastSeq
      }));
      this.startHeartbeat();
    };

    ws.onmessage = (ev) => {
      this.lastActivity = Date.now();
      const msg = JSON.parse(ev.data);
      switch (msg.type) {
        case "reading":
          if (msg.seq <= this.lastSeq) return;            // drop duplicates
          this.lastSeq = msg.seq;
          this.onReading(msg.data);
          break;
        case "snapshot":                                   // full state reload
          msg.data.forEach(this.onReading);
          this.lastSeq = msg.seq;
          break;
        case "pong":
          break;
      }
    };

    ws.onclose = (ev) => {
      this.stopHeartbeat();
      if (!this.closedByUser && ev.code !== 4401 && ev.code !== 4403) this.scheduleReconnect();
    };
    ws.onerror = () => { /* onclose follows; details are intentionally hidden by browsers */ };
  }

  startHeartbeat() {
    this.lastActivity = Date.now();
    this.hb = setInterval(() => {
      if (Date.now() - this.lastActivity > 45000) { this.ws.close(); return; }  // dead peer
      if (this.ws.readyState === WebSocket.OPEN) this.ws.send(JSON.stringify({ type: "ping" }));
    }, 15000);
  }
  stopHeartbeat() { clearInterval(this.hb); }

  scheduleReconnect() {
    const cap = Math.min(30000, 500 * 2 ** this.attempt++);
    setTimeout(() => this.connect(), Math.random() * cap);       // full jitter
  }

  close() { this.closedByUser = true; this.ws && this.ws.close(1000); }
}

const stream = new TagStream("wss://gw.plant.example/api/v1/stream", ["TT-101", "PT-302"],
  (r) => console.log(`${r.tag} = ${r.value} ${r.unit} (${r.quality})`));
```

**Output**

```text
TT-101 = 72.4 Cel (Good)
PT-302 = 412 kPa (Good)
TT-101 = 72.5 Cel (Good)
```

#### Example: Browser SSE Client

```javascript
const es = new EventSource("/api/v1/stream/tags?tags=TT-101,PT-302", { withCredentials: true });

es.addEventListener("reading", (ev) => {
  const r = JSON.parse(ev.data);
  console.log(`id=${ev.lastEventId} ${r.tag}=${r.value} ${r.unit}`);
});

es.addEventListener("alarm", (ev) => {
  const a = JSON.parse(ev.data);
  console.warn(`ALARM ${a.id} on ${a.tag} severity ${a.severity}`);
});

es.addEventListener("reset", () => {
  // Server could not replay from Last-Event-ID: reload a full snapshot over REST.
  fetch("/api/v1/tags/snapshot").then(r => r.json()).then(renderSnapshot);
});

es.onopen  = () => console.log("stream open");
es.onerror = () => console.log("stream error; readyState =", es.readyState);
// readyState 0 (CONNECTING): browser will retry automatically
// readyState 2 (CLOSED): fatal error such as a non-200 status; create a new EventSource manually

// es.close();  // stop listening and prevent reconnection
```

#### Example: Fetch-Based SSE with an Authorization Header

```javascript
async function streamWithBearer(url, token, onEvent, signal) {
  const res = await fetch(url, {
    headers: { Accept: "text/event-stream", Authorization: `Bearer ${token}` },
    signal,
  });
  if (!res.ok || !res.body) throw new Error(`HTTP ${res.status}`);

  const reader = res.body.pipeThrough(new TextDecoderStream()).getReader();
  let buf = "";
  for (;;) {
    const { value, done } = await reader.read();
    if (done) break;
    buf += value;
    let idx;
    while ((idx = buf.indexOf("\n\n")) >= 0) {             // blank line ends an event
      const raw = buf.slice(0, idx); buf = buf.slice(idx + 2);
      const ev = { event: "message", data: [], id: undefined };
      for (const line of raw.split("\n")) {
        if (line.startsWith(":")) continue;                // comment / heartbeat
        const [k, ...rest] = line.split(":");
        const v = rest.join(":").replace(/^ /, "");
        if (k === "data") ev.data.push(v);
        else if (k === "event") ev.event = v;
        else if (k === "id") ev.id = v;
      }
      onEvent({ ...ev, data: ev.data.join("\n") });
    }
  }
}
```

This sketch omits automatic reconnection and `Last-Event-ID`; a production client must implement both (or use a maintained library).

#### Example: Python WebSocket Server (asyncio, `websockets` Library)

Package APIs change between releases (the listed handler signature and `serve` usage follow recent `websockets` versions). Authentication, TLS, and authorization are simplified and must be added for production.

```python
# ws_server.py
import asyncio
import json
import random
from datetime import datetime, timezone

import websockets

TAGS = {"TT-101": 72.4, "PT-302": 412.0}
UNITS = {"TT-101": "Cel", "PT-302": "kPa"}
MAX_QUEUE = 100                     # per-client backlog limit
subscribers: dict = {}              # websocket -> {"tags": set, "queue": asyncio.Queue}
seq = 0


def now_iso() -> str:
    return datetime.now(timezone.utc).isoformat(timespec="milliseconds").replace("+00:00", "Z")


async def simulator():
    """Stands in for the southbound scanner; fans changes out to subscribers."""
    global seq
    while True:
        await asyncio.sleep(0.25)
        tag = random.choice(list(TAGS))
        TAGS[tag] = round(TAGS[tag] + random.uniform(-0.3, 0.3), 1)
        seq += 1
        msg = {"type": "reading", "seq": seq, "ts": now_iso(),
               "data": {"tag": tag, "value": TAGS[tag], "unit": UNITS[tag], "quality": "Good"}}
        for ws, sub in list(subscribers.items()):
            if tag in sub["tags"]:
                if sub["queue"].full():                      # slow consumer: drop oldest (conflate)
                    sub["queue"].get_nowait()
                sub["queue"].put_nowait(msg)


async def sender(ws, queue):
    while True:
        msg = await queue.get()
        await ws.send(json.dumps(msg))


async def handler(ws):
    queue = asyncio.Queue(maxsize=MAX_QUEUE)
    sub = {"tags": set(), "queue": queue}
    subscribers[ws] = sub
    send_task = asyncio.create_task(sender(ws, queue))
    try:
        async for raw in ws:
            if len(raw) > 65536:
                await ws.close(1009, "message too big")
                return
            try:
                msg = json.loads(raw)
            except json.JSONDecodeError:
                await ws.close(1007, "invalid JSON")
                return
            if msg.get("type") == "subscribe":
                requested = set(msg.get("tags", [])) & set(TAGS)       # authorization check goes here
                sub["tags"] = requested
                snapshot = [{"tag": t, "value": TAGS[t], "unit": UNITS[t], "quality": "Good"}
                            for t in requested]
                await ws.send(json.dumps({"type": "snapshot", "id": msg.get("id"),
                                          "seq": seq, "data": snapshot}))
            elif msg.get("type") == "ping":
                await ws.send(json.dumps({"type": "pong"}))
    finally:
        send_task.cancel()
        subscribers.pop(ws, None)


async def main():
    # ping_interval/ping_timeout enable protocol-level liveness checks
    async with websockets.serve(handler, "0.0.0.0", 8765, ping_interval=20, ping_timeout=20,
                                max_size=65536, origins=["https://hmi.plant.example"]):
        await simulator()


asyncio.run(main())
```

#### Example: Python SSE Server (FastAPI) with Replay

```python
# sse_server.py  (run: uvicorn sse_server:app --port 8080)
import asyncio
import json
from collections import deque
from typing import Annotated

from fastapi import FastAPI, Header, Request
from fastapi.responses import StreamingResponse

app = FastAPI()

BUFFER = deque(maxlen=1000)         # (id, event_name, payload) ring buffer for replay
clients: set[asyncio.Queue] = set()
next_id = 1


async def publish(event: str, payload: dict):
    global next_id
    item = (next_id, event, payload)
    next_id += 1
    BUFFER.append(item)
    for q in list(clients):
        if q.full():
            q.get_nowait()                      # conflate: drop oldest for a slow client
        q.put_nowait(item)


def format_sse(item) -> str:
    eid, event, payload = item
    return f"id: {eid}\nevent: {event}\ndata: {json.dumps(payload)}\n\n"


@app.get("/api/v1/stream/tags")
async def stream(request: Request, last_event_id: Annotated[str | None, Header()] = None):
    q: asyncio.Queue = asyncio.Queue(maxsize=200)
    clients.add(q)

    async def gen():
        try:
            yield "retry: 3000\n\n"
            if last_event_id and last_event_id.isdigit():
                last = int(last_event_id)
                oldest = BUFFER[0][0] if BUFFER else next_id
                if last + 1 < oldest:                                  # gap exceeds the buffer
                    yield "event: reset\ndata: {}\n\n"
                else:
                    for item in list(BUFFER):
                        if item[0] > last:
                            yield format_sse(item)
            while True:
                if await request.is_disconnected():
                    break
                try:
                    item = await asyncio.wait_for(q.get(), timeout=15)
                    yield format_sse(item)
                except asyncio.TimeoutError:
                    yield ": keepalive\n\n"                            # heartbeat comment
        finally:
            clients.discard(q)

    return StreamingResponse(gen(), media_type="text/event-stream",
                             headers={"Cache-Control": "no-cache", "X-Accel-Buffering": "no"})


@app.on_event("startup")
async def start_simulator():
    async def sim():
        value = 72.4
        while True:
            await asyncio.sleep(1)
            value = round(value + 0.1, 1)
            await publish("reading", {"tag": "TT-101", "value": value, "quality": "Good"})
    asyncio.create_task(sim())
```

There is a subtle race in this sketch: events published between the buffer read and the registration of the queue could be missed or duplicated. A production implementation registers the client queue and snapshots the buffer atomically. The `on_event` startup hook is deprecated in newer FastAPI versions in favor of lifespan handlers, so check the current API.

#### Example: Reverse Proxy Configuration (nginx)

```nginx
# WebSocket endpoint
location /api/v1/stream {
    proxy_pass http://gateway_backend;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection "upgrade";
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_read_timeout 3600s;       # must exceed the heartbeat interval
    proxy_send_timeout 3600s;
}

# SSE endpoint
location /api/v1/stream/tags {
    proxy_pass http://gateway_backend;
    proxy_http_version 1.1;
    proxy_set_header Connection "";
    proxy_buffering off;            # deliver events immediately
    proxy_cache off;
    gzip off;                       # avoid compression buffering
    proxy_read_timeout 3600s;
    chunked_transfer_encoding on;
}
```

Directive names and defaults are specific to nginx and change between versions; other proxies (HAProxy, Envoy, cloud load balancers) have equivalent settings.

#### Example: MQTT over WebSocket

MQTT brokers commonly expose a WebSocket listener so browsers can connect. The client uses the `mqtt` sub-protocol and each MQTT control packet travels in a binary WebSocket frame.

```javascript
// Using the mqtt.js library in a browser or Node.js
import mqtt from "mqtt";

const client = mqtt.connect("wss://broker.plant.example:8884/mqtt", {
  clientId: "hmi-" + Math.random().toString(16).slice(2),
  username: "hmi-user",
  password: await fetchShortLivedToken(),   // application-provided; avoid long-lived secrets in pages
  reconnectPeriod: 2000,
  keepalive: 30,
});

client.on("connect", () => client.subscribe("plant/line1/+/temperature", { qos: 1 }));
client.on("message", (topic, payload) => {
  console.log(topic, JSON.parse(payload.toString()));
});
```

This gives a browser access to the broker's topic tree and delivery guarantees (MQTT QoS levels), at the cost of exposing the broker to web clients. Restrict topics with broker ACLs.

### Interworking with Other IIoT Protocols

| Protocol | Role relative to WebSocket/SSE |
| --- | --- |
| **MQTT** | Broker-based pub-sub. **MQTT over WebSocket** is the standard way to reach a broker from a browser. SSE or WebSocket endpoints can also be fed by a gateway subscribed to MQTT. |
| **OPC UA** | Binary TCP (`opc.tcp`) is the usual transport; the OPC UA specification also defines a WebSocket-based secure channel mapping (`opc.wss`) with JSON or binary encoding. Gateways often bridge OPC UA subscriptions to SSE or WebSocket for web HMIs. Support varies by stack. |
| **REST/HTTP** | Complements push: REST for snapshots, history, configuration, and commands; SSE/WebSocket for change notification. |
| **AMQP 1.0** | Some brokers expose AMQP over WebSocket for firewall traversal [verify per broker]. |
| **GraphQL** | Subscriptions commonly ride on WebSocket (sub-protocol `graphql-transport-ws`) or SSE. |
| **gRPC** | Native streaming over HTTP/2; browsers need gRPC-Web, which supports limited streaming modes. |
| **CoAP** | CoAP over WebSocket is defined (RFC 8323) for constrained-device gateways and browser clients. |
| **DDS and Kafka** | Typically bridged to WebSocket/SSE by a gateway or web-facing adapter; not directly browser-accessible. |
| **WebTransport** | Newer HTTP/3-based API offering streams and datagrams [Unverified: browser and server support varies; verify before relying on it]. |

### Choosing Between WebSocket, SSE, and Alternatives

| Scenario | Recommended choice | Rationale |
| --- | --- | --- |
| Read-only dashboard of tag values and alarms | **SSE** (over HTTP/2) | Simple, auto-reconnect, proxy-friendly |
| Operator screen with frequent subscription changes and acknowledgments | **WebSocket** (or SSE + REST) | Bidirectional control on one channel, or split channels for simplicity |
| Browser access to an MQTT broker | **MQTT over WebSocket** | Standard transport |
| Binary telemetry to a web client | **WebSocket** with CBOR/Protobuf | SSE is text-only |
| Progress of a firmware update or long job | **SSE** | One-way status stream |
| Interactive remote terminal or diagnostic console | **WebSocket** | Low-latency bidirectional |
| Device-to-cloud uplink through strict corporate proxies | **WebSocket** or HTTPS long-polling | Depends on what the proxy allows |
| Service-to-service streaming inside a cluster | **gRPC streaming** or a message bus | Better flow control and typing |
| Hard real-time or safety function | **Neither** | Use deterministic industrial Ethernet or fieldbus |

### Troubleshooting

| Symptom | Likely causes |
| --- | --- |
| WebSocket handshake fails with 400/403/426 | Missing `Upgrade`/`Connection` headers through the proxy; Origin not allowed; wrong `Sec-WebSocket-Version`; sub-protocol mismatch |
| Handshake succeeds then closes immediately (1006 in browser) | Authentication failure after upgrade; proxy idle timeout; TLS terminated incorrectly; server exception |
| Connection drops every ~60 seconds | Proxy or load balancer idle timeout; no heartbeats |
| `wss://` fails but `ws://` works | Certificate problem (expired, wrong hostname, untrusted CA); mixed-content rules |
| Mixed-content blocked | A page served over HTTPS may not open `ws://`; use `wss://` |
| SSE events arrive in bursts or late | Proxy response buffering; compression buffering; missing flush on the server |
| `EventSource` reports error and never reconnects | Non-200 status, wrong `Content-Type`, or HTTP 204 returned; readyState is `CLOSED`, so the client must create a new `EventSource` |
| SSE works for a few tabs, then everything stalls | HTTP/1.1 per-origin connection limit; move to HTTP/2 |
| CORS error on `EventSource` | Missing `Access-Control-Allow-Origin` (and `Access-Control-Allow-Credentials` with `withCredentials`) |
| Cannot send `Authorization` from browser | Native APIs lack a header option; use cookies, tickets, or a fetch-based client |
| Missed events after reconnect | No `id`/sequence numbers or replay buffer; buffer too small |
| Duplicated events after reconnect | Replay overlap; add deduplication on event ID |
| Memory grows under load | Unbounded per-connection queues; slow consumers; no disconnect policy |
| Sockets count keeps rising | Missing close handling; no dead-peer detection; zombie connections from half-open TCP |
| High CPU with compression | `permessage-deflate` on many connections; reduce window size or disable |
| Messages out of order across instances | Multiple gateway instances without a shared ordered source; include sequence numbers and order at the source |
| Works on LAN but not through corporate network | Intercepting proxy blocks upgrades; fall back to SSE or long polling |
| Stale values with no error | Server keeps the stream open but the southbound scanner stopped; publish source timestamps and alarm on staleness |

Useful tools include the browser developer tools network panel (WebSocket frames and event streams), `curl -N` for SSE, `websocat` or `wscat` for WebSocket, packet captures with Wireshark (using TLS key logging for `wss`), and load-testing tools that can hold many idle connections.

```bash
# Watch an SSE stream (-N disables curl output buffering)
curl -N -H "Accept: text/event-stream" https://gw.plant.example/api/v1/stream/tags?tags=TT-101

# Interactive WebSocket session
websocat "wss://gw.plant.example/api/v1/stream?ticket=abc123"
```

### Design Best Practices

1. Pick SSE when the flow is one-way text and WebSocket when you need binary data, frequent client messages, or an existing WebSocket-based protocol. Split channels (SSE down, REST up) when commands are infrequent.
2. Use HTTPS/`wss` everywhere, and serve SSE over HTTP/2 or HTTP/3.
3. Validate `Origin` on every WebSocket handshake, and protect cookie-authenticated endpoints against cross-site hijacking.
4. Authenticate with cookies or short-lived single-use tickets, never long-lived tokens in URLs; re-authorize at token expiry and on permission changes.
5. Define a versioned message envelope with type, sequence number, correlation ID, timestamp, unit, and quality.
6. Deliver a snapshot first, then deltas, and include sequence IDs so clients detect gaps.
7. Implement replay with bounded buffers for event-like data, and snapshot-on-reconnect for state-like data.
8. Send heartbeats more often than the shortest idle timeout in the path, and detect dead peers with a miss threshold.
9. Reconnect with exponential backoff and full jitter; avoid synchronized reconnect storms after restarts.
10. Bound everything: message size, subscriptions per connection, per-client queue depth, connections per identity, and decompressed size.
11. Conflate state updates for slow consumers and disconnect persistent laggards.
12. Fan out from a cache or bus rather than translating client subscriptions into device reads.
13. Disable proxy buffering for SSE routes, and verify upgrade forwarding and idle timeouts for WebSocket routes.
14. Keep safety-critical enforcement in the control system; treat the web channel as an untrusted convenience path.
15. Monitor connection counts, message rates, queue depths, close codes, and data freshness; test failure paths including network loss, proxy restart, token expiry, and mass reconnect.

**Conclusion**

WebSockets and Server-Sent Events turn the request/response web into a push-capable medium, which makes them well suited to live dashboards, alarm feeds, remote consoles, and browser access to industrial messaging infrastructure. WebSocket offers a full-duplex channel with text and binary frames and a flexible sub-protocol model, but leaves reconnection, resumption, and message contracts to the application. SSE offers a simpler one-way stream with built-in reconnection and event-ID resumption, at the cost of text-only payloads and limited header control in browsers. Dependable industrial deployments pair either technology with snapshots, sequence numbers, bounded queues, heartbeats, jittered reconnects, strict origin and authorization checks, and a gateway that decouples client load from devices. Both remain IT-layer tools: deterministic control and safety functions belong on industrial fieldbus and Ethernet networks, not on TCP-based web channels.

**Related Topics**

- MQTT over WebSocket and broker listener security configuration
- OPC UA over WebSocket (`opc.wss`) and OPC UA PubSub JSON encoding
- HTTP/2 and HTTP/3 multiplexing and Extended CONNECT for WebSocket
- WebTransport and the WebSocket Stream API
- Backpressure, flow control, and conflation strategies for telemetry fan-out
- Event sourcing, replay logs, and durable streams (Kafka, NATS JetStream)
- Cross-Site WebSocket Hijacking and browser security models (CORS, SameSite cookies)
- Reverse proxy and API gateway tuning for long-lived connections
- Web HMI design with SSE/WebSocket and snapshot-plus-delta state synchronization
- GraphQL subscriptions and gRPC-Web streaming
- REST/JSON companion APIs for configuration, history, and commands
- Load testing and capacity planning for tens of thousands of idle connections
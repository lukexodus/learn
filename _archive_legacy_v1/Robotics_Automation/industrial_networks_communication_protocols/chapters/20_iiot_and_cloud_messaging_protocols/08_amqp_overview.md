## AMQP Overview


### Introduction

**AMQP (Advanced Message Queuing Protocol)** is a binary, application-layer protocol for reliable, interoperable business messaging between applications and message brokers. It was started in 2003 at JPMorgan Chase to give financial institutions a vendor-neutral alternative to proprietary message-oriented middleware. Its design goals are:

- **Reliability:** acknowledgments, durable storage and transactional or confirmed delivery.
- **Interoperability:** a wire-level specification, so clients and brokers from different vendors work together.
- **Flexible routing:** messages are routed by rules, not only by a fixed topic string.
- **Security:** SASL authentication and TLS.

In Industrial Networks and IIoT, AMQP commonly sits **above the plant floor**. Field protocols such as Modbus, PROFINET and OPC UA collect data, and MQTT often moves telemetry from edge to broker. AMQP then links enterprise and cloud systems (MES, ERP, historians, analytics pipelines, cloud ingestion services), where guaranteed delivery, work queues, routing and dead-letter handling matter more than minimal footprint.

#### Two Different Protocols Share the Name

| Aspect | AMQP 0-9-1 | AMQP 1.0 |
| --- | --- | --- |
| Published | 2008 (0-9-1 revision) | OASIS Standard 2012, ISO/IEC 19464:2014 |
| Scope of the standard | Defines **both** the wire protocol and the broker model (exchanges, bindings, queues) | Defines only the **wire protocol and message format**, leaving broker internals undefined |
| Topology assumption | Client-to-broker | Symmetric peers (client, broker, router or service can each send or receive) |
| Routing model | Exchange, binding and queue model in the spec | Addresses only; routing semantics are implementation-specific |
| Flow control | Consumer prefetch (`basic.qos`), connection-level flow | Link credit plus session windows |
| Type system | Field tables and a limited set of types | Rich self-describing type system |
| Compatibility | Not wire-compatible with 1.0 | Not wire-compatible with 0-9-1 |
| Typical products | RabbitMQ (core protocol), LavinMQ | Azure Service Bus and Event Hubs, ActiveMQ Artemis, Apache Qpid, RabbitMQ 4.x (native support), IBM MQ (AMQP channel) |

Product support changes frequently, so verify current protocol support in each vendor's documentation.

Earlier drafts (0-8, 0-9, 0-10) also existed and are mostly historical. **A client speaking one AMQP version cannot talk to an endpoint speaking the other** unless a broker implements both or a gateway translates.

Conventions used below: default TCP port **5672** for plain AMQP and **5671** for AMQP over TLS (`amqps`), for both versions.

---

### AMQP 0-9-1 Model

#### Entities

| Entity | Role |
| --- | --- |
| **Producer** | Application that publishes messages |
| **Exchange** | Receives messages from producers and routes them to queues according to type and bindings |
| **Binding** | Rule linking an exchange to a queue, optionally with a binding key or header arguments |
| **Queue** | Buffer that stores messages until consumers take them |
| **Consumer** | Application that receives messages from a queue |
| **Connection** | Long-lived TCP (optionally TLS) connection to the broker |
| **Channel** | Lightweight virtual connection multiplexed over one connection, used for nearly all operations |
| **Virtual host (vhost)** | Namespace that isolates exchanges, queues, users and permissions within one broker |

A producer **never publishes directly to a queue**. It publishes to an exchange with a **routing key**, and the exchange decides where the message goes. The **default exchange** (name `""`, a direct exchange) is pre-declared and routes by queue name, which is why the simple "publish to queue X" pattern works.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="sans-serif" font-size="12">
<title>AMQP 0-9-1 Routing Model (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">AMQP 0-9-1 Routing Model (svg_diagram)</text>
<rect x="20" y="110" width="110" height="60" fill="#e3f2fd" stroke="#1565c0" />
<text x="75" y="136" text-anchor="middle" fill="#000000" font-weight="bold">Producer</text>
<text x="75" y="154" text-anchor="middle" fill="#000000" font-size="10">gateway-01</text>
<rect x="210" y="100" width="140" height="80" fill="#fff3e0" stroke="#ef6c00" />
<text x="280" y="126" text-anchor="middle" fill="#000000" font-weight="bold">Exchange</text>
<text x="280" y="144" text-anchor="middle" fill="#000000" font-size="10">plant.events (topic)</text>
<text x="280" y="162" text-anchor="middle" fill="#000000" font-size="10">routes by key + bindings</text>
<rect x="470" y="50" width="130" height="44" fill="#e8f5e9" stroke="#2e7d32" />
<text x="535" y="68" text-anchor="middle" fill="#000000" font-weight="bold">Queue</text>
<text x="535" y="84" text-anchor="middle" fill="#000000" font-size="10">alarms</text>
<rect x="470" y="128" width="130" height="44" fill="#e8f5e9" stroke="#2e7d32" />
<text x="535" y="146" text-anchor="middle" fill="#000000" font-weight="bold">Queue</text>
<text x="535" y="162" text-anchor="middle" fill="#000000" font-size="10">historian</text>
<rect x="470" y="206" width="130" height="44" fill="#e8f5e9" stroke="#2e7d32" />
<text x="535" y="224" text-anchor="middle" fill="#000000" font-weight="bold">Queue</text>
<text x="535" y="240" text-anchor="middle" fill="#000000" font-size="10">work-orders</text>
<rect x="660" y="50" width="100" height="44" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="710" y="77" text-anchor="middle" fill="#000000">Alarm engine</text>
<rect x="660" y="128" width="100" height="44" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="710" y="155" text-anchor="middle" fill="#000000">Historian</text>
<rect x="660" y="206" width="100" height="44" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="710" y="233" text-anchor="middle" fill="#000000">MES worker</text>
<line x1="130" y1="140" x2="208" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="170" y="132" text-anchor="middle" fill="#000000" font-size="10">publish</text>
<line x1="350" y1="120" x2="468" y2="74" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="350" y1="140" x2="468" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="350" y1="160" x2="468" y2="224" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="395" y="84" fill="#000000" font-size="10">*.*.alarm</text>
<text x="395" y="136" fill="#000000" font-size="10">#</text>
<text x="395" y="212" fill="#000000" font-size="10">line2.*.order</text>
<line x1="600" y1="72" x2="658" y2="72" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="600" y1="150" x2="658" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="600" y1="228" x2="658" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="390" y="282" text-anchor="middle" fill="#000000" font-size="11">Bindings (labelled on arrows) connect one exchange to several queues</text>
</svg>

#### Exchange Types

| Type | Routing rule | Industrial use |
| --- | --- | --- |
| **direct** | Exact match of routing key and binding key | Command to a specific device queue (`cmd.plc01`) |
| **fanout** | Copies to all bound queues, ignores the key | Broadcast a setpoint change or shutdown notice to all consumers |
| **topic** | Dot-separated key matched against patterns: `*` matches exactly one word, `#` matches zero or more | `plant.line2.plc01.alarm`, with consumers binding `*.*.*.alarm` or `plant.line2.#` |
| **headers** | Matches message header values (`x-match` of `all` or `any`), ignores the key | Route by `severity`, `site` or `schema` attributes |

The routing key has a maximum length of 255 bytes, and binding keys use the same dot-delimited syntax. Note that AMQP topic patterns use `.`, `*` and `#`, unlike MQTT, which uses `/`, `+` and `#`.

```mermaid
flowchart LR
    P["Producer publishes key plant.line2.plc01.alarm"] --> X{"Topic exchange plant.events"}
    X -- "binding *.*.*.alarm" --> Q1["Queue alarms"]
    X -- "binding plant.line2.#" --> Q2["Queue line2-all"]
    X -- "binding plant.line3.#" --> Q3["Queue line3-all"]
    Q1 --> C1["Alarm engine"]
    Q2 --> C2["Line 2 dashboard"]
    Q3 -. "no match, not delivered" .-> C3["Line 3 dashboard"]
```

A message delivered to two queues is **copied**, and each queue holds an independent copy. If **no** queue matches, the message is silently dropped unless the publisher sets the `mandatory` flag (the broker then returns it with `basic.return`) or an alternate exchange is configured (a RabbitMQ extension).

#### Queue Properties

| Property | Meaning |
| --- | --- |
| **Durable** | The queue definition survives a broker restart. Durable queues do not by themselves keep messages. |
| **Exclusive** | Usable by one connection only and deleted when it closes. |
| **Auto-delete** | Deleted when the last consumer unsubscribes. |
| **Arguments** | Broker-specific options, such as message TTL, max length, dead-letter exchange and queue type (RabbitMQ: classic, quorum or stream). |

**Persistence requires three things together:** a durable exchange, a durable queue and a message published with `delivery-mode = 2` (persistent). Adding publisher confirms is what tells the publisher the broker has taken responsibility for the message.

#### Message Structure (0-9-1)

A message consists of a **body** (opaque bytes) and **basic properties**:

| Property | Use |
| --- | --- |
| `content-type`, `content-encoding` | `application/json`, `application/x-protobuf`, `gzip` |
| `delivery-mode` | 1 transient, 2 persistent |
| `priority` | 0 to 9 (when the queue supports priorities) |
| `correlation-id`, `reply-to` | Request/response pattern |
| `message-id`, `timestamp`, `type`, `app-id`, `user-id` | Tracing and identification. The broker can verify `user-id` against the connection user (RabbitMQ behavior) |
| `expiration` | Per-message TTL in milliseconds, as a string |
| `headers` | Free-form key/value table |

#### Delivery Guarantees

| Mechanism | Direction | What it gives |
| --- | --- | --- |
| **Consumer acknowledgments** (`basic.ack`, `basic.nack`, `basic.reject`) | Broker to consumer | At-least-once delivery. An unacked message is requeued if the consumer's channel closes |
| **Publisher confirms** (`confirm.select`; RabbitMQ extension, not in the original 0-9-1 text) | Publisher to broker | The broker confirms it has taken responsibility for the message, including persistence for durable queues |
| **Transactions** (`tx.select`, `tx.commit`, `tx.rollback`) | Publisher | Atomic batches, but much slower than confirms in practice [Inference: varies by broker] |
| **Prefetch** (`basic.qos`) | Consumer | Limits unacknowledged messages in flight per consumer or channel |
| **Dead-letter exchanges** (RabbitMQ extension) | Broker | Rejected, expired or overflowed messages are rerouted for inspection or retry |

AMQP 0-9-1 delivers **at-most-once** (auto-ack) or **at-least-once** (manual ack with redelivery). True exactly-once delivery is not provided, so consumers should be **idempotent**, for example by deduplicating on `message-id`.

---

### AMQP 0-9-1 Wire Protocol

#### Connection Setup

The client opens a TCP connection and sends the 8-byte protocol header:



```
41 4D 51 50 00 00 09 01      "AMQP" 0 0 9 1
```

```mermaid
sequenceDiagram
    participant C as Client
    participant B as Broker
    C->>B: Protocol header AMQP 0 0 9 1
    B-->>C: connection.start (mechanisms PLAIN, EXTERNAL, locales)
    C->>B: connection.start-ok (mechanism, credentials)
    B-->>C: connection.tune (channel-max, frame-max, heartbeat)
    C->>B: connection.tune-ok (chosen values)
    C->>B: connection.open (virtual host)
    B-->>C: connection.open-ok
    C->>B: channel.open (channel 1)
    B-->>C: channel.open-ok
    C->>B: exchange.declare, queue.declare, queue.bind
    C->>B: basic.publish + content header + body
    B-->>C: basic.ack (publisher confirm)
    C->>B: channel.close, connection.close
```

Tuning values are negotiated: for `channel-max`, `frame-max` and `heartbeat`, the client accepts or lowers the server's offer (the exact rules for 0 meaning "no limit" differ slightly per value, so check the spec).

#### Frame Format

Every unit on the wire is a **frame**:

| Field | Size | Meaning |
| --- | --- | --- |
| Type | 1 byte | 1 method, 2 content header, 3 content body, 8 heartbeat |
| Channel | 2 bytes | 0 for connection-level frames, 1 or more for channels |
| Size | 4 bytes | Payload length in bytes |
| Payload | `Size` bytes | Method arguments, content header or body chunk |
| Frame end | 1 byte | Always `0xCE` |

Each frame therefore adds 8 bytes of overhead. Publishing a message takes **three frame kinds**: a method frame (`basic.publish`), a content header frame (body size and properties), and one or more body frames.

Methods are identified by a class ID and method ID, for example `connection` (10), `channel` (20), `exchange` (40), `queue` (50), `basic` (60), `confirm` (85) and `tx` (90). `basic.publish` is class 60, method 40.

**Example**

Publish the 5-byte message `hello` with an empty exchange and routing key `q` on channel 1:



```
Method frame:
01 00 01 00 00 00 0A 00 3C 00 28 00 00 00 01 71 00 CE
|  |     |           |     |     |     |  |     |  |
|  |     |           |     |     |     |  |     |  frame end
|  |     |           |     |     |     |  |     bit flags (mandatory, immediate)
|  |     |           |     |     |     |  routing key "q" (length 1)
|  |     |           |     |     |     exchange "" (length 0)
|  |     |           |     |     reserved (ticket)
|  |     |           |     method 40 (publish)
|  |     |           class 60 (basic)
|  |     size = 10
|  channel 1
type 1 (method)

Content header frame:
02 00 01 00 00 00 0E 00 3C 00 00 00 00 00 00 00 00 00 05 00 00 CE
                     class=60, weight=0, body size = 5, property flags = 0

Content body frame:
03 00 01 00 00 00 05 68 65 6C 6C 6F CE      "hello"
```

#### Body Splitting

A body larger than the negotiated `frame-max` $F$ is split across multiple body frames. Each carries up to $F - 8$ bytes of payload:

$$N_{body} = \left\lceil \frac{P}{F - 8} \right\rceil$$

**Example:** for a 1 MiB payload ($P = 1{,}048{,}576$) and $F = 131{,}072$, each frame carries $131{,}064$ bytes, so $N_{body} = 9$ and the framing overhead for the body is $9 \times 8 = 72$ bytes. RabbitMQ's default `frame_max` is 131072, but verify it for your version.

#### Heartbeats

Heartbeat frames are `08 00 00 00 00 00 00 CE`, 8 bytes with an empty payload. The heartbeat interval is negotiated in `connection.tune`. Each peer sends traffic (any frame counts) at roughly half the interval, and a peer that hears nothing for about two intervals typically closes the connection. Values of 0 disable heartbeats, which leaves half-open TCP connections undetected, and should be avoided in industrial networks with NAT or flaky links.

#### Flow Control: Prefetch

Consumer prefetch $N$ limits unacknowledged messages. For a single-threaded consumer that takes $t_p$ seconds to process a message on a link with acknowledgment round trip $R$:

$$\text{Rate} \approx \min\!\left(\frac{1}{t_p},\ \frac{N}{R + t_p}\right)$$

**Example:** $R = 50$ ms and $t_p = 5$ ms. With $N = 1$, the rate is $1/0.055 \approx 18$ messages per second. With $N = 50$, the ceiling moves to $1/t_p = 200$ messages per second. A simplified model [Inference], but it explains why prefetch of 1 is very slow on WAN links. Large prefetch values increase memory use on the client and unfairness between consumers.

---

### AMQP 1.0 Model

AMQP 1.0 is a different protocol that only standardizes how two peers exchange messages. It says nothing about exchanges, queues or bindings. A broker exposes **addresses**, and their meaning (queue, topic, subscription) is defined by the product.

#### Layering

| Layer | Purpose |
| --- | --- |
| **Transport (TCP)** | Reliable byte stream, optionally wrapped in TLS or WebSocket |
| **Connection** | Authenticated, negotiated channel between two containers (`open` and `close`) |
| **Session** | Bidirectional ordered sequence of frames on a connection (`begin` and `end`), with windowing. Multiple sessions per connection |
| **Link** | Unidirectional route between a **source** terminus and a **target** terminus (`attach` and `detach`), with a sender and a receiver role. Multiple links per session |
| **Delivery** | One message transfer with state and settlement |

```mermaid
flowchart TD
    A["Container A (client)"] --- CN["Connection: TCP + TLS, open/close"]
    CN --- B["Container B (broker or service)"]
    CN --> S1["Session 1 (channel 0): begin/end"]
    CN --> S2["Session 2 (channel 1)"]
    S1 --> L1["Link 1: sender to address telemetry"]
    S1 --> L2["Link 2: receiver from address commands"]
    S2 --> L3["Link 3: sender to address alarms"]
    L1 --> D1["Delivery: transfer, disposition"]
```

Because links are unidirectional and sessions multiplex them, one TCP connection can carry many independent message streams, each with its own flow control and settlement.

#### Performatives

Performatives are the protocol's commands. Each is a described list identified by a descriptor code.

| Code | Performative | Purpose |
| --- | --- | --- |
| 0x10 | `open` | Start a connection: container-id, max-frame-size, channel-max, idle-time-out |
| 0x11 | `begin` | Start a session: windows and handle-max |
| 0x12 | `attach` | Start a link: name, role, source, target, settle modes |
| 0x13 | `flow` | Update credit and windows, optionally drain |
| 0x14 | `transfer` | Send a message (or fragment of one) |
| 0x15 | `disposition` | Report or update delivery state, settle deliveries |
| 0x16 | `detach` | End a link |
| 0x17 | `end` | End a session |
| 0x18 | `close` | End a connection |

#### Frame Format

| Field | Size | Meaning |
| --- | --- | --- |
| Size | 4 bytes | Total frame size including the header |
| DOFF | 1 byte | Data offset in 4-byte words (minimum 2, giving an 8-byte header) |
| Type | 1 byte | 0 AMQP frame, 1 SASL frame |
| Channel / type-specific | 2 bytes | Session channel number for AMQP frames |
| Extended header | optional | Skipped using DOFF |
| Body | rest | Performative followed by payload |

A **heartbeat** is an empty AMQP frame, exactly 8 bytes: `00 00 00 08 02 00 00 00`. The `idle-time-out` (milliseconds) in `open` tells the peer the maximum silence before the connection may be closed, and peers typically send frames at about half that interval.

#### Protocol Header and Security Layers

AMQP 1.0 begins with an 8-byte header whose fourth byte is the **protocol ID**:

| Header | Meaning |
| --- | --- |
| `41 4D 51 50 00 01 00 00` | AMQP 1.0 (protocol ID 0) |
| `41 4D 51 50 02 01 00 00` | TLS layer (protocol ID 2), followed by the TLS handshake |
| `41 4D 51 50 03 01 00 00` | SASL layer (protocol ID 3), followed by SASL frames, then the AMQP header again |

Brokers that use TLS directly on port 5671 skip the ID 2 negotiation. Authentication uses **SASL** (PLAIN, EXTERNAL for client certificates, ANONYMOUS, and mechanisms such as SCRAM where implemented).

**Example**

An `open` performative with `container-id` of `c1` and all other fields defaulted:



```
00 00 00 12        frame size = 18
02                 DOFF = 2 (8-byte header)
00                 type = AMQP frame
00 00              channel 0
00 53 10           described type, descriptor 0x10 (open)
C0 05 01           list8, size 5, 1 element
A1 02 63 31        str8 "c1" (container-id)
```

#### Flow Control: Link Credit

AMQP 1.0 flow control is **receiver-driven**. The receiver grants **link credit**, and the sender may transfer at most that many messages before it needs more. The `flow` performative updates the credit, the sender's `delivery-count` and, optionally, asks the sender to **drain** (use up or cancel remaining credit).

The session layer adds **windows** (`incoming-window`, `outgoing-window`) that bound the number of unsettled transfer frames in transit. Together they let a broker or router protect itself without application-level coordination.

#### Settlement and Delivery Guarantees

Each delivery has a **state** and is eventually **settled** (forgotten by both sides):

| Terminal state | Code | Meaning |
| --- | --- | --- |
| **Accepted** | 0x24 | Receiver processed the message successfully |
| **Rejected** | 0x25 | Message invalid, not processed, may carry an error |
| **Released** | 0x26 | Not processed, may be redelivered (delivery count unchanged) |
| **Modified** | 0x27 | Not processed, may be redelivered with annotations (for example delivery-failed, which counts an attempt) |
| Received (non-terminal) | 0x23 | Partial progress, used to resume transfers |

Delivery guarantees follow from two negotiated link modes:

| Sender settle mode | Receiver settle mode | Guarantee |
| --- | --- | --- |
| **settled** (pre-settled) | first | **At most once**. Fire-and-forget, no acknowledgment needed |
| unsettled | first | **At least once**. The sender retains the message until it sees an outcome, and may redeliver after a link recovery |
| unsettled | second | **Exactly once** at the protocol level, through a two-phase settlement handshake. Brokers may not implement every combination, so check support |

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: open
    R-->>S: open
    S->>R: begin
    R-->>S: begin
    S->>R: attach (role=sender, target=telemetry)
    R-->>S: attach (role=receiver)
    R->>S: flow (link-credit=10)
    S->>R: transfer (delivery-id 0, unsettled, payload)
    R-->>S: disposition (accepted, settled)
    S->>R: transfer (delivery-id 1, unsettled, payload)
    R-->>S: disposition (accepted, settled)
    S->>R: detach
    S->>R: end
    S->>R: close
```

#### Message Format (AMQP 1.0)

A message is a sequence of **sections**, each a described type:

| Section | Code | Content |
| --- | --- | --- |
| `header` | 0x70 | `durable`, `priority`, `ttl` (ms), `first-acquirer`, `delivery-count` |
| `delivery-annotations` | 0x71 | Hop-by-hop annotations for the next node, not propagated end to end |
| `message-annotations` | 0x72 | End-to-end annotations for infrastructure, set by the sender or intermediaries |
| `properties` | 0x73 | `message-id`, `user-id`, `to`, `subject`, `reply-to`, `correlation-id`, `content-type`, `content-encoding`, `absolute-expiry-time`, `creation-time`, `group-id`, `reply-to-group-id` |
| `application-properties` | 0x74 | Application key/value map (keys are strings, values simple types) |
| body: `data` | 0x75 | One or more opaque binary sections |
| body: `amqp-sequence` | 0x76 | Sequence of AMQP-typed values |
| body: `amqp-value` | 0x77 | One AMQP-typed value |
| `footer` | 0x78 | Computed post-hoc details such as signatures or checksums |

AMQP 1.0's **type system** is part of the standard. It has primitives (boolean, ubyte through ulong, byte through long, float, double, decimal, char, timestamp, uuid, binary, string, symbol), plus composite types (list, map, array) and "described" types. Two peers can therefore exchange typed data without an external schema.

For industrial payloads, `data` (binary, for example Protobuf, JSON or CBOR with a `content-type`) or `amqp-value` (typed map) are the usual choices. Keeping metadata in `application-properties` lets brokers filter without decoding the body, in products that support selectors.

---

### AMQP 0-9-1 versus AMQP 1.0 Selection

| Consideration | Prefer AMQP 0-9-1 | Prefer AMQP 1.0 |
| --- | --- | --- |
| Broker | RabbitMQ or LavinMQ with rich exchange routing | Azure Service Bus, ActiveMQ Artemis, Qpid, brokers where 1.0 is native |
| Routing flexibility | Topic, headers and fanout exchanges inside the broker | Routing is product-specific (addresses, queues, topics, subscriptions) |
| Interoperability across vendors | Requires broker parity on extensions (confirms, dead-lettering) | Wire format and typing standardized, routing semantics still vary |
| Flow control | Prefetch | Credit-based, finer-grained |
| Cloud services | Some managed RabbitMQ offerings | Many managed cloud messaging services use 1.0 |
| Standards path | Community specification | OASIS and ISO/IEC standard |

Both versions can coexist in one organization, and some brokers (RabbitMQ 4.x, Artemis, Qpid) serve both, translating between message representations. Properties and types do not map one to one, so test translation behavior.

---

### AMQP in Industrial and IIoT Architectures

#### Position Among Protocols

| Aspect | MQTT | AMQP | Kafka protocol |
| --- | --- | --- | --- |
| Primary niche | Lightweight device telemetry and commands | Enterprise and cloud integration, reliable workflows | High-throughput log streaming |
| Routing | Topic hierarchy | Exchanges and bindings (0-9-1), addresses (1.0) | Topics and partitions |
| Message model | Publish/subscribe (plus shared subscriptions) | Queues, publish/subscribe, request/response, work distribution | Replayable log |
| Header overhead | Minimum fixed header of 2 bytes | Frame header 8 bytes, plus method and property overhead | Varies |
| Reliability knobs | QoS 0, 1, 2, sessions | Acks, confirms, durable queues, dead-lettering (0-9-1); settlement modes (1.0) | Acks, replication, consumer offsets |
| Session model | Session per ClientId, will messages | Connection, channel or session, link | Consumer groups |
| Typical location | Plant floor and edge | Plant-to-enterprise, cloud ingestion | Data platform |

MQTT is usually the better fit for constrained or high-fanout devices, and AMQP for richer back-end messaging. They are frequently chained: MQTT from devices to an edge or cloud broker, then a bridge or connector into AMQP queues for enterprise consumers.

#### Common Patterns

| Need | AMQP approach |
| --- | --- |
| Distribute work orders to a pool of MES workers | One durable queue with several consumers, manual ack and prefetch tuned to work size (competing consumers) |
| Route alarms by severity and area | Topic exchange with routing keys like `site.area.device.severity`, and queues bound per consumer |
| Buffer data when a back end is down | Durable queues with limits (length or bytes) and overflow policy |
| Retry failed processing with back-off | Dead-letter exchange plus TTL queues (0-9-1), or modified/released outcomes (1.0) |
| Command with reply | `reply-to` and `correlation-id` (both versions) with a per-requester reply queue or address |
| Expire stale commands | Per-message `expiration` (0-9-1) or header `ttl` (1.0) |
| Isolate plants or tenants | Virtual hosts (0-9-1) or separate addresses and permissions (1.0) |
| Cloud ingestion | Connect to service endpoints that expose AMQP 1.0 for device or event data, for example Azure Event Hubs or Service Bus, per the provider's documentation |
| Industrial pub/sub standard mapping | OPC UA PubSub defines an AMQP transport mapping as well as MQTT [Unverified: confirm the exact supported versions and message mappings in the OPC UA Part 14 edition you implement] |

---

### Implementation Examples

API names follow `pika` 1.x for AMQP 0-9-1 and `python-qpid-proton` for AMQP 1.0. Verify names and defaults against your installed versions.

#### Python (pika): Publisher with Confirms

```python
import json
import pika
from pika.exceptions import UnroutableError, NackError

params = pika.ConnectionParameters(
    host="broker.plant.local",
    port=5672,
    virtual_host="plant",
    credentials=pika.PlainCredentials("gw-line2-01", "change-me"),
    heartbeat=30,
    blocked_connection_timeout=60,
)

conn = pika.BlockingConnection(params)
ch = conn.channel()
ch.confirm_delivery()                       # enable publisher confirms

ch.exchange_declare(exchange="plant.events", exchange_type="topic", durable=True)
ch.queue_declare(
    queue="alarms",
    durable=True,
    arguments={
        "x-queue-type": "quorum",                  # RabbitMQ-specific
        "x-dead-letter-exchange": "plant.dlx",     # RabbitMQ-specific
        "x-message-ttl": 3_600_000,                # 1 hour, RabbitMQ-specific
    },
)
ch.queue_bind(queue="alarms", exchange="plant.events", routing_key="*.*.*.alarm")

body = json.dumps({"tag": "Motor/Overtemp", "value": 98.4}).encode()
props = pika.BasicProperties(
    content_type="application/json",
    delivery_mode=pika.DeliveryMode.Persistent,    # persistent message
    message_id="msg-000123",
    headers={"site": "plant-a", "severity": "high"},
)

try:
    ch.basic_publish(
        exchange="plant.events",
        routing_key="plant.line2.plc01.alarm",
        body=body,
        properties=props,
        mandatory=True,                     # return if no queue matches
    )
    print("confirmed by broker")
except UnroutableError:
    print("no queue matched the routing key")
except NackError:
    print("broker refused the message")
finally:
    conn.close()
```

`blocking` publishers wait for each confirm, so throughput is limited. For higher rates use batched confirms or an asynchronous connection adapter.

#### Python (pika): Consumer with Manual Ack and Prefetch

```python
import json
import pika

def handle(ch, method, properties, body):
    try:
        msg = json.loads(body)
        # ... idempotent processing, dedupe on properties.message_id ...
        ch.basic_ack(delivery_tag=method.delivery_tag)
    except ValueError:
        # poison message: do not requeue, route to the dead-letter exchange
        ch.basic_nack(delivery_tag=method.delivery_tag, requeue=False)

conn = pika.BlockingConnection(pika.ConnectionParameters(
    host="broker.plant.local", virtual_host="plant",
    credentials=pika.PlainCredentials("alarm-engine", "change-me"),
    heartbeat=30))
ch = conn.channel()
ch.basic_qos(prefetch_count=20)             # at most 20 unacked messages
ch.basic_consume(queue="alarms", on_message_callback=handle, auto_ack=False)
ch.start_consuming()
```

Long-running work inside a blocking callback can stall heartbeats and cause disconnects. Hand heavy work to a worker thread, or use an asynchronous adapter.

#### Python (pika): Request/Response

```python
import uuid
import pika

conn = pika.BlockingConnection(pika.ConnectionParameters("broker.plant.local"))
ch = conn.channel()

result = ch.queue_declare(queue="", exclusive=True)     # private reply queue
reply_q = result.method.queue
corr_id = str(uuid.uuid4())

ch.basic_publish(
    exchange="",
    routing_key="cmd.plc01",                # default exchange routes by queue name
    body=b'{"setpoint": 75}',
    properties=pika.BasicProperties(
        reply_to=reply_q,
        correlation_id=corr_id,
        expiration="10000",                 # 10 s TTL, in milliseconds as a string
    ),
)
# consume reply_q and match properties.correlation_id == corr_id ...
```

RabbitMQ also offers a direct reply-to pseudo-queue (`amq.rabbitmq.reply-to`) to avoid creating reply queues, which is an extension of the protocol.

#### Python (python-qpid-proton): AMQP 1.0 Sender and Receiver

```python
from proton import Message
from proton.handlers import MessagingHandler
from proton.reactor import Container


class Sender(MessagingHandler):
    def __init__(self, url, address, count):
        super().__init__()
        self.url, self.address = url, address
        self.total, self.sent, self.confirmed = count, 0, 0

    def on_start(self, event):
        conn = event.container.connect(self.url)
        event.container.create_sender(conn, self.address)

    def on_sendable(self, event):                  # fires when credit is available
        while event.sender.credit and self.sent < self.total:
            msg = Message(
                id=f"msg-{self.sent}",
                body={"tag": "Motor/Speed", "value": 215},
                durable=True,                      # header.durable
                content_type="application/json",
                properties={"site": "plant-a"},    # application-properties
            )
            event.sender.send(msg)
            self.sent += 1

    def on_accepted(self, event):                  # receiver accepted the delivery
        self.confirmed += 1
        if self.confirmed == self.total:
            event.connection.close()


class Receiver(MessagingHandler):
    def __init__(self, url, address):
        super().__init__(auto_accept=True)         # accepts after on_message returns
        self.url, self.address = url, address

    def on_start(self, event):
        conn = event.container.connect(self.url)
        event.container.create_receiver(conn, self.address)

    def on_message(self, event):
        print(event.message.id, event.message.body)


# Container(Sender("amqp://broker.plant.local:5672", "telemetry", 10)).run()
# Container(Receiver("amqp://broker.plant.local:5672", "telemetry")).run()
```

Address naming (queue or topic, auto-creation) is broker-specific. Many AMQP 1.0 brokers require explicit configuration or use prefixes, so consult your broker's documentation. Use `amqps://` with a TLS configuration in production.

#### RabbitMQ Administration Snippets

```bash
# Isolate the plant in its own virtual host
rabbitmqctl add_vhost plant
rabbitmqctl add_user gw-line2-01 'change-me'

# configure, write, read regular expressions for the user
rabbitmqctl set_permissions -p plant gw-line2-01 '^gw\.line2\..*' '^plant\.events$' '^$'

# Enable AMQP 1.0 on RabbitMQ 3.x (native in 4.x, plugin not needed there)
rabbitmq-plugins enable rabbitmq_amqp1_0

# Inspect state
rabbitmqctl list_queues -p plant name messages consumers
rabbitmqctl list_connections name state channels
```

```conf
# rabbitmq.conf (option names follow RabbitMQ 3.x/4.x docs, verify for your version)
listeners.tcp.default = 5672
listeners.ssl.default = 5671
ssl_options.cacertfile = /etc/rabbitmq/ca.pem
ssl_options.certfile   = /etc/rabbitmq/server.pem
ssl_options.keyfile    = /etc/rabbitmq/server.key
ssl_options.verify     = verify_peer
ssl_options.fail_if_no_peer_cert = true

heartbeat  = 60
frame_max  = 131072
channel_max = 2047
```

---

### Security Considerations

| Area | Practice |
| --- | --- |
| **Transport** | Use TLS (`amqps`, port 5671) for every connection, including inside the plant network. Pin or validate server certificates on clients |
| **Authentication** | SASL PLAIN over TLS only, or EXTERNAL with per-device client certificates. Prefer per-device identities over shared credentials |
| **Authorization** | Least privilege. In 0-9-1, vhost plus configure/write/read permission patterns per user. In 1.0 brokers, address-level rules (product-specific) |
| **Identity binding** | Require `user-id` to match the authenticated user, where the broker supports it, so one device cannot impersonate another |
| **Resource limits** | Limit connections, channels, queue lengths and message sizes, to contain misbehaving or compromised clients |
| **Credential rotation** | Plan rotation for long-lived connections. 1.0 deployments sometimes use token-based claims, which are provider-specific extensions |
| **Network exposure** | Keep brokers out of the plant control network. Let edge gateways connect **outward** to the broker so no inbound firewall ports are needed at the plant |
| **Management interfaces** | Restrict management UIs and APIs to administrators, and disable default accounts |

---

### Testing and Observing Behavior

**Output**

Inspecting queue depth and consumers on a RabbitMQ broker:



```
$ rabbitmqctl list_queues -p plant name messages consumers
name          messages   consumers
alarms        0          2
work-orders   137        0        <- no consumers, backlog growing
```

| Test | Procedure | Expected result |
| --- | --- | --- |
| Durability | Publish persistent messages, restart the broker | Messages remain in durable queues |
| Unroutable publish | Publish with `mandatory=True` and no matching binding | `basic.return` or `UnroutableError` |
| Consumer crash | Kill a consumer holding unacked messages | Broker requeues them to another consumer |
| Poison message | `nack` with `requeue=False` | Message arrives in the dead-letter queue |
| Heartbeat loss | Drop the network silently (firewall drop rule) | Connection closed after about two missed intervals |
| TTL | Publish with short expiration, no consumer | Message discarded after expiry |
| Prefetch | Consumer with `prefetch_count=1` and a slow handler | At most one unacked message in flight, rate bounded as above |
| Packet capture | Wireshark filter `amqp` | Protocol header, frames and method names visible (use a test broker without TLS) |
| 1.0 flow | Receiver grants credit 1 | Sender transfers one message and waits for more credit |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assuming 0-9-1 and 1.0 are interchangeable | Connection failure or protocol header mismatch | Confirm which version each client library and broker endpoint speaks |
| Durable queue but transient messages (or the reverse) | Messages lost on restart | Durable queue **and** persistent messages **and** confirms |
| Publishing without confirms | Silent loss during broker or network failure | Enable publisher confirms and handle nacks |
| Auto-ack consumers | Messages lost if the consumer crashes mid-processing | Manual ack after processing |
| Unbounded prefetch | One consumer hoards messages, memory spikes | Set `prefetch_count` based on processing time and latency |
| Non-idempotent consumers with at-least-once delivery | Duplicate side effects after redelivery | Deduplicate on `message-id` or use natural idempotency |
| Requeue loop on poison messages | Message redelivered forever, blocking the queue | `requeue=False` with a dead-letter exchange and a retry limit |
| Heartbeat disabled or too long behind NAT | Half-open connections | Finite heartbeat below the shortest NAT or firewall idle timeout |
| Blocking the connection thread in callbacks | Missed heartbeats and disconnects | Offload work to worker threads |
| One channel shared across threads | Corrupted frames or errors (channels are generally not thread-safe) | One channel per thread |
| Connection-per-message | High overhead and broker load | Long-lived connection, reuse channels |
| Unlimited queue growth | Broker memory or disk exhaustion | Queue length or size limits, TTL and overflow policies |
| Default guest credentials left enabled | Open broker | Remove default accounts, enforce per-client credentials |
| No TLS | Credentials and payloads visible on the wire | Use `amqps` end to end |
| Treating routing key syntax like MQTT | Wrong bindings (`/` and `+` are not wildcards) | Use dots and `*`/`#` in AMQP topic exchanges |
| Assuming 1.0 brokers behave like RabbitMQ | Address semantics differ | Read the broker's address and link model documentation |

---

**Key Points**

- AMQP is a binary enterprise messaging protocol. **AMQP 0-9-1** and **AMQP 1.0** are different, wire-incompatible protocols that share a name.
- AMQP 0-9-1 standardizes both the wire format and the **broker model**: exchanges (direct, fanout, topic, headers) route to queues through bindings, with connections, channels and vhosts.
- Reliability in 0-9-1 comes from consumer acks, publisher confirms (a RabbitMQ extension), durable queues with persistent messages, and dead-letter exchanges. Delivery is at-most-once or at-least-once, so consumers should be idempotent.
- Each 0-9-1 frame has an 8-byte overhead. Frame types are method, content header, body and heartbeat, and bodies larger than `frame-max` are split into $\lceil P/(F-8) \rceil$ frames.
- **AMQP 1.0** layers connection, session and link, defines a rich type system and message format, and leaves routing semantics to implementations through addressable termini.
- AMQP 1.0 uses **credit-based flow control** and **settlement modes** to express at-most-once, at-least-once and exactly-once semantics, with outcomes accepted, rejected, released and modified.
- Use TLS and SASL, bind identities to permissions, apply least-privilege per vhost or address, and keep brokers off the plant control network.
- In industrial architectures, MQTT usually serves device and edge telemetry, and AMQP serves plant-to-enterprise and cloud integration, work distribution and routed alarms.
- Verify broker and cloud-provider support for AMQP versions and extensions before designing around them.

**Conclusion**

AMQP provides the reliability and routing features that enterprise and cloud integration demand. For work queues, routed alarms and buffered delivery, it gives explicit acknowledgment, flexible routing and durable storage that lightweight device protocols leave to the application. The practical decisions are which version to use (0-9-1 for rich broker-side routing, 1.0 for standardized interoperability and cloud services), how to configure acknowledgments, confirms and prefetch for the required delivery guarantee, and how to secure and size the broker. Testing failure behavior deliberately, such as consumer crashes, broker restarts and silent link loss, is what shows whether the design delivers its guarantees.

**Related Topics**

- AMQP 0-9-1 exchanges, bindings and routing patterns in depth
- RabbitMQ queue types: classic, quorum and stream
- Publisher confirms, consumer acknowledgments and idempotent consumers
- Dead-letter exchanges, TTL and retry design
- AMQP 1.0 links, settlement modes and credit-based flow control
- AMQP 1.0 type system and message sections
- SASL mechanisms and TLS for AMQP
- Azure IoT Hub, Event Hubs and Service Bus endpoints over AMQP
- OPC UA PubSub over AMQP and MQTT
- MQTT-to-AMQP bridging and protocol translation
- Comparing MQTT, AMQP, Kafka and DDS for industrial data pipelines
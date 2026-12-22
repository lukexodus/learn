## AMQP and Enterprise Messaging


### Introduction

AMQP (Advanced Message Queuing Protocol) is an open, binary, application-layer protocol for reliable, interoperable business messaging. Its roots are in financial-services middleware, where the goal was a vendor-neutral wire protocol for transactional message exchange between independent systems. In robotics and automation, AMQP and the "enterprise messaging" family it belongs to usually sit in the **backend integration layer**. That layer connects fleet managers, warehouse management systems (WMS), manufacturing execution systems (MES), ERP, analytics pipelines, and edge gateways. These systems need durable work queues, acknowledgments, routing, retries, and auditability more than they need the smallest possible per-message overhead.

**Key Points**

- "AMQP" names two different, non-interoperable protocols: **AMQP 0-9-1** (a broker-centric model of exchanges, queues, and bindings) and **AMQP 1.0** (an OASIS standard and ISO/IEC 19464 peer-to-peer messaging protocol with no mandated broker model).
- Enterprise messaging provides durable queues, acknowledgments, flexible routing, dead-lettering, and transactional integration patterns.
- Delivery is at-least-once in practice. Safe systems pair it with idempotent consumers and, where needed, a transactional outbox.
- AMQP is heavier than MQTT per connection and per message. It is a good fit for service-to-service and gateway-to-backend traffic, not for microcontrollers or hard real-time control.
- RabbitMQ is the most widely deployed AMQP 0-9-1 broker, and recent versions also support AMQP 1.0 natively. Feature support varies by broker and version, so verify against current documentation.

### Enterprise Messaging Landscape

**Enterprise messaging** is asynchronous communication through an intermediary that decouples producers from consumers in space, time, and (optionally) schema. Its core guarantees are durable storage, acknowledgment-based delivery, and routing independent of producer knowledge.

| Technology | Model | Wire Protocol / API | Strengths | Typical Robotics/Automation Role |
| --- | --- | --- | --- | --- |
| RabbitMQ (AMQP 0-9-1) | Exchanges, queues, bindings; plus streams | AMQP 0-9-1 (also AMQP 1.0, MQTT, STOMP via native support or plugins) | Flexible routing, mature tooling, work queues, quorum queues | Task queues, event routing, backend integration |
| Apache ActiveMQ Artemis | Addresses and queues, JMS-centric | AMQP 1.0, MQTT, STOMP, OpenWire, JMS | Multi-protocol, JMS ecosystem | Java enterprise integration |
| Apache Qpid | Broker and router | AMQP 1.0 (and legacy 0-x in some components) | Standards-focused, message routing mesh | Interop testing, routed AMQP 1.0 networks |
| Azure Service Bus and other managed services | Queues and topics | AMQP 1.0 | Managed operations, cloud integration | Cloud-side workflow and fan-out |
| Apache Kafka | Partitioned, replayable log | Kafka protocol | High throughput, replay, stream processing | Telemetry pipelines, analytics, event sourcing |
| MQTT brokers | Topic pub/sub | MQTT 3.1.1 / 5.0 | Tiny footprint, unreliable links | Robot-to-broker telemetry and commands |
| NATS | Subject-based pub/sub and request/reply | NATS protocol | Low latency, simplicity | Microservice messaging |
| DDS / RTPS | Brokerless data-centric pub/sub | RTPS | Rich QoS, typed, real-time friendly | On-robot and LAN communication (ROS 2) |

**Selection heuristics**

- Durable work distribution with acknowledgments, retries, and per-consumer fairness points to a queue broker (RabbitMQ, Artemis).
- Replayable history, very high throughput, and multiple independent readers of the same data point to a log (Kafka, or RabbitMQ Streams).
- Constrained devices and flaky wireless links point to MQTT at the edge, with a bridge into the enterprise broker.
- Hard real-time control belongs on local deterministic transports, not on any broker-mediated path.

### Two Protocols Named AMQP

| Aspect | AMQP 0-9-1 | AMQP 1.0 |
| --- | --- | --- |
| Standardization | Community specification (2008); widely implemented | OASIS standard (2012), ISO/IEC 19464:2014 |
| Model | Defines broker entities: exchanges, queues, bindings | Defines only transport and message semantics; broker model is implementation-defined |
| Topology | Client-to-broker | Client-to-broker, broker-to-broker, client-to-router, peer-to-peer |
| Multiplexing | Channels over a connection | Sessions and links over a connection |
| Flow control | Consumer prefetch (`basic.qos`), plus broker-side credit and connection blocking | Per-link credit, session windows |
| Routing semantics | Standardized (direct, fanout, topic, headers exchanges) | Address-based, interpreted by the container |
| Delivery settlement | Acks, nacks, publisher confirms | Settlement modes and delivery outcomes (accepted, rejected, released, modified) |
| Type system | Field tables and basic types | Rich, self-describing type system |
| Interoperability | Client libraries for most languages, tied to 0-9-1 brokers | Broker-agnostic clients; JMS mapping available via AMQP 1.0 JMS clients |

AMQP 0-9-1 and AMQP 1.0 are **different wire protocols**. A 0-9-1 client cannot talk to a 1.0 endpoint. Multi-protocol brokers (RabbitMQ, Artemis) accept several protocols on separate or shared listeners and translate messages internally.

### AMQP 0-9-1 Model

#### Entities

- **Connection**: a long-lived TCP (optionally TLS) connection.
- **Channel**: a lightweight virtual connection multiplexed inside a connection. Applications use one channel per thread or logical activity, because channels are not generally thread-safe in most clients.
- **Virtual host (vhost)**: a namespace that isolates exchanges, queues, bindings, users, and permissions within one broker.
- **Exchange**: receives published messages and routes them to queues according to bindings and a routing key. Producers publish to exchanges, never directly to queues (except through the nameless default exchange).
- **Queue**: ordered storage that delivers messages to consumers.
- **Binding**: a rule linking an exchange to a queue (or another exchange), optionally with a binding key or arguments.
- **Routing key**: a string attached to a published message that exchanges match against binding keys.

#### Exchange Types

| Type | Routing Rule | Typical Use |
| --- | --- | --- |
| Direct | Exact match of routing key to binding key | Command routing to a specific worker queue |
| Fanout | Deliver to all bound queues, ignoring the key | Broadcast notifications |
| Topic | Pattern match on dot-separated words | Hierarchical event routing |
| Headers | Match on message header values, ignoring the key | Attribute-based routing |
| Default (nameless) | Routes to the queue whose name equals the routing key | Simple direct-to-queue publishing |

**Topic exchange patterns**

- Routing keys are words separated by dots, for example `fleet.s1.amr.r042.event.fault`.
- `*` matches exactly one word.
- `#` matches zero or more words.
- `fleet.*.amr.*.event.#` matches `fleet.s1.amr.r042.event.fault` and `fleet.s1.amr.r042.event`.
- The key is limited to 255 bytes.

```mermaid
flowchart LR
    P["Publisher gateway"] -->|"routing key fleet.s1.amr.r042.event.fault"| X{{"Topic exchange fleet.events"}}
    X -->|"binding fleet.*.amr.*.event.fault"| Q1["Queue faults.ingest"]
    X -->|"binding fleet.*.amr.*.event.#"| Q2["Queue audit.all"]
    X -->|"binding fleet.s1.amr.r042.#"| Q3["Queue r042.watch"]
    Q1 --> C1["Worker A"]
    Q1 --> C2["Worker B"]
    Q2 --> C3["Audit sink"]
    Q3 --> C4["Operator console"]
```

A single published message is copied into each queue whose binding matches. Within one queue, competing consumers share the messages, so each message goes to one of them.

#### Message Properties

AMQP 0-9-1 messages carry a body (opaque bytes) plus a standard set of properties:

| Property | Purpose |
| --- | --- |
| `content_type`, `content_encoding` | Describe the payload encoding |
| `delivery_mode` | 1 = transient, 2 = persistent |
| `priority` | Priority for priority-aware queues |
| `correlation_id`, `reply_to` | Request/response correlation |
| `expiration` | Per-message TTL (string, milliseconds) |
| `message_id`, `timestamp`, `type`, `user_id`, `app_id` | Identity and audit metadata |
| `headers` | Free-form key-value table |

### Frame Structure and Connection Lifecycle

Every AMQP 0-9-1 connection starts with the 8-byte protocol header `A M Q P 0 0 9 1`. After that, all traffic is carried in **frames**:

```text
| type (1) | channel (2) | payload size (4) | payload (N) | frame-end 0xCE (1) |
```

| Frame Type | ID | Purpose |
| --- | --- | --- |
| Method | 1 | A protocol command (for example `basic.publish`, `queue.declare`) |
| Content header | 2 | Message class, body size, and properties |
| Content body | 3 | A chunk of the payload; large bodies are split across frames |
| Heartbeat | 8 | Liveness, sent on channel 0 |

Frame overhead is 8 bytes (7-byte header plus the end marker). A publish is **three kinds of frames**: a `basic.publish` method frame, a content header frame, and one or more body frames.

**Connection setup:** protocol header → `connection.start` → `start-ok` (SASL mechanism and response) → optional `secure` challenge → `connection.tune` (channel-max, frame-max, heartbeat) → `tune-ok` → `connection.open` (vhost) → `open-ok` → `channel.open`.

**Heartbeats** let each peer detect a dead TCP connection. A peer typically treats the connection as dead after about two missed heartbeat intervals, which gives a failure-detection bound of roughly $2H$ for heartbeat interval $H$. [Inference] Intervals of 30 to 60 seconds are a common starting point. Very low values can cause false disconnects on jittery networks.

#### Worked Example: Publish Size

With method-frame, header-frame, and body-frame overhead, the size of one publish is:

$$S_{pub} = (8 + 6 + 1 + |x| + 1 + |k| + 1) + (8 + 14 + |P|) + 8\left\lceil \frac{L}{F-8} \right\rceil + L$$

where $|x|$ is the exchange name length, $|k|$ the routing key length, $|P|$ the encoded property bytes, $L$ the payload length, and $F$ the negotiated frame-max.

**Example**

Exchange `fleet.events` ($|x|=12$), routing key `fleet.s1.amr.r042.event.fault` ($|k|=29$), only `delivery_mode` set ($|P|=1$), and a 100-byte payload:

```text
Method frame:  8 + 6 + 13 + 30 + 1 = 58 bytes
Header frame:  8 + 14 + 1          = 23 bytes
Body frame:    8 + 100             = 108 bytes
Total                              = 189 bytes
```

**Output**

```text
189 bytes of AMQP framing and payload for a 100-byte message (excluding TCP/IP and TLS)
```

Adding typical properties (content type, message ID, timestamp) raises the total further. Per-message overhead is therefore tens to hundreds of bytes, noticeably more than MQTT's few bytes. For backend traffic this rarely matters, but it matters on metered cellular links.

### Reliable Delivery in AMQP 0-9-1

Reliability spans three hops: publisher to broker, broker storage, and broker to consumer.

```mermaid
sequenceDiagram
    participant P as Publisher
    participant B as Broker
    participant Q as Quorum queue members
    P->>B: confirm.select
    B-->>P: confirm.select-ok
    P->>B: basic.publish delivery tag 1 mandatory
    B->>Q: replicate to majority
    Q-->>B: majority persisted
    B-->>P: basic.ack delivery tag 1
    Note over P,B: An unroutable mandatory message yields basic.return and then basic.ack
```

#### Publisher Side

- **Publisher confirms** (`confirm.select`): the broker acknowledges each message (or batch, using the `multiple` flag) once it has taken responsibility for it. For durable and replicated queues this means after persistence or replication according to the queue type. A `basic.nack` from the broker signals that it could not accept the message.
- **`mandatory` flag**: if the message cannot be routed to any queue, the broker returns it with `basic.return` instead of silently dropping it.
- **Confirm strategies**: waiting for each confirm synchronously is simplest but slowest. Batching confirms or tracking them asynchronously gives much higher throughput. Unconfirmed messages must be retained by the application until confirmed, and resent after a connection loss.
- **Transactions** (`tx.select`, `tx.commit`) exist but are far slower than confirms and are not recommended for high-throughput use.
- **Blocked connections**: under memory or disk alarms the broker blocks publishing connections and sends `connection.blocked`. Clients should handle this notification and set a blocked-connection timeout.

#### Broker Side

| Setting | Effect |
| --- | --- |
| Durable exchange and queue | Definitions survive a broker restart |
| `delivery_mode=2` (persistent) | Message is written to disk for classic queues |
| Quorum queues | Always durable; messages replicated and persisted via Raft (documented behavior, verify for your version) |
| Queue length limits and overflow policy | Bound memory and disk; `reject-publish` pushes back on publishers instead of dropping old messages |
| Message and queue TTL | Expire stale messages |

#### Consumer Side

- **Manual acknowledgments** (`basic.ack`) mean the broker removes a message only after the consumer confirms it processed it. If the consumer dies unacknowledged, the broker redelivers.
- **`basic.nack` and `basic.reject`**: negative acknowledgment with `requeue=true` returns the message to the queue, while `requeue=false` discards it or dead-letters it if a dead-letter exchange is configured.
- **`redelivered` flag**: tells the consumer the message may have been seen before.
- **`auto_ack` (no-ack mode)** removes the message when it is sent. It gives the highest throughput and no protection against consumer failure.
- **Prefetch** (`basic.qos`) caps the number of unacknowledged messages outstanding per consumer or channel. It is both a fairness and a flow-control mechanism.
- **Delivery acknowledgement timeout**: recent RabbitMQ versions close the channel if a delivery stays unacknowledged longer than a configured timeout (30 minutes by default in recent releases; verify for your version). Long robot missions should not hold a message unacknowledged for the whole mission. Acknowledge after durably recording the task, then track progress with events.

#### Delivery Guarantee Summary

| Configuration | Practical Guarantee |
| --- | --- |
| Transient publish, no confirms, `auto_ack` | At most once; messages can be lost anywhere |
| Persistent publish with confirms, manual acks | At least once; duplicates possible on retries and redelivery |
| Above plus idempotent consumers or deduplication | Effectively once at the application level |

True end-to-end exactly-once delivery is not provided by the protocol alone. It must be built from at-least-once delivery, idempotent handlers, and often a transactional outbox.

#### Prefetch Sizing

If a consumer takes $s$ seconds to process a message and the ack round trip takes $r$ seconds, keeping the consumer continuously busy needs a prefetch of about:

$$N \ge 1 + \frac{r}{s}$$

**Example**

With $s = 10$ ms and $r = 20$ ms, $N \ge 3$. For long robot tasks with $s = 60$ s, $N = 1$ gives fair dispatch: a busy worker holds only one message, and idle workers receive the rest.

#### Capacity Sizing for Competing Consumers

For $c$ identical consumers each able to process $\mu$ messages per second, and an arrival rate $\lambda$:

$$\rho = \frac{\lambda}{c\mu}, \qquad \text{backlog growth} = \max(0,\; \lambda - c\mu)\ \text{msg/s}$$

**Example**

Arrival $\lambda = 200$ msg/s, per-consumer $\mu = 40$ msg/s:

```text
c = 4  -> capacity 160 msg/s, backlog grows by 40 msg/s
c = 5  -> capacity 200 msg/s, rho = 1.0 (no headroom; any burst builds a queue)
Target rho <= 0.7 -> c >= ceil(200 / (0.7 * 40)) = ceil(7.14) = 8 consumers
```

Queue waiting time follows Little's law, $L = \lambda W$, so a persistent queue depth $L$ at arrival rate $\lambda$ implies an average wait of $W = L/\lambda$ seconds.

### Queue Types and High Availability (RabbitMQ)

| Queue Type | Replication | Consumption | Notes |
| --- | --- | --- | --- |
| Classic | Single node (mirroring was removed in RabbitMQ 4.0) | Destructive | Simple, low latency; not highly available |
| Quorum | Raft consensus across an odd number of nodes | Destructive | Recommended for durable, replicated work queues; stronger data safety |
| Stream | Replicated append-only log | Non-destructive, offset-based | Replay and fan-out of large histories |

**Quorum queue failure tolerance.** A quorum of $\lfloor n/2 \rfloor + 1$ replicas must be available. With $n$ replicas the queue tolerates:

$$f = \left\lfloor \frac{n-1}{2} \right\rfloor \ \text{failures}$$

Three replicas tolerate 1 failure and five tolerate 2. Raft replication adds latency and I/O versus classic queues, and cluster nodes should share a low-latency network. Do not stretch a cluster across a high-latency WAN.

**Multi-site distribution** uses broker-to-broker mechanisms instead of stretching a cluster:

- **Shovel**: a client-like process that moves messages from a source (queue or exchange) to a destination on another broker. It is explicit and flexible.
- **Federation**: links exchanges or queues across brokers and loosely couples them over unreliable WAN links.

### Dead-Lettering, TTL, and Retry

A **dead-letter exchange (DLX)** receives messages that a queue could not deliver. Typical causes are a consumer reject or nack with `requeue=false`, TTL expiry, queue length overflow, and (for quorum queues) exceeding a delivery limit. Dead-lettered messages carry an `x-death` header recording the history. They keep their original routing key unless a replacement is configured.

**Delayed retry pattern**

```mermaid
flowchart LR
    M["Main queue"] -->|"nack with requeue false"| DX["Retry exchange"]
    DX --> R1["Retry queue with 5 s message TTL"]
    R1 -->|"TTL expiry dead-letters"| MX["Main exchange"]
    MX --> M
    M -->|"attempts exhausted"| D["Parking queue for manual review"]
```

**Design notes**

- Use one retry queue per delay tier (for example 5 s, 30 s, 5 min) rather than mixing per-message TTLs in one queue, because expiry is generally evaluated at the head of a queue and a long-TTL message can delay shorter ones behind it (behavior may vary by queue type and version).
- Count attempts from the `x-death` header or an application header, and route to a parking queue after the limit.
- For quorum queues, a delivery limit (`x-delivery-limit`) bounds redelivery of poison messages. Verify its exact behavior and the available dead-letter strategies for your version.
- Alert on parking-queue depth. A growing dead-letter queue indicates a systemic failure, not noise.

### AMQP 1.0 Model

AMQP 1.0 specifies a transport layer and a message format and leaves broker semantics to implementations.

#### Layers

```text
Connection  ->  Sessions  ->  Links (sender / receiver)  ->  Deliveries (messages)
```

- **Connection**: one TCP (optionally TLS, optionally SASL-authenticated) connection between two containers.
- **Session**: a bidirectional, sequenced conversation with its own transfer window, multiplexed over a connection.
- **Link**: a unidirectional route from a source to a target, attached within a session. Each link has a role (sender or receiver) and a **handle** within its session.
- **Delivery**: one message transfer, which can span several transfer frames.

#### Performatives

| Performative | Purpose |
| --- | --- |
| `open` | Start a connection: container ID, max frame size, idle timeout |
| `begin` | Start a session: incoming and outgoing windows |
| `attach` | Create a link: role, source, target, settlement modes |
| `flow` | Update session windows and grant **link credit** |
| `transfer` | Send a delivery or a fragment of one |
| `disposition` | Communicate delivery state and settlement |
| `detach` | Close a link |
| `end` | End a session |
| `close` | Close the connection |

The protocol header is `A M Q P` followed by a protocol ID (0 = AMQP, 2 = TLS, 3 = SASL) and the version `1.0.0`. Frames have an 8-byte header with size, data offset, type, and channel.

#### Credit-Based Flow Control

A receiver grants **link credit** to a sender with a `flow` frame. The sender may send at most that many deliveries and stops when credit is exhausted. This is an explicit, per-link pull-and-push hybrid. Sustained throughput on one link is bounded approximately by:

$$\lambda_{max} \approx \frac{C}{RTT}$$

for credit window $C$ and round-trip time $RTT$, if replenishment keeps pace. Small windows throttle high-latency links, while very large windows increase memory use and unfairness. Credit can be replenished continuously as messages are processed.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: open
    R-->>S: open
    S->>R: begin
    R-->>S: begin
    S->>R: attach role sender
    R-->>S: attach role receiver
    R->>S: flow link-credit 10
    S->>R: transfer delivery 0 unsettled
    R-->>S: disposition accepted settled
```

#### Settlement and Delivery Guarantees

A delivery is **settled** when a party no longer needs to track it. Sender and receiver settle independently, controlled by two link modes:

| Mode | Values | Effect |
| --- | --- | --- |
| Sender settle mode | unsettled, settled, mixed | Whether the sender pre-settles (fire and forget) |
| Receiver settle mode | first, second | Whether the receiver settles on its own first, or waits for the sender (two-phase) |

| Combination | Semantics |
| --- | --- |
| Sender pre-settles | At most once |
| Sender unsettled, receiver settles first | At least once |
| Sender unsettled, receiver settles second | Exactly once as specified by the protocol (costs an extra exchange); end-to-end application guarantees still need care |

**Delivery outcomes**

| Outcome | Meaning |
| --- | --- |
| Accepted | Processed successfully |
| Rejected | Invalid or unprocessable; not to be redelivered as is |
| Released | Not processed; may be redelivered, delivery count unchanged |
| Modified | Not processed; message annotations may be updated, delivery count may increase, can be marked undeliverable here |

#### Message Format

An AMQP 1.0 message consists of these sections, in order:

1. **Header**: durable, priority, TTL, first-acquirer, delivery count.
2. **Delivery annotations**: hop-by-hop metadata.
3. **Message annotations**: broker or infrastructure metadata that travels end to end.
4. **Properties**: message ID, user ID, to, subject, reply-to, correlation ID, content type, content encoding, absolute expiry time, creation time, group ID.
5. **Application properties**: application-defined key-value map, usable for filtering.
6. **Body**: one or more `data` sections (binary), `amqp-sequence` sections, or a single `amqp-value` section.
7. **Footer**: trailing metadata such as integrity checks.

AMQP 1.0 has a rich, self-describing type system (including maps, lists, timestamps, UUIDs, decimals, and described types). This improves cross-language interoperability but means the encoding of a "dictionary body" differs from a "JSON-in-binary body". Pick one body convention (for example a `data` section with `content-type: application/json` or Protobuf) and enforce it across systems.

#### Addressing in RabbitMQ 4.x

RabbitMQ 4.0 and later include a native AMQP 1.0 implementation. Addresses use a path-style format such as `/queues/{queue}` or `/exchanges/{exchange}/{routing-key}`. Earlier versions used a plugin and different address conventions. Verify the address format for your version.

### Enterprise Integration Patterns for Robotics

| Pattern | Mechanism | Robotics Example |
| --- | --- | --- |
| Competing consumers (work queue) | Multiple consumers on one queue, prefetch tuned | Pool of path-planning workers consuming mission requests |
| Publish/subscribe | Fanout or topic exchange to per-subscriber queues | Fault events fanned out to alerting, audit, and analytics |
| Content-based routing | Topic or headers exchange | Route events by site, asset class, or severity |
| Request/reply | `reply_to` and `correlation_id` | Fleet manager asks a service for a route estimate |
| Dead letter channel | DLX and parking queue | Quarantine malformed robot events |
| Delayed retry | TTL queues plus DLX | Retry a failed WMS update with backoff |
| Idempotent receiver | Message ID deduplication | Prevent double-processing a QoS-1-style redelivery |
| Transactional outbox | Write event and state in one DB transaction, relay to broker | Publish "mission completed" exactly when state commits |
| Claim check | Message carries a reference to bulk data | Map or point-cloud reference instead of the data |
| Priority queue | Per-message priority | Emergency recall ahead of routine missions |
| Saga / process manager | Event-driven state machine with compensations | Multi-step order fulfillment across robots and conveyors |
| Message translator | Adapter between protocols and schemas | MQTT telemetry to AMQP, ROS message to canonical event |

**Transactional outbox in brief.** A service that must both update its database and publish an event cannot make both atomic across two systems. It writes the event into an `outbox` table in the same database transaction as the state change. A relay process publishes outbox rows to the broker with publisher confirms, marks them sent, and consumers deduplicate on message ID. This yields at-least-once publication with no lost events.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img" aria-label="Enterprise Messaging Integration Architecture (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>Enterprise Messaging Integration Architecture (svg_diagram)</title>
<rect width="800" height="440" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Enterprise Messaging Integration Architecture (svg_diagram)</text>
<rect x="15" y="55" width="170" height="270" rx="10" fill="none" stroke="#718096" stroke-dasharray="6 4" />
<text x="25" y="75" fill="#4a5568" font-size="12">Plant floor and edge</text>
<rect x="30" y="95" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="125" text-anchor="middle" fill="#1a202c">AMR fleet agents</text>
<rect x="30" y="165" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="195" text-anchor="middle" fill="#1a202c">Arm cell controllers</text>
<rect x="30" y="235" width="140" height="50" rx="6" fill="#e6f4ea" stroke="#4a5568" />
<text x="100" y="265" text-anchor="middle" fill="#1a202c">PLC gateways</text>
<rect x="225" y="130" width="150" height="120" rx="8" fill="#e3edf9" stroke="#4a5568" />
<text x="300" y="165" text-anchor="middle" font-weight="bold" fill="#1a202c">Edge Broker</text>
<text x="300" y="187" text-anchor="middle" fill="#1a202c">MQTT and AMQP</text>
<text x="300" y="209" text-anchor="middle" font-size="12" fill="#1a202c">local queues, TLS</text>
<text x="300" y="228" text-anchor="middle" font-size="12" fill="#1a202c">buffers during WAN loss</text>
<line x1="170" y1="120" x2="225" y2="165" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<line x1="170" y1="190" x2="225" y2="190" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<line x1="170" y1="260" x2="225" y2="215" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<rect x="440" y="110" width="160" height="160" rx="8" fill="#fdf1e3" stroke="#4a5568" />
<text x="520" y="145" text-anchor="middle" font-weight="bold" fill="#1a202c">Core Broker Cluster</text>
<text x="520" y="167" text-anchor="middle" fill="#1a202c">3-node RabbitMQ</text>
<text x="520" y="189" text-anchor="middle" font-size="12" fill="#1a202c">quorum queues</text>
<text x="520" y="208" text-anchor="middle" font-size="12" fill="#1a202c">topic exchanges, DLX</text>
<text x="520" y="227" text-anchor="middle" font-size="12" fill="#1a202c">retry tiers</text>
<line x1="375" y1="190" x2="440" y2="190" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<text x="408" y="178" text-anchor="middle" font-size="11" fill="#1a202c">Shovel</text>
<rect x="650" y="90" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="120" text-anchor="middle" fill="#1a202c">Fleet manager</text>
<rect x="650" y="160" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="190" text-anchor="middle" fill="#1a202c">WMS / MES / ERP</text>
<rect x="650" y="230" width="140" height="50" rx="6" fill="#f3e8fa" stroke="#4a5568" />
<text x="720" y="260" text-anchor="middle" fill="#1a202c">Analytics and audit</text>
<line x1="600" y1="160" x2="650" y2="115" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<line x1="600" y1="190" x2="650" y2="190" stroke="#4a5568" stroke-width="1.5" marker-start="url(#arrE)" marker-end="url(#arrE)" />
<line x1="600" y1="220" x2="650" y2="255" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arrE)" />
<text x="400" y="365" text-anchor="middle" font-size="12" fill="#1a202c">Edge to core: events (persistent, confirmed), commands (TTL), telemetry summaries (downsampled).</text>
<text x="400" y="385" text-anchor="middle" font-size="12" fill="#1a202c">Backend consumers use manual acks, prefetch, idempotency, and dead-letter queues.</text>
<text x="400" y="405" text-anchor="middle" font-size="12" fill="#1a202c">Hard real-time control and safety functions stay off this path.</text>
</svg>

**Key Points**

- The edge broker keeps the plant operating through WAN outages and buffers events for later forwarding.
- Shovel or Federation moves selected traffic between sites and the core without stretching a cluster across a WAN.
- Enterprise systems consume from durable, replicated queues with acknowledgments and retry handling.

### Topic and Routing Key Design

A stable convention keeps bindings, permissions, and bridging simple:

```text
{domain}.{site}.{asset_class}.{asset_id}.{category}.{name}
fleet.s1.amr.r042.event.fault
fleet.s1.amr.r042.cmd.mission
fleet.s1.amr.r042.state.battery
```

| Message Class | Routing Key Suffix | Delivery | Notes |
| --- | --- | --- | --- |
| Fault and alarm events | `event.fault` | Persistent, confirmed, manual ack | Include a unique `message_id` |
| Mission commands | `cmd.mission` | Persistent, per-message TTL | Include command ID and deadline; require an acknowledgment event |
| State change events | `state.*` | Persistent | Avoid a message per sensor sample |
| Telemetry summaries | `telemetry.summary` | Transient may suffice | Downsample at the edge |
| Replies | Via `reply_to` | Transient | Correlate with `correlation_id` |

**Guidelines**

- Keep the asset identity in the key so per-asset permissions and bindings can use patterns.
- Separate categories (`event`, `cmd`, `state`) so each class can have its own queue types, TTLs, and permissions.
- Avoid unbounded values (timestamps, request UUIDs) in routing keys. They multiply bindings and routing work.
- Dots are the word separator in AMQP topic exchanges. Do not use dots inside asset identifiers.
- Version payload schemas using a header or content type rather than creating new routing hierarchies.

### Bridging MQTT and AMQP

RabbitMQ can accept MQTT clients and publish their messages into AMQP exchanges. The common mapping is:

- MQTT publishes go to the `amq.topic` exchange (by default).
- MQTT topic separators `/` are translated to `.` in the routing key, so `fleet/s1/amr/r042/event/fault` becomes `fleet.s1.amr.r042.event.fault`.
- AMQP consumers bind queues to `amq.topic` with topic patterns.
- An exchange-to-exchange binding can forward from `amq.topic` into a domain exchange such as `fleet.events`.

**Caveats**

- MQTT topic levels containing dots become ambiguous after translation. Prohibit dots in MQTT topic levels.
- MQTT wildcards (`+`, `#`) map onto AMQP's `*` and `#` for subscriptions, but semantics at edge cases may differ. Test them.
- MQTT QoS levels map to queue and delivery behavior differently from AMQP acknowledgments. QoS 2 support, retained messages, and session state vary by broker and version.
- The feature set depends on the broker version and enabled plugins. Verify against current documentation.

### Security

| Threat | Mitigation |
| --- | --- |
| Eavesdropping or tampering | TLS 1.2 or later (prefer 1.3) on port 5671, with certificate and hostname validation |
| Credential theft or sharing | Per-client identity: client certificates (SASL EXTERNAL) or short-lived tokens (for example OAuth 2.0 / JWT via broker support) |
| Over-broad access | Vhost isolation and least-privilege permissions |
| Unauthorized publishing to exchanges | Write permissions restricted by exchange name pattern, and topic permissions on routing keys |
| Resource exhaustion | Connection and channel limits, queue length limits, message size limits, rate limiting |
| Untrusted broker or intermediaries | Payload signing or encryption (for example JWS or COSE) for sensitive commands |
| Management exposure | Restrict the management UI and API to administrative networks, use TLS, disable default accounts |

**SASL mechanisms** commonly offered include `PLAIN` (username and password, only over TLS), `EXTERNAL` (identity from a client certificate), and others depending on broker plugins. AMQP 1.0 uses SASL as a protocol layer negotiated before `open`.

#### Example: Broker TLS Configuration (RabbitMQ)

```conf
# rabbitmq.conf (option names and defaults may vary across versions)
listeners.tcp = none
listeners.ssl.default = 5671

ssl_options.cacertfile = /etc/rabbitmq/certs/ca.crt
ssl_options.certfile   = /etc/rabbitmq/certs/server.crt
ssl_options.keyfile    = /etc/rabbitmq/certs/server.key
ssl_options.verify     = verify_peer
ssl_options.fail_if_no_peer_cert = true
ssl_options.versions.1 = tlsv1.3
ssl_options.versions.2 = tlsv1.2

# Requires the rabbitmq_auth_mechanism_ssl plugin
auth_mechanisms.1 = EXTERNAL
ssl_cert_login_from = common_name

heartbeat = 30
consumer_timeout = 1800000
vm_memory_high_watermark.relative = 0.6
disk_free_limit.absolute = 5GB
```

With `EXTERNAL` and `ssl_cert_login_from = common_name`, the client certificate's common name becomes the broker username.

#### Example: Vhost and Permissions

```bash
rabbitmqctl add_vhost fleet
rabbitmqctl add_user fleetmgr '<strong-password>'
# configure, write, read patterns (regular expressions matched against resource names)
rabbitmqctl set_permissions -p fleet fleetmgr '^fleet\..*' '^fleet\..*' '^fleet\..*'
# restrict routing keys on a topic exchange: user, exchange, write pattern, read pattern
rabbitmqctl set_topic_permissions -p fleet fleetmgr amq.topic '^fleet\.s1\..*' '^fleet\.s1\..*'
```

### Client Implementation

Widely used AMQP 0-9-1 clients include `pika` and `aio-pika` (Python), the RabbitMQ Java and .NET clients, `amqplib` (Node.js), and `amqp091-go`. AMQP 1.0 clients include Apache Qpid Proton (C, C++, Python, and others) and Qpid JMS. Some clients provide automatic connection recovery, while others (notably pika's `BlockingConnection`) require the application to implement reconnection.

#### Example: Topology and Publisher with Confirms (pika)

```python
#!/usr/bin/env python3
"""Backend gateway: declare topology and publish fault events with confirms."""
import json
import os
import ssl
import time
import uuid

import pika
from pika.exceptions import AMQPError, NackError, UnroutableError

HOST = "broker.example.com"


def connection_params():
    ctx = ssl.create_default_context(cafile="/etc/fleet/ca.crt")
    return pika.ConnectionParameters(
        host=HOST, port=5671, virtual_host="fleet",
        credentials=pika.PlainCredentials(os.environ["AMQP_USER"], os.environ["AMQP_PASS"]),
        ssl_options=pika.SSLOptions(ctx, HOST),
        heartbeat=30,
        blocked_connection_timeout=60,
        connection_attempts=5,
        retry_delay=2,
    )


def declare_topology(ch):
    # Re-declaring a queue with different arguments fails with PRECONDITION_FAILED,
    # so keep these definitions identical everywhere they are declared.
    ch.exchange_declare("fleet.events", exchange_type="topic", durable=True)
    ch.exchange_declare("fleet.dlx", exchange_type="topic", durable=True)

    ch.queue_declare("fleet.events.dead", durable=True,
                     arguments={"x-queue-type": "quorum"})
    ch.queue_bind("fleet.events.dead", "fleet.dlx", routing_key="#")

    ch.queue_declare("fleet.faults.ingest", durable=True, arguments={
        "x-queue-type": "quorum",
        "x-dead-letter-exchange": "fleet.dlx",
        "x-delivery-limit": 5,          # bound redelivery of poison messages
    })
    ch.queue_bind("fleet.faults.ingest", "fleet.events",
                  routing_key="fleet.*.amr.*.event.fault")


def publish_fault(ch, site, robot_id, fault):
    key = f"fleet.{site}.amr.{robot_id}.event.fault"
    props = pika.BasicProperties(
        content_type="application/json",
        delivery_mode=2,                 # persistent
        message_id=str(uuid.uuid4()),    # used by consumers for deduplication
        timestamp=int(time.time()),
        type="fault",
        app_id="gateway",
    )
    body = json.dumps(fault).encode("utf-8")
    try:
        # With confirm_delivery() enabled, this call waits for the broker confirm.
        ch.basic_publish("fleet.events", key, body, props, mandatory=True)
        return True
    except UnroutableError:
        print(f"unroutable: {key}")      # no queue bound: a topology or key bug
    except NackError:
        print(f"broker refused: {key}")  # retry later; do not drop silently
    return False


def main():
    conn = pika.BlockingConnection(connection_params())
    ch = conn.channel()
    ch.confirm_delivery()
    declare_topology(ch)
    try:
        publish_fault(ch, "s1", "r042", {"code": "E_STALL", "severity": 3})
    except AMQPError as exc:
        print(f"connection problem, buffer and retry: {exc}")
    finally:
        conn.close()


if __name__ == "__main__":
    main()
```

Per-message synchronous confirms are simple but limit throughput. Use batching or an asynchronous confirm mechanism for high rates, and retain unconfirmed messages until confirmed. Library behavior may vary by version.

#### Example: Idempotent Consumer with Manual Acks (pika)

```python
import json

import pika

from publisher import connection_params, declare_topology  # the module above


class TransientError(Exception):
    """Temporary failure: safe to retry."""


def handle(event):
    # Apply the event to the database. It must be safe to call twice.
    pass


def run_consumer():
    conn = pika.BlockingConnection(connection_params())
    ch = conn.channel()
    declare_topology(ch)
    ch.basic_qos(prefetch_count=20)
    seen = set()  # use a durable store or bounded cache in production

    def on_message(channel, method, props, body):
        mid = props.message_id
        if mid in seen:                                   # duplicate delivery
            channel.basic_ack(method.delivery_tag)
            return
        try:
            handle(json.loads(body))
        except ValueError:                                # malformed: poison message
            channel.basic_reject(method.delivery_tag, requeue=False)  # to the DLX
        except TransientError:
            channel.basic_nack(method.delivery_tag, requeue=True)     # retry
        else:
            seen.add(mid)
            channel.basic_ack(method.delivery_tag)

    ch.basic_consume("fleet.faults.ingest", on_message_callback=on_message,
                     auto_ack=False)
    ch.start_consuming()


if __name__ == "__main__":
    run_consumer()
```

For production, run the consumer in a supervised loop that reconnects with exponential backoff and jitter after any connection error.

#### Example: Request/Reply with Direct Reply-To (pika)

```python
import json
import uuid

import pika


def request_route_estimate(ch, origin, dest, timeout_s=10):
    corr_id = str(uuid.uuid4())
    result = {}

    def on_reply(channel, method, props, body):
        if props.correlation_id == corr_id:
            result["body"] = json.loads(body)

    # Direct Reply-To: consume (auto_ack) on the same channel used to publish.
    ch.basic_consume("amq.rabbitmq.reply-to", on_reply, auto_ack=True)
    ch.basic_publish(
        exchange="",
        routing_key="planner.requests",
        body=json.dumps({"from": origin, "to": dest}).encode(),
        properties=pika.BasicProperties(
            reply_to="amq.rabbitmq.reply-to",
            correlation_id=corr_id,
            expiration="10000",           # discard the request if not served in 10 s
        ),
    )
    ch.connection.process_data_events(time_limit=timeout_s)
    return result.get("body")             # None means timeout: caller decides how to react
```

The requester must tolerate a timeout and duplicate replies. The responder should be idempotent per `correlation_id`.

#### Example: AMQP 1.0 Sender (Qpid Proton, Python)

```python
from proton import Message
from proton.handlers import MessagingHandler
from proton.reactor import Container


class FaultSender(MessagingHandler):
    def __init__(self, url, address):
        super().__init__()
        self.url, self.address, self.sent = url, address, False

    def on_start(self, event):
        conn = event.container.connect(self.url)
        event.container.create_sender(conn, self.address)

    def on_sendable(self, event):          # fires only when the receiver has granted credit
        if not self.sent:
            event.sender.send(Message(
                id="fault-0001",
                durable=True,
                subject="fault",
                body={"robot": "r042", "code": "E_STALL"},   # encoded as an amqp-value map
            ))
            self.sent = True

    def on_accepted(self, event):
        event.connection.close()

    def on_rejected(self, event):
        print("rejected by receiver")
        event.connection.close()

    def on_released(self, event):
        print("released: not processed, retry later")
        event.connection.close()


# Address format shown is the RabbitMQ 4.x style; it differs on other brokers and versions.
Container(FaultSender("amqps://broker.example.com:5671",
                      "/exchanges/fleet.events/fleet.s1.amr.r042.event.fault")).run()
```

The sender waits for credit, sends the message unsettled, and learns the outcome from the receiver's disposition. TLS and authentication settings are omitted here for brevity.

#### Command-Line Operations

```bash
# Queue depth, consumers, and unacknowledged counts
rabbitmqctl list_queues -p fleet name type messages_ready messages_unacknowledged consumers

# Inspect exchanges and bindings
rabbitmqctl list_exchanges -p fleet name type durable
rabbitmqctl list_bindings -p fleet

# Cluster health
rabbitmq-diagnostics check_running
rabbitmq-diagnostics cluster_status
```

**Output**

```text
Timeout: 60.0 seconds ...
Listing queues for vhost fleet ...
name                  type    messages_ready  messages_unacknowledged  consumers
fleet.faults.ingest   quorum  0               4                        2
fleet.events.dead     quorum  3               0                        0
```

### Integration with Robotics Stacks

- **ROS 2**: its default middleware layers are DDS-based (a brokerless, data-centric publish/subscribe standard using multicast discovery on a LAN). A **bridge node** on the robot or edge gateway selects a subset of ROS 2 topics, converts them to compact, versioned, timestamped payloads, and publishes them through the edge broker. The reverse path validates and rate-limits inbound commands before republishing them into ROS 2. Keep the broker client on its own thread and hand messages to the ROS executor through a bounded, thread-safe queue.
- **Mission orchestration**: the fleet manager publishes mission commands to a per-robot or per-class queue with TTL and a command ID. Robots acknowledge acceptance, progress, and completion as separate events. A reconciler detects missions with no acknowledgment before their deadline.
- **WMS / MES / ERP**: adapters translate canonical events into each system's API or message format. Use the outbox pattern for database-originated events and idempotent receivers when calling external systems.
- **OPC UA**: OPC UA PubSub defines an AMQP transport mapping in addition to MQTT, which allows OPC UA information models to travel over an AMQP infrastructure. Support depends on the stack and product.
- **JMS**: the Java Message Service is an API, not a wire protocol. JMS applications can use AMQP 1.0 through JMS client libraries such as Qpid JMS, which map JMS concepts to AMQP 1.0 constructs.
- **Safety boundary**: emergency stop, safety-rated speed monitoring, and collision avoidance must live on safety-rated hardware and networks. Broker-mediated messaging offers no bounded latency and is suitable only for supervisory commands and monitoring.

### Resilience Patterns

#### Reconnect with Exponential Backoff and Jitter

After a broker restart, thousands of clients reconnecting simultaneously can overload it. Use backoff with full jitter:

$$t_k = \text{Uniform}\left(0,\; \min\left(t_{max},\; t_0 \cdot 2^{k}\right)\right)$$

where $k$ is the attempt number, $t_0$ the base delay, and $t_{max}$ the cap.

#### Operational Rules

- **Re-declare topology on every reconnect** (declarations are idempotent when arguments match), then resubscribe. Connection recovery features in some clients automate this.
- **Buffer unconfirmed publishes locally** in a bounded store and resend after reconnecting, with message IDs for deduplication.
- **Bound queues** with length limits and an overflow policy so a stopped consumer cannot exhaust broker memory or disk.
- **Handle `connection.blocked`** by pausing publishing and applying backpressure to producers.
- **Use separate connections for publishing and consuming** so publisher backpressure does not stall consumer acknowledgments (a commonly recommended practice).
- **Keep message sizes modest.** Large messages increase memory use and delay other traffic on the same connection. Use claim-check references for maps, images, and point clouds.
- **Edge autonomy**: robots and edge nodes must remain safe and useful with no broker connectivity at all.

### Observability

| Signal | Why It Matters |
| --- | --- |
| Queue depth (`messages_ready`) | Backlog and consumer lag |
| Unacknowledged messages | Stuck or slow consumers, prefetch too high |
| Publish, confirm, deliver, and ack rates | Throughput and imbalance (rising publish with flat acks signals a bottleneck) |
| Redelivery rate | Failing handlers or crashing consumers |
| Dead-letter and parking queue depth | Systemic processing failures |
| Consumer utilization | Whether consumers are the bottleneck or the broker is |
| Connection and channel counts, churn | Reconnect storms, channel leaks |
| Memory, disk, and file-descriptor alarms | Imminent publisher blocking |
| Raft and replication health (quorum queues) | Availability and write latency |

RabbitMQ exposes a management UI and HTTP API (typically port 15672) and a Prometheus metrics plugin (typically port 15692). Default ports and plugin names may vary across versions.

**Tracing and correlation.** Propagate a trace or correlation ID in a message header from the originating event through every hop so a mission can be reconstructed across services. Record `message_id` and `timestamp` in logs.

**Testing checklist**

- Kill a consumer mid-processing and verify redelivery and idempotent handling.
- Restart a broker node and verify publisher confirm behavior and queue availability (quorum queues).
- Publish to a key with no matching binding and verify `mandatory` returns the message.
- Send a malformed message and verify it reaches the dead-letter queue and the alert fires.
- Verify command TTL: let a command expire while the robot is offline and confirm it is not executed afterward.
- Run a reconnect storm with the expected fleet size.
- Verify permissions by attempting forbidden publishes and consumes from each identity.

### Choosing Between AMQP, MQTT, and Streaming Logs

| Requirement | Prefer |
| --- | --- |
| Resource-constrained device or flaky radio link | MQTT |
| Durable work queue with per-consumer fairness and retries | AMQP queue broker |
| Complex routing between many backend services | AMQP topic or headers exchanges |
| Interoperability across vendors via a standard wire protocol | AMQP 1.0 |
| Replay, reprocessing, and very high-throughput analytics ingestion | Streaming log (Kafka, RabbitMQ Streams) |
| Same-LAN, typed, real-time-friendly data with fine-grained QoS | DDS or Zenoh |
| Request/reply with correlation | AMQP (reply-to) or NATS |

[Inference] Many production systems combine these: MQTT at the robot edge, an AMQP broker for backend work distribution and integration, and a streaming log for telemetry analytics. Benchmark with your own workload before assuming throughput or latency figures. Results depend heavily on hardware, message size, durability settings, replication, and fan-out.

### Common Pitfalls

- **Treating AMQP 0-9-1 and 1.0 as the same protocol**, then discovering a client and broker cannot interoperate.
- **Skipping publisher confirms**, which loses messages silently on broker or network failure.
- **Using `auto_ack` for important work**, which loses messages when a consumer crashes.
- **Unlimited prefetch**, which lets one consumer hoard messages while others sit idle.
- **Holding messages unacknowledged for long tasks**, which risks the acknowledgement timeout and blocks redelivery.
- **Requeuing poison messages forever** without a delivery limit or dead-letter path.
- **Non-idempotent consumers** under at-least-once delivery.
- **Unbounded queues** that exhaust memory or disk during a consumer outage.
- **Mixing TTLs in one queue** and wondering why expiry looks late.
- **Dots inside routing-key words**, or unbounded values in routing keys.
- **Stretching a quorum-queue cluster across a high-latency WAN** instead of using Shovel or Federation.
- **Declaring queues with differing arguments** in different services, causing `PRECONDITION_FAILED` errors.
- **Sharing one channel across threads** in clients that are not thread-safe for channels.
- **Putting large binary payloads in messages** instead of using claim-check references.
- **Sending safety-critical commands over a best-effort enterprise path.**
- **Leaving default accounts, plaintext listeners, and a world-reachable management UI** in place.

**Conclusion**

AMQP and enterprise messaging give robotics and automation systems a durable, routable, acknowledgment-driven backbone for integrating fleet managers, plant systems, and cloud services. A robust design combines these elements:

- A clear choice of protocol generation (0-9-1 for broker-centric work queues and routing, 1.0 for vendor-neutral and peer-to-peer interoperability).
- Hierarchical routing keys and topic exchanges that match permissions and bindings.
- Publisher confirms, persistent messages, replicated quorum queues, manual acknowledgments, and tuned prefetch.
- Idempotent consumers, dead-letter exchanges, delayed retry tiers, and a transactional outbox for state-changing events.
- Edge brokers bridged to a core cluster through Shovel or Federation, with MQTT at the device edge where appropriate.
- Mutual TLS identities, least-privilege vhost and topic permissions, and monitored queue depth, redelivery, and dead-letter rates.

Keep hard real-time control and safety functions off the broker path, and move bulk data to transports built for it.

**Related Topics**

- AMQP 1.0 type system, message annotations, and described types
- RabbitMQ Streams and the stream protocol
- Raft consensus and quorum queue internals
- Shovel and Federation topologies for multi-site deployments
- Apache Qpid Dispatch Router and routed AMQP 1.0 networks
- JMS and AMQP 1.0 interoperability
- Transactional outbox, change data capture, and saga orchestration
- Schema registries and message schema evolution (Protobuf, Avro, JSON Schema)
- Apache Kafka and log-based event streaming for telemetry
- OPC UA PubSub over AMQP
- MQTT to AMQP bridging and canonical event models
- Broker capacity planning, benchmarking, and chaos testing
- PKI, certificate rotation, and OAuth 2.0 authentication for brokers
- Distributed tracing across asynchronous message flows
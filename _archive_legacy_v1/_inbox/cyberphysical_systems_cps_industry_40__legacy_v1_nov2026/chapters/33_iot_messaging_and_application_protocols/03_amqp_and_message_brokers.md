## AMQP and Message Brokers


### Overview

**AMQP** (Advanced Message Queuing Protocol) is an open, binary, wire-level application protocol for reliable, interoperable messaging between applications and **message brokers**. A **message broker** is an intermediary server that receives messages from producers, stores them, applies routing rules, and delivers them to consumers. Its purpose is to decouple the systems that create data from the systems that process it.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, AMQP and brokers usually sit at the *enterprise and integration tier* rather than at the constrained device tier. A typical plant has lightweight telemetry protocols (for example MQTT) at the edge, and AMQP-class brokers moving work items, commands, alarms, and events between gateways, MES/ERP systems, analytics services, and cloud platforms with delivery guarantees, routing flexibility, and back-pressure control.

**Key Points**

- Two incompatible protocols share the name AMQP: **AMQP 0-9-1** (a broker-model protocol, defined by exchanges, queues, and bindings) and **AMQP 1.0** (an OASIS standard and ISO/IEC 19464:2014, which defines a symmetric transport and message format without prescribing broker internals).
- A broker provides **decoupling in space, time, and load**: producers and consumers need not know each other, run simultaneously, or operate at the same rate.
- Delivery guarantees come from acknowledgments, persistence, and (in AMQP 1.0) settlement modes. These are properties of the whole pipeline, not of the protocol alone.
- AMQP is heavier than MQTT per connection but offers richer routing, transactions, flow control, and per-message metadata.
- Broker behavior, defaults, and feature names vary by product and version, so verify against the documentation of the broker you deploy.

### Messaging Models

| Model | Description | Typical CPS Use |
| --- | --- | --- |
| **Point-to-point (work queue)** | Each message is consumed by exactly one of several competing consumers | Distributing work orders or analysis jobs to a worker pool |
| **Publish/subscribe** | Each message is copied to every interested subscriber | Broadcasting alarms or machine state to dashboards and historians |
| **Request/reply (RPC)** | A request carries a reply address and correlation token | Querying a gateway for a configuration value |
| **Streaming (log)** | Messages are appended to a durable log that consumers read by offset | Replaying sensor history for model training |
| **Routing and topics** | Messages are selected by key or pattern | Sending quality events for one line to one consumer group |

AMQP brokers are strongest at the first four queue-oriented models. Log-oriented streaming is a different broker architecture (see the broker comparison below), although some AMQP brokers now offer stream abstractions.

### AMQP 0-9-1 Model

AMQP 0-9-1 (published in 2008 and widely implemented, notably by RabbitMQ) defines both the wire protocol and the *server-side routing model*.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>AMQP 0-9-1 Routing Model (svg_diagram)</title>
<rect width="760" height="330" fill="#fafafa" stroke="#cfd8dc" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#263238">AMQP 0-9-1 Routing Model (svg_diagram)</text>
<rect x="20" y="70" width="130" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="85" y="94" text-anchor="middle" font-weight="bold" fill="#0d47a1">Producer A</text>
<text x="85" y="112" text-anchor="middle" fill="#263238">Edge gateway</text>
<rect x="20" y="170" width="130" height="56" rx="6" fill="#e3f2fd" stroke="#1565c0" />
<text x="85" y="194" text-anchor="middle" font-weight="bold" fill="#0d47a1">Producer B</text>
<text x="85" y="212" text-anchor="middle" fill="#263238">MES service</text>
<rect x="200" y="100" width="130" height="90" rx="8" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="265" y="130" text-anchor="middle" font-weight="bold" fill="#bf360c">Exchange</text>
<text x="265" y="150" text-anchor="middle" fill="#263238">direct / topic /</text>
<text x="265" y="166" text-anchor="middle" fill="#263238">fanout / headers</text>
<rect x="400" y="60" width="130" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="465" y="82" text-anchor="middle" font-weight="bold" fill="#4a148c">Queue: alarms</text>
<text x="465" y="98" text-anchor="middle" fill="#263238">binding: alarm.#</text>
<rect x="400" y="140" width="130" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="465" y="162" text-anchor="middle" font-weight="bold" fill="#4a148c">Queue: quality</text>
<text x="465" y="178" text-anchor="middle" fill="#263238">binding: *.quality</text>
<rect x="400" y="220" width="130" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="465" y="242" text-anchor="middle" font-weight="bold" fill="#4a148c">Queue: audit</text>
<text x="465" y="258" text-anchor="middle" fill="#263238">binding: #</text>
<rect x="590" y="60" width="150" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="90" text-anchor="middle" font-weight="bold" fill="#1b5e20">Alarm service</text>
<rect x="590" y="140" width="150" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="170" text-anchor="middle" font-weight="bold" fill="#1b5e20">SPC analytics</text>
<rect x="590" y="220" width="150" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="665" y="250" text-anchor="middle" font-weight="bold" fill="#1b5e20">Audit archiver</text>
<line x1="150" y1="98" x2="198" y2="128" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="150" y1="198" x2="198" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="332" y1="130" x2="398" y2="86" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="332" y1="145" x2="398" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="332" y1="160" x2="398" y2="240" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="532" y1="85" x2="588" y2="85" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="532" y1="165" x2="588" y2="165" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<line x1="532" y1="245" x2="588" y2="245" stroke="#37474f" stroke-width="1.5" marker-end="url(#amqpArrow)" />
<text x="380" y="304" text-anchor="middle" fill="#37474f">Producers publish to exchanges; bindings route copies into queues; consumers read queues.</text>
</svg>

#### Core Entities

| Entity | Role |
| --- | --- |
| **Connection** | A long-lived TCP (optionally TLS) link between client and broker |
| **Channel** | A lightweight virtual connection multiplexed inside one connection; most operations happen on a channel |
| **Exchange** | Receives published messages and routes them according to type, routing key, and bindings. Producers publish to exchanges, never directly to queues |
| **Queue** | A buffer that stores messages until consumers take them |
| **Binding** | A rule linking an exchange to a queue, with an optional binding key or arguments |
| **Routing key** | A string set by the publisher that the exchange matches against bindings |
| **Virtual host (vhost)** | A logical namespace that isolates exchanges, queues, permissions, and policies within one broker |

#### Exchange Types

| Type | Routing Rule | Example |
| --- | --- | --- |
| **Direct** | Exact match between routing key and binding key | Key `press7` routes to the queue bound with `press7` |
| **Fanout** | Copy to all bound queues, ignoring the key | Broadcast an emergency-stop notice |
| **Topic** | Pattern match on dot-separated words: `*` matches exactly one word, `#` matches zero or more | `plant1.line2.alarm` matches `plant1.*.alarm` and `plant1.#` |
| **Headers** | Match on message header attributes instead of the key | Route by `{severity: critical, site: plant1}` |
| **Default (nameless)** | Built-in direct exchange that routes by queue name | Publish straight to a named queue |

The topic exchange pattern syntax resembles MQTT wildcards but uses `.` as the separator and `*`/`#` as wildcards, so mapping between the two requires translation (for example `factory/line1/temp` becomes `factory.line1.temp`).

#### Message Structure

An AMQP 0-9-1 message consists of:

- **Properties** (a fixed set, `basic` class): `content_type`, `content_encoding`, `delivery_mode` (1 transient, 2 persistent), `priority`, `correlation_id`, `reply_to`, `expiration`, `message_id`, `timestamp`, `type`, `user_id`, `app_id`, and a free-form `headers` table.
- **Body:** opaque bytes. Serialization (JSON, Protobuf, Avro, and so on) is the application's choice.

#### Reliability Mechanisms

| Concern | Mechanism |
| --- | --- |
| Consumer acknowledgment | `basic.ack`, `basic.nack`, `basic.reject`. An unacknowledged message returns to the queue when the consumer's channel closes |
| Producer confirmation | **Publisher confirms**: the broker acknowledges that it has taken responsibility for each message (after routing, and after persistence for durable queues) |
| Unroutable messages | The `mandatory` flag returns unroutable messages to the publisher, or an **alternate exchange** captures them |
| Durability | Durable exchanges and queues survive broker restart; persistent messages (`delivery_mode = 2`) are written to disk. Both must be set for a message to survive restart |
| Back pressure | `basic.qos` (**prefetch count**) limits unacknowledged messages per consumer or channel |
| Dead-lettering | Rejected, expired, or overflowed messages are republished to a **dead letter exchange** |
| Expiry | Per-message TTL and per-queue TTL |
| Priorities and limits | Priority queues, maximum length, and overflow policies |
| Transactions | `tx.select`/`tx.commit` exist but are slower than publisher confirms, which are the recommended mechanism |

**Delivery semantics.** With publisher confirms, durable queues, persistent messages, and manual consumer acknowledgments, a pipeline provides **at-least-once** delivery. A consumer that crashes after processing but before acknowledging will see the message again, so consumers should be **idempotent**. True end-to-end exactly-once delivery is not provided by the protocol; it is approximated by idempotent processing or deduplication on a message identifier.

#### Message Flow and Acknowledgment

```mermaid
sequenceDiagram
    participant P as Producer
    participant X as Exchange
    participant Q as Durable Queue
    participant C as Consumer
    P->>X: basic.publish (persistent, routing key)
    X->>Q: route by binding
    Q-->>P: publisher confirm (basic.ack)
    Q->>C: basic.deliver (delivery tag 1)
    C->>C: process message
    C-->>Q: basic.ack (delivery tag 1)
    Note over Q: Message removed after ack
    Q->>C: basic.deliver (delivery tag 2)
    C-->>Q: basic.nack (requeue false)
    Q->>X: dead letter exchange
```

### AMQP 1.0 Model

AMQP 1.0 (OASIS Standard 2012, ISO/IEC 19464:2014) was a redesign. It standardizes **how bytes move between two peers** and a **portable message format**, while leaving routing and queueing to the implementation. Consequently, an AMQP 1.0 client can talk to different brokers (and to non-broker peers) with the same wire behavior, but exchange, binding, and queue concepts from 0-9-1 do not exist in the specification.

#### Layered Structure

| Layer | Contents |
| --- | --- |
| **Type system** | Primitive types (null, boolean, ubyte through ulong, byte through long, float, double, decimal, char, timestamp, uuid, binary, string, symbol) and composite types (list, map, array) with a compact self-describing binary encoding |
| **Transport** | Connection, Session, Link, frames, flow control, settlement |
| **Messaging** | Message format (header, delivery annotations, message annotations, properties, application properties, body, footer), delivery states, addresses |
| **Transactions** | Coordinator-based atomic transfer and disposition |
| **Security** | SASL for authentication, TLS for transport protection |

#### Connections, Sessions, and Links

```mermaid
flowchart TD
    C[Connection: one TCP/TLS channel, SASL authenticated]
    C --> S1[Session 1: ordered frame sequence with windows]
    C --> S2[Session 2]
    S1 --> L1[Link: sender role, source and target]
    S1 --> L2[Link: receiver role]
    S2 --> L3[Link: sender role]
    L1 --> D1[Deliveries and transfers]
    L2 --> D2[Deliveries and transfers]
```

- **Connection:** a full-duplex, reliable, ordered byte stream (usually TCP with TLS), negotiated with `open`/`close` frames, a maximum frame size, and an idle timeout.
- **Session:** a bidirectional, ordered sequence of frames between two endpoints, with its own windows (`incoming-window`, `outgoing-window`). Several sessions can share one connection.
- **Link:** a unidirectional route within a session that carries messages from a **source** to a **target**. Links are where messages actually flow, and each link has a role (sender or receiver). The `attach` frame establishes a link and names its source and target addresses.
- **Address:** an opaque string identifying a node. Its meaning (queue, topic, subscription) is broker-defined, which is why portability between brokers depends on addressing conventions.

#### Performatives

| Performative | Function |
| --- | --- |
| `open` / `close` | Begin or end a connection |
| `begin` / `end` | Begin or end a session |
| `attach` / `detach` | Create or remove a link |
| `flow` | Transfer **credit** and window updates (flow control) |
| `transfer` | Send a message (or a fragment of one) |
| `disposition` | Communicate delivery state (accepted, rejected, released, modified) and settle deliveries |

#### Link-Credit Flow Control

AMQP 1.0 uses **receiver-driven credit**: a sender may transmit a message only when it holds credit granted by the receiver via a `flow` frame. This is fine-grained back pressure at the link level, replacing the prefetch concept of 0-9-1. A receiver that processes messages quickly replenishes credit; a slow one withholds it.

#### Settlement and Delivery Guarantees

Each delivery is eventually **settled** (both sides forget it). Two modes govern when:

| Sender Settle Mode | Receiver Settle Mode | Resulting Guarantee |
| --- | --- | --- |
| `settled` (pre-settled) | not applicable | **At most once**: the sender settles immediately, fire and forget |
| `unsettled` | `first` | **At least once**: the receiver settles after processing, the sender settles on the disposition. A lost disposition can cause redelivery |
| `unsettled` | `second` | **Exactly once** (two-phase): the receiver settles only after the sender confirms it received the final disposition |

**Delivery states** the receiver can communicate: `accepted`, `rejected` (invalid message), `released` (not processed, can be redelivered elsewhere), `modified` (changed and redelivered, optionally with annotations), and `received` (partial progress for resumption). As with other protocols, exactly-once at the application level also depends on the broker implementation and on idempotent consumers [Inference: support for second-mode settlement is uneven across brokers, so many deployments rely on at-least-once plus deduplication].

#### Message Format

| Section | Purpose |
| --- | --- |
| **header** | `durable`, `priority`, `ttl`, `first-acquirer`, `delivery-count` |
| **delivery-annotations** | Hop-level, non-propagating metadata |
| **message-annotations** | Infrastructure metadata propagated across hops (for example routing hints) |
| **properties** | Immutable standard fields: `message-id`, `user-id`, `to`, `subject`, `reply-to`, `correlation-id`, `content-type`, `content-encoding`, `absolute-expiry-time`, `creation-time`, `group-id`, `reply-to-group-id` |
| **application-properties** | Application-defined key/value pairs (simple types) |
| **body** | One or more `data` sections (binary), an `amqp-sequence`, or a single `amqp-value` |
| **footer** | Trailing annotations such as integrity checks |

Because the type system is self-describing, an `amqp-value` body can carry typed structures that any AMQP 1.0 peer can decode without a shared schema.

### AMQP 0-9-1 versus AMQP 1.0

| Aspect | AMQP 0-9-1 | AMQP 1.0 |
| --- | --- | --- |
| Standardization | Community specification (2008) | OASIS Standard, ISO/IEC 19464 |
| Scope | Wire protocol **and** broker model | Wire protocol and message format only |
| Routing objects | Exchanges, bindings, queues defined | Not defined; addresses are opaque |
| Flow control | Consumer prefetch (`basic.qos`) | Link credit and session windows |
| Roles | Strict client/server | Symmetric peers |
| Multiplexing | Channels | Sessions and links |
| Typing | Properties table plus opaque body | Rich self-describing type system |
| Interoperability | Client libraries per broker model | Same client against different brokers, subject to addressing conventions |
| Security negotiation | PLAIN, EXTERNAL via SASL-like mechanism | SASL framework, TLS |
| Typical products | RabbitMQ (native), others via plugins | Azure Service Bus, ActiveMQ Artemis and Classic, Qpid, RabbitMQ (native since 4.0) |

The two are **not wire-compatible**. Brokers that support both must implement each separately and translate between their internal models. The mapping can lose fidelity (for example, a 0-9-1 topic exchange binding has no direct 1.0 counterpart).

### Brokers in Industry 4.0 Architectures

#### Where Brokers Fit

```mermaid
flowchart LR
    subgraph Edge["Edge and Field Tier"]
        D[Sensors and PLCs] --> G[Edge Gateway]
    end
    G -->|MQTT or AMQP over TLS| EB[Edge Broker]
    subgraph Plant["Plant Integration Tier"]
        EB --> PB[AMQP Broker Cluster]
        PB --> MES[MES]
        PB --> HIST[Historian]
        PB --> ALM[Alarm Service]
    end
    PB -->|Federation or Shovel| CB[Cloud Broker]
    subgraph Cloud["Enterprise and Cloud Tier"]
        CB --> AN[Analytics and ML]
        CB --> ERP[ERP]
        CB --> TW[Digital Twin]
    end
```

A common layered pattern is: field devices and gateways speak lightweight protocols to an **edge broker**; a **plant-level AMQP broker cluster** handles guaranteed work distribution among plant services; and a **federation or bridge** link forwards selected traffic to a cloud broker. Each tier can be sized and secured separately.

#### Decoupling Benefits

- **Temporal decoupling:** a historian that is down for maintenance catches up from its queue when it restarts.
- **Load leveling:** a burst of alarms is absorbed by a queue instead of overwhelming a downstream service.
- **Fan-out and routing:** one machine event reaches maintenance, quality, and audit consumers without the producer knowing about them.
- **Failure isolation:** a slow consumer does not block producers (up to configured queue limits).
- **Protocol bridging:** gateways can translate between fieldbus or OPC UA data and broker messages.

#### Broker Comparison

| Broker | Primary Protocols | Model and Strengths | Considerations |
| --- | --- | --- | --- |
| **RabbitMQ** | AMQP 0-9-1 (native), AMQP 1.0, MQTT, STOMP via plugins; streams | Flexible exchange routing, classic and quorum queues, mature tooling | Per-message queue model; very high fan-out of tiny telemetry is better handled by a log-style system |
| **Apache ActiveMQ Classic** | OpenWire, AMQP 1.0, MQTT, STOMP | JMS-centric, long history | Older architecture |
| **Apache ActiveMQ Artemis** | Core, AMQP 1.0, MQTT, STOMP, OpenWire | Multi-protocol, journal-based persistence, JMS 2.0 | Configuration complexity |
| **Apache Qpid** (Broker-J, Dispatch Router) | AMQP 0-x and 1.0 | Interoperability testing, router mesh for AMQP 1.0 | Smaller ecosystem |
| **Azure Service Bus** | AMQP 1.0 | Managed queues and topics, sessions, transactions | Cloud-service semantics and quotas |
| **Apache Kafka** | Own binary protocol (not AMQP) | Partitioned replicated log, replay, high throughput | Different model: consumers pull by offset; no per-message routing or per-message acknowledgment |
| **MQTT brokers** (Mosquitto, EMQX, HiveMQ) | MQTT | Lightweight telemetry, huge connection counts | Weaker routing and work-queue semantics |

Feature availability changes between versions (for example, RabbitMQ's native AMQP 1.0 support arrived in the 4.x series), so confirm against current documentation.

#### Protocol Selection Guidance

| Requirement | Better Fit |
| --- | --- |
| Constrained sensors, intermittent links, massive device counts | MQTT |
| Reliable work distribution, flexible routing, enterprise integration | AMQP |
| Replayable high-volume event history and stream processing | Kafka-style log or broker streams |
| Browser dashboards | MQTT or AMQP over WebSocket (broker plugin dependent) |
| Strict vendor-neutral client portability | AMQP 1.0 |

### Reliability and Clustering

#### Queue Types in RabbitMQ (as a Reference Implementation)

| Queue Type | Replication | Use |
| --- | --- | --- |
| **Classic** | Single node (classic mirroring is deprecated) | Simple, non-critical queues |
| **Quorum** | Raft consensus across replicas | Data safety and failover for important queues |
| **Stream** | Replicated append-only log | Large fan-out and replay |

**Quorum availability.** A quorum queue with $N$ replicas tolerates the loss of $f$ nodes while remaining available, where a majority must be alive:

$$f = \left\lfloor \frac{N-1}{2} \right\rfloor$$

For $N = 3$ the queue survives one failure; for $N = 5$ it survives two. An even $N$ adds cost without improving fault tolerance, so odd counts are standard.

#### Queueing Theory for Capacity

A queue behaves, to first order, like an M/M/1 system when arrivals and service are random. With arrival rate $\lambda$ (messages per second) and service rate $\mu$ per consumer, utilization is:

$$\rho = \frac{\lambda}{\mu}$$

and the mean number of messages in the system is:

$$L = \frac{\rho}{1 - \rho}, \qquad \rho < 1$$

Stability requires $\rho < 1$. If $\lambda$ exceeds total service capacity, the queue grows without bound until limits or memory alarms trigger. With $c$ competing consumers, capacity scales to roughly $c\mu$. This model is a rough planning aid, because real workloads have bursty arrivals and variable service times.

**Little's Law** relates average queue contents $L$, throughput $\lambda$, and average time in system $W$:

$$L = \lambda W$$

For example, a 500 msg/s stream with a mean latency of 40 ms implies about $500 \times 0.04 = 20$ messages in the system on average.

**Prefetch sizing.** To keep a consumer busy across a network round trip, the prefetch window should be at least the bandwidth-delay equivalent in messages:

$$P \geq \mu \cdot RTT$$

For a consumer handling 200 msg/s over a 20 ms round trip, $P \geq 4$. In practice, values from tens to hundreds are common, tuned empirically against processing time.

#### Federation and Shovel (RabbitMQ Terminology)

- **Federation:** links exchanges or queues between independent brokers or clusters over unreliable WAN links, replicating selected messages.
- **Shovel:** a client-style process that consumes from a source and republishes to a destination, useful for one-way plant-to-cloud transfer.

Both tolerate disconnections by buffering. Other brokers offer similar bridging features under different names (Artemis bridges, Qpid Dispatch Router links).

### Practical Examples

#### Example: RabbitMQ Publisher with Confirms (Python, `pika`)

This sketch uses `pika` 1.x with a topic exchange, a durable queue, persistent messages, and publisher confirms. APIs and defaults vary by library version.

```python
import json
import ssl
import pika
from pika.exceptions import UnroutableError, NackError

ctx = ssl.create_default_context(cafile="ca.crt")
params = pika.ConnectionParameters(
    host="broker.example.local",
    port=5671,
    virtual_host="plant-a",
    credentials=pika.PlainCredentials("press7-gw", "change-me"),
    ssl_options=pika.SSLOptions(ctx),
    heartbeat=30,
)
conn = pika.BlockingConnection(params)
ch = conn.channel()

ch.exchange_declare(exchange="plant.events", exchange_type="topic", durable=True)
ch.queue_declare(queue="alarms", durable=True,
                 arguments={"x-queue-type": "quorum",
                            "x-dead-letter-exchange": "plant.dlx"})
ch.queue_bind(queue="alarms", exchange="plant.events", routing_key="plant1.*.alarm")

ch.confirm_delivery()   # enable publisher confirms

body = json.dumps({"device": "press7", "code": "OVERTEMP", "value": 94.2}).encode()
props = pika.BasicProperties(
    content_type="application/json",
    delivery_mode=pika.DeliveryMode.Persistent,
    message_id="press7-000123",
    timestamp=1790000000,
    headers={"site": "plant1", "schema": "v2"},
)
try:
    ch.basic_publish(exchange="plant.events", routing_key="plant1.line2.alarm",
                     body=body, properties=props, mandatory=True)
    print("Confirmed by broker")
except (UnroutableError, NackError) as exc:
    print("Not accepted:", exc)      # retry or divert to local storage
finally:
    conn.close()
```

#### Example: Competing Consumer with Manual Acknowledgment

```python
import json
import pika

def handle(ch, method, properties, body):
    msg = json.loads(body)
    try:
        process_alarm(msg)                      # idempotent business logic
        ch.basic_ack(delivery_tag=method.delivery_tag)
    except TransientError:
        ch.basic_nack(delivery_tag=method.delivery_tag, requeue=True)
    except Exception:
        ch.basic_nack(delivery_tag=method.delivery_tag, requeue=False)  # to DLX

conn = pika.BlockingConnection(pika.ConnectionParameters("broker.example.local",
        virtual_host="plant-a", credentials=pika.PlainCredentials("alarm-svc", "change-me")))
ch = conn.channel()
ch.basic_qos(prefetch_count=20)                 # back pressure
ch.basic_consume(queue="alarms", on_message_callback=handle, auto_ack=False)
ch.start_consuming()
```

Running several copies of this consumer on the same queue gives competing-consumer load balancing. The broker distributes messages across them, limited by each consumer's prefetch.

#### Example: RPC with `reply_to` and `correlation_id`

```python
import uuid
import pika

conn = pika.BlockingConnection(pika.ConnectionParameters("broker.example.local"))
ch = conn.channel()
reply_q = ch.queue_declare(queue="", exclusive=True).method.queue
corr_id = str(uuid.uuid4())
result = {}

def on_reply(ch, method, props, body):
    if props.correlation_id == corr_id:
        result["body"] = body

ch.basic_consume(queue=reply_q, on_message_callback=on_reply, auto_ack=True)
ch.basic_publish(
    exchange="",
    routing_key="gateway.rpc.read_setpoint",
    properties=pika.BasicProperties(reply_to=reply_q, correlation_id=corr_id,
                                    expiration="5000"),   # 5 s TTL on the request
    body=b'{"device":"press7"}',
)
while "body" not in result:
    conn.process_data_events(time_limit=1)
print(result["body"])
```

#### Example: AMQP 1.0 Sender and Receiver (Python, `python-qpid-proton`)

This sketch uses the Qpid Proton reactor API. Address syntax (queue versus topic) depends on the broker.

```python
from proton import Message
from proton.handlers import MessagingHandler
from proton.reactor import Container

class Sender(MessagingHandler):
    def __init__(self, url, address):
        super().__init__()
        self.url, self.address, self.sent = url, address, False

    def on_start(self, event):
        conn = event.container.connect(self.url, allowed_mechs="PLAIN",
                                       user="press7-gw", password="change-me")
        event.container.create_sender(conn, self.address)

    def on_sendable(self, event):                 # fires when link credit is available
        if not self.sent:
            event.sender.send(Message(
                address=self.address,
                subject="alarm",
                content_type="application/json",
                durable=True,
                body='{"device":"press7","code":"OVERTEMP"}',
                properties={"site": "plant1"},    # application-properties
            ))
            self.sent = True

    def on_accepted(self, event):                 # receiver reported "accepted"
        event.connection.close()

Container(Sender("amqps://broker.example.local:5671", "plant.alarms")).run()
```

```python
from proton.handlers import MessagingHandler
from proton.reactor import Container

class Receiver(MessagingHandler):
    def __init__(self, url, address):
        super().__init__(prefetch=20, auto_accept=False)   # prefetch = link credit
        self.url, self.address = url, address

    def on_start(self, event):
        conn = event.container.connect(self.url, allowed_mechs="PLAIN",
                                       user="alarm-svc", password="change-me")
        event.container.create_receiver(conn, self.address)

    def on_message(self, event):
        try:
            handle(event.message.body)
            self.accept(event.delivery)          # disposition: accepted
        except ValueError:
            self.reject(event.delivery)          # disposition: rejected
        except Exception:
            self.release(event.delivery)         # disposition: released, redeliver

Container(Receiver("amqps://broker.example.local:5671", "plant.alarms")).run()
```

#### Example: RabbitMQ Policy and Limits (CLI)

```bash
# Create an isolated virtual host and a least-privilege user
rabbitmqctl add_vhost plant-a
rabbitmqctl add_user press7-gw 'change-me'
rabbitmqctl set_permissions -p plant-a press7-gw \
  '^$' '^plant\.events$' '^$'       # configure, write, read patterns

# Bound queue growth with a policy
rabbitmqctl set_policy -p plant-a bounded-alarms '^alarms$' \
  '{"max-length":100000,"overflow":"reject-publish","message-ttl":3600000}' \
  --apply-to queues
```

With `overflow: reject-publish`, a full queue causes publisher confirms to return a negative acknowledgment, which pushes back-pressure to the producer instead of silently dropping data (default overflow behavior drops from the head).

### Security

| Layer | Mechanism | Notes |
| --- | --- | --- |
| Transport | TLS 1.2 or 1.3 (port 5671 for AMQP/0-9-1 TLS, 5672 plaintext, per IANA convention) | Verify server certificates; use mutual TLS for devices |
| Authentication | SASL mechanisms (PLAIN, EXTERNAL with client certificates, SCRAM, OAuth 2.0 tokens depending on broker) | Prefer certificates or short-lived tokens over shared passwords |
| Authorization | Vhost-scoped permissions and resource patterns (RabbitMQ), address-level role-based rules (Artemis, Service Bus) | Grant each service only the exchanges and queues it needs |
| Isolation | Virtual hosts or tenant namespaces | Separate plants, tenants, or environments |
| Resource protection | Memory and disk alarms, connection and channel limits, max frame and message size | Prevents one client from exhausting the broker |
| Payload | Application-level signing or encryption | Required when brokers or bridges are untrusted |

**Hardening checklist**

- Disable or replace default accounts (for example RabbitMQ's `guest`) and disallow remote use of defaults.
- Do not expose management interfaces to untrusted networks.
- Enforce per-device identity and rotate credentials and certificates.
- Treat command queues (writes to actuators) as control-plane resources and restrict publish rights accordingly.
- Monitor failed authentications and unusual publish rates.

### Operations and Observability

Key metrics to monitor:

- **Queue depth** (ready and unacknowledged messages) and its growth rate.
- **Publish, confirm, deliver, and acknowledgment rates.**
- **Consumer count and utilization** per queue.
- **Connection and channel counts**, and churn.
- **Memory, disk free space, file descriptors**, and flow-control (blocked connection) events.
- **Dead-letter queue depth.**
- **Cluster health**, node partitions, and quorum leader elections.

Operational practices include health-check endpoints, Prometheus-style metric export (offered by several brokers), alerting on queue depth and consumer absence, and regular failover drills.

### Design Patterns

| Pattern | Description | Broker Features Used |
| --- | --- | --- |
| **Competing consumers** | Scale processing horizontally on one queue | Queue, prefetch, manual ack |
| **Publish/subscribe** | One event, many independent consumers | Fanout or topic exchange, one queue per subscriber |
| **Routing by topic** | Select events by hierarchical key | Topic exchange |
| **Dead-letter and retry** | Isolate poison messages, retry with delay | DLX, TTL, retry queues |
| **Request/reply** | Correlated RPC over messaging | `reply_to`, `correlation_id`, exclusive queue |
| **Priority work** | Process urgent items first | Priority queues |
| **Outbox** | Atomically record a database change and its event, then publish reliably | Publisher confirms plus idempotent consumers |
| **Idempotent consumer** | Safely ignore duplicates | `message_id`, deduplication store |
| **Claim check** | Send a reference to large data instead of the data | Small messages, external object store |
| **Protocol bridge** | Translate between MQTT and AMQP | Broker plugins or gateways |

### Common Pitfalls

- **Confusing AMQP 0-9-1 and 1.0:** clients, tutorials, and expectations are not interchangeable.
- **Auto-acknowledgment for important work:** a crash between delivery and processing loses the message. Use manual acknowledgments.
- **Publishing without confirms:** a successful `basic.publish` call only means the client wrote bytes, not that the broker stored the message.
- **Persistent messages on non-durable queues:** the message does not survive restart, because both queue and message must be durable.
- **Unbounded queues:** a stalled consumer causes memory or disk exhaustion. Set length limits, TTLs, and overflow behavior.
- **Prefetch too high or unlimited:** one consumer hoards messages while others idle, and a crash causes a large redelivery.
- **Infinite requeue loops:** a poison message nacked with `requeue=true` repeats forever. Use dead lettering and retry limits.
- **Assuming strict ordering with multiple consumers:** parallel consumers and redelivery can reorder processing. Ordering is guaranteed only within a single queue and single consumer, and not after requeue.
- **Opening a connection per message:** connections are expensive. Reuse connections and channels, and avoid sharing channels across threads.
- **Large payloads through the broker:** use a claim check with object storage.
- **Using a broker as a database:** queues are transient buffers, not systems of record.
- **Ignoring clock and timeout settings:** heartbeats and idle timeouts shorter than the network's NAT timeout, or longer than the broker's, cause silent drops or false disconnects.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Messages published but never consumed | No matching binding, wrong routing key, or wrong vhost | Exchange bindings, routing key, `mandatory` returns, alternate exchange |
| Messages lost after broker restart | Non-durable queue or transient messages | Queue durability, `delivery_mode`, durable declaration |
| Publisher blocked or slow | Broker flow control from memory or disk alarm | Broker alarms, queue lengths, consumer throughput |
| Queue depth keeps growing | Consumers too slow or absent | Consumer count, prefetch, processing time, `ρ = λ/μ` |
| Same message processed repeatedly | Missing ack, crash before ack, or nack with requeue | Ack placement, redelivered flag, idempotency |
| Consumer connection drops periodically | Heartbeat mismatch or firewall idle timeout | Heartbeat interval versus network idle timeout |
| Authentication or permission errors | Wrong vhost, credentials, or resource permissions | Broker logs, permission patterns |
| AMQP 1.0 client cannot find address | Broker-specific address syntax | Broker documentation for queue and topic address forms |

Useful tools include each broker's management UI and CLI, packet capture with protocol dissectors (Wireshark supports AMQP) on lab or decrypted traffic, and client-library debug logging.

**Conclusion**

AMQP and message brokers provide the reliable integration backbone of many Industry 4.0 systems. AMQP 0-9-1 contributes a concrete routing model of exchanges, bindings, and queues, while AMQP 1.0 contributes a standardized, portable wire protocol with credit-based flow control and explicit settlement semantics. Brokers add durability, decoupling, load leveling, and protocol bridging between edge, plant, and cloud tiers. Sound deployments combine durable and replicated queues, publisher confirms, manual acknowledgments with idempotent consumers, bounded queues with dead-lettering, TLS with least-privilege authorization, and capacity planning grounded in arrival and service rates. Choosing between AMQP, MQTT, and log-based streaming depends on device constraints, routing and delivery requirements, and replay needs, and the three often coexist in one architecture.

**Related Topics**

- MQTT and MQTT 5 features, and MQTT-to-AMQP bridging patterns
- RabbitMQ quorum queues, streams, and federation in depth
- Apache Kafka and log-based streaming for industrial event data
- Apache ActiveMQ Artemis and JMS integration
- Azure Service Bus and cloud-managed AMQP services
- Enterprise Integration Patterns (routing, transformation, saga, outbox)
- Idempotency, deduplication, and exactly-once processing strategies
- Message schema management with Avro, Protobuf, and schema registries
- Securing messaging infrastructure: PKI, SASL, OAuth 2.0, and ACL design
- Broker observability, capacity planning, and chaos testing
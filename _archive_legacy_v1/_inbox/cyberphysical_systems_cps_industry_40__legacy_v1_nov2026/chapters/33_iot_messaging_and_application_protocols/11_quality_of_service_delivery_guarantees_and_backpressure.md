## Quality of Service, Delivery Guarantees, and Backpressure


### Overview

Messaging systems connect sensors, gateways, controllers, and cloud services over unreliable networks and heterogeneous hardware. Three related concerns determine whether such a system behaves correctly under real conditions:

- **Quality of Service (QoS):** the set of reliability, ordering, durability, and timeliness properties a messaging layer promises, and the knobs that select them per message, topic, or stream.
- **Delivery guarantees:** how many times a message may reach the receiver and be processed (at-most-once, at-least-once, exactly-once), and what must hold for each guarantee to be true.
- **Backpressure:** the mechanisms by which a slow consumer or saturated link signals upstream to slow down, buffer, or shed load, so that queues stay bounded and latency stays predictable.

In Cyber-Physical Systems (CPS) and Industry 4.0, these choices have physical consequences. A duplicated "increment counter" event corrupts production counts. A lost alarm hides a fault. An unbounded queue on an edge gateway turns a 10 ms telemetry path into a 50 s path, so a dashboard or digital twin shows stale state.

**Key Points**

- Transport-level acknowledgements usually confirm receipt by the next hop (for example, a broker), not completion of application processing. QoS is typically per hop, not end to end.
- Exactly-once delivery is not achievable in the general case over an unreliable channel. Practical systems achieve effectively-once processing by combining at-least-once delivery with idempotent or transactional consumers.
- Every QoS level above best-effort costs state (packet identifiers, persisted sessions), latency (extra round trips), and throughput.
- Queues must be bounded. When demand exceeds capacity, the system must choose explicitly between blocking, dropping, sampling, spilling to disk, or rejecting. Unbounded queues turn overload into latency growth and then memory exhaustion.
- Protocol-level flow control (TCP windows, MQTT 5 Receive Maximum, AMQP link credit, consumer prefetch, Reactive Streams demand) exists at several layers. Each protects only the layer it operates on.
- Classify traffic: alarms and commands warrant stronger guarantees and priority, while high-rate telemetry usually tolerates loss and benefits from conflation.

### Fundamental Concepts

#### QoS Dimensions

| Dimension | Question it answers | Typical control |
| --- | --- | --- |
| Reliability | Is a message lost, duplicated, or delivered? | Acknowledgements, retransmission, replication |
| Ordering | Do messages arrive in send order? | Per-connection FIFO, partitions, sequence numbers |
| Durability | Does a message survive broker or consumer restarts? | Persistent sessions, durable queues, disk logs |
| Timeliness | Is the message still valid and delivered within a bound? | TTL, expiry intervals, deadlines, lifespan |
| Resource bounds | How much can be buffered or in flight? | Queue limits, windows, prefetch, quotas |
| Priority | Which traffic wins under contention? | Separate channels, priority queues, transport priority |

These dimensions trade off against each other. Stronger reliability adds round trips and state, and strict ordering limits parallelism.

#### Failure Model

A messaging design must state which failures it tolerates:

- **Message loss** (packet drops, buffer overflow, broker crash without persistence).
- **Duplication** (retransmission after a lost acknowledgement).
- **Reordering** (multiple paths, retries, parallel consumers).
- **Delay** (congestion, retransmission timers, queueing).
- **Crash and restart** of publishers, brokers, or consumers, with or without state loss.
- **Network partitions** and intermittent connectivity (common for mobile and remote industrial assets).

The **Two Generals problem** shows the underlying limit: two parties communicating over a channel that can drop messages cannot reach certain common knowledge that a particular message was received. Whichever side acts last cannot be sure the other knows. Consequently, no protocol can guarantee exactly-once delivery in the general case. What it can guarantee is that if a sender retries until acknowledged, the receiver sees the message at least once, and that duplicates can be detected and suppressed.

### Delivery Semantics

| Semantics | Mechanism | Failure behavior | Typical use |
| --- | --- | --- | --- |
| At-most-once | Send once, no retry | Loss possible, no duplicates | High-rate telemetry where the next sample supersedes a lost one |
| At-least-once | Retry until acknowledged | No loss (while state survives), duplicates possible | Events, alarms, commands (with idempotent handling) |
| Exactly-once (effectively-once) | At-least-once plus deduplication or transactions | Neither loss nor visible duplicates within the guarantee's scope | Counters, billing, state machines, stream processing |

#### Expected Cost of Retries

Assume independent loss probability $p$ on each direction of the link, and a sender that retries until it receives an acknowledgement. A round trip succeeds with probability $(1-p)^2$, so the expected number of attempts is:

$$E[\text{attempts}] = \frac{1}{(1-p)^2}$$

The receiver gets each attempt with probability $1-p$, so the expected number of copies it receives is:

$$E[\text{copies}] = \frac{1-p}{(1-p)^2} = \frac{1}{1-p}$$

For $p = 0.10$, that is about 1.23 attempts and about 1.11 copies per message, so roughly 11% of messages arrive as duplicates at the receiver if it does not deduplicate. These formulas assume independent loss and unlimited retries. Real links show correlated (bursty) loss and bounded retry counts.

#### Making Duplicates Harmless

Effectively-once processing relies on one of these patterns:

- **Idempotent operations:** design operations so that repeating them has no extra effect. "Set valve position to 40%" is idempotent. "Increase counter by 1" is not.
- **Deduplication by identity:** attach a unique, stable message identifier (for example, device ID plus a monotonically increasing sequence number), and keep a dedup window or last-seen sequence per sender at the consumer.
- **Upsert by natural key:** write sensor readings keyed by (device, timestamp or sequence), so a repeat overwrites with the same value.
- **Transactional processing:** commit the effect of processing and the acknowledgement or offset atomically (database transaction, Kafka transaction).
- **Transactional outbox / inbox:** write the state change and the outgoing message into the same local transaction, then relay the outbox reliably (at-least-once) to the broker. The consumer records processed message IDs in an inbox table inside its own transaction.

**Sequence-number gap detection** also gives observability: a consumer that tracks the last sequence per device can count gaps (loss), repeats (duplicates), and out-of-order arrivals.

### MQTT Quality of Service

MQTT is a lightweight publish/subscribe protocol that runs over TCP and is brokered: publishers and subscribers each talk to a broker. QoS is negotiated per message and per subscription, and it applies independently to each hop.

#### The Three Levels

| QoS | Name | Packets | Guarantee |
| --- | --- | --- | --- |
| 0 | At most once | PUBLISH | Best effort over TCP, no retransmission by MQTT, no acknowledgement |
| 1 | At least once | PUBLISH, PUBACK | Delivered at least once, duplicates possible, the DUP flag marks retransmissions |
| 2 | Exactly once | PUBLISH, PUBREC, PUBREL, PUBCOMP | The four-step handshake lets the receiver suppress duplicates for a given exchange |

**QoS 1 sequence:**

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH (packet id 7, QoS 1)
    R->>S: PUBACK (packet id 7)
    Note over S,R: If PUBACK is lost, the sender retransmits PUBLISH with DUP set after reconnecting, and the receiver may deliver a duplicate
```

**QoS 2 sequence:**

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S->>R: PUBLISH (packet id 9, QoS 2)
    R->>S: PUBREC (message stored, packet id 9)
    S->>R: PUBREL (packet id 9)
    R->>S: PUBCOMP (packet id 9)
    Note over S,R: The receiver keeps the packet id state until PUBREL, so a retransmitted PUBLISH is not delivered twice
```

#### Behavior That Often Surprises

- **Hop-by-hop semantics.** A publisher's QoS 1 PUBACK comes from the broker, not from the subscriber. The broker then delivers to each subscriber at a QoS of $\min(\text{publish QoS},\ \text{subscription QoS})$. A publisher using QoS 2 to a QoS 0 subscriber yields best-effort delivery on the last hop.
- **Acknowledgement is not processing.** PUBACK signals the receiving MQTT layer accepted responsibility for the message. Whether the application finished handling it is a separate question. If the application acknowledges only after processing, it needs an application-level acknowledgement.
- **Retransmission timing.** Over a reliable TCP connection, MQTT retransmits unacknowledged QoS 1/2 messages when the connection is re-established, not on a timer. Persistent state therefore matters.
- **Persistence conditions.** QoS 1/2 guarantees across disconnects require that the session persist (client side and broker side). In MQTT 3.1.1 this is the clean session flag set to false. In MQTT 5 it is clean start combined with a non-zero session expiry interval. Whether queued messages survive a broker restart depends on broker persistence configuration, which varies by implementation.
- **QoS 2 is not free.** It needs four packets and per-packet-id state on both sides. Many deployments prefer QoS 1 with idempotent consumers, though this is a design preference that depends on how expensive duplicates are.
- **Packet identifiers.** They are 16-bit values, and only unacknowledged in-flight messages occupy them. The client must not reuse an identifier until the exchange completes.

#### Latency and Throughput Implications

On a link with round-trip time $RTT$, a message completes (from the sender's view) after roughly 0 round trips for QoS 0 (fire-and-forget), 1 for QoS 1, and 2 for QoS 2. With an in-flight window of $W$ unacknowledged messages, maximum sustainable throughput is bounded by:

$$\text{throughput} \le \frac{W}{RTT}$$

For example, $W = 10$ and $RTT = 100$ ms limits throughput to about 100 messages per second per connection, regardless of link bandwidth. Raising the in-flight window or batching improves this, at the cost of more state and more redelivery after a failure.

#### MQTT 5 Features Relevant to QoS and Flow Control

- **Receive Maximum:** each side tells the other how many unacknowledged QoS 1/2 messages it will accept concurrently. This is protocol-level flow control.
- **Message Expiry Interval:** the broker discards a queued message that is too old, which prevents stale commands from being executed after a long outage.
- **Session Expiry Interval:** bounds how long the broker retains the session state of a disconnected client.
- **Reason codes** on acknowledgements (for example, quota exceeded, not authorized) let the sender distinguish rejection from failure.
- **Shared subscriptions:** the broker load-balances messages across a group of subscribers, enabling scale-out of consumers.
- **Topic Alias and request/response properties** (Response Topic, Correlation Data) reduce overhead and support application-level acknowledgements.
- **Maximum Packet Size** lets a receiver bound the size of messages it accepts.

Related MQTT features that interact with guarantees: **retained messages** (the broker stores the last message on a topic for late subscribers) and **Last Will and Testament** (a message the broker publishes if a client disconnects ungracefully) both provide state-oriented semantics on top of the delivery levels.

### CoAP Reliability

The Constrained Application Protocol (CoAP) runs over UDP and provides optional reliability within the protocol itself.

- **Confirmable (CON) messages** are retransmitted until an acknowledgement (ACK) or reset (RST) arrives. **Non-confirmable (NON)** messages are fire-and-forget.
- Each message carries a 16-bit **Message ID** used to match acknowledgements and detect duplicates.
- Default transmission parameters (RFC 7252): `ACK_TIMEOUT` = 2 s, `ACK_RANDOM_FACTOR` = 1.5, `MAX_RETRANSMIT` = 4. The initial retransmission timeout is chosen randomly between 2 and 3 seconds and doubles on each retry (exponential backoff), giving up to five transmissions over a span of up to about 45 s.
- **`NSTART` = 1:** a client should have at most one outstanding interaction with a given peer, which is a built-in congestion-control measure for constrained networks.
- **Separate responses:** if a server cannot answer immediately, it sends an empty ACK first, then a CON response later.
- **Observe (RFC 7641):** a client registers interest in a resource and receives notifications as it changes. A newer notification supersedes an older one, so lost notifications are naturally tolerable. Servers must send at least one confirmable notification periodically, so a dead client is detected.
- **Block-wise transfer (RFC 7959)** moves large payloads in small, individually acknowledged blocks, which limits the burst on constrained links.

CoAP therefore offers per-message reliability, but there is no stream-level backpressure beyond `NSTART` and the retransmission backoff. Applications must handle overload themselves.

### AMQP Delivery Guarantees

AMQP brokers (for example, RabbitMQ with AMQP 0-9-1) route messages through exchanges to queues. Guarantees combine several independent settings:

| Concern | Mechanism |
| --- | --- |
| Producer to broker | **Publisher confirms**: the broker confirms a message after it has been handled (for persistent messages on durable queues, after persisting; for quorum queues, after replication) |
| Unroutable messages | `mandatory` flag returns unroutable messages to the publisher |
| Broker durability | Durable queues, persistent delivery mode, replicated queue types (for example, quorum queues based on Raft) |
| Broker to consumer | **Consumer acknowledgements** (ack, nack, reject). Without an ack, the message is redelivered after the channel closes |
| Redelivery handling | `redelivered` flag, dead-letter exchanges, delivery limits for poison messages |
| Staleness | Per-message or per-queue TTL |
| Queue bounds | Maximum queue length with an overflow policy (drop oldest, or reject new publishes) |

Redelivery can reorder messages relative to the original sequence. **AMQP 1.0** models delivery explicitly: a sender may send pre-settled (at-most-once), or unsettled with disposition states (accepted, rejected, released, modified) and settlement exchange that supports at-least-once and, with two-phase settlement, exactly-once-style handling.

### Kafka Delivery Guarantees

Apache Kafka is a distributed, partitioned, replicated commit log. Producers append to partitions, consumers read by offset, and retention (time or size) bounds how long data remains available.

#### Producer Side

| Setting | Effect |
| --- | --- |
| `acks=0` | No acknowledgement (may lose data on any failure) |
| `acks=1` | Leader acknowledges after local write (lost if the leader fails before replication) |
| `acks=all` | Leader waits for the in-sync replicas (durability depends on `min.insync.replicas` and replication factor) |
| `enable.idempotence=true` | Broker deduplicates producer retries using a producer ID and per-partition sequence numbers |
| `transactional.id` | Enables atomic writes across partitions and atomic commit of consumer offsets with produced output |

Defaults depend on the Kafka version (recent versions default to idempotence and `acks=all` for the Java client), so verify against the version in use. Setting `unclean.leader.election.enable=false`, a replication factor of at least 3, and `min.insync.replicas=2` is a common durability configuration.

#### Consumer Side

Consumers track progress with committed offsets. The commit position relative to processing sets the semantics:

- **Commit before processing:** a crash after the commit and before processing loses the message (at-most-once).
- **Commit after processing:** a crash after processing and before the commit reprocesses the message (at-least-once).
- **Transactional read-process-write** with `isolation.level=read_committed` and offsets committed in the producer's transaction gives exactly-once semantics for the Kafka-to-Kafka path. Kafka Streams exposes this as an exactly-once processing guarantee setting.

Exactly-once applies within Kafka. When the consumer writes to an external system (database, actuator, REST API), the effect must be idempotent, or committed in the same transaction as the offset.

#### Ordering

Kafka preserves order within a partition. Keying messages by device ID sends all messages from one device to one partition. With idempotence enabled, retries do not reorder messages within a partition (subject to the in-flight request limit for the client version).

#### Backpressure in Kafka

Kafka is **pull-based**: consumers fetch at their own pace, so a slow consumer does not overload itself. The log absorbs the difference as **consumer lag** (log end offset minus committed offset). Backpressure appears in other places:

- **Producer side:** the producer buffers records in memory (`buffer.memory`). When full, `send()` blocks for up to `max.block.ms` and then throws. Tuning `linger.ms` and `batch.size` trades latency for throughput.
- **Consumer side:** `max.poll.records` and fetch settings cap work per poll. If processing exceeds `max.poll.interval.ms`, the consumer is removed from the group and a rebalance occurs. Applications can call `pause()` and `resume()` on partitions to stop fetching while downstream is saturated.
- **Broker side:** quotas throttle producers and consumers by byte rate or request rate.
- **Retention limit:** if a consumer stays behind longer than the retention period, data it has not yet read is deleted. Lag monitoring and alerting is essential.

### DDS and OPC UA

#### Data Distribution Service (DDS)

DDS is a data-centric publish/subscribe standard, widely used in robotics and control systems, that exposes QoS as a first-class set of policies attached to publishers, subscribers, and topics:

| Policy | Purpose |
| --- | --- |
| `RELIABILITY` | `BEST_EFFORT` or `RELIABLE` (the protocol retransmits using acknowledgement and heartbeat exchanges) |
| `DURABILITY` | `VOLATILE`, `TRANSIENT_LOCAL`, `TRANSIENT`, `PERSISTENT` (whether late joiners receive past samples) |
| `HISTORY` | `KEEP_LAST` with depth, or `KEEP_ALL` |
| `DEADLINE` | Maximum expected interval between samples, with a notification if missed |
| `LIFESPAN` | How long a sample remains valid |
| `LIVELINESS` | How the system detects that a writer is alive |
| `RESOURCE_LIMITS` | Bounds on samples, instances, and memory |
| `LATENCY_BUDGET`, `TRANSPORT_PRIORITY` | Hints for delivery latency and priority |

A subscription matches a publication only if the **offered** QoS is at least as strong as the **requested** QoS (the request/offer compatibility rule). Mismatches mean no data flows, which is a frequent source of commissioning problems. Frameworks built on DDS, such as ROS 2, expose these as named QoS profiles.

#### OPC UA

OPC UA offers two relevant models:

- **Client/server Subscriptions:** the client sets a publishing interval, and each monitored item has a sampling interval and a **queue size** with a `discardOldest` flag, which makes the overflow policy explicit. Notification messages carry **sequence numbers**. The client acknowledges them, and the server keeps a retransmission queue so the client can request a **Republish** after a gap. Keep-alive and lifetime counters detect dead subscriptions.
- **Publish/Subscribe (PubSub):** over UDP multicast it is best-effort, so reliability comes from the transport. Over broker transports (MQTT or AMQP), the broker's QoS applies. For bounded and deterministic latency, PubSub is often combined with Time-Sensitive Networking (TSN), which provides scheduled traffic at the Ethernet layer rather than at the messaging layer.

### Protocol Comparison

| Aspect | MQTT | CoAP | AMQP 0-9-1 | Kafka | DDS |
| --- | --- | --- | --- | --- | --- |
| Transport | TCP | UDP (also TCP, WebSocket) | TCP | TCP | UDP (typically), shared memory |
| Reliability control | QoS 0/1/2 | CON/NON | Confirms and acks | `acks`, replication | `RELIABILITY` |
| Duplicate handling | QoS 2 handshake, else app-level | Message ID dedup | Redelivered flag, app-level | Idempotent producer, transactions | Sequence numbers within reliable writer-reader |
| Durability | Persistent sessions, broker persistence | None (application) | Durable queues | Replicated log | `DURABILITY` policies |
| Consumption model | Push | Request/response, observe | Push (with prefetch) | Pull | Push with history |
| Backpressure | TCP, Receive Maximum, broker queue limits | `NSTART`, backoff | Prefetch, connection blocking, queue limits | Pull, quotas, lag | Resource limits, reliable-writer flow control |

### Backpressure

#### Why It Matters: Queueing Fundamentals

If arrivals exceed service capacity for long enough, queues grow. Two relations explain the behavior.

**Little's Law** relates average number in system $L$, arrival rate $\lambda$, and average time in system $W$:

$$L = \lambda W$$

For an M/M/1 queue with service rate $\mu$ and utilization $\rho = \lambda/\mu < 1$:

$$L = \frac{\rho}{1-\rho}, \qquad W = \frac{1}{\mu-\lambda}$$

Latency explodes as utilization approaches 1. With $\mu = 1000$ messages per second, $\rho = 0.9$ gives $W = 10$ ms, and $\rho = 0.99$ gives $W = 100$ ms. When $\rho \ge 1$, no steady state exists: an unbounded queue grows without limit at rate $\lambda - \mu$.

**Bounded buffers.** For an M/M/1/K queue (at most $K$ messages in the system including the one in service), the probability that an arriving message is blocked is:

$$P_{block} = \frac{(1-\rho)\rho^{K}}{1-\rho^{K+1}}$$

For $\rho = 0.9$ and $K = 50$: $P_{block} \approx 0.052\%$. Under persistent overload ($\rho > 1$), a bounded queue loses roughly the excess fraction $1 - \mu/\lambda$ of arrivals, but latency stays bounded at about $K/\mu$.

#### Where Backpressure Is Applied

```mermaid
flowchart LR
    P["Producer or device"] --> E["Edge gateway buffer"]
    E --> B["Broker queues and logs"]
    B --> C["Consumer or stream processor"]
    C --> S["Sink: database, historian, actuator"]
    S -. "slow writes" .-> C
    C -. "pause or reduce demand" .-> B
    B -. "limits, quotas, reject" .-> E
    E -. "drop, sample, rate limit" .-> P
```

Every arrow forward is a place where a queue can build up. Every dashed arrow is a place where a signal or policy must restrain upstream.

#### Strategies When Demand Exceeds Capacity

| Strategy | Mechanism | Trade-off |
| --- | --- | --- |
| Block the producer | Bounded buffer, send blocks or fails | Preserves data; stalls the source (unsafe if the producer is a real-time process) |
| Drop newest | Reject incoming when the buffer is full | Preserves oldest data; loses the freshest state |
| Drop oldest | Evict the head to admit new data | Keeps freshness; loses history. Right for state streams |
| Conflate (latest-value) | Keep only the most recent sample per key | Bounded memory and fresh state; loses intermediate samples |
| Sample or downsample | Forward every Nth sample, or aggregate | Reduces rate; loses detail |
| Report by exception | Send only when a value changes by more than a threshold (deadband) or on a heartbeat | Large rate reduction; consumers must tolerate sparse data |
| Spill to disk | Store-and-forward buffer on the edge | Survives long outages; bounded by disk, adds latency and complexity |
| Rate limit | Token bucket, leaky bucket | Predictable load; may reject legitimate bursts |
| Priority and shedding | Separate queues by class, shed low priority first | Protects critical traffic; needs classification |
| Scale out | More consumers, partitions, shared subscriptions | Raises capacity; adds cost and ordering constraints |
| Pull-based consumption | Consumer requests when ready | Natural backpressure; needs a durable intermediary |

#### Credit-Based Flow Control

The most robust approach is for the consumer to grant **credit**, meaning the number of messages the producer may send, so the producer can never exceed what the consumer can accept.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" role="img" aria-labelledby="creditTitle">
<title id="creditTitle">Credit-based flow control (svg_diagram)</title>
<rect x="0" y="0" width="700" height="250" fill="#ffffff" />
<text x="350" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Credit-Based Flow Control (svg_diagram)</text>
<rect x="20" y="80" width="120" height="70" rx="6" fill="#eef3fb" stroke="#555555" stroke-width="2" />
<text x="80" y="110" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">Producer</text>
<text x="80" y="130" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">sends only while credit &gt; 0</text>
<rect x="270" y="80" width="170" height="70" rx="6" fill="#fff8e6" stroke="#555555" stroke-width="2" />
<text x="355" y="102" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">Bounded buffer (size K)</text>
<rect x="285" y="116" width="22" height="22" fill="#9ec5fe" stroke="#555555" />
<rect x="311" y="116" width="22" height="22" fill="#9ec5fe" stroke="#555555" />
<rect x="337" y="116" width="22" height="22" fill="#9ec5fe" stroke="#555555" />
<rect x="363" y="116" width="22" height="22" fill="#ffffff" stroke="#555555" />
<rect x="389" y="116" width="22" height="22" fill="#ffffff" stroke="#555555" />
<rect x="415" y="116" width="14" height="22" fill="#ffffff" stroke="#555555" />
<rect x="560" y="80" width="120" height="70" rx="6" fill="#eaf7ee" stroke="#555555" stroke-width="2" />
<text x="620" y="110" font-family="sans-serif" font-size="13" text-anchor="middle" fill="#222222">Consumer</text>
<text x="620" y="130" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">processes, then grants credit</text>
<line x1="140" y1="105" x2="268" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="204" y="97" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">data</text>
<line x1="440" y1="105" x2="558" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="499" y="97" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">data</text>
<path d="M620,152 L620,205 L80,205 L80,152" fill="none" stroke="#1f6feb" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrc)" />
<text x="350" y="198" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1f6feb">credit: "you may send n more messages"</text>
<text x="350" y="232" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">In-flight data never exceeds the credit granted, so queues stay bounded</text>
</svg>

Examples of the same idea at different layers:

- **TCP:** the receiver advertises a receive window. A zero window pauses the sender.
- **HTTP/2 and gRPC:** per-stream and per-connection window updates.
- **AMQP 1.0:** link credit set by the receiver. AMQP 0-9-1 uses consumer prefetch (`basic.qos`) to cap unacknowledged messages per consumer, and the broker can block publishing connections under memory or disk alarms.
- **MQTT 5:** Receive Maximum limits unacknowledged QoS 1/2 messages, but there is no per-consumer pull, so broker queue limits and drop policies do the rest. Queue-length settings and overflow behavior are broker-specific.
- **Reactive Streams (and the Java Flow API):** the subscriber calls `request(n)`, and the publisher must not emit more than the outstanding demand.
- **Kafka:** pull-based fetch with `pause()` and `resume()`.

#### Rate Limiting with a Token Bucket

A token bucket refills at rate $r$ tokens per second up to capacity $b$, and each message consumes one token. Over any interval of length $T$, the number of admitted messages is bounded by:

$$N(T) \le b + rT$$

This allows bursts of up to $b$ while enforcing the long-term average $r$.

#### Retry Backoff and Reconnection Storms

After a broker restart or network outage, thousands of devices may retry simultaneously and overload the system just as it recovers. Use exponential backoff with jitter:

$$T_n = \min\left(T_{max},\ T_0 \cdot 2^{n}\right) \cdot U(0.5, 1)$$

Alternatively, use "full jitter," drawing uniformly from $[0, \min(T_{max}, T_0 \cdot 2^n)]$. Stagger reconnects, cap concurrent connection attempts at the broker or load balancer, and prefer persistent sessions to avoid resubscribing and replaying everything at once.

### IoT and Industrial Design Patterns

- **Classify traffic.** Alarms, safety-relevant events, and commands need at-least-once delivery, expiry, and priority. Periodic telemetry can use best-effort delivery with conflation. Bulk traffic (logs, waveforms, firmware) should not share a queue or connection with control and alarm traffic, to avoid head-of-line blocking.
- **Application-level acknowledgement for commands.** Use a command ID, a response topic, and correlation data. The actuator-side handler checks a dedup table, applies the command at most once, and replies with a result. Include an expiry so a stale command is not executed after an outage.
- **Edge store-and-forward.** Gateways keep a bounded, durable buffer so an uplink outage does not lose data. On recovery, replay with a rate limit and keep fresh data prioritized over backlog.
- **Report by exception with heartbeat.** Transmit on change beyond a deadband, plus a periodic heartbeat so the consumer can tell "unchanged" from "device silent."
- **Sequence numbers and timestamps.** Include a per-device sequence number and a device timestamp, so consumers can detect gaps, remove duplicates, and handle late data in event-time order.
- **Do not put hard real-time control loops on general-purpose messaging.** Closed-loop control with strict deadlines belongs on deterministic fieldbus or TSN-based networks. Brokered messaging is better suited to supervisory data, events, and coordination, where bounded-but-variable latency is acceptable.

**Selection guide:**

| Data or interaction | Suggested QoS approach | Backpressure approach |
| --- | --- | --- |
| High-rate vibration waveform | Best-effort, or batched with local aggregation | Edge aggregation, drop oldest, sampling |
| Periodic temperature or pressure | Best-effort or at-least-once, latest-value semantics | Conflation, deadband |
| Alarm or fault event | At-least-once with idempotent handling, unique alarm ID | Priority queue, never shed before telemetry |
| Command to an actuator | At-least-once with command ID, expiry, application acknowledgement | Per-device in-flight limit of 1, reject if stale |
| Production counters, billing events | At-least-once plus dedup, or transactional | Bounded outbox, backoff on failure |
| Firmware or configuration transfer | Chunked, resumable, integrity-checked | Block-wise or windowed transfer, rate limiting |
| Stream analytics sink | Exactly-once within the platform, idempotent writes outside | Pull-based consumption, lag alerting |

### Implementation Example

The script below simulates two things using only the Python standard library. First, it runs at-least-once delivery over a lossy link, with and without an idempotent consumer. Second, it compares bounded and unbounded queues under normal load and overload.

```python
import random
from collections import deque

# ---------- 1) At-least-once over a lossy link, with and without dedup ----------
def at_least_once(n_msgs, p_loss, seed=1):
    rng = random.Random(seed)
    copies_received = 0
    attempts_total = 0
    processed_naive = 0
    seen = set()
    processed_dedup = 0
    for seq in range(n_msgs):
        acked = False
        while not acked:                      # retry until an ACK arrives
            attempts_total += 1
            if rng.random() >= p_loss:        # data frame arrives
                copies_received += 1
                processed_naive += 1          # naive consumer processes every copy
                if seq not in seen:           # idempotent consumer: dedup on seq
                    seen.add(seq)
                    processed_dedup += 1
                if rng.random() >= p_loss:    # ACK arrives
                    acked = True
    return attempts_total, copies_received, processed_naive, processed_dedup

N = 100_000
p = 0.10
att, rec, naive, dedup = at_least_once(N, p)
print(f"messages={N} loss={p}")
print(f"attempts per message : {att/N:.3f}  (theory {1/(1-p)**2:.3f})")
print(f"copies at receiver   : {rec/N:.3f}  (theory {1/(1-p):.3f})")
print(f"naive processed      : {naive}  -> duplicates={naive-N}")
print(f"idempotent processed : {dedup}  -> duplicates={dedup-N}")

# ---------- 2) Bounded vs unbounded queue (single server, FIFO) ----------
def simulate(lam, mu, K, n, seed=2):
    """K=None -> unbounded. K counts customers in system (queue + in service)."""
    rng = random.Random(seed)
    t = 0.0
    last_dep = 0.0
    deps = deque()
    drops = 0
    sojourn = []
    for _ in range(n):
        t += rng.expovariate(lam)
        while deps and deps[0] <= t:
            deps.popleft()
        if K is not None and len(deps) >= K:
            drops += 1
            continue
        start = max(t, last_dep)
        dep = start + rng.expovariate(mu)
        last_dep = dep
        deps.append(dep)
        sojourn.append(dep - t)
    sojourn.sort()
    mean = sum(sojourn) / len(sojourn)
    p99 = sojourn[int(0.99 * len(sojourn)) - 1]
    return drops / n, mean, p99, sojourn[-1]

print()
print("scenario                         loss%   mean_ms   p99_ms   max_ms")
for name, lam, K in [("rho=0.9 unbounded", 900, None),
                     ("rho=0.9 K=50", 900, 50),
                     ("rho=1.2 unbounded", 1200, None),
                     ("rho=1.2 K=50 (drop newest)", 1200, 50)]:
    loss, mean, p99, mx = simulate(lam, 1000, K, 300_000)
    print(f"{name:30s} {100*loss:6.3f} {1000*mean:9.1f} {1000*p99:8.1f} {1000*mx:9.1f}")

rho = 0.9; K = 50
pk = (1-rho)*rho**K/(1-rho**(K+1))
print(f"\nM/M/1/K theory: P_block={100*pk:.4f}%  | M/M/1 mean sojourn={1000/(1000-900):.1f} ms")
```

**Output**

```plaintext
messages=100000 loss=0.1
attempts per message : 1.234  (theory 1.235)
copies at receiver   : 1.110  (theory 1.111)
naive processed      : 110990  -> duplicates=10990
idempotent processed : 100000  -> duplicates=0

scenario                         loss%   mean_ms   p99_ms   max_ms
rho=0.9 unbounded               0.000       9.6     44.1      74.7
rho=0.9 K=50                    0.040       9.7     40.3      66.7
rho=1.2 unbounded               0.000   24730.5  49018.8   49473.8
rho=1.2 K=50 (drop newest)     16.864      45.0     64.5      84.1

M/M/1/K theory: P_block=0.0518%  | M/M/1 mean sojourn=10.0 ms
```

**Reading the results**

- Without deduplication, about 11% of messages were processed twice, matching the $1/(1-p)$ prediction. Keying on the sequence number made processing exactly one per message, even though the channel still delivered duplicates.
- At 90% utilization, the bounded queue (K = 50) and the unbounded queue behave almost identically (about 10 ms mean). The simulated drop rate of 0.040% differs from the theoretical 0.0518% because only on the order of 100 messages were dropped, so run-to-run variation is expected.
- Under overload (120% utilization), the unbounded queue's latency grew to about 50 s by the end of the run. The backlog grows at about $\lambda - \mu = 200$ messages per second over a 250 s run. This matches the expected behavior.
- The bounded queue instead rejected about 16.9% of arrivals (close to $1 - \mu/\lambda \approx 16.7\%$) and kept worst-case latency near 84 ms. That is the core trade: bounded latency in exchange for explicit loss that can be monitored and handled by policy.
- The model assumes Poisson arrivals and exponential service times, and real traffic is burstier, so treat the numbers as an illustration of behavior rather than a sizing guide.

#### Illustrative Client and Producer Configuration

The snippets below show the kinds of settings discussed above. They were not executed here, and option names and defaults vary by library and version, so check the documentation for the version in use.

```python
# MQTT client sketch (paho-mqtt style; API details are version-dependent)
import paho.mqtt.client as mqtt

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="press-07", clean_session=False)
client.max_inflight_messages_set(20)    # bound unacknowledged QoS 1/2 messages
client.max_queued_messages_set(1000)    # bound the offline/outgoing queue
client.will_set("plant/press-07/status", payload="offline", qos=1, retain=True)
client.reconnect_delay_set(min_delay=1, max_delay=60)   # bounded reconnect backoff

# alarms: at-least-once, include a unique id so the consumer can deduplicate
client.publish("plant/press-07/alarms", '{"id":"a-18422","code":"OVERTEMP"}', qos=1)
# telemetry: best-effort; the next sample supersedes a lost one
client.publish("plant/press-07/temp", '{"seq":88213,"v":71.4}', qos=0)
```

```properties
# Kafka producer sketch: durability and bounded buffering
acks=all
enable.idempotence=true
delivery.timeout.ms=120000
buffer.memory=33554432
max.block.ms=5000
linger.ms=10

# Kafka consumer sketch: at-least-once with bounded work per poll
enable.auto.commit=false
max.poll.records=200
max.poll.interval.ms=300000
isolation.level=read_committed
```

### Observability

Guarantees degrade silently unless measured. Useful signals:

| Signal | What it reveals |
| --- | --- |
| End-to-end latency (event time to sink time), including p95 and p99 | Queue growth and stale data |
| Queue depth, in-flight count, buffer occupancy | Approaching overload |
| Consumer lag and its trend | Consumer falling behind (Kafka-style logs) |
| Drop, reject, and expiry counters, by reason | Loss that is policy-driven versus accidental |
| Retransmission and redelivery rates | Link quality and slow acknowledgement |
| Duplicate-suppression count | How often idempotence is actually exercised |
| Per-device sequence gaps | End-to-end loss, independent of transport claims |
| Reconnect rate | Instability or storms |

Alert on trends (lag growing, latency rising) before hard limits are hit.

### Common Pitfalls

- Assuming broker acknowledgement means the application finished processing.
- Treating QoS 2 or "exactly-once" as a license to skip idempotent design, when side effects outside the messaging system are not covered.
- Forgetting that QoS is negotiated per hop, so a QoS 2 publisher can still feed a best-effort subscriber.
- Using non-persistent sessions or non-durable queues and then expecting delivery across restarts.
- Unbounded queues or buffers anywhere in the path, which convert overload into latency growth and then memory failure.
- Non-idempotent operations ("increment", "toggle") delivered at-least-once.
- Sharing one connection or queue between alarms and bulk data, so bulk traffic delays alarms.
- Synchronized retries and reconnects without jitter, which cause storms after an outage.
- Executing stale commands after an outage because no expiry was set.
- Blocking a real-time producer on a full buffer when dropping or conflating would have been safe.
- Relying on ordering across partitions, shared subscriptions, or after redelivery, where order is not guaranteed.
- Measuring only averages. Tail latency and loss events are what break processes.

### Conclusion

Quality of service, delivery guarantees, and backpressure form one design problem. Delivery guarantees define what happens to each message under failure. QoS settings select the cost and the guarantee per traffic class. Backpressure decides what the system gives up, and where, when demand exceeds capacity. The reliable pattern across protocols is to choose at-least-once delivery for anything that matters, make consumers idempotent, bound every queue, grant demand explicitly where the protocol supports it, classify traffic so critical messages are protected, and measure latency, lag, and loss end to end.

**Related Topics**

- MQTT 5 session management, shared subscriptions, and broker clustering
- Kafka transactions, exactly-once semantics, and consumer group rebalancing
- Reactive Streams and the demand-based flow-control model
- Time-Sensitive Networking (TSN) and deterministic delivery for control traffic
- Transactional outbox and inbox patterns for reliable event publishing
- Queueing theory for capacity planning (M/M/1, M/M/c, M/G/1)
- Edge buffering, store-and-forward, and offline-first gateway design
- Observability for streaming systems (lag, watermarks, event-time latency)
- Circuit breakers, bulkheads, and load-shedding strategies
- Sparkplug B state management over MQTT
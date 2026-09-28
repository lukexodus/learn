## MQTT Quality of Service Levels and Topic Design

### Overview

Quality of Service (QoS) and topic design are two independent but frequently interacting decisions an MQTT system architect makes for every data point in an industrial deployment. QoS governs the delivery guarantee for a given message between a sender and receiver; topic design governs how that message is addressed, filtered, and organized across the broker's namespace. Getting both right is central to building an MQTT-based IIoT architecture that is both reliable and scalable, since a topic hierarchy that is too coarse forces subscribers to filter unwanted data client-side, while one that is too granular can multiply connection and subscription overhead unnecessarily.

### QoS Levels in Depth

MQTT defines three QoS levels, each trading delivery guarantee against protocol overhead and broker/client state.

**QoS 0 — At Most Once**

The publisher sends the message once with no acknowledgment and no retry. Delivery is not guaranteed; a lost message is not retransmitted.

```mermaid
sequenceDiagram
    participant Pub as Publisher
    participant Broker
    Pub->>Broker: PUBLISH (QoS 0)
    Note over Pub,Broker: No acknowledgment sent or expected
```

**QoS 1 — At Least Once**

The publisher retransmits the message (with the `DUP` flag set on retransmission) until it receives a `PUBACK` from the receiver. This guarantees the message arrives, but a lost `PUBACK` can cause the same message to be delivered more than once.

```mermaid
sequenceDiagram
    participant Pub as Publisher
    participant Broker
    Pub->>Broker: PUBLISH (QoS 1, Packet ID=42)
    Broker-->>Pub: PUBACK (Packet ID=42)
    Note over Pub,Broker: If PUBACK is lost, Pub retransmits with DUP=1
```

**QoS 2 — Exactly Once**

A four-packet handshake (`PUBLISH` → `PUBREC` → `PUBREL` → `PUBCOMP`) ensures the message is delivered exactly once, with no duplicates and no loss, at the cost of additional round trips and per-message state held by both endpoints until the handshake completes.

```mermaid
sequenceDiagram
    participant Pub as Publisher
    participant Broker
    Pub->>Broker: PUBLISH (QoS 2, Packet ID=17)
    Broker-->>Pub: PUBREC (Packet ID=17)
    Pub->>Broker: PUBREL (Packet ID=17)
    Broker-->>Pub: PUBCOMP (Packet ID=17)
```

### QoS Is Negotiated Per Hop

A critical and frequently misunderstood property: QoS is not a single end-to-end value. It is negotiated independently on each of the two hops in a publish/subscribe exchange:

1. **Publisher → Broker**: the QoS the publisher specifies in its `PUBLISH` packet.
2. **Broker → Subscriber**: the QoS the subscriber requested in its `SUBSCRIBE` packet.

The broker delivers to each subscriber at the *lower* of the message's published QoS and that subscriber's subscribed QoS. This means a single message published at QoS 2 could be delivered to one subscriber at QoS 2, and to a different subscriber (who only subscribed at QoS 0) at QoS 0.

```mermaid
graph LR
    P["Publisher: PUBLISH QoS 2"] --> B[[Broker]]
    B -->|delivers at QoS 2| S1["Subscriber A: subscribed QoS 2"]
    B -->|delivers at QoS 1 - min of 2 and 1| S2["Subscriber B: subscribed QoS 1"]
    B -->|delivers at QoS 0 - min of 2 and 0| S3["Subscriber C: subscribed QoS 0"]
```

**Key Points**

- Choosing QoS 2 for a publisher does not guarantee QoS 2 delivery to every subscriber; each subscriber's own subscription QoS is an independent ceiling.
- Higher QoS levels consume more broker-side memory and CPU per in-flight message (tracking packet IDs, retry timers, handshake state), which matters at scale with thousands of concurrent field devices.
- [Inference] For high-frequency sensor telemetry where an occasional lost or duplicated sample has negligible operational impact, QoS 0 is commonly preferred for its lower overhead; QoS 1 is a common default for general SCADA/production data where loss is undesirable but rare duplication is tolerable by the consuming application; QoS 2 is typically reserved for cases where duplication itself would cause an incorrect outcome (e.g., an accumulating counter or a one-shot command), since verifying this trade-off against the specific application's tolerance for loss versus duplication is a design decision rather than a fixed rule.

### Topic Design Principles

**Hierarchical Structure**

Topics should reflect a consistent, predictable hierarchy that mirrors the physical or logical structure of the plant, typically moving from broad to specific:



```
{enterprise}/{site}/{area}/{line}/{device}/{data-point}
```

**Example**



```
acme-corp/dallas-plant/packaging/line3/filler01/temperature
acme-corp/dallas-plant/packaging/line3/filler01/status
acme-corp/dallas-plant/packaging/line3/capper02/cycle-count
```

This structure allows a subscriber to use wildcards to scope its interest precisely:

- `acme-corp/dallas-plant/packaging/line3/#` — everything on line 3
- `acme-corp/dallas-plant/packaging/+/+/status` — status of every device on every line in the packaging area
- `acme-corp/+/+/+/+/temperature` — every temperature reading enterprise-wide

```mermaid
graph TD
    ENT[acme-corp]
    ENT --> SITE[dallas-plant]
    SITE --> AREA[packaging]
    AREA --> LINE3[line3]
    AREA --> LINE4["line4 (sibling)"]
    LINE3 --> DEV1[filler01]
    LINE3 --> DEV2[capper02]
    DEV1 --> DP1[temperature]
    DEV1 --> DP2[status]
    DEV2 --> DP3[cycle-count]
```

**Key Points**

- Topic levels should be ordered from least to most specific so that wildcard subscriptions at intermediate levels naturally scope to logical groupings (a site, an area, a line) without requiring a separate topic scheme for each scope of interest.
- Topic names are case-sensitive and should use a consistent casing and separator convention across the entire deployment; inconsistency (e.g., mixing `Line3` and `line_3`) silently breaks wildcard matching.
- Avoid embedding data values inside the topic string itself (e.g., `line3/filler01/temperature/72.5`) — topics should identify *what* the data is, not carry the data value; the value belongs in the payload.

**Granularity Trade-offs**

| Approach | Advantage | Disadvantage |
| --- | --- | --- |
| One topic per individual data point | Fine-grained subscription control; subscribers receive only what they need | Many topics to manage; more `SUBSCRIBE` overhead for a client wanting many points |
| One topic per device, structured payload (e.g., JSON with multiple fields) | Fewer topics; atomic multi-value updates | Subscribers receive all fields even if only one is needed; requires payload parsing |

[Inference] Because this trade-off has no universally correct answer, many industrial deployments adopt a hybrid: per-device topics for related, frequently-co-consumed values (e.g., a device's full status block), and separate topics for values with distinct subscriber audiences or update rates (e.g., a slow-changing configuration value versus a fast-changing process variable) — though the specific pattern to use is a design decision dependent on the target application's consumers.

### Reserved and Special Topic Characters

MQTT reserves certain characters and prefixes with defined behavior:

- **`$SYS/`** — a conventional (broker-specific, not strictly normative for all brokers) prefix for broker-internal metrics, such as `$SYS/broker/clients/connected`.
- **`#`** as a subscription must appear alone or as the final level (`sport/#` is valid; `sport/#/tennis` is not).
- **`+`** must occupy an entire topic level (`sport/+/player1` is valid; `sport/tennis+` is not).
- Topics used for *publishing* (as opposed to subscribing) must not contain wildcard characters — a publisher always addresses one concrete topic string.
- A leading `/` creates a topic with an empty first level, which is legal but generally avoided as a source of confusion (`sport/tennis` and `/sport/tennis` are distinct topics).

### Combining QoS and Topic Design in Practice

**Example**

A representative (illustrative) IIoT topic and QoS assignment for a packaging line:



```
Topic: acme-corp/dallas-plant/packaging/line3/filler01/temperature
  QoS: 0  (high-frequency, loss-tolerant telemetry)

Topic: acme-corp/dallas-plant/packaging/line3/filler01/status
  QoS: 1  (state changes matter; occasional duplicate status message is harmless)
  Retained: true (new subscribers should immediately see current status)

Topic: acme-corp/dallas-plant/packaging/line3/filler01/cmd/reset
  QoS: 2  (a duplicated reset command could cause unintended equipment behavior)
```

This pattern illustrates a common principle: QoS should be assigned per topic based on the operational consequence of loss or duplication for that specific data point, not applied uniformly across an entire device or line.

### Scalability Considerations

**Key Points**

- Broker-side subscription matching cost generally scales with the number of distinct topic filters and the depth/complexity of wildcard matching, not simply the number of connected clients — a topic hierarchy with excessive depth or an excessive number of leaf topics can increase broker matching overhead. [Inference] The precise scaling characteristics are broker-implementation-specific, so high-topic-count deployments should be validated against the chosen broker's documented limits and benchmarks rather than assumed.
- Shared subscriptions (an MQTT 5.0 feature) allow multiple subscriber instances to load-balance consumption of a single topic's messages, which is a topic-design-adjacent consideration when a single logical consumer needs to be horizontally scaled across multiple processes.
- Retained messages and Last Will payloads should follow the same topic hierarchy and casing conventions as regular telemetry, since inconsistency here is a common source of "why didn't my new subscriber get the current state" troubleshooting issues.

### Conclusion

QoS level selection and topic design are complementary decisions in MQTT system architecture: QoS determines the delivery guarantee applied independently on the publish and each subscribe hop, while topic hierarchy determines how efficiently and precisely data can be addressed and filtered across a growing IIoT deployment. Effective industrial MQTT architectures assign QoS per data point based on the operational cost of loss or duplication, and design topic hierarchies that mirror the physical/logical plant structure from broad to specific, enabling wildcard-based subscription scoping without embedding data values in topic strings or relying on inconsistent naming conventions.

**Related Topics**

- MQTT Publish-Subscribe Architecture and Broker Model
- Sparkplug B Topic Namespace and Payload Structure
- MQTT Retained Messages and Last Will and Testament
- MQTT 5.0 Shared Subscriptions for Horizontal Consumer Scaling
- MQTT Broker Scalability and Clustering
- Designing ISA-95-Aligned Topic Hierarchies for IIoT
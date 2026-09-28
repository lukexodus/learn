## MQTT and Publish-Subscribe Messaging Patterns


### Overview

MQTT (Message Queuing Telemetry Transport) is a lightweight, publish-subscribe network protocol designed for constrained devices and low-bandwidth, high-latency, or unreliable networks — characteristics common throughout Industrial IoT deployments. Originally developed for monitoring oil pipeline telemetry via satellite links, MQTT has become one of the most widely adopted messaging protocols in IoT and Industry 4.0 contexts, precisely because its design assumptions (constrained devices, unreliable connectivity, many-to-many data distribution) align closely with real-world industrial sensor network conditions. Understanding the publish-subscribe pattern MQTT implements is foundational to designing scalable, decoupled Cyber-Physical Systems data architectures.

### The Publish-Subscribe Pattern

#### Core Concept

Publish-subscribe (pub-sub) is a messaging pattern in which message senders (**publishers**) do not send messages directly to specific receivers; instead, they publish messages to a named channel (a **topic**), and message receivers (**subscribers**) express interest in specific topics, receiving all messages published to those topics without the publisher needing any knowledge of who, or how many, subscribers exist.

This fundamentally differs from **point-to-point** or **request-response** communication patterns (such as traditional Modbus polling), where a sender must know and directly address its specific receiver.

```mermaid
flowchart TD
    A[Publisher: Temperature Sensor] -->|Publishes to topic:<br/>factory/line1/temp| B[MQTT Broker]
    C[Publisher: Vibration Sensor] -->|Publishes to topic:<br/>factory/line1/vibration| B
    B -->|Delivers matching<br/>topic messages| D[Subscriber: Dashboard]
    B -->|Delivers matching<br/>topic messages| E[Subscriber: Historian]
    B -->|Delivers matching<br/>topic messages| F[Subscriber: Alert Engine]
```

#### Decoupling Benefits

Publish-subscribe architecture provides three forms of decoupling that make it particularly well suited to complex, evolving industrial systems:

- **Space decoupling**: Publishers and subscribers do not need to know each other's network location or even existence — a new subscriber can begin receiving data from an existing publisher simply by subscribing to the relevant topic, with no changes required to the publisher.
- **Time decoupling**: Publishers and subscribers do not need to be simultaneously active; a broker can, depending on configuration, retain messages for a subscriber that connects later (see Quality of Service and retained messages below).
- **Synchronization decoupling**: Publishing a message does not block the publisher waiting for a subscriber's response, unlike request-response patterns, allowing publishers to continue their normal operation without being held up by slow or unavailable subscribers.

### The MQTT Broker

At the center of an MQTT architecture is the **broker**, a server responsible for receiving all published messages, filtering them by topic, and routing them to all subscribers interested in that topic. The broker is the single component that both publishers and subscribers connect to, meaning publishers and subscribers never communicate directly with one another.

### MQTT Topic Structure

Topics in MQTT are hierarchical strings using forward slashes as separators, allowing structured organization reflecting the physical or logical hierarchy of an industrial deployment:



```
factory1/line2/machine3/temperature
factory1/line2/machine3/vibration
factory1/line2/machine4/temperature
factory2/line1/machine1/status
```

**Wildcard subscriptions** allow subscribers to receive messages across multiple related topics without subscribing individually to each:

- **Single-level wildcard (`+`)**: Matches exactly one topic level, e.g., `factory1/line2/+/temperature` matches temperature topics for any machine on line 2.
- **Multi-level wildcard (`#`)**: Matches any number of topic levels from that point onward, e.g., `factory1/#` matches every topic under factory1, regardless of depth.

This hierarchical, wildcard-capable topic structure is particularly valuable in industrial contexts, allowing a single subscriber (such as a facility-level dashboard or fog-tier aggregation service) to efficiently receive all relevant data across an entire production line or facility without needing to individually enumerate every specific sensor topic.

### Quality of Service (QoS) Levels

MQTT defines three Quality of Service levels, governing the delivery guarantee between a client (publisher or subscriber) and the broker:

| QoS Level | Guarantee | Characteristics |
| --- | --- | --- |
| **QoS 0 (At most once)** | Fire-and-forget; no acknowledgment | Lowest overhead; possible message loss under network issues; suited to frequent, non-critical telemetry where an occasional lost reading is acceptable |
| **QoS 1 (At least once)** | Acknowledged delivery; message resent if acknowledgment not received | Guarantees delivery but may result in duplicate messages if acknowledgment itself is lost; suited to important data where loss is unacceptable but duplicates can be handled downstream |
| **QoS 2 (Exactly once)** | Four-way handshake ensuring exactly one delivery | Highest overhead and latency; suited to critical commands or billing-relevant data where both loss and duplication are unacceptable |

```mermaid
flowchart LR
    A[QoS 0<br/>Fire and forget] --> D[Lowest overhead,<br/>possible loss]
    B[QoS 1<br/>At least once] --> E[Guaranteed delivery,<br/>possible duplicates]
    C[QoS 2<br/>Exactly once] --> F[Highest overhead,<br/>guaranteed single delivery]
```

[Inference] The appropriate QoS level for a given data stream depends on the specific application's tolerance for loss versus duplication versus latency/overhead, so no single QoS level is universally correct — high-frequency telemetry commonly uses QoS 0 or 1, while critical commands or infrequent, high-value events more often warrant QoS 1 or 2, but the specific choice should reflect the actual consequences of loss or duplication for that particular data stream.

### Key MQTT Features Relevant to Industrial Use

#### Retained Messages

A publisher can mark a message as **retained**, causing the broker to store the most recent retained message on a given topic and immediately deliver it to any new subscriber upon subscription, even if that subscriber connects after the message was originally published. This is particularly useful for status/state topics (e.g., current machine operational state) where a new subscriber needs to know the current state immediately rather than waiting for the next state-change event.

#### Last Will and Testament (LWT)

A client can register a **Last Will and Testament** message with the broker upon connection — a message the broker will automatically publish on the client's behalf if that client disconnects unexpectedly (network failure, device crash) without a clean disconnect. This provides a built-in mechanism for detecting and notifying subscribers about unexpected device disconnection, valuable for industrial monitoring where knowing that a sensor or gateway has gone offline unexpectedly is itself operationally significant information.

#### Persistent Sessions

MQTT supports persistent client sessions, allowing a subscriber's subscription state and, depending on QoS level, undelivered messages to be preserved across a temporary disconnection, so that a device experiencing intermittent connectivity (common in industrial wireless or remote deployments) does not lose its subscription configuration or miss queued messages entirely upon reconnection.

### Sparkplug B: An Industrial MQTT Convention

While MQTT itself defines only the transport and messaging pattern, it does not prescribe a specific payload format or semantic data model, which historically led to inconsistent, incompatible MQTT implementations across different industrial vendors and integrators. **Sparkplug B** is a specification defining a standardized MQTT topic namespace and payload structure specifically for industrial SCADA/IIoT applications, addressing this gap by defining:

- Standardized topic structure conventions distinguishing device birth/death messages, data messages, and command messages
- A defined payload encoding (Google Protocol Buffers-based) for efficient, structured data representation
- Explicit device lifecycle state management (birth certificates announcing a device's data structure upon connection, death certificates upon disconnection) building on and formalizing the Last Will and Testament concept for richer state reporting

Sparkplug B adoption reflects the broader industrial push toward standardized, interoperable data models discussed elsewhere in Industry 4.0 contexts (paralleling OPC UA's role for semantically rich industrial data exchange), specifically addressing the practical challenge that raw MQTT alone leaves substantial room for incompatible vendor-specific implementations.

### MQTT versus Other Industrial Protocols

| Aspect | MQTT | Modbus (polling-based) | OPC UA |
| --- | --- | --- | --- |
| **Communication pattern** | Publish-subscribe | Request-response (master-slave) | Both request-response and publish-subscribe |
| **Typical overhead** | Low (lightweight header) | Low but scales poorly with polled point count | Moderate to higher (rich semantic modeling) |
| **Semantic data modeling** | None natively (requires convention like Sparkplug B) | None (raw registers) | Rich, built-in semantic information modeling |
| **Scalability for many devices** | Strong (broker-mediated many-to-many) | Weaker (polling cycle time grows with device count) | Strong (supports both patterns) |
| **Typical deployment tier** | Edge-to-cloud telemetry, IoT-native architectures | Legacy field-level device communication | Cross-layer, especially supervisory-to-enterprise |

### Example MQTT Architecture in an Industrial Context

```mermaid
flowchart TD
    A[Edge Sensors/PLCs] --> B[Edge Gateway:<br/>Protocol translation to MQTT]
    B -->|Publish: factory1/line2/+/telemetry| C[MQTT Broker<br/>Fog or Cloud Tier]
    C -->|Subscribe: factory1/line2/#| D[Facility Dashboard]
    C -->|Subscribe: factory1/#| E[Historian Ingestion Service]
    C -->|Subscribe: factory1/line2/machine3/vibration| F[Predictive Maintenance<br/>ML Inference Service]
    C -->|Publish command:<br/>factory1/line2/machine3/cmd| G[Actuator/Control Response<br/>if bidirectional architecture]
```

### Key Points

- **Publish-subscribe's core value in industrial contexts is decoupling**: publishers (sensors, edge devices) and subscribers (dashboards, historians, analytics services) can be added, removed, or modified independently without requiring changes to the other side, a significant architectural advantage over tightly coupled point-to-point integrations as system complexity grows.
- **MQTT's lightweight design directly targets constrained-device and unreliable-network conditions** common in industrial and remote IIoT deployments, through features like small message overhead, QoS-based delivery guarantees suited to varying reliability needs, and persistent sessions supporting intermittent connectivity.
- **QoS level selection should be deliberate and data-specific**, not applied uniformly across all topics — matching the delivery guarantee to the actual consequences of message loss or duplication for that specific data stream, since higher QoS levels trade increased overhead and latency for stronger delivery guarantees.
- **Last Will and Testament and retained messages provide built-in mechanisms for connectivity and state awareness** that are particularly valuable in industrial monitoring, addressing the practical need to detect unexpected device disconnection and to give newly connecting subscribers immediate access to current state.
- **Raw MQTT defines transport and messaging pattern but not payload semantics**, which is why industrial-specific conventions like Sparkplug B have emerged to standardize topic structure and payload format specifically for SCADA/IIoT interoperability — organizations adopting MQTT for industrial use should generally adopt such a convention rather than defining an entirely bespoke, potentially incompatible payload scheme.
- MQTT's many-to-many, broker-mediated architecture **scales more favorably for large numbers of devices and consumers** than traditional point-to-point polling protocols like classic Modbus, where polling cycle time grows with the number of polled points, making MQTT particularly well suited to large-scale IIoT sensor deployments.

### Conclusion

MQTT and the publish-subscribe messaging pattern it implements provide a lightweight, decoupled, and scalable communication architecture particularly well suited to Industrial IoT's characteristic combination of constrained devices, unreliable or bandwidth-limited networks, and many-to-many data distribution needs across sensors, edge/fog processing, historians, and analytics services. Understanding MQTT's core mechanisms — the broker-mediated topic model, wildcard subscriptions, Quality of Service levels, retained messages, and Last Will and Testament — alongside industrial-specific conventions like Sparkplug B that add standardized semantic structure, is foundational to designing scalable, maintainable Cyber-Physical Systems data architectures that can evolve as sensor deployments and downstream consumers grow in number and complexity.

**Related Topics**

- Edge computing versus fog computing versus cloud computing
- Data pipelines: ingestion, cleaning, transformation
- OPC UA and industrial semantic data modeling
- SCADA system architecture and communication protocols
- Time-Sensitive Networking for deterministic industrial Ethernet
- Sparkplug B specification and industrial MQTT conventions
- Time-series databases for industrial data
## MQTT and Publish-Subscribe Messaging for IoT Automation


### Overview

MQTT (Message Queuing Telemetry Transport) is a lightweight, broker-based publish-subscribe messaging protocol designed for constrained devices and low-bandwidth, high-latency, or unreliable networks — the dominant protocol choice for connecting industrial automation and robotics telemetry into IoT and cloud infrastructure. This item extends MQTT's brief introduction under lightweight and proprietary middleware alternatives into a full treatment of its protocol mechanics, QoS model, and integration patterns for automation contexts.

### Publish-Subscribe Architecture and the Broker's Role

```mermaid
flowchart TD
    P1[Publisher: Temperature Sensor] -->|publish to topic| B[MQTT Broker]
    P2[Publisher: Motor Status] -->|publish to topic| B
    B -->|forwards matching messages| S1[Subscriber: Dashboard]
    B -->|forwards matching messages| S2[Subscriber: Logging Service]
    B -->|forwards matching messages| S3[Subscriber: Alert System]
```

**Key Points**

- MQTT is fundamentally **broker-mediated**: publishers and subscribers never communicate directly with each other, only with the broker, which is responsible for receiving published messages and forwarding them to every currently subscribed client whose subscription matches the message's topic — this is a structurally different architecture from DDS's brokerless, peer-to-peer discovery model (used by ROS2's default middleware), a distinction worth keeping explicit given how often the two publish-subscribe systems are otherwise compared
- This broker-mediated design means publishers and subscribers are fully decoupled in space (they need not know of each other's existence or network address, only the broker's) and, depending on QoS configuration and broker persistence, in time (a subscriber connecting after a message was published may still receive it if the broker retained it) — a degree of decoupling DDS's direct discovery model does not provide in the same way
- The broker itself becomes a single point of failure and a potential bottleneck: if the broker goes down, no publish-subscribe traffic flows at all, regardless of how healthy individual publishers and subscribers are — this centralization is the direct tradeoff against the simplicity and decoupling benefits, and is the same broker-vs-brokerless tradeoff noted for MQTT relative to DDS/ZeroMQ under lightweight and proprietary middleware alternatives

### Topics and Topic Filtering

**Key Points**

- MQTT topics are hierarchical, slash-delimited strings (e.g., `factory/line1/motor3/temperature`) with no formal registration or schema requirement — any publisher can publish to any topic string, and any subscriber can subscribe to any topic string or pattern, without a central topic registry
- **Wildcard subscriptions**: the single-level wildcard `+` matches exactly one topic level (`factory/+/motor3/temperature` matches `factory/line1/motor3/temperature` and `factory/line2/motor3/temperature`), while the multi-level wildcard `#` matches any number of remaining levels (`factory/line1/#` matches everything under that line) — these wildcards are what allow a single subscriber (e.g., a centralized monitoring dashboard) to receive an entire category of related telemetry without needing to enumerate every specific topic in advance
- Topic naming conventions (consistent hierarchy design, e.g., `site/area/device-type/device-id/measurement`) are a design discipline left entirely to the application, not enforced by the protocol — an inconsistent or poorly planned topic hierarchy across a growing automation deployment is a common practical source of maintenance difficulty as the number of devices and topics scales up [Inference]

### Quality of Service (QoS) Levels

```mermaid
flowchart TD
    A[MQTT QoS Levels] --> B["QoS 0 — At most once"]
    A --> C["QoS 1 — At least once"]
    A --> D["QoS 2 — Exactly once"]
    B --> B1["Fire and forget — no acknowledgment, possible loss"]
    C --> C1["Acknowledged, possible duplicate delivery"]
    D --> D1["Four-way handshake — guaranteed single delivery, highest overhead"]
```

**Key Points**

- **QoS 0 (at most once)**: the message is sent once with no acknowledgment and no retry — it may be lost (e.g., due to a dropped connection at the wrong moment) but incurs the lowest overhead, appropriate for high-frequency telemetry where an occasional lost sample is tolerable and a retransmitted stale value would be no more useful than the loss itself
- **QoS 1 (at least once)**: the receiver acknowledges receipt, and the sender retransmits if no acknowledgment arrives within an expected window — this guarantees delivery but can result in **duplicate delivery** if the acknowledgment itself is lost (the sender retransmits believing the original was lost, when in fact only the acknowledgment was), so QoS 1 subscribers must be prepared to handle duplicate messages idempotently
- **QoS 2 (exactly once)**: uses a four-part handshake between sender and receiver specifically to eliminate both loss and duplication, guaranteeing each message is delivered exactly one time — this comes at the highest protocol overhead and latency cost of the three levels, appropriate only where duplicate or missing messages would cause genuine correctness problems (e.g., a command that must execute exactly once, such as a one-time configuration change) rather than routine telemetry
- Selecting QoS level is a per-message or per-subscription design decision balancing delivery guarantee strength against overhead — using QoS 2 uniformly "to be safe" for high-frequency sensor telemetry where occasional loss is genuinely tolerable wastes bandwidth and adds latency without a corresponding benefit, while using QoS 0 for a safety-critical one-shot command risks a silently lost message with no retry

### Retained Messages and Last Will and Testament (LWT)

**Key Points**

- **Retained messages**: a publisher can mark a message as retained, causing the broker to store it and immediately deliver it to any client that subscribes to that topic afterward, even if the subscription occurs long after the original publish — useful for "current state" topics (e.g., a device's last-known status) where a newly connecting subscriber should immediately learn the current value rather than waiting for the next periodic publish
- **Last Will and Testament (LWT)**: a client can register, at connection time, a message the broker should automatically publish on that client's behalf if the connection is lost ungracefully (rather than via a clean disconnect) — this is MQTT's standardized mechanism for the same heartbeat/liveness-detection principle introduced under distributed computation across onboard processors and CANopen's heartbeat protocol, here implemented as a broker-enforced feature rather than requiring the monitoring party to implement its own timeout-based detection
- LWT is commonly used in automation deployments to publish a device's "offline" status automatically the moment its connection drops unexpectedly, letting monitoring/dashboard subscribers detect device disconnection promptly without needing to separately implement and track their own per-device heartbeat timeout logic

### MQTT in Automation Architectures

```mermaid
flowchart LR
    subgraph Factory["Factory Floor"]
        D1[PLC/Sensor Gateway] -->|MQTT publish| BR[MQTT Broker — local or edge]
    end
    BR -->|bridge / forward| CLOUD[Cloud MQTT Broker or IoT Platform]
    CLOUD --> AN[Analytics / Historian]
    CLOUD --> DASH[Remote Dashboard]
    BR --> LOCAL[Local HMI / Alerting]
```

**Key Points**

- A common automation pattern places an edge/local MQTT broker on the factory floor or robot itself, aggregating telemetry from multiple local devices, with **broker bridging** (a standard MQTT broker feature forwarding messages between two brokers) connecting that local broker to a cloud-based broker or IoT platform for remote monitoring and analytics — this keeps local, latency-sensitive traffic (local HMI, local alerting) served entirely locally even if the cloud connection is temporarily unavailable
- MQTT's design for constrained, potentially unreliable network conditions (small message overhead, session persistence across reconnection, QoS levels tolerant of imperfect connectivity) makes it well suited to bridging automation telemetry into cloud/IoT platforms over cellular or otherwise intermittent connections, distinct from its suitability (or lack thereof) as a primary control-loop transport — MQTT's broker round-trip and TCP-based transport introduce latency generally unsuitable for tight real-time control loops, which is why it is typically layered alongside, not in place of, the deterministic fieldbus/EtherCAT/DDS mechanisms covered elsewhere in this domain for actual control-loop traffic
- **Sparkplug B**: a widely adopted specification defining a standardized MQTT topic namespace and payload structure specifically for industrial/SCADA automation data, addressing MQTT's own lack of a built-in schema by establishing common conventions (device birth/death messages, standardized metric encoding) that improve interoperability across different vendors' MQTT-based industrial equipment — an application-layer standardization effort for MQTT in industrial contexts, conceptually parallel to how CANopen standardizes an application layer atop raw CAN

### MQTT Broker Implementations

**Key Points**

- **Mosquitto**: a widely used, lightweight open-source MQTT broker, common for both edge/local deployments and simple cloud installations
- **EMQX**: a broker designed for higher scalability and clustering, appropriate for larger deployments with many thousands of connected devices or high message throughput requirements beyond what a single Mosquitto instance comfortably handles
- Major cloud IoT platforms (AWS IoT Core, Azure IoT Hub, and similar) provide managed MQTT broker endpoints as part of their broader IoT device management offerings, trading self-hosted broker operational responsibility for platform lock-in and usage-based cost — a decision generally driven by an organization's existing cloud platform commitments and device-fleet management needs beyond the MQTT protocol choice itself [Inference]

### MQTT vs. Other Automation Messaging Approaches

**Example**

| Property | MQTT | DDS (ROS2 default) | AMQP/RabbitMQ |
| --- | --- | --- | --- |
| Architecture | Broker-mediated | Brokerless, peer discovery | Broker-mediated |
| Typical latency | Low-to-moderate, broker round-trip adds overhead | Very low, direct peer-to-peer | Moderate, richer routing adds overhead |
| Delivery guarantees | QoS 0/1/2, configurable per message | Extensive QoS policy set (reliability, durability, history depth) | Strong delivery/durability guarantees, complex routing (exchanges/queues) |
| Typical fit | IoT/cloud telemetry bridging, constrained/intermittent networks | Real-time robotics control-loop and sensor data | Enterprise system integration requiring complex routing and guaranteed delivery |
| Schema/interoperability | None built-in; Sparkplug B adds industrial conventions | Message type defined via `.msg`/IDL | Application-defined message format |

---

**Related Topics**

- Sparkplug B specification details for standardized industrial MQTT payload and topic conventions
- MQTT broker bridging and edge-to-cloud architecture patterns for factory floor telemetry
- QoS level selection tradeoffs for mixed telemetry/command traffic on a shared MQTT deployment
- TLS/mTLS security configuration for MQTT in networked industrial deployments
- Comparison of MQTT to DDS-based ROS2 communication for hybrid robotics/IoT system architectures
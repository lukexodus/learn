## MQTT Publish-Subscribe Architecture and Broker Model


### Overview

MQTT (Message Queuing Telemetry Transport) is a lightweight, publish-subscribe messaging protocol designed for constrained devices and low-bandwidth, high-latency, or unreliable networks — characteristics common in industrial IoT (IIoT) deployments spanning remote field sites, wireless sensor networks, and edge-to-cloud data pipelines. Unlike the request/response model used by protocols such as Modbus or OPC UA Client/Server, MQTT decouples data producers from data consumers entirely through an intermediary broker, enabling many-to-many communication without publishers and subscribers needing direct knowledge of one another.

### Core Architectural Roles

MQTT defines three logical roles:

- **Publisher** — a client that sends (publishes) data to a named channel called a **topic**. Publishers have no knowledge of which, or how many, subscribers exist.
- **Subscriber** — a client that registers interest in one or more topics and receives messages published to those topics.
- **Broker** — the central server that receives all published messages, evaluates active subscriptions, and routes each message to every currently subscribed client. The broker is the sole point of contact for every client; clients never establish direct connections with one another.

```mermaid
graph TD
    subgraph Publishers
        P1[Sensor: Temperature]
        P2[PLC: Production Count]
        P3[Drive: Motor Status]
    end
    BROKER[[MQTT Broker]]
    subgraph Subscribers
        S1[SCADA HMI]
        S2[Historian]
        S3[Cloud Analytics]
        S4[Mobile Dashboard]
    end
    P1 -->|PUBLISH topic: plant/line1/temp| BROKER
    P2 -->|PUBLISH topic: plant/line1/count| BROKER
    P3 -->|PUBLISH topic: plant/line1/motor| BROKER
    BROKER -->|forwards matching topics| S1
    BROKER -->|forwards matching topics| S2
    BROKER -->|forwards matching topics| S3
    BROKER -->|forwards matching topics| S4
```

**Key Points**

- Decoupling is threefold: space (publisher and subscriber need not know each other's network location), time (they need not be connected simultaneously, if persistent sessions or retained messages are used), and synchronization (neither side blocks waiting on the other).
- All MQTT traffic is client-initiated toward the broker; the broker never initiates a connection to a client.
- A single physical device can act as both a publisher and a subscriber simultaneously, on the same or different topics.

### Topic Structure and Wildcards

Topics are hierarchical, UTF-8 strings using `/` as a level separator, functioning similarly to a filesystem path:



```
plant1/line2/press03/temperature
plant1/line2/press03/status
plant1/line2/conveyor01/speed
```

Subscribers can use two wildcard characters to subscribe to multiple topics at once:

- **`+`** — single-level wildcard, matching exactly one topic level. E.g., `plant1/line2/+/temperature` matches `plant1/line2/press03/temperature` and `plant1/line2/oven01/temperature`, but not a deeper or shallower path.
- **`#`** — multi-level wildcard, matching all remaining levels, and only valid as the final character of a subscription. E.g., `plant1/line2/#` matches every topic beneath `plant1/line2/`.

**Key Points**

- Topics are not pre-declared or provisioned on the broker; publishing to a previously unused topic string simply creates it implicitly.
- Because topics are just strings interpreted by convention, topic namespace design (naming hierarchy, consistency across devices) is an application-level concern MQTT itself does not enforce — this is precisely the gap that structured payload/topic conventions like Sparkplug B are designed to close.

### Quality of Service (QoS) Levels

MQTT defines three QoS levels governing the delivery guarantee between a client and the broker (and independently, the broker and each subscriber):

| QoS Level | Guarantee | Mechanism |
| --- | --- | --- |
| QoS 0 | At most once | Fire-and-forget; no acknowledgment, no retransmission |
| QoS 1 | At least once | Sender retransmits until a `PUBACK` is received; duplicates possible |
| QoS 2 | Exactly once | Four-way handshake (`PUBREC`/`PUBREL`/`PUBCOMP`) ensures no duplicates and no loss |

```mermaid
sequenceDiagram
    participant Pub as Publisher
    participant Broker
    participant Sub as Subscriber

    Note over Pub,Broker: QoS 2 handshake
    Pub->>Broker: PUBLISH (QoS 2)
    Broker-->>Pub: PUBREC
    Pub->>Broker: PUBREL
    Broker-->>Pub: PUBCOMP
    Broker->>Sub: PUBLISH (QoS 2)
    Sub-->>Broker: PUBREC
    Broker->>Sub: PUBREL
    Sub-->>Broker: PUBCOMP
```

QoS is negotiated independently on each hop: a publisher may send at QoS 1, while a given subscriber's delivery is capped at the QoS level it requested in its `SUBSCRIBE` — the broker delivers at the lower of the two. [Inference] Because higher QoS levels involve more round trips and broker-side state tracking per in-flight message, QoS 2 is typically reserved for messages where duplication or loss would be operationally significant (e.g., billing-relevant counts, safety-adjacent alarms), while QoS 0 or 1 suffices for high-frequency telemetry where an occasional dropped or duplicated sample is tolerable.

### Session Persistence and Clean Start

Each client connects with a **Client ID** and specifies session behavior:

- A **persistent session** causes the broker to retain the client's subscriptions and any undelivered QoS 1/2 messages across disconnections, so a reconnecting client resumes receiving missed messages.
- A **clean session** (MQTT 3.1.1) or `Clean Start` with **Session Expiry Interval = 0** (MQTT 5.0) discards all session state on disconnect, so the client starts fresh on reconnection.

This persistence model is what allows MQTT to tolerate the intermittent connectivity common in IIoT edge scenarios (cellular backhaul, satellite links) without silently losing data during a brief disconnection window.

### Retained Messages

A publisher can mark a message as **retained**, instructing the broker to store the last retained message on that topic and immediately deliver it to any client that subscribes afterward — even if the message was published before the subscriber connected. This is the primary mechanism for giving new subscribers immediate access to the *current state* of a topic (e.g., a device's last-known status) rather than only future updates.

**Example**



```
Publisher publishes (retained=true):
  topic: plant1/line2/press03/status
  payload: "RUNNING"

[Time passes; a new HMI client connects and subscribes to plant1/line2/press03/status]

Broker immediately delivers the retained message:
  topic: plant1/line2/press03/status
  payload: "RUNNING"
```

### Last Will and Testament (LWT)

At connection time, a client can register a **Last Will and Testament** — a topic and payload the broker will automatically publish on behalf of that client if it disconnects ungracefully (network failure, power loss) without sending a proper `DISCONNECT`. This is the standard MQTT mechanism for detecting and communicating device-offline conditions to other subscribed systems without requiring explicit heartbeat polling.

```mermaid
sequenceDiagram
    participant Dev as Field Device
    participant Broker
    participant Mon as Monitoring System

    Dev->>Broker: CONNECT (Will Topic: devices/dev01/status, Will Payload: OFFLINE)
    Broker-->>Dev: CONNACK
    Dev->>Broker: PUBLISH (devices/dev01/status = ONLINE, retained)
    Mon->>Broker: SUBSCRIBE devices/dev01/status
    Note over Dev,Broker: Network failure - no DISCONNECT sent
    Broker->>Broker: Detects abnormal disconnect (keep-alive timeout)
    Broker->>Mon: PUBLISH (devices/dev01/status = OFFLINE) - the Will message
```

### Transport and Connection Characteristics

- MQTT runs over TCP by default (port 1883 unencrypted, port 8883 with TLS), providing MQTT with TCP's ordered, reliable byte-stream delivery as a foundation beneath its own QoS layer.
- The protocol's binary packet format is intentionally compact — a minimal fixed header is 2 bytes — which, combined with small variable headers and no built-in schema overhead, makes it well suited to constrained devices and bandwidth-limited links, in contrast to more verbose text-based protocols.
- A configurable **Keep Alive** interval requires clients to send a `PINGREQ` if no other traffic has occurred within that window, allowing the broker to detect unresponsive clients and trigger their Last Will.

### The Broker as a Single Point of Architecture

Because every client connects only to the broker, the broker becomes the architectural center of an MQTT deployment:

```mermaid
graph TB
    subgraph "Edge / Plant Floor"
        E1[Edge Gateway]
        E2[PLC with MQTT Client]
    end
    BROKER1[[Local/Edge MQTT Broker]]
    BROKER2[[Cloud MQTT Broker]]
    subgraph "Enterprise / Cloud"
        C1[Cloud Historian]
        C2[Analytics Platform]
    end
    E1 --> BROKER1
    E2 --> BROKER1
    BROKER1 -->|Bridge Connection| BROKER2
    BROKER2 --> C1
    BROKER2 --> C2
```

**Key Points**

- **Broker bridging** allows two brokers to exchange selected topics between them, a common pattern for connecting an on-premises edge broker to a cloud-hosted broker without exposing every field device directly to the internet.
- Because the broker is a single logical hub, production deployments typically require broker clustering or high-availability configurations to avoid the broker itself becoming a single point of failure — MQTT itself does not standardize clustering; this is an implementation-specific capability of the broker software chosen (e.g., HiveMQ, EMQX, Mosquitto with bridging, cloud-managed brokers such as AWS IoT Core).
- The broker performs no interpretation of payload content by default — payloads are opaque bytes to the broker, which is precisely why the industrial-messaging community layered structured, self-describing payload and topic-naming conventions such as Sparkplug B on top of raw MQTT, rather than relying on ad hoc, per-project topic and payload conventions.

### MQTT Versions

- **MQTT 3.1.1** — the long-established, widely implemented version, ratified as an OASIS standard and ISO/IEC 20922.
- **MQTT 5.0** — adds richer features including reason codes on acknowledgments, user properties (arbitrary key-value metadata on any packet), shared subscriptions (load-balancing messages across multiple subscriber instances), topic aliases (reducing overhead for repeated topic strings), and per-session expiry intervals distinct from a binary clean/persistent flag.

[Inference] Sparkplug B, as an MQTT payload/topic specification, was originally defined against MQTT 3.1.1 semantics; the extent to which MQTT 5.0-specific features are leveraged by a given Sparkplug B implementation is implementation-dependent and worth verifying against current Sparkplug specification documentation rather than assumed.

### Conclusion

MQTT's publish-subscribe architecture, centered on an intermediary broker, decouples data producers and consumers in space, time, and synchronization, using hierarchical topics, configurable Quality of Service levels, and mechanisms such as retained messages and Last Will and Testament to support the intermittent, resource-constrained connectivity typical of industrial IoT environments. Its lightweight binary framing and broker-centric model make it a natural transport layer for edge-to-cloud telemetry, but the protocol's payload-agnostic design leaves data structure, topic naming conventions, and state-versus-telemetry semantics entirely to the application layer — the specific problem addressed by structured specifications such as Sparkplug B.

**Related Topics**

- Sparkplug B Payload and Topic Namespace Specification
- MQTT Quality of Service Deep Dive: QoS 0/1/2 Handshakes
- MQTT Broker High Availability and Clustering Strategies
- MQTT Security: TLS, Authentication, and Access Control Lists
- MQTT 5.0 New Features: Shared Subscriptions and Topic Aliases
- Broker Bridging for Edge-to-Cloud IIoT Architectures
- Comparison of MQTT with AMQP and OPC UA PubSub
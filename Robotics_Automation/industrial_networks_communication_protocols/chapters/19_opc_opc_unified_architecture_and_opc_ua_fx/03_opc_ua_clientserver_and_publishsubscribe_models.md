## OPC UA Client-Server and Publish-Subscribe Models


### Overview

OPC UA defines two distinct communication paradigms for exchanging data between servers and clients (or, in the publish-subscribe case, between publishers and subscribers): the original **Client-Server model**, providing request/response and subscription-based interaction against a single server's information model, and the later-added **Publish-Subscribe (PubSub) model**, enabling one-to-many, broker-based or broker-less data distribution better suited to certain real-time, multicast, and large-scale IoT/edge deployment scenarios. Both models operate over the same underlying OPC UA information model (Nodes, References, Address Space) described elsewhere in this domain, meaning the choice between them is a transport/communication-pattern decision rather than a difference in how the underlying data is structured or semantically represented.

### Key Points

- **Client-Server**: The original OPC UA communication model, providing request/response services (Browse, Read, Write, Call) and subscription-based MonitoredItem notifications between exactly one client and one server per session.
- **Publish-Subscribe (PubSub)**: Added to OPC UA to support one-to-many and many-to-many data distribution patterns, decoupling data producers (Publishers) from data consumers (Subscribers) without requiring a direct session between every publisher-subscriber pair.
- **Same underlying information model**: Both communication models expose and consume data structured according to OPC UA's standard Node-based information model; PubSub does not introduce a separate or incompatible data representation.
- **Complementary, not mutually exclusive**: A given OPC UA server/device commonly supports both models simultaneously, using Client-Server for on-demand browsing/configuration/historical queries and PubSub for efficient, scalable real-time data distribution — the two are frequently used together within the same deployment rather than being an either/or architectural choice.
- **Transport flexibility**: PubSub supports multiple underlying transport mechanisms, including UDP multicast and broker-based protocols such as MQTT and AMQP, giving architects flexibility in matching the transport to the deployment's networking and scalability requirements.

### Client-Server Model

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as OPC UA Server (svg_diagram)
    C->>S: Establish Secure Channel + Session
    C->>S: Browse (discover address space structure)
    S-->>C: Node references returned
    C->>S: Read (request current values)
    S-->>C: Values + quality + timestamp
    C->>S: CreateMonitoredItems (subscribe to value changes)
    S-->>C: Notification (value changed)
    S-->>C: Notification (value changed)
    C->>S: Call (invoke a Method)
    S-->>C: Method result
```

The Client-Server model is built around a **Session** established between exactly one client and one server, secured via a negotiated **Secure Channel**, over which the client invokes standardized **Services** defined by the OPC UA specification:

- **Discovery Services**: Allow a client to find available OPC UA servers on a network and retrieve their basic connection endpoint information.
- **Browse/BrowseNext Services**: Allow a client to navigate the server's Address Space by following References outward from a given starting node, without needing prior knowledge of the address space structure.
- **Read/Write Services**: Allow a client to retrieve or set the current value of one or more Variable nodes in a single request, supporting efficient batched access.
- **Subscription and MonitoredItem Services**: Allow a client to register interest in specific nodes (data changes) or events, with the server then pushing asynchronous notifications to the client as changes occur, rather than requiring the client to continuously poll.
- **Call Service**: Allows a client to invoke a Method node defined in the server's address space, passing input arguments and receiving output results, analogous to a remote procedure call scoped to the server's information model.
- **HistoryRead Service**: Provides access to historical data (the OPC UA equivalent of OPC Classic's HDA functionality), unified within the same service framework as real-time access rather than requiring a separate specification/interface as OPC Classic did.

This model is well suited to interactive, on-demand access patterns — an engineering workstation browsing a server's structure, an HMI subscribing to a specific set of display points, or a client invoking a configuration method — where a direct, stateful session between exactly one client and one server is the natural fit.

### Publish-Subscribe (PubSub) Model

```mermaid
flowchart TD
    A["Publisher (Field Device / Controller)"] -->|"DataSetMessage"| B["Message Bus / Network"]
    B --> C["Subscriber 1 (svg_diagram)"]
    B --> D["Subscriber 2"]
    B --> E["Subscriber 3"]
```

The PubSub model decouples data producers from data consumers: a **Publisher** periodically or event-triggered publishes structured **DataSetMessages** containing selected data from its information model onto a shared communication medium, without needing to know which, if any, Subscribers exist or maintain a direct session with each of them; **Subscribers** independently receive and process the messages relevant to them, based on the messaging system's addressing/topic mechanism.

**Core Concepts**:

- **Published DataSet**: A named, structured collection of data values (drawn from the publisher's underlying OPC UA information model) selected for periodic or triggered publication.
- **DataSetMessage**: The actual message format carrying a Published DataSet's current values, transmitted according to a configured publishing interval or triggering condition.
- **DataSetWriter / DataSetReader**: Configuration entities on the publisher and subscriber sides respectively, defining how a Published DataSet is encoded into messages (Writer) and how incoming messages are decoded and mapped back into the subscriber's own local representation (Reader).
- **Message Encoding**: PubSub messages can be encoded using **UADP (OPC UA Binary Protocol)** for compact, efficient binary encoding suited to bandwidth- or latency-sensitive scenarios, or **JSON** for greater interoperability with web-based and loosely-coupled systems, giving architects an encoding choice matched to their deployment's constraints.

### PubSub Transport Options

PubSub is transport-agnostic at the conceptual level, supporting multiple underlying network transport mechanisms:

| Transport | Characteristics | Typical Use Case |
| --- | --- | --- |
| UDP Multicast | Broker-less, low-latency, one-to-many delivery on a local network segment | Real-time field-level data distribution, TSN-integrated deployments |
| MQTT | Broker-based, lightweight publish-subscribe messaging, widely used in IoT | Cloud/edge integration, IT-facing data distribution, constrained devices |
| AMQP | Broker-based, feature-rich messaging with additional reliability/transaction guarantees | Enterprise messaging integration scenarios requiring more robust delivery guarantees |

**Broker-less (UDP Multicast)**: Publishers send DataSetMessages directly onto the network via multicast, with any interested subscriber able to receive them without an intermediary broker component — well suited to low-latency, local, real-time field-level scenarios, and notably relevant to **OPC UA over TSN**, where UDP-multicast-based PubSub combined with Time-Sensitive Networking's deterministic scheduling can achieve real-time, deterministic data distribution directly at the field/control level, positioning OPC UA PubSub as a candidate transport for the Field Level Communication (FLC) initiative discussed elsewhere in this domain.

**Broker-based (MQTT/AMQP)**: Publishers send messages to a central broker, which then distributes them to subscribers that have registered interest in relevant topics — well suited to less latency-critical, more loosely-coupled scenarios such as cloud connectivity, enterprise IT integration, or deployments with many geographically dispersed or intermittently-connected subscribers where a broker's store-and-forward and topic-routing capabilities provide practical value.

```mermaid
flowchart TD
    A["PubSub Transport Choice"] --> B{"Latency/Determinism Priority?"}
    B -->|"High - real-time field level"| C["UDP Multicast (broker-less)"]
    B -->|"Lower - IT/cloud integration"| D{"Existing Messaging Infrastructure?"}
    D -->|"IoT/lightweight"| E["MQTT"]
    D -->|"Enterprise messaging"| F["AMQP"]
```

### Comparing Client-Server and PubSub

| Aspect | Client-Server | Publish-Subscribe |
| --- | --- | --- |
| Communication pattern | One client, one server, direct session | One (or more) publishers, many subscribers, decoupled |
| Session state | Stateful session required | Stateless from the publisher's perspective; no session per subscriber |
| Best suited for | Interactive browsing, configuration, on-demand queries, ad-hoc data access | Scalable real-time data distribution, many-to-many scenarios, IoT/edge/cloud integration |
| Scalability to many consumers | Each client requires its own session/subscription with the server | Publisher unaffected by number of subscribers (particularly with broker-less multicast) |
| Typical latency characteristic | Request/response round-trip, or subscription notification latency | Can achieve very low latency (UDP multicast) or higher latency (broker-based), transport-dependent |
| Historical data access | Native via HistoryRead service | Not a native PubSub concept; typically still accessed via Client-Server |
| Method invocation | Native via Call service | Not a native PubSub concept; typically still accessed via Client-Server |

### Complementary Use in Practice

Because Client-Server provides capabilities (browsing, historical data access, method invocation) that PubSub's broadcast-oriented model does not natively address, and PubSub provides scalability and real-time distribution characteristics that Client-Server's per-session model does not efficiently achieve at scale, production OPC UA deployments commonly use both models together against the same underlying server/device:

```mermaid
flowchart TD
    A["OPC UA Server / Device"] --> B["Client-Server Interface"]
    A --> C["PubSub Interface"]
    B --> D["Engineering Workstation - browsing, configuration"]
    B --> E["Historian Client - HistoryRead queries"]
    C --> F["Real-time Dashboard - subscribed via broker"]
    C --> G["Edge Analytics Node - UDP multicast subscriber"]
    C --> H["Cloud Integration Gateway - MQTT subscriber"]
```

A typical pattern: an engineer uses a Client-Server session to browse and configure a device's address space and occasionally query historical data, while the same device simultaneously publishes real-time process values via PubSub to multiple downstream consumers (a local SCADA system, an edge analytics platform, and a cloud-based monitoring dashboard) without needing to establish and maintain a separate Client-Server session for each of those consumers.

### Relevance to OPC UA FX and Field-Level Communication

The PubSub model, particularly its UDP-multicast, broker-less transport option, is architecturally significant to **OPC UA FX (Field eXchange)** and broader Field Level Communication initiatives aiming to extend OPC UA's reach down to real-time field-level device-to-device and controller-to-device communication, an area historically served by protocol-specific real-time fieldbuses rather than a general-purpose information-modeling framework like OPC UA. By combining PubSub's decoupled, scalable messaging model with Time-Sensitive Networking's deterministic scheduling and synchronization mechanisms, OPC UA aims to provide a standardized, vendor-neutral real-time communication option at the field level, built on the same unified information model already used for higher-level Client-Server data access — reducing the semantic and integration gap between field-level real-time control data and enterprise-level supervisory/analytics data that has historically required separate protocol stacks and gateway translation to bridge.

### Example: Simplified PubSub Configuration

```text
Publisher (Field Controller):
  Published DataSet: "Line3_ProcessValues"
    - Line3.Tank1.Level
    - Line3.Tank1.Temperature
    - Line3.Pump1.Speed
  Publishing Interval: 100 ms
  Message Encoding: UADP (binary)
  Transport: UDP Multicast, Group 239.192.x.x

Subscriber A (SCADA System):
  DataSetReader: subscribes to "Line3_ProcessValues"
  Maps incoming values to local SCADA tags

Subscriber B (Edge Analytics Node):
  DataSetReader: subscribes to "Line3_ProcessValues"
  Feeds values into local anomaly detection model

Subscriber C (Cloud Gateway):
  DataSetReader: subscribes via MQTT broker (separate DataSetWriter 
  instance on the publisher configured for MQTT/JSON transport, 
  bridging to cloud-facing infrastructure)
```

[Inference] This configuration is illustrative of the general PubSub configuration pattern; actual publishing intervals, encoding choices, and transport selection depend on the specific deployment's latency, bandwidth, and infrastructure requirements, and should be validated against the target OPC UA stack vendor's implementation and the broader network architecture's capabilities.

### Conclusion

OPC UA's Client-Server and Publish-Subscribe models provide complementary communication patterns built on the same underlying unified information model: Client-Server offers stateful, session-based interactive access well suited to browsing, configuration, historical queries, and method invocation, while Publish-Subscribe offers decoupled, scalable, transport-flexible data distribution well suited to real-time, many-to-many, and IoT/edge/cloud integration scenarios. Rather than representing competing architectural choices, the two models are commonly deployed together against the same OPC UA server or device, with PubSub's broker-less UDP multicast transport option in particular positioning OPC UA as a credible real-time field-level communication candidate when combined with Time-Sensitive Networking, extending OPC UA's unified information model all the way from field-level control data through to enterprise and cloud-level analytics.

**Related Topics**

- OPC UA Information Modeling and the Node/Reference address space
- OPC UA over TSN and real-time deterministic PubSub transport
- OPC UA FX (Field eXchange) field-level communication architecture
- MQTT and AMQP broker-based messaging fundamentals
- OPC UA security model applied to Client-Server sessions and PubSub messages
- UADP binary encoding versus JSON encoding trade-offs in PubSub
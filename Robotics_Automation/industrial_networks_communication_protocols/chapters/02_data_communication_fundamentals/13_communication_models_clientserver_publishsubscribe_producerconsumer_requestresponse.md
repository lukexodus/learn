## Communication Models (Client-Server, Publish-Subscribe, Producer-Consumer, Request-Response)


### Overview

A **communication model** defines the logical pattern by which applications exchange data: who initiates a transfer, how the data is addressed, how many parties participate, and whether the exchange is coupled in time. Communication models sit at the **application level** (above the media access and transport mechanisms) and shape the traffic profile, latency behavior, scalability, and fault tolerance of an industrial system.

Four models dominate industrial networks:

- **Client-Server**: a role-based architecture in which clients consume services offered by servers.
- **Request-Response**: a message-exchange pattern in which every request triggers a correlated reply.
- **Publish-Subscribe**: a decoupled, topic- or identifier-based distribution pattern in which publishers emit data without knowing the receivers.
- **Producer-Consumer**: an identifier-based distribution model, closely related to publish-subscribe, widely used in fieldbus and CIP-based protocols.

These are not mutually exclusive. Client-server describes *roles*, while request-response describes a *message pattern* that client-server systems typically use. Publish-subscribe and producer-consumer describe *data distribution semantics*. A single protocol (for example, EtherNet/IP with CIP) often uses several models at once: request-response for configuration and producer-consumer for cyclic I/O.

**Key Points**

- Communication models describe application-level interaction semantics, not medium arbitration.
- Choose a model based on data flow pattern (one-to-one vs. one-to-many), timing needs (cyclic vs. event-driven vs. on-demand), and coupling tolerance.
- Request-response is pull-based; publish-subscribe and producer-consumer are push-based.
- Coupling can be considered along three axes: **space** (do parties know each other's address?), **time** (must both be online simultaneously?), and **synchronization** (does the sender block waiting?).
- Most industrial protocols combine models: acyclic, configuration-oriented traffic uses request-response, while cyclic process data uses producer-consumer or publish-subscribe.

### Key Terminology

| Term | Definition |
| --- | --- |
| Client | A node that initiates requests for a service or data |
| Server | A node that listens for requests and provides services or data |
| Request / Response | A paired message exchange where the reply is correlated with the request |
| Publisher / Subscriber | Sender and receiver in a publish-subscribe pattern |
| Producer / Consumer | Data source and data sink in a producer-consumer pattern |
| Topic | A named channel or subject used to route published messages |
| Broker | An intermediary that receives published messages and forwards them to subscribers |
| Connection | A configured association between endpoints, possibly with timeouts and monitoring |
| Implicit messaging | Cyclic, connection-based exchange whose meaning is defined by the connection (no per-message protocol overhead) |
| Explicit messaging | Self-describing messages carrying service codes and addressing (request-response style) |
| Polling | Repeated requests issued by a client to detect changes |
| QoS | Quality of Service; delivery guarantees such as at-most-once or at-least-once |
| Coupling | The degree to which communicating parties depend on each other's identity, availability, or timing |

### Overview Map of the Models

```mermaid
flowchart TD
    A[Communication Models] --> B[Role-based]
    A --> C[Message Pattern]
    A --> D[Data Distribution]
    B --> B1[Client-Server]
    C --> C1[Request-Response]
    D --> D1[Publish-Subscribe]
    D --> D2[Producer-Consumer]
    B1 -. typically uses .-> C1
    D1 -. related to .-> D2
```

### Client-Server

#### Description

In the **client-server** model, communication is organized around two roles. A **server** exposes a set of services, data objects, or resources and waits passively. A **client** initiates a connection or message to invoke a service or access data. The server does not spontaneously send data to clients (unless the protocol adds a notification mechanism).

The model is asymmetric: roles define who may initiate. A single device can act as a server for some peers and a client for others (for example, a PLC that serves data to a SCADA system while acting as a client to a remote I/O gateway).

```mermaid
flowchart LR
    C1[Client A<br/>SCADA] -->|request| S[Server<br/>PLC]
    C2[Client B<br/>HMI] -->|request| S
    C3[Client C<br/>Historian] -->|request| S
    S -->|response| C1
    S -->|response| C2
    S -->|response| C3
```

#### Characteristics

- **Initiation**: always by the client.
- **Addressing**: the client must know the server's address (IP address and port, node ID, or network path).
- **State**: servers may be **stateless** (each request is self-contained, as in Modbus TCP) or **stateful** (sessions maintain context, as in OPC UA sessions and subscriptions).
- **Concurrency**: servers typically handle multiple clients; the number of concurrent sessions or connections is bounded by device resources. [Limits vary by device and vendor; check specifications.]
- **Discovery**: clients locate servers through static configuration, discovery services (for example, OPC UA discovery, DNS), or engineering tools.

#### Server Capacity Consideration

If $C$ clients each issue requests at rate $f_c$ (requests per second) and the server takes mean service time $t_s$ per request, the server utilization is approximately:

$$\rho = t_s \cdot \sum_{c=1}^{C} f_c$$

When $\rho$ approaches 1, queuing delay grows sharply and response times become unpredictable. This is why the number of clients polling a constrained device (such as a small PLC or a smart instrument) must be controlled.

#### Advantages

- Simple, well-understood, and widely supported.
- Centralized data ownership at the server; access control and auditing are straightforward.
- Clear security boundary: the server can authenticate and authorize each client.
- Easy diagnostics because each transaction is explicit.

#### Disadvantages

- Clients must poll to detect changes, wasting bandwidth and adding latency (unless the protocol supports event notification).
- The server is a scalability bottleneck and single point of failure unless redundancy is provided.
- Polling load grows with the number of clients and monitored items.
- Tight space coupling: clients need the server's address.

#### Industrial Implementations

| Protocol | Server Role | Client Role |
| --- | --- | --- |
| Modbus TCP | Modbus server (formerly "slave") on TCP port 502 | Modbus client (formerly "master") |
| OPC UA | OPC UA server exposing an address space | OPC UA client browsing, reading, writing, subscribing |
| EtherNet/IP (explicit messaging) | Target device | Originator / scanner |
| PROFINET (acyclic record data) | IO Device | IO Controller / Supervisor |
| Ethernet-based HTTP/REST interfaces | Web server on the device | Browser, script, or higher-level system |
| S7 communication, MELSEC/SLMP, FINS | PLC | HMI, engineering tool, or SCADA |

**Example**

A SCADA client reads two holding registers from a Modbus TCP server at 192.168.1.10:

```plaintext
Client -> Server (TCP port 502):
  MBAP header: [Transaction ID 0x0001][Protocol ID 0x0000][Length 0x0006][Unit ID 0x01]
  PDU:         [Function 0x03][Start Addr 0x0000][Quantity 0x0002]

Server -> Client:
  MBAP header: [0x0001][0x0000][Length 0x0007][0x01]
  PDU:         [0x03][Byte Count 0x04][Reg0 Hi][Reg0 Lo][Reg1 Hi][Reg1 Lo]
```

The **Transaction ID** in the header lets the client match each response to its request (a request-response correlation mechanism).

### Request-Response

#### Description

**Request-response** is a message-exchange pattern: a requester sends a message and expects exactly one correlated reply. It is the mechanism by which most client-server interactions are carried out, but it is a distinct concept: client-server describes *who plays which role*, while request-response describes *how messages are paired*.

Request-response can be **synchronous** (the requester blocks until the reply arrives or a timeout expires) or **asynchronous** (the requester continues and handles the reply through a callback or by matching a transaction identifier).

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Request (ID = 42)
    Note over S: Process request
    S-->>C: Response (ID = 42)
    Note over C: Match on ID, then continue
    C->>S: Request (ID = 43)
    Note over C,S: No response before timeout
    C->>S: Retry Request (ID = 43)
    S-->>C: Response (ID = 43)
```

#### Key Design Elements

- **Correlation**: a transaction ID, sequence number, or invoke ID ties each response to its request.
- **Timeouts and retries**: the requester defines a response timeout; after expiry it may retry, abort, or raise an alarm. Retries create the risk of **duplicate execution** for non-idempotent operations.
- **Idempotency**: reading a register is idempotent (repeating it is safe); "increment counter" or "start motor" may not be. Protocol and application design should handle duplicates (for example, via sequence numbers or explicit state commands rather than toggles).
- **Error handling**: the response can carry a success or exception status (for example, Modbus exception codes, CIP general status codes, OPC UA status codes).
- **Blocking vs. non-blocking**: blocking calls simplify code but can stall control tasks; industrial controllers often use asynchronous function blocks with `Execute/Done/Busy/Error` handshakes.

#### Round-Trip Time

The end-to-end response time for a request-response transaction can be decomposed as:

$$T_{RTT} = t_{tx,req} + t_{prop} + t_{proc} + t_{tx,resp} + t_{prop}$$

where $t_{tx,req}$ and $t_{tx,resp}$ are transmission times of the request and response, $t_{prop}$ is one-way propagation and queuing delay, and $t_{proc}$ is server processing time. In a polling architecture with $N$ sequential requests, the scan time for one full data refresh is approximately:

$$T_{scan} \approx N \cdot T_{RTT}$$

unless requests are pipelined (for example, by issuing multiple outstanding Modbus TCP transactions, which the MBAP transaction ID permits; device support varies).

#### Polling vs. Event-Driven Retrieval

| Aspect | Polling via Request-Response | Event-Driven (Subscribe/Notify) |
| --- | --- | --- |
| Traffic | Constant, regardless of change | Only on change or at set intervals |
| Latency to detect change | Up to one polling period | Near immediate |
| Server load | Scales with poll rate and clients | Scales with change rate |
| Complexity | Low | Higher (session or subscription state) |

#### Advantages

- Straightforward semantics and easy debugging (one request, one response).
- Built-in confirmation of delivery and execution result.
- Naturally suited to configuration, diagnostics, parameter access, and commands.
- Backward-compatible with legacy devices and simple stacks.

#### Disadvantages

- Wasted traffic when polling unchanged data.
- Latency bounded by the polling interval for change detection.
- Poor scalability for one-to-many distribution (each consumer needs its own request).
- Blocking implementations can stall real-time tasks.

**Example**

Reading a device parameter from an EtherNet/IP device using explicit messaging (Get_Attribute_Single service):

```plaintext
Originator -> Target:  Service 0x0E (Get_Attribute_Single)
                       Path: Class 0x01 (Identity), Instance 0x01, Attribute 0x07 (Product Name)
Target -> Originator:  Service 0x8E (reply), General Status 0x00 (success), Data: "Device-XYZ"
```

The reply service code is the request service code with the high bit set (0x0E becomes 0x8E), a CIP convention for correlating replies.

### Publish-Subscribe

#### Description

In **publish-subscribe** (pub-sub), **publishers** emit messages classified by topic (or content) without specifying receivers. **Subscribers** register interest in topics and receive matching messages. The model **decouples** senders and receivers, so neither needs to know the other's address, identity, or, in brokered systems, even that the other is online.

There are two architectural styles:

- **Brokered pub-sub**: a central or clustered **broker** receives all published messages and routes them to subscribers (MQTT, AMQP, OPC UA PubSub over a broker).
- **Brokerless pub-sub**: publishers send directly to multicast groups or to subscribers using a shared data space (OPC UA PubSub over UDP multicast, DDS/RTPS).

```mermaid
flowchart LR
    P1[Publisher 1<br/>Temp Sensor] -->|topic: plant/line1/temp| B{{Broker}}
    P2[Publisher 2<br/>Pressure Sensor] -->|topic: plant/line1/pressure| B
    B -->|plant/line1/temp| S1[Subscriber 1<br/>SCADA]
    B -->|plant/line1/#| S2[Subscriber 2<br/>Historian]
    B -->|plant/line1/pressure| S3[Subscriber 3<br/>Alarm Server]
```

#### Decoupling Dimensions

| Dimension | Meaning in Pub-Sub |
| --- | --- |
| Space | Publishers and subscribers do not know each other's addresses |
| Time | Both parties need not be online simultaneously (with broker persistence, retained messages, or durable subscriptions) |
| Synchronization | Publishing does not block waiting for subscribers to process the message |

Brokerless multicast systems provide space and synchronization decoupling but usually not time decoupling, since late joiners miss earlier samples unless the protocol offers durability (DDS supports durability QoS).

#### Topic Filtering

Subscribers select messages using:

- **Topic-based** filtering: match on a hierarchical topic string (for example, `plant/line1/temp`).
- **Content-based** filtering: match on message content or attributes (supported in some systems such as DDS content-filtered topics or AMQP filters).
- **Type-based** filtering: match on data type or schema.

In MQTT, topics are hierarchical strings with wildcards: `+` matches a single level and `#` matches all remaining levels.

```plaintext
plant/line1/temp        matched by:  plant/line1/temp
                                     plant/+/temp
                                     plant/line1/#
                                     #
```

#### MQTT Quality of Service

MQTT defines three QoS levels for delivery between a client and the broker (each hop is independent):

| QoS | Guarantee | Mechanism |
| --- | --- | --- |
| 0 | At most once | Fire-and-forget; no acknowledgment |
| 1 | At least once | PUBACK acknowledgment; duplicates possible |
| 2 | Exactly once | Four-part handshake (PUBREC, PUBREL, PUBCOMP); highest overhead |

Additional MQTT features relevant to industrial systems include **retained messages** (the broker stores the last message per topic and delivers it to new subscribers), **Last Will and Testament** (the broker publishes a predefined message if a client disconnects ungracefully), and **persistent sessions** (the broker queues QoS 1 and 2 messages for offline clients). The **Sparkplug B** specification builds an industrial semantic layer (birth/death certificates, metric definitions, state management) on top of MQTT. [Verify current Sparkplug specification version and feature set for the deployment.]

#### OPC UA PubSub

OPC UA Part 14 defines a pub-sub mechanism alongside the classic client-server model. Key concepts include **PublishedDataSets**, **DataSetWriters**, **WriterGroups**, **ReaderGroups**, and **DataSetReaders**. Transport mappings include UDP multicast/unicast (brokerless, low latency; UADP encoding) and MQTT or AMQP (brokered; JSON or UADP encoding). It is a core part of OPC UA over TSN designs for deterministic delivery.

#### DDS

The **Data Distribution Service** (OMG standard) provides a data-centric pub-sub middleware with the **RTPS** wire protocol. It offers a rich set of **QoS policies** (reliability, durability, deadline, liveliness, history, latency budget) and automatic discovery, without a central broker. It is used in some industrial automation, robotics (ROS 2 is built on it), and energy applications.

#### Advantages

- Efficient one-to-many distribution; adding subscribers does not increase publisher load (multicast or broker fan-out).
- Loose coupling improves scalability and system evolution.
- Naturally supports event-driven and report-by-exception architectures.
- Well suited to IIoT, cloud connectivity, and edge-to-enterprise data flow.

#### Disadvantages

- Brokered systems introduce a **central dependency** (mitigated by clustering) and additional latency.
- Delivery semantics are more complex (QoS levels, ordering, duplicates, late joiners).
- Debugging is harder because senders and receivers are indirectly related.
- Security requires per-topic authentication and authorization policies.
- Standard MQTT provides no built-in data model; interoperability needs a convention (such as Sparkplug B or OPC UA information models).
- Determinism is limited unless combined with a deterministic transport (TSN, dedicated network).

**Example**

An MQTT publisher (edge gateway) reports a temperature change:

```plaintext
PUBLISH
  Topic:   plant/line1/oven3/temperature
  QoS:     1
  Retain:  true
  Payload: {"value": 187.4, "unit": "degC", "ts": "2025-01-15T09:30:00Z"}

Subscribers using plant/line1/+/temperature or plant/line1/# receive it.
A new subscriber joining later immediately receives the retained value.
```

### Producer-Consumer

#### Description

In **producer-consumer**, a data source (the **producer**) transmits data tagged with an **identifier** (a connection ID, message ID, or tag) rather than a destination address. Any node configured to accept that identifier (a **consumer**) receives and uses the data. One transmission can serve many consumers simultaneously, and all consumers see the same sample at effectively the same time.

Producer-consumer is closely related to publish-subscribe, and the terms overlap in practice. The distinctions commonly drawn in industrial contexts are:

| Aspect | Producer-Consumer | Publish-Subscribe |
| --- | --- | --- |
| Typical domain | Control-level fieldbus (CIP, CAN, FOUNDATION Fieldbus) | IT/OT convergence, IIoT, middleware |
| Binding | Configured connections with fixed identifiers and update rates | Dynamic topic subscriptions |
| Intermediary | Usually none (multicast/broadcast on the network) | Often a broker (though brokerless exists) |
| Timing | Cyclic, deterministic, with connection timeouts | Event-driven or periodic, with QoS |
| Data semantics | Defined by connection/assembly configuration | Defined by topic and message schema |

[These distinctions reflect common usage; different vendors and standards use the terms with overlapping meaning.]

```mermaid
flowchart LR
    P[Producer<br/>Remote I/O<br/>Connection ID 0x2001<br/>RPI = 10 ms] --> N{{Network<br/>multicast}}
    N --> C1[Consumer 1<br/>PLC]
    N --> C2[Consumer 2<br/>HMI]
    N --> C3[Consumer 3<br/>Motion Drive]
```

#### Core Mechanisms

- **Identifier-based addressing**: the producer tags data with a connection ID (CIP), COB-ID (CANopen), or message ID (CAN). Consumers filter on that ID.
- **Cyclic update**: producers send data at a configured **Requested Packet Interval (RPI)** in CIP or a fixed cycle in scheduled fieldbuses.
- **Connection monitoring**: consumers use a **connection timeout**, typically a multiple of the update rate (for example, 4 times the RPI in many CIP configurations; the multiplier is configurable), to detect loss of the producer. A sequence count helps detect duplicates and lost packets.
- **Time coherence**: all consumers receive the same sample, useful for distributed control loops that need consistent inputs.

#### Bandwidth Model

For one producer and $C$ consumers with message size $S$ bytes and update rate $f$ per second:

$$B_{PC} = S \cdot f \qquad \text{versus} \qquad B_{RR} = C \cdot S \cdot f$$

where $B_{PC}$ is the bandwidth used with producer-consumer (one multicast transmission) and $B_{RR}$ is the bandwidth used if each consumer polled the producer individually with request-response (ignoring request overhead, which makes the request-response figure larger still). The saving grows linearly with the number of consumers.

#### Implementations

| Technology | Producer-Consumer Mechanism |
| --- | --- |
| **CIP: EtherNet/IP, DeviceNet, ControlNet** | Implicit (Class 1) connections; on EtherNet/IP, I/O data typically travels over UDP (commonly port 2222) using multicast or unicast; connection set up via explicit messaging (Forward_Open) |
| **CANopen** | PDOs (Process Data Objects) broadcast by producers, consumed by any node mapped to that COB-ID; PDO transmission types include synchronous, event-driven, and RTR-triggered |
| **CAN (raw / J1939)** | Message-ID-based broadcast; nodes accept messages by acceptance filters |
| **FOUNDATION Fieldbus H1** | Publisher-subscriber for scheduled process variable transfer, coordinated by the Link Active Scheduler (LAS) |
| **PROFINET RT (cyclic IO data)** | Cyclic data exchange between IO controller and IO devices, with each side producing frames for the other, conceptually similar though addressed by frame ID over layer 2 |

#### Multicast Management

On Ethernet, producer-consumer multicast requires attention:

- Without control, switches **flood** multicast frames to every port.
- **IGMP snooping** with an **IGMP querier** limits multicast forwarding to ports with subscribed consumers.
- EtherNet/IP allocates multicast addresses in a configurable range; the **TTL** of multicast I/O packets defaults to a small value (often 1) so traffic does not cross routers unless changed. [Verify defaults against the device documentation and the CIP specification.]
- Unicast connections can be used instead when only a single consumer exists or when multicast infrastructure is unavailable.

#### Advantages

- Efficient bandwidth use and low latency for one-to-many I/O and status distribution.
- Deterministic, cyclic behavior suits control loops.
- Consumers can be added without changing the producer (when multicast is used).
- Built-in connection supervision detects failures quickly.

#### Disadvantages

- Requires connection configuration and engineering tool support.
- Multicast infrastructure must be managed correctly.
- One-to-many delivery makes per-consumer acknowledgment impractical; loss is detected through timeouts rather than retransmission.
- Less flexible for ad-hoc, on-demand queries (which use request-response instead).
- Vendor-specific behavior varies in how connections and ownership (for example, exclusive owner, listen-only) are handled.

**Example**

CANopen PDO exchange: a drive (producer) transmits its status word and actual velocity with COB-ID 0x181 every 10 ms.

```plaintext
CAN frame: ID = 0x181, DLC = 6
  Data: [Statusword: 2 bytes][Actual velocity: 4 bytes]

Consumers: The PLC (RPDO mapped to 0x181) and a monitoring node (also configured
           to accept 0x181) both receive the same frame with a single transmission.
```

### Combining the Models in One System

Industrial protocols usually mix models according to traffic type:

```mermaid
flowchart TD
    subgraph Field Level
    IO[Remote I/O Producer] -->|implicit, cyclic| PLC[PLC / Controller]
    DRV[Drive Producer] -->|implicit, cyclic| PLC
    end
    subgraph Control to Supervisory
    PLC -->|OPC UA server| SCADA[SCADA Client]
    SCADA -->|request-response: read/write| PLC
    end
    subgraph Enterprise / Cloud
    GW[Edge Gateway] -->|MQTT publish| BR{{Broker}}
    BR --> HIST[Historian Subscriber]
    BR --> CLOUD[Cloud Analytics Subscriber]
    end
    PLC --> GW
```

| Traffic Type | Preferred Model | Rationale |
| --- | --- | --- |
| Cyclic I/O between controller and field devices | Producer-Consumer (implicit) | Deterministic, low overhead, multicast possible |
| Parameter reads/writes, firmware, diagnostics | Client-Server / Request-Response (explicit) | Confirmation, one-off, self-describing |
| Alarms and events to supervisory systems | Publish-Subscribe or server-side subscriptions | Report-by-exception, low latency |
| Enterprise and cloud telemetry | Publish-Subscribe (MQTT, OPC UA PubSub, AMQP) | Decoupling, fan-out, firewall-friendly outbound connections |
| Engineering and configuration tools | Client-Server | Session-based, authenticated access |
| Synchronized multi-consumer process data | Producer-Consumer or brokerless Pub-Sub | Time-coherent data for all consumers |

### Comparison Summary

| Criterion | Client-Server | Request-Response | Publish-Subscribe | Producer-Consumer |
| --- | --- | --- | --- | --- |
| Nature | Role architecture | Message pattern | Distribution pattern | Distribution pattern |
| Initiator | Client | Requester | Publisher (push) | Producer (push, typically cyclic) |
| Addressing | Server address | Destination address plus correlation ID | Topic or content | Connection or message identifier |
| Cardinality | Many clients to one server | 1:1 per transaction | 1:N and N:M | 1:N |
| Coupling | Tight (space) | Tight (time and space) | Loose (space, often time) | Moderate (configured connections) |
| Change detection | Polling or notification | Polling | Push on change or interval | Cyclic push |
| Delivery confirmation | Explicit (response) | Explicit (response) | Depends on QoS | Monitored via timeout; usually no per-consumer ACK |
| Determinism | Depends on transport and load | Depends on transport and load | Depends on transport (TSN needed for hard real-time) | High when combined with scheduled or switched full-duplex network |
| Typical protocols | Modbus TCP, OPC UA, HTTP | Modbus, CIP explicit, OPC UA services | MQTT, OPC UA PubSub, DDS, AMQP | CIP implicit, CANopen PDO, FF H1 |
| Best for | Configuration, on-demand access | Commands, parameter access | IIoT, telemetry, events | Cyclic I/O, control loops |

### Design Considerations

1. **Timing requirements**: hard real-time cyclic control favors producer-consumer over deterministic transport; occasional queries suit request-response.
2. **Scalability**: pub-sub and producer-consumer scale better as consumer counts grow; polling load in client-server grows with clients and points.
3. **Fault handling**: define timeouts, retries, watchdogs, and safe states for each model. Producer-consumer uses connection timeouts; request-response uses response timeouts; MQTT uses keep-alive intervals and Last Will messages.
4. **Security**: client-server allows per-session authentication and authorization; pub-sub requires topic-level access control (broker ACLs, OPC UA PubSub security groups with key distribution); use TLS or equivalent where supported, and consider IEC 62443 zone and conduit design.
5. **Data semantics**: agree on data models and units (OPC UA information models, Sparkplug B payloads, CIP assemblies) to avoid ad hoc payload formats.
6. **Network design**: manage multicast (IGMP snooping), VLANs, and QoS priorities; separate control traffic from IT traffic.
7. **Network topology and firewalls**: outbound-initiated connections (MQTT client to broker) traverse firewalls more easily than inbound client-server connections into the OT network, which is a factor in IT/OT architecture.
8. **Idempotency and duplicates**: design commands to tolerate retries in request-response systems, and handle duplicates under at-least-once pub-sub delivery.

### Common Pitfalls

- **Overpolling**: too many clients or short poll intervals overload low-end devices and increase jitter; consider subscriptions or producer-consumer instead.
- **Confusing roles with patterns**: assuming client-server implies synchronous request-response only, when servers may support subscriptions and notifications (for example, OPC UA monitored items).
- **Unmanaged multicast**: flooding from producer-consumer or OPC UA PubSub traffic on unmanaged switches degrades the whole network.
- **Wrong timeout configuration**: too short causes nuisance connection drops; too long delays fault detection.
- **Assuming pub-sub delivers reliably by default**: QoS 0 or best-effort reliability can drop messages silently.
- **Retained or stale data**: subscribers may act on outdated retained messages; include timestamps and quality codes in payloads.
- **Duplicate command execution** when retrying non-idempotent requests.
- **Treating a broker as harmless infrastructure**: a single broker is a single point of failure and a security-critical component; cluster and harden it.
- **Mixing time-critical and bulk traffic** without prioritization, causing cyclic I/O jitter.

**Conclusion**

Communication models describe the interaction semantics that sit above media access and transport. Client-server and request-response provide explicit, confirmed, on-demand exchange suited to configuration and commands. Producer-consumer provides efficient, deterministic, cyclic one-to-many distribution for control-level I/O. Publish-subscribe provides loosely coupled, scalable distribution for event-driven, IIoT, and cloud-oriented data flows. Practical industrial systems combine these models, selecting each according to timing, scalability, coupling, and security requirements.

**Related Topics**

- OPC UA services: read/write, subscriptions, monitored items, and PubSub (Part 14)
- MQTT internals: sessions, retained messages, Last Will, shared subscriptions, and MQTT 5 features
- Sparkplug B topic namespace, birth/death certificates, and payload structure
- CIP connection management: Forward_Open, RPI, connection triggers, and ownership types
- CANopen communication objects: PDO, SDO, NMT, SYNC, and heartbeat
- DDS QoS policies and RTPS discovery
- Multicast and IGMP snooping configuration in industrial Ethernet
- Time-Sensitive Networking (TSN) with OPC UA PubSub for deterministic delivery
- Industrial cybersecurity: IEC 62443 zones and conduits, and secure pub-sub key management
- Message serialization formats: Protobuf, JSON, CBOR, and UADP
- Reliability patterns: timeouts, retries, watchdogs, and idempotent command design
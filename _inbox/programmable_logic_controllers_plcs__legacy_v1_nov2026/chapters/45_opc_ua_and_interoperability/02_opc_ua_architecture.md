## OPC UA Architecture


### Overview

**OPC UA** (Open Platform Communications Unified Architecture) is the platform-independent interoperability standard published by the OPC Foundation and standardized internationally as **IEC 62541**. It defines how industrial devices and software exchange data, alarms, history, and method calls, together with a machine-readable description of what the data means.

OPC UA was created to remove the limits of OPC Classic: dependence on Windows COM/DCOM, weak security, separate specifications for data, alarms, and history, and the absence of a standard information model. UA unifies these functions in one architecture that runs on controllers, industrial PCs, edge gateways, servers, and cloud services, on Windows, Linux, and real-time operating systems.

The architecture has three defining ideas:

1. **A unified Address Space**: all data, alarms, history, and methods are represented as **Nodes** connected by **References**.
2. **A service-oriented interface**: clients interact with the server through a defined set of **Services** (Read, Write, Browse, Call, Subscribe, and others).
3. **A layered, transport-independent communication stack** with built-in **security**.

**Key Points**

- OPC UA is **not** a fieldbus. It is an information-exchange layer used above field protocols, between controllers, supervisory systems, MES, and the cloud. Real-time field I/O normally uses fieldbus protocols. [Inference] Combining UA with Time-Sensitive Networking in the UA PubSub model targets deterministic communication, and product support varies.
- Every server exposes an **Address Space** of typed nodes. Clients discover its structure at runtime by browsing.
- Communication uses **Sessions** over **Secure Channels**, with application authentication through certificates and user authentication through credentials.
- Two communication models exist: **Client/Server** (request-response with subscriptions) and **PubSub** (one-to-many, broker-based or broker-less).
- Information models (**companion specifications**) give standard meaning to data for device classes such as PLCopen, machine vision, robotics, and others.
- Supported features, profiles, and limits differ by product, so verify them against the product's conformance information.

### Architectural Layers

```mermaid
flowchart TD
    A[Application Layer: client and server applications] --> B[Information Model: Address Space, Nodes, Types, Companion Specifications]
    B --> C[Service Layer: Session, Read, Write, Browse, Call, Subscription services]
    C --> D[Communication Stack: Secure Channel, Message Encoding]
    D --> E[Transport: UA TCP, HTTPS, WebSockets]
    E --> F[Network: IP, Ethernet, TSN]
```

| Layer | Responsibility |
| --- | --- |
| **Information model** | Defines what exists: objects, variables, methods, types, and their relationships |
| **Services** | Defines how a client works with the model: read, write, browse, subscribe, call, and so on |
| **Communication stack** | Provides secure channels, message chunking, and encoding of the service messages |
| **Transport** | Carries the encoded messages over the network |

This separation lets the same information model and service set run over different transports and encodings, and it lets the transport evolve without changing applications.

### Client/Server Model

```mermaid
flowchart LR
    subgraph Client[OPC UA Client]
        CA[Client Application] --> CS[Client SDK / Stack]
    end
    subgraph Server[OPC UA Server]
        SS[Server SDK / Stack] --> AS[Address Space]
        AS --> DS[Data Source: PLC variables, drives, databases]
    end
    CS <-->|Secure Channel and Session| SS
```

- The **server** owns the Address Space and maps its nodes to real data sources, such as PLC variables, device registers, databases, or other servers.
- The **client** discovers the server, opens a secure channel and session, then browses, reads, writes, subscribes, and calls methods.
- A single application can be both client and server. A **gateway** or **aggregating server** is a common example that acts as a client to several underlying servers and presents a combined Address Space to upstream clients.
- On a PLC, the UA server is commonly built into the firmware or runtime, and the PLC program's variables are selected to appear in the Address Space. Which variables are published and how they are named depends on the vendor's configuration method.

### The Address Space

The **Address Space** is the set of nodes a server makes available. It is a graph: nodes are connected by typed references.

```mermaid
flowchart TD
    Root[Root] --> Objects[Objects folder]
    Root --> Types[Types folder]
    Root --> Views[Views folder]
    Objects --> Server[Server object]
    Objects --> Plant[Plant: Object]
    Plant --> Pump1[Pump1: Object of PumpType]
    Pump1 --> Speed[Speed: Variable]
    Pump1 --> Running[Running: Variable]
    Pump1 --> Start[Start: Method]
    Types --> ObjTypes[ObjectTypes]
    ObjTypes --> PumpType[PumpType: ObjectType]
    Pump1 -. HasTypeDefinition .-> PumpType
```

#### Node Classes

Every node belongs to exactly one **NodeClass**. The standard defines eight:

| NodeClass | Purpose |
| --- | --- |
| **Object** | Represents a real or abstract entity, such as a pump, a line, or a device. Objects group variables, methods, and other objects. |
| **Variable** | Holds a value that can be read, written, and subscribed to. It has a data type, a value rank, and access attributes. |
| **Method** | A callable function with defined input and output arguments, such as `Start` or `Reset`. |
| **ObjectType** | A template that defines the structure of a kind of object, including its mandatory and optional components. |
| **VariableType** | A template for variables, defining data type and structure. |
| **ReferenceType** | Defines a kind of relationship between nodes, such as `HasComponent`. |
| **DataType** | Defines a data type, such as a built-in type, an enumeration, or a structure. |
| **View** | A defined subset of the Address Space, used to present part of it to a client. |

#### Node Attributes

Each node has **attributes**, which are the properties the server holds for it. Attributes depend on the node class. Common ones include:

| Attribute | Meaning |
| --- | --- |
| **NodeId** | The unique identifier of the node within the server |
| **NodeClass** | The class of the node |
| **BrowseName** | The non-localized name used to identify the node in browse paths |
| **DisplayName** | A localized name shown to users |
| **Description** | A localized text describing the node |
| **Value** (Variables) | The current value |
| **DataType** (Variables) | The NodeId of the data type |
| **ValueRank / ArrayDimensions** | Whether the value is a scalar or array, and its dimensions |
| **AccessLevel / UserAccessLevel** | Which operations are permitted (read, write, history), globally and for the current user |
| **MinimumSamplingInterval** | The fastest rate at which the server can sample the value |
| **Historizing** | Whether the server is storing history for the variable |
| **EventNotifier** | Whether the node can report events |
| **Executable / UserExecutable** (Methods) | Whether the method can be called |

#### NodeId

A **NodeId** has a **namespace index**, an **identifier type**, and an **identifier**.

| Identifier type | Example | Notes |
| --- | --- | --- |
| **Numeric** | `ns=2;i=1001` | Compact, common for standard and generated nodes |
| **String** | `ns=2;s=Plant.Pump1.Speed` | Readable, often used by PLC servers to reflect tag paths |
| **GUID** | `ns=2;g=09087e75-8e5e-499b-954f-f2a9603db28a` | Globally unique |
| **Opaque (ByteString)** | `ns=2;b=...` | Vendor-defined binary identifier |

The **namespace index** refers to an entry in the server's **NamespaceArray**, a list of namespace URIs. The index can differ between servers and can change between sessions or after a server restart, so clients should store the **namespace URI** and resolve the index at run time. Namespace index 0 is always the OPC UA standard namespace, and index 1 is the server's own application URI namespace.

#### References

A **Reference** is a typed, directed link from a source node to a target node. References give the Address Space its structure and meaning.

| ReferenceType | Meaning |
| --- | --- |
| **Organizes** | Hierarchical grouping, as with folders |
| **HasComponent** | A part of an object or variable (a pump has a Speed variable) |
| **HasProperty** | A static characteristic (such as engineering units) |
| **HasTypeDefinition** | Links an instance to its type |
| **HasSubtype** | Links a type to its supertype, forming type hierarchies |
| **HasModellingRule** | Marks type members as mandatory or optional |
| **HasNotifier / GeneratesEvent** | Event propagation and event types |

Hierarchical references form trees, and non-hierarchical references add cross-links, so the Address Space is a network and not only a tree.

#### Types and Instances

OPC UA separates **type definitions** from **instances**. A `PumpType` ObjectType defines that every pump has a `Speed`, a `Running` flag, and a `Start` method. Each real pump is an instance of that type. Types can be extended through subtyping, so a vendor can add members to a standard type without breaking clients that only understand the base type.

This is what gives OPC UA a **semantic** interoperability that Classic lacked: a client that knows the type can interpret any instance.

#### Standard and Vendor Namespaces

| Namespace | Content |
| --- | --- |
| **Namespace 0** | Standard types and nodes defined by the core specification, including the `Server` object with status and diagnostics |
| **Server namespace** | Nodes specific to the server and its data, such as PLC variables |
| **Companion specification namespaces** | Standard information models for domains and device classes, defined by the OPC Foundation with partner organizations |
| **Vendor namespaces** | Vendor-specific extensions |

[Unverified] The set of published companion specifications grows over time, so check the OPC Foundation's list for current ones.

### Built-in Data Types

| Category | Examples |
| --- | --- |
| Boolean and integers | `Boolean`, `SByte`, `Byte`, `Int16`, `UInt16`, `Int32`, `UInt32`, `Int64`, `UInt64` |
| Floating point | `Float`, `Double` |
| Text and binary | `String`, `ByteString`, `XmlElement` |
| Time | `DateTime` (UTC, 100 ns resolution from 1601), `Duration` |
| Identity and name | `Guid`, `NodeId`, `ExpandedNodeId`, `QualifiedName`, `LocalizedText` |
| Status | `StatusCode` |
| Containers | `Variant` (can carry any built-in type, scalar or array), `DataValue`, `ExtensionObject` (carries structured types) |
| Structured and enumerated | User-defined `Structure` and `Enumeration` types described in the Address Space |

A variable's value is returned as a **DataValue**:

$$\text{DataValue} = (\text{Value},\ \text{StatusCode},\ \text{SourceTimestamp},\ \text{ServerTimestamp})$$

- **StatusCode** replaces Classic's quality. Its top bits indicate **Good**, **Uncertain**, or **Bad**, and the remainder gives the specific condition.
- **SourceTimestamp** is the time the value was captured at the source, if known.
- **ServerTimestamp** is the time the server obtained or updated the value.

Always check the StatusCode before using a value.

Structured data types are described in the Address Space (as `DataType` nodes with field definitions), so clients can decode custom structures without compile-time knowledge, though support in client tools varies. PLC structures (UDTs) can often be published this way, depending on the product.

### Services

Client/Server communication is a set of **services**, each defined as a request and response pair. They are grouped into **service sets**.

| Service set | Services | Purpose |
| --- | --- | --- |
| **Discovery** | `FindServers`, `GetEndpoints`, `RegisterServer` | Locate servers and learn their endpoints and security options |
| **Secure Channel** | `OpenSecureChannel`, `CloseSecureChannel` | Establish and renew the secure communication channel |
| **Session** | `CreateSession`, `ActivateSession`, `CloseSession` | Create an application session and authenticate the user |
| **NodeManagement** | `AddNodes`, `DeleteNodes`, `AddReferences`, `DeleteReferences` | Modify the Address Space (rarely supported on PLCs) |
| **View** | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Navigate and resolve nodes |
| **Attribute** | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access attribute values and history |
| **Method** | `Call` | Invoke methods |
| **MonitoredItem** | `CreateMonitoredItems`, `ModifyMonitoredItems`, `DeleteMonitoredItems`, and others | Define what is watched for changes |
| **Subscription** | `CreateSubscription`, `Publish`, `Republish`, and others | Deliver change notifications to the client |
| **Query** | `QueryFirst`, `QueryNext` | Query the Address Space (rarely supported) |

Services are batched. A single `Read` request can carry many nodes and attributes, which reduces round trips and overhead.

### Connection Establishment

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: GetEndpoints (discovery)
    S-->>C: Endpoint list: URL, security mode, policy, user token types, server certificate
    C->>S: OpenSecureChannel (chosen security policy and mode)
    S-->>C: Secure channel established, security tokens
    C->>S: CreateSession
    S-->>C: Session ID, server nonce, server certificate
    C->>S: ActivateSession (user identity token, client signature)
    S-->>C: Session active
    C->>S: CreateSubscription / CreateMonitoredItems
    C->>S: Publish requests
    S-->>C: Notifications on change
    C->>S: CloseSession, CloseSecureChannel
```

1. **Discovery**: the client obtains the server's **endpoints**. Each endpoint combines a URL, a **security mode**, a **security policy**, and the accepted **user identity token types**.
2. **Secure channel**: the client and server exchange certificates (unless security is disabled), and agree on keys for signing and encrypting messages.
3. **Session**: the client creates a session and then **activates** it with a user identity (anonymous, user name and password, X.509 certificate, or issued token).
4. **Operation**: the client reads, writes, subscribes, and calls methods.
5. **Closure**: the client closes the session and the channel.

Secure channel and session are separate concepts. The **secure channel** protects the messages, while the **session** represents the application-level conversation and the authenticated user. A session can survive the loss of a secure channel and be re-attached to a new one within its timeout, which supports recovery after short network interruptions.

### Endpoints, Security Modes, and Policies

An endpoint is described by:

| Element | Values and meaning |
| --- | --- |
| **Endpoint URL** | For example `opc.tcp://192.168.1.10:4840`, using the UA TCP binary protocol, whose registered default port is 4840 |
| **Security mode** | `None` (no protection), `Sign` (messages signed), `SignAndEncrypt` (signed and encrypted) |
| **Security policy** | The set of algorithms and key lengths, for example `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss` |
| **User token types** | `Anonymous`, `UserName`, `Certificate`, `IssuedToken` |

[Unverified] Older security policies such as `Basic128Rsa15` and `Basic256` are deprecated because they rely on weaker algorithms. Which policies are current, deprecated, or required depends on the specification version and the product, so check the product documentation and the current OPC Foundation guidance.

A server can offer several endpoints with different combinations, for example one for local diagnostics without encryption and another for production with `SignAndEncrypt`. Clients choose from the list the server returns.

### Security Architecture

OPC UA security is part of the specification and works at several levels.

| Level | Mechanism |
| --- | --- |
| **Application authentication** | Each application has an **application instance certificate** (X.509). Client and server authenticate each other by validating these certificates. |
| **Channel protection** | Messages are signed to ensure integrity and authenticity, and optionally encrypted for confidentiality. |
| **User authentication** | Anonymous, user name and password (encrypted in transit), X.509 user certificate, or an issued token (for example from a central identity provider). |
| **Authorization** | The server decides which operations the user may perform. Attributes such as `UserAccessLevel` and `UserExecutable` reflect the permissions of the current user. Role-based permissions are defined in the standard model. |
| **Auditing** | Servers can generate audit events that record security-relevant actions. |
| **Replay protection** | Nonces and sequence numbers in the secure channel protect against replay and tampering. |

```mermaid
flowchart TD
    A[Client presents application certificate] --> B{Server trusts the certificate?}
    B -- No --> B1[Reject, or add to rejected list for an administrator]
    B -- Yes --> C[Secure channel established: sign / encrypt]
    C --> D[Session created]
    D --> E{User identity valid?}
    E -- No --> E1[Reject ActivateSession]
    E -- Yes --> F[Authorization checks per node and operation]
```

#### Certificates and Trust

Each application keeps:

- Its own **instance certificate and private key**.
- A **trust list** of certificates (or issuing certificate authorities) it accepts.
- A **rejected list** where unknown certificates are stored for review.
- Optionally, **certificate revocation lists** (CRLs).

Trust is established in one of two ways:

| Approach | Description |
| --- | --- |
| **Manual (self-signed) trust** | An administrator reviews each unknown certificate and moves it to the trusted store. Simple for small systems, laborious at scale. |
| **Certificate authority (CA) based trust** | Applications trust a CA, and any certificate issued by it is accepted. A **Global Discovery Server (GDS)** with certificate management can automate certificate distribution and renewal. |

Common causes of connection failure are an **untrusted certificate**, an **expired certificate**, a **mismatched application URI or hostname** in the certificate, and **incorrect system time**, because certificate validation depends on the clock. Operational planning should include **certificate renewal** before expiry.

### Subscriptions and Monitored Items

Polling with repeated `Read` calls is inefficient. UA provides **subscriptions**, in which the server watches data on behalf of the client and reports only changes.

```mermaid
flowchart LR
    V1[Variable: Speed] --> M1[MonitoredItem: sampling 100 ms, deadband]
    V2[Variable: Temp] --> M2[MonitoredItem: sampling 500 ms]
    E1[Object: event notifier] --> M3[MonitoredItem: event filter]
    M1 --> Q1[Queue]
    M2 --> Q2[Queue]
    M3 --> Q3[Queue]
    Q1 --> SUB[Subscription: publishing interval 1000 ms]
    Q2 --> SUB
    Q3 --> SUB
    SUB -->|Publish response: NotificationMessage| CL[Client]
```

| Concept | Description |
| --- | --- |
| **Subscription** | A container, owned by a session, that delivers notifications at a **publishing interval** |
| **MonitoredItem** | Watches one attribute (usually a variable's value) or an event source, with its own settings |
| **Sampling interval** | How often the server samples the monitored item. The server may revise the requested value to what it supports. |
| **Queue size and discard policy** | How many changes are buffered between publishes, and whether the oldest or newest is dropped on overflow |
| **Filter** | A **data change filter** (trigger on value, status, or timestamp change, with an absolute or percent **deadband**) or an **event filter** |
| **Monitoring mode** | Disabled, Sampling (queued but not reported), or Reporting |
| **Publishing interval** | How often the server sends accumulated notifications |
| **Keep-alive count** | Number of publishing intervals with no data after which the server sends a keep-alive message |
| **Lifetime count** | Number of publishing intervals without a client `Publish` request after which the server deletes the subscription |
| **Publish request** | Client-sent requests that the server holds until it has something to send. The client keeps several outstanding. |

**Timing relationship.** The standard requires the lifetime count to be at least three times the maximum keep-alive count, so that a subscription tolerates the loss of a few publish cycles before deletion.

$$N_{lifetime} \ge 3 \cdot N_{keepalive}$$

The **sampling interval** and the **publishing interval** are separate. A variable can be sampled every 100 ms, and changes reported once per second, with all intermediate changes delivered in a queue if the queue size allows it. This is a major advantage over Classic, which had no per-item queuing.

**Example**

A client monitors 500 variables with a 250 ms sampling interval, a 1 s publishing interval, a queue size of 10, and a 0.5 percent deadband. The server samples each variable four times per publishing interval, applies the deadband, queues changes, and sends one `NotificationMessage` per second containing only the changed values. If nothing changes, it sends only a small keep-alive message at the keep-alive interval, so the client can still detect a failed server or connection.

#### Events and Conditions

Alarms and events are part of the same architecture:

- An **event** is a notification generated by an object (a source), described by an **EventType** with fields such as source, time, message, and severity.
- **Alarms and conditions** are stateful events (for example, `AlarmConditionType` with active, acknowledged, and confirmed states), and they can be acknowledged through methods.
- Clients create a monitored item on an object's `EventNotifier` with an **event filter** that selects which fields and which events to receive.

This replaces Classic Alarms and Events with a model that lives in the same Address Space as the data.

### History

OPC UA includes **historical access** in the same model. A variable's `Historizing` attribute indicates whether the server stores its history, and the **HistoryRead** and **HistoryUpdate** services retrieve and modify it.

| Capability | Description |
| --- | --- |
| **Raw history** | Stored values over a time range |
| **Processed history** | Aggregates such as average, minimum, maximum, and count over intervals |
| **At-time reads** | Values at specific timestamps |
| **Event history** | Stored events |
| **Modified history** | Access to edited values, where supported |

Most PLCs do not store long histories. History is usually provided by a historian or a server product with archiving. [Inference] Support for HistoryRead on a given PLC server is uncommon, so confirm the capabilities before designing around it.

### Methods

A **Method** node represents a function that a client can call through the `Call` service. It has defined **input and output arguments** (`InputArguments` and `OutputArguments` properties) and a status result.

```plaintext
Method: Pump1.Start
    Inputs:   TargetSpeed (Double), RampTime (Duration)
    Outputs:  Result (Int32)
    Result:   0 = accepted, other values = rejection reason
```

Methods suit actions with parameters and a result, such as starting a batch, loading a recipe, or resetting a device. They are preferable to writing a command bit, because the call is a single atomic request with an explicit response, so the handshake problems of plain bit-write commands are avoided. The PLC program supplies the actual logic behind the method, and the vendor's tooling determines how methods are bound to function blocks or functions.

### Information Modeling

The **information model** is the primary advantage of OPC UA over Classic. It supplies the meaning of data, not only the data.

```mermaid
flowchart TD
    A[OPC UA Base Types: namespace 0] --> B[DI: Devices companion specification]
    B --> C[Domain companion specifications: PLCopen, machine vision, robotics, others]
    C --> D[Vendor-specific extensions]
    D --> E[Instances in the server Address Space]
```

Layers of modeling:

| Level | Content |
| --- | --- |
| **Base specification** | Core types, such as `BaseObjectType`, `FolderType`, `AnalogItemType`, and the server diagnostics types |
| **Device Integration (DI)** | A common model for devices, including identification, parameters, and the topology of components |
| **Domain companion specifications** | Models for specific industries or device classes, for example PLCs (PLCopen), machine vision, robotics, and others. They are developed jointly by the OPC Foundation and partner organizations |
| **Vendor extensions** | Product-specific subtypes that add members while remaining compatible with the base types |

Useful variable types defined in the base:

| Type | Provides |
| --- | --- |
| `AnalogItemType` | A value with `EURange` (engineering range), `EngineeringUnits`, and optionally an instrument range |
| `TwoStateDiscreteType` | A Boolean with true and false descriptive text |
| `MultiStateDiscreteType` | An enumerated value with descriptive strings |
| `MultiStateValueDiscreteType` | An enumerated value with numeric mapping and descriptions |

With these types, a client can display a value with correct units, range, and descriptive state names without custom configuration for every tag. A raw register in Modbus carries none of this meaning.

**Design practices for modeling PLC data:**

- Publish **structured objects** (a motor with speed, current, status, and commands) and not a flat list of tags.
- Use **engineering units and ranges** through the standard types, so clients scale and label values correctly.
- Use **methods** for commands and **events** for alarms.
- Keep **stable names and NodeIds**, since clients and other systems depend on them.
- Follow a **companion specification** where one exists for the device class.
- Expose only what consumers need, and keep write access narrow.

### Communication Stack

The **stack** converts service calls into messages and delivers them securely.

#### Encodings and Transport Mappings

| Layer element | Options |
| --- | --- |
| **Encoding** | **UA Binary** (compact and fast, the most widely used), **JSON** (readable, used with web and PubSub), **XML** (verbose, rarely used for runtime messages) |
| **Transport protocol** | **UA TCP** (`opc.tcp://`, binary over TCP, the most common for controllers), **HTTPS** (`https://`), and **WebSockets** (`opc.wss://`) for web-friendly environments |
| **Security protocol** | **UA Secure Conversation** for UA TCP, with TLS used for HTTPS and secure WebSocket transports |

[Unverified] The transports and encodings that a particular product supports differ. UA TCP with UA Binary is the baseline for most PLC servers.

#### Message Handling

- Large messages are split into **chunks**, with limits agreed during the connection handshake (buffer sizes, maximum message size, and maximum chunk count).
- Messages carry **request IDs**, so responses can be matched, and the stack supports multiple outstanding requests.
- The **secure channel** has a lifetime, and the client **renews** the token before it expires. Renewal failure ends the channel.

### Client/Server Limits and Resource Management

Servers on controllers have finite resources, and each of these has a documented limit that varies by product:

| Resource | Consideration |
| --- | --- |
| **Maximum sessions** | Each connected client uses a session |
| **Maximum subscriptions per session** and **monitored items per subscription** | Determines how many variables can be watched |
| **Minimum sampling and publishing intervals** | Determines the fastest update rate |
| **Queue sizes** | Affects how many changes can be buffered |
| **Maximum nodes per Read, Write, Browse request** | Limits batch sizes |
| **Message size** | Limits chunking and large array transfers |

Plan the number of clients and monitored items against the controller's documented limits, and spread slow and fast data across different subscriptions with appropriate intervals. The load considerations that apply to any PLC communication also apply here: more monitored items and faster sampling increase CPU and memory use on the PLC.

### PubSub Model

In addition to Client/Server, OPC UA defines **PubSub**, a one-to-many model in which publishers send data without a per-client session.

```mermaid
flowchart LR
    P[Publisher: PLC] -->|DataSetMessage| B[Message Broker: MQTT or AMQP]
    B --> S1[Subscriber 1]
    B --> S2[Subscriber 2]
    B --> S3[Cloud service]
    P2[Publisher] -->|UDP multicast, Ethernet| S4[Subscriber, broker-less]
```

| Element | Description |
| --- | --- |
| **Publisher** | Sends **DataSetMessages** that contain selected values from the Address Space |
| **Subscriber** | Receives and interprets the messages |
| **DataSet** | The defined collection of fields published together, described by DataSet metadata |
| **Message mapping** | **UADP** (binary, compact) or **JSON** |
| **Transport (broker-based)** | MQTT or AMQP through a message broker |
| **Transport (broker-less)** | UDP multicast or Ethernet-layer frames |

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Relationship | One client to one server, with a session | Many subscribers, no session |
| Interaction | Request-response, subscriptions, methods | One-way data distribution |
| Scalability | Limited by sessions on the server | Scales with the number of subscribers, since the publisher sends once |
| Typical use | Configuration, supervision, commands, browsing | Telemetry to many consumers, cloud connectivity, cyclic controller-to-controller data |
| Security | Secure channel and sessions | Message-level security, using shared keys managed by a **Security Key Service (SKS)** |

[Inference] PubSub combined with Time-Sensitive Networking aims at deterministic controller-to-controller communication, and its maturity and product availability vary, so evaluate specific products before design decisions.

### Discovery and Networking

- **Local Discovery Server (LDS)**: A service that runs on a machine and lets servers register, so clients can find them through `FindServers`.
- **Global Discovery Server (GDS)**: A central service for discovery and, optionally, certificate and trust list management across a plant.
- **Multicast DNS (mDNS)**: Enables discovery on a local network without a central server, where supported.
- **Direct endpoint URL**: Most PLC deployments simply configure the endpoint URL, such as `opc.tcp://host:4840`, in the client.

**Network considerations:**

- UA TCP uses a single configurable port (4840 is the registered default), which simplifies firewall rules compared with Classic DCOM.
- The **hostname** in the endpoint URL should match the server certificate's subject alternative names, otherwise validation can fail.
- Place UA servers in a defined network zone, and use firewalls or a DMZ between control, supervisory, and enterprise networks. Aggregating servers and gateways at zone boundaries are common patterns.

### Profiles and Conformance

OPC UA defines **profiles** and **facets**, which are sets of features that a product implements, and the OPC Foundation offers certification and a test tool for conformance.

- A product's **conformance statement** lists the profiles, security policies, transports, and limits that it supports.
- Typical groupings range from **Nano and Micro Embedded Device** profiles, aimed at small devices with limited resources, to **Standard** and **Global Discovery** server profiles.
- Clients should be checked for the facets they need, such as subscriptions, events, history, or specific security policies.

[Unverified] Profile names and contents are revised across specification versions, so use the current OPC Foundation profile documentation when selecting products.

### Typical Deployment Patterns

```mermaid
flowchart TD
    subgraph Field[Control level]
        PLC1[PLC with embedded UA server]
        PLC2[PLC with embedded UA server]
        DEV[Device with UA server]
    end
    subgraph Edge[Edge / Gateway]
        AGG[Aggregating UA server / gateway]
        LEG[OPC Classic wrapper for legacy servers]
    end
    subgraph Supervisory[Supervisory and Enterprise]
        SCADA[SCADA / HMI: UA client]
        HIST[Historian: UA client]
        MES[MES / IT systems]
        CLOUD[Cloud platform]
    end
    PLC1 --> AGG
    PLC2 --> AGG
    DEV --> AGG
    LEG --> AGG
    AGG --> SCADA
    AGG --> HIST
    AGG --> MES
    AGG -->|UA PubSub or Client/Server, secured| CLOUD
```

| Pattern | Description | Benefit |
| --- | --- | --- |
| **Direct client to PLC server** | A SCADA or HMI connects directly to each controller's UA server | Simple, with fewer components |
| **Aggregating server** | A gateway collects from many servers and presents one Address Space | Single connection point, central security, name mapping |
| **Edge gateway to the cloud** | An edge device reads from controllers and publishes to a cloud system | Isolates control networks, reduces connections to controllers |
| **Wrapped legacy** | A wrapper exposes OPC Classic servers as UA | Gradual migration |
| **Controller-to-controller PubSub** | Publishers and subscribers exchange datasets | Efficient one-to-many distribution |

### Configuring a PLC as an OPC UA Server (Typical Steps)

The exact method differs by platform, but the work follows a common pattern.

1. **Enable the UA server** in the controller configuration, and set the endpoint (port, and network interface).
2. **Choose security**: select security policies and modes, disable `None` for production, and configure user authentication (user names and roles, or certificates).
3. **Set up certificates**: provide or generate the server certificate, with the correct hostname and application URI, and define how client certificates are trusted.
4. **Select the data to publish**: choose the variables, structures, and methods to expose, and set read and write permissions per node.
5. **Design the namespace**: organize the structure, use consistent names and units, and apply a companion specification where it exists.
6. **Set resource limits** within the controller's capabilities: sessions, subscriptions, monitored items, and minimum intervals.
7. **Test with a generic UA client** (a browser-style test client that connects, browses, reads, writes, and subscribes), verify values, status codes, and behavior when the PLC stops or the network is disconnected.
8. **Document** the endpoints, namespace URIs, NodeIds, security settings, and the certificate renewal dates.

### Client-Side Example (Conceptual)

The pseudocode below shows the sequence of a UA client application, and real implementations use an SDK in the chosen language.

```plaintext
endpoints = Discovery.GetEndpoints("opc.tcp://192.168.1.10:4840")
endpoint  = SelectEndpoint(endpoints, mode = SignAndEncrypt, policy = "Aes256_Sha256_RsaPss")

session = Session.Create(endpoint, clientCertificate, userIdentity = UserName("operator", "****"))

nsIndex = session.NamespaceArray.IndexOf("urn:vendor:plant")       // Resolve index from the URI at run time
nodeId  = NodeId(nsIndex, "Plant.Pump1.Speed")

dv = session.Read(nodeId, attribute = Value)
IF dv.StatusCode is Good THEN
    Use(dv.Value, dv.SourceTimestamp)
END IF

subscription = session.CreateSubscription(publishingInterval = 1000 ms,
                                          keepAliveCount = 10,
                                          lifetimeCount = 30)
subscription.AddMonitoredItem(nodeId, samplingInterval = 250 ms,
                              queueSize = 10, deadband = Absolute(0.5))
subscription.OnNotification = Handler(item, dataValue)
    IF dataValue.StatusCode is Good THEN UpdateDisplay(item, dataValue.Value) END IF
END Handler

result = session.Call(objectId = Pump1, methodId = Start, inputs = [1500.0, 5 s])
```

Note the use of the **namespace URI** to resolve the index, the check of the **StatusCode** before use, and the subscription settings that respect the lifetime-to-keep-alive rule (30 is at least three times 10).

### Comparison with Other Industrial Communication Approaches

| Aspect | OPC UA | Modbus TCP | Fieldbus / Industrial Ethernet (cyclic I/O) | MQTT |
| --- | --- | --- | --- | --- |
| Purpose | Information exchange with semantics | Simple register access | Deterministic I/O exchange | Lightweight message transport |
| Data model | Typed, browsable Address Space | Flat registers, external map | Fixed process image | Topics and payloads defined by application |
| Self-description | Yes, through browsing and types | No | Through configuration files | No (payload formats are application-defined) |
| Security | Built in | None in base protocol | Varies, often limited | Depends on broker and TLS |
| Real-time suitability | Not designed for hard real-time in Client/Server | Not deterministic | Designed for deterministic cycles | Not deterministic |
| Typical role | Supervisory, MES, cloud, controller-to-controller | Simple device integration | Field-level I/O | Telemetry, IIoT |

These approaches complement each other. A typical plant uses a fieldbus for I/O, UA for structured access to controller data, and sometimes MQTT or UA PubSub for the path to enterprise and cloud systems.

### Common Pitfalls

1. **Hard-coding namespace indices.** Indices can change after a restart or between servers. Resolve them from the namespace URI.
2. **Disabling security for convenience** and leaving `None` endpoints active in production.
3. **Ignoring certificate lifecycle.** Expired certificates and untrusted certificates stop connections. Track expiry dates and plan renewal.
4. **Wrong system time.** Certificate validation and timestamps depend on a correct clock, so synchronize time.
5. **Hostname mismatch** between the endpoint URL and the certificate, causing validation failure.
6. **Not checking the StatusCode.** Bad or uncertain values are used as if valid.
7. **Polling with `Read` instead of subscribing**, which increases load and latency.
8. **Oversized subscriptions.** Too many monitored items with fast sampling exceed the controller's capacity and cause revised intervals, queue overflow, or dropped sessions.
9. **Wrong lifetime or keep-alive settings**, which cause subscriptions to be deleted during short network interruptions.
10. **Flat tag dumps instead of an information model**, losing the meaning, units, and structure that UA offers.
11. **Changing NodeIds or structure** after clients depend on them, breaking integrations.
12. **Granting write access broadly.** Limit writes to the nodes and users that need them.
13. **Assuming all servers implement all services and profiles.** Check the conformance information of each product.
14. **Treating UA Client/Server as real-time.** Latency depends on the network, sampling, publishing intervals, and PLC load. For deterministic exchange, use appropriate real-time mechanisms.
15. **Using UA data paths for safety functions.** Safety-rated communication needs certified safety protocols.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Architecture | Use UA for structured information exchange above the field level, and use fieldbuses for real-time I/O |
| Security | Use `SignAndEncrypt` with a current security policy, disable unsecured endpoints, apply least-privilege user roles |
| Certificates | Use a managed trust process (CA or GDS where possible), monitor expiry, keep clocks synchronized |
| Namespace | Resolve namespace indices from URIs, keep NodeIds stable, document the namespace |
| Information model | Publish structured, typed objects with units and ranges, and follow companion specifications |
| Data access | Prefer subscriptions with suitable sampling intervals, deadbands, and queue sizes over polling |
| Commands | Use methods for actions and events for alarms, instead of command bits |
| Status handling | Always evaluate the StatusCode and timestamps |
| Resources | Respect session, subscription, and monitored-item limits of the controller |
| Topology | Use aggregating servers or edge gateways at zone boundaries, and keep control networks segmented |
| Migration | Wrap legacy OPC Classic servers and migrate gradually |
| Testing | Test with a generic UA client, including disconnects, recovery, certificate failures, and load |
| Documentation | Record endpoints, security settings, namespaces, NodeIds, and certificate dates |
| Safety | Do not use OPC UA Client/Server paths for safety-rated functions |

**Conclusion**

OPC UA architecture combines a unified Address Space of typed nodes, a service-oriented interface, and a layered communication stack with built-in security. The Address Space and its information models give data semantic meaning, so that clients can browse, interpret, and use a device's data without custom drivers. Sessions over secure channels, certificate-based trust, subscriptions with monitored items, methods, events, history, and the PubSub model cover the functions that earlier required separate Classic specifications and extra infrastructure. Good designs publish structured and typed data, protect it with current security settings and managed certificates, respect the resource limits of the controller, and place UA at the supervisory and enterprise levels alongside real-time fieldbuses. Supported profiles, security policies, transports, and limits vary by product and specification version, so confirm them against the vendor's conformance documentation and verify behavior on the actual system.

**Related Topics**

- OPC UA information models and companion specifications
- OPC UA security: certificates, trust lists, and certificate management
- OPC UA subscriptions, monitored items, and sampling configuration
- OPC UA PubSub, MQTT, and Time-Sensitive Networking
- OPC UA methods, events, alarms, and conditions
- OPC Classic overview and migration to OPC UA
- OPC UA servers embedded in PLCs and configuration of exposed variables
- Global Discovery Server and certificate lifecycle management
- OPC UA gateways, aggregating servers, and edge architectures
- OPC UA over firewalls: network zones and DMZ design
- Profiles, facets, and conformance testing
- Mapping PLC data structures to UA structured data types
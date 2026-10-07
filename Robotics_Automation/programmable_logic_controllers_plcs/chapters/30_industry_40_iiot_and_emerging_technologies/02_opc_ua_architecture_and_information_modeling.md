## OPC UA Architecture and Information Modeling


### Overview

**OPC Unified Architecture (OPC UA)**, standardized as **IEC 62541** and maintained by the OPC Foundation as the OPC 10000 series, is a platform-independent, service-oriented standard for secure, structured exchange of industrial data. It has two complementary parts:

- **Architecture:** the client/server and publish/subscribe communication models, the service sets, the sessions, subscriptions, and transport mappings, and the security model.
- **Information modeling:** the **address space**, a graph of typed **nodes** joined by typed **references**. It lets a server describe not just values but also what they mean: hierarchy, data types, engineering units, methods, events, and alarms.

A **Programmable Logic Controller (PLC)** typically participates as an **OPC UA server** that exposes selected variables, structures, and methods. It can also act as a **client** to read data from other devices, or as a **PubSub publisher/subscriber** for controller-to-controller exchange. The deterministic control task stays in the PLC scan cycle, and OPC UA runs alongside it as a communication service.

**Key Points**

- OPC UA is an **information-model-centric** standard. The same protocol carries raw values and rich semantic structure.
- Communication uses layers: application, service set, encoding (UA Binary, JSON, XML), **SecureChannel** (signing and encryption), and transport (`opc.tcp`, HTTPS, WebSockets).
- The **address space** is built from eight **node classes** (Object, Variable, Method, ObjectType, VariableType, ReferenceType, DataType, View) and **references** between them.
- **Types** (ObjectTypes, VariableTypes, DataTypes) let a model define a machine once and instantiate it many times.
- **Companion specifications** standardize models for domains such as devices, machinery, robotics, packaging, and IEC 61131-3 programming.
- Security is built in: application certificates, `Sign`/`SignAndEncrypt`, user authentication, and role-based authorization.
- Behavior, limits, supported profiles, and companion specification support differ by vendor, product, and firmware. Verify each against the product documentation and its OPC UA conformance statement.

---

### The Specification Family

| Part (OPC 10000-n) | Title | Content |
| --- | --- | --- |
| 1 | Overview and Concepts | Architecture overview and terminology |
| 2 | Security Model | Threat model, security objectives, and mitigations |
| 3 | Address Space Model | Node classes, attributes, references, and the type system |
| 4 | Services | Abstract service definitions (Browse, Read, Write, Call, Subscriptions) |
| 5 | Information Model | Standard nodes: Server object, standard types, standard events |
| 6 | Mappings | Encodings, SecureChannel, and transport protocols |
| 7 | Profiles | Facets and conformance profiles |
| 8 | Data Access | AnalogItemType, discrete types, engineering units, and ranges |
| 9 | Alarms and Conditions | Condition model, alarm state machines, acknowledgment |
| 10 | Programs | Server-side program state machines |
| 11 | Historical Access | Reading and updating stored values and events |
| 12 | Discovery and Global Services | Local Discovery Server, Global Discovery Server, certificate management |
| 13 | Aggregates | Averages, minimum, maximum, counts, interpolation |
| 14 | PubSub | Publish/subscribe model, message mappings, security key service |
| 100 | Devices (DI) | Common device model used by many companion specifications |

Further parts exist in the OPC Foundation numbering, for example state machines, role-based security, file transfer, and safety. Their numbering and IEC adoption status vary, so consult the OPC Foundation specification index. Specification versions are in the 1.05 line at the time of writing [Unverified: confirm the current released version and errata level].

---

### Architecture

#### Layered Communication Model

```mermaid
flowchart TB
    subgraph CLIENT["OPC UA client application"]
        CA["Application logic: monitoring, HMI, MES, gateway"]
        CSDK["Client SDK: service API, session and subscription management"]
    end
    subgraph STACK["Communication stack"]
        SVC["Service layer: request and response messages"]
        ENC["Encoding: UA Binary, UA JSON, UA XML"]
        SCH["SecureChannel: signing, encryption, token renewal"]
        TRN["Transport: UA TCP (opc.tcp), HTTPS, WebSockets"]
    end
    subgraph SERVER["OPC UA server application, for example inside a PLC"]
        SSDK["Server SDK: sessions, subscriptions, security, limits"]
        AS["Address space: nodes and references"]
        NM["Node managers: map nodes to data sources"]
    end
    subgraph SRC["Data sources"]
        PLC["PLC runtime: variables, function blocks, diagnostics"]
        FLD["Fieldbus devices, drives, IO-Link masters"]
    end
    CA --> CSDK
    CSDK --> SVC
    SVC --> ENC
    ENC --> SCH
    SCH --> TRN
    TRN --> SSDK
    SSDK --> AS
    AS --> NM
    NM --> PLC
    NM --> FLD
```

| Layer | Responsibility |
| --- | --- |
| **Application** | Domain logic on either side. The server owns the address space, and the client consumes it. |
| **Service layer** | Abstract services (Part 4) such as `Browse`, `Read`, `CreateSubscription`, and `Call`, exchanged as request/response messages. |
| **Encoding** | Converts service messages to bytes. **UA Binary** is the most compact and common. **UA JSON** and **UA XML** are alternatives, mainly for HTTPS/WebSockets and PubSub JSON. |
| **SecureChannel** | Provides message signing and encryption, and a renewable security token. The security mode and policy are negotiated here. |
| **Transport** | Carries the bytes. `opc.tcp` (UA TCP) is the default, with default port 4840. HTTPS and WebSockets are also defined. |

#### Communication Models

| Model | Pattern | Typical use | Notes |
| --- | --- | --- | --- |
| **Client/Server** | Connection-oriented sessions; the client requests, the server responds and notifies | Browsing, reading, writing, method calls, alarms, history, monitoring | Client discovers the model at runtime; supports per-client access control |
| **PubSub** | Publisher sends messages to subscribers without a session | Fast one-to-many distribution, controller-to-controller exchange, cloud ingestion | Transports include UDP multicast, Ethernet Layer 2 (including with TSN), and brokers (MQTT, AMQP); encodings are UADP (binary) and JSON |

#### Session Establishment

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP connect, Hello message
    S-->>C: Acknowledge message (buffer sizes)
    C->>S: GetEndpoints
    S-->>C: EndpointDescriptions (URL, security mode and policy, user token policies, server certificate)
    C->>S: OpenSecureChannel (security mode and policy chosen)
    S-->>C: SecureChannel id, token, revised lifetime
    C->>S: CreateSession (client certificate, requested timeout)
    S-->>C: Session id, authentication token, server nonce
    C->>S: ActivateSession (user identity token)
    S-->>C: Session activated
    C->>S: CreateSubscription
    S-->>C: Subscription id, revised intervals
    C->>S: CreateMonitoredItems
    S-->>C: Monitored item ids, revised sampling and queue settings
    loop Publishing
        C->>S: Publish request (with acknowledgments)
        S-->>C: Publish response (notifications or keep-alive)
    end
    C->>S: CloseSession, CloseSecureChannel
```

Key behaviors:

- **Endpoint discovery:** `GetEndpoints` returns every combination of URL, security mode, security policy, and accepted user token type the server offers. The client selects one that matches its own security requirements.
- **SecureChannel token lifetime:** The server revises the requested lifetime. Clients are expected to renew the token before it expires, commonly at about 75 % of the lifetime.
- **Session timeout:** If no service call arrives before the session timeout, the server closes the session and releases its resources, including subscriptions.
- **Publish model:** The client keeps `Publish` requests queued at the server. The server answers one whenever it has notifications or a keep-alive due. This design lets the server send data through firewalls that allow only client-initiated connections.

#### Service Sets

| Service set | Main services | Purpose |
| --- | --- | --- |
| **Discovery** | `FindServers`, `GetEndpoints`, `RegisterServer2` | Find servers and their endpoints |
| **SecureChannel** | `OpenSecureChannel`, `CloseSecureChannel` | Establish and manage the secure connection |
| **Session** | `CreateSession`, `ActivateSession`, `CloseSession`, `Cancel` | Application-level context and user authentication |
| **NodeManagement** | `AddNodes`, `DeleteNodes`, `AddReferences`, `DeleteReferences` | Modify the address space (rarely enabled on PLCs) |
| **View** | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Navigate the address space |
| **Attribute** | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access attribute values, including history |
| **Method** | `Call` | Invoke server-side functions |
| **MonitoredItem** | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode`, `SetTriggering`, `DeleteMonitoredItems` | Define what to watch |
| **Subscription** | `CreateSubscription`, `ModifySubscription`, `SetPublishingMode`, `Publish`, `Republish`, `DeleteSubscriptions` | Deliver changes and events |
| **Query** | `QueryFirst`, `QueryNext` | Rarely implemented |

---

### Security Architecture

OPC UA security operates at the **application** layer and is independent of the transport.

| Element | Description |
| --- | --- |
| **Security mode** | `None`, `Sign`, or `SignAndEncrypt`. Use `SignAndEncrypt` in production. |
| **Security policy** | Defines the cryptographic algorithms. Current policies use SHA-256-based algorithms, for example `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, and `Aes256_Sha256_RsaPss`. `Basic128Rsa15` and `Basic256` are deprecated. Newer specification releases also define elliptic-curve policies, though support varies by product [Unverified: confirm availability in the target product]. |
| **Application instance certificate** | An X.509 certificate identifying each client or server application instance. It includes the `ApplicationUri` and the host name or IP address in the Subject Alternative Name. |
| **Trust list** | The set of trusted certificates or trusted CAs a server or client uses to validate peers. Untrusted certificates are typically moved to a "rejected" store until an administrator approves them. |
| **User identity token** | `Anonymous`, `UserName` (password), `X509` (user certificate), or `IssuedToken` (for example a token from an identity provider). |
| **Role-based authorization** | Well-known roles include Anonymous, AuthenticatedUser, Observer, Operator, Engineer, Supervisor, ConfigureAdmin, and SecurityAdmin. Roles map to permissions on nodes, such as browse, read, write, and call. |
| **Auditing** | Servers can emit audit events for sessions, certificate operations, node changes, and writes. |
| **Certificate management** | A Global Discovery Server (GDS) can distribute certificates and trust lists (push or pull model). |

**Layers of access control on a node** (evaluated together):

1. The node's **access-level bits** (Variable) or **Executable** flag (Method), which describe what the node supports.
2. The **user-specific** variants (`UserAccessLevel`, `UserExecutable`), which reflect what the authenticated user may do.
3. **RolePermissions** and **AccessRestrictions** (for example, "encryption required"), where implemented.

**Security guidance**

- Disable the `None` security mode and anonymous access on production endpoints unless a specific risk assessment permits them.
- Give every application a unique certificate with the correct host name and `ApplicationUri`. Do not reuse self-signed certificates across devices.
- Manage the certificate lifecycle: track expiry dates and define the renewal and revocation process.
- Follow the least-privilege principle. Read-only accounts for monitoring clients, and dedicated roles for anything that can write or call methods.
- Firewalling and network segmentation still apply. Restrict access to the OPC UA port to the required clients only.

---

### Discovery and Endpoints

- An **EndpointDescription** contains the endpoint URL (for example `opc.tcp://plc01.plant.example:4840`), the server certificate, the security mode and policy, the accepted user token policies, and a security level ranking.
- A **Local Discovery Server (LDS)** on a host lets clients find registered servers. **LDS-ME** adds multicast DNS discovery on the local network. A **GDS** adds central registration and certificate management.
- Embedded PLC servers often skip discovery services and expect the client to be configured with the endpoint URL directly.
- Clients should check that the server certificate presented in `GetEndpoints` matches the one used on the secure channel, to prevent endpoint spoofing.

---

### Address Space Model

The **address space** is the set of nodes a server makes available. It is a **directed graph**, mostly organized as a hierarchy, with additional cross-links.

#### Nodes, Node Classes, and Attributes

Every node has a **node class**. Each node class defines the **attributes** the node carries.

| Node class | Represents | Notable attributes (beyond the common ones) |
| --- | --- | --- |
| **Object** | An entity such as a machine, unit, or folder | `EventNotifier` |
| **Variable** | A value with a data type | `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing` |
| **Method** | A callable function | `Executable`, `UserExecutable` |
| **ObjectType** | A template for Objects | `IsAbstract` |
| **VariableType** | A template for Variables | `Value`, `DataType`, `ValueRank`, `IsAbstract` |
| **ReferenceType** | Defines a kind of relationship | `IsAbstract`, `Symmetric`, `InverseName` |
| **DataType** | Defines a data type | `IsAbstract`, `DataTypeDefinition` |
| **View** | A subset of the address space | `ContainsNoLoops`, `EventNotifier` |

**Common attributes** on all nodes are `NodeId`, `NodeClass`, `BrowseName`, `DisplayName`, and optionally `Description`, `WriteMask`, `UserWriteMask`, `RolePermissions`, `UserRolePermissions`, and `AccessRestrictions`.

| Attribute | AttributeId | Attribute | AttributeId |
| --- | --- | --- | --- |
| NodeId | 1 | Value | 13 |
| NodeClass | 2 | DataType | 14 |
| BrowseName | 3 | ValueRank | 15 |
| DisplayName | 4 | ArrayDimensions | 16 |
| Description | 5 | AccessLevel | 17 |
| EventNotifier | 12 | UserAccessLevel | 18 |
| MinimumSamplingInterval | 19 | Historizing | 20 |
| Executable | 21 | DataTypeDefinition | 23 |

**AccessLevel bits** (Variable): `CurrentRead`, `CurrentWrite`, `HistoryRead`, `HistoryWrite`, `SemanticChange`, `StatusWrite`, and `TimestampWrite`. A plain read-only process value typically has `CurrentRead` only.

**ValueRank** describes dimensionality: `-1` scalar, `1` one-dimensional array, `n > 1` n-dimensional array, `0` one or more dimensions, `-2` any, `-3` scalar or one-dimensional array.

#### NodeIds and Namespaces

A **NodeId** identifies a node within a server. It has a **namespace index** and an **identifier** of one of four types:

| Identifier type | Notation example |
| --- | --- |
| Numeric | `ns=2;i=5001` |
| String | `ns=2;s=Line3.Filler01.Speed` |
| GUID | `ns=2;g=09087e75-8e5e-499b-954f-f2a9603db28a` |
| Opaque (ByteString) | `ns=2;b=M/RbKBsRVkePCePcx24oRA==` |

- **Namespace 0** is reserved for the OPC UA specification itself (for example `i=85` is the `Objects` folder, and `i=2253` is the `Server` object).
- The **namespace index** is only a short-hand into the server's `NamespaceArray` (Server object property), which lists **namespace URIs**. **The index for a given URI can differ between servers, and can change after a server restart or model change.** Clients must resolve indexes from the URI at connection time, and should persist URIs (through an `ExpandedNodeId`) rather than raw indexes.
- A **BrowseName** is a `QualifiedName` (namespace index plus name). It is the stable identifier used in browse paths and in type definitions. A **DisplayName** is a `LocalizedText` intended for humans and can be translated.

#### References

**References** are typed, directed links between nodes. A reference has a **source**, a **target**, and a **ReferenceType**. ReferenceTypes are themselves nodes and form their own type hierarchy.

| Reference type | NodeId | Category | Meaning |
| --- | --- | --- | --- |
| `HierarchicalReferences` | i=33 | Abstract, hierarchical | Base for hierarchy-forming references |
| `Organizes` | i=35 | Hierarchical | Folder-like grouping |
| `Aggregates` | i=44 | Hierarchical (abstract) | "Part-of" relationships |
| `HasComponent` | i=47 | Aggregates | Object or Variable is a component of another node |
| `HasProperty` | i=46 | Aggregates | Property (a describing Variable) of a node |
| `HasSubtype` | i=45 | Hierarchical | Type inheritance |
| `HasEventSource` | i=36 | Hierarchical | Node is a source of events |
| `HasNotifier` | i=48 | Hierarchical | Notifier hierarchy for events |
| `HasTypeDefinition` | i=40 | Non-hierarchical | Instance to its type |
| `HasModellingRule` | i=37 | Non-hierarchical | Instance declaration to its modelling rule |
| `HasEncoding` | i=38 | Non-hierarchical | Data type to its encodings |
| `GeneratesEvent` | i=41 | Non-hierarchical | Node or method can generate an event type |

Because references are typed, a client can browse only the references it cares about (for example `HasComponent` and subtypes) and ignore the rest. The `Browse` service accepts a reference type, a direction (forward, inverse, both), and an option to include subtypes.

#### Standard Root Structure

```text
Root (i=84)
├── Objects (i=85)                 process data and devices; the Server object lives here
│   ├── Server (i=2253)            server status, capabilities, diagnostics, NamespaceArray
│   └── ... vendor and application objects
├── Types (i=86)
│   ├── ObjectTypes (i=88)         BaseObjectType (i=58) and subtypes
│   ├── VariableTypes (i=89)       BaseVariableType and subtypes
│   ├── DataTypes (i=90)           BaseDataType and subtypes
│   ├── ReferenceTypes (i=91)      References and subtypes
│   └── EventTypes (i=3048)        BaseEventType (i=2041) and subtypes
└── Views (i=87)
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 480" width="920" height="480" font-family="sans-serif" font-size="11" stroke="currentColor" fill="none">
<title>Address Space Example (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="20" font-size="14" font-weight="bold">Address Space Example (svg_diagram)</text>
<text x="80" y="224" text-anchor="middle">Root (i=84)</text>
<text x="240" y="114" text-anchor="middle">Objects (i=85)</text>
<text x="240" y="354" text-anchor="middle">Types (i=86)</text>
<text x="400" y="114" text-anchor="middle">Line3 (Folder)</text>
<text x="400" y="354" text-anchor="middle">ObjectTypes</text>
<text x="560" y="114" text-anchor="middle">Filler01 (Object)</text>
<text x="565" y="354" text-anchor="middle">BaseObjectType</text>
<text x="825" y="52" text-anchor="middle">Speed (AnalogItemType)</text>
<text x="825" y="102" text-anchor="middle">MotorTemp (AnalogItemType)</text>
<text x="825" y="152" text-anchor="middle">State (enumeration)</text>
<text x="825" y="202" text-anchor="middle">Start() (Method)</text>
<text x="740" y="240" text-anchor="start">HasComponent (children of Filler01)</text>
<text x="700" y="290" text-anchor="start">HasTypeDefinition</text>
<text x="590" y="402" text-anchor="start">HasSubtype</text>
<text x="780" y="434" text-anchor="middle">FillerType (ns=1;i=1001)</text>
<text x="20" y="468">Solid arrows are hierarchical references (Organizes, HasComponent, HasSubtype). The dashed arrow is HasTypeDefinition.</text>
</g>
<rect x="20" y="200" width="120" height="40" />
<rect x="180" y="90" width="120" height="40" />
<rect x="180" y="330" width="120" height="40" />
<rect x="340" y="90" width="120" height="40" />
<rect x="340" y="330" width="120" height="40" />
<rect x="500" y="90" width="120" height="40" />
<rect x="500" y="330" width="130" height="40" />
<rect x="740" y="30" width="170" height="36" />
<rect x="740" y="80" width="170" height="36" />
<rect x="740" y="130" width="170" height="36" />
<rect x="740" y="180" width="170" height="36" />
<rect x="680" y="410" width="200" height="40" />
<line x1="140" y1="212" x2="178" y2="115" marker-end="url(#asArr)" />
<line x1="140" y1="228" x2="178" y2="345" marker-end="url(#asArr)" />
<line x1="300" y1="110" x2="338" y2="110" marker-end="url(#asArr)" />
<line x1="460" y1="110" x2="498" y2="110" marker-end="url(#asArr)" />
<line x1="300" y1="350" x2="338" y2="350" marker-end="url(#asArr)" />
<line x1="460" y1="350" x2="498" y2="350" marker-end="url(#asArr)" />
<line x1="620" y1="105" x2="738" y2="48" marker-end="url(#asArr)" />
<line x1="620" y1="110" x2="738" y2="98" marker-end="url(#asArr)" />
<line x1="620" y1="115" x2="738" y2="148" marker-end="url(#asArr)" />
<line x1="620" y1="120" x2="738" y2="198" marker-end="url(#asArr)" />
<line x1="600" y1="370" x2="700" y2="408" marker-end="url(#asArr)" />
<line x1="600" y1="130" x2="780" y2="408" stroke-dasharray="6,4" marker-end="url(#asArr)" />
</svg>

---

### Type System and Instantiation

OPC UA models are **type-driven**. A type defines the structure once, and instances follow it.

#### ObjectTypes and VariableTypes

- An **ObjectType** declares the components (sub-Objects, Variables, Methods, Properties) that all instances have.
- An **instance declaration** is a child node of a type. A **modelling rule** attached to it states whether an instance must, may, or can repeat it.

| Modelling rule | Meaning |
| --- | --- |
| **Mandatory** | Every instance must have this child. |
| **Optional** | An instance may have this child. |
| **MandatoryPlaceholder** | Instances have one or more children matching this pattern (names are instance-specific). |
| **OptionalPlaceholder** | Instances have zero or more matching children. |
| **ExposesItsArray** | Marks a variable whose array elements are exposed as children. |

- **Subtyping** uses `HasSubtype`. A subtype inherits the parent's instance declarations and can add more. It can also narrow types (for example, a more specific data type). Abstract types cannot be instantiated.
- **Clients can treat an instance as its supertype.** A client that understands `DeviceType` can work with any device subtype, which is the basis of interoperability through companion specifications.
- A **VariableType** defines the structure of a Variable, for example `AnalogItemType`, which has mandatory or optional properties `EURange`, `EngineeringUnits`, and `InstrumentRange`.

```mermaid
flowchart TD
    BOT["BaseObjectType"] --> FOLD["FolderType"]
    BOT --> SMT["StateMachineType"]
    BOT --> BET["BaseEventType"]
    BOT --> FIL["FillerType (custom)"]
    BET --> COND["ConditionType"]
    COND --> ACK["AcknowledgeableConditionType"]
    ACK --> ALM["AlarmConditionType"]
    ALM --> LIM["LimitAlarmType"]
    BVT["BaseVariableType"] --> PROP["PropertyType"]
    BVT --> BDV["BaseDataVariableType"]
    BDV --> DIT["DataItemType"]
    DIT --> ANA["AnalogItemType"]
    DIT --> DSC["DiscreteItemType"]
    DSC --> TWO["TwoStateDiscreteType"]
    DSC --> MUL["MultiStateDiscreteType"]
    DSC --> MSV["MultiStateValueDiscreteType"]
```

#### Properties versus Data Variables

|  | **Property** | **Data Variable** |
| --- | --- | --- |
| Purpose | Describes a node (metadata) | Represents contents of the node (process data) |
| Reference | `HasProperty` | `HasComponent` |
| Type definition | `PropertyType` | `BaseDataVariableType` or a subtype |
| Can have child nodes? | No (no `HasProperty` or `HasComponent` children of its own) | Yes |
| Example | `EngineeringUnits`, `EURange`, `InputArguments` | `Speed`, `MotorTemp`, `State` |

Use Properties for descriptive metadata that hardly changes. Use Data Variables for values that clients read, monitor, or historize.

---

### Data Types

#### Built-in Data Types

| Built-in type | Notes |
| --- | --- |
| `Boolean`, `SByte`, `Byte`, `Int16`, `UInt16`, `Int32`, `UInt32`, `Int64`, `UInt64` | Fixed-width integers |
| `Float`, `Double` | IEEE 754 single and double precision |
| `String`, `ByteString`, `XmlElement` | Text and raw bytes |
| `DateTime` | 100 ns ticks since 1601-01-01 00:00:00 UTC |
| `Guid`, `NodeId`, `ExpandedNodeId`, `QualifiedName`, `LocalizedText` | Identity and naming |
| `StatusCode` | 32-bit result and quality code |
| `ExtensionObject` | Container for structured values |
| `DataValue` | Value plus StatusCode plus timestamps |
| `Variant` | Union that carries any built-in type (scalar or array) |
| `DiagnosticInfo` | Detailed diagnostic data |

Abstract data types group these for typing rules: `Number`, `Integer`, `UInteger`, `Enumeration`, and `Structure`.

Converting an OPC UA `DateTime` tick count $T_{ticks}$ to a Unix timestamp in seconds:

$$t_{unix} = \frac{T_{ticks}}{10^{7}} - 11{,}644{,}473{,}600$$

The constant is the number of seconds between 1601-01-01 and 1970-01-01.

#### Structured Data Types and Enumerations

- **Structure DataTypes** describe records with named fields. They are described in the `DataTypeDefinition` attribute of the DataType node. A client can read that description at runtime to decode values without compiled type knowledge. Values travel inside an `ExtensionObject`.
- **Enumeration DataTypes** map integer values to named literals (for example `0 = Idle`, `1 = Running`, `2 = Held`). The names are exposed in an `EnumStrings` or `EnumValues` property (or through the `DataTypeDefinition`).
- **OptionSet** types represent bit-mask flags. **Union** types carry one of several alternative fields.

#### Structure versus Object Component

| Choice | Advantages | Disadvantages | Use when |
| --- | --- | --- | --- |
| **Structure DataType** in one Variable | Read and written as one consistent snapshot; one monitored item | Individual fields cannot be subscribed separately or carry own metadata; the client needs the type definition | The values must be atomically consistent (for example a recipe record) |
| **Object with component Variables** | Each field has own attributes, engineering units, quality, access rights, history | More nodes; the fields are read individually (although a `Read` can batch them) | Fields have separate semantics or independent consumers |

#### DataValue, Quality, and Timestamps

A read or notification delivers a **DataValue**:

| Field | Meaning |
| --- | --- |
| **Value** | The `Variant` containing the value |
| **StatusCode** | Quality of the value (`Good`, `Uncertain`, `Bad`) with detailed sub-code |
| **SourceTimestamp** | When the source (sensor, PLC) captured the value |
| **ServerTimestamp** | When the server obtained or processed the value |
| **SourcePicoseconds / ServerPicoseconds** | Sub-100 ns resolution |

The **StatusCode** is a 32-bit value. The two highest bits encode the severity: `00` Good, `01` Uncertain, `10` Bad.

| StatusCode | Hex value | Meaning |
| --- | --- | --- |
| `Good` | 0x00000000 | Value is valid |
| `Uncertain_LastUsableValue` | 0x40900000 | Value is stale but was the last good one |
| `Bad_NodeIdUnknown` | 0x80340000 | The NodeId is not in the address space |
| `Bad_NotWritable` | 0x803B0000 | The attribute cannot be written |
| `Bad_TypeMismatch` | 0x80740000 | The written value has the wrong data type |
| `Bad_UserAccessDenied` | 0x801F0000 | The user lacks permission |
| `Bad_NoCommunication` | 0x80310000 | Communication with the data source has failed |
| `Bad_WaitingForInitialData` | 0x80320000 | Value not yet available after startup |
| `Bad_Timeout` | 0x800A0000 | Operation timed out |

Verify codes against the official StatusCode list of the specification version in use.

**Design rule for PLC servers:** Set `SourceTimestamp` from the PLC's own clock (or from the moment the data was captured) and set the `StatusCode` to `Bad` or `Uncertain` when a sensor is faulted, a value is forced, or an I/O module is offline. Consumers should not need to guess whether a number can be trusted.

#### Mapping PLC Data Types

| IEC 61131-3 type | Typical OPC UA type | Notes |
| --- | --- | --- |
| `BOOL` | `Boolean` |  |
| `SINT` / `USINT` | `SByte` / `Byte` |  |
| `INT` / `UINT` | `Int16` / `UInt16` |  |
| `DINT` / `UDINT` | `Int32` / `UInt32` |  |
| `LINT` / `ULINT` | `Int64` / `UInt64` |  |
| `REAL` / `LREAL` | `Float` / `Double` |  |
| `BYTE` / `WORD` / `DWORD` | `Byte` / `UInt16` / `UInt32` | Bit strings; check how the vendor exposes them |
| `STRING` / `WSTRING` | `String` | Character encoding conversion is handled by the server |
| `TIME` | Vendor-dependent | Often `Int32`/`UInt32` milliseconds or a `Double` duration; verify |
| `DATE_AND_TIME` | `DateTime` | Verify time zone handling |
| `STRUCT` | Structure DataType or Object with components | Vendor-dependent |
| `ARRAY` | Array with `ValueRank` and `ArrayDimensions` |  |
| Enumeration | Enumeration DataType | Vendor-dependent |

The mapping and its options are product-specific. Confirm them in the PLC vendor's OPC UA server documentation.

---

### Data Access Model

**OPC UA Data Access (Part 8)** defines standard Variable types for process data.

| Type | Additional properties | Use |
| --- | --- | --- |
| `DataItemType` | `Definition`, `ValuePrecision` | Base for automation data |
| `AnalogItemType` | `EURange` (operating range), `EngineeringUnits` (`EUInformation`), `InstrumentRange`, `EuRange` for scaling | Continuous measurements |
| `TwoStateDiscreteType` | `TrueState`, `FalseState` (LocalizedText) | On/off values with labels |
| `MultiStateDiscreteType` | `EnumStrings` | Integer states with text |
| `MultiStateValueDiscreteType` | `EnumValues` | States with defined numeric values and text |

**EUInformation** has `NamespaceUri`, `UnitId`, `DisplayName`, and `Description`. When the namespace is `http://www.opcfoundation.org/UA/units/un/cefact`, `UnitId` is derived from the **UN/CEFACT common code** by concatenating the ASCII codes of its characters. For degrees Celsius (`CEL`):

$$\text{UnitId} = 0x43\,45\,4C = 4{,}408{,}652$$

**Percent deadband** applies only to Variables that have an `EURange`. A monitored item reports a new value when:

$$\left|v_{new} - v_{last}\right| > \frac{p}{100}\,\left(EU_{high} - EU_{low}\right)$$

**Example:** For a temperature with `EURange` = 0 to 200 °C and a 1 % deadband:

$$\frac{1}{100}\times(200-0) = 2\ \text{°C}$$

The value is reported only after it changes by more than 2 °C since the last reported value. An **absolute deadband** uses a fixed engineering-unit difference instead.

---

### Methods

A **Method** node represents a function the server offers. A client invokes it with the `Call` service, passing the **object node** on which the method is invoked, the **method node**, and input arguments.

- Signature is exposed through the properties `InputArguments` and `OutputArguments`, each an array of `Argument` structures (`Name`, `DataType`, `ValueRank`, `ArrayDimensions`, `Description`).
- The method's `Executable` and `UserExecutable` attributes indicate whether it can be called.
- The `Call` result contains a status code, per-argument input results, and the output arguments.

**PLC design guidance for methods**

- A method executes in the server context. For anything that changes the process, the server should only **write a request** to a validated PLC command interface, and the PLC control logic decides whether to act. The method returns the acceptance or rejection reason. Long actions should return immediately and report progress through variables or events, not block the call.
- Restrict the `Call` permission by role. Methods such as `Start`, `Abort`, or `LoadRecipe` should require the Operator or Engineer role.
- Validate every input argument (range, type, mode, interlocks) and return `Bad_InvalidArgument` or a documented result code when rejecting.

---

### Events, Alarms, and Conditions

**Events** are transient notifications generated by a source, for example a state change or a fault. **Conditions** are events with state: they persist and change state until resolved.

| Element | Description |
| --- | --- |
| **BaseEventType** | Base event type with properties `EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `ReceiveTime`, `Message`, and `Severity` (1 to 1000) |
| **EventNotifier** | Attribute on Objects (and Views) indicating they emit events. Clients subscribe to it. |
| **EventFilter** | Select clauses (which event fields to return) plus where clause (which events to accept). Supplied when creating an event monitored item. |
| **ConditionType** | Adds `ConditionName`, `Retain`, `EnabledState`, `Quality`, and condition methods such as `Enable`, `Disable`, `AddComment` |
| **AcknowledgeableConditionType** | Adds `AckedState`, `ConfirmedState`, and methods `Acknowledge` and `Confirm` |
| **AlarmConditionType** | Adds `ActiveState`, `SuppressedState`, `ShelvingState`, and related states |
| **LimitAlarmType** | Adds limits such as `HighHighLimit`, `HighLimit`, `LowLimit`, `LowLowLimit` |
| **Retain** | If `true`, the condition is still of interest and is included in a client's **ConditionRefresh** |

A typical alarm cycle: **Inactive** → **Active/Unacknowledged** → **Active/Acknowledged** → **Inactive/Acknowledged**, with optional confirmation. Each state transition generates an event. When a client subscribes or reconnects, it calls **ConditionRefresh** to receive the current retained conditions.

**PLC guidance:** Alarm semantics (limits, deadbands, delays, priorities) belong in the PLC or alarm management layer. The OPC UA server should expose these states rather than compute them independently in the server layer.

---

### Subscriptions and Monitored Items

Subscriptions are the standard mechanism for efficient data change and event reporting.

```mermaid
flowchart LR
    SRC["Source value in PLC"] --> SAMP["Sampling at the sampling interval"]
    SAMP --> FILT["Filter: status, value, or timestamp trigger with deadband"]
    FILT --> QUE["Monitored item queue: size and discard policy"]
    QUE --> SUB["Subscription: collects notifications each publishing interval"]
    SUB --> PUB["Publish response to client"]
    PUB --> ACK["Client acknowledges in the next Publish request"]
```

| Parameter | Level | Meaning |
| --- | --- | --- |
| **Sampling interval** | Monitored item | How often the server samples the source. A `-1` value means "use the publishing interval." The server revises it to what it can support and never faster than the node's `MinimumSamplingInterval`. |
| **Queue size** | Monitored item | Number of samples buffered between publishes. `1` keeps only the latest. |
| **Discard oldest** | Monitored item | On overflow, drop the oldest (true) or the newest (false) queued sample. |
| **Filter** | Monitored item | `DataChangeFilter` (trigger on Status, Value, or Value plus Timestamp; deadband type and value) or `EventFilter`. |
| **Monitoring mode** | Monitored item | `Disabled`, `Sampling` (queue only), or `Reporting`. |
| **Publishing interval** | Subscription | Period at which the server sends queued notifications. |
| **Max keep-alive count** | Subscription | Number of publishing intervals without data after which the server sends a keep-alive. |
| **Lifetime count** | Subscription | Number of publishing intervals without a `Publish` request after which the server deletes the subscription. The server requires it to be at least three times the keep-alive count. |
| **Max notifications per publish** | Subscription | Limits the size of each response. |
| **Priority** | Subscription | Relative order when several subscriptions compete. |

**Timing relationships**

Keep-alive period and subscription lifetime:

$$T_{keepalive} = N_{keepalive}\,T_{pub}, \qquad T_{lifetime} = N_{lifetime}\,T_{pub}, \qquad N_{lifetime} \ge 3\,N_{keepalive}$$

Samples generated per publishing interval for one item, which determines the minimum queue size to avoid dropping samples when the value changes at every sample:

$$n_{s} = \left\lceil \frac{T_{pub}}{T_{samp}} \right\rceil, \qquad Q_{min} = n_{s}$$

**Example:** $T_{pub} = 1000\ \text{ms}$, $T_{samp} = 100\ \text{ms}$ gives $Q_{min} = 10$.

Worst-case notification rate for a set of monitored items:

$$R_{max} = \sum_{i=1}^{N} \frac{1}{T_{samp,i}}$$

**Example:** 2000 items at $T_{samp} = 500\ \text{ms}$ give $R_{max} = 4000\ \text{notifications/s}$. If only about 10 % of the items change in a typical cycle, the average rate is near 400 notifications/s. With roughly 30 bytes per encoded notification (binary encoding, order of magnitude), that is about 12 kB/s, or 96 kbit/s [Inference: encoded size depends on data type, status, timestamps, and message overhead].

**Reliability features**

- **Sequence numbers** on notifications let the client detect gaps.
- **Acknowledgments** of received sequence numbers are sent inside the next `Publish` request. The server keeps unacknowledged messages available for **Republish**.
- **Transfer of subscriptions** between sessions allows a client to resume after reconnection without losing queued data, if the server supports it and the subscription has not timed out.
- **Server limits:** Every PLC server has limits (sessions, subscriptions, monitored items, and operations per call). The server publishes many of them under `Server/ServerCapabilities/OperationLimits` and related nodes. Query them before sizing a client.

---

### Historical Access and Aggregates

- Servers may store history (or front a historian) and expose it via `HistoryRead`. Variables that record history set `Historizing = true` and the `HistoryRead` access-level bit.
- **Raw** reads return stored values between two times. **Processed** reads return aggregates for defined intervals. Standard aggregates include Average, TimeAverage, Minimum, Maximum, Count, Start, End, Interpolative, and others.
- **Modified** reads and history updates deal with corrected or inserted values and keep an audit trail of edits.
- Events can also be historized.
- Most PLCs do not historize long-term. They expose live data, and an edge device or historian stores the history.

---

### PubSub Architecture

**OPC UA PubSub (Part 14)** distributes data without sessions.

```mermaid
flowchart LR
    subgraph PUB["Publisher"]
        PDS["PublishedDataSet: fields taken from address space variables"]
        DSW["DataSetWriter"]
        WG["WriterGroup: publishing interval, message settings"]
        PC1["PubSubConnection: address and transport"]
    end
    subgraph NET["Network or broker"]
        BR["UDP multicast, Ethernet Layer 2 with TSN, MQTT broker, AMQP broker"]
    end
    subgraph SUB["Subscriber"]
        PC2["PubSubConnection"]
        RG["ReaderGroup"]
        DSR["DataSetReader: filters by PublisherId, WriterGroupId, DataSetWriterId"]
        SDS["SubscribedDataSet: target variables"]
    end
    PDS --> DSW
    DSW --> WG
    WG --> PC1
    PC1 --> BR
    BR --> PC2
    PC2 --> RG
    RG --> DSR
    DSR --> SDS
```

| Concept | Description |
| --- | --- |
| **PublishedDataSet** | Named list of fields (variables or events) to publish, with metadata (`DataSetMetaData`). |
| **DataSetWriter / DataSetReader** | Writes one DataSet into messages / receives messages for a matching DataSet. |
| **WriterGroup / ReaderGroup** | Groups that share publishing interval, message settings, security, and transport. |
| **NetworkMessage** | The transport-level message. It can contain one or more `DataSetMessages`. |
| **UADP** | Compact binary message encoding, used with UDP and Ethernet and optionally with brokers. |
| **JSON** | Text encoding, commonly used with MQTT and AMQP. |
| **Message types** | Key frame (all fields), delta frame (changed fields), event, and keep-alive. |
| **Security** | Messages can be signed and encrypted. A **Security Key Service (SKS)** distributes keys to publishers and subscribers via security groups. |
| **Configuration** | Through a PubSub configuration model in the address space, or through a vendor-specific file or tool. |

**Client/Server versus PubSub**

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Connection | Session with negotiated security | Connectionless from the publisher's viewpoint |
| Discovery of model | Browse at runtime | DataSet metadata in messages or in configuration |
| Per-client access control | Yes | Group-level keys; no per-subscriber control [Inference: depends on key distribution design] |
| Scalability to many consumers | Server load grows with clients | Load on publisher independent of subscriber count |
| Typical latency | Milliseconds to tens of ms | Can be lower, especially with UADP over UDP or TSN |
| Interactive operations (methods, writes, history) | Yes | No |

Product support for PubSub transports, encodings, and profiles varies. Verify interoperability between the specific publisher and subscriber products before design.

---

### Profiles, Facets, and Conformance

- A **Profile** is a set of **conformance units** that defines which features a product implements. A **Facet** is a smaller, focused feature bundle (for example a security or data access facet).
- Server profiles range from **Nano/Micro Embedded Device** (small feature sets, small memory) through **Embedded** and **Standard** UA server profiles, to full-featured servers. Exact profile names and contents change with versions [Unverified: confirm current profile names in the specification].
- The **Compliance Test Tool (CTT)** from the OPC Foundation verifies conformance. Independent certification labs can issue certificates.
- A device's documentation should list its supported profiles, facets, security policies, maximum sessions, subscriptions, monitored items, and supported companion specifications. Compare these with the application's needs.

---

### Information Modeling

**Information modeling** is the discipline of defining the types, instances, and relationships a server exposes so that clients can understand the data without out-of-band documentation.

#### Companion Specifications

Companion specifications are standardized information models for specific industries or device classes, developed with the OPC Foundation and partner organizations. Examples include:

- **Devices (DI, OPC 10000-100):** common device identification, parameter sets, and topology.
- **Machinery:** identification, monitoring, and state building blocks for machines.
- **PLCopen for IEC 61131-3:** exposing PLC program organization units and variables in a standardized way.
- **PackML** and packaging-related models.
- **Robotics, machine vision, machine tools, plastics and rubber machinery (EUROMAP/Euromap-related), and injection molding.**
- **ISA-95 and Weihenstephan-type models** for production and material information.
- **MTConnect, AutomationML, PROFINET, IO-Link, and FDT** integration models.

Availability, version, and maturity differ by specification. Where a suitable companion specification exists, **derive your own types from its types** instead of inventing new ones.

#### Information Model Design Methodology

1. **Define the use cases:** which clients need which information (monitoring, control, alarms, maintenance, MES).
2. **Search for existing models:** reuse companion specifications and the standard types (`AnalogItemType`, state machine types, `DeviceType`).
3. **Identify the objects:** machines, units, sensors, drives, recipes, operating modes.
4. **Define ObjectTypes** with mandatory and optional instance declarations. Prefer components with clear names.
5. **Choose Variable types and data types:** use engineering units and ranges for measurements. Use enumerations for states. Use structures only where atomic snapshots matter.
6. **Define methods and events/alarms** with clear inputs, outputs, and semantics.
7. **Define your own namespace URI** and version it, for example `http://acme.example/UA/Packaging/`.
8. **Choose the hierarchy of instances** under the `Objects` folder (site, line, machine).
9. **Generate the NodeSet2 XML,** often with a modeling tool, and load it into the server.
10. **Validate** with a generic client (browse, read, subscribe, call) and with conformance tools.
11. **Manage change:** version the model, keep backward compatibility, and document the semantics.

#### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Expose a **curated interface,** not the entire PLC symbol table | Reduces attack surface and prevents consumers from depending on internal variables |
| Use **stable, descriptive BrowseNames** and a consistent naming convention | Browse paths and client configurations rely on names |
| Use **types** for repeated equipment | One definition; consistent structure; clients reuse logic |
| Attach **engineering units and ranges** to measurements | Interpretation without out-of-band documents; enables percent deadband |
| Model **states as enumerations or state machines** | Explicit valid states and transitions |
| Set **access rights** deliberately: read-only by default | Prevents unintended writes |
| Keep **hierarchy depth moderate** | Easier navigation; smaller browse cost |
| Use **`HasProperty` for metadata** and **`HasComponent` for data** | Standard semantics that clients expect |
| **Do not reuse or renumber** NodeIds of published types | Clients and other models may reference them |
| Keep **namespace URIs stable** | The URI is the true identity; indexes are not |
| Prefer **string NodeIds tied to the PLC symbol path** for PLC-derived instances only if the path is stable; otherwise numeric NodeIds | Renaming a PLC variable would otherwise break clients |
| Document the **semantics** of each type (description attributes and an accompanying specification) | Enables independent client development |

#### Example: Modeling a Filler Machine

**Requirement:** Expose a bottle filler with speed, motor temperature, machine state, and good count. Allow an authorized operator to start it with a recipe number. Raise an alarm on high motor temperature.

| Element | Node class | Type / definition | Notes |
| --- | --- | --- | --- |
| `FillerType` | ObjectType | Subtype of `BaseObjectType` | Template for all fillers |
| `Speed` | Variable (component) | `AnalogItemType`, `Double`, `EURange` 0 to 1500, unit rpm | Mandatory, read-only |
| `MotorTemp` | Variable (component) | `AnalogItemType`, `Double`, `EURange` 0 to 200, unit `CEL` | Mandatory, read-only |
| `State` | Variable (component) | Enumeration `FillerStateEnum` | Mandatory; values Idle, Running, Held, Faulted |
| `GoodCount` | Variable (component) | `UInt32` | Mandatory |
| `Start` | Method | Input `RecipeId` (`UInt32`), output `Accepted` (`Boolean`) | Operator role required; PLC validates |
| `MotorOverTemp` | Alarm condition | `ExclusiveLimitAlarmType` or `OffNormalAlarmType` | Optional |
| `Filler01` | Object instance | Type `FillerType`, under `Objects/Line3` | Created in the server |

**Resulting browse tree (Output)**

```text
Objects
└─ Line3                          FolderType
   └─ Filler01                    FillerType
      ├─ Speed                    Double, AnalogItemType, EURange 0..1500, Read
      ├─ MotorTemp                Double, AnalogItemType, EURange 0..200, EngineeringUnits CEL, Read
      ├─ State                    FillerStateEnum, Read
      ├─ GoodCount                UInt32, Read
      └─ Start(RecipeId) -> Accepted   Method, Executable for role Operator
```

#### NodeSet2 XML Fragment

A **NodeSet2** file is an XML serialization of an information model, so that servers and tools can load it. This abbreviated example defines the `FillerType`, one mandatory variable, and an instance. Real models include more attributes (for example `EURange`), further instance declarations, and the `Models` entry for each required model.

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd"
           xmlns:uax="http://opcfoundation.org/UA/2008/02/Types.xsd"
           LastModified="2026-09-30T00:00:00Z">
  <NamespaceUris>
    <Uri>http://acme.example/UA/Packaging/</Uri>
  </NamespaceUris>
  <Models>
    <Model ModelUri="http://acme.example/UA/Packaging/"
           Version="1.0.0" PublicationDate="2026-09-30T00:00:00Z">
      <RequiredModel ModelUri="http://opcfoundation.org/UA/"
                     Version="1.05.03" PublicationDate="2023-12-15T00:00:00Z"/>
    </Model>
  </Models>
  <Aliases>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="UInt32">i=7</Alias>
    <Alias Alias="Organizes">i=35</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
    <Alias Alias="HasModellingRule">i=37</Alias>
  </Aliases>

  <UAObjectType NodeId="ns=1;i=1001" BrowseName="1:FillerType">
    <DisplayName>FillerType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
    </References>
  </UAObjectType>

  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:Speed"
              ParentNodeId="ns=1;i=1001" DataType="Double" AccessLevel="1">
    <DisplayName>Speed</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=2368</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1001</Reference>
    </References>
  </UAVariable>

  <UAObject NodeId="ns=1;s=Line3.Filler01" BrowseName="1:Filler01">
    <DisplayName>Filler01</DisplayName>
    <References>
      <Reference ReferenceType="Organizes" IsForward="false">i=85</Reference>
      <Reference ReferenceType="HasTypeDefinition">ns=1;i=1001</Reference>
    </References>
  </UAObject>
</UANodeSet>
```

Notes on the fragment:

- `ns=1` refers to the first URI in `NamespaceUris` of the file. The server maps it to its own namespace index at load time.
- `i=58` is `BaseObjectType`, `i=2368` is `AnalogItemType`, `i=78` is the `Mandatory` modelling rule, and `i=85` is the `Objects` folder.
- The `Version` and `PublicationDate` in `RequiredModel` must match the base model the server implements. Adjust them to the target server.
- How a server instantiates the child nodes of `Filler01` from the type (automatically, or from explicit instance nodes in the NodeSet) depends on the server and tooling.

Tools that generate or edit NodeSet2 files include the OPC Foundation **UA-ModelCompiler** (model design XML to NodeSet2 and code), and commercial or vendor editors such as UaModeler and SiOME. Availability and features vary.

---

### Working Examples

#### Server Prototype with a Custom Type (Python, asyncua)

This sketch runs a test server on a workstation so a client or model can be prototyped before touching a PLC. It uses the open-source `asyncua` library. Method names and behavior can change between versions, so verify against the installed version.

```python
import asyncio
from asyncua import Server, ua


async def start_cmd(parent, recipe_id):
    # In a real PLC server this would write a request register that the PLC logic validates.
    accepted = 0 < recipe_id < 100
    return [ua.Variant(accepted, ua.VariantType.Boolean)]


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/acme/")
    server.set_server_name("Acme Demo Server")
    idx = await server.register_namespace("http://acme.example/UA/Packaging/")

    # 1. Type definition: FillerType with two mandatory variables
    filler_type = await server.nodes.base_object_type.add_object_type(idx, "FillerType")
    speed_decl = await filler_type.add_variable(idx, "Speed", 0.0)
    await speed_decl.set_modelling_rule(True)         # Mandatory
    temp_decl = await filler_type.add_variable(idx, "MotorTemp", 20.0)
    await temp_decl.set_modelling_rule(True)

    # 2. Instance under Objects/Line3
    line3 = await server.nodes.objects.add_folder(idx, "Line3")
    filler = await line3.add_object(idx, "Filler01", filler_type)
    speed = await filler.get_child([f"{idx}:Speed"])
    temp = await filler.get_child([f"{idx}:MotorTemp"])

    # 3. Method
    await filler.add_method(idx, "Start", start_cmd,
                            [ua.VariantType.UInt32], [ua.VariantType.Boolean])

    # 4. Simulated process values
    async with server:
        n = 0
        while True:
            await speed.write_value(1180.0 + (n % 10))
            await temp.write_value(60.0 + 0.1 * (n % 50))
            n += 1
            await asyncio.sleep(0.5)


asyncio.run(main())
```

#### Client: Browse, Read, Subscribe, Call

```python
import asyncio
from asyncua import Client, ua

URI = "http://acme.example/UA/Packaging/"


class Handler:
    def datachange_notification(self, node, val, data):
        # data.monitored_item.Value carries the DataValue with status and timestamps
        print("change:", node, val)


async def main():
    client = Client("opc.tcp://localhost:4840/acme/")
    # For production, configure security, for example:
    # await client.set_security_string("Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem")
    async with client:
        idx = await client.get_namespace_index(URI)     # resolve index from the URI

        filler = await client.nodes.objects.get_child([f"{idx}:Line3", f"{idx}:Filler01"])
        speed = await filler.get_child([f"{idx}:Speed"])

        dv = await speed.read_data_value()               # value, status, timestamps
        print(dv.Value.Value, dv.StatusCode, dv.SourceTimestamp)

        for child in await filler.get_children():        # browse one level
            print((await child.read_browse_name()).Name)

        sub = await client.create_subscription(500, Handler())   # 500 ms publishing interval
        await sub.subscribe_data_change(speed)

        result = await filler.call_method(f"{idx}:Start", 42)    # method call
        print("Start accepted:", result)

        await asyncio.sleep(5)
        await sub.delete()


asyncio.run(main())
```

**Output** (illustrative)

```text
1180.0 Good 2026-09-30 06:14:47.123456
Speed
MotorTemp
Start
change: ns=2;i=2003 1181.0
change: ns=2;i=2003 1182.0
Start accepted: True
```

Actual output format depends on the library version and the server.

---

### Implementing OPC UA on a PLC

| Topic | Guidance |
| --- | --- |
| **Enabling the server** | Most modern controllers enable the OPC UA server through configuration (licensing may apply). Confirm that it can be disabled when unused. |
| **Choosing what to expose** | Use a symbol or interface configuration that selects specific variables, structures, or a dedicated interface data block. Keep internal working variables private. |
| **Companion specifications** | Some controllers load NodeSet files ("server interfaces") so the PLC exposes a companion-specification-conformant model. Check supported specification versions. |
| **Access rights** | Set read-only versus read/write per variable. Prefer request registers for commands over direct writes. |
| **Limits** | Check maximum sessions, subscriptions, monitored items, minimum sampling and publishing intervals, and the impact on CPU load and scan time. |
| **Security** | Import the certificates, manage the trust list, disable the `None` mode, disable anonymous access, and set up users with roles. |
| **Time** | Synchronize the PLC clock (NTP or PTP) so `SourceTimestamp` values are meaningful across systems. |
| **Consistency** | The server reads variables asynchronously to the scan. Values of a structure may be read at different scan cycles unless the platform provides consistent access (for example, reading a structure as a single node). Verify how the platform behaves. |
| **Network** | Place the PLC in a segmented network. Allow only the required clients and use firewall rules on port 4840 (or the configured port). |
| **Diagnostics** | Use `ServerDiagnostics` nodes and the PLC diagnostic buffer to see sessions, subscriptions, and errors. |

**Design rule:** The control program must not depend on any OPC UA client being present. If the server, network, or all clients fail, the control behavior must be unchanged.

---

### Redundancy

- **Server redundancy** modes are advertised in the `ServerRedundancy` nodes. **Non-transparent** redundancy means the client knows about several servers and switches between them, using the `ServiceLevel` value (0 to 255, higher is healthier) and the `RedundantServerArray`. Modes are cold, warm, and hot. **Transparent** redundancy hides the failover behind a single endpoint.
- **Client redundancy** lets several clients act as one logical client.
- Redundant PLC pairs often expose separate servers per controller or a virtual address. Verify vendor behavior, including subscription continuity after failover.

---

### Testing and Diagnostics

| Tool type | Examples | Use |
| --- | --- | --- |
| **Generic OPC UA clients** | UaExpert, Prosys OPC UA Browser, and similar | Browse, read, write, subscribe, call, view events |
| **SDKs and stacks** | open62541, Eclipse Milo, node-opcua, `asyncua`, the OPC Foundation .NET Standard stack, commercial stacks | Build custom clients and servers |
| **Model tools** | UA-ModelCompiler, UaModeler, SiOME | Create and validate information models |
| **Conformance** | OPC Foundation CTT and certification labs | Verify profile conformance |
| **Packet analysis** | Wireshark with the OPC UA dissector | Examine handshakes and message flow (encrypted payloads cannot be inspected without keys) |

**Commissioning checklist**

1. Confirm the endpoint URL, security mode, and policy. Reject `None` on production endpoints.
2. Exchange and trust certificates. Verify host name and `ApplicationUri`.
3. Read `NamespaceArray` and verify the expected namespace URIs exist.
4. Browse the model and compare it with the design (names, types, units, ranges).
5. Read each variable and compare the value, status, and source timestamp with the PLC.
6. Test the write and method permissions for each role: allowed roles succeed, others get `Bad_UserAccessDenied`.
7. Test invalid writes (out of range, wrong type) and verify rejection.
8. Create the intended subscriptions. Check the revised intervals, queue sizes, and deadbands.
9. Load test: full set of monitored items, all clients. Measure PLC CPU load, scan time, and network use.
10. Disconnect and reconnect clients. Verify session timeout, subscription transfer, and `ConditionRefresh`.
11. Restart the PLC and verify the address space is restored with the same URIs and stable NodeIds.
12. Verify the time synchronization and that stale or faulted values carry `Uncertain` or `Bad` status.
13. Confirm that removing all OPC UA clients or disabling the server leaves control behavior unchanged.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Storing raw namespace **indexes** in client configuration | Clients break when the server's `NamespaceArray` order changes | Store namespace URIs and resolve indexes at connection time |
| Using the `None` security mode or anonymous access in production | Data can be read, altered, or spoofed | `SignAndEncrypt`, authenticated users, role-based rights |
| Exposing the whole PLC symbol table | Large attack surface; fragile client dependencies | Curated interface with documented types |
| Direct client writes to control variables | Unvalidated changes to the process | Request registers or methods with PLC-side validation |
| Ignoring `StatusCode` | Bad or stale values treated as good | Always evaluate quality; propagate it in the PLC |
| Missing `SourceTimestamp` or unsynchronized PLC clock | Events cannot be ordered across systems | Set source timestamps; synchronize the time |
| Sampling faster than needed | High CPU and network load | Set sampling based on process dynamics; use deadbands |
| Queue size 1 with fast-changing values and slow publishing | Lost intermediate samples | Size the queue as $\lceil T_{pub}/T_{samp}\rceil$ or more when all samples matter |
| Too many sessions or monitored items for the PLC | Rejected requests or increased scan time | Read the server's limits; aggregate through a gateway |
| Hostname or `ApplicationUri` mismatch in certificates | Connection failures | Generate certificates with the correct SAN entries |
| Certificate expiry | Sudden loss of connectivity | Track expiry dates; define renewal procedures |
| Using very large arrays or many small structures | High message size and encoding cost | Batch appropriately; avoid unnecessary structure depth |
| Changing NodeIds or type definitions between releases | Breaks existing clients | Freeze published NodeIds; version the model |
| Modeling everything as generic `Double` variables without units | Data cannot be interpreted | Use Data Access types with units and ranges |
| Assuming all servers support all features | Interoperability failures | Check profiles, facets, and supported companion specification versions |
| Polling with `Read` instead of subscriptions | Wasted bandwidth and load | Use subscriptions with deadbands |

---

**Conclusion**

OPC UA combines a secure, layered communication architecture with a rich, type-based information model. The architecture provides sessions, service sets, encoded messages, SecureChannel security, and both client/server and publish/subscribe patterns. The information model uses the address space of nodes and references, types with instance declarations and modelling rules, Data Access variables with units and ranges, methods, events, and alarms. For PLC applications, the practical approach is to expose a curated, well-typed interface with reliable quality and source timestamps, and to keep write access behind PLC-side validation. Reuse companion specifications wherever they exist, and secure every endpoint with certificates, encryption, and role-based access. Test the model, subscriptions, limits, and failure behavior on the actual platform, because capabilities and limits vary by vendor, model, firmware, and specification version.

**Related Topics**

- OPC UA security in depth: certificate management, GDS, and role-based permissions
- OPC UA PubSub configuration with MQTT, UDP, and TSN
- Companion specifications: DI, Machinery, PLCopen for IEC 61131-3, PackML, Robotics
- NodeSet2 authoring and UA-ModelCompiler workflows
- OPC UA state machines and Programs
- Alarms and Conditions implementation on PLCs
- Historical Access and Aggregates
- OPC UA to MQTT gateways and Sparkplug integration
- OPC UA Field eXchange (UAFX) and controller-to-controller communication
- Time-Sensitive Networking for deterministic industrial Ethernet
- Asset Administration Shell and its mapping to OPC UA
- Performance sizing of PLC OPC UA servers
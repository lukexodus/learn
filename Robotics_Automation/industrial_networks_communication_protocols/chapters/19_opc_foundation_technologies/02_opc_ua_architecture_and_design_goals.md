## OPC UA Architecture and Design Goals


### Background and Scope

**OPC Unified Architecture (OPC UA)** is the platform-independent, service-oriented successor to the COM-based OPC specifications. It is published by the OPC Foundation and standardized internationally as **IEC 62541**. **OPC Classic** (DA, HDA, A&E) relies on Microsoft's Component Object Model (COM) and its distributed extension DCOM, which ties it to Windows and to complex per-machine security configuration. OPC UA removes that dependency and adds a built-in security model, an extensible information model, and multiple transport options.

The first UA specifications were released around 2006 to 2008, and the IEC 62541 series followed. The specification has since continued to evolve in the 1.05.x series with new parts, companion specifications, and security profiles. [Unverified] The exact latest revision number should be checked against the OPC Foundation's specification archive.

**Key Points**

- OPC UA is a **set of specifications**, not one protocol. It separates *what* is exchanged (information model and abstract services) from *how* it is exchanged (encodings, transports, security mappings).
- It supports two communication paradigms: **Client/Server** (request/response with subscriptions) and **Publish/Subscribe** (PubSub).
- It runs on Windows, Linux, macOS, real-time operating systems, PLC firmware, and microcontrollers, and supports native code, .NET, Java, Python, Go, Rust, and others.
- Security is mandatory in the design. The specification requires secure endpoints to be supported, although deployments may still configure an insecure endpoint.

---

### Design Goals

The UA design goals respond directly to the limitations that operators and vendors experienced with COM-based integration.

| Design goal | Meaning | Mechanism in OPC UA |
| --- | --- | --- |
| **Platform independence** | No dependence on one operating system, language, or vendor runtime | Abstract service definitions plus standardized wire mappings (binary, XML, JSON over TCP, HTTPS, WebSockets) |
| **Scalability** | Suits sensors and embedded devices through to enterprise and cloud systems | Profiles and facets (small embedded server through full-featured server), PubSub for one-to-many |
| **Security** | Authentication, authorization, confidentiality, integrity, auditability | X.509 application certificates, secure channel, signed and encrypted messages, user authentication, role-based access, audit events |
| **Firewall friendliness** | Work across network boundaries without opening large dynamic port ranges | Single well-known TCP port (default 4840 for `opc.tcp`), HTTPS-based option, outbound connections from clients |
| **Reliability and availability** | Survive connection loss and server failure | Session and subscription recovery, republish, keep-alives, server and client redundancy models |
| **Information modeling** | Express not only values but meaning, structure, and relationships | Typed address space, node classes, references, object and variable types, companion specifications |
| **Extensibility** | Add new features and domain models without breaking interoperability | Namespaces, extensible data types, versioned specification parts, new profiles and mappings |
| **Interoperability and conformance** | Multi-vendor products that work together | Profiles, conformance units, test tools, certification |
| **Backward compatibility with Classic** | Protect investment in existing servers and clients | Wrapper and proxy products, mapping of DA, HDA, and A&E concepts to UA equivalents |
| **Performance** | Efficient use of network and CPU | Compact binary encoding, batched service calls, monitored-item sampling and filtering, message chunking |

**Comparison with OPC Classic**

| Aspect | OPC Classic | OPC UA |
| --- | --- | --- |
| Platform | Windows only (COM/DCOM) | Platform independent |
| Transport | DCOM (DCE/RPC, dynamic ports) | `opc.tcp`, HTTPS, WebSockets, UDP/MQTT/AMQP for PubSub |
| Security | DCOM permissions and authentication levels | Certificates, secure channel, user tokens, roles |
| Data model | Flat or simple hierarchical item IDs, separate address spaces per specification | Unified, typed, semantically rich address space |
| Specifications | Separate DA, HDA, A&E, each a distinct interface set | Integrated data access, history, and alarms & conditions on one address space |
| Discovery | `OPCEnum` with registry lookup | Discovery services (Local, Multicast, Global Discovery Server) |
| Callbacks | Server calls client (connection inversion) | Client-initiated `Publish` requests; the client keeps the outbound connection |

---

### Layered Specification Architecture

The architecture separates abstract definitions from concrete mappings. The same abstract services can therefore be carried over different transports and encodings without changing application logic.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA Layered Specification Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" stroke="#999999" />
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OPC UA Layered Specification Architecture (svg_diagram)</text>
<rect x="20" y="50" width="600" height="62" rx="6" fill="#fff4e0" stroke="#b7791f" stroke-width="2" />
<text x="320" y="72" text-anchor="middle" font-weight="bold" fill="#7b4a0a">Information Models</text>
<text x="320" y="92" text-anchor="middle" fill="#111111">OPC UA base types | Companion specifications | Vendor and site-specific models</text>
<rect x="20" y="122" width="600" height="80" rx="6" fill="#eef4ff" stroke="#3b5ea8" stroke-width="2" />
<text x="320" y="144" text-anchor="middle" font-weight="bold" fill="#1d3a78">Address Space Model and Abstract Services</text>
<text x="320" y="164" text-anchor="middle" fill="#111111">Nodes, References, Attributes | Browse, Read, Write, Call, HistoryRead</text>
<text x="320" y="184" text-anchor="middle" fill="#111111">Subscriptions, MonitoredItems, Sessions, Discovery, Alarms and Conditions</text>
<rect x="20" y="212" width="600" height="110" rx="6" fill="#effaf0" stroke="#3b8a4a" stroke-width="2" />
<text x="320" y="234" text-anchor="middle" font-weight="bold" fill="#1f5a2b">Mappings (Concrete Protocol Stack)</text>
<rect x="35" y="246" width="170" height="60" rx="4" fill="#ffffff" stroke="#3b8a4a" />
<text x="120" y="270" text-anchor="middle" fill="#111111">Data Encoding</text>
<text x="120" y="290" text-anchor="middle" fill="#111111">Binary | XML | JSON</text>
<rect x="225" y="246" width="170" height="60" rx="4" fill="#ffffff" stroke="#3b8a4a" />
<text x="310" y="270" text-anchor="middle" fill="#111111">Secure Conversation</text>
<text x="310" y="290" text-anchor="middle" fill="#111111">Sign | Sign and Encrypt</text>
<rect x="415" y="246" width="190" height="60" rx="4" fill="#ffffff" stroke="#3b8a4a" />
<text x="510" y="270" text-anchor="middle" fill="#111111">Transport</text>
<text x="510" y="290" text-anchor="middle" fill="#111111">opc.tcp | HTTPS | WebSockets</text>
<rect x="20" y="332" width="600" height="50" rx="6" fill="#f3e9f7" stroke="#7d3c98" stroke-width="2" />
<text x="320" y="353" text-anchor="middle" font-weight="bold" fill="#4a1d5c">Network and Platform</text>
<text x="320" y="372" text-anchor="middle" fill="#111111">TCP/IP on Windows, Linux, RTOS, embedded, cloud</text>
<rect x="640" y="50" width="120" height="332" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="700" y="80" text-anchor="middle" font-weight="bold" fill="#8e1e13">Security Model</text>
<text x="700" y="110" text-anchor="middle" fill="#111111">Certificates</text>
<text x="700" y="135" text-anchor="middle" fill="#111111">User auth</text>
<text x="700" y="160" text-anchor="middle" fill="#111111">Authorization</text>
<text x="700" y="185" text-anchor="middle" fill="#111111">Auditing</text>
<text x="700" y="210" text-anchor="middle" fill="#111111">Trust lists</text>
<text x="700" y="250" text-anchor="middle" fill="#8e1e13" font-size="11">spans all layers</text>

<text x="390" y="410" text-anchor="middle" fill="`#111111`">Abstract services are defined once, then mapped onto a chosen</text>

<text x="390" y="430" text-anchor="middle" fill="`#111111`">encoding, security protocol, and transport combination.</text>

<text x="390" y="452" text-anchor="middle" fill="`#111111`">Pub/Sub uses a separate mapping set (UADP, JSON, UDP, MQTT, AMQP).</text>

</svg>

---

### Specification Family (IEC 62541)

The standard is divided into numbered parts. Part numbers are as generally published, but individual parts are revised at different times. Verify the current edition of each part before relying on clause numbers.

| Part | Title (abbreviated) | Content |
| --- | --- | --- |
| 1 | Overview and Concepts | Architecture summary and terminology |
| 2 | Security Model | Threats, security objectives, security architecture |
| 3 | Address Space Model | Nodes, node classes, references, attributes |
| 4 | Services | Abstract service definitions and service sets |
| 5 | Information Model | Base types, standard nodes, server object |
| 6 | Mappings | Encodings, secure conversation, transports |
| 7 | Profiles | Facets, conformance units, profiles |
| 8 | Data Access | Analog, discrete, and array item types, deadband, engineering units |
| 9 | Alarms and Conditions | Alarm state machines, acknowledge, shelving |
| 10 | Programs | Long-running, stateful program execution |
| 11 | Historical Access | History read, update, events |
| 12 | Discovery and Global Services | LDS, LDS-ME, Global Discovery Server, certificate management |
| 13 | Aggregates | Standard aggregate functions |
| 14 | PubSub | Publisher/subscriber model, message mappings |
| 16 | State Machines | Finite state machine base types |
| 18 | Role-Based Security | Roles, identities, permissions |
| 100 | Devices | Device integration model (companion-level specification in the UA family) |

Companion specifications, developed jointly with other organizations (for example industry groups in machine tools, packaging, robotics, and building automation), build domain-specific information models on top of this base.

---

### Address Space Model

The **address space** is the set of nodes a server exposes. It is a **graph**, not a tree: nodes are connected by typed, directed **references**.

#### Node Classes

| NodeClass | Role |
| --- | --- |
| `Object` | Represents a real or abstract entity (a machine, a function block). Contains variables, methods, and other objects. |
| `Variable` | Holds a value (a measurement, a setpoint, a parameter) |
| `Method` | A callable function with input and output arguments |
| `View` | A named subset of the address space for focused browsing |
| `ObjectType` | Template describing the structure of Objects |
| `VariableType` | Template describing the structure of Variables |
| `ReferenceType` | Defines the semantics of a kind of reference |
| `DataType` | Defines the data structure of a variable value |

#### Common Reference Types

| Reference | Meaning |
| --- | --- |
| `Organizes` | Hierarchical grouping (folders) |
| `HasComponent` | An Object or Variable is a component of its parent |
| `HasProperty` | Attaches a descriptive property (engineering range, units) |
| `HasTypeDefinition` | Links an instance to its type |
| `HasSubtype` | Type inheritance |
| `HasEventSource` / `HasNotifier` | Event propagation paths |

#### Attributes

Each node has attributes. Common to all nodes are `NodeId`, `NodeClass`, `BrowseName`, `DisplayName`, and `Description`. A `Variable` also has:

- `Value`: the current data
- `DataType`, `ValueRank`, `ArrayDimensions`: type and shape
- `AccessLevel` / `UserAccessLevel`: read, write, history read/write permissions (the user-specific level reflects the authenticated identity)
- `MinimumSamplingInterval`: fastest sampling the server supports
- `Historizing`: whether the server is collecting history

#### NodeId Structure

A **NodeId** is unique within a server and has three parts:



```
ns=<NamespaceIndex>;<IdentifierType>=<Identifier>
```

| Identifier type | Notation | Example |
| --- | --- | --- |
| Numeric | `i=` | `ns=2;i=5001` |
| String | `s=` | `ns=2;s=Line1.Mixer.Temp` |
| GUID | `g=` | `ns=3;g=09087e75-8e5e-499b-954f-f2a9603db28a` |
| Opaque (ByteString) | `b=` | `ns=4;b=M/RbKBsRVkePCePcx24oRA==` |

The **namespace index** maps to a **namespace URI** held in the server's `NamespaceArray`. Namespace index 0 is always the OPC UA base namespace (`http://opcfoundation.org/UA/`). Other indexes are assigned per server and may differ between servers, so clients should map indexes from URIs at runtime rather than hard-coding them.

#### DataValue and StatusCode

A value read from a variable is returned as a **DataValue**:

| Field | Description |
| --- | --- |
| `Value` | A `Variant` (built-in type or array) |
| `StatusCode` | 32-bit code describing quality and result |
| `SourceTimestamp` | Time at the data source (for example the device) |
| `ServerTimestamp` | Time the server processed the value |

The top two bits of the `StatusCode` give the severity.

| Top bits | Severity |
| --- | --- |
| `00` | Good |
| `01` | Uncertain |
| `10` | Bad |

**Commonly encountered status codes**

| Code | Name | Meaning |
| --- | --- | --- |
| `0x00000000` | `Good` | Operation succeeded |
| `0x800A0000` | `BadTimeout` | Operation timed out |
| `0x80050000` | `BadCommunicationError` | Communication failure |
| `0x80130000` | `BadSecurityChecksFailed` | Message security verification failed |
| `0x801A0000` | `BadCertificateUntrusted` | Certificate not in the trust list |
| `0x801F0000` | `BadUserAccessDenied` | User lacks permission |
| `0x80250000` | `BadSessionIdInvalid` | Session ID not valid |
| `0x80340000` | `BadNodeIdUnknown` | NodeId not in the address space |
| `0x80350000` | `BadAttributeIdInvalid` | Attribute not supported by the node |
| `0x803A0000` | `BadNotReadable` | Variable is not readable |
| `0x803B0000` | `BadNotWritable` | Variable is not writable |
| `0x80740000` | `BadTypeMismatch` | Value type does not match |

Verify exact code values against the published StatusCode table for the specification version in use.

#### Example Address Space Fragment

```mermaid
flowchart LR
    Root["Root"] -- "Organizes" --> Objects["Objects folder"]
    Objects -- "Organizes" --> Line1["Line1 (Object)"]
    Line1 -- "HasComponent" --> Mixer["Mixer (Object)"]
    Mixer -- "HasComponent" --> Temp["Temp (Variable)"]
    Temp -- "HasProperty" --> EURange["EURange (Property)"]
    Temp -- "HasProperty" --> EngUnits["EngineeringUnits (Property)"]
    Temp -- "HasTypeDefinition" --> AnalogType["AnalogItemType"]
    Mixer -- "HasComponent" --> Start["Start (Method)"]
    Mixer -- "HasTypeDefinition" --> MixerType["MixerType (ObjectType)"]
```

---

### Information Model Layering

An **information model** is a set of types, instances, and conventions within the address space that gives data its meaning. Models are layered, and each layer builds on the one below.

| Layer | Provided by | Example content |
| --- | --- | --- |
| **Base** | OPC Foundation (namespace 0) | `BaseObjectType`, `BaseDataVariableType`, `Server` object, built-in data types |
| **Data Access / Alarms / History** | OPC Foundation | `AnalogItemType`, `AlarmConditionType`, `HistoricalDataConfigurationType` |
| **Device and domain companion models** | OPC Foundation with partner organizations | Device identification, machine structure, industry-specific types |
| **Vendor model** | Product vendor | Vendor-specific function blocks and diagnostics |
| **Site model** | Integrator or end user | Plant hierarchy, local naming |

**Key Points**

- Type definitions use inheritance (`HasSubtype`). Clients that understand a base type can still interpret instances of vendor subtypes at the base level.
- Each model is published in its own **namespace**, identified by a URI. Models are distributed as **NodeSet** XML files so tools can import them.
- Modeling the meaning of data in the address space is the largest conceptual difference from OPC Classic, where an item is essentially a named value with quality and timestamp.

---

### Client/Server Communication Architecture

#### Service Sets

The abstract services in Part 4 are grouped into service sets.

| Service set | Representative services | Purpose |
| --- | --- | --- |
| **Discovery** | `FindServers`, `GetEndpoints`, `RegisterServer` | Locate servers and learn their endpoints and security settings |
| **SecureChannel** | `OpenSecureChannel`, `CloseSecureChannel` | Establish and renew the secure communication channel |
| **Session** | `CreateSession`, `ActivateSession`, `CloseSession` | Application-level context and user authentication |
| **NodeManagement** | `AddNodes`, `DeleteNodes`, `AddReferences` | Modify the address space (rarely exposed) |
| **View** | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Navigate and resolve nodes |
| **Attribute** | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access node attributes and history |
| **Method** | `Call` | Invoke methods |
| **MonitoredItem** | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode` | Define what is sampled and how |
| **Subscription** | `CreateSubscription`, `Publish`, `Republish`, `ModifySubscription` | Deliver notifications to the client |
| **Query** | `QueryFirst`, `QueryNext` | Filtered queries over the address space (limited adoption) |

#### Connection Establishment

```mermaid
sequenceDiagram
    participant C as UA Client
    participant S as UA Server
    C->>S: GetEndpoints (discover security modes and policies)
    S-->>C: EndpointDescriptions with server certificate
    C->>S: OpenSecureChannel (request, asymmetric security)
    S-->>C: OpenSecureChannel response (token, server nonce)
    Note over C,S: Symmetric keys derived from both nonces
    C->>S: CreateSession
    S-->>C: SessionId, AuthenticationToken, server nonce and signature
    C->>S: ActivateSession (user identity token, client signature)
    S-->>C: ActivateSession response
    C->>S: CreateSubscription
    S-->>C: SubscriptionId, revised publishing interval
    C->>S: CreateMonitoredItems
    S-->>C: Monitored item results
    loop While subscription is alive
        C->>S: Publish request (with acknowledgements)
        S-->>C: Publish response (notification data or keep-alive)
    end
    C->>S: CloseSession
    C->>S: CloseSecureChannel
```

**Key Points**

- The **SecureChannel** authenticates and protects the *applications* and their messages. The **Session** authenticates the *user* and carries application state. A session can be re-activated on a new secure channel after a network interruption.
- Clients send `Publish` requests in advance, and the server answers them when notifications are ready. The client therefore keeps opening the connection direction, which avoids DCOM-style reverse connections and simplifies firewall rules.
- Service calls are designed for **batching**: `Read`, `Write`, `Browse`, and `CreateMonitoredItems` take arrays of items, so one round trip can serve many nodes.

---

### Subscription and Monitoring Model

A **Subscription** is the delivery channel. **MonitoredItems** inside it define what is sampled. The two are tuned independently.

| Parameter | Level | Description |
| --- | --- | --- |
| `PublishingInterval` | Subscription | How often the server assembles and sends notifications |
| `LifetimeCount` | Subscription | Number of publishing intervals without a `Publish` request before the subscription is deleted |
| `MaxKeepAliveCount` | Subscription | Number of intervals with no notifications before a keep-alive is sent |
| `SamplingInterval` | MonitoredItem | How often the server samples the underlying source |
| `QueueSize` | MonitoredItem | Number of buffered samples between publishes |
| `DiscardOldest` | MonitoredItem | Queue overflow policy (drop oldest or newest) |
| `MonitoringMode` | MonitoredItem | Disabled, Sampling, or Reporting |
| `DataChangeFilter` | MonitoredItem | Trigger (status, status+value, status+value+timestamp) and deadband |

The timing relationships are:

$$T_{keepalive} = N_{keepalive} \times T_{publish}$$



$$T_{lifetime} = N_{lifetime} \times T_{publish}, \qquad N_{lifetime} \ge 3 \, N_{keepalive}$$

Here $T_{publish}$ is the revised publishing interval, $N_{keepalive}$ is the keep-alive count, and $N_{lifetime}$ is the lifetime count. The specification requires the lifetime count to be at least three times the keep-alive count so that a missed keep-alive does not immediately destroy the subscription.

To avoid losing samples between publish cycles, the queue should hold at least the number of samples produced per publishing interval:

$$Q_{min} \approx \left\lceil \frac{T_{publish}}{T_{sampling}} \right\rceil$$

where $T_{sampling}$ is the sampling interval. Actual server behavior, including queue handling and revised intervals, is server-dependent.

**Deadband filtering** suppresses small changes:

- *Absolute deadband*: a change is reported only if $|v_{new} - v_{last}| > \delta$.
- *Percent deadband*: the threshold is derived from the variable's `EURange` property:

$$\delta = \frac{p}{100}\,\left(EU_{hi} - EU_{lo}\right)$$

where $p$ is the requested percentage. Percent deadband requires the node to provide `EURange`, so servers reject or ignore it for nodes without one.

**Recovery behavior**

- Each notification message carries a **sequence number**. The client acknowledges received sequence numbers in later `Publish` requests.
- If the client detects a gap, it can call `Republish` to retrieve a retransmitted message from the server's retransmission queue.
- After a disconnect, a client can call `TransferSubscriptions` on a new session to take over the existing subscription, provided it has not expired.

---

### Transport and Encoding

#### Transport Mappings

| Mapping | URL scheme | Typical default port | Notes |
| --- | --- | --- | --- |
| UA TCP (binary) | `opc.tcp://host:4840` | 4840 | Most common. Uses UA Secure Conversation for security. |
| HTTPS | `https://host:4843` | 4843 | Uses TLS. Useful where only web ports are permitted. |
| WebSockets | `opc.wss://host:port` | Vendor-defined | Suited to browser and web-native clients. |

#### Encodings

| Encoding | Characteristics |
| --- | --- |
| **UA Binary** | Compact and fast. The default for `opc.tcp`. |
| **UA XML** | Verbose, human-readable, used in NodeSet files and some legacy mappings |
| **UA JSON** | Web-friendly, used with HTTPS/WebSockets and PubSub JSON messages |

#### UA TCP Message Framing

| Message type | Code | Purpose |
| --- | --- | --- |
| Hello | `HEL` | Client proposes buffer and message size limits |
| Acknowledge | `ACK` | Server replies with negotiated limits |
| Error | `ERR` | Fatal transport error |
| ReverseHello | `RHE` | Server-initiated connection to a client (for reverse connect) |
| OpenSecureChannel | `OPN` | Channel establishment and renewal |
| Message | `MSG` | Service requests and responses |
| CloseSecureChannel | `CLO` | Channel teardown |

Large messages are split into **chunks**. Each chunk is marked as final (`F`), intermediate (`C`), or abort (`A`). The Hello/Acknowledge exchange negotiates `ReceiveBufferSize`, `SendBufferSize`, `MaxMessageSize`, and `MaxChunkCount`, which bound memory use on constrained devices.

**Reverse connect** lets a server (for example one inside a protected network) initiate the TCP connection outward to the client. The UA handshake then proceeds normally in the opposite direction. This suits networks where inbound connections are blocked.

---

### Security Architecture

#### Security Layers

| Layer | Protects | Mechanism |
| --- | --- | --- |
| **Application authentication** | Identity of client and server software | X.509 *Application Instance Certificates* checked against trust lists |
| **Communication security** | Confidentiality and integrity of messages | SecureChannel with signing and optional encryption |
| **User authentication** | Identity of the person or service account | Session user identity tokens |
| **Authorization** | Permitted actions per user | Roles, permissions, access levels |
| **Auditing** | Traceability of security-relevant actions | Audit events generated by the server |

#### Message Security Modes

| Mode | Integrity | Confidentiality |
| --- | --- | --- |
| `None` | No | No |
| `Sign` | Yes | No |
| `SignAndEncrypt` | Yes | Yes |

#### Security Policies

A **security policy** fixes the algorithms and key lengths. Policy URIs have the form `http://opcfoundation.org/UA/SecurityPolicy#<Name>`.

| Policy | Status (general guidance) |
| --- | --- |
| `None` | No security. Use only for testing or isolated networks. |
| `Basic128Rsa15`, `Basic256` | Deprecated because they rely on older algorithms (SHA-1, RSA 1.5 padding) |
| `Basic256Sha256` | Widely supported, SHA-256 based |
| `Aes128_Sha256_RsaOaep` | Current recommended RSA-based policy |
| `Aes256_Sha256_RsaPss` | Current recommended RSA-based policy with longer keys |
| ECC-based policies (NIST and Brainpool curves) | Introduced in newer specification revisions. Support varies by product. |

[Unverified] Deprecation status and the set of ECC policies change between specification revisions, so check the current Part 7 and Part 2 text and the product documentation.

#### Secure Channel Key Derivation

During `OpenSecureChannel`, the client and server exchange random **nonces**, protected with the peers' asymmetric keys (from their certificates). Symmetric session keys for signing and encryption are derived from the two nonces using the pseudo-random function $P_{hash}$:

$$P_{hash}(secret, seed) = HMAC(secret, A(1) \,\|\, seed) \,\|\, HMAC(secret, A(2) \,\|\, seed) \,\|\, \dots$$



$$A(0) = seed, \qquad A(i) = HMAC(secret, A(i-1))$$

The output is cut to the length needed for the signing key, encryption key, and initialization vector. The client derives keys with the server nonce as the secret and the client nonce as the seed, and the server derives its keys in the opposite assignment, so each direction uses different keys. The channel is identified by a **security token** with a lifetime, and the client should renew it (another `OpenSecureChannel` with the renew type) before it expires. The specification recommends renewing once about 75% of the token lifetime has elapsed.

#### User Identity Tokens

| Token | Description |
| --- | --- |
| `Anonymous` | No user identity |
| `UserName` | Username and password, encrypted by the secure channel or by a separate token encryption policy |
| `X509` | User certificate with proof of private-key possession |
| `IssuedToken` | Externally issued token (for example a JWT or Kerberos ticket) |

The user identity token is sent in `ActivateSession`. Because a password is only as safe as the channel that carries it, servers should not accept `UserName` tokens on an endpoint using security mode `None`. The server advertises which tokens each endpoint accepts in its `EndpointDescription`.

#### Certificate Trust and the Global Discovery Server

- Every UA application holds an **Application Instance Certificate**. A peer is accepted only if the certificate is trusted, either because the certificate itself or its issuing CA is in the peer's trust list.
- Manual trust-list management does not scale, so **Part 12** defines a **Global Discovery Server (GDS)** with **certificate management** functions (push and pull models). The GDS acts as a central registry and can issue, renew, and distribute certificates and trust lists.
- Certificate properties that commonly cause connection failures are an `ApplicationUri` that does not match the certificate's Subject Alternative Name, an expired or not-yet-valid certificate, and a certificate that lacks the required key usages.

**Example: A Hardened Endpoint Policy (Conceptual)**



```
Endpoints offered:
  opc.tcp://plc01:4840   SecurityMode=SignAndEncrypt  Policy=Aes256_Sha256_RsaPss
                         UserTokens=[UserName, X509]
  (no endpoint with SecurityMode=None)
Anonymous access: disabled
Certificate trust: GDS-managed trust list, CA-signed certificates only
Audit events: enabled, forwarded to a central log collector
```

---

### Discovery

| Component | Role |
| --- | --- |
| **`GetEndpoints`** | Asks one server for its endpoints, security modes, security policies, and accepted user tokens |
| **`FindServers`** | Asks a server or discovery service for known servers |
| **Local Discovery Server (LDS)** | A per-machine service where local servers register, giving one well-known discovery point |
| **LDS with Multicast Extension (LDS-ME)** | Adds multicast DNS (mDNS) announcements so servers can be found on a subnet without configuration |
| **Global Discovery Server (GDS)** | A central directory with certificate management for larger installations |

Discovery is one of the few areas where a client may connect to a server it does not yet trust, so clients should validate the server certificate from `GetEndpoints` against their own trust list before continuing.

---

### Redundancy and Availability

OPC UA defines redundancy behavior in the information model so clients can react consistently.

| Redundancy mode (`RedundancySupport`) | Behavior |
| --- | --- |
| `None` | No redundancy |
| `Cold` | Backup server is not running. It is started after the primary fails. |
| `Warm` | Backup runs but does not actively serve (for example no outputs driven) |
| `Hot` | Backup is fully running and can take over quickly. Both may be connected to the data sources. |
| `Transparent` | The server set is presented as a single logical endpoint. Failover is hidden from the client. |
| `HotAndMirrored` | Hot redundancy with the servers mirroring session and subscription state |

**Non-transparent redundancy**: the client sees several servers and chooses among them. Each server publishes a `ServiceLevel` (a byte, 0 to 255) that indicates how healthy it is relative to its peers, and a `ServerUriArray` that lists the redundant set. A client monitors `ServiceLevel`, and when the primary degrades, connects to the backup with the best service level.

**Client redundancy** is also described: multiple clients can coordinate so that one is active and another takes over on failure, with shared state maintained by the application.

Actual failover time depends on keep-alive settings, subscription transfer support, and server implementation. [Inference: aggressive keep-alive settings shorten detection time but increase the chance of spurious failover on congested links.]

---

### Publish/Subscribe (PubSub)

PubSub (Part 14) complements Client/Server. It removes the per-client session and lets a publisher send data to many subscribers, or through a broker.

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Relationship | One client to one server (session) | Many publishers to many subscribers |
| Session state | Yes (sessions, subscriptions) | No session between publisher and subscriber |
| Transport | `opc.tcp`, HTTPS, WebSockets | UDP multicast/unicast, Ethernet (including TSN), MQTT, AMQP |
| Encoding | Binary, XML, JSON | **UADP** (binary), JSON |
| Typical use | Configuration, browsing, methods, diagnostics, reads and writes | Cyclic process data distribution, cloud and analytics feeds, controller-to-controller exchange |
| Security | SecureChannel | Message-level signing/encryption with keys from a **Security Key Service (SKS)** |

Key PubSub concepts are the **PublishedDataSet** (the data to publish), the **DataSetWriter** and **WriterGroup** on the publisher side, and the **DataSetReader** and **ReaderGroup** on the subscriber side. A common architecture pairs them: Client/Server for configuration and information-model access, and PubSub for efficient data distribution. Deterministic, real-time delivery over Ethernet depends on the network infrastructure (for example Time-Sensitive Networking) and is outside the scope of the PubSub specification itself.

---

### Profiles, Facets, and Conformance

Because OPC UA spans devices from microcontrollers to servers, not every product implements every feature. The specification organizes functionality into:

| Level | Description |
| --- | --- |
| **Conformance Unit** | Smallest testable piece of functionality (for example "Attribute Read") |
| **Facet** | A group of conformance units addressing one capability (for example a security facet, a subscription facet) |
| **Profile** | A named combination of facets that defines a product class |

Typical server profile classes range from **Nano** and **Micro Embedded Device** servers (minimal feature sets for constrained devices) through **Embedded** servers to the **Standard** server profile. The OPC Foundation offers test tooling (a Compliance Test Tool) and certification through authorized labs. Certification demonstrates conformance to a profile, not fitness for a particular application.

---

### Practical Example

The examples below use the open-source Python `asyncua` library. API details such as method names may differ between library versions.

#### Server Exposing a Variable

```python
import asyncio
import random
from asyncua import Server

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plant/")
    server.set_server_name("Example Plant Server")

    # Register a namespace (gets a server-local namespace index)
    idx = await server.register_namespace("urn:example:plant")

    # Build: Objects -> Line1 -> Mixer -> Temp
    line = await server.nodes.objects.add_object(idx, "Line1")
    mixer = await line.add_object(idx, "Mixer")
    temp = await mixer.add_variable(idx, "Temp", 20.0)
    await temp.set_writable()

    async with server:
        while True:
            await asyncio.sleep(1)
            await temp.write_value(20.0 + random.random() * 5)

asyncio.run(main())
```

#### Client with Subscription

```python
import asyncio
from asyncua import Client

class Handler:
    def datachange_notification(self, node, val, data):
        print("Data change:", node, val)

async def main():
    url = "opc.tcp://localhost:4840/plant/"
    async with Client(url=url) as client:
        idx = await client.get_namespace_index("urn:example:plant")

        # Resolve the node by browse path (robust to namespace index changes)
        temp = await client.nodes.objects.get_child(
            [f"{idx}:Line1", f"{idx}:Mixer", f"{idx}:Temp"]
        )

        dv = await temp.read_data_value()
        print("Read:", dv.Value.Value, dv.StatusCode, dv.SourceTimestamp)

        # Subscription: 500 ms publishing interval
        sub = await client.create_subscription(500, Handler())
        await sub.subscribe_data_change(temp)
        await asyncio.sleep(5)
        await sub.delete()

asyncio.run(main())
```

**Output**



```
Read: 22.47 StatusCode(Good) 2024-05-14 09:32:11.482000
Data change: ns=2;i=2003 23.11
Data change: ns=2;i=2003 21.86
Data change: ns=2;i=2003 24.02
```

The numeric node identifiers, timestamps, and values will differ in practice. This example uses the default `None` security mode and anonymous access, which is suitable only for local testing.

#### Adding Security on the Client (Sketch)

```python
from asyncua import Client
from asyncua.crypto.security_policies import SecurityPolicyBasic256Sha256
from asyncua.ua import MessageSecurityMode

client = Client("opc.tcp://plc01:4840")
client.set_user("operator")
client.set_password("********")
await client.set_security(
    SecurityPolicyBasic256Sha256,
    certificate="client_cert.der",
    private_key="client_key.pem",
    server_certificate="server_cert.der",
    mode=MessageSecurityMode.SignAndEncrypt,
)
```

The exact `set_security` signature and supported policy classes depend on the library version. The server must also trust the client's certificate, or the connection fails with a certificate-related status such as `BadCertificateUntrusted`.

---

### Migration and Coexistence with OPC Classic

| Approach | Description | Considerations |
| --- | --- | --- |
| **UA Wrapper** | A UA server that connects as a COM client to an existing Classic server and exposes its data through UA | Keeps the legacy server. The UA side inherits the Classic address space, so little new semantic modeling is gained. |
| **UA Proxy** | A COM server that connects as a UA client so legacy Classic clients can read UA data | Extends legacy clients' lifetime. Keeps the client side Windows-only. |
| **Gateway or aggregation server** | A UA server that collects data from many UA or Classic sources into one address space | Adds a central point for security and modeling. Needs capacity planning and high availability. |
| **Native UA upgrade** | Replace components with native UA implementations | Best long-term result. Depends on vendor support. |

Mapping concepts from Classic to UA:

| Classic concept | UA counterpart |
| --- | --- |
| DA item (value, quality, timestamp) | `Variable` with `DataValue` (value, status code, timestamps) |
| DA group with update rate | `Subscription` plus `MonitoredItems` |
| DA percent deadband | `DataChangeFilter` with percent deadband |
| HDA raw and processed reads | `HistoryRead` with raw and aggregate details (Parts 11 and 13) |
| A&E events and conditions | Alarms & Conditions (Part 9) and event subscriptions |
| Item ID strings | `NodeId` and browse paths |

---

### Design Trade-offs and Practical Considerations

- **Complexity**: the information model, services, and security features give UA its strength, but a full implementation is larger than a minimal DA server. Profiles exist so that small devices implement only what they need.
- **Certificate operations**: secure deployments need processes for issuing, trusting, renewing, and revoking application certificates. Without a GDS or equivalent, trust-list maintenance is manual and error-prone at scale.
- **Model quality**: two UA servers can both be conformant yet expose poorly organized address spaces. Adopting companion specifications where they exist improves interoperability.
- **Performance**: binary encoding with batched calls and subscriptions is generally efficient, but throughput depends on the implementation, network, and number of monitored items. [Unverified] Exact performance figures vary with stack, hardware, and configuration and should be benchmarked for the target system.
- **Real-time limits**: Client/Server over standard IP networks is not deterministic. Hard real-time exchange requires PubSub over suitable networks, or keeping real-time traffic on a dedicated fieldbus or controller network.
- **Security posture**: because `None` security and anonymous access remain valid configurations, the security the standard provides is only realized when endpoints are configured to require it.

---

**Conclusion**

OPC UA was designed to remove the platform, security, and modeling limits of OPC Classic. Its architecture separates abstract services and the address space model from concrete mappings for encoding, secure conversation, and transport, so the same semantic model runs over `opc.tcp`, HTTPS, WebSockets, or PubSub transports. The address space graph of typed nodes and references supports layered information models from the base specification through companion and vendor models. Sessions, subscriptions with monitored items, and client-initiated publishing give reliable and firewall-friendly data delivery. A security model of application certificates, secure channels, user tokens, and roles is built in. Profiles and conformance units keep the specification usable from small devices to enterprise servers.

**Related Topics**

- OPC UA address space modeling and NodeSet files
- OPC UA companion specifications and domain information models
- OPC UA security policies, certificates, and GDS certificate management
- OPC UA subscriptions, monitored item filters, and queueing behavior
- OPC UA PubSub (UADP, JSON, MQTT, AMQP, and TSN integration)
- OPC UA Alarms & Conditions state machines
- OPC UA Historical Access and Aggregates
- OPC UA Discovery (LDS, LDS-ME, GDS)
- OPC UA server and client redundancy
- OPC UA profiles, facets, and certification testing
- OPC UA over TSN and real-time field-level communication
- OPC Classic to OPC UA migration with wrappers and proxies
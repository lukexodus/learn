## OPC UA Client Server and PubSub Models


### Overview

**OPC UA** (Open Platform Communications Unified Architecture) is a platform-independent, service-oriented standard for industrial data exchange. It is published by the OPC Foundation as the IEC 62541 series (also numbered OPC 10000). Unlike a plain transport protocol, OPC UA combines three things:

1. An **information model**: a typed, browsable graph of nodes that describes what a machine is, not only what values it emits.
2. **Services and transports**: how clients and servers talk (the Client/Server model).
3. **A publisher/subscriber model** (Part 14, "PubSub"): one-to-many data distribution without a per-client session, over UDP, Ethernet layer 2, or message brokers.

In robotics and automation, OPC UA is the dominant vertical interoperability layer between robot controllers, PLCs, MES/SCADA systems, and cloud analytics. Companion specifications standardize the semantics of specific machine types. The Robotics companion specification (OPC 40010 family) models motion device systems, controllers, drives, and safety states. Others cover machine vision, PackML, and plastics machinery.

**Key Points**

- **Client/Server** is session-based, secure, and stateful. It supports browse, read, write, method calls, subscriptions, events, and history. It is the right tool for configuration, commands, diagnostics, and rich data access.
- **PubSub** is connectionless or broker-mediated and scales to many consumers. It is the right tool for cyclic telemetry, controller-to-controller exchange, and deterministic Ethernet.
- Both models share the same information model, data types, and security philosophy. A node published through PubSub is the same node a client can browse.
- OPC UA is not a hard real-time safety mechanism by itself. Safety-rated exchange needs OPC UA Safety (a separate part) or a certified safety fieldbus, and closed-loop motion control stays on deterministic fieldbus or TSN schedules.
- Defaults, security policy availability, and library APIs vary by specification edition and SDK version. Verify against the documentation of the stack you deploy.

### Specification Map

| Part | Topic | Relevance |
| --- | --- | --- |
| 1 | Overview and concepts | Architecture, terminology |
| 2 | Security model | Threat model, authentication, auditing |
| 3 | Address space model | Nodes, references, attributes |
| 4 | Services | Abstract service definitions (Read, Browse, Publish, ...) |
| 5 | Information model | Base types, Server object, diagnostics |
| 6 | Mappings | Binary encoding, UA TCP, HTTPS, WebSockets, JSON |
| 7 | Profiles | Conformance units and facets |
| 8, 9, 11, 13 | Data Access, Alarms and Conditions, Historical Access, Aggregates | Engineering units, alarms, history |
| 12 | Discovery and global services | Local discovery, GDS, certificate management |
| 14 | PubSub | Publisher/subscriber model, UADP and JSON, transports |
| 15 | Safety | Safety-related data exchange |
| 100+ and 40xxx | Companion specifications | Devices, Robotics, Machine Vision, and others |

### Architectural Comparison

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="13">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">OPC UA Client/Server vs PubSub (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle" font-weight="bold">Client/Server (session, request/response)</text>
<rect x="30" y="70" width="120" height="44" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="97" text-anchor="middle">Client A (SCADA)</text>
<rect x="30" y="130" width="120" height="44" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="157" text-anchor="middle">Client B (MES)</text>
<rect x="220" y="90" width="130" height="110" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="285" y="118" text-anchor="middle" font-weight="bold">OPC UA Server</text>
<text x="285" y="140" text-anchor="middle">Address space</text>
<text x="285" y="158" text-anchor="middle">Sessions</text>
<text x="285" y="176" text-anchor="middle">Subscriptions</text>
<line x1="150" y1="92" x2="220" y2="120" stroke="#334155" stroke-width="1.5" />
<line x1="150" y1="152" x2="220" y2="160" stroke="#334155" stroke-width="1.5" />
<text x="170" y="230" text-anchor="middle">One secure channel and one session per client</text>
<text x="170" y="248" text-anchor="middle">Server tracks per-client subscription state</text>
<line x1="360" y1="50" x2="360" y2="260" stroke="#94a3b8" stroke-dasharray="4 4" />
<text x="545" y="52" text-anchor="middle" font-weight="bold">PubSub (one-to-many, decoupled)</text>
<rect x="400" y="80" width="110" height="44" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="455" y="107" text-anchor="middle">Publisher</text>
<rect x="540" y="70" width="150" height="64" rx="8" fill="#f3e8ff" stroke="#6b21a8" stroke-width="2" />
<text x="615" y="96" text-anchor="middle" font-weight="bold">UDP multicast, L2,</text>
<text x="615" y="114" text-anchor="middle" font-weight="bold">or MQTT / AMQP broker</text>
<rect x="400" y="170" width="110" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="455" y="197" text-anchor="middle">Subscriber 1</text>
<rect x="540" y="170" width="110" height="44" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="595" y="197" text-anchor="middle">Subscriber 2</text>
<line x1="510" y1="102" x2="540" y2="102" stroke="#334155" stroke-width="1.5" />
<line x1="590" y1="134" x2="480" y2="170" stroke="#334155" stroke-width="1.5" />
<line x1="610" y1="134" x2="600" y2="170" stroke="#334155" stroke-width="1.5" />
<text x="545" y="248" text-anchor="middle">No per-subscriber session at the publisher</text>
<text x="545" y="266" text-anchor="middle">Messages carry DataSets, not request/response</text>
<rect x="30" y="290" width="660" height="52" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="360" y="312" text-anchor="middle" font-weight="bold">Shared foundation: information model, built-in data types, security concepts</text>
<text x="360" y="330" text-anchor="middle">The same Variable node can be read by a client and published in a DataSet</text>
</svg>

### Information Model Foundations

Both models operate on the **address space**, a graph of **nodes** connected by typed **references**.

#### NodeClasses

| NodeClass | Role |
| --- | --- |
| `Object` | An instance with structure, such as a robot or a controller |
| `Variable` | A value-bearing node (joint angle, battery level) |
| `Method` | A callable function with input and output arguments |
| `ObjectType`, `VariableType` | Reusable type definitions that can be subtyped |
| `ReferenceType` | Defines relationship kinds such as `HasComponent` |
| `DataType` | Defines structures, enumerations, and built-in types |
| `View` | A filtered subset of the address space |

#### Common References

| Reference | Meaning |
| --- | --- |
| `Organizes` | Folder-like grouping |
| `HasComponent` | Object composition (a robot has an axis) |
| `HasProperty` | A scalar descriptor attached to a node |
| `HasTypeDefinition` | Links an instance to its type |
| `HasSubtype` | Type inheritance |
| `GeneratesEvent` | Declares that a node can emit an event type |

#### Identification and Values

- A **NodeId** has a namespace index and an identifier (numeric, string, GUID, or opaque), for example `ns=2;s=Robot1.Joint1.Angle`. Namespace 0 is the OPC UA base namespace and `i=2253` is the standard `Server` object. Namespace indexes are server-local, so clients should resolve them from namespace URIs instead of hard-coding them.
- A read returns a **DataValue**: `Value` (a Variant), `StatusCode` (Good, Uncertain, or Bad with sub-codes), `SourceTimestamp`, `ServerTimestamp`, and picosecond fields.
- Key attributes of a Variable include `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, and `Historizing`.
- **Engineering units and ranges** are exposed through the Data Access properties `EURange` and `EngineeringUnits`, which also drive percent deadband (below).

```mermaid
flowchart TD
    Objects["Objects folder (i=85)"]
    R1["Object: Robot1 (type RobotType)"]
    J1["Object: Joint1"]
    Ang["Variable: ActualAngle (Double)"]
    Eu["Property: EngineeringUnits (rad)"]
    Rng["Property: EURange (-3.14 .. 3.14)"]
    Mth["Method: GoHome(speedFactor) returns bool"]
    Objects -->|Organizes| R1
    R1 -->|HasComponent| J1
    J1 -->|HasComponent| Ang
    Ang -->|HasProperty| Eu
    Ang -->|HasProperty| Rng
    R1 -->|HasComponent| Mth
```

### Client/Server Model

#### Layered Communication Stack

| Layer | Function |
| --- | --- |
| **Transport** | `opc.tcp` (UA TCP binary framing, default port 4840), HTTPS, or WebSockets. UA TCP uses `HEL`/`ACK` handshake messages and chunked `MSG` frames. |
| **Secure Channel** | Established with `OpenSecureChannel`. It negotiates a security policy and message security mode, derives symmetric keys, and renews its token before expiry. |
| **Session** | Created with `CreateSession` and bound with `ActivateSession`, which also carries the **user identity token**. |
| **Services** | Abstract service sets (below) encoded as binary, JSON, or XML. |

#### Service Sets

| Service set | Examples | Purpose |
| --- | --- | --- |
| Discovery | `FindServers`, `GetEndpoints` | Find servers and their security configuration |
| Secure Channel | `OpenSecureChannel`, `CloseSecureChannel` | Channel security |
| Session | `CreateSession`, `ActivateSession`, `CloseSession` | Session and identity |
| View | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes` | Navigate the graph |
| Attribute | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Values and history |
| Method | `Call` | Invoke functions |
| MonitoredItem | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetTriggering` | Define what to watch |
| Subscription | `CreateSubscription`, `Publish`, `Republish`, `TransferSubscriptions` | Deliver notifications |
| NodeManagement, Query | `AddNodes`, `QueryFirst` | Rarely used in embedded servers |

#### Session Establishment

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP connect (opc.tcp, port 4840)
    C->>S: HEL (protocol version, buffer sizes)
    S->>C: ACK
    C->>S: OpenSecureChannel (policy, mode, client nonce, certificate)
    S->>C: OpenSecureChannel response (token id, server nonce)
    C->>S: GetEndpoints
    S->>C: Endpoints (URL, policy, mode, user token types, certificate)
    C->>S: CreateSession (client certificate, nonce)
    S->>C: Session id, authentication token, signed server nonce
    C->>S: ActivateSession (signature, user identity token)
    S->>C: Activated
    C->>S: CreateSubscription, CreateMonitoredItems
    loop Publish loop
        C->>S: PublishRequest (with ack of prior sequence numbers)
        S->>C: PublishResponse (notification or keep-alive)
    end
```

#### Subscriptions and Monitored Items

A **Subscription** is a server-side container that publishes **NotificationMessages** to a client at a fixed **publishing interval**. A **MonitoredItem** inside it watches one attribute (data change) or one event notifier.

| Parameter | Meaning |
| --- | --- |
| `PublishingInterval` | How often the subscription tries to send a notification message |
| `SamplingInterval` | How often the server samples the item (can be faster than the publishing interval) |
| `QueueSize`, `DiscardOldest` | Per-item queue that buffers samples between publish cycles |
| `DataChangeFilter` | Trigger on status, value, or value plus timestamp, with optional **deadband** |
| `EventFilter` | Select event fields and a where-clause for events and alarms |
| `MaxKeepAliveCount` | Number of empty publishing intervals before a keep-alive is sent |
| `LifetimeCount` | Number of intervals with no client `Publish` request before the server deletes the subscription |
| `MaxNotificationsPerPublish`, `Priority` | Bound message size and arbitrate among subscriptions |

**Timing relations**

$$T_{keepalive}=N_{ka}\cdot T_{pub},\qquad T_{lifetime}=N_{life}\cdot T_{pub},\qquad N_{life}\ge 3\,N_{ka}$$

The specification requires the lifetime count to be at least three times the keep-alive count, so a transient client stall does not delete the subscription.

**Deadbands** suppress insignificant changes. With last reported value $v_{last}$ and deadband $\Delta$, an absolute deadband reports a sample $v$ only if:

$$|v-v_{last}|>\Delta$$

A percent deadband (a percentage of the engineering range defined by `EURange`) reports only if:

$$|v-v_{last}|>\frac{\Delta}{100}\left(EU_{high}-EU_{low}\right)$$

**Delivery reliability.** Every `NotificationMessage` has a sequence number. The client acknowledges received numbers in later `PublishRequest` messages. If a gap appears, the client calls `Republish` to get the missing message from the server's retransmission queue. Clients keep several `PublishRequest` messages outstanding so the server never waits for a request token.

```mermaid
stateDiagram-v2
    [*] --> Creating
    Creating --> Normal: CreateSubscription
    Normal --> Normal: Notification sent at publishing interval
    Normal --> KeepAlive: No data for MaxKeepAliveCount intervals
    KeepAlive --> Normal: Data arrives
    Normal --> Late: No PublishRequest available
    Late --> Normal: PublishRequest arrives
    Late --> Closed: LifetimeCount exceeded
    Normal --> Closed: DeleteSubscription or session close
    Closed --> [*]
```

#### Methods, Events, and History

- **Methods** model commands such as `GoHome(speedFactor)`. Inputs and outputs are typed `Argument` arrays, and the server enforces role-based permissions per method. Long-running operations (a pick cycle) are usually modeled as a method that starts the work plus status variables or events, rather than a blocking call.
- **Events and Alarms and Conditions** are structured, filterable notifications (for example a stop or fault event) with severity, source node, and acknowledge/confirm state machines.
- **Historical Access** reads stored values or events by time range, with server-side **aggregates** such as min, max, average, and interpolation.

#### Security Model

| Element | Description |
| --- | --- |
| **Message security mode** | `None`, `Sign`, or `SignAndEncrypt` |
| **Security policy** | Algorithm suite, for example `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, and `Aes256_Sha256_RsaPss`. Older policies (`Basic128Rsa15`, `Basic256`) are deprecated. |
| **Application instance certificate** | X.509 certificate identifying the application. The `ApplicationUri` must match the URI in the certificate's subject alternative name. |
| **Trust list** | Certificates and CRLs the application accepts. Managed manually or through a **Global Discovery Server (GDS)** with push or pull certificate management. |
| **User identity tokens** | Anonymous, UserName, X509, and IssuedToken (for example JWT) |
| **Authorization** | Role-based permissions on nodes and methods (roles and permission masks) |
| **Auditing** | Standardized audit events for session and configuration activity |

Application authentication (certificates) is separate from user authentication (identity tokens). Many integration failures come from certificate trust, clock skew, or `ApplicationUri` mismatches, not from the network.

#### Transport Variants and Firewall Traversal

- **UA TCP + UA Binary** is the most common and most efficient.
- **HTTPS** and **WebSockets** (with binary or JSON encoding) help in web and proxy environments.
- **Reverse connect**: the server opens the TCP connection to the client and sends a `ReverseHello`, after which the normal handshake proceeds. This lets a robot or machine behind a firewall or NAT with only outbound connectivity stay reachable.

### PubSub Model (Part 14)

#### Concepts

PubSub moves **DataSets** from publishers to subscribers without sessions or request/response. A publisher does not know its subscribers.

| Publisher side | Subscriber side | Role |
| --- | --- | --- |
| **PubSubConnection** | **PubSubConnection** | Binds to a transport address and a PublisherId |
| **PublishedDataSet** | **SubscribedDataSet** | The set of fields (variables or events) |
| **DataSetWriter** | **DataSetReader** | Encodes and decodes one DataSet, identified by `DataSetWriterId` |
| **WriterGroup** | **ReaderGroup** | Groups writers that share a publishing interval, encoding, and security |
| **NetworkMessage** | **NetworkMessage** | The unit sent on the wire, containing one or more DataSetMessages |
| **DataSetMetaData** | **DataSetMetaData** | Field names, types, and a configuration version used to validate compatibility |

A subscriber's `DataSetReader` filters on `PublisherId`, `WriterGroupId`, and `DataSetWriterId`. Received fields are written into **TargetVariables** in the subscriber's own address space, or kept as a mirror.

```mermaid
flowchart LR
    subgraph Pub["Publisher"]
        PDS["PublishedDataSet (variables or events)"]
        DSW["DataSetWriter (id 1)"]
        WG["WriterGroup (100 ms, UADP or JSON)"]
        PC1["PubSubConnection (PublisherId, address)"]
        PDS --> DSW --> WG --> PC1
    end
    T["Transport: UDP multicast, Ethernet L2, MQTT, AMQP"]
    subgraph Sub["Subscriber"]
        PC2["PubSubConnection"]
        RG["ReaderGroup"]
        DSR["DataSetReader (filters on PublisherId, WriterGroupId, WriterId)"]
        TV["SubscribedDataSet (TargetVariables)"]
        PC2 --> RG --> DSR --> TV
    end
    PC1 -->|NetworkMessage| T -->|NetworkMessage| PC2
```

#### Message Types and Encodings

- **DataSetMessage types**: *data key frame* (all fields), *data delta frame* (changed fields only), *event*, *keep-alive*, and discovery-related messages announcing metadata and publisher configuration.
- **Key frame count**: a writer sends a full key frame every N messages and delta frames in between, which bounds recovery time after a lost message.
- **UADP** (UA Datagram Protocol) is a compact binary encoding. Its header is configurable and can include a version and flags, `PublisherId`, a group header (`WriterGroupId`, `GroupVersion`, `NetworkMessageNumber`, `SequenceNumber`), a payload header (count and `DataSetWriterId`s), a timestamp, and a security header and signature. The exact bit layout is defined by the specification.
- **JSON** encoding is human-readable and suited to brokers and cloud services. It carries more bytes per field.
- **Field encoding** options include Variant, RawData (fixed layout derived from metadata, smallest and fastest), and DataValue (includes status and timestamps).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 150" width="720" height="150" font-family="sans-serif" font-size="12">
<text x="360" y="22" text-anchor="middle" font-size="16" font-weight="bold">UADP NetworkMessage Layout (svg_diagram)</text>
<rect x="10" y="44" width="100" height="40" fill="#dbeafe" stroke="#1e40af" />
<text x="60" y="68" text-anchor="middle">Version / Flags</text>
<rect x="110" y="44" width="90" height="40" fill="#dcfce7" stroke="#166534" />
<text x="155" y="68" text-anchor="middle">PublisherId</text>
<rect x="200" y="44" width="110" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="255" y="68" text-anchor="middle">Group Header</text>
<rect x="310" y="44" width="110" height="40" fill="#fee2e2" stroke="#991b1b" />
<text x="365" y="68" text-anchor="middle">Payload Header</text>
<rect x="420" y="44" width="90" height="40" fill="#f3e8ff" stroke="#6b21a8" />
<text x="465" y="68" text-anchor="middle">Timestamp</text>
<rect x="510" y="44" width="100" height="40" fill="#e0f2fe" stroke="#0369a1" />
<text x="560" y="68" text-anchor="middle">Security Header</text>
<rect x="610" y="44" width="100" height="40" fill="#f1f5f9" stroke="#475569" />
<text x="660" y="68" text-anchor="middle">Payload</text>
<text x="360" y="112" text-anchor="middle">Optional parts are enabled by flags; payload holds one or more DataSetMessages</text>
<text x="360" y="132" text-anchor="middle">Signature (when signing or encryption is enabled) is appended after the payload</text>
</svg>

An illustrative JSON NetworkMessage (shape only; field presence depends on the configured content masks):

```json
{
  "MessageId": "7d1d6c1e-0f1a-4f43-9c7b-5a1d2b3c4d5e",
  "MessageType": "ua-data",
  "PublisherId": "amr-017",
  "Messages": [
    {
      "DataSetWriterId": 1,
      "SequenceNumber": 42,
      "MetaDataVersion": { "MajorVersion": 1, "MinorVersion": 0 },
      "Timestamp": "2026-10-02T08:00:00.100Z",
      "Payload": {
        "Joint1Angle": 0.5,
        "ToolState": "IDLE"
      }
    }
  ]
}
```

#### Transport Mappings

| Transport profile | Address form | Typical use |
| --- | --- | --- |
| UDP + UADP (unicast or multicast) | `opc.udp://<address>:<port>` | LAN telemetry, controller-to-controller, broker-less |
| Ethernet layer 2 + UADP | `opc.eth://<MAC>[:VLAN[.PCP]]` | Deterministic exchange over **TSN** (Time-Sensitive Networking: IEEE 802.1 standards for scheduled, low-latency Ethernet). Uses a dedicated EtherType and VLAN priority. |
| MQTT + UADP or JSON | `mqtt://` or `mqtts://` | Cloud and WAN distribution via a broker |
| AMQP + UADP or JSON | `amqp://` or `amqps://` | Enterprise messaging integration |

Broker transports include a `BrokerTransportQualityOfService` setting (best effort, at most once, at least once, exactly once) mapped to the broker's native delivery levels. MQTT/AMQP topic or queue names are configured per writer group or writer, and the specification defines a recommended topic structure that begins with a configurable prefix. [Unverified] The exact recommended topic layout differs between specification editions, so confirm it against the edition your stack implements.

#### Timing and Deterministic Operation

A writer group publishes every `PublishingInterval` $T$, optionally with an offset inside a cycle. For TSN, publisher and subscriber clocks are synchronized with IEEE 802.1AS (gPTP), transmission slots are scheduled by the network, and subscribers apply receive-timeout supervision. A rough per-group payload bandwidth for $n$ fields of average size $s$ bytes plus a header of $H$ bytes is:

$$B\approx\frac{8\,\left(H+n\,s\right)}{T}\ \text{bits per second}$$

Delta frames and RawData encoding reduce $s$ and $H$. Because multicast and broker fan-out do not increase publisher load per subscriber, total publisher bandwidth is independent of the number of subscribers, which is the central scaling advantage over per-client subscriptions.

#### PubSub Security

Message-level security protects NetworkMessages end to end, even across untrusted brokers.

- **Signing** or **sign and encrypt** per WriterGroup, using symmetric keys and PubSub-specific policies (for example `PubSub-Aes128-CTR` and `PubSub-Aes256-CTR`).
- **Security groups** define which publishers and subscribers share keys.
- A **Security Key Service (SKS)**, typically hosted by a Client/Server application, distributes and rotates keys. Participants fetch them by calling the `GetSecurityKeys` method over an authenticated session. Key lifetime and rotation interval are configurable.
- Broker transports add transport-level TLS and broker ACLs on top of message security.

#### Configuration Models

- **Static or offline configuration**: PubSub objects defined by a vendor tool or file, common in embedded devices and TSN deployments.
- **Information-model configuration**: Part 14 defines a `PublishSubscribe` object in the address space with methods to add connections, groups, writers, and datasets, so a Client/Server session can configure PubSub at runtime. Support is optional and varies by product.

### Selecting Between the Models

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Interaction | Request/response plus subscriptions | One-way DataSet distribution |
| State | Per-client session, per-client subscription state | No per-subscriber state at the publisher |
| Fan-out scaling | Cost grows with clients | Constant at publisher (multicast or broker) |
| Typical latency | Milliseconds to hundreds of milliseconds | Sub-millisecond to milliseconds on TSN, depends on transport and tuning |
| Discovery and browse | Full address-space browsing | Needs DataSetMetaData or prior configuration |
| Commands (methods) | Yes | Not directly (use Client/Server) |
| Security | Channel and session security | Message signing and encryption with shared keys, plus transport security |
| History and alarms | Yes (services) | Events can be published, history is a Client/Server service |
| Best fit | Configuration, commands, diagnostics, ad hoc access, recipes | Cyclic telemetry, controller-to-controller, many consumers, cloud fan-out |

**Rule of thumb for robotics**: use Client/Server for the control plane (parameters, calibration, recipes, method calls, alarms) and PubSub for the data plane (joint states, throughput counters, fleet status) that multiple consumers need continuously.

### Implementation Examples

#### Python Server with asyncua (Client/Server)

```python
import asyncio
from asyncua import Server, ua

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/robot/")
    server.set_server_name("Robot Cell Server")
    idx = await server.register_namespace("urn:acme:robotcell")

    robot = await server.nodes.objects.add_object(idx, "Robot1")
    angle = await robot.add_variable(idx, "Joint1Angle", 0.0)
    max_speed = await robot.add_variable(idx, "MaxSpeed", 1.2)
    await max_speed.set_writable()          # clients may write this setpoint

    async def go_home(parent, speed_factor):
        # Trigger motion here; return quickly and report progress via variables or events
        print(f"GoHome requested, speed factor {speed_factor}")
        return [ua.Variant(True, ua.VariantType.Boolean)]

    await robot.add_method(
        idx, "GoHome", go_home,
        [ua.VariantType.Double],             # input argument types
        [ua.VariantType.Boolean],            # output argument types
    )

    async with server:
        value = 0.0
        while True:
            value += 0.01
            await angle.write_value(value)   # source timestamp is set on write
            await asyncio.sleep(0.1)

asyncio.run(main())
```

#### Python Client with Subscription and Method Call

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://127.0.0.1:4840/robot/"
NS_URI = "urn:acme:robotcell"

class Handler:
    def datachange_notification(self, node, val, data):
        print("change:", node, val)

async def main():
    client = Client(URL)
    # For secured endpoints (certificate and key paths are placeholders):
    # await client.set_security_string("Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem")
    async with client:
        idx = await client.get_namespace_index(NS_URI)   # resolve, do not hard-code
        robot = await client.nodes.objects.get_child([f"{idx}:Robot1"])
        angle = await robot.get_child([f"{idx}:Joint1Angle"])

        sub = await client.create_subscription(100, Handler())   # 100 ms publishing interval
        await sub.subscribe_data_change(angle)

        ok = await robot.call_method(f"{idx}:GoHome", 0.5)
        print("GoHome returned:", ok)

        await asyncio.sleep(2)
        await sub.delete()

asyncio.run(main())
```

**Output** (illustrative)

```text
GoHome returned: True
change: ns=2;i=2 0.11
change: ns=2;i=2 0.12
```

#### C Publisher with open62541 (PubSub, UADP over UDP)

The sequence is the standard PubSub object chain: connection, published dataset, field, writer group, dataset writer. Function names and the enable or operational calls differ between open62541 1.3 and 1.4, so treat this as a structural outline and consult the headers of your version.

```c
UA_NodeId connectionId, pdsId, writerGroupId, dataSetWriterId;

/* 1. PubSubConnection: transport profile, address, PublisherId */
UA_PubSubConnectionConfig cc;
memset(&cc, 0, sizeof(cc));
cc.name = UA_STRING("UADP UDP Connection");
cc.transportProfileUri =
    UA_STRING("http://opcfoundation.org/UA-Profile/Transport/pubsub-udp-uadp");
cc.enabled = UA_TRUE;
cc.publisherIdType = UA_PUBLISHERIDTYPE_UINT16;
cc.publisherId.uint16 = 2234;
UA_NetworkAddressUrlDataType url = {UA_STRING_NULL,
                                    UA_STRING("opc.udp://224.0.0.22:4840/")};
UA_Variant_setScalar(&cc.address, &url,
                     &UA_TYPES[UA_TYPES_NETWORKADDRESSURLDATATYPE]);
UA_Server_addPubSubConnection(server, &cc, &connectionId);

/* 2. PublishedDataSet containing items from the address space */
UA_PublishedDataSetConfig pdsc;
memset(&pdsc, 0, sizeof(pdsc));
pdsc.publishedDataSetType = UA_PUBSUB_DATASET_PUBLISHEDITEMS;
pdsc.name = UA_STRING("Robot State");
UA_Server_addPublishedDataSet(server, &pdsc, &pdsId);

/* 3. One field that references an existing Variable node */
UA_DataSetFieldConfig dsfc;
memset(&dsfc, 0, sizeof(dsfc));
dsfc.dataSetFieldType = UA_PUBSUB_DATASETFIELD_VARIABLE;
dsfc.field.variable.fieldNameAlias = UA_STRING("Joint1Angle");
dsfc.field.variable.publishParameters.publishedVariable =
    UA_NODEID_STRING(1, "joint1.angle");
dsfc.field.variable.publishParameters.attributeId = UA_ATTRIBUTEID_VALUE;
UA_Server_addDataSetField(server, pdsId, &dsfc, NULL);

/* 4. WriterGroup: publishing interval and encoding */
UA_WriterGroupConfig wgc;
memset(&wgc, 0, sizeof(wgc));
wgc.name = UA_STRING("Robot WriterGroup");
wgc.publishingInterval = 100;            /* milliseconds */
wgc.writerGroupId = 100;
wgc.encodingMimeType = UA_PUBSUB_ENCODING_UADP;
UA_Server_addWriterGroup(server, connectionId, &wgc, &writerGroupId);

/* 5. DataSetWriter binds the dataset to the group */
UA_DataSetWriterConfig dswc;
memset(&dswc, 0, sizeof(dswc));
dswc.name = UA_STRING("Robot DataSetWriter");
dswc.dataSetWriterId = 62541;
dswc.keyFrameCount = 10;                 /* full key frame every 10th message */
UA_Server_addDataSetWriter(server, writerGroupId, pdsId, &dswc, &dataSetWriterId);

/* 6. Enable the group using the API of your open62541 version
      (for example setting the group operational). */
```

The subscriber mirrors this chain with a `ReaderGroup`, a `DataSetReader` configured with the expected `PublisherId`, `WriterGroupId`, `DataSetWriterId`, and the DataSet metadata, and a `SubscribedDataSet` that maps fields to target variables.

### Robotics and Automation Integration Patterns

1. **Robot controller as OPC UA server**: expose the controller through the Robotics companion specification types so MES and SCADA clients bind to standard types instead of vendor-specific tags.
2. **Gateway pattern**: a gateway process subscribes to ROS 2 topics and republishes selected values as Variables or as PubSub DataSets. ROS 2 services map naturally to Methods, and long-running actions map to a Method plus status variables or events. Raw point clouds and camera streams do not belong in OPC UA and should stay on a media or ROS transport.
3. **Per-cell PubSub with a client/server control plane**: cells publish state to a local broker or multicast group, and supervisory systems use Client/Server for recipes, method calls, and alarm acknowledgment.
4. **Edge-to-cloud**: publish JSON over MQTT to the cloud for fan-out, with message-level security so the broker is not a trust anchor.
5. **Reverse connect** for robots and machines behind NAT or firewalls with outbound-only rules.
6. **Controller-to-controller on TSN**: UADP over Ethernet layer 2 with scheduled traffic. The OPC UA FX (Field eXchange) initiative builds on this approach. [Unverified] The completeness of FX specification parts and product availability changes quickly, so check the OPC Foundation's current publications.
7. **Time and units**: use `SourceTimestamp` from a synchronized clock (NTP or PTP) and expose `EngineeringUnits` and `EURange` so deadbands and dashboards are meaningful.

### Operations and Tooling

- **Browsing and debugging**: UaExpert (client), open62541 examples, Eclipse Milo (Java), node-opcua (Node.js), asyncua (Python), and .NET Standard stack from the OPC Foundation.
- **Discovery**: a **Local Discovery Server (LDS)** and the `FindServers`/`GetEndpoints` services help clients locate servers. A GDS adds certificate lifecycle management.
- **Certificates**: automate renewal through GDS push management, keep trust lists minimal, and monitor expiry dates.
- **Diagnostics**: the standard `Server` object exposes `ServerDiagnostics` (session counts, subscription counts, publish request statistics) and `ServerStatus`. Alarm on subscription lateness and session rejections.
- **Conformance**: check the profiles and facets a product claims (Part 7) before selecting it. Real products implement different subsets.

### Common Pitfalls

- **Hard-coded namespace indexes**: indexes are server-local and can change after a restart. Resolve them from namespace URIs.
- **Using security mode `None` outside the lab**: use `SignAndEncrypt` with a current policy, and avoid the deprecated policies.
- **Certificate problems**: an `ApplicationUri` that does not match the certificate, an expired certificate, or clock skew on an embedded device cause opaque `BadSecurityChecksFailed` or `BadCertificate*` errors.
- **Sampling much faster than publishing** without adequate queue sizes loses samples, and queues that are too large add latency after a stall. Size `QueueSize` to the expected burst.
- **Blocking method handlers**: long operations inside a `Call` stall the client and may hit service timeouts. Return quickly and expose progress through variables or events.
- **Too many monitored items per subscription** inflates message size. Split by priority and rate.
- **Lifetime or keep-alive misconfiguration**: a lifetime count below three times the keep-alive count is invalid, and very short lifetimes drop subscriptions on brief network hiccups.
- **PubSub metadata drift**: changing the DataSet field list without bumping the configuration version leaves subscribers decoding with the wrong layout.
- **Multicast assumptions**: UDP multicast often fails across Wi-Fi, VPN, routed, or container networks. Use unicast or a broker there.
- **Mixing time-critical control with best-effort transport**: UDP or broker transports are not deterministic without TSN or scheduling.
- **Vendor interpretation of companion specifications**: servers may implement optional parts differently, so validate with the actual product.

### Comparison with Other Industrial Middleware

| Aspect | OPC UA | MQTT with Sparkplug | DDS / RTPS | Zenoh |
| --- | --- | --- | --- | --- |
| Information model | Rich, typed, standardized companion specs | Metric lists and templates | Typed topics (IDL) | Key expressions, payload-defined |
| Interaction styles | Request/response, subscriptions, methods, PubSub | Broker pub/sub | Pub/sub with QoS, request/reply patterns | Pub/sub, query, storage |
| Discovery | Endpoint discovery, address-space browse | Birth certificates | Multicast-based participant and endpoint discovery | Scouting, gossip, routers |
| Real-time path | PubSub over TSN | Not deterministic | Strong QoS, UDP-based | Priorities and congestion control |
| Typical role | Machine and controller interoperability, vertical integration | Edge-to-cloud telemetry | Robot-internal and distributed control | Fleet and edge-to-cloud robotics |

**Conclusion**

OPC UA provides a semantic layer that most middleware does not: a typed, browsable information model shared by two complementary communication models. Client/Server delivers secure, stateful, feature-rich access for configuration, commands, alarms, and history. PubSub delivers scalable, loosely coupled data distribution over multicast, Ethernet layer 2 with TSN, or MQTT and AMQP brokers. Effective robotics architectures use both: Client/Server for the control plane and PubSub for the data plane, with companion specifications for shared semantics, strong certificate and key management, and deterministic or safety-related functions kept on dedicated transports.

**Related Topics**

- OPC UA information modeling: ObjectTypes, DataTypes, NodeSet2 XML, and companion specification design
- OPC UA for Robotics (OPC 40010 family) and related companion specifications
- OPC UA security: GDS, certificate lifecycle, trust list management, role-based access control
- OPC UA PubSub over TSN: IEEE 802.1AS time synchronization, 802.1Qbv scheduling, and OPC UA FX
- Security Key Service design and PubSub key rotation
- OPC UA Alarms and Conditions and event filtering
- OPC UA Safety and safety-related communication architectures
- ROS 2 to OPC UA bridging: topic, service, and action mapping strategies
- MQTT and Sparkplug interoperability with OPC UA PubSub over MQTT
- Open-source stacks: open62541, Eclipse Milo, asyncua, node-opcua, and conformance testing
## Classic OPC versus OPC UA


### Scope and Purpose

Classic OPC (OLE for Process Control) is a family of interoperability specifications released by the OPC Foundation starting in 1996. It uses Microsoft COM/DCOM (Component Object Model and Distributed COM) to let industrial applications such as HMIs, SCADA systems and historians read data from devices and drivers through a common interface. OPC UA (Unified Architecture, IEC 62541) is its platform-independent successor. It was designed from the start to address the structural limits of Classic OPC: dependence on Windows, DCOM's configuration and security burden, a flat data model, and separate specifications for data, alarms and history.

In Cyber-Physical Systems (CPS) and Industry 4.0, this comparison matters for three practical reasons. First, a large installed base of Classic OPC servers and clients still runs in brownfield plants and must be maintained, secured and migrated. Second, OPC UA is a core building block of the RAMI 4.0 communication layer and an enabler of semantic interoperability through information models. Third, the migration path (wrappers, proxies, gateways, parallel operation) is a recurring architectural decision.

**Key Points**

- Classic OPC consists of separate specifications (DA, HDA, A&E, plus XML-DA, DX and Batch) bound to COM/DCOM and therefore to Windows.
- OPC UA unifies data access, alarms and conditions, and historical access into one address space and one service set, and runs on Windows, Linux, embedded real-time systems and in the cloud.
- OPC UA adds built-in security (application authentication, signing, encryption, user authentication), a rich object-oriented information model, firewall-friendly transport, publish/subscribe and a path to TSN.
- Classic OPC is not secure by design. Its security depends on DCOM and Windows configuration, and DCOM has had a long history of hardening requirements, including changes Microsoft introduced to enforce authentication levels. Verify the current behavior for the Windows versions in use.
- Wrappers and proxies allow coexistence, but they carry Classic OPC's limits across the boundary (flat model, loss of semantics, DCOM at the legacy side).
- OPC UA is not automatically secure or interoperable. Its security modes, certificates and information models must be configured and governed.

### Historical Context and Specification Landscape

| Year (approx.) | Milestone | Notes |
| --- | --- | --- |
| 1996 | OPC Foundation founded, OPC DA 1.0 | Created to replace proprietary driver interfaces between PC software and PLCs/devices. |
| 1999–2000 | OPC A&E and HDA | Separate specifications for alarms/events and historical data. |
| 2003–2004 | OPC XML-DA, OPC DX | Web-service variant of DA, and data exchange between servers. XML-DA and DX saw limited adoption. |
| 2006–2008 | OPC UA released | Specification series published as IEC 62541 in later years. |
| 2010s | Companion specifications, Part 14 PubSub | Domain information models (machine tools, robotics, packaging and others) and publish/subscribe. |
| 2020s | OPC UA FX, OPC UA over TSN, cloud and edge profiles | Field-level controller-to-controller and device communication work continues. Product availability varies [Unverified]. |

The Classic OPC specifications are now considered legacy by the OPC Foundation, which directs new development to OPC UA. Existing products remain in service, and the maintenance status and vendor support timelines vary by product.

### Classic OPC Architecture

#### Specification Family

| Specification | Purpose | Notes |
| --- | --- | --- |
| OPC DA (Data Access) | Read, write and subscribe to current process values | The most widely deployed. Versions 1.0, 2.05a, 3.0. |
| OPC HDA (Historical Data Access) | Retrieve stored time-series data | Reads, aggregates, annotations. |
| OPC A&E (Alarms and Events) | Event and alarm notification | Separate model from DA and HDA. |
| OPC XML-DA | DA over SOAP/HTTP | Aimed at cross-platform use. Higher overhead and limited adoption. |
| OPC DX (Data Exchange) | Server-to-server data exchange | Rarely used. |
| OPC Batch, OPC Security | Batch process data, security helper | Niche. |

Because each specification has its own interfaces, address space conventions and sometimes its own server object, an application needing current values, history and alarms from the same device must connect to three server interfaces and reconcile three different views of the same tags.

#### COM/DCOM Foundation

OPC DA servers expose COM interfaces (for example `IOPCServer`, `IOPCItemMgt`, `IOPCSyncIO`, `IOPCAsyncIO2`, `IOPCDataCallback`). Remote access uses DCOM, which in turn uses Microsoft RPC.

| Property | Consequence |
| --- | --- |
| Windows-only | Servers and clients must run on Windows, which ties plant systems to operating system lifecycles. |
| Dynamic RPC ports | DCOM negotiates ports through the RPC endpoint mapper (TCP 135) and then a dynamic port range, which complicates firewalls. The range can be restricted through configuration, but it must be done deliberately. |
| Identity-based security via Windows | Authentication and authorization rely on Windows accounts, domains or matching local accounts, and on DCOM launch and access permissions. |
| Callback model | The server calls back into the client, so the client machine must also be reachable by the server. This bidirectional requirement is awkward across zones. |
| Tight coupling | Client and server versions, type libraries and registration must match. |
| Hard to diagnose | Failures are often opaque access-denied or RPC-unavailable errors. |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="100%" role="img" aria-label="Classic OPC versus OPC UA architecture comparison">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Classic OPC versus OPC UA Architecture (svg_diagram)</text>
<rect x="10" y="40" width="385" height="390" rx="8" fill="#ffffff" stroke="#999999" />
<rect x="405" y="40" width="385" height="390" rx="8" fill="#ffffff" stroke="#999999" />
<text x="202" y="64" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Classic OPC (COM/DCOM)</text>
<text x="597" y="64" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA</text>
<rect x="30" y="80" width="345" height="50" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="202" y="101" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Client application (Windows only)</text>
<text x="202" y="119" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">DA client | HDA client | A&amp;E client</text>
<line x1="202" y1="152" x2="202" y2="132" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="30" y="152" width="345" height="50" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="202" y="173" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">COM / DCOM / RPC</text>
<text x="202" y="191" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">TCP 135 + dynamic ports, Windows security</text>
<line x1="202" y1="224" x2="202" y2="204" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="30" y="224" width="105" height="70" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="82" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">DA server</text>
<text x="82" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">flat tags</text>
<rect x="147" y="224" width="105" height="70" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="200" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">HDA server</text>
<text x="200" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">history</text>
<rect x="264" y="224" width="111" height="70" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="320" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">A&amp;E server</text>
<text x="320" y="270" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">alarms</text>
<line x1="202" y1="316" x2="202" y2="296" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="30" y="316" width="345" height="50" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="202" y="337" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Vendor drivers / devices</text>
<text x="202" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Three separate interfaces, no shared model</text>
<text x="202" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Security and reachability depend on Windows/DCOM</text>
<rect x="425" y="80" width="345" height="50" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="597" y="101" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">UA client (Windows, Linux, embedded, cloud)</text>
<text x="597" y="119" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">One client stack for data, events, history</text>
<line x1="597" y1="152" x2="597" y2="132" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="425" y="152" width="345" height="50" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="597" y="173" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">UA Secure Channel + Session</text>
<text x="597" y="191" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">opc.tcp (4840) or HTTPS, signing and encryption</text>
<line x1="597" y1="224" x2="597" y2="204" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="425" y="224" width="345" height="70" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="597" y="248" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">UA server: single address space</text>
<text x="597" y="266" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Objects, Variables, Methods, Events, History</text>
<text x="597" y="283" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Types, references, companion specifications</text>
<line x1="597" y1="316" x2="597" y2="296" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arw)" />
<rect x="425" y="316" width="345" height="50" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="597" y="337" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Devices, controllers, drivers (or embedded server)</text>
<text x="597" y="355" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Client/Server and PubSub (UDP, MQTT, AMQP, TSN)</text>
<text x="597" y="400" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Security and semantics are part of the specification</text>
</svg>

#### Classic OPC DA Data Model

OPC DA presents a hierarchical or flat namespace of items identified by string ItemIDs (for example `Line1.Filler.MotorTemp`). Each item has a value, quality and timestamp (VQT). The client creates a group, adds items to it, and then reads, writes or subscribes.

- **Value:** a VARIANT (COM variant type).
- **Quality:** a 16-bit word with quality, substatus and limit bits (for example Good, Bad, Uncertain).
- **Timestamp:** a FILETIME, typically assigned by the server or driver.
- **Properties:** a limited list of item properties (engineering units, ranges, descriptions) accessible through property interfaces.

The model gives no standardized way to express that a tag belongs to a motor, that the motor is part of a filler, or what a method on that equipment is. All structure is encoded in naming conventions and documentation.

### OPC UA Architecture

#### Specification Structure

IEC 62541 / OPC UA is a multi-part specification. The key parts:

| Part | Content |
| --- | --- |
| 1 | Overview and concepts |
| 2 | Security model |
| 3 | Address Space Model |
| 4 | Services |
| 5 | Information Model (base types and standard nodes) |
| 6 | Service Mappings (encodings and transports) |
| 7 | Profiles |
| 8 | Data Access |
| 9 | Alarms and Conditions |
| 10 | Programs |
| 11 | Historical Access |
| 12 | Discovery and Global Services |
| 13 | Aggregates |
| 14 | PubSub |
| 15 | Safety (OPC UA Safety, a black-channel mechanism) |
| 100 and higher | Device and domain companion models (device integration, and others), via the OPC Foundation |

Companion specifications are published jointly with industry groups (for example VDMA, PLCopen, AutomationML, MTConnect and others) and define standard information models for machine tools, robotics, packaging, injection molding, PackML and many other domains.

#### Services and Communication Models

OPC UA defines two communication models:

| Model | Description | Typical use |
| --- | --- | --- |
| Client/Server | Request/response and subscription services over a Secure Channel and Session | Configuration, browsing, method calls, SCADA/HMI, engineering |
| Publish/Subscribe (Part 14) | Publishers send DataSet messages to subscribers through UDP multicast, or through a broker (MQTT, AMQP), optionally over TSN | One-to-many data distribution, cloud uplink, deterministic cyclic exchange |

The Client/Server service sets include Discovery (FindServers, GetEndpoints), SecureChannel (OpenSecureChannel), Session (CreateSession, ActivateSession), NodeManagement, View (Browse, TranslateBrowsePathsToNodeIds), Attribute (Read, Write, HistoryRead), Method (Call), MonitoredItem and Subscription (including Publish).

Subscriptions and monitored items are the efficient access path. The client specifies a sampling interval, publishing interval, queue size and a filter (for example a deadband), and the server returns only changes. Data flows in response to client-issued Publish requests, so the server does not call into the client, which is the key firewall difference from DCOM callbacks.

#### Transport and Encoding

| Mapping | Encoding | Typical port | Notes |
| --- | --- | --- | --- |
| UA TCP (`opc.tcp`) with UA Secure Conversation | UA Binary | 4840 (registered) | Most efficient and most common. |
| HTTPS | UA Binary or JSON | 443 or configured | Easier through proxies and web infrastructure. |
| WebSockets (`opc.wss`) | UA Binary or JSON | Configured | Browser and web-friendly. |
| PubSub over UDP | UADP | Configured (multicast or unicast) | Low overhead, suitable for TSN and field-level. |
| PubSub over MQTT or AMQP | JSON or UADP | 8883 (MQTT/TLS) and others | Brokered distribution, cloud connectivity. |

OPC UA over a single TCP port with an outbound-initiated client connection is straightforward to place behind a firewall, compared with DCOM's endpoint mapper and dynamic ports. Port numbers and mapping availability depend on the product and its profile.

### Address Space and Information Model

#### Node Classes

The OPC UA address space is a graph of nodes connected by typed references. Every node has attributes (NodeId, BrowseName, DisplayName, Description and class-specific attributes).

| NodeClass | Role |
| --- | --- |
| Object | Represents a real or logical entity (for example a motor or a machine). |
| Variable | Holds a value with a data type, access level and optionally a history. |
| Method | A callable function with input and output arguments. |
| View | A subset of the address space for a particular purpose. |
| ObjectType | A template for Objects, supporting inheritance. |
| VariableType | A template for Variables. |
| ReferenceType | Defines the semantics of a reference between nodes. |
| DataType | Defines the data structure and encoding of values. |

Common reference types include `HasComponent` (composition), `HasProperty` (metadata), `Organizes` (folder-like grouping), `HasTypeDefinition`, `HasSubtype` and `HasModellingRule`.

#### Object-Oriented Modeling

A type definition describes structure once, and instances conform to it. Subtyping lets a vendor extend a standard type while remaining compatible with generic clients.

```mermaid
classDiagram
    class BaseObjectType
    class MotorType {
        +Variable ActualSpeed : Double
        +Variable BearingTemp : Double
        +Variable State : MotorStateEnum
        +Method Start()
        +Method Stop()
    }
    class SpeedControlledMotorType {
        +Variable SetpointSpeed : Double
        +Method SetSpeed(rpm Double)
    }
    class Motor_M104 {
        +ActualSpeed
        +BearingTemp
        +SetpointSpeed
    }
    BaseObjectType <|-- MotorType : HasSubtype
    MotorType <|-- SpeedControlledMotorType : HasSubtype
    SpeedControlledMotorType <|.. Motor_M104 : HasTypeDefinition
```

A client that understands `MotorType` can work with `Motor_M104` generically (browse, read standard variables), even if it has never seen the vendor's `SpeedControlledMotorType`, because the type hierarchy exposes the relationship.

#### Comparison to Classic OPC Modeling

| Aspect | Classic OPC DA | OPC UA |
| --- | --- | --- |
| Structure | Flat or simple hierarchy of string ItemIDs | Graph of typed nodes and references |
| Types | Basic VARIANT types, no user-defined structured types | Built-in and custom DataTypes (structures, enumerations, unions, arrays) |
| Semantics | Naming conventions and documentation | Type definitions, reference semantics, EngineeringUnits and range properties, companion specifications |
| Behavior | Read/write only (no standardized methods) | Methods with typed arguments |
| Events | Separate A&E specification | Events and Conditions in the same address space |
| History | Separate HDA specification | HistoryRead on Variables in the same address space |
| Discovery | Registry-based server enumeration (OPCEnum), local | Discovery services, endpoint and security policy discovery, global discovery server |

### Security Comparison

#### Classic OPC

Classic OPC has no security layer of its own. Security is inherited from COM/DCOM and Windows:

- Authentication depends on Windows accounts and DCOM authentication levels.
- Authorization depends on DCOM launch and access permissions and Windows ACLs.
- Wire protection (integrity and privacy) depends on the DCOM authentication level (for example packet integrity or packet privacy), which many installations lower for compatibility to make connections work.
- A common field practice has been to loosen DCOM settings (anonymous access, authentication level `None`, domain-less accounts) to get connectivity, which weakens the system.
- Over the years, vulnerabilities in DCOM and the underlying RPC have required Windows patches. Microsoft introduced hardening changes for DCOM authentication in recent updates, which can break existing Classic OPC connections unless the configuration matches. Confirm the current behavior and timing against Microsoft's documentation for the Windows versions deployed.
- Many Classic OPC servers run on end-of-life Windows versions that no longer receive patches, so compensating controls (isolation, dedicated conduits, application allow-listing) matter.

#### OPC UA Security Model

OPC UA integrates security in three layers:

| Layer | Mechanism | Purpose |
| --- | --- | --- |
| Application authentication | Application Instance Certificates (X.509) exchanged and validated against trust lists | Ensures that client and server are the applications they claim to be |
| Transport / message security | Secure Channel with Security Mode (`None`, `Sign`, `SignAndEncrypt`) and a Security Policy (algorithm suite) | Integrity, confidentiality, replay protection |
| User authentication and authorization | UserIdentityToken: anonymous, username/password, X.509 user certificate, or issued token (for example JWT) | Identifies the human or service, with authorization implemented by the server |
| Auditing | Audit events for sessions, certificate issues, node changes | Accountability |

Security policies are named suites. Older policies such as `Basic128Rsa15` and `Basic256` are deprecated, and `Basic256Sha256`, `Aes128_Sha256_RsaOaep` and `Aes256_Sha256_RsaPss` are the commonly used ones. Newer ECC-based policies have been added in recent specification versions, and support varies by stack and product [Unverified: check the current policy list in Part 7 and in the product documentation]. Disable deprecated policies and the `None` mode outside isolated test setups.

Typical secure session establishment:

```mermaid
sequenceDiagram
    participant C as OPC UA Client
    participant S as OPC UA Server
    C->>S: GetEndpoints (discovery, may use SecurityMode None)
    S-->>C: EndpointDescriptions (URL, SecurityMode, SecurityPolicy, UserTokenPolicies, server certificate)
    C->>S: OpenSecureChannel (client certificate, nonce)
    S-->>C: OpenSecureChannel response (server nonce, token)
    Note over C,S: Keys derived from nonces, messages signed and encrypted per policy
    C->>S: CreateSession
    S-->>C: Session ID, server nonce, server certificate
    C->>S: ActivateSession (UserIdentityToken)
    S-->>C: Session activated
    C->>S: CreateSubscription / CreateMonitoredItems
    loop Publishing interval
        C->>S: Publish request
        S-->>C: Publish response (data changes, events)
    end
```

Certificate management is the main operational burden. Each application needs an instance certificate, a trust list of accepted peers or issuing CAs, and a process for renewal and revocation. A Global Discovery Server (GDS) with certificate management (Part 12) can automate distribution and renewal where supported. Accepting every unknown certificate automatically, or leaving auto-trust on, removes the application authentication benefit. Treat the trust store as a security-relevant configuration.

**Example** (cryptographic parameters commonly visible in an Application Instance Certificate, as a checklist):

- Subject alternative name with the application URI (`urn:` or `http:` form) matching the application's configured URI, and the DNS name or IP address of the host.
- Key usage including digital signature, non-repudiation, key encipherment and data encipherment, with extended key usage for server and client authentication.
- RSA key length per the chosen security policy (2048 or 4096 bits for the common RSA-based policies), and a defined validity period with a renewal plan.

Mismatches between the certificate's URI or host name and the actual application are a frequent cause of rejected connections.

#### Security Posture Summary

| Aspect | Classic OPC (DCOM) | OPC UA |
| --- | --- | --- |
| Built-in encryption and signing | No (DCOM-dependent, configurable authentication levels) | Yes (Security Modes and Policies) |
| Application identity | Not standardized | X.509 application instance certificates |
| User authentication | Windows identity | Anonymous, username, certificate, token (server-enforced) |
| Firewall behavior | Endpoint mapper plus dynamic ports, callbacks | Single configurable port, client-initiated |
| Audit | Windows event logs, vendor-specific | Standardized audit events |
| Patch exposure | Windows RPC/DCOM | UA stack and application implementations |
| Operational burden | DCOM configuration and account management | Certificate and trust list management |

Both approaches need network segmentation, patching and monitoring. OPC UA's security features are available but not guaranteed to be enabled. Many deployments run with `None` or anonymous settings, and then provide no protection.

### Feature-by-Feature Comparison

| Dimension | Classic OPC (DA/HDA/A&E) | OPC UA |
| --- | --- | --- |
| Platform | Windows (COM/DCOM) | Platform-independent (Windows, Linux, macOS, RTOS, embedded, cloud) |
| Transport | DCOM/RPC | `opc.tcp`, HTTPS, WebSockets, UDP, MQTT, AMQP |
| Network traversal | Difficult across firewalls and zones | Single-port, outbound-friendly |
| Specifications | Separate DA, HDA, A&E (and others) | One integrated specification family (IEC 62541) |
| Data model | Flat/simple namespace, string ItemIDs | Object-oriented address space with types, references and metadata |
| Semantics | Convention only | Information models and companion specifications |
| Methods | Not in the base specifications | Method calls with typed arguments |
| Alarms | A&E (separate model) | Alarms and Conditions (integrated, stateful) |
| History | HDA (separate server) | HistoryRead on nodes, aggregates (Part 13) |
| Security | Delegated to DCOM/Windows | Built-in (certificates, signing, encryption, user tokens) |
| Redundancy | Vendor-specific | Specified server and client redundancy models |
| Discovery | Local registry (OPCEnum) | Discovery server, endpoint discovery, GDS |
| Scalability | Constrained by DCOM and Windows | Scales from microcontrollers (Nano/Micro profiles) to cloud servers |
| Pub/sub and cloud | Not applicable | PubSub with MQTT/AMQP/UDP, TSN mapping |
| Embedded deployment | Not practical | Server embedded in PLCs, drives and sensors |
| Standardization | OPC Foundation specifications | OPC Foundation specification, IEC 62541 |
| Lifecycle | Legacy, maintenance mode | Actively developed |

### Data Quality, Timestamps and Status

Classic OPC DA quality is a 16-bit value with limited standardized semantics. OPC UA uses a 32-bit `StatusCode` per value, with severity (Good, Uncertain, Bad), a sub-code that identifies a specific condition, and info bits (such as limit status and historian flags).

OPC UA `DataValue` carries:

- **Value:** a Variant of any built-in or structured type.
- **StatusCode:** the quality and condition of the value.
- **SourceTimestamp:** when the value was obtained at the source.
- **ServerTimestamp:** when the server recorded the value.
- Picosecond-resolution fields for the timestamps in the encoding, though the practical resolution depends on the device and its clock.

Keeping `SourceTimestamp` and `ServerTimestamp` distinct matters for latency analysis and for historians, and clocks must be synchronized (NTP or PTP) for the values to be meaningful across devices.

**Mapping notes:** When a Classic-to-UA gateway converts quality, it maps the OPC DA quality word to a UA StatusCode. The mapping is lossy in places and is implementation-specific, though the OPC Foundation's UA specification Part 8 includes mapping guidance.

### Practical Code Examples

#### Classic OPC DA Client (Conceptual, Python using OpenOPC-style API)

Classic OPC clients in Python typically use a COM-based wrapper and run on Windows only. API names vary by library, so treat this as illustrative:

```python
# Windows-only, requires an OPC DA client library and a registered OPC DA server (illustrative)
import OpenOPC

opc = OpenOPC.client()
opc.connect("Vendor.OPCServer.1", "plant-opc-host")
values = opc.read(["Line1.Filler.MotorTemp", "Line1.Filler.Speed"], group="g1")
for name, value, quality, timestamp in values:
    print(name, value, quality, timestamp)
opc.close()
```

Behavior depends on the DCOM configuration on both machines, which must grant permissions for the client's account.

#### OPC UA Client (Python, `asyncua`)

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://plc-gw.plant.example:4840"

async def main():
    client = Client(url=URL)
    # Security string format: policy,mode,cert,private_key[,server_cert]
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,"
        "/etc/opcua/client_cert.der,/etc/opcua/client_key.pem,"
        "/etc/opcua/server_cert.der"
    )
    client.set_user("monitor")
    client.set_password("<PASSWORD>")   # retrieve from a secret store in practice
    async with client:
        ns = await client.get_namespace_index("http://acme.example/Filler/")
        motor = await client.nodes.objects.get_child(
            [f"{ns}:Filler01", f"{ns}:Motor104"]
        )
        temp = await motor.get_child(f"{ns}:BearingTemp")
        print("Bearing temp:", await temp.read_value())

asyncio.run(main())

# Library API and certificate handling vary by version.
```

#### OPC UA Subscription with Deadband

```python
import asyncio
from asyncua import Client, ua

class Handler:
    def datachange_notification(self, node, val, data):
        print(node, val, data.monitored_item.Value.SourceTimestamp)

async def main():
    async with Client("opc.tcp://plc-gw.plant.example:4840") as client:
        node = client.get_node("ns=2;s=Filler01.Motor104.BearingTemp")
        sub = await client.create_subscription(1000, Handler())   # publishing interval 1000 ms
        await sub.subscribe_data_change(node)
        await asyncio.sleep(60)

asyncio.run(main())
```

The call above uses default monitored-item parameters. Sampling interval, queue size and deadband filters are set on the monitored item and exposed differently in each client library.

#### Server Sketch (Python, `asyncua`)

```python
import asyncio
from asyncua import Server, ua

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/acme/")
    server.set_server_name("Acme Filler Gateway")
    server.set_security_policy([ua.SecurityPolicyType.Basic256Sha256_SignAndEncrypt])

    idx = await server.register_namespace("http://acme.example/Filler/")
    filler = await server.nodes.objects.add_object(idx, "Filler01")
    temp = await filler.add_variable(idx, "BearingTemp", 61.4)
    await temp.set_writable(False)

    async with server:
        while True:
            await asyncio.sleep(1)
            await temp.write_value(61.4)   # replace with real data acquisition

asyncio.run(main())
```

Production servers require certificate and user-authentication configuration, access-level control, and an information model aligned with a relevant companion specification.

### Performance and Scalability Considerations

Absolute numbers depend on implementation, hardware and network conditions, so the guidance below is qualitative, with a small calculation to show the effect of the access model.

| Factor | Classic OPC DA | OPC UA |
| --- | --- | --- |
| Protocol overhead | DCOM/RPC, binary, per-call marshaling | UA Binary is compact. Secure Channel adds signing and encryption cost. |
| Change notification | Callback-based subscription groups | Subscription and monitored items with deadband, queueing and publish batching |
| Remote throughput | Often limited by DCOM and WAN latency | Batched Publish responses and request pipelining tolerate WAN latency better |
| Encryption cost | Depends on DCOM level | `SignAndEncrypt` adds CPU load, noticeable on small embedded targets, mitigated by hardware crypto where available |
| Memory footprint | Windows service | Profiles scale from Nano Embedded to Standard servers [Unverified: footprint figures depend on the stack] |

#### Polling versus Subscription Load

For $N$ items polled at interval $T$ (seconds), the number of item reads per second is:

$$R_{poll} = \frac{N}{T}$$

A subscription generates notifications only for changes. If a fraction $p$ of items changes per sampling interval:

$$R_{sub} = p \cdot \frac{N}{T_s}$$

where $T_s$ is the sampling interval, and reads at the server happen internally at $N/T_s$ regardless of what is transmitted. The network benefit comes from transmitting only changed values.

**Example:** 10,000 items, sampled every 1 s, with 5% of values changing per second. A polling client that requests all items every second transfers 10,000 values per second. A subscription transfers about 500 value notifications per second, a reduction of 95% in values on the wire. Server-side sampling still runs on 10,000 items per second, so the server CPU load does not fall by the same factor. Actual savings vary with message batching and headers.

#### Message Size Effect

The UA Binary encoding of a `Double` value in a DataValue with status and timestamps is on the order of tens of bytes, plus Secure Channel headers and signature or padding when encrypted. Batching many notifications into one Publish response amortizes headers. Exact sizes depend on encoding options, security policy and notification content.

### Migration Strategies

| Strategy | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Replace natively | Upgrade the server product (or device firmware) to a native OPC UA server and update clients | Cleanest result: security, semantics, no DCOM | Requires vendor support, project effort, and downtime planning |
| Wrapper (UA server in front of a Classic server) | A UA server translates UA requests to Classic DA/HDA/A&E calls on the same host or a nearby one | Quick modernization of clients and network paths | Inherits the flat model and DCOM dependency (locally), and mapping losses |
| Proxy (Classic client in front of a UA server) | A COM server forwards Classic requests to a UA server | Keeps legacy clients working during server upgrade | Information model is flattened to fit DA |
| Gateway or tunneler | Classic-to-UA gateway to carry Classic traffic over UA transport between hosts, eliminating DCOM across the network | Removes remote DCOM, simplifies firewalls | Added component, and still requires a Classic server and client on each end |
| Parallel run | Operate both interfaces, migrate clients gradually | Low risk, rollback available | Dual maintenance, risk of divergent configurations |
| Edge protocol conversion | Replace the OPC layer with a gateway that speaks the device protocol directly and exposes OPC UA | Can bypass Classic servers altogether | Driver coverage varies by gateway product |

```mermaid
flowchart TD
    A["Inventory Classic OPC servers, clients, ItemIDs, and dependencies"] --> B{"Vendor offers native OPC UA for server or device?"}
    B -- "Yes" --> C["Plan native UA upgrade, map ItemIDs to UA nodes, test clients"]
    B -- "No" --> D{"Remote DCOM crossing network zones?"}
    D -- "Yes" --> E["Introduce tunneling gateway to remove remote DCOM"]
    D -- "No" --> F{"Legacy clients can be updated?"}
    E --> F
    F -- "Yes" --> G["Deploy UA wrapper next to Classic server, move clients to UA"]
    F -- "No" --> H["Deploy UA server upgrade plus Classic proxy for legacy clients"]
    C --> I["Enable security policy, certificates, user auth"]
    G --> I
    H --> I
    I --> J["Parallel run, validate quality, timestamps, history, alarms"]
    J --> K["Decommission Classic components, harden and monitor"]
```

#### Migration Checklist

1. **Inventory:** list every Classic server (DA, HDA, A&E), version, host operating system, ProgIDs/CLSIDs, client applications, item counts and update rates.
2. **Map data:** convert ItemIDs to NodeIds and decide how structure is presented (flat mirror or a modeled hierarchy aligned with a companion specification).
3. **Quality and time:** define how OPC DA quality maps to StatusCode, and verify timestamp source (device versus server) on both sides.
4. **Alarms and history:** map A&E events to UA Alarms and Conditions, and HDA aggregates to UA aggregate functions, noting that semantic differences exist and require testing.
5. **Security design:** define security policies, trust lists, user authentication, certificate lifecycle and the network zones involved.
6. **Network design:** replace DCOM firewall rules with specific UA endpoint rules between defined zones.
7. **Test:** run side-by-side comparisons of values, quality, update behavior and failover.
8. **Cutover and rollback:** stage clients, keep the Classic path available until validated, and document the rollback procedure.
9. **Decommission:** remove DCOM exposure, delete unused accounts, and update asset inventories.

**Example** (a simple ItemID-to-NodeId mapping table for a wrapper or migration spreadsheet):

| Classic ItemID | UA NodeId | UA BrowsePath | Type |
| --- | --- | --- | --- |
| `Line1.Filler.MotorTemp` | `ns=2;s=Filler01.Motor104.BearingTemp` | `/Objects/Filler01/Motor104/BearingTemp` | Double |
| `Line1.Filler.Speed` | `ns=2;s=Filler01.Motor104.ActualSpeed` | `/Objects/Filler01/Motor104/ActualSpeed` | Double |
| `Line1.Filler.State` | `ns=2;s=Filler01.State` | `/Objects/Filler01/State` | Enumeration |

#### Firewall Rules Comparison

| Item | Classic OPC (DCOM) | OPC UA |
| --- | --- | --- |
| Ports | TCP 135 (endpoint mapper), dynamic RPC range (restrictable), possibly callback ports toward the client | One configured port per server endpoint (commonly 4840) |
| Direction | Bidirectional (callbacks) | Client initiates, responses and Publish data flow on that connection |
| NAT friendliness | Poor | Good (endpoint URL and certificate host name must still match what the client uses) |
| Inspection | Limited, DCOM is awkward for firewalls | Opaque when encrypted, so rely on endpoint allow-listing and OPC UA-aware monitoring |

Where OPC UA crosses a zone boundary, document it as an IEC 62443 conduit with defined endpoints, security policy and owner.

### Interoperability and Certification

- The OPC Foundation defines conformance **profiles** and **facets** (for example Nano Embedded Device, Micro Embedded Device, Embedded, Standard server profiles, and facets for features such as methods, alarms, historical access and PubSub) so that products declare what they support.
- A **Compliance Test Tool (CTT)** and a certification laboratory process verify conformance and interoperability. A product's declared profiles and its certificate listing show what has been tested.
- Interoperability depends on the facets and the **companion specification** version both sides implement. A server that supports a companion specification still may implement only part of it, so verify the supported optional features.
- Classic OPC also had compliance testing, but its interfaces and the DCOM environment varied in practice, and compatibility problems commonly arose from configuration and version differences.

### Semantic Interoperability

OPC UA's contribution to semantic interoperability goes beyond transport:

| Mechanism | Description |
| --- | --- |
| Typed address space | Clients can discover structure from types instead of from naming conventions. |
| Engineering units and ranges | `EUInformation` and `EURange` properties (for example, units coded using UNECE Recommendation 20) give values physical meaning. |
| Companion specifications | Standardized information models for domains (machine tools, robotics, packaging, injection molding, PackML and others) mean different vendors expose comparable structures. |
| Namespaces | Each information model has a namespace URI, and NamespaceIndex values are mapped per server, so clients identify models by URI and not by index. |
| Dictionary and semantic references | Nodes can reference external definitions (for example ECLASS or IEC CDD identifiers through properties or companion models). Usage varies by model. |
| Asset Administration Shell mapping | An OPC UA information model for AAS exists, linking OPC UA to the Industry 4.0 digital twin concept. |
| Nodeset files | Information models are exchanged as XML NodeSet2 files, which servers import to expose the model. |

A NodeId such as `ns=2;s=Filler01.Motor104.BearingTemp` uses a server-specific namespace index (`ns=2`). A client should resolve the namespace index from the namespace array at connect time, and not hard-code it.

**Conclusion (semantics):** Classic OPC moves values. OPC UA moves values with their structure, type, units and behavior, which makes machine-readable integration across vendors possible, as long as products implement and expose the relevant models consistently.

### Use Cases and Selection Guidance

| Situation | Recommendation |
| --- | --- |
| New project with new controllers and software | OPC UA only. Prefer products that include native UA servers and the relevant companion specifications. |
| Existing Classic server on Windows, clients on the same host | Maintain with isolation, plan migration, and avoid exposing DCOM across networks. |
| Remote clients accessing a Classic server across zones | Introduce a tunneling gateway or a UA wrapper to eliminate remote DCOM. |
| Legacy client that supports only DA | Keep a Classic proxy or the original server for it, on a segmented host, and schedule replacement. |
| Cloud or analytics integration | OPC UA (Client/Server to an edge gateway, or PubSub with MQTT/AMQP). |
| Deterministic field-level exchange between controllers | Evaluate OPC UA PubSub over TSN and OPC UA FX where product support exists [Unverified: maturity and interoperability depend on vendors and profiles]. |
| Constrained embedded device | OPC UA with a Nano or Micro Embedded profile if resources permit, otherwise a gateway. |
| Safety communication | Use certified safety protocols. OPC UA Safety exists but must be applied only per its safety certification and the relevant standards. |

### Risks and Limitations of OPC UA

- **Complexity:** certificates, trust lists, information models and many optional features raise the engineering and operational effort relative to simple Classic OPC setups.
- **Misconfiguration:** servers running with `None` security, anonymous access, auto-accepted certificates or default credentials negate the security advantage.
- **Implementation variance:** different stacks and products interpret optional features differently, so test with the actual client and server.
- **Resource limits:** small devices have limited sessions, subscriptions, monitored items and security processing capacity. Check the vendor's stated limits.
- **Mapping loss:** converting from Classic models flattens semantics. A wrapper does not create a good information model.
- **Real-time:** Client/Server is not a hard real-time protocol. Deterministic cyclic exchange is a PubSub-over-TSN or field-protocol topic, not a Client/Server one.
- **Legacy persistence:** Classic OPC servers can remain in use for a long time, and the surrounding Windows environment must be maintained or isolated accordingly.

### Common Pitfalls

1. Treating a Classic-to-UA wrapper as a full modernization, and then wondering why the address space is flat and semantic-free.
2. Opening wide DCOM port ranges and weakening authentication levels to "make it work".
3. Running OPC UA with `SecurityMode=None` and anonymous access in production.
4. Auto-accepting all client or server certificates, which defeats application authentication.
5. Letting application instance certificates expire without a renewal process.
6. Mismatched host names or application URIs in certificates, causing connection rejections.
7. Hard-coding `NamespaceIndex` values instead of resolving namespace URIs at runtime.
8. Using many short-polling reads instead of subscriptions with appropriate sampling, queue and deadband settings.
9. Ignoring the difference between `SourceTimestamp` and `ServerTimestamp`, and then misinterpreting latency or ordering.
10. Overlooking quality and status mapping when moving between DA quality words and UA StatusCodes.
11. Assuming a server that claims a companion specification implements all of its optional parts.
12. Not documenting the cross-zone OPC UA connections as conduits, leaving them unmonitored.
13. Migrating clients before verifying alarms and history semantics against the new server.

### Standards and References

- IEC 62541 series (OPC Unified Architecture), including Parts 1–15 and the OPC Foundation's later parts and companion specifications
- OPC Foundation specifications for Classic OPC: OPC DA 1.0/2.05a/3.0, OPC HDA 1.20, OPC A&E 1.10, OPC XML-DA, OPC DX
- OPC UA Part 2 (Security), Part 4 (Services), Part 6 (Mappings), Part 7 (Profiles), Part 12 (Discovery and Global Services), Part 14 (PubSub)
- OPC Foundation guidance on OPC UA security (security policies, certificate management, GDS)
- Microsoft documentation on DCOM and RPC hardening for Windows versions in use
- IEC 62443 series (zones, conduits, secure product and system requirements)
- RAMI 4.0 (DIN SPEC 91345) and the Asset Administration Shell specifications (IEC 63278)
- UNECE Recommendation 20 (units of measure codes)

**Conclusion**

Classic OPC solved a real problem in the 1990s by giving industrial software a common way to read device data, but it did so through COM/DCOM, which fixed it to Windows, made network and security configuration fragile, and left semantics to naming conventions. OPC UA keeps the core idea of standard data access and rebuilds it with platform independence, one integrated address space for data, alarms and history, built-in security based on certificates and policies, firewall-friendly transport, object-oriented information models with companion specifications, and publish/subscribe for scalable and cloud-oriented exchange. For new work, OPC UA is the clear choice. For existing plants, the practical task is a staged migration: inventory, isolate and reduce DCOM exposure, introduce gateways or wrappers where needed, move clients to native UA, and invest in information models and certificate management so that the benefits of OPC UA are realized and not just its transport. Product support for specific profiles, security policies and companion specifications varies, so verify against vendor documentation and conformance results.

**Related Topics**

- OPC UA information modeling and NodeSet2 XML design
- OPC UA companion specifications (machine tools, robotics, packaging, PackML, Device Integration)
- OPC UA security configuration, PKI and Global Discovery Server certificate management
- OPC UA PubSub (UADP, JSON, MQTT, AMQP) and TSN integration
- OPC UA FX (Field eXchange) for controller-to-controller communication
- OPC UA Alarms and Conditions and historical access in practice
- Asset Administration Shell and OPC UA mapping
- DCOM hardening and legacy Classic OPC isolation strategies
- OPC UA gateways, wrappers and tunneling products
- OPC UA conformance profiles, facets and certification testing
- ECLASS, IEC CDD and semantic identification of properties
- IEC 62443 conduit design for OPC UA connections
## OPC UA Architecture and Address Space


### Overview

**OPC UA** (Open Platform Communications Unified Architecture, standardized as IEC 62541) is a platform-independent, service-oriented interoperability standard for industrial and robotic systems. It combines three things that earlier industrial protocols kept separate:

1. A **communication architecture** (client/server and publish/subscribe) with built-in security.
2. A **meta-model** (the *Address Space*) for exposing data, behavior, and relationships as a graph of typed nodes.
3. A **framework for information models** (companion specifications) that give domain-specific semantics, e.g., robots, machine tools, field devices.

In a Systems Architecture & Design context for Robotics & Automation, OPC UA serves as the semantic integration layer between robot controllers, PLCs, MES/SCADA systems, edge gateways, and cloud analytics. It carries not only values but also **self-describing structure**: a client can browse an unknown server and discover what a robot, axis, or gripper is, what its data types are, and which methods it exposes.

**Key Points**

- OPC UA is *not* just a transport; it is a transport + security + object model + service set.
- The Address Space is a **graph** of **Nodes** connected by typed **References**.
- Nodes belong to one of **eight NodeClasses**; each NodeClass defines a fixed set of **Attributes**.
- Semantics come from **type definitions** (ObjectTypes, VariableTypes, DataTypes, ReferenceTypes) that are themselves nodes in the same Address Space.
- Two communication models exist: **Client/Server** (sessions, request/response, subscriptions) and **PubSub** (brokerless UDP/Ethernet or broker-based MQTT/AMQP).

---

### Specification Structure

The IEC 62541 / OPC 10000 series is split into numbered parts. Core parts relevant to architecture and the Address Space:

| Part | Title | Focus |
| --- | --- | --- |
| 1 | Overview and Concepts | Architecture overview, terminology |
| 2 | Security Model | Threat model, security objectives |
| 3 | Address Space Model | Nodes, NodeClasses, Attributes, References |
| 4 | Services | Abstract service definitions |
| 5 | Information Model | Namespace 0 standard nodes and types |
| 6 | Mappings | Encodings (Binary/XML/JSON) and transports |
| 7 | Profiles | Conformance Units, Profiles, Facets |
| 8 | Data Access | Analog items, engineering units, ranges |
| 9 | Alarms and Conditions | Event-based alarm model |
| 11 | Historical Access | HistoryRead/HistoryUpdate semantics |
| 12 | Discovery and Global Services | LDS, GDS, certificate management |
| 13 | Aggregates | Interpolation, min/max, averages over history |
| 14 | PubSub | Publisher/Subscriber model |
| 100 | Devices | Device Integration (DI) companion model |

Part numbering for later parts (safety, state machines, file transfer, role-based security, etc.) and exact feature availability are release-dependent; consult the specification release your stack implements (e.g., 1.04 vs. 1.05).

---

### Architectural Model

#### Layered Stack

The client/server architecture separates concerns into layers that can be implemented, replaced, or profiled independently.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>OPC UA Client/Server Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">OPC UA Layered Architecture (svg_diagram)</text>

<text x="150" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">OPC UA Client</text>

<text x="630" y="52" text-anchor="middle" font-weight="bold" fill="`#111111`">OPC UA Server</text>

<rect x="40" y="62" width="220" height="48" fill="#cfe8ff" stroke="#1f4e79" />
<text x="150" y="82" text-anchor="middle" fill="#111111">Client Application</text>
<text x="150" y="99" text-anchor="middle" fill="#111111">(HMI, MES, analytics)</text>
<rect x="520" y="62" width="220" height="48" fill="#cfe8ff" stroke="#1f4e79" />
<text x="630" y="82" text-anchor="middle" fill="#111111">Server Application</text>
<text x="630" y="99" text-anchor="middle" fill="#111111">+ Address Space (nodes)</text>
<rect x="40" y="120" width="220" height="40" fill="#d9f2d9" stroke="#2d6a2d" />
<text x="150" y="145" text-anchor="middle" fill="#111111">Service Sets (client API)</text>
<rect x="520" y="120" width="220" height="40" fill="#d9f2d9" stroke="#2d6a2d" />
<text x="630" y="145" text-anchor="middle" fill="#111111">Service Sets (Browse, Read, ...)</text>
<rect x="40" y="170" width="220" height="40" fill="#fff2cc" stroke="#7f6000" />
<text x="150" y="195" text-anchor="middle" fill="#111111">Encoding: Binary / JSON / XML</text>
<rect x="520" y="170" width="220" height="40" fill="#fff2cc" stroke="#7f6000" />
<text x="630" y="195" text-anchor="middle" fill="#111111">Encoding: Binary / JSON / XML</text>
<rect x="40" y="220" width="220" height="40" fill="#f8d7da" stroke="#842029" />
<text x="150" y="245" text-anchor="middle" fill="#111111">Secure Channel (sign/encrypt)</text>
<rect x="520" y="220" width="220" height="40" fill="#f8d7da" stroke="#842029" />
<text x="630" y="245" text-anchor="middle" fill="#111111">Secure Channel (sign/encrypt)</text>
<rect x="40" y="270" width="220" height="40" fill="#e2e3e5" stroke="#41464b" />
<text x="150" y="295" text-anchor="middle" fill="#111111">Transport: TCP / HTTPS / WSS</text>
<rect x="520" y="270" width="220" height="40" fill="#e2e3e5" stroke="#41464b" />
<text x="630" y="295" text-anchor="middle" fill="#111111">Transport: TCP / HTTPS / WSS</text>
<line x1="260" y1="290" x2="520" y2="290" stroke="#111111" stroke-width="2" stroke-dasharray="6,4" />
<text x="390" y="282" text-anchor="middle" fill="#111111">opc.tcp://host:4840</text>
<text x="390" y="306" text-anchor="middle" fill="#111111">Network</text>

<text x="390" y="345" text-anchor="middle" fill="`#111111`">Each layer on the client talks logically to the same layer on the server.</text>

<text x="390" y="365" text-anchor="middle" fill="`#111111`">Layers can be swapped (e.g., HTTPS+JSON instead of TCP+Binary) without changing the Address Space.</text>

</svg>

**Layer responsibilities**

| Layer | Responsibility |
| --- | --- |
| Application | Business logic; the server owns the Address Space and maps nodes to real I/O, controller variables, or databases |
| Service Sets | Abstract request/response operations (Discovery, SecureChannel, Session, View, Attribute, Method, Subscription, etc.) |
| Encoding | Serialization of built-in types and structures: UA Binary (compact, default for `opc.tcp`), JSON, XML |
| Secure Channel | Message signing/encryption, sequence numbers, token renewal (UA Secure Conversation for binary over TCP) |
| Transport | `opc.tcp` (UA TCP, default port 4840), HTTPS, WebSockets (`opc.wss`; availability depends on specification release and stack) |

#### Communication Patterns

```mermaid
flowchart LR
    subgraph CS[Client/Server]
        C1[Client] -- "Sessions, Browse, Read, Write, Call, Subscribe" --> S1[Server + Address Space]
        S1 -- "Publish responses: data changes, events" --> C1
    end
    subgraph PS[PubSub]
        P[Publisher] -- "NetworkMessages (UADP/JSON)" --> M[(Broker: MQTT/AMQP) or UDP/Ethernet/TSN]
        M --> Sub[Subscriber]
    end
```

- **Client/Server**: connection-oriented, stateful (sessions and subscriptions), supports discovery of the full model, method calls, history, and fine-grained access control.
- **PubSub**: one-to-many, loosely coupled. A Publisher sends **DataSets** (selected fields from a **PublishedDataSet**) in **NetworkMessages** via a **WriterGroup**; Subscribers use **ReaderGroups/DataSetReaders**. Transports include UADP over UDP/Ethernet (suitable for real-time and TSN deployments) and MQTT/AMQP brokers carrying UADP or JSON. Client/Server and PubSub can coexist on one device and share the same Address Space as the source of data and metadata.

#### Deployment Topologies in Robotics and Automation

```mermaid
flowchart TD
    Cloud[Cloud / Analytics] -->|OPC UA over HTTPS or MQTT PubSub| Edge[Edge Gateway / Aggregating Server]
    MES[MES / SCADA Client] -->|Client/Server| Edge
    Edge -->|Client/Server| PLC[PLC OPC UA Server]
    Edge -->|Client/Server| RC[Robot Controller OPC UA Server]
    Edge -->|Client/Server| CNC[CNC / Machine Server]
    RC -.->|PubSub over UDP/TSN| PLC
```

An **aggregating server** (or gateway) is a server whose Address Space is built from the Address Spaces of other servers (it acts as a client toward them). This reduces the number of connections a consumer must manage, provides a single security boundary, and can normalize vendor-specific models into a common companion-specification shape.

---

### Security Architecture

OPC UA defines security as part of the standard rather than an add-on.

- **Application Instance Certificates**: each application (client or server) is identified by an X.509 certificate; peers validate certificates against a **trust list** (and optionally CRLs). Certificates contain an **ApplicationUri** that must match the application's configuration.
- **Security Modes**: `None`, `Sign`, `SignAndEncrypt`, applied per **SecureChannel**.
- **Security Policies**: define algorithms (e.g., `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss`). Older policies (e.g., `Basic128Rsa15`, `Basic256`) are deprecated in current specification releases. Newer releases add elliptic-curve policies [version-dependent].
- **User Authentication** (at session activation): Anonymous, UserName/Password, X.509 certificate, IssuedToken (e.g., JWT).
- **Authorization**: via Attributes such as `AccessLevel`/`UserAccessLevel`, `WriteMask`, and in newer releases **Role-based permissions** (`RolePermissions`).
- **Endpoints**: a server advertises **EndpointDescriptions** (URL + security mode + policy + accepted user token types). Clients call `GetEndpoints` and pick one.

**Connection establishment sequence**

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Hello (UA TCP) / Acknowledge
    C->>S: GetEndpoints
    S-->>C: EndpointDescriptions
    C->>S: OpenSecureChannel (certificates, nonces)
    S-->>C: SecureChannel established (token, keys)
    C->>S: CreateSession
    S-->>C: SessionId, server nonce, server certificate
    C->>S: ActivateSession (user identity token)
    S-->>C: Session active
    C->>S: Browse / Read / Write / Call / CreateSubscription
```

---

### Service Sets

Services are the operations a client invokes on a server. Each is defined abstractly (Part 4) and mapped to wire formats (Part 6).

| Service Set | Representative Services | Purpose |
| --- | --- | --- |
| Discovery | `FindServers`, `GetEndpoints`, `RegisterServer` | Locate servers and endpoints |
| SecureChannel | `OpenSecureChannel`, `CloseSecureChannel` | Establish/renew secure channel |
| Session | `CreateSession`, `ActivateSession`, `CloseSession`, `Cancel` | Application-level session |
| NodeManagement | `AddNodes`, `AddReferences`, `DeleteNodes`, `DeleteReferences` | Modify the Address Space (often restricted) |
| View | `Browse`, `BrowseNext`, `TranslateBrowsePathsToNodeIds`, `RegisterNodes`, `UnregisterNodes` | Navigate the graph |
| Query | `QueryFirst`, `QueryNext` | Filtered queries over node sets |
| Attribute | `Read`, `Write`, `HistoryRead`, `HistoryUpdate` | Access attribute values |
| Method | `Call` | Invoke Methods on Objects |
| MonitoredItem | `CreateMonitoredItems`, `ModifyMonitoredItems`, `SetMonitoringMode`, `SetTriggering`, `DeleteMonitoredItems` | Configure what is sampled/watched |
| Subscription | `CreateSubscription`, `ModifySubscription`, `SetPublishingMode`, `Publish`, `Republish`, `TransferSubscriptions`, `DeleteSubscriptions` | Report changes asynchronously |

#### Subscription Mechanism

A **Subscription** contains **MonitoredItems**. Each MonitoredItem samples a node Attribute (or an Object's event notifier) at a **sampling interval**, applies a **filter** (e.g., `DataChangeFilter` with a deadband, or an `EventFilter`), and enqueues notifications in a per-item queue. The server sends queued notifications in `Publish` responses at the **publishing interval**. If no data is available, the server sends a keep-alive.

Timing relationships:

$$T_{lifetime} = N_{lifetime} \cdot T_{publish}$$



$$T_{keepalive} = N_{keepalive} \cdot T_{publish}$$

The specification requires the lifetime count to be at least three times the keep-alive count so that a subscription survives several missed keep-alives before the server deletes it. Servers may revise requested intervals and queue sizes; clients must read the revised values from the response.

---

### Address Space

#### Concept

The **Address Space** is the set of Nodes a server exposes to clients. It is a **directed, typed graph**:

- **Nodes** are vertices.
- **References** are directed, typed edges from a source node to a target node.
- Type information (what an "Axis" is) lives in the same graph as instance information (this particular axis), so a client can discover both with the same Browse operation.

```mermaid
flowchart TD
    Root["Root (i=84)"] -->|Organizes| Objects["Objects (i=85)"]
    Root -->|Organizes| Types["Types (i=86)"]
    Root -->|Organizes| Views["Views (i=87)"]
    Objects -->|Organizes| Server["Server (i=2253)"]
    Objects -->|Organizes| Cell["RobotCell (FolderType)"]
    Cell -->|HasComponent| R1["Robot1 : RobotType"]
    R1 -->|HasComponent| A1["Axis1 : AxisType"]
    A1 -->|HasComponent| Pos["ActualPosition : AnalogItemType"]
    A1 -->|HasProperty| Name["SerialNumber"]
    R1 -->|HasComponent| M1["MoveTo (Method)"]
    R1 -.->|HasTypeDefinition| RT["RobotType (ObjectType)"]
    Types -->|Organizes| ObjT["ObjectTypes"]
    ObjT -->|Organizes| BOT["BaseObjectType (i=58)"]
    BOT -->|HasSubtype| RT
```

#### NodeClasses

Every node is exactly one of eight NodeClasses:

| NodeClass | Role | Typical Robotics Use |
| --- | --- | --- |
| **Object** | Structures the Address Space; contains Variables, Methods, other Objects; can emit Events | A robot, axis, gripper, controller, program |
| **Variable** | Holds a value (with data type, access level, timestamps, status) | Joint position, tool-center-point pose, temperature |
| **Method** | Callable function with input/output arguments, owned by an Object | `MoveTo`, `StartProgram`, `Calibrate` |
| **View** | Subset of the Address Space for a specific purpose | A "maintenance view" of selected diagnostics |
| **ObjectType** | Template for Objects (type definition) | `RobotType`, `AxisType` |
| **VariableType** | Template for Variables | `AnalogItemType`, `PropertyType` |
| **ReferenceType** | Defines semantics of a reference | `HasComponent`, `Organizes` |
| **DataType** | Defines the structure/encoding of values | `Double`, enumeration `RobotModeEnum`, structure `PoseStruct` |

#### Attributes

Attributes are the only elements of the model that carry data values; they are defined by the NodeClass and accessed via `Read`/`Write`.

**Attributes common to all NodeClasses**

| Attribute | Description |
| --- | --- |
| `NodeId` | Unique identifier within the server |
| `NodeClass` | One of the eight classes |
| `BrowseName` | Non-localized `QualifiedName` (namespace index + name) used for programmatic identification |
| `DisplayName` | Localized human-readable name |
| `Description`, `WriteMask`, `UserWriteMask` | Optional descriptive and write-permission attributes |
| `RolePermissions`, `UserRolePermissions`, `AccessRestrictions` | Optional, security-related (release-dependent) |

**Class-specific attributes (selected)**

| NodeClass | Attributes |
| --- | --- |
| Variable | `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing` |
| Object | `EventNotifier` |
| Method | `Executable`, `UserExecutable` |
| ObjectType / VariableType / DataType / ReferenceType | `IsAbstract` (VariableType also has `Value`, `DataType`, `ValueRank`) |
| ReferenceType | `Symmetric`, `InverseName` |
| DataType | `DataTypeDefinition` (structure/enum fields) |
| View | `ContainsNoLoops`, `EventNotifier` |

A read of a `Variable`'s `Value` returns a **DataValue**: the value, a **StatusCode** (Good/Uncertain/Bad), a source timestamp, and a server timestamp. The status code is how a server tells a client that a sensor value is stale or a drive is unreachable without removing the node.

#### NodeIds and Namespaces

A **NodeId** has three parts: a **NamespaceIndex** (UInt16), an **IdentifierType**, and an **Identifier**.

| IdentifierType | Text form | Example |
| --- | --- | --- |
| Numeric | `i=` | `ns=0;i=2253` |
| String | `s=` | `ns=2;s=Robot1.Axis1.ActualPosition` |
| GUID | `g=` | `ns=3;g=09087e75-8e5e-499b-954f-f2a9603db28a` |
| Opaque (ByteString) | `b=` | `ns=2;b=M/RbKBsRVkePCePcx24oRA==` |

- **Namespace 0** is the OPC UA standard namespace (types and nodes defined by the specification).
- Other namespaces are identified by **NamespaceUri** strings. The **NamespaceIndex is server-local and may differ between servers or sessions**; clients must resolve indices by reading the server's `NamespaceArray` (`ns=0;i=2255`) and should persist NamespaceUri + identifier (an **ExpandedNodeId**) instead of raw indices.
- A `BrowseName` is also namespace-qualified (`2:ActualPosition`), which lets multiple models define a node with the same name without collision.

#### References

A reference is defined by **(SourceNode, ReferenceType, TargetNode)** plus a direction. Reference types form their own hierarchy rooted at `References`.

| ReferenceType | NodeId (ns=0) | Hierarchical | Meaning |
| --- | --- | --- | --- |
| `References` | i=31 | n/a | Abstract root |
| `HierarchicalReferences` | i=33 | Yes | Abstract parent of hierarchy-forming references |
| `NonHierarchicalReferences` | i=32 | No | Abstract parent of cross-links |
| `Organizes` | i=35 | Yes | Folder-style grouping |
| `HasComponent` | i=47 | Yes | Part-of relationship (Objects/Variables/Methods as components) |
| `HasProperty` | i=46 | Yes | Static metadata (a Property) |
| `HasSubtype` | i=45 | Yes | Type inheritance |
| `HasTypeDefinition` | i=40 | No | Instance to its type |
| `HasModellingRule` | i=37 | No | Instance declaration to its modelling rule |
| `HasEncoding` | i=38 | No | DataType to its encoding node |
| `GeneratesEvent` | i=41 | No | Node/Method can generate an EventType |
| `HasEventSource` / `HasNotifier` | i=36 / i=48 | Yes | Event propagation hierarchies |

Hierarchical references create **browsable trees** (though the overall graph may contain cross-links and, depending on the model, loops via non-hierarchical references). Subtypes of reference types let clients browse generically: browsing with `HierarchicalReferences` and `includeSubtypes=true` returns all hierarchical children regardless of whether they are components, properties, or organized nodes.

#### Properties, Data Variables, and Components

- A **Property** is a Variable of `PropertyType` attached via `HasProperty`; it describes characteristics of its parent (e.g., `EngineeringUnits`, `SerialNumber`) and cannot itself have Properties.
- A **DataVariable** (type `BaseDataVariableType` or subtype) attached via `HasComponent` represents content of its parent (e.g., `ActualPosition`) and may have its own Properties.
- **Methods** attached by `HasComponent` represent operations on the parent Object.

This distinction lets clients separate "what describes this thing" from "what this thing contains."

#### Type System and Instantiation

OPC UA uses **type definitions with inheritance**:

- `BaseObjectType` (i=58), `BaseVariableType` (i=62), `BaseDataType` (i=24), and `FolderType` (i=61) are root types in namespace 0.
- A subtype (via `HasSubtype`) inherits the **InstanceDeclarations** of its supertype and may add more.
- An **InstanceDeclaration** is a child node of a type definition that describes a member every instance has (or may have). Each carries a **ModellingRule** via `HasModellingRule`.

| ModellingRule | Meaning |
| --- | --- |
| `Mandatory` (i=78) | Every instance must contain the member |
| `Optional` (i=80) | Instance may contain the member |
| `MandatoryPlaceholder` / `OptionalPlaceholder` | One-or-more / zero-or-more instances with arbitrary BrowseNames (e.g., a variable number of axes) |
| `ExposesItsArray` | Array-element exposure semantics for variables |

An instance points to its type with `HasTypeDefinition`. A client that knows `RobotType` from a companion specification can locate any instance of it (or its subtypes) and rely on the mandatory members being present, using `TranslateBrowsePathsToNodeIds` with relative paths of BrowseNames rather than hard-coded NodeIds.

#### Data Types

- **Built-in types**: Boolean, SByte/Byte, Int16/UInt16, Int32/UInt32, Int64/UInt64, Float, Double, String, DateTime, Guid, ByteString, XmlElement, NodeId, ExpandedNodeId, StatusCode, QualifiedName, LocalizedText, ExtensionObject, DataValue, Variant, DiagnosticInfo.
- **Enumerations** and **Structures** are user-defined DataTypes with a `DataTypeDefinition` attribute, enabling clients to decode custom structures dynamically without compile-time knowledge. (Support for dynamic decoding varies by SDK.)
- **ValueRank** (scalar, array, any) and **ArrayDimensions** constrain Variable values.

#### Events, Alarms, and Methods

- An Object with `EventNotifier` set can be monitored for **Events**; event types form a hierarchy rooted at `BaseEventType`. Clients attach an `EventFilter` (select clauses and where clauses) to a MonitoredItem. Alarm & Condition types add state-machine behavior (active, acknowledged, confirmed).
- **Methods** are invoked by `Call(objectId, methodId, inputArguments)`. Argument metadata is exposed through `InputArguments`/`OutputArguments` Property nodes, so a client can build a call dialog without prior knowledge.

---

### Information Models and Companion Specifications

The Address Space provides the *mechanism*; **information models** provide the *domain vocabulary*.

| Layer | Examples |
| --- | --- |
| Base model | Namespace 0 (OPC 10000-5) |
| Foundation companion specs | Devices (DI, OPC 10000-100), Data Access types, Alarms & Conditions |
| Domain companion specs | Robotics (OPC 40010 series), Machinery (OPC 40001 series), PackML, PLCopen, CNC/machine tools, Euromap injection molding, AutoID, ISA-95 |
| Vendor models | Proprietary extensions subtyping standard types |

Typical modeling guidance:

1. **Subtype a standard type** instead of creating a parallel hierarchy (e.g., derive a vendor `AxisType` from a standard motion-device or device type).
2. **Use Properties for static data, DataVariables for dynamic data.**
3. **Use Mandatory/Optional rules** to separate the guaranteed contract from vendor extras.
4. **Keep identifiers stable**: prefer BrowseName-based lookups to enable portability across servers.
5. **Declare Structure DataTypes** for composite values (pose, trajectory point) rather than flattening into unrelated Variables, when atomic reads matter.

Models are published as **NodeSet2 XML** (`UANodeSet`) files. Servers load them at startup (or code generators compile them into static initialization code); tools exist for modeling and for generating server code (e.g., the open62541 nodeset compiler, commercial modelers) [tool availability and features vary by vendor/version].

#### Example NodeSet2 Fragment (ObjectType with Variable)

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd">
  <NamespaceUris>
    <Uri>http://example.com/robotcell</Uri>
  </NamespaceUris>
  <Models>
    <Model ModelUri="http://example.com/robotcell" Version="1.0.0"/>
  </Models>

  <UAObjectType NodeId="ns=1;i=1001" BrowseName="1:AxisType">
    <DisplayName>AxisType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
    </References>
  </UAObjectType>

  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:ActualPosition"
              ParentNodeId="ns=1;i=1001" DataType="Double" AccessLevel="1">
    <DisplayName>ActualPosition</DisplayName>
    <References>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1001</Reference>
    </References>
  </UAVariable>
</UANodeSet>
```

Here `ns=1` refers to the first entry of the *file's* `NamespaceUris` list, not necessarily the runtime index; loaders remap to the server's namespace table.

---

### Practical Examples

#### Example: Python Server with a Typed Object (asyncua)

```python
import asyncio
from asyncua import Server

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/robotcell/")
    server.set_server_name("Robot Cell Server")

    idx = await server.register_namespace("http://example.com/robotcell")

    # --- Type definition ---
    axis_type = await server.nodes.base_object_type.add_object_type(idx, "AxisType")
    pos_decl = await axis_type.add_variable(idx, "ActualPosition", 0.0)
    await pos_decl.set_modelling_rule(True)     # Mandatory

    # --- Instances ---
    cell = await server.nodes.objects.add_object(idx, "RobotCell")
    axis1 = await cell.add_object(idx, "Axis1", axis_type.nodeid)
    axis2 = await cell.add_object(idx, "Axis2", axis_type.nodeid)

    # Locate the instantiated variable by BrowseName path
    pos1 = await axis1.get_child([f"{idx}:ActualPosition"])
    await pos1.set_writable()

    async with server:
        value = 0.0
        while True:
            await asyncio.sleep(0.1)
            value += 0.5
            await pos1.write_value(value)

asyncio.run(main())
```

**Notes**: API names and instantiation behavior (e.g., instantiating optional children) can differ between library versions.

#### Example: Python Client Browsing the Address Space

```python
import asyncio
from asyncua import Client

async def browse(node, depth=0, max_depth=3):
    if depth > max_depth:
        return
    for child in await node.get_children():
        bn = await child.read_browse_name()
        nc = await child.read_node_class()
        print("  " * depth + f"{bn.NamespaceIndex}:{bn.Name}  [{nc.name}]  {child.nodeid}")
        await browse(child, depth + 1, max_depth)

async def main():
    async with Client("opc.tcp://localhost:4840/robotcell/") as client:
        ns_array = await client.get_namespace_array()
        print("Namespaces:", ns_array)
        await browse(client.nodes.objects)

asyncio.run(main())
```

**Output** (illustrative; actual indices and ordering depend on the server)

```plaintext
Namespaces: ['http://opcfoundation.org/UA/', 'urn:example:server', 'http://example.com/robotcell']
0:Server  [Object]  i=2253
2:RobotCell  [Object]  ns=2;i=1001
  2:Axis1  [Object]  ns=2;i=1002
    2:ActualPosition  [Variable]  ns=2;i=1003
  2:Axis2  [Object]  ns=2;i=1004
    2:ActualPosition  [Variable]  ns=2;i=1005
```

#### Example: Building Nodes with open62541 (C)

```c
#include <open62541/server.h>
#include <open62541/server_config_default.h>

static UA_StatusCode addAxis(UA_Server *server) {
    /* Object node */
    UA_ObjectAttributes oAttr = UA_ObjectAttributes_default;
    oAttr.displayName = UA_LOCALIZEDTEXT("en-US", "Axis1");
    UA_StatusCode rc = UA_Server_addObjectNode(server,
        UA_NODEID_STRING(1, "Axis1"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_OBJECTSFOLDER),
        UA_NODEID_NUMERIC(0, UA_NS0ID_ORGANIZES),
        UA_QUALIFIEDNAME(1, "Axis1"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEOBJECTTYPE),
        oAttr, NULL, NULL);
    if(rc != UA_STATUSCODE_GOOD) return rc;

    /* Variable node as component */
    UA_VariableAttributes vAttr = UA_VariableAttributes_default;
    UA_Double pos = 0.0;
    UA_Variant_setScalar(&vAttr.value, &pos, &UA_TYPES[UA_TYPES_DOUBLE]);
    vAttr.displayName = UA_LOCALIZEDTEXT("en-US", "ActualPosition");
    vAttr.dataType = UA_TYPES[UA_TYPES_DOUBLE].typeId;
    vAttr.accessLevel = UA_ACCESSLEVELMASK_READ | UA_ACCESSLEVELMASK_WRITE;

    return UA_Server_addVariableNode(server,
        UA_NODEID_STRING(1, "Axis1.ActualPosition"),
        UA_NODEID_STRING(1, "Axis1"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_HASCOMPONENT),
        UA_QUALIFIEDNAME(1, "ActualPosition"),
        UA_NODEID_NUMERIC(0, UA_NS0ID_BASEDATAVARIABLETYPE),
        vAttr, NULL, NULL);
}
```

In production servers, a Variable's value is usually bound to live data through **data source callbacks** (read/write callbacks) rather than a static stored value, so that reads reflect the controller's current state.

#### Example: Mapping a Robot Controller into the Address Space

| Controller Concept | OPC UA Construct |
| --- | --- |
| Robot arm | Object of `MotionDeviceType`-like ObjectType (e.g., from a robotics companion spec) |
| Joint actual position | DataVariable (`AnalogItemType` with `EURange`, `EngineeringUnits` Properties) |
| Operating mode (manual/auto) | Variable with an Enumeration DataType, or a state machine Object |
| Fault/alarm | Alarm & Condition Event from the robot Object |
| "Move to pose" command | Method with a Structure input argument |
| Program upload/download | File transfer Object (companion/standard type, release-dependent) |
| Serial number, firmware | Properties (`HasProperty`) |

---

### Design Considerations

**Key Points**

- **Address Space design is architecture, not plumbing**: structure, naming, and type choices determine client portability and long-term maintainability.
- **Granularity**: expose meaningful Objects and Methods, not a flat dump of controller tags. A flat tag list works but forfeits semantic interoperability.
- **Performance**: reading many nodes individually is slow; batch in a single `Read`, use subscriptions with deadbands for slowly changing data, and use `RegisterNodes` for repeatedly accessed nodes where supported. Throughput and latency figures depend on device, stack, and network and should be benchmarked in the target deployment.
- **Determinism**: client/server over TCP is not a hard-real-time mechanism. For cyclic, time-critical exchange, PubSub over UDP/Ethernet (optionally with TSN) is the intended path; closed-loop motion control is typically kept on dedicated fieldbus/real-time networks.
- **Embedded servers**: constrained devices implement reduced profiles (fewer services, limited sessions/subscriptions). Check the Conformance Units and Profiles/Facets a device claims (Part 7) before assuming a feature exists.
- **Security by default**: avoid `SecurityPolicy=None` and anonymous access outside isolated test setups; manage certificates and trust lists (manually or via a Global Discovery Server with push/pull certificate management).
- **Namespace hygiene**: never hard-code NamespaceIndex values; resolve through NamespaceUri.
- **Versioning**: models carry `ModelUri`, `Version`, and `PublicationDate`; changing a published companion-spec-derived model requires deliberate versioning to avoid client breakage.
- **Aggregation**: when merging multiple servers, define a NodeId mapping policy and decide how to expose namespaces, events, and method calls consistently.

**Common pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coded `ns=2;...` NodeIds | Breaks when server restarts with different namespace order | Resolve via NamespaceArray / use BrowsePaths |
| Treating Properties and Variables interchangeably | Models become unreadable to generic clients | Follow `HasProperty` vs. `HasComponent` semantics |
| Over-polling with `Read` | Network and CPU load | Subscriptions + deadband filters |
| Ignoring StatusCode | Using stale or bad data | Check `StatusCode` of each `DataValue` |
| Huge flat Objects folder | Poor discoverability | Hierarchical, type-based structure |
| Skipping certificate validation in client | Man-in-the-middle exposure | Enforce trust lists |

---

### Conclusion

OPC UA's architecture separates **how data is moved** (services, encodings, secure channels, transports, PubSub) from **what the data means** (the Address Space, type system, and companion information models). The Address Space is a graph of nodes drawn from eight NodeClasses, linked by hierarchical and non-hierarchical references, and made self-describing through type definitions, modelling rules, and Attributes. For robotics and automation systems, this combination lets heterogeneous controllers, machines, edge gateways, and enterprise systems exchange structured, semantically meaningful, and secured information without bespoke point-to-point mappings.

---

**Related Topics**

- OPC UA Information Modeling and NodeSet2 Authoring
- Companion Specifications for Robotics (OPC 40010) and Machinery (OPC 40001)
- OPC UA Device Integration (DI) Model
- OPC UA PubSub (UADP, MQTT) and Time-Sensitive Networking Integration
- OPC UA Security: Certificates, Trust Lists, and Global Discovery Server
- Subscriptions, MonitoredItem Filters, and Event Handling
- OPC UA Alarms and Conditions, Historical Access, and Aggregates
- Aggregating Servers and Gateways for Edge-to-Cloud Architectures
- OPC UA Profiles, Facets, and Conformance Testing
- OPC UA over Constrained/Embedded Devices and Real-Time Controllers
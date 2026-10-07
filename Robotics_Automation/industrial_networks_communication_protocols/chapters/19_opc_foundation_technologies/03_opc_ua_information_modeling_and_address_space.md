## OPC UA Information Modeling and Address Space


### Background and Scope

The **OPC UA address space** is the set of nodes that a server exposes to clients. It is a **graph**: nodes are connected to one another by typed, directed **references**. An **information model** is a set of types, instances, and conventions built inside that graph that gives data *meaning* (what a value represents, what unit it has, what machine it belongs to) rather than merely exposing a named value.

Two specifications define the foundation. **IEC 62541 Part 3 (Address Space Model)** defines the meta-model: node classes, attributes, references, and rules. **IEC 62541 Part 5 (Information Model)** defines the base types and standard nodes every server provides in namespace 0. Domain-specific **companion specifications** then build on top of these.

**Key Points**

- The address space is a graph of nodes and references, not a strict tree. Hierarchical browsing is one view of it.
- Modeling uses a *type/instance* approach: types define structure, instances are the concrete nodes in a running server.
- Everything is addressable: objects, variables, methods, and even the type definitions and reference types themselves are nodes.
- A model is distributed as a **NodeSet** (XML) and identified by a **namespace URI**, so it can be loaded into many servers and tools.
- Modeling the meaning of data is the largest conceptual difference from OPC Classic, where an item is essentially a named value with quality and timestamp.

---

### Meta-Model Overview

The meta-model is layered. Part 3 defines eight node classes and a small set of rules. Everything else, including the standard OPC UA types and every companion specification, is expressed using those node classes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>OPC UA Modeling Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="430" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">OPC UA Modeling Layers (svg_diagram)</text>
<rect x="60" y="50" width="640" height="56" rx="6" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="380" y="73" text-anchor="middle" font-weight="bold" fill="#8e1e13">Instances in a Running Server</text>
<text x="380" y="93" text-anchor="middle" fill="#111111">Line1, Mixer1, Mixer1.Temperature (live values, methods, events)</text>
<rect x="60" y="116" width="640" height="56" rx="6" fill="#fff4e0" stroke="#b7791f" stroke-width="2" />
<text x="380" y="139" text-anchor="middle" font-weight="bold" fill="#7b4a0a">Vendor and Site Types</text>
<text x="380" y="159" text-anchor="middle" fill="#111111">MixerType, VendorPumpType, site plant hierarchy</text>
<rect x="60" y="182" width="640" height="56" rx="6" fill="#f3e9f7" stroke="#7d3c98" stroke-width="2" />
<text x="380" y="205" text-anchor="middle" font-weight="bold" fill="#4a1d5c">Companion Specification Types</text>
<text x="380" y="225" text-anchor="middle" fill="#111111">Device identification, machinery, industry-specific models</text>
<rect x="60" y="248" width="640" height="56" rx="6" fill="#effaf0" stroke="#3b8a4a" stroke-width="2" />
<text x="380" y="271" text-anchor="middle" font-weight="bold" fill="#1f5a2b">OPC UA Base Information Model (Part 5, namespace 0)</text>
<text x="380" y="291" text-anchor="middle" fill="#111111">BaseObjectType, BaseDataVariableType, AnalogItemType, Server object</text>
<rect x="60" y="314" width="640" height="56" rx="6" fill="#eef4ff" stroke="#3b5ea8" stroke-width="2" />
<text x="380" y="337" text-anchor="middle" font-weight="bold" fill="#1d3a78">Meta-Model (Part 3)</text>
<text x="380" y="357" text-anchor="middle" fill="#111111">8 NodeClasses | Attributes | References | Rules</text>

<text x="380" y="396" text-anchor="middle" fill="`#111111`">Each layer is built using only the constructs of the layer beneath it.</text>

<text x="380" y="414" text-anchor="middle" fill="`#111111`">Instances conform to types; types are defined with the meta-model.</text>

</svg>

---

### Nodes, Node Classes, and Attributes

Every element in the address space is a **Node**. A node belongs to exactly one **NodeClass**, which determines its attributes and the references it may have.

#### The Eight Node Classes

| NodeClass | Category | Role |
| --- | --- | --- |
| `Object` | Instance | Represents a real or abstract entity (a machine, a function block, a folder-like grouping). Contains variables, methods, and other objects. |
| `Variable` | Instance | Holds a value (measurement, setpoint, parameter). Comes in two kinds: *DataVariable* and *Property*. |
| `Method` | Instance | A callable function with input and output arguments. |
| `View` | Instance | A named, server-defined subset of the address space for focused browsing. |
| `ObjectType` | Type | Template describing the structure and behavior of Objects. |
| `VariableType` | Type | Template describing the structure of Variables. |
| `ReferenceType` | Type | Defines the semantics of a class of references. |
| `DataType` | Type | Defines the structure of values (built-in, enumeration, structure, union, and so on). |

#### Attributes

Attributes are the atomic data of a node and are accessed with the `Read` and `Write` services by their **AttributeId**. Attributes common to all nodes are:

| Attribute | Description |
| --- | --- |
| `NodeId` | Unique identifier of the node within the server |
| `NodeClass` | One of the eight classes above |
| `BrowseName` | Non-localized name used for path resolution, qualified by a namespace index |
| `DisplayName` | Localized human-readable name |
| `Description` | Optional localized description |
| `WriteMask` / `UserWriteMask` | Which attributes may be written (server-wide and for the current user) |
| `RolePermissions` / `UserRolePermissions` / `AccessRestrictions` | Role-based permissions for the node (present when role-based security is supported) |

Additional attributes depend on the NodeClass:

| NodeClass | Additional attributes (selected) |
| --- | --- |
| `Variable` | `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing`, `AccessLevelEx` |
| `Object` | `EventNotifier` |
| `Method` | `Executable`, `UserExecutable` |
| `ObjectType` / `VariableType` / `DataType` / `ReferenceType` | `IsAbstract` (plus `Symmetric`, `InverseName` for ReferenceType; `DataTypeDefinition` for DataType) |
| `View` | `ContainsNoLoops`, `EventNotifier` |

**BrowseName versus DisplayName.** `BrowseName` is the stable identifier for navigation and is qualified by a namespace index (for example `2:Temperature`). `DisplayName` is for humans and may be translated. Clients should navigate by `BrowseName`, never by `DisplayName`.

---

### NodeId, Namespaces, and Identifiers

A **NodeId** has three parts:



```
ns=<NamespaceIndex>;<IdentifierType>=<Identifier>
```

| Identifier type | Notation | Example |
| --- | --- | --- |
| Numeric | `i=` | `ns=2;i=5001` |
| String | `s=` | `ns=2;s=Line1.Mixer1.Temp` |
| GUID | `g=` | `ns=3;g=09087e75-8e5e-499b-954f-f2a9603db28a` |
| Opaque (ByteString) | `b=` | `ns=4;b=M/RbKBsRVkePCePcx24oRA==` |

Key rules:

- The **namespace index** is an index into the server's `NamespaceArray` (a variable on the `Server` object). Each entry is a **namespace URI**. Index 0 is always the OPC UA base namespace (`http://opcfoundation.org/UA/`) and index 1 is the server's own application URI.
- Index values for a given URI **can differ between servers** and can change after a server restart. Clients should persist **namespace URIs** (an `ExpandedNodeId` carries the URI) and resolve indexes at runtime.
- **Node identity versus browse name**: the `NodeId` identifies a node uniquely, while `BrowseName` is used in relative path resolution. Two sibling nodes must not share the same `BrowseName` within a namespace for the same reference type when path resolution would be ambiguous.

**Example: Resolving a namespace index at runtime**

```python
idx = await client.get_namespace_index("urn:example:plant")
temp = await client.nodes.objects.get_child(
    [f"{idx}:Line1", f"{idx}:Mixer1", f"{idx}:Temperature"]
)
```

---

### References

A **reference** is a typed, directed link from a source node to a target node. Each reference is an instance of a **ReferenceType**, which itself is a node.

#### Key Reference Type Hierarchy

```mermaid
flowchart TD
    Refs["References (abstract)"] --> Hier["HierarchicalReferences (abstract)"]
    Refs --> NonHier["NonHierarchicalReferences (abstract)"]
    Hier --> HasChild["HasChild (abstract)"]
    Hier --> Organizes["Organizes"]
    Hier --> HasEventSource["HasEventSource"]
    HasChild --> Aggregates["Aggregates (abstract)"]
    HasChild --> HasSubtype["HasSubtype"]
    Aggregates --> HasComponent["HasComponent"]
    Aggregates --> HasProperty["HasProperty"]
    HasEventSource --> HasNotifier["HasNotifier"]
    NonHier --> HasTypeDefinition["HasTypeDefinition"]
    NonHier --> HasModellingRule["HasModellingRule"]
    NonHier --> GeneratesEvent["GeneratesEvent"]
    NonHier --> HasEncoding["HasEncoding"]
```

#### Common Reference Types

| Reference | Hierarchical | Meaning |
| --- | --- | --- |
| `Organizes` | Yes | Grouping, like folders. Does not imply ownership. |
| `HasComponent` | Yes | Target is a component (part) of the source Object or Variable. |
| `HasProperty` | Yes | Target is a Property: a descriptive characteristic of the source (units, range). |
| `HasSubtype` | Yes | Type inheritance: target type derives from the source type. |
| `HasTypeDefinition` | No | Links an instance to its type definition. |
| `HasModellingRule` | No | Links a type's member to a modelling rule (for example Mandatory). |
| `HasEventSource` / `HasNotifier` | Yes | Event propagation paths for event subscriptions. |
| `GeneratesEvent` | No | Indicates the events an Object or Method can generate. |
| `HasEncoding` | No | Links a DataType to its encoding nodes. |
| `HasInterface` / `HasAddIn` | Yes | Connect an Object to interfaces or add-in components (where supported by the specification version). |

**Reference characteristics**

- References are **directed** but each has an **inverse name** (for example `HasComponent` versus `ComponentOf`). Clients can browse in either direction.
- **Hierarchical** references can be followed to form a hierarchy. **Non-hierarchical** ones express cross-cutting relationships.
- A server may expose references **to nodes in other servers**, and references are not required to be stored in both directions.
- Custom reference types can be defined, but broad interoperability favors the standard types. New reference types should be added sparingly.

#### Organizes, HasComponent, and HasProperty Compared

| Aspect | `Organizes` | `HasComponent` | `HasProperty` |
| --- | --- | --- | --- |
| Semantic | Grouping for navigation | Composition (part-of) | Descriptive characteristic |
| Source node class | Object, View | Object, ObjectType, DataVariable, VariableType | Any node class |
| Target node class | Any | Object, Variable, Method | Variable (Property) only |
| Target may have children | Yes | Yes | No (Properties cannot have Properties) |
| Typical use | Folders, plant hierarchy | A mixer's temperature sensor | `EURange`, `EngineeringUnits` |

---

### Variables: DataVariables and Properties

A `Variable` node is one of two kinds, distinguished by how it is referenced and typed.

| Kind | Reached through | Type definition | Purpose |
| --- | --- | --- | --- |
| **Property** | `HasProperty` | `PropertyType` | Describes a characteristic of the parent (units, range, serial number). Cannot have its own Properties. |
| **DataVariable** | `HasComponent` | `BaseDataVariableType` or a subtype | Represents content of the parent (a measured value). May have its own Properties and components. |

A rule of thumb is that Properties describe *about* a node and DataVariables *are part of* it. The `EURange` of a temperature sensor is a Property of the `Temperature` DataVariable. The `Temperature` DataVariable is a component of the `Mixer` Object.

#### Variable Attributes That Shape Behavior

| Attribute | Notes |
| --- | --- |
| `DataType` | A NodeId of a DataType node (`Double`, `Int32`, an enumeration, a structure). |
| `ValueRank` | `-3` scalar or one-dimensional array, `-2` any, `-1` scalar, `0` one or more dimensions, `n>0` exactly n dimensions. |
| `ArrayDimensions` | Length of each dimension when fixed. |
| `AccessLevel` | Bitmask: `CurrentRead` (bit 0), `CurrentWrite` (bit 1), `HistoryRead` (bit 2), `HistoryWrite` (bit 3), and others. |
| `UserAccessLevel` | `AccessLevel` narrowed by the authenticated user's permissions. |
| `MinimumSamplingInterval` | Fastest sampling rate the server supports for this variable. `0` means a change-based source, `-1` means indeterminate. |
| `Historizing` | Indicates that the server is currently collecting history. |

A Variable's **value** is always delivered as a `DataValue`: a `Variant` value, a `StatusCode`, a `SourceTimestamp`, and a `ServerTimestamp`.

#### Data Access Variable Types (Part 8)

Part 8 adds variable types that standardize automation data.

| Type | Additional Properties (selected) | Use |
| --- | --- | --- |
| `DataItemType` | `Definition`, `ValuePrecision` | Base for automation items |
| `AnalogItemType` | `EURange`, `InstrumentRange`, `EngineeringUnits` | Continuous measurements |
| `DiscreteItemType` (abstract) | none | Base for discrete types |
| `TwoStateDiscreteType` | `TrueState`, `FalseState` | Boolean-like signals |
| `MultiStateDiscreteType` | `EnumStrings` | Integer states with labels |
| `MultiStateValueDiscreteType` | `EnumValues`, `ValueAsText` | Non-contiguous enumerated values |
| `ArrayItemType` (and subtypes) | `InstrumentRange`, `EURange`, `EngineeringUnits`, `Title`, `AxisScaleType` | Array data such as waveforms |

**EngineeringUnits** uses the `EUInformation` structure, which carries a namespace URI, a numeric `UnitId` (commonly derived from the UN/CEFACT unit codes), a `DisplayName`, and a `Description`. **EURange** is a `Range` structure with `Low` and `High` limits, and it is the range against which percent deadband is computed.

---

### Methods

A `Method` node represents a callable function. It is invoked with the `Call` service and appears in the address space as a component of an Object (or ObjectType).

| Element | Description |
| --- | --- |
| `InputArguments` | A Property listing the method's input parameters (name, data type, description) |
| `OutputArguments` | A Property listing the output parameters |
| `Executable` / `UserExecutable` | Whether the method can be called (server-wide and for the current user) |

A `Call` request names both the **object** on which to invoke the method and the **method** node, because a method node defined on a type can be shared by many object instances.

**Example: Calling a method**

```python
mixer = await client.nodes.objects.get_child([f"{idx}:Line1", f"{idx}:Mixer1"])
result = await mixer.call_method(f"{idx}:StartBatch", "Recipe-42", 120)
```

The method receives its arguments in the order defined by `InputArguments`. Errors are reported per argument through `InputArgumentResults`. Servers should check `UserExecutable` and role-based permissions before executing.

---

### Type System: ObjectTypes, VariableTypes, and Inheritance

#### Why Types Matter

A **type definition** describes the expected structure of instances. A client that knows a type can discover and interpret any instance of it, including instances it has never seen before.

#### Inheritance

- Types form a hierarchy through `HasSubtype`. A subtype inherits all members of its supertype and may add members or further restrict them.
- Every `ObjectType` ultimately derives from `BaseObjectType`, and every `VariableType` from `BaseVariableType` (with `BaseDataVariableType` and `PropertyType` as the two concrete roots).
- A type can be marked **abstract** (`IsAbstract = true`), meaning it is a base for derivation only and cannot be instantiated directly.
- A client that understands only a base type can still interpret instances of a vendor subtype at the base level (substitutability).

#### Instance Declarations and Modelling Rules

A type definition contains **InstanceDeclarations**: child nodes that define what instances of the type must or may contain. Each InstanceDeclaration has a **ModellingRule** (linked by `HasModellingRule`):

| ModellingRule | Meaning |
| --- | --- |
| `Mandatory` | Every instance of the type must contain this member. |
| `Optional` | An instance may contain this member. |
| `MandatoryPlaceholder` | Every instance must contain at least one member matching the declaration. The declaration names a pattern, not a specific member. |
| `OptionalPlaceholder` | An instance may contain zero or more members matching the declaration. |
| `ExposesItsArray` | The variable exposes the array elements as individual nodes (used in array modelling). |

#### Example Type Definition

```mermaid
flowchart TD
    Base["BaseObjectType"] -- "HasSubtype" --> Mixer["MixerType"]
    Mixer -- "HasComponent" --> Temp["Temperature (Variable) - Mandatory"]
    Mixer -- "HasComponent" --> Speed["Speed (Variable) - Optional"]
    Mixer -- "HasComponent" --> Start["StartBatch (Method) - Mandatory"]
    Mixer -- "HasComponent" --> Stop["Stop (Method) - Mandatory"]
    Temp -- "HasTypeDefinition" --> Analog["AnalogItemType"]
    Temp -- "HasProperty" --> EU["EngineeringUnits - Mandatory"]
    Temp -- "HasProperty" --> EUR["EURange - Mandatory"]
    Mixer -- "HasSubtype" --> Vendor["VendorMixerType"]
    Vendor -- "HasComponent" --> Diag["Diagnostics (Object) - Optional"]
```

An instance `Mixer1` of `MixerType` must contain `Temperature`, `StartBatch`, and `Stop`, may contain `Speed`, and each mandatory member is tied to the corresponding declaration by matching `BrowseName`.

#### Instantiation Behavior

- An instance's `HasTypeDefinition` reference points at its ObjectType or VariableType.
- Members created because of an InstanceDeclaration use the **same BrowseName** as the declaration. Clients rely on this to find members by path.
- A type may leave part of its structure unspecified (for example, with placeholders) so that instances can vary in a controlled way.
- The server is not required to create a separate copy of each declared member per instance in memory, so storage and node-creation strategy are implementation-specific.

---

### DataTypes

Variable values are typed. `DataType` nodes describe these types, and they form their own hierarchy through `HasSubtype`.

#### Built-In Data Types

| Category | Types |
| --- | --- |
| Boolean and integers | `Boolean`, `SByte`, `Byte`, `Int16`, `UInt16`, `Int32`, `UInt32`, `Int64`, `UInt64` |
| Floating point | `Float`, `Double` |
| Text and binary | `String`, `ByteString`, `XmlElement`, `LocalizedText`, `QualifiedName` |
| Identity and time | `DateTime`, `Guid`, `NodeId`, `ExpandedNodeId`, `StatusCode` |
| Composite and generic | `Structure`, `Enumeration`, `BaseDataType`, `Number`, `Integer`, `UInteger`, `DataValue`, `DiagnosticInfo`, `Variant` |

`Number`, `Integer`, and `UInteger` are abstract types. A variable declared with an abstract type can hold any concrete subtype.

#### Enumerations and Structures

- **Enumerations** are subtypes of `Enumeration`. Values are `Int32`-based, and the labels are exposed by an `EnumStrings` or `EnumValues` Property.
- **Structures** are subtypes of `Structure`. Their fields are listed in the `DataTypeDefinition` attribute (in current specification versions), which allows clients to decode custom structures **dynamically** without compiled-in knowledge.
- **Unions** allow a value to hold one of several alternative fields, and **OptionSet** types represent bit-mask flags.
- Each structure type has **encoding nodes** (`Default Binary`, `Default XML`, `Default JSON`) linked with `HasEncoding`, used by older clients that discover encodings through `DataTypeDictionary` variables.

**Key Points**

- Custom structures offer strong typing, but a client must be able to decode them. Clients built on `DataTypeDefinition` can decode unknown structures, while simple clients may only display them as opaque values. [Inference: this is why companion specifications prefer simple, well-documented structures.]
- Enumerations that clients should display by label must expose their strings. A bare `Int32` carries no labels.

---

### Views, Browsing, and Path Resolution

#### Browse Service

The `Browse` service returns the references of a node, filtered by:

| Filter | Description |
| --- | --- |
| `BrowseDirection` | `Forward`, `Inverse`, or `Both` |
| `ReferenceTypeId` | Reference type to follow, optionally with `IncludeSubtypes` |
| `NodeClassMask` | Restrict to certain target node classes |
| `ResultMask` | Which fields of each `ReferenceDescription` to return |

Large results are paged with `BrowseNext` and a **continuation point**. Servers may limit how many continuation points a session holds, so clients should release unused ones.

#### Relative Path Resolution

`TranslateBrowsePathsToNodeIds` converts a starting node plus a **relative path** of `BrowseName` elements into NodeIds in one round trip:



```
Start: Objects folder (i=85)
Path:  /2:Line1/2:Mixer1/2:Temperature
Result: ns=2;s=Line1.Mixer1.Temperature
```

This is the recommended way to locate well-known nodes because it depends on standardized `BrowseName`s rather than on server-specific NodeIds.

#### Well-Known Entry Points (Namespace 0)

| Node | NodeId | Purpose |
| --- | --- | --- |
| `Root` | `i=84` | Top of the address space |
| `Objects` | `i=85` | Main folder for instance data |
| `Types` | `i=86` | Root of type definitions |
| `Views` | `i=87` | Folder of views |
| `Server` | `i=2253` | Object holding server capabilities and diagnostics |
| `NamespaceArray` | `i=2255` | Namespace URIs table |
| `ServerArray` | `i=2254` | Server URIs table |
| `ObjectTypesFolder` | `i=88` | Root of ObjectType hierarchy |
| `VariableTypesFolder` | `i=89` | Root of VariableType hierarchy |
| `DataTypesFolder` | `i=90` | Root of DataType hierarchy |
| `ReferenceTypesFolder` | `i=91` | Root of ReferenceType hierarchy |

NodeId values are as generally published in the OPC UA base NodeSet. Verify against the `Opc.Ua.NodeSet2.xml` for the specification version in use.

#### Views

A `View` restricts what a client sees to a subset of nodes and references, for example a view for a single production line or a maintenance role. Views are listed under the `Views` folder. Support for views in real servers is limited compared with their presence in the specification, so clients should not assume a server offers any.

---

### Standard Base Information Model (Part 5)

Every UA server provides a set of standard nodes in namespace 0.

| Node / type | Purpose |
| --- | --- |
| `Server` (ServerType) | Root object for server information |
| `ServerCapabilities` | Limits and supported profiles (for example `MaxBrowseContinuationPoints`, `OperationLimits`) |
| `ServerStatus` | State, start time, current time, build information |
| `ServerDiagnostics` | Optional session and subscription diagnostics |
| `NamespaceArray` | URIs of all namespaces in the server |
| `ServiceLevel` | Health indicator (0 to 255) used in redundancy |
| `Auditing` | Indicates whether auditing is enabled |
| `ServerRedundancy` | Redundancy configuration |
| `BaseEventType` and subtypes | Standard event types (`AuditEventType`, `AlarmConditionType`, `SystemEventType`, and so on) |
| `FolderType` | Generic grouping Object type, used with `Organizes` |
| `StateMachineType` (Part 16) | Base for finite state machines |

`ServerCapabilities.OperationLimits` is worth reading at connection time. It declares the maximum number of items per `Read`, `Write`, `Browse`, `Call`, and similar requests, which tells the client how to batch its calls.

---

### Events, Conditions, and State Machines in the Model

Information modeling includes *behavior* as well as static structure.

- **Event types** are ObjectTypes derived from `BaseEventType`. Fields such as `EventId`, `SourceName`, `Time`, `Message`, and `Severity` are defined on the base type, and subtypes add fields. Clients select the fields they want in an `EventFilter`.
- **Event sources** are Objects whose `EventNotifier` attribute allows subscription. `HasNotifier` and `HasEventSource` references propagate events up a hierarchy so that a client can subscribe to one parent and receive events from its children.
- **Conditions** (Part 9) are event types with *state*. `AlarmConditionType` and its subtypes add `Retain`, `EnabledState`, `ActiveState`, `AckedState`, `ConfirmedState`, and `Severity`, with `Acknowledge`, `Confirm`, `Enable`, `Disable`, and `AddComment` methods on the condition instance. The **condition refresh** mechanism lets a client re-synchronize after reconnecting.
- **State machines** (Part 16) model discrete behavior: `StateMachineType` has `CurrentState` and `LastTransition`, and **FiniteStateMachineType** adds `AvailableStates` and `AvailableTransitions`. Subtypes model specific machines such as a program lifecycle.

---

### Namespaces, NodeSets, and Model Distribution

#### NodeSet Files

A **NodeSet** is an XML document (schema `UANodeSet`) that serializes nodes, references, and metadata. Companion specifications publish their models this way so servers and tools can import them.

**Example: Minimal NodeSet fragment**

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd">
  <NamespaceUris>
    <Uri>urn:example:plant</Uri>
  </NamespaceUris>
  <Models>
    <Model ModelUri="urn:example:plant" Version="1.0.0"
           PublicationDate="2024-05-14T00:00:00Z">
      <RequiredModel ModelUri="http://opcfoundation.org/UA/"
                     Version="1.04" PublicationDate="2019-05-01T00:00:00Z"/>
    </Model>
  </Models>
  <Aliases>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="Double">i=11</Alias>
  </Aliases>
  <UAObjectType NodeId="ns=1;i=1001" BrowseName="1:MixerType">
    <DisplayName>MixerType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
    </References>
  </UAObjectType>
  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:Temperature"
              ParentNodeId="ns=1;i=1001" DataType="Double">
    <DisplayName>Temperature</DisplayName>
    <References>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1001</Reference>
      <Reference ReferenceType="HasTypeDefinition">i=2368</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
    </References>
  </UAVariable>
</UANodeSet>
```

Numeric ids in the fragment (`i=58` for `BaseObjectType`, `i=2368` for `AnalogItemType`, `i=78` for the `Mandatory` rule, `i=47` for `HasComponent`, `i=45` for `HasSubtype`, `i=11` for `Double`) follow the base specification numbering. Namespace indexes inside a NodeSet are **file-local** and are remapped to server indexes when the NodeSet is loaded.

#### Modeling Workflow

1. Define requirements and identify whether an existing companion specification already covers the domain.
2. Author the model with a modeling tool (for example a UA model compiler based on a model design file) or write a NodeSet directly.
3. Generate or import the NodeSet into a server SDK, which produces node-manager code or loads nodes at start-up.
4. Bind instance variables to the real data sources (PLC tags, sensors, databases).
5. Test with a generic browser client and, where applicable, the OPC Foundation conformance tooling.

#### Versioning Considerations

- A model's `Version` and `PublicationDate` allow servers to report which model revision is in use (through `NamespaceMetadata` objects in newer versions).
- Adding optional members and new subtypes is generally backward compatible. Removing members, changing data types, or repurposing NodeIds is **not**, because clients may hold cached NodeIds or decode structures by assumption.
- NodeIds of type definitions in a published model should remain stable across versions so that clients can rely on them.

---

### Companion Specifications

**Companion specifications** are domain models developed with partner organizations and published by the OPC Foundation. They define ObjectTypes, VariableTypes, data types, and sometimes event types and methods for a specific industry or device class.

| Companion model family | Example focus (general description) |
| --- | --- |
| **Devices (DI)** | Common device identification, parameter sets, lock and firmware-update concepts. Many other models build on it. |
| **Machinery and industry models** | Machine identification, machine state, and industry-specific data (for example machine tools, robotics, packaging, plastics, and similar sectors) |
| **Industrial automation building blocks** | PLC-related models, IO-Link integration, fieldbus gateway models |
| **Other domains** | Models for areas such as building automation, energy, and analyzers |

[Unverified] The exact catalogue, names, and versions of companion specifications change over time. Consult the OPC Foundation's published list for the current set.

**Benefits and limits**

- Shared models give multi-vendor interoperability *without* custom integration work, because clients can be written once against the standard types.
- A server typically implements a **subset** (profile or conformance units) of a companion model. Mandatory members guarantee a minimum, and optional members vary by device.
- Vendors extend companion types by subtyping in their own namespace. Clients should handle unknown subtypes by falling back to the known base type.

---

### Designing a Good Information Model

| Guideline | Rationale |
| --- | --- |
| **Reuse before inventing**: start from `AnalogItemType`, `FolderType`, `StateMachineType`, and companion types | Interoperability and tool support |
| **Use types for anything repeated**: model a `PumpType` once and instantiate it per pump | Consistency, clients can discover by type |
| **Put descriptive data in Properties, content in DataVariables** | Keeps meaning consistent with the spec's conventions |
| **Give every meaningful Variable units and range** (`EngineeringUnits`, `EURange`) | Clients can scale, display, and apply percent deadband |
| **Keep BrowseNames stable, short, and namespace-qualified** | Path-based access depends on them |
| **Prefer string NodeIds for readability, numeric for compactness and speed** | Balance debugging against size; document the choice |
| **Avoid deep, arbitrary hierarchies** | Browsing cost and client usability |
| **Use `Organizes` for grouping, `HasComponent` for composition** | Keeps the semantic distinction intact |
| **Mark base types abstract** where they should not be instantiated | Enforces correct use |
| **Use enumerations with exposed strings instead of bare integers** | Self-describing values |
| **Limit custom reference types and complex structures** | Broader client compatibility |
| **Document the model** (description attributes, specification text, NodeSet) | Others can consume it |

#### Common Pitfalls

- **Modeling as a flat tag list.** Exposing thousands of unstructured variables reproduces the OPC Classic item-ID approach and gives up the benefit of types.
- **Hard-coded namespace indexes** in clients, which break when the server restarts or changes its namespace order.
- **Navigating by `DisplayName`**, which is localized and not guaranteed stable.
- **Missing `EURange` on analog values**, which prevents percent deadband from working.
- **Changing NodeIds or types between releases**, which breaks cached client configurations.
- **Overuse of methods for plain data access**, which bypasses subscriptions, history, and access control features attached to Variables.

---

### Worked Example: Modeling a Mixing Line

**Requirement.** A plant has several mixers. Each mixer has a temperature sensor with a known range, a speed setpoint, start and stop commands, and a state. Clients should discover all mixers by type.

**Design decisions**

1. Create `MixerType` (subtype of `BaseObjectType`) in a site namespace.
2. Give it a mandatory `Temperature` DataVariable of type `AnalogItemType` with mandatory `EURange` and `EngineeringUnits` Properties.
3. Give it an optional `SpeedSetpoint` DataVariable that is writable.
4. Add mandatory `StartBatch` and `Stop` methods.
5. Add a `State` component based on a finite state machine type with states *Idle*, *Running*, *Fault*.
6. Place the mixers under a `Line1` Object organized beneath the `Objects` folder.

```mermaid
flowchart TD
    Objects["Objects folder"] -- "Organizes" --> Line1["Line1 (FolderType)"]
    Line1 -- "Organizes" --> M1["Mixer1 (MixerType)"]
    Line1 -- "Organizes" --> M2["Mixer2 (MixerType)"]
    M1 -- "HasComponent" --> T1["Temperature (AnalogItemType)"]
    T1 -- "HasProperty" --> R1["EURange: 0 to 150"]
    T1 -- "HasProperty" --> U1["EngineeringUnits: degree Celsius"]
    M1 -- "HasComponent" --> S1["SpeedSetpoint (Double, writable)"]
    M1 -- "HasComponent" --> St1["State (FiniteStateMachineType)"]
    M1 -- "HasComponent" --> Start1["StartBatch (Method)"]
    M1 -- "HasComponent" --> Stop1["Stop (Method)"]
    M1 -- "HasTypeDefinition" --> MT["MixerType"]
    M2 -- "HasTypeDefinition" --> MT
```

**Example: Building the model with `asyncua`**

The API names below may differ between library versions.

```python
import asyncio
from asyncua import Server, ua

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/plant/")
    idx = await server.register_namespace("urn:example:plant")

    # 1. Define MixerType
    mixer_type = await server.nodes.base_object_type.add_object_type(idx, "MixerType")

    temp_decl = await mixer_type.add_variable(idx, "Temperature", 0.0)
    await temp_decl.set_modelling_rule(True)           # Mandatory
    await temp_decl.add_property(idx, "EngineeringUnits", "degC")
    await temp_decl.add_property(idx, "EURange", ua.Range(Low=0.0, High=150.0))

    speed_decl = await mixer_type.add_variable(idx, "SpeedSetpoint", 0.0)
    await speed_decl.set_modelling_rule(False)         # Optional
    await speed_decl.set_writable()

    # 2. Instantiate under Objects/Line1
    line = await server.nodes.objects.add_folder(idx, "Line1")
    mixer1 = await line.add_object(idx, "Mixer1", mixer_type)

    async with server:
        while True:
            await asyncio.sleep(1)

asyncio.run(main())
```

In this sketch the `EngineeringUnits` Property is stored as a plain string for brevity. A conformant `AnalogItemType` stores an `EUInformation` structure. Library conveniences for setting modelling rules and instantiating from a type vary by version.

**Example: Browsing by type from a client**

A client that knows `MixerType` can find all mixers without knowing their names:

```python
mixer_type = client.get_node(f"ns={idx};s=MixerType")   # or resolve by browse path
# Walk the Line1 folder and filter children whose HasTypeDefinition matches
for child in await line.get_children():
    type_def = await child.read_type_definition()
    if type_def == mixer_type.nodeid:
        print("Found mixer:", await child.read_browse_name())
```

**Output**



```
Found mixer: QualifiedName(2:Mixer1)
Found mixer: QualifiedName(2:Mixer2)
```

The exact output format, and whether `get_node` with a string NodeId matches how the type was created, depend on the library and on how the NodeIds were assigned.

---

### Access Control and the Address Space

Information modeling interacts with security, because what a user can see or do can depend on the node.

| Mechanism | Scope | Notes |
| --- | --- | --- |
| `AccessLevel` / `UserAccessLevel` | Per Variable | Read, write, history read/write |
| `Executable` / `UserExecutable` | Per Method | Whether the current user can call it |
| `WriteMask` / `UserWriteMask` | Per node | Which attributes may be modified |
| `RolePermissions` / `UserRolePermissions` | Per node | Permissions granted to roles (Browse, Read, Write, Call, ReceiveEvents, and others) |
| `AccessRestrictions` | Per node | Requires signing or encryption, or a session, to access the node |
| **Roles** (Part 18) | Server-wide | Well-known roles (such as Observer, Operator, Engineer, Supervisor, ConfigureAdmin, SecurityAdmin) mapped from identities |

Servers that support role-based security can hide nodes from users who lack `Browse` permission, so two clients connected to the same server may see different address spaces. Behavior depends on the server's implementation of role-based security.

---

### Address Space Scalability and Performance

| Consideration | Guidance |
| --- | --- |
| **Large address spaces** | Use `Browse` with filters and continuation points. Avoid browsing the entire space on every connection. Cache the structure client-side. |
| **Batching** | Use array-based `Read`, `Write`, `Browse`, and `TranslateBrowsePathsToNodeIds`, respecting `OperationLimits`. |
| **Node caching** | Clients can cache type definitions safely (types rarely change). Instance structure may change, so watch model-change events where supported. |
| **Model change events** | `GeneralModelChangeEventType` and `SemanticChangeEventType` notify clients when nodes or their meaning change. Support varies by server. |
| **`RegisterNodes`** | Lets a client hint that it will access certain nodes repeatedly, so the server can optimize. Benefit is server-dependent and may be none. |
| **Dynamic address spaces** | Servers that aggregate devices may create and delete nodes at runtime and should emit model change events. |
| **Memory on constrained devices** | Embedded servers often expose a static, compact address space and support only small profiles. |

[Inference: the practical limits of address space size, such as the number of nodes before browse performance degrades, depend heavily on the stack and hardware and should be measured for the target system.]

---

**Conclusion**

The OPC UA address space turns a device or system into a browsable graph of nodes connected by typed references, and information modeling supplies the meaning inside that graph. The meta-model in Part 3 defines eight node classes, attributes, and reference semantics. The base model in Part 5 and the Data Access, Alarms and Conditions, and state machine specifications provide standard types on top of it. Companion specifications and vendor models then extend those types for specific domains. Modeling with types, modelling rules, properties, methods, and stable browse paths lets clients discover and interpret data generically, while namespaces and NodeSets let models be shared between servers and tools. Good models reuse standard types, keep identifiers stable, and avoid the flat tag-list pattern inherited from earlier OPC technology.

**Related Topics**

- OPC UA companion specifications (DI, Machinery, and domain models)
- NodeSet2 XML format and UA Model Compiler workflows
- OPC UA DataTypes, structures, unions, and dynamic type decoding
- OPC UA Data Access (Part 8) variable types and deadband behavior
- OPC UA Alarms and Conditions (Part 9) state models
- OPC UA state machines (Part 16) and Programs (Part 10)
- OPC UA role-based security and permissions (Part 18)
- OPC UA Historical Access (Part 11) and Aggregates (Part 13)
- OPC UA subscriptions, monitored items, and event filters
- OPC UA server SDKs and model-driven server generation
- Mapping legacy OPC Classic item hierarchies to UA information models
- Model versioning, `NamespaceMetadata`, and compatibility management
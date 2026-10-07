## OPC UA Node Classes, References, and Types


### Overview

OPC UA (IEC 62541) exposes information through the **AddressSpace**, a graph of **Nodes** connected by typed, directed **References**. The AddressSpace Model (OPC 10000-3) defines eight standardized **NodeClasses**, a **ReferenceType** hierarchy for relating nodes, and a **type system** (ObjectTypes, VariableTypes, DataTypes and ReferenceTypes) that lets clients interpret data they have never seen before.

This meta-model is what allows a generic client to browse a PLC, a CNC machine or a gateway and discover structure, data types, methods and semantics at runtime. Companion specifications (Devices, Machinery, PackML, and others) all build on it.

**Key Points**

- The AddressSpace is a **directed, labeled multigraph**: nodes are vertices, references are labeled edges.
- Every node has a **NodeClass** that determines its extra attributes and its allowed references.
- References are typed by **ReferenceType nodes**, so the reference vocabulary is itself part of the AddressSpace and is extensible.
- **Type nodes** (ObjectType, VariableType, ReferenceType, DataType) define reusable templates and semantics. **Instance nodes** (Object, Variable, Method) represent live things.
- Types support **single inheritance** through `HasSubtype`, and **instance declarations** with **modelling rules** describe the children of a type.
- Namespace 0 holds the standard nodes. Vendors and companion specifications use additional namespaces identified by URI.

### Address Space as a Graph

Formally, the AddressSpace can be described as a directed labeled multigraph:

$$G = (N, R), \qquad R \subseteq N \times T \times N$$

where $N$ is the set of nodes and $T \subseteq N$ is the subset of nodes whose NodeClass is ReferenceType. A reference is the triple $r = (n_s, t, n_t)$: source node, reference type and target node.

Browsing with `IncludeSubtypes = true` for a reference type $t_0$ returns:

$$\{(n_s, t, n_t) \in R \mid t \in \mathrm{Sub}^{*}(t_0)\}$$

where $\mathrm{Sub}^{*}(t_0)$ is the reflexive-transitive closure of the `HasSubtype` relation rooted at $t_0$. This is why browsing `HierarchicalReferences` returns `Organizes`, `HasComponent`, `HasProperty` and other subtypes in one call.

Key structural properties:

- References are **not nodes** and have no NodeId or attributes. A reference is defined by its (source, type, target) triple.
- A reference has a direction. Servers can expose it in the **forward** direction from the source, or in the **inverse** direction from the target's point of view (using the ReferenceType's `InverseName`).
- A server is not required to expose every reference from both ends, but the graph must be consistent for the parts it exposes.
- Because references can point to nodes in other servers (via ExpandedNodeId), the graph can span several servers.

### Nodes

#### NodeId

A **NodeId** uniquely identifies a node within a server. It consists of a **NamespaceIndex** (UInt16) and an **Identifier**.

| Identifier Type | Textual Syntax | Example | Typical Use |
| --- | --- | --- | --- |
| Numeric (UInt32) | `i=` | `ns=2;i=1001` | Compact, fixed models, standard nodes |
| String | `s=` | `ns=2;s=Motor1.Speed` | PLC tag paths, human-readable ids |
| GUID | `g=` | `ns=3;g=09087e75-8e5e-499b-954f-f2a9603db28a` | Globally unique instances |
| Opaque (ByteString) | `b=` | `ns=1;b=M/RbKBsRVkePCePcx24oRA==` | Vendor-specific binary keys |

Binary encodings (OPC 10000-6) exist to save bytes: **TwoByte** (namespace 0, numeric identifier 0-255), **FourByte** (namespace 0-255, identifier 0-65535), and **Numeric**, **String**, **Guid** and **ByteString** for the general cases.

**Namespace handling**

- Namespace index 0 is the OPC UA standard namespace. Index 1 is conventionally the local server namespace.
- Namespace indices are **server-specific** and can change between sessions or server restarts. Clients must resolve them from the server's `NamespaceArray` (node `i=2255`), a String array of namespace URIs whose position is the index.
- An **ExpandedNodeId** adds a `NamespaceUri` (`nsu=`) and a `ServerIndex` (`svr=`), for example `svr=1;nsu=http://example.com/UA/Motors/;s=Motor1`. It is used when a reference crosses servers or when index stability matters.
- String identifiers are limited in length by the specification (4096 characters in the current editions). Verify against the version your stack implements.

#### Common Attributes

Every node has these attributes:

| Attribute | Data Type | Meaning |
| --- | --- | --- |
| NodeId | NodeId | Unique identifier |
| NodeClass | NodeClass (enum) | One of the eight classes |
| BrowseName | QualifiedName | Namespace-qualified programmatic name, used in browse paths |
| DisplayName | LocalizedText | Human-readable, localizable name |
| Description | LocalizedText | Optional descriptive text |
| WriteMask | UInt32 | Bit mask of attributes writable at all |
| UserWriteMask | UInt32 | Bit mask of attributes writable by the current user |
| RolePermissions | RolePermissionType[] | Optional, role-based permissions |
| UserRolePermissions | RolePermissionType[] | Permissions effective for the current user |
| AccessRestrictions | UInt16 | Optional, e.g. require signing or encryption |

`BrowseName` is used for programmatic navigation and should be stable. `DisplayName` is for presentation and can be localized. **A BrowseName should be unique among the children of a parent that share a hierarchical reference**, because browse paths depend on it.

`RolePermissions`, `AccessRestrictions` and `AccessLevelEx` were added in later specification editions (1.04 and later). Feature availability depends on the version the server implements.

Attribute IDs used in Read and Write requests: NodeId=1, NodeClass=2, BrowseName=3, DisplayName=4, Description=5, WriteMask=6, UserWriteMask=7, IsAbstract=8, Symmetric=9, InverseName=10, ContainsNoLoops=11, EventNotifier=12, Value=13, DataType=14, ValueRank=15, ArrayDimensions=16, AccessLevel=17, UserAccessLevel=18, MinimumSamplingInterval=19, Historizing=20, Executable=21, UserExecutable=22, DataTypeDefinition=23, RolePermissions=24, UserRolePermissions=25, AccessRestrictions=26, AccessLevelEx=27.

### The Eight NodeClasses

The `NodeClass` enumeration is a bit-flag-style set of values, which is why it can be used directly as a `NodeClassMask` in Browse requests:

| NodeClass | Value | Category | Purpose |
| --- | --- | --- | --- |
| Object | 1 | Instance | Structures the AddressSpace and represents systems, devices, components |
| Variable | 2 | Instance | Holds a value (data) |
| Method | 4 | Instance | Callable function |
| ObjectType | 8 | Type | Template and semantics for Objects |
| VariableType | 16 | Type | Template and semantics for Variables |
| ReferenceType | 32 | Type | Defines a relationship kind |
| DataType | 64 | Type | Defines the type of a Variable's value |
| View | 128 | Special | Restricted, curated subset of the AddressSpace |

`Unspecified = 0` means all classes when used as a mask.

```mermaid
flowchart LR
    N["Node (common attributes: NodeId, NodeClass, BrowseName, DisplayName, Description, WriteMask, UserWriteMask, RolePermissions, AccessRestrictions)"]
    N --> I["Instance NodeClasses"]
    N --> T["Type NodeClasses"]
    N --> V["View"]
    I --> O["Object"]
    I --> VAR["Variable"]
    I --> M["Method"]
    T --> OT["ObjectType"]
    T --> VT["VariableType"]
    T --> RT["ReferenceType"]
    T --> DT["DataType"]
```

The Instance/Type grouping is a conceptual classification for teaching. The specification defines the eight NodeClasses as peers that share the base Node attributes.

#### Object

An Object represents a real or abstract entity: a machine, a drive, a folder, the Server itself. It has one class-specific attribute:

- **EventNotifier** (Byte): bit 0 `SubscribeToEvents`, bit 2 `HistoryRead`, bit 3 `HistoryWrite`. When bit 0 is set, clients can subscribe to events from this object.

An Object organizes its content through references to Variables, Methods and other Objects. Every Object has exactly one `HasTypeDefinition` reference to an ObjectType.

#### Variable

A Variable holds a value and is the primary carrier of process data. Its attributes are:

| Attribute | Description |
| --- | --- |
| Value | Current value (returned as a DataValue with StatusCode and timestamps) |
| DataType | NodeId of a DataType node that constrains the value |
| ValueRank | Scalar, array or matrix rank (see below) |
| ArrayDimensions | Length per dimension (UInt32[]), 0 means unbounded or unknown |
| AccessLevel | Server-side access capability bit mask |
| UserAccessLevel | Access for the current user, as a subset of AccessLevel |
| MinimumSamplingInterval | Fastest sensible sampling period in ms. 0 means the server can report changes as they occur, -1 means indeterminate |
| Historizing | Whether the server currently collects history |
| AccessLevelEx | Extended access bits (added in later editions) |

**AccessLevel bits**

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | CurrentRead | Current value can be read |
| 1 | CurrentWrite | Current value can be written |
| 2 | HistoryRead | History can be read |
| 3 | HistoryWrite | History can be written |
| 4 | SemanticChange | Changes to the variable signal a semantic change |
| 5 | StatusWrite | StatusCode can be written |
| 6 | TimestampWrite | Timestamps can be written |

A test for write capability of the current user, in bit notation, is:

$$(\mathrm{UserAccessLevel} \gg 1) \mathbin{\mathrm{AND}} 1 = 1$$

**ValueRank semantics**

| ValueRank | Meaning |
| --- | --- |
| -3 | Scalar or one-dimensional array |
| -2 | Any (scalar or array of any rank) |
| -1 | Scalar |
| 0 | One or more dimensions |
| 1 | Exactly one dimension (array) |
| n ≥ 2 | Exactly n dimensions (matrix) |

For a variable with $k$ dimensions and `ArrayDimensions` $= [d_1, \dots, d_k]$, a fixed-size array holds:

$$N_{\mathrm{el}} = \prod_{i=1}^{k} d_i$$

elements, and a $d_i = 0$ entry means that dimension has no fixed length.

**Properties vs. DataVariables**

Variables come in two flavors, distinguished by how they are attached to their parent:

- **Property**: attached with `HasProperty`, typed by `PropertyType`. It describes a characteristic of its parent (for example `EURange`, `EnumStrings`, `InputArguments`). Properties are leaf metadata and do not themselves carry further Properties.
- **DataVariable**: attached with `HasComponent`, typed by `BaseDataVariableType` or a subtype. It represents content of its parent and may have its own Properties and child DataVariables.

A Variable's runtime value is read as a **DataValue**: value, StatusCode, SourceTimestamp, ServerTimestamp and optional picosecond fields.

#### Method

A Method is a function invocable through the `Call` service. Its attributes are `Executable` (Boolean) and `UserExecutable` (Boolean).

- Methods are attached to Objects or ObjectTypes via `HasComponent` and are described by optional Properties named `InputArguments` and `OutputArguments`, each an array of the `Argument` structure (Name, DataType, ValueRank, ArrayDimensions, Description).
- Methods have no TypeDefinition.
- A `Call` request carries the `objectId` (context) and the `methodId`, plus input arguments. The response returns a per-method StatusCode, input argument results and output arguments.

#### View

A View exposes a restricted subset of the AddressSpace, for example only the nodes relevant to a certain user group or task. Attributes: `ContainsNoLoops` (Boolean) and `EventNotifier` (Byte). Views are referenced from the `Views` folder (`i=87`) via `Organizes`, and their members are reachable by browsing the View node.

#### ObjectType, VariableType, ReferenceType, DataType

These four classes are type definitions. They share `IsAbstract`. Abstract types cannot be instantiated directly and exist only to be subtyped.

| NodeClass | Extra Attributes |
| --- | --- |
| ObjectType | IsAbstract |
| VariableType | Value, DataType, ValueRank, ArrayDimensions, IsAbstract |
| ReferenceType | IsAbstract, Symmetric, InverseName |
| DataType | IsAbstract, DataTypeDefinition |

The details of each type class are covered under the type system below.

### References

#### Anatomy of a Reference

A reference consists of the **ReferenceType** (a NodeId of a ReferenceType node), the **source node**, the **target node** and the **direction** as seen by the client. `Browse` returns `ReferenceDescription` entries: ReferenceTypeId, IsForward, target NodeId (ExpandedNodeId), BrowseName, DisplayName, NodeClass and TypeDefinition.

**ReferenceType attributes**

- `IsAbstract`: abstract types are never used for actual references, only for grouping and filtering.
- `Symmetric`: if true, the meaning is the same in both directions (for example a "ConnectsTo" relation) and no `InverseName` is needed.
- `InverseName`: for asymmetric types, the name that reads the relation from the target's perspective (`HasComponent` / `ComponentOf`).

#### ReferenceType Hierarchy

```mermaid
flowchart TD
    R["References (abstract)"]
    R --> H["HierarchicalReferences (abstract)"]
    R --> NH["NonHierarchicalReferences (abstract)"]
    H --> HC["HasChild (abstract)"]
    H --> ORG["Organizes"]
    H --> HES["HasEventSource"]
    HES --> HN["HasNotifier"]
    HC --> AGG["Aggregates (abstract)"]
    HC --> HST["HasSubtype"]
    AGG --> HCOMP["HasComponent"]
    AGG --> HP["HasProperty"]
    AGG --> HHC["HasHistoricalConfiguration"]
    HCOMP --> HOC["HasOrderedComponent"]
    HCOMP --> HAI["HasAddIn"]
    NH --> HTD["HasTypeDefinition"]
    NH --> HMR["HasModellingRule"]
    NH --> HENC["HasEncoding"]
    NH --> HDESC["HasDescription"]
    NH --> GE["GeneratesEvent"]
    GE --> AGE["AlwaysGeneratesEvent"]
    NH --> HI["HasInterface"]
```

#### Standard ReferenceTypes

NodeIds are in namespace 0. Verify against the standard `Opc.Ua.NodeSet2.xml` of the specification version in use.

| ReferenceType | NodeId | InverseName | Abstract | Semantics |
| --- | --- | --- | --- | --- |
| References | i=31 | (symmetric) | Yes | Root of all reference types |
| NonHierarchicalReferences | i=32 |  | Yes | Base for associations that do not form a hierarchy |
| HierarchicalReferences | i=33 | InverseHierarchicalReferences | Yes | Base for references that form hierarchies |
| HasChild | i=34 | ChildOf | Yes | Non-looping parent/child hierarchies |
| Organizes | i=35 | OrganizedBy | No | Folder-like grouping, may form loops |
| HasEventSource | i=36 | EventSourceOf | No | Source of events |
| HasModellingRule | i=37 | ModellingRuleOf | No | Links an instance declaration to a ModellingRule |
| HasEncoding | i=38 | EncodingOf | No | DataType to its DataTypeEncoding |
| HasDescription | i=39 | DescriptionOf | No | Legacy dictionary description link |
| HasTypeDefinition | i=40 | TypeDefinitionOf | No | Instance to its type |
| GeneratesEvent | i=41 | GeneratedBy | No | Method or ObjectType can generate an EventType |
| Aggregates | i=44 | AggregatedBy | Yes | Composition, the "part-of" family |
| HasSubtype | i=45 | SubtypeOf | No | Type inheritance |
| HasProperty | i=46 | PropertyOf | No | Attaches a Property |
| HasComponent | i=47 | ComponentOf | No | Attaches a component (DataVariable, Method, Object) |
| HasNotifier | i=48 | NotifierOf | No | Event notification hierarchy |
| HasOrderedComponent | i=49 | OrderedComponentOf | No | Components with significant order |
| HasHistoricalConfiguration | i=56 | HistoricalConfigurationOf | No | Links a Variable to its history configuration |
| AlwaysGeneratesEvent | i=3065 | AlwaysGeneratedBy | No | Guaranteed event generation |
| HasInterface | i=17603 | InterfaceOf | No | ObjectType implements an InterfaceType |
| HasAddIn | i=17604 | AddInOf | No | Component added by a different model (add-in) |

#### Typical Source and Target Constraints

| ReferenceType | Typical Source NodeClass | Typical Target NodeClass |
| --- | --- | --- |
| Organizes | Object, View | Object, Variable, Method, View (and type nodes for the Types folder tree) |
| HasComponent | Object, ObjectType, DataVariable, VariableType | DataVariable, Method, Object |
| HasProperty | Any node | Variable with PropertyType |
| HasTypeDefinition | Object, Variable | ObjectType, VariableType |
| HasSubtype | A type node | A type node of the **same NodeClass** |
| HasModellingRule | Object, Variable, Method (instance declaration) | Object of ModellingRuleType |
| HasEncoding | DataType | Object of DataTypeEncodingType |
| HasNotifier / HasEventSource | Object with EventNotifier | Object or Variable with EventNotifier semantics |
| GeneratesEvent | ObjectType, Method | ObjectType (an EventType) |

**Key Points**

- `HasComponent` and `HasProperty` express composition: the child is *part of* the parent. `Organizes` expresses *grouping*: the target exists independently.
- `HasChild` hierarchies (including `HasSubtype`, `HasComponent`, `HasProperty`) must not form loops. `Organizes` is used for browsing structures and may form loops, which is why clients that recurse must limit depth or track visited NodeIds.
- Each type node has at most one supertype (**single inheritance**).
- Every Object and Variable has exactly one `HasTypeDefinition` reference.

#### Custom ReferenceTypes

Vendors and companion specifications define their own ReferenceTypes for domain relations. A custom hierarchical relation subtypes `HierarchicalReferences`. A custom association (for example "isConnectedTo", "isPoweredBy") subtypes `NonHierarchicalReferences`. Clients that do not know a custom type still find it when browsing a supertype with `IncludeSubtypes = true`.

```xml
<UAReferenceType NodeId="ns=1;i=4001" BrowseName="1:Drives" Symmetric="false">
  <DisplayName>Drives</DisplayName>
  <InverseName>DrivenBy</InverseName>
  <References>
    <Reference ReferenceType="HasSubtype" IsForward="false">i=32</Reference>
  </References>
</UAReferenceType>
```

#### Browsing

The **Browse** service returns references of a start node. Key `BrowseDescription` parameters:

| Parameter | Purpose |
| --- | --- |
| NodeId | Start node |
| BrowseDirection | Forward, Inverse or Both |
| ReferenceTypeId | Reference type to follow (null NodeId means all) |
| IncludeSubtypes | Also follow subtypes of ReferenceTypeId |
| NodeClassMask | Bit mask of target NodeClasses to return (0 means all) |
| ResultMask | Which ReferenceDescription fields to return: ReferenceType=1, IsForward=2, NodeClass=4, BrowseName=8, DisplayName=16, TypeDefinition=32 |

Large results are paged through **continuation points** with `BrowseNext`.

**TranslateBrowsePathsToNodeIds** resolves a starting NodeId plus a **RelativePath** (a sequence of reference type + target BrowseName steps) into NodeIds. This is how clients locate nodes by semantic path instead of by server-specific NodeIds. The textual RelativePath syntax (OPC 10000-4 annex) uses `/` for hierarchical references, `.` for aggregating references and `<ReferenceType>` for an explicit type, for example `/2:Motor1.2:Speed`.

### The Type System

#### Types and Instances

The type system lets a server publish **what things are** in addition to **what values they currently hold**. An instance links to its type via `HasTypeDefinition`, and a subtype links to its supertype via `HasSubtype` (source: supertype, target: subtype; inverse: `SubtypeOf`). A client that understands a type understands all its instances and all instances of its subtypes.

#### ObjectTypes

An ObjectType defines the components (Variables, Methods, Objects) that its instances have. Well-known ObjectTypes:

| ObjectType | NodeId | Purpose |
| --- | --- | --- |
| BaseObjectType | i=58 | Root of all ObjectTypes |
| FolderType | i=61 | Organizational container, the default for grouping |
| ModellingRuleType | i=77 | Type of ModellingRule objects |
| DataTypeEncodingType | i=76 | Type of DataType encoding objects |
| ServerType | i=2004 | Type of the Server object |
| StateMachineType | i=2299 | Base for state machines |
| FiniteStateMachineType | i=2771 | State machine with defined states and transitions |
| BaseEventType | i=2041 | Root of all event types |

#### Instance Declarations and ModellingRules

The children defined on a type node are **instance declarations**. Each one carries a **ModellingRule** via `HasModellingRule` that states how instances treat it:

| ModellingRule | NodeId | Meaning |
| --- | --- | --- |
| Mandatory | i=78 | Every instance has a matching child |
| Optional | i=80 | Instances may have a matching child |
| MandatoryPlaceholder | i=11510 | Instances have at least one child of this shape, name chosen by instance |
| OptionalPlaceholder | i=11508 | Instances may have zero or more children of this shape |
| ExposesItsArray | i=83 | Array elements of a Variable are exposed as individual child Variables |

Placeholder browse names are not fixed. They act as patterns, for example a `<Channel>` placeholder that lets each instance define channels named `Channel1`, `Channel2`.

#### Subtyping Rules

- A subtype **inherits** all instance declarations of its supertype and may add new ones.
- A subtype may **override** an inherited declaration by using the same BrowseName, but it can only *narrow* it: an Optional child may become Mandatory but not the reverse, a child's TypeDefinition may be replaced by a subtype of the original, and a Variable's DataType may be replaced by a subtype of the original.
- Instances of a subtype must be valid instances of every supertype, so a client written against the supertype keeps working.
- A type with `IsAbstract = true` is never instantiated directly.
- HasSubtype requires source and target to have the same NodeClass.

#### VariableTypes

A VariableType defines the semantics, the DataType, the ValueRank and the child Properties or DataVariables of its instances.

| VariableType | NodeId | Notes |
| --- | --- | --- |
| BaseVariableType | i=62 | Root of all VariableTypes |
| BaseDataVariableType | i=63 | Base for DataVariables |
| PropertyType | i=68 | Base for Properties |
| DataItemType | i=2365 | Adds `Definition` and `ValuePrecision` |
| AnalogItemType | i=2368 | Analog values. `EURange` mandatory. `InstrumentRange` and `EngineeringUnits` optional |
| TwoStateDiscreteType | i=2373 | Boolean with `TrueState` and `FalseState` texts |
| MultiStateDiscreteType | i=2376 | Enumerated with `EnumStrings` |
| MultiStateValueDiscreteType | i=11238 | Enumerated with `EnumValues` and `ValueAsText` |

`EURange` is a `Range` structure (Low, High as Double). `EngineeringUnits` is an `EUInformation` structure (NamespaceUri, UnitId, DisplayName, Description). Most industrial models use the UNECE Recommendation 20 unit codes with namespace URI `http://www.opcfoundation.org/UA/units/un/cefact`.

#### DataTypes

A DataType node defines what values a Variable can hold. The DataType attribute of a Variable references a DataType node.

```mermaid
flowchart TD
    BDT["BaseDataType (i=24)"]
    BDT --> BOOL["Boolean (i=1)"]
    BDT --> NUM["Number (i=26)"]
    BDT --> STR["String (i=12)"]
    BDT --> DT["DateTime (i=13)"]
    BDT --> GUID["Guid (i=14)"]
    BDT --> BS["ByteString (i=15)"]
    BDT --> XE["XmlElement (i=16)"]
    BDT --> NID["NodeId (i=17)"]
    BDT --> ENID["ExpandedNodeId (i=18)"]
    BDT --> SC["StatusCode (i=19)"]
    BDT --> QN["QualifiedName (i=20)"]
    BDT --> LT["LocalizedText (i=21)"]
    BDT --> STRUCT["Structure (i=22)"]
    BDT --> DV["DataValue (i=23)"]
    BDT --> DI["DiagnosticInfo (i=25)"]
    BDT --> ENUM["Enumeration (i=29)"]
    NUM --> INT["Integer (i=27)"]
    NUM --> UINT["UInteger (i=28)"]
    NUM --> FLT["Float (i=10)"]
    NUM --> DBL["Double (i=11)"]
    INT --> SB["SByte, Int16, Int32, Int64"]
    UINT --> UB["Byte, UInt16, UInt32, UInt64"]
    DBL --> DUR["Duration (i=290)"]
    DT --> UTC["UtcTime (i=294)"]
    STR --> LOC["LocaleId (i=295)"]
    BS --> IMG["Image"]
    STRUCT --> ARG["Argument (i=296)"]
    STRUCT --> RNG["Range (i=884)"]
    STRUCT --> EUI["EUInformation (i=887)"]
    ENUM --> EVT["EnumValueType is a Structure (i=7594)"]
```

Note that `EnumValueType` (i=7594) is actually a Structure subtype, listed here beside the enumeration branch only for convenience. It is used by `MultiStateValueDiscreteType` to pair numeric values with texts.

**Built-in DataTypes (namespace 0, i=1 to i=25)**

| i | Type | i | Type | i | Type |
| --- | --- | --- | --- | --- | --- |
| 1 | Boolean | 10 | Float | 19 | StatusCode |
| 2 | SByte | 11 | Double | 20 | QualifiedName |
| 3 | Byte | 12 | String | 21 | LocalizedText |
| 4 | Int16 | 13 | DateTime | 22 | Structure |
| 5 | UInt16 | 14 | Guid | 23 | DataValue |
| 6 | Int32 | 15 | ByteString | 24 | BaseDataType |
| 7 | UInt32 | 16 | XmlElement | 25 | DiagnosticInfo |
| 8 | Int64 | 17 | NodeId |  |  |
| 9 | UInt64 | 18 | ExpandedNodeId |  |  |

**Structured and enumerated DataTypes**

- **Structure**: subtypes of `Structure` are described by a `StructureDefinition` in the `DataTypeDefinition` attribute: `StructureType` (Structure, StructureWithOptionalFields, Union), a list of fields (`Name`, `DataType`, `ValueRank`, `ArrayDimensions`, `MaxStringLength`, `IsOptional`) and the `DefaultEncodingId`. Clients use the definition to decode values without prior compile-time knowledge.
- **Enumeration**: subtypes of `Enumeration` use an `EnumDefinition` with fields (`Value`, `Name`, `DisplayName`, `Description`). On the wire an enumeration is an Int32.
- **OptionSet**: bit-field values are modeled with `OptionSetType` variables whose `OptionSetValues` property names each bit, typically over an unsigned integer or ByteString type.
- **Encodings**: a DataType links via `HasEncoding` to `DataTypeEncoding` objects with the BrowseNames `Default Binary`, `Default XML` and `Default JSON`. The encoding NodeId identifies the wire format of a structure inside an `ExtensionObject`.

**Example**

```xml
<UADataType NodeId="ns=1;i=3001" BrowseName="1:MotorStatusDataType">
  <DisplayName>MotorStatusDataType</DisplayName>
  <References>
    <Reference ReferenceType="HasSubtype" IsForward="false">i=22</Reference>
  </References>
  <Definition Name="1:MotorStatusDataType">
    <Field Name="Speed" DataType="Double"/>
    <Field Name="Running" DataType="Boolean"/>
    <Field Name="Label" DataType="String"/>
  </Definition>
</UADataType>
```

#### EventTypes

EventTypes are ObjectTypes under `BaseEventType` (i=2041). Event fields (`EventId`, `EventType`, `SourceNode`, `SourceName`, `Time`, `Message`, `Severity`) are Properties of the type. `GeneratesEvent` documents which events a Method or ObjectType can generate. `HasNotifier` and `HasEventSource` build the notifier hierarchy through which events propagate up to the `Server` object.

#### Interfaces and AddIns

- An **InterfaceType** (subtype of `BaseInterfaceType`, i=17602) is an ObjectType that defines a reusable set of instance declarations. An ObjectType implements it with `HasInterface`, which allows a form of multiple inheritance of structure alongside the single-inheritance `HasSubtype` chain.
- An **AddIn** is a component added to an Object by a model other than the one that defined the Object's type. It is attached with `HasAddIn` (a subtype of `HasComponent`), so generic clients still find it as a component.

These features come from later specification editions. Verify support in the server and client stack.

### Standard AddressSpace Layout

Every OPC UA server exposes a common skeleton:

| Node | NodeId | Contents |
| --- | --- | --- |
| Root | i=84 | Entry point of the AddressSpace |
| Objects | i=85 | Instances: the Server object and application objects |
| Types | i=86 | All type definitions |
| Views | i=87 | View nodes |
| ObjectTypes | i=88 | Hierarchy below BaseObjectType |
| VariableTypes | i=89 | Hierarchy below BaseVariableType |
| DataTypes | i=90 | Hierarchy below BaseDataType |
| ReferenceTypes | i=91 | Hierarchy below References |
| EventTypes | i=3048 | Hierarchy below BaseEventType |
| Server | i=2253 | Server object with `ServerArray` (i=2254), `NamespaceArray` (i=2255), `ServerStatus` (i=2256) |

The diagram below shows a small model: an ObjectType with instance declarations, and an instance created from it.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="100%" role="img" aria-label="Type and instance graph (svg_diagram)">
<title>Type and Instance Graph (svg_diagram)</title>
<rect x="0" y="0" width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Type and Instance Graph (svg_diagram)</text>
<rect x="30" y="50" width="190" height="46" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="125" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Objects</text>
<text x="125" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Object (FolderType)</text>
<rect x="500" y="50" width="200" height="46" rx="6" fill="#dbe9ff" stroke="#333333" />
<text x="600" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">BaseObjectType</text>
<text x="600" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ObjectType</text>
<rect x="30" y="160" width="190" height="46" rx="6" fill="#e2f4e2" stroke="#333333" />
<text x="125" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Motor1</text>
<text x="125" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Object (instance)</text>
<rect x="500" y="160" width="200" height="46" rx="6" fill="#dbe9ff" stroke="#333333" />
<text x="600" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">MotorType</text>
<text x="600" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ObjectType</text>
<rect x="10" y="280" width="150" height="46" rx="6" fill="#e2f4e2" stroke="#333333" />
<text x="85" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Speed</text>
<text x="85" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable (DataVariable)</text>
<rect x="190" y="280" width="150" height="46" rx="6" fill="#e2f4e2" stroke="#333333" />
<text x="265" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Start</text>
<text x="265" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Method</text>
<rect x="10" y="385" width="150" height="46" rx="6" fill="#e2f4e2" stroke="#333333" />
<text x="85" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">EURange</text>
<text x="85" y="421" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable (Property)</text>
<rect x="500" y="280" width="200" height="46" rx="6" fill="#dbe9ff" stroke="#333333" />
<text x="600" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Speed (declaration)</text>
<text x="600" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variable in type</text>
<rect x="500" y="385" width="200" height="46" rx="6" fill="#fff3c4" stroke="#333333" />
<text x="600" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Mandatory</text>
<text x="600" y="421" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Object (ModellingRule)</text>
<line x1="125" y1="96" x2="125" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="135" y="132" font-family="Arial, sans-serif" font-size="11" fill="#111111">Organizes</text>
<line x1="220" y1="183" x2="500" y2="183" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="360" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasTypeDefinition</text>
<line x1="600" y1="96" x2="600" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="610" y="132" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasSubtype</text>
<line x1="85" y1="206" x2="85" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="95" y="246" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasComponent</text>
<line x1="170" y1="206" x2="250" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="228" y="232" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasComponent</text>
<line x1="85" y1="326" x2="85" y2="385" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="95" y="360" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasProperty</text>
<line x1="600" y1="206" x2="600" y2="280" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="610" y="246" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasComponent</text>
<line x1="600" y1="326" x2="600" y2="385" stroke="#333333" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="610" y="360" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasModellingRule</text>
<text x="330" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Instance children mirror the type's</text>
<text x="330" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mandatory instance declarations</text>
</svg>

Colors: blue = type nodes, green = instance nodes, yellow = ModellingRule, gray = organizational folder. Dashed arrows are non-hierarchical references and solid arrows are hierarchical references.

### Information Modelling Workflow

Information models are usually authored as **NodeSet2 XML** files (the `UANodeSet` schema). NodeSet2 files are the interchange format for companion specifications, and can be produced by tools such as the OPC Foundation **UA-ModelCompiler** (from a ModelDesign XML) or commercial modelers. A server loads NodeSet2 files at startup to populate namespaces.

**Example**

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd"
           xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <NamespaceUris>
    <Uri>http://example.com/UA/Motors/</Uri>
  </NamespaceUris>
  <Aliases>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
    <Alias Alias="HasModellingRule">i=37</Alias>
  </Aliases>
  <UAObjectType NodeId="ns=1;i=1000" BrowseName="1:MotorType">
    <DisplayName>MotorType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=1001</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=1002</Reference>
    </References>
  </UAObjectType>
  <UAVariable NodeId="ns=1;i=1001" BrowseName="1:Speed" ParentNodeId="ns=1;i=1000"
              DataType="Double" AccessLevel="3">
    <DisplayName>Speed</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>
  <UAMethod NodeId="ns=1;i=1002" BrowseName="1:Start" ParentNodeId="ns=1;i=1000">
    <DisplayName>Start</DisplayName>
    <References>
      <Reference ReferenceType="HasModellingRule">i=80</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAMethod>
</UANodeSet>
```

In NodeSet2 files, `ns=1` refers to the first URI in the file's `NamespaceUris` list, since index 0 is always the standard namespace. Servers remap these file-local indices to their own runtime namespace indices when loading.

### Programming Examples

The examples use the Python `asyncua` library. API names and defaults can differ between library versions, so verify against the installed release.

**Example**

Server: defining a type, its instance declarations, and an instance.

```python
import asyncio
from asyncua import Server, ua


def start_method(parent, ramp_seconds):
    print("Start called, ramp =", ramp_seconds.Value)
    return [ua.Variant(True, ua.VariantType.Boolean)]


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/motors/")
    idx = await server.register_namespace("http://example.com/UA/Motors/")

    # ObjectType with instance declarations
    motor_type = await server.nodes.base_object_type.add_object_type(idx, "MotorType")

    speed_decl = await motor_type.add_variable(idx, "Speed", 0.0)
    await speed_decl.set_modelling_rule(True)      # Mandatory
    await speed_decl.set_writable()

    unit_decl = await motor_type.add_property(idx, "EngineeringUnits", "rpm")
    await unit_decl.set_modelling_rule(False)      # Optional

    start_decl = await motor_type.add_method(
        idx, "Start", start_method,
        [ua.VariantType.Double], [ua.VariantType.Boolean],
    )
    await start_decl.set_modelling_rule(True)      # Mandatory

    # Instance created from the type (children are instantiated from declarations)
    motor1 = await server.nodes.objects.add_object(
        idx, "Motor1", motor_type, instantiate_optional=False
    )

    async with server:
        await asyncio.sleep(3600)


asyncio.run(main())
```

Client: walking the graph, inspecting references and attributes, and resolving a browse path.

```python
import asyncio
from asyncua import Client, ua


async def dump(node, depth=0, max_depth=3):
    nc = await node.read_node_class()
    bn = await node.read_browse_name()
    print(f"{'  ' * depth}{bn.to_string()} [{nc.name}] {node.nodeid.to_string()}")
    if depth >= max_depth:            # guard: Organizes may form loops
        return
    for child in await node.get_children(refs=ua.ObjectIds.HierarchicalReferences):
        await dump(child, depth + 1, max_depth)


async def main():
    async with Client("opc.tcp://localhost:4840/motors/") as client:
        objects = client.nodes.objects
        await dump(objects, max_depth=2)

        # Resolve by BrowseName path (TranslateBrowsePathsToNodeIds)
        ns = await client.get_namespace_index("http://example.com/UA/Motors/")
        speed = await objects.get_child([f"{ns}:Motor1", f"{ns}:Speed"])

        # All references of the node, both directions
        refs = await speed.get_references(
            refs=ua.ObjectIds.References, direction=ua.BrowseDirection.Both
        )
        for r in refs:
            print(r.ReferenceTypeId.to_string(), r.IsForward,
                  r.BrowseName.to_string(), r.NodeClass.name)

        # Variable-specific attributes
        for attr in (ua.AttributeIds.DataType, ua.AttributeIds.ValueRank,
                     ua.AttributeIds.AccessLevel,
                     ua.AttributeIds.MinimumSamplingInterval):
            dv = await speed.read_attribute(attr)
            print(attr.name, dv.Value.Value)


asyncio.run(main())
```

**Output**

Illustrative output only. NodeIds, ordering and the presence of additional children depend on the server.



```
0:Objects [Object] i=85
  0:Server [Object] i=2253
  2:Motor1 [Object] ns=2;i=2001
    2:Speed [Variable] ns=2;i=2002
    2:Start [Method] ns=2;i=2003
i=47 False 2:Motor1 Object
i=40 True 0:BaseDataVariableType VariableType
DataType i=11
ValueRank -1
AccessLevel 3
MinimumSamplingInterval 0.0
```

In this output, `i=47` is `HasComponent` seen in the inverse direction (the parent Motor1), `i=40` is `HasTypeDefinition` forward to `BaseDataVariableType`, `DataType i=11` is `Double`, `ValueRank -1` is scalar and `AccessLevel 3` is CurrentRead plus CurrentWrite.

### Design Guidelines and Pitfalls

- **Prefer standard types.** Use `AnalogItemType`, `TwoStateDiscreteType`, `FolderType`, standard state machines and companion-specification types before creating custom ones, so generic clients can interpret your data.
- **Choose the reference by meaning.** Use `HasComponent` for parts of an entity, `HasProperty` for descriptive metadata, `Organizes` for grouping, and a custom NonHierarchical type for associations that are not ownership.
- **Type every instance.** Always define a meaningful ObjectType or VariableType instead of using `BaseObjectType` for everything, otherwise clients cannot distinguish structure from semantics.
- **Model optional content with modelling rules** rather than by inventing variations of the same type. Use `Mandatory` sparingly, because every subtype and implementation must honor it.
- **Keep BrowseNames stable and namespace-qualified.** Client logic, browse paths and companion specifications key off them, whereas NodeIds may change between models or server versions.
- **Do not hard-code namespace indices.** Resolve them from `NamespaceArray` at connect time.
- **Set `DataType`, `ValueRank` and `ArrayDimensions` precisely.** Overly generic values (`BaseDataType`, ValueRank -2) push validation burdens onto every client.
- **Guard against loops.** Recursive browsing must bound depth or track visited NodeIds, because `Organizes` and non-hierarchical references can form cycles.
- **Use `IncludeSubtypes`** when filtering by ReferenceType so vendor-specific subtypes are not missed.
- **Access control is layered.** `AccessLevel` describes what the server supports for a variable, `UserAccessLevel` what the current user may do, and `RolePermissions` and `AccessRestrictions` (where supported) refine this per role and per channel security.
- Very large AddressSpaces tend to make repeated recursive browsing the dominant startup cost of generic clients [Inference]. Prefer `TranslateBrowsePathsToNodeIds` to locate known nodes instead of browsing the full tree.

### Conclusion

OPC UA's Address Space Model reduces all information to nodes of eight classes connected by typed references. ObjectTypes, VariableTypes, ReferenceTypes and DataTypes turn that graph into a self-describing, extensible type system, so vendors and standards bodies can publish rich information models that generic clients can discover and use without prior knowledge. Understanding the reference hierarchy (especially `HasComponent`, `HasProperty`, `Organizes`, `HasTypeDefinition` and `HasSubtype`), the NodeClass attributes and the modelling rules is the foundation for building or consuming any OPC UA information model.

**Related Topics**

- OPC UA Services: Browse, BrowseNext, TranslateBrowsePathsToNodeIds, Read, Write, Call, and how they use node attributes
- OPC UA Information Models and companion specifications (Devices, Machinery, PackML, Robotics, and others)
- NodeSet2 XML, UA-ModelCompiler and information-model tooling
- OPC UA Data Encoding: UA Binary, JSON and XML encodings, ExtensionObject and DataTypeDefinition
- OPC UA Subscriptions and MonitoredItems, including event subscriptions via EventNotifier
- OPC UA Alarms and Conditions, and state machine modelling
- OPC UA Historical Access and aggregates
- OPC UA Security: RolePermissions, AccessRestrictions, user identity and secure channels
- OPC UA Discovery and namespace management (NamespaceArray, ServerArray, namespace metadata)
- OPC UA Interfaces and AddIns, and Structure with optional fields or Union DataTypes
## OPC UA Information Modeling and Address Space


### Scope and Purpose

The OPC UA (Unified Architecture, IEC 62541) **Address Space** is the set of nodes that a server exposes to clients, organized as a graph connected by typed references. **Information modeling** is the discipline of defining the types, instances, references, data types and semantics that populate that graph so that independent vendors and applications can interpret the data without out-of-band documentation. In Cyber-Physical Systems (CPS) and Industry 4.0, information models are the mechanism through which a machine, a robot or a sensor presents itself as a structured, self-describing object, not as a flat list of tags.

This topic covers the Address Space meta model (Part 3), the base information model (Part 5), data types and encodings, modeling rules, companion specifications, NodeSet2 XML, tooling, design methodology, runtime behavior (browsing, namespaces, node management), and example code. It assumes familiarity with the OPC UA Client/Server communication model, in which a client opens a Secure Channel and a Session with a server and then uses services such as Browse, Read, Write, Call and subscriptions.

**Key Points**

- The Address Space is a **graph** of nodes (not a tree). Every node belongs to one of eight NodeClasses and is connected to others by typed, directed references.
- Structure is defined once in **types** (ObjectTypes, VariableTypes, DataTypes, ReferenceTypes) and reused by **instances**. Subtyping gives inheritance, so a generic client can work with vendor-specific subtypes of standard types.
- **Namespaces** partition NodeIds. A namespace is identified by a URI, and the NamespaceIndex that appears in a NodeId is server-specific, so clients must resolve indices from the server's namespace array at runtime.
- **Modelling rules** (Mandatory, Optional, MandatoryPlaceholder, OptionalPlaceholder, ExposesItsArray) specify which components of a type must or may appear in instances.
- **Companion specifications** (for example, Devices/DI, Machinery, Robotics, PackML, Machine Tools) standardize domain models, and a vendor extends them by subtyping and not by redefining them.
- Models are exchanged as **NodeSet2 XML** files, which servers import and which design tools generate. A model's quality is judged by reuse of standard types, correct semantics (units, ranges, data types) and a stable, versioned namespace.
- Information modeling is a design activity with long-term consequences: NodeIds, BrowseNames and type hierarchies are public contracts once clients depend on them.

### The Address Space Meta Model

#### Nodes, Attributes and References

A **node** has a set of **attributes**. Some attributes are common to all NodeClasses and others are class-specific. A **reference** is a typed, directed connection from a source node to a target node, and it is itself described by a ReferenceType node.

| Common attribute | Meaning |
| --- | --- |
| `NodeId` | Unique identifier of the node within the server |
| `NodeClass` | One of the eight node classes |
| `BrowseName` | Non-localized name (a QualifiedName: namespace index plus text) used in browse paths and for semantic identification |
| `DisplayName` | Localized human-readable name |
| `Description` | Optional localized description |
| `WriteMask`, `UserWriteMask` | Which attributes may be written (server-wide and for the current user) |
| `RolePermissions`, `UserRolePermissions`, `AccessRestrictions` | Role-based permission attributes (optional) |

`BrowseName` is the semantically important name. It is stable and is what a client uses to find a component, while `DisplayName` can be translated or changed. Two nodes with the same BrowseName under the same parent are distinguished by the reference type or the namespace of the BrowseName.

#### Node Classes

| NodeClass | Role | Key class-specific attributes |
| --- | --- | --- |
| Object | A real or logical entity such as a machine or a motor | `EventNotifier` |
| Variable | A value with a data type, such as a temperature | `Value`, `DataType`, `ValueRank`, `ArrayDimensions`, `AccessLevel`, `UserAccessLevel`, `MinimumSamplingInterval`, `Historizing` |
| Method | A callable function with input and output arguments | `Executable`, `UserExecutable` |
| ObjectType | A template for Objects, with inheritance | `IsAbstract` |
| VariableType | A template for Variables | `IsAbstract`, `Value`, `DataType`, `ValueRank` |
| ReferenceType | Defines the semantics of a kind of reference | `IsAbstract`, `Symmetric`, `InverseName` |
| DataType | Defines the structure of values | `IsAbstract`, `DataTypeDefinition` |
| View | A subset of the Address Space for a purpose | `ContainsNoLoops`, `EventNotifier` |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="100%" role="img" aria-label="OPC UA address space graph with types, instances and references">
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">OPC UA Address Space: Types, Instances and References (svg_diagram)</text>
<rect x="10" y="40" width="780" height="420" rx="8" fill="#ffffff" stroke="#999999" />
<text x="30" y="64" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Type layer</text>
<rect x="40" y="75" width="170" height="44" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="125" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">BaseObjectType</text>
<rect x="40" y="155" width="170" height="44" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="125" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">MotorType</text>
<line x1="125" y1="155" x2="125" y2="121" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="135" y="143" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasSubtype</text>
<rect x="260" y="155" width="190" height="44" fill="#e8d9ff" stroke="#1a1a1a" />
<text x="355" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">AnalogItemType (VariableType)</text>
<text x="30" y="240" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Instance layer</text>
<rect x="40" y="255" width="170" height="44" fill="#cfe8ff" stroke="#1a1a1a" />
<text x="125" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Motor104 (Object)</text>
<line x1="125" y1="255" x2="125" y2="201" stroke="#1a1a1a" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#ar)" />
<text x="135" y="232" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasTypeDefinition</text>
<rect x="260" y="330" width="190" height="44" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="355" y="357" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">BearingTemp (Variable)</text>
<line x1="210" y1="277" x2="300" y2="328" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="215" y="318" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasComponent</text>
<line x1="355" y1="330" x2="355" y2="201" stroke="#1a1a1a" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#ar)" />
<text x="365" y="268" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasTypeDefinition</text>
<rect x="520" y="330" width="130" height="44" fill="#ffe6a8" stroke="#1a1a1a" />
<text x="585" y="357" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">EURange (Property)</text>
<line x1="450" y1="352" x2="518" y2="352" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="460" y="344" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasProperty</text>
<rect x="520" y="255" width="130" height="44" fill="#d6f5d6" stroke="#1a1a1a" />
<text x="585" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Start() (Method)</text>
<line x1="210" y1="277" x2="518" y2="277" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="400" y="270" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasComponent</text>
<rect x="600" y="75" width="170" height="44" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="685" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Objects folder</text>
<rect x="600" y="155" width="170" height="44" fill="#ffd9d9" stroke="#1a1a1a" />
<text x="685" y="182" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Filler01 (Object)</text>
<line x1="685" y1="119" x2="685" y2="153" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="695" y="140" font-family="sans-serif" font-size="11" fill="#1a1a1a">Organizes</text>
<path d="M 600 177 Q 430 215 210 270" fill="none" stroke="#1a1a1a" stroke-width="2" marker-end="url(#ar)" />
<text x="470" y="222" font-family="sans-serif" font-size="11" fill="#1a1a1a">HasComponent</text>
<text x="400" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Dashed: type relationships. Solid: composition and organization. Nodes may have several incoming references.</text>
<text x="400" y="440" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Standard roots: Root, Objects, Types, Views</text>
</svg>

#### Reference Types

References express relationships. ReferenceTypes form their own hierarchy, and a browse request can ask for a reference type and, optionally, all its subtypes.

| ReferenceType | Hierarchical | Typical use |
| --- | --- | --- |
| `References` | (abstract root) | Base of all references |
| `HierarchicalReferences` | Yes (abstract) | Base of references that form hierarchies |
| `NonHierarchicalReferences` | No (abstract) | Base of cross-links |
| `Organizes` | Yes | Folders and grouping (a node organizes other nodes) |
| `HasChild` | Yes (abstract) | Parent-to-child relationships |
| `Aggregates` | Yes (abstract) | Part-of relationships |
| `HasComponent` | Yes | An Object, Variable or Method that is a component of its parent |
| `HasProperty` | Yes | Metadata Variables (Properties) |
| `HasSubtype` | Yes | Type inheritance |
| `HasTypeDefinition` | No | Instance to its type |
| `HasModellingRule` | No | Type member to its modelling rule |
| `HasEncoding`, `HasDescription` | No | DataType encodings and descriptions |
| `GeneratesEvent`, `HasEventSource`, `HasNotifier` | No / Yes | Event propagation and notifier hierarchies |
| `Uses`, `HasInterface`, `HasAddIn` | No / Yes | Interfaces and add-ins (OPC UA 1.04 and later) |
| `FromState`, `ToState`, `HasCause`, `HasEffect` | No | State machine and condition modelling |

Reference semantics matter. For example, `HasProperty` marks a Variable whose job is to describe its parent (a Property has no sub-components, its type is `PropertyType`), while `HasComponent` marks a Variable that is a meaningful data item or part of the parent. Using the wrong one changes how generic clients render and interpret the model.

Custom ReferenceTypes are allowed, but they are rarely understood by generic clients, so prefer standard ones and use custom ones only when the relationship has meaning for domain-specific tools.

#### The Standard Root Structure

Every server exposes standard top-level nodes:

| Node | NodeId | Purpose |
| --- | --- | --- |
| Root | `i=84` | Entry point of the Address Space |
| Objects | `i=85` | Instance data. Contains `Server` (`i=2253`) and vendor Objects |
| Types | `i=86` | Contains `ObjectTypes`, `VariableTypes`, `DataTypes`, `ReferenceTypes`, `EventTypes` |
| Views | `i=87` | Optional Views |
| Server | `i=2253` | Server status, capabilities, namespace array, diagnostics |

`Server.NamespaceArray` (`i=2255`) lists the namespace URIs. Index 0 is always the OPC UA namespace `http://opcfoundation.org/UA/`, and index 1 is the server's own application URI namespace.

### NodeIds and Namespaces

A NodeId has a namespace index plus an identifier of one of four types:

| Identifier type | Text form | Example |
| --- | --- | --- |
| Numeric | `i=` | `ns=2;i=5001` |
| String | `s=` | `ns=2;s=Filler01.Motor104.BearingTemp` |
| GUID | `g=` | `ns=2;g=09087e75-8e5e-499b-954f-f2a9603db28a` |
| Opaque (ByteString) | `b=` | `ns=2;b=M/RbKBsRVkePCePcx24oRA==` |

Namespace 0 holds all standard nodes (`ns=0;i=...`, written without the `ns=0` prefix, such as `i=2253`).

**Namespace indices are server-specific.** Namespace URI `http://acme.example/Filler/` may be index 2 on one server and 5 on another, and the mapping can change after a restart or model update. Clients should:

1. Read `NamespaceArray` after connecting.
2. Look up the index by URI.
3. Build NodeIds (or use `ExpandedNodeId`, which carries the URI) at runtime.

Choosing identifiers: stable numeric or string identifiers support long-lived client configurations. String identifiers derived from the browse path are readable but can encode accidental structure. Numeric identifiers assigned in a NodeSet are stable across servers that implement the same model.

### Variables, Properties and Data Types

#### Variables versus Properties

| Aspect | Variable (data item) | Property |
| --- | --- | --- |
| Reference from parent | `HasComponent` | `HasProperty` |
| Type definition | `BaseDataVariableType` or a subtype (for example `AnalogItemType`) | `PropertyType` |
| Purpose | Process or state data that changes and may be monitored or historized | Metadata that characterizes the parent (EURange, EngineeringUnits, version) |
| Can have its own components | Yes | No |
| Typical use | Measurement values, states | Static or slowly changing descriptors |

#### Variable Attributes That Define Semantics

| Attribute | Role |
| --- | --- |
| `DataType` | NodeId of the DataType (Double, String, a structure, an enumeration) |
| `ValueRank` | Dimensionality: `-1` scalar, `0` one or more dimensions, `1` one-dimensional array, `n` n-dimensional array, `-2` any, `-3` scalar or one-dimensional array |
| `ArrayDimensions` | Fixed array lengths (if known) |
| `AccessLevel` / `UserAccessLevel` | Bit mask: `CurrentRead`, `CurrentWrite`, `HistoryRead`, `HistoryWrite`, and others |
| `MinimumSamplingInterval` | Fastest sampling the server can support (milliseconds, `0` means as fast as possible) |
| `Historizing` | Whether the server collects history for the node |

#### Data Access Variable Types (Part 8)

Part 8 standardizes how analog and discrete values describe themselves:

| VariableType | Content |
| --- | --- |
| `AnalogItemType` | Mandatory `EURange`, optional `InstrumentRange`, `EngineeringUnits`, `Definition`, `ValuePrecision` |
| `DiscreteItemType` family | `TwoStateDiscreteType` (`TrueState`, `FalseState`), `MultiStateDiscreteType` (`EnumStrings`), `MultiStateValueDiscreteType` (`EnumValues`) |
| `ArrayItemType` family | `YArrayItemType`, `XYArrayItemType`, `ImageItemType`, `CubeItemType`, `NDimensionArrayItemType` |
| `MultiStateDiscreteType` | Value is an index into `EnumStrings` |

`EngineeringUnits` is an `EUInformation` structure with `NamespaceUri`, `UnitId` and display and description text. Units commonly reference UNECE Recommendation 20 codes (namespace `http://www.opcfoundation.org/UA/units/un/cefact`). `EURange` is a `Range` structure with `Low` and `High`, which gives the engineering range for scaling, plotting and validation.

#### Data Types

| Category | Examples |
| --- | --- |
| Built-in | Boolean, SByte, Byte, Int16, UInt16, Int32, UInt32, Int64, UInt64, Float, Double, String, DateTime, Guid, ByteString, XmlElement, NodeId, ExpandedNodeId, StatusCode, QualifiedName, LocalizedText, ExtensionObject, DataValue, Variant, DiagnosticInfo |
| Abstract hierarchy | `Number` (with `Integer`, `UInteger`, `Float`, `Double`, `Decimal`), `Enumeration`, `Structure`, `BaseDataType` |
| Enumeration | Named integer values, defined with `EnumStrings` or `EnumValues` (a `DataTypeDefinition` in newer models) |
| Structure | Ordered named fields, optionally optional fields or union (`Union`) |
| OptionSet | Bit-mask options, a subtype of an unsigned integer with `OptionSetValues` |

`DataTypeDefinition` (OPC UA 1.04 and later) embeds the structure or enumeration definition directly in the DataType node, which lets a client decode custom structures without a separate DataTypeDictionary. Older servers use `DataTypeDictionary` nodes (binary schema) with `DataTypeEncoding` objects, and clients may need to handle both [Unverified: support varies by client and stack version].

Custom structured types have a cost: clients need the definition to decode them, and some generic clients display them poorly. Use them for genuinely composite values (a recipe record, a position vector) and prefer separate Variables for independent measurements.

### Types and Instances

#### ObjectTypes and Inheritance

An **ObjectType** declares the components (Variables, Methods, child Objects, Properties) that every instance carries. `BaseObjectType` is the root. Subtyping through `HasSubtype` adds or refines components.

- Rules: A subtype inherits all members of its supertype and can add members. It may refine an inherited member by redeclaring it with the same BrowseName, for example narrowing a data type to a subtype or changing a Variable's type definition to a subtype.
- A subtype must be **substitutable**: any client that handles the supertype should handle the subtype.
- `IsAbstract = true` prevents direct instantiation. Abstract types serve as base types and as filters (a client can look for all instances of any subtype of an abstract type).

```mermaid
classDiagram
    class BaseObjectType
    class TopologyElementType
    class ComponentType {
        +Property Manufacturer
        +Property SerialNumber
        +Property DeviceRevision
    }
    class MotorType {
        +Variable ActualSpeed : Double
        +Variable BearingTemp : Double
        +Property RatedPower : Double
        +Method Start()
        +Method Stop()
    }
    class AcmeServoMotorType {
        +Variable SetpointSpeed : Double
        +Method SetSpeed(rpm Double)
    }
    BaseObjectType <|-- TopologyElementType : HasSubtype
    TopologyElementType <|-- ComponentType : HasSubtype
    ComponentType <|-- MotorType : HasSubtype
    MotorType <|-- AcmeServoMotorType : HasSubtype
```

The hierarchy above is illustrative. `MotorType` is a hypothetical vendor or domain type, and in practice such types derive from a standardized base like those in the Devices (DI) or Machinery companion specifications.

#### Instance Declarations and Modelling Rules

Components declared on a type are called **InstanceDeclarations**, each carrying a **ModellingRule** via `HasModellingRule`:

| ModellingRule | Meaning |
| --- | --- |
| `Mandatory` | Every instance of the type must have this component |
| `Optional` | An instance may have it |
| `MandatoryPlaceholder` | One or more instances with any BrowseName may appear (the declaration's name is a placeholder) |
| `OptionalPlaceholder` | Zero or more instances with any BrowseName may appear |
| `ExposesItsArray` | The array Variable's elements are exposed as individual Variables (used with specific array modelling) |

A server creating an Object of a type must instantiate the mandatory components with matching BrowseNames, types and references. Clients locate components of an instance by **browse path** from the instance (`TranslateBrowsePathsToNodeIds`), using the BrowseNames defined in the type. This is how a client uses a type definition to find `ActualSpeed` on any `MotorType` instance without knowing its NodeId in advance.

#### Interfaces and AddIns

OPC UA 1.04 introduced **Interfaces** (`InterfaceType`, `HasInterface`), which permit an ObjectType to implement several behaviors without multiple inheritance, similar to interfaces in object-oriented languages. Companion specifications use interfaces for cross-cutting capabilities such as identification (`IVendorNameplateType`, `ITagNameplateType`). **AddIns** (`HasAddIn`) attach a reusable component (for example a software-update object) to an instance under a standardized BrowseName, and the type definition is declared in the companion specification.

#### VariableTypes

A VariableType defines the data type, value rank, and the Property or component children for Variables. Examples are `BaseVariableType` (root), `BaseDataVariableType`, `PropertyType`, and the Data Access types above. A custom VariableType is justified when a value always carries the same companion metadata (for example, a measurement with a quality classification and a calibration date).

#### Events and EventTypes

Events are modeled as instances of **EventTypes** (subtypes of `BaseEventType`). Events are not nodes in the Address Space but transient notifications. Event types are nodes under `Types/EventTypes`, and an Object with `EventNotifier` set can emit them. Standard event types include `AuditEventType`, `SystemEventType`, `ConditionType` (Alarms and Conditions, Part 9) and `ProgressEventType`. Custom events add fields (for example, a `BatchId`), and clients select the fields they need through an `EventFilter` with `SimpleAttributeOperand` select clauses.

### Methods

A **Method** node describes a callable function. Its signature is stored as two Property Variables, `InputArguments` and `OutputArguments`, each an array of `Argument` structures (name, data type, value rank, description). A client invokes it with the `Call` service, passing the `ObjectId` that owns the method, the `MethodId`, and the input values. Methods are invoked on an instance, and the same MethodId declared on the type is mapped to the instance's method.

Design guidance:

- Use Methods for **actions** (Start, Stop, Reset, LoadRecipe) and Variables for **state** (the resulting status).
- Make methods safe for concurrent clients. Define behavior for invocation in invalid states, and return a meaningful `StatusCode` and, where useful, `InputArgumentResults`.
- Control access with `UserExecutable` and role permissions. Treat methods that move equipment as safety-relevant and enforce validation on the server side.
- Avoid long-running blocking calls. Prefer the Programs model (Part 10) or a state machine with progress reporting for operations that take time.

### State Machines

OPC UA models state machines through `StateMachineType` (Part 5) and its subtypes. A `FiniteStateMachineType` has a `CurrentState` Variable (type `StateVariableType`), optionally `LastTransition`, and State, Transition and related reference structure (`FromState`, `ToState`, `HasCause`, `HasEffect`). `ProgramStateMachineType` (Part 10) and `ConditionType` (alarms) build on this. Many companion specifications define their machine state models this way (for example, PackML-aligned state models in packaging). Using standard state machine types lets a generic client discover the state names and transitions from the model.

### Namespace and Model Design

#### Structure of a Model

An information model typically consists of:

| Element | Content |
| --- | --- |
| Namespace URI | Globally unique identifier of the model (for example `http://acme.example/Filler/`), with a version and publication date |
| Imports (required models) | The namespaces the model depends on (OPC UA base, DI, Machinery, and others) |
| Types | ObjectTypes, VariableTypes, DataTypes, ReferenceTypes, EventTypes |
| Instance declarations | Components and their modelling rules |
| Optional example or default instances | Entry points used by vendors |
| Documentation | Specification text with the semantics that cannot be expressed in the graph |

#### Design Principles

1. **Reuse before inventing.** Check the OPC Foundation's published companion specifications and subtype the closest standard type. Reuse improves tool support and cross-vendor compatibility.
2. **Model what a client needs to know**, not the internal software structure of a device. Expose a stable external view.
3. **Separate type from instance.** Put structure and semantics in types and keep instances thin.
4. **Use Properties for metadata, Variables for process data**, as above.
5. **Define engineering units and ranges** with `EngineeringUnits` and `EURange` for all analog values.
6. **Choose BrowseNames deliberately.** They are contractual. Use the namespace of the defining model in the BrowseName's namespace index so names do not collide.
7. **Keep hierarchies shallow and navigable.** Group with `Organizes` and `HasComponent`, avoiding deep nesting that complicates browse paths.
8. **Plan for evolution.** Add optional members in new versions, and do not remove or change the meaning of existing ones within a major version. Version the model via namespace `Version` and `PublicationDate` metadata and, for incompatible changes, a new namespace URI.
9. **Document semantics** that the graph cannot carry (state-transition rules, units conventions, behavior in fault states).
10. **Avoid duplicating the same data** at several nodes without a clear reason, and if aliasing is needed use references so there is one source of truth.

#### Alignment with Domain Standards

| Source | Role in modeling |
| --- | --- |
| OPC UA for Devices (DI, Part 100) | Base model for devices, with `DeviceType`, `ComponentType`, `TopologyElementType`, parameter sets and identification |
| OPC UA for Machinery | Machine identification, state, and monitoring building blocks used by many vertical models |
| Vertical companion specifications | Robotics, machine tools (UMATI), PackML, injection molding, plastics and rubber machinery, and others |
| Identification interfaces | Nameplate types (manufacturer, product code, serial number, hardware and software revision) |
| ECLASS, IEC CDD, UNECE Rec. 20 | Semantic identifiers for properties, and unit codes |
| Asset Administration Shell | A mapping of AAS submodels to OPC UA information models exists and connects to the digital twin concept (IEC 63278) |
| AutomationML, PLCopen XML | Engineering data exchange, with defined mappings in some companion specifications |

Support for each companion specification differs among products, and the versions of the specifications also change, so check which version a server implements.

### NodeSet2 XML

Information models are exchanged as **NodeSet2** XML files (schema `UANodeSet.xsd`). A server loads them to populate its Address Space, and tools generate them from a model design.

**Example** (abbreviated NodeSet2 fragment defining a type, a mandatory Variable and a Method):

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd"
           xmlns:uax="http://opcfoundation.org/UA/2008/02/Types.xsd">
  <NamespaceUris>
    <Uri>http://acme.example/Filler/</Uri>
  </NamespaceUris>
  <Models>
    <Model ModelUri="http://acme.example/Filler/" Version="1.0.0"
           PublicationDate="2026-10-01T00:00:00Z">
      <RequiredModel ModelUri="http://opcfoundation.org/UA/"
                     Version="1.05.03" PublicationDate="2023-12-15T00:00:00Z"/>
    </Model>
  </Models>
  <Aliases>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasModellingRule">i=37</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
  </Aliases>

  <UAObjectType NodeId="ns=1;i=1000" BrowseName="1:MotorType">
    <DisplayName>MotorType</DisplayName>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
    </References>
  </UAObjectType>

  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:BearingTemp"
              ParentNodeId="ns=1;i=1000" DataType="Double" ValueRank="-1"
              AccessLevel="1" UserAccessLevel="1">
    <DisplayName>BearingTemp</DisplayName>
    <References>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>

  <UAMethod NodeId="ns=1;i=7001" BrowseName="1:Start" ParentNodeId="ns=1;i=1000">
    <DisplayName>Start</DisplayName>
    <References>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAMethod>
</UANodeSet>
```

Notes on the fragment:

- `i=58` is `BaseObjectType`, `i=63` is `BaseDataVariableType`, `i=78` is the `Mandatory` modelling rule.
- Inside a NodeSet, `ns=1` refers to the first namespace listed in `NamespaceUris` (the model's own), and the server maps it to its real index at import. The `1:` prefix in `BrowseName` has the same local meaning.
- The RequiredModel `Version` and `PublicationDate` values are examples only. Use the actual version and date from the base model your tooling targets.
- A real NodeSet also defines `InputArguments` and `OutputArguments` for the method, the `EngineeringUnits` and `EURange` Properties for analog variables, and further nodes as needed.

**Tools** commonly used to design and validate models include the OPC Foundation's UA ModelCompiler (generates NodeSet2 and code from a model design XML), the OPC Foundation's NodeSet validator and the Compliance Test Tool, and commercial or open-source modelers (for example, Unified Automation UaModeler, Siemens SiOME, and the open-source node-set loaders in open62541 and Eclipse Milo). Tool features and supported specification versions differ.

### Browsing and Navigation at Runtime

| Service | Purpose |
| --- | --- |
| `Browse` / `BrowseNext` | List the references (and target nodes) of a node, filtered by reference type, direction and NodeClass |
| `TranslateBrowsePathsToNodeIds` | Resolve a relative browse path (a chain of BrowseNames and reference types) to NodeIds |
| `RegisterNodes` / `UnregisterNodes` | Hint to the server that nodes will be accessed often, enabling optimization |
| `Read` / `Write` | Access attributes (Value, DataType, EngineeringUnits via Properties, and others) |
| `Call` | Invoke methods |
| `NodeManagement` services (`AddNodes`, `DeleteNodes`, `AddReferences`, `DeleteReferences`) | Modify the Address Space (rarely enabled on production servers) |
| `QueryFirst` / `QueryNext` | Query the Address Space with filters (rarely implemented) |

**Typical client algorithm to find a component through the type definition:**

1. Connect, then read `NamespaceArray` to map namespace URIs to indices.
2. Browse from `Objects` for Objects whose `HasTypeDefinition` is the target type (or a subtype of it).
3. For each instance, call `TranslateBrowsePathsToNodeIds` with the browse path of the needed component (for example `/1:BearingTemp`).
4. Create monitored items on the resulting NodeIds.
5. Cache NodeIds, and revalidate when the server reports a change in the model (see below).

**Example** (Python, `asyncua`, finding all instances of a type and reading a component; library API differs by version):

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://plc-gw.plant.example:4840"
MODEL_URI = "http://acme.example/Filler/"

async def main():
    async with Client(URL) as client:
        idx = await client.get_namespace_index(MODEL_URI)

        # Locate the type by browse name below the standard ObjectTypes folder
        base = client.get_node(ua.ObjectIds.BaseObjectType)
        motor_type = await base.get_child([f"{idx}:MotorType"])

        # Walk instances referenced from the Objects folder
        objects = client.nodes.objects
        for child in await objects.get_children():
            type_def = await child.read_type_definition()
            if type_def == motor_type.nodeid:
                name = await child.read_browse_name()
                temp = await child.get_child(f"{idx}:BearingTemp")
                print(name.Name, await temp.read_value())

asyncio.run(main())
```

#### Change Notification

The server signals structural change through a `GeneralModelChangeEventType` event on the `Server` object, and an optional `ModelChangeEvent` verbosity (`SemanticChangeEvent` when the semantics of a Variable change, for example EURange). The `Server.ServerStatus` and `NamespaceArray` can change when models are added. Clients that cache browse results should subscribe to these events or revalidate on reconnect, though not every server emits them.

### Views, Aggregation and Aliases

- **Views** present a subset of the Address Space for a purpose (for example, only the nodes relevant for a maintenance technician). They are optional, and client support varies.
- **Aggregating servers** combine the address spaces of several underlying servers into one, mapping namespaces and re-exposing nodes. Plant-wide hubs and edge gateways commonly do this. The aggregator must preserve semantics (types, references, namespace URIs) and must manage NodeId translation and subscription fan-out.
- **Aliases** (the `Aliases` node and `FindAlias` mechanisms in newer specifications) give short names to NodeIds for convenience. Support in clients is limited.

### Server Implementation Considerations

| Concern | Guidance |
| --- | --- |
| Static versus dynamic address space | Static models load from a NodeSet at start. Dynamic parts (instances that appear as devices are discovered) require node management in the server application and clear `ModelChangeEvent` behavior. |
| Memory footprint | Large address spaces (many thousands of nodes) need memory budgeting on embedded servers. Constrained devices use Embedded profiles with reduced node counts and services. |
| Node and namespace management | Keep a stable mapping between the NodeSet and the internal data. Use stable NodeIds so clients configured against them continue to work after firmware updates. |
| Value source | A Variable's value comes from a data source callback, a cache refreshed at a defined rate, or the controller's memory, and the choice affects timestamps and quality. Report `SourceTimestamp` from the real acquisition time when available. |
| Access control | Apply `AccessLevel`, `UserAccessLevel`, role permissions and user-token-based authorization to the Address Space, and do not expose write access beyond what the use case needs. |
| Large browse results | Support continuation points in `Browse` and limit the number of references returned per call. |
| Historizing | If `Historizing` is true, the server must retain history in line with the Historical Access service set (Part 11) and declare the supported aggregates. |
| Conformance | Declare the supported Profiles and Facets, and run the Compliance Test Tool before release. |

### Design Methodology

1. **Gather requirements.** Identify the consumers (SCADA, MES, analytics, cloud), the use cases (monitoring, control, diagnostics, asset management) and the data each needs.
2. **Survey existing standards.** Look for a companion specification for the domain and check the OPC Foundation's published models. List the standard types to reuse and the gaps.
3. **Define the model scope and namespace.** Choose the namespace URI, versioning policy and dependencies.
4. **Model the types.** Create ObjectTypes with mandatory and optional components, Properties, Methods, state machines and events. Choose data types and units.
5. **Define instances and entry points.** Decide how a client finds the top-level objects (for example, a standard machine-identification entry point in the Machinery model, or a defined folder under Objects).
6. **Produce the NodeSet2 and documentation.** Generate with a modeling tool, and write the semantic rules that the graph cannot express.
7. **Validate.** Check against the schema and tool validators, test import in at least two stacks, and run client interoperability tests with generic clients such as a UA browser and with the target applications.
8. **Implement and test the server.** Map the model to device data, confirm timestamps and quality, test modelling-rule conformance, and test with the Compliance Test Tool.
9. **Govern changes.** Manage versions, keep a changelog, and apply compatibility rules when evolving the model.

```mermaid
flowchart TD
    A["Requirements: consumers, use cases, data needs"] --> B{"Companion specification exists for the domain?"}
    B -- "Yes" --> C["Import standard model, subtype or extend it"]
    B -- "No" --> D["Design new types, reuse base types from DI and Part 5/8"]
    C --> E["Define namespace URI, version, dependencies"]
    D --> E
    E --> F["Model ObjectTypes, VariableTypes, DataTypes, Methods, Events, State machines"]
    F --> G["Add engineering units, EURange, modelling rules, documentation"]
    G --> H["Generate NodeSet2 XML"]
    H --> I["Validate: schema, tools, generic clients, Compliance Test Tool"]
    I --> J{"Interoperable and complete?"}
    J -- "No" --> F
    J -- "Yes" --> K["Implement server mapping, publish model, version and govern"]
```

### Worked Example: Modeling a Filler Machine

Requirements: expose a bottle filler with identification, a state machine, a few process values with units, a recipe method and a fault event.

#### Type Design

| Element | Design choice |
| --- | --- |
| `FillerType` (ObjectType) | Subtype of a standard machine or component type from a companion specification, if available, otherwise `BaseObjectType` |
| Identification | Use a standard nameplate interface with Manufacturer, ProductCode, SerialNumber, SoftwareRevision |
| `Status` (state machine) | `FillerStateMachineType`, a subtype of `FiniteStateMachineType` with states Idle, Starting, Execute, Held, Aborted |
| `FillLevel` | `AnalogItemType` Double, with `EURange` 0–1000 and `EngineeringUnits` millilitre (UNECE code `MLT`) |
| `ProductCount` | `UInt32` Variable, with `HasComponent` and monitored by clients |
| `LoadRecipe(recipeId String)` | Method, outputs a StatusCode and message |
| `FillerFaultEventType` | Subtype of `BaseEventType` or an alarm condition type, with `FaultCode` and `Station` fields |

#### Type Hierarchy

```mermaid
classDiagram
    class BaseObjectType
    class FillerType {
        +Property Manufacturer : String
        +Property SerialNumber : String
        +Object Status : FillerStateMachineType
        +Variable FillLevel : AnalogItemType
        +Variable ProductCount : UInt32
        +Method LoadRecipe(recipeId String)
    }
    class FiniteStateMachineType
    class FillerStateMachineType {
        +Variable CurrentState
        +State Idle
        +State Execute
        +State Held
    }
    class BaseEventType
    class FillerFaultEventType {
        +Field FaultCode : UInt32
        +Field Station : String
    }
    BaseObjectType <|-- FillerType : HasSubtype
    FiniteStateMachineType <|-- FillerStateMachineType : HasSubtype
    BaseEventType <|-- FillerFaultEventType : HasSubtype
    FillerType --> FillerStateMachineType : HasComponent
```

#### Server Sketch in Python (`asyncua`)

```python
import asyncio
from asyncua import Server, ua

async def load_recipe(parent, recipe_id):
    # Validate server-side: unknown recipes must be rejected
    if not recipe_id.startswith("R-"):
        return [ua.Variant(ua.StatusCode(ua.StatusCodes.BadInvalidArgument), ua.VariantType.StatusCode)]
    return [ua.Variant(ua.StatusCode(ua.StatusCodes.Good), ua.VariantType.StatusCode)]

async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/acme/")
    idx = await server.register_namespace("http://acme.example/Filler/")

    # Define the type
    base = server.nodes.base_object_type
    filler_type = await base.add_object_type(idx, "FillerType")

    # Mandatory members on the type (modelling rule Mandatory)
    for name, init in (("Manufacturer", "Acme"), ("SerialNumber", "")):
        prop = await filler_type.add_property(idx, name, init)
        await prop.set_modelling_rule(True)
    prod = await filler_type.add_variable(idx, "ProductCount", ua.UInt32(0))
    await prod.set_modelling_rule(True)
    level = await filler_type.add_analog_item(idx, "FillLevel", 0.0,
                                              ua.Range(0.0, 1000.0))
    await level.set_modelling_rule(True)

    # Instantiate
    filler = await server.nodes.objects.add_object(idx, "Filler01", filler_type)

    async with server:
        while True:
            await asyncio.sleep(1)

asyncio.run(main())
# API names (add_analog_item, set_modelling_rule, instantiation helpers) vary by asyncua version.
```

The sketch omits security configuration, the state machine, the event type, the method registration and engineering units. A production server also needs certificate handling and user authentication.

### Semantic Identification and Interoperability

OPC UA identifies meaning through several layers, and robust clients rely on them in order of strength:

| Layer | Mechanism | Reliability |
| --- | --- | --- |
| Type definition | `HasTypeDefinition` of an Object or Variable to a known standard type | Strongest, since the type's specification defines the semantics |
| BrowseName with namespace | Qualified name defined in a model | Strong, stable and contractual |
| Reference types | Relationship semantics (`HasComponent` versus `HasProperty`, custom references) | Strong for standard types |
| Units and ranges | `EUInformation`, `Range` | Strong for physical quantities |
| Semantic references | Properties or attributes pointing to external dictionaries (ECLASS, IEC CDD) | Depends on model and server |
| DisplayName and Description | Human text | Weak, localizable and changeable |

A generic client such as an analytics pipeline should map from **type and BrowseName** (and, where present, dictionary identifiers) to its internal schema, never from DisplayName or the position in the tree.

### Security and Information Models

The Address Space is also a security surface:

- Do not expose more nodes than necessary. Browse access leaks structure, and a model can reveal asset inventory and process details.
- Apply **role-based permissions** (`RolePermissions`) so that anonymous or low-privilege sessions see only what they need. Support depends on the stack.
- Treat writable Variables and Methods that change process state as control interfaces, and protect them with `SignAndEncrypt`, user authentication and authorization checks. Validate input ranges server-side regardless of the model's declared range.
- **Auditing:** enable standard audit events for session creation, certificate handling and node changes, and forward them to monitoring.
- NodeSet2 files imported from external sources are code-like inputs. Obtain them from trusted publishers, verify integrity and review them before loading into a production server.
- Model-level metadata (for example, firmware versions in nameplate Properties) is valuable for asset inventory and vulnerability management, and the same data is useful to an attacker, so restrict it with the same permission mechanisms.

### Common Pitfalls

1. Exposing a flat folder of Variables with string names, which recreates a Classic OPC tag list and discards the benefits of types and references.
2. Using `HasComponent` and `HasProperty` interchangeably, which changes client behavior and breaks tools that rely on the distinction.
3. Hard-coding NamespaceIndex values in clients instead of resolving namespace URIs at runtime.
4. Changing BrowseNames, NodeIds or the meaning of members in a released model without a new version or namespace.
5. Omitting `EngineeringUnits` and `EURange` on analog values, so consumers must guess scaling and units.
6. Redefining standard types in a private namespace instead of subtyping the companion specification type.
7. Creating a custom structured DataType for values that clients treat independently, hindering generic clients.
8. Choosing deep or irregular hierarchies that make browse paths long and fragile.
9. Declaring Mandatory components that the device cannot supply, so servers fill them with dummy values.
10. Using DisplayName for logic, and then failing when the name is localized or changed.
11. Not setting `AccessLevel` and `UserAccessLevel` correctly, so read-only data is writable or the reverse.
12. Providing wrong or missing `SourceTimestamp` values, which breaks latency analysis and historians.
13. Assuming a server that claims a companion specification implements every optional element, instead of verifying support.
14. Importing an untrusted NodeSet2 file into a production server without review.
15. Failing to emit or handle model change events, leaving client caches stale after a model update.
16. Placing alarm and event semantics in plain Variables (booleans) instead of using Alarms and Conditions event types, which loses acknowledgment, severity and state semantics.

### Maturity Roadmap

| Stage | Capabilities | Typical outcome |
| --- | --- | --- |
| 0. Tag list | Flat Variables with naming conventions | Connectivity only |
| 1. Structured objects | Objects with components and Properties, engineering units | Browsable, self-documenting devices |
| 2. Typed model | Custom ObjectTypes with modelling rules and a NodeSet2 | Reusable, validated structure |
| 3. Standards-aligned | Subtypes of DI, Machinery or domain companion specifications, standard nameplate and state machines | Cross-vendor interoperability |
| 4. Governed and versioned | Model lifecycle, change control, conformance and interoperability testing | Stable contracts for clients |
| 5. Federated and semantic | Aggregation across sites, dictionary and AAS mapping, plant-wide unified model | Plant and enterprise-level semantic integration |

### Standards and References

- IEC 62541 / OPC UA specification: Part 3 (Address Space Model), Part 4 (Services), Part 5 (Information Model), Part 6 (Mappings), Part 7 (Profiles), Part 8 (Data Access), Part 9 (Alarms and Conditions), Part 10 (Programs), Part 11 (Historical Access), Part 12 (Discovery and Global Services), Part 14 (PubSub), Part 100 (Devices)
- OPC Foundation companion specifications: Devices (DI), Machinery, Robotics, PackML, Machine Tools (UMATI), IEC 61131-3, AutomationML and others
- OPC Foundation `UANodeSet.xsd` schema, UA ModelCompiler, Compliance Test Tool and certification process
- UNECE Recommendation 20 (units of measure), ECLASS and IEC CDD (semantic identification)
- Asset Administration Shell specifications (Industrial Digital Twin Association, IEC 63278) and the OPC UA mapping
- RAMI 4.0 (DIN SPEC 91345) and IEC 62443 (security of the surrounding system)

**Conclusion**

OPC UA information modeling turns a device's data into a typed, navigable graph in which structure, behavior and meaning are explicit. The Address Space meta model (eight NodeClasses, typed references, NodeIds partitioned by namespace) is the foundation. Types, instance declarations and modelling rules define what every instance must expose. Properties, engineering units, state machines, methods and events carry the semantics that a flat tag list cannot. Companion specifications standardize these models by domain, and NodeSet2 XML distributes them. Good modeling reuses standard types, treats BrowseNames and NodeIds as long-lived contracts, resolves namespaces by URI at runtime, protects the Address Space with the same security discipline as any control interface, and is validated for interoperability before release. Capabilities such as role permissions, interfaces, DataTypeDefinition and companion specification versions differ across stacks and products, so verify them against vendor documentation and conformance results.

**Related Topics**

- OPC UA companion specifications: Devices (DI), Machinery, Robotics, PackML, Machine Tools
- NodeSet2 authoring with UA ModelCompiler and graphical modeling tools
- OPC UA Alarms and Conditions (Part 9) and event modeling
- OPC UA Historical Access and aggregates (Parts 11 and 13)
- OPC UA PubSub DataSets and mapping of the Address Space to published data
- Aggregating servers and plant-wide address space design
- Asset Administration Shell and OPC UA information model mapping
- Semantic identification with ECLASS, IEC CDD and UNECE units
- OPC UA role-based access control and Address Space security
- OPC UA conformance profiles, facets and Compliance Test Tool
- OPC UA FX and controller-to-controller information models
- Model versioning, evolution and governance practices
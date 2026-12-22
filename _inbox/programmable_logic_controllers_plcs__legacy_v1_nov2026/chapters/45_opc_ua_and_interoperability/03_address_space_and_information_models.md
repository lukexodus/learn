## Address Space and Information Models


### Overview

The **Address Space** is the set of nodes that an OPC UA server makes available to clients. It is a graph in which every entity, whether a device, a variable, a callable function, a data type, or a relationship type, is represented as a **Node**, and nodes are linked by typed, directed **References**. A client that connects to an unfamiliar server can **browse** this graph at runtime and discover what the server offers, without a vendor-specific tag list.

An **Information Model** is a structured, named collection of type definitions, node instances, and rules that describes what a particular kind of thing is: for example a motor, a PLC, a machine-vision system, or a packaging line. An information model gives data **semantic meaning**. A raw register value of 1500 says nothing by itself, while a variable of type `AnalogItemType` with `EngineeringUnits` of revolutions per minute and an `EURange` of 0 to 3000 says what the value is, how it is scaled, and what range it normally covers.

Where OPC Classic exposed flat or loosely hierarchical item lists with vendor-defined names, OPC UA lets a server publish **typed, structured, self-describing objects**. This is the main reason OPC UA enables interoperability beyond simple data transport.

**Key Points**

- The Address Space is a **graph**, not only a tree: hierarchical references form the primary structure, and non-hierarchical references add cross-links.
- Every node has exactly one **NodeClass** (eight exist) and a set of **attributes** that depend on the class.
- **Types** (ObjectTypes, VariableTypes, DataTypes, ReferenceTypes) define structure, and **instances** (Objects, Variables, Methods) populate the model. Subtyping allows extension without breaking clients that know only the base type.
- Nodes are identified by a **NodeId** containing a namespace index. Namespace indices are **session- and server-specific**, so clients must resolve them from namespace URIs.
- **Companion specifications** are standardized information models for domains and device classes. Following them gives cross-vendor semantic interoperability.
- Good PLC modeling publishes structured objects with units, ranges, methods, and events, and avoids a flat dump of tags.
- Which nodes, types, and features a server supports varies by product, so verify them against the product's documentation and conformance statement.

### The Address Space Structure

```mermaid
flowchart TD
    Root[Root] --> Objects[Objects]
    Root --> Types[Types]
    Root --> Views[Views]
    Objects --> ServerObj[Server]
    Objects --> DeviceSet[DeviceSet]
    DeviceSet --> PLC1[PLC1: Object of PLCType]
    PLC1 --> Pump1[Pump1: Object of PumpType]
    Pump1 --> Speed[Speed: AnalogItemType variable]
    Pump1 --> Running[Running: TwoStateDiscreteType variable]
    Pump1 --> StartM[Start: Method]
    Types --> ObjectTypes[ObjectTypes]
    Types --> VariableTypes[VariableTypes]
    Types --> DataTypes[DataTypes]
    Types --> ReferenceTypes[ReferenceTypes]
    ObjectTypes --> PumpType[PumpType]
    Pump1 -. HasTypeDefinition .-> PumpType
```

Standard entry points exist in every server, with well-known NodeIds in namespace 0:

| Standard node | Content |
| --- | --- |
| **Root** | The top of the hierarchy |
| **Objects** | Instances: the server object and the application's objects |
| **Types** | All type definitions (ObjectTypes, VariableTypes, DataTypes, ReferenceTypes, EventTypes) |
| **Views** | Optional predefined subsets of the Address Space |
| **Server** (under Objects) | Server status, capabilities, namespace array, diagnostics, and server-level events |

Clients usually begin by browsing from the `Objects` folder, or from a known node, and follow references to the data they need.

### Node Classes

The core specification defines eight NodeClasses. Every node is an instance of exactly one.

| NodeClass | Role | Typical example |
| --- | --- | --- |
| **Object** | Represents an entity and groups variables, methods, and other objects | A pump, a conveyor, a PLC |
| **Variable** | Holds a value that can be read, written, subscribed to, and historized | Speed, temperature, a counter |
| **Method** | A callable function with input and output arguments | `Start`, `LoadRecipe`, `Reset` |
| **ObjectType** | A template defining the structure of a kind of object | `PumpType` |
| **VariableType** | A template defining a kind of variable, including its data type and substructure | `AnalogItemType` |
| **ReferenceType** | Defines a kind of relationship between nodes | `HasComponent` |
| **DataType** | Defines a data type, such as a structure or enumeration | `Double`, a UDT mapped to a structure |
| **View** | A defined subset of nodes presented to a client | A "Maintenance" view |

### Attributes

**Attributes** are the properties the server holds for each node. Which attributes apply depends on the NodeClass. Attributes are not nodes themselves, and they are accessed with the `Read`, `Write`, and `HistoryRead` services by naming the attribute.

| Attribute | Applies to | Meaning |
| --- | --- | --- |
| **NodeId** | All | Unique identifier of the node within the server |
| **NodeClass** | All | The class of the node |
| **BrowseName** | All | A non-localized name (with namespace index) used in browse paths |
| **DisplayName** | All | A localized name for user interfaces |
| **Description** | All (optional) | A localized description |
| **WriteMask / UserWriteMask** | All (optional) | Which attributes may be written, globally and for the current user |
| **Value** | Variable | The current value |
| **DataType** | Variable, VariableType | NodeId of the data type |
| **ValueRank** | Variable, VariableType | Scalar, one-dimensional array, multi-dimensional array, or any |
| **ArrayDimensions** | Variable | Length of each dimension for arrays |
| **AccessLevel / UserAccessLevel** | Variable | Read, write, history read, history write permissions, globally and for the current user |
| **MinimumSamplingInterval** | Variable | Fastest rate at which the server can sample the value |
| **Historizing** | Variable | Whether history is being collected |
| **EventNotifier** | Object, View | Whether the node can report events or provide history of events |
| **Executable / UserExecutable** | Method | Whether the method can be called, globally and by the current user |
| **IsAbstract** | Types | Whether the type can be instantiated directly |
| **InverseName / Symmetric** | ReferenceType | Properties of the relationship |
| **ContainsNoLoops** | View | Whether the view contains cycles |

#### Browse Name versus Display Name

The **BrowseName** is a `QualifiedName`, a namespace index plus a text. It is the stable name that identifies a node in a **browse path**, and it is not localized. The **DisplayName** is a `LocalizedText` meant for presentation, so it may vary by language. Applications should rely on BrowseName and NodeId for logic, and on DisplayName only for display.

### NodeIds and Namespaces

A **NodeId** is composed of a **namespace index** and an **identifier**.

| Identifier type | Notation example | Typical use |
| --- | --- | --- |
| **Numeric** | `ns=2;i=1001` | Standard nodes and generated nodes |
| **String** | `ns=2;s=Plant.Pump1.Speed` | PLC servers that mirror tag paths |
| **GUID** | `ns=2;g=09087e75-8e5e-499b-954f-f2a9603db28a` | Globally unique identifiers |
| **Opaque (ByteString)** | `ns=2;b=M/RbKBsRVkePCePcx24oRA==` | Vendor-defined binary identifiers |

The **namespace index** points into the server's **NamespaceArray**, a list of namespace URIs available in the `Server` object. Index 0 always refers to the OPC UA standard namespace (`http://opcfoundation.org/UA/`), and index 1 is the server's own application namespace. Other indices are assigned by the server.

```plaintext
NamespaceArray (example, read from the Server object):
    [0]  http://opcfoundation.org/UA/
    [1]  urn:PLC1:OpcUaServer
    [2]  http://opcfoundation.org/UA/DI/
    [3]  http://opcfoundation.org/UA/PLCopen/
    [4]  urn:vendor:plant
```

**Namespace indices can differ between servers and can change after a server restart or reconfiguration.** A client must store the **namespace URI** with the identifier and look up the current index in the NamespaceArray at the start of each session. Storing `ns=4;s=Plant.Pump1.Speed` as a permanent configuration is a common source of failures after a server update.

An **ExpandedNodeId** carries the namespace URI explicitly (and optionally a server index), which makes it portable across servers and sessions.

### References

A **Reference** is a directed, typed link from a source node to a target node. Its **ReferenceType** defines the meaning. References are not nodes with attributes of their own, and they exist as part of the source node's definition.

```mermaid
flowchart LR
    Pump1[Pump1: Object] -- HasTypeDefinition --> PumpType[PumpType: ObjectType]
    Pump1 -- HasComponent --> Speed[Speed: Variable]
    Pump1 -- HasComponent --> StartM[Start: Method]
    Speed -- HasProperty --> EU[EngineeringUnits: Property]
    Speed -- HasProperty --> Range[EURange: Property]
    Speed -- HasTypeDefinition --> AIT[AnalogItemType]
    PumpType -- HasSubtype --> BaseObj[BaseObjectType]
```

The reference types form a hierarchy of their own:

| ReferenceType | Category | Meaning |
| --- | --- | --- |
| **References** | Abstract root | Base of all reference types |
| **HierarchicalReferences** | Abstract | Base of references that form a tree-like hierarchy |
| **Organizes** | Hierarchical | Groups nodes, as folders do |
| **HasComponent** | Hierarchical (aggregation) | The target is a part of the source (a pump has a speed variable) |
| **HasProperty** | Hierarchical (aggregation) | The target is a static characteristic of the source |
| **HasSubtype** | Hierarchical | The source type is a supertype of the target type |
| **HasEventSource / HasNotifier** | Hierarchical | Event propagation paths |
| **NonHierarchicalReferences** | Abstract | Base of cross-links that do not form a hierarchy |
| **HasTypeDefinition** | Non-hierarchical | Links an instance to its type |
| **HasModellingRule** | Non-hierarchical | Marks a type member as mandatory, optional, and so on |
| **GeneratesEvent** | Non-hierarchical | An object or method can generate a given event type |
| **HasEncoding / HasDescription** | Non-hierarchical | Link data types to their encodings and descriptions |

Every reference has a forward and an inverse direction. When browsing, a client chooses the direction and may restrict results to a reference type and its subtypes.

**Properties versus components.**

- A **Property** is a variable with `HasProperty`, describing a static or rarely changing characteristic (units, range, serial number). Properties cannot have their own children.
- A **component** variable, linked with `HasComponent`, is a primary data element that can itself have properties and sub-components.

This distinction helps clients decide what to monitor continuously (components) and what to read once (properties).

### Types and Instances

OPC UA separates **type definitions** from **instances**. A type is a template that states which members an instance has. An instance is a concrete node that conforms to the type.

```plaintext
ObjectType: PumpType  (subtype of BaseObjectType)
    Components:
        Speed        : AnalogItemType (Double)     Modelling rule: Mandatory
        Running      : TwoStateDiscreteType        Modelling rule: Mandatory
        MotorCurrent : AnalogItemType (Double)     Modelling rule: Optional
        Start        : Method                      Modelling rule: Mandatory
        Stop         : Method                      Modelling rule: Mandatory

Instance: Pump1  (HasTypeDefinition -> PumpType)
    Speed, Running, MotorCurrent, Start, Stop
```

#### Modelling Rules

**Modelling rules** state how the members of a type must appear in instances.

| Rule | Meaning |
| --- | --- |
| **Mandatory** | Every instance must have this member |
| **Optional** | An instance may have this member |
| **MandatoryPlaceholder** | Every instance must have at least one member of this kind, with a name of the instance's choice |
| **OptionalPlaceholder** | An instance may have any number of members of this kind |
| **ExposesItsArray** | The member exposes the elements of an array as separate nodes |

Placeholders make it possible to model a variable number of similar children, such as "any number of sensor channels."

#### Subtyping and Extension

Types form hierarchies through `HasSubtype`. A subtype **inherits** the members of its supertype and can add members. A client that understands the supertype can interpret any instance of a subtype, using only the inherited members.

```plaintext
BaseObjectType
  └── PumpType                      (generic pump model)
        └── VendorXPumpType         (adds vendor-specific members: BearingTemperature, RunHours)
```

This is how a vendor extends a standard or companion model without breaking generic clients, which keep working with the base members and ignore the additions.

### Built-in Base Types in Namespace 0

The core specification supplies many ready-made types. Using them gives clients automatic knowledge of units, ranges, and state texts.

| Type | NodeClass | Provides |
| --- | --- | --- |
| **BaseObjectType** | ObjectType | Root of all object types |
| **FolderType** | ObjectType | Organizational grouping of nodes |
| **BaseVariableType** | VariableType | Root of all variable types |
| **PropertyType** | VariableType | Type of properties |
| **BaseDataVariableType** | VariableType | Root for data variables |
| **AnalogItemType** | VariableType | A numeric value with `EURange`, optional `EngineeringUnits` and `InstrumentRange` |
| **DataItemType** | VariableType | A value with `Definition` and `ValuePrecision` |
| **TwoStateDiscreteType** | VariableType | A Boolean with `TrueState` and `FalseState` texts |
| **MultiStateDiscreteType** | VariableType | An enumerated value with an array of descriptive strings |
| **MultiStateValueDiscreteType** | VariableType | An enumerated value with numeric values and descriptions |
| **ServerType** | ObjectType | The `Server` object, with status and capabilities |
| **BaseEventType** | ObjectType | Root of all event types |
| **AlarmConditionType** and subtypes | ObjectType | Stateful alarms with active, acknowledged, and confirmed states |

**Engineering units.** The `EngineeringUnits` property is an `EUInformation` structure that names the unit using a standard identifier (based on the UNECE unit codes), a display name, and a description. Clients display and convert values using this information instead of per-tag configuration.

**Example: an `AnalogItemType` variable**

| Component | Value |
| --- | --- |
| Value | 1480.0 |
| DataType | Double |
| EURange | Low = 0, High = 3000 |
| EngineeringUnits | revolution per minute |
| StatusCode | Good |

A generic client can draw a gauge from 0 to 3000 with the correct unit label without any configuration for this particular tag.

### Data Types

Data types describe the structure and encoding of values, and they are nodes in the Address Space (**DataType** nodes).

| Category | Description |
| --- | --- |
| **Built-in types** | `Boolean`, `SByte`, `Byte`, `Int16`, `UInt16`, `Int32`, `UInt32`, `Int64`, `UInt64`, `Float`, `Double`, `String`, `DateTime`, `Guid`, `ByteString`, `XmlElement`, `NodeId`, `ExpandedNodeId`, `StatusCode`, `QualifiedName`, `LocalizedText`, `ExtensionObject`, `DataValue`, `Variant`, `DiagnosticInfo` |
| **Simple (derived) types** | Subtypes of built-in types with added meaning, for example `Duration` (a `Double` in milliseconds) and `UtcTime` (a `DateTime`) |
| **Enumerations** | Named integer values, described by `EnumStrings` or `EnumValues` properties |
| **Structures** | Composite types with named fields, transported as `ExtensionObject` values |
| **Option sets** | Bit-field types where each bit has a defined meaning |
| **Unions** | A structure in which only one of several fields is present |

The value of a variable is delivered as a **DataValue**:

$$\text{DataValue} = (\text{Value},\ \text{StatusCode},\ \text{SourceTimestamp},\ \text{ServerTimestamp})$$

#### Structured Data Types

A **Structure** DataType node carries a **DataTypeDefinition** attribute that lists the fields, their names, and their data types. A client reads this definition and can decode values of the structure at run time, without compile-time knowledge of it. Alternatively, older mechanisms use **DataTypeDictionary** nodes carrying a binary schema (for example the OPC Binary schema).

PLC user-defined types (UDTs or structs) are commonly mapped to UA structures. Mapping considerations:

| Aspect | Consideration |
| --- | --- |
| **Field names and types** | Must map to UA built-in or defined types. PLC types without a UA equivalent (for example certain time or string formats) require conversion. |
| **Alignment and padding** | UA encodes fields according to the UA binary rules and not according to the PLC memory layout, so the server converts between them. |
| **Client support** | Not every client can decode structured types, particularly custom ones. Test with the clients that will consume the data. |
| **Versioning** | Adding or reordering fields changes the type. Use optional fields or a new type version, and keep compatibility rules in mind. |
| **Arrays of structures** | Support and performance vary, so check the server's limits. |

[Unverified] The degree of support for structured types and custom `DataTypeDefinition` handling differs across servers and client tools, and should be confirmed for the products used.

### Variables, Value Rank, and Arrays

| Attribute | Meaning | Example |
| --- | --- | --- |
| **ValueRank = -1** | Scalar | A single `Double` |
| **ValueRank = 1** | One-dimensional array | A `Float[10]` |
| **ValueRank = n > 1** | n-dimensional array | A 2-D matrix |
| **ValueRank = 0** | One or more dimensions | Unspecified array shape |
| **ValueRank = -2** | Scalar or array of any dimension | Flexible |
| **ValueRank = -3** | Scalar or one-dimensional array | Flexible |
| **ArrayDimensions** | Sizes per dimension | `[10]` for the array above |

Large arrays affect message size and the server's chunking limits, so avoid publishing very large arrays in frequently updated subscriptions.

### Methods and Events in the Model

**Methods** are nodes that clients invoke with the `Call` service. They describe their parameters with two properties:

- **InputArguments**: an array of `Argument` structures (name, data type, value rank, description).
- **OutputArguments**: the same for results.

```plaintext
Method: Pump1.SetSpeed
    InputArguments:   [ Target : Double, RampTime : Duration ]
    OutputArguments:  [ Result : Int32 ]
```

Because the arguments are described in the Address Space, a client can build a call dialog dynamically.

**Events** are notifications generated by objects. Their structure is defined by **EventTypes** (subtypes of `BaseEventType`), which carry fields such as `EventId`, `SourceNode`, `SourceName`, `Time`, `Message`, and `Severity`. **Conditions and alarms** extend events with state (enabled, active, acknowledged, confirmed, retain). The reference `GeneratesEvent` states which event types an object or method can produce. Both belong to the same model as the data, so a client finds the alarm structure by browsing.

### Views

A **View** is a node that defines a subset of the Address Space, so a client can see a focused portion, such as only maintenance-relevant nodes. Views are optional and not widely implemented on PLCs. [Inference] Most deployments organize the Objects hierarchy deliberately instead of relying on Views, and filter in the client.

### Browsing and Navigation

Clients discover the Address Space with services from the View service set.

| Service | Purpose |
| --- | --- |
| **Browse / BrowseNext** | Return the references of a node, filtered by direction, reference type, node class, and result mask. `BrowseNext` continues when a result is too large for one response. |
| **TranslateBrowsePathsToNodeIds** | Resolve a path of BrowseNames (relative to a starting node) into NodeIds |
| **RegisterNodes / UnregisterNodes** | Hint to the server that nodes will be accessed repeatedly, allowing optimization |

**Browse paths** let a client find a node using stable names, independent of numeric NodeIds or namespace indices:

```plaintext
Start node:  Objects
Browse path: /DeviceSet/PLC1/Pump1/Speed
Result:      NodeId of the Speed variable (resolved by the server)
```

This is more robust than hard-coded NodeIds, because the path expresses the model's structure. Typical client workflow:

1. Read the `NamespaceArray` and resolve required namespace URIs to indices.
2. Use `TranslateBrowsePathsToNodeIds` for known paths, or `Browse` to explore.
3. Inspect `HasTypeDefinition` to identify what each object is.
4. Read the relevant properties (units, ranges, enumeration texts) once.
5. Create monitored items for the variables of interest.

### Information Models and Companion Specifications

An information model is delivered as a **namespace**, defined by a URI, with a version and a publication date. Models are described formally in **NodeSet2 XML files**, which list the nodes, types, and references of the model in a machine-readable form that tools can import to generate code, configure servers, and validate instances.

```mermaid
flowchart TD
    A[Core UA types: namespace 0] --> B[DI: Devices model]
    A --> C[Other base-level models]
    B --> D[Domain companion specifications]
    C --> D
    D --> E[Vendor and application-specific models]
    E --> F[Server instances: Address Space contents]
```

| Level | Content |
| --- | --- |
| **Core (namespace 0)** | Base types, standard variable types, server object, alarm and event types, and the data type system |
| **Device Integration (DI)** | A common model for devices: identification, device parameters, and topology of device components. Many device-class models build on it. |
| **Domain companion specifications** | Standard models for domains and device classes, created jointly by the OPC Foundation and partner organizations. Examples include models for PLC programming (PLCopen), machine vision, robotics, and various industry sectors |
| **Vendor and application models** | Extensions and plant-specific models that subtype the standard types |

[Unverified] The list of companion specifications is large and grows over time, so check the OPC Foundation's current list for the models relevant to a specific device class or industry.

**Benefits of standardized models:**

- A generic client can interpret devices from different vendors in a uniform way.
- Systems integrators write one integration per model instead of one per vendor.
- Vendor extensions remain compatible with the base model.
- Model files can generate server configuration and client code automatically.

#### Information Model Design Process

1. **Identify the domain and consumers**: who will use the data (HMI, MES, cloud analytics, other controllers) and which questions they need to answer.
2. **Search for an existing companion specification** that covers the device class. Reuse it, and extend through subtypes only where necessary.
3. **Define object types** for each kind of entity, listing mandatory and optional components.
4. **Choose variable types** that carry meaning: analog items with units and ranges, two-state and multi-state discretes with texts.
5. **Define data types**: enumerations for states and modes, structures for grouped values.
6. **Add methods** for actions and **event types** for alarms and notifications.
7. **Decide the instance hierarchy**: how instances are organized under `Objects` (by plant area, by equipment, by function) and which references express relationships.
8. **Assign a namespace URI and version**, and plan how changes are managed.
9. **Create the model definition** (a NodeSet2 file or the vendor tool's model format) and validate it.
10. **Instantiate on the server**, test with generic clients, and test with the real consumers.

### Modeling PLC Data

A PLC program usually contains variables, function blocks, and structures. How these appear in the Address Space depends on the product, and common approaches include:

| Approach | Description | Result |
| --- | --- | --- |
| **Flat tag publication** | Selected PLC variables are published under a folder, often with the same names as in the program | Quick to configure, but with little structure or meaning |
| **Structure publication** | PLC UDTs and function block instances are published as objects or structured variables | Retains the program's hierarchy |
| **Model-driven mapping** | A UA information model is imported or designed, and PLC variables are mapped to its members | Highest semantic value, and needed for companion specification compliance |
| **Gateway-level modeling** | An aggregating server or edge gateway builds the model from several underlying sources | Allows a uniform model across devices that publish differently |

**Practical mapping guidance:**

| PLC concept | UA representation |
| --- | --- |
| Function block instance (for example a motor controller) | Object of an ObjectType, with variables as components |
| Input/output/status variables | Variables with suitable variable types and access levels |
| Command inputs or action bits | Methods with arguments and results (preferred), or writable variables with documented handshakes |
| Engineering units and scaling | `EngineeringUnits` and `EURange` properties of analog items |
| Mode or state integers | Enumeration data types, or multi-state discrete variables with text |
| Alarm bits | Alarm and condition events, or status variables with severity |
| UDT | Structure DataType, or an Object with components |
| Arrays | Variables with a value rank and array dimensions |
| Version and identification | Identification properties (as defined by DI or companion models) |

**Naming and organization rules:**

- Use **stable BrowseNames** and NodeIds. They are the contract with clients.
- Prefer **readable string NodeIds** that mirror the hierarchy, or generate numeric ones from the model.
- Organize **by equipment and function**, not by memory address or PLC block numbers.
- Use **consistent naming conventions** (case, abbreviations, and language) throughout.
- Do not publish internal or temporary variables, to limit the attack surface and the load.
- Set **access levels deliberately**: read-only by default, write only where required, and apply user roles.
- Publish **units and ranges** for every analog value.
- Include **identification data** (manufacturer, model, serial number, software version) at a standard location.

### Access Control in the Address Space

Permissions can be defined at several levels:

| Mechanism | Effect |
| --- | --- |
| **AccessLevel** | The maximum operations the server supports for a variable (read, write, history read, history write) |
| **UserAccessLevel** | The subset permitted for the **current user** |
| **WriteMask / UserWriteMask** | Which attributes can be written |
| **Executable / UserExecutable** | Whether a method may be called, in general and by this user |
| **RolePermissions / UserRolePermissions** | Role-based permissions per node, with standard roles such as Anonymous, AuthenticatedUser, Observer, Operator, Engineer, Supervisor, SecurityAdmin, and ConfigureAdmin |
| **AccessRestrictions** | Whether a node requires an encrypted or signed channel for access |

[Unverified] Role-based access and `AccessRestrictions` support depends on the server and the version of the specification it implements, so check the product capabilities.

Use the user-specific attributes in clients to enable or disable controls, and use the server-side permissions to enforce the rules, since client behavior alone cannot enforce security.

### Namespace and Model Versioning

Information models evolve. Rules for managing change:

- **Additive changes** (new optional members, new subtypes) are usually backward compatible.
- **Removing or renaming mandatory members, changing data types, or changing the meaning of a node** can break clients and should be avoided or introduced under a new type or namespace version.
- A namespace has a **version** and **publication date** in its `NamespaceMetadata`, which clients can read.
- Keep **old NodeIds reserved** and do not reuse them for different meanings.
- For structured data types, treat field changes as type changes, and plan a migration path.
- Test existing clients against the new model before deployment.

### Example: A Complete Small Model

```plaintext
Namespace URI: urn:vendor:plant:pumping   (version 1.0)

ObjectType: PumpType  (subtype of BaseObjectType)
    HasComponent  Speed          AnalogItemType (Double)          Mandatory
                    EURange = 0..3000, EngineeringUnits = rpm
    HasComponent  Running        TwoStateDiscreteType             Mandatory
                    TrueState = "Running", FalseState = "Stopped"
    HasComponent  Mode           MultiStateValueDiscreteType      Mandatory
                    EnumValues: 0 = Off, 1 = Manual, 2 = Auto
    HasComponent  MotorCurrent   AnalogItemType (Double)          Optional
                    EURange = 0..100, EngineeringUnits = ampere
    HasComponent  Start          Method (no inputs, Result : Int32)   Mandatory
    HasComponent  Stop           Method (no inputs, Result : Int32)   Mandatory
    HasComponent  SetSpeed       Method (Target : Double, Result : Int32)   Mandatory
    GeneratesEvent  PumpFaultEventType

EventType: PumpFaultEventType  (subtype of AlarmConditionType)
    Fields: FaultCode (UInt16), Message, Severity

Instances (under Objects/Plant/Area1):
    Pump1  (PumpType)
    Pump2  (PumpType)
```

A generic client browsing this model discovers that `Pump1` and `Pump2` are pumps, reads units and ranges from the analog items, shows state texts for `Running` and `Mode`, offers the three methods, and subscribes to `PumpFaultEventType` events, all without tag-specific configuration.

### Illustration: Address Space Elements

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" font-family="sans-serif" font-size="12">
<title>Address Space Elements (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">Address Space Elements (svg_diagram)</text>
<rect x="40" y="50" width="200" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="140" y="72" text-anchor="middle" fill="currentColor">PumpType</text>
<text x="140" y="90" text-anchor="middle" fill="currentColor" font-size="11">ObjectType (template)</text>
<rect x="40" y="170" width="200" height="50" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="140" y="192" text-anchor="middle" fill="currentColor">Pump1</text>
<text x="140" y="210" text-anchor="middle" fill="currentColor" font-size="11">Object (instance)</text>
<line x1="140" y1="170" x2="140" y2="100" stroke="currentColor" stroke-width="1.5" stroke-dasharray="5 3" />
<polygon points="140,100 134,114 146,114" fill="currentColor" />
<text x="150" y="140" fill="currentColor" font-size="11">HasTypeDefinition</text>
<rect x="380" y="130" width="180" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="470" y="150" text-anchor="middle" fill="currentColor">Speed</text>
<text x="470" y="166" text-anchor="middle" fill="currentColor" font-size="11">Variable (AnalogItemType)</text>
<rect x="380" y="210" width="180" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="470" y="230" text-anchor="middle" fill="currentColor">Start</text>
<text x="470" y="246" text-anchor="middle" fill="currentColor" font-size="11">Method</text>
<rect x="620" y="110" width="110" height="34" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="131" text-anchor="middle" fill="currentColor">EURange</text>
<rect x="620" y="156" width="110" height="34" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="675" y="177" text-anchor="middle" fill="currentColor">EngineeringUnits</text>
<line x1="240" y1="195" x2="380" y2="153" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="160" fill="currentColor" font-size="11">HasComponent</text>
<line x1="240" y1="200" x2="380" y2="233" stroke="currentColor" stroke-width="1.5" />
<text x="300" y="232" fill="currentColor" font-size="11">HasComponent</text>
<line x1="560" y1="145" x2="620" y2="127" stroke="currentColor" stroke-width="1.5" />
<line x1="560" y1="155" x2="620" y2="173" stroke="currentColor" stroke-width="1.5" />
<text x="565" y="118" fill="currentColor" font-size="11">HasProperty</text>

<text x="380" y="310" fill="currentColor" font-size="11">Solid arrows: instance structure. Dashed arrow: link from instance to its type.</text>

</svg>

### Tools and Workflow

| Tool | Use |
| --- | --- |
| **Generic UA client (browser-style)** | Connect, browse the Address Space, read attributes, subscribe, and call methods, to verify the model independently of the real clients |
| **Model editors and code generators** | Create or import NodeSet2 models, generate server and client code |
| **Vendor engineering software** | Configure which PLC variables and structures appear in the Address Space, and bind methods to program logic |
| **Conformance and compliance tools** | Check that a server follows the specification and a companion model |
| **Certificate and trust management tools** | Manage secure access to the server, discussed separately from modeling |

Typical verification steps for a PLC server's model:

1. Connect with a generic client and read the `NamespaceArray` and server capabilities.
2. Browse the hierarchy and confirm the structure, names, and types.
3. Read the attributes and properties of key variables (units, ranges, access levels, data types).
4. Subscribe to variables and confirm updates, status codes, and timestamps.
5. Call methods with valid and invalid arguments, and check results.
6. Trigger events and alarms and confirm their content and acknowledgment.
7. Connect with users of different roles and confirm the visible and permitted operations.
8. Restart the server, then confirm that clients recover and that namespace-index changes are handled.

### Common Pitfalls

1. **Hard-coding namespace indices.** Indices change between servers, restarts, and configurations. Resolve them from the URI.
2. **Publishing a flat tag dump.** Units, ranges, structure, and meaning are lost, which wastes the main advantage of UA.
3. **Ignoring existing companion specifications.** Custom models for standard device classes block interoperability.
4. **Changing NodeIds, BrowseNames, or meanings** after clients depend on them.
5. **Overusing properties or components inconsistently.** Mixing static characteristics and live data under the same reference type confuses clients.
6. **Missing engineering units and ranges** on analog values.
7. **Using raw integers for states** instead of enumerations or multi-state types with text.
8. **Using writable command bits** instead of methods, which reintroduces handshake and atomicity problems.
9. **Exposing too many nodes**, including internal variables, which increases load, attack surface, and browse time.
10. **Granting write access broadly**, or relying on client-side restrictions only.
11. **Complex custom structures without client testing.** Some clients cannot decode them.
12. **Large arrays in fast subscriptions**, exceeding message size or performance limits.
13. **Not versioning the model.** Changes break consumers without notice.
14. **Assuming all servers implement all node classes and features.** Views, node management, history, and some data type features are optional.
15. **Confusing BrowseName and DisplayName** in client logic, so that language changes break lookups.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Structure | Model equipment as typed objects with components, properties, methods, and events, not as flat tag lists |
| Standards | Reuse companion specifications and DI where available, and extend by subtyping |
| Identification | Use stable NodeIds and BrowseNames, and organize by equipment and function |
| Namespaces | Resolve indices from URIs at run time, and give your own model a URI and version |
| Semantics | Use analog item types with units and ranges, two-state and multi-state types with text, and enumerations for modes |
| Commands | Use methods for actions, with documented arguments and results |
| Alarms | Use event and alarm condition types, not only status bits |
| Data types | Use structures and enumerations where they add meaning, and test client support |
| Access control | Default to read-only, use roles and user-level permissions, and require secure channels for sensitive nodes |
| Scope | Publish only what consumers need, and keep large arrays out of fast subscriptions |
| Evolution | Make additive changes, never reuse NodeIds, and test existing clients before releasing a new model version |
| Verification | Use a generic client, test roles, restarts, and recovery, and validate against the model files |
| Documentation | Keep the model files, namespace URIs, versions, and a human-readable description under version control |
| Safety | Do not use OPC UA information model paths for safety-rated functions |

**Conclusion**

The Address Space and its information models are what turn OPC UA from a transport into an interoperability framework. The Address Space provides a uniform graph of nodes and references that clients can browse, while types, modelling rules, and subtyping let servers describe not only values but also what those values are, how they relate, what units and ranges apply, and which actions and events exist. Companion specifications extend this to standard models for whole device classes, so integrations depend on the model rather than on a particular vendor. Good PLC designs publish structured, typed, documented objects with stable identifiers, resolve namespaces by URI, use methods and events for actions and alarms, restrict access by role, and manage model versions carefully. Supported node classes, data type features, role-based access, and companion model coverage vary by product and specification version, so confirm them in the vendor's documentation and conformance statement, and verify the model on the actual system.

**Related Topics**

- OPC UA architecture
- OPC UA security: certificates, trust lists, and roles
- OPC UA subscriptions, monitored items, and deadbands
- Companion specifications: DI, PLCopen, and domain models
- NodeSet2 files and model-driven server configuration
- OPC UA structured data types and DataTypeDefinition
- OPC UA alarms and conditions
- OPC UA methods and command design
- OPC UA aggregating servers and gateways
- OPC Classic overview and migration to OPC UA
- OPC UA PubSub and DataSet metadata
- Naming conventions and namespace management
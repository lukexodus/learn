## OPC UA Information Modeling

### Overview

OPC UA (Open Platform Communications Unified Architecture) information modeling is the framework by which OPC UA represents real-world industrial assets, processes, and their relationships as a structured, machine-interpretable object graph called an **address space**. Unlike its predecessor OPC Classic (which exposed flat tag lists), OPC UA models semantics — the meaning, structure, and behavior of data — enabling self-describing servers that clients can discover and interpret without prior configuration.

### Core Concepts: The Address Space

**Key Points**

- The address space is a collection of **Nodes** connected by **References**, forming a directed graph (not strictly a tree — nodes can have multiple incoming references).
- Every Node has a unique **NodeId** (namespace index + identifier) and belongs to a **NodeClass**.
- Clients traverse this graph via **Browse** and **Read** services to discover structure and retrieve data at runtime.

### Node Classes

OPC UA defines eight standard NodeClasses, each serving a distinct modeling purpose:

| NodeClass | Purpose |
| --- | --- |
| **Object** | Represents an instance of real-world entity (e.g., a Pump, a Motor) |
| **Variable** | Holds a value (e.g., Temperature, current RPM) with a DataType |
| **Method** | A callable function exposed by an Object (e.g., `Start()`, `Reset()`) |
| **ObjectType** | Defines a reusable template/class for Objects |
| **VariableType** | Defines a reusable template for Variables |
| **ReferenceType** | Defines the semantic meaning of a relationship between nodes |
| **DataType** | Defines the structure of values (built-in or custom/complex) |
| **View** | Defines a filtered subset of the address space for simplified browsing |

### Instances vs. Types

This is the central modeling pattern in OPC UA, directly analogous to object-oriented class/instance design:

- An **ObjectType** (e.g., `PumpType`) defines the structural template — what Variables, Methods, and child Objects every pump instance should have.
- An **Object** instance (e.g., `Pump_101`) is created via the `HasTypeDefinition` reference pointing back to `PumpType`, inheriting its structure while holding actual runtime values.
- This allows a generic OPC UA client (e.g., an engineering tool or SCADA system) to recognize "this is a PumpType" and automatically render an appropriate UI or apply standard logic, even for a pump it has never seen before.

**Example**

```mermaid
graph TD
    PT[PumpType - ObjectType] -->|HasComponent| PTS[Speed - VariableType]
    PT -->|HasComponent| PTM[Start - MethodType]
    P101[Pump_101 - Object] -->|HasTypeDefinition| PT
    P101 -->|HasComponent| P101S[Speed = 1450 rpm - Variable]
    P101 -->|HasComponent| P101M[Start - Method]
    P102[Pump_102 - Object] -->|HasTypeDefinition| PT
    P102 -->|HasComponent| P102S[Speed = 980 rpm - Variable]
```

### References: Defining Relationships

References give edges in the address space graph their semantic meaning. Common built-in ReferenceTypes include:

- **HasComponent** — structural containment (e.g., a Motor Object has a Temperature Variable as a component).
- **HasProperty** — attaches metadata/characteristics that don't change independently (e.g., EngineeringUnits, a serial number).
- **HasTypeDefinition** — links an instance to its defining Type.
- **Organizes** — used for folder-like hierarchical grouping without implying containment.
- **HasSubtype** — establishes type inheritance (e.g., `CentrifugalPumpType` HasSubtype of `PumpType`).

References are typically bidirectional in the model (forward and inverse), though servers may expose only the forward direction by default. Custom ReferenceTypes can be defined for domain-specific relationships (e.g., `Feeds`, `ControlledBy`).

### Attributes vs. References

**Key Points**

- **Attributes** are intrinsic, fixed properties of a Node itself (e.g., NodeId, BrowseName, DataType, Value, AccessLevel) — read via the `Read` service, not browsed.
- **References** connect one Node to another Node — traversed via the `Browse` service.
- This separation is fundamental: a Variable's *current value* is an Attribute; its *relationship* to its parent Object is a Reference.

### Companion Specifications

**Key Points**

- OPC UA's base information model is deliberately generic. Domain-specific semantics are added through **Companion Specifications** — standardized OPC UA information models published for specific industries or equipment classes.
- Companion specs define standard ObjectTypes, VariableTypes, and Methods so that, for example, any conformant robot vendor exposes a `RobotType` with the same structural shape.
- Notable companion specifications include:
  - **OPC UA for Robotics** (co-developed with VDMA)
  - **PackML** (OPC UA for packaging machines)
  - **OPC UA for Machinery** (VDMA umbrella spec for general machine identification, monitoring)
  - **OPC UA FX (Field eXchange)** — extends OPC UA down to field-device level, positioned as a converged successor combining OPC UA semantics with TSN transport for controller-to-controller and controller-to-field communication.
  - **AutomationML**, **ISA-95**, and **Asset Administration Shell (AAS)** mappings, relevant to Digital Twin architectures.

[Inference] The pace and finalized scope of OPC UA FX adoption across vendors may have progressed since the last verified information; current implementation status should be checked against the OPC Foundation's published specifications.

### Modeling Rules and Namespace Management

- Every Node's NodeId includes a **NamespaceIndex**, pointing to a **NamespaceURI** — this prevents naming collisions when a server combines the base OPC UA namespace, one or more companion-spec namespaces, and a vendor-specific/custom namespace.
- Custom information models are typically authored in **XML (NodeSet2 format)**, following the UA Modeling Rules, then compiled into a server's runtime address space.
- **Modeling Rules** (`Mandatory`, `Optional`, `MandatoryPlaceholder`, `OptionalPlaceholder`) attached to Type definitions specify which child nodes an instance *must* or *may* include, enabling structural validation.

### Data Access Patterns Enabled by the Model

| Pattern | Description |
| --- | --- |
| **Browse** | Traverse References from a starting Node to discover structure |
| **Read/Write** | Get/set Attribute values (e.g., a Variable's Value) |
| **Subscribe/Monitor** | Register for value-change or event notifications (publish-subscribe over the modeled structure) |
| **Call** | Invoke a Method Node with input/output Arguments |
| **HistoryRead** | Retrieve historized values for a Variable, if the server supports the Historical Access profile |

### Practical Example: Modeling a Conveyor System

```mermaid
graph TD
    CT[ConveyorType - ObjectType]
    CT -->|HasComponent Mandatory| CTSpeed[BeltSpeed - VariableType]
    CT -->|HasComponent Mandatory| CTStatus[RunStatus - VariableType]
    CT -->|HasComponent Mandatory| CTStart[Start - MethodType]
    CT -->|HasComponent Mandatory| CTStop[Stop - MethodType]

    Line1[Conveyor_Line1 - Object] -->|HasTypeDefinition| CT
    Line1 -->|HasComponent| L1Speed[BeltSpeed = 2.3 m/s]
    Line1 -->|HasComponent| L1Status[RunStatus = Running]
    Line1 -->|HasComponent| L1Start[Start Method]
    Line1 -->|HasProperty| L1Serial[SerialNumber = CV-4471]
```

In this model, an OPC UA client browsing `Conveyor_Line1` discovers it `HasTypeDefinition` of `ConveyorType`, and — because the client already understands `ConveyorType`'s structure from the companion spec or vendor model — it can immediately locate `BeltSpeed`, call `Start()`, and subscribe to `RunStatus` without manual point-mapping, which is the core interoperability benefit over flat-tag protocols.

### Relationship to Digital Twin Architectures

**Key Points**

- OPC UA information modeling is frequently used as the semantic backbone for Digital Twins because the Type/Instance pattern mirrors how a twin's structure (defined once) is instantiated per physical asset.
- The **Asset Administration Shell (AAS)**, promoted under Industry 4.0 (particularly by Plattform Industrie 4.0), can be mapped onto or exposed through OPC UA information models, allowing an AAS submodel (e.g., "Technical Data," "Operational Data") to be represented as OPC UA Objects and Variables.
- Combined with OPC UA FX/TSN for transport determinism, this creates a chain from field-level sensor data up to a standardized, semantically rich Digital Twin representation consumable by MES/ERP/analytics layers.

### Related Topics

- OPC UA PubSub vs. Client-Server transport models
- Asset Administration Shell (AAS) submodel structure and OPC UA mapping
- OPC UA security model (certificates, endpoints, User/Application authentication)
- NodeSet2 XML authoring and compiler toolchains
- ISA-95 equipment hierarchy mapping to OPC UA object models
- OPC UA FX and TSN convergence for field-level determinism
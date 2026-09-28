## Companion Specifications and Semantic Interoperability

### Overview

OPC UA Companion Specifications are standardized information models built on top of the base OPC UA specification (IEC 62541) that define domain-specific or industry-specific data structures, object types, and semantics. While base OPC UA provides the transport, security, and modeling framework, it does not by itself guarantee that two independently developed OPC UA servers expose equivalent data in equivalent shapes. Companion specifications close this gap by standardizing the *meaning* (semantics) of nodes, not just the *mechanism* (syntax) for exposing them.

Semantic interoperability is the property that allows a generic OPC UA client to correctly interpret and act on data from a server without prior, vendor-specific integration work, because both parties conform to the same published information model.

### The Interoperability Problem Companion Specs Solve

Base OPC UA defines:

- A meta-model for representing types, objects, variables, methods, and references (Part 3)
- Standard node classes and base types (Part 5)
- Services for browsing and reading that model (Part 4)

What base OPC UA does **not** define is domain semantics — e.g., what an "Alarm Priority" means in a pump skid, or how a "Recipe Step" is structured in a batch process. Without agreement here, two PLC vendors could each expose a "Temperature" variable, but one might mean the setpoint and the other the process value, with no computable way for a generic client to distinguish them.

**Key Points**

- Base OPC UA = syntactic interoperability (a common wire format, addressing, and modeling primitives).
- Companion specifications = semantic interoperability (a common vocabulary of types, meanings, and structures within a domain).
- A companion spec is itself expressed using base OPC UA modeling constructs — it does not extend the protocol, only the information model.

### Structure of a Companion Specification

A companion specification is published as an XML NodeSet2 file plus a normative document, and typically defines:

- **ObjectTypes** — templates for recurring structured entities (e.g., `MotorType`, `TankType`)
- **VariableTypes** — typed data points with defined engineering units, ranges, and semantics
- **DataTypes** — structured or enumerated types specific to the domain
- **ReferenceTypes** — new relationship semantics beyond `HasComponent`/`Organizes` where the domain requires them
- **Instances/Namespaces** — a dedicated namespace URI so the companion spec's nodes are unambiguously identifiable

Every companion spec is assigned a unique **NamespaceURI**, which is embedded in NodeIds exposed by a conformant server. This lets a client distinguish "this is a `PumpType` per ISA-95 companion spec X" from a vendor's proprietary type of the same name.

### Companion Specification Layering

Companion specs are frequently layered: a general-purpose spec provides a base vocabulary, and a more specific spec extends it via subtyping.

```mermaid
graph TD
    A[OPC UA Base Specification] --> B[Devices Companion Spec]
    B --> C[PackML Companion Spec]
    B --> D[Field Device Integration - FDI]
    A --> E[Machinery Companion Spec]
    E --> F[Robotics Companion Spec]
    E --> G[CNC Companion Spec]
    A --> H[ISA-95 Common Object Model]
    H --> I[Sercos Companion Spec]
```

This layering means a `RoboticsType` can inherit properties and methods from a generic `MachineryItemType`, so a client written only against the Machinery spec can still meaningfully interact with a robot arm, degrading gracefully rather than failing outright.

### Notable Companion Specifications in Industrial Automation

| Companion Spec | Domain | Governing Body |
| --- | --- | --- |
| OPC UA for Devices (DI) | Generic device parameters (asset ID, status, diagnostics) | OPC Foundation |
| PackML | Packaging machine states (per ISA-88/ISA-TR88) | OPC Foundation / OMAC |
| ISA-95 Common Object Model | Enterprise-control system integration | OPC Foundation / ISA |
| Machinery | Cross-industry machine identification, safety state | OPC Foundation |
| Robotics | Robot arm kinematics, motion, program control | OPC Foundation |
| FDI (Field Device Integration) | Device configuration/diagnostics unifying FDT and EDDL | FDI Cooperation |
| MTConnect-OPC UA mapping | Machine tool data | MTConnect Institute |
| Weihenstephan Standards (WS) | Filling/packaging in food & beverage | VDMA |
| Euromap 77/83 | Injection molding, plastics machinery | Euromap |

### Semantic Interoperability Mechanisms

**Type Inheritance and `HasSubtype`**

Companion spec ObjectTypes typically subtype `BaseObjectType`, allowing a generic client to browse the type hierarchy and discover unfamiliar but related types via `HasSubtype` references, then fall back to reading whatever base-type properties it does understand.

**Semantic Tagging via `HasProperty` on Nodes**

Nodes can carry standardized `Property` children such as `EngineeringUnits` (mapped to UNECE Recommendation 20 codes) and `EURange`, allowing a client to interpret a numeric value's physical meaning without vendor-specific documentation.

**Dictionary References**

Some companion specs bind DataTypes to formal dictionaries (e.g., referencing IEC 61987 or eCl@ss classifications) so that a `DataType` node is traceable to an externally standardized definition, not just a spec-internal name.

**Conformance Units and Profiles**

Companion specs define **Conformance Units** — discrete, testable feature sets a server can claim support for (e.g., "PackML State Model," "PackML Alarming"). A server declares which conformance units it implements, and a client can query this to determine which semantics it can safely rely upon, rather than assuming full-spec support.

### Example: PackML State Model Semantics

The PackML companion spec standardizes machine state semantics using a finite state machine derived from ISA-88, exposed as a `StateMachineType` instance.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting
    Starting --> Execute
    Execute --> Completing
    Completing --> Complete
    Complete --> Resetting
    Resetting --> Idle
    Execute --> Holding
    Holding --> Held
    Held --> Unholding
    Unholding --> Execute
    Execute --> Suspending
    Suspending --> Suspended
    Suspended --> Unsuspending
    Unsuspending --> Execute
    Execute --> Aborting
    Aborting --> Aborted
    Aborted --> Clearing
    Clearing --> Stopped
```

Because this state model and its transition semantics are standardized, a MES-level client can subscribe to the `CurrentState` variable on any conformant packaging machine — regardless of manufacturer — and correctly interpret "Held" as an operator-invoked pause rather than a fault, without machine-specific logic.

### Example: Companion Spec Type Instantiation (DI-based)

```plaintext
Namespace: http://opcfoundation.org/UA/DI/
ObjectType: DeviceType
  ├─ Property: Manufacturer        (String)
  ├─ Property: Model               (String)
  ├─ Property: SerialNumber        (String)
  ├─ Property: DeviceRevision      (String)
  ├─ Variable: DeviceHealth        (Enumeration: NORMAL, FAILURE, CHECK_FUNCTION, ...)
  └─ Object: ParameterSet
       └─ (device-specific variables added via subtype)
```

A concrete instrument vendor subtypes `DeviceType` into, e.g., `FlowmeterDeviceType`, adding flow-specific variables while inheriting `Manufacturer`, `SerialNumber`, and `DeviceHealth` with guaranteed identical semantics across all DI-conformant flowmeters, regardless of vendor.

### Role of OPC UA FX in Companion Specification Evolution

OPC UA FX (Field eXchange) extends the companion specification model to controller-to-controller and field-level communication, standardizing:

- **Connection information models** describing how two OPC UA FX-enabled devices establish a controller-level data exchange without engineering-tool-specific configuration
- **Safety-related companion models** for functional safety data exchange over OPC UA
- Reuse of existing companion spec type definitions (Devices, Machinery) so that FX-based field communication remains semantically consistent with information already modeled at the SCADA/MES layer

[Inference] Because OPC UA FX is a comparatively recent extension (published as part of Part 80 and related specifications), tooling and companion spec coverage for FX-specific semantic patterns may still be maturing relative to long-established specs like DI and PackML.

### Discovering and Validating Conformance

Clients determine companion spec conformance through:

1. Reading the `NamespaceArray` to identify which companion spec namespaces a server exposes
2. Browsing `Server_ConformanceUnits` or `Server_SupportedProfiles` in the server's own address space
3. Cross-referencing declared profiles against the OPC Foundation's published Profile Reporting Tool definitions

Formal **Certification Testing** (via the OPC Foundation's Certification Test Tool, CTT) validates that a server's implementation of a companion spec's conformance units behaves per the normative specification, which is the practical mechanism ensuring semantic interoperability claims are trustworthy rather than self-asserted.

### Conclusion

Companion specifications transform OPC UA from a generic, semantically empty transport-and-modeling framework into a family of domain-standardized information models. By constraining ObjectTypes, VariableTypes, state machines, and engineering-unit semantics within a published namespace, they allow OPC UA clients — SCADA systems, MES platforms, analytics tools — to interoperate with multi-vendor equipment without bespoke point-to-point integration, provided both sides implement the same declared conformance units.

**Related Topics**

- OPC UA Information Modeling: ObjectTypes, VariableTypes, and ReferenceTypes
- OPC UA Address Space and Namespace Management
- PackML State Model and ISA-88 Batch Control
- OPC UA Certification and the Conformance Test Tool (CTT)
- OPC UA FX: Controller-to-Controller Communication Model
- Devices (DI) Companion Specification Deep Dive
- ISA-95 Common Object Model for Enterprise-Control Integration
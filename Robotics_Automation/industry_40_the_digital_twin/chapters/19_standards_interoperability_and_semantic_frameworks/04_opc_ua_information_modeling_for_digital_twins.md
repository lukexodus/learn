## OPC UA information modeling for digital twins


### Definition and Purpose

OPC UA (Open Platform Communications Unified Architecture) is a platform-independent, service-oriented interoperability standard (IEC 62541) for industrial communication. Beyond its role as a secure transport/messaging protocol, OPC UA's defining feature for Digital Twin applications is its **built-in information modeling framework** — a generic, object-oriented meta-model that lets any domain (machines, processes, buildings, energy systems) express not just raw data values but also the semantic relationships, types, and behaviors of the assets those values describe, directly inside the address space that a client can browse at runtime.

This distinguishes OPC UA from simpler protocols (e.g., Modbus, raw MQTT) that only carry flat data points: OPC UA carries **self-describing, machine-interpretable structure** alongside the data, which is precisely what a Digital Twin needs to expose a live, navigable, semantically rich representation of an asset.

### The OPC UA Address Space

Every OPC UA Server exposes an **Address Space** — a single, unified, hierarchical (but graph-structured) namespace containing **Nodes**. Every element in the model — an object, a variable, a type definition, a method, a relationship — is represented as a Node, and Nodes are connected by typed, directed **References**.

**Core Node Classes:**

| NodeClass | Purpose |
| --- | --- |
| `Object` | Represents an instance of something real or conceptual (a pump, a folder, a subsystem) |
| `Variable` | Holds a data value (a sensor reading, a setpoint, a status flag) |
| `Method` | An invocable function/operation exposed by an Object (e.g., `Start()`, `Calibrate()`) |
| `ObjectType` | The type definition an Object instance is based on (analogous to a class) |
| `VariableType` | The type definition a Variable instance is based on |
| `ReferenceType` | Defines the semantics of a relationship between two Nodes |
| `DataType` | Defines the structure/encoding of a Variable's value |
| `View` | A curated subset of the Address Space for a specific purpose |

Each Node carries standard **Attributes** (NodeId, BrowseName, DisplayName, Description, and class-specific attributes such as `Value`, `DataType`, `AccessLevel` for Variables).

### References: The Semantic Glue

References are what elevate OPC UA from a flat tag list to a true information model. Key standard ReferenceTypes:

- `HasComponent` — structural containment (an Object "has" a sub-Object or Variable as an integral part)
- `HasProperty` — a descriptive, non-component attribute of a Node (e.g., `EngineeringUnits` on a Variable)
- `HasTypeDefinition` — links an instance Node to its ObjectType/VariableType
- `HasSubtype` — expresses type inheritance between ObjectTypes or VariableTypes
- `Organizes` — non-structural grouping/navigation (used in folders/views)
- `HasModellingRule` — indicates whether a child in a TypeDefinition is `Mandatory`, `Optional`, or `MandatoryPlaceholder` when instantiated

Because ReferenceTypes are themselves Nodes and can be subtyped, domain-specific relationship semantics (e.g., `ControlledBy`, `MeasuredBy`) can be defined without altering the base standard — this extensibility is central to building rich Digital Twin relationship graphs (e.g., linking a Digital Twin of a motor to the Digital Twin of the gearbox it drives via a custom `Drives` ReferenceType).

### Type System and Instantiation

OPC UA's information model is explicitly **object-oriented**: an `ObjectType` is defined once (e.g., `PumpType`, with mandatory child Variables `FlowRate`, `Pressure`, and a `StartMethod`), and every physical pump in the plant is then instantiated as an `Object` with `HasTypeDefinition → PumpType`. Type hierarchies support single inheritance via `HasSubtype` (e.g., `CentrifugalPumpType` as a subtype of `PumpType`), allowing polymorphic clients to browse and interpret any pump instance generically while still accessing type-specific detail on the concrete subtype.

This type/instance separation maps directly onto Digital Twin architecture: the **ObjectType is the Digital Twin's class-level model** (the reusable "shape" of a given asset category), and the **Object instance is the Digital Twin's runtime representation** of one physical unit.

$$\text{Digital Twin instance} = \text{ObjectType (schema)} + \text{Object (runtime state \& identity)}$$

### Companion Specifications

Rather than every vendor inventing its own ObjectTypes, the OPC Foundation and partner organizations publish **OPC UA Companion Specifications** — standardized, pre-built information models for specific industry domains. These are the primary mechanism by which OPC UA achieves cross-vendor Digital Twin interoperability, analogous to how IDTA Submodel Templates standardize Asset Administration Shell content.

Representative companion specifications relevant to Digital Twins and Industry 4.0:

- **OPC UA for Machinery** — generic machine-level modeling (identification, machine states, components)
- **OPC UA for Robotics**
- **OPC UA for PackML** (packaging machine state model)
- **OPC UA for CNC Systems**
- **OPC UA for Plastics and Rubber Machinery (Euromap)**
- **OPC UA for Field Device Integration (FDI)**
- **OPC UA for Asset Administration Shell** — a companion specification that maps AAS Submodels onto OPC UA Nodes, enabling an AAS-based Digital Twin to be exposed and browsed as a native OPC UA Address Space, directly bridging the two dominant Industrie 4.0 interoperability standards

[Inference] The trend toward tighter AAS ↔ OPC UA companion-spec alignment reflects the two standards bodies (IDTA and OPC Foundation) converging on complementary rather than competing roles — AAS as the asset-level/document-oriented data model, OPC UA as the runtime communication and live-access layer — though the precise API-level mapping details are implementation- and version-dependent.

### PubSub and Client-Server Communication Patterns

OPC UA supports two complementary communication architectures relevant to Digital Twin data flow:

1. **Client-Server**: Session-based, request/response (Read, Write, Browse, Call, Subscribe/MonitoredItem for change-based reporting). Ideal for on-demand Digital Twin queries and interactive control.
2. **PubSub (Publish-Subscribe)**: Decoupled, broker-based or broker-less (over UDP, MQTT, AMQP) messaging for high-throughput, many-to-many telemetry distribution — better suited to streaming live sensor data into a Digital Twin platform or data lake at scale.

Both patterns carry the same underlying information-model semantics (NodeIds, DataTypes), so a Digital Twin's semantic model is consistent regardless of which transport pattern delivers the data.

### Security Model

OPC UA defines security as a first-class, built-in part of the standard rather than an add-on: application authentication (X.509 certificates), user authentication (username/password, certificate, or token-based), message signing and encryption at configurable `SecurityPolicy` levels, and role-based access control via the `RolePermissions` mechanism on Nodes. For Digital Twins exposed across organizational boundaries (supplier ↔ operator), this built-in security model is a key reason OPC UA is favored over ad hoc data-exposure mechanisms. [Unverified] Specific cipher suite deprecations and the exact current-recommended `SecurityPolicy` URIs should be checked against the latest IEC 62541 Part 7 errata, since these are periodically updated in response to cryptographic best-practice changes.

### Information Model Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">OPC UA Type/Instance Model for a Digital Twin (svg_diagram)</text>

<rect x="60" y="60" width="780" height="170" rx="8" fill="#fdf6e3" stroke="#b58900" stroke-width="2" />
<text x="450" y="85" text-anchor="middle" font-size="13" font-weight="bold" fill="#7a5c00">TYPE LAYER (Address Space: Type Nodes)</text>
<rect x="90" y="105" width="200" height="100" rx="6" fill="#fff3cd" stroke="#8a6d00" stroke-width="1.5" />
<text x="190" y="125" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d3a00">ObjectType: PumpType</text>
<line x1="100" y1="135" x2="280" y2="135" stroke="#8a6d00" />
<text x="98" y="153" font-size="9" fill="#4d3a00">Variable: FlowRate</text>
<text x="98" y="168" font-size="9" fill="#4d3a00">Variable: Pressure</text>
<text x="98" y="183" font-size="9" fill="#4d3a00">Method: Start()</text>
<text x="98" y="198" font-size="9" fill="#4d3a00">ModellingRule: Mandatory</text>
<rect x="330" y="105" width="220" height="100" rx="6" fill="#fff3cd" stroke="#8a6d00" stroke-width="1.5" />
<text x="440" y="125" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d3a00">ObjectType: CentrifugalPumpType</text>
<line x1="340" y1="135" x2="540" y2="135" stroke="#8a6d00" />
<text x="338" y="153" font-size="9" fill="#4d3a00">HasSubtype ← PumpType</text>
<text x="338" y="168" font-size="9" fill="#4d3a00">Variable: ImpellerDiameter</text>
<text x="338" y="183" font-size="9" fill="#4d3a00">Variable: CavitationRisk</text>
<rect x="590" y="105" width="220" height="100" rx="6" fill="#e8f0fe" stroke="#2a4d8a" stroke-width="1.5" />
<text x="700" y="125" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">Companion Spec:</text>
<text x="700" y="140" text-anchor="middle" font-size="10" fill="#12264d">OPC UA for Machinery</text>
<line x1="600" y1="150" x2="800" y2="150" stroke="#2a4d8a" />
<text x="598" y="168" font-size="9" fill="#12264d">Standardized base ObjectTypes</text>
<text x="598" y="183" font-size="9" fill="#12264d">reused across vendors</text>

<line x1="290" y1="155" x2="330" y2="155" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />

<rect x="60" y="270" width="780" height="220" rx="8" fill="#e0f2e9" stroke="#2a7a52" stroke-width="2" />
<text x="450" y="295" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a4d33">INSTANCE LAYER (Runtime Digital Twin Objects)</text>
<rect x="100" y="320" width="230" height="140" rx="6" fill="#d1ead9" stroke="#1a4d33" stroke-width="1.5" />
<text x="215" y="342" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d2618">Object: Pump_Line3_Unit07</text>
<text x="215" y="357" text-anchor="middle" font-size="9" fill="#0d2618">HasTypeDefinition →</text>
<text x="215" y="370" text-anchor="middle" font-size="9" fill="#0d2618">CentrifugalPumpType</text>
<line x1="110" y1="380" x2="320" y2="380" stroke="#1a4d33" />
<text x="108" y="398" font-size="9" fill="#0d2618">Variable FlowRate.Value = 142.3</text>
<text x="108" y="413" font-size="9" fill="#0d2618">Variable Pressure.Value = 6.1</text>
<text x="108" y="428" font-size="9" fill="#0d2618">Method Start() [callable]</text>
<text x="108" y="443" font-size="9" fill="#0d2618">HasProperty: EngUnits=bar</text>
<rect x="360" y="320" width="230" height="140" rx="6" fill="#d1ead9" stroke="#1a4d33" stroke-width="1.5" />
<text x="475" y="342" text-anchor="middle" font-size="11" font-weight="bold" fill="#0d2618">Object: Gearbox_Line3</text>
<text x="475" y="357" text-anchor="middle" font-size="9" fill="#0d2618">HasTypeDefinition →</text>
<text x="475" y="370" text-anchor="middle" font-size="9" fill="#0d2618">GearboxType</text>
<line x1="370" y1="380" x2="580" y2="380" stroke="#1a4d33" />
<text x="368" y="398" font-size="9" fill="#0d2618">Variable Torque.Value = 88.2</text>
<text x="368" y="413" font-size="9" fill="#0d2618">Variable Temp.Value = 61.5</text>

<line x1="330" y1="390" x2="360" y2="390" stroke="#7a2a4d" stroke-width="2" stroke-dasharray="4,3" marker-end="url(#arrow3)" />
<text x="345" y="380" text-anchor="middle" font-size="8" fill="#7a2a4d">Drives (custom RefType)</text>
<rect x="630" y="320" width="180" height="140" rx="6" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="1.5" />
<text x="720" y="342" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d1226">Client Access</text>
<line x1="640" y1="355" x2="800" y2="355" stroke="#7a2a4d" />
<text x="638" y="373" font-size="9" fill="#4d1226">Browse / Read / Write</text>
<text x="638" y="388" font-size="9" fill="#4d1226">Subscribe (MonitoredItem)</text>
<text x="638" y="403" font-size="9" fill="#4d1226">Call (Method invocation)</text>
<text x="638" y="418" font-size="9" fill="#4d1226">PubSub telemetry stream</text>
<line x1="440" y1="230" x2="215" y2="320" stroke="#555" stroke-width="1" stroke-dasharray="3,3" marker-end="url(#arrow2)" />
</svg>

### Sequence: Digital Twin Client Subscribing to Live Asset Data

```mermaid
sequenceDiagram
    participant DT as Digital Twin Platform (OPC UA Client)
    participant Srv as OPC UA Server (Edge Gateway)
    participant PLC as Physical Asset / PLC

    DT->>Srv: OpenSecureChannel + CreateSession
    Srv-->>DT: SessionId, AuthenticationToken
    DT->>Srv: Browse(NodeId: Pump_Line3_Unit07)
    Srv-->>DT: References (Variables, Methods, TypeDefinition)
    DT->>Srv: CreateSubscription + CreateMonitoredItems(FlowRate, Pressure)
    loop Continuous runtime
        PLC->>Srv: Raw sensor update
        Srv-->>DT: DataChange Notification (FlowRate=142.3)
    end
    DT->>Srv: Call(Method: Start())
    Srv->>PLC: Execute start command
    Srv-->>DT: CallMethodResult (StatusCode: Good)
```

### Relationship to Other Standards in This Chapter

OPC UA information modeling and the Asset Administration Shell (AAS) — the standardized digital representation of an asset defined by IEC 63278 — are complementary rather than competing: AAS structures asset-level, often document- and lifecycle-oriented data via Submodels, while OPC UA provides the live, browsable, and securely accessible runtime communication layer, with an explicit companion specification mapping AAS Submodels onto OPC UA Nodes so a single asset can be exposed coherently through both standards simultaneously.

**Key Points**

- OPC UA's Address Space is a graph of typed Nodes connected by semantically meaningful References — not a flat tag list.
- The ObjectType/Object (type/instance) separation is the direct structural analog of a Digital Twin's schema vs. runtime-state distinction.
- Companion Specifications (Machinery, Robotics, PackML, FDI, AAS, etc.) are what deliver actual cross-vendor interoperability, not the base OPC UA standard alone.
- OPC UA supports both Client-Server (on-demand, subscription-based) and PubSub (high-throughput streaming) communication patterns using the same underlying information model.
- Security (authentication, encryption, role-based access) is built into the standard, which matters for Digital Twins exposed across organizational or supply-chain boundaries.

**Related Topics**

- Asset Administration Shell (AAS) concepts and the AAS ↔ OPC UA companion specification mapping
- OPC UA Companion Specifications deep-dive (Machinery, PackML, FDI, Robotics)
- OPC UA PubSub over MQTT/AMQP for cloud Digital Twin ingestion
- NodeSet2 XML files and Information Model engineering tooling (UaModeler, open62541, node-opcua)
- OPC UA security hardening and certificate lifecycle management
- Mapping OPC UA information models to semantic web formats (RDF/OWL) for cross-standard querying
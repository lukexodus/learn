## Companion Specifications


### Overview

A **Companion Specification** is a standardized OPC UA information model for a specific domain, device class, or machine type. It is published as a document together with machine-readable model files. OPC UA core (IEC 62541) defines how data is transported and secured, and the generic building blocks for describing it. A companion specification defines what the data means: which Objects a machine must expose, what they are called, which data types they use, and how they are related.

**Refresher on the concepts this topic builds on:**

- **Address Space:** The graph of *Nodes* a server exposes. Node classes are Object, Variable, Method, ObjectType, VariableType, ReferenceType, DataType, and View. Nodes are linked by typed *References* such as `HasComponent`, `HasProperty`, `Organizes`, `HasTypeDefinition`, and `HasSubtype`.
- **Information Model:** A set of type definitions (and optionally instances) in the Address Space that describes a domain. The OPC UA base types live in namespace 0.
- **Namespace:** A URI-identified scope for node identifiers and browse names. Servers map each namespace URI to a numeric index, and that index can differ between servers and between downloads.
- **NodeSet file:** An XML serialization (`UANodeSet`, usually `*.NodeSet2.xml`) of an information model that tools can import into servers or generate code from.

For a PLC, companion specifications turn a flat list of tags into a standardized, self-describing machine interface. A SCADA, MES, or cloud application can then connect to PLCs from different vendors and find the same structure without custom mapping.

Support for specific specifications, import tooling, and versions varies by PLC vendor, firmware, and engineering software. Verify the details against vendor documentation and the official specification documents.

### The Problem Companion Specifications Solve

OPC UA solves *syntactic* and *transport* interoperability: any compliant client can browse, read, write, and subscribe on any compliant server. It does not by itself solve *semantic* interoperability. Two PLCs can expose a machine state under different names, types, and locations, and a client then needs custom logic per vendor.

| Aspect | Without a companion specification | With a companion specification |
| --- | --- | --- |
| Location of machine data | Vendor-chosen folder and tag names | Standardized entry point (for example an `Objects/Machines` folder) |
| Naming | `Mach_State`, `MachineStatus`, `Zustand` | A defined BrowseName in a defined namespace |
| Data types | Free choice (`INT` vs `DINT` vs `STRING`) | Defined OPC UA types, enumerations, and structures |
| State semantics | Vendor-specific numeric codes | A defined state machine with defined states and transitions |
| Units | Implicit or documented in a PDF | `EngineeringUnits` and `EURange` properties |
| Client effort | One mapping per vendor | One mapping per specification |
| Commissioning | Manual tag lists | Discovery by type |

### Position in the Specification Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 450" width="100%" role="img" aria-labelledby="layers-title">
<title id="layers-title">Typical Layering of OPC UA Information Models (svg_diagram)</title>
<rect width="780" height="450" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Typical Layering of OPC UA Information Models (svg_diagram)</text>
<rect x="40" y="48" width="640" height="64" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="360" y="74" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Vendor and Project Extensions</text>
<text x="360" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">PLC-specific instances, custom subtypes, own namespace</text>
<rect x="40" y="124" width="640" height="64" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="360" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Sector and Machine-Specific Specifications</text>
<text x="360" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Machine Tools, Robotics, Machine Vision, Plastics and Rubber, Pumps</text>
<rect x="40" y="200" width="640" height="64" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="360" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Cross-Domain Specifications</text>
<text x="360" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Machinery, PackML, PLCopen IEC 61131-3, ISA-95, AutoID</text>
<rect x="40" y="276" width="640" height="64" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="360" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Foundational Specifications</text>
<text x="360" y="323" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Devices (DI), Industrial Automation (IA)</text>
<rect x="40" y="352" width="640" height="64" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="360" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">OPC UA Core (IEC 62541)</text>
<text x="360" y="399" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Namespace 0, Address Space Model, base types, services, security</text>
<line x1="725" y1="416" x2="725" y2="52" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowUp)" />
<text x="735" y="240" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a" transform="rotate(90 735 240)" text-anchor="middle">builds on</text>

<text x="40" y="438" font-family="Arial, sans-serif" font-size="11" fill="`#1a1a1a`">Illustrative. Actual dependencies are declared in each NodeSet file.</text>

</svg>

Within the IEC 62541 / OPC 10000 series, the parts most relevant here are:

| Part | Role for companion specifications |
| --- | --- |
| Part 3: Address Space Model | Defines node classes, references, modelling rules, and type semantics used by every model |
| Part 5: Information Model | Defines the base types in namespace 0 (for example `BaseObjectType`, state machines, alarms) |
| Part 6: Mappings | Defines the binary and XML encodings, including the NodeSet XML schema |
| Part 7: Profiles | Defines profiles, facets, and conformance units that companion specifications reuse for compliance |
| Part 100: Devices (DI) | Foundational model for devices, topology, and vendor nameplate data |

### Anatomy of a Companion Specification

A published companion specification usually consists of:

1. **The specification document:** Describes use cases, type definitions in tabular form, behavior, and conformance requirements.
2. **NodeSet2.xml file(s):** The normative machine-readable model for tools to import.
3. **Supporting files:** Typically `NodeIds.csv` (symbolic name to numeric ID mapping), `Opc.Ua.*.Types.xsd` or `.bsd` type dictionaries, and sometimes generated code.
4. **Profiles and conformance units:** Define what a server or client must implement to claim support.
5. **Optional examples and test material:** Reference instances or sample implementations.

#### Building Blocks

| Element | Purpose | Example in a PLC context |
| --- | --- | --- |
| ObjectType | Template for an Object, with child nodes | `MachineType` with identification, state, and components |
| VariableType | Template for a Variable with structure or properties | An analog measurement type with range and unit |
| DataType | Defines value types: enumerations, structures, option sets | `ProductionResult` structure; `PackMLState` enumeration |
| ReferenceType | Defines relationship semantics | `HasComponent`, or a domain-specific reference |
| InterfaceType | Multiple-inheritance-like capability sets applied to Objects through `HasInterface` | `IVendorNameplateType` applied to many machine types |
| Method | Callable operation with typed arguments | `Start`, `Stop`, `LoadRecipe` |
| EventType | Notification payload definitions | A machine fault or notification event |
| State machine type | Finite state machine with states, transitions, and `CurrentState` | Machine item state; PackML state model |
| AddIn | A reusable sub-structure attached through `HasAddIn` | Optional functional blocks added to an Object |

#### Modelling Rules

Each child declaration in a type carries a *modelling rule* that tells an implementation whether it must instantiate it:

| Modelling Rule | Meaning |
| --- | --- |
| Mandatory | Every instance of the type must contain the node |
| Optional | An instance may contain the node |
| MandatoryPlaceholder | One or more nodes of that kind must exist; the name is chosen by the implementer (shown as `<Name>` in the documentation) |
| OptionalPlaceholder | Zero or more nodes of that kind may exist, with implementer-chosen names |
| ExposesItsArray | Allows array elements to be exposed as individual nodes |

A conformant PLC server instance must contain all mandatory children with the correct types. A frequent implementation defect is omitting a mandatory property because the PLC program has no matching value.

#### Namespaces, Versions, and Node Identifiers

- Each companion specification owns a **NamespaceUri** (for example, `http://opcfoundation.org/UA/DI/` for Devices and `http://opcfoundation.org/UA/Machinery/` for Machinery). Types and their members have fixed identifiers in that namespace, so every conformant server exposes the same type NodeIds. Instances take their identifiers from the namespace the implementer controls.
- A NodeSet declares a **Model** element with `ModelUri`, `Version`, and `PublicationDate`, plus `RequiredModel` entries for dependencies.
- The numeric namespace index is assigned per server. A client must resolve it from the server's `NamespaceArray` by URI at connect time and never hard-code it.
- A server can optionally publish **NamespaceMetadata** under `Server/Namespaces`, exposing `NamespaceUri`, `NamespaceVersion`, and `NamespacePublicationDate`, so clients can check which version of a model the server implements.
- Backward compatibility rules are specification-specific. Treat major version changes as potentially breaking, and verify the changelog before upgrading a model on deployed PLCs [Inference].

#### NodeSet2.xml Structure

**Example**

The following fragment defines a small custom model that subtypes `BaseObjectType`. It illustrates the structure that real companion NodeSets follow. Real specifications are much larger and also import other models.

```xml
<?xml version="1.0" encoding="utf-8"?>
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd"
           xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <NamespaceUris>
    <!-- Index 1 in this file refers to the first URI listed here -->
    <Uri>http://example.com/UA/Conveyor/</Uri>
  </NamespaceUris>

  <Models>
    <Model ModelUri="http://example.com/UA/Conveyor/"
           Version="1.0.0"
           PublicationDate="2026-01-15T00:00:00Z">
      <!-- Dependency on the OPC UA core model; add Version/PublicationDate to pin it -->
      <RequiredModel ModelUri="http://opcfoundation.org/UA/"/>
    </Model>
  </Models>

  <Aliases>
    <Alias Alias="Boolean">i=1</Alias>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="HasModellingRule">i=37</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasProperty">i=46</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
  </Aliases>

  <UAObjectType NodeId="ns=1;i=1000" BrowseName="1:ConveyorType">
    <DisplayName>ConveyorType</DisplayName>
    <Description>A conveyor with speed and run status.</Description>
    <References>
      <Reference ReferenceType="HasSubtype" IsForward="false">i=58</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=6001</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=6002</Reference>
      <Reference ReferenceType="HasProperty">ns=1;i=6003</Reference>
    </References>
  </UAObjectType>

  <UAVariable NodeId="ns=1;i=6001" BrowseName="1:Speed"
              ParentNodeId="ns=1;i=1000" DataType="Double">
    <DisplayName>Speed</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>

  <UAVariable NodeId="ns=1;i=6002" BrowseName="1:Running"
              ParentNodeId="ns=1;i=1000" DataType="Boolean">
    <DisplayName>Running</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>

  <UAVariable NodeId="ns=1;i=6003" BrowseName="1:BeltMaterial"
              ParentNodeId="ns=1;i=1000" DataType="String">
    <DisplayName>BeltMaterial</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=68</Reference>
      <Reference ReferenceType="HasModellingRule">i=80</Reference>
      <Reference ReferenceType="HasProperty" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>
</UANodeSet>
```

In this fragment, `i=58` is `BaseObjectType`, `i=63` is `BaseDataVariableType`, `i=68` is `PropertyType`, `i=78` is the Mandatory rule, and `i=80` is the Optional rule. The `String` alias is not declared in the `Aliases` list here, so a strict importer would require either adding `<Alias Alias="String">i=12</Alias>` or using `DataType="i=12"` directly.

### Dependency and Reuse

Companion specifications are layered. A machine-level model typically reuses a foundational device model and one or more cross-domain models, then adds its own types. Dependencies are declared with `RequiredModel` entries, and a server must have every required model loaded.

```mermaid
flowchart BT
    CORE["OPC UA Core - Namespace 0"]
    DI["Devices - DI"] --> CORE
    IA["Industrial Automation - IA"] --> DI
    MACH["Machinery"] --> DI
    MT["Machine Tools"] --> MACH
    ROB["Robotics"] --> MACH
    VENDOR["Vendor PLC model - own namespace"] --> MACH
    VENDOR --> DI
```

This graph is illustrative [Inference]. The authoritative dependency list for any release is the `RequiredModel` entries in its NodeSet files.

A vendor extends a companion model by creating its own namespace and defining **subtypes** of companion types and additional optional components there. Do not edit the standardized NodeSet itself, because that breaks conformance and interoperability. Clients should test whether a type *is a subtype of* a companion type by following `HasSubtype` references. Comparing type NodeIds for equality fails as soon as a vendor uses a subtype.

### Governance and Sources

Companion specifications are developed in **Working Groups** or **Joint Working Groups** between the OPC Foundation and an industry organization or standards body. Examples include VDMA (machinery, robotics, machine vision, many mechanical-engineering sectors), VDW (machine tools, with the *umati* initiative), PLCopen (IEC 61131-3 programming model), PI (PROFINET and PA-DIM), FieldComm Group (FDI), ISA (ISA-95), the MTConnect Institute, and EUROMAP (plastics and rubber machinery).

Typical release stages are working draft, release candidate, and released specification. Prefer a **released** version for production, and check the status before committing a PLC project to a draft.

| Resource | Content |
| --- | --- |
| `reference.opcfoundation.org` | Online browsable specifications and node references |
| `github.com/OPCFoundation/UA-Nodeset` | Official repository of NodeSet files and supporting CSV/XSD files for many specifications |
| `opcfoundation.org` | Specification downloads, working group information, and certification details |

License terms of specification documents and NodeSet files can vary by specification, so check them before redistributing files inside a product [Unverified].

### Notable Companion Specifications

The catalog is large and changes over time. The following table is non-exhaustive. Specification numbers and versions are examples and must be verified against the current OPC Foundation catalog.

| Specification | Scope | Typical PLC relevance |
| --- | --- | --- |
| **Devices (DI)** (OPC 10000-100) | Device identification, vendor nameplate, topology, parameters, methods, functional groups, device health | Foundation for nearly every device-level model |
| **Industrial Automation (IA)** | Automation-oriented building blocks that extend DI (check the current document for exact scope) | Reusable constructs for automation devices |
| **Machinery** (OPC 40001-1) | Machine identification, machine item state, operation mode, component structure, a standard `Machines` entry point | Baseline "machine interface" for PLC-controlled machines |
| **Machine Tools** (OPC 40501-1) | Machine tools, with the *umati* interface initiative | CNC machines with PLC-based control |
| **Robotics** (OPC 40010-1) | Robot controllers, motion devices, safety state | Robot cell integration |
| **Machine Vision** (OPC 40100-1) | Vision system state, recipes, results | Vision systems linked to PLC lines |
| **PackML** | Packaging machine state model and modes | Packaging lines with PackML state logic |
| **Plastics and Rubber** (EUROMAP 77 / OPC 40077, EUROMAP 83 / OPC 40083) | Injection molding machine and peripheral data | Injection molding cells |
| **PLCopen for IEC 61131-3** | Representation of PLC programs, POUs, variables, and configuration | Engineering and diagnostics access to the PLC itself |
| **AutoID** (OPC 30270) | RFID readers, barcode scanners, optical readers | Track-and-trace on the line |
| **ISA-95** | Production hierarchy, equipment, and production schedule and performance | Interface between PLC level and MES |
| **MTConnect** (OPC 30070-1) | Mapping of MTConnect data to OPC UA | Machine tool data integration |
| **Analyzer Devices (ADI)** | Analytical instruments | Process analytics |
| **Pumps and Vacuum Pumps** (OPC 40223) | Pump devices | Process plants |
| **UAFX (Field eXchange)** | Controller-to-controller and controller-to-device data exchange, using OPC UA client/server and PubSub | Interoperable controller communication; specified in the 10000-8x series [Unverified numbering] |

**Machinery and Devices: Key Concepts**

*Devices (DI)* provides:

- `TopologyElementType`, `ComponentType`, and `DeviceType` for describing devices and their composition.
- The **vendor nameplate** properties exposed through `IVendorNameplateType`: `Manufacturer`, `ManufacturerUri`, `Model`, `ProductCode`, `HardwareRevision`, `SoftwareRevision`, `DeviceRevision`, `SerialNumber`, `ProductInstanceUri`, and `RevisionCounter`.
- `ParameterSet` and `MethodSet` containers and `FunctionalGroups` for organizing parameters.
- A `DeviceHealth` enumeration (Normal, Failure, Check Function, Off Spec, Maintenance Required) aligned with NAMUR NE 107.

*Machinery* provides:

- A standard entry point so a client can find all machines in a server by browsing a folder named `Machines` under the `Objects` folder.
- A machine identification structure (manufacturer, model, serial number, product instance URI, year of construction, location, and others).
- A **machine item state** state machine with the states `NotAvailable`, `OutOfService`, `NotExecuting`, and `Executing`.
- An operation mode state machine (for example processing and setup; confirm the exact set in the current specification version).
- A component hierarchy (`MachineryComponents`) for subassemblies.

### Engineering Units and Semantic Data

Companion specifications use the OPC UA analog value model: `AnalogItemType` variables carry `EURange` (valid range) and `EngineeringUnits` (an `EUInformation` structure). Units are expressed with the UNECE Recommendation 20 code set. For a three-character code with characters $c_1c_2c_3$, the numeric `UnitId` is the ASCII values packed into an integer:

$$UnitId = c_1 \cdot 2^{16} + c_2 \cdot 2^{8} + c_3$$

**Worked example:** the code `CEL` (degree Celsius) has ASCII values $67$, $69$, $76$:

$$UnitId = 67 \cdot 65536 + 69 \cdot 256 + 76 = 4408652$$

Other examples are `MTR` (metre, $5067858$) and `BAR` (bar, $4342098$). Verify two-character codes and edge cases against the UNECE units annex. The `NamespaceUri` field of the structure identifies the unit scheme (UN/CEFACT).

Percent deadband filtering on monitored items requires a valid `EURange` on the node. If the range is missing or wrong, a subscription's deadband either never triggers or triggers constantly.

### Implementing a Companion Specification on a PLC

#### Implementation Strategies

| Strategy | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Native NodeSet import** | The PLC's engineering tool imports NodeSet files and maps PLC variables, structures, or function blocks to model nodes | Standard-conformant, maintained with the PLC project | Depends on PLC vendor, firmware, and tool version; some constructs may be unsupported |
| **Type-based mapping from IEC 61131-3** | PLC structures or function blocks are annotated or mapped to companion ObjectTypes | Consistent naming between PLC code and model | Naming and typing rules (strings, enums, LocalizedText) require care |
| **Gateway or aggregating server** | A separate OPC UA server (edge device or industrial PC) reads data from PLCs and presents it as a companion model | Works with PLCs that lack native support; centralizes models | Extra hardware, extra latency, an extra point of failure and security management |
| **Custom server** | A server built on an SDK (for example open62541, node-opcua, .NET, Eclipse Milo) loads the NodeSets and binds values to the PLC | Maximum flexibility | Highest development and maintenance effort |

Several major PLC vendors (for example Siemens, Beckhoff, B&R, and CODESYS-based runtimes) provide some form of NodeSet import or information-model mapping. Availability, licensing, and supported specification versions depend on firmware and tool version [Unverified for specific versions]. Check the vendor documentation for your exact product.

#### Implementation Workflow

```mermaid
flowchart TD
    A["Select companion specification and version"] --> B["Obtain NodeSet files for the spec and all dependencies"]
    B --> C["Check PLC firmware and engineering tool support"]
    C --> D{"Native NodeSet import available?"}
    D -- "Yes" --> E["Import NodeSets and map PLC data to nodes"]
    D -- "No" --> F{"Gateway or custom server?"}
    F -- "Gateway" --> G["Map PLC data in the gateway to the model"]
    F -- "Custom" --> H["Generate server code from the NodeSets"]
    E --> I["Validate with an independent client"]
    G --> I
    H --> I
    I --> J["Apply security, document, version, deploy"]
```

Step-by-step guidance:

1. **Select the specification and version.** Choose the released version that your clients (SCADA, MES, partners) expect. Record the NamespaceUri and version.
2. **Collect all NodeSet files.** Import dependencies before dependents, because a model that requires another model fails to load without it.
3. **Plan the mapping.** For each mandatory node, decide which PLC variable or function supplies the value. Decide which optional nodes to expose and what to do for values the PLC does not have (for example, a default or an `Uncertain`/`Bad` status).
4. **Match data types.** Align PLC types with the model's types exactly (see the next section).
5. **Instantiate the model.** Create the machine Object under the standard entry point and instantiate components.
6. **Define behavior.** Implement state transitions, methods, and events as specified, not only the value nodes.
7. **Secure the interface.** Apply security policies, user authentication, and role permissions. Methods and write-enabled variables need explicit authorization.
8. **Validate and document.** Test with an independent client, record the namespace URIs and versions, and keep the NodeSets under version control with the PLC project.

#### Type Mapping Pitfalls

| Model type | Common PLC representation | Pitfall |
| --- | --- | --- |
| `LocalizedText` (for example DI `Manufacturer`, `Model`) | `STRING` or `WSTRING` | Plain strings need conversion with a locale (or an empty locale); not all PLC mappings support this directly |
| `String` | `STRING` / `WSTRING` | Maximum length and encoding differ per platform |
| `Byte` / `UInt16` | `USINT` / `UINT` | A signed type causes `BadTypeMismatch` |
| Enumeration | `INT` / `DINT` or an IEC enumeration | The model's numeric values must match the PLC values |
| `DateTime` | `DATE_AND_TIME` / `LDT` | Epoch and time zone handling differ; the OPC UA value is UTC |
| Structure DataType | `STRUCT` / UDT | Layout and field order must match the DataTypeDefinition; clients must read the definition |
| State machine `CurrentState` | Integer state code | The OPC UA node is a `LocalizedText` plus a state `NodeId`; the mapping layer must produce both |
| `Duration` | `TIME` | Unit is milliseconds as `Double` in OPC UA; the PLC `TIME` representation differs |

#### Example: PLC-Side Data Model and State Mapping

The following Structured Text shows a vendor-neutral approach: an identification structure matching typical Machinery fields, and a function that derives a Machinery-style item state from an internal PackML state. How these PLC symbols are bound to NodeSet nodes depends on the platform.

**Example**

```iecst
TYPE E_PackMLState :
(
    Undefined    := 0,
    Clearing     := 1,
    Stopped      := 2,
    Starting     := 3,
    Idle         := 4,
    Suspended    := 5,
    Execute      := 6,
    Stopping     := 7,
    Aborting     := 8,
    Aborted      := 9,
    Holding      := 10,
    Held         := 11,
    UnHolding    := 12,
    Suspending   := 13,
    UnSuspending := 14,
    Resetting    := 15,
    Completing   := 16,
    Complete     := 17
) INT;
END_TYPE

TYPE E_MachineryItemState :
(
    NotAvailable := 0,
    OutOfService := 1,
    NotExecuting := 2,
    Executing    := 3
) INT;
END_TYPE

TYPE ST_MachineIdentification :
STRUCT
    Manufacturer       : WSTRING(64);
    ManufacturerUri    : WSTRING(128);
    Model              : WSTRING(64);
    ProductCode        : WSTRING(64);
    HardwareRevision   : WSTRING(32);
    SoftwareRevision   : WSTRING(32);
    SerialNumber       : WSTRING(64);
    ProductInstanceUri : WSTRING(128);
    YearOfConstruction : UINT;
    Location           : WSTRING(64);
END_STRUCT
END_TYPE

FUNCTION F_PackMLToMachineryState : E_MachineryItemState
VAR_INPUT
    PackMLState : E_PackMLState;
END_VAR

CASE PackMLState OF
    E_PackMLState.Execute:
        F_PackMLToMachineryState := E_MachineryItemState.Executing;

    E_PackMLState.Aborting, E_PackMLState.Aborted:
        F_PackMLToMachineryState := E_MachineryItemState.OutOfService;

    E_PackMLState.Undefined:
        F_PackMLToMachineryState := E_MachineryItemState.NotAvailable;
ELSE
    F_PackMLToMachineryState := E_MachineryItemState.NotExecuting;
END_CASE
END_FUNCTION
```

The enumerator values here are PLC-local. On the OPC UA side, a state machine exposes state identity through the state NodeIds defined in the NodeSet, and the mapping layer must translate between them. The assignment of PackML states to Machinery states is a design decision [Inference]. For example, whether `Starting` should count as `Executing` depends on the machine and on how consumers compute availability. Document and validate the mapping with the consuming applications.

#### Sizing the Address Space

A companion model instance can add many more nodes than the visible process tags, because every mandatory and enabled optional child counts. For planning server limits, estimate the node count:

$$N_{total} = \sum_{i=1}^{k} n_i \cdot m_i$$

where $n_i$ is the number of instances of type $i$ and $m_i$ is the number of nodes per instance, including all mandatory and enabled optional children, recursively.

**Worked example:** one machine instance with about $140$ nodes (identification, state machines, operation mode, component structure) and six component instances with about $35$ nodes each:

$$N_{total} = 1 \cdot 140 + 6 \cdot 35 = 350$$

If $20\%$ of those nodes are subscribed by a SCADA client, about $70$ monitored items are needed. Compare that with the PLC's documented limits for nodes, monitored items, and sessions. Node counts per type are specification- and implementation-dependent, so these numbers are only an illustration.

### Consuming a Companion Model from a Client

#### Discovery Sequence

```mermaid
sequenceDiagram
    participant C as Client
    participant S as PLC Server
    C->>S: Read Server.NamespaceArray
    S-->>C: List of namespace URIs
    C->>C: Match required URIs and resolve indices at runtime
    C->>S: Browse Server.Namespaces for NamespaceMetadata
    S-->>C: NamespaceVersion and NamespacePublicationDate
    C->>S: Read ServerCapabilities.ServerProfileArray
    S-->>C: Supported profile and facet URIs
    C->>S: Browse Objects.Machines
    S-->>C: Machine instances
    C->>S: Read type definition of each instance
    S-->>C: Type NodeIds from the companion namespace
    C->>S: Browse identification, state, and components
    S-->>C: Standardized structure and values
```

`Server.Namespaces` is optional, so a client must tolerate its absence and fall back to the `NamespaceArray`. A client should identify models by namespace URI and check type definitions, not rely on node display names.

#### Example: Python Client Browsing the Machinery Model

**Example**

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.0.10:4840"
DI_URI = "http://opcfoundation.org/UA/DI/"
MACHINERY_URI = "http://opcfoundation.org/UA/Machinery/"


async def main():
    async with Client(url=URL, timeout=10) as client:
        ns_array = await client.get_namespace_array()
        missing = [u for u in (DI_URI, MACHINERY_URI) if u not in ns_array]
        if missing:
            print("Required companion models not exposed:", missing)
            return

        # Resolve the namespace index at runtime; never hard-code it
        mach_idx = await client.get_namespace_index(MACHINERY_URI)

        machines = await client.nodes.objects.get_child([f"{mach_idx}:Machines"])
        for machine in await machines.get_children():
            name = await machine.read_browse_name()
            type_id = await machine.read_type_definition()
            type_bn = await client.get_node(type_id).read_browse_name()
            print(f"Machine: {name.Name} (type {type_bn.to_string()})")

            # Browse instead of guessing browse-name namespaces
            for child in await machine.get_children():
                child_bn = await child.read_browse_name()
                if child_bn.Name != "Identification":
                    continue
                for prop in await child.get_children():
                    prop_bn = await prop.read_browse_name()
                    try:
                        value = await prop.read_value()
                        print(f"   {prop_bn.Name} = {value}")
                    except Exception as exc:
                        print(f"   {prop_bn.Name} unreadable: {exc}")


asyncio.run(main())
```

**Output** (illustrative):

```text
Machine: Line1_Packer (type 2:MachineType)
   Manufacturer = Example Machines GmbH
   Model = PK-200
   SerialNumber = 2026-0042
   ProductInstanceUri = urn:example.com:pk200:2026-0042
   YearOfConstruction = 2026
```

BrowseNames of members can live in different namespaces: for example, vendor nameplate members defined by DI and machine members defined by Machinery. Browsing and matching on the name, or building paths with the correct namespace index per member, avoids lookup failures. Library APIs and defaults may differ between versions.

Structure DataTypes require the client to know the field layout. Many stacks can read the `DataTypeDefinition` from the server or load it from the NodeSet. If the client stack does not support this, structure values arrive as opaque `ExtensionObject` values.

### Conformance, Profiles, and Certification

- **Profiles and facets** (Part 7) group related **conformance units**. Companion specifications define their own profiles and facets that list required and optional features, for example a basic server facet for the specification.
- A server advertises supported profiles in `ServerCapabilities.ServerProfileArray`. Clients can use this to decide whether to expect the model's behavior.
- The **OPC Foundation Compliance Test Tool (CTT)** tests general OPC UA conformance, and some specifications provide additional test material. Certification through OPC Foundation test labs and specification-specific programs (for example the *umati* program for machine tools) can be offered; availability varies by specification [Unverified].
- Conformance to a companion specification covers more than the presence of nodes. It includes correct types, mandatory members, state machine behavior, method semantics, and event content.

### Tooling

| Tool | Purpose |
| --- | --- |
| OPC Foundation UA-ModelCompiler | Generates NodeSets and code from model design files |
| Unified Automation UaModeler | Commercial graphical modelling tool with NodeSet import and export |
| Siemens OPC UA Modeling Editor (SiOME) | Modelling editor used for creating and adapting NodeSets for Siemens platforms |
| CESMII Profile Designer | Web-based tool for designing and publishing profiles [Unverified] |
| open62541 NodeSet compiler | Generates C server code from NodeSet XML |
| node-opcua, asyncua, Eclipse Milo, .NET Standard stack | SDKs that can load NodeSets and build servers or clients |
| UaExpert, Prosys OPC UA Browser | Generic clients for browsing and validating the exposed model |
| OPC Foundation CTT | Conformance checking |

### Security Considerations

- A richer address space means more nodes, methods, and writable values to protect. Apply the security policy, user authentication, and role permissions that suit the PLC, and keep read-only as the default.
- **Methods** such as `Start`, `Stop`, or recipe changes can affect physical processes. Restrict them to specific roles, and consider interlock logic in the PLC program rather than relying only on the OPC UA layer.
- Treat NodeSet files from third parties as untrusted input. Validate them, review them, and load them only in test environments before deployment.
- Identification data (serial numbers, locations, software versions) can help an attacker, so limit what anonymous or low-privilege users can read.
- Do not use OPC UA client/server access for hard real-time control, because the protocol provides no deterministic timing.

### Troubleshooting

| Symptom | Likely Cause | Typical Fix |
| --- | --- | --- |
| Client cannot find the `Machines` folder | Model not loaded, folder not created, or namespace index mismatch | Verify the namespace is in `NamespaceArray`; resolve the index by URI; check the server mapping |
| `BadNodeIdUnknown` after a PLC download | Namespace indices changed or nodes were renumbered | Resolve namespaces at connect time; use browse paths or stable string identifiers |
| NodeSet import fails | Missing `RequiredModel` dependency, wrong order, or unsupported version | Import dependencies first; match the required versions |
| Client reports a missing mandatory node | Instance incomplete | Add the node or use the server's default behavior; check the model's modelling rules |
| `BadTypeMismatch` on write | PLC data type differs from the model type | Align the PLC type; send the exact Variant type |
| Text properties appear empty or garbled | `LocalizedText` vs `String` handling, or encoding | Provide a locale and use `WSTRING` where supported |
| State always shows the same value | `CurrentState` not bound to the PLC state | Bind both the state name and the state Id; verify transitions |
| Method call fails with `BadMethodInvalid` or `BadArgumentsMissing` | Method not mapped or the arguments do not match the signature | Check the method declaration and the input argument list |
| Client rejects the server | Client expects a different specification version | Compare `NamespaceVersion` and `NamespacePublicationDate`; align versions |
| Server runs out of resources | Too many nodes or monitored items | Reduce optional nodes, split subscriptions, or use an aggregating server |
| Deadband not working | Missing or wrong `EURange` | Set `EURange` and `EngineeringUnits` correctly |
| Client fails on a vendor subtype | Client compares type NodeIds for equality | Check the type hierarchy through `HasSubtype` |

### Best Practices

- Choose a released specification version, and record the namespace URI and version in the PLC project documentation.
- Keep NodeSet files, mapping files, and PLC code in version control together.
- Never edit a standardized NodeSet. Subtype and extend in your own namespace.
- Expose mandatory content correctly before adding optional content.
- Implement behavior (states, transitions, methods, events), not only static values.
- Provide `EngineeringUnits` and `EURange` for analog values.
- Resolve namespace indices at runtime on every client connection.
- Validate with at least one client you did not build, and with the conformance tools available for the specification.
- Plan for upgrade paths. When a specification issues a new version, test clients against both versions before updating deployed PLCs.
- Limit exposure of write access and methods to the roles that need them.

**Key Points**

- A companion specification standardizes the *meaning* of OPC UA data for a domain, device class, or machine type, by publishing an information model plus a machine-readable NodeSet.
- Models are layered: OPC UA core, foundational models such as Devices (DI), cross-domain models such as Machinery, and sector-specific models such as Machine Tools or Robotics. Dependencies are declared with `RequiredModel`.
- Types, namespaces, modelling rules (Mandatory, Optional, placeholders), state machines, methods, and events together define a conformant instance.
- The namespace index is server-specific. Clients must resolve it from the `NamespaceArray` by URI and check type hierarchies through `HasSubtype`.
- Implementation options on a PLC are native NodeSet import, type mapping from IEC 61131-3 structures, a gateway, or a custom server. Support depends on vendor, firmware, and tool version.
- Data type alignment (for example `LocalizedText` vs `String`, unsigned vs signed integers) and behavioral correctness (state machines, methods) are the usual sources of interoperability failures.
- Vendors extend models by subtyping in their own namespace, not by changing the standard NodeSet.
- Security needs special attention for methods, write access, and identification data.

**Conclusion**

Companion specifications are what make OPC UA interoperable at the semantic level rather than only at the protocol level. For a PLC engineer, the practical work is to choose a released specification version, map PLC data and behavior onto the standardized types, keep extensions in a separate namespace, and verify the result with independent clients and conformance tools. Done well, a PLC from any vendor presents the same discoverable machine interface, and clients need little or no vendor-specific code.

**Next Steps**

- Download the DI and Machinery NodeSets, import them into a modelling tool, and inspect the type hierarchy and modelling rules.
- Build a software test server that exposes a Machinery-style machine, and browse it with a generic client.
- Map a PackML-based state model in a PLC project to a Machinery item state and verify the transitions end to end.
- Create a vendor subtype in your own namespace and confirm that a generic client still handles it through the type hierarchy.

**Related Topics**

- OPC UA Information Modeling (Types, References, Modelling Rules)
- OPC UA NodeSet2.xml Authoring and ModelCompiler Workflow
- OPC UA Devices (DI) and Vendor Nameplate Model
- OPC UA for Machinery and the umati Initiative
- PackML State Model and Its OPC UA Mapping
- PLCopen OPC UA Information Model for IEC 61131-3
- OPC UA FX (Field eXchange) for Controller-to-Controller Communication
- OPC UA PubSub and Companion Model Payloads
- OPC UA Alarms and Conditions in Companion Models
- OPC UA Profiles, Facets, and Compliance Testing
- OPC UA Role-Based Permissions for Methods and Writable Nodes
- Semantic Dictionaries (ECLASS, IEC CDD) and Dictionary References
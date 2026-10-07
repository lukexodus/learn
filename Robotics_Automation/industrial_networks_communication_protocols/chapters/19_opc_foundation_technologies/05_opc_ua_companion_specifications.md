## OPC UA Companion Specifications


### Overview

An **OPC UA Companion Specification** is a standardized *information model* for a specific domain, device class or industry, built on the generic OPC UA meta-model. The OPC UA core specification (OPC 10000 series, IEC 62541) defines *how* information is modelled, transported and secured. It says nothing about what a "robot", a "pump" or a "packaging machine" looks like. Companion specifications fill that gap by defining ObjectTypes, VariableTypes, DataTypes, ReferenceTypes, Methods, Events, state machines, and the conformance rules that go with them, so that a generic client can find and interpret domain data from any vendor's server without custom integration.

Companion specifications are usually created by a **Joint Working Group** of the OPC Foundation and a partner organization (for example VDMA, OMAC, PLCopen, PI, ODVA, FDI Cooperation, EUROMAP, MTConnect Institute, AutomationML e.V.). They are published as a PDF specification plus machine-readable **NodeSet2 XML** files.

**Key Points**

- Companion specifications provide **semantic interoperability**. OPC UA alone provides only syntactic and structural interoperability.
- Each specification owns a **namespace URI**, and its nodes live in that namespace.
- They are **layered**: domain specifications reuse foundation specifications (Devices, Industrial Automation, Machinery) through subtyping, interfaces and add-ins.
- The normative artifacts are the specification text and the **NodeSet2 XML**, which servers load directly.
- Conformance is expressed through **Profiles, Facets and ConformanceUnits**, which a server advertises in `ServerProfileArray`.
- Vendors extend companion types in their own namespace and never modify the standard namespace.

### Prerequisite Refresher

- **AddressSpace**: the graph of Nodes connected by typed References that an OPC UA server exposes.
- **ObjectType / VariableType**: type nodes that define the children (instance declarations) and semantics of instances. A subtype is linked to its supertype by a `HasSubtype` reference (single inheritance).
- **ModellingRule**: marks an instance declaration on a type as `Mandatory`, `Optional`, or a placeholder (`MandatoryPlaceholder`, `OptionalPlaceholder`).
- **InterfaceType**: an ObjectType implemented via `HasInterface` that adds a reusable set of declarations to another type (a limited form of multiple inheritance).
- **AddIn**: a component attached with `HasAddIn` (a subtype of `HasComponent`) that comes from a different model than the one that defined the parent's type.
- **NodeSet2**: the XML interchange format (`UANodeSet` schema) that carries an information model. A server loads it to populate a namespace.
- **NamespaceArray**: the server's list of namespace URIs (`Server.NamespaceArray`, `i=2255`). The position of a URI is its namespace index, which is server-specific and can change between sessions.

### Purpose and Layering

Without companion specifications, two vendors modelling the same motor drive would choose different names, structures and units, and each client would need per-vendor mapping. Companion specifications standardize these choices. Their scope ranges from very generic (device identification) to very specific (injection moulding machine to MES).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="100%" role="img" aria-label="Companion specification layering (svg_diagram)">
<title>Companion Specification Layering (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Companion Specification Layering (svg_diagram)</text>
<rect x="30" y="48" width="610" height="52" rx="6" fill="#fff3c4" stroke="#333333" />
<text x="335" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Vendor / Application-Specific Models</text>
<text x="335" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Own namespace URI, subtypes of standard types, proprietary extensions</text>
<rect x="30" y="110" width="610" height="52" rx="6" fill="#e2f4e2" stroke="#333333" />
<text x="335" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Domain Companion Specifications</text>
<text x="335" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Machine Tools, CNC, Robotics, Machine Vision, PackML, Plastics and Rubber, LADS</text>
<rect x="30" y="172" width="610" height="52" rx="6" fill="#dbe9ff" stroke="#333333" />
<text x="335" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Cross-Domain Companion Specifications</text>
<text x="335" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Machinery (machine identification, state, registration), Industrial Automation (IA)</text>
<rect x="30" y="234" width="610" height="52" rx="6" fill="#dbe9ff" stroke="#333333" />
<text x="335" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Foundation: OPC UA for Devices (DI)</text>
<text x="335" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">DeviceType, nameplate interfaces, topology, functional groups, device health</text>
<rect x="30" y="296" width="610" height="52" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="335" y="318" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OPC UA Core Information Model (Namespace 0)</text>
<text x="335" y="336" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Node classes, base types, ReferenceTypes, state machines, AnalogItemType, events</text>
<rect x="30" y="358" width="610" height="52" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="335" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Services, Encodings, Security, Transport</text>
<text x="335" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Browse, Read, Call, subscriptions, UA Binary and JSON, secure channels, PubSub</text>
<line x1="660" y1="345" x2="660" y2="60" stroke="#333333" stroke-width="1.5" marker-end="url(#cs-arr)" />
<text x="670" y="180" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasSubtype</text>
<text x="670" y="196" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasInterface</text>
<text x="670" y="212" font-family="Arial, sans-serif" font-size="11" fill="#111111">HasAddIn</text>
<text x="380" y="430" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Upper layers reuse lower layers. Real dependencies form a graph, not a strict stack.</text>
</svg>

The dependency relationships between models form a directed acyclic graph. The diagram below is illustrative. The authoritative dependencies of a given release are the `RequiredModel` entries in its NodeSet2 file.

```mermaid
flowchart BT
    NS0["OPC UA Core (Namespace 0)"]
    DI["Devices (DI)"]
    IA["Industrial Automation (IA)"]
    MACH["Machinery"]
    MT["Machine Tools"]
    ROB["Robotics"]
    VEND["Vendor Model (own namespace)"]
    DI -->|requires| NS0
    IA -->|requires| DI
    MACH -->|requires| DI
    MT -->|requires| MACH
    MT -->|requires| IA
    ROB -->|requires| MACH
    ROB -->|requires| DI
    VEND -->|subtypes types of| MT
```

Formally, let $\mathcal{M} = (V, E)$ be the model dependency graph, where $V$ is the set of information models and $(m_a, m_b) \in E$ means that $m_a$ lists $m_b$ as a required model. A valid load order requires $\mathcal{M}$ to be acyclic and to satisfy:

$$\forall (m_a, m_b) \in E:\ \mathrm{pos}(m_b) < \mathrm{pos}(m_a)$$

That is, a topological ordering. A server must load `Opc.Ua.Di.NodeSet2.xml` before any model that requires DI.

### The Specification Landscape

#### Core Series vs. Companion Series

| Series | Nature | Examples |
| --- | --- | --- |
| OPC 10000-1 to 10000-N (low numbers) | Core specification parts (IEC 62541) | Address Space Model, Services, Information Model, Mappings, Profiles, PubSub |
| OPC 10000-100 and above | Companion-style parts that ship alongside the core | Devices (DI), Industrial Automation (IA) |
| OPC 30xxx, OPC 40xxx | Domain companion specifications, often co-developed with partner organizations | PackML, Machinery, Robotics, Machine Vision, Machine Tools |

DI is also published as IEC 62541-100. Identifiers and part splits are assigned by the OPC Foundation and evolve over time, so verify them in the OPC Foundation's online specification catalog.

#### Representative Companion Specifications

| Companion Specification | Spec ID | Scope | Typical Namespace URI |
| --- | --- | --- | --- |
| Devices (DI) | OPC 10000-100 | Device identification, topology, parameters, functional groups, device health | `http://opcfoundation.org/UA/DI/` |
| Industrial Automation (IA) | OPC 10000-200 | Common building blocks for industrial automation devices (for example stacklights) | `http://opcfoundation.org/UA/IA/` |
| Machinery | OPC 40001-1 | Machine identification, machine state and operation mode, machine registration entry point | `http://opcfoundation.org/UA/Machinery/` |
| Robotics | OPC 40010-1 | Robot controller, motion devices, axes, power trains, safety state | `http://opcfoundation.org/UA/Robotics/` |
| Machine Vision | OPC 40100-1 | Vision system control, configuration, recipe and result management | Verify in the specification (trailing slash matters) |
| Machine Tools | OPC 40501-1 | Machine tool monitoring and job management (basis of the umati initiative) | `http://opcfoundation.org/UA/MachineTool/` |
| CNC Systems | OPC 40502 | CNC channels, axes, spindles, programs | Verify in the specification |
| PackML | OPC 30050 | ISA TR88.00.02 state model for packaging machines | `http://opcfoundation.org/UA/PackML/` |
| Plastics and Rubber | OPC 40077, OPC 40083 | Injection moulding machine to MES (EUROMAP 77) and general types (EUROMAP 83) | Verify in the specification |
| Laboratory and Analytical Devices (LADS) | OPC 30500 | Laboratory devices, functional units, programs and results | `http://opcfoundation.org/UA/LADS/` |

Other published or in-progress companion specifications cover, by name: PLCopen IEC 61131-3, ISA-95, AutomationML, MTConnect, FDI (IEC 62769), FDT, PROFINET, PROFIBUS, IO-Link, CANopen, AutoID, Pumps, Weighing Technology, Woodworking, Textile, Printing, Glass, Additive Manufacturing, Building Automation, Oil and Gas (MDIS), and the Asset Administration Shell. The total is well over fifty and keeps growing [Unverified]. Check the OPC Foundation's specification catalog and the public `UA-Nodeset` repository for the current list and release status.

### Anatomy of a Companion Specification

#### Document Structure

Most companion specifications follow a common outline:

| Chapter | Content |
| --- | --- |
| Scope and use cases | Problem domain, actors, and typical usage scenarios |
| Normative references and terms | Dependencies on other specifications, abbreviations |
| Concepts / Overview | Model architecture, entry points, design decisions |
| ObjectTypes, VariableTypes, ReferenceTypes | Type definitions with attribute tables, instance declarations and ModellingRules |
| DataTypes | Structures, enumerations, OptionSets with field tables |
| Instance declarations / Objects | Standard Objects (for example a mandatory entry-point object) |
| Profiles and ConformanceUnits | Server and client requirements, facets |
| Namespaces and Mappings | Namespace URI, NodeId assignment, translation table for localized text |
| Annexes | Examples, use case walkthroughs, mapping to other standards |

#### Released Artifacts

| Artifact | Purpose |
| --- | --- |
| Specification (PDF, also browsable online) | Normative text |
| `Opc.Ua.<Name>.NodeSet2.xml` | Machine-readable model in the `UANodeSet` schema |
| `Opc.Ua.<Name>.NodeIds.csv` | Symbolic name to NodeId mapping |
| Type dictionaries and JSON/XML schemas (varies) | Encoding descriptions for structured DataTypes |
| Example instances (optional) | Illustrative NodeSet2 or documents |

The OPC Foundation publishes NodeSet2 files in its public `UA-Nodeset` repository on GitHub and through its online reference. Servers should load the released files unchanged, because the standard NodeIds must not be altered.

#### Profiles, Facets and ConformanceUnits

Conformance is expressed hierarchically:

- A **ConformanceUnit** is the smallest testable requirement (for example "supports the mandatory Properties of DeviceType").
- A **Facet** is a group of ConformanceUnits describing a coherent capability.
- A **Profile** is a set of facets and conformance units that a product can claim. Servers advertise the supported profile URIs in `Server.ServerCapabilities.ServerProfileArray` (`i=2269`).

A server conforms to a profile $P$ if and only if:

$$\forall c \in \mathrm{CU}^{\mathrm{mandatory}}_P:\ \mathrm{supported}(c)$$

Each specification's profile chapter lists the exact profile URIs. Certification uses the OPC Foundation Compliance Test Tool (CTT) and accredited test labs. Availability of specification-specific test cases varies by specification.

### Foundational Companion Specifications

#### Devices (DI)

DI provides the base model for physical and logical devices and is required by most other industrial companion specifications.

| Concept | Description |
| --- | --- |
| `TopologyElementType` | Base type for elements of a device topology. Provides `ParameterSet`, `MethodSet` and `GroupIdentifier` hooks |
| `DeviceType` | Represents a device. Adds identification, documentation and lifecycle information |
| `DeviceSet` | Standard Object that collects the devices a server exposes |
| `DeviceTopology`, `NetworkSet` | Structures for the communication and network topology |
| `FunctionalGroupType` | Organizes parameters and methods into named groups such as `Identification` |
| `IVendorNameplateType` | Interface carrying `Manufacturer`, `ManufacturerUri`, `Model`, `ProductCode`, `HardwareRevision`, `SoftwareRevision`, `DeviceRevision`, `DeviceManual`, `SerialNumber`, `RevisionCounter`, `ProductInstanceUri` |
| `ITagNameplateType` | Interface carrying user-assigned identity such as `AssetId` and `ComponentName` |
| `IDeviceHealthType` | Interface carrying `DeviceHealth` (NAMUR NE107 states: NORMAL, FAILURE, CHECK_FUNCTION, OFF_SPEC, MAINTENANCE_REQUIRED) |
| `ISupportInfoType` | Interface for device support information |
| `LockingServicesType` | Locking of a device for exclusive configuration access |

Interfaces such as the nameplate interfaces exist in newer DI releases. Older releases define these Properties directly on `DeviceType`. The mandatory or optional status of individual Properties is version dependent, so verify it against the NodeSet2 release you implement.

#### Industrial Automation (IA)

IA builds on DI and provides shared building blocks for industrial devices. Examples are types for signalling devices such as stacklights, and common statistics and diagnostic elements. Its exact scope varies by release [Unverified for individual types].

#### Machinery

Machinery defines the common denominator for all machines and is used as a base by many domain specifications.

- **Entry point**: a standard `Machines` Object under `Objects`. Each machine is registered there with an `Organizes` reference, so a client finds all machines in one place regardless of vendor.
- **Identification**: machine identification Properties (manufacturer, model, serial number, year of construction, location, and similar), built on DI nameplate concepts.
- **State**: standardized machine item state and operation mode as state machines (for example a machine state such as executing or not executing, and an operation mode such as processing or maintenance).
- **Building blocks**: component and sub-machine structures for modelling machine hierarchies.

#### Selected Domain Specifications

| Specification | Key modelled concepts |
| --- | --- |
| PackML | ISA TR88 states: Aborted, Aborting, Clearing, Stopped, Stopping, Resetting, Idle, Starting, Execute, Completing, Complete, Holding, Held, Unholding, Suspending, Suspended, Unsuspending. Modes: Producing, Maintenance, Manual. Commands and state transitions as a finite state machine |
| Robotics | `MotionDeviceSystemType`, controller, motion devices, axes, power trains, safety state, loads. Focuses on vertical integration (monitoring) |
| Machine Tools / CNC | Machine tool identification, monitoring (state, mode, spindles, tools, channels), job management, CNC channels, axes and programs |
| Machine Vision | Vision system state machine, configuration and recipe management, result transfer |
| Plastics and Rubber | Injection moulding machine general types and machine-to-MES data exchange |
| LADS | Laboratory device functional units, programs, sample and result handling |

### Modelling Patterns in Companion Specifications

| Pattern | How it is used |
| --- | --- |
| **Subtype a standard type** | Vendor models create a subtype of a standard type (for example a vendor pump type as a subtype of `DeviceType`). Instances remain valid instances of the supertype, so generic clients keep working |
| **Interfaces** | Reusable groups of Properties (nameplates, health, support info) are attached to many unrelated types via `HasInterface` |
| **AddIns** | A model adds capabilities to an existing component without changing the component's type, using `HasAddIn` |
| **Placeholders** | `<Channel>`-style optional or mandatory placeholder declarations let each instance name its own children |
| **Functional groups** | `FunctionalGroupType` Objects group parameters and methods for user-oriented browsing without changing the underlying structure |
| **State machines** | Finite state machines (PackML, machine state, program state) with defined states, transitions, methods and transition events |
| **Events** | Standard EventTypes for alarms, state changes and results |
| **Units and ranges** | `AnalogItemType` with `EURange` and `EngineeringUnits`. Most models use the UNECE Recommendation 20 unit codes (namespace URI `http://www.opcfoundation.org/UA/units/un/cefact`) |
| **Structured DataTypes** | Structures, enumerations and OptionSets whose `DataTypeDefinition` lets a client decode values without compile-time knowledge |
| **Method-based control** | Commands and job control as Methods with typed input and output arguments |
| **Mandatory entry points** | A well-known Object (for example `Machines`, `DeviceSet`) is the discoverable root of the model |

### Namespaces, Versions and Dependencies

#### Namespace Metadata

Each NodeSet2 file declares a model with its URI, version and publication date, plus the models it requires:

```xml
<Models>
  <Model ModelUri="http://example.com/UA/Pumps/" Version="1.0.0"
         PublicationDate="2026-01-15T00:00:00Z">
    <RequiredModel ModelUri="http://opcfoundation.org/UA/"
                   Version="1.05.0" PublicationDate="2023-01-01T00:00:00Z"/>
    <RequiredModel ModelUri="http://opcfoundation.org/UA/DI/"
                   Version="1.04.0" PublicationDate="2022-01-01T00:00:00Z"/>
  </Model>
</Models>
```

Version and date values above are illustrative only.

A running server can expose this information in the standard `Namespaces` Object under `Server` (`i=11715`) as `NamespaceMetadataType` instances. These carry Properties such as `NamespaceUri`, `NamespaceVersion`, `NamespacePublicationDate`, `IsNamespaceSubset`, `StaticNodeIdTypes` and `StaticNumericNodeIdRange`. Clients use them to check that the model version is one they understand. Support for this Object varies by server.

#### Namespace Index Mapping

The namespace indices inside a NodeSet2 file are file-local. Index 0 is always the OPC UA standard namespace, and index $i \geq 1$ refers to the $i$-th URI in the file's `NamespaceUris` list. On load, the server maps each file-local index to its runtime index:

$$\phi(i) = \mathrm{index}_{\mathrm{NamespaceArray}}(u_i), \qquad i \in \{0, \dots, k\}$$

where $u_i$ is the $i$-th URI in the file. Because the runtime index is not stable, clients must always resolve indices from `NamespaceArray` by URI and must never hard-code them. URI matching is an exact string comparison, so a missing trailing slash yields a different namespace.

#### Compatibility

- A companion specification release is intended to be backward compatible within a major version. Minor releases add types or optional members and do not remove or change the meaning of existing ones.
- A client written against version $n$ of a model should work against a server implementing version $n+1$ of the same major line, but not necessarily the reverse [Inference: exact rules differ per specification, so check each specification's versioning statement].
- Standard NodeIds are stable for released nodes. Vendors must not reuse them.

### Using Companion Specifications in Practice

#### Server Implementation Workflow

1. Select the companion specifications that match the product (for example DI plus Machinery plus a domain specification) and the required Profiles and Facets.
2. Obtain the released NodeSet2 files and NodeIds CSV for the exact versions.
3. Load the NodeSet2 files in dependency order into the server (or generate code from them with a nodeset compiler).
4. Create instances of the standard types (or of vendor subtypes) and map their Variables to real data sources.
5. Register instances at the specification's entry point (for example under `Machines` or `DeviceSet`).
6. Publish `NamespaceMetadata` and the supported profile URIs in `ServerProfileArray`.
7. Run the CTT and a specification-aware client against the server.

#### Client Discovery Workflow

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: Read Server.NamespaceArray
    S-->>C: Namespace URIs including companion URIs
    C->>S: Read ServerCapabilities.ServerProfileArray
    S-->>C: Supported profile and facet URIs
    C->>S: Read Namespaces metadata (NamespaceVersion, NamespacePublicationDate)
    S-->>C: Model version information
    C->>S: TranslateBrowsePathsToNodeIds (Objects/Machines)
    S-->>C: NodeId of the standard entry point
    C->>S: Browse entry point (HierarchicalReferences, IncludeSubtypes)
    S-->>C: Machine instances with TypeDefinition
    C->>S: Read and subscribe to typed Variables
```

#### Tooling

| Tool / Library | Role |
| --- | --- |
| OPC Foundation `UA-Nodeset` repository | Released NodeSet2 files and NodeIds |
| OPC Foundation `UA-ModelCompiler` | Compiles a ModelDesign XML into NodeSet2 and code |
| OPC Foundation `UA-.NETStandard` | .NET stack that can load NodeSet2 files and generate node managers |
| open62541 nodeset compiler | Generates static C code from NodeSet2 files for embedded servers |
| `asyncua` (Python) | Loads NodeSet2 XML at runtime and can load DataType definitions in clients |
| Commercial modelers (for example UaModeler, SiOME) | Graphical authoring and export of NodeSet2 |
| OPC Foundation CTT | Conformance testing |

**Example**

Server: load DI, define a vendor subtype of `DeviceType`, and instantiate it. `asyncua` API names can differ between releases, so verify against the installed version. The BrowseName-based lookup avoids hard-coding NodeIds, and the nameplate Properties present on an instance depend on the DI release and ModellingRules.

```python
import asyncio
from asyncua import Server, ua

DI_URI = "http://opcfoundation.org/UA/DI/"
PUMPS_URI = "http://example.com/UA/Pumps/"


async def set_prop(obj, ns_idx, name, value):
    """Write a child Property if the instance has it (optional children may be absent)."""
    try:
        child = await obj.get_child(f"{ns_idx}:{name}")
    except ua.UaError:
        return False
    await child.write_value(value)
    return True


async def main():
    server = Server()
    await server.init()
    server.set_endpoint("opc.tcp://0.0.0.0:4840/pumps/")

    # 1. Companion NodeSets first (dependencies before dependents)
    await server.import_xml("nodesets/Opc.Ua.Di.NodeSet2.xml")

    # 2. Own namespace, resolved indices (never hard-coded)
    idx = await server.register_namespace(PUMPS_URI)
    di = await server.get_namespace_index(DI_URI)

    # 3. Locate the standard DeviceType by BrowseName path
    device_type = await server.nodes.base_object_type.get_child(
        [f"{di}:TopologyElementType", f"{di}:DeviceType"]
    )

    # 4. Vendor subtype of the standard type, with a mandatory declaration
    pump_type = await device_type.add_object_type(idx, "PumpType")
    flow_decl = await pump_type.add_variable(idx, "FlowRate", 0.0)
    await flow_decl.set_modelling_rule(True)   # Mandatory

    # 5. Instance: mandatory children are created from the declarations
    pump = await server.nodes.objects.add_object(
        idx, "Pump1", pump_type, instantiate_optional=False
    )
    await set_prop(pump, di, "Manufacturer", ua.LocalizedText("Example Pumps Ltd"))
    await set_prop(pump, di, "SerialNumber", "SN-000123")

    flow = await pump.get_child(f"{idx}:FlowRate")

    async with server:
        value = 0.0
        while True:
            value += 0.1
            await flow.write_value(value)
            await asyncio.sleep(1)


asyncio.run(main())
```

Client: verify that the companion namespace is present, read model metadata if the server exposes it, and enumerate machines from the standard entry point.

```python
import asyncio
from asyncua import Client, ua

MACHINERY_URI = "http://opcfoundation.org/UA/Machinery/"


async def list_machines(url):
    async with Client(url) as client:
        ns_array = await client.get_namespace_array()
        if MACHINERY_URI not in ns_array:
            print("Machinery namespace not supported by this server")
            return
        m = ns_array.index(MACHINERY_URI)

        # Optional: model version from NamespaceMetadata (support varies by server)
        try:
            meta = await client.nodes.server.get_child(
                ["0:Namespaces", ua.QualifiedName(MACHINERY_URI, 0)]
            )
            version = await (await meta.get_child("0:NamespaceVersion")).read_value()
            print("Machinery model version:", version)
        except ua.UaError:
            print("No NamespaceMetadata exposed for this namespace")

        machines = await client.nodes.objects.get_child(f"{m}:Machines")
        for machine in await machines.get_children():
            name = await machine.read_browse_name()
            type_id = await machine.read_type_definition()
            type_name = await client.get_node(type_id).read_browse_name()
            print(f"{name.to_string()}  type={type_name.to_string()}")


asyncio.run(list_machines("opc.tcp://localhost:4840/machines/"))
```

**Output**

Illustrative only. Names, indices and types depend on the server.



```
Machinery model version: 1.0.0
2:Lathe01  type=6:LatheMachineType
2:Robot01  type=7:RobotSystemType
```

**Example**

Vendor extension in NodeSet2 that subtypes a DI type from another namespace. The first `NamespaceUris` entry is the model's own namespace (`ns=1`), the second is DI (`ns=2`). The NodeId of `DeviceType` is quoted from the DI NodeSet and should be verified against the release in use.

```xml
<UANodeSet xmlns="http://opcfoundation.org/UA/2011/03/UANodeSet.xsd">
  <NamespaceUris>
    <Uri>http://example.com/UA/Pumps/</Uri>
    <Uri>http://opcfoundation.org/UA/DI/</Uri>
  </NamespaceUris>
  <Aliases>
    <Alias Alias="Double">i=11</Alias>
    <Alias Alias="HasSubtype">i=45</Alias>
    <Alias Alias="HasComponent">i=47</Alias>
    <Alias Alias="HasModellingRule">i=37</Alias>
    <Alias Alias="HasTypeDefinition">i=40</Alias>
  </Aliases>
  <UAObjectType NodeId="ns=1;i=1000" BrowseName="1:PumpType">
    <DisplayName>PumpType</DisplayName>
    <References>
      <!-- Supertype: DI DeviceType (verify NodeId in the DI NodeSet2 release) -->
      <Reference ReferenceType="HasSubtype" IsForward="false">ns=2;i=1002</Reference>
      <Reference ReferenceType="HasComponent">ns=1;i=1001</Reference>
    </References>
  </UAObjectType>
  <UAVariable NodeId="ns=1;i=1001" BrowseName="1:FlowRate"
              ParentNodeId="ns=1;i=1000" DataType="Double">
    <DisplayName>FlowRate</DisplayName>
    <References>
      <Reference ReferenceType="HasTypeDefinition">i=63</Reference>
      <Reference ReferenceType="HasModellingRule">i=78</Reference>
      <Reference ReferenceType="HasComponent" IsForward="false">ns=1;i=1000</Reference>
    </References>
  </UAVariable>
</UANodeSet>
```

### Design Guidelines and Pitfalls

- **Reuse before inventing.** Subtype or implement the standard type of the closest specification instead of creating a parallel structure. A generic client can only interpret what follows the standard.
- **Never modify standard namespaces.** Add vendor content in your own namespace with your own URI. Do not add nodes to a companion namespace or renumber its NodeIds.
- **Resolve namespaces by URI.** Look up indices from `NamespaceArray` at connect time. Compare URIs exactly, including any trailing slash.
- **Respect load order.** Load required models before dependent ones, and check versions against the `RequiredModel` entries.
- **Honour ModellingRules.** Every `Mandatory` declaration must exist on each instance. Instantiating all `Optional` children is usually unnecessary and can bloat the AddressSpace.
- **Keep BrowseNames and types intact.** Clients navigate by BrowseName and TypeDefinition. Overriding a declaration may only narrow it (for example Optional to Mandatory, or a DataType to a subtype).
- **Register at the entry point.** A machine that is not organized under the specification's standard entry object will not be found by generic clients.
- **Advertise conformance truthfully.** Only list profile URIs the product actually passes.
- **Handle structured DataTypes dynamically.** Clients should read `DataTypeDefinition` (or load type definitions) before decoding `ExtensionObject` values, rather than assuming a compiled-in layout.
- **Plan for version skew.** A client may meet servers implementing different releases of the same model. Check `NamespaceVersion` or `NamespacePublicationDate` where available and code defensively for optional members.
- **Mind resource use.** Loading many large NodeSet2 files can raise startup time and memory use on constrained devices [Inference]. Static code generation from NodeSets is the usual mitigation for embedded servers.
- **Secure the models like any other data.** Companion models do not change the security model. Use RolePermissions, AccessRestrictions and secure channels as with any OPC UA server.

### Conclusion

Companion specifications turn OPC UA from a capable transport and meta-model into a semantic interoperability framework. They give devices, machines and systems a shared vocabulary, standardized entry points and defined conformance, and they are delivered as machine-readable NodeSet2 models that servers can load directly. Understanding their layering (core, DI, cross-domain, domain, vendor), the namespace and versioning rules, and the profile mechanism is the basis for both implementing a compliant server and writing a client that works across vendors.

**Related Topics**

- OPC UA Node Classes, References and Types, and the ModellingRule and InterfaceType mechanics that companion models rely on
- NodeSet2 XML schema, UA-ModelCompiler and code generation for embedded and .NET servers
- OPC UA Profiles, Facets and ConformanceUnits (OPC 10000-7) and certification with the CTT
- OPC UA Devices (DI) in depth: topology, functional groups, locking and device health
- OPC UA Machinery and the umati initiative for machine tools
- OPC UA PubSub and OPC UA FX (Field eXchange) for controller-to-controller and field-level communication
- OPC UA and the Asset Administration Shell
- Semantic identification and dictionaries (eCl@ss, IEC CDD, UNECE units)
- OPC UA structured DataTypes: encodings, ExtensionObject and DataTypeDefinition
- Modelling best practices and designing a vendor extension model